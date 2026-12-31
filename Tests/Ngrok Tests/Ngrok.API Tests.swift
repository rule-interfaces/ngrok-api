import Byte
import Coder
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3339
import IETF_RFC_9110
import JSON
import Ngrok
import Ngrok_Test_Support
import Testing

@Suite struct `Ngrok.API Tests` {}

extension `Ngrok.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String = "") -> Ngrok.Path {
        Ngrok.Path(
            Ngrok.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `a key made from a string is written as that string`() {
        let text = Swift.String(repeating: "k", count: 3)

        #expect(Ngrok.Key(text).description == text)
    }

    @Test
    func `a list is read with its next page and its moments`() async throws {
        let ngrok = Self.answering(
            .ok,
            #"{"keys":[{"id":"ak_1","created_at":"2024-05-01T10:00:00Z"}],"uri":"https://api.ngrok.com/api_keys","next_page_uri":null}"#
        )
        let list = try await ngrok.apiKeys.list(limit: "1")

        #expect(list.keys?.map(\.id) == ["ak_1"])
        #expect(list.nextPageUri == nil)
        #expect(list.keys?.first?.createdAt?.value?.description == "2024-05-01T10:00:00Z")
    }

    @Test
    func `a refusal carries ngrok's code and its words`() async throws {
        let ngrok = Self.answering(.init(429), #"{"error_code":"ERR_NGROK_226","status_code":429,"msg":"Too many requests"}"#)

        await #expect(throws: Ngrok.Failure.refused(.init(429), code: "ERR_NGROK_226", reason: "Too many requests")) {
            _ = try await ngrok.apiKeys("ak_1").get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Ngrok.Failure.refused(.badRequest, code: "ERR_NGROK_206", reason: "no")
        var response = HTTP.Router.Response(status: .ok)
        try Ngrok.Failure.refusal.serialize(failure, into: &response)

        #expect(try Ngrok.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a call that does not reach ngrok fails as unreachable`() async {
        struct Offline: Swift.Error {}
        let ngrok = Ngrok.Path(Ngrok.API(sending: { _ in throw Offline() }))

        await #expect(throws: Ngrok.Failure.unreachable) {
            _ = try await ngrok.apiKeys("ak_1").get()
        }
    }

    @Test
    func `a reply that is not the key asked for fails as unreadable`() async {
        let ngrok = Self.answering(.ok, "not JSON")

        await #expect(throws: Ngrok.Failure.unreadable) {
            _ = try await ngrok.apiKeys("ak_1").get()
        }
    }

    @Test
    func `a replacement sends the settings alone`() throws {
        let call = Ngrok.API.Call.edges(.tcp(.ipRestriction(.replace(.init(id: "edg_1", .init(enabled: true, ipPolicyIds: ["ipp_1"]))))))
        let request = try Ngrok.API.router.request(for: call)

        #expect(request.method == .put)
        #expect(request.target.reference == "/edges/tcp/edg_1/ip_restriction")
        #expect(Self.text(request.content) == #"{"enabled":true,"ip_policy_ids":["ipp_1"]}"#)
        #expect(try Ngrok.API.Laws.reads(call))
    }

    @Test
    func `a command to a tunnel session sends an empty object`() throws {
        let call = Ngrok.API.Call.tunnelSessions(.restart(.init(id: "ts_1", .init())))
        let request = try Ngrok.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/tunnel_sessions/ts_1/restart")
        #expect(Self.text(request.content) == "{}")
        #expect(try Ngrok.API.Laws.reads(call))
    }

    @Test(arguments: [
        (Ngrok.API.Call.edges(.https(.get(.init(id: "a")))), "/edges/https/a"),
        (Ngrok.API.Call.edges(.https(.routes(.get(.init(edgeId: "a", id: "b"))))), "/edges/https/a/routes/b"),
        (Ngrok.API.Call.edges(.https(.mutualTls(.get(.init(id: "a"))))), "/edges/https/a/mutual_tls"),
        (Ngrok.API.Call.eventSubscriptions(.sources(.list(.init(subscriptionId: "a")))), "/event_subscriptions/a/sources"),
        (Ngrok.API.Call.eventSubscriptions(.sources(.get(.init(subscriptionId: "a", type: "ip_policy_created.v0")))), "/event_subscriptions/a/sources/ip_policy_created.v0"),
    ])
    func `calls with similar addresses are each read back`(call: Ngrok.API.Call, reference: Swift.String) throws {
        #expect(try Ngrok.API.router.request(for: call).target.reference == reference)
        #expect(try Ngrok.API.Laws.reads(call))
    }
}

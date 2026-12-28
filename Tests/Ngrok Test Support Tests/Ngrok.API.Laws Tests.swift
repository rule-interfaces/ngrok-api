import Byte
import Ngrok
import Ngrok_Test_Support
import Testing

@Suite struct `Ngrok.API.Laws Tests` {}

extension `Ngrok.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Ngrok.API.Call = .apiKeys(.get(.init(id: "ak_1")))
        let api = Ngrok.API(sending: { request in
            guard request.target.reference == "/api_keys/ak_1" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"ak_1"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Ngrok.API.router.request(for: call).target.reference == "/api_keys/ak_1")
        #expect(try Ngrok.API.Laws.reads(call))
        #expect(try await Ngrok.Path(api).apiKeys("ak_1").get().id == "ak_1")
    }
}

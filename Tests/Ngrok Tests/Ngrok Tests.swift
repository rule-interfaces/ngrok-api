#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_9110
    import Ngrok
    import Ngrok_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Ngrok Tests` {}

    extension `Ngrok Tests` {
        @Test
        func `the client sends a whole request to ngrok, with the key and the version`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .created, headers: [], content: #"{"id":"ak_1","token":"t"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Ngrok.client(key: "key", over: network)

            let key = try await Ngrok.Path(Ngrok.API(over: client)).apiKeys.create(description: "build")
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.ngrok.com/api_keys")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer key"])
            #expect(request.headers[.init(unchecked: "ngrok-version")].map(\.text) == ["2"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"description":"build"}"#)
            #expect(key.token == "t")
        }
    }
#endif

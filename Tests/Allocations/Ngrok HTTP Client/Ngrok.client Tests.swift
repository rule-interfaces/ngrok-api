#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Ngrok
    import Ngrok_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Client with the key`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .init(200), headers: [], content: [])
            }
            let key: Ngrok.Key = "key"
            // CEILING: the origin, the two header fields and their values, and the client that holds each of them.
            Self.record("Ngrok.client(key:over:)", expected: 16) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Ngrok.client(key: key, over: network))
                } catch {}
            }
        }
    }
#endif

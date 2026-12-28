#if HTTPClient
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import Ngrok

    extension Ngrok {
        public static func client(key: Ngrok.Key, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: key.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return
                try client
                .origin(IETF.RFC.`3986`.URI(unchecked: "https://api.ngrok.com"))
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "ngrok-version"), value: .init(unchecked: "2")))
                .bearer(bearer)
        }
    }
#endif

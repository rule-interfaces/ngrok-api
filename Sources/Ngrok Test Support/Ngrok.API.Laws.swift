public import Ngrok

extension Ngrok.API {
    public enum Laws {}
}

extension Ngrok.API.Laws {
    public static func reads(_ call: Ngrok.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Ngrok.API.router)
    }
}

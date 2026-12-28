public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var countryCode: String?
        public var latLongRadiusKm: Int64?
        public var latitude: Double?
        public var longitude: Double?

        public init(countryCode: String? = nil, latLongRadiusKm: Int64? = nil, latitude: Double? = nil, longitude: Double? = nil) {
            self.countryCode = countryCode
            self.latLongRadiusKm = latLongRadiusKm
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}

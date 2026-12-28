public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointCircuitBreaker: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var errorThresholdPercentage: Double?
        public var numBuckets: Int64?
        public var rollingWindow: Int64?
        public var trippedDuration: Int64?
        public var volumeThreshold: Int64?

        public init(
            enabled: Bool? = nil,
            errorThresholdPercentage: Double? = nil,
            numBuckets: Int64? = nil,
            rollingWindow: Int64? = nil,
            trippedDuration: Int64? = nil,
            volumeThreshold: Int64? = nil
        ) {
            self.enabled = enabled
            self.errorThresholdPercentage = errorThresholdPercentage
            self.numBuckets = numBuckets
            self.rollingWindow = rollingWindow
            self.trippedDuration = trippedDuration
            self.volumeThreshold = volumeThreshold
        }
    }
}

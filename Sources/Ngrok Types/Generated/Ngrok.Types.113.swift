public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventTargetAzureLogsIngestion: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String
        public var dataCollectionRuleId: String
        public var dataCollectionStreamName: String
        public var logsIngestionUri: String
        public var tenantId: String

        public init(clientId: String, clientSecret: String, dataCollectionRuleId: String, dataCollectionStreamName: String, logsIngestionUri: String, tenantId: String) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.dataCollectionRuleId = dataCollectionRuleId
            self.dataCollectionStreamName = dataCollectionStreamName
            self.logsIngestionUri = logsIngestionUri
            self.tenantId = tenantId
        }
    }
}

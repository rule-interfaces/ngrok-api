public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventTarget: Hashable, Sendable, JSON.Coded {
        public var azureLogsIngestion: Ngrok.EventTargetAzureLogsIngestion?
        public var cloudwatchLogs: Ngrok.EventTargetCloudwatchLogs?
        public var datadog: Ngrok.EventTargetDatadog?
        public var firehose: Ngrok.EventTargetFirehose?
        public var kinesis: Ngrok.EventTargetKinesis?

        public init(
            azureLogsIngestion: Ngrok.EventTargetAzureLogsIngestion? = nil,
            cloudwatchLogs: Ngrok.EventTargetCloudwatchLogs? = nil,
            datadog: Ngrok.EventTargetDatadog? = nil,
            firehose: Ngrok.EventTargetFirehose? = nil,
            kinesis: Ngrok.EventTargetKinesis? = nil
        ) {
            self.azureLogsIngestion = azureLogsIngestion
            self.cloudwatchLogs = cloudwatchLogs
            self.datadog = datadog
            self.firehose = firehose
            self.kinesis = kinesis
        }
    }
}

public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Secret: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Ngrok.Ref?
        public var description: String?
        public var id: String?
        public var lastUpdatedBy: Ngrok.Ref?
        public var metadata: String?
        public var name: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uri: String?
        public var vault: Ngrok.Ref?
        public var vaultName: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Ngrok.Ref? = nil,
            description: String? = nil,
            id: String? = nil,
            lastUpdatedBy: Ngrok.Ref? = nil,
            metadata: String? = nil,
            name: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uri: String? = nil,
            vault: Ngrok.Ref? = nil,
            vaultName: String? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.id = id
            self.lastUpdatedBy = lastUpdatedBy
            self.metadata = metadata
            self.name = name
            self.updatedAt = updatedAt
            self.uri = uri
            self.vault = vault
            self.vaultName = vaultName
        }
    }
}

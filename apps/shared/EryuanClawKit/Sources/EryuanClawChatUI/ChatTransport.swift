import Foundation

public enum EryuanClawChatTransportEvent: Sendable {
    case health(ok: Bool)
    case tick
    case chat(EryuanClawChatEventPayload)
    case agent(EryuanClawAgentEventPayload)
    case seqGap
}

public protocol EryuanClawChatTransport: Sendable {
    func requestHistory(sessionKey: String) async throws -> EryuanClawChatHistoryPayload
    func sendMessage(
        sessionKey: String,
        message: String,
        thinking: String,
        idempotencyKey: String,
        attachments: [EryuanClawChatAttachmentPayload]) async throws -> EryuanClawChatSendResponse

    func abortRun(sessionKey: String, runId: String) async throws
    func listSessions(limit: Int?) async throws -> EryuanClawChatSessionsListResponse

    func requestHealth(timeoutMs: Int) async throws -> Bool
    func events() -> AsyncStream<EryuanClawChatTransportEvent>

    func setActiveSessionKey(_ sessionKey: String) async throws
}

extension EryuanClawChatTransport {
    public func setActiveSessionKey(_: String) async throws {}

    public func abortRun(sessionKey _: String, runId _: String) async throws {
        throw NSError(
            domain: "EryuanClawChatTransport",
            code: 0,
            userInfo: [NSLocalizedDescriptionKey: "chat.abort not supported by this transport"])
    }

    public func listSessions(limit _: Int?) async throws -> EryuanClawChatSessionsListResponse {
        throw NSError(
            domain: "EryuanClawChatTransport",
            code: 0,
            userInfo: [NSLocalizedDescriptionKey: "sessions.list not supported by this transport"])
    }
}

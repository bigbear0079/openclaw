import Foundation

public enum EryuanClawCameraCommand: String, Codable, Sendable {
    case list = "camera.list"
    case snap = "camera.snap"
    case clip = "camera.clip"
}

public enum EryuanClawCameraFacing: String, Codable, Sendable {
    case back
    case front
}

public enum EryuanClawCameraImageFormat: String, Codable, Sendable {
    case jpg
    case jpeg
}

public enum EryuanClawCameraVideoFormat: String, Codable, Sendable {
    case mp4
}

public struct EryuanClawCameraSnapParams: Codable, Sendable, Equatable {
    public var facing: EryuanClawCameraFacing?
    public var maxWidth: Int?
    public var quality: Double?
    public var format: EryuanClawCameraImageFormat?
    public var deviceId: String?
    public var delayMs: Int?

    public init(
        facing: EryuanClawCameraFacing? = nil,
        maxWidth: Int? = nil,
        quality: Double? = nil,
        format: EryuanClawCameraImageFormat? = nil,
        deviceId: String? = nil,
        delayMs: Int? = nil)
    {
        self.facing = facing
        self.maxWidth = maxWidth
        self.quality = quality
        self.format = format
        self.deviceId = deviceId
        self.delayMs = delayMs
    }
}

public struct EryuanClawCameraClipParams: Codable, Sendable, Equatable {
    public var facing: EryuanClawCameraFacing?
    public var durationMs: Int?
    public var includeAudio: Bool?
    public var format: EryuanClawCameraVideoFormat?
    public var deviceId: String?

    public init(
        facing: EryuanClawCameraFacing? = nil,
        durationMs: Int? = nil,
        includeAudio: Bool? = nil,
        format: EryuanClawCameraVideoFormat? = nil,
        deviceId: String? = nil)
    {
        self.facing = facing
        self.durationMs = durationMs
        self.includeAudio = includeAudio
        self.format = format
        self.deviceId = deviceId
    }
}

import Foundation

public enum EryuanClawDeviceCommand: String, Codable, Sendable {
    case status = "device.status"
    case info = "device.info"
}

public enum EryuanClawBatteryState: String, Codable, Sendable {
    case unknown
    case unplugged
    case charging
    case full
}

public enum EryuanClawThermalState: String, Codable, Sendable {
    case nominal
    case fair
    case serious
    case critical
}

public enum EryuanClawNetworkPathStatus: String, Codable, Sendable {
    case satisfied
    case unsatisfied
    case requiresConnection
}

public enum EryuanClawNetworkInterfaceType: String, Codable, Sendable {
    case wifi
    case cellular
    case wired
    case other
}

public struct EryuanClawBatteryStatusPayload: Codable, Sendable, Equatable {
    public var level: Double?
    public var state: EryuanClawBatteryState
    public var lowPowerModeEnabled: Bool

    public init(level: Double?, state: EryuanClawBatteryState, lowPowerModeEnabled: Bool) {
        self.level = level
        self.state = state
        self.lowPowerModeEnabled = lowPowerModeEnabled
    }
}

public struct EryuanClawThermalStatusPayload: Codable, Sendable, Equatable {
    public var state: EryuanClawThermalState

    public init(state: EryuanClawThermalState) {
        self.state = state
    }
}

public struct EryuanClawStorageStatusPayload: Codable, Sendable, Equatable {
    public var totalBytes: Int64
    public var freeBytes: Int64
    public var usedBytes: Int64

    public init(totalBytes: Int64, freeBytes: Int64, usedBytes: Int64) {
        self.totalBytes = totalBytes
        self.freeBytes = freeBytes
        self.usedBytes = usedBytes
    }
}

public struct EryuanClawNetworkStatusPayload: Codable, Sendable, Equatable {
    public var status: EryuanClawNetworkPathStatus
    public var isExpensive: Bool
    public var isConstrained: Bool
    public var interfaces: [EryuanClawNetworkInterfaceType]

    public init(
        status: EryuanClawNetworkPathStatus,
        isExpensive: Bool,
        isConstrained: Bool,
        interfaces: [EryuanClawNetworkInterfaceType])
    {
        self.status = status
        self.isExpensive = isExpensive
        self.isConstrained = isConstrained
        self.interfaces = interfaces
    }
}

public struct EryuanClawDeviceStatusPayload: Codable, Sendable, Equatable {
    public var battery: EryuanClawBatteryStatusPayload
    public var thermal: EryuanClawThermalStatusPayload
    public var storage: EryuanClawStorageStatusPayload
    public var network: EryuanClawNetworkStatusPayload
    public var uptimeSeconds: Double

    public init(
        battery: EryuanClawBatteryStatusPayload,
        thermal: EryuanClawThermalStatusPayload,
        storage: EryuanClawStorageStatusPayload,
        network: EryuanClawNetworkStatusPayload,
        uptimeSeconds: Double)
    {
        self.battery = battery
        self.thermal = thermal
        self.storage = storage
        self.network = network
        self.uptimeSeconds = uptimeSeconds
    }
}

public struct EryuanClawDeviceInfoPayload: Codable, Sendable, Equatable {
    public var deviceName: String
    public var modelIdentifier: String
    public var systemName: String
    public var systemVersion: String
    public var appVersion: String
    public var appBuild: String
    public var locale: String

    public init(
        deviceName: String,
        modelIdentifier: String,
        systemName: String,
        systemVersion: String,
        appVersion: String,
        appBuild: String,
        locale: String)
    {
        self.deviceName = deviceName
        self.modelIdentifier = modelIdentifier
        self.systemName = systemName
        self.systemVersion = systemVersion
        self.appVersion = appVersion
        self.appBuild = appBuild
        self.locale = locale
    }
}

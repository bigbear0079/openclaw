import CoreLocation
import Foundation
import EryuanClawKit
import UIKit

protocol CameraServicing: Sendable {
    func listDevices() async -> [CameraController.CameraDeviceInfo]
    func snap(params: EryuanClawCameraSnapParams) async throws -> (format: String, base64: String, width: Int, height: Int)
    func clip(params: EryuanClawCameraClipParams) async throws -> (format: String, base64: String, durationMs: Int, hasAudio: Bool)
}

protocol ScreenRecordingServicing: Sendable {
    func record(
        screenIndex: Int?,
        durationMs: Int?,
        fps: Double?,
        includeAudio: Bool?,
        outPath: String?) async throws -> String
}

@MainActor
protocol LocationServicing: Sendable {
    func authorizationStatus() -> CLAuthorizationStatus
    func accuracyAuthorization() -> CLAccuracyAuthorization
    func ensureAuthorization(mode: EryuanClawLocationMode) async -> CLAuthorizationStatus
    func currentLocation(
        params: EryuanClawLocationGetParams,
        desiredAccuracy: EryuanClawLocationAccuracy,
        maxAgeMs: Int?,
        timeoutMs: Int?) async throws -> CLLocation
    func startLocationUpdates(
        desiredAccuracy: EryuanClawLocationAccuracy,
        significantChangesOnly: Bool) -> AsyncStream<CLLocation>
    func stopLocationUpdates()
    func startMonitoringSignificantLocationChanges(onUpdate: @escaping @Sendable (CLLocation) -> Void)
    func stopMonitoringSignificantLocationChanges()
}

protocol DeviceStatusServicing: Sendable {
    func status() async throws -> EryuanClawDeviceStatusPayload
    func info() -> EryuanClawDeviceInfoPayload
}

protocol PhotosServicing: Sendable {
    func latest(params: EryuanClawPhotosLatestParams) async throws -> EryuanClawPhotosLatestPayload
}

protocol ContactsServicing: Sendable {
    func search(params: EryuanClawContactsSearchParams) async throws -> EryuanClawContactsSearchPayload
    func add(params: EryuanClawContactsAddParams) async throws -> EryuanClawContactsAddPayload
}

protocol CalendarServicing: Sendable {
    func events(params: EryuanClawCalendarEventsParams) async throws -> EryuanClawCalendarEventsPayload
    func add(params: EryuanClawCalendarAddParams) async throws -> EryuanClawCalendarAddPayload
}

protocol RemindersServicing: Sendable {
    func list(params: EryuanClawRemindersListParams) async throws -> EryuanClawRemindersListPayload
    func add(params: EryuanClawRemindersAddParams) async throws -> EryuanClawRemindersAddPayload
}

protocol MotionServicing: Sendable {
    func activities(params: EryuanClawMotionActivityParams) async throws -> EryuanClawMotionActivityPayload
    func pedometer(params: EryuanClawPedometerParams) async throws -> EryuanClawPedometerPayload
}

struct WatchMessagingStatus: Sendable, Equatable {
    var supported: Bool
    var paired: Bool
    var appInstalled: Bool
    var reachable: Bool
    var activationState: String
}

struct WatchQuickReplyEvent: Sendable, Equatable {
    var replyId: String
    var promptId: String
    var actionId: String
    var actionLabel: String?
    var sessionKey: String?
    var note: String?
    var sentAtMs: Int?
    var transport: String
}

struct WatchNotificationSendResult: Sendable, Equatable {
    var deliveredImmediately: Bool
    var queuedForDelivery: Bool
    var transport: String
}

protocol WatchMessagingServicing: AnyObject, Sendable {
    func status() async -> WatchMessagingStatus
    func setReplyHandler(_ handler: (@Sendable (WatchQuickReplyEvent) -> Void)?)
    func sendNotification(
        id: String,
        params: EryuanClawWatchNotifyParams) async throws -> WatchNotificationSendResult
}

extension CameraController: CameraServicing {}
extension ScreenRecordService: ScreenRecordingServicing {}
extension LocationService: LocationServicing {}

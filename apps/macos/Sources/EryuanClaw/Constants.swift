import Foundation

// Stable identifier used for both the macOS LaunchAgent label and Nix-managed defaults suite.
// nix-eryuanclaw writes app defaults into this suite to survive app bundle identifier churn.
let launchdLabel = "ai.eryuanclaw.mac"
let gatewayLaunchdLabel = "ai.eryuanclaw.gateway"
let onboardingVersionKey = "eryuanclaw.onboardingVersion"
let onboardingSeenKey = "eryuanclaw.onboardingSeen"
let currentOnboardingVersion = 7
let pauseDefaultsKey = "eryuanclaw.pauseEnabled"
let iconAnimationsEnabledKey = "eryuanclaw.iconAnimationsEnabled"
let swabbleEnabledKey = "eryuanclaw.swabbleEnabled"
let swabbleTriggersKey = "eryuanclaw.swabbleTriggers"
let voiceWakeTriggerChimeKey = "eryuanclaw.voiceWakeTriggerChime"
let voiceWakeSendChimeKey = "eryuanclaw.voiceWakeSendChime"
let showDockIconKey = "eryuanclaw.showDockIcon"
let defaultVoiceWakeTriggers = ["eryuanclaw"]
let voiceWakeMaxWords = 32
let voiceWakeMaxWordLength = 64
let voiceWakeMicKey = "eryuanclaw.voiceWakeMicID"
let voiceWakeMicNameKey = "eryuanclaw.voiceWakeMicName"
let voiceWakeLocaleKey = "eryuanclaw.voiceWakeLocaleID"
let voiceWakeAdditionalLocalesKey = "eryuanclaw.voiceWakeAdditionalLocaleIDs"
let voicePushToTalkEnabledKey = "eryuanclaw.voicePushToTalkEnabled"
let talkEnabledKey = "eryuanclaw.talkEnabled"
let iconOverrideKey = "eryuanclaw.iconOverride"
let connectionModeKey = "eryuanclaw.connectionMode"
let remoteTargetKey = "eryuanclaw.remoteTarget"
let remoteIdentityKey = "eryuanclaw.remoteIdentity"
let remoteProjectRootKey = "eryuanclaw.remoteProjectRoot"
let remoteCliPathKey = "eryuanclaw.remoteCliPath"
let canvasEnabledKey = "eryuanclaw.canvasEnabled"
let cameraEnabledKey = "eryuanclaw.cameraEnabled"
let systemRunPolicyKey = "eryuanclaw.systemRunPolicy"
let systemRunAllowlistKey = "eryuanclaw.systemRunAllowlist"
let systemRunEnabledKey = "eryuanclaw.systemRunEnabled"
let locationModeKey = "eryuanclaw.locationMode"
let locationPreciseKey = "eryuanclaw.locationPreciseEnabled"
let peekabooBridgeEnabledKey = "eryuanclaw.peekabooBridgeEnabled"
let deepLinkKeyKey = "eryuanclaw.deepLinkKey"
let modelCatalogPathKey = "eryuanclaw.modelCatalogPath"
let modelCatalogReloadKey = "eryuanclaw.modelCatalogReload"
let cliInstallPromptedVersionKey = "eryuanclaw.cliInstallPromptedVersion"
let heartbeatsEnabledKey = "eryuanclaw.heartbeatsEnabled"
let debugPaneEnabledKey = "eryuanclaw.debugPaneEnabled"
let debugFileLogEnabledKey = "eryuanclaw.debug.fileLogEnabled"
let appLogLevelKey = "eryuanclaw.debug.appLogLevel"
let voiceWakeSupported: Bool = ProcessInfo.processInfo.operatingSystemVersion.majorVersion >= 26

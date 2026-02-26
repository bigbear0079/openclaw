import Foundation

public enum EryuanClawRemindersCommand: String, Codable, Sendable {
    case list = "reminders.list"
    case add = "reminders.add"
}

public enum EryuanClawReminderStatusFilter: String, Codable, Sendable {
    case incomplete
    case completed
    case all
}

public struct EryuanClawRemindersListParams: Codable, Sendable, Equatable {
    public var status: EryuanClawReminderStatusFilter?
    public var limit: Int?

    public init(status: EryuanClawReminderStatusFilter? = nil, limit: Int? = nil) {
        self.status = status
        self.limit = limit
    }
}

public struct EryuanClawRemindersAddParams: Codable, Sendable, Equatable {
    public var title: String
    public var dueISO: String?
    public var notes: String?
    public var listId: String?
    public var listName: String?

    public init(
        title: String,
        dueISO: String? = nil,
        notes: String? = nil,
        listId: String? = nil,
        listName: String? = nil)
    {
        self.title = title
        self.dueISO = dueISO
        self.notes = notes
        self.listId = listId
        self.listName = listName
    }
}

public struct EryuanClawReminderPayload: Codable, Sendable, Equatable {
    public var identifier: String
    public var title: String
    public var dueISO: String?
    public var completed: Bool
    public var listName: String?

    public init(
        identifier: String,
        title: String,
        dueISO: String? = nil,
        completed: Bool,
        listName: String? = nil)
    {
        self.identifier = identifier
        self.title = title
        self.dueISO = dueISO
        self.completed = completed
        self.listName = listName
    }
}

public struct EryuanClawRemindersListPayload: Codable, Sendable, Equatable {
    public var reminders: [EryuanClawReminderPayload]

    public init(reminders: [EryuanClawReminderPayload]) {
        self.reminders = reminders
    }
}

public struct EryuanClawRemindersAddPayload: Codable, Sendable, Equatable {
    public var reminder: EryuanClawReminderPayload

    public init(reminder: EryuanClawReminderPayload) {
        self.reminder = reminder
    }
}

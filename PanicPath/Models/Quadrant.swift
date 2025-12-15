@preconcurrency import SwiftUI

enum Quadrant: String, Codable, CaseIterable, Sendable {
    case doNow
    case plan
    case delegate
    case delete
    
    var title: String {
        switch self {
        case .doNow: return "DO NOW"
        case .plan: return "PLAN"
        case .delegate: return "DELEGATE"
        case .delete: return "DELETE"
        }
    }
    
    var subtitle: String {
        switch self {
        case .doNow: return "Urgent & Important"
        case .plan: return "Not Urgent & Important"
        case .delegate: return "Urgent & Not Important"
        case .delete: return "Not Urgent & Not Important"
        }
    }
    
    var color: Color {
        switch self {
        case .doNow: return AppColor.red500
        case .plan: return AppColor.green500
        case .delegate: return AppColor.yellow500
        case .delete: return AppColor.blue500
        }
    }
}


import Foundation

struct User: Identifiable, Codable {
    let id: Int
    var username: String
    var email: String
    var role: UserRole
    var createdAt: Date?
}

enum UserRole: String, Codable {
    case owner
    case foodie
}

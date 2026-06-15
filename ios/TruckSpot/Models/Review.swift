import Foundation

struct Review: Identifiable, Codable {
    let id: Int
    let truckId: Int
    let userId: Int
    var rating: Int // 1-5 stars
    var comment: String?
    let createdAt: Date
    
    // UI helper
    var userName: String?
}

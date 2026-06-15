import Foundation

struct Ad: Identifiable, Codable {
    let id: Int
    let truckId: Int
    var title: String
    var content: String?
    var imageUrl: String?
    var startDate: Date?
    var endDate: Date?
    var active: Bool
}

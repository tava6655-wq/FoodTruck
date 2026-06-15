import Foundation

struct Photo: Identifiable, Codable {
    let id: Int
    let truckId: Int
    let url: String
    var caption: String?
    let createdAt: Date
}

import Foundation

struct MenuItem: Identifiable, Codable {
    let id: Int
    let truckId: Int
    var name: String
    var description: String?
    var price: Double?
    var photoUrl: String?
}

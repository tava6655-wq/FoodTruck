import Foundation
import CoreLocation

struct FoodTruck: Identifiable, Codable {
    let id: Int
    var ownerId: Int
    var name: String
    var description: String?
    var category: String?
    var latitude: Double?
    var longitude: Double?
    var address: String?
    var phone: String?
    var website: String?
    var rating: Double? // Calculated or from API
    var reviewCount: Int? // Calculated or from API
    var imageURL: String?
    
    var coordinate: CLLocationCoordinate2D? {
        if let lat = latitude, let lon = longitude {
            return CLLocationCoordinate2D(latitude: lat, longitude: lon)
        }
        return nil
    }
}

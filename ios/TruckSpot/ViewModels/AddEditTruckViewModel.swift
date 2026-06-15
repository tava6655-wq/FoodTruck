import Foundation
import Combine

class AddEditTruckViewModel: ObservableObject {
    @Published var name: String = ""
    @Published var category: String = ""
    @Published var description: String = ""
    @Published var address: String = ""
    @Published var phone: String = ""
    @Published var website: String = ""
    @Published var coordinate: CLLocationCoordinate2D?
    @Published var isSaving = false
    
    let isEditing: Bool
    private let truckId: Int?
    private let networkService: NetworkServiceProtocol
    
    init(truck: FoodTruck? = nil, networkService: NetworkServiceProtocol = NetworkService()) {
        self.networkService = networkService
        if let truck = truck {
            self.isEditing = true
            self.truckId = truck.id
            self.name = truck.name
            self.category = truck.category ?? ""
            self.description = truck.description ?? ""
            self.address = truck.address ?? ""
            self.phone = truck.phone ?? ""
            self.website = truck.website ?? ""
            self.coordinate = truck.coordinate
        } else {
            self.isEditing = false
            self.truckId = nil
        }
    }
    
    func save(completion: @escaping (Bool) -> Void) {
        isSaving = true
        // In a real app, call API
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.isSaving = false
            completion(true)
        }
    }
}

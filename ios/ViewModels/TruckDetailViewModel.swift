import Foundation
import Combine

class TruckDetailViewModel: ObservableObject {
    @Published var truck: FoodTruck
    @Published var menuItems: [MenuItem] = []
    @Published var reviews: [Review] = []
    @Published var photos: [Photo] = []
    @Published var isPinned = false
    @Published var isLoading = false
    
    private let truckService = TruckService()
    private let favoriteService = FavoriteService()
    
    init(truck: FoodTruck) {
        self.truck = truck
        fetchDetails()
    }
    
    func fetchDetails() {
        isLoading = true
        Task {
            do {
                let updatedTruck = try await truckService.fetchTruckDetails(id: truck.id)
                let fetchedMenu = try await truckService.fetchTruckMenu(id: truck.id)
                let fetchedReviews = try await truckService.fetchTruckReviews(id: truck.id)
                let fetchedPhotos = try await truckService.fetchTruckPhotos(id: truck.id)
                
                await MainActor.run {
                    self.truck = updatedTruck
                    self.menuItems = fetchedMenu
                    self.reviews = fetchedReviews
                    self.photos = fetchedPhotos
                    self.isLoading = false
                }
            } catch {
                print("Failed to fetch truck details: \(error)")
                await MainActor.run {
                    self.isLoading = false
                }
            }
        }
    }
    
    func togglePin() {
        Task {
            do {
                if isPinned {
                    try await favoriteService.unpinTruck(id: truck.id)
                } else {
                    try await favoriteService.pinTruck(id: truck.id)
                }
                await MainActor.run {
                    self.isPinned.toggle()
                }
            } catch {
                print("Failed to toggle pin: \(error)")
            }
        }
    }
}

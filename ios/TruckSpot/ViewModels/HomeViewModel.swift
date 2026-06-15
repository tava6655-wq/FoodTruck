import Foundation
import Combine

class HomeViewModel: ObservableObject {
    @Published var trucks: [FoodTruck] = []
    @Published var isLoading = false
    
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol = NetworkService()) {
        self.networkService = networkService
        fetchTrucks()
    }
    
    func fetchTrucks() {
        isLoading = true
        Task {
            do {
                let fetchedTrucks = try await networkService.fetch([FoodTruck].self, from: "/trucks")
                DispatchQueue.main.async {
                    self.trucks = fetchedTrucks
                    self.isLoading = false
                }
            } catch {
                print("Failed to fetch trucks: \(error)")
                DispatchQueue.main.async {
                    self.isLoading = false
                }
            }
        }
    }
}

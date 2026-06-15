import Foundation

protocol FavoriteServiceProtocol {
    func pinTruck(id: Int) async throws
    func unpinTruck(id: Int) async throws
    func fetchFavorites(userId: Int) async throws -> [FoodTruck]
}

class FavoriteService: FavoriteServiceProtocol {
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol = NetworkService()) {
        self.networkService = networkService
    }
    
    func pinTruck(id: Int) async throws {
        _ = try await networkService.post(["truck_id": id], to: "/trucks/\(id)/pin")
    }
    
    func unpinTruck(id: Int) async throws {
        try await networkService.delete(from: "/trucks/\(id)/pin")
    }
    
    func fetchFavorites(userId: Int) async throws -> [FoodTruck] {
        return try await networkService.fetch([FoodTruck].self, from: "/users/\(userId)/pins")
    }
}

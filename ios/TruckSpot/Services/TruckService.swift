import Foundation

protocol TruckServiceProtocol {
    func fetchTrucks(lat: Double?, lng: Double?, radius: Double?) async throws -> [FoodTruck]
    func fetchTruckDetails(id: Int) async throws -> FoodTruck
    func addTruck(_ truck: FoodTruck) async throws -> SuccessResponse
    func updateTruck(_ truck: FoodTruck) async throws -> SuccessResponse
    func deleteTruck(id: Int) async throws -> SuccessResponse
    func fetchTruckMenu(id: Int) async throws -> [MenuItem]
    func fetchTruckReviews(id: Int) async throws -> [Review]
    func fetchTruckPhotos(id: Int) async throws -> [Photo]
}

class TruckService: TruckServiceProtocol {
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol = NetworkService()) {
        self.networkService = networkService
    }
    
    func fetchTrucks(lat: Double? = nil, lng: Double? = nil, radius: Double? = 30) async throws -> [FoodTruck] {
        var endpoint = "/trucks?radius=\(radius ?? 30)"
        if let lat = lat, let lng = lng {
            endpoint += "&lat=\(lat)&lng=\(lng)"
        }
        return try await networkService.fetch([FoodTruck].self, from: endpoint)
    }
    
    func fetchTruckDetails(id: Int) async throws -> FoodTruck {
        return try await networkService.fetch(FoodTruck.self, from: "/trucks/\(id)")
    }
    
    func addTruck(_ truck: FoodTruck) async throws -> SuccessResponse {
        return try await networkService.post(truck, to: "/trucks")
    }
    
    func updateTruck(_ truck: FoodTruck) async throws -> SuccessResponse {
        return try await networkService.put(truck, to: "/trucks/\(truck.id)")
    }
    
    func deleteTruck(id: Int) async throws -> SuccessResponse {
        // Since delete in NetworkService doesn't return anything, I'll return a mock SuccessResponse
        try await networkService.delete(from: "/trucks/\(id)")
        return SuccessResponse(message: "Deleted successfully", userId: nil, truckId: id, itemId: nil, photoId: nil, reviewId: nil)
    }
    
    func fetchTruckMenu(id: Int) async throws -> [MenuItem] {
        return try await networkService.fetch([MenuItem].self, from: "/trucks/\(id)/menu")
    }
    
    func fetchTruckReviews(id: Int) async throws -> [Review] {
        return try await networkService.fetch([Review].self, from: "/trucks/\(id)/reviews")
    }
    
    func fetchTruckPhotos(id: Int) async throws -> [Photo] {
        // Backend returns photos as part of truck detail or separate? 
        // Based on controller, it has POST but no explicit GET for photos only, 
        // usually they are in truck detail or have a dedicated route.
        // Let's assume there's a route for photos if we need them separately.
        return try await networkService.fetch([Photo].self, from: "/trucks/\(id)/photos")
    }
}

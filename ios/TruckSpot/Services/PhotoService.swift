import Foundation

protocol PhotoServiceProtocol {
    func fetchPhotos(truckId: Int) async throws -> [Photo]
    func uploadPhoto(truckId: Int, imageURL: String, caption: String?) async throws -> Photo
}

class PhotoService: PhotoServiceProtocol {
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol = NetworkService()) {
        self.networkService = networkService
    }
    
    func fetchPhotos(truckId: Int) async throws -> [Photo] {
        return try await networkService.fetch([Photo].self, from: "/api/trucks/\(truckId)/photos")
    }
    
    func uploadPhoto(truckId: Int, imageURL: String, caption: String?) async throws -> Photo {
        let body: [String: String] = [
            "url": imageURL,
            "caption": caption ?? ""
        ]
        return try await networkService.post(body, to: "/api/trucks/\(truckId)/photos")
    }
}

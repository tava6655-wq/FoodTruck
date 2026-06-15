import Foundation

protocol ReviewServiceProtocol {
    func fetchReviews(truckId: Int) async throws -> [Review]
    func addReview(_ review: Review) async throws -> SuccessResponse
}

class ReviewService: ReviewServiceProtocol {
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol = NetworkService()) {
        self.networkService = networkService
    }
    
    func fetchReviews(truckId: Int) async throws -> [Review] {
        return try await networkService.fetch([Review].self, from: "/trucks/\(truckId)/reviews")
    }
    
    func addReview(_ review: Review) async throws -> SuccessResponse {
        return try await networkService.post(review, to: "/trucks/\(review.truckId)/reviews")
    }
}

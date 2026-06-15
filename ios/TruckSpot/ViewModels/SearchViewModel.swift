import Foundation
import Combine

class SearchViewModel: ObservableObject {
    @Published var searchResults: [FoodTruck] = []
    
    func search(query: String) {
        if query.isEmpty {
            searchResults = []
            return
        }
        
        Task {
            do {
                // Assuming backend has a search endpoint or we filter locally for now
                let allTrucks = try await NetworkService().fetch([FoodTruck].self, from: "/trucks")
                DispatchQueue.main.async {
                    self.searchResults = allTrucks.filter { 
                        $0.name.lowercased().contains(query.lowercased()) || 
                        ($0.category?.lowercased().contains(query.lowercased()) ?? false)
                    }
                }
            } catch {
                print("Search failed: \(error)")
            }
        }
    }
}

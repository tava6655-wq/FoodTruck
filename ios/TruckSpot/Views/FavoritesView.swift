import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var authService: AuthService
    @State private var favorites: [FoodTruck] = []
    @State private var isLoading = false
    
    private let favoriteService = FavoriteService()
    
    var body: some View {
        NavigationView {
            Group {
                if isLoading {
                    ProgressView()
                } else if favorites.isEmpty {
                    VStack {
                        Image(systemName: "pin.slash")
                            .font(.system(size: 50))
                            .foregroundColor(.gray)
                        Text("No favorite food trucks yet.")
                            .foregroundColor(.gray)
                            .padding()
                    }
                } else {
                    List(favorites) { truck in
                        NavigationLink(destination: TruckDetailView(viewModel: TruckDetailViewModel(truck: truck))) {
                            TruckRow(truck: truck)
                        }
                    }
                }
            }
            .navigationTitle("Favorites")
            .onAppear(perform: fetchFavorites)
        }
    }
    
    func fetchFavorites() {
        isLoading = true
        Task {
            do {
                let fetchedFavorites = try await favoriteService.fetchFavorites()
                await MainActor.run {
                    self.favorites = fetchedFavorites
                    self.isLoading = false
                }
            } catch {
                print("Failed to fetch favorites: \(error)")
                await MainActor.run {
                    self.isLoading = false
                }
            }
        }
    }
}

import SwiftUI

@main
struct TruckSpotApp: App {
    @StateObject private var locationService = LocationService()
    @StateObject private var authService = AuthService()
    
    var body: some Scene {
        WindowGroup {
            Group {
                if authService.isAuthenticated {
                    MainTabView()
                } else {
                    LoginView()
                }
            }
            .environmentObject(locationService)
            .environmentObject(authService)
        }
    }
}

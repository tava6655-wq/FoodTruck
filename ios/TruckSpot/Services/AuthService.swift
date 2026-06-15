import Foundation
import Combine

struct LoginResponse: Codable {
    let token: String
    let user: User
}

struct SignupResponse: Codable {
    let message: String
    let userId: Int
}

class AuthService: ObservableObject {
    @Published var currentUser: User?
    @Published var isAuthenticated = false
    
    private let networkService: NetworkServiceProtocol
    private let tokenKey = "authToken"
    private let userKey = "authUser"
    
    init(networkService: NetworkServiceProtocol = NetworkService()) {
        self.networkService = networkService
        checkAuthStatus()
    }
    
    func checkAuthStatus() {
        if let _ = UserDefaults.standard.string(forKey: tokenKey),
           let userData = UserDefaults.standard.data(forKey: userKey) {
            do {
                let decoder = JSONDecoder()
                self.currentUser = try decoder.decode(User.self, from: userData)
                self.isAuthenticated = true
            } catch {
                logout()
            }
        }
    }
    
    func login(username: String, password: [String: String]) async throws {
        let body = ["username": username, "password": password["password"] ?? ""]
        let response: LoginResponse = try await networkService.post(body, to: "/auth/login")
        
        await MainActor.run {
            saveSession(token: response.token, user: response.user)
        }
    }
    
    func signup(username: String, email: String, password: [String: String], role: UserRole) async throws {
        let body: [String: AnyEncodable] = [
            "username": AnyEncodable(username),
            "email": AnyEncodable(email),
            "password": AnyEncodable(password["password"] ?? ""),
            "role": AnyEncodable(role.rawValue)
        ]
        let _: SignupResponse = try await networkService.post(body, to: "/auth/signup")
        // After signup, we might want to auto-login or redirect to login
    }
    
    func logout() {
        UserDefaults.standard.removeObject(forKey: tokenKey)
        UserDefaults.standard.removeObject(forKey: userKey)
        self.currentUser = nil
        self.isAuthenticated = false
    }
    
    private func saveSession(token: String, user: User) {
        UserDefaults.standard.set(token, forKey: tokenKey)
        do {
            let encoder = JSONEncoder()
            let userData = try encoder.encode(user)
            UserDefaults.standard.set(userData, forKey: userKey)
            self.currentUser = user
            self.isAuthenticated = true
        } catch {
            print("Failed to encode user: \(error)")
        }
    }
}

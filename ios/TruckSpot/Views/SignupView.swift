import SwiftUI

struct SignupView: View {
    @EnvironmentObject var authService: AuthService
    @Environment(\.presentationMode) var presentationMode
    
    @State private var username = ""
    @State private var email = ""
    @State private var password = ""
    @State private var role: UserRole = .foodie
    @State private var isLoading = false
    @State private var errorMessage: String?
    @State private var signupSuccess = false
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Create Account")
                .font(.largeTitle)
                .bold()
                .padding(.bottom, 30)
            
            VStack(alignment: .leading) {
                TextField("Username", text: $username)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .autocapitalization(.none)
                
                TextField("Email", text: $email)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .autocapitalization(.none)
                    .keyboardType(.emailAddress)
                
                SecureField("Password", text: $password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                
                Picker("I am a:", selection: $role) {
                    Text("Foodie").tag(UserRole.foodie)
                    Text("Truck Owner").tag(UserRole.owner)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding(.top)
            }
            .padding(.horizontal)
            
            if let error = errorMessage {
                Text(error)
                    .foregroundColor(.errorRed)
                    .font(.caption)
            }
            
            Button(action: signup) {
                if isLoading {
                    ProgressView()
                } else {
                    Text("Sign Up")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.primaryOrange)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
            .padding(.horizontal)
            .disabled(isLoading)
            
            Button(action: { presentationMode.wrappedValue.dismiss() }) {
                Text("Already have an account? Login")
                    .foregroundColor(.secondaryBlue)
            }
            
            Spacer()
        }
        .padding()
        .alert(isPresented: $signupSuccess) {
            Alert(
                title: Text("Success"),
                message: Text("Account created! Please login."),
                dismissButton: .default(Text("OK")) {
                    presentationMode.wrappedValue.dismiss()
                }
            )
        }
    }
    
    func signup() {
        guard !username.isEmpty, !email.isEmpty, !password.isEmpty else {
            errorMessage = "Please fill in all fields"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                try await authService.signup(username: username, email: email, password: ["password": password], role: role)
                signupSuccess = true
                isLoading = false
            } catch {
                errorMessage = "Signup failed: \(error.localizedDescription)"
                isLoading = false
            }
        }
    }
}

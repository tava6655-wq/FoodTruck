import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var authService: AuthService
    @State private var name = ""
    @State private var email = ""
    @State private var isEditing = false
    
    var body: some View {
        NavigationView {
            VStack {
                if let user = authService.currentUser {
                    List {
                        Section(header: Text("Account Information")) {
                            HStack {
                                Text("Username")
                                Spacer()
                                Text(user.username)
                                    .foregroundColor(.secondary)
                            }
                            
                            HStack {
                                Text("Email")
                                Spacer()
                                if isEditing {
                                    TextField("Email", text: $email)
                                        .multilineTextAlignment(.trailing)
                                } else {
                                    Text(user.email)
                                        .foregroundColor(.secondary)
                                }
                            }
                            
                            HStack {
                                Text("Role")
                                Spacer()
                                Text(user.role.rawValue.capitalized)
                                    .foregroundColor(.secondary)
                            }
                        }
                        
                        Section {
                            Button(action: {
                                if isEditing {
                                    updateProfile()
                                }
                                isEditing.toggle()
                            }) {
                                Text(isEditing ? "Save Changes" : "Edit Profile")
                                    .frame(maxWidth: .infinity)
                                    .foregroundColor(.blue)
                            }
                        }
                        
                        Section {
                            Button(action: {
                                authService.logout()
                            }) {
                                Text("Logout")
                                    .frame(maxWidth: .infinity)
                                    .foregroundColor(.red)
                            }
                        }
                    }
                    .listStyle(InsetGroupedListStyle())
                } else {
                    Text("Not logged in")
                }
            }
            .navigationTitle("Profile")
            .onAppear {
                if let user = authService.currentUser {
                    name = user.username
                    email = user.email
                }
            }
        }
    }
    
    func updateProfile() {
        // Implement profile update logic here
        // Call backend API
    }
}

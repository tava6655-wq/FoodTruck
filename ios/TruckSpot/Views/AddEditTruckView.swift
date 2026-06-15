import SwiftUI

struct AddEditTruckView: View {
    @ObservedObject var viewModel: AddEditTruckViewModel
    @Environment(\.presentationMode) var presentationMode
    
    @State private var showingLocationPicker = false
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Basic Info")) {
                    TextField("Truck Name", text: $viewModel.name)
                    TextField("Category", text: $viewModel.category)
                    TextField("Description", text: $viewModel.description)
                }
                
                Section(header: Text("Contact & Location")) {
                    TextField("Address", text: $viewModel.address)
                    TextField("Phone", text: $viewModel.phone)
                    TextField("Website", text: $viewModel.website)
                    
                    Button(action: { showingLocationPicker = true }) {
                        HStack {
                            Text("Pick Location on Map")
                            Spacer()
                            if let coord = viewModel.coordinate {
                                Text(String(format: "%.4f, %.4f", coord.latitude, coord.longitude))
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }
                
                Section {
                    Button(action: saveTruck) {
                        if viewModel.isSaving {
                            ProgressView()
                        } else {
                            Text("Save Truck")
                        }
                    }
                    .disabled(viewModel.isSaving)
                }
            }
            .navigationTitle(viewModel.isEditing ? "Edit Truck" : "Add Truck")
            .sheet(isPresented: $showingLocationPicker) {
                LocationPickerView(coordinate: $viewModel.coordinate)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
        }
    }
    
    func saveTruck() {
        viewModel.save { success in
            if success {
                presentationMode.wrappedValue.dismiss()
            }
        }
    }
}

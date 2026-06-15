import SwiftUI
import MapKit

struct HomeView: View {
    @EnvironmentObject var locationService: LocationService
    @StateObject private var viewModel = HomeViewModel()
    
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.3349, longitude: -122.009020),
        span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
    )
    
    @State private var showingAddTruck = false
    @State private var selectedTruck: FoodTruck?
    
    var body: some View {
        NavigationView {
            ZStack(alignment: .top) {
                Map(coordinateRegion: $region, showsUserLocation: true, annotationItems: viewModel.trucks) { truck in
                    MapAnnotation(coordinate: truck.coordinate ?? CLLocationCoordinate2D(latitude: 0, longitude: 0)) {
                        TruckAnnotationView(truck: truck)
                            .onTapGesture {
                                selectedTruck = truck
                            }
                    }
                }
                .ignoresSafeArea(edges: .top)
                
                VStack {
                    AdBannerView(placement: .top)
                        .padding(.top)
                    
                    Spacer()
                    
                    AdBannerView(placement: .bottom)
                        .padding(.bottom)
                }
            }
            .navigationTitle("Find Food Trucks")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddTruck = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddTruck) {
                AddEditTruckView(viewModel: AddEditTruckViewModel())
            }
            .background(
                NavigationLink(
                    destination: selectedTruck.map { TruckDetailView(viewModel: TruckDetailViewModel(truck: $0)) },
                    isActive: Binding(
                        get: { selectedTruck != nil },
                        set: { if !$0 { selectedTruck = nil } }
                    )
                ) {
                    EmptyView()
                }
            )
            .onAppear {
                locationService.requestLocation()
            }
        }
    }
}

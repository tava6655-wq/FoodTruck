import SwiftUI

struct TruckDetailView: View {
    @ObservedObject var viewModel: TruckDetailViewModel
    
    @State private var showingEditTruck = false
    @State private var isPinned = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Header Photo
                ZStack(alignment: .bottomTrailing) {
                    if let firstPhoto = viewModel.photos.first {
                        // In a real app, use AsyncImage
                        Color.primaryOrange.frame(height: 200)
                            .overlay(Text("Photo Placeholder").foregroundColor(.white))
                    } else {
                        Color.textLight.frame(height: 200)
                    }
                    
                    NavigationLink(destination: PhotoGalleryView(photos: viewModel.photos)) {
                        Text("View All Photos")
                            .font(.caption)
                            .padding(8)
                            .background(Color.black.opacity(0.6))
                            .foregroundColor(.white)
                            .cornerRadius(8)
                            .padding(8)
                    }
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text(viewModel.truck.name)
                            .font(.largeTitle)
                            .bold()
                        Spacer()
                        
                        Button(action: { viewModel.togglePin() }) {
                            Image(systemName: viewModel.isPinned ? "pin.fill" : "pin")
                                .foregroundColor(.secondaryBlue)
                        }
                        
                        Button(action: { showingEditTruck = true }) {
                            Image(systemName: "pencil")
                        }
                    }
                    
                    if let category = viewModel.truck.category {
                        Text(category)
                            .font(.headline)
                            .foregroundColor(.textLight)
                    }
                    
                    HStack {
                        Image(systemName: "star.fill")
                            .foregroundColor(.accentYellow)
                        Text(String(format: "%.1f", viewModel.truck.rating ?? 0))
                        Text("(\(viewModel.truck.reviewCount ?? 0) reviews)")
                            .foregroundColor(.textLight)
                    }
                    
                    if let description = viewModel.truck.description {
                        Text(description)
                            .padding(.vertical, 8)
                    }
                    
                    if let address = viewModel.truck.address {
                        Label(address, systemImage: "mappin.and.ellipse")
                            .font(.subheadline)
                    }
                }
                .padding(.horizontal)
                
                Divider()
                
                // Menu Section
                VStack(alignment: .leading, spacing: 12) {
                    Text("Menu")
                        .font(.title2)
                        .bold()
                    
                    ForEach(viewModel.menuItems) { item in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(item.name).font(.headline)
                                if let desc = item.description {
                                    Text(desc).font(.caption).foregroundColor(.secondary)
                                }
                            }
                            Spacer()
                            Text(String(format: "$%.2f", item.price ?? 0))
                                .font(.body)
                                .bold()
                        }
                        .padding(.vertical, 4)
                    }
                }
                .padding(.horizontal)
                
                Divider()
                
                // Reviews Section
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Reviews")
                            .font(.title2)
                            .bold()
                        Spacer()
                        NavigationLink(destination: AddReviewView(truckId: viewModel.truck.id)) {
                            Text("Write a Review")
                        }
                    }
                    
                    ForEach(viewModel.reviews) { review in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(review.userName ?? "Anonymous")
                                    .font(.subheadline).bold()
                                Spacer()
                                HStack(spacing: 2) {
                                    ForEach(0..<5) { i in
                                        Image(systemName: i < review.rating ? "star.fill" : "star")
                                            .foregroundColor(.yellow)
                                            .font(.caption)
                                    }
                                }
                            }
                            if let comment = review.comment {
                                Text(comment).font(.body)
                            }
                            Text(review.createdAt, style: .date)
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                        .padding(.vertical, 4)
                    }
                }
                .padding(.horizontal)
                
                AdBannerView(placement: .bottom)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showingEditTruck) {
            AddEditTruckView(viewModel: AddEditTruckViewModel(truck: viewModel.truck))
        }
    }
}

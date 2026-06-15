import SwiftUI

struct PhotoGalleryView: View {
    let photos: [Photo]
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 2) {
                ForEach(photos) { photo in
                    // In a real app, use AsyncImage
                    Color.orange
                        .aspectRatio(1, contentMode: .fill)
                        .overlay(
                            Text("Image")
                                .font(.caption)
                                .foregroundColor(.white)
                        )
                        .clipped()
                }
            }
        }
        .navigationTitle("Photos")
    }
}

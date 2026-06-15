import SwiftUI

struct TruckRow: View {
    let truck: FoodTruck
    
    var body: some View {
        HStack {
            if let imageURL = truck.imageURL {
                // AsyncImage or placeholder
                Color.gray.frame(width: 50, height: 50).cornerRadius(8)
            } else {
                Image(systemName: "box.truck.fill")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 50, height: 50)
                    .foregroundColor(.orange)
            }
            
            VStack(alignment: .leading) {
                Text(truck.name)
                    .font(.headline)
                if let category = truck.category {
                    Text(category)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            VStack(alignment: .trailing) {
                HStack(spacing: 2) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.accentYellow)
                    Text(String(format: "%.1f", truck.rating ?? 0))
                }
                .font(.caption)
                Text("\(truck.reviewCount ?? 0) reviews")
                    .font(.caption2)
                    .foregroundColor(.textLight)
            }
        }
    }
}

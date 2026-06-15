import SwiftUI

struct AdBannerView: View {
    let placement: AdPlacement
    
    var body: some View {
        Text("Ad Placement: \(placement.rawValue.capitalized)")
            .font(.caption)
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.gray.opacity(0.2))
            .cornerRadius(8)
            .padding(.horizontal)
    }
}

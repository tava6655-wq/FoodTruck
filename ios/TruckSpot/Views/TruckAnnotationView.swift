import SwiftUI

struct TruckAnnotationView: View {
    let truck: FoodTruck
    
    var body: some View {
        VStack(spacing: 0) {
            Image(systemName: "box.truck.fill")
                .resizable()
                .frame(width: 30, height: 30)
                .foregroundColor(.primaryOrange)
                .padding(5)
                .background(Color.white)
                .clipShape(Circle())
                .shadow(radius: 3)
            
            Image(systemName: "triangle.fill")
                .resizable()
                .frame(width: 10, height: 10)
                .foregroundColor(.white)
                .rotationEffect(.degrees(180))
                .offset(y: -3)
        }
    }
}

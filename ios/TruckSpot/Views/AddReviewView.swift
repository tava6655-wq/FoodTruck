import SwiftUI

struct AddReviewView: View {
    let truckId: Int
    @Environment(\.presentationMode) var presentationMode
    @State private var rating = 5
    @State private var comment = ""
    @State private var isSubmitting = false
    
    var body: some View {
        Form {
            Section(header: Text("Rating")) {
                HStack {
                    ForEach(1...5, id: \.self) { i in
                        Image(systemName: i <= rating ? "star.fill" : "star")
                            .foregroundColor(.accentYellow)
                            .onTapGesture {
                                rating = i
                            }
                    }
                }
                .font(.title)
            }
            
            Section(header: Text("Comment")) {
                TextEditor(text: $comment)
                    .frame(height: 100)
            }
            
            Section {
                Button(action: submitReview) {
                    if isSubmitting {
                        ProgressView()
                    } else {
                        Text("Submit Review")
                    }
                }
                .disabled(isSubmitting)
            }
        }
        .navigationTitle("Add Review")
    }
    
    func submitReview() {
        isSubmitting = true
        // In a real app, call API
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            isSubmitting = false
            presentationMode.wrappedValue.dismiss()
        }
    }
}

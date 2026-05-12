import SwiftUI

struct ContentView: View {
    @State private var currentCompliment: String = "Click the button to get your compliment!"
    
    private let compliments = [
        "You have impeccable manners!",
        "You're a great listener!",
        "You have a great sense of humor!",
        "You're a good problem solver!",
        "You're a person of genuine integrity!",
        "Your perspective is refreshing!",
        "You have a great eye for design!",
        "You're an amazing friend!",
        "You light up the room!",
        "You have a wonderful creativity!"
    ]
    
    var body: some View {
        VStack(spacing: 30) {
            Text("Compliment of the Day")
                .font(.title)
                .fontWeight(.bold)
            
            Text(currentCompliment)
                .font(.body)
                .id(currentCompliment) // Ensures transition triggers on change
                .multilineTextAlignment(.center)
                .padding(20)
                .background(Color(.controlBackgroundColor))
                .cornerRadius(10)
                .frame(maxWidth: 300)
            
            Button(action: generateNewCompliment) {
                Text("Get Another Compliment")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(8)
            }
        }
        .padding(40)
        .frame(width: 400, height: 300)
    }
    
    private func generateNewCompliment() {
        let nextCompliment = compliments.filter { $0 != currentCompliment }.randomElement() ?? compliments.randomElement() ?? "You're awesome!"
        withAnimation(.easeInOut) {
            currentCompliment = nextCompliment
        }
    }
}

#Preview {
    ContentView()
}

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 12) {
            Text("It Depends")
                .font(.largeTitle.bold())
            Text("Дилеми BA")
                .font(.title3)
                .foregroundStyle(.secondary)
            Text("iOS scaffold — hello only")
                .font(.footnote)
                .foregroundStyle(.tertiary)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

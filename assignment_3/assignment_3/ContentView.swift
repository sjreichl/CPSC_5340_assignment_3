import SwiftUI

struct ContentView: View {
    
    @EnvironmentObject var results: APIResultsViewModel
    
    var body: some View {
        VStack {
            PicView()
                .containerRelativeFrame([.horizontal]) { size, axis in
                size * 0.8
                }
            Spacer()
            FactView()
        }
        .padding()
    }
}

#Preview {
    ContentView()
        .environmentObject(APIResultsViewModel())
}

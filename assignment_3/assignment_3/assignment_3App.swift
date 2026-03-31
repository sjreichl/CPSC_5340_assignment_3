import SwiftUI

@main
struct assignment_3App: App {
    
    @StateObject var results = APIResultsViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(results)
        }
    }
}

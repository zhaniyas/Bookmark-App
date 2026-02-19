
import SwiftUI

@main
struct BookmarkAppApp: App {
    @StateObject var flowManager = FlowManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(flowManager)
        }
    }
}

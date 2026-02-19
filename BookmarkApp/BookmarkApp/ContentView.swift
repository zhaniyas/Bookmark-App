
import SwiftUI


struct ContentView: View {
    @EnvironmentObject var flowManager: FlowManager
    
    var body: some View {
        switch flowManager.flow {
        case .welcomeScreen:
            WelcomeScreen()
        case .main:
            MainScreen()
        }
    }
}


#Preview {
    ContentView()
}

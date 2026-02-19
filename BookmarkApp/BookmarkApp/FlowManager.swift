

import Foundation
internal import Combine

class FlowManager: ObservableObject {
    
   enum Flow {
      case welcomeScreen
      case main
   }

    @Published var isFirstAppLaunch: Bool = true
    
    var flow: Flow {
        isFirstAppLaunch ? .welcomeScreen : .main
    }
}

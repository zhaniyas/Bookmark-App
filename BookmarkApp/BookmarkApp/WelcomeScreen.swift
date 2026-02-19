
import SwiftUI

struct WelcomeScreen: View {
    @EnvironmentObject var flowManager: FlowManager
    
    var body: some View {
        GeometryReader { geometry in
                ZStack() {
                    Rectangle()
                        .fill(Color.black)
                        .ignoresSafeArea()
                    VStack(spacing: 0){
                        ZStack() {
                            Image("image")
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(height: (geometry.size.height) * 0.75)
                                .clipped()
                                .ignoresSafeArea()
                        }
                        Spacer()
                    }
                    VStack() {
                        Spacer()
                            Text("Save all interesting links in one app")
                                .frame(width: 358, alignment: .leading)
                                .font(.system(size: 36, weight: .bold))
                                .foregroundColor(.white)
                                .padding(.bottom,24)
                            
                        Button(action: {
                            flowManager.isFirstAppLaunch = false
                        }){
                            Text("Let’s start collecting")
                                .frame(width: 358, height: 58)
                                .font(.system(size: 16, weight: .medium))
                                .background(Color(.white))
                                .foregroundColor(.black)
                                .cornerRadius(16)
                                .padding(.horizontal, 16)
                        }
                    }
                }
        }
    }
    
}


#Preview {
    WelcomeScreen()
        .environmentObject(FlowManager())
}

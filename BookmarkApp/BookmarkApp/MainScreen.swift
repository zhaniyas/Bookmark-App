
import SwiftUI

struct MainScreen: View {
    @State var bottomSheetIsHidden = true
    @State var listWasAdded = false
    @StateObject var vm = MyViewModel()
    
    var body: some View {
        NavigationStack {
                ZStack {
                    if !listWasAdded {
                        Text("Save your first \n bookmark")
                            .font(.system(size: 36, weight: .bold))
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity)
                            .padding(.horizontal, 16)
                            .padding(.bottom, 58)
                    }
                    else {
                        BookmarkList(vm: vm)
                    }
                    VStack {
                        Spacer()
                        Button(action: {
                            bottomSheetIsHidden = false
                        }){
                            Text("Add bookmark")
                                .frame(width: 358, height: 58)
                                .font(.system(size: 16, weight: .medium))
                                .background(Color(.black))
                                .foregroundColor(.white)
                                .cornerRadius(16)
                                .padding(.horizontal, 16)
                        }
                        .opacity(bottomSheetIsHidden ? 1.0 : 0.0)
                        .padding(.top, 20 )
                    }
                    
                    if !bottomSheetIsHidden {
                        Color.black.opacity(0.3)
                            .ignoresSafeArea(edges: [.top, .horizontal])
                            .transition(.opacity)
                            .onTapGesture {
                                withAnimation {
                                    bottomSheetIsHidden = true
                                }
                            }
                    }
                    
                    if !bottomSheetIsHidden {
                        BottomSheet(bottomSheetIsHidden: $bottomSheetIsHidden, listWasAdded: $listWasAdded, vm: vm)
                            .transition(.move(edge: .bottom))
                    }
                    
                }
                .navigationTitle("Bookmark App")
                .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    MainScreen()
}


import SwiftUI

struct BottomSheet: View {
    @Binding var bottomSheetIsHidden: Bool
    @Binding var listWasAdded: Bool
    @ObservedObject var vm: MyViewModel
    
    @State private var firstText = ""
    @State private var secondText = ""
    
    var body: some View {
        VStack {
            Spacer()
            VStack {
                HStack {
                    Spacer()
                    Button(action: {
                        bottomSheetIsHidden = true
                    }){
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.black)
                    }
                }
                VStack {
                    HStack {
                        Text("Title")
                            .font(.system(size: 16, weight: .medium))
                        Spacer()
                    }
                    TextField("Bookmark title", text: $firstText)
                        .textInputAutocapitalization(.never)
                        .padding()
                        .frame(height: 46)
                        .background(Color(red: 242/255, green: 242/255, blue: 238/255))
                        .cornerRadius(12)
                    
                }
                .padding(.top, 16)
                
                VStack {
                    HStack {
                        Text("Link")
                            .font(.system(size: 16, weight: .medium))
                        Spacer()
                    }
                    TextField("Bookmark link (URL)", text: $secondText)
                        .textInputAutocapitalization(.never)
                        .padding()
                        .frame(height: 46)
                        .background(Color(red: 242/255, green: 242/255, blue: 238/255))
                        .cornerRadius(12)
                }
                .padding(.top, 16)
                
                Button("Save") {
                    vm.addItem(first: firstText, second: secondText)
                    firstText = ""
                    secondText = ""
                    bottomSheetIsHidden = true
                    listWasAdded = true
                }
                
                .frame(width: 358, height: 58)
                .font(.system(size: 16, weight: .medium))
                .background(Color.black)
                .foregroundColor(.white)
                .cornerRadius(16)
                .padding(.top, 24)
            }
            .padding(.horizontal, 24)
            .padding(.top, 24)
            .background(
                Color.white
                    .clipShape(
                        .rect(
                            topLeadingRadius: 16,
                            topTrailingRadius: 16
                        )
                    )
            )
        }
    }
}

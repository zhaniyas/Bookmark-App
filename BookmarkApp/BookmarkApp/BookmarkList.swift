
import SwiftUI

struct BookmarkList: View {
    @ObservedObject var vm: MyViewModel
    
    @State private var showBrowser = false
    @State private var selectedURL: URL?
    
    var body: some View {
        List {
            ForEach(Array(vm.items.enumerated()), id: \.1.first) { index, item in
                HStack {
                    Text(item.first)
                        .font(.system(size: 17))
                    Spacer()
//                    Link(destination: URL(string: item.second)!) {
//                        Image("link")
//                    }
                    Button {
                        if let url = URL(string: item.second) {
                            selectedURL = url
                            showBrowser = true
                        }
                    } label: {
                        Image("link")
                    }
                    .sheet(isPresented: $showBrowser) {
                        if let url = selectedURL {
                            SafariView(url: url)
                        }
                    }
                }
                .listRowSeparator(index == 0 ? .hidden : .visible, edges: .top)
            }
            .onDelete(perform: delete)
        }
        .listRowSpacing(28)
        .listStyle(.plain)
        .navigationTitle("List")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    func delete(at offsets: IndexSet) {
        vm.items.remove(atOffsets: offsets)
    }
}


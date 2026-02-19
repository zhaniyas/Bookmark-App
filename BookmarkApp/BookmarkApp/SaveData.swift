

import Foundation
internal import Combine

struct MyItem: Codable, Identifiable {
    let id = UUID()
    let first: String
    let second: String
}

class MyViewModel: ObservableObject {
    @Published var items: [MyItem] = [] {
        didSet { save() }
    }

    private let key = "my_saved_items"

    init() {
        load()
    }

    func addItem(first: String, second: String) {
        let newItem = MyItem(first: first, second: second)
        items.append(newItem)
    }

    private func save() {
        if let data = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    private func load() {
        if let data = UserDefaults.standard.data(forKey: key),
           let saved = try? JSONDecoder().decode([MyItem].self, from: data) {
            items = saved
        }
    }
}

import Foundation
import Combine

@MainActor
final class Store: ObservableObject {
    @Published var items: [Withdrawal] = []
    @Published var isPro: Bool = false

    /// Free tier allows this many entries. Seed data below is always fewer than this
    /// so a fresh install never opens straight into the paywall.
    static let freeLimit = 20

    private let fileName = "vendorfee_items.json"

    private var fileURL: URL {
        let dir = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        if !FileManager.default.fileExists(atPath: dir.path) {
            try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        }
        return dir.appendingPathComponent(fileName)
    }

    init() {
        load()
    }

    func load() {
        guard let data = try? Data(contentsOf: fileURL),
              let decoded = try? JSONDecoder().decode([Withdrawal].self, from: data) else {
            items = Self.seedData()
            save()
            return
        }
        items = decoded
    }

    func save() {
        guard let data = try? JSONEncoder().encode(items) else { return }
        try? data.write(to: fileURL, options: .atomic)
    }

    var canAddMore: Bool {
        isPro || items.count < Self.freeLimit
    }

    @discardableResult
    func add(_ item: Withdrawal) -> Bool {
        guard canAddMore else { return false }
        items.append(item)
        save()
        return true
    }

    func update(_ item: Withdrawal) {
        guard let idx = items.firstIndex(where: { $0.id == item.id }) else { return }
        items[idx] = item
        save()
    }

    func delete(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
        save()
    }

    func delete(_ item: Withdrawal) {
        items.removeAll { $0.id == item.id }
        save()
    }

    static func seedData() -> [Withdrawal] {
        [
        Withdrawal(bankName: "Chase", feeAmount: 3.5, withdrawDate: Date().addingTimeInterval(-259200), location: "Main St", amountWithdrawn: 3.5),
        Withdrawal(bankName: "Wells Fargo", feeAmount: 5.75, withdrawDate: Date().addingTimeInterval(-518400), location: "Airport", amountWithdrawn: 5.75),
        Withdrawal(bankName: "Chase", feeAmount: 8.0, withdrawDate: Date().addingTimeInterval(-777600), location: "Main St", amountWithdrawn: 8.0),
        Withdrawal(bankName: "Wells Fargo", feeAmount: 10.25, withdrawDate: Date().addingTimeInterval(-1036800), location: "Airport", amountWithdrawn: 10.25)
        ]
    }
}

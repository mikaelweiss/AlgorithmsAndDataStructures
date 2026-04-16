import SwiftUI

struct TopicItem: Identifiable, Hashable {
    let id: String
    let title: String
    let subtitle: String?
    let resourceUrl: String
    var systemImage: String? = nil

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    static func == (lhs: TopicItem, rhs: TopicItem) -> Bool {
        lhs.id == rhs.id
    }
}

struct TopicSection: Identifiable {
    let id: String
    let title: String
    let subtitle: String?
    let color: Color
    var systemImage: String = "circle.fill"
    let items: [TopicItem]
}

enum SidebarSelection: Hashable {
    case topic(TopicItem)
    case about
}

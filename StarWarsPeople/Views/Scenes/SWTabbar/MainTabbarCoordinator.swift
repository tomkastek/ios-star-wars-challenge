import SwiftUI
import Observation

enum MainTabbarPage: String, CaseIterable {
	case characters = "Characters"
	case favorites = "Favorites"
	
	var icon: String {
		switch self {
		case .characters: return "person.fill"
		case .favorites: return "star.fill"
		}
	}
}

@MainActor
@Observable final class MainTabbarCoordinator {
	var selectedTab: MainTabbarPage = .characters
	
	@ViewBuilder
	func buildView(for page: MainTabbarPage) -> some View {
		switch page {
		case .characters:
			Text("Characters List")
		case .favorites:
			Text("Favorite Characters")
		}
	}
}

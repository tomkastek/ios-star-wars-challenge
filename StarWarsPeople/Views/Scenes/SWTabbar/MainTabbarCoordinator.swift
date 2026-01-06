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
	
	private let peopleInteractor: PeopleInteractor
	
	init(peopleInteractor: PeopleInteractor) {
		self.peopleInteractor = peopleInteractor
	}
	
	@ViewBuilder
	func buildView(for page: MainTabbarPage) -> some View {
		switch page {
		case .characters:
			PeopleListView(interactor: peopleInteractor)
		case .favorites:
			FavoritesListView(interactor: peopleInteractor)
		}
	}
}

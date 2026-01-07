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
	func buildView(
		for page: MainTabbarPage,
		allCharactersCoordinator: PeopleCoordinator,
		favoritesCoordinator: PeopleCoordinator
	) -> some View {
		switch page {
		case .characters:
			PeopleListContainerView(
				coordinator: allCharactersCoordinator,
				interactor: peopleInteractor,
				startPage: .all
			)
		case .favorites:
			PeopleListContainerView(
				coordinator: favoritesCoordinator,
				interactor: peopleInteractor,
				startPage: .favorites
			)
		}
	}
}

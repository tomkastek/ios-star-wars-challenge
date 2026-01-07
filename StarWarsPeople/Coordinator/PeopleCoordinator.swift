import SwiftUI
enum PeoplePage: Hashable {
	case all
	case favorites
	case detail(Person)
}

@MainActor
@Observable final class PeopleCoordinator {
	var path = NavigationPath()
	
	func showDetail(for person: Person) {
		path.append(PeoplePage.detail(person))
	}
	
	@ViewBuilder
	func build(page: PeoplePage, interactor: PeopleInteractor) -> some View {
		
		switch page {
		case .all:
			PeopleListView(interactor: interactor, coordinator: self)
		case .favorites:
			FavoritesListView(interactor: interactor, coordinator: self)
		case .detail(let person):
			PersonDetailView(person: person)
		}
	}
}

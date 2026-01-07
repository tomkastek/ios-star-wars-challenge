import SwiftUI

struct PeopleListContainerView: View {
	let coordinator: PeopleCoordinator
	let interactor: PeopleInteractor
	let startPage: PeoplePage
	
	var body: some View {
		NavigationStack(path: Bindable(coordinator).path) {
			coordinator.build(page: startPage, interactor: interactor)
				.navigationDestination(for: PeoplePage.self) { page in
					coordinator.build(page: page, interactor: interactor)
				}
		}
	}
}

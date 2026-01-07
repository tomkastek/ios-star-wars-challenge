import SwiftUI
import SwiftData

struct PeopleListView: View {
	@Query(sort: \Person.url) private var people: [Person]
	let interactor: PeopleInteractor
	let coordinator: PeopleCoordinator
	
	var body: some View {
		PeopleListContent(
			people: people,
			interactor: interactor,
			coordinator: coordinator,
			emptyMessage: "No Data.",
			actionMessage: "Pull to refresh."
		)
	}
}

import SwiftUI
import SwiftData

struct PeopleListView: View {
	@Query(sort: \Person.url) private var people: [Person]
	let interactor: PeopleInteractor
	
	var body: some View {
		PeopleListContent(
			people: people,
			interactor: interactor,
			emptyMessage: "No Data.",
			actionMessage: "Pull to refresh."
		)
	}
}

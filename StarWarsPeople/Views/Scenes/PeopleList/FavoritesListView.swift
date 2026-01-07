import SwiftUI
import SwiftData

struct FavoritesListView: View {
	@Query(filter: #Predicate<Person> { $0.isFavorite == true }, sort: \Person.name)
	private var favoritePeople: [Person]
	
	let interactor: PeopleInteractor
	let coordinator: PeopleCoordinator
	
	var body: some View {
		PeopleListContent(
			people: favoritePeople,
			interactor: interactor,
			coordinator: coordinator,
			emptyMessage: "No favorite characters yet.",
			actionMessage: "Tap a star icon to add a character to your favorites."
		)
	}
}

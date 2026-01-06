import SwiftUI
import SwiftData

struct PeopleListView: View {
	@Query(sort: \Person.url) private var people: [Person]
	
	let interactor: PeopleInteractor
	
	var body: some View {
		List(people) { person in
			PeopleRowView(person: person, onFavoriteToggle: {
				interactor.toggleFavorite(person: person)
			})
		}
		.refreshable {
			await interactor.refreshData()
		}
		.overlay {
			if people.isEmpty {
				ContentUnavailableView("No Data", systemImage: "person.fill", description: Text("Pull to refresh or wait for sync."))
			}
		}
	}
}

struct PeopleRowView: View {
	let person: Person
	let onFavoriteToggle: () -> Void
	
	var body: some View {
		HStack {
			VStack(alignment: .leading) {
				Text(person.name)
					.font(.headline)
				Text("Birth Year: \(person.birthYear)")
					.font(.subheadline)
					.foregroundStyle(.secondary)
			}
			
			Spacer()
			
			Button(action: onFavoriteToggle) {
				Image(systemName: person.isFavorite ? "star.fill" : "star")
					.foregroundStyle(person.isFavorite ? .yellow : .gray)
			}
			.buttonStyle(.plain)
		}
	}
}

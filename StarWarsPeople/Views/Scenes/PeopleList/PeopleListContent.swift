import SwiftUI

struct PeopleListContent: View {
	let people: [Person]
	let interactor: PeopleInteractor
	let emptyMessage: String
	let actionMessage: String
	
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
				ContentUnavailableView(
					emptyMessage,
					systemImage: "person.fill",
					description: Text(actionMessage)
				)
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

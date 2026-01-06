import Foundation
import SwiftData

@MainActor
protocol PeopleInteractor {
	func toggleFavorite(person: Person)
	func refreshData() async
}

@MainActor
final class PeopleInteractorImpl: PeopleInteractor {
	private let repository: PeopleRepository
	
	init(repository: PeopleRepository) {
		self.repository = repository
	}
	
	func toggleFavorite(person: Person) {
		repository.toggleFavorite(person: person)
	}
	
	func refreshData() async {
		try? await repository.syncAllPeople()
	}
}

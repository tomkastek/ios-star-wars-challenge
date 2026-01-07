@testable import StarWarsPeople

@MainActor
final class MockPeopleRepository: PeopleRepository {
	var toggleFavoriteCalled = false
	var syncAllPeopleCalled = false
	var lastToggledPerson: Person?
	
	func syncAllPeople() async throws {
		syncAllPeopleCalled = true
	}
	
	func toggleFavorite(person: Person) {
		toggleFavoriteCalled = true
		lastToggledPerson = person
	}
}

import SwiftUI
import SwiftData
import SWNetworking

protocol PeopleRepository {
	func syncAllPeople() async throws
	func toggleFavorite(person: Person)
}

@MainActor
class PeopleRepositoryImpl: PeopleRepository {
	private let modelContext: ModelContext
	private let api: PeopleAPI
	
	init(modelContext: ModelContext, api: PeopleAPI = PeopleAPI()) {
		self.modelContext = modelContext
		self.api = api
	}
	
	func syncAllPeople() async throws {
		var currentPage = 1
		var hasNextPage = true
		
		while hasNextPage {
			let pagePayload = try await api.fetchPeople(page: currentPage)
			
			for payload in pagePayload.results {
				try upsert(payload)
			}
			
			try modelContext.save()
			
			if pagePayload.next != nil {
				currentPage += 1
			} else {
				hasNextPage = false
			}
		}
	}
	
	func toggleFavorite(person: Person) {
		person.isFavorite.toggle()
		try? modelContext.save()
	}
	
	private func upsert(_ payload: PersonPayload) throws {
		let url = payload.url
		let descriptor = FetchDescriptor<Person>(
			predicate: #Predicate<Person> { $0.url == url }
		)
		
		if let existing = try modelContext.fetch(descriptor).first {
			update(person: existing, from: payload)
		} else {
			let newPerson = createPerson(from: payload)
			modelContext.insert(newPerson)
		}
	}
	
	private func update(person: Person, from payload: PersonPayload) {
		person.name = payload.name
		person.height = Int(payload.height) ?? 0
		person.mass = Int(payload.mass) ?? 0
		person.birthYear = payload.birthYear
		person.gender = payload.gender
		person.speciesURLs = payload.species
	}
	
	private func createPerson(from payload: PersonPayload) -> Person {
		return Person(
			url: payload.url,
			name: payload.name,
			height: Int(payload.height) ?? 0,
			mass: Int(payload.mass) ?? 0,
			birthYear: payload.birthYear,
			gender: payload.gender,
			speciesURLs: payload.species
		)
	}
}

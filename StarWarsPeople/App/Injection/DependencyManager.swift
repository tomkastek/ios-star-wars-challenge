import SwiftData

@MainActor
final class DependencyManager {
	let container: ModelContainer
	let peopleRepository: PeopleRepository
	
	init() {
		do {
			container = try ModelContainer(for: Person.self)
		} catch {
			fatalError("Failed to create ModelContainer")
		}
		
		self.peopleRepository = PeopleRepositoryImpl(modelContext: container.mainContext)
	}
}

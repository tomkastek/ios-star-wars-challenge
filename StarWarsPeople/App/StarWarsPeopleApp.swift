import SwiftUI
import SwiftData

@main
struct StarWarsPeopleApp: App {
	let container: ModelContainer
	let rootInteractor: RootInteractor
	let peopleInteractor: PeopleInteractor
	let rootCoordinator: RootCoordinator
	
	init() {
		do {
			container = try ModelContainer(for: Person.self)
		} catch {
			fatalError("Failed to create ModelContainer")
		}
		
		let coordinator = RootCoordinator()
		let peopleRepository = PeopleRepositoryImpl(modelContext: container.mainContext)
		
		self.rootInteractor = RootInteractorImpl(repository: peopleRepository, coordinator: coordinator)
		self.rootCoordinator = coordinator
		
		self.peopleInteractor = PeopleInteractorImpl(repository: peopleRepository)
	}
	
	var body: some Scene {
		WindowGroup {
			StarWarsContainerView(
				rootInteractor: rootInteractor,
				peopleInteractor: peopleInteractor
			)
				.environment(rootCoordinator)
				.modelContainer(container)
		}
	}
}

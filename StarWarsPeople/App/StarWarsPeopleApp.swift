import SwiftUI
import SwiftData

@main
struct StarWarsPeopleApp: App {
	let container: ModelContainer
	let rootInteractor: RootInteractor
	let rootCoordinator: RootCoordinator
	
	init() {
		do {
			container = try ModelContainer(for: Person.self)
		} catch {
			fatalError("Failed to create ModelContainer")
		}
		
		let coordinator = RootCoordinator()
		let repo = PeopleRepositoryImpl(modelContext: container.mainContext)
		
		self.rootInteractor = RootInteractorImpl(repository: repo, coordinator: coordinator)
		self.rootCoordinator = coordinator
	}
	
	var body: some Scene {
		WindowGroup {
			StarWarsContainerView(interactor: rootInteractor)
				.environment(rootCoordinator)
				.modelContainer(container)
		}
	}
}

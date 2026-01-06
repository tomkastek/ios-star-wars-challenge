import SwiftUI
import SwiftData

@main
struct StarWarsPeopleApp: App {
	private let dependencyManager = DependencyManager()
	private let interactorManager: InteractorManager
	private let coordinatorManager: CoordinatorManager
	
	init() {
		let rootCoordinator = RootCoordinator()
		
		self.interactorManager = InteractorManager(
			dependencyManager: dependencyManager,
			rootCoordinator: rootCoordinator
		)
		
		self.coordinatorManager = CoordinatorManager(
			rootCoordinator: rootCoordinator,
			peopleInteractor: interactorManager.peopleInteractor
		)
	}
	
	var body: some Scene {
		WindowGroup {
			StarWarsContainerView(rootInteractor: interactorManager.rootInteractor)
				.environment(coordinatorManager)
				.modelContainer(dependencyManager.container)
		}
	}
}

@MainActor
final class InteractorManager {
	let rootInteractor: RootInteractor
	let peopleInteractor: PeopleInteractor
	
	init(dependencyManager: DependencyManager, rootCoordinator: RootCoordinator) {
		self.rootInteractor = RootInteractorImpl(
			repository: dependencyManager.peopleRepository,
			coordinator: rootCoordinator
		)
		self.peopleInteractor = PeopleInteractorImpl(
			repository: dependencyManager.peopleRepository
		)
	}
}

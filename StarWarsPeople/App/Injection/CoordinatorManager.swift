import Observation

@MainActor
@Observable final class CoordinatorManager {
	// RootCoordinator is the only coordinator that is not initialized here but injected.
	// The reason is that it needs to exist at the very beginning of the app life cycle
	// and is used by other initializers as well, not just this manager.
	// All other coordinators are managed and created here.
	let root: RootCoordinator
	let tabbar: MainTabbarCoordinator
	
	let allCharactersCoordinator: PeopleCoordinator = PeopleCoordinator()
	let favoriteCharactersCoordinator: PeopleCoordinator = PeopleCoordinator()
	
	init(rootCoordinator: RootCoordinator, peopleInteractor: PeopleInteractor) {
		self.root = rootCoordinator
		self.tabbar = MainTabbarCoordinator(peopleInteractor: peopleInteractor)
	}
}

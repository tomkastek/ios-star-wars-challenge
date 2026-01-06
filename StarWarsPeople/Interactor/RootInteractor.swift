import Foundation
import SwiftData

@MainActor
protocol RootInteractor {
	func initialLoad() async
}

@MainActor
final class RootInteractorImpl: RootInteractor {
	private let repository: PeopleRepository
	private let coordinator: RootCoordinator
	
	init(repository: PeopleRepository, coordinator: RootCoordinator) {
		self.repository = repository
		self.coordinator = coordinator
	}
	
	func initialLoad() async {
		coordinator.state = .loading
		
		do {
			try await repository.syncAllPeople()
			coordinator.state = .main
		} catch {
			coordinator.state = .failed(error)
		}
	}
}

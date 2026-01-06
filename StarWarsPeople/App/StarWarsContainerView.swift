import SwiftUI
import SwiftData

struct StarWarsContainerView: View {
	@Environment(RootCoordinator.self) private var coordinator
	let rootInteractor: RootInteractor
	let peopleInteractor: PeopleInteractor
	
	@State private var tabbarCoordinator: MainTabbarCoordinator
	
	init(rootInteractor: RootInteractor, peopleInteractor: PeopleInteractor) {
		self.rootInteractor = rootInteractor
		self.peopleInteractor = peopleInteractor
		_tabbarCoordinator = State(initialValue: MainTabbarCoordinator(peopleInteractor: peopleInteractor))
	}
	
	var body: some View {
		Group {
			switch coordinator.state {
			case .idle, .loading:
				ProgressView("R2D2 is fetching data")
			case .main:
				SWTabbarView()
					.environment(tabbarCoordinator)
			case .failed(let error):
				Text("Error: \(error.localizedDescription)")
			}
		}
		.task {
			await rootInteractor.initialLoad()
		}
	}
}

import SwiftUI
import SwiftData

struct StarWarsContainerView: View {
	@Environment(RootCoordinator.self) private var coordinator
	let interactor: RootInteractor
	
	@State private var tabbarCoordinator = MainTabbarCoordinator()
	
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
			await interactor.initialLoad()
		}
	}
}

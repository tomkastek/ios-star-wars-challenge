import SwiftUI
import SwiftData

struct StarWarsContainerView: View {
	@Environment(CoordinatorManager.self) private var coordinatorManager
	let rootInteractor: RootInteractor
	
	var body: some View {
		Group {
			switch coordinatorManager.root.state {
			case .idle, .loading:
				ProgressView("R2D2 is fetching data")
			case .main:
				SWTabbarView()
					.environment(coordinatorManager.tabbar)
			case .failed(let error):
				Text("Error: \(error.localizedDescription)")
			}
		}
		.task {
			await rootInteractor.initialLoad()
		}
	}
}

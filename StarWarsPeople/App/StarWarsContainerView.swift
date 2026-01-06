import SwiftUI
import SwiftData

struct StarWarsContainerView: View {
	@Environment(RootCoordinator.self) private var coordinator
	let interactor: RootInteractor
	
	var body: some View {
		Group {
			switch coordinator.state {
			case .idle, .loading:
				ProgressView("R2D2 is fetching data")
			case .main:
				Text("Hello, World!")
			case .failed(let error):
				Text("Error: \(error.localizedDescription)")
			}
		}
		.task {
			await interactor.initialLoad()
		}
	}
}

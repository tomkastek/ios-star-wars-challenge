import SwiftUI
import SwiftData

enum AppState {
	case loading
	case failed(Error)
	case loaded
}

struct StarWarsContainerView: View {
	@State private var coordinator = RootCoordinator()
	
	var body: some View {
		Group {
			switch coordinator.state {
			case .idle, .loading:
				ProgressView()
			case .main:
				Text("Hello, World!")
			case .failed(let error):
				Text("Failed with error: \(error.localizedDescription)")
			}
		}
		.environment(coordinator)
	}
}

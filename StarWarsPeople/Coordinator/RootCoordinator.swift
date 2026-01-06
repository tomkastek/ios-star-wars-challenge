import SwiftUI

enum RootState {
	case idle
	case loading
	case main
	case failed(Error)
}

@MainActor
@Observable final class RootCoordinator {
	var state: RootState = .main
}

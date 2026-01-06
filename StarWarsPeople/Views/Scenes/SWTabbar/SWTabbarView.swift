import SwiftUI

struct SWTabbarView: View {
	@Environment(MainTabbarCoordinator.self) private var coordinator
	
	var body: some View {
		TabView(selection: Bindable(coordinator).selectedTab) {
			ForEach(MainTabbarPage.allCases, id: \.self) { page in
				coordinator.buildView(for: page)
					.tabItem {
						Label(page.rawValue, systemImage: page.icon)
					}
					.tag(page)
			}
		}
	}
}

import SwiftUI

struct SWTabbarView: View {
	@Environment(CoordinatorManager.self) private var coordinatorManager
	
	var body: some View {
		@Bindable var tabbar = coordinatorManager.tabbar
		
		TabView(selection: $tabbar.selectedTab) {
			ForEach(MainTabbarPage.allCases, id: \.self) { page in
				coordinatorManager.tabbar.buildView(
					for: page,
					allCharactersCoordinator: coordinatorManager.allCharactersCoordinator,
					favoritesCoordinator: coordinatorManager.favoriteCharactersCoordinator
				)
				.tabItem {
					Label(page.rawValue, systemImage: page.icon)
				}
				.tag(page)
			}
		}
	}
}

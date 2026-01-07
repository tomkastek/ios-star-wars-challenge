# Star Wars People App

This app shows a list of characters from the Star Wars universe. Users can mark their favorite characters and see detailed information about them.

The architecture is designed to keep views lean and centralize navigation logic, ensuring the app remains scalable and easy to test.

## Architecture
The project follows a Clean Architecture approach to keep the code organized:

* **Coordinators:** Handle the navigation flow. They create views and provide the necessary data and dependencies.
* **Interactors:** Contain the business logic. They manage the data flow between repositories and views.
* **Repositories:** Manage data storage with `SwiftData` and sync with the API.
* **DependencyManager:** A central place to setup all managers and repositories. It ensures a stable dependency graph without using optionals.
* **Modularization:** Independent features are separated into modules for better structure and reusability. For example, the `Networking-Layer` is isolated to be used across different features.

## Key Features
* **Persistence:** Fully integrated with `SwiftData`.
* **Performance:** Uses `@Observable` and `@Query` for fast UI updates and a smooth experience.
* **Testing:** Uses protocols for all main components, which makes it easy to use Mocks for Unit Tests and SwiftUI Previews.
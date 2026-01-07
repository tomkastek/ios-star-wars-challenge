import XCTest
@testable import StarWarsPeople

@MainActor
final class PeopleInteractorTests: XCTestCase {
	
	private var sut: PeopleInteractorImpl!
	private var mockRepo: MockPeopleRepository!
	
	override func setUp() {
		super.setUp()
		mockRepo = MockPeopleRepository()
		sut = PeopleInteractorImpl(repository: mockRepo)
	}
	
	func test_toggleFavorite_callsRepository() {
		let luke = Person.makeSample()
		
		sut.toggleFavorite(person: luke)
		
		XCTAssertTrue(mockRepo.toggleFavoriteCalled, "Das Repository hätte aufgerufen werden müssen.")
		XCTAssertEqual(mockRepo.lastToggledPerson?.name, "Luke Skywalker")
	}
	
	func test_refreshData_callsSyncOnRepository() async {
		await sut.refreshData()
		
		XCTAssertTrue(mockRepo.syncAllPeopleCalled, "Das Repository hätte gesynct werden müssen.")
	}
}

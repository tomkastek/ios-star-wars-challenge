import Foundation

public actor PeopleAPI {
	private let client: APIClient
	
	public init(client: APIClient = APIClient()) {
		self.client = client
	}
	
	public func fetchPeople(page: Int = 1) async throws -> PagePayload<PersonPayload> {
		return try await client.fetch(endpoint: Endpoint.list(page: page).path)
	}
}

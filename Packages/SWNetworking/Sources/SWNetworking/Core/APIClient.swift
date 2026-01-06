import Foundation

public actor APIClient {
	private let baseURL = "https://swapi.py4e.com/api"
	private let session: URLSession
	
	public init(session: URLSession = .shared) {
		self.session = session
	}
	
	public func fetch<T: Decodable>(endpoint: String) async throws -> T {
		guard let url = URL(string: baseURL + endpoint) else {
			throw APIError.invalidURL
		}
		
		let (data, response) = try await session.data(from: url)
		
		guard let httpResponse = response as? HTTPURLResponse else {
			throw APIError.unknown(URLError(.badServerResponse))
		}
		
		guard (200...299).contains(httpResponse.statusCode) else {
			throw APIError.serverError(statusCode: httpResponse.statusCode)
		}
		
		do {
			return try JSONDecoder().decode(T.self, from: data)
		} catch {
			print("Decoding error for \(endpoint): \(error)")
			throw APIError.decodingFailed(error)
		}
	}
}

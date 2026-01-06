import Foundation

public enum APIError: Error {
	case invalidURL
	case serverError(statusCode: Int)
	case decodingFailed(Error)
	case unknown(Error)
}

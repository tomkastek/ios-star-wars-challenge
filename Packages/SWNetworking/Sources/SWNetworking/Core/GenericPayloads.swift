import Foundation

public struct PagePayload<T: Codable & Sendable>: Codable, Sendable {
	public let count: Int
	public let next: String?
	public let previous: String?
	public let results: [T]
}

import Foundation

public struct PersonPayload: Codable, Sendable {
	public let name: String
	public let height: String
	public let mass: String
	public let birthYear: String
	public let gender: String
	public let url: String
	public let species: [String]
	
	private enum CodingKeys: String, CodingKey {
		case name, height, mass, gender, url, species
		case birthYear = "birth_year"
	}
}

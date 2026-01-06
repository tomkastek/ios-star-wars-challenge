import Foundation
import SwiftData

@Model
final class Person {
	@Attribute(.unique) var url: String
	
	var name: String
	var height: Int
	var mass: Int
	var birthYear: String
	var gender: String
	var speciesURLs: [String]
	
	var isFavorite: Bool = false
	
	init(url: String, name: String, height: Int, mass: Int, birthYear: String, gender: String, speciesURLs: [String]) {
		self.url = url
		self.name = name
		self.height = height
		self.mass = mass
		self.birthYear = birthYear
		self.gender = gender
		self.speciesURLs = speciesURLs
	}
}

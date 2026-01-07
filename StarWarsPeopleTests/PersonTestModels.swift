@testable import StarWarsPeople

extension Person {
	static func makeSample(
		url: String = "1",
		name: String = "Luke Skywalker",
		height: Int = 172,
		mass: Int = 77,
		birthYear: String = "19BBY",
		gender: String = "male",
		speciesURLs: [String] = []
	) -> Person {
		Person(
			url: url,
			name: name,
			height: height,
			mass: mass,
			birthYear: birthYear,
			gender: gender,
			speciesURLs: speciesURLs
		)
	}
}

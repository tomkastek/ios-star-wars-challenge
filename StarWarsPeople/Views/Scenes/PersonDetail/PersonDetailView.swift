import SwiftUI

struct PersonDetailView: View {
	let person: Person
	
	var body: some View {
		VStack(alignment: .leading, spacing: 20) {
			Text(person.name)
				.font(.largeTitle)
				.bold()
			
			VStack(alignment: .leading, spacing: 8) {
				Text("Birth Year: \(person.birthYear)")
				Text("Gender: \(person.gender)")
				Text("Height: \(person.height)cm")
				Text("Mass: \(person.mass)kg")
			}
			.font(.body)
			
			Spacer()
		}
		.padding()
		.navigationTitle("Details")
		.navigationBarTitleDisplayMode(.inline)
	}
}

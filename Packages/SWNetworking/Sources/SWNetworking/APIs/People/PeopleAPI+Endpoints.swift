import Foundation

extension PeopleAPI {
	enum Endpoint {
		case list(page: Int)
		case detail(id: String)
		
		var path: String {
			switch self {
			case .list(let page):
				return "/people/?page=\(page)"
			case .detail(let id):
				return "/people/\(id)/"
			}
		}
	}
}

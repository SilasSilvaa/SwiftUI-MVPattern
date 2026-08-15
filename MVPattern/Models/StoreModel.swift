import Foundation
import Combine

@MainActor
class StoreModel: ObservableObject {
    private let webservice: Webservice
    @Published var products: [Product] = []
    
    init(webservice: Webservice) {
        self.webservice = webservice
    }
    
    func populateProducts() async {
        do {
            products = try await webservice.getProducts()
        } catch {
            print(error)
        }
    }
}

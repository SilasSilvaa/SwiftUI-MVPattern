import SwiftUI

struct ContentView: View {

    @EnvironmentObject private var storeModel: StoreModel

    var body: some View {
        VStack {
            Text("Products")
            List(storeModel.products) { product in
                Text("\(product.title)")
            }.task {
                await storeModel.populateProducts()
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
        .environmentObject(StoreModel(webservice: Webservice()))
}

import SwiftUI

struct ContentView: View {
    @StateObject private var vm = ProductListViewModel(webservice: Webservice())

    var body: some View {
        VStack {
            Text("Products")
            List(vm.products) { product in
                Text("\(product.title)")
            }.task {
                await vm.populateProducts()
            }
        }
        .padding() 
    }
}

#Preview {
    ContentView()
}

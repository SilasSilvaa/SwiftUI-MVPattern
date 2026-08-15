import SwiftUI

@main
struct MVPatternApp: App {
    @StateObject private var storeModel = StoreModel(webservice: Webservice())

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(storeModel)
        }
    }
}

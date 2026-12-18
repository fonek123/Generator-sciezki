import SwiftUI

@main
struct KatyCNCApp: App {
    var body: some Scene {
        WindowGroup {
            WebView()
                .ignoresSafeArea(.keyboard)
                .background(Color(uiColor: .appBackground).ignoresSafeArea())
        }
    }
}

import SwiftUI

@main
struct PanicPathApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                MenuView()
            }
            .preferredColorScheme(.dark)
            .lockOrientation()
        }
    }
}

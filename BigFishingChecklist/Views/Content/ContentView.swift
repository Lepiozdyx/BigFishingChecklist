import SwiftUI

struct ContentView: View {
    @StateObject private var state = AppStateManager()
    @StateObject private var manager = FirebaseManager.shared
        
    var body: some View {
        Group {
            switch state.appState {
            case .fetch:
                LoadingView()
            case .support:
                if let url = state.webManager.bfcURL {
                    WebViewManager(url: url, webManager: state.webManager)
                } else if let fcmToken = manager.fcmToken {
                    WebViewManager(
                        url: NetworkManager.getInitialURL(fcmToken: fcmToken),
                        webManager: state.webManager
                    )
                } else {
                    WebViewManager(
                        url: NetworkManager.initialURL,
                        webManager: state.webManager
                    )
                }
            case .final:
                MainTabBarView()
            }
        }
        .onAppear {
            state.stateCheck()
        }
    }
}

#Preview {
    ContentView()
}


import SwiftUI

struct SplashView: View {
    
    @Environment(\.isNetworkConnected) private var isConnected
    @State var isMoveToRoute = true
    @StateObject private var router = NavRouter()
    @StateObject private var appRootManager: AppRootManager = AppRootManager()

    @StateObject var viewModel = SplashViewModel()
    
    var body: some View {
        VStack {
            switch appRootManager.currentRoot {

            case .Auth:
                NavigationStack(path: $router.authRoutes) {
                    LoginView()
                        .onAppear {
                            router.selectedTab = nil
                            router.resetToRoot()
                        }
                        .navigationDestination(for: AnyScreen.self) { screen in
                            screen.build()
                        }
                }
                
            case .MainTab:
                MainTabbedView(language: .constant(.ENGLISH))
                    .onAppear {
                        router.selectedTab = .home
                    }
                
            case .Splash:
                splashImageLogoView
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
        .environmentObject(router)
        .environmentObject(appRootManager)
        .onChange(of: viewModel.allowRoute, { oldValue, newValue in
            if newValue {
                appRootManager.resolveInitialRoot()
            }
        })
        .fullScreenCover(isPresented: .constant(!(isConnected ?? true))) {
            NoInternetView()
        }
    }
}

#Preview {
    SplashView()
}

extension SplashView {
    private var splashImageLogoView: some View {
        ZStack(alignment: .center) {
            Image(.bgDefault)
                .resizable()
                .ignoresSafeArea().aspectRatio(contentMode: .fill)
            Image(.plugLogo)
                .frame(height: 80, alignment: .center).aspectRatio(contentMode: .fit)
        }
        .ignoresSafeArea()
    }
}




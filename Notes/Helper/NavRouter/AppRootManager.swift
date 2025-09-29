
final class AppRootManager: ObservableObject {
    
    @Published var currentRoot: eAppRoots = .MainTab
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        observeRootChanges()
    }
    
    enum eAppRoots: String {
        case Auth = "auth"
        case MainTab = "maintab"
        case Splash = "splash"
    }
    
    func resolveInitialRoot() {
        currentRoot = UserDefaultsManager.previousRoot
    }
    
    private func observeRootChanges() {
        $currentRoot
            .sink { newRoot in
                if newRoot != .Splash {
                    UserDefaultsManager.previousRoot = newRoot
                }
            }
            .store(in: &cancellables)
    }
}

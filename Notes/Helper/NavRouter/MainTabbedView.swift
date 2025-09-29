
import SwiftUI

struct MainTabbedView: View {
    
    @EnvironmentObject var nvrouter: NavRouter
    @EnvironmentObject var appRootManager: AppRootManager

    @State var currentTab = 2
    @State var selectedMenuTab: PlugSideMenu = .home
    @Binding var language: Language
    
    @State var showSpotlight: Bool = false
    @State var currHomeSpotlight: Int = -1
    
    @State var isTabBarHidden: Bool = false
    @State var isSideMenuOpen: Bool = false
    
    @State var presentedScreen: AnyView? = nil
    @State var couponType: Coupon.CouponType = .coupons
    
    var body: some View {
        ZStack {
            // For Side Menu
            if presentedScreen != nil {
                sideMenuView
            } else {
                TabView(selection: $currentTab) {
                    NavigationStack(path: $nvrouter.eventRoutes) {
                        EventView(vm: .init(router: nvrouter))
                            .navigationDestination(for: AnyScreen.self) { screen in
                                screen.build()
                            }
                    }
                    .tag(0)
                    
                    NavigationStack(path: $nvrouter.couponRoutes) {
                        CouponView(vm: .init(router: nvrouter, couponType: couponType))
                            .navigationDestination(for: AnyScreen.self) { screen in
                                screen.build()
                            }
                            .id(couponType)
                    }
                    .tag(1)
                    
                    NavigationStack(path: $nvrouter.homeRoutes) {
                        PlugHomeView(
                            vm: .init(router: nvrouter),
                            currTab: $currentTab,
                            couponType: $couponType,
                            showSpotlight: $showSpotlight,
                            currHomeSpotlight: $currHomeSpotlight
                        )
                        .navigationDestination(for: AnyScreen.self) { screen in
                            screen.build()
                        }
                    }
                    .tag(2)
                    
                    NavigationStack(path: $nvrouter.rewardRoutes) {
                        RewardsView()
                            .navigationDestination(for: AnyScreen.self) { screen in
                                screen.build()
                            }
                    }
                    .tag(3)
                    
                    NavigationStack(path: $nvrouter.accountRoutes) {
                        ProfileView(vm: .init(router: nvrouter))
                            .navigationDestination(for: AnyScreen.self) { screen in
                                screen.build()
                            }
                    }
                    .tag(4)
                }
            }
            
            TabsLayoutView(currentTab: $currentTab, currSpotlight: $currHomeSpotlight) { tab in
                presentedScreen = nil
                switch tab {
                case 0:
                    selectedMenuTab = .events
                case 1:
                    selectedMenuTab = .coupons
                case 2:
                    selectedMenuTab = .home
                case 3:
                    checkLogin(.rewards)
                case 4:
                    checkLogin(.myAccount)
                default: break
                }
            }
            .frame(maxHeight: .infinity, alignment: .bottom)
            .offset(y: shouldShowTabBar && !isTabBarHidden ? 0 : 250)
            .background(selectedRectBackground)
        }
        .overlay { sideMenuOverlay }
        .onChange(data: currentTab, perform: onChangeCurrentTab)
        .onChange(data: selectedMenuTab, perform: onChangeSelectedMenuTab)
        .onChange(data: currHomeSpotlight, perform: handleSpotlightCount)
        .animation(.spring, value: isSideMenuOpen)
        .animation(.snappy(duration: 0.35), value: shouldShowTabBar)
        .environment(\.isTabBarHidden, $isTabBarHidden)
        .environment(\.isSideMenuOpen, $isSideMenuOpen)
        .ignoresSafeArea(.keyboard)
        .addSpotlightOverlay(show: $showSpotlight, currSpot: $currHomeSpotlight)
    }
}

extension MainTabbedView {
    var shouldShowTabBar: Bool {
        switch Tab(rawValue: currentTab) ?? .event {
            
        case .event:
            return nvrouter.eventRoutes.isEmpty
            
        case .coupon:
            return nvrouter.couponRoutes.isEmpty
            
        case .home:
            return nvrouter.homeRoutes.isEmpty
            
        case .rewards:
            return nvrouter.rewardRoutes.isEmpty
            
        case .account:
            return nvrouter.accountRoutes.isEmpty
        }
    }
    
    @ViewBuilder
    private var sideMenuOverlay: some View {
        if isSideMenuOpen {
            PlugSideMenuView(isOpen: $isSideMenuOpen, selectedMenu: $selectedMenuTab)
                .transition(.asymmetric(insertion: .push(from: .leading), removal: .push(from: .trailing)))
                .onAppear {
                    hideKeyboard()
                }
        }
    }
    
    private var selectedRectBackground: some View {
        Color.white.opacity(0.001)
            .allowsHitTesting(false)
            .overlay(alignment: .bottom) {
                Rectangle()
                    .fill(.appPink)
                    .frame(width: 60, height: 3)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .offset(x: setupXoffset(), y: shouldShowTabBar && selectedMenuTab.isTabBar() ? -50 : 200)
                    .opacity(isTabBarHidden ? 0 : 1)
            }
    }
    
    func setupXoffset() -> CGFloat {
        let offsetStart = AppConstants.screenWidth / 5
        return (CGFloat(currentTab) * offsetStart) + 5
    }
    
    var sideMenuView: some View {
        NavigationStack(path: getNavPath()) {
            presentedScreen
                .navigationDestination(for: AnyScreen.self) { screen in
                    screen.build()
                }
        }
    }
}

#Preview {
    MainTabbedView( language: .constant(Language(rawValue: "en")!))
        .environmentObject(NavRouter())
}

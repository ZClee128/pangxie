//
//  ContentView.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var authViewModel = AuthViewModel()
    @StateObject private var giftCardViewModel = GiftCardViewModel()
    @StateObject private var orderViewModel = OrderViewModel()
    
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // 首页 - 礼品卡列表
            NavigationView {
                HomeView()
            }
            .environmentObject(giftCardViewModel)
            .environmentObject(orderViewModel)
            .environmentObject(authViewModel)
            .tabItem {
                Image(systemName: selectedTab == 0 ? "house.fill" : "house")
                Text("首页")
            }
            .tag(0)
            
            // 订单
            NavigationView {
                OrdersView()
            }
            .environmentObject(orderViewModel)
            .tabItem {
                Image(systemName: selectedTab == 1 ? "bag.fill" : "bag")
                Text("订单")
            }
            .tag(1)
            
            // 我的
            NavigationView {
                MyPageView()
            }
            .environmentObject(authViewModel)
            .tabItem {
                Image(systemName: selectedTab == 2 ? "person.fill" : "person")
                Text("我的")
            }
            .tag(2)
        }
        .accentColor(.crabOrange)
        .preferredColorScheme(.light)  // 强制使用亮色模式
        .onChange(of: authViewModel.currentUser) { newUser in
            // 当用户登录/登出时，更新订单视图的用户ID
            orderViewModel.setUser(userId: newUser?.id)
        }
        .onAppear {
            // 初始化时设置当前用户
            orderViewModel.setUser(userId: authViewModel.currentUser?.id)
        }
    }
}

#Preview {
    ContentView()
}

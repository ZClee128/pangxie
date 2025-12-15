//
//  HomeView.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = GiftCardViewModel()
    @State private var searchText = ""
    @State private var scrollOffset: CGFloat = 0
    
    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var filteredCards: [GiftCard] {
        if searchText.isEmpty {
            return viewModel.giftCards
        }
        return viewModel.giftCards.filter {
            $0.name.contains(searchText) || String(Int($0.price)).contains(searchText)
        }
    }
    
    var body: some View {
        ZStack(alignment: .top) {
            // 渐变背景
            LinearGradient(
                colors: [
                    Color.crabOrange.opacity(0.1),
                    Color.coralPink.opacity(0.05),
                    Color.creamBg
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // 自定义标题栏
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("阳澄湖大闸蟹")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [Color.crabOrange, Color.coralPink],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                        Text("精选蟹礼·品味生活")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                    
                    // 装饰性螃蟹图标
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [Color.crabOrange.opacity(0.2), Color.coralPink.opacity(0.2)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 50, height: 50)
                        
                        Image(systemName: "fossil.shell")
                            .font(.title2)
                            .foregroundColor(.crabOrange)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 16)
                
                // 搜索栏
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    
                    TextField("搜索礼品卡...", text: $searchText)
                        .font(.system(size: 15))
                }
                .padding(12)
                .background(
                    RoundedRectangle(cornerRadius: 15)
                        .fill(Color.white)
                        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
                )
                .padding(.horizontal, 20)
                .padding(.bottom, 16)
                
                // 礼品卡网格
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(filteredCards) { giftCard in
                            NavigationLink(destination: GiftCardDetailView(giftCard: giftCard)) {
                                GiftCardCell(giftCard: giftCard)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(16)
                }
            }
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationView {
        HomeView()
    }
}

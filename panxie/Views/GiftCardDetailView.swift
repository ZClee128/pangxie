//
//  GiftCardDetailView.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import SwiftUI

struct GiftCardDetailView: View {
    let giftCard: GiftCard
    @EnvironmentObject var orderViewModel: OrderViewModel
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var currentOrder: Order?
    @State private var showLoginSheet = false
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // 产品图片
                Image(giftCard.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 300)
                    .clipped()
                    .cornerRadius(20)
                    .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
                
                // 价格和数量
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        HStack(alignment: .top, spacing: 2) {
                            Text("¥")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.crabOrange)
                            Text(String(format: "%.0f", giftCard.price))
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(.crabOrange)
                        }
                        
                        Spacer()
                        
                        HStack(spacing: 6) {
                            Image(systemName: "fish.fill")
                                .foregroundColor(.crabOrange)
                            Text(giftCard.crabCount)
                                .font(.headline)
                                .foregroundColor(.crabOrange)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color.lightOrange)
                        .cornerRadius(12)
                    }
                    
                    Text(giftCard.name)
                        .font(.title2)
                        .fontWeight(.bold)
                }
                .padding(.horizontal)
                
                Divider()
                    .padding(.horizontal)
                
                // 产品规格
                VStack(alignment: .leading, spacing: 12) {
                    Text("产品规格")
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text(giftCard.specs)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .padding(.vertical, 8)
                        .padding(.horizontal, 12)
                        .background(Color.lightOrange.opacity(0.3))
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                
                // 产品描述
                VStack(alignment: .leading, spacing: 12) {
                    Text("产品介绍")
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text(giftCard.description)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .lineSpacing(6)
                }
                .padding(.horizontal)
                
                Spacer(minLength: 100)
            }
            .padding(.vertical)
        }
        .background(Color.creamBg.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .overlay(
            // 底部购买按钮
            VStack {
                Spacer()
                Button(action: {
                    // 检查登录状态
                    if !authViewModel.isLoggedIn {
                        showLoginSheet = true
                    } else {
                        let newOrder = orderViewModel.createOrder(for: giftCard)
                        currentOrder = newOrder
                    }
                }) {
                    HStack {
                        Image(systemName: "cart.fill")
                        Text("立即购买")
                            .fontWeight(.bold)
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.crabOrange, Color.coralPink]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(16)
                    .shadow(color: Color.crabOrange.opacity(0.3), radius: 8, x: 0, y: 4)
                }
                .padding(.horizontal)
                .padding(.bottom, 16)
                .background(
                    Color.creamBg
                        .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: -5)
                        .mask(Rectangle().padding(.top, -20))
                )
            }
        )
        .sheet(item: $currentOrder) { order in
            QRCodeView(
                order: order,
                onPaymentConfirmed: {
                    orderViewModel.updateOrderStatus(orderId: order.id, status: .paid)
                    currentOrder = nil
                }
            )
        }
        .sheet(isPresented: $showLoginSheet) {
            LoginView()
        }
    }
}

#Preview {
    NavigationView {
        GiftCardDetailView(giftCard: MockData.giftCards[0])
            .environmentObject(OrderViewModel())
    }
}

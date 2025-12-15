//
//  OrdersView.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import SwiftUI

struct OrdersView: View {
    @EnvironmentObject var orderViewModel: OrderViewModel
    @State private var selectedTab = 0
    @State private var selectedOrder: Order? {
        didSet {
            print("📦 selectedOrder changed: \(selectedOrder?.id ?? "nil")")
        }
    }
    
    var filteredOrders: [Order] {
        switch selectedTab {
        case 0: return orderViewModel.orders
        case 1: return orderViewModel.pendingOrders
        case 2: return orderViewModel.paidOrders
        default: return orderViewModel.orders
        }
    }
    
    var body: some View {
        ZStack(alignment: .top) {
            // 渐变背景
            LinearGradient(
                colors: [
                    Color.softBlue.opacity(0.1),
                    Color.creamBg
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // 统计卡片
                HStack(spacing: 12) {
                    StatCard(
                        icon: "bag.fill",
                        title: "全部",
                        count: orderViewModel.orders.count,
                        color: .softBlue
                    )
                    StatCard(
                        icon: "clock.fill",
                        title: "待支付",
                        count: orderViewModel.pendingOrders.count,
                        color: .pendingYellow
                    )
                    StatCard(
                        icon: "checkmark.seal.fill",
                        title: "已支付",
                        count: orderViewModel.paidOrders.count,
                        color: .paidGreen
                    )
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                
                // 自定义Tab选择器
                HStack(spacing: 0) {
                    ModernTabButton(title: "全部", isSelected: selectedTab == 0) {
                        withAnimation(.spring(response: 0.3)) {
                            selectedTab = 0
                        }
                    }
                    ModernTabButton(title: "待支付", isSelected: selectedTab == 1) {
                        withAnimation(.spring(response: 0.3)) {
                            selectedTab = 1
                        }
                    }
                    ModernTabButton(title: "已支付", isSelected: selectedTab == 2) {
                        withAnimation(.spring(response: 0.3)) {
                            selectedTab = 2
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(Color.white.opacity(0.8))
                
                Divider()
                
                // 订单列表
                if filteredOrders.isEmpty {
                    // 空状态
                    VStack(spacing: 20) {
                        Spacer()
                        
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color.crabOrange.opacity(0.1), Color.coralPink.opacity(0.05)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 120, height: 120)
                            
                            Image(systemName: "tray.fill")
                                .font(.system(size: 50))
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [Color.gray.opacity(0.5), Color.gray.opacity(0.3)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                        }
                        
                        Text("暂无订单")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundColor(.primary)
                        Text("快去选购心仪的螃蟹礼品卡吧！")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(filteredOrders) { order in
                                OrderCell(order: order)
                                    .onTapGesture {
                                        if order.status == .pending {
                                            print("🖱️ Tapped pending order: \(order.id)")
                                            selectedOrder = order
                                        }
                                    }
                            }
                        }
                        .padding(16)
                    }
                }
            }
            .navigationTitle("我的订单")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                orderViewModel.loadOrders()
            }
        }
        .sheet(item: $selectedOrder) { order in
            QRCodeView(
                order: order,
                onPaymentConfirmed: {
                    print("💳 Payment confirmed for order: \(order.id)")
                    orderViewModel.updateOrderStatus(orderId: order.id, status: .paid)
                    selectedOrder = nil  // 关闭sheet
                }
            )
            .onAppear {
                print("✨ QRCodeView appeared for order: \(order.id)")
            }
        }
    }
}

// 统计卡片组件
struct StatCard: View {
    let icon: String
    let title: String
    let count: Int
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(color)
            
            Text("\(count)")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.primary)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
        )
    }
}

// 现代化Tab按钮
struct ModernTabButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Text(title)
                    .font(.system(size: 15, weight: isSelected ? .bold : .medium))
                    .foregroundColor(isSelected ? .crabOrange : .secondary)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 8)
                
                if isSelected {
                    Capsule()
                        .fill(
                            LinearGradient(
                                colors: [Color.crabOrange, Color.coralPink],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(height: 3)
                        .frame(maxWidth: .infinity)
                        .transition(.scale.combined(with: .opacity))
                } else {
                    Capsule()
                        .fill(Color.clear)
                        .frame(height: 3)
                        .frame(maxWidth: .infinity)
                }
            }
        }
        .frame(maxWidth: .infinity)
    }
}

struct TabButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Text(title)
                    .font(.system(size: 16, weight: isSelected ? .bold : .regular))
                    .foregroundColor(isSelected ? .crabOrange : .secondary)
                
                if isSelected {
                    Capsule()
                        .fill(Color.crabOrange)
                        .frame(height: 3)
                } else {
                    Capsule()
                        .fill(Color.clear)
                        .frame(height: 3)
                }
            }
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    OrdersView()
        .environmentObject(OrderViewModel())
}

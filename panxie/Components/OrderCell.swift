//
//  OrderCell.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import SwiftUI

struct OrderCell: View {
    let order: Order
    @State private var appear = false
    
    var statusColor: Color {
        switch order.status {
        case .pending:
            return .pendingYellow
        case .paid:
            return .paidGreen
        case .completed:
            return .completedGray
        }
    }
    
    var statusIcon: String {
        switch order.status {
        case .pending:
            return "hourglass"
        case .paid:
            return "checkmark.seal.fill"
        case .completed:
            return "shippingbox.fill"
        }
    }
    
    var body: some View {
        HStack(spacing: 0) {
            // 左侧时间线指示器
            VStack(spacing: 4) {
                ZStack {
                    Circle()
                        .fill(statusColor.opacity(0.2))
                        .frame(width: 44, height: 44)
                    
                    Circle()
                        .fill(statusColor)
                        .frame(width: 32, height: 32)
                    
                    Image(systemName: statusIcon)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                }
                
                Rectangle()
                    .fill(statusColor.opacity(0.3))
                    .frame(width: 2)
                    .frame(maxHeight: .infinity)
            }
            .frame(width: 60)
            
            // 主要内容区域
            VStack(alignment: .leading, spacing: 0) {
                // 顶部信息
                HStack(alignment: .top) {
                    // 产品图片
                    Image(order.giftCard.imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 90, height: 90)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(
                                    LinearGradient(
                                        colors: [statusColor.opacity(0.5), statusColor.opacity(0.1)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ),
                                    lineWidth: 2
                                )
                        )
                    
                    VStack(alignment: .leading, spacing: 6) {
                        Text(order.giftCard.name)
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(.primary)
                            .lineLimit(2)
                        
                        Text(order.formattedDate)
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        HStack(spacing: 4) {
                            Image(systemName: "number")
                                .font(.caption2)
                            Text(order.id.prefix(12))
                                .font(.caption2)
                        }
                        .foregroundColor(.secondary)
                        
                        Spacer()
                        
                        // 价格标签
                        HStack(alignment: .firstTextBaseline, spacing: 2) {
                            Text("¥")
                                .font(.system(size: 12, weight: .bold))
                            Text(String(format: "%.0f", order.giftCard.price))
                                .font(.system(size: 18, weight: .bold))
                        }
                        .foregroundColor(.crabOrange)
                    }
                    .padding(.leading, 12)
                }
                .padding(16)
                
                // 底部状态栏
                HStack {
                    HStack(spacing: 6) {
                        Circle()
                            .fill(statusColor)
                            .frame(width: 6, height: 6)
                        
                        Text(order.status.rawValue)
                            .font(.caption)
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(statusColor)
                    
                    Spacer()
                    
                    if order.status == .pending {
                        HStack(spacing: 4) {
                            Image(systemName: "qrcode")
                                .font(.caption2)
                            Text("点击支付")
                                .font(.caption)
                        }
                        .foregroundColor(.crabOrange)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(
                    LinearGradient(
                        colors: [statusColor.opacity(0.08), statusColor.opacity(0.02)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
            }
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.gray.opacity(0.1), lineWidth: 1)
            )
        }
        .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
        .opacity(appear ? 1 : 0)
        .offset(x: appear ? 0 : 20)
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.7).delay(0.1)) {
                appear = true
            }
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        OrderCell(order: Order(giftCard: MockData.giftCards[0], status: .pending))
        OrderCell(order: Order(giftCard: MockData.giftCards[1], status: .paid))
        OrderCell(order: Order(giftCard: MockData.giftCards[2], status: .completed))
    }
    .padding()
    .background(Color.creamBg)
}

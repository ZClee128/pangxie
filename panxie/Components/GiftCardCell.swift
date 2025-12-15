//
//  GiftCardCell.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import SwiftUI

struct GiftCardCell: View {
    let giftCard: GiftCard
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // 产品图片区域 - 带渐变叠加
            ZStack(alignment: .topTrailing) {
                Image(giftCard.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: UIScreen.main.bounds.width / 2 - 24, height: 160)
                    .clipped()
                
                // 渐变遮罩
                LinearGradient(
                    colors: [
                        Color.black.opacity(0.0),
                        Color.black.opacity(0.3)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 160)
                
                // 螃蟹数量标签 - 优化可见性
                HStack(spacing: 4) {
                    Image(systemName: "tropicalstorm")
                        .font(.caption2)
                        .fontWeight(.bold)
                    Text(giftCard.crabCount)
                        .font(.caption)
                        .fontWeight(.bold)
                }
                .foregroundColor(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .background(
                    ZStack {
                        // 实心渐变背景
                        LinearGradient(
                            colors: [Color.crabOrange, Color.coralPink],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                        .opacity(0.95)
                    }
                )
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.white.opacity(0.5), lineWidth: 1.5)
                )
                .shadow(color: Color.black.opacity(0.3), radius: 3, x: 0, y: 2)
                .padding(8)
            }
            .frame(height: 160)
            
            // 信息区域 - 渐变背景
            VStack(alignment: .leading, spacing: 8) {
                Text(giftCard.name)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.primary)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
                
                HStack(alignment: .firstTextBaseline, spacing: 2) {
                    Text("¥")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(.crabOrange)
                    Text(String(format: "%.0f", giftCard.price))
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.crabOrange)
                    
                    Spacer()
                }
            }
            .padding(12)
            .background(
                LinearGradient(
                    colors: [Color.white, Color.creamBg],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay(
            // 渐变边框
            RoundedRectangle(cornerRadius: 20)
                .stroke(
                    LinearGradient(
                        colors: [
                            Color.crabOrange.opacity(0.3),
                            Color.coralPink.opacity(0.2),
                            Color.softBlue.opacity(0.1)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 2
                )
        )
        .shadow(
            color: Color.black.opacity(0.08),
            radius: 10,
            x: 0,
            y: 6
        )
    }
}

#Preview {
    GiftCardCell(giftCard: MockData.giftCards[0])
        .padding()
        .background(Color.creamBg)
}

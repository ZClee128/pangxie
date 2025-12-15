//
//  QRCodeView.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import SwiftUI

struct QRCodeView: View {
    let order: Order
    @Environment(\.dismiss) private var dismiss
    let onPaymentConfirmed: () -> Void
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    Spacer().frame(height: 20)
                    
                    // 二维码
                    Group {
                        if let qrImage = QRCodeGenerator.generate(from: order.qrCodeString) {
                            Image(uiImage: qrImage)
                                .interpolation(.none)
                                .resizable()
                                .frame(width: 220, height: 220)
                                .padding(20)
                                .background(Color.white)
                                .cornerRadius(16)
                                .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
                        } else {
                            Rectangle()
                                .fill(Color.gray.opacity(0.2))
                                .frame(width: 220, height: 220)
                                .cornerRadius(16)
                                .overlay(
                                    VStack(spacing: 8) {
                                        Image(systemName: "qrcode")
                                            .font(.system(size: 40))
                                            .foregroundColor(.gray)
                                        Text("二维码生成失败")
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                    }
                                )
                        }
                    }
                    
                    // 金额显示
                    VStack(spacing: 8) {
                        Text("支付金额")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        HStack(alignment: .top, spacing: 3) {
                            Text("¥")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.crabOrange)
                            Text(String(format: "%.0f", order.giftCard.price))
                                .font(.system(size: 42, weight: .bold))
                                .foregroundColor(.crabOrange)
                        }
                    }
                    .padding(.top, 8)
                    
                    // 商品信息
                    VStack(spacing: 8) {
                        Text(order.giftCard.name)
                            .font(.body)
                            .fontWeight(.medium)
                            .foregroundColor(.primary)
                            .lineLimit(3)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 24)
                        
                        Text("订单号: \(order.id.prefix(12))...")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Text(order.formattedDate)
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
//                    // 提示文字
//                    VStack(spacing: 4) {
//                        Text("请使用支付宝或微信扫码支付")
//                            .font(.caption)
//                            .foregroundColor(.secondary)
//                        Text("支付完成后订单将自动更新")
//                            .font(.caption2)
//                            .foregroundColor(.secondary.opacity(0.7))
//                    }
//                    .padding(.bottom, 20)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(red: 0.98, green: 0.98, blue: 0.95))
            .navigationTitle("扫码支付")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title3)
                            .foregroundColor(.gray)
                    }
                }
            }
        }
        .preferredColorScheme(.light)
        .onAppear {
            print("🔍 QRCodeView appeared")
            print("📦 Order ID: \(order.id)")
            print("🎁 GiftCard: \(order.giftCard.name)")
            print("💰 Price: \(order.giftCard.price)")
            print("🔢 QR String: \(order.qrCodeString)")
        }
    }
}

#Preview {
    QRCodeView(
        order: Order(giftCard: MockData.giftCards[0]),
        onPaymentConfirmed: {}
    )
}

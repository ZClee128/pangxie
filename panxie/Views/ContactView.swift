//
//  ContactView.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import SwiftUI

struct ContactView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // 客服邮箱
                ContactCard(
                    icon: "envelope.fill",
                    iconColor: .crabOrange,
                    title: "客服邮箱",
                    content: "zmy0010hy@163.com",
                    actionTitle: "发送邮件"
                ) {
                    if let url = URL(string: "mailto:zmy0010hy@163.com") {
                        UIApplication.shared.open(url)
                    }
                }
                
                // 客服电话
                ContactCard(
                    icon: "phone.fill",
                    iconColor: .softBlue,
                    title: "客服热线",
                    content: "400-888-6666",
                    actionTitle: "拨打电话"
                ) {
                    if let url = URL(string: "tel://4008886666") {
                        UIApplication.shared.open(url)
                    }
                }
                
                // 营业时间
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 12) {
                        Image(systemName: "clock.fill")
                            .font(.title2)
                            .foregroundColor(.white)
                            .frame(width: 50, height: 50)
                            .background(Color.coralPink)
                            .cornerRadius(12)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("营业时间")
                                .font(.headline)
                                .foregroundColor(.primary)
                            Text("周一至周日 9:00-21:00")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
                }
                .padding(.horizontal)
                
                // 微信客服（占位符）
                VStack(spacing: 16) {
                    Text("微信客服")
                        .font(.headline)
                    
                    Image(systemName: "qrcode")
                        .font(.system(size: 120))
                        .foregroundColor(.gray.opacity(0.3))
                        .frame(width: 150, height: 150)
                        .background(Color.white)
                        .cornerRadius(12)
                    
                    Text("扫描二维码添加客服微信")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(16)
                .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
                .padding(.horizontal)
                
                Spacer(minLength: 40)
            }
            .padding(.vertical, 20)
        }
        .background(Color.creamBg.ignoresSafeArea())
        .navigationTitle("客服售后")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct ContactCard: View {
    let icon: String
    let iconColor: Color
    let title: String
    let content: String
    let actionTitle: String
    let action: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(.white)
                    .frame(width: 50, height: 50)
                    .background(iconColor)
                    .cornerRadius(12)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.primary)
                    Text(content)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
            }
            
            Button(action: action) {
                Text(actionTitle)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(iconColor)
                    .cornerRadius(8)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
        .padding(.horizontal)
    }
}

#Preview {
    NavigationView {
        ContactView()
    }
}

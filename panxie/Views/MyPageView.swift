//
//  MyPageView.swift
//  panxie
//
//  Created by zclee on 2025/12/15.
//

import SwiftUI

struct MyPageView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var showLoginSheet = false
    @State private var showDeleteAlert = false
    
    var body: some View {
        
            ScrollView {
                VStack(spacing: 24) {
                    if authViewModel.isLoggedIn {
                        // 已登录状态
                        loggedInView
                    } else {
                        // 未登录状态
                        loggedOutView
                    }
                }
                .padding(.vertical, 20)
            }
            .background(Color.creamBg.ignoresSafeArea())
            .navigationTitle("我的")
            .navigationBarTitleDisplayMode(.large)
        .sheet(isPresented: $showLoginSheet) {
            LoginView()
        }
        .alert("注销账户", isPresented: $showDeleteAlert) {
            Button("取消", role: .cancel) { }
            Button("确认注销", role: .destructive) {
                authViewModel.deleteAccount()
            }
        } message: {
            Text("确定要注销账户吗？所有数据将被清除且无法恢复。")
        }
    }
    
    // MARK: - 已登录视图
    var loggedInView: some View {
        VStack(spacing: 20) {
            // 用户信息卡片
            VStack(spacing: 16) {
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.crabOrange, Color.coralPink],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                
                if let user = authViewModel.currentUser {
                    Text(user.name)
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text(user.email)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 30)
            .background(Color.white)
            .cornerRadius(16)
            .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
            .padding(.horizontal)
            
            // 功能菜单
            VStack(spacing: 12) {
                NavigationLink(destination: PrivacyPolicyView()) {
                    MenuRow(icon: "doc.text.fill", title: "隐私协议", color: .softBlue)
                }
                
                Divider()
                    .padding(.leading, 60)
                
                Button(action: {
                    if let url = URL(string: "mailto:zmy0010hy@163.com") {
                        UIApplication.shared.open(url)
                    }
                }) {
                    MenuRow(icon: "phone.fill", title: "客服售后", color: .crabOrange)
                }
            }
            .background(Color.white)
            .cornerRadius(16)
            .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
            .padding(.horizontal)
            
            // 退出登录按钮
            Button(action: {
                authViewModel.logout()
            }) {
                HStack {
                    Image(systemName: "rectangle.portrait.and.arrow.right")
                    Text("退出登录")
                        .fontWeight(.medium)
                }
                .foregroundColor(.orange)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.white)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.orange.opacity(0.3), lineWidth: 1)
                )
            }
            .padding(.horizontal)
            
            // 注销账户按钮
            Button(action: {
                showDeleteAlert = true
            }) {
                HStack {
                    Image(systemName: "trash.fill")
                    Text("注销账户")
                        .fontWeight(.medium)
                }
                .foregroundColor(.red)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.white)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.red.opacity(0.3), lineWidth: 1)
                )
            }
            .padding(.horizontal)
        }
    }
    
    // MARK: - 未登录视图
    var loggedOutView: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 60)
            
            // 可爱图标
            Image(systemName: "fish.circle.fill")
                .font(.system(size: 100))
                .foregroundStyle(
                    LinearGradient(
                        colors: [Color.crabOrange, Color.coralPink],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            Text("登录后享受更多服务")
                .font(.title3)
                .fontWeight(.bold)
            
            Text("查看订单、管理个人信息")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            // 登录按钮
            Button(action: {
                showLoginSheet = true
            }) {
                Text("登录 / 注册")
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
                    .cornerRadius(12)
                    .shadow(color: Color.crabOrange.opacity(0.3), radius: 8, x: 0, y: 4)
            }
            .padding(.horizontal, 40)
            .padding(.top, 20)
            
            Spacer()
            
            // 访客功能
            VStack(spacing: 12) {
                NavigationLink(destination: PrivacyPolicyView()) {
                    MenuRow(icon: "doc.text.fill", title: "隐私协议", color: .softBlue)
                }
                
                Divider()
                    .padding(.leading, 60)
                
                NavigationLink(destination: ContactView()) {
                    MenuRow(icon: "phone.fill", title: "联系我们", color: .crabOrange)
                }
            }
            .background(Color.white)
            .cornerRadius(16)
            .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
            .padding(.horizontal)
        }
    }
}

struct MenuRow: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.white)
                .frame(width: 40, height: 40)
                .background(color)
                .cornerRadius(10)
            
            Text(title)
                .font(.body)
                .foregroundColor(.primary)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
    }
}

#Preview {
    MyPageView()
        .environmentObject(AuthViewModel())
}

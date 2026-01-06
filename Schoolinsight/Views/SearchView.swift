//
//  SearchView.swift
//  Schoolinsight
//
//  Created by 徐化军 on 2026/1/5.
//

import SwiftUI

struct SearchView: View {
    @StateObject private var viewModel = SchoolViewModel()
    @StateObject private var compareViewModel = CompareViewModel()
    @State private var searchText = ""
    @State private var showingDetail: School?
    @State private var showingCompare = false
    
    // 主色调（红色）
    private var primaryColor: Color {
        Color(hex: Constants.primaryColor) ?? .red
    }
    
    // App Icon
    private var appIcon: UIImage? {
        // 方法1: 尝试从 Assets 中获取 AppIcon
        if let icon = UIImage(named: "AppIcon") {
            return icon
        }
        
        // 方法2: 尝试从 Bundle 中获取图标
        if let icons = Bundle.main.infoDictionary?["CFBundleIcons"] as? [String: Any],
           let primaryIcon = icons["CFBundlePrimaryIcon"] as? [String: Any],
           let iconFiles = primaryIcon["CFBundleIconFiles"] as? [String],
           let lastIcon = iconFiles.last {
            return UIImage(named: lastIcon)
        }
        
        // 方法3: 尝试直接使用图标文件名
        if let icon = UIImage(named: "网站图标") {
            return icon
        }
        
        return nil
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // 应用头部
                    headerView
                    
                    // 主标题和描述
                    titleSection
                    
                    // 搜索区域
                    searchSection
                    
                    // 警告信息框
                    warningSection
                    
                    // 错误提示
                    if let errorMessage = viewModel.errorMessage {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .padding(.horizontal)
                    }
                    
                    // 可能的学校名称提示
                    if !viewModel.possibleSchoolNames.isEmpty {
                        possibleSchoolsSection
                    }
                    
                    // 内容区域
                    contentSection
                }
                .padding(.horizontal)
                .padding(.top, 8)
            }
            .navigationBarHidden(true)
            .sheet(item: $showingDetail) { school in
                SchoolDetailView(school: school)
            }
            .sheet(isPresented: $showingCompare) {
                CompareView(
                    allSchools: viewModel.schools,
                    compareViewModel: compareViewModel
                )
            }
            .overlay(alignment: .bottom) {
                if compareViewModel.hasSelection {
                    CompareBar(viewModel: compareViewModel) {
                        showingCompare = true
                    }
                }
            }
        }
    }
    
    // MARK: - Header View
    private var headerView: some View {
        HStack {
            // Logo
            ZStack {
                Circle()
                    .fill(Color.white)
                    .frame(width: 44, height: 44)
                    .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
                
                if let appIcon = appIcon {
                    Image(uiImage: appIcon)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 40, height: 40)
                        .clipShape(Circle())
                } else {
                    // 备用图标
                    Image(systemName: "app.fill")
                        .font(.system(size: 24))
                        .foregroundColor(.black)
                }
            }
            
            Spacer()
            
            // MooApp Family 按钮
            Button(action: {
                if let url = URL(string: "https://mooyu.cc/download.html") {
                    UIApplication.shared.open(url)
                }
            }) {
                Text("MooApp Family")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.black)
                    .cornerRadius(8)
            }
        }
        .padding(.horizontal, 4)
    }
    
    // MARK: - Title Section
    private var titleSection: some View {
        VStack(spacing: 8) {
            Text("School Insight")
                .font(.system(size: 36, weight: .bold))
                .foregroundColor(.primary)
            
            Text("查询和对比学校信息,做出明智的选择")
                .font(.system(size: 14))
                .foregroundColor(.secondary)
        }
        .multilineTextAlignment(.center)
    }
    
    // MARK: - Search Section
    private var searchSection: some View {
        VStack(spacing: 12) {
            TextField("搜索学校名称...", text: $searchText)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .font(.system(size: 16))
                .padding(.horizontal, 4)
                .onSubmit {
                    viewModel.search(query: searchText)
                }
            
            Button(action: {
                viewModel.search(query: searchText)
            }) {
                Text("搜索")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(primaryColor)
                    .cornerRadius(8)
            }
            .padding(.horizontal, 4)
        }
    }
    
    // MARK: - Warning Section
    private var warningSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundColor(.orange)
                    .font(.system(size: 20))
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("数据来源说明")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.primary)
                    
                    Text("本平台所有学校数据均来自AI自动搜索和整理,数据可能存在延迟或不完整的情况,仅供参考使用,不构成任何决策建议。")
                        .font(.system(size: 13))
                        .foregroundColor(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                    
                    Text("评估得分说明")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.primary)
                        .padding(.top, 4)
                    
                    Text("AI评估得分仅代表算法分析结果,基于公开信息进行综合评估,不代表官方评价或权威认证,仅供参考,请结合实际情况谨慎判断。")
                        .font(.system(size: 13))
                        .foregroundColor(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .padding(16)
        .background(Color.yellow.opacity(0.15))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.yellow.opacity(0.3), lineWidth: 1)
        )
    }
    
    // MARK: - Possible Schools Section
    private var possibleSchoolsSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("是否在找以下学校？")
                .font(.caption)
                .foregroundColor(.secondary)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(viewModel.possibleSchoolNames, id: \.self) { name in
                        Button(name) {
                            viewModel.createSchool(name: name)
                        }
                        .buttonStyle(.bordered)
                        .font(.caption)
                    }
                }
            }
        }
    }
    
    // MARK: - Content Section
    @ViewBuilder
    private var contentSection: some View {
        if viewModel.isLoading {
            VStack(spacing: 16) {
                ProgressView()
                Text("AI 评估中，请耐心等候...")
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 60)
        } else if viewModel.schools.isEmpty && !searchText.isEmpty {
            VStack(spacing: 16) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 50))
                    .foregroundColor(.secondary)
                Text("未找到相关学校")
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 60)
        } else if !viewModel.schools.isEmpty {
            SchoolListView(
                schools: viewModel.schools,
                compareViewModel: compareViewModel,
                onSchoolTap: { school in
                    showingDetail = school
                }
            )
        } else {
            // 空状态
            VStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(Color.gray.opacity(0.1))
                        .frame(width: 80, height: 80)
                    
                    Image(systemName: "minus")
                        .font(.system(size: 40, weight: .thin))
                        .foregroundColor(.gray.opacity(0.5))
                }
                
                VStack(spacing: 8) {
                    Text("请输入搜索关键词")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.secondary)
                    
                    Text("在上方搜索框中输入学校名称进行查询")
                        .font(.system(size: 14))
                        .foregroundColor(.secondary)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 60)
        }
    }
}

// MARK: - Color Extension
extension Color {
    init?(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            return nil
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

#Preview {
    SearchView()
}

#Preview {
    SearchView()
}


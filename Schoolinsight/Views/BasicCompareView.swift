//
//  BasicCompareView.swift
//  Schoolinsight
//
//  Created by 徐化军 on 2026/1/5.
//

import SwiftUI

struct BasicCompareView: View {
    let schools: [School]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                // 基本信息
                CompareSection(title: "基本信息", schools: schools) { school in
                    VStack(alignment: .leading, spacing: 8) {
                        CompareRow(label: "网址", value: school.website)
                        CompareRow(label: "国家", value: school.country)
                        CompareRow(label: "城市", value: school.city)
                        CompareRow(label: "性质", value: school.nature)
                        CompareRow(label: "涵盖学段", value: school.coveredStages)
                    }
                }
                
                // 学段设置
                CompareSection(title: "学段设置", schools: schools) { school in
                    VStack(alignment: .leading, spacing: 8) {
                        CompareRow(label: "幼儿园", value: school.kindergarten)
                        CompareRow(label: "小学", value: school.primary)
                        CompareRow(label: "初中", value: school.juniorHigh)
                        CompareRow(label: "高中", value: school.seniorHigh)
                    }
                }
                
                // IB课程
                CompareSection(title: "IB课程", schools: schools) { school in
                    VStack(alignment: .leading, spacing: 8) {
                        CompareRow(label: "PYP", value: school.ibPYP)
                        CompareRow(label: "MYP", value: school.ibMYP)
                        CompareRow(label: "DP", value: school.ibDP)
                        CompareRow(label: "CP", value: school.ibCP)
                    }
                }
                
                // 其他课程
                CompareSection(title: "其他课程", schools: schools) { school in
                    VStack(alignment: .leading, spacing: 8) {
                        CompareRow(label: "A-Level", value: school.aLevel)
                        CompareRow(label: "AP", value: school.ap)
                        CompareRow(label: "加拿大课程", value: school.canadian)
                        CompareRow(label: "澳大利亚课程", value: school.australian)
                        CompareRow(label: "IGCSE", value: school.igcse)
                        if let other = school.otherCourses, !other.isEmpty {
                            CompareRow(label: "其他", value: other)
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
        }
    }
}

struct CompareSection<Content: View>: View {
    let title: String
    let schools: [School]
    let content: (School) -> Content
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // 标题
            Text(title)
                .font(.headline)
                .fontWeight(.semibold)
                .foregroundStyle(.primary)
            
            // 学校对比卡片
            ForEach(schools) { school in
                VStack(alignment: .leading, spacing: 8) {
                    // 学校名称
                    Text(school.name)
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundStyle(.primary)
                        .padding(.bottom, 4)
                    
                    // 内容
                    content(school)
                }
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.secondarySystemBackground))
                .clipShape(.rect(cornerRadius: 12, style: .continuous))
            }
        }
        .padding(16)
        .background(Color(.secondarySystemBackground))
        .clipShape(.rect(cornerRadius: 15, style: .continuous))
        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

struct CompareRow: View {
    let label: String
    let value: String?
    
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
                .frame(width: 80, alignment: .leading)
            Spacer()
            Text(value ?? "无")
                .font(.caption)
                .foregroundStyle(.primary)
                .multilineTextAlignment(.trailing)
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
    }
}

#Preview {
    BasicCompareView(schools: [])
}


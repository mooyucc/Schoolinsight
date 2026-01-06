//
//  SchoolDetailView.swift
//  Schoolinsight
//
//  Created by 徐化军 on 2026/1/5.
//

import SwiftUI

struct SchoolDetailView: View {
    let school: School
    @Environment(\.dismiss) var dismiss
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    // 主色调
    private var primaryColor: Color {
        Color(hex: Constants.primaryColor) ?? .red
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    // 顶部红色横幅
                    VStack(alignment: .leading, spacing: 4) {
                        Text(school.name)
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                        
                        HStack(spacing: 8) {
                            if let nature = school.nature {
                                Text(nature)
                                    .font(.caption)
                                    .foregroundStyle(.white.opacity(0.9))
                            }
                            if let stages = school.coveredStages {
                                Text("・\(stages)")
                                    .font(.caption)
                                    .foregroundStyle(.white.opacity(0.9))
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, horizontalSizeClass == .regular ? 32 : 16)
                    .padding(.vertical, 20)
                    .background(primaryColor)
                    
                    VStack(alignment: .leading, spacing: 20) {
                        // 基本信息
                        SectionView(title: "基本信息") {
                        InfoRow(label: "学校名称", value: school.name)
                        if let website = school.website {
                            InfoRow(label: "网址", value: website, isLink: true)
                        }
                        if let country = school.country {
                            InfoRow(label: "国家", value: country)
                        }
                        if let city = school.city {
                            InfoRow(label: "城市", value: city)
                        }
                        if let nature = school.nature {
                            InfoRow(label: "学校性质", value: nature)
                        }
                        if let stages = school.coveredStages {
                            InfoRow(label: "涵盖学段", value: stages)
                        }
                    }
                    
                    // 学段设置
                    SectionView(title: "学段设置") {
                        InfoRow(label: "幼儿园", value: school.kindergarten ?? "无")
                        InfoRow(label: "小学", value: school.primary ?? "无")
                        InfoRow(label: "初中", value: school.juniorHigh ?? "无")
                        InfoRow(label: "高中", value: school.seniorHigh ?? "无")
                    }
                    
                    // IB课程
                    SectionView(title: "IB课程") {
                        InfoRow(label: "PYP", value: school.ibPYP ?? "无")
                        InfoRow(label: "MYP", value: school.ibMYP ?? "无")
                        InfoRow(label: "DP", value: school.ibDP ?? "无")
                        InfoRow(label: "CP", value: school.ibCP ?? "无")
                    }
                    
                    // 其他课程
                    SectionView(title: "其他课程") {
                        InfoRow(label: "A-Level", value: school.aLevel ?? "无")
                        InfoRow(label: "AP", value: school.ap ?? "无")
                        InfoRow(label: "加拿大课程", value: school.canadian ?? "无")
                        InfoRow(label: "澳大利亚课程", value: school.australian ?? "无")
                        InfoRow(label: "IGCSE", value: school.igcse ?? "无")
                        if let other = school.otherCourses, !other.isEmpty {
                            InfoRow(label: "其他课程", value: other)
                        }
                    }
                    
                    // AI评估
                    if let totalScore = school.ai评估总分 {
                        SectionView(title: "AI评估") {
                            InfoRow(label: "总分", value: String(format: "%.1f", totalScore))
                            
                            // 可以添加更多AI评估字段
                        }
                    }
                    
                    // 学校总结
                    if let finalSummary = school.ai评估最终总结JSON, let summary = parseSchoolSummary(finalSummary) {
                        VStack(alignment: .leading, spacing: 20) {
                            // 大标题
                            HStack(spacing: 8) {
                                Rectangle()
                                    .fill(primaryColor)
                                    .frame(width: 3)
                                    .frame(height: 18)
                                
                                Text("学校总结")
                                    .font(.headline)
                                    .fontWeight(.semibold)
                                    .foregroundStyle(.primary)
                            }
                            
                            // 学校总结内容
                            VStack(alignment: .leading, spacing: 12) {
                                if let strengths = summary.strengths {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("优势")
                                            .font(.subheadline)
                                            .fontWeight(.medium)
                                            .foregroundStyle(.primary)
                                        Text(strengths)
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                            .fixedSize(horizontal: false, vertical: true)
                                            .lineSpacing(2)
                                    }
                                }
                                
                                if let characteristics = summary.characteristics {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("特点")
                                            .font(.subheadline)
                                            .fontWeight(.medium)
                                            .foregroundStyle(.primary)
                                        Text(characteristics)
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                            .fixedSize(horizontal: false, vertical: true)
                                            .lineSpacing(2)
                                    }
                                }
                                
                                if let suitableFor = summary.suitableFor {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("适合人群")
                                            .font(.subheadline)
                                            .fontWeight(.medium)
                                            .foregroundStyle(.primary)
                                        Text(suitableFor)
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                            .fixedSize(horizontal: false, vertical: true)
                                            .lineSpacing(2)
                                    }
                                }
                            }
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.systemBackground))
                            .clipShape(.rect(cornerRadius: 12, style: .continuous))
                        }
                        .padding(16)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(.rect(cornerRadius: 15, style: .continuous))
                        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                    }
                    }
                    .padding(.horizontal, horizontalSizeClass == .regular ? 32 : 16)
                    .padding(.vertical, 20)
                    .frame(maxWidth: .infinity)
                    .frame(maxWidth: 600, alignment: .leading)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("")
                        .frame(maxWidth: .infinity)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Text("完成")
                            .fontWeight(.medium)
                    }
                    .buttonStyle(.bordered)
                    .accessibilityLabel("完成")
                    .accessibilityHint("关闭学校详情页面")
                }
            }
        }
    }
    
    // 解析学校总结 JSON，提取优势、特点、适合人群
    private func parseSchoolSummary(_ jsonString: String) -> (strengths: String?, characteristics: String?, suitableFor: String?)? {
        guard let data = jsonString.data(using: .utf8) else {
            return nil
        }
        
        do {
            if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
                // 尝试提取优势、特点、适合人群字段
                let strengths = (json["优势"] as? String) ?? 
                                (json["strengths"] as? String) ?? 
                                (json["优势点"] as? String) ?? 
                                (json["强项"] as? String)
                
                let characteristics = (json["特点"] as? String) ?? 
                                     (json["characteristics"] as? String) ?? 
                                     (json["特色"] as? String) ?? 
                                     (json["特征"] as? String)
                
                let suitableFor = (json["适合人群"] as? String) ?? 
                                 (json["suitableFor"] as? String) ?? 
                                 (json["适合"] as? String) ?? 
                                 (json["推荐人群"] as? String) ?? 
                                 (json["选择建议"] as? String) ?? 
                                 (json["suggestion"] as? String)
                
                // 如果至少有一个字段存在，就返回结果
                if strengths != nil || characteristics != nil || suitableFor != nil {
                    return (strengths: strengths, characteristics: characteristics, suitableFor: suitableFor)
                }
            }
        } catch {
            // JSON 解析失败
        }
        
        return nil
    }
}


struct InfoRow: View {
    let label: String
    let value: String
    var isLink: Bool = false
    
    // 主色调
    private var primaryColor: Color {
        Color(hex: Constants.primaryColor) ?? .red
    }
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Text(label)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .frame(minWidth: 100, alignment: .leading)
            
            Spacer(minLength: 16)
            
            if isLink {
                Link(value, destination: URL(string: value) ?? URL(string: "https://")!)
                    .font(.subheadline)
                    .foregroundStyle(primaryColor)
                    .multilineTextAlignment(.trailing)
                    .frame(maxWidth: .infinity, alignment: .trailing)
            } else {
                Text(value)
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                    .multilineTextAlignment(.trailing)
                    .frame(maxWidth: .infinity, alignment: .trailing)
            }
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(label): \(value)")
    }
}

#Preview {
    SchoolDetailView(school: School(
        id: "1",
        sequenceNumber: 1,
        name: "示例学校",
        website: "https://example.com",
        country: "中国",
        city: "上海",
        nature: "民办学校",
        coveredStages: "K-12",
        kindergarten: "有",
        primary: "有",
        juniorHigh: "有",
        seniorHigh: "有",
        ibPYP: "有",
        ibMYP: "有",
        ibDP: "有",
        ibCP: "无",
        aLevel: "无",
        ap: "无",
        canadian: "无",
        australian: "无",
        igcse: "无",
        otherCourses: nil,
        ai评估总分: 85.5,
        ai评估课程声誉与体系成熟度得分: 22.5,
        ai评估课程声誉与体系成熟度说明: "说明",
        ai评估教学成果与影响力得分: nil,
        ai评估教学成果与影响力说明: nil,
        ai评估大学认可度得分: nil,
        ai评估大学认可度说明: nil,
        ai评估升学成果得分: nil,
        ai评估升学成果说明: nil,
        ai评估师生比得分: nil,
        ai评估师生比说明: nil,
        ai评估教师教育背景与稳定性得分: nil,
        ai评估教师教育背景与稳定性说明: nil,
        ai评估国际教员比例得分: nil,
        ai评估国际教员比例说明: nil,
        ai评估国际学生比例得分: nil,
        ai评估国际学生比例说明: nil,
        ai评估国际研究网络得分: nil,
        ai评估国际研究网络说明: nil,
        ai评估品牌与社区影响力得分: nil,
        ai评估品牌与社区影响力说明: nil,
        ai评估最终总结JSON: nil,
        createdAt: nil,
        updatedAt: nil
    ))
}


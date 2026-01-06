//
//  ScoringCompareView.swift
//  Schoolinsight
//
//  Created by 徐化军 on 2026/1/5.
//

import SwiftUI

struct ScoringCompareView: View {
    let schools: [School]
    let scoringData: ScoringData?
    let isLoading: Bool
    
    var body: some View {
        Group {
            if isLoading {
                ProgressView("正在生成AI评估...")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let scoring = scoringData {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        // 总分对比
                        VStack(alignment: .leading, spacing: 16) {
                            // 表头
                            VStack(alignment: .leading, spacing: 4) {
                                Text("总分对比")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .foregroundStyle(.primary)
                                Text("综合评分")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                            .padding(.bottom, 8)
                            
                            // 学校对比卡片
                            VStack(alignment: .leading, spacing: 12) {
                                ForEach(schools, id: \.id) { school in
                                    VStack(alignment: .leading, spacing: 8) {
                                        Text(school.name)
                                            .font(.headline)
                                            .fontWeight(.semibold)
                                            .foregroundStyle(.primary)
                                        
                                        if let score = scoring.totalScores[school.name] {
                                            Text(String(format: "%.1f", score))
                                                .font(.system(size: 36, weight: .bold))
                                                .foregroundColor(.blue)
                                        }
                                    }
                                    .padding(16)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(Color(.systemBackground))
                                    .clipShape(.rect(cornerRadius: 12, style: .continuous))
                                }
                            }
                        }
                        .padding(16)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(.rect(cornerRadius: 15, style: .continuous))
                        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                        
                        // 对比表格
                        VStack(alignment: .leading, spacing: 20) {
                            // 大标题
                            HStack(spacing: 8) {
                                Rectangle()
                                    .fill(Color(hex: Constants.primaryColor) ?? .red)
                                    .frame(width: 3)
                                    .frame(height: 18)
                                
                                Text("详细评分对比")
                                    .font(.headline)
                                    .fontWeight(.semibold)
                                    .foregroundStyle(.primary)
                            }
                            
                            // 每个维度
                            ForEach(Array(scoring.comparisonTable.enumerated()), id: \.offset) { index, row in
                                VStack(alignment: .leading, spacing: 16) {
                                    // 表头：维度、指标、权重
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(row.dimension)
                                            .font(.title3)
                                            .fontWeight(.bold)
                                            .foregroundStyle(.primary)
                                        
                                        Text(row.indicator)
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                        
                                        HStack(spacing: 4) {
                                            Text("权重")
                                                .font(.caption)
                                                .foregroundColor(.secondary)
                                            Text("\(row.weight)%")
                                                .font(.caption)
                                                .fontWeight(.medium)
                                                .foregroundColor(.secondary)
                                        }
                                    }
                                    .padding(.bottom, 4)
                                    
                                    // 学校对比卡片
                                    VStack(alignment: .leading, spacing: 12) {
                                        ForEach(schools, id: \.id) { school in
                                            VStack(alignment: .leading, spacing: 8) {
                                                Text(school.name)
                                                    .font(.headline)
                                                    .fontWeight(.semibold)
                                                    .foregroundStyle(.primary)
                                                
                                                if let score = row.scores[school.name] {
                                                    Text(String(format: "%.1f", score))
                                                        .font(.system(size: 32, weight: .bold))
                                                        .foregroundStyle(.primary)
                                                }
                                                
                                                if let explanation = row.explanations[school.name] {
                                                    Text(explanation)
                                                        .font(.caption)
                                                        .foregroundColor(.secondary)
                                                        .fixedSize(horizontal: false, vertical: true)
                                                        .lineSpacing(2)
                                                }
                                            }
                                            .padding(16)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .background(Color(.systemBackground))
                                            .clipShape(.rect(cornerRadius: 12, style: .continuous))
                                        }
                                    }
                                }
                                .padding(16)
                                .background(Color(.secondarySystemBackground))
                                .clipShape(.rect(cornerRadius: 15, style: .continuous))
                                .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                            }
                        }
                        
                        // 学校总结
                        VStack(alignment: .leading, spacing: 20) {
                            // 大标题
                            HStack(spacing: 8) {
                                Rectangle()
                                    .fill(Color(hex: Constants.primaryColor) ?? .red)
                                    .frame(width: 3)
                                    .frame(height: 18)
                                
                                Text("学校总结")
                                    .font(.headline)
                                    .fontWeight(.semibold)
                                    .foregroundStyle(.primary)
                            }
                            
                            // 学校总结卡片
                            VStack(alignment: .leading, spacing: 16) {
                                ForEach(schools, id: \.id) { school in
                                    VStack(alignment: .leading, spacing: 12) {
                                        Text(school.name)
                                            .font(.headline)
                                            .fontWeight(.semibold)
                                            .foregroundStyle(.primary)
                                        
                                        if let summary = scoring.summary[school.name] {
                                            // 有总结数据时显示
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
                                        } else {
                                            // 没有总结数据时显示提示
                                            Text("暂无总结数据")
                                                .font(.caption)
                                                .foregroundColor(.secondary)
                                                .italic()
                                        }
                                    }
                                    .padding(16)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(Color(.systemBackground))
                                    .clipShape(.rect(cornerRadius: 12, style: .continuous))
                                }
                            }
                        }
                        .padding(16)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(.rect(cornerRadius: 15, style: .continuous))
                        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                        
                        // 结论
                        if let conclusion = scoring.conclusion {
                            VStack(alignment: .leading, spacing: 16) {
                                // 大标题
                                HStack(spacing: 8) {
                                    Rectangle()
                                        .fill(Color(hex: Constants.primaryColor) ?? .red)
                                        .frame(width: 3)
                                        .frame(height: 18)
                                    
                                    Text("综合结论")
                                        .font(.headline)
                                        .fontWeight(.semibold)
                                        .foregroundStyle(.primary)
                                }
                                
                                Text(conclusion)
                                    .font(.body)
                                    .foregroundColor(.primary)
                                    .fixedSize(horizontal: false, vertical: true)
                                    .lineSpacing(4)
                            }
                            .padding(16)
                            .background(Color(.secondarySystemBackground))
                            .clipShape(.rect(cornerRadius: 15, style: .continuous))
                            .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                }
            } else {
                Text("暂无评分数据")
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }
}


#Preview {
    ScoringCompareView(
        schools: [],
        scoringData: nil,
        isLoading: false
    )
}


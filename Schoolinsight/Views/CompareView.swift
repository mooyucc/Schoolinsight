//
//  CompareView.swift
//  Schoolinsight
//
//  Created by 徐化军 on 2026/1/5.
//

import SwiftUI

struct CompareView: View {
    let allSchools: [School]
    @ObservedObject var compareViewModel: CompareViewModel
    @State private var compareMode: CompareMode = .basic
    @Environment(\.dismiss) var dismiss
    
    enum CompareMode {
        case basic
        case scoring
    }
    
    private var selectedSchools: [School] {
        allSchools.filter { compareViewModel.selectedSchools.contains($0.id) }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // 模式选择
                Picker("对比模式", selection: $compareMode) {
                    Text("基础对比").tag(CompareMode.basic)
                    Text("AI评估").tag(CompareMode.scoring)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                
                // 错误提示
                if let errorMessage = compareViewModel.errorMessage {
                    Text(errorMessage)
                        .font(.caption)
                        .foregroundColor(.red)
                        .padding(.horizontal, 16)
                        .padding(.bottom, 8)
                }
                
                // 对比内容
                if compareMode == .basic {
                    if compareViewModel.isLoading {
                        ProgressView("加载中...")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else {
                        // 始终使用用户选择的学校，确保显示与选择一致
                        BasicCompareView(schools: selectedSchools)
                    }
                } else {
                    // 始终使用用户选择的学校，确保显示与选择一致
                    ScoringCompareView(
                        schools: selectedSchools,
                        scoringData: compareViewModel.scoringData,
                        isLoading: compareViewModel.isLoading
                    )
                }
            }
            .navigationTitle("学校对比")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("完成") {
                        dismiss()
                    }
                }
            }
            .onAppear {
                // 首次加载时，加载基础对比数据
                if compareViewModel.compareSchools.isEmpty {
                    compareViewModel.loadBasicCompare(schools: selectedSchools)
                }
            }
            .onChange(of: compareMode) { newMode in
                if newMode == .basic {
                    if compareViewModel.compareSchools.isEmpty {
                        compareViewModel.loadBasicCompare(schools: selectedSchools)
                    }
                } else {
                    if compareViewModel.scoringData == nil {
                        compareViewModel.loadScoringCompare(schools: selectedSchools)
                    }
                }
            }
        }
    }
}

#Preview {
    CompareView(
        allSchools: [],
        compareViewModel: CompareViewModel()
    )
}


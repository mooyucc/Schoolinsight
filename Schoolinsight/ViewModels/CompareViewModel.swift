//
//  CompareViewModel.swift
//  Schoolinsight
//
//  Created by 徐化军 on 2026/1/5.
//

import SwiftUI
import Combine

class CompareViewModel: ObservableObject {
    @Published var selectedSchools: Set<String> = []
    @Published var compareSchools: [School] = []
    @Published var scoringData: ScoringData?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    var hasSelection: Bool {
        !selectedSchools.isEmpty
    }
    
    var canAddMore: Bool {
        selectedSchools.count < Constants.maxCompareSchools
    }
    
    func isSelected(_ school: School) -> Bool {
        selectedSchools.contains(school.id)
    }
    
    func toggleSelection(_ school: School) {
        if selectedSchools.contains(school.id) {
            selectedSchools.remove(school.id)
        } else {
            if selectedSchools.count < Constants.maxCompareSchools {
                selectedSchools.insert(school.id)
            }
        }
    }
    
    func clearSelection() {
        selectedSchools.removeAll()
        compareSchools.removeAll()
        scoringData = nil
    }
    
    func loadBasicCompare(schools: [School]) {
        // schools 参数应该是已经过滤好的选中学校列表
        guard schools.count >= Constants.minCompareSchools else {
            errorMessage = "至少需要选择\(Constants.minCompareSchools)所学校进行对比"
            return
        }
        
        guard schools.count <= Constants.maxBasicCompareSchools else {
            errorMessage = "最多只能对比\(Constants.maxBasicCompareSchools)所学校"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                let ids = schools.map { $0.id }
                let response = try await APIService.shared.compareSchools(ids: ids)
                await MainActor.run {
                    // 按照用户选择的顺序重新排列 API 返回的学校
                    let orderedSchools = schools.compactMap { selectedSchool in
                        response.schools.first { $0.id == selectedSchool.id } ?? selectedSchool
                    }
                    self.compareSchools = orderedSchools
                    self.isLoading = false
                }
            } catch {
                await MainActor.run {
                    self.errorMessage = error.localizedDescription
                    self.isLoading = false
                }
            }
        }
    }
    
    func loadScoringCompare(schools: [School]) {
        // schools 参数应该是已经过滤好的选中学校列表
        guard schools.count >= Constants.minCompareSchools else {
            errorMessage = "至少需要选择\(Constants.minCompareSchools)所学校进行对比"
            return
        }
        
        guard schools.count <= Constants.maxCompareSchools else {
            errorMessage = "最多只能对比\(Constants.maxCompareSchools)所学校进行AI评估"
            return
        }
        
        isLoading = true
        errorMessage = nil
        scoringData = nil
        
        Task {
            do {
                let ids = schools.map { $0.id }
                let response = try await APIService.shared.compareScoring(ids: ids)
                await MainActor.run {
                    // 按照用户选择的顺序重新排列 API 返回的学校
                    let orderedSchools = schools.compactMap { selectedSchool in
                        response.schools.first { $0.id == selectedSchool.id } ?? selectedSchool
                    }
                    self.compareSchools = orderedSchools
                    self.scoringData = response.scoring
                    self.isLoading = false
                }
            } catch {
                await MainActor.run {
                    self.errorMessage = error.localizedDescription
                    self.isLoading = false
                }
            }
        }
    }
}


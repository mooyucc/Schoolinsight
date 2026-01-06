//
//  SchoolViewModel.swift
//  Schoolinsight
//
//  Created by 徐化军 on 2026/1/5.
//

import SwiftUI
import Combine

class SchoolViewModel: ObservableObject {
    @Published var schools: [School] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var possibleSchoolNames: [String] = []
    
    func search(query: String) {
        guard !query.isEmpty else {
            schools = []
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                let response = try await APIService.shared.searchSchools(query: query)
                await MainActor.run {
                    self.schools = response.schools
                    self.possibleSchoolNames = response.possibleSchoolNames ?? []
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
    
    func createSchool(name: String) {
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                let school = try await APIService.shared.createSchool(name: name)
                await MainActor.run {
                    self.schools.insert(school, at: 0)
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
    
    func refreshSchool(id: String) {
        Task {
            do {
                let school = try await APIService.shared.getSchool(id: id)
                await MainActor.run {
                    if let index = self.schools.firstIndex(where: { $0.id == id }) {
                        self.schools[index] = school
                    }
                }
            } catch {
                await MainActor.run {
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }
}


//
//  SchoolListView.swift
//  Schoolinsight
//
//  Created by 徐化军 on 2026/1/5.
//

import SwiftUI

struct SchoolListView: View {
    let schools: [School]
    @ObservedObject var compareViewModel: CompareViewModel
    let onSchoolTap: (School) -> Void
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 300))], spacing: 20) {
                ForEach(schools) { school in
                    SchoolCard(
                        school: school,
                        isSelected: compareViewModel.isSelected(school),
                        canSelect: compareViewModel.canAddMore || compareViewModel.isSelected(school)
                    ) {
                        compareViewModel.toggleSelection(school)
                    } onTap: {
                        onSchoolTap(school)
                    }
                }
            }
            .padding()
        }
    }
}

struct SchoolCard: View {
    let school: School
    let isSelected: Bool
    let canSelect: Bool
    let onSelect: () -> Void
    let onTap: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(school.name)
                        .font(.headline)
                        .lineLimit(2)
                    
                    if let city = school.city, let country = school.country {
                        Text("\(city), \(country)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
                
                Button(action: onSelect) {
                    Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                        .foregroundColor(isSelected ? .blue : .gray)
                        .font(.title2)
                }
                .disabled(!canSelect && !isSelected)
            }
            
            if let nature = school.nature {
                Text(nature)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            if let score = school.ai评估总分 {
                HStack {
                    Text("AI评分")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Spacer()
                    Text(String(format: "%.1f", score))
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)
                }
            }
            
            Divider()
            
            HStack {
                if school.kindergarten == "有" {
                    Label("幼儿园", systemImage: "figure.child")
                        .font(.caption2)
                }
                if school.primary == "有" {
                    Label("小学", systemImage: "book")
                        .font(.caption2)
                }
                if school.juniorHigh == "有" {
                    Label("初中", systemImage: "graduationcap")
                        .font(.caption2)
                }
                if school.seniorHigh == "有" {
                    Label("高中", systemImage: "building.columns")
                        .font(.caption2)
                }
            }
            .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(isSelected ? Color.blue : Color.clear, lineWidth: 2)
        )
        .onTapGesture {
            onTap()
        }
    }
}

struct CompareBar: View {
    @ObservedObject var viewModel: CompareViewModel
    let onCompare: () -> Void
    
    var body: some View {
        HStack {
            Text("已选择 \(viewModel.selectedSchools.count) 所学校")
                .font(.headline)
            
            Spacer()
            
            Button("清除") {
                viewModel.clearSelection()
            }
            .buttonStyle(.bordered)
            
            Button("对比") {
                onCompare()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .background(Color(.systemBackground))
        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: -2)
    }
}

#Preview {
    SchoolListView(
        schools: [],
        compareViewModel: CompareViewModel(),
        onSchoolTap: { _ in }
    )
}


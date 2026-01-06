//
//  ScoringData.swift
//  Schoolinsight
//
//  Created by 徐化军 on 2026/1/5.
//

import Foundation

struct SchoolsResponse: Codable {
    let schools: [School]
    let total: Int
    let page: Int
    let limit: Int
    let totalPages: Int
    let possibleSchoolNames: [String]?
}

struct CompareResponse: Codable {
    let schools: [School]
}

struct ScoringResponse: Codable {
    let schools: [School]
    let scoring: ScoringData
}

struct ScoringData: Codable {
    let comparisonTable: [ComparisonRow]
    let totalScores: [String: Double]
    let summary: [String: SchoolSummary]
    let conclusion: String?
}

struct ComparisonRow: Codable {
    let dimension: String
    let indicator: String
    let weight: Int
    let scores: [String: Double]
    let explanations: [String: String]
}

struct SchoolSummary: Codable {
    let totalScore: Double
    let strengths: String?
    let characteristics: String?
    let suitableFor: String?
}

struct CreateSchoolResponse: Codable {
    let message: String
    let school: School
}

struct ErrorResponse: Codable {
    let message: String
    let error: String?
}


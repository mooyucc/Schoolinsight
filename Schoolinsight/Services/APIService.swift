//
//  APIService.swift
//  Schoolinsight
//
//  Created by 徐化军 on 2026/1/5.
//

import Foundation

class APIService {
    static let shared = APIService()
    
    private let baseURL = Constants.baseURL
    
    private init() {}
    
    // MARK: - 获取学校列表
    func searchSchools(query: String, page: Int = 1, limit: Int = 20) async throws -> SchoolsResponse {
        var components = URLComponents(string: "\(baseURL)/schools")!
        components.queryItems = [
            URLQueryItem(name: "search", value: query),
            URLQueryItem(name: "page", value: "\(page)"),
            URLQueryItem(name: "limit", value: "\(limit)")
        ]
        
        guard let url = components.url else {
            throw APIError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorResponse = try? JSONDecoder().decode(ErrorResponse.self, from: data) {
                throw APIError.serverError(errorResponse.message)
            }
            throw APIError.serverError("HTTP \(httpResponse.statusCode)")
        }
        
        do {
            return try JSONDecoder().decode(SchoolsResponse.self, from: data)
        } catch {
            throw APIError.decodingError
        }
    }
    
    // MARK: - 获取单个学校详情
    func getSchool(id: String) async throws -> School {
        guard let url = URL(string: "\(baseURL)/schools/\(id)") else {
            throw APIError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            if httpResponse.statusCode == 404 {
                if let errorResponse = try? JSONDecoder().decode(ErrorResponse.self, from: data) {
                    throw APIError.serverError(errorResponse.message)
                }
            }
            throw APIError.serverError("HTTP \(httpResponse.statusCode)")
        }
        
        do {
            return try JSONDecoder().decode(School.self, from: data)
        } catch {
            throw APIError.decodingError
        }
    }
    
    // MARK: - 创建学校
    func createSchool(name: String) async throws -> School {
        guard let url = URL(string: "\(baseURL)/schools/create-from-name") else {
            throw APIError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body = ["schoolName": name]
        request.httpBody = try JSONEncoder().encode(body)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorResponse = try? JSONDecoder().decode(ErrorResponse.self, from: data) {
                throw APIError.serverError(errorResponse.message)
            }
            throw APIError.serverError("HTTP \(httpResponse.statusCode)")
        }
        
        do {
            let response = try JSONDecoder().decode(CreateSchoolResponse.self, from: data)
            return response.school
        } catch {
            throw APIError.decodingError
        }
    }
    
    // MARK: - 基础对比
    func compareSchools(ids: [String]) async throws -> CompareResponse {
        guard let url = URL(string: "\(baseURL)/schools/compare") else {
            throw APIError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body = ["schoolIds": ids]
        request.httpBody = try JSONEncoder().encode(body)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorResponse = try? JSONDecoder().decode(ErrorResponse.self, from: data) {
                throw APIError.serverError(errorResponse.message)
            }
            throw APIError.serverError("HTTP \(httpResponse.statusCode)")
        }
        
        do {
            return try JSONDecoder().decode(CompareResponse.self, from: data)
        } catch {
            throw APIError.decodingError
        }
    }
    
    // MARK: - AI评分对比
    func compareScoring(ids: [String]) async throws -> ScoringResponse {
        guard let url = URL(string: "\(baseURL)/schools/compare-scoring") else {
            throw APIError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body = ["schoolIds": ids]
        request.httpBody = try JSONEncoder().encode(body)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorResponse = try? JSONDecoder().decode(ErrorResponse.self, from: data) {
                throw APIError.serverError(errorResponse.message)
            }
            throw APIError.serverError("HTTP \(httpResponse.statusCode)")
        }
        
        do {
            return try JSONDecoder().decode(ScoringResponse.self, from: data)
        } catch {
            throw APIError.decodingError
        }
    }
}


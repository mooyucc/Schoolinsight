//
//  Constants.swift
//  Schoolinsight
//
//  Created by 徐化军 on 2026/1/5.
//

import Foundation

struct Constants {
    static let baseURL = "https://mooyu.cc/api"
    static let primaryColor = "#F75C62"
    static let maxCompareSchools = 3
    static let minCompareSchools = 2
    static let maxBasicCompareSchools = 5
}

enum APIError: Error, LocalizedError {
    case invalidURL
    case invalidResponse
    case decodingError
    case networkError(String)
    case serverError(String)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "无效的 URL"
        case .invalidResponse:
            return "无效的响应"
        case .decodingError:
            return "数据解析错误"
        case .networkError(let message):
            return "网络错误: \(message)"
        case .serverError(let message):
            return "服务器错误: \(message)"
        }
    }
}


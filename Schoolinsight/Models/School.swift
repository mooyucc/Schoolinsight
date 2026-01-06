//
//  School.swift
//  Schoolinsight
//
//  Created by 徐化军 on 2026/1/5.
//

import Foundation

struct School: Codable, Identifiable {
    let id: String
    let sequenceNumber: Int?
    let name: String
    let website: String?
    let country: String?
    let city: String?
    let nature: String?
    let coveredStages: String?
    
    // 学段设置
    let kindergarten: String?
    let primary: String?
    let juniorHigh: String?
    let seniorHigh: String?
    
    // IB课程
    let ibPYP: String?
    let ibMYP: String?
    let ibDP: String?
    let ibCP: String?
    
    // 其他课程
    let aLevel: String?
    let ap: String?
    let canadian: String?
    let australian: String?
    let igcse: String?
    let otherCourses: String?
    
    // AI评估字段
    let ai评估总分: Double?
    let ai评估课程声誉与体系成熟度得分: Double?
    let ai评估课程声誉与体系成熟度说明: String?
    let ai评估教学成果与影响力得分: Double?
    let ai评估教学成果与影响力说明: String?
    let ai评估大学认可度得分: Double?
    let ai评估大学认可度说明: String?
    let ai评估升学成果得分: Double?
    let ai评估升学成果说明: String?
    let ai评估师生比得分: Double?
    let ai评估师生比说明: String?
    let ai评估教师教育背景与稳定性得分: Double?
    let ai评估教师教育背景与稳定性说明: String?
    let ai评估国际教员比例得分: Double?
    let ai评估国际教员比例说明: String?
    let ai评估国际学生比例得分: Double?
    let ai评估国际学生比例说明: String?
    let ai评估国际研究网络得分: Double?
    let ai评估国际研究网络说明: String?
    let ai评估品牌与社区影响力得分: Double?
    let ai评估品牌与社区影响力说明: String?
    let ai评估最终总结JSON: String?
    
    let createdAt: String?
    let updatedAt: String?
    
    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case sequenceNumber
        case name
        case website
        case country
        case city
        case nature
        case coveredStages
        case kindergarten
        case primary
        case juniorHigh
        case seniorHigh
        case ibPYP
        case ibMYP
        case ibDP
        case ibCP
        case aLevel
        case ap
        case canadian
        case australian
        case igcse
        case otherCourses
        case ai评估总分 = "AI评估_总分"
        case ai评估课程声誉与体系成熟度得分 = "AI评估_课程声誉与体系成熟度_得分"
        case ai评估课程声誉与体系成熟度说明 = "AI评估_课程声誉与体系成熟度_说明"
        case ai评估教学成果与影响力得分 = "AI评估_教学成果与影响力_得分"
        case ai评估教学成果与影响力说明 = "AI评估_教学成果与影响力_说明"
        case ai评估大学认可度得分 = "AI评估_大学认可度_得分"
        case ai评估大学认可度说明 = "AI评估_大学认可度_说明"
        case ai评估升学成果得分 = "AI评估_升学成果_得分"
        case ai评估升学成果说明 = "AI评估_升学成果_说明"
        case ai评估师生比得分 = "AI评估_师生比_得分"
        case ai评估师生比说明 = "AI评估_师生比_说明"
        case ai评估教师教育背景与稳定性得分 = "AI评估_教师教育背景与稳定性_得分"
        case ai评估教师教育背景与稳定性说明 = "AI评估_教师教育背景与稳定性_说明"
        case ai评估国际教员比例得分 = "AI评估_国际教员比例_得分"
        case ai评估国际教员比例说明 = "AI评估_国际教员比例_说明"
        case ai评估国际学生比例得分 = "AI评估_国际学生比例_得分"
        case ai评估国际学生比例说明 = "AI评估_国际学生比例_说明"
        case ai评估国际研究网络得分 = "AI评估_国际研究网络_得分"
        case ai评估国际研究网络说明 = "AI评估_国际研究网络_说明"
        case ai评估品牌与社区影响力得分 = "AI评估_品牌与社区影响力_得分"
        case ai评估品牌与社区影响力说明 = "AI评估_品牌与社区影响力_说明"
        case ai评估最终总结JSON = "AI评估_最终总结_JSON"
        case createdAt
        case updatedAt
    }
}


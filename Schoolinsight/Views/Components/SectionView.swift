//
//  SectionView.swift
//  Schoolinsight
//
//  Created by 徐化军 on 2026/1/5.
//

import SwiftUI

struct SectionView<Content: View>: View {
    let title: String
    let content: Content
    let showBackground: Bool
    
    // 主色调
    private var primaryColor: Color {
        Color(hex: Constants.primaryColor) ?? .red
    }
    
    init(title: String, showBackground: Bool = true, @ViewBuilder content: () -> Content) {
        self.title = title
        self.showBackground = showBackground
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                // 主色调竖线装饰
                Rectangle()
                    .fill(primaryColor)
                    .frame(width: 3)
                    .frame(height: 18)
                
                Text(title)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.primary)
            }
            
            if showBackground {
                VStack(alignment: .leading, spacing: 12) {
                    content
                }
                .padding(16)
                .background(Color(.secondarySystemBackground))
                .clipShape(.rect(cornerRadius: 15, style: .continuous))
                .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
            } else {
                content
            }
        }
    }
}


# School Insight iOS App

School Insight 的 iOS 原生应用版本，使用 SwiftUI 开发。

## 项目结构

```
Schoolinsight/
├── Models/              # 数据模型
│   ├── School.swift     # 学校数据模型
│   └── ScoringData.swift # 评分数据模型
├── Views/               # 视图层
│   ├── SearchView.swift          # 搜索主视图
│   ├── SchoolListView.swift      # 学校列表视图
│   ├── SchoolDetailView.swift    # 学校详情视图
│   ├── CompareView.swift         # 对比视图
│   ├── BasicCompareView.swift    # 基础对比视图
│   └── ScoringCompareView.swift   # AI评分对比视图
├── ViewModels/          # 视图模型
│   ├── SchoolViewModel.swift     # 学校视图模型
│   └── CompareViewModel.swift    # 对比视图模型
├── Services/            # 服务层
│   └── APIService.swift # API 服务
├── Utilities/           # 工具类
│   └── Constants.swift  # 常量定义
└── SchoolinsightApp.swift # 应用入口
```

## 功能特性

- ✅ 学校搜索
- ✅ 学校列表展示
- ✅ 学校详情查看
- ✅ 多学校基础对比
- ✅ AI 评分对比
- ✅ 学校创建（通过名称）

## API 配置

API 基础 URL 在 `Utilities/Constants.swift` 中配置：

```swift
static let baseURL = "https://mooyu.cc/api"
```

## 使用说明

1. 在 Xcode 中打开项目
2. 确保所有新创建的文件都已添加到项目中
3. 配置 API 基础 URL（如需要）
4. 运行项目

## 注意事项

- 确保网络权限已配置（Info.plist）
- API 请求可能需要较长时间（特别是 AI 评估）
- 最多可对比 3 所学校进行 AI 评估
- 最多可对比 5 所学校进行基础对比

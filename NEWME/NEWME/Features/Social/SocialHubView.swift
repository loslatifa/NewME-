//
//  SocialHubView.swift
//  NEWME
//
//  Created by Kirsch Garrix on 2026/3/3.
//

import SwiftUI

struct SocialHubView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("聊天") {
                    NavigationLink {
                        ChatView()
                    } label: {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("AI 聊天")
                                .font(.headline)
                            Text("缓解情绪 / 帮我开始 / 陪我聊聊")
                                .foregroundStyle(.secondary)
                        }
                    }

                    NavigationLink {
                        HumanSupportPlaceholderView()
                    } label: {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("人工支持（入口）")
                                .font(.headline)
                            Text("V1 可先做预约/排队表单，后续接咨询师/志愿者")
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                Section("漂流瓶") {
                    NavigationLink {
                        BottleView()
                    } label: {
                        Text("进入漂流瓶")
                    }
                }
            }
            .navigationTitle("陪伴")
        }
    }
}

private struct HumanSupportPlaceholderView: View {
    var body: some View {
        List {
            Section("V1 形态建议") {
                Text("先做「预约/排队/表单」入口：\n1) 你现在需要什么\n2) 风险确认（是否安全）\n3) 可用时段/偏好\n4) 提交后等待通知")
                    .foregroundStyle(.secondary)
            }
            Section("后续") {
                Text("接入 Firebase 后：\n- 预约单存 Firestore\n- 管理端分配咨询师/志愿者\n- 再逐步升级到实时聊天")
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("人工支持")
    }
}


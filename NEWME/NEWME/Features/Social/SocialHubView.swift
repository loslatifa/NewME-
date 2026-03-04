import SwiftUI

struct SocialHubView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                AnimatedGradientBackground()

                ScrollView {
                    VStack(spacing: 14) {
                        GlassCard {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("聊天")
                                    .font(.headline)

                                NavigationLink {
                                    ChatView()
                                } label: {
                                    HStack {
                                        VStack(alignment: .leading, spacing: 6) {
                                            Text("AI 聊天")
                                                .font(.headline)
                                            Text("缓解情绪 / 帮我开始 / 陪我聊聊")
                                                .foregroundStyle(.secondary)
                                        }
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .foregroundStyle(.secondary)
                                    }
                                }
                                .buttonStyle(.plain)

                                Divider().opacity(0.4)

                                NavigationLink {
                                    HumanSupportPlaceholderView()
                                } label: {
                                    HStack {
                                        VStack(alignment: .leading, spacing: 6) {
                                            Text("人工支持（入口）")
                                                .font(.headline)
                                            Text("V1 可先做预约/排队表单，后续接咨询师/志愿者")
                                                .foregroundStyle(.secondary)
                                        }
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .foregroundStyle(.secondary)
                                    }
                                }
                                .buttonStyle(.plain)
                            }
                        }

                        GlassCard {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("漂流瓶")
                                    .font(.headline)

                                NavigationLink {
                                    BottleView()
                                } label: {
                                    HStack {
                                        Text("进入漂流瓶")
                                            .font(.headline)
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .foregroundStyle(.secondary)
                                    }
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 12)
                    .padding(.bottom, 28)
                }
            }
            .navigationTitle("陪伴")
        }
    }
}

private struct HumanSupportPlaceholderView: View {
    var body: some View {
        ZStack {
            AnimatedGradientBackground()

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
            .scrollContentBackground(.hidden)
        }
        .navigationTitle("人工支持")
    }
}

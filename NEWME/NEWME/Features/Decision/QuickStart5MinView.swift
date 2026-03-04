//
//  QuickStart5MinView.swift
//  NEWME
//
//  Created by Kirsch Garrix on 2026/3/3.
//

import SwiftUI

struct QuickStart5MinView: View {
    @Environment(\.dismiss) private var dismiss
    @Namespace private var ns

    @State private var show = false

    var body: some View {
        ZStack {
            AnimatedGradientBackground()

            VStack(spacing: 16) {
                GlassCard {
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Image(systemName: "bolt.fill")
                                .foregroundStyle(.white)
                                .padding(10)
                                .background(.white.opacity(0.18), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                                .matchedGeometryEffect(id: "bolt", in: ns)

                            Spacer()

                            Button {
                                Haptics.impact(.soft)
                                dismiss()
                            } label: {
                                Image(systemName: "xmark")
                                    .font(.headline)
                                    .padding(10)
                                    .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                            }
                            .buttonStyle(.plain)
                        }

                        Text("5 分钟就好")
                            .font(.system(size: 28, weight: .bold, design: .rounded))

                        Text("把目标缩到最小：只做 5 分钟，然后你可以自由决定要不要继续。")
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }

                VStack(spacing: 12) {
                    NavigationLink {
                        ScheduleView()
                    } label: {
                        Text("去日程页开始")
                    }
                    .buttonStyle(.plain)
                    .overlay {
                        // Use our primary button style without changing NavigationLink semantics.
                        PrimaryButton(title: "去日程页开始", systemImage: "play.fill") { }
                            .allowsHitTesting(false)
                    }

                    SecondaryButton(title: "我先想想", systemImage: "pause.fill") {
                        dismiss()
                    }
                }
                .padding(.horizontal, 16)

                Spacer(minLength: 0)
            }
            .padding(.top, 24)
        }
        .navigationTitle("一键开始")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { withAnimation(.spring(response: 0.45, dampingFraction: 0.85)) { show = true } }
        .opacity(show ? 1 : 0)
        .offset(y: show ? 0 : 10)
    }
}

#Preview {
    NavigationStack { QuickStart5MinView() }
}

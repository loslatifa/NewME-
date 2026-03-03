//
//  QuickStart5MinView.swift
//  NEWME
//
//  Created by Kirsch Garrix on 2026/3/3.
//

import SwiftUI

struct QuickStart5MinView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 16) {
            Text("5 分钟就好")
                .font(.title2)
                .bold()

            Text("把目标缩到最小：只做 5 分钟，然后你可以自由决定要不要继续。")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)

            NavigationLink("去开始页") {
                TimerStartView()
            }
            .buttonStyle(.borderedProminent)

            Button("关闭") {
                dismiss()
            }
            .buttonStyle(.bordered)
        }
        .padding()
        .navigationTitle("一键开始")
    }
}

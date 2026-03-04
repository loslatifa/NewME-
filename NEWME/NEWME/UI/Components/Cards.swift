//
//  Cards.swift
//  NEWME
//
//  Created by Kirsch Garrix on 2026/3/4.
//

import SwiftUI

struct GlassCard<Content: View>: View {
    var content: Content
    init(@ViewBuilder content: () -> Content) { self.content = content() }

    var body: some View {
        content
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: 24, style: .continuous)
                            .stroke(.primary.opacity(0.10), lineWidth: 1)
                    )
            )
            .shadow(color: .black.opacity(0.08), radius: 18, x: 0, y: 10)
            .shadow(color: .black.opacity(0.04), radius: 4, x: 0, y: 2)
    }
}

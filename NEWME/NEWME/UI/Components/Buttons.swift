//
//  Buttons.swift
//  NEWME
//
//  Created by Kirsch Garrix on 2026/3/4.
//

import SwiftUI

struct PrimaryButton: View {
    var title: String
    var systemImage: String? = nil
    var isEnabled: Bool = true
    var action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button {
            guard isEnabled else { return }
            Haptics.impact(.light)
            action()
        } label: {
            HStack(spacing: 10) {
                if let systemImage { Image(systemName: systemImage).font(.headline) }
                Text(title).font(.headline)
            }
            .foregroundStyle(.white)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.accentColor.opacity(0.95),
                                Color.accentColor.opacity(0.75)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(.white.opacity(0.18), lineWidth: 1)
                    )
            )
            .shadow(color: .black.opacity(0.14), radius: 16, x: 0, y: 10)
            .shadow(color: .black.opacity(0.06), radius: 4, x: 0, y: 2)
        }
        .buttonStyle(NMPressScaleButtonStyle())
        .opacity(isEnabled ? 1 : 0.45)
        .accessibilityLabel(title)
    }
}

struct SecondaryButton: View {
    var title: String
    var systemImage: String? = nil
    var action: () -> Void

    var body: some View {
        Button {
            Haptics.impact(.light)
            action()
        } label: {
            HStack(spacing: 10) {
                if let systemImage { Image(systemName: systemImage).font(.headline) }
                Text(title).font(.headline)
            }
            .foregroundStyle(.primary)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(.primary.opacity(0.10), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(NMPressScaleButtonStyle())
        .accessibilityLabel(title)
    }
}

struct IconChipButton: View {
    var title: String
    var systemImage: String
    var action: () -> Void

    var body: some View {
        Button {
            Haptics.impact(.soft)
            action()
        } label: {
            HStack(spacing: 8) {
                Image(systemName: systemImage)
                    .font(.subheadline.weight(.semibold))
                Text(title)
                    .font(.subheadline.weight(.semibold))
            }
            .padding(.vertical, 10)
            .padding(.horizontal, 14)
            .background(
                Capsule()
                    .fill(.thinMaterial)
                    .overlay(Capsule().stroke(.primary.opacity(0.12), lineWidth: 1))
            )
        }
        .buttonStyle(NMPressScaleButtonStyle())
    }
}

struct NMPressScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
            .opacity(configuration.isPressed ? 0.92 : 1.0)
            .animation(.spring(response: 0.25, dampingFraction: 0.75), value: configuration.isPressed)
    }
}

enum Haptics {
    static func impact(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let gen = UIImpactFeedbackGenerator(style: style)
        gen.prepare()
        gen.impactOccurred()
    }
}

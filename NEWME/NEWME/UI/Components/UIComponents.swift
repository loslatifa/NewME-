//
//  UIComponents.swift
//  NEWME
//
//  A lightweight design system: background, cards, buttons, haptics, and small animations.
//

import SwiftUI
#if os(iOS)
import UIKit
#endif

// MARK: - Background

struct AnimatedGradientBackground: View {
    var body: some View {
        TimelineView(.animation) { timeline in
            // Smooth phase drift.
            let time = timeline.date.timeIntervalSinceReferenceDate
            let phase = CGFloat(time.truncatingRemainder(dividingBy: 8)) / 8
            let a = 0.10 + 0.06 * sin(phase * .pi * 2)
            let b = 0.06 + 0.05 * cos(phase * .pi * 2)

            LinearGradient(
                colors: [
                    Color.accentColor.opacity(a),
                    Color(.systemBackground),
                    Color.accentColor.opacity(b)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
        }
    }
}

// MARK: - Cards

struct NMGlassCard<Content: View>: View {
    private let content: Content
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
            .shadow(color: .black.opacity(0.10), radius: 18, x: 0, y: 10)
            .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

// MARK: - Buttons

struct NMPrimaryButton: View {
    var title: String
    var systemImage: String? = nil
    var isEnabled: Bool = true
    var action: () -> Void

    var body: some View {
        Button {
            guard isEnabled else { return }
            NMHaptics.impact(.light)
            action()
        } label: {
            HStack(spacing: 10) {
                if let systemImage {
                    Image(systemName: systemImage)
                        .font(.headline)
                }
                Text(title)
                    .font(.headline)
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
        .buttonStyle(PressScaleButtonStyle())
        .opacity(isEnabled ? 1 : 0.45)
        .accessibilityLabel(title)
    }
}

struct NMSecondaryButton: View {
    var title: String
    var systemImage: String? = nil
    var action: () -> Void

    var body: some View {
        Button {
            NMHaptics.impact(.soft)
            action()
        } label: {
            HStack(spacing: 10) {
                if let systemImage {
                    Image(systemName: systemImage)
                        .font(.headline)
                }
                Text(title)
                    .font(.headline)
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
        .buttonStyle(PressScaleButtonStyle())
        .accessibilityLabel(title)
    }
}

struct NMIconChipButton: View {
    var title: String
    var systemImage: String
    var action: () -> Void

    var body: some View {
        Button {
            NMHaptics.impact(.soft)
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
        .buttonStyle(PressScaleButtonStyle())
    }
}

struct PressScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
            .opacity(configuration.isPressed ? 0.92 : 1.0)
            .animation(.spring(response: 0.25, dampingFraction: 0.75), value: configuration.isPressed)
    }
}

// MARK: - Haptics

enum NMHaptics {
    static func impact(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
        #if os(iOS)
        let gen = UIImpactFeedbackGenerator(style: style)
        gen.prepare()
        gen.impactOccurred()
        #endif
    }
}

// MARK: - Small view helpers

extension View {
    /// A tiny appear animation that feels "alive" but not distracting.
    func softAppear(_ trigger: Bool) -> some View {
        self
            .opacity(trigger ? 1 : 0)
            .offset(y: trigger ? 0 : 10)
            .blur(radius: trigger ? 0 : 1.5)
            .animation(.spring(response: 0.45, dampingFraction: 0.85), value: trigger)
    }
}

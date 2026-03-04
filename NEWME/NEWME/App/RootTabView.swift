// ==========================================================
// File: NewME/App/RootTabView.swift
// ==========================================================

import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("首页", systemImage: "house") }

            DiaryListView()
                .tabItem { Label("日记", systemImage: "book") }

            ScheduleView()
                .tabItem { Label("日程", systemImage: "calendar") }

            DecisionHelperView()
                .tabItem { Label("选择", systemImage: "shuffle") }

            SocialHubView()
                .tabItem { Label("陪伴", systemImage: "message") }
        }
        .tint(.accentColor)
        .toolbarBackground(.visible, for: .tabBar)
        .toolbarBackground(.ultraThinMaterial, for: .tabBar)
    }
}

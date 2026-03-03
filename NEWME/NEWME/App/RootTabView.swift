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

            TimerStartView()
                .tabItem { Label("开始", systemImage: "timer") }

            DecisionHelperView()
                .tabItem { Label("选择", systemImage: "shuffle") }

            SocialHubView()
                .tabItem { Label("陪伴", systemImage: "message") }
        }
    }
}

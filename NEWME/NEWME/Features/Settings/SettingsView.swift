import SwiftUI

struct SettingsView: View {
    var body: some View {
        ZStack {
            AnimatedGradientBackground()

            List {
                Section("免责声明") {
                    Text("NewME 心我为自助与陪伴工具，不提供医疗诊断或紧急服务。遇到紧急危险请联系当地紧急电话/专业机构。")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .scrollContentBackground(.hidden)
        }
        .navigationTitle("设置")
    }
}

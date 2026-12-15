//
//  PoseTestView.swift
//  YearJourney
//

#if DEBUG
import SwiftUI
import WidgetKit

/// 미디엄 위젯의 포즈를 한눈에 확인하는 디버그 전용 화면
/// 틴트는 흉내 낸 화면이므로, 최종 확인은 포즈를 고정한 뒤 실제 홈 화면에서 한다.
struct PoseTestView: View {
    @EnvironmentObject private var themeManager: ThemeManager

    @State private var themeID: ThemeID = .catBasic
    @State private var isGoalObtained = true
    @State private var isTintMode = false
    @State private var showDayEvent = false
    @State private var dayOfYear: Double = 349
    @State private var pinnedPose: Int? = DebugPose.pinnedIndex

    private let totalDays = 365

    private var theme: ThemeAssets {
        ThemeCatalog.theme(for: themeID.rawValue)
    }

    private var sampleEvent: ActiveDayEvent? {
        guard showDayEvent else { return nil }
        let event = DayEvent(title: "Test", emoji: "🎁", month: 12, day: 25, isRecurring: true)
        return DayEventCalculator.activeEvent(from: [event], on: Date())
    }

    // MARK: - Body

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                ForEach(theme.companionImages.indices, id: \.self) { index in
                    poseCard(index: index)
                }
            }
            .padding(16)
        }
        .background(Color(.systemGroupedBackground))
        .safeAreaInset(edge: .bottom) { controls }
        .navigationTitle(Text(verbatim: "포즈 테스트"))
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { themeID = themeManager.currentTheme.themeID }
    }

    // MARK: - Pose Card

    private func poseCard(index: Int) -> some View {
        let isPinned = pinnedPose == index && themeManager.currentTheme.themeID == themeID

        return VStack(spacing: 8) {
            widgetPreview(index: index)
                .frame(height: 160)
                .clipShape(RoundedRectangle(cornerRadius: 24))

            HStack {
                Text(verbatim: "포즈 \(index + 1)")
                    .font(.subheadline.bold())
                Spacer()
                Button {
                    pin(index)
                } label: {
                    Text(verbatim: isPinned ? "홈 화면에 고정됨" : "홈 화면에 고정")
                        .font(.subheadline)
                }
                .buttonStyle(.bordered)
                .disabled(isPinned)
            }
        }
    }

    @ViewBuilder
    private func widgetPreview(index: Int) -> some View {
        let widget = YearJourneyMediumWidgetView(
            progress: dayOfYear / Double(totalDays),
            dayOfYear: Int(dayOfYear),
            totalDaysInYear: totalDays,
            theme: theme,
            config: WidgetConfig.defaultConfig(for: .medium),
            isTintMode: isTintMode,
            isGoalObtained: isGoalObtained,
            fixedPoseIndex: index,
            activeDayEvent: sampleEvent
        )
        .padding(16)
        .environment(\.colorScheme, .light)

        if isTintMode {
            // 틴트는 색을 버리고 투명도만 쓰므로, 흰색을 위젯 모양대로 잘라 흉내 낸다.
            Color.white
                .mask { widget }
                .background(Color(red: 0.1, green: 0.25, blue: 0.6))
        } else {
            widget.background(theme.previewBackground)
        }
    }

    // MARK: - Controls

    private var controls: some View {
        VStack(spacing: 12) {
            HStack {
                Picker(selection: $themeID) {
                    ForEach(ThemeCatalog.all) { theme in
                        Text(verbatim: theme.shortDisplayName).tag(theme.themeID)
                    }
                } label: {
                    Text(verbatim: "동반자")
                }
                Spacer()
                Button {
                    unpin()
                } label: {
                    Text(verbatim: "랜덤으로 되돌리기")
                }
                .disabled(pinnedPose == nil)
            }

            HStack {
                Toggle(isOn: $isGoalObtained) { Text(verbatim: "12월") }
                Toggle(isOn: $isTintMode) { Text(verbatim: "틴트") }
                Toggle(isOn: $showDayEvent) { Text(verbatim: "D-Day") }
            }
            .toggleStyle(.button)

            HStack {
                Text(verbatim: "\(Int(dayOfYear))일째")
                    .monospacedDigit()
                    .frame(width: 70, alignment: .leading)
                Slider(value: $dayOfYear, in: 1...Double(totalDays), step: 1)
            }
        }
        .font(.subheadline)
        .padding(16)
        .background(.bar)
    }

    // MARK: - Pin

    private func pin(_ index: Int) {
        DebugPose.pinnedIndex = index
        pinnedPose = index
        themeManager.selectTheme(theme) // 위젯 새로고침 포함
    }

    private func unpin() {
        DebugPose.pinnedIndex = nil
        pinnedPose = nil
        WidgetCenter.shared.reloadAllTimelines()
    }
}

#Preview {
    NavigationStack { PoseTestView() }
        .environmentObject(ThemeManager.shared)
}
#endif

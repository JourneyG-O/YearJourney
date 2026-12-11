//
//  GoalFillWidget.swift
//  YearJourney
//
//  Created by KoJeongseok on 11/21/25.
//

import WidgetKit
import SwiftUI

// MARK: - Timeline Entry

struct YearJourneySmallEntry: TimelineEntry {
    let date: Date
    let progress: Double
    let dayOfMonth: Int
    let totalDaysInMonth: Int
    let theme: ThemeAssets
    let config: WidgetConfig
}

// MARK: - Timeline Provider

struct YearJourneySmallProvider: TimelineProvider {

    private func activateThemeEventsIfNeeded() {
        for event in TimedThemeEvent.all where TimedThemeEventManager.shouldActivate(event) {
            TimedThemeEventManager.activate(event)
            break
        }
    }

    private func currentTheme() -> ThemeAssets {
        let id = AppGroupStore.defaults.string(forKey: WidgetKeys.selectedThemeID)
        return ThemeCatalog.theme(for: id)
    }

    private func currentConfig() -> WidgetConfig {
        WidgetConfig.load(for: .small)
    }

    private func nextMidnight(after date: Date) -> Date? {
        let calendar = Calendar.current
        return calendar.date(byAdding: .day, value: 1, to: calendar.startOfDay(for: date))
    }

    private func makeEntry(for date: Date, theme: ThemeAssets, config: WidgetConfig) -> YearJourneySmallEntry {
        let info = ProgressCalculator.monthProgress(for: date)
        return YearJourneySmallEntry(
            date: date,
            progress: info.progress,
            dayOfMonth: info.dayOfMonth,
            totalDaysInMonth: info.totalDaysInMonth,
            theme: theme,
            config: config
        )
    }

    func placeholder(in context: Context) -> YearJourneySmallEntry {
        return YearJourneySmallEntry(
            date: Date(),
            progress: 0.3,
            dayOfMonth: 10,
            totalDaysInMonth: 30,
            theme: ThemeCatalog.defaultTheme,
            config: WidgetConfig.defaultConfig(for: .small)
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (YearJourneySmallEntry) -> Void) {
        let now = Date()
        let info = ProgressCalculator.monthProgress(for: now)
        let theme = currentTheme()
        let config = currentConfig()

        let entry = YearJourneySmallEntry(
            date: now,
            progress: info.progress,
            dayOfMonth: info.dayOfMonth,
            totalDaysInMonth: info.totalDaysInMonth,
            theme: theme,
            config: config
        )
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<YearJourneySmallEntry>) -> Void) {
        activateThemeEventsIfNeeded()
        let now = Date()
        let theme = currentTheme()
        let config = currentConfig()

        // Schedule: booster at +5 minutes for quicker reflection after reloads, and hourly cadence thereafter
        let boosterDate = Calendar.current.date(byAdding: .minute, value: 5, to: now) ?? now
        let hourlyDate = Calendar.current.date(byAdding: .hour, value: 1, to: now) ?? now

        // 자정 엔트리: 말일 → 1일 전환을 다음 재로드를 기다리지 않고 바로 반영한다.
        // 엔트리마다 자기 날짜로 값을 계산해, 23시 55분 이후의 +5분 엔트리도 전날 값을 보여주지 않게 한다.
        let entryDates = ([now, boosterDate] + [nextMidnight(after: now)].compactMap { $0 }).sorted()
        let entries = entryDates.map { makeEntry(for: $0, theme: theme, config: config) }

        let timeline = Timeline(entries: entries, policy: .after(hourlyDate))
        completion(timeline)
    }
}

// MARK: - Entry View (UI)

struct YearJourneySmallWidgetEntryView: View {
    let entry: YearJourneySmallEntry

    @Environment(\.widgetRenderingMode) private var renderingMode

    private var isTintMode: Bool { renderingMode == .accented }

    var body: some View {
        YearJourneySmallWidgetView(
            fillProgress: entry.progress,
            dayOfMonth: entry.dayOfMonth,
            totalDaysInMonth: entry.totalDaysInMonth,
            theme: entry.theme,
            config: entry.config,
            isTintMode: isTintMode
        )
        .containerBackground(entry.theme.widgetBackground, for: .widget)
    }
}

// MARK: - Widget 정의

struct YearJourneySmallWidget: Widget {
    let kind: String = "YearJourneySmallWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: YearJourneySmallProvider()) { entry in
            YearJourneySmallWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Monthly Goal")
        .description("Check your progress for this month.")
        .supportedFamilies([.systemSmall])
        .contentMarginsDisabled()
    }
}

// MARK: - Preview

#Preview(as: .systemSmall) {
    YearJourneySmallWidget()
} timeline: {
    YearJourneySmallEntry(
        date: .now,
        progress: 0.15,
        dayOfMonth: 5,
        totalDaysInMonth: 30,
        theme: .catBasic,
        config: WidgetConfig.defaultConfig(for: .small)
    )
}


//
//  YearJourneyWidget.swift
//  YearJourneyWidget
//
//  Created by KoJeongseok on 11/21/25.
//

import WidgetKit
import SwiftUI

struct YearJourneyMediumEntry: TimelineEntry {
    let date: Date
    let progress: Double
    let dayOfYear: Int
    let totalDaysInYear: Int
    let isGoalObtained: Bool
    let theme: ThemeAssets
    let config: WidgetConfig
    let activeDayEvent: ActiveDayEvent?
}

struct YearJourneyMediumProvider: TimelineProvider {

    private func currentTheme() -> ThemeAssets {
        BoxEventThemeRestorer.restoreIfNeeded()
        let id = AppGroupStore.defaults.string(forKey: WidgetKeys.selectedThemeID)
        return ThemeCatalog.theme(for: id)
    }

    private func currentConfig() -> WidgetConfig {
        WidgetConfig.load(for: .medium)
    }

    private func currentDayEvent(on date: Date = Date()) -> ActiveDayEvent? {
        guard AppGroupStore.defaults.bool(forKey: WidgetKeys.isPurchased) else { return nil }
        let events = DayEventStore.load()
        return DayEventCalculator.activeEvent(from: events, on: date)
    }

    private func nextMidnight(after date: Date) -> Date? {
        let calendar = Calendar.current
        return calendar.date(byAdding: .day, value: 1, to: calendar.startOfDay(for: date))
    }

    private func makeEntry(for date: Date, theme: ThemeAssets, config: WidgetConfig) -> YearJourneyMediumEntry {
        let info = ProgressCalculator.yearProgress(for: date)
        return YearJourneyMediumEntry(
            date: date,
            progress: info.progress,
            dayOfYear: info.dayOfYear,
            totalDaysInYear: info.totalDaysInYear,
            isGoalObtained: info.isLastMonthOfYear,
            theme: theme,
            config: config,
            activeDayEvent: currentDayEvent(on: date)
        )
    }

    func placeholder(in context: Context) -> YearJourneyMediumEntry {
        let info = ProgressCalculator.yearProgress()
        return YearJourneyMediumEntry(
            date: info.date,
            progress: info.progress,
            dayOfYear: info.dayOfYear,
            totalDaysInYear: info.totalDaysInYear,
            isGoalObtained: info.isLastMonthOfYear,
            theme: currentTheme(),
            config: currentConfig(),
            activeDayEvent: nil
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (YearJourneyMediumEntry) -> ()) {
        let info = ProgressCalculator.yearProgress()
        let entry = YearJourneyMediumEntry(
            date: info.date,
            progress: info.progress,
            dayOfYear: info.dayOfYear,
            totalDaysInYear: info.totalDaysInYear,
            isGoalObtained: info.isLastMonthOfYear,
            theme: currentTheme(),
            config: currentConfig(),
            activeDayEvent: currentDayEvent()
        )
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<YearJourneyMediumEntry>) -> ()) {
        let now = Date()
        let theme = currentTheme()
        let config = currentConfig()

        let boosterDate = Calendar.current.date(byAdding: .minute, value: 5, to: now) ?? now
        let hourlyDate = Calendar.current.date(byAdding: .hour, value: 1, to: now) ?? now

        // 자정 엔트리: 날짜가 바뀌는 순간 다음 재로드를 기다리지 않고 새 날짜 값으로 전환한다.
        // 엔트리마다 자기 날짜로 값을 계산해, 23시 55분 이후의 +5분 엔트리도 전날 값을 보여주지 않게 한다.
        let entryDates = ([now, boosterDate] + [nextMidnight(after: now)].compactMap { $0 }).sorted()
        let entries = entryDates.map { makeEntry(for: $0, theme: theme, config: config) }

        let timeline = Timeline(entries: entries, policy: .after(hourlyDate))
        completion(timeline)
    }
}

struct YearJourneyMediumWidgetEntryView: View {
    var entry: YearJourneyMediumProvider.Entry
    @Environment(\.widgetRenderingMode) private var renderingMode

    private var isTintMode: Bool { renderingMode == .accented }

    private var bubbleTapURL: URL? {
        guard let event = entry.activeDayEvent else { return nil }
        return URL(string: "yearjourney://dday/\(event.event.id.uuidString)")
    }

    var body: some View {
        YearJourneyMediumWidgetView(
            progress: entry.progress,
            dayOfYear: entry.dayOfYear,
            totalDaysInYear: entry.totalDaysInYear,
            theme: entry.theme,
            config: entry.config,
            isTintMode: isTintMode,
            isGoalObtained: entry.isGoalObtained,
            activeDayEvent: entry.activeDayEvent,
            bubbleTapURL: bubbleTapURL
        )
        .padding()
        .containerBackground(entry.theme.widgetBackground, for: .widget)
    }
}

struct YearJourneyMediumWidget: Widget {
    let kind: String = "YearJourneyMediumWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: YearJourneyMediumProvider()) { entry in
            YearJourneyMediumWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Year Journey")
        .description("See how far you are into the year.")
        .supportedFamilies([.systemMedium])
        .contentMarginsDisabled()
    }
}

#Preview(as: .systemMedium) {
    YearJourneyMediumWidget()
} timeline: {
    YearJourneyMediumEntry(
        date: .now,
        progress: 0.3,
        dayOfYear: 110,
        totalDaysInYear: 365,
        isGoalObtained: false,
        theme: .catBasic,
        config: WidgetConfig.defaultConfig(for: .medium),
        activeDayEvent: nil
    )
}

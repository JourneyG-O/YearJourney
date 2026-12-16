//
//  YearJourneyTests.swift
//  YearJourneyTests
//
//  Created by KoJeongseok on 12/11/26.
//

import Foundation
import Testing
import UIKit
@testable import YearJourney

// MARK: - 12월 판단

struct LastMonthOfYearTests {

    private func isLastMonth(_ iso: String, timeZone: String = "Asia/Seoul") throws -> Bool {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = try #require(TimeZone(identifier: timeZone))
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.calendar = calendar
        formatter.timeZone = calendar.timeZone
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        let date = try #require(formatter.date(from: iso))
        return ProgressCalculator.yearProgress(for: date, calendar: calendar).isLastMonthOfYear
    }

    @Test(arguments: ["Asia/Seoul", "America/Los_Angeles", "Europe/London", "Pacific/Auckland"])
    func switchesExactlyAtMidnight(timeZone: String) throws {
        #expect(try !isLastMonth("2026-11-30 23:59:59", timeZone: timeZone))
        #expect(try isLastMonth("2026-12-01 00:00:00", timeZone: timeZone))
        #expect(try isLastMonth("2026-12-31 23:59:59", timeZone: timeZone))
        #expect(try !isLastMonth("2027-01-01 00:00:00", timeZone: timeZone))
    }

    @Test func worksInLeapYear() throws {
        #expect(try !isLastMonth("2028-11-30 12:00:00"))
        #expect(try isLastMonth("2028-12-31 12:00:00"))
    }

    @Test(arguments: [Calendar.Identifier.buddhist, .japanese])
    func decemberInOtherGregorianBasedCalendars(identifier: Calendar.Identifier) throws {
        var calendar = Calendar(identifier: identifier)
        calendar.timeZone = try #require(TimeZone(identifier: "UTC"))
        let december = try #require(ISO8601DateFormatter().date(from: "2026-12-15T12:00:00Z"))
        let november = try #require(ISO8601DateFormatter().date(from: "2026-11-30T12:00:00Z"))
        #expect(ProgressCalculator.yearProgress(for: december, calendar: calendar).isLastMonthOfYear)
        #expect(!ProgressCalculator.yearProgress(for: november, calendar: calendar).isLastMonthOfYear)
    }
}

// MARK: - 테마 이미지

struct ThemeAssetsTests {

    @Test(arguments: ThemeCatalog.all)
    func mainImageChangesWhenGoalIsObtained(theme: ThemeAssets) {
        #expect(theme.mainImageName(isGoalObtained: false) == theme.mainImageName)
        #expect(theme.mainImageName(isGoalObtained: true) == theme.mainGoalImageName)
        #expect(UIImage(named: theme.mainImageName) != nil)
        #expect(UIImage(named: theme.mainGoalImageName) != nil)
    }

    @Test(arguments: ThemeCatalog.all)
    func everyPoseHasAllImages(theme: ThemeAssets) {
        let groups = [theme.companionImages, theme.companionTintImages,
                      theme.companionGoalImages, theme.companionGoalTintImages]
        for group in groups {
            #expect(group.count == theme.companionImages.count)
            for name in group {
                #expect(UIImage(named: name) != nil, "이미지 없음: \(name)")
            }
        }
    }
}

// MARK: - 박스 이벤트 종료

struct BoxEventThemeRestorerTests {

    private func makeDefaults(selected: String?, original: String?) throws -> UserDefaults {
        let defaults = try #require(UserDefaults(suiteName: "test.\(UUID().uuidString)"))
        defaults.set(selected, forKey: WidgetKeys.selectedThemeID)
        defaults.set(original, forKey: "event.boxCat2026.originalThemeID")
        return defaults
    }

    @Test(arguments: ThemeCatalog.all)
    func restoresOriginalCompanion(theme: ThemeAssets) throws {
        let defaults = try makeDefaults(selected: "boxCat", original: theme.id.rawValue)
        #expect(BoxEventThemeRestorer.restoreIfNeeded(in: defaults))
        #expect(defaults.string(forKey: WidgetKeys.selectedThemeID) == theme.id.rawValue)
        #expect(!BoxEventThemeRestorer.restoreIfNeeded(in: defaults))
    }

    @Test func fallsBackToDefaultWhenOriginalIsMissing() throws {
        let defaults = try makeDefaults(selected: "boxCat", original: nil)
        #expect(BoxEventThemeRestorer.restoreIfNeeded(in: defaults))
        #expect(defaults.string(forKey: WidgetKeys.selectedThemeID) == ThemeCatalog.defaultTheme.id.rawValue)
    }

    @Test func leavesOtherCompanionsUntouched() throws {
        // 이벤트를 이미 끝낸 뒤 다른 동반자를 고른 유저
        let defaults = try makeDefaults(selected: "ponyMocha", original: "ghostRoo")
        #expect(!BoxEventThemeRestorer.restoreIfNeeded(in: defaults))
        #expect(defaults.string(forKey: WidgetKeys.selectedThemeID) == "ponyMocha")
    }
}

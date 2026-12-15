//
//  YearJourneyTests.swift
//  YearJourneyTests
//
//  Created by KoJeongseok on 12/11/26.
//

import Foundation
import Testing
@testable import YearJourney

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

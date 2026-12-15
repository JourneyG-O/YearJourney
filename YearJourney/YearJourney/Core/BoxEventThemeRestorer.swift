//
//  BoxEventThemeRestorer.swift
//  YearJourney
//

import Foundation

/// v1.1.2에서 종료한 박스 이벤트의 뒷정리
/// 이벤트 도중(상자 고양이 상태)에 업데이트한 유저를 원래 고른 동반자로 조용히 되돌린다.
/// AppGroupStore만 사용하므로 앱/위젯 양쪽 타겟에서 동일하게 호출 가능
enum BoxEventThemeRestorer {

    private static let boxThemeID = "boxCat"
    private static let originalThemeKey = "event.boxCat2026.originalThemeID"

    /// 상자 고양이 상태면 원래 테마를 복구한다. 복구했으면 true를 반환한다.
    @discardableResult
    static func restoreIfNeeded(in defaults: UserDefaults = AppGroupStore.defaults) -> Bool {
        guard defaults.string(forKey: WidgetKeys.selectedThemeID) == boxThemeID else { return false }

        // 저장된 값이 없거나 알 수 없는 테마면 기본 테마로 돌아간다.
        let originalTheme = ThemeCatalog.theme(for: defaults.string(forKey: originalThemeKey))
        defaults.set(originalTheme.id.rawValue, forKey: WidgetKeys.selectedThemeID)
        return true
    }
}

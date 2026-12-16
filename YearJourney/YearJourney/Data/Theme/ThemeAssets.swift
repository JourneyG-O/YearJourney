//
//  ThemeAssets.swift
//  YearJourney
//
//  Created by KoJeongseok on 12/9/25.
//

import Foundation
import SwiftUI

/// 앱에서 사용할 테마 ID
enum ThemeID: String, Codable, CaseIterable {
    case catBasic
    case catCheese
    case ponyMocha
    case ghostRoo
    case slimeJelly
    case catUnderwater
}

/// 하나의 테마가 가지고 있는 모든 이미지 리소스 정보
struct ThemeAssets: Identifiable, Codable, Equatable {

    var id: ThemeID { themeID }

    let themeID: ThemeID
    let displayName: String

    let mainImageName: String
    /// 목표물을 손에 넣은 메인 이미지 — 12월에 사용
    let mainGoalImageName: String
    let companionImages: [String]
    let companionTintImages: [String]

    /// 목표물을 손에 넣은 포즈 — 12월에 사용
    let companionGoalImages: [String]
    let companionGoalTintImages: [String]

    let goalImageName: String
    let goalTintImageName: String

    let isPremium: Bool
    let productID: String? // StoreKit IAP Product ID (무료 테마면 nil)

    /// Today 화면의 메인 이미지 이름을 반환한다.
    func mainImageName(isGoalObtained: Bool) -> String {
        isGoalObtained ? mainGoalImageName : mainImageName
    }

    /// 목표 이미지를 안전하게 하나 선택해서 변환
    func goalImageName(isTintMode: Bool) -> String {
        isTintMode ? goalTintImageName : goalImageName
    }
}

/// 기본 테마 정의
extension ThemeAssets {
    static let catBasic = ThemeAssets(
        themeID: .catBasic,
        displayName: "Journey",
        mainImageName: "cat_journey_main",
        mainGoalImageName: "cat_journey_goal_main",
        companionImages: [
            "cat_journey_01",
            "cat_journey_02",
            "cat_journey_03",
            "cat_journey_04"
        ],
        companionTintImages: [
            "cat_journey_01_tint",
            "cat_journey_02_tint",
            "cat_journey_03_tint",
            "cat_journey_04_tint"
        ],
        companionGoalImages: [
            "cat_journey_goal_01",
            "cat_journey_goal_02",
            "cat_journey_goal_03",
            "cat_journey_goal_04"
        ],
        companionGoalTintImages: [
            "cat_journey_goal_01_tint",
            "cat_journey_goal_02_tint",
            "cat_journey_goal_03_tint",
            "cat_journey_goal_04_tint"
        ],
        goalImageName: "cat_fish",
        goalTintImageName: "cat_fish_tint",
        isPremium: false,
        productID: nil
    )

    static let catCheese = ThemeAssets(
            themeID: .catCheese,
            displayName: "Cheese",
            mainImageName: "cat_cheese_main",
            mainGoalImageName: "cat_cheese_goal_main",
            companionImages: [
                "cat_cheese_01",
                "cat_cheese_02",
                "cat_cheese_03",
                "cat_cheese_04"
            ],
            companionTintImages: [
                "cat_cheese_01_tint",
                "cat_cheese_02_tint",
                "cat_cheese_03_tint",
                "cat_cheese_04_tint"
            ],
            companionGoalImages: [
                "cat_cheese_goal_01",
                "cat_cheese_goal_02",
                "cat_cheese_goal_03",
                "cat_cheese_goal_04"
            ],
            companionGoalTintImages: [
                "cat_cheese_goal_01_tint",
                "cat_cheese_goal_02_tint",
                "cat_cheese_goal_03_tint",
                "cat_cheese_goal_04_tint"
            ],
            goalImageName: "cat_fish",
            goalTintImageName: "cat_fish_tint",
            isPremium: true,
            productID: nil
        )

    static let ponyMocha = ThemeAssets(
            themeID: .ponyMocha,
            displayName: "Mocha",
            mainImageName: "pony_mocha_main",
            mainGoalImageName: "pony_mocha_goal_main",
            companionImages: [
                "pony_mocha_01",
                "pony_mocha_02",
                "pony_mocha_03",
                "pony_mocha_04"
            ],
            companionTintImages: [
                "pony_mocha_01_tint",
                "pony_mocha_02_tint",
                "pony_mocha_03_tint",
                "pony_mocha_04_tint"
            ],
            companionGoalImages: [
                "pony_mocha_goal_01",
                "pony_mocha_goal_02",
                "pony_mocha_goal_03",
                "pony_mocha_goal_04"
            ],
            companionGoalTintImages: [
                "pony_mocha_goal_01_tint",
                "pony_mocha_goal_02_tint",
                "pony_mocha_goal_03_tint",
                "pony_mocha_goal_04_tint"
            ],
            goalImageName: "pony_carrot",
            goalTintImageName: "pony_carrot_tint",
            isPremium: true,
            productID: nil
        )

    static let ghostRoo = ThemeAssets(
            themeID: .ghostRoo,
            displayName: "Roo",
            mainImageName: "ghost_roo_main",
            mainGoalImageName: "ghost_roo_goal_main",
            companionImages: [
                "ghost_roo_01",
                "ghost_roo_02",
                "ghost_roo_03",
                "ghost_roo_04"
            ],
            companionTintImages: [
                "ghost_roo_01_tint",
                "ghost_roo_02_tint",
                "ghost_roo_03_tint",
                "ghost_roo_04_tint"
            ],
            companionGoalImages: [
                "ghost_roo_goal_01",
                "ghost_roo_goal_02",
                "ghost_roo_goal_03",
                "ghost_roo_goal_04"
            ],
            companionGoalTintImages: [
                "ghost_roo_goal_01_tint",
                "ghost_roo_goal_02_tint",
                "ghost_roo_goal_03_tint",
                "ghost_roo_goal_04_tint"
            ],
            goalImageName: "ghost_pumpkin",
            goalTintImageName: "ghost_pumpkin_tint",
            isPremium: true,
            productID: nil
        )

    static let slimeJelly = ThemeAssets(
            themeID: .slimeJelly,
            displayName: "Jelly",
            mainImageName: "slime_jelly_main",
            mainGoalImageName: "slime_jelly_goal_main",
            companionImages: [
                "slime_jelly_01",
                "slime_jelly_02",
                "slime_jelly_03",
                "slime_jelly_04"
            ],
            companionTintImages: [
                "slime_jelly_01_tint",
                "slime_jelly_02_tint",
                "slime_jelly_03_tint",
                "slime_jelly_04_tint"
            ],
            companionGoalImages: [
                "slime_jelly_goal_01",
                "slime_jelly_goal_02",
                "slime_jelly_goal_03",
                "slime_jelly_goal_04"
            ],
            companionGoalTintImages: [
                "slime_jelly_goal_01_tint",
                "slime_jelly_goal_02_tint",
                "slime_jelly_goal_03_tint",
                "slime_jelly_goal_04_tint"
            ],
            goalImageName: "slime_potion",
            goalTintImageName: "slime_potion_tint",
            isPremium: true,
            productID: nil
        )

    static let catUnderwater = ThemeAssets(
        themeID: .catUnderwater,
        displayName: "Underwater Journey",
        mainImageName: "cat_underwater_main",
        mainGoalImageName: "cat_underwater_goal_main",
        companionImages: [
            "cat_underwater_01",
            "cat_underwater_02",
            "cat_underwater_03",
            "cat_underwater_04"
        ],
        companionTintImages: [
            "cat_underwater_01_tint",
            "cat_underwater_02_tint",
            "cat_underwater_03_tint",
            "cat_underwater_04_tint"
        ],
        companionGoalImages: [
            "cat_underwater_goal_01",
            "cat_underwater_goal_02",
            "cat_underwater_goal_03",
            "cat_underwater_goal_04"
        ],
        companionGoalTintImages: [
            "cat_underwater_goal_01_tint",
            "cat_underwater_goal_02_tint",
            "cat_underwater_goal_03_tint",
            "cat_underwater_goal_04_tint"
        ],
        goalImageName: "cat_underwater_fish",
        goalTintImageName: "cat_fish_tint",
        isPremium: true,
        productID: nil
    )
}

extension ThemeAssets {
    private var oceanGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color(red: 0.0, green: 0.15, blue: 0.38),
                Color(red: 0.0, green: 0.30, blue: 0.55)
            ],
            startPoint: .bottom,
            endPoint: .top
        )
    }

    /// 실제 위젯 배경 — 기본은 시스템 적응형
    var widgetBackground: AnyShapeStyle {
        switch themeID {
        case .catUnderwater: return AnyShapeStyle(oceanGradient)
        default: return AnyShapeStyle(.background)
        }
    }

    /// 컴패니언 탭 메인 이미지 — 라이트모드 대응이 필요한 테마는 별도 이미지 사용
    var companionsImageName: String {
        switch themeID {
        case .catUnderwater: return "cat_underwater_main_companions"
        default: return mainImageName
        }
    }

    /// 컴패니언 탭 표시용 짧은 이름
    var shortDisplayName: String {
        switch themeID {
        case .catUnderwater: return "Underwater"
        default: return displayName
        }
    }

    /// 위젯 텍스트/컨텐츠 컬러 — 어두운 배경 테마는 흰색 고정
    var widgetContentColor: Color {
        switch themeID {
        case .catUnderwater: return .white
        default: return .primary
        }
    }

    /// 앱 내 프리뷰 카드 배경 — 항상 흰색 기본 (다크모드 무관)
    var previewBackground: AnyShapeStyle {
        switch themeID {
        case .catUnderwater: return AnyShapeStyle(oceanGradient)
        default: return AnyShapeStyle(Color.white)
        }
    }
}

extension ThemeAssets {
    /// 컴패니언 프레임 인덱스를 하나 확정한다.
    /// `fixIndex`가 유효하면 그 값을, 없으면 랜덤 인덱스를 반환한다.
    /// 캐릭터와 지우개 마스크가 같은 포즈를 공유하도록, 인덱스는 한 번만 확정해 재사용한다.
    func resolvedCompanionIndex(fixIndex: Int? = nil) -> Int {
        if let index = fixIndex, companionImages.indices.contains(index) {
            return index
        }
        #if DEBUG
        if let index = DebugPose.pinnedIndex, companionImages.indices.contains(index) {
            return index
        }
        #endif
        return companionImages.indices.randomElement() ?? 0
    }

    /// 확정된 인덱스로 컴패니언 이미지 이름을 반환한다.
    /// `isGoalObtained`면 목표물을 손에 넣은 포즈를 사용한다. 두 포즈 배열의 개수는 같아야 한다.
    func companionImageName(isTintMode: Bool, isGoalObtained: Bool, index: Int) -> String {
        let source: [String]
        if isGoalObtained {
            source = isTintMode ? companionGoalTintImages : companionGoalImages
        } else {
            source = isTintMode ? companionTintImages : companionImages
        }
        guard source.indices.contains(index) else {
            return goalImageName(isTintMode: isTintMode)
        }
        return source[index]
    }
}

#if DEBUG
/// 포즈 테스트 화면에서 고정한 포즈 — 위젯이 랜덤 대신 사용한다. (nil이면 랜덤)
enum DebugPose {
    private static let key = "debug.pinnedPoseIndex"

    static var pinnedIndex: Int? {
        get { AppGroupStore.defaults.object(forKey: key) as? Int }
        set { AppGroupStore.defaults.set(newValue, forKey: key) }
    }
}
#endif

/// 테마 카탈로그 (목록 모음)
enum ThemeCatalog {
    /// 일반 선택 가능한 테마 목록 (ThemesView에 노출)
    static let all: [ThemeAssets] = [
        .catBasic,
        .catCheese,
        .ponyMocha,
        .ghostRoo,
        .slimeJelly,
        .catUnderwater
    ]

    /// 기본 테마 (앱 최초 실행 시 사용)
    static let defaultTheme: ThemeAssets = .catBasic
}

extension ThemeCatalog {
    static func theme(for id: String?) -> ThemeAssets {
        guard let id = id else { return defaultTheme }
        return all.first(where: { $0.id.rawValue == id }) ?? defaultTheme
    }
}

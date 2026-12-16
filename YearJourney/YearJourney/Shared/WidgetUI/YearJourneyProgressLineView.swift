//
//  YearJourneyProgressLineView.swift
//  YearJourney
//

import SwiftUI

struct YearJourneyProgressLineView: View {
    let progress: Double
    let theme: ThemeAssets
    let isTintMode: Bool
    /// 목표물을 손에 넣은 상태(12월) — 획득 포즈를 보여주고 진행선 끝의 목표물은 숨긴다.
    let isGoalObtained: Bool
    var isPreview: Bool = false
    /// 지정하면 랜덤 대신 이 포즈를 보여준다.
    var fixedPoseIndex: Int? = nil
    var activeDayEvent: ActiveDayEvent? = nil
    var bubbleTapURL: URL? = nil

    var body: some View {
        GeometryReader { proxy in
            let width = proxy.size.width
            let height = proxy.size.height

            let goalSize: CGFloat = 40
            // 막대는 좌우 여백이 같도록 전체 폭을 쓰고, 목표물은 막대 끝에 중심을 맞춰 절반이 여백으로 나간다.
            let lineWidth = width

            let clampedProgress = max(0.0, min(1.0, progress))
            let travelerX = lineWidth * clampedProgress

            let lineThickness: CGFloat = 8
            // Line baseline sits 14pt above the bottom edge to leave room for shadow/padding
            let baseY = height - 14
            let lineTopY = baseY - (lineThickness / 2)

            let companionSize: CGFloat = 85
            // Companion sprite has feet at 75% of height (3/4 of the 4×4 grid)
            let centerToFootDistance = companionSize * (0.75 - 0.5)
            let centerToBottomDistance = goalSize / 2

            let fixIndex: Int? = fixedPoseIndex ?? (isPreview ? 0 : nil)
            // 캐릭터와 지우개 마스크가 같은 포즈를 공유하도록 인덱스를 한 번만 확정한다.
            let companionIndex = theme.resolvedCompanionIndex(fixIndex: fixIndex)
            let companionName = theme.companionImageName(isTintMode: isTintMode, isGoalObtained: isGoalObtained, index: companionIndex)
            let goalName = isTintMode ? theme.goalTintImageName : theme.goalImageName
            let eraserName = isTintMode ? theme.companionImageName(isTintMode: false, isGoalObtained: isGoalObtained, index: companionIndex) : ""

            ZStack(alignment: .topLeading) {

                // MARK: Layer 1 — Progress line
                ZStack(alignment: .leading) {
                    Capsule().frame(width: lineWidth, height: lineThickness).opacity(0.25)
                    Capsule().frame(width: travelerX, height: lineThickness)
                }
                .foregroundStyle(theme.widgetContentColor)
                .position(x: lineWidth / 2, y: baseY)
                .mask {
                    if isTintMode {
                        ZStack {
                            Rectangle().fill(Color.white)
                            Image(eraserName)
                                .resizable().scaledToFit()
                                .frame(width: companionSize, height: companionSize)
                                .position(x: travelerX, y: lineTopY - centerToFootDistance)
                                .blendMode(.destinationOut)
                        }.compositingGroup()
                    } else {
                        Rectangle().fill(Color.white)
                    }
                }

                // MARK: Layer 2 — Goal image
                if !isGoalObtained {
                    Image(goalName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: goalSize, height: goalSize)
                        .position(x: lineWidth, y: lineTopY - centerToBottomDistance)
                }

                // MARK: Layer 3 — Companion image
                Image(companionName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: companionSize, height: companionSize)
                    .position(x: travelerX, y: lineTopY - centerToFootDistance)

                // MARK: Layer 4 — D-Day bubble
                if let event = activeDayEvent {
                    let showOnRight = clampedProgress < 0.5
                    let bubble = DayEventBubbleView(
                        activeEvent: event,
                        showOnRight: showOnRight,
                        compact: true,
                        isTintMode: isTintMode
                    )
                    .fixedSize()

                    Group {
                        if let url = bubbleTapURL {
                            Link(destination: url) { bubble }
                        } else {
                            bubble
                        }
                    }
                    .position(
                        x: showOnRight
                            ? travelerX + companionSize / 2 + 4
                            : travelerX - companionSize / 2 - 4,
                        y: lineTopY - centerToFootDistance - 30
                    )
                }
            }
        }
    }
}

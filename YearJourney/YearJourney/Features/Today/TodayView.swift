//
//  TodayView.swift
//  YearJourney
//
//  Created by KoJeongseok on 11/20/25.
//

import SwiftUI

struct TodayView: View {
    @EnvironmentObject private var themeManager: ThemeManager
    @EnvironmentObject private var dayEventManager: DayEventManager
    @Environment(\.colorScheme) private var colorScheme

    @State private var showSettings = false

    // MARK: - Data

    private var info: YearProgressInfo {
        ProgressCalculator.yearProgress()
    }

    private var companionName: String {
        themeManager.currentTheme.displayName
    }

    // MARK: - Style

    private var backgroundColor: Color {
        colorScheme == .dark
            ? Color(red: 0.12, green: 0.12, blue: 0.13)
            : Color(.systemGroupedBackground)
    }

    @ViewBuilder
    private var backgroundView: some View {
        if themeManager.currentTheme.themeID == .catUnderwater {
            LinearGradient(
                colors: [
                    Color(red: 0.0, green: 0.15, blue: 0.38),
                    Color(red: 0.0, green: 0.30, blue: 0.55)
                ],
                startPoint: .bottom,
                endPoint: .top
            )
        } else {
            backgroundColor
        }
    }

    // MARK: - Layout Tokens

    private enum Spacing {
        static let s: CGFloat = 8
        static let m: CGFloat = 16
    }

    private enum Metrics {
        static let titleSize: CGFloat = 30
        static let progressBarHorizontalPadding: CGFloat = 36
        static let companionHorizontalPadding: CGFloat = 30
        static let progressInfoTopPadding: CGFloat = 8
        static let progressInfoFontSize: CGFloat = 18
        static let companionNameSize: CGFloat = 24
    }

    // MARK: - Body

    var body: some View {
        VStack {
            header

            Spacer(minLength: 0)

            companionView
                .aspectRatio(1, contentMode: .fit)
                .padding(.horizontal, Metrics.companionHorizontalPadding)
                .overlay(alignment: .bottom) {
                    Text(companionName)
                        .font(.custom("ComicRelief-Bold", size: Metrics.companionNameSize))
                        .foregroundColor(.primary)
                        .opacity(0.9)
                        .offset(y: -20)
                }
                .overlay(alignment: .topTrailing) {
                    if let active = dayEventManager.activeEvent {
                        DayEventBubbleView(
                            activeEvent: active,
                            showOnRight: true,
                            compact: false
                        )
                        .padding(.trailing, 24)
                        .padding(.top, 8)
                    }
                }

            Spacer(minLength: 0)

            YearProgressBarView(progress: info.progress)
                .padding(.horizontal, Metrics.progressBarHorizontalPadding)
                .padding(.bottom, Spacing.s)

            progressInfoSection
                .padding(.top, Metrics.progressInfoTopPadding)

            Spacer()
        }
        .background(backgroundView.ignoresSafeArea())
        .sheet(isPresented: $showSettings) {
            SettingsView()
        }
    }

    // MARK: - Sections

    private var header: some View {
        HStack {
            Text("Today")
                .font(.custom("ComicRelief-Bold", size: Metrics.titleSize))
            Spacer()
            Button {
                showSettings = true
            } label: {
                Image(systemName: "gearshape.fill")
                    .font(.system(size: 20))
                    .foregroundStyle(.primary.opacity(0.6))
            }
        }
        .padding(.horizontal, Spacing.m)
        .padding(.top, Spacing.s)
    }

    private var progressInfoSection: some View {
        Text("\(info.dayOfYear) / \(info.totalDaysInYear)")
            .font(.custom("ComicRelief-Bold", size: Metrics.progressInfoFontSize))
            .opacity(0.85)
    }

    // MARK: - Companion

    private var companionView: some View {
        GeometryReader { geo in
            let side = geo.size.width
            Image(themeManager.currentTheme.mainImageName(isGoalObtained: info.isLastMonthOfYear))
                .resizable()
                .scaledToFit()
                .frame(width: side, height: side)
        }
    }


}

#Preview {
    TodayView()
        .environmentObject(ThemeManager.shared)
        .environmentObject(DayEventManager.shared)
}

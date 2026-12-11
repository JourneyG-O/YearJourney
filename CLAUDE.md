# YearJourney

iPhone-only year/month progress widget app where a cute companion character walks along the progress bar. Live on the App Store. Solo developer who also draws all character art.

## Product principles

Seeing time pass is stressful. YearJourney turns it into something comforting to look at, and the **companion is the heart of the app**: it stands at today's position on the bar, walking toward a goal item it loves (black cat → fish). Reviews confirm this is why people use it.

- Never let layout, data, or features clip, hide, or crowd the companion.
- Keep widgets minimal and beautiful; they sit on the home screen every day.
- Warm, companion-like tone everywhere. Never alarming or guilt-inducing.
- Paid users must never get a worse or less polished experience than free users, whichever companion they use.
- Any idea that needs new art must account for 6 companions × poses × tint variants drawn by hand.

## Current plan

[`docs/plans/2027-renewal.md`](docs/plans/2027-renewal.md): v1.1.2 year-end fixes and v1.2.0 7-day trial renewal. Read it before working on widgets, monetization, or onboarding. Options listed there as rejected were rejected for stated reasons; don't re-propose them without new information.

## Build & verify

Xcode project: `YearJourney/YearJourney.xcodeproj` (run from `YearJourney/`). Schemes: `YearJourney` (embeds the widget), `YearJourneyWidgetExtension`.

```sh
xcodebuild -project YearJourney.xcodeproj -scheme YearJourney -destination 'generic/platform=iOS Simulator' -quiet build
```

- The project uses synchronized folders: new files are picked up automatically. Edit `project.pbxproj` only for target-membership exceptions.
- IAP testing uses `YearJourney/YearJourney/Resources/Products.storekit`. Widgets must be checked on a simulator home screen, in both normal and tinted modes.

## Constraints (with reasons)

- **Shared data goes through `AppGroupStore.defaults`.** The widget extension cannot read `UserDefaults.standard`.
- **`Shared/WidgetUI/` compiles into both targets.** No WidgetKit imports there, or the app target breaks.
- **Premium checks go through `StoreManager.isPurchased`**, never ad-hoc flags in views, so the upcoming trial entitlement can replace it in one place.
- **Use `.shared`** for `StoreManager`, `ThemeManager`, `DayEventManager`. A second instance would split purchase/theme state.
- **Text uses `ComicRelief-Bold`** (`ComicRelief-Regular` for secondary text). It is the app's visual identity.
- **User-facing strings live in `Localizable.xcstrings`.** Sentences (onboarding, paywall, alerts) ship in all 13 languages; short UI labels are English-only on purpose.

## Working agreement

- The app is live, so preserving existing behavior beats speed. **Before changing the logic of existing code**, summarize (1) what it was meant to do, (2) how it behaves now, (3) what is wrong, then wait for the user's go-ahead. Not needed for new code within an agreed plan, formatting-only changes, or docs.
- Before proposing product or monetization ideas, check them against the product principles above and say plainly what is evidence and what is assumption.
- Architecture direction is MVVM: keep business logic out of views; character/graphic rendering lives in small dumb views. Migrate incrementally, never as a rewrite.
- One-voice code: in files you touch, keep formatting, naming, and `// MARK: -` sections consistent with the rest of the codebase.

## Commits

Emoji + Korean only, one space after the emoji, ending in a noun form (`~추가`, `~수정`, `~개선`, `~삭제`). One task per commit; never mix a bug fix with a feature.

| Emoji | Use |
|---|---|
| ✨ | 새 기능, 콘텐츠 추가 |
| 🐛 | 버그 수정 |
| 💄 | UI·레이아웃·색상·애니메이션 |
| ♻️ | 리팩토링, 구조 개선, 최적화 |
| 📝 | 문서, 주석 |
| 🚀 | 버전 출시, 스토어 제출 |

Example: `🐛 연말 동반자와 목표물 겹침 수정`

Release history: [`docs/release-history.md`](docs/release-history.md).

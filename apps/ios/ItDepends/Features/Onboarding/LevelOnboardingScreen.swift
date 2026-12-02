import SwiftUI

struct LevelOnboardingScreen: View {
    @ObservedObject var store: OnboardingStore
    let copy: OnboardingCopy
    var onContinue: () -> Void
    var onSkip: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            OnboardingTopBar(skipTitle: copy.skip, onSkip: onSkip)
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    ScreenTitle(text: copy.levelTitle)
                    VStack(spacing: 8) {
                        ForEach(Array(ExperienceLevel.allCases.enumerated()), id: \.element) { index, level in
                            levelCard(level, position: index + 1)
                        }
                    }
                    reaction
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 16)
            }
            .scrollBounceBehavior(.basedOnSize)
            VStack(spacing: 16) {
                OnboardingProgress(current: 1, total: 3)
                PrimaryButton(title: copy.next, isEnabled: store.level != nil, action: onContinue)
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 8)
        }
        .background(AppColor.surface)
        .onAppear { store.markStep(.level) }
    }

    private func levelCard(_ level: ExperienceLevel, position: Int) -> some View {
        let item = copy.levels[level]
        return LevelOptionCard(
            title: item?.title ?? level.rawValue,
            detail: item?.detail ?? "",
            isSelected: store.level == level,
            position: position,
            total: ExperienceLevel.allCases.count
        ) {
            store.select(level)
        }
    }

    @ViewBuilder
    private var reaction: some View {
        if let level = store.level, let text = copy.levels[level]?.reaction {
            DocReactionBubble(name: copy.docName, text: text)
        } else {
            Color.clear
                .frame(height: 88)
                .accessibilityHidden(true)
        }
    }
}

#Preview("Light") {
    LevelOnboardingScreen(store: OnboardingStore(), copy: .current, onContinue: {}, onSkip: {})
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    let store = OnboardingStore()
    store.select(.middle)
    return LevelOnboardingScreen(store: store, copy: .current, onContinue: {}, onSkip: {})
        .preferredColorScheme(.dark)
}

#Preview("SE, large type") {
    let store = OnboardingStore()
    store.select(.senior)
    return LevelOnboardingScreen(store: store, copy: .current, onContinue: {}, onSkip: {})
        .environment(\.dynamicTypeSize, .accessibility3)
}

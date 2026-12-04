import SwiftUI

struct AppShell: View {
    @ObservedObject var store: OnboardingStore
    @ObservedObject var content: ContentStore
    private let copy = OnboardingCopy.current

    var body: some View {
        TabView {
            DilemmasScreen(title: copy.dilemmasTitle, content: content)
                .tabItem { Label(copy.dilemmasTitle, systemImage: "rectangle.stack") }
            PracticeTabScreen(title: copy.practiceTitle, content: content)
                .tabItem { Label(copy.practiceTitle, systemImage: "checkmark.circle") }
            TheoryTabScreen(title: copy.topicsTitle, content: content)
                .tabItem { Label(copy.topicsTitle, systemImage: "text.book.closed") }
            profileTab
                .tabItem { Label(copy.profileTitle, systemImage: "person") }
        }
        .tint(AppColor.accent)
        .overlay(alignment: .bottom) {
            if let toast = content.toast ?? store.toast {
                Text(toast)
                    .font(.subheadline)
                    .foregroundStyle(AppColor.title)
                    .padding(12)
                    .background(AppColor.cloud)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    .padding(.bottom, 72)
                    .padding(.horizontal, 24)
            }
        }
        .task(id: content.toast ?? store.toast) {
            guard content.toast != nil || store.toast != nil else { return }
            try? await Task.sleep(for: .seconds(3.5))
            content.toast = nil
            store.toast = nil
        }
    }

    private var profileTab: some View {
        #if DEBUG
        ProfileScreen(
            title: copy.profileTitle,
            resetTitle: copy.resetOnboarding,
            onResetOnboarding: store.reset,
            resetDayTitle: copy.resetDayChoice,
            onResetDayChoice: { Task { await content.resetDayChoice() } }
        )
        #else
        ProfileScreen(title: copy.profileTitle)
        #endif
    }
}

private struct PlaceholderTab: View {
    let title: String

    var body: some View {
        ScreenTitle(text: title)
            .padding(16)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .background(AppColor.surface)
    }
}

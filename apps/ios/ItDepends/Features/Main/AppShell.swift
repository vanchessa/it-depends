import SwiftUI

struct AppShell: View {
    @ObservedObject var store: OnboardingStore
    private let copy = OnboardingCopy.current

    var body: some View {
        TabView {
            DilemmasScreen(title: copy.dilemmasTitle, toast: store.toast)
                .tabItem { Label(copy.dilemmasTitle, systemImage: "rectangle.stack") }
            PlaceholderTab(title: copy.practiceTitle)
                .tabItem { Label(copy.practiceTitle, systemImage: "checkmark.circle") }
            PlaceholderTab(title: copy.topicsTitle)
                .tabItem { Label(copy.topicsTitle, systemImage: "text.book.closed") }
            profileTab
                .tabItem { Label(copy.profileTitle, systemImage: "person") }
        }
        .tint(AppColor.accent)
        .task {
            guard store.toast != nil else { return }
            try? await Task.sleep(for: .seconds(3.5))
            store.toast = nil
        }
    }

    private var profileTab: some View {
        #if DEBUG
        ProfileScreen(
            title: copy.profileTitle,
            resetTitle: copy.resetOnboarding,
            onResetOnboarding: store.reset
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

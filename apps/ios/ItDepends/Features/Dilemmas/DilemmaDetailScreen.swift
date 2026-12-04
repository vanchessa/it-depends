import SwiftUI

struct DilemmaDetailScreen: View {
    let slug: String
    @ObservedObject var content: ContentStore
    @Binding var path: NavigationPath
    @State private var dilemma: Dilemma?
    @State private var pendingChoice: String?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                toolbar
                if let dilemma {
                    DayDilemmaCard(
                        dilemma: dilemma,
                        showsDayMark: false,
                        selectedOption: pendingChoice
                    ) { option in
                        choose(option, in: dilemma)
                    }
                } else {
                    ProgressView()
                }
            }
            .padding(16)
        }
        .background(AppColor.surface)
        .navigationBarHidden(true)
        .task {
            dilemma = await content.dilemma(slug: slug)
            if dilemma?.votedOption != nil {
                path.append(ContentRoute.review(slug))
            }
        }
    }

    private var toolbar: some View {
        HStack {
            BackLinkButton(title: Chrome.textBack) { path.removeLast() }
            Spacer()
            if let dilemma {
                ShareLink(item: shareText(dilemma)) {
                    Image(systemName: "square.and.arrow.up")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(AppColor.title)
                        .frame(width: 40, height: 40)
                        .background(Circle().fill(Color(.secondarySystemFill)))
                }
                .accessibilityLabel(Chrome.share)
            }
        }
    }

    private func choose(_ option: DilemmaOption, in dilemma: Dilemma) {
        guard pendingChoice == nil else { return }
        pendingChoice = option.id
        Task {
            try? await Task.sleep(for: .milliseconds(300))
            if await content.vote(slug: dilemma.slug, optionId: option.id) != nil {
                path.append(ContentRoute.review(dilemma.slug))
            }
            pendingChoice = nil
        }
    }

    private func shareText(_ dilemma: Dilemma) -> String {
        "\(dilemma.title). \(dilemma.question)"
    }
}

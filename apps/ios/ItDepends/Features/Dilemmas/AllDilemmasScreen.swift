import SwiftUI

struct AllDilemmasScreen: View {
    @ObservedObject var content: ContentStore
    @Binding var path: NavigationPath

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                BackLinkButton(title: Chrome.textBack) { path.removeLast() }
                ScreenTitle(text: Chrome.more)
                ForEach(content.more) { item in
                    Button {
                        if item.votedShortLabel != nil {
                            path.append(ContentRoute.review(item.slug))
                        } else {
                            path.append(ContentRoute.dilemma(item.slug))
                        }
                    } label: {
                        VStack(alignment: .leading, spacing: 4) {
                            if let category = item.category {
                                Text(category)
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(AppColor.accent)
                            }
                            Text(item.title)
                                .font(.headline)
                                .foregroundStyle(AppColor.title)
                            if let voted = item.votedShortLabel {
                                Text(Chrome.youVoted(voted))
                                    .font(.caption)
                                    .foregroundStyle(AppColor.secondary)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.vertical, 8)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(16)
        }
        .background(AppColor.surface)
        .navigationBarHidden(true)
    }
}

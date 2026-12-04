import SwiftUI

struct StoryReaderScreen: View {
    let slug: String
    @ObservedObject var content: ContentStore
    @Binding var path: NavigationPath
    @State private var story: DocStory?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                BackLinkButton(title: Chrome.textBack) { path.removeLast() }
                if let story {
                    StoryBlock(story: story)
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 34)
        }
        .background(AppColor.surface)
        .navigationBarHidden(true)
        .task { story = await content.dilemma(slug: slug)?.review?.story }
    }
}

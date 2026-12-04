import SwiftUI

struct PracticeReaderScreen: View {
    let slug: String
    @ObservedObject var content: ContentStore
    @Binding var path: NavigationPath
    @State private var dilemma: Dilemma?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                BackLinkButton(title: Chrome.textBack) { path.removeLast() }
                if let dilemma, let review = dilemma.review {
                    Text(review.practiceTitle ?? Chrome.practiceName)
                        .font(.title.weight(.bold))
                        .foregroundStyle(AppColor.title)
                    if let pitch = review.practicePitch {
                        Text(pitch)
                            .font(.body)
                            .foregroundStyle(AppColor.title)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    if content.isSaved(dilemma.id) {
                        Text(Chrome.inPractice)
                            .font(.subheadline)
                            .foregroundStyle(AppColor.secondary)
                    } else {
                        PrimaryButton(title: Chrome.tryButton) {
                            content.savePractice(
                                id: dilemma.id,
                                title: review.practiceTitle ?? Chrome.practiceName,
                                pitch: review.practicePitch ?? ""
                            )
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 34)
        }
        .background(AppColor.surface)
        .navigationBarHidden(true)
        .task { dilemma = await content.dilemma(slug: slug) }
    }
}

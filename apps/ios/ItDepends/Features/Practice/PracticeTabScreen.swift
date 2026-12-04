import SwiftUI

struct PracticeTabScreen: View {
    let title: String
    @ObservedObject var content: ContentStore

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                ScreenTitle(text: title)
                if content.savedPractices.isEmpty {
                    StatusMessage(text: Chrome.noPractices)
                } else {
                    Text(Chrome.inProgress)
                        .font(.title3.weight(.bold))
                        .foregroundStyle(AppColor.title)
                    ForEach(content.savedPractices) { practice in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(practice.title)
                                .font(.headline)
                                .foregroundStyle(AppColor.title)
                            Text(practice.pitch)
                                .font(.subheadline)
                                .foregroundStyle(AppColor.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.vertical, 8)
                    }
                }
            }
            .padding(16)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(AppColor.surface)
    }
}

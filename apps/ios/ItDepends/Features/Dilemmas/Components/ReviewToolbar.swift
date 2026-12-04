import SwiftUI

struct ReviewToolbar: View {
    let shareURL: URL
    let shareTitle: String
    let onBack: () -> Void

    var body: some View {
        HStack {
            Button(action: onBack) {
                HStack(spacing: 2) {
                    Image(systemName: "chevron.left")
                    Text(Chrome.textBack)
                }
                .font(.body)
                .foregroundStyle(AppColor.accentText)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(Chrome.textBack)
            Spacer()
            ShareLink(item: shareURL, subject: Text(shareTitle)) {
                Image(systemName: "square.and.arrow.up")
                    .font(.body)
                    .foregroundStyle(AppColor.title)
                    .frame(width: 44, height: 44)
                    .background(Circle().fill(AppColor.fill))
            }
            .accessibilityLabel(Chrome.share)
        }
    }
}

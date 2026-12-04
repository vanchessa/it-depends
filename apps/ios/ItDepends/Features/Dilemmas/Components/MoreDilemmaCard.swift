import SwiftUI

struct MoreDilemmaCard: View {
    let title: String
    let category: String?
    var votedLabel: String?
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 8) {
                if let category {
                    Text(category)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(AppColor.accent)
                }
                Text(title)
                    .font(.headline)
                    .foregroundStyle(AppColor.title)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                if let votedLabel {
                    Text(Chrome.youVoted(votedLabel))
                        .font(.caption)
                        .foregroundStyle(AppColor.secondary)
                }
                Spacer(minLength: 0)
            }
            .padding(14)
            .frame(width: 168, alignment: .topLeading)
            .frame(minHeight: 132, alignment: .topLeading)
            .background(AppColor.cloud)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

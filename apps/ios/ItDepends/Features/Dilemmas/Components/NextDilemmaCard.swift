import SwiftUI

struct NextDilemmaCard: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(alignment: .center, spacing: 12) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(Chrome.next)
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(AppColor.secondary)
                    Text(title)
                        .font(.body.weight(.semibold))
                        .foregroundStyle(AppColor.title)
                        .multilineTextAlignment(.leading)
                        .lineLimit(2)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                Image(systemName: "arrow.right")
                    .font(.body.weight(.semibold))
                    .foregroundStyle(AppColor.onAccent)
                    .frame(width: 44, height: 44)
                    .background(Circle().fill(AppColor.reviewAccent))
            }
            .padding(.leading, 16)
            .padding(.trailing, 12)
            .padding(.vertical, 12)
            .background(AppColor.fill)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Chrome.nextA11y(title))
    }
}

import SwiftUI

struct DependsOptionRow: View {
    let title: String
    let text: String
    let selected: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            RoundedRectangle(cornerRadius: 1.5, style: .continuous)
                .fill(selected ? AppColor.reviewAccent : AppColor.accentMuted)
                .frame(width: 3)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(AppColor.title)
                Text(text)
                    .font(.subheadline)
                    .foregroundStyle(AppColor.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

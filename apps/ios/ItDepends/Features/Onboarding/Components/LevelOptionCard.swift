import SwiftUI

struct LevelOptionCard: View {
    let title: String
    let detail: String
    let isSelected: Bool
    let position: Int
    let total: Int
    let action: () -> Void
    @ScaledMetric(relativeTo: .body) private var titleSize: CGFloat = 17
    @ScaledMetric(relativeTo: .subheadline) private var detailSize: CGFloat = 15

    var body: some View {
        Button(action: action) {
            HStack(alignment: .center, spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: titleSize, weight: .semibold))
                        .foregroundStyle(AppColor.title)
                    Text(detail)
                        .font(.system(size: detailSize))
                        .foregroundStyle(AppColor.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                RadioMark(isSelected: isSelected)
            }
            .padding(16)
            .background(isSelected ? AppColor.selectionFill : AppColor.cloud)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(isSelected ? AppColor.accent : AppColor.cardBorder, lineWidth: isSelected ? 1.5 : 1)
            )
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(title), \(detail)")
        .accessibilityValue(
            isSelected
                ? String(format: String(localized: "selected, %lld of %lld"), Int64(position), Int64(total))
                : String(format: String(localized: "%lld of %lld"), Int64(position), Int64(total))
        )
        .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
    }
}

private struct RadioMark: View {
    let isSelected: Bool

    var body: some View {
        ZStack {
            Circle()
                .stroke(isSelected ? AppColor.accent : AppColor.secondary, lineWidth: 1.5)
                .frame(width: 22, height: 22)
            if isSelected {
                Circle()
                    .fill(AppColor.accent)
                    .frame(width: 12, height: 12)
            }
        }
    }
}

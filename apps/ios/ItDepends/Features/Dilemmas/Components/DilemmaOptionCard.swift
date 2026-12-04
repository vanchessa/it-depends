import SwiftUI

struct DilemmaOptionCard: View {
    let option: DilemmaOption
    var isSelected: Bool = false
    var isDimmed: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 4) {
                Text(option.label)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(AppColor.title)
                    .frame(maxWidth: .infinity, alignment: .leading)
                if !option.cost.isEmpty {
                    Text(option.cost)
                        .font(.subheadline)
                        .foregroundStyle(AppColor.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .padding(16)
            .background(AppColor.cloud)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(isSelected ? AppColor.accent : AppColor.cardBorder, lineWidth: isSelected ? 1.5 : 1)
            )
            .opacity(isDimmed ? 0.45 : 1)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(option.label). \(option.cost)")
    }
}

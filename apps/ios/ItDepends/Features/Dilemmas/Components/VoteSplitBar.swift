import SwiftUI

struct VoteSplitBar: View {
    let options: [DilemmaOption]
    let percents: VotePercents
    let selected: String?

    var body: some View {
        HStack(spacing: 4) {
            ForEach(options) { option in
                Text("\(option.shortLabel) \(percents.value(for: option.id))%")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(option.id == selected ? AppColor.onAccent : AppColor.title)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(option.id == selected ? AppColor.accent : AppColor.cloud)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .accessibilityElement(children: .combine)
    }
}

import SwiftUI

struct BehindOptionBlock: View {
    let option: BehindOption

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            RoundedRectangle(cornerRadius: 2, style: .continuous)
                .fill(option.yours ? AppColor.accent : Color.clear)
                .frame(width: 3)
            VStack(alignment: .leading, spacing: 6) {
                HStack(alignment: .firstTextBaseline, spacing: 8) {
                    Text(option.label)
                        .font(.headline)
                        .foregroundStyle(option.yours ? AppColor.accent : AppColor.title)
                    if option.yours {
                        Text(Chrome.yourPick)
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(AppColor.accent)
                    }
                }
                Text(option.behind)
                    .font(.body)
                    .foregroundStyle(AppColor.paragraph)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

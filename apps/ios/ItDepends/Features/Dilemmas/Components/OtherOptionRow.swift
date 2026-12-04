import SwiftUI

struct OtherOptionRow: View {
    let option: BehindOption
    @State private var isOpen = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Button {
                isOpen.toggle()
            } label: {
                HStack(spacing: 6) {
                    Text(option.label)
                        .font(.footnote)
                        .foregroundStyle(AppColor.secondary)
                        .multilineTextAlignment(.leading)
                    Spacer(minLength: 8)
                    Image(systemName: isOpen ? "chevron.down" : "chevron.right")
                        .font(.footnote)
                        .foregroundStyle(AppColor.secondary)
                }
            }
            .buttonStyle(.plain)
            if isOpen {
                Text(option.behind)
                    .font(.footnote)
                    .foregroundStyle(AppColor.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .accessibilityElement(children: .combine)
    }
}

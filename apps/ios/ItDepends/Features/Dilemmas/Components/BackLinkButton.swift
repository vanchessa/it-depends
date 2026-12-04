import SwiftUI

struct BackLinkButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Image(systemName: "chevron.left")
                    .font(.body.weight(.semibold))
                Text(title)
                    .font(.body)
            }
            .foregroundStyle(AppColor.accent)
        }
        .buttonStyle(.plain)
    }
}

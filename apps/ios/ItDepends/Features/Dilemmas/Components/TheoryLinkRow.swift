import SwiftUI

struct TheoryLinkRow: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Text(Chrome.theory(title))
                    .font(.body)
                    .foregroundStyle(AppColor.title)
                    .multilineTextAlignment(.leading)
                Spacer(minLength: 8)
                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(AppColor.secondary)
            }
            .padding(.vertical, 14)
        }
        .buttonStyle(.plain)
    }
}

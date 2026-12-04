import SwiftUI

struct DilemmaSectionHeader: View {
    let title: String
    var actionTitle: String?
    var action: (() -> Void)?

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title)
                .font(.title2.weight(.bold))
                .foregroundStyle(AppColor.title)
            Spacer()
            if let actionTitle, let action {
                Button(actionTitle, action: action)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(AppColor.accent)
                    .buttonStyle(.plain)
            }
        }
    }
}

import SwiftUI

struct SecondaryButton: View {
    let title: String
    let action: () -> Void
    @State private var presses = 0

    var body: some View {
        Button {
            presses += 1
            action()
        } label: {
            Text(title)
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(AppColor.title)
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(AppColor.cloud)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
        .buttonStyle(.plain)
        .sensoryFeedback(.impact(weight: .medium), trigger: presses)
    }
}

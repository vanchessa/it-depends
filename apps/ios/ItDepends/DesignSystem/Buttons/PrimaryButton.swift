import SwiftUI

struct PrimaryButton: View {
    let title: String
    var isEnabled: Bool = true
    let action: () -> Void
    @State private var presses = 0

    var body: some View {
        Button {
            presses += 1
            action()
        } label: {
            Text(title)
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(isEnabled ? AppColor.onAccent : AppColor.buttonDisabledText)
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(isEnabled ? AppColor.accent : AppColor.buttonDisabled)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled)
        .sensoryFeedback(.impact(weight: .medium), trigger: presses)
    }
}

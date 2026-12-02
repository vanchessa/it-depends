import SwiftUI

struct PrimaryButton: View {
    let title: String
    var isEnabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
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
    }
}

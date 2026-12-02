import SwiftUI

struct PrivacyPolicyView: View {
    let title: String
    let text: String
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                BodyText(text: text)
                    .padding(16)
            }
            .background(AppColor.surface)
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    ClosePrivacyButton(action: { dismiss() })
                }
            }
        }
    }
}

private struct ClosePrivacyButton: View {
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "xmark")
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(AppColor.title)
        }
    }
}

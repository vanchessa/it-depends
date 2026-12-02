import SwiftUI

struct LanguageSettingsRow: View {
    var onOpenSettings: () -> Void

    var body: some View {
        Button(action: onOpenSettings) {
            VStack(alignment: .leading, spacing: 6) {
                Text(String(localized: "Language · English ›"))
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(AppColor.title)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text(hint)
                    .font(.system(size: 15))
                    .foregroundStyle(AppColor.body)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .frame(minHeight: 44)
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(String(localized: "Language, English, button. Opens iOS Settings"))
        .accessibilityAddTraits(.isButton)
    }

    private var hint: String {
        if AppLanguage.deviceHasSingleLanguage {
            String(localized: "No Language option? Add Ukrainian in Settings → General → Language & Region")
        } else {
            String(localized: "Opens iOS Settings. The app will restart, I'll have time to make coffee.")
        }
    }
}

#Preview("Light") {
    LanguageSettingsRow(onOpenSettings: {})
        .padding(16)
        .background(AppColor.surface)
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    LanguageSettingsRow(onOpenSettings: {})
        .padding(16)
        .background(AppColor.surface)
        .preferredColorScheme(.dark)
}

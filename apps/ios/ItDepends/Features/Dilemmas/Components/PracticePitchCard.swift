import SwiftUI

struct PracticePitchCard: View {
    let title: String
    let pitch: String
    var isSaved: Bool
    let onTry: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(Chrome.tryCaption)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(AppColor.accent)
            Text(title)
                .font(.title3.weight(.bold))
                .foregroundStyle(AppColor.title)
            Text(pitch)
                .font(.body)
                .foregroundStyle(AppColor.paragraph)
                .fixedSize(horizontal: false, vertical: true)
            if isSaved {
                Text(Chrome.inPractice)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(AppColor.accent)
            } else {
                PrimaryButton(title: Chrome.tryButton, action: onTry)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppColor.cloud)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

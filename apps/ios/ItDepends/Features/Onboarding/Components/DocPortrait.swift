import SwiftUI

struct DocPortrait: View {
    var accessibilityName: String = String(localized: "Doc, the app's guide, waving")

    var body: some View {
        ZStack {
            Circle()
                .fill(AppColor.docCircle)
                .frame(width: 210, height: 210)
                .offset(y: -8)

            Image("Doc")
                .resizable()
                .scaledToFit()
                .frame(height: 248)
                .offset(y: 22)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 280)
        .background(AppColor.docCard)
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .accessibilityLabel(accessibilityName)
    }
}

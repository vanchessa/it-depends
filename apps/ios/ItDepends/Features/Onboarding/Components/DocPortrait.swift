import SwiftUI

struct DocPortrait: View {
    var accessibilityName: String = String(localized: "Doc, the app's guide, waving")

    var body: some View {
        Image("Doc")
            .resizable()
            .scaledToFit()
            .frame(height: 280)
            .frame(maxWidth: .infinity)
            .frame(height: 320, alignment: .bottom)
            .background(AppColor.docCard)
            .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
            .accessibilityLabel(accessibilityName)
    }
}

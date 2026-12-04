import SwiftUI

struct DocAvatarView: View {
    var diameter: CGFloat = 40

    var body: some View {
        Image("Doc")
            .resizable()
            .scaledToFit()
            .frame(width: diameter * 0.78, height: diameter * 0.86)
            .frame(width: diameter, height: diameter, alignment: .top)
            .background(Circle().fill(AppColor.surface))
            .clipShape(Circle())
            .accessibilityHidden(true)
    }
}

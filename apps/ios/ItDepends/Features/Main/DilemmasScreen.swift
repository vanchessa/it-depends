import SwiftUI

struct DilemmasScreen: View {
    let title: String
    let toast: String?

    var body: some View {
        VStack(spacing: 16) {
            if let toast {
                Text(toast)
                    .font(.system(size: 16))
                    .foregroundStyle(AppColor.title)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(16)
                    .background(AppColor.cloud)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
            ScreenTitle(text: title)
            Spacer()
        }
        .padding(16)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(AppColor.surface)
    }
}

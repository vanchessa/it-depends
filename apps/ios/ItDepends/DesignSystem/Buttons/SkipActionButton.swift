import SwiftUI

struct SkipActionButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 17))
                .foregroundStyle(AppColor.body)
                .frame(minHeight: 44)
        }
        .buttonStyle(.plain)
    }
}

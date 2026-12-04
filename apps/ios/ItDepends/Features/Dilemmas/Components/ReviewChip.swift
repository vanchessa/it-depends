import SwiftUI

struct ReviewChip: View {
    let title: String
    var emphasis: Bool = false

    var body: some View {
        Text(title)
            .font(.footnote.weight(.semibold))
            .foregroundStyle(emphasis ? AppColor.accentText : AppColor.secondary)
            .padding(.vertical, 4)
            .padding(.horizontal, 10)
            .background(Capsule().fill(emphasis ? AppColor.accentSoft : AppColor.fill))
    }
}

import SwiftUI

struct DayDilemmaCard: View {
    let dilemma: Dilemma
    var showsDayMark: Bool = true
    var selectedOption: String?
    let onChoose: (DilemmaOption) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            header
            situation
            options
        }
        .padding(16)
        .background(AppColor.surface)
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .stroke(AppColor.cardBorder, lineWidth: 1)
        )
    }

    private var header: some View {
        HStack(alignment: .top, spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                if showsDayMark {
                    Text(Chrome.day)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(AppColor.accent)
                }
                Text(dilemma.title)
                    .font(.title3.weight(.bold))
                    .foregroundStyle(AppColor.title)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 8)
            DocAvatarView(diameter: 56)
        }
    }

    private var situation: some View {
        VStack(alignment: .leading, spacing: 10) {
            ForEach(dilemma.situation, id: \.self) { paragraph in
                Text(paragraph)
                    .font(.body)
                    .foregroundStyle(AppColor.paragraph)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Text(dilemma.question)
                .font(.body.weight(.semibold))
                .foregroundStyle(AppColor.title)
        }
    }

    private var options: some View {
        VStack(spacing: 10) {
            ForEach(dilemma.options) { option in
                DilemmaOptionCard(
                    option: option,
                    isSelected: selectedOption == option.id || dilemma.votedOption == option.id,
                    isDimmed: dimmed(option)
                ) {
                    onChoose(option)
                }
            }
        }
    }

    private func dimmed(_ option: DilemmaOption) -> Bool {
        let chosen = selectedOption ?? dilemma.votedOption
        guard let chosen else { return false }
        return chosen != option.id
    }
}

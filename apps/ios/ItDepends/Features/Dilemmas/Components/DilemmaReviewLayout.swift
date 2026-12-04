import SwiftUI

struct ReviewLink: Identifiable {
    let id: String
    let title: String
    let subtitle: String
    let trailing: String?
    let action: () -> Void
}

struct DilemmaReviewLayout: View {
    let title: String
    let chosenLabel: String
    let samePercent: Int?
    let docText: String
    let depends: String
    let options: [BehindOption]
    let links: [ReviewLink]
    let nextTitle: String?
    let shareURL: URL
    let onBack: () -> Void
    let onNext: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ReviewToolbar(shareURL: shareURL, shareTitle: title, onBack: onBack)
            Text(title)
                .font(.title.weight(.bold))
                .foregroundStyle(AppColor.title)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 4)
            FlowRow(spacing: 8) {
                ReviewChip(title: Chrome.youChip(chosenLabel), emphasis: true)
                if let samePercent {
                    ReviewChip(title: Chrome.sameChip(samePercent))
                }
            }
            .padding(.top, 10)
            if !docText.isEmpty {
                ReviewDocNote(text: docText)
                    .padding(.top, 16)
            }
            if !depends.isEmpty || !options.isEmpty {
                Text(Chrome.depends)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(AppColor.title)
                    .padding(.top, 24)
                    .padding(.bottom, 8)
                if !depends.isEmpty {
                    Text(depends)
                        .font(.body)
                        .foregroundStyle(AppColor.title)
                        .lineSpacing(6)
                        .fixedSize(horizontal: false, vertical: true)
                }
                if !options.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(options) { option in
                            DependsOptionRow(title: option.label, text: option.behind, selected: option.yours)
                        }
                    }
                    .padding(.top, 12)
                }
            }
            if !links.isEmpty {
                VStack(spacing: 0) {
                    ForEach(links) { link in
                        ReviewLinkRow(
                            title: link.title,
                            subtitle: link.subtitle,
                            trailing: link.trailing,
                            action: link.action
                        )
                    }
                }
                .overlay(alignment: .top) {
                    Rectangle()
                        .fill(AppColor.separator)
                        .frame(height: 1)
                }
                .padding(.top, 24)
            }
            if let nextTitle {
                NextDilemmaCard(title: nextTitle, action: onNext)
                    .padding(.top, 24)
            }
        }
    }
}

private struct ReviewLayoutPreview: View {
    var title = "Це ж п’ятнадцять хвилин"
    var percent: Int? = 46
    var doc = "Ти в меншості, але не один. Нагадай мені на ретро, скільки тривали ці п’ятнадцять хвилин."
    var next: String? = "Два стейкхолдери, дві правди, один реліз"

    var body: some View {
        ScrollView {
            DilemmaReviewLayout(
                title: title,
                chosenLabel: "Беру в спринт",
                samePercent: percent,
                docText: doc,
                depends: "Чи є в спринті запас і домовленість, як приймати зміни посеред спринту.",
                options: [
                    BehindOption(id: "a", label: "Беру в спринт", behind: "Швидко, але «15 хвилин» часто стають днем.", yours: true),
                    BehindOption(id: "b", label: "Відкладаю", behind: "План цілий, але PO може піти в обхід тебе.", yours: false)
                ],
                links: [
                    ReviewLink(id: "story", title: "Історія Дока", subtitle: "Як це було в нього на проєкті", trailing: "1 хв", action: {}),
                    ReviewLink(id: "practice", title: "Практика: Правило обміну", subtitle: "Нове заходить, лише якщо щось виходить", trailing: nil, action: {}),
                    ReviewLink(id: "theory", title: "Теорія: маленька кнопочка", subtitle: "Як не дати спринту розповзтися", trailing: "4 хв", action: {})
                ],
                nextTitle: next,
                shareURL: URL(string: "https://pocketdilemmas.app/uk/d/fifteen-minutes")!,
                onBack: {},
                onNext: {}
            )
            .padding(.horizontal, 16)
            .padding(.bottom, 34)
        }
        .background(AppColor.surface)
    }
}

#Preview("Світла") {
    ReviewLayoutPreview()
}

#Preview("Темна") {
    ReviewLayoutPreview()
        .preferredColorScheme(.dark)
}

#Preview("Мало голосів") {
    ReviewLayoutPreview(percent: nil, next: nil)
}

#Preview("Довгий текст") {
    ReviewLayoutPreview(
        title: "Це ж п’ятнадцять хвилин, якщо ніхто не перебиває і оцінка не розповзається",
        doc: "Ти в меншості, але не один. Нагадай мені на ретро, скільки тривали ці п’ятнадцять хвилин. І хто саме сказав, що це дрібниця, коли вже було пізно міняти план."
    )
}

import Foundation

enum Chrome {
    static var day: String { text("Dilemma of the day", "Дилема дня") }
    static var more: String { text("More dilemmas", "Ще дилеми") }
    static func all(_ count: Int) -> String { text("All \(count)", "Усі \(count)") }
    static var howOthers: String { text("How others chose", "Як обрали інші") }
    static func sameAsYou(_ percent: Int) -> String {
        text("\(percent)% chose the same as you", "\(percent)% обрали так само, як ти")
    }
    static func amongFirst(_ count: Int, threshold: Int) -> String {
        text(
            "You're among the first \(count). I'll show percentages once there are \(threshold) of you. No fake numbers.",
            "Ти серед перших \(count). Відсотки покажу, коли вас буде \(threshold). Чесно, без накруток."
        )
    }
    static var percentagesLater: String {
        text("I'll show percentages after 10 votes.", "Відсотки покажу після 10 голосів.")
    }
    static func voteLine(_ left: String, _ leftPercent: Int, _ right: String, _ rightPercent: Int) -> String {
        text(
            "\(left) \(leftPercent)% · \(right) \(rightPercent)%",
            "\(left) \(leftPercent)% · \(right) \(rightPercent)%"
        )
    }
    static var depends: String { text("It depends on", "Від чого залежить") }
    static var yourPick: String { text("your pick", "твій вибір") }
    static var story: String { text("Doc's story", "Історія Дока") }
    static var tryCaption: String { text("Try it on your project", "Спробуй на своєму проєкті") }
    static var tryButton: String { text("Try it", "Спробувати") }
    static var inPractice: String { text("In Practice ✓", "В «Практиці» ✓") }
    static func theory(_ title: String) -> String { text("Theory: \(title)", "Теорія: \(title)") }
    static func youChip(_ label: String) -> String { text("You: \(label)", "Ти: \(label)") }
    static func sameChip(_ percent: Int) -> String { text("\(percent)% the same", "\(percent)% так само") }
    static var storyHow: String { text("How it went on his project", "Як це було в нього на проєкті") }
    static var storyMinute: String { text("1 min", "1 хв") }
    static var practiceName: String { text("Practice", "Практика") }
    static func practiceRow(_ title: String) -> String { text("Practice: \(title)", "Практика: \(title)") }
    static func nextA11y(_ title: String) -> String { text("Next dilemma: \(title)", "Наступна дилема: \(title)") }
    static var next: String { text("Next dilemma", "Наступна дилема") }
    static var breakdown: String { text("Breakdown", "Розбір") }
    static var search: String { text("Search", "Пошук") }
    static var searchPrompt: String { text("Search dilemmas and theory", "Пошук дилем і теорій") }
    static var categories: String { text("Categories", "Категорії") }
    static var touched: String { text("You've already touched", "Ти вже зачепив") }
    static var read: String { text("read", "прочитано") }
    static var inProgress: String { text("In progress", "В роботі") }
    static var noPractices: String {
        text("Nothing saved yet. Try one from a breakdown.", "Поки порожньо. Візьми практику з розбору дилеми.")
    }
    static var dayNotChosen: String {
        text("No choice on today's dilemma yet.", "Сьогодні ти ще не обирав дилему дня.")
    }
    static var dayChoiceReset: String {
        text("Today's choice is cleared. Pick again.", "Вибір дилеми дня скинуто. Можна обрати знову.")
    }
    static var dayResetFailed: String {
        text("Couldn't reset today's choice. Try again online.", "Не вдалося скинути вибір. Спробую, коли буде мережа.")
    }
    static var choiceMade: String {
        text("Choice made. You can't roll back on a project either.", "Вибір зроблено. На проєкті теж не відкотиш.")
    }
    static var allDone: String {
        text("All done. New dilemmas arrive weekly, new problems daily.", "Усе пройдено. Нові дилеми з'являються щотижня, а нові проблеми щодня.")
    }
    static var alreadySaved: String {
        text("Already in Practice. I won't forget, I hold grudges.", "Вже в «Практиці». Я не забуду, я злопам'ятний.")
    }
    static var offlineVote: String {
        text("I'll fetch the numbers once you're online. For now it's a minority of one.", "Відсотки підтягну, коли з'явиться мережа. Поки що ти в меншості з одного.")
    }
    static var loadFailed: String {
        text("I can't reach the dilemmas. Pull to try again.", "Не дістаю дилеми. Потягни вниз, спробую ще.")
    }
    static var nothingFound: String {
        text("Found nothing. Like requirements in a \"make it good\" ticket. Try another word.", "Нічого не знайшов. Як вимоги в тікеті «зробити добре». Спробуй інше слово.")
    }
    static var what: String { text("What it is", "Що це") }
    static var helps: String { text("When it helps", "Коли допомагає") }
    static var notWhen: String { text("When it doesn't", "Коли не варто") }
    static var mistakes: String { text("Common mistakes", "Типові помилки") }
    static var techniques: String { text("Techniques", "Прийоми") }
    static var guide: String { text("Guide", "Гайд") }
    static func minutes(_ count: Int) -> String { text("\(count) min", "\(count) хв") }
    static func youVoted(_ label: String) -> String { text("✓ you: \(label)", "✓ ти: \(label)") }

    static var docName: String { text("Doc", "Док") }
    static var textBack: String { text("Dilemmas", "Дилеми") }
    static var share: String { text("Share", "Поділитися") }

    private static func text(_ en: String, _ uk: String) -> String {
        AppLanguage.code == "uk" ? uk : en
    }
}

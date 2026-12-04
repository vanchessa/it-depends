import Foundation

struct LevelCopy {
    let title: String
    let detail: String
    let reaction: String
}

struct OnboardingCopy {
    let helloTitle: String
    let helloLead: String
    let helloRest: String
    let helloButton: String
    let skip: String
    let levelTitle: String
    let next: String
    let levels: [ExperienceLevel: LevelCopy]
    let consentDocLine: String
    let consentTitle: String
    let points: [(text: String, isNegative: Bool)]
    let consentNote: String
    let privacyLink: String
    let yes: String
    let no: String
    let toastYes: String
    let toastNo: String
    let docName: String
    let docAccessibility: String
    let dilemmasTitle: String
    let practiceTitle: String
    let topicsTitle: String
    let profileTitle: String
    let resetOnboarding: String
    let resetDayChoice: String
    let privacyTitle: String
    let privacyBody: String

    static var current: OnboardingCopy {
        OnboardingCopy(
            helloTitle: L("Hi, I'm Doc"),
            helloLead: L("I've seen it all: \"tiny little buttons\", vanishing stakeholders, and a Swagger demo instead of a button."),
            helloRest: L("Every day I'll give you one work dilemma. There's no right answer. Get used to it, nobody's seen one on a real project either."),
            helloButton: L("Fine, go on"),
            skip: L("Skip"),
            levelTitle: L("Your level? Be honest"),
            next: L("Next"),
            levels: [
                .junior: LevelCopy(
                    title: "Junior",
                    detail: L("I know what a backlog is. I still believe requirements can be final"),
                    reaction: L("Great. Mistakes are free here. On a project the client pays for them. Then you do.")
                ),
                .middle: LevelCopy(
                    title: "Middle",
                    detail: L("I write user stories with my eyes closed. Refinement opens them"),
                    reaction: L("The most dangerous level: plenty of confidence, not many scars yet.")
                ),
                .senior: LevelCopy(
                    title: "Senior",
                    detail: L("I hear \"it's just fifteen minutes\" and start counting the days"),
                    reaction: L("Oh, a colleague. So you already know all estimates lie.")
                ),
                .lead: LevelCopy(
                    title: "Lead",
                    detail: L("My dilemmas are about people now. And a bit about budget"),
                    reaction: L("My condolences. Now your dilemmas come with people. And a calendar with zero free slots.")
                )
            ],
            consentDocLine: L("One formal question. The lawyers insisted."),
            consentTitle: L("Help make the app better?"),
            points: [
                (L("We count which dilemmas get opened and read to the end"), false),
                (L("No name, email, or Apple and Google data"), true),
                (L("Dilemma votes power \"How others chose\" and are always stored"), false)
            ],
            consentNote: L("You can change this anytime in Profile."),
            privacyLink: L("Privacy Policy"),
            yes: L("Yes, count me in"),
            no: L("No, thanks"),
            toastYes: L("Thanks. I promise not to sell you to advertisers. There aren't any here."),
            toastNo: L("Fair. Respect. We'll only count anonymous views."),
            docName: L("Doc"),
            docAccessibility: L("Doc, the app's guide, waving"),
            dilemmasTitle: L("Dilemmas"),
            practiceTitle: L("Practice"),
            topicsTitle: L("Topics"),
            profileTitle: L("Profile"),
            resetOnboarding: L("Reset onboarding"),
            resetDayChoice: L("Reset today's dilemma choice"),
            privacyTitle: L("Privacy Policy"),
            privacyBody: L("We count which dilemmas get opened and read to the end. No name, email, or Apple and Google data. Dilemma votes power \"How others chose\" and are always stored. You can change analytics consent in Profile.")
        )
    }
}

private func L(_ key: String.LocalizationValue) -> String {
    String(localized: key)
}

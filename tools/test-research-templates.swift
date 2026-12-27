import Foundation
@main
struct ResearchTemplateSmoke {
    static func main() {
        let templates = ResearchTemplate.allCases
        precondition(templates.count == 5)
        precondition(Set(templates.map(\.titleKey)).count == templates.count)
        for template in templates {
            precondition(template.body.hasPrefix("# "))
            precondition(template.body.contains("## "))
            precondition(!template.body.isEmpty)
        }
        precondition(ResearchTemplate.researchPlan.body.contains("Hypothesis"))
        precondition(ResearchTemplate.literatureReview.body.contains("DOI"))
        precondition(ResearchTemplate.experimentLog.body.contains("Baseline"))
        precondition(ResearchTemplate.meetingNotes.body.contains("Action items"))
        precondition(ResearchTemplate.dailyNotes.body.contains("Today"))
        print("PASS: five unique, editable Markdown templates")
    }
}

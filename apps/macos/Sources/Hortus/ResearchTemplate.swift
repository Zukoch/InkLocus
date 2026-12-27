import Foundation

/// Shared local templates; ordinary Markdown with no external service.
enum ResearchTemplate: CaseIterable, Hashable, Sendable {
    case researchPlan, literatureReview, experimentLog, meetingNotes, dailyNotes

    var titleKey: String {
        switch self {
        case .researchPlan: "Research Plan"
        case .literatureReview: "Literature Review"
        case .experimentLog: "Experiment Log"
        case .meetingNotes: "Meeting Notes"
        case .dailyNotes: "Daily Notes"
        }
    }

    var icon: String {
        switch self {
        case .researchPlan: "list.bullet.clipboard"
        case .literatureReview: "books.vertical"
        case .experimentLog: "flask"
        case .meetingNotes: "person.2"
        case .dailyNotes: "calendar"
        }
    }

    var body: String {
        switch self {
        case .researchPlan:
            """
            # Research Plan · 研究计划

            ## Research question
            What problem are you trying to solve?

            ## Hypothesis
            What would be a useful, falsifiable prediction?

            ## Method and baseline
            Describe assumptions, datasets, and comparison methods.

            ## Success criteria

            | Metric | Baseline | Target | Result |
            | --- | --- | --- | --- |
            | | | | |

            ## Next steps

            - [ ] Define a reproducible experiment.
            - [ ] Review the evidence and limitations.

            """
        case .literatureReview:
            """
            # Literature Review · 文献阅读

            ## Paper

            - **Title:**
            - **Authors / year:**
            - **DOI or source URL:**

            ## Core argument

            ## Method and evidence

            ## Limitations

            ## Relevance to my research

            ## Questions and follow-up

            """
        case .experimentLog:
            """
            # Experiment Log · 实验记录

            ## Date / Run ID

            ## Objective and hypothesis

            ## Reproduction

            - Dataset / split:
            - Model / method:
            - Parameters:
            - Code commit:
            - Environment:

            ## Results

            | Metric | Baseline | Experiment |
            | --- | --- | --- |
            | | | |

            ## Failure cases and interpretation

            ## Next experiment

            """
        case .meetingNotes:
            """
            # Meeting Notes · 会议记录

            ## Objective

            - Date:
            - Participants:
            - Agenda:

            ## Key decisions

            ## Action items

            | Owner | Task | Due |
            | --- | --- | --- |
            | | | |

            ## Open questions and follow-up

            """
        case .dailyNotes:
            """
            # Daily Notes · 日记

            ## Today · 今日

            - [ ] Most important task
            - [ ] One small step
            - [ ] Review progress

            ## Ideas and observations

            ## What worked

            ## Tomorrow · 明日

            """
        }
    }
}

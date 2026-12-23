# Task 06 - Written Async Stand-up

**Airline Web Check-in | Day 5 (Simulation)**

The development team has six members working across India and the UK. Each member shares their daily update in a common communication channel before 10:00 AM in their respective local time. In this example, the UK follows GMT, which is 5 hours and 30 minutes behind IST.

The team keeps a common time window at 3:30 PM IST / 10:00 AM GMT to respond to updates and discuss any important blockers.

| Team Member | Local Post Time | Yesterday | Today | Impediment |
|---|---|---|---|---|
| Dev 1 (India) | 9:00 AM IST | Completed the booking search functionality. | Test invalid booking references for US01. | None |
| Dev 2 (India) | 9:10 AM IST | Implemented passenger information validation. | Complete testing for missing mandatory fields in US02. | None |
| Dev 3 (India) | 9:20 AM IST | Developed the free-seat selection feature. | Test the scenario where a selected seat is already occupied, US03. | None |
| Dev 4 (UK) | 9:00 AM GMT | Attempted payment sandbox testing, but the service stopped responding. | Test successful and failed mock payment responses for US04. | Payment sandbox is unavailable, IMP-01. |
| Dev 5 (UK) | 9:15 AM GMT | Began working on boarding pass generation. | Test boarding pass download after completing free-seat check-in for US05. | None |
| Dev 6 (UK) | 9:25 AM GMT | Prepared the required payment testing scenarios. | Assist with boarding pass and seat reservation testing while waiting for sandbox access. | Unable to complete actual payment testing, IMP-01. |

## Follow-up

The Scrum Master responds to IMP-01 in the shared channel and provides an update about the escalation. Dev 4 and Dev 6 continue testing with mock payment responses until the payment provider restores the sandbox service.

The team reviews messages and replies during the common time window. A short online meeting is arranged only when the blocker requires further discussion or a quick decision.

## Comparison: Async vs Live Stand-up

| Written Async Stand-up | Live Stand-up |
|---|---|
| Team members can share updates at a suitable time in their own time zone. | All team members join the same scheduled 15-minute meeting. |
| Updates are saved in the channel and can be checked later. | Questions and blockers can be discussed and clarified immediately. |
| Responses may be delayed because members work in different time zones. | Finding a common meeting time can be challenging for distributed teams. |

For this distributed team, written stand-ups reduce scheduling difficulties and make it easier to track blockers like the payment sandbox issue. However, a short live discussion is helpful when an issue requires an immediate decision.

The purpose of these updates is to help team members coordinate their work and plan the day, rather than making them report their progress to a manager.
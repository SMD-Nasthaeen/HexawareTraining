# Task 05 - Sprint Review

**Airline Web Check-in | Day 8 (Sample Review)**

**Sprint Goal:** Enable passengers to access their booking, check their details, select an available free seat and download their boarding pass online.

**Participants:** Product Owner, Scrum Master, six developers, airline operations team and one customer service representative.

## Agenda (35 Minutes)

| Time | Topic | Lead |
|---|---|---|
| 5 min | Review the sprint goal and discuss the overall progress | Product Owner |
| 15 min | Show the completed online check-in process | Developers |
| 5 min | Discuss the seat-upgrade issue and pending testing | Dev 4 / Scrum Master |
| 10 min | Gather stakeholder feedback and discuss backlog updates | Everyone |

## Demonstration Script

Use a sample eligible booking (ABC123, Rao) in the test environment for the demonstration.

| Story | Demo Action | Expected Result / Acceptance Criteria | Sample Outcome |
|---|---|---|---|
| US01 - Retrieve Booking | Enter a valid booking reference and last name. Then try using an incorrect reference. | The correct booking details should appear. Invalid details should display an error without exposing other passengers' bookings. | Done |
| US02 - Verify Passenger Details | Check the required passenger information and try continuing with a mandatory field left empty. | Valid details should be accepted, while missing required information should prevent the user from proceeding. | Done |
| US03 - Select Available Seats | Select an available seat (14A), then attempt to select an already occupied seat. | The free seat should be reserved. An occupied seat should be rejected, with other available options displayed. | Done |
| US05 - Generate Boarding Pass | Complete check-in after choosing a free seat and download the boarding pass. | The boarding pass should contain passenger details, flight information and the selected seat. It should not be generated if check-in is incomplete. | Done |
| US04 - Purchase Seat Upgrade | Demonstrate mock payment success and failure scenarios and explain the current blocker. | A successful sandbox payment should confirm the upgrade only once. A failed payment should not result in a seat upgrade. | Not Done - Actual sandbox testing is pending. |

## Sprint Outcome and Stakeholder Feedback

In this sample sprint review, 16 out of the planned 24 story points have met the Definition of Done. The remaining 8 points are associated with US04, which is still blocked by the payment sandbox issue.

The main check-in functionality is completed, allowing passengers to select free seats and receive their boarding passes. However, the seat-upgrade feature is not included in the completed increment.

During the review, ask stakeholders whether the unavailable-seat error messages are easy to understand and whether the boarding pass provides all the necessary details. Record their feedback during the actual review session.

The Product Owner will consider the feedback and update the backlog priorities, including US04, for the next sprint.
# Task 03 - Impediment Log

**Airline Web Check-in | Sprint Simulation**

| Field | Details |
|---|---|
| ID | IMP-01 |
| Reported | Day 4 |
| Story Affected | US04 - Purchase a seat upgrade (8 points) |
| Problem | The payment gateway sandbox became unresponsive while the team was performing integration testing. |
| Impact | The team is unable to test successful payments, failed payments or seat upgrade confirmation. As a result, US04 cannot satisfy its Definition of Done. |
| Owner | Scrum Master (coordination); Dev 4 (technical investigation) |
| Escalation Path | Scrum Master → Airline Payment Integration Lead → Payment Provider Support |
| Expected Resolution | End of Day 6 (target of two working days from the reported date) |
| Status | Open on Day 5. In the sample review, sandbox access remains unavailable on Day 8. |

## How the Scrum Master Handles the Impediment

1. Ask Dev 4 to check the sandbox connection using a test request and document the error. Credentials should not be shared during this process.
2. Report the issue to the airline payment integration lead on Day 4 and request a support ticket along with an estimated recovery time from the provider.
3. Allow developers to use mock payment responses to continue testing the interface and error-handling scenarios. These mocks should not be treated as a replacement for actual integration testing.
4. Discuss with the Product Owner and Developers to prioritise other available work, such as normal check-in, free seat selection and boarding pass generation.
5. Follow up on the support ticket every day. If access is not restored by Day 6, escalate the issue again and update the Product Owner about the delay.
6. Once the sandbox becomes available, Dev 4 and Dev 6 should repeat the real payment tests for both successful and failed transactions. They must also confirm that a seat upgrade is assigned only after successful payment. Close the impediment after these checks are completed.

The Scrum Master is responsible for coordinating the removal of the blocker, while restoring the payment provider's service is the provider's responsibility. If US04 cannot be completed within the sprint, it should be moved back to the Product Backlog for the Product Owner to prioritise in a future sprint.
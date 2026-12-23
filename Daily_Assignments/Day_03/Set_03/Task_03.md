# Task 03 - INVEST Review

The initial user stories were reviewed using the six INVEST principles: Independent (I), Negotiable (N), Valuable (V), Estimable (E), Small (S) and Testable (T).

| Story | I | N | V | E | S | T | Review |
|---|---|---|---|---|---|---|---|
| US01 | Yes | Yes | Yes | Yes | Yes | Yes | The story has a clear purpose and requirement. |
| US02 | No | Yes | Yes | Yes | Yes | Yes | The original story depended on the booking process. |
| US03 | Yes | Yes | Yes | Yes | Yes | No | The original story did not clearly explain when booking is successful. |
| US04 | Yes | Yes | Yes | Yes | Yes | Yes | The expected result is clearly defined. |
| US05 | Yes | Yes | Yes | Yes | Yes | Yes | The story has a clear scope and outcome. |
| US06 | Yes | Yes | Yes | Yes | Yes | No | The original story did not explain the result of cancellation. |
| US07 | No | Yes | Yes | Yes | Yes | Yes | The original story combined rescheduling and cancellation unnecessarily. |
| US08 | Yes | Yes | Yes | Yes | Yes | Yes | The requirement is clear and can be tested. |
| US09 | Yes | Yes | Yes | Yes | Yes | Yes | The expected notification is clearly explained. |
| US10 | Yes | Yes | Yes | Yes | Yes | Yes | The story has a clear and manageable scope. |
| US11 | Yes | Yes | Yes | Yes | Yes | Yes | The availability management requirement is clear. |
| US12 | Yes | Yes | Yes | Yes | Yes | Yes | The purpose and expected result are clear. |

## Rewritten User Stories

| Story | Original Issue | Reason for Change | Updated Story |
|---|---|---|---|
| US02 | As a patient, I want to see slots only while booking, so that I can choose a time. | It was dependent on the booking activity and could not be tested separately. | As a patient, I want to view a doctor's available dates and timings, so that I can select a convenient slot. |
| US03 | As a patient, I want booking to work properly, so that I can visit the hospital. | The phrase "work properly" was not specific enough to test. | As a patient, I want to reserve one available slot with a selected doctor, so that I can plan my hospital visit. |
| US06 | As a patient, I want to cancel easily, so that I do not have to go. | The word "easily" was unclear and did not explain the cancellation result. | As a patient, I want to cancel an upcoming appointment through my account, so that the slot becomes available for another patient. |
| US07 | As a patient, I want to reschedule and cancel before viewing changes, so that I know my appointment status. | It combined two different actions that could be handled separately. | As a patient, I want to view the latest date, time and status of my appointment, so that I can confirm whether my changes were successful. |

## Review Summary

After making these changes, the user stories have clearer requirements and expected outcomes. Existing doctor details, appointment slots and booking records can be used as test data. This allows each story to be checked separately, even when they use common booking information.

Acceptance criteria will be used to define the expected behaviour and confirm whether each story is completed successfully.
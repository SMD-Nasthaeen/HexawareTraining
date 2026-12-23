# Task 04 - Claim Registration Acceptance Criteria

## US01 - Select an Insurance Policy

**Scenario: Policy is eligible**

- Given I am logged in and have an insurance policy that covers the incident
- When I choose the policy and click Continue
- Then the selected policy is linked to my draft claim.

**Scenario: No eligible policy found**

- Given none of my policies cover the incident
- When I try to continue with claim registration
- Then the portal displays a message that no eligible policy is available and prevents me from proceeding.

## US02 - Enter Incident Details

**Scenario: Enter valid details**

- Given I have selected an eligible insurance policy
- When I enter the incident date, type and description correctly and save
- Then the entered information is saved in my draft claim.

**Scenario: Invalid details entered**

- Given I have selected an eligible policy
- When I enter a future date or leave the incident description blank
- Then the portal displays an error message near the incorrect field and does not save the invalid information.

## US03 - Review and Submit a Claim

**Scenario: Claim submitted successfully**

- Given my draft contains an eligible policy and all required incident details
- When I review the information and click Submit
- Then the portal creates one claim and updates its status to Submitted.

**Scenario: Prevent duplicate submission**

- Given I have already submitted my claim
- When I click the Submit button again
- Then the portal keeps the existing claim and does not create another one.

## US04 - Receive a Claim Reference Number

**Scenario: Reference number displayed**

- Given my claim has been submitted successfully
- When I open the confirmation screen
- Then the portal displays the unique reference number assigned to my claim.

**Scenario: Claim submission unsuccessful**

- Given my claim submission has failed
- When I check the submission result
- Then the portal does not display a new reference number and shows a message that the claim was not submitted.
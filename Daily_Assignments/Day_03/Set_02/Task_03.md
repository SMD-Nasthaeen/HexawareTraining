# Task 03 - INVEST Review

I - Independent, N - Negotiable, V - Valuable, E - Estimable, S - Small, T - Testable.

## Initial Review and Story Splitting

| Initial Story | Issue Identified | Split into Smaller Stories |
|---|---|---|
| As a policyholder, I want to upload, check and update claim documents, so that I can submit the required proof. | This story includes multiple activities like uploading, checking and replacing files. It may be difficult to estimate and complete in one sprint (E, S). | US05: Upload documents; US06: View uploaded documents; US07: Replace rejected documents. |
| As a policyholder, I want to get claim decisions, settlement details and payment updates, so that I can understand the result of my claim. | Different activities are combined into one story, making implementation and testing difficult (E, S, T). | US11: Receive decision notification; US12: View settlement amount; US13: Receive payment confirmation. |

The stories are split based on features that users can actually access and use. Each story can have its own screens, business logic and testing. The split is not based on technical layers such as frontend, backend or database.

## INVEST Review of Final User Stories

Y = Meets the criterion, D = Has a dependency that needs to be considered.

| Story | I | N | V | E | S | T | Review Note |
|---|---|---|---|---|---|---|---|
| US01 | Y | Y | Y | Y | Y | Y | Select a policy and verify its eligibility. |
| US02 | D | Y | Y | Y | Y | Y | Depends on US01. Enter incident details and save the information. |
| US03 | D | Y | Y | Y | Y | Y | Depends on US01 and US02. Review details, validate and submit the claim. |
| US04 | D | Y | Y | Y | Y | Y | Depends on US03. Generate and display the claim reference number. |
| US05 | D | Y | Y | Y | Y | Y | Depends on US03. Check file type, size and handle upload errors. |
| US06 | D | Y | Y | Y | Y | Y | Depends on US05. Display uploaded documents and their status. |
| US07 | D | Y | Y | Y | Y | Y | Depends on US05. Allow rejected documents to be replaced. |
| US08 | D | Y | Y | Y | Y | Y | Depends on US03. Show the list of claims submitted by the customer. |
| US09 | D | Y | Y | Y | Y | Y | Depends on US08. Display the latest claim status. |
| US10 | D | Y | Y | Y | Y | Y | Depends on US08. Show requests for additional information. |
| US11 | D | Y | Y | Y | Y | Y | Depends on US03. Send a notification when a claim decision is made. |
| US12 | D | Y | Y | Y | Y | Y | Depends on US03. Display the approved settlement amount. |
| US13 | D | Y | Y | Y | Y | Y | Depends on US03. Confirm payment updates and avoid duplicate notifications. |

Dependencies between stories should be considered during sprint planning. Even if a story depends on another, it can still be estimated and tested separately.

US05 may need more effort because it involves document validation and storage. For the first version, allow one file per upload and support PDF, JPG and PNG formats, with a proposed maximum size of 10 MB. The Product Owner should confirm the file size limit before development.
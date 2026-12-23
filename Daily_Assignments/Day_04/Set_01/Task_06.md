# Task 06 - Sprint Retrospective and Definition of Done - Build Pipeline

## 1. Sprint Retrospective

A sprint retrospective is a meeting where the team reviews the completed work, discusses what went well, identifies areas for improvement and decides actions for the next sprint.

### What Went Well
- Team members completed their assigned tasks and supported each other.
- Developers helped with testing and reviewing the code.
- The Scrum Master followed up on the payment sandbox access issue.
- The team continued working on other tasks while waiting for sandbox access.

### What Needs Improvement
- Payment sandbox access should be arranged before integration testing starts.
- Dependencies between tasks should be identified during sprint planning.
- Blockers should be communicated to the team as early as possible.

### Action Items

| Action Item | Owner |
|---|---|
| Check and confirm payment sandbox access before the next sprint begins. | Scrum Master |
| Identify external dependencies during sprint planning and track their status regularly. | Development Team |

## 2. Definition of Done - Build Pipeline

The Definition of Done (DoD) is a checklist followed by the team before marking a user story as completed. For the Digital Wallet application, each feature should work correctly, pass the required tests, be reviewed and be included in the shared codebase.

| Pipeline Stage | Definition of Done Check |
|---|---|
| Build | The application compiles successfully, all required dependencies are installed and there are no build errors. |
| Test | Unit and integration tests pass. Wallet balance, payment failures, insufficient balance and duplicate refunds are tested where applicable. Acceptance criteria are also verified in the test environment. |
| Review | Another developer reviews the code, including input validation, access control and money-handling logic. Review comments and critical defects are resolved. |
| Merge | Approved changes are merged into the shared branch and the pipeline runs successfully again. The updated feature is available in the test environment, and relevant test results or documentation are added to the ticket. |

### Conclusion

A user story is marked as Done only after all applicable checks are completed successfully. If any test fails or code review comments are still pending, the story remains in progress.

By combining Scrum practices with DevOps, the team can deliver a working and tested increment at the end of each sprint instead of postponing testing until the final stage.
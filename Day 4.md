# Fintech Sprint Planning and Execution

## 1. Business Scenario

A fintech development team consists of five developers working in a 10-day sprint. The team uses Scrum to develop and deliver financial application features. The previous three sprint velocities were 21, 24, and 23 story points.

On Day 4, the business requests a new refund-to-wallet feature. The team must evaluate the request, reprioritise the backlog, and maintain the sprint goal without exceeding its planned capacity.

## 2. Average Velocity Calculation

Previous sprint velocities:

- Sprint 1 = 21 story points
- Sprint 2 = 24 story points
- Sprint 3 = 23 story points

Average velocity:

Average Velocity = (21 + 24 + 23) / 3

Average Velocity = 68 / 3

Average Velocity = 22.67 story points

Therefore, the team can plan approximately 23 story points for the next sprint.

## 3. Sprint Goal

**Sprint Duration:** 10 working days

**Team Size:** 5 developers

**Sprint Goal:**

"To deliver secure user authentication, account balance viewing, fund transfers, and transaction history functionality so that customers can perform essential financial transactions reliably."

**Measurable success criteria:**

1. Users can log in securely with valid credentials.
2. Users can view their current account balance.
3. Users can complete a valid fund transfer.
4. Users can view their recent transaction history.
5. All selected stories satisfy their acceptance criteria.
6. All completed stories pass the required tests and Definition of Done checks.

## 4. Selected Sprint Backlog

The following stories are selected based on the average velocity of approximately 23 story points.

### Story 1 – User Login

As a customer, I want to log in securely so that I can access my financial account.

- Story Points: 5
- Priority: Must Have

### Story 2 – View Account Balance

As a customer, I want to view my account balance so that I can know the available funds in my account.

- Story Points: 5
- Priority: Must Have

### Story 3 – Transfer Funds

As a customer, I want to transfer money to another account so that I can complete financial transactions.

- Story Points: 8
- Priority: Must Have

### Story 4 – View Transaction History

As a customer, I want to view my recent transaction history so that I can monitor my financial activities.

- Story Points: 5
- Priority: Should Have

**Total Sprint Backlog:**

5 + 5 + 8 + 5 = 23 story points.

The selected backlog matches the team's estimated sprint capacity.

## 5. Task Breakdown and Hour Estimates

The following three user stories are broken into smaller development tasks.

### Story 1 – User Login (5 Story Points)

Task 1: Design the login page – 4 hours

Task 2: Implement user authentication API – 6 hours

Task 3: Add input validation and error handling – 3 hours

Task 4: Perform login functionality testing – 3 hours

**Total Estimated Hours: 16 hours**

### Story 2 – View Account Balance (5 Story Points)

Task 1: Design the account balance interface – 3 hours

Task 2: Develop the account balance API – 5 hours

Task 3: Connect the frontend with the backend – 4 hours

Task 4: Test balance retrieval and display – 4 hours

**Total Estimated Hours: 16 hours**

### Story 3 – Transfer Funds (8 Story Points)

Task 1: Design the fund transfer form – 4 hours

Task 2: Develop the fund transfer API – 8 hours

Task 3: Implement balance validation and transaction processing – 6 hours

Task 4: Add transaction confirmation messages – 3 hours

Task 5: Perform transfer functionality and failure testing – 5 hours

**Total Estimated Hours: 26 hours**

### Sprint Task Summary

Total estimated hours for the three selected stories:

16 + 16 + 26 = 58 hours.

These are task estimates, not additional story points. The fourth story, View Transaction History, remains in the sprint backlog and must also be planned and tracked.

## 6. Daily Stand-up Updates – Day 3

### Developer 1 – Login Module

**Yesterday:**
- Completed the login page design.
- Implemented the username and password input fields.

**Today:**
- Work on the authentication API.
- Integrate the login page with the backend.

**Impediment:**
- Waiting for the final authentication API configuration.

### Developer 2 – Account Balance Module

**Yesterday:**
- Designed the account balance interface.
- Created the balance display component.

**Today:**
- Develop the account balance API.
- Connect the frontend to the backend.

**Impediment:**
- Requires access to the latest account balance test data.

### Developer 3 – Fund Transfer Module

**Yesterday:**
- Designed the fund transfer form.
- Completed the initial API structure.

**Today:**
- Implement balance validation.
- Develop transaction processing functionality.

**Impediment:**
- Needs clarification on the transaction failure and insufficient balance handling rules.

## 7. Impediment Log

### Impediment 1

**Issue:** Authentication API configuration is not available.

**Affected Story:** User Login

**Owner:** Developer 1

**Action:** Coordinate with the backend/API team and obtain the required configuration.

**Status:** Open

### Impediment 2

**Issue:** Latest account balance test data is unavailable.

**Affected Story:** View Account Balance

**Owner:** Developer 2

**Action:** Request test data from the database or test environment owner.

**Status:** Open

### Impediment 3

**Issue:** Transaction failure rules need clarification.

**Affected Story:** Transfer Funds

**Owner:** Developer 3

**Action:** Discuss insufficient balance, invalid account, and failed transaction cases with the Product Owner.

**Status:** Open

The Scrum Master follows up on impediments and helps the developers resolve blockers.

## 8. Backlog Reprioritisation on Day 4

On Day 4, the business requests a new feature called Refund to Wallet.

### New User Story – Refund to Wallet

As a customer, I want refunded money to be credited to my digital wallet so that I can use the refunded amount for future purchases.

- Priority: Must Have
- Estimated Story Points: 5
- Status: Newly Requested

### Changes to the Sprint Backlog

**Added:**

- Refund to Wallet – 5 story points.

**Removed from the current sprint:**

- View Transaction History – 5 story points.

The transaction history story is moved back to the Product Backlog for a future sprint.

### Updated Sprint Backlog

- User Login – 5 points
- View Account Balance – 5 points
- Transfer Funds – 8 points
- Refund to Wallet – 5 points

Total = 23 story points.

The sprint capacity remains unchanged because one 5-point story is exchanged for another 5-point story.

### Who decides?

The Product Owner is responsible for ordering and prioritising the Product Backlog and discussing the business value of the new feature.

The Developers assess the technical effort, feasibility, and impact on the Sprint Goal.

The Scrum Master facilitates the discussion and helps the team follow Scrum practices.

The Sprint Backlog is updated by the Developers as their plan changes. The Product Owner and Developers collaborate on scope changes during the sprint. The Sprint Goal should not be compromised. If the new request cannot be accommodated without endangering the goal, it should be considered for a future sprint.

## 9. Sprint Burndown Chart

A sprint burndown chart shows the amount of work remaining during a sprint.

Initial sprint backlog = 23 story points.

Sprint duration = 10 days.

### Sample Daily Remaining Points

- Day 1 – 23 points remaining
- Day 2 – 21 points remaining
- Day 3 – 21 points remaining
- Day 4 – 21 points remaining
- Day 5 – 18 points remaining
- Day 6 – 15 points remaining
- Day 7 – 12 points remaining
- Day 8 – 8 points remaining
- Day 9 – 4 points remaining
- Day 10 – 0 points remaining

The refund-to-wallet story was added and the transaction history story was removed on Day 4. Since both are estimated at 5 points, the total sprint scope remains 23 points.

### Burndown Interpretation

1. During Days 1–3, progress was slow because the team was setting up the modules and resolving initial impediments.
2. During Day 4, the new business request caused a backlog change, but the total story point scope remained the same.
3. From Days 5–8, the remaining work decreased steadily as the developers completed the stories.
4. On Day 9, only 4 story points remained.
5. By Day 10, all 23 story points were completed.

**Conclusion:** The team completed the planned sprint scope within the 10-day sprint. The initial delay was recovered through improved coordination and impediment resolution.

## 10. Sprint Retrospective

A sprint retrospective is conducted after the sprint to identify improvements in the team's working process.

### What Went Well?

1. The team completed the planned sprint backlog.
2. Developers collaborated effectively.
3. Daily stand-up meetings helped identify blockers.
4. The team adapted to the new refund-to-wallet requirement.
5. Testing helped identify issues before completion.

### What Needs Improvement?

1. API configurations should be made available earlier.
2. Test data should be prepared before sprint execution.
3. Business requirements should be clarified before development.
4. Task progress should be updated regularly on the sprint board.

### Two Retrospective Action Items

**Action Item 1 – Improve API Readiness**

- Action: Confirm API configuration and integration requirements before the sprint begins.
- Owner: Developer 1 and Scrum Master
- Target: Before the next sprint starts.

**Action Item 2 – Improve Test Data Preparation**

- Action: Prepare and validate test data before development and testing begin.
- Owner: Developer 2
- Target: Before the next sprint starts.

## 11. Definition of Done Mapped to the Build Pipeline

The Definition of Done ensures that every completed story meets the required quality standards.

### Stage 1 – Build

- Developers complete the required implementation.
- The source code is compiled or bundled successfully.
- Dependencies are resolved.
- Build errors are checked and corrected.

### Stage 2 – Test

- Unit tests are executed.
- Integration tests are performed.
- Authentication and financial transaction validations are checked.
- Critical defects are fixed.
- All required automated tests must pass.

### Stage 3 – Review

- Code is reviewed by another developer.
- Coding standards are verified.
- Security and data validation are checked.
- Review comments are resolved.
- Approval is obtained before merging.

### Stage 4 – Merge

- Approved code is merged into the shared integration branch.
- Merge conflicts are resolved.
- The build and relevant tests are run again.
- The feature is verified in the integrated application.
- The story is marked Done only after all Definition of Done requirements are satisfied.

### Pipeline Flow

Build → Test → Review → Merge → Completed

The pipeline prevents incomplete or untested code from being treated as finished work. For financial applications, security, transaction accuracy, and data integrity must be included in the required checks.

# Task 03 - INVEST Validation

## INVEST Principles

The INVEST method is used to evaluate whether a user story is suitable for development. It consists of six characteristics:

- **I – Independent:** A story should be developed with minimal dependency on other stories.
- **N – Negotiable:** The requirements should allow discussion and refinement.
- **V – Valuable:** The story must provide a useful outcome to the customer.
- **E – Estimable:** The development effort should be reasonably predictable.
- **S – Small:** The story should be manageable within a sprint.
- **T – Testable:** The expected result should be clear enough to verify.

## 1. Initial INVEST Assessment

The following assessment evaluates all 12 user stories. US04 and US08 are reviewed using their initial draft versions, while the remaining stories retain their existing descriptions.

| User Story | I | N | V | E | S | T | Evaluation Remarks |
|---|---|---|---|---|---|---|---|
| US01 | Yes | Yes | Yes | Yes | Yes | Yes | Covers displaying grocery items and their availability. |
| US02 | Yes | Yes | Yes | Yes | Yes | Yes | Supports searching products through keywords and displaying matching results. |
| US03 | Yes | Yes | Yes | Yes | Yes | Yes | Allows customers to filter products using available categories. |
| US04 | Yes | Yes | Yes | No | No | No | The phrase 'all product details' does not specify exactly what information must be displayed. |
| US05 | Yes | Yes | Yes | Yes | Yes | Yes | Includes adding products to the cart while checking stock and saving cart details. |
| US06 | Yes | Yes | Yes | Yes | Yes | Yes | Enables quantity modification and automatic total calculation. |
| US07 | Yes | Yes | Yes | Yes | Yes | Yes | Covers entering an address and checking whether delivery is supported in that area. |
| US08 | No | Yes | Yes | No | No | No | Combines checkout, multiple payment methods and delivery tracking into one large story. |
| US09 | Yes | Yes | Yes | Yes | Yes | Yes | Defines the order progress and the status information visible to customers. |
| US10 | Yes | Yes | Yes | Yes | Yes | Yes | Displays an expected delivery time provided by the delivery operations team. |
| US11 | Yes | Yes | Yes | Yes | Yes | Yes | Provides a notification to the customer when the order is dispatched. |
| US12 | Yes | Yes | Yes | Yes | Yes | Yes | Allows customers to access their own previously placed orders after signing in. |

## 2. Improvements to User Stories

### US04 - Product Information

**Initial Version:**

As a customer, I want to see all product details so that I can make a good choice.

**Improved Version:**

As a customer, I want to view the product price, package size and current stock availability so that I can select a suitable grocery item.

**Reason for Improvement:**

The initial description does not define which product details are required. The improved version identifies three specific information fields, making the development scope clearer and the expected result easier to verify.

### US08 - Order Checkout

**Initial Version:**

As a customer, I want to check out, pay in every possible way and track delivery so that I can receive my order.

**Improved Version:**

As a customer, I want to place my selected grocery items as a cash-on-delivery order so that I can pay after receiving my purchase.

**Reason for Improvement:**

The original story combines several separate activities, including checkout, different payment options and delivery tracking. The revised version focuses only on placing a cash-on-delivery order. Address management and delivery tracking are handled through separate user stories.

## 3. Final INVEST Validation

After refining US04 and US08, both stories satisfy the six INVEST characteristics under the assumptions defined for the initial product release.

- **Independent:** Each story has a separately defined scope and can be tested independently using suitable test data.
- **Negotiable:** The requirements can be discussed and adjusted by the Product Owner and Developers.
- **Valuable:** Both improvements support customers in selecting products and placing grocery orders.
- **Estimable:** The limited requirements make the development effort easier to estimate.
- **Small:** Each story focuses on a manageable feature rather than combining multiple functionalities.
- **Testable:** Specific expected outcomes can be verified through suitable test cases.

**Conclusion:** Refining US04 and US08 makes their requirements more precise, manageable and suitable for sprint planning. Although the stories have separate scopes, integration between the cart, delivery address and checkout functionality must still be planned.
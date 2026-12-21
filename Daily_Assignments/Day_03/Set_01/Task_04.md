# Task 04 - Acceptance Criteria

Acceptance criteria describe the conditions that must be satisfied for a user story to be considered complete. The following scenarios use the Given–When–Then format.

## US02 - Search for Grocery Products

**Positive Scenario:**

- **Given** the product catalogue contains items such as apples and rice.
- **When** the customer enters "apple" in the search field.
- **Then** the system displays the matching apple products and does not show unrelated rice products.

**Negative Scenario:**

- **Given** the catalogue does not contain a product matching "dragonfruit".
- **When** the customer searches for "dragonfruit".
- **Then** the application displays an appropriate message indicating that no matching products were found.

## US05 - Add Items to Shopping Cart

**Acceptance Criteria:**

- **Given** milk is available in stock and the customer's shopping cart has no items.
- **When** the customer selects one pack of milk and adds it to the cart.
- **Then** the cart shows one pack of milk along with its corresponding price.

## US06 - Change Product Quantity

**Acceptance Criteria:**

- **Given** the shopping cart contains one pack of milk costing Rs. 30 and the available stock is three packs.
- **When** the customer updates the milk quantity to three.
- **Then** the cart displays three packs and calculates the item subtotal as Rs. 90.

## US08 - Confirm Grocery Order

**Acceptance Criteria:**

- **Given** the cart contains available products, the customer has provided a valid delivery address within the service area, and cash on delivery is selected.
- **When** the customer submits the order confirmation.
- **Then** the system creates and saves the order with a unique order identification number and displays an order confirmation message.

## US09 - Check Order Status

**Acceptance Criteria:**

- **Given** an order belonging to the customer has already been dispatched.
- **When** the customer visits the order details section.
- **Then** the application displays the current order status as **Dispatched**.
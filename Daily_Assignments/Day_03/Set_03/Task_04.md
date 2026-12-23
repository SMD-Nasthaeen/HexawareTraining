# Task 04 - Acceptance Criteria

## US01 - Search Doctors

**Scenario 1**

**Given** the doctor list is available

**When** I search using a doctor's name or speciality

**Then** the app displays only the doctors matching my search.

## US02 - View Available Slots

**Scenario 1**

**Given** a doctor has both available and booked slots

**When** I check the doctor's schedule for a particular date

**Then** only available slots in the future can be selected.

## US03 - Book an Appointment

**Scenario 1**

**Given** I have chosen an available future slot

**When** I confirm my appointment

**Then** the app creates one appointment and marks that slot as unavailable.

**Scenario 2 (Negative)**

**Given** the selected slot has already been booked by another patient

**When** I try to confirm my appointment

**Then** the app displays "Slot already taken", does not create another appointment, and allows me to select a different slot.

## US04 - View Booking Confirmation

**Scenario 1**

**Given** my appointment has been successfully created

**When** I open the booking confirmation

**Then** the app displays the appointment reference number, doctor's name, date and time.

## US06 - Cancel an Appointment

**Scenario 1**

**Given** I have an upcoming appointment with Confirmed status

**When** I confirm the cancellation

**Then** the appointment status changes to Cancelled and the slot becomes available again.

**Scenario 2 (Negative)**

**Given** the appointment has already been cancelled

**When** I try to cancel it again

**Then** the app informs me that the appointment is already cancelled and does not affect any other booking.
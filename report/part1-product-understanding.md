# Part 1: Product Understanding

## 1.1 Product Overview

Shady Meadows B&B is a web-based accommodation
booking platform that allows guests to browse rooms,
check availability, make reservations and contact
the property owner.

The platform also provides an administration area
intended for managing rooms, bookings and guest
messages.

Application: restful-booker-platform v2.2
URL: https://automationintesting.online/

## 1.2 User Personas

### Prospective Guest
- Browse room types and facilities.
- Compare room prices and amenities.
- Check room availability.
- View property location and contact information.

### Booking Guest
- Select check-in and check-out dates.
- Reserve an available room.
- Receive booking confirmation.
- Contact the property regarding their stay.

### Property Owner / Administrator
- Manage room information and availability.
- Manage guest reservations.
- Review guest enquiries and messages.
- Maintain accurate public-facing information.

## 1.3 Core Product Workflows

### Room Browsing
Homepage -> Rooms -> Compare room types, prices
and amenities -> Select a suitable room.

### Guest Booking
Select check-in and check-out dates -> Check
availability -> Select a room -> Enter guest
details -> Submit reservation -> Receive
booking confirmation.

### Guest Communication
Navigate to Contact -> Enter name, email, phone,
subject and message -> Submit enquiry ->
Administrator receives the message.

### Admin Room Management
Admin Login -> Rooms -> Enter room details ->
Create room -> Manage existing room information.

### Admin Booking Management
Admin Login -> Report -> View booking calendar ->
Review room reservations and booking dates.

### Admin Message Management
Admin Login -> Messages -> Review guest enquiries
and booking notifications -> Manage messages.

### Branding Management
Admin Login -> Branding -> Update property,
location, contact and address details ->
Submit changes -> Public website reflects updates.

Note: These workflows describe the observed interface
and intended behaviour. End-to-end execution will
be verified during exploratory testing.

## 1.4 Top Five Business Risks

### Rank 1: Double Booking
Risk: Multiple guests reserve the same room for
overlapping dates.
Impact: Guests may arrive without available
accommodation, causing refunds and loss of trust.
Priority: P0

### Rank 2: Incorrect Booking or Availability Data
Risk: The public website and admin booking
calendar display inconsistent reservation data.
Impact: Incorrect availability and operational
errors may affect guests and property owners.
Priority: P0

### Rank 3: Incorrect Pricing
Risk: Room prices or calculated booking totals
are incorrect.
Impact: Financial loss, billing disputes and
customer dissatisfaction.
Priority: P1

### Rank 4: Unauthorized Administrative Access
Risk: Unauthenticated users access protected
administrative functionality.
Impact: Unauthorized changes to rooms, bookings
or guest information.
Priority: P1

### Rank 5: Lost Guest Communication
Risk: Guest enquiries or booking notifications
are not delivered or displayed correctly.
Impact: Missed requests, lost bookings and
poor customer experience.
Priority: P1

## 1.5 Assumptions

- Checkout must be later than check-in.
- A room cannot have overlapping active bookings.
- A room becomes available on its checkout date.
- Room prices represent the cost per night.
- Administrative actions require authentication.
- Successful guest enquiries should appear in
  the admin Messages section.
- Valid administrative changes should be
  reflected on the public website.
- The shared testing environment may reset
  or change during testing.

These assumptions require validation against
actual behaviour and product requirements.

## 1.6 Questions for the Product Owner

1. Are same-day bookings and past-date
   reservations permitted?

2. What is the minimum and maximum booking
   duration?

3. Are alphanumeric room numbers allowed,
   and must room numbers be unique?

4. Are zero-priced rooms permitted?

5. Which guest information fields are mandatory,
   and what validation rules apply?

6. What happens when two guests attempt to
   reserve the same room simultaneously?

7. Should administrative changes appear
   immediately on the public website?

8. What are the cancellation and refund rules?

9. How should unread message counts be calculated?

10. Which browsers, devices and accessibility
    standards must the application support?

## 1.7 Initial Observations

During initial product exploration, the following
potential issues were observed:

- Room images appeared broken.
- Room descriptions displayed placeholder text.
- Different room types displayed identical
  image alternative text.
- Admin room creation fields appeared to overlap
  at a narrower browser width.
- The message notification count appeared
  inconsistent with bold message rows.

These observations require further investigation
and are not yet classified as confirmed defects.

## 1.8 Scope and Environment

Testing is performed on the public
restful-booker-platform v2.2 practice environment.

Detailed system information is recorded in:
evidence/environment.md

Initial product exploration screenshots are
stored in evidence/screenshots/ with P1 prefixes.

Only synthetic test data will be used.
Existing records belonging to other testers
will not be intentionally modified or deleted.
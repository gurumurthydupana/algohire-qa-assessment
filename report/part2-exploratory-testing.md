# Part 2: Exploratory Testing

## Session S01 - Public Website Testing

### Session Details

- Session ID: S01
- Date: 2026-12-05
- Start Time:03:52 PM IST
- End Time:
- Planned Duration: 45 minutes
- Actual Duration:
- Environment: evidence/environment.md
- Website: https://automationintesting.online/

### Test Charter

Explore the public-facing website as a guest
to identify defects affecting room browsing,
booking availability, date validation,
reservation creation and guest communication.

### Testing Heuristics

- Boundary Value Analysis
- State-Based Testing
- Feature Tour

### Planned Coverage

- Room images and descriptions
- Navigation links
- Check-in and check-out dates
- Room availability
- Booking form validation
- Booking confirmation
- Contact form validation
- Error messages and user feedback

### Execution Notes

#### S01-T01: Room Image Verification

- Objective: Verify that room photographs load correctly.
- Steps: Open the public website, reset browser zoom,
  perform a hard refresh and navigate to Rooms.
- Expected Result: All room photographs display correctly.
- Actual Result: Single, Double and Suite room photographs
  loaded successfully.
- Status: PASS
- Evidence: evidence/screenshots/S01_T01_room_images.png
- Observation: Previously observed broken images could
  not be reproduced. Room prices, descriptions and
  amenities also differed from the initial observation.
- Conclusion: The environment may have reset or been
  modified by other testers. Root cause is unconfirmed.

### Observations and Surprises

#### S01-T02: Invalid Booking Date Range

- Further Investigation:
  Clicked Book Now on the Single room after checking
  availability with an invalid date range.

- Additional Actual Result:
  The reservation page failed to load and displayed
  "This page couldn't load. Reload to try again,
  or go back."

- Additional Evidence:
  evidence/screenshots/S01_T02_invalid_booking_page_error.webp

- Root Cause: Not yet confirmed.

- Reservation Created: Not verified.

- Objective: Verify that checkout cannot precede check-in.
- Test Data:
  - Check-in: 20/12/2026
  - Check-out: 18/12/2026
- Steps:
  1. Navigate to the public booking section.
  2. Select the check-in date.
  3. Select an earlier checkout date.
  4. Click Check Availability.
  5. Observe the displayed results.
- Expected Result: The application rejects the invalid
  date range and displays a clear validation message.
- Actual Result: The application retained the invalid
  dates and displayed Single and Double room listings
  with Book Now buttons. No validation error was visible.
- Status: FAIL
- Defect ID: BUG-001
- Proposed Severity: Medium
- Proposed Priority: High
- Evidence: evidence/screenshots/S01_T02_invalid_date_range.png
- Business Impact: Guests may proceed with an invalid
  booking period, potentially causing reservation or
  pricing errors.
- Note: Actual reservation creation has not yet been
  verified.

- Comparative Test:
  Used valid dates from 20/12/2026 to 22/12/2026.
  The reservation page loaded successfully.

- Conclusion:
  The observed page failure may be associated with
  the invalid date range. Further reproduction is
  required to isolate the root cause.

#### S01-T03: Valid Date Range and Price Calculation

- Objective: Verify reservation page loading and
  price calculation for a valid booking period.
- Check-in: 20/12/2026
- Check-out: 22/12/2026
- Duration: 2 nights
- Room Type: Single
- Price Per Night: GBP 99
- Room Cost: GBP 198
- Cleaning Fee: GBP 25
- Service Fee: GBP 15
- Expected Total: GBP 238
- Actual Total: GBP 238
- Actual Result: Reservation page loaded successfully
  and the displayed total was calculated correctly.
- Status: PASS
- Evidence:
  evidence/screenshots/S01_T03_valid_booking_price.webp

#### S01-T04: Empty Booking Form Validation

- Objective: Verify mandatory guest field validation.
- Test Data: All guest information fields left empty.
- Expected Result: The application prevents incomplete
  reservations and displays clear, field-specific
  validation messages.
- Actual Result: Seven validation messages were displayed.
  No booking confirmation was shown.
- Functional Status: PASS (visible validation)
- Usability Status: FAIL
- Defect ID: BUG-002
- Defect: Generic validation messages do not identify
  the corresponding input fields.
- Proposed Severity: Low
- Proposed Priority: Medium
- Business Impact: Guests may experience confusion
  while correcting invalid or missing information.
- Evidence:
  evidence/screenshots/S01_T04_empty_booking_validation.webp
- Note: Backend booking persistence has not been checked.

#### S01-T05: Successful Room Reservation

- Objective: Verify that a guest can create a reservation
  using valid dates and guest information.

- Test Data:
  - Firstname: AlgoQA
  - Lastname: TestGuest
  - Email: algoqa.s01@example.com
  - Phone: 07700900123
  - Room Type: Single
  - Check-in: 20/12/2026
  - Check-out: 22/12/2026

- Steps:
  1. Select a valid booking date range.
  2. Check room availability.
  3. Select an available Single room.
  4. Enter valid synthetic guest details.
  5. Click Reserve Now.
  6. Observe the booking confirmation.

- Expected Result: The reservation is created and a
  confirmation message displays the correct dates.

- Actual Result: The application displayed "Booking
  Confirmed" with dates 2026-12-20 to 2026-12-22.

- UI Status: PASS
- - Admin Verification: Booking was not visible in the
  December 2026 Admin Report calendar despite receiving
  a successful booking confirmation on the public website.

- Additional Evidence:
  evidence/screenshots/S01_T05_admin_booking_missing.webp

- End-to-End Status: Inconclusive

- Potential Defect: Confirmed booking is not reflected
  in the Admin Report calendar.

- Root Cause: Unconfirmed. Shared environment resets,
  synchronization issues or persistence failures may
  have affected the result.

- Further Investigation: Refresh the Admin calendar
  and verify booking notifications in Admin Messages.

- Evidence:
  evidence/screenshots/S01_T05_booking_confirmation.webp

- Observation: Room images, description and amenities
  changed during the session. The shared environment
  may have reset or been modified by other testers.

- Further Investigation:
  1. Refreshed the Admin Report calendar.
  2. Verified the dates December 20-22, 2026.
  3. Navigated to Admin Messages.
  4. Checked for the corresponding booking notification.

- Additional Actual Result:
  The test booking was not visible in the refreshed
  Admin calendar or Admin Messages.

- Additional Evidence:
  - evidence/screenshots/S01_T05_admin_calendar_after_refresh.webp
  - evidence/screenshots/S01_T05_admin_messages_verification.webp

- Environment Limitation:
  Existing bookings and messages changed during testing,
  indicating concurrent changes in the shared environment.

- Final UI Status: PASS
- End-to-End Status: INCONCLUSIVE

- Recommendation:
  Repeat the test in a controlled environment and verify
  booking creation through API responses and Admin records
  immediately after submission.

#### S01-T06: Same-Day Booking Date Validation

- Objective: Verify whether the application prevents
  zero-night booking periods.

- Test Technique: Boundary Value Analysis

- Test Data:
  - Check-in: 25/12/2026
  - Check-out: 25/12/2026
  - Duration: 0 nights

- Steps:
  1. Navigate to the public booking section.
  2. Select identical check-in and check-out dates.
  3. Click Check Availability.
  4. Observe the room listings and validation messages.

- Expected Result: The application rejects the date
  range and displays a clear validation message,
  assuming a minimum stay of one night.

- Actual Result: The application retained identical
  dates and displayed Single, Double and Suite rooms
  with active Book Now buttons. No validation error
  was visible.

- Status: FAIL (based on minimum one-night assumption)
- Related Defect: BUG-001

- Evidence:
  evidence/screenshots/S01_T06_same_day_availability.webp

- Further Investigation: Verify reservation page
  behaviour and price calculation for zero nights.

- Further Investigation:
  Clicked Book Now on the Single room after selecting
  identical check-in and check-out dates.

- Additional Actual Result:
  The reservation page loaded successfully and
  displayed a zero-night price summary.

- Price Breakdown:
  - Room Rate: GBP 100 per night
  - Duration: 0 nights
  - Room Cost: GBP 0
  - Cleaning Fee: GBP 25
  - Service Fee: GBP 15
  - Total: GBP 40

- Reserve Now Button: Available
- Validation Error: Not displayed

- Additional Evidence:
  evidence/screenshots/S01_T06_zero_night_price.webp

- Business Impact:
  Guests may proceed with a zero-night reservation
  and receive a fee-only price quotation.

- Related Defect: BUG-001

- Note: Final reservation creation has not yet
  been verified.

- Final Submission Investigation:
  Entered valid guest details and clicked Reserve Now
  for a zero-night reservation.

- Test Data:
  - Check-in: 25/12/2026
  - Check-out: 25/12/2026
  - Firstname: AlgoQA
  - Lastname: ZeroNight
  - Email: algoqa.zero@example.com
  - Phone: 07700900124
  - Duration: 0 nights
  - Total Price: GBP 40

- Expected Result:
  The application should reject the invalid date
  range and display a meaningful validation message.

- Actual Result:
  The application allowed the user to enter guest
  details and submit a zero-night reservation.
  After submission, the page displayed:
  "This page couldn't load."

- Status: FAIL

- Backend Booking Status: Not yet verified

- Additional Evidence:
  - evidence/screenshots/S01_T06_zero_night_form.webp
  - evidence/screenshots/S01_T06_zero_night_error.webp

- Related Defect: BUG-001

- Impact:
  Missing date validation and inadequate error
  handling interrupt the reservation workflow.

- Post-Submission Verification:
  - Checked the Admin Report calendar for 25/12/2026.
  - No booking matching AlgoQA ZeroNight was visible.
  - Checked the Admin Messages section.
  - No corresponding booking notification was found.

- Backend Booking Status:
  Booking creation could not be confirmed through
  the admin interface.

- Additional Evidence:
  - evidence/screenshots/S01_T06_admin_report.webp
  - evidence/screenshots/S01_T06_admin_messages.webp

- Final Status: FAIL

- Conclusion:
  The application allows a zero-night reservation
  to proceed to submission and displays a page-loading
  error instead of a meaningful date validation message.

- Environment Limitation:
  The shared practice environment resets regularly
  and may be modified by concurrent testers.

### S01-T07 - Past Booking Date Validation

- Objective:
  Verify whether the application prevents users
  from making reservations for past dates.

- Test Execution Date: 05/12/2026

- Test Data:
  - Check-in: 01/12/2026
  - Check-out: 03/12/2026
  - Duration: 2 nights

- Steps Executed:
  1. Opened the public booking website.
  2. Selected past check-in and check-out dates.
  3. Verified that past dates could be entered manually.
  4. Clicked Check Availability.
  5. Observed the displayed room listings.

- Expected Result:
  The application should reject past booking dates
  and display a meaningful validation message.

- Actual Result:
  Past dates were selectable and could be entered
  manually. The application displayed Single,
  Double and Suite rooms without any date
  validation error.

- Status: FAIL

- Evidence:
  evidence/screenshots/S01_T07_past_dates_availability.webp

- Further Investigation:
  Verify whether a reservation for past dates
  can be completed successfully.

- Further Investigation Results:
  - Opened the Single room reservation page.
  - Past dates remained selected in the calendar.
  - The application calculated a two-night stay.
  - Room charges: GBP 200
  - Cleaning fee: GBP 25
  - Service fee: GBP 15
  - Total price: GBP 240
  - Reserve Now button appeared enabled.
  - No past-date validation error was displayed.

- Additional Evidence:
  evidence/screenshots/S01_T07_past_dates_price_summary.webp

- Final Booking Submission: Pending

- Final Booking Submission:
  Entered valid fictional guest details and clicked
  Reserve Now.

- Guest Test Data:
  - Firstname: AlgoQA
  - Lastname: PastDate
  - Email: algoqa.past@example.com
  - Phone: 07700900125

- Expected Result:
  The application should reject the reservation
  because both booking dates are in the past.

- Actual Result:
  The application displayed "Booking Confirmed"
  for the date range 2026-12-01 to 2026-12-03,
  even though the test was executed on 2026-12-05.

- Final Status: FAIL

- Suggested Severity: High

- Defect Category: Functional / Business Logic

- Additional Evidence:
  - evidence/screenshots/S01_T07_past_dates_form.webp
  - evidence/screenshots/S01_T07_past_dates_submission_result.webp

- Business Impact:
  Accepting reservations for past dates may result
  in invalid booking records, inaccurate occupancy
  reports and misleading booking notifications.

- Admin Report Verification:
  The AlgoQA PastDate booking was not visible
  in the December 2026 booking calendar.

- Admin Messages Verification:
  No booking notification associated with
  AlgoQA PastDate was found.

- Backend Persistence:
  Inconclusive. The shared demo environment
  may have reset or changed during verification.

- Additional Admin Evidence:
  - evidence/screenshots/S01_T07_admin_report.webp
  - evidence/screenshots/S01_T07_admin_messages.webp

- Final Conclusion:
  The application accepts past booking dates
  and displays a successful booking confirmation.
  However, backend persistence could not be
  independently verified.
### Bugs Identified

### Questions Raised

### Areas Covered

### Areas Consciously Skipped

### Session Conclusion
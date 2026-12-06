-- PostgreSQL 16; reference time 2026-03-01 00:00.
-- Dataset: assessment pages 4–5. Execution: https://dbfiddle.uk/0j-Mjr8Z
-- Q1: Count confirmed bookings and value, including rooms without bookings.
SELECT r.id,r.room_number,COUNT(b.id) AS confirmed_bookings,COALESCE(SUM(b.totalprice),0) AS total_booked_value FROM rooms r LEFT JOIN bookings b ON r.id=b.room_id AND LOWER(b.status)='confirmed' GROUP BY r.id,r.room_number ORDER BY r.id;
-- Q2: Guests with multiple bookings (all statuses).
SELECT g.id,g.firstname,g.lastname,COUNT(b.id) AS booking_count FROM guests g JOIN bookings b ON g.id=b.guest_id GROUP BY g.id,g.firstname,g.lastname HAVING COUNT(b.id)>1 ORDER BY g.id;
-- Q3: Free rooms, using half-open stay intervals and valid confirmed bookings.
SELECT r.id,r.room_number,r.room_type FROM rooms r WHERE NOT EXISTS (SELECT 1 FROM bookings b WHERE b.room_id=r.id AND LOWER(b.status)='confirmed' AND b.checkout>b.checkin AND b.checkin<DATE '2026-03-14' AND b.checkout>DATE '2026-03-12') ORDER BY r.id;
-- Q4: Sum booked nights clipped to March; overlaps counted separately.
SELECT r.id,r.room_number,COALESCE(SUM(LEAST(b.checkout,DATE '2026-04-01')-GREATEST(b.checkin,DATE '2026-03-01')) FILTER (WHERE b.id IS NOT NULL),0) AS nights_booked FROM rooms r LEFT JOIN bookings b ON r.id=b.room_id AND LOWER(b.status)='confirmed' AND b.checkout>b.checkin AND b.checkin<DATE '2026-04-01' AND b.checkout>DATE '2026-03-01' GROUP BY r.id,r.room_number ORDER BY r.id;
-- A01: Duplicate room numbers; output 101, IDs 1,6. Prevent with UNIQUE(room_number).
SELECT room_number,COUNT(*),ARRAY_AGG(id) AS room_ids FROM rooms GROUP BY room_number HAVING COUNT(*)>1;
-- A02: Invalid prices; IDs 5 NULL, 7 zero. Missing validation; NOT NULL and CHECK(price_per_night>0).
SELECT * FROM rooms WHERE price_per_night IS NULL OR price_per_night<=0;
-- A03: Duplicate email; IDs 1,4. Missing normalization; unique index on lower(email).
SELECT LOWER(email) AS email,COUNT(*),ARRAY_AGG(id) AS guest_ids FROM guests GROUP BY LOWER(email) HAVING COUNT(*)>1;
-- A04: Missing phone (3), malformed email (5). Validate format and required fields if mandatory.
SELECT id,email,phone FROM guests WHERE email NOT LIKE '%_@_%._%' OR phone IS NULL;
-- A05: Invalid stays, IDs 3 and 4. CHECK(checkout>checkin), NOT NULL dates.
SELECT id,checkin,checkout FROM bookings WHERE checkout<=checkin;
-- A06: Double booking, room 1 bookings 1,2, overlap March 12–14. Transactional availability and exclusion constraint on room and date range.
SELECT a.room_id,a.id AS booking_1,b.id AS booking_2,GREATEST(a.checkin,b.checkin) AS overlap_start,LEAST(a.checkout,b.checkout) AS overlap_end FROM bookings a JOIN bookings b ON a.room_id=b.room_id AND a.id<b.id WHERE LOWER(a.status)='confirmed' AND LOWER(b.status)='confirmed' AND a.checkout>a.checkin AND b.checkout>b.checkin AND a.checkin<b.checkout AND b.checkin<a.checkout;
-- A07: Orphan room, booking 6 room 9. Foreign key to rooms.
SELECT b.id,b.room_id FROM bookings b LEFT JOIN rooms r ON b.room_id=r.id WHERE r.id IS NULL;
-- A08: Orphan guest, booking 7 guest 42. Foreign key to guests.
SELECT b.id,b.guest_id FROM bookings b LEFT JOIN guests g ON b.guest_id=g.id WHERE g.id IS NULL;
-- A09: Inconsistent status, booking 8 Confirmed. Normalize and CHECK allowed values.
SELECT id,status FROM bookings WHERE status NOT IN ('confirmed','cancelled');
-- A10: Booking 5 created after check-in. Possible late entry; enforce date rule if required.
SELECT id,checkin,created_at FROM bookings WHERE created_at::date>checkin;
-- A11: Booking 8 price 21000 vs 19500 at current rate. Possible pricing bug; validate against rate snapshot and fees.
SELECT b.id,b.totalprice,(b.checkout-b.checkin)*r.price_per_night AS expected_price FROM bookings b JOIN rooms r ON b.room_id=r.id WHERE b.checkout>b.checkin AND b.totalprice<>(b.checkout-b.checkin)*r.price_per_night;
-- A12: Duplicate captured charge for booking 2, 7500 twice. Payment retry without idempotency; unique transaction key.
SELECT booking_id,amount,kind,status,paid_at,COUNT(*) FROM payments WHERE status='captured' GROUP BY booking_id,amount,kind,status,paid_at HAVING COUNT(*)>1;
-- A13: Orphan payment 7 references booking 15. Foreign key to bookings.
SELECT p.id,p.booking_id FROM payments p LEFT JOIN bookings b ON p.booking_id=b.id WHERE b.id IS NULL;
-- A14: Overcharges booking 2 (15000 vs 7500), 8 (25000 vs 21000). Transactional reconciliation and charge limit checks.
SELECT b.id,b.totalprice,SUM(p.amount) AS captured_amount FROM bookings b JOIN payments p ON b.id=p.booking_id WHERE p.status='captured' AND p.kind='charge' GROUP BY b.id,b.totalprice HAVING SUM(p.amount)>b.totalprice;
-- A15: Cancelled booking 9 retains captured charge 7600; investigate refund policy and reconciliation.
SELECT b.id,p.id AS payment_id,p.amount FROM bookings b JOIN payments p ON b.id=p.booking_id WHERE LOWER(b.status)='cancelled' AND p.status='captured' AND p.kind='charge';
-- A16: Paid flag without captured charge, bookings 7,11. Synchronize payment state transactionally; reconciliation check.
SELECT b.id,b.depositpaid FROM bookings b WHERE b.depositpaid=TRUE AND NOT EXISTS (SELECT 1 FROM payments p WHERE p.booking_id=b.id AND p.status='captured' AND p.kind='charge');
-- A17: Payment 9 predates booking 6 by five minutes. Check timestamp ordering if prepayments are not permitted.
SELECT p.id,p.booking_id,p.paid_at,b.created_at FROM payments p JOIN bookings b ON p.booking_id=b.id WHERE p.paid_at<b.created_at;
-- A18: Orphan message 3 guest 99. Foreign key to guests.
SELECT m.id,m.guest_id FROM messages m LEFT JOIN guests g ON m.guest_id=g.id WHERE g.id IS NULL;
-- API comparison: requests 13 and 15 accepted reversed and same-day dates respectively.
-- Q4 corrected expected output by room ID: 7,3,0,3,0,1,0; rerun confirmation pending.

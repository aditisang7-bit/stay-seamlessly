# RentMeAbhi: customer privacy and seller workspace

## Goal

Customers can browse verified available homes, see media, send an enquiry, and contact RentMeAbhi—without seeing seller contact details or any listing price, rent, deposit, maintenance fee, brokerage, or public area-rent figures. Sellers keep private pricing controls and get a working property-management and customer CRM dashboard. Admins can manage listings and assign general enquiries.

## Phase 1 — Protect customer-facing data and remove checkout

1. Provide public listing reads through a deliberately limited set of safe fields. Public reads include only approved, available listing details and media; they exclude `price`, `monthly_rent`, `security_deposit`, `maintenance_fee`, and `brokerage`. Keep full property access for the owner and authorized admins/checkers under existing role rules.
2. Move every customer-facing browse, favorite, area, and property-detail screen to the safe public listing data. Remove all listing prices and area-average-price displays, price figures in marketing/FAQ copy and structured data, and payment/booking UI or claims. Keep old booking/payment records untouched; do not allow new customer checkout.
3. Keep the existing seller-contact privacy rule. Prevent public users from reading private profiles, unapproved listings, or assigning themselves privileged roles; role assignment must be controlled by trusted access rules.

## Phase 2 — Save and route enquiries

1. Add a dedicated customer-enquiry record for the landing-page form, with name, mobile, email, preferred location, property type, purpose, BHK, budget, furnishing, move-in date, requirements, status, and optional assigned seller/property.
2. The landing-page form is the first prominent action and validates required fields, formats, and length before saving. Keep enquiry details private: the submitter can receive a success state, but private contact data is visible only to Admin and the assigned seller.
3. Use **Admin-first assignment** as the default: Admin reviews new enquiries and assigns them to a seller. Sellers see only enquiries assigned to them. Existing property-specific enquiries remain available and are included in the CRM where access rules permit.
4. Add seller-side matching indicators using location, property type/unit type, and the customer's budget against private listing rent. Clearly distinguish matched, unmatched, and needs-review results; customers never see listing price through this matching.

## Phase 3 — Seller dashboard with four tabs

1. **Available Properties:** list the seller's available listings and pending-approval badges; add and edit property details and private pricing. New listings remain pending approval until the existing verification workflow approves them.
2. **Rented Properties:** mark a listing rented without creating a duplicate; keep the property record and record status-change history.
3. **Unavailable Properties:** show withdrawn or temporarily unavailable listings and allow reactivation. Offer deletion only with a clear confirmation and preserve linked rental/enquiry history.
4. **Customer Enquiries & Data:** show assigned customer details and requirements, enquiry time, search/filter/sort, status updates, and Call/WhatsApp actions. Contact actions use only the customer's submitted details; seller contact remains private from buyers.
5. Add summary counts, pagination, responsive navigation, and live updates for authorized dashboard users. Availability status and approval status remain distinct.

## Phase 4 — Property media and contact actions

1. Let sellers add 3–4 property images by file upload or URL and add video by file upload or URL. Validate supported file types and size, associate uploads with the seller's property, and keep public media limited to approved, available listings.
2. Add floating WhatsApp and Call buttons for the platform number **+91 9356357789**. WhatsApp opens a direct chat; Call uses a `tel:` link. Encode any optional prefilled message.

## Phase 5 — Verification

1. Check public pages and their network data for price fields, including direct property links, favorites, area pages, and structured metadata.
2. Check enquiry submission and seller/admin visibility against the selected roles; check seller property status moves, media controls, and matching indicators.
3. Check responsive landing and seller dashboard in the running app, then resolve the platform's latest build checks. Do not modify unrelated security findings.

## Technical details

- Use additive database changes only. Keep the existing `properties` data and historical bookings/payments; use a privacy-safe public read path and seller/admin-only access for pricing.
- Store general landing enquiries separately from the existing property-specific enquiry shape so existing records and flows are not broken. Keep customer phone/email out of public listing views.
- Use a single property row across Available, Rented, and Unavailable states; append status history instead of copying listings between tabs.
- Use the existing image storage setup where its file limits and accepted media types allow; configure it for video only if needed. Store upload URLs on the existing property record/media fields.
- Do not add a made-up public customer price, sample customer, or sample property. Keep the project's current RentMeAbhi styling and existing approval/role hierarchy.

## Assumptions

- Admin-first enquiry assignment is the starting choice; it can be changed to automatic seller matching if requested.
- Historical payment and booking rows stay stored, but customer checkout and public payment/booking claims are removed.
- Seller and Admin can access private listing pricing; customers and the public cannot.
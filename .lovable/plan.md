This plan covers steps 1–5 of your list, in order. I'll pause after each so you can verify. The larger requests below (enquiry flow, auto pricing overhaul, availability picker on listings, blog + auto-page generator, KYC) are separate multi-phase projects — I'll propose plans for those after step 5 lands.

## Step 1 — Location matching audit + fix

**How matching works today:** `src/pages/AreaPage.tsx` runs
`supabase.from('properties').select().ilike('location', '%<AreaName>%')`
against the `properties.location` free-text column. That means:
- Whatever the seller typed into `location` decides which area page the listing appears on.
- Baner / Hinjewadi / Magarpatta pages are empty because **no live listings have those words in `location`**.
- Your Thergaon listings do have "Thergaon" (some with a trailing space, which `ilike` still tolerates) — but there is no `/rent/pune/thergaon` route yet, so they have nowhere to appear.
- Two Thergaon-area listings are mis-tagged: `Nakhate Nagar` uses `location: "Tapkir chowk"`, and `Sukhmal heights` / `Sai Samarth` use `location: "Near Santosh Nagar brt(s)"` — none contain "Thergaon", so they'd still miss the Thergaon page even after step 2.

**Fixes:**
1. Normalize the six Thergaon listings' `location` values to include `"Thergaon"` (trim trailing spaces; update the three mis-tagged rows to `"Thergaon - <landmark>"`) via a data update.
2. Make the area-page query resilient going forward: also match against `society_name` and trim whitespace on both sides, so future typos don't hide listings.

I will not invent Baner/Hinjewadi/Magarpatta data — those pages stay empty until real listings arrive (step 4 will noindex them in the meantime).

## Step 2 — New /rent/pune/thergaon page

- Add a `thergaon` entry to `src/data/puneAreas.ts` with the exact copy you supplied (intro, ₹16,000–₹42,000/month, IT parks Hinjewadi 15 min + Wakad Tech Hub 10 min, and the 3 FAQs).
- No component changes needed — `AreaPage.tsx` and the `/rent/pune/:area` route render it automatically.
- The "Explore Other Areas" list at the bottom of every area page is already built from `PUNE_AREAS.filter(a => a.slug !== area)`, so Thergaon appears on every other area page for free.

## Step 3 — FAQPage JSON-LD on every area page

Already present in `AreaPage.tsx` — `jsonLd` includes a `FAQPage` entity built from `areaData.faqs`, injected through `SEOHead` as `<script type="application/ld+json">`. I'll:
- Verify the block is emitting for each area (spot-check via the running preview).
- Ensure Thergaon inherits it (automatic once step 2 lands).

No code change expected here unless the spot-check reveals a bug. If nothing is broken, this step is a confirmation, not an edit.

## Step 4 — Conditional noindex for empty area pages

In `AreaPage.tsx`, after the properties fetch resolves:
- If `properties.length === 0`, pass `noindex: true` to `SEOHead`.
- Extend `SEOHead` to emit `<meta name="robots" content="noindex, follow">` when the prop is set, and remove it on cleanup so a page becomes indexable again as soon as it has ≥1 listing.
- Guard against flicker: only apply noindex after the fetch has actually completed (not during the initial empty state).

## Step 5 — Unique titles + meta descriptions

- **Area pages:** already unique via `metaTitle` / `metaDescription` in `puneAreas.ts` — I'll audit for duplicates and confirm.
- **Property detail page (`PropertyDetailPage.tsx`):** confirm it renders `SEOHead` per listing with a title in the form `"<title> | RentMeAbhi"` and a description derived from that listing (location + rent + furnishing). If it's using a static/template title today, switch it to a per-property one. I'll report what I find before editing.

## Technical details

- Files touched: `src/data/puneAreas.ts` (add Thergaon), `src/pages/AreaPage.tsx` (noindex logic + optional query widening), `src/components/SEOHead.tsx` (add `noindex` prop), possibly `src/pages/PropertyDetailPage.tsx` (per-listing meta).
- Data change: one `UPDATE` on `properties` to normalize the six Thergaon `location` values.
- No schema migration required for steps 1–5.

## Out of scope for this plan (bundled asks I'll plan separately after step 5)

Enquiry → accept/reject → unlock-contact → payment flow; move-in/move-out date picker on listings replacing the current dates block; auto pricing (deposit 2×, brokerage 1×) enforced on the seller form; enquiry mirroring into Admin + Super Admin dashboards; buyer/seller KYC (Aadhaar/PAN); the 30-page SEO/AEO/GEO system, blog CMS, backlink manager, and programmatic auto-page generator. Each of these is a real multi-day feature — happy to plan them one at a time once steps 1–5 are verified live.

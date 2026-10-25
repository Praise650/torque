# Handoff: Torque — Car Maintenance Management App

## Overview
A mobile app (iOS + Android) for car enthusiasts who do their own maintenance (DIY), keep detailed logs and track modifications. It supports gas, hybrid and EV. Core jobs:
- Service reminders based on **distance and time, whichever comes first**
- A maintenance log and history
- Recall alerts looked up by VIN
- A map for finding shops, with nearby bus stops so you can get home after dropping the car off
- Booking a mechanic
- Parts inventory linked to upcoming services
- DIY guides with torque specs
- Profile and vehicle details, including modifications
- Push reminders

"Torque" is a placeholder name. Every vehicle, recall, part number and torque value in the mocks is sample data.

## About the Design Files
The files in this bundle are **design references created in HTML**. They are prototypes that show the intended look and content, not production code to copy. Rebuild these designs in the target codebase's environment (SwiftUI/Compose, React Native, Flutter, etc.) using its established patterns. If no codebase exists yet, React Native or Flutter suits a single iOS + Android codebase.

Open `Torque.dc.html` in a browser to view every screen on one canvas. It needs `styles.css` and `support.js` in the same folder, plus an internet connection for Google Fonts.

## Fidelity
**High-fidelity.** Colors, type, radii and layout are final and come from the "Organic" design system (`styles.css`). Screens are static: there is no interaction wiring. Phone bezels and status bars are mock chrome; use the native ones.

## Global layout and patterns
- **Frame:** iOS 390×844pt (inner content 368×822); Android 400×860dp.
- **Screen padding:** 20px horizontal; vertical gap between blocks is 14px.
- **Ground:** `--color-bg` #f5ead8. Cards use `--color-surface` #ebddc5. List rows use `--color-neutral-100` #f9f4ed.
- **Radii (over-rounded, a core part of the look):**
  - Hero card 36px
  - Cards 28–32px
  - List rows 24px
  - Stat tiles 20px
  - Buttons, inputs, tags and segmented controls: pill (999px)
- **Hero imagery:** placeholder photos use an arch mask (`border-radius: 999px 999px 32–40px 32–40px`) or a rounded bottom-left corner (120px). Apply the `.washed` filter to real photos: `saturate(.6) contrast(.85) brightness(1.1)`.
- **Decorative circles:** solid circles in `accent-200` / `accent-2-200` / `accent-2-300`, partly clipped off the card or screen edges.
- **Section labels:** Figtree 600, 11px, uppercase, letter-spacing .1em. Use `accent-700` for urgent sections and `neutral-700` otherwise.
- **Status colors:**
  - Overdue: dot or bar in `accent` #c67139, `.tag-accent` tag
  - Due soon: `accent-400` #f6a06b
  - Healthy / OK / parts on hand: sage `accent-2` #7a8a5e, `.tag-accent-2` tag
- **Progress bars:** 8px tall, pill-shaped, track `--color-bg` (or `neutral-300`), fill uses the status color. Show percent used.
- **Icons:** Lucide, stroke-width 2.75 throughout. Sizes: 20px in buttons, 24px in the iOS tab bar, 22px on Android.
- **Monospace** (`ui-monospace, Menlo`): VINs and part numbers only.
- **iOS tab bar:** Garage · Schedule · Map · Parts & DIY · Profile. Labels are 10px; active item is `accent-700`, weight 700. 1px top divider.
- **Android navigation bar:** bar in `--color-surface`, 80dp tall. The active item has a 64×32 pill in `accent-200` behind its icon, and labels are 11px. There is an extended "Log service" button (FAB): 56dp tall, 20dp radius, `accent` fill, label in Caprasimo 15px.

## Screens
### 01 Welcome
- Large decorative circles behind an arch-masked hero photo (300px tall).
- Bottom-anchored stack: H1 "Every interval. Every part. Logged." (Caprasimo 38px, line-height 1.05), body text 15px `neutral-800`.
- Primary button "Add your first vehicle" (54px tall, 17px text) and ghost button "I already have an account".

### 02 Add vehicle (step 2 of 3)
- Back icon button (44px) and "Step 2 of 3" label. Three-segment progress: 6px pills, accent when complete, `neutral-300` when not.
- H2 "Confirm the specs".
- VIN field in monospace with a sage check icon showing it decoded.
- Decoded card in surface color, 32px radius:
  - "DECODED" kicker
  - Car name in Caprasimo 22px, trim line below
  - Fuel-type tag (Gas / Hybrid / EV)
  - 2×2 spec grid: Engine, Output, Oil spec, Tires
- Odometer input (tabular numbers) with a mi/km segmented control.
- "Keep mileage updated from" chips: OBD-II dongle (selected: accent fill) · Connected car · Manual.
- Primary CTA "Pair OBD-II dongle". The label follows the selected source.

### 03 Garage (home)
- Vehicle switcher chips: active one has an ink fill; "+" adds a vehicle. Bell icon button with an accent dot when there are unread alerts.
- Hero card (36px radius, surface color):
  - Model line
  - Odometer in Caprasimo 44px with "mi"
  - Sync line: sage dot + "OBD-II · synced 12 min ago · 0 DTCs"
  - Three stat tiles: Battery V, Avg miles/month, Oil life %. EVs show EV-relevant stats instead.
- Recall banner: `accent-100` fill, `accent-300` border, 28px radius. 40px accent circle with a warning icon, title "Open recall · NHTSA 24V-118", description, chevron.
- "Next up" heading with a "Schedule" link. The top 3 items are rows with a status dot, title, a due line ("In 786 mi or 23 days"), and an "Overdue" tag or a "Parts ✓" indicator.

### 04 Service schedule
- H2 "Schedule" with an add icon button (primary).
- Segmented control: Upcoming / History / Plan.
- **Overdue** group: card with item name, spec line (fluid type and part), a "+41 d" tag, and a progress bar at 106%. Two buttons: "Log as done" (primary) and "Find a shop" (secondary).
- **Due within 1,000 mi / 30 days** group: card with **two** progress bars side by side, one for distance and one for time, each with remaining value. "Parts on hand" tag. DIY-guide line (book icon + time + tools).
- **Later** group: compact rows with the interval and remaining mileage, plus a 64px mini bar.

### 05 Map
- The top of the screen is a full-bleed Google Maps embed; the bottom 340px holds the sheet.
- Map markers:
  - Shops: accent pills with name and rating
  - Dealer: ink pill
  - Bus stop: sage circle with the route number
  - User: blue dot with white ring
- Floating search input ("Search shops, bus stops, places") with filter chips: Service · Dealers · Bus stops · EV charging.
- Bottom sheet (372px tall, 36px top radius, grabber):
  - Shop name, type and distance, "Open til 6" tag
  - Price and next-slot chips
  - Transit card in `accent-2-100`: route badge, "Getting home after drop-off", stop name, walking distance and frequency
  - "Book Thu 8:00" primary button and a navigate icon button

### 06 Push reminders (lock screen)
Three notification examples, each on a `neutral-100` panel at 92% opacity with 26px radius:
1. Due soon by mileage, mentioning that the parts are on the shelf, with an estimate based on the user's driving pace.
2. New recall for your VIN.
3. EV time-based item with a snooze option.

Copy tone is technical and precise.

### 07 Garage (Android)
Same content as 03, using the Android chrome described above, plus the extended FAB.

### 08 Parts shelf
- H2 "Parts & DIY" with scan (barcode) and add icon buttons.
- Segmented control: Shelf · 14 / Guides / Orders. Vehicle filter chips.
- **Needs restock** row: `accent-100` fill, quantity circle showing 0, "Order" button. Linked to the overdue service.
- **Reserved for oil change · in 786 mi** card: rows with a quantity circle (`accent-2-200`), part name, part number in monospace, and an "OK" tag.
- Guide preview card: circular thumbnail, title, duration · difficulty · step count, and "All parts on shelf".

### 09 DIY guide
- Hero photo with a rounded bottom-left corner. Floating back and bookmark buttons.
- Kicker (chassis/engine), H2, meta line.
- Three spec tiles: drain-plug torque, filter tightening, oil capacity.
- Tool chips.
- Step list with three row states:
  - Done: sage check, strikethrough, `neutral-700` text
  - Current: surface fill with a 2px accent border and a numbered accent circle
  - Upcoming: `neutral-100` fill
- Footer: "Step 2 of 9" (secondary) and "Next step" (primary, 52px).

### 10 Profile
- 72px avatar circle with initials in Caprasimo, name (H3), email · city, "Edit" button. Decorative sage circle.
- **Vehicles** card: per-car rows showing name, mileage and data source, plus a fuel-type tag. "+ Add" link.
- **Reminders** card:
  - Push notifications toggle (sage, 50×30)
  - "Remind me ahead by" 1,000 mi / 30 days
  - Recall checks: weekly, by VIN
- **Preferences** card: Units segmented control (mi · °F / km · °C); "Export service history" PDF · CSV.

### 11 Vehicle details
- Back button, "Vehicle" title, "Edit" button. Arch-masked photo (150px).
- H2 car name; VIN and plate in monospace.
- Segmented control: Specs / Mods · 4 / Docs.
- Specs grid (2 columns): Engine, Transmission, Engine oil, Coolant, Tires fitted, Pressure F/R.
- **Recent mods** rows. Each mod can add maintenance items to the schedule (e.g. "adds 30k mi pad check").

## Interactions & Behavior
- **Reminder logic:** each service item has an optional distance interval and an optional time interval. Remaining = interval − (current − last done). Status uses the worse of the two:
  - Overdue when either is below 0
  - Due soon when within the user's lead time (default 1,000 mi / 30 days)
  - Otherwise OK
- **Push notifications** fire when an item enters Due soon, when it becomes Overdue, when a new recall is found (weekly VIN check, e.g. against the NHTSA API), and for time-based items with a snooze option. Notifications state the exact remaining amount.
- **Mileage source:** OBD-II (Bluetooth dongle), the car maker's connected-car service, or manual entry. Always show the source and the last-sync time. Average miles per month is used to estimate due dates.
- **Parts ↔ services:** parts are reserved for scheduled services. The schedule shows "Parts on hand"; quantity 0 for a due item triggers a restock prompt. Logging a service consumes the reserved parts from the shelf.
- **Mods:** adding a mod can create new schedule items.
- **EVs:** no oil items. Show EV-specific services instead (cabin filter, coolant, brake fluid, tires, 12V battery).
- **Map:** Google Maps SDK, with Places for shops and dealers and transit stops/routes for bus stops. Booking opens available time slots.
- **Logging a service** opens from "Log as done", the "+" button or the Android FAB. That flow is not designed yet.
- **Pressed states:** primary buttons darken to `accent-600`. Focus ring is 2px `accent`, offset 2px.

## State Management
- `user` — profile, units, reminder lead time, quiet hours, notification preferences
- `vehicles[]` — VIN, year/make/model/trim, powertrain, specs, odometer, odometerSource, lastSync, mods[]
- `serviceItems[]` per vehicle — name, spec, distanceInterval, timeInterval, lastDoneMileage, lastDoneDate, linkedPartIds[], guideId
- `serviceLog[]` — date, mileage, items, cost, shop, receipts
- `parts[]` — name, partNumber, qty, unit, compatibleVehicleIds, reservedForServiceId
- `recalls[]` per vehicle — campaign id, summary, status
- `guides[]` — vehicle fitment, steps, torque specs, tools, parts
- Derived per item: status (overdue / soon / ok) and remaining distance/time.

## Design Tokens (from `styles.css`)
**Base colors**
- bg #f5ead8 · surface #ebddc5 · text #201e1d
- accent #c67139 · accent-2 (sage) #7a8a5e
- divider: text color at 16% opacity

**Neutral ramp, 100→900**
#f9f4ed #eee7db #dcd3c4 #c0b6a5 #a19786 #82796a #645c50 #474238 #2e2b25

**Accent ramp, 100→900**
#fff2eb #ffe1d0 #ffc6a5 #f6a06b #d67f48 #b2622d #8c491a #643312 #402310

**Accent-2 ramp, 100→900**
#f0fae1 #e1eecc #ccdbb2 #aebf92 #8fa073 #728157 #56633f #3d472b #272e1b

**Type**
- Headings: Caprasimo 400, line-height 1.12, letter-spacing −0.015em. Mobile sizes: 44 (odometer), 38 (H1), 28–30 (H2), 20–22 (H3/H4).
- Body: Figtree 400/600/700 at 15 / 14 / 13 / 12 / 11px.

**Spacing:** 4.4 · 8.8 · 13.2 · 17.6 · 26.4 · 35.2px

**Radius:** 8 / 16 / 28px tokens, plus pill (999px) and 36–56px for large containers.

**Shadows**
- sm: 0 1px 2px rgba(46,43,37,.14)
- md: 0 3px 10px rgba(46,43,37,.16)
- lg: 0 12px 32px rgba(46,43,37,.22)

## Assets
- Icons: Lucide (lucide.dev), stroke-width 2.75.
- Fonts: Google Fonts, Caprasimo and Figtree.
- Photos are placeholders (striped blocks). Real assets needed: welcome hero (engine bay), DIY guide step photos, user car photos (from the user's camera).
- Map: Google Maps SDK.

## Files
- `Torque.dc.html` — all screens:
  - Section 2a: screens 08–11
  - Section 1a: iOS screens 01–06
  - Section 1b: Android screen 07
- `styles.css` — Organic design tokens and component classes (`.btn`, `.tag`, `.seg`, `.input`, `.field`, `.card`)
- `support.js` — runtime needed only to view the HTML file

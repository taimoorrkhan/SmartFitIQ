# TODO: SmartFitIQ screens

## Sign-in (Figma section 01)
- [x] Shared components: `PrimaryButton`, `ScreenTitle`, `CodeField`, `Symbol`, `Badge`, `BrandMark`, `BottomBar`, `InputField`, `AuthPanel`
- [x] 01.01 Splash and session check
- [x] 01.02 Sign in with work email
- [x] 01.03 Verify email code
- [ ] Connect `AuthService` to the real backend (debug builds accept any code, release builds refuse all)
- [x] 01.04 Welcome

## Roles: one app, the account's role opens the right home
- [x] Operator app: Home, Participants, Queue tabs; "New participant" starts onboarding
- [x] Employee app: Home, PPE, Scans, Privacy tabs (empty states until there is data)
- [x] Sign out
- [ ] Face ID or passcode when the device is handed back to the operator

## Onboarding (Figma section 02)
- [x] 02.01 Onboarding overview
- [x] 02.02 Personal and employment details
- [x] 02.03 PPE terms
- [x] 02.04 Privacy notice (details below)
- [x] 02.05 Scan consent
- [x] 02.06 Signature and confirmation
- [ ] 02.07 Onboarding receipt (Figma node 7:86)
- [ ] Design what happens after "I don't want to be scanned" (shows a message for now)
- [ ] Save profile details, consent, signature and terms acceptance to the backend (in memory only for now)

# 02.04 Privacy notice screen

Design: https://www.figma.com/design/amtozjFfctpEkMU64am2Po/SmartFitIQ?node-id=3-606

## Setup
- [x] Icons: built-in SF Symbols or our own assets only, nothing downloaded from Figma
- [x] Check the Figma prototype links for Back, Continue and "Read the full privacy notice"
- [x] Add the design's colours to the asset catalog

## Build
- [x] Navigation bar: Back, "Privacy Notice" title
- [x] "Step 3 of 6" badge, headline and subtitle
- [x] Green hero card: "One Single Full-Body Scan", "Zero redo" badge, point cloud density row
- [x] "At a glance" cards
  - [x] What we capture
  - [x] What we keep
  - [x] The 3D scan file ("Auto-Purged" badge)
  - [x] Who sees it ("Never Sold" label)
  - [x] Your rights
- [x] Expandable "Read the full privacy notice" row
- [x] Sticky bottom bar with Continue button
- [x] Show the screen after sign-in

## Verify (needs a Mac with Xcode)
- [ ] Project builds
- [ ] Screen matches Figma in the simulator
- [ ] Large text sizes, VoiceOver and dark mode checked

## Needs your input
- [ ] Approved PPE terms text; the Figma copy makes technical claims that need checking
- [ ] Full privacy notice text (the design only shows the collapsed row)
- [ ] Font: the design uses Inter; use the iOS system font, or bundle Inter?

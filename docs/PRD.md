# GOCAP PRD (Product Requirements Document)

## 1. Product Overview
GOCAP is a premium taxi booking mobile app built with Flutter, focused on fast booking, ride safety, transparent pricing, and a modern high-end UX.

## 2. Product Goals
- Reduce booking completion time to under 20 seconds.
- Deliver reliable ETA and fare estimation with clear transparency.
- Provide enterprise-grade safety controls for riders.
- Increase rider retention via loyalty, wallet, and personalization.

## 3. Target Users
- Daily commuters needing quick and affordable rides.
- Professionals requiring dependable and premium transport.
- Airport and long-distance riders who value scheduling and tracking.

## 4. Feature Scope

### 4.1 Standard Features (MVP)
- User profile dashboard.
- Ride booking (pickup, dropoff, ride class selection).
- Fare estimate and ETA preview.
- Ride confirmation flow.
- Live ride tracking status.
- Trip history with fare and rating details.
- Wallet/payment summary UI.
- Basic ride preferences (quiet ride, child seat, priority pickup).

### 4.2 Advanced Features (Phase 2+)
- AI smart pricing optimization.
- AI route co-pilot for traffic-aware routing.
- Carbon-neutral ride mode and emissions insights.
- Safety toolkit (live share, SOS shortcut, trusted contacts).
- Scheduled rides.
- Loyalty tiers and rewards progression.
- Personalized saved destination shortcuts.

## 5. UX / UI Direction (2025+)
- Premium minimal visual language with bold typography and layered gradients.
- Clear hierarchy: quick booking first, then detailed customization.
- Micro-animations for entry and state transitions.
- Consistent card system and modern rounded components.
- Mobile-first responsiveness for small and large devices.

## 6. App Architecture

### 6.1 Frontend (Flutter)
- Framework: Flutter (Material 3).
- State management: Riverpod (`StateNotifierProvider` + `Provider`).
- Structure: feature-first modular architecture.

### 6.2 Folder Strategy
- `lib/app`: app bootstrap and shell navigation.
- `lib/core`: theme, palette, shared utilities.
- `lib/shared`: reusable models and widgets.
- `lib/features/*`: independent feature modules (`home`, `booking`, `tracking`, `history`, `profile`).

### 6.3 Suggested Scalable Backend (for production rollout)
- API Gateway + auth service + ride orchestration service.
- Real-time channel (WebSocket) for driver location and status updates.
- Pricing service (surge + discounts + smart optimization).
- Payment service integration and ledgering.
- Event bus for analytics, notifications, and safety events.

## 7. Functional Requirements
- FR-1: User can view premium home dashboard with quick actions.
- FR-2: User can edit pickup/dropoff and select a ride class.
- FR-3: User can toggle ride preferences and see fare updates.
- FR-4: User can confirm a ride and receive assigned driver details.
- FR-5: User can track ride progress through ride lifecycle states.
- FR-6: User can view past trip records and aggregate history stats.
- FR-7: User can manage profile-level ride defaults.

## 8. Non-Functional Requirements
- UI interactions should remain smooth at 60 FPS.
- Clean codebase with strict separation of UI and business logic.
- Modular feature isolation to support team scaling.
- Testable controller logic and deterministic state transitions.
- Accessibility-ready color contrast and semantic labels.

## 9. Success Metrics
- Booking funnel completion rate.
- Average time-to-book.
- Ride cancellation rate after booking.
- Weekly active riders and retention.
- Safety feature usage rate.
- NPS / in-app satisfaction rating.

## 10. Release Plan
- Milestone 1: UI foundation + booking + tracking demo states.
- Milestone 2: Real map integration + backend APIs + auth.
- Milestone 3: Payments, notifications, loyalty, and analytics.
- Milestone 4: AI pricing + route intelligence + enterprise hardening.

## 11. Current Implementation Status
Implemented in this codebase:
- Modular Flutter app shell and feature-first structure.
- Premium modern UI screens for Home, Booking, Tracking, History, and Profile.
- Standard feature set UI and logic (booking flow, fare summary, ride status progression).
- Advanced feature toggles and UX patterns (AI pricing, carbon mode, safety indicators).
- Riverpod state management for booking and active ride lifecycle.

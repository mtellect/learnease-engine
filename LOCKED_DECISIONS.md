# Locked Product Decisions (2026-09-17)

## Cycle model
- Q1: N/A — rolling cycles, every enrollment starts its own cycle.
- Q2: ROLLING cycles. No global dates.
- Q3: LOCKED cycles — no add/remove of subjects once a cycle starts.
- Q4: Reschedule-first. Tutor absence/holiday = must reschedule (+1wk grace).
  Student no-notice absence = forfeited. Agent approves reschedules.

## Onboarding (001-003)
- Q5: Demo FREE unconditional. CAC, not revenue.
- Q6: Demo PER SUBJECT, 30 min each (configurable duration).
- Q7: Two-level floor — Platform sets base minimum, Agent sets floor above it,
  sub-agents cannot go below agent floor (discount cap e.g. 10%).
- Q8: YES — parent can request a specific tutor ("I want my son's tutor").
  Fallback to auto-queue if unavailable.
- Q9: Post-demo assessment: full = agent-only; sanitized strengths to parent.

## Tutor assignment & pay
- Q10: Accept/decline 12h cycle / 4h demo. Agent can directly/instantly assign demos.
- Q11: Fixed PER-SESSION rate per subject. Tutor sees earnings drop into wallet
  after EACH completed session (visible, real-time accrual).
- Q12: Earnings are PND — POSTED but NOT withdrawable until the cycle completes.
  Mid-cycle dropout = pro-rata for completed sessions, released at cycle end.
  Agent reassigns; parent gets one reject of replacement.

## Class operations
- Q13: YES — drop-in VISIBLE ("Observer joined") + timestamp-logged.
- Q14: Notification ABSTRACTION layer (channel interface); email + push
  mandatory for POC; SMS provider pluggable, critical-only in POC.
- Q15: Recording retention PLATFORM-CONFIGURED (defaults: demo 30d, cycle 90d).

## Post-class & ratings (recommendations accepted)
- Q16: LATE FLAG + tutor discretion (no hard lockout). Tutor decides to grade or not.
- Q17: RETAKE IS FREE — no retake fee. Re-enroll next cycle at no charge
  (abuse guard: agent approval required; terms e.g. attendance threshold may apply).
- Q18: Aggregates visible both sides; individual raters hidden.

## Wallet & KYC
- Q19: FOUR wallets — Parent (top-up + credit), Agent (receives fees, pays
  tutors + seats), Tutor (accrual → withdraw), Platform (seat revenue).
- Q20: KYC liability shield. Tutor ID + selfie + phone verified before first
  demo; withdrawals always gated on KYC pass. Agent ID + phone. Parent phone + ID.
- Q21: HYBRID withdrawals — auto-approve when KYC ok + no disputes +
  under threshold + agent funded; else manual agent review (48h SLA).

## Seats (recommendations accepted)
- Q22: Active-per-cycle counting.
- Q23: Warn + 7-day grace, then block NEW enrollments only.
- Q24: Free tier perpetual but capped (5 students / 3 tutors) + branding.
- Q25: Free / $10 Starter / $49 Growth / $149 Scale-custom.
- Q26: Downgrades next billing month, grandfathered.

## Curriculum (recommendations accepted)
- Q27: Import/adapt existing syllabus; no from-scratch authoring in POC.
- Q28: Agent owns topic lists; tutors execute per-session plans; tutor-proposed
  topics need one-click agent approval.

## Parent wallet
- Q29: Credit-only in POC. Top-up + agent-issued credit; NO cash-out to bank.

## Acquisition & house agent (locked 2026-09-17)
- Q30: Platform auto-provisions a HOUSE AGENT (first-party tenant). Rationale:
  multi-tenant design ties every decision to an agent; organic users must land
  somewhere. No special-case code paths — house agent behaves like any agent.
- Q31: Attribution: every user carries acquired_via (organic/invite/manual) +
  owning_agent_id. Invite codes override organic cookies within 30-day window.
  Organic parent/tutor auto-attaches to house agent; funnel Steps 1-3 run normally.
- Q32: Transfers: organic parents may transfer to a third-party agent on request;
  takes effect NEXT cycle (current locked cycle finishes under old agent, per Q3).
  Free in POC. Anti-poaching: house agent serves organic arrivals only, never
  solicits agent-attached parents. Tutor multi-tenancy: YES — a tutor can serve
  multiple agents with per-agent pay terms, gated ONLY on availability (no
  exclusivity). Scheduling must prevent double-booking; overlapping offers are
  first-accepted-first-served; each agent sees only its own subject lines/pay.
- Q33: YES — two sub-ledgers under the Platform wallet: `saas` (seat receipts)
  vs `house_agent` (organic cycle fees minus tutor payouts). Every posting tagged
  from day one.
- Q34: House-agent pricing is PLATFORM-CONFIDENTIAL — other agents never see it.
  The house exists to serve free-roamers (no agentID) + platform side-hustle
  margin, not to compete publicly. Default posture: parity with market.
- Q35: House agent holds exactly 1 SEAT for now (shadow-metered at $0).

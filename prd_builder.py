#!/usr/bin/env python3
"""Learnease PRD v5 part1: setup + cover + TOC."""
import sys
from reportlab.lib import colors
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib.units import mm
from reportlab.platypus import (SimpleDocTemplate, Paragraph, Spacer, Table,
    TableStyle, PageBreak, HRFlowable)
from reportlab.platypus.tableofcontents import TableOfContents
from reportlab.lib.colors import HexColor

SRC = sys.argv[1] if len(sys.argv) > 1 else "full"
assert SRC in ("full", "poc")
POC = (SRC == "poc")
OUT = ("/Users/mapps/PlayGround/lms_project/Learnease_Product_Spec_v5.pdf"
       if not POC else
       "/Users/mapps/PlayGround/lms_project/Learnease_POC_Spec_v5.pdf")
TITLE2 = ("Product Specification" if not POC else "POC / MVP Specification")
NAVY = HexColor("#1B2A4A"); TEAL = HexColor("#0E9F8A"); GREY = HexColor("#5B6B82")
WHITE = colors.white
st = getSampleStyleSheet()
sTitle = ParagraphStyle("T", parent=st["Title"], fontSize=28, leading=34, textColor=NAVY, alignment=1)
sTag = ParagraphStyle("Tag", parent=st["Normal"], fontSize=11, leading=15, textColor=TEAL, alignment=1, fontName="Helvetica-Bold")
sSub = ParagraphStyle("Sub", parent=st["Normal"], fontSize=10.5, leading=15, textColor=GREY, alignment=1)
sH1 = ParagraphStyle("CH", parent=st["Heading1"], fontSize=14.5, leading=18, textColor=NAVY, spaceBefore=0, spaceAfter=4, keepWithNext=True)
sH2 = ParagraphStyle("SH", parent=st["Heading2"], fontSize=11, leading=14, textColor=HexColor("#145E55"), spaceBefore=8, spaceAfter=3, keepWithNext=True)
sH3 = ParagraphStyle("SS", parent=st["Heading3"], fontSize=9.8, leading=13, textColor=NAVY, spaceBefore=6, spaceAfter=2, keepWithNext=True, fontName="Helvetica-Bold")
sB = ParagraphStyle("B", parent=st["Normal"], fontSize=9.3, leading=13.4, textColor=HexColor("#243044"))
sPre = ParagraphStyle("Pre", parent=st["Code"], fontSize=8.3, leading=11.4, textColor=HexColor("#243044"), fontName="Courier", leftIndent=10, borderPadding=(6,6,6), backColor=HexColor("#F4F7FA"))
sCell = ParagraphStyle("Cell", parent=sB, fontSize=8.1, leading=10.8)
sCellH = ParagraphStyle("CellH", parent=sCell, textColor=WHITE, fontName="Helvetica-Bold", fontSize=8.4)
sBul = ParagraphStyle("Bul", parent=sB, leftIndent=14, bulletIndent=4, spaceBefore=2)
sCap = ParagraphStyle("Cap", parent=st["Normal"], fontSize=8, leading=11, textColor=GREY, alignment=1)
sOut = ParagraphStyle("Out", parent=sB, textColor=GREY, backColor=HexColor("#F1F4F8"))
sTocH = ParagraphStyle("TocH", parent=st["Heading1"], fontSize=14.5, leading=18, textColor=NAVY, spaceAfter=6)
story = []
def ch(num, title):
    story.append(HRFlowable(width="100%", thickness=0.6, color=HexColor("#D5DEE8"), spaceAfter=8))
    story.append(Paragraph("%s &nbsp; %s" % (num, title), sH1))
    story.append(HRFlowable(width="100%", thickness=1, color=TEAL, spaceAfter=6))
def sec(num, title):
    story.append(Paragraph("%s &nbsp; %s" % (num, title), sH2))
LBL = {"BR": "Business Rule", "UF": "User Flow", "SB": "System Behavior", "EC": "Edge Cases", "PS": "POC Status"}
def bl(kind, text):
    story.append(Paragraph("<b>%s.</b> %s" % (LBL[kind], text), sH3))
def p(t): story.append(Paragraph(t, sB)); story.append(Spacer(1, 2.5))
def pre(t): story.append(Paragraph(t.replace("\n", "<br/>"), sPre)); story.append(Spacer(1, 4))
def po(t): story.append(Paragraph("<b>OUT OF POC</b> — " + t, sOut)); story.append(Spacer(1, 4))
def bullets(items):
    for it in items: story.append(Paragraph(it, sBul, bulletText="\u2022")); story.append(Spacer(1, 1))
    story.append(Spacer(1, 2.5))
def ftable(headers, rows, widths=(12*mm, 50*mm, 105*mm)):
    data = [[Paragraph(hh, sCellH) for hh in headers]] + [[Paragraph(c, sCell) for c in r] for r in rows]
    t = Table(data, repeatRows=1, colWidths=list(widths))
    t.setStyle(TableStyle([("BACKGROUND", (0,0), (-1,0), NAVY),
        ("ROWBACKGROUNDS", (0,1), (-1,-1), [WHITE, HexColor("#F6F9FC")]),
        ("GRID", (0,0), (-1,-1), 0.5, GREY), ("VALIGN", (0,0), (-1,-1), "TOP"),
        ("TOPPADDING", (0,0), (-1,-1), 3), ("BOTTOMPADDING", (0,0), (-1,-1), 3),
        ("LEFTPADDING", (0,0), (-1,-1), 4), ("RIGHTPADDING", (0,0), (-1,-1), 4)]))
    story.append(t); story.append(Spacer(1, 5))
def foot(canvas, doc):
    canvas.saveState()
    if doc.page == 1:
        canvas.setFillColor(TEAL); canvas.rect(0, 0, A4[0], 14*mm, fill=1, stroke=0)
        canvas.setFillColor(WHITE); canvas.setFont("Helvetica", 8)
        canvas.drawCentredString(A4[0]/2, 6*mm, "Confidential  \u2022  Prepared for client review")
    else:
        canvas.setFont("Helvetica", 8); canvas.setFillColor(GREY)
        canvas.drawString(15*mm, 12*mm, "Learnease Learning Platform \u2014 %s  \u2022  Confidential" % TITLE2)
        canvas.drawRightString(195*mm, 12*mm, "Page %d" % doc.page)
    canvas.restoreState()

story.append(Spacer(1, 42*mm))
story.append(Paragraph("Product Specification" if not POC else "POC / MVP Specification", sTag)); story.append(Spacer(1, 4))
story.append(Paragraph("Learnease Learning Platform", sTitle)); story.append(Spacer(1, 3))
story.append(Paragraph(TITLE2, ParagraphStyle("T2", parent=sSub, fontSize=15, textColor=NAVY, fontName="Helvetica-Bold")))
story.append(Spacer(1, 5))
if POC:
    story.append(Paragraph("Same 20 chapters at POC depth. Chapters 16-17 marked out of scope. Locked Q1-Q35.", sSub))
else:
    story.append(Paragraph("A proper PRD: 20 chapters, locked decisions Q1-Q35 as source of truth.", sSub))
story.append(Spacer(1, 8))
story.append(Paragraph("CLIENT reads Business Rule + User Flow + Edge Cases. "
    "DEV reads System Behavior + POC Status. IDs: F0-F6, C1-C4, W1-W4, S1-S6.", sCap))
story.append(PageBreak())
story.append(Paragraph("Table of Contents", sTocH))
story.append(HRFlowable(width="100%", thickness=1, color=TEAL, spaceAfter=8))
_toc = TableOfContents()
_toc.levelStyles = [
    ParagraphStyle("toc0", parent=st["Normal"], fontSize=10, leading=15, leftIndent=0, textColor=NAVY, fontName="Helvetica-Bold"),
    ParagraphStyle("toc1", parent=st["Normal"], fontSize=8.8, leading=12.5, leftIndent=12, textColor=HexColor("#243044"))]
story.append(_toc)
story.append(PageBreak())
# ---- Ch 1-3 ----
ch("1.", "Product Overview")
sec("1.1", "Vision & Scope")
bl("BR", "Learnease is a cycle-based learning ecosystem: agents run teaching businesses on rented seats; "
   "parents buy rolling 4-week locked cycles per child per subject; tutors teach live browser classes and earn "
   "per-session into PND-locked wallets; the Platform earns SaaS rent plus confidential house-agent margin.")
p("Students join from a browser link \u2014 no installs. Reference direction: MeritHub/Lessonspace patterns (education-first whiteboard, layouts, analytics, APIs).")
bl("UF", "Adaeze (parent) > free demo > offer accepted > cycle Sep 17-Oct 14 > live classes > take-homes > "
   "recording replay > tutor Jane paid per session (PND) > withdrawal > free retake offered.")
bl("SB", "Multi-tenant core; cycle commerce; WebRTC classroom; 4-wallet double-entry ledger (source of truth); KYC/settlement; seat billing; notification abstraction.")
bl("EC", "Organic arrival with no agentID > auto-attached to house agent, never left agent-less.")
bl("PS", "POC proves one paid cycle (1 agent, up to 5 tutors, up to 20 students, desktop-first). All else phased.")

ch("2.", "Product Actors & Tenant Model")
sec("2.1", "Tenancy Principle")
bl("BR", "Strictly tenant-based: every decision (pricing, assignment, payout, report) resolves against an "
   "agent tenant \u2014 including the auto-provisioned HOUSE AGENT that owns organic arrivals.")
bl("SB", "Tenant provisioning + isolation; tenant ID on every record; cross-tenant reads denied at query layer; house-tenant seeding at setup.")
bl("EC", "Invite code presented within 30 days overrides organic attribution (agent marketing protected).")
bl("PS", "POC: full tenancy + house seeding live from day one (no special-case code).")
sec("2.2", "Actors & Permissions")
bl("BR", "Platform (operator) > Agent + Sub-agent moderators (scoped, ~10% discount cap) > Parent (pays, "
   "monitors; no private-chat access) > Student (minors never self-register) > Tutor (KYC before any demo; may "
   "serve many agents on availability only).")
bl("UF", "Sub-agent onboarded via invite with scoped parents/tutors; student account appears from ward profile; parent resets credentials.")
bl("SB", "RBAC matrix; approval queues (agent, tutor); ward-to-student provisioning job; per-agent tutor rosters with per-agent rates.")
bl("EC", "KYC fail freezes tutor account (taught sessions held, no withdrawal).")
bl("PS", "POC includes all five actors + sub-agent role (scoped).")
ftable(["Actor", "Joins via", "Gate"],
  [["Agent", "Application > ID+phone > approval > tier+workspace > ToS", "Approval (house pre-approved)"],
   ["Tutor", "Signup > KYC + bank > agent approval", "KYC pass before demo"],
   ["Parent", "Signup/invite > OTP+ID > wards > wallet > policy", "Policy tick-accept"],
   ["Student", "Provisioned from ward profile", "Parent-linked, enrollment-scoped"]],
  widths=(20*mm, 80*mm, 67*mm))

ch("3.", "Acquisition & Onboarding")
sec("3.1", "Organic Acquisition & Attribution")
bl("BR", "Free-roamers (ads/SEO, no agentID) auto-attach to the house agent and run the normal funnel. Every "
   "user carries acquired_via + owning_agent_id. House serves organic only; never poaches.")
bl("UF", "Ads signup > 'Welcome to Learnease Academy' (house) > wards > demo. Invite link > joining agent's brand instead.")
bl("SB", "Attribution capture (UTM/cookie + invite redeem, 30-day override); auto-attach rules; transfer flow (next-cycle dating + log).")
bl("EC", "Parent requests transfer mid-cycle > takes effect next cycle; locked cycle finishes first.")
bl("PS", "POC: house attach + attribution + manual transfers live.")
sec("3.2", "Demo Funnel (Steps 1-3)")
bl("BR", "Step 1: free 30-min recorded demo per subject (max 3/child); parent may request a tutor else ranked "
   "auto-queue; agent direct-assign anytime; tutor assessment dual-visibility (full to agent, strengths to "
   "parent). Step 2: agent/sub-agent discovery + policy tick-accept gate; 12h/4h accept windows. Step 3: "
   "callback or offer/counter-offer to floor (platform base > agent floor > sub-agent cap); acceptance creates enrollment.")
bl("UF", "Adaeze picks Maths for Kid 1 > Jane teaches recorded demo > sanitized strengths shown > discovery call > offer $X > accept > pay > cycle starts.")
bl("SB", "F0-F6: picker, scheduler, ranking (subject+availability+rating+fairness), expiries + cascade + override, recorded room, forms, offer builder + thread + callback queue, enrollment + payment link, conversion tracking.")
bl("EC", "Requested tutor unavailable > fallback queue + parent notified. Demo no-show > one free rebook, then agent review.")
bl("PS", "POC: full funnel at defined depths (single gateway, email+push).")
# ---- Ch 4 ----
ch("4.", "Cycles & Enrollment")
sec("4.1", "Rolling Cycle Model")
bl("BR", "Each student enrolls into a rolling 4-week cycle (configurable length). There are no global term dates.")
bl("UF", "Adaeze pays for Kid 1 on Sep 17 > Kid 1's cycle runs Sep 17-Oct 14 regardless of other families.")
bl("SB", "Cycle states (create/active/complete/retake); rolling start = enrollment activation date; configurable length setting.")
bl("EC", "Payment succeeds but activation fails > enrollment held in 'pending', auto-retry + agent alert; never charge without activation.")
bl("PS", "POC: fixed 4-week cycles; configurable length = full release.")
sec("4.2", "Subject Lines")
bl("BR", "Each subject in a cycle is its own line with tutor + days/week + sessions (classes/week x 4).")
bl("UF", "Kid 1: Maths (Jane, 2x/week, 8 sessions) + English (David, 1x/week, 4 sessions) \u2014 different tutors, different days.")
bl("SB", "Subject-line records (subject, tutor, days/week, session count, tutor rate, parent price component); session generator expands timetable.")
bl("EC", "Tutor assigned to a line drops out pre-start > line returns to queue; parent notified of new tutor.")
bl("PS", "POC: multi-subject lines live.")
pre("Child: John\nCycle:\nSep 17 > Oct 14\nSubjects:\n|-- Mathematics\n|     Tutor: Jane\n|     2 sessions/week\n|     8 sessions\n|\n|-- English\n      Tutor: David\n      1 session/week\n      4 sessions")
sec("4.3", "Enrollment")
bl("BR", "Acceptance of the Step-3 offer creates enrollment(s) and moves cycle fees parent wallet > agent wallet.")
bl("UF", "Adaeze accepts $X offer > top-up deducted > 'Cycle active' + timetable + class links appear.")
bl("SB", "Enrollment records per child per cycle; atomic fee transfer; receipt + enrollment confirmation events.")
bl("EC", "Insufficient wallet balance at accept > top-up prompt; offer held 48h then expires.")
bl("PS", "POC: single gateway, receipts mandatory.")
sec("4.4", "Cycle Locking")
bl("BR", "Subjects cannot be added or removed during an active cycle.")
bl("SB", "Lock enforcement at API + UI; mid-cycle change attempts rejected with 'available next cycle' message.")
bl("EC", "Parent insists > agent issues goodwill credit to parent wallet (usable next cycle), never edits locked cycle.")
bl("PS", "POC: hard lock, no exceptions in code.")
sec("4.5", "Rescheduling")
bl("BR", "Tutor absence/holiday MUST be rescheduled (+1-week grace extension); agent approves every reschedule.")
bl("UF", "Jane sick Monday > proposes Wednesday > agent approves > parent + student notified.")
bl("SB", "Reschedule workflow (request > approve > new slot); grace-extension on cycle end date; notification fan-out.")
bl("EC", "No slot found in window > session converts to parent-wallet credit; agent decides, logged.")
bl("PS", "POC: agent-approved manual flow (no auto-reschedule engine).")
sec("4.6", "Absence Rules")
bl("BR", "Student absence with adequate notice = reschedulable; no-notice absence forfeits the session.")
bl("SB", "Notice threshold setting (e.g. 6h); attendance status drives eligibility check.")
bl("EC", "Disputed no-show (student claims joined) > attendance log (join/leave timestamps) is source of truth; agent adjudicates.")
bl("PS", "POC: threshold configurable; adjudication manual.")
sec("4.7", "Retakes")
bl("BR", "Completed cycles retake FREE (no retake fee); agent approval required; attendance terms may apply.")
bl("UF", "Kid 1 finishes Maths > 'Retake free' offered > same tutor default > next cycle starts on approval.")
bl("SB", "Free-retake flow (eligibility check + approval gate + new cycle clone).")
bl("EC", "Abuse pattern (repeated retakes, low attendance) > agent may decline; recommended term: one free per subject, further at 50%.")
bl("PS", "POC: free retake live; abuse terms = open decision 24.")
sec("4.8", "Cycle Completion")
bl("BR", "Cycle completes when all sessions are done/forfeited/credited or grace expires; PND earnings unlock; retake offered; ratings requested.")
bl("SB", "Completion job (close sessions, unlock PND posted>releasable, trigger settlement eligibility, fire retake + rating events); cycle dashboard (sessions left, attendance %, take-home %).")
bl("EC", "Sessions still open past grace > auto-close as forfeited/credited per rules; agent override logged.")
bl("PS", "POC: completion job + dashboard live.")
# ---- Ch 5-6 ----
ch("5.", "Tutor Management")
sec("5.1", "Recruitment & Approval")
bl("BR", "Tutors register (subjects, availability, rates) > KYC pass before any demo > bank capture (name = ID) > agent approval > demo-eligible flag. Invited or open applicants.")
bl("SB", "Signup + profile builder; KYC pipeline with hard gate; payout-details + name-match; per-agent approval queue; availability calendar; eligibility flag for the queue.")
bl("EC", "KYC fail > frozen account; taught sessions held; appeal via re-upload.")
bl("PS", "POC: full flow with one KYC vendor stub.")
sec("5.2", "Assignment Queue")
bl("BR", "Ranked auto-queue (subject + availability + rating + cycles + fairness); agent direct-assign wins; parent may request a tutor with queue fallback. Accept/Decline 12h (4h demos), cascade on expiry.")
bl("UF", "Maths 2x/week > Jane top-ranked > offer $Y/session > accepts in 2h > 8 sessions generated.")
bl("SB", "Ranking service; offer cards + timers + cascade + override view; conversion tracking (demo>enrollment %).")
bl("EC", "All ranked tutors decline > agent notified; line escalated; parent offered waitlist or refund-credit.")
bl("PS", "POC: transparent boring ranking (no ML).")
sec("5.3", "Multi-Agent Service")
bl("BR", "Tutors serve many agents gated ONLY on availability \u2014 no exclusivity. First-accepted wins overlaps; each agent sees only its own lines/pay.")
bl("SB", "Single tutor calendar; double-book prevention; overlapping-offer expiry; per-agent data isolation.")
bl("EC", "Double-accept race > first write wins; loser notified + re-queued automatically.")
bl("PS", "POC: multi-tenancy live.")
sec("5.4", "Compensation & PND")
bl("BR", "Fixed per-session rate per subject. Posting after EACH completed session, visible to tutor, PND-locked to cycle end (incl. dropout pro-rata). This rule touches sessions, cycles, ledger, withdrawals and replacement \u2014 it is the financial spine, not a wallet footnote.")
bl("UF", "Session 1 done > Jane sees +$Y 'posted (locked to Oct 14)' > cycle ends > 'available' > withdraws.")
bl("SB", "Accrual engine (sessions x rate); PND state machine (posted>releasable>withdrawable); dropout pro-rata calculator; reassignment flow (one parent reject).")
bl("EC", "Session disputed (not taught?) > posting held in 'contested'; agent adjudicates; loser side adjusted with audit entry.")
bl("PS", "POC: PND + settlement run live; hybrid withdrawal rules in ch.8/14.")
sec("5.5", "Replacement")
bl("BR", "Mid-cycle dropout: completed sessions PND-paid at cycle end; agent reassigns; parent gets one reject of the replacement.")
bl("SB", "Reassignment flow preserving history (attendance, take-homes carry to new tutor).")
bl("EC", "Parent rejects twice > agent call scheduled; cycle paused, not cancelled.")
bl("PS", "POC: manual reassignment.")

ch("6.", "Live Classroom")
sec("6.1", "Room & Media")
bl("BR", "Browser rooms, no installs (C1): video/audio + layouts, participant roster, mute controls.")
bl("UF", "Kid clicks class link > camera/mic check > joins > sees Jane + board.")
bl("SB", "WebRTC via proven provider (Daily/Agora/Twilio); troubleshooting tips surface.")
bl("EC", "Media failure mid-class > auto-reconnect + low-bandwidth mode; session marked 'degraded' for agent review.")
bl("PS", "POC: core media + layouts; provider choice = open decision.")
sec("6.2", "Presenting & Whiteboard")
bl("BR", "Teacher screen share (student share off by default); single-page whiteboard: pen, eraser, text, shapes (C2).")
bl("SB", "Share controls; canvas service; permission flags.")
bl("EC", "Share crashes > fallback to upload-and-annotate (PDF/slide) without leaving room.")
bl("PS", "POC: single page. Multi-page, templates, LaTeX/code tools = Phase 2.")
sec("6.3", "Chat & Controls")
bl("BR", "Group chat with moderation on/off (no DMs POC); controls: mute/remove, disable camera, lock room, end lesson.")
bl("SB", "Chat service + moderation flag; control RPCs with audit entries.")
bl("EC", "Disruptive student > remove + rejoin requires agent approval; incident logged.")
bl("PS", "POC: as specified.")
sec("6.4", "Recording & Attendance")
bl("BR", "Every lesson recorded (record > process > replay); auto-attendance Present/Late/Absent/Left-early; retention platform-set (~30d demo / ~90d cycle).")
bl("UF", "Lesson ends > 'recording processing' > parent notified when ready > replay from cycle page.")
bl("SB", "Recording pipeline + storage lifecycle; attendance service (join/leave).")
bl("EC", "Recording fails > session flagged 'no-recording'; agent may credit one session; tutor not penalized for platform fault.")
bl("PS", "POC: full pipeline, one storage backend.")
sec("6.5", "Drop-in Observation")
bl("BR", "Parents/agents may observe live sessions \u2014 always VISIBLE ('Observer joined') + timestamp-logged. Covert observation is never built.")
bl("SB", "Observer role (no mic/cam by default); observer join/leave log.")
bl("EC", "Observer disrupts (unmutes) > auto re-muted + warning; repeat > kicked to lobby, agent notified.")
bl("PS", "POC: visible drop-in live.")
# ---- Ch 7-8 ----
ch("7.", "Learning & Assessment")
sec("7.1", "Take-Home Work")
bl("BR", "Session-linked take-homes with due dates (C3). Theory: PDF/image upload, tutor grades at discretion, LATE flag, no lockout. Objective: a/b/c/d/e builder, auto-graded. Feedback to student/parent; completion rolls to subject line + cycle %.")
bl("UF", "Session 3 Maths > 5 objectives (auto 4/5) + 1 theory upload > theory LATE 1 day > Jane grades anyway > feedback to Adaeze.")
bl("SB", "Take-home module (builder, uploads, auto-grader, LATE badge, feedback return, rollups).")
bl("EC", "Upload corrupt/unreadable > student asked to resubmit; due-date clock pauses once (goodwill), then LATE applies.")
bl("PS", "POC: full take-home. Question banks + reuse = Phase 2.")
sec("7.2", "Class & Cycle Ratings")
bl("BR", "Parents/students rate each class and each cycle; aggregates visible both sides; individual raters hidden; feeds tutor rank (C4-part).")
bl("SB", "Ratings with aggregate rollups into assignment ranking.")
bl("EC", "Rating abuse (1-star spam) > agent moderation queue; outlier pattern flagged.")
bl("PS", "POC: ratings live.")
sec("7.3", "Progress Tracking")
bl("BR", "Cycle dashboard per child: sessions done/left, attendance %, take-home completion %, grades; parent + tutor + agent views.")
bl("SB", "Progress aggregator over sessions/attendance/take-homes.")
bl("EC", "Data missing (recording failed) > show 'unavailable', never zero-fill.")
bl("PS", "POC: cycle-level progress. Program-level analytics = Phase 2.")

ch("8.", "Wallets & Financial System")
sec("8.1", "Four-Wallet Ledger")
bl("BR", "Double-entry ledgers; platform never holds parent/tutor funds in POC (W1). Parent: top-up + goodwill credit, credit-only, no cash-out. Agent: receives cycle fees, pays withdrawals + seats. Tutor: per-session accrual, PND to cycle end. Platform: saas vs house_agent sub-ledgers, source-tagged day one.")
bl("UF", "Adaeze tops $100 > $60 cycle moves Parent>Agent > Jane +$Y posts PND each session > cycle ends > withdraws.")
bl("SB", "Ledger service (top-up, charge, accrual, PND lock/unlock, withdrawal, seat charge); single-gateway top-up + receipts; atomic parent>agent transfer; audit trail. Ledger is the money truth; wallets are projections.")
bl("EC", "Double-charge (gateway retry) > idempotency keys; duplicate posting auto-reversed with alert.")
bl("PS", "POC: full ledger at defined depth.")
pre("Parent wallet > cycle fee > Agent wallet > tutor PND > withdrawal > bank\nAgent wallet > seat subscription > Platform wallet (saas)\nHouse cycle margin > Platform wallet (house_agent)")
sec("8.2", "PND Lifecycle (cross-cutting rule)")
bl("BR", "PND is the spine: session done > posted (visible, locked) > cycle completion > releasable > withdrawable. Affects sessions (posting trigger), cycles (unlock event), ledger (state), withdrawals (eligibility), replacement (pro-rata).")
bl("SB", "PND state machine + settlement run; contested-hold state for disputes.")
bl("EC", "Cycle never completes (abandoned) > 30-day auto-settle: release earned PND, credit unspent parent fees, agent notified.")
bl("PS", "POC: full lifecycle + auto-settle guard.")
sec("8.3", "Withdrawals")
bl("BR", "Hybrid (W2): AUTO when KYC ok + no disputes + under threshold + agent funded; else 48h manual agent review.")
bl("UF", "Jane requests $8Y > clean > instant approve > bank receipt. Flagged > 'under review (48h)' + reason shown.")
bl("SB", "Withdrawal engine + auto-rules + manual queue + SLA tracking + status events.")
bl("EC", "Agent wallet underfunded at approval > withdrawal queued 'awaiting agent funds'; agent alerted; tutor shown honest status.")
bl("PS", "POC: hybrid live (manual queue first, auto-rules second OK).")
# ---- Ch 9-11 ----
ch("9.", "Agent & SaaS Management")
sec("9.1", "Seat Tiers & Billing")
bl("BR", "Agents rent capacity (W4-part): Free (0-5 students / 0-3 tutors, capped + branded), Starter $10 "
   "(6-20 / 0-5), Growth $49 (21-100 / 6-20), Scale $149/custom (101+ / 21+). Active-per-cycle counting, never "
   "lifetime. Over-limit: warn + 7-day grace, then block NEW enrollments only. Downgrades next month, "
   "grandfathered. House agent = 1 shadow seat ($0, tracked).")
bl("UF", "Bright Academy hits 21 students > warn banner day 1 > grace countdown > upgrade to Growth or new enrolls pause (classes continue).")
bl("SB", "Seat metering (cycle-active counters); tier billing vs agent wallet; overage detector (banner, timer, block); upgrade/downgrade flows; free-tier enforcement; shadow 1-seat row.")
bl("EC", "Downgrade while over new cap > grandfathered to month end; then block-new until compliant.")
bl("PS", "POC: full seat engine at defined tiers.")
ftable(["Tier", "Students", "Tutors", "Price/mo"],
  [["Free", "0-5", "0-3", "Free (capped, branded)"],
   ["Starter", "6-20", "0-5", "$10"],
   ["Growth", "21-100", "6-20", "$49"],
   ["Scale", "101+", "21+", "$149 / custom"],
   ["House", "n/a", "n/a", "1 seat, $0 shadow"]],
  widths=(28*mm, 32*mm, 32*mm, 75*mm))
sec("9.2", "Platform Revenue Model")
bl("BR", "Two hustles, separate books: (1) SaaS rent from seats; (2) confidential house-agent teaching margin "
   "from free-roamers. Other agents never see house pricing or figures.")
bl("SB", "Revenue dashboard split saas vs house_agent; house figures platform-role only.")
bl("EC", "Agent alleges undercutting > platform shows policy (parity posture) without revealing house prices.")
bl("PS", "POC: dual-ledger tagging live.")

ch("10.", "Notifications & Communication")
sec("10.1", "Channel Strategy")
bl("BR", "Abstraction layer (W4-part): email + push mandatory POC; SMS stubbed, critical-only (class-starting + OTP). Transactional events cannot be muted.")
bl("UF", "Session Mon 10:00 > reminders Sun 10:00 (email) + Mon 09:30 (push). Withdrawal approved > push + email receipt.")
bl("SB", "Notification service (channel interface); event registry (demo, offer, payment, cycle, reminders, recording, take-home, accept/decline, withdrawal); scheduler jobs; delivery log + retry.")
bl("EC", "Push token expired > fallback to email; both fail > agent dashboard alert (no silent loss).")
bl("PS", "POC: email + push live; SMS adapter stub. Full SMS = Phase 3.")
sec("10.2", "Moderated Messaging")
bl("BR", "Classroom group chat only in POC; teacher-parent-organization messaging moderated per org policy; parent never sees private chats.")
bl("SB", "Chat service with role policies; broadcast tool for agents.")
bl("EC", "Reported message > hidden pending agent review; reporter notified of outcome.")
bl("PS", "POC: classroom chat + broadcasts. DMs = later.")

ch("11.", "Curriculum")
sec("11.1", "Topic Lists & Plans")
bl("BR", "Import/adapt dominant syllabus into per-subject topic lists (no from-scratch authoring POC). Agent owns lists; tutors file per-session plans (topic + materials + take-home); tutor proposals need one-click approval; coverage % = QA.")
bl("UF", "Maths > [Algebra > Fractions...] > Jane plans 'Fractions intro + worksheet + 5 objectives' > coverage 25%.")
bl("SB", "Importer (subject>topics>levels); topic editor; session-plan form; approval queue; coverage report.")
bl("EC", "Tutor teaches off-list (emergency) > plan flagged 'unlisted'; agent retro-approves or counsels.")
bl("PS", "POC: import + plans + coverage. Banks/reuse = Phase 2.")
# ---- Ch 12-14 ----
ch("12.", "Administration")
sec("12.1", "Consoles & Permissions")
bl("BR", "Platform console (agents, tiers, floors, settings, audit) + agent console (users, cycles, classes, payments, payouts, content, reports) with scoped sub-agent permissions.")
bl("SB", "Admin CRUD + approval queues + reports; RBAC matrix; platform settings (cycle length, demo duration, retention, floors, thresholds).")
bl("EC", "Sub-agent attempts above-authority discount > blocked with 'requires agent approval' + request routed.")
bl("PS", "POC: both consoles at defined scope.")

ch("13.", "Reporting & Analytics")
sec("13.1", "Role Reports")
bl("BR", "Tutor: sessions, attendance, take-homes, earnings, conversion %. Agent: enrollments, revenue, payouts, seats, tutor leaderboard. Platform: agents, users, cycles, saas vs house_agent revenue. Parent: child progress, attendance, grades, payments.")
bl("SB", "Report queries per role; seat/revenue counters; CSV export POC.")
bl("EC", "House figures requested by agent role > denied (platform-only); audit the attempt.")
bl("PS", "POC: role reports + CSV. Depth dashboards = Phase 2; warehouse = Phase 4.")

ch("14.", "Security & KYC")
sec("14.1", "KYC Shield")
bl("BR", "Tutor gov-ID + selfie + phone BEFORE first demo (liability from minute one with minors); agent ID + phone; parent phone + ID; bank name = ID; logs for lawful requests (W3).")
bl("UF", "Jane uploads ID + selfie > passes in hours > 'verified, can teach demos' > bank added > name matches > withdrawals enabled at cycle end.")
bl("SB", "KYC pipeline (upload, liveness, OTP, vendor result, gates); bank capture + name-match; compliance log (ID hash, timestamps, IP/device) + ToS consent.")
bl("EC", "ID expires mid-cycle > tutor flagged 're-verify in 14 days'; withdrawals paused, teaching continues; lapse > frozen.")
bl("PS", "POC: full shield with one vendor stub.")
sec("14.2", "Platform Safety")
bl("BR", "Secure auth; tenant isolation; encrypted comms + storage; session management; audit logs; minimal child data; visible-only drop-in; no covert observation ever.")
bl("SB", "Auth (OTP, reset); isolation enforcement; audit-log writer + viewer; retention enforcement; vendor DPAs.")
bl("EC", "Suspected misconduct report > account frozen within hours; evidence pack (logs, recordings metadata) exportable for lawful request.")
bl("PS", "POC: baseline live; reviews logged.")
# ---- Ch 15-17 ----
ch("15.", "POC Scope")
sec("15.1", "Demo-Day Proofs (S1-S6)")
bl("BR", "One pilot agent (house counts), up to 5 tutors, up to 20 students, desktop-first web. Pass/fail: S1 "
   "free per-subject demo taught + recorded, assessment filed; S2 offer accepted + cycle paid (parent>agent); S3 "
   "live classes hold (2+ sessions, 5+ participants); S4 take-home set>submitted>graded (theory + objective); S5 "
   "earnings accrue live, PND-visible; S6 hybrid withdrawal + free retake work.")
bl("SB", "Scope IDs F0-F6 + C1-C4 + W1-W4 in tickets/branches/tests. Acceptance table:")
ftable(["ID", "Scope group", "Acceptance proof"],
  [["F0-F6", "Onboarding + funnel + cycles", "Demo > offer > paid locked cycle, sessions generated"],
   ["C1-C4", "Classroom + take-home", "Live room + replay + graded take-home + drop-in log"],
   ["W1-W4", "Money + seats + KYC + notifs", "Top-up > fee > PND accrual > hybrid withdrawal, KYC-gated"],
   ["S1-S6", "Demo-day criteria", "All six proofs on pilot data"]],
  widths=(18*mm, 60*mm, 89*mm))
sec("15.2", "Build Order & Risks")
bl("BR", "Sprint 1: auth/KYC-lite + funnel + ledger. Sprint 2: classroom. Sprint 3: take-home + PND + seats. "
   "Sprint 4: withdrawals + retake + hardening + demo day.")
bl("EC", "Risks: live-media reliability > proven WebRTC provider (no custom media servers); payment trust > one "
   "sandbox-tested gateway + receipts; scope creep > freeze at kickoff, backlog with sign-off.")
bl("PS", "POC IS this chapter.")

if POC:
    ch("16.", "Full Release Scope")
    po("Everything in chapters 1-14 at full depth (configurable cycles, banks, dashboards, parent portal, board tools, self-booking). See Product Specification v5.")
    ch("17.", "Future Roadmap")
    po("Phase 3 business/marketplace + Phase 4 intelligence. See Product Specification v5.")
else:
    ch("16.", "Full Release Scope")
    sec("16.1", "Business Rule")
    bl("BR", "Post-POC hardening to full release: configurable cycle lengths; quiz/exam engine + banks + reuse; "
       "attendance reports; progress dashboards (all roles); materials library + in-lesson drawer; parent portal; "
       "subject board tools (LaTeX/graph, code); self-booking; advanced payouts/billing; subscriptions + discounts; reviews.")
    bl("SB", "Quiz service + bank schema; reporting layer; library service; parent-portal views; board extensions; booking; subscription billing; promo service.")
    bl("PS", "Full release = Phase 2 + business depth (ch.17 marketplace excluded).")
    ch("17.", "Future Roadmap")
    sec("17.1", "Phase 3 — Business & Marketplace")
    bl("BR", "Teacher marketplace (own courses/pricing/profiles/ratings/private lessons/revenue share); leaderboards; mobile apps; breakouts; full SMS.")
    bl("PS", "Future.")
    sec("17.2", "Phase 4 — Intelligence")
    bl("BR", "AI tutoring + study assistant; AI summaries; AI-generated quizzes/assignments; auto-grading; recommendations; advanced analytics. Proctoring optional.")
    bl("PS", "Future, flagged services.")
# ---- Ch 18-20 + build ----
ch("18.", "Technical Architecture")
sec("18.1", "Service Map")
bl("BR", "POC pragmatism: proven WebRTC provider, single gateway, channel-abstracted notifications, modular monolith, ledger as financial truth.")
bl("SB", "Services: cycle | funnel | classroom-gw | ledger | kyc | seats | notify; postgres + object storage; provider adapters (webrtc, gateway, sms, kyc-vendor); job runner (reminders, settlement, retention); staging mirror.")
bl("EC", "Provider outage > classroom-gw degrades to 'recordings + take-homes only' mode; cycles continue async; status page + agent notice.")
bl("PS", "POC: monolith + adapters. Micro-split only on measured pain.")
pre("web app > api (auth/tenancy) > services:\n  cycle | funnel | classroom-gw | ledger | kyc | seats | notify\n  > postgres + object storage")

ch("19.", "Glossary")
ftable(["Term", "Meaning"],
  [["Cycle", "4-week rolling locked paid period; sessions = classes/week x 4"],
   ["PND", "Posted-not-withdrawable: tutor earnings locked till cycle end (the spine)"],
   ["Seat", "Agent tier billed monthly (Free/$10/$49/$149; house = 1 x $0)"],
   ["House agent", "Platform tenant for free-roamers; confidential pricing"],
   ["Sub-agent", "Scoped moderator + discount cap"],
   ["Take-home", "Theory (upload, tutor-graded) or objective (a-e, auto)"],
   ["Subject line", "One subject in a cycle: tutor + days + sessions + rates"],
   ["Free-roamer", "Organic arrival, no agentID; auto-attached to house"]],
  widths=(30*mm, 137*mm))

ch("20.", "Open Decisions")
sec("20.1", "Confirmations Needed")
bl("BR", "Recommendations shown; answers update the decision log + affected chapters:")
bullets([
  "Retake terms: one free per subject, further 50%? (recommended) vs unlimited.",
  "Gateway choice: which single provider for POC?",
  "WebRTC provider: Daily vs Agora vs Twilio.",
  "Syllabus import source: which curriculum/board first?",
  "House-agent staffing vs organic waitlist for POC?",
  "Growth/Scale prices ($49/$149) vs local purchasing power.",
  "SMS full rollout: pass cost to tiers vs absorb? (post-POC)"])
bl("SB", "Decision log updated per answer; affected chapters regenerated; scope IDs unchanged.")

story.append(Spacer(1, 6))
story.append(Paragraph("Learnease — locked Q1-Q35, 17 Sep 2026. Refs: merithub.com, thelessonspace.com/features. "
    "IDs F0-F6, C1-C4, W1-W4, S1-S6 stable across tickets and tests.", sCap))

def _build():
    class TDoc(SimpleDocTemplate):
        def afterFlowable(self, flowable):
            if isinstance(flowable, Paragraph) and flowable.style in (sH1, sH2):
                lvl = 0 if flowable.style is sH1 else 1
                self.notify("TOCEntry", (lvl, flowable.getPlainText(), self.page))
    doc = TDoc(OUT, pagesize=A4, leftMargin=15*mm, rightMargin=15*mm,
               topMargin=16*mm, bottomMargin=16*mm,
               title="Learnease \u2014 " + TITLE2, author="Learnease")
    doc.multiBuild(story, onFirstPage=foot, onLaterPages=foot)
    print("OK", OUT)
_build()

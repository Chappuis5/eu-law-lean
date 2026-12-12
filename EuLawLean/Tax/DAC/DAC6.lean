import EuLawLean.Time.Reg1182_71

/-!
# Directive 2011/16/EU (DAC) as amended by Directive (EU) 2018/822 (DAC6): reportable
# cross-border arrangements, Art. 3(18)-(25), Art. 8ab and Annex IV

Source: consolidated text 02011L0016-20260101 (in force on 10 December 2026; the later
consolidation 02011L0016-20300101 only adds the DAC9 and TIN provisions applicable from 2028 and
2030 to Arts. 25 and 27c, not Art. 8ab or Annex IV),
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02011L0016-20260101>. Amending acts:
DAC2 2014/107/EU (CRS), DAC6 (EU) 2018/822, DAC7 (EU) 2021/514, DAC8 (EU) 2023/2226,
DAC9 (EU) 2025/872.

* Art. 3(18): a cross-border arrangement concerns more than one Member State, or a Member State
  and a third country, and meets at least one of conditions (a) to (e).
* Art. 3(19): it is reportable if it contains at least one hallmark of Annex IV.
* Annex IV, Part I: hallmarks of category A, category B and points C.1(b)(i), (c) and (d) count
  only if the main benefit test is met. All other hallmarks (C.1(a), C.1(b)(ii), C.2-C.4, D, E)
  count without it.
* Art. 8ab(1) first subparagraph: intermediaries file within 30 days beginning (a) on the day
  after the arrangement is made available for implementation, (b) on the day after it is ready for
  implementation, or (c) when the first step in its implementation has been made, whichever
  occurs first.
* Art. 8ab(1) second subparagraph: service providers (Art. 3(21) second subparagraph) file within
  30 days beginning on the day after they provided aid, assistance or advice.
* Art. 8ab(2): marketable arrangements: a periodic report every 3 months.
* Art. 8ab(5) as replaced by DAC8 (applicable from 1 January 2026): a Member State may grant a
  waiver where reporting would breach legal professional privilege; the waived intermediary
  notifies without delay its client (Art. 3(31)), if that client is an intermediary, or else the
  client that is the relevant taxpayer.
* Art. 8ab(6): where there is no intermediary, or the intermediary notifies a waiver, the
  obligation lies with the other notified intermediary or, if none, with the relevant taxpayer.
* Art. 8ab(7): the relevant taxpayer files within 30 days with the same three triggers, in
  relation to that taxpayer.
* Art. 8ab(9): where there are several intermediaries, all of them file.

## Case law

* C-694/20 Orde van Vlaamse Balies and Others, 8 December 2022 (Grand Chamber),
  ECLI:EU:C:2022:963: Art. 8ab(5) (DAC6 wording) is invalid in the light of Art. 7 of the
  Charter in so far as its application requires a lawyer acting as intermediary, exempt on
  account of legal professional privilege, to notify without delay any other intermediary who is
  not his or her client of that intermediary's reporting obligations.
* C-623/22 Belgian Association of Tax Lawyers and Others, 29 July 2024 (Second Chamber),
  ECLI:EU:C:2024:639: no factor affecting the validity of DAC6 in the light of equal treatment
  (Arts. 20, 21 Charter), legal certainty, legality in criminal matters (Art. 49(1)) and private
  life (Art. 7), the 30-day starting points included; but the invalidity declared in C-694/20
  applies only to persons practising under a professional title of Art. 1(2)(a) of
  Directive 98/5/EC (lawyers), not to other professionals bound by a privilege under national law.
  Para. 85: the period of a service provider begins on the day after it completed its aid,
  assistance or advice and, at the latest, on the day defined by the first subparagraph of
  Art. 8ab(1), in so far as it is aware of it.
* DAC8 (recital 9) amended Art. 8ab(5) to follow C-694/20: from 1 January 2026 no waived
  intermediary, lawyer or not, notifies a non-client intermediary. `Regime` keeps the three
  successive states of the law.

## The 30 days

The period's start day is computed as a day number. "Beginning on the day after" X: the first day
is X + 1 and the 30th, last, day is X + 30. Trigger (c) reads "beginning ... when the first step
... has been made", without "the day after": read literally, the first step's day is day 1 and the
last day is step + 29 (`FirstStepReading.literal`). Most transpositions (and Reg 1182/71
Art. 3(1), under which the day of the event does not count) give step + 30
(`FirstStepReading.dayAfter`). With `dayAfter`, the last day is the earliest trigger + 30
(`lastDay_dayAfter`).

Regulation 1182/71 binds the computation of time limits in Council acts, but the obligation of an
intermediary arises from the national transposition, and national procedural rules decide whether
a period ending on a Saturday, Sunday or holiday is extended (for example Germany, § 108(3) AO,
extends; others count calendar days only). `lastDay` is the unextended last day;
`deadline1182` applies Reg 1182/71 Arts. 3(4) and 3(5) with a list of holidays, for a Member
State whose law follows it.

Assumptions:
* Hallmark facts and the main benefit test are inputs (assessments), except hallmark C.1, which
  is derived from the payments. Part I third paragraph (the C.1(b)(i), (c), (d) conditions alone
  cannot establish the main benefit) bears on how `mainBenefit` is assessed, not modelled.
* C.1(c) and (d) refer to "the jurisdiction where the recipient is resident", so they require a
  resident recipient, as (b) does.
* After C-694/20 and before DAC8, a waived lawyer notifies the other intermediaries that are its
  clients, and the relevant taxpayer if there is no other intermediary (the residue of the DAC6
  wording). A waived non-lawyer stays under the DAC6 wording (C-623/22, point 3 of the operative
  part).
* For a service provider, awareness of the first-subparagraph triggers is assumed (C-623/22,
  para. 85).

Not modelled: the associated-enterprise test (Art. 3(23)) and the content of hallmarks other than
C.1, which are facts; Art. 8ab(3), (4), (7) second subparagraph, (8), (10) (which Member State,
which taxpayer); the proof-of-filing exemptions (8ab(4), (8), (9) second subparagraph, (10));
annual use reports (8ab(11)); the transitional reporting by 31 August 2020 (8ab(12)); the
exchange between authorities (8ab(13)-(18)); penalties (Art. 25a).
-/

namespace EuLaw.Tax.DAC.DAC6

open EuLaw.Time

/-! ## Hallmarks (Annex IV) -/

/-- The hallmarks of Annex IV, Part II. -/
inductive Hallmark where
  /-- A.1 confidentiality condition. -/
  | A1
  /-- A.2(a) fee fixed by reference to the amount of the tax advantage. -/
  | A2a
  /-- A.2(b) fee contingent on a tax advantage being derived. -/
  | A2b
  /-- A.3 substantially standardised documentation or structure. -/
  | A3
  /-- B.1 acquisition of a loss-making company to use its losses. -/
  | B1
  /-- B.2 conversion of income into lower-taxed categories. -/
  | B2
  /-- B.3 circular transactions, round-tripping of funds. -/
  | B3
  /-- C.1(a) deductible payment to a recipient not resident for tax purposes anywhere. -/
  | C1a
  /-- C.1(b)(i) recipient resident where there is no, zero or almost zero corporate tax. -/
  | C1bi
  /-- C.1(b)(ii) recipient resident in a listed non-cooperative jurisdiction. -/
  | C1bii
  /-- C.1(c) payment fully exempt where the recipient is resident. -/
  | C1c
  /-- C.1(d) payment under a preferential regime where the recipient is resident. -/
  | C1d
  /-- C.2 same depreciation deducted in more than one jurisdiction. -/
  | C2
  /-- C.3 double-taxation relief for the same item claimed in more than one jurisdiction. -/
  | C3
  /-- C.4 asset transfer with a material difference in the consideration. -/
  | C4
  /-- D.1 undermining the automatic exchange of financial account information. -/
  | D1
  /-- D.2 non-transparent beneficial ownership chain. -/
  | D2
  /-- E.1 unilateral safe harbour rules. -/
  | E1
  /-- E.2 transfer of hard-to-value intangibles. -/
  | E2
  /-- E.3 intragroup transfer of functions, risks or assets reducing projected EBIT below 50 %. -/
  | E3
  deriving DecidableEq, Repr

/-- Categories A to E of Annex IV, Part II. -/
inductive Category where
  | A | B | C | D | E
  deriving DecidableEq, Repr

def Hallmark.category : Hallmark → Category
  | .A1 | .A2a | .A2b | .A3 => .A
  | .B1 | .B2 | .B3 => .B
  | .C1a | .C1bi | .C1bii | .C1c | .C1d | .C2 | .C3 | .C4 => .C
  | .D1 | .D2 => .D
  | .E1 | .E2 | .E3 => .E

/-- Annex IV, Part I: the hallmarks that count only with the main benefit test. -/
def Hallmark.subjectToMBT : Hallmark → Bool
  | .A1 | .A2a | .A2b | .A3 | .B1 | .B2 | .B3 | .C1bi | .C1c | .C1d => true
  | _ => false

/-- A hallmark present in an arrangement counts if it is not subject to the main benefit test, or
    if the test is met. -/
def Hallmark.counts (mainBenefit : Bool) (h : Hallmark) : Bool := !h.subjectToMBT || mainBenefit

/-- Annex IV C.1: a cross-border payment. -/
structure Payment where
  /-- The payment is deductible (for the payer). -/
  deductible : Bool := true
  /-- Payer and recipient are associated enterprises (Art. 3(23)). -/
  betweenAssociatedEnterprises : Bool := true
  /-- The recipient is resident for tax purposes in some jurisdiction. -/
  recipientResident : Bool := true
  /-- C.1(b)(i): no corporate tax, or a zero or almost zero rate, in that jurisdiction. -/
  zeroTaxJurisdiction : Bool := false
  /-- C.1(b)(ii): that jurisdiction is on a list of non-cooperative third-country jurisdictions. -/
  listedNonCooperative : Bool := false
  /-- C.1(c): full exemption there. -/
  fullExemption : Bool := false
  /-- C.1(d): preferential tax regime there. -/
  preferentialRegime : Bool := false
  deriving DecidableEq, Repr

/-- The C.1 hallmarks a payment carries. -/
def Payment.hallmarks (p : Payment) : List Hallmark :=
  if p.deductible && p.betweenAssociatedEnterprises then
    if p.recipientResident then
      (if p.zeroTaxJurisdiction then [.C1bi] else []) ++
      (if p.listedNonCooperative then [.C1bii] else []) ++
      (if p.fullExemption then [.C1c] else []) ++
      (if p.preferentialRegime then [.C1d] else [])
    else [.C1a]
  else []

/-! ## Arrangements (Art. 3(18)-(25)) -/

/-- Art. 3(18): the cross-border test. -/
structure CrossBorder where
  /-- The arrangement concerns more than one Member State, or a Member State and a third
      country. -/
  concernsTwoJurisdictions : Bool
  /-- (a) not all participants resident in the same jurisdiction. -/
  a_differentResidence : Bool := false
  /-- (b) a participant resident in more than one jurisdiction. -/
  b_dualResidence : Bool := false
  /-- (c) a participant with a permanent establishment abroad to which the arrangement relates. -/
  c_permanentEstablishment : Bool := false
  /-- (d) a participant active in another jurisdiction without residence or permanent
      establishment there. -/
  d_activityAbroad : Bool := false
  /-- (e) a possible impact on the automatic exchange of information or on the identification of
      beneficial ownership. -/
  e_impactOnExchange : Bool := false
  deriving DecidableEq, Repr

def CrossBorder.holds (c : CrossBorder) : Bool :=
  c.concernsTwoJurisdictions &&
    (c.a_differentResidence || c.b_dualResidence || c.c_permanentEstablishment ||
      c.d_activityAbroad || c.e_impactOnExchange)

/-- An arrangement (or series of arrangements, Art. 3(18) last subparagraph). -/
structure Arrangement where
  crossBorder : CrossBorder
  /-- Hallmarks established as facts (C.1 hallmarks are derived from `payments`). -/
  hallmarks : List Hallmark := []
  payments : List Payment := []
  /-- Annex IV, Part I: the main benefit test is met. -/
  mainBenefit : Bool := false
  /-- Art. 3(24): marketable (no substantial customisation needed); otherwise bespoke (3(25)). -/
  marketable : Bool := false
  deriving Repr

def Arrangement.allHallmarks (a : Arrangement) : List Hallmark :=
  a.hallmarks ++ a.payments.flatMap Payment.hallmarks

/-- The hallmarks that make the arrangement reportable (Art. 8ab(14)(b)). -/
def Arrangement.countingHallmarks (a : Arrangement) : List Hallmark :=
  a.allHallmarks.filter (Hallmark.counts a.mainBenefit)

/-- Art. 3(19) with Annex IV, Part I. -/
def reportable (a : Arrangement) : Bool :=
  a.crossBorder.holds && !a.countingHallmarks.isEmpty

/-! ## Who files (Art. 8ab(5), (6), (9)) -/

/-- A party to whom a waived intermediary may have to send a notification. -/
inductive Party where
  | intermediary (name : String)
  | relevantTaxpayer
  deriving DecidableEq, Repr

/-- A person involved in the arrangement as designer, marketer, organiser or manager (Art. 3(21)
    first subparagraph) or service provider (second subparagraph). -/
structure Person where
  name : String
  /-- Art. 3(21) third subparagraph: resident, permanent establishment, incorporated, or
      professionally registered in a Member State. Without it the person is no intermediary. -/
  euNexus : Bool := true
  /-- Art. 8ab(5): waiver granted on account of legal professional privilege under national
      law. -/
  waiver : Bool := false
  /-- Practises under a professional title of Art. 1(2)(a) of Directive 98/5/EC (C-623/22). -/
  lawyer : Bool := false
  /-- Art. 3(31): the person to whom the services were rendered. -/
  client : Party := .relevantTaxpayer
  deriving DecidableEq, Repr

def Person.isIntermediary (p : Person) : Bool := p.euNexus

/-- Successive states of Art. 8ab(5). -/
inductive Regime where
  /-- DAC6 wording, until the judgment in C-694/20 (8 December 2022). -/
  | dac6
  /-- DAC6 wording as limited by C-694/20 and C-623/22, until 31 December 2025. -/
  | afterOVB
  /-- Wording substituted by DAC8, applicable from 1 January 2026. -/
  | dac8
  deriving DecidableEq, Repr

/-- The parties that a waived intermediary `p` must notify (Art. 8ab(5)), among the persons
    `all` involved. -/
def mustNotify (reg : Regime) (all : List Person) (p : Person) : List Party :=
  if !(p.isIntermediary && p.waiver) then [] else
  let others := all.filter (fun q => q.isIntermediary && q.name != p.name)
  let dac6 :=
    if others.isEmpty then [Party.relevantTaxpayer]
    else others.map (fun q => Party.intermediary q.name)
  match reg with
  | .dac6 => dac6
  | .afterOVB =>
    if p.lawyer then dac6.filter (fun x => x == .relevantTaxpayer || x == p.client) else dac6
  | .dac8 => [p.client]

/-- Art. 8ab(6) and (9): who files. All intermediaries without a waiver file; if there are none,
    the relevant taxpayer. -/
def filers (all : List Person) : List Party :=
  let fil := all.filter (fun q => q.isIntermediary && !q.waiver)
  if fil.isEmpty then [.relevantTaxpayer] else fil.map (fun q => .intermediary q.name)

/-! ## The 30 days (Art. 8ab(1) and (7)) -/

/-- The events of Art. 8ab(1) first subparagraph (or of 8ab(7), in relation to the relevant
    taxpayer). -/
structure Triggers where
  madeAvailable : Option Date := none
  readyForImplementation : Option Date := none
  firstStep : Option Date := none
  deriving DecidableEq, Repr

/-- Reading of trigger (c), see the module documentation. -/
inductive FirstStepReading where
  | literal
  | dayAfter
  deriving DecidableEq, Repr

def FirstStepReading.offset : FirstStepReading → Nat
  | .literal => 0
  | .dayAfter => 1

/-- The earlier of two optional day numbers. -/
def optMin : Option Nat → Option Nat → Option Nat
  | some a, some b => some (min a b)
  | some a, none => some a
  | none, b => b

/-- The earliest event, as a day number. -/
def Triggers.earliest (t : Triggers) : Option Nat :=
  optMin (t.madeAvailable.map Date.toDays)
    (optMin (t.readyForImplementation.map Date.toDays) (t.firstStep.map Date.toDays))

/-- Who files, for the timing. -/
inductive Role where
  /-- Art. 8ab(1) first subparagraph. -/
  | intermediary
  /-- Art. 8ab(1) second subparagraph: aid, assistance or advice completed on that date. -/
  | serviceProvider (aidCompleted : Date)
  /-- Art. 8ab(7). -/
  | relevantTaxpayer
  deriving DecidableEq, Repr

/-- First day of the period under Art. 8ab(1) first subparagraph or 8ab(7). -/
def mainStart (r : FirstStepReading) (t : Triggers) : Option Nat :=
  optMin (t.madeAvailable.map (·.toDays + 1))
    (optMin (t.readyForImplementation.map (·.toDays + 1)) (t.firstStep.map (·.toDays + r.offset)))

/-- First day of the 30-day period, as a day number. -/
def startDay (r : FirstStepReading) (t : Triggers) : Role → Option Nat
  | .intermediary | .relevantTaxpayer => mainStart r t
  | .serviceProvider d => optMin (some (d.toDays + 1)) (mainStart r t)

/-- Last day of the 30 days (the 30th day), with no extension. -/
def lastDay (r : FirstStepReading) (t : Triggers) (role : Role) : Option Nat :=
  (startDay r t role).map (· + 29)

/-- The last day, extended by Reg 1182/71 Arts. 3(4) and 3(5) with holidays `hol`. -/
def deadline1182 (hol : List Date) (r : FirstStepReading) (t : Triggers) (role : Role) :
    Option Nat :=
  (startDay r t role).map fun s => Reg1182_71.periodEnd hol (Date.ofDays (s - 1)) (.days 30)

/-- Art. 8ab(2): for a marketable arrangement, the next periodic report is due 3 months after the
    last report. -/
def nextPeriodicReport (a : Arrangement) (lastReport : Date) : Option Date :=
  if a.marketable then some (lastReport.addMonths 3) else none

/-! ## Theorems -/

/-- Annex IV, Part I: an arrangement whose hallmarks are all subject to the main benefit test is
    not reportable without it. -/
theorem not_reportable_without_mbt (a : Arrangement)
    (hall : ∀ h ∈ a.allHallmarks, h.subjectToMBT = true) (hm : a.mainBenefit = false) :
    reportable a = false := by
  have : a.countingHallmarks = [] := by
    unfold Arrangement.countingHallmarks
    rw [List.filter_eq_nil_iff]
    intro h hh
    simp [Hallmark.counts, hall h hh, hm]
  simp [reportable, this]

/-- Category A hallmarks alone never make an arrangement reportable without the main benefit
    test. -/
theorem categoryA_needs_mbt (a : Arrangement) (hA : ∀ h ∈ a.allHallmarks, h.category = .A)
    (hm : a.mainBenefit = false) : reportable a = false :=
  not_reportable_without_mbt a (fun h hh => by
    have := hA h hh; cases h <;> simp_all [Hallmark.category, Hallmark.subjectToMBT]) hm

/-- Annex IV C.1(a): a deductible payment between associated enterprises to a recipient that is
    not resident for tax purposes anywhere makes a cross-border arrangement reportable, whether or
    not the main benefit test is met. -/
theorem c1a_reportable (a : Arrangement) (p : Payment) (hp : p ∈ a.payments)
    (hd : p.deductible = true) (has : p.betweenAssociatedEnterprises = true)
    (hr : p.recipientResident = false) (hc : a.crossBorder.holds = true) :
    reportable a = true := by
  have hmem : Hallmark.C1a ∈ a.countingHallmarks := by
    unfold Arrangement.countingHallmarks Arrangement.allHallmarks
    rw [List.mem_filter]
    refine ⟨List.mem_append_right _ (List.mem_flatMap.mpr ⟨p, hp, ?_⟩), ?_⟩
    · simp [Payment.hallmarks, hd, has, hr]
    · simp [Hallmark.counts, Hallmark.subjectToMBT]
  have : a.countingHallmarks.isEmpty = false := by
    cases h : a.countingHallmarks with
    | nil => rw [h] at hmem; cases hmem
    | cons _ _ => rfl
  simp [reportable, hc, this]

/-- Hallmarks outside the main benefit test (C.1(a), C.1(b)(ii), C.2-C.4, D, E) are enough by
    themselves. -/
theorem reportable_of_hallmark (a : Arrangement) (h : Hallmark) (hh : h ∈ a.hallmarks)
    (hs : h.subjectToMBT = false) (hc : a.crossBorder.holds = true) : reportable a = true := by
  have hmem : h ∈ a.countingHallmarks := by
    unfold Arrangement.countingHallmarks Arrangement.allHallmarks
    rw [List.mem_filter]
    exact ⟨List.mem_append_left _ hh, by simp [Hallmark.counts, hs]⟩
  have : a.countingHallmarks.isEmpty = false := by
    cases h' : a.countingHallmarks with
    | nil => rw [h'] at hmem; cases hmem
    | cons _ _ => rfl
  simp [reportable, hc, this]

/-- Art. 3(19): only cross-border arrangements are reportable. -/
theorem reportable_crossBorder (a : Arrangement) (h : reportable a = true) :
    a.crossBorder.holds = true := by
  simp only [reportable, Bool.and_eq_true] at h; exact h.1

theorem optMin_map_succ (a b : Option Nat) :
    optMin (a.map (· + 1)) (b.map (· + 1)) = (optMin a b).map (· + 1) := by
  cases a <;> cases b <;> simp [optMin] <;> omega

/-- With the `dayAfter` reading, the 30 days end 30 days after the earliest trigger. -/
theorem lastDay_dayAfter (t : Triggers) (role : Role) (h : role = .intermediary ∨
    role = .relevantTaxpayer) :
    lastDay .dayAfter t role = t.earliest.map (· + 30) := by
  have hs : startDay .dayAfter t role = t.earliest.map (· + 1) := by
    rcases h with rfl | rfl <;>
    · simp only [startDay, mainStart, FirstStepReading.offset, Triggers.earliest]
      rw [← optMin_map_succ, ← optMin_map_succ]
      simp [Option.map_map, Function.comp_def]
  rw [lastDay, hs, Option.map_map]
  rfl

/-- The literal reading of trigger (c) is never more generous than the `dayAfter` reading. -/
theorem literal_le_dayAfter (t : Triggers) (s₁ s₂ : Nat)
    (h₁ : startDay .literal t .intermediary = some s₁)
    (h₂ : startDay .dayAfter t .intermediary = some s₂) : s₁ ≤ s₂ := by
  simp only [startDay, mainStart, FirstStepReading.offset] at h₁ h₂
  cases t with
  | mk ma rd fs =>
    cases ma <;> cases rd <;> cases fs <;> simp [optMin] at h₁ h₂ <;> omega

/-- C-623/22, para. 85: a service provider's period never starts later than the main
    intermediaries' period. -/
theorem serviceProvider_no_later (r : FirstStepReading) (t : Triggers) (d : Date) (s : Nat)
    (h : startDay r t .intermediary = some s) :
    ∃ s', startDay r t (.serviceProvider d) = some s' ∧ s' ≤ s := by
  simp only [startDay] at h ⊢
  rw [h]
  simp only [optMin]
  exact ⟨_, rfl, Nat.min_le_right _ _⟩

/-- Reg 1182/71 only ever extends the period. -/
theorem lastDay_le_deadline1182 (hol : List Date) (r : FirstStepReading) (t : Triggers)
    (role : Role) (s : Nat) (h : startDay r t role = some s) (hs : 1 ≤ s) :
    ∃ d e, lastDay r t role = some d ∧ deadline1182 hol r t role = some e ∧ d ≤ e := by
  refine ⟨s + 29, Reg1182_71.periodEnd hol (Date.ofDays (s - 1)) (.days 30),
    by simp [lastDay, h], by simp [deadline1182, h], ?_⟩
  have h1 := Reg1182_71.days_le_periodEnd hol (Date.ofDays (s - 1)) 30
  rw [(Date.ofDays_spec (s - 1)).2] at h1
  omega

/-- Art. 8ab(5) as replaced by DAC8: a waived intermediary notifies at most its own client. -/
theorem dac8_only_client (all : List Person) (p : Person) (x : Party)
    (h : x ∈ mustNotify .dac8 all p) : x = p.client := by
  unfold mustNotify at h
  split at h
  · cases h
  · simpa using h

/-- C-694/20: after the judgment, a waived lawyer never has to notify an intermediary that is not
    its client. -/
theorem afterOVB_lawyer_clients_only (all : List Person) (p : Person) (hl : p.lawyer = true)
    (n : String) (h : Party.intermediary n ∈ mustNotify .afterOVB all p) :
    Party.intermediary n = p.client := by
  unfold mustNotify at h
  split at h
  · cases h
  · simp only [List.mem_filter] at h
    simpa using h.2

/-- C-623/22, point 3: the invalidity is limited to lawyers; a waived non-lawyer (for example a
    tax adviser bound by a statutory privilege) kept the DAC6 notification duty until DAC8. -/
theorem afterOVB_nonLawyer_unchanged (all : List Person) (p : Person) (hl : p.lawyer = false) :
    mustNotify .afterOVB all p = mustNotify .dac6 all p := by
  unfold mustNotify
  split
  · rfl
  · simp [hl]

/-- Art. 8ab(6): with no intermediary, the relevant taxpayer files. -/
theorem no_intermediary_taxpayer_files (all : List Person)
    (h : ∀ q ∈ all, q.isIntermediary = false) : filers all = [.relevantTaxpayer] := by
  have : all.filter (fun q => q.isIntermediary && !q.waiver) = [] := by
    rw [List.filter_eq_nil_iff]; intro q hq; simp [h q hq]
  simp [filers, this]

/-- Art. 8ab(6): if every intermediary has a waiver, the relevant taxpayer files. -/
theorem all_waived_taxpayer_files (all : List Person) (h : ∀ q ∈ all, q.waiver = true) :
    filers all = [.relevantTaxpayer] := by
  have : all.filter (fun q => q.isIntermediary && !q.waiver) = [] := by
    rw [List.filter_eq_nil_iff]; intro q hq; simp [h q hq]
  simp [filers, this]

/-! ## Tests -/

/-- A German company pays deductible royalties to an associated company incorporated in a
    jurisdiction where it is not resident for tax purposes anywhere (C.1(a)). The main benefit is
    commercial. -/
def royaltyStructure : Arrangement :=
  { crossBorder := { concernsTwoJurisdictions := true, a_differentResidence := true },
    payments := [{ recipientResident := false }] }

#guard reportable royaltyStructure
#guard royaltyStructure.countingHallmarks == [.C1a]

/-- An arrangement with a confidentiality clause (A.1) and no main tax benefit. -/
def confidentialNoMBT : Arrangement :=
  { crossBorder := { concernsTwoJurisdictions := true, a_differentResidence := true },
    hallmarks := [.A1] }

#guard !reportable confidentialNoMBT
#guard reportable { confidentialNoMBT with mainBenefit := true }

-- C.1(b)(i) alone (zero-tax recipient) needs the main benefit test; C.1(b)(ii) does not.
#guard !reportable { royaltyStructure with
  payments := [{ zeroTaxJurisdiction := true }] }
#guard reportable { royaltyStructure with
  payments := [{ listedNonCooperative := true }] }
-- A non-deductible payment carries no C.1 hallmark.
#guard !reportable { royaltyStructure with
  payments := [{ deductible := false, recipientResident := false }] }
-- A purely domestic arrangement is never reportable, whatever its hallmarks.
#guard !reportable { royaltyStructure with crossBorder := { concernsTwoJurisdictions := false } }

/-- A Belgian lawyer (privileged, waiver) advises the taxpayer; a Dutch tax adviser, not the
    lawyer's client, also designs the arrangement; a German bank with no privilege implements
    it. -/
def lawyer : Person :=
  { name := "Belgian lawyer", waiver := true, lawyer := true, client := .relevantTaxpayer }
def taxAdviser : Person := { name := "Dutch tax adviser" }
def bank : Person := { name := "German bank" }
def team : List Person := [lawyer, taxAdviser, bank]

-- DAC6 wording: the lawyer had to notify the other intermediaries.
#guard mustNotify .dac6 team lawyer ==
  [.intermediary "Dutch tax adviser", .intermediary "German bank"]
-- C-694/20: not any more, since they are not the lawyer's clients.
#guard mustNotify .afterOVB team lawyer == []
-- DAC8: the lawyer notifies its client, the relevant taxpayer.
#guard mustNotify .dac8 team lawyer == [.relevantTaxpayer]
-- The other two intermediaries file in any case (Art. 8ab(9)).
#guard filers team == [.intermediary "Dutch tax adviser", .intermediary "German bank"]

-- The lawyer alone: under DAC8 the taxpayer is notified and files (Art. 8ab(6)).
#guard filers [lawyer] == [.relevantTaxpayer]
#guard mustNotify .dac8 [lawyer] lawyer == [.relevantTaxpayer]

/-- A privileged accountant (not a lawyer under Directive 98/5/EC) with a waiver. Between the
    two judgments and DAC8 it still had to notify the non-client intermediaries (C-623/22). -/
def accountant : Person := { name := "accountant", waiver := true }
#guard mustNotify .afterOVB [accountant, bank] accountant == [.intermediary "German bank"]
#guard mustNotify .dac8 [accountant, bank] accountant == [.relevantTaxpayer]

/-- Made available on Thursday 3 December 2026, ready on 7 December, first step on
    10 December. -/
def royaltyTimeline : Triggers :=
  { madeAvailable := some ⟨2026, 12, 3⟩, readyForImplementation := some ⟨2026, 12, 7⟩,
    firstStep := some ⟨2026, 12, 10⟩ }

-- The period runs from Friday 4 December; its 30th day is Saturday 2 January 2027.
#guard (lastDay .dayAfter royaltyTimeline .intermediary).map Date.ofDays == some ⟨2027, 1, 2⟩
#guard Date.weekday ⟨2027, 1, 2⟩ == .saturday
-- Where Reg 1182/71 applies (1 January a holiday): extended to Monday 4 January 2027.
#guard (deadline1182 [⟨2027, 1, 1⟩] .dayAfter royaltyTimeline .intermediary).map Date.ofDays ==
  some ⟨2027, 1, 4⟩

-- First step taken on 1 December, before anything else: the two readings differ by one day.
def stepFirst : Triggers := { royaltyTimeline with firstStep := some ⟨2026, 12, 1⟩ }
#guard (lastDay .literal stepFirst .intermediary).map Date.ofDays == some ⟨2026, 12, 30⟩
#guard (lastDay .dayAfter stepFirst .intermediary).map Date.ofDays == some ⟨2026, 12, 31⟩

-- A service provider that finished its advice on 20 November 2026: 30 days from 21 November.
#guard (lastDay .dayAfter royaltyTimeline (.serviceProvider ⟨2026, 11, 20⟩)).map Date.ofDays ==
  some ⟨2026, 12, 20⟩
-- Advice completed after the arrangement was made available: capped by the main triggers.
#guard (lastDay .dayAfter royaltyTimeline (.serviceProvider ⟨2026, 12, 15⟩)).map Date.ofDays ==
  some ⟨2027, 1, 2⟩

-- Art. 8ab(2): a marketable arrangement last reported on 31 January 2027: next report by
-- 30 April 2027. Bespoke arrangements have no periodic report.
#guard nextPeriodicReport { confidentialNoMBT with marketable := true } ⟨2027, 1, 31⟩ ==
  some ⟨2027, 4, 30⟩
#guard nextPeriodicReport confidentialNoMBT ⟨2027, 1, 31⟩ == none

/-! ### Art. 26 of 32011L0016: committee procedure -/

/-- Art. 26(1) of 32011L0016: the Commission is assisted by the Committee on administrative cooperation for taxation, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art26Committee : String := "the Committee on administrative cooperation for taxation"

/-- Art. 26(2) of 32011L0016: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art26ExaminationProcedure : Bool := true

/-- Art. 26(2) of 32011L0016: no provision that a missing opinion bars adoption. -/
def art26NoOpinionBars : Bool := false

/-! ### Art. 30 of 32011L0016: entry into force -/

/-- Art. 30 of 32011L0016: publication in the Official Journal on 11 March 2011. -/
def art30Publication : EuLaw.Time.Date := ⟨2011, 3, 11⟩

/-- Art. 30 of 32011L0016: entry into force on the day of its publication, that is 11 March 2011. -/
def art30EntryIntoForce : EuLaw.Time.Date := ⟨2011, 3, 11⟩

/-- Art. 31 of 32011L0016: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art31Addressees : List String := ["Member States"]

/-! ### Art. 28 of 32011L0016: repeal -/

/-- Art. 28 of 32011L0016: Directive 77/799/EEC is repealed with effect from 1 January 2013; references to the repealed act are read as references to this act. -/
def art28Repealed : String := "Directive 77/799/EEC"

/-- Art. 28 of 32011L0016: the repeal takes effect on 1 January 2013. -/
def art28RepealEffective : EuLaw.Time.Date := ⟨2013, 1, 1⟩

end EuLaw.Tax.DAC.DAC6

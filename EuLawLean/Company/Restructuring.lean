import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive (EU) 2019/1023 on restructuring and insolvency

Directive (EU) 2019/1023 of the European Parliament and of the Council of 20 June 2019 on
preventive restructuring frameworks, on discharge of debt and disqualifications, and on measures
to increase the efficiency of procedures concerning restructuring, insolvency and discharge of
debt, and amending Directive (EU) 2017/1132, OJ L 172, 26.6.2019, p. 18,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32019L1023>.

## Status on 10 December 2026

Text retrieved from CELLAR on 10 December 2026. In force (CELLAR `in-force` = true, no end of
validity); the only consolidated version is the original text (02019L1023-20190626); the Directive
has never been amended. Its three corrigenda (R(01) 2020, R(02) 2022, R(03) 2026) concern only
other language versions (PL; ET, PL, ES; BG, CS, ET, GA, LT, MT, PL, ES), not the English text.

Related acts (not amending it):
* Directive (EU) 2026/799 harmonising certain aspects of insolvency law (OJ L, 2026/799,
  1.4.2026, in force 21 April 2026, the "second insolvency directive") builds on it: the stay in
  the pre-pack preparation phase follows Arts. 6 and 7 of this Directive; with a stay kept in
  place under Art. 7(3), Member States may shield acts during the stay from knowledge-based
  avoidance; entrepreneurs personally liable for a company's debts must have access to a full
  discharge "in accordance with Directive (EU) 2019/1023" even where no proceedings can be opened
  for lack of assets, the date of refusal to open then replacing the Art. 21(1)(b) starting date.
  Not modelled here.
* Commission Implementing Regulation (EU) 2026/2537 of 17 November 2026 (OJ L, 2026/2537,
  18.11.2026) establishes the Art. 29(6) data communication form: first reference year 2027
  (Art. 9), procedures initiated before 17 July 2022 need not be communicated, and a sample must
  cover at least 5 % of the procedures of each type and 5 % of the competent courts (Art. 8).
* The Art. 33 review report was due by 17 July 2026.

## What is modelled

* Art. 1(2): excluded debtors (scope).
* Art. 5(3): mandatory appointment of a practitioner in the field of restructuring.
* Art. 6: stay of individual enforcement actions: initial stay of at most 4 months (Art. 6(6)),
  extensions or new stays only if duly justified (Art. 6(7)), total at most 12 months
  (Art. 6(8)), at most 4 months for non-Annex-A procedures where the centre of main interests
  moved from another Member State within 3 months before the request (Art. 6(8) second
  subparagraph), minimum non-lifting period at most the Art. 6(6) period (Art. 6(9) third
  subparagraph).
* Art. 7(1) to (3) and (7): suspension of the duty to file and of creditor petitions.
* Art. 9: voting rights (Art. 9(2), (3)), class formation (secured and unsecured apart,
  Art. 9(4)), adoption by majorities in each class not higher than 75 % (Art. 9(6)).
* Art. 2(1)(6) and 10: the best-interest-of-creditors test, plans requiring confirmation
  (Art. 10(1), including the loss of more than 25 % of the workforce), conditions (Art. 10(2), (3)).
* Art. 11: cross-class cram-down: approval conditions (b)(i) and (b)(ii), the relative priority
  rule (c), the no-more-than-in-full rule (d) and the absolute priority rule option (Art. 11(2)).
* Arts. 20 to 23: discharge of debt within at most 3 years, the end of disqualifications at the
  latest at the end of the discharge period, and the derogations (mandatory for bad faith).
* Art. 24: consolidation of professional and personal debts.
* Art. 29(6) with Reg 2026/2537: data reference years and communication deadlines.
* Arts. 33 to 35: review dates, transposition deadlines (17 July 2021, Art. 28(a) to (c)
  17 July 2024, Art. 28(d) 17 July 2026) and the one-year extension (Art. 34(2), request by
  17 January 2021), entry into force (16 July 2019).

## Arithmetic and assumptions

* Durations of stays are in whole months and are added with `Date.addMonths` (end-of-month
  clamping); the discharge period is 36 months.
* Recovery rates are compared by cross-multiplication (`a / c` against `b / d` as `a * d` against
  `b * c`), exactly, without division.
* Art. 9(6): a class approves when the amount in favour is a majority (more than half) and reaches
  the national threshold (`for * 100 ≥ t * total`); the same applies to the number of parties
  where the Member State requires it. All affected parties of the class with voting rights count
  in the denominator (national law may count only votes cast). A valid national threshold is at
  most 75 %.
* Art. 11(1)(b)(ii): a class is "in the money" when the going-concern value exceeds the sum of the
  claims ranking strictly above it (the normal ranking of liquidation priorities with pro rata
  sharing inside a rank). The going-concern value is an input (Art. 14 valuation).
* Art. 11(1)(c) is read literally: a dissenting class must receive a strictly higher recovery
  rate than every junior class (so a dissenting class recovering nothing fails it as soon as a
  junior class exists; see `rpr_fails_of_zero_recovery`).
* Art. 34(2): the one-year extension is applied to the general 17 July 2021 deadline only (the
  Art. 28 deadlines fall well after the extended date).
* Bad faith, justification of an extension, viability, equal treatment within a class and the
  other evaluative findings are inputs (Booleans) found by the judicial or administrative
  authority.

No CJEU judgment has yet interpreted the operative provisions modelled here.

Not modelled: early warning tools (Art. 3), plan content (Art. 8), equity holders' obstruction
(Art. 12), workers' rights (Art. 13), appeals (Art. 16), protection of new financing and
transactions (Arts. 17, 18) beyond `protectedTransaction`, directors' duties (Art. 19),
efficiency measures (Arts. 25 to 28).
-/

namespace EuLaw.Company.Restructuring

open EuLaw.Time

/-! ## Calendar helper -/

/-- Adding more months never gives an earlier date. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  by_cases hmn : m = n
  · subst hmn; exact Nat.le_refl _
  · have l1 := Nat.min_le_right d.day
      (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
        ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
    have l2 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
        ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
    simp only [Date.addMonths, Date.key]
    generalize min d.day _ = da at *
    generalize min d.day _ = db
    generalize d.year * 12 + (d.month - 1) = base at *
    omega

/-! ## Key dates (Arts. 33 to 35) -/

/-- Publication in the Official Journal (OJ L 172, 26.6.2019). -/
def published : Date := ⟨2019, 6, 26⟩

/-- Art. 35: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 34(2): deadline for notifying the Commission of the use of the one-year extension. -/
def extensionRequestDeadline : Date := ⟨2021, 1, 17⟩

/-- Provisions with distinct transposition deadlines (Art. 34(1)). -/
inductive Provision where
  /-- The Directive in general. -/
  | general
  /-- Art. 28(a) to (c): electronic filing of claims, submission of plans, notifications. -/
  | art28abc
  /-- Art. 28(d): electronic lodging of challenges and appeals. -/
  | art28d
  deriving DecidableEq, Repr

/-- Art. 34(1): adoption, publication and application date; with `extended` (Art. 34(2), at most
    one year, notified by 17 January 2021), the general deadline moves to 17 July 2022. -/
def transpositionDeadline (extended : Bool) : Provision → Date
  | .general => if extended then ⟨2022, 7, 17⟩ else ⟨2021, 7, 17⟩
  | .art28abc => ⟨2024, 7, 17⟩
  | .art28d => ⟨2026, 7, 17⟩

/-- Art. 33: the `k`th Commission review report (k = 0: 17 July 2026, then every five years). -/
def reviewDate (k : Nat) : Date := ⟨2026 + 5 * k, 7, 17⟩

/-! ## Scope (Art. 1) -/

/-- Kinds of debtor relevant to Art. 1(2). -/
inductive DebtorKind where
  | insurer | creditInstitution | investmentFirmOrCIU | centralCounterparty | csd
  /-- Other entities listed in Art. 1(1) of Directive 2014/59/EU (BRRD). -/
  | otherBRRDEntity
  | publicBody
  /-- A natural person who is not an entrepreneur. -/
  | consumer
  /-- A natural person exercising a trade, business, craft or profession (Art. 2(1)(9)). -/
  | entrepreneur
  /-- A legal person not otherwise listed. -/
  | company
  /-- A financial entity under a special intervention regime (Art. 1(3) option). -/
  | otherFinancialEntity
  deriving DecidableEq, Repr

/-- Member State options on scope. -/
structure ScopeOptions where
  /-- Art. 1(3): exclude other financial entities under comparable special arrangements. -/
  excludeOtherFinancial : Bool := false
  /-- Art. 1(4) first subparagraph: extend discharge procedures to consumers. -/
  dischargeForConsumers : Bool := false
  /-- Art. 1(4) second subparagraph: restrict preventive restructuring to legal persons. -/
  restructuringLegalPersonsOnly : Bool := false
  deriving Repr

/-- Art. 1(1)(a) and (2) to (4): the debtor has access to the preventive restructuring
    framework under the Directive. -/
def restructuringInScope (o : ScopeOptions) : DebtorKind → Bool
  | .company => true
  | .entrepreneur => !o.restructuringLegalPersonsOnly
  | .otherFinancialEntity => !o.excludeOtherFinancial
  | _ => false

/-- Art. 1(1)(b) and (4): the debtor has access to discharge under the Directive. -/
def dischargeInScope (o : ScopeOptions) : DebtorKind → Bool
  | .entrepreneur => true
  | .consumer => o.dischargeForConsumers
  | _ => false

/-- Art. 1(2): the excluded financial and public debtors never fall within the restructuring
    framework, whatever the national options. -/
theorem excluded_never_in_scope (o : ScopeOptions) (k : DebtorKind)
    (h : k = .insurer ∨ k = .creditInstitution ∨ k = .investmentFirmOrCIU ∨
      k = .centralCounterparty ∨ k = .csd ∨ k = .otherBRRDEntity ∨ k = .publicBody ∨
      k = .consumer) :
    restructuringInScope o k = false := by
  rcases h with h | h | h | h | h | h | h | h <;> subst h <;> rfl

/-! ## Practitioner (Art. 5(3)) -/

/-- Facts relevant to the mandatory appointment of a practitioner in the field of
    restructuring. -/
structure PractitionerFacts where
  /-- A general stay under Art. 6(3) granted by an authority... -/
  generalStayGranted : Bool := false
  /-- ...which decides that a practitioner is necessary to safeguard the parties' interests. -/
  authorityDeemsNecessary : Bool := false
  /-- The plan is to be confirmed by a cross-class cram-down (Art. 11). -/
  crossClassCramDown : Bool := false
  requestedByDebtor : Bool := false
  requestedByCreditorMajority : Bool := false
  /-- The creditors bear the cost of the practitioner. -/
  creditorsBearCost : Bool := false
  deriving Repr

/-- Art. 5(3): a practitioner must be appointed. -/
def practitionerMandatory (f : PractitionerFacts) : Bool :=
  (f.generalStayGranted && f.authorityDeemsNecessary) || f.crossClassCramDown ||
    f.requestedByDebtor || (f.requestedByCreditorMajority && f.creditorsBearCost)

/-- Art. 5(3)(b): every cross-class cram-down requires a practitioner. -/
theorem cramDown_needs_practitioner (f : PractitionerFacts) (h : f.crossClassCramDown = true) :
    practitionerMandatory f = true := by
  simp [practitionerMandatory, h]

/-! ## Stay of individual enforcement actions (Art. 6) -/

/-- Art. 6(6): maximum initial duration, in months. -/
def maxInitialStay : Nat := 4
/-- Art. 6(8) first subparagraph: maximum total duration, in months. -/
def maxTotalStay : Nat := 12
/-- Art. 6(8) second subparagraph: maximum total duration after a recent COMI shift. -/
def maxStayAfterComiShift : Nat := 4

/-- An extension or new stay (Art. 6(7)). -/
structure Extension where
  months : Nat
  /-- Well-defined circumstances show that it is duly justified (Art. 6(7)(a) to (c)). -/
  justified : Bool
  deriving Repr

/-- A stay with its extensions and renewals. -/
structure Stay where
  start : Date
  initialMonths : Nat
  extensions : List Extension := []
  /-- The national procedure does not fulfil the conditions for notification under Annex A to
      Regulation (EU) 2015/848. -/
  nonAnnexA : Bool := false
  /-- The debtor's COMI was transferred from another Member State within the three months before
      the request for the opening of preventive restructuring proceedings. -/
  comiMovedWithin3Months : Bool := false
  deriving Repr

/-- Total duration including extensions and renewals. -/
def Stay.totalMonths (s : Stay) : Nat := s.initialMonths + (s.extensions.map (·.months)).sum

/-- The applicable cap on the total duration (Art. 6(8)). -/
def Stay.cap (s : Stay) : Nat :=
  if s.nonAnnexA && s.comiMovedWithin3Months then maxStayAfterComiShift else maxTotalStay

/-- Art. 6(6) to (8): the stay respects the Directive's limits. -/
def Stay.lawful (s : Stay) : Bool :=
  decide (s.initialMonths ≤ maxInitialStay) && s.extensions.all (·.justified) &&
    decide (s.totalMonths ≤ s.cap)

/-- The last date covered by the stay (end of its total duration). -/
def Stay.endDate (s : Stay) : Date := s.start.addMonths s.totalMonths

/-- Art. 6(8): a lawful stay never exceeds 12 months in total. -/
theorem Stay.total_le_twelve {s : Stay} (h : s.lawful = true) : s.totalMonths ≤ 12 := by
  simp only [Stay.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  have hc : s.cap ≤ 12 := by unfold Stay.cap; split <;> decide
  exact Nat.le_trans h.2 hc

/-- Art. 6(8): a lawful stay ends no later than 12 months after it starts. -/
theorem Stay.endDate_le {s : Stay} (hv : s.start.Valid) (h : s.lawful = true) :
    s.endDate ≤ s.start.addMonths 12 :=
  addMonths_le_addMonths hv (Stay.total_le_twelve h)

/-- Art. 6(8) second subparagraph: after a recent COMI shift into a non-Annex-A procedure, the
    stay lasts at most four months in total, extensions included. -/
theorem Stay.comiShift_le_four {s : Stay} (h : s.lawful = true) (h1 : s.nonAnnexA = true)
    (h2 : s.comiMovedWithin3Months = true) : s.totalMonths ≤ 4 := by
  simp only [Stay.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  have := h.2; simp [Stay.cap, h1, h2, maxStayAfterComiShift] at this; exact this

/-- Art. 6(7): an unjustified extension makes the stay unlawful, however short. -/
theorem Stay.unjustified_unlawful (s : Stay) (e : Extension) (he : e ∈ s.extensions)
    (hj : e.justified = false) : s.lawful = false := by
  have : s.extensions.all (·.justified) = false := by
    rw [List.all_eq_false]; exact ⟨e, he, by simp [hj]⟩
  simp [Stay.lawful, this]

/-- Art. 6(9) third subparagraph: a national minimum period during which the stay cannot be
    lifted may not exceed the Art. 6(6) period. -/
def minNoLiftPeriodValid (months : Nat) : Bool := decide (months ≤ maxInitialStay)

/-! ## Consequences of the stay (Art. 7) -/

/-- Facts for Art. 7(1) to (3). -/
structure StayEffectFacts where
  /-- The debtor is unable to pay its debts as they fall due. -/
  unableToPay : Bool := false
  /-- The Member State uses the Art. 7(3) derogation. -/
  memberStateDerogates : Bool := false
  /-- The authority keeps the benefit of the stay in place (opening would not be in the general
      interest of creditors). -/
  keptInPlace : Bool := false
  deriving Repr

/-- Art. 7(1) and (2): during a stay, the debtor's duty to file and creditor petitions for
    liquidation-type insolvency proceedings are suspended, unless the Art. 7(3) derogation
    applies and the stay's benefit is not kept in place. -/
def insolvencyOpeningSuspended (f : StayEffectFacts) : Bool :=
  !(f.memberStateDerogates && f.unableToPay) || f.keptInPlace

/-- Art. 7(3): where the debtor can still pay its debts, the derogation cannot be used, so the
    suspension always applies. -/
theorem suspended_of_solvent (f : StayEffectFacts) (h : f.unableToPay = false) :
    insolvencyOpeningSuspended f = true := by
  simp [insolvencyOpeningSuspended, h]

/-- Art. 7(7): the expiry of a stay without adoption of a plan does not of itself open
    liquidation-type insolvency proceedings; only the national conditions do. -/
def openingOnExpiry (nationalConditionsMet : Bool) : Bool := nationalConditionsMet

/-! ## Voting and classes (Art. 9) -/

/-- Kinds of affected party, relevant to voting rights and classes. -/
inductive PartyKind where
  | securedCreditor | unsecuredCreditor | worker
  /-- Creditors ranking below ordinary unsecured creditors (Art. 9(3)(b)). -/
  | subordinatedCreditor
  | equityHolder
  deriving DecidableEq, Repr

/-- An affected or unaffected party in a restructuring plan. -/
structure Party where
  kind : PartyKind
  /-- Amount of the claim or interest, in euros. -/
  amount : Nat
  /-- Directly affected by the plan (Art. 2(1)(2)). -/
  affected : Bool := true
  /-- A related party with a conflict of interest (Art. 9(3)(c)). -/
  relatedConflicted : Bool := false
  /-- Votes in favour of the plan. -/
  inFavour : Bool := false
  deriving Repr

/-- Member State choices under Art. 9. -/
structure VotingRules where
  /-- Art. 9(6): required share of the amount, in percent. -/
  amountThreshold : Nat := 75
  /-- Art. 9(6): whether a majority in number is also required, and its threshold. -/
  requireHeadcount : Bool := false
  headcountThreshold : Nat := 50
  /-- Art. 9(3) exclusions from the right to vote. -/
  excludeEquity : Bool := false
  excludeSubordinated : Bool := false
  excludeRelated : Bool := false
  /-- Art. 9(4) third subparagraph: SMEs may opt not to form classes. -/
  smeMayOptOut : Bool := false
  deriving Repr

/-- Art. 9(6) second subparagraph: national majorities may not exceed 75 %. -/
def VotingRules.valid (r : VotingRules) : Bool :=
  decide (r.amountThreshold ≤ 75) && decide (r.headcountThreshold ≤ 75)

/-- Art. 9(2) and (3): the party has the right to vote. -/
def hasVote (r : VotingRules) (p : Party) : Bool :=
  p.affected &&
    !(r.excludeEquity && p.kind == .equityHolder) &&
    !(r.excludeSubordinated && p.kind == .subordinatedCreditor) &&
    !(r.excludeRelated && p.relatedConflicted)

/-- A majority (more than half) reaching the threshold `t` percent of `total`. -/
def reaches (t inFavour total : Nat) : Bool :=
  decide (total < 2 * inFavour) && decide (t * total ≤ 100 * inFavour)

/-- Art. 9(6): the class adopts the plan. -/
def classApproves (r : VotingRules) (cls : List Party) : Bool :=
  let voters := cls.filter (hasVote r)
  let amt := (voters.map (·.amount)).sum
  let amtFor := ((voters.filter (·.inFavour)).map (·.amount)).sum
  reaches r.amountThreshold amtFor amt &&
    (!r.requireHeadcount ||
      reaches r.headcountThreshold (voters.filter (·.inFavour)).length voters.length)

/-- Art. 9(6) first subparagraph: the plan is adopted when every class approves. -/
def planAdopted (r : VotingRules) (classes : List (List Party)) : Bool :=
  classes.all (classApproves r)

/-- Art. 9(4) first subparagraph: secured and unsecured creditors are in separate classes
    (unless an SME debtor uses the national opt-out). -/
def classesSeparateSecured (r : VotingRules) (smeDebtor : Bool)
    (classes : List (List Party)) : Bool :=
  (r.smeMayOptOut && smeDebtor) ||
    classes.all fun c => !(c.any (·.kind == .securedCreditor) &&
      c.any (·.kind == .unsecuredCreditor))

/-- Art. 9(6): 75 % always suffices. Whatever valid threshold the Member State lays down, an
    amount in favour of at least 75 % of a non-empty total reaches it. -/
theorem reaches_of_75 {t f n : Nat} (ht : t ≤ 75) (hn : 0 < n) (hf : 75 * n ≤ 100 * f) :
    reaches t f n = true := by
  simp only [reaches, Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · omega
  · exact Nat.le_trans (Nat.mul_le_mul_right n ht) hf

/-- More votes in favour never turn approval into rejection. -/
theorem reaches_mono {t f g n : Nat} (h : f ≤ g) (hr : reaches t f n = true) :
    reaches t g n = true := by
  simp only [reaches, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- A lower national threshold never makes adoption harder. -/
theorem reaches_antitone {s t f n : Nat} (h : s ≤ t) (hr : reaches t f n = true) :
    reaches s f n = true := by
  simp only [reaches, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨hr.1, Nat.le_trans (Nat.mul_le_mul_right n h) hr.2⟩

/-- Art. 9(6): exactly half is never a majority, whatever the threshold. -/
theorem half_not_majority (t n : Nat) : reaches t n (2 * n) = false := by
  simp [reaches]

/-! ## Best interest of creditors and confirmation (Arts. 2(1)(6), 10) -/

/-- A creditor's position under the plan and in the counterfactual. -/
structure CreditorOutcome where
  /-- Value received under the plan. -/
  underPlan : Nat
  /-- Value in liquidation (piecemeal or going-concern sale) or in the next-best alternative,
      under the normal ranking of liquidation priorities. -/
  alternative : Nat
  dissenting : Bool
  deriving Repr

/-- Art. 2(1)(6): no dissenting creditor is worse off under the plan than in the
    alternative. -/
def bestInterestTest (cs : List CreditorOutcome) : Bool :=
  cs.all fun c => !c.dissenting || decide (c.alternative ≤ c.underPlan)

/-- Assenting creditors are irrelevant to the best-interest test. -/
theorem bestInterest_unanimous (cs : List CreditorOutcome)
    (h : ∀ c ∈ cs, c.dissenting = false) : bestInterestTest cs = true := by
  simp only [bestInterestTest, List.all_eq_true]
  intro c hc; simp [h c hc]

/-- Facts on a plan submitted for confirmation. -/
structure PlanFacts where
  affectsDissenting : Bool := false
  newFinancing : Bool := false
  /-- Workforce before and after (Art. 10(1)(c)). -/
  workforce : Nat := 0
  jobsLost : Nat := 0
  /-- Art. 10(2)(a). -/
  adopted : Bool := false
  /-- Art. 10(2)(b): equal and proportionate treatment within each class. -/
  equalTreatmentInClass : Bool := true
  /-- Art. 10(2)(c). -/
  notified : Bool := true
  creditors : List CreditorOutcome := []
  /-- Art. 10(2) second subparagraph: the plan is challenged on best-interest grounds. -/
  bestInterestChallenged : Bool := false
  /-- Art. 10(2)(e): new financing is necessary and does not unfairly prejudice creditors. -/
  newFinancingJustified : Bool := true
  /-- Art. 10(3): reasonable prospect of preventing insolvency or ensuring viability. -/
  viable : Bool := true
  deriving Repr

/-- Art. 10(1)(c): loss of more than 25 % of the workforce. -/
def PlanFacts.largeJobLoss (p : PlanFacts) : Bool := decide (100 * p.jobsLost > 25 * p.workforce)

/-- Art. 10(1): the plan binds only if confirmed by an authority. -/
def confirmationRequired (p : PlanFacts) : Bool :=
  p.affectsDissenting || p.newFinancing || p.largeJobLoss

/-- Art. 10(2) (b) to (e) and (3): the conditions for confirmation other than adoption. -/
def confirmationConditions (p : PlanFacts) : Bool :=
  p.equalTreatmentInClass && p.notified &&
    (!p.bestInterestChallenged || bestInterestTest p.creditors) &&
    (!p.newFinancing || p.newFinancingJustified) && p.viable

/-- Art. 10(2) and (3): the plan may be confirmed. -/
def confirmable (p : PlanFacts) : Bool := p.adopted && confirmationConditions p

/-- Art. 10(2) second subparagraph: an unchallenged plan cannot be refused for failing the
    best-interest test. -/
theorem unchallenged_bit_irrelevant (p : PlanFacts) (h : p.bestInterestChallenged = false) :
    confirmable p = confirmable { p with creditors := [] } := by
  simp [confirmable, confirmationConditions, h]

/-! ## Cross-class cram-down (Art. 11) -/

/-- A voting class for the purposes of Art. 11. -/
structure PlanClass where
  name : String
  /-- Rank in the normal ranking of liquidation priorities: 0 is the most senior; equal ranks
      are paid pro rata. -/
  rank : Nat
  secured : Bool := false
  equity : Bool := false
  /-- Total claims or interests of the class, in euros (positive). -/
  claim : Nat
  /-- Value the class receives or keeps under the plan. -/
  planValue : Nat
  approved : Bool
  deriving Repr

/-- Art. 11(2): the priority rule chosen by the Member State. -/
inductive PriorityRule where
  /-- Art. 11(1)(c): the relative priority rule (default). -/
  | relative
  /-- Art. 11(2) first subparagraph: the absolute priority rule. -/
  | absolute
  /-- Art. 11(2) second subparagraph: absolute priority with a national derogation; the flag
      records the finding that the derogation is necessary and does not unfairly prejudice any
      affected party. -/
  | absoluteWithDerogation (derogationJustified : Bool)
  deriving DecidableEq, Repr

/-- National options for Art. 11. -/
structure CramDownRules where
  /-- Rank of the ordinary unsecured creditors class. -/
  ordinaryUnsecuredRank : Nat
  /-- Art. 11(1) third subparagraph: minimum number of in-the-money classes under (b)(ii)
      (at least 1). -/
  minInTheMoneyClasses : Nat := 1
  priority : PriorityRule := .relative
  deriving Repr

/-- Art. 11(1)(b)(ii): on a going-concern valuation under the normal ranking of liquidation
    priorities, the class would receive some payment: the claims ranking strictly above it do
    not exhaust the value. -/
def inTheMoney (classes : List PlanClass) (goingConcernValue : Nat) (c : PlanClass) : Bool :=
  decide (((classes.filter (·.rank < c.rank)).map (·.claim)).sum < goingConcernValue)

/-- Art. 11(1)(b)(i): a majority of the voting classes approves, including a secured class or a
    class senior to the ordinary unsecured creditors. -/
def approvalLimbI (r : CramDownRules) (classes : List PlanClass) : Bool :=
  let yes := classes.filter (·.approved)
  decide (classes.length < 2 * yes.length) &&
    yes.any fun c => c.secured || decide (c.rank < r.ordinaryUnsecuredRank)

/-- Art. 11(1)(b)(ii): at least the required number of approving classes are neither equity
    classes nor out of the money. -/
def approvalLimbII (r : CramDownRules) (classes : List PlanClass) (gcv : Nat) : Bool :=
  decide (max 1 r.minInTheMoneyClasses ≤
    (classes.filter fun c => c.approved && !c.equity && inTheMoney classes gcv c).length)

/-- `a` recovers at least as much, proportionally, as `b`. -/
def recoversAtLeast (a b : PlanClass) : Bool := decide (b.planValue * a.claim ≤ a.planValue * b.claim)

/-- `a` recovers strictly more, proportionally, than `b`. -/
def recoversMore (a b : PlanClass) : Bool := decide (b.planValue * a.claim < a.planValue * b.claim)

/-- Art. 11(1)(c): each dissenting class is treated at least as favourably as any other class of
    the same rank and more favourably than any junior class. -/
def relativePriority (classes : List PlanClass) : Bool :=
  classes.all fun d => d.approved || classes.all fun o =>
    (o.rank != d.rank || recoversAtLeast d o) && (!(d.rank < o.rank) || recoversMore d o)

/-- Art. 11(2) first subparagraph: where a junior class receives or keeps anything, each
    dissenting class is satisfied in full. -/
def absolutePriority (classes : List PlanClass) : Bool :=
  classes.all fun d => d.approved ||
    !(classes.any fun o => decide (d.rank < o.rank) && decide (0 < o.planValue)) ||
    decide (d.claim ≤ d.planValue)

/-- Art. 11(1)(d): no class receives or keeps more than the full amount of its claims. -/
def noOverpayment (classes : List PlanClass) : Bool :=
  classes.all fun c => decide (c.planValue ≤ c.claim)

/-- Art. 11(1)(c) or 11(2): the priority condition chosen by the Member State. -/
def priorityOk (r : CramDownRules) (classes : List PlanClass) : Bool :=
  match r.priority with
  | .relative => relativePriority classes
  | .absolute => absolutePriority classes
  | .absoluteWithDerogation j => j || absolutePriority classes

/-- Art. 11(1): the plan can be confirmed over dissenting classes. `art10ok` stands for
    compliance with Art. 10(2) and (3) (point (a)); `debtorAgrees` for the debtor's proposal or
    agreement. -/
def cramDown (r : CramDownRules) (classes : List PlanClass) (gcv : Nat)
    (art10ok debtorAgrees : Bool) : Bool :=
  debtorAgrees && art10ok &&
    (approvalLimbI r classes || approvalLimbII r classes gcv) &&
    priorityOk r classes && noOverpayment classes

/-- Art. 11(1)(b)(ii): the approval of an equity class alone never suffices under limb (ii). -/
theorem equity_alone_insufficient (r : CramDownRules) (classes : List PlanClass) (gcv : Nat)
    (h : ∀ c ∈ classes, c.approved = true → c.equity = true) :
    approvalLimbII r classes gcv = false := by
  have : (classes.filter fun c => c.approved && !c.equity && inTheMoney classes gcv c) = [] := by
    rw [List.filter_eq_nil_iff]
    intro c hc
    cases ha : c.approved <;> simp [ha, h c hc]
  simp only [approvalLimbII, this, List.length_nil]
  simp

/-- Art. 11(1)(b): a plan approved by no class cannot be crammed down. -/
theorem no_approval_no_cramDown (r : CramDownRules) (classes : List PlanClass) (gcv : Nat)
    (a d : Bool) (h : ∀ c ∈ classes, c.approved = false) :
    cramDown r classes gcv a d = false := by
  have h1 : approvalLimbI r classes = false := by
    have : classes.filter (·.approved) = [] := by
      rw [List.filter_eq_nil_iff]; intro c hc; simp [h c hc]
    simp [approvalLimbI, this]
  have h2 : approvalLimbII r classes gcv = false := by
    have : (classes.filter fun c => c.approved && !c.equity && inTheMoney classes gcv c) = [] := by
      rw [List.filter_eq_nil_iff]; intro c hc; simp [h c hc]
    simp only [approvalLimbII, this, List.length_nil]; simp
  simp [cramDown, h1, h2]

/-- Art. 11(1)(c): if every class approves, the relative priority rule is vacuous. -/
theorem relativePriority_of_unanimous (classes : List PlanClass)
    (h : ∀ c ∈ classes, c.approved = true) : relativePriority classes = true := by
  simp only [relativePriority, List.all_eq_true]
  intro c hc; simp [h c hc]

/-- Literal reading of Art. 11(1)(c): a dissenting class that recovers nothing fails the
    relative priority rule as soon as any junior class exists, even one that also receives
    nothing. -/
theorem rpr_fails_of_zero_recovery (classes : List PlanClass) (d o : PlanClass)
    (hd : d ∈ classes) (ho : o ∈ classes) (hdis : d.approved = false) (hz : d.planValue = 0)
    (hj : d.rank < o.rank) : relativePriority classes = false := by
  rw [relativePriority, List.all_eq_false]
  refine ⟨d, hd, ?_⟩
  simp only [hdis, Bool.false_or]
  intro hall
  have := List.all_eq_true.mp hall o ho
  simp [recoversMore, hz, hj] at this

/-- Art. 11(2) with Art. 11(1)(d): under the absolute priority rule, a dissenting class is never
    proportionally worse off than a junior class that receives something. -/
theorem apr_dissenting_not_worse (classes : List PlanClass) (d o : PlanClass)
    (hd : d ∈ classes) (ho : o ∈ classes) (hdis : d.approved = false)
    (hj : d.rank < o.rank) (hp : 0 < o.planValue)
    (hapr : absolutePriority classes = true) (hno : noOverpayment classes = true) :
    recoversAtLeast d o = true := by
  simp only [absolutePriority, List.all_eq_true] at hapr
  have h1 := hapr d hd
  simp only [hdis, Bool.false_or, Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq] at h1
  have hfull : d.claim ≤ d.planValue := by
    rcases h1 with h1 | h1
    · have : (classes.any fun o => decide (d.rank < o.rank) && decide (0 < o.planValue)) = true :=
        List.any_eq_true.mpr ⟨o, ho, by simp [hj, hp]⟩
      rw [this] at h1; cases h1
    · exact h1
  simp only [noOverpayment, List.all_eq_true, decide_eq_true_eq] at hno
  have ho' := hno o ho
  simp only [recoversAtLeast, decide_eq_true_eq]
  calc o.planValue * d.claim ≤ o.claim * d.claim := Nat.mul_le_mul_right _ ho'
    _ = d.claim * o.claim := Nat.mul_comm _ _
    _ ≤ d.planValue * o.claim := Nat.mul_le_mul_right _ hfull

/-! ## Discharge of debt and disqualification (Arts. 20 to 24) -/

/-- Art. 21(1): maximum discharge period, in months. -/
def maxDischargeMonths : Nat := 36

/-- Art. 21(1): the events from which the discharge period may start at the latest. -/
inductive StartEvent where
  /-- Art. 21(1)(a): confirmation of the repayment plan. -/
  | planConfirmation
  /-- Art. 21(1)(a): start of the implementation of the repayment plan. -/
  | planImplementation
  /-- Art. 21(1)(b): decision to open the procedure. -/
  | opening
  /-- Art. 21(1)(b): establishment of the insolvency estate. -/
  | estateEstablished
  deriving DecidableEq, Repr

/-- A discharge procedure, with the starting event chosen by national law and its date. -/
structure DischargeProcedure where
  /-- The procedure includes a repayment plan (Art. 21(1)(a)) or not (Art. 21(1)(b)). -/
  repaymentPlan : Bool
  event : StartEvent
  start : Date
  deriving Repr

/-- Art. 21(1): the starting event matches the type of procedure. -/
def DischargeProcedure.eventValid (p : DischargeProcedure) : Bool :=
  match p.event with
  | .planConfirmation | .planImplementation => p.repaymentPlan
  | .opening | .estateEstablished => !p.repaymentPlan

/-- Grounds for derogation from Arts. 20 to 22 (Art. 23). -/
inductive Derogation where
  /-- Art. 23(1): dishonesty or bad faith (mandatory). -/
  | badFaith
  /-- Art. 23(2)(a): substantial violation of the repayment plan or creditor-protective
      obligations. -/
  | planViolation
  /-- Art. 23(2)(b). -/
  | noCooperation
  /-- Art. 23(2)(c). -/
  | abusiveApplication
  /-- Art. 23(2)(d): further application within a period after a previous discharge or denial. -/
  | repeatApplication
  /-- Art. 23(2)(e). -/
  | costsNotCovered
  /-- Art. 23(2)(f). -/
  | balanceOfRights
  /-- Art. 23(3)(a): protective measures for the main residence or essential assets. -/
  | residenceProtected
  /-- Art. 23(3)(b): main residence not realised. -/
  | residenceNotRealised
  deriving DecidableEq, Repr

/-- National discharge rules. -/
structure DischargeRules where
  /-- The national discharge period in months. -/
  periodMonths : Nat := 36
  /-- Optional derogations the Member State has introduced (Art. 23(2), (3)). -/
  optionalDerogations : List Derogation := []
  /-- Art. 23(5): professions with longer or indefinite disqualification. -/
  longerDisqualificationForRegulatedProfession : Bool := false
  deriving Repr

/-- Art. 21(1): the national period must not exceed three years. -/
def DischargeRules.valid (r : DischargeRules) : Bool := decide (r.periodMonths ≤ maxDischargeMonths)

/-- Art. 23: a derogation applies (bad faith always, the others only if national law uses
    them). -/
def derogationApplies (r : DischargeRules) (grounds : List Derogation) : Bool :=
  grounds.any fun g => g == .badFaith || r.optionalDerogations.contains g

/-- Arts. 21 and 23: the date of full discharge, or `none` where a derogation allows national
    law to deny, restrict or postpone it beyond the Directive's ceiling. -/
def dischargeDate (r : DischargeRules) (p : DischargeProcedure) (grounds : List Derogation) :
    Option Date :=
  if derogationApplies r grounds then none else some (p.start.addMonths r.periodMonths)

/-- Art. 22(1): disqualifications on the sole ground of insolvency cease at the latest at the end
    of the discharge period; `none` where Art. 23 derogations apply, or Art. 23(5) for a
    regulated profession. -/
def disqualificationEnd (r : DischargeRules) (p : DischargeProcedure) (grounds : List Derogation)
    (regulatedProfession : Bool) : Option Date :=
  if regulatedProfession && r.longerDisqualificationForRegulatedProfession then none
  else dischargeDate r p grounds

/-- Art. 21(1): with a valid national period and no derogation, discharge comes at the latest
    three years after the start date. -/
theorem discharge_within_three_years {r : DischargeRules} (hr : r.valid = true)
    {p : DischargeProcedure} (hv : p.start.Valid) {grounds : List Derogation} {d : Date}
    (h : dischargeDate r p grounds = some d) : d ≤ p.start.addMonths 36 := by
  unfold dischargeDate at h
  split at h
  · cases h
  · cases h
    simp only [DischargeRules.valid, maxDischargeMonths] at hr
    exact addMonths_le_addMonths hv (of_decide_eq_true hr)

/-- Art. 23(1): in case of bad faith there is no EU ceiling on the discharge period, whatever the
    national options. -/
theorem badFaith_no_ceiling (r : DischargeRules) (p : DischargeProcedure)
    (grounds : List Derogation) (h : Derogation.badFaith ∈ grounds) :
    dischargeDate r p grounds = none := by
  have : derogationApplies r grounds = true := List.any_eq_true.mpr ⟨_, h, by simp⟩
  simp [dischargeDate, this]

/-- Art. 22(1): outside regulated professions, the disqualification ends with the discharge. -/
theorem disqualification_with_discharge (r : DischargeRules) (p : DischargeProcedure)
    (grounds : List Derogation) :
    disqualificationEnd r p grounds false = dischargeDate r p grounds := by
  simp [disqualificationEnd]

/-- An optional ground the Member State has not introduced has no effect. -/
theorem optional_ground_unused (r : DischargeRules) (p : DischargeProcedure) (g : Derogation)
    (hg : g ≠ .badFaith) (hn : r.optionalDerogations.contains g = false) :
    dischargeDate r p [g] = dischargeDate r p [] := by
  have hn' : g ∉ r.optionalDerogations := by simpa using hn
  simp [dischargeDate, derogationApplies, hg, hn']

/-- Art. 23(4): categories of debt Member States may exclude from discharge. -/
inductive DebtCategory where
  | secured | criminalPenalty | tort | maintenance
  /-- Debts incurred after the application for or opening of the procedure. -/
  | postApplication
  /-- The cost of the discharge procedure. -/
  | procedureCost
  /-- Any other debt (always dischargeable under the Directive). -/
  | ordinary
  deriving DecidableEq, Repr

/-- Art. 23(4): a debt is discharged unless its category is excluded by national law; ordinary
    debts can never be excluded on this basis. -/
def dischargeable (excluded : List DebtCategory) (c : DebtCategory) : Bool :=
  c == .ordinary || !excluded.contains c

/-- Art. 24(1): professional and personal debts that cannot reasonably be separated are treated
    in a single procedure; if separable, national law may choose (Art. 24(2)). -/
def singleProcedureRequired (separable : Bool) : Bool := !separable

/-! ## Protected transactions (Art. 18(4)) -/

/-- Art. 18(4): transactions protected at a minimum. -/
inductive Transaction where
  | planFees | adviceFees | wagesForWorkDone | ordinaryCourse
  /-- A transaction outside the minimum list (protection depends on national law). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 18(1), (3) and (4): the transaction, reasonable and immediately necessary for the
    negotiation, cannot be avoided for being detrimental to the general body of creditors, unless
    the Member State excludes transactions made after the debtor became unable to pay. -/
def protectedTransaction (t : Transaction) (afterCashFlowInsolvency excludeLate : Bool) : Bool :=
  t != .other && !(afterCashFlowInsolvency && excludeLate)

/-! ## Data collection (Art. 29(6) and Reg 2026/2537) -/

/-- Reg 2026/2537 Art. 9: the first reference year. -/
def firstReferenceYear : Nat := 2027

/-- Art. 29(6): data for reference year `y` are communicated by 31 December of `y + 1`. -/
def communicationDeadline (y : Nat) : Date := ⟨y + 1, 12, 31⟩

/-- Reg 2026/2537 Art. 8: a sample of `s` out of `n` meets the 5 % minimum. -/
def sampleSufficient (s n : Nat) : Bool := decide (5 * n ≤ 100 * s)

/-- Reg 2026/2537 Art. 9 second subparagraph: procedures initiated before 17 July 2022 need not
    be communicated. -/
def mustCommunicate (initiated : Date) : Bool := decide ((⟨2022, 7, 17⟩ : Date) ≤ initiated)

/-! ## Amendment of Directive (EU) 2017/1132 (Art. 32) -/

/-- Art. 32: provisions of Directive 2017/1132 from which Member States must derogate, to the
    extent and for the period necessary for preventive restructuring (new Art. 84(4)). -/
def companyLawDerogations : List String :=
  ["58(1)", "68", "72", "73", "74", "79(1)(b)", "80(1)", "81"]

/-- Art. 36 of 32019L1023: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art36Addressees : List String := ["Member States"]

end EuLaw.Company.Restructuring

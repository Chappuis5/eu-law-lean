import EuLawLean.Competition.MergerProcedure

/-!
# Foreign Subsidies Regulation (EU) 2022/2560

Sources, retrieved from CELLAR on 10 December 2026:
* Regulation (EU) 2022/2560 of the European Parliament and of the Council of 14 December 2022 on
  foreign subsidies distorting the internal market, OJ L 330, 23.12.2022, p. 1,
  <http://publications.europa.eu/resource/celex/32022R2560>. Never amended: the only
  consolidated version is 02022R2560-20221223; two corrigenda (32022R2560R(01), R(02) of
  17.9.2024) do not touch the figures modelled here. In force, end of validity 31.12.9999.
* Commission Implementing Regulation (EU) 2023/1441 (FSIR), corrected by 2023/2414: Art. 2(4)
  "working days" are all days other than Saturdays, Sundays and Commission holidays published
  in the OJ; Art. 22(1) a time limit in working days expires at the end of its last working day.
  These are the conventions of the Merger Regulation's Implementing Regulation 2023/914, so
  `MergerProcedure.addWorkingDays` and the Commission holidays 2026-2027 are reused.
* Commission Guidelines on the application of certain provisions of Regulation 2022/2560
  (Art. 46), adopted 9 January 2026, OJ C, C/2026/224, 13.1.2026 (CELEX 52026XC00224), and
  staff working document SWD(2026) 940. Art. 46(1) required them by 12 January 2026.
* Report from the Commission under Art. 52(2), COM(2026) 368, dated 14 July 2026 (CELEX
  52026DC0368), with SWD(2026) 183. Figures to 31 May 2026: 273 notified concentrations
  (247 closed after the preliminary review, three in-depth investigations: e&/PPF, ADNOC/
  Covestro, JD.com/Ceconomy); 5 150 procurement submissions (4 293 declarations, 733
  notifications); no use yet of the Art. 21(5) call-in power. The report makes no legislative
  proposal; it says the Commission "may consider" procedural adjustments to reduce the burden of
  collecting foreign financial contributions. Nothing to model as pending law.

Litigation cited in the review report: Case T-335/26 Goldwind v Commission (action and
application for interim relief lodged 29 May 2026, pending). Not modelled.

## Brief check (corrections in bold where the brief was imprecise)

* Art. 20(3): EU target turnover at least EUR 500 million (established in the Union) and
  combined foreign financial contributions **more than** EUR 50 million in the three years before
  signing: confirmed. **Only the target, the merging undertakings or the joint venture count for
  the turnover test, not the acquirer or the parents.**
* Art. 28: estimated value at least EUR 250 million; lots: **the estimated value must exceed**
  EUR 250 million (Art. 28(2) says "exceeds", Art. 28(1) "equal to or greater") and the lot or
  lots applied for at least EUR 125 million; **plus foreign financial contributions of at least
  EUR 4 million per third country** (Art. 28(1)(b)), which the brief omitted.
* Concentrations: 25 working days preliminary, 90 in depth: confirmed; **+15 working days for
  any commitments (no 55-day condition, unlike the Merger Regulation) and up to 20 working days
  of extensions (Art. 24(4))**. Procurement: 20 working days preliminary (**+10 once**) and
  **110 working days counted from the complete notification, not after the preliminary review
  (+20 once)**; multi-stage procedures: 20 + 20 and 90 (Art. 30(6)).
* Fines: 10 % for failure to notify, gun jumping and circumvention (Arts. 26(3), 33(3)), and
  for breach of commitments, redressive or interim measures (Art. 17(5)); 1 % for incorrect or
  misleading information (Arts. 17(2), 26(2), 33(2)); periodic penalty payments up to 5 % of
  average daily aggregate turnover **per working day of delay** (Art. 17(3)) or **per day of
  non-compliance** (Art. 17(5)(b)): confirmed.
* Art. 38(1): 10-year limitation for ex officio review, from the grant: confirmed; **3 years for
  fines, 5 years for enforcement, absolute cap of twice the period unless a decision was taken**.
* Art. 4(2): EUR 4 million over any three consecutive years: unlikely to distort, confirmed.
  **Art. 4(3) adds a stronger rule: not exceeding the de minimis amount of Art. 3(2) of
  Regulation 1407/2013 (EUR 200 000) per third country over three years: not distortive.** The
  reference is static: Regulation 2023/2831 (EUR 300 000) replaced 1407/2013 "upon its expiry"
  without any correlation clause, so EUR 200 000 is kept (also the Commission's Q&A reading).
* Art. 5: five categories most likely to distort: confirmed.

## Modelling conventions

Amounts are natural numbers of euros. Turnover is the aggregate turnover of the preceding
financial year (Art. 22). Percent caps are rounded down. Working-day deadlines are day numbers
(`Date.toDays`). The substantive tests (benefit, selectivity, Art. 4(1) indicators, Art. 6
balancing) are inputs: the Regulation and the Guidelines give no formula for them.
-/

namespace EuLaw.Competition.ForeignSubsidies

open EuLaw.Time
open EuLaw.Competition.MergerProcedure (addWorkingDays addWorkingDays_add
  addWorkingDays_mono_days addWorkingDays_mono_start)

/-! ## Art. 3: existence of a foreign subsidy -/

/-- Art. 3(2), second subparagraph: who provides the financial contribution. -/
inductive Provider where
  /-- (a) the central government or public authorities at any other level of a third country. -/
  | publicAuthority
  /-- (b) a foreign public entity whose actions can be attributed to the third country. -/
  | attributablePublicEntity
  /-- (c) a private entity whose actions can be attributed to the third country. -/
  | attributablePrivateEntity
  /-- An entity whose actions cannot be attributed to a third country. -/
  | notAttributable
  deriving DecidableEq, Repr

/-- The contribution is provided by a third country within the meaning of Art. 3(2). -/
def Provider.byThirdCountry : Provider → Bool
  | .notAttributable => false
  | _ => true

/-- The elements of Art. 3(1). -/
structure Contribution where
  provider : Provider
  /-- Art. 3(2), first subparagraph: transfer of funds or liabilities, revenue foregone, or
      provision or purchase of goods or services. -/
  financialContribution : Bool
  /-- A benefit is conferred on an undertaking engaging in an economic activity in the internal
      market. -/
  benefit : Bool
  /-- The undertaking failed to provide the information needed to determine whether there is
      a benefit (Art. 16(3)). -/
  benefitInformationWithheld : Bool := false
  /-- Limited, in law or in fact, to one or more undertakings or industries. -/
  limited : Bool
  deriving Repr

/-- Art. 16(3): an undertaking that withholds the information may be deemed to benefit. -/
def Contribution.benefitEstablished (c : Contribution) : Bool :=
  c.benefit || c.benefitInformationWithheld

/-- Art. 3(1): a foreign subsidy exists. -/
def Contribution.isForeignSubsidy (c : Contribution) : Bool :=
  c.financialContribution && c.provider.byThirdCountry && c.benefitEstablished && c.limited

/-- A contribution from an entity not attributable to a third country is never a foreign
    subsidy, whatever its effects. -/
theorem not_attributable (c : Contribution) (h : c.provider = .notAttributable) :
    c.isForeignSubsidy = false := by
  simp [Contribution.isForeignSubsidy, Provider.byThirdCountry, h]

/-- A general measure (not limited to certain undertakings or industries) is not a foreign
    subsidy. -/
theorem general_measure (c : Contribution) (h : c.limited = false) :
    c.isForeignSubsidy = false := by
  simp [Contribution.isForeignSubsidy, h]

/-- Art. 16(3): withholding information on the benefit cannot help the undertaking. -/
theorem withholding_no_escape (c : Contribution) (h : c.benefitInformationWithheld = true)
    (hf : c.financialContribution = true) (hp : c.provider.byThirdCountry = true)
    (hl : c.limited = true) : c.isForeignSubsidy = true := by
  simp [Contribution.isForeignSubsidy, Contribution.benefitEstablished, h, hf, hp, hl]

/-! ## Art. 4(2) and (3): amounts over any period of three consecutive years -/

/-- A foreign subsidy granted to the undertaking: third country (an identifier), date of grant,
    amount in euros. -/
structure Grant where
  country : Nat
  date : Date
  amount : Nat
  deriving Repr, DecidableEq

/-- `d` falls in the three-year period starting on `start`. -/
def inWindow (start d : Date) : Bool := decide (start ≤ d) && decide (d < start.addMonths 36)

/-- Total granted in the three-year period starting on `start`. -/
def windowTotal (gs : List Grant) (start : Date) : Nat :=
  ((gs.filter fun g => inWindow start g.date).map Grant.amount).sum

/-- The largest total over any period of three consecutive years. A period can always be
    moved forward to start on the date of its first grant without losing any grant, so it is
    enough to consider periods starting on a grant date. -/
def maxWindow (gs : List Grant) : Nat := (gs.map fun g => windowTotal gs g.date).foldr max 0

/-- The grants of one third country. -/
def ofCountry (gs : List Grant) (c : Nat) : List Grant := gs.filter fun g => g.country == c

/-- Art. 4(3): the de minimis amount of Art. 3(2), first subparagraph, of Regulation 1407/2013
    (static reference). -/
def deMinimis1407 : Nat := 200000

/-- Art. 4(2): EUR 4 million. -/
def unlikelyThreshold : Nat := 4000000

/-- Art. 4(3): for every third country, at most EUR 200 000 over any three years. -/
def art4_3 (gs : List Grant) : Bool :=
  gs.all fun g => decide (maxWindow (ofCountry gs g.country) ≤ deMinimis1407)

/-- Art. 4(2): at most EUR 4 million in total over any three years. -/
def art4_2 (gs : List Grant) : Bool := decide (maxWindow gs ≤ unlikelyThreshold)

/-- The effect of Art. 4(2) and (3). -/
inductive Presumption where
  /-- Art. 4(3): "shall not be considered to distort". -/
  | notDistortive
  /-- Art. 4(2): "considered unlikely to distort" (rebuttable). -/
  | unlikely
  /-- Assessment on the Art. 4(1) indicators. -/
  | caseByCase
  deriving DecidableEq, Repr

def presumption (gs : List Grant) : Presumption :=
  if art4_3 gs then .notDistortive else if art4_2 gs then .unlikely else .caseByCase

theorem le_foldr_max (l : List Nat) (x : Nat) (h : x ∈ l) : x ≤ l.foldr max 0 := by
  induction l with
  | nil => cases h
  | cons a t ih =>
    simp only [List.foldr]
    rcases List.mem_cons.mp h with h | h
    · subst h; exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih h) (Nat.le_max_right _ _)

/-- Every three-year period starting on a grant date is covered by `maxWindow`. -/
theorem windowTotal_le_maxWindow (gs : List Grant) (g : Grant) (h : g ∈ gs) :
    windowTotal gs g.date ≤ maxWindow gs :=
  le_foldr_max _ _ (List.mem_map.mpr ⟨g, h, rfl⟩)

/-- The Art. 4(2) presumption bounds every three-year period starting on a grant. -/
theorem art4_2_bound (gs : List Grant) (h : art4_2 gs = true) (g : Grant) (hg : g ∈ gs) :
    windowTotal gs g.date ≤ 4000000 := by
  have h1 := windowTotal_le_maxWindow gs g hg
  have h2 : maxWindow gs ≤ 4000000 := by
    unfold art4_2 unlikelyThreshold at h; exact of_decide_eq_true h
  omega

/-- No foreign subsidy at all: not distortive. -/
theorem presumption_nil : presumption [] = .notDistortive := rfl

/-- Art. 4(3) takes precedence: whenever it applies, the outcome is "not distortive". -/
theorem presumption_of_art4_3 (gs : List Grant) (h : art4_3 gs = true) :
    presumption gs = .notDistortive := by simp [presumption, h]

/-! ## Art. 5: categories most likely to distort -/

/-- Features of a foreign subsidy relevant to Art. 5(1). -/
structure Features where
  /-- (a) the undertaking would likely go out of business in the short or medium term without
      any subsidy. -/
  ailing : Bool := false
  /-- (a) a restructuring plan capable of leading to long-term viability, with a significant
      own contribution. -/
  viableRestructuringPlan : Bool := false
  /-- (b) the subsidy is a guarantee for the debts or liabilities of the undertaking. -/
  guarantee : Bool := false
  guaranteeUnlimitedInAmount : Bool := false
  guaranteeUnlimitedInDuration : Bool := false
  /-- (c) an export financing measure not in line with the OECD Arrangement. -/
  exportFinancingNotOECD : Bool := false
  /-- (d) the subsidy directly facilitates a concentration. -/
  facilitatesConcentration : Bool := false
  /-- (e) it enables an unduly advantageous tender. -/
  undulyAdvantageousTender : Bool := false
  deriving Repr

/-- Art. 5(1)(b): "without any limitation as to the amount or the duration". The model reads
    this as unlimited in both respects (no limitation of any kind); a guarantee capped in amount
    or in time is assessed under Art. 4(1) instead. The e& and ADNOC guarantees were unlimited
    in both respects, so the case practice does not settle the point. -/
def Features.unlimitedGuarantee (f : Features) : Bool :=
  f.guarantee && f.guaranteeUnlimitedInAmount && f.guaranteeUnlimitedInDuration

/-- Art. 5(1): the subsidy falls into a category most likely to distort. -/
def Features.mostLikely (f : Features) : Bool :=
  (f.ailing && !f.viableRestructuringPlan) || f.unlimitedGuarantee || f.exportFinancingNotOECD ||
    f.facilitatesConcentration || f.undulyAdvantageousTender

/-- Art. 5(1)(a): a viable restructuring plan with a significant own contribution takes a
    subsidy to an ailing undertaking out of the category. -/
theorem ailing_with_plan (f : Features) (hp : f.viableRestructuringPlan = true)
    (hb : f.unlimitedGuarantee = false) (he : f.exportFinancingNotOECD = false)
    (hc : f.facilitatesConcentration = false) (ht : f.undulyAdvantageousTender = false) :
    f.mostLikely = false := by
  simp [Features.mostLikely, hp, hb, he, hc, ht]

/-! ## Arts. 4 to 7, 11: the finding and the decision in an ex officio review -/

/-- The assessment of one foreign subsidy (or set of subsidies) to the undertaking. -/
structure Assessment where
  subsidy : Bool
  grants : List Grant
  features : Features
  /-- Art. 5(2): the undertaking showed that a subsidy in an Art. 5 category does not distort
      in the specific circumstances. -/
  rebutted : Bool := false
  /-- Art. 4(1): finding on the indicators (amount, nature, situation of the undertaking,
      level of activity, purpose and use), outside the Art. 5 categories; it also rebuts the
      Art. 4(2) presumption. -/
  indicatorsShowDistortion : Bool := false
  /-- Art. 6: the positive effects outweigh the distortion. -/
  positiveEffectsOutweigh : Bool := false
  /-- Art. 7(2), (3): the commitments offered fully and effectively remedy the distortion. -/
  commitmentsSufficient : Bool := false
  deriving Repr

/-- Arts. 4 and 5: the subsidy distorts the internal market. Art. 4(3) excludes any distortion;
    in an Art. 5 category distortion follows unless rebutted; otherwise the indicators decide. -/
def Assessment.distorts (a : Assessment) : Bool :=
  a.subsidy && presumption a.grants != .notDistortive &&
    (if a.features.mostLikely then !a.rebutted else a.indicatorsShowDistortion)

/-- Decisions closing an ex officio in-depth investigation (Art. 11). -/
inductive ExOfficioDecision where
  /-- Art. 11(4): no objection (preliminary assessment not confirmed, or outweighed). -/
  | noObjection
  /-- Art. 11(3): decision with commitments. -/
  | commitments
  /-- Art. 11(2): decision with redressive measures (Art. 7(4)). -/
  | redressiveMeasures
  deriving DecidableEq, Repr

/-- Art. 11(2) to (4) with Art. 6 and Art. 7(1). -/
def Assessment.exOfficio (a : Assessment) : ExOfficioDecision :=
  if !a.distorts || a.positiveEffectsOutweigh then .noObjection
  else if a.commitmentsSufficient then .commitments else .redressiveMeasures

/-- Art. 4(3): subsidies within the de minimis amount per third country never lead to measures. -/
theorem deMinimis_no_measures (a : Assessment) (h : art4_3 a.grants = true) :
    a.exOfficio = .noObjection := by
  simp [Assessment.exOfficio, Assessment.distorts, presumption_of_art4_3 _ h]

/-- Art. 11(4)(b): a distortion outweighed by positive effects ends in no objection. -/
theorem outweighed_no_objection (a : Assessment) (h : a.positiveEffectsOutweigh = true) :
    a.exOfficio = .noObjection := by
  simp [Assessment.exOfficio, h]

/-- Art. 7(1): the Commission imposes redressive measures only if no sufficient commitments
    were offered. -/
theorem redressive_only_without_commitments (a : Assessment)
    (h : a.exOfficio = .redressiveMeasures) : a.commitmentsSufficient = false := by
  unfold Assessment.exOfficio at h
  split at h
  · cases h
  · split at h
    · cases h
    · simpa using ‹¬ a.commitmentsSufficient = true›

/-- Art. 7(6): repayment of the subsidy with interest is accepted as a commitment only if it is
    transparent, verifiable and effective. -/
def repaymentAcceptable (transparent verifiable effective : Bool) : Bool :=
  transparent && verifiable && effective

/-- Art. 9(2): ex officio reviews of public procurement concern only awarded contracts and never
    cancel the award or terminate the contract. -/
def exOfficioProcurementReview (awarded : Bool) : Bool := awarded

/-- Art. 12(2): no interim measures in public procurement procedures. -/
def interimMeasuresAvailable (procurement riskOfSeriousDamage sufficientIndications : Bool) :
    Bool :=
  !procurement && riskOfSeriousDamage && sufficientIndications

theorem no_interim_in_procurement (r s : Bool) : interimMeasuresAvailable true r s = false := rfl

/-! ## Arts. 17, 26 and 33: fines and periodic penalty payments -/

/-- The infringements sanctioned by the Regulation. -/
inductive Infringement where
  /-- Art. 17(1)(a) to (e): information requests, inspections, access to the file. -/
  | procedural
  /-- Art. 26(2), Art. 33(2): incorrect or misleading information in a notification or
      declaration. -/
  | incorrectNotification
  /-- Art. 17(5): breach of a decision with commitments, interim or redressive measures, or of
      an Art. 8 information obligation. -/
  | nonCompliance
  /-- Art. 26(3)(a), Art. 33(3)(a): failure to notify. -/
  | failureToNotify
  /-- Art. 26(3)(b): implementing a notified concentration in breach of the standstill. -/
  | gunJumping
  /-- Art. 26(3)(c): implementing a prohibited concentration. -/
  | implementingProhibited
  /-- Art. 26(3)(d), Art. 33(3)(b): circumvention (Art. 39(1)). -/
  | circumvention
  deriving DecidableEq, Repr

/-- Ceiling in percent of the aggregate turnover of the preceding financial year. -/
def Infringement.capPercent : Infringement → Nat
  | .procedural | .incorrectNotification => 1
  | _ => 10

/-- The maximum fine. -/
def fineCap (i : Infringement) (turnover : Nat) : Nat := turnover * i.capPercent / 100

/-- The maximum periodic penalty payment for `days` days (working days of delay under
    Art. 17(3), days of non-compliance under Art. 17(5)(b)): 5 % of the average daily turnover
    per day, `daysInYear` the length of the preceding financial year. Rounded down once. -/
def periodicCap (turnover daysInYear days : Nat) : Nat :=
  turnover * 5 * days / (100 * daysInYear)

/-- No fine exceeds 10 % of turnover. -/
theorem fineCap_le_ten (i : Infringement) (t : Nat) : fineCap i t ≤ t * 10 / 100 := by
  unfold fineCap
  apply Nat.div_le_div_right
  cases i <;> simp [Infringement.capPercent] <;> omega

/-- Information failures cost at most a tenth of the substantive maximum. -/
theorem information_tenth (t : Nat) :
    fineCap .incorrectNotification t ≤ fineCap .failureToNotify t := by
  unfold fineCap; simp [Infringement.capPercent]
  exact Nat.div_le_div_right (by omega)

/-- A full financial year of periodic penalty payments is at most 5 % of annual turnover. -/
theorem periodic_full_year (t n : Nat) (hn : 0 < n) : periodicCap t n n = t * 5 / 100 := by
  unfold periodicCap
  exact Nat.mul_div_mul_right _ _ hn

/-- Art. 17(4): before fining for an information failure the Commission sets a final time limit
    of two weeks. -/
def finalTimeLimit (set : Date) : Nat := set.toDays + 14

/-! ## Chapter 3: concentrations (Arts. 19 to 26) -/

/-- Art. 20(1), (2): the form of the concentration. -/
inductive Kind where
  | acquisition
  | merger
  | jointVenture
  deriving DecidableEq, Repr

/-- An undertaking concerned, with its group (Art. 22(4)) and contributions aggregated under
    Art. 23. -/
structure Undertaking where
  establishedInUnion : Bool
  /-- Turnover in the Union in the preceding financial year (Art. 22), euros. -/
  unionTurnover : Nat
  /-- Foreign financial contributions from all third countries in the three years before the
      signing, the announcement of the public bid or the acquisition of a controlling interest. -/
  ffc : Nat
  deriving Repr

/-- The facts of Art. 20. -/
structure Concentration where
  kind : Kind
  /-- The acquirers, the merging undertakings, or the parents of the joint venture. -/
  parties : List Undertaking
  /-- The acquired undertaking (or the parts acquired, Art. 22(2)) or the joint venture; `none`
      for a merger. -/
  target : Option Undertaking := none
  /-- Art. 20(4): temporary holdings by financial institutions, insolvency office-holders,
      financial holding undertakings. -/
  excepted : Bool := false
  deriving Repr

/-- Art. 20(3)(a): the undertakings whose turnover counts. -/
def Concentration.turnoverTested (c : Concentration) : List Undertaking :=
  match c.kind with
  | .merger => c.parties
  | _ => c.target.toList

/-- Art. 20(3)(b)(i) to (iii): the undertakings whose contributions are combined. -/
def Concentration.ffcTested (c : Concentration) : List Undertaking := c.parties ++ c.target.toList

/-- Combined foreign financial contributions. -/
def Concentration.combinedFFC (c : Concentration) : Nat := (c.ffcTested.map Undertaking.ffc).sum

/-- Art. 20(3) with the turnover threshold `t` (EUR 500 million; Art. 49(1) allows the
    Commission to move it by up to 20 % by delegated act). -/
def Concentration.notifiableAt (t : Nat) (c : Concentration) : Bool :=
  !c.excepted &&
    c.turnoverTested.any (fun u => u.establishedInUnion && decide (t ≤ u.unionTurnover)) &&
    decide (50000000 < c.combinedFFC)

/-- Art. 20(3): a notifiable concentration. -/
def Concentration.notifiable (c : Concentration) : Bool := c.notifiableAt 500000000

/-- In an acquisition the acquirer's turnover is irrelevant: only the target's counts. -/
theorem acquirer_turnover_irrelevant (c : Concentration) (h : c.kind = .acquisition)
    (ps : List Undertaking) :
    ({ c with parties := ps }).turnoverTested = c.turnoverTested := by
  simp [Concentration.turnoverTested, h]

/-- Without an EU target, joint venture or merging undertaking above the threshold, no
    notification however large the parties' foreign contributions. -/
theorem below_turnover_not_notifiable (c : Concentration)
    (h : ∀ u ∈ c.turnoverTested, u.unionTurnover < 500000000) : c.notifiable = false := by
  simp only [Concentration.notifiable, Concentration.notifiableAt, Bool.and_eq_false_iff]
  left; right
  simp only [List.any_eq_false, Bool.and_eq_true, decide_eq_true_eq, not_and]
  intro u hu _; have := h u hu; omega

/-- Exactly EUR 50 million of combined contributions is not enough ("more than"). -/
theorem ffc_strict (c : Concentration) (h : c.combinedFFC ≤ 50000000) :
    c.notifiable = false := by
  simp [Concentration.notifiable, Concentration.notifiableAt]; intros; omega

/-- A lower turnover threshold catches at least the same concentrations. -/
theorem notifiableAt_mono {t t' : Nat} (h : t' ≤ t) (c : Concentration)
    (hc : c.notifiableAt t = true) : c.notifiableAt t' = true := by
  simp only [Concentration.notifiableAt, Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq,
    List.any_eq_true] at hc ⊢
  obtain ⟨⟨hx, u, hu, he, ht⟩, hf⟩ := hc
  exact ⟨⟨hx, u, hu, he, Nat.le_trans h ht⟩, hf⟩

/-- Art. 21(5): the Commission may call in any concentration before its implementation; it is
    then deemed notifiable. -/
def Concentration.mustNotify (c : Concentration) (calledIn implemented : Bool) : Bool :=
  c.notifiable || (calledIn && !implemented)

/-- Guidelines (Art. 46(1)(c)), call-in: the Commission is unlikely to call in a concentration
    whose parties received less than EUR 4 million of foreign contributions in the three
    years before. A policy statement, not a legal bar. -/
def callInUnlikely (ffc : Nat) : Bool := decide (ffc < 4000000)

/-- Art. 22(2), second subparagraph: two acquisitions of parts between the same persons within
    two years are one concentration arising on the date of the latest. -/
def sameConcentration (first second : Date) : Bool :=
  decide (first ≤ second) && decide (second < first.addMonths 24)

/-- Art. 19: only foreign subsidies granted in the three years before the signing (or bid,
    or acquisition of control) are assessed. -/
def assessedInConcentration (signing grant : Date) : Bool :=
  decide (grant ≤ signing) && decide (signing < grant.addMonths 36)

/-! ### Art. 24 and Art. 25: standstill and time limits -/

/-- The in-depth investigation of a notified concentration. -/
structure ConcInDepth where
  /-- Art. 24(1)(b): commitments offered under Art. 7. -/
  commitments : Bool := false
  /-- Art. 24(4): the parties' single request (working day after opening, working days). -/
  partiesRequest : Option (Nat × Nat) := none
  /-- Art. 24(4): extensions by the Commission with the parties' agreement. -/
  commissionExtension : Nat := 0
  deriving Repr

/-- Art. 24(4): the parties' request counts if made by the 15th working day; total at most 20. -/
def ConcInDepth.extension (r : ConcInDepth) : Nat :=
  let parties := match r.partiesRequest with
    | some (d, x) => if d ≤ 15 then x else 0
    | none => 0
  min 20 (parties + r.commissionExtension)

/-- Art. 24(1)(b), Art. 25(4): working days of the in-depth investigation. -/
def ConcInDepth.workingDays (r : ConcInDepth) : Nat :=
  90 + (if r.commitments then 15 else 0) + r.extension

/-- Art. 24(1)(a), Art. 25(2): the preliminary review lasts 25 working days. -/
def preliminaryConc : Nat := 25

/-- The in-depth investigation lasts between 90 and 125 working days. -/
theorem ConcInDepth.bounds (r : ConcInDepth) : 90 ≤ r.workingDays ∧ r.workingDays ≤ 125 := by
  have : r.extension ≤ 20 := Nat.min_le_left _ _
  unfold ConcInDepth.workingDays; split <;> omega

/-- Unlike Art. 10(3) of the Merger Regulation, commitments extend the FSR in-depth period
    whenever they are offered, even before working day 55. -/
theorem commitments_always_extend (r : ConcInDepth) (h : r.commitments = true) :
    r.workingDays = 105 + r.extension := by
  simp [ConcInDepth.workingDays, h]

/-- A concentration decision is due within 150 working days of the complete notification. -/
theorem conc_overall_bound (hol : List Date) (receipt opening : Nat) (r : ConcInDepth)
    (h : opening ≤ addWorkingDays hol receipt preliminaryConc) :
    addWorkingDays hol opening r.workingDays ≤ addWorkingDays hol receipt 150 := by
  calc addWorkingDays hol opening r.workingDays
      ≤ addWorkingDays hol (addWorkingDays hol receipt 25) 125 :=
        Nat.le_trans (addWorkingDays_mono_start hol h _)
          (addWorkingDays_mono_days hol _ (ConcInDepth.bounds r).2)
    _ = addWorkingDays hol receipt 150 := (addWorkingDays_add hol receipt 25 125).symm

/-- Art. 25(3) decisions. -/
inductive ConcDecision where
  | commitments
  | noObjection
  | prohibition
  deriving DecidableEq, Repr

/-- Art. 25(3) with Art. 6: the decision after an in-depth investigation. -/
def Assessment.concentration (a : Assessment) : ConcDecision :=
  if !a.distorts || a.positiveEffectsOutweigh then .noObjection
  else if a.commitmentsSufficient then .commitments else .prohibition

/-- A notified concentration's review. -/
structure ConcCase where
  /-- Receipt of the complete notification. -/
  receipt : Date
  /-- Day of the opening of the in-depth investigation, if any. -/
  opening : Option Nat := none
  inDepth : ConcInDepth := {}
  /-- Day and content of an Art. 25(3) decision. -/
  decision : Option (Nat × ConcDecision) := none
  /-- Art. 24(3): derogation from the standstill. -/
  derogation : Bool := false
  deriving Repr

/-- End of the preliminary review. -/
def ConcCase.preliminaryEnd (hol : List Date) (c : ConcCase) : Nat :=
  addWorkingDays hol c.receipt.toDays preliminaryConc

/-- Art. 25(2): an opening counts only if made after the receipt and within the 25 working
    days. -/
def ConcCase.validOpening (hol : List Date) (c : ConcCase) : Option Nat :=
  match c.opening with
  | some o => if c.receipt.toDays ≤ o ∧ o ≤ c.preliminaryEnd hol then some o else none
  | none => none

/-- Last day of the standstill without a decision (Art. 24(1)(a), (b); Art. 25(4)). -/
def ConcCase.standstillEnd (hol : List Date) (c : ConcCase) : Nat :=
  match c.validOpening hol with
  | some o => addWorkingDays hol o c.inDepth.workingDays
  | none => c.preliminaryEnd hol

/-- The standstill lasts at least the 25 working days of the preliminary review. -/
theorem ConcCase.preliminaryEnd_le_standstillEnd (hol : List Date) (c : ConcCase) :
    c.preliminaryEnd hol ≤ c.standstillEnd hol := by
  unfold ConcCase.standstillEnd ConcCase.validOpening
  cases hop : c.opening with
  | none => exact Nat.le_refl _
  | some o =>
    by_cases ho : c.receipt.toDays ≤ o ∧ o ≤ c.preliminaryEnd hol
    · simp only [ho, and_self, ite_true]
      unfold ConcCase.preliminaryEnd preliminaryConc
      exact Nat.le_trans
        (addWorkingDays_mono_days hol _ (by have := (ConcInDepth.bounds c.inDepth).1; omega))
        (addWorkingDays_mono_start hol ho.1 _)
    · simp only [ho, ite_false]; exact Nat.le_refl _

/-- Art. 24 and Art. 25(4): the concentration may be implemented on day `d`. -/
def ConcCase.mayImplement (hol : List Date) (c : ConcCase) (d : Nat) : Bool :=
  c.derogation ||
    match c.decision with
    | some (dd, k) => if dd ≤ d then k != .prohibition else decide (c.standstillEnd hol < d)
    | none => decide (c.standstillEnd hol < d)

/-- Art. 24(1)(a): absent a derogation or a decision, no implementation during the first
    25 working days. -/
theorem no_implementation_in_preliminary (hol : List Date) (c : ConcCase)
    (hd : c.derogation = false) (hn : c.decision = none) (d : Nat)
    (h : c.mayImplement hol d = true) : c.preliminaryEnd hol < d := by
  simp only [ConcCase.mayImplement, hd, hn, Bool.false_or, decide_eq_true_eq] at h
  have := ConcCase.preliminaryEnd_le_standstillEnd hol c
  omega

/-- Art. 25(3)(c): after a prohibition the concentration may never be implemented (absent a
    derogation). -/
theorem prohibited_never (hol : List Date) (c : ConcCase) (hd : c.derogation = false) (dd d : Nat)
    (hp : c.decision = some (dd, .prohibition)) (h : dd ≤ d) : c.mayImplement hol d = false := by
  simp [ConcCase.mayImplement, hd, hp, h]

/-- Art. 25(4): without a decision, the concentration may be implemented once the period has
    elapsed. -/
theorem tacit_clearance (hol : List Date) (c : ConcCase) (hn : c.decision = none) (d : Nat)
    (h : c.standstillEnd hol < d) : c.mayImplement hol d = true := by
  simp [ConcCase.mayImplement, hn, h]

/-! ## Chapter 4: public procurement (Arts. 27 to 33) -/

/-- The facts of Art. 28 for one economic operator in one procedure. -/
structure Tender where
  /-- Estimated value of the procurement or framework agreement net of VAT. -/
  estimatedValue : Nat
  /-- The procurement is divided into lots. -/
  lots : Bool := false
  /-- Value of the lot, or aggregate value of all the lots applied for. -/
  lotsAppliedValue : Nat := 0
  /-- Aggregate foreign financial contributions of the operator, its subsidiaries without
      commercial autonomy, holding companies and main subcontractors and suppliers, in the
      three years before notification, per third country. -/
  ffcPerCountry : List Nat
  /-- Art. 28(3): Directive 2009/81/EC (defence and security). -/
  defence : Bool := false
  /-- Art. 28(4): negotiated procedure for extreme urgency (Art. 32(2)(c) of 2014/24). -/
  extremeUrgency : Bool := false
  /-- Art. 28(5): only one particular operator can perform. -/
  singleOperator : Bool := false
  deriving Repr

/-- Art. 28(1)(b): EUR 4 million or more from at least one third country. -/
def Tender.ffcTest (t : Tender) : Bool := t.ffcPerCountry.any fun x => decide (4000000 ≤ x)

/-- Art. 28(1)(a) and 28(2): the value test. With lots, Art. 28(2) requires the estimated value
    to exceed EUR 250 million (strictly) and the lots applied for to reach EUR 125 million. -/
def Tender.valueTest (t : Tender) : Bool :=
  if t.lots then decide (250000000 < t.estimatedValue) && decide (125000000 ≤ t.lotsAppliedValue)
  else decide (250000000 ≤ t.estimatedValue)

/-- Art. 28: a notifiable foreign financial contribution. -/
def Tender.notifiable (t : Tender) : Bool :=
  !t.defence && !t.extremeUrgency && !t.singleOperator && t.valueTest && t.ffcTest

/-- What the operator submits. -/
inductive Submission where
  /-- Art. 29(1): notification of all foreign financial contributions. -/
  | notification
  /-- Art. 29(1): declaration listing the contributions and confirming they are not
      notifiable. -/
  | declaration
  /-- Art. 28(5): information to the Commission, not a notification. -/
  | information
  /-- Outside Chapter 4. -/
  | nothing
  deriving DecidableEq, Repr

/-- Arts. 28 and 29(1). Declarations are required in procedures meeting the value test
    (Commission practice and Q&A: "in all other cases" of Art. 29(1) read with Art. 28(6)). -/
def Tender.submission (t : Tender) : Submission :=
  if t.defence || t.extremeUrgency then .nothing
  else if t.singleOperator then
    (if decide (250000000 ≤ t.estimatedValue) && t.ffcTest then .information else .nothing)
  else if t.notifiable then .notification
  else if t.valueTest then .declaration else .nothing

/-- The contribution threshold is per third country, not aggregate: EUR 3.9 million from each of
    three countries triggers no notification. Contrast concentrations, where all third countries
    are added up (Art. 20(3)(b)). -/
theorem per_country (v : Nat) :
    ({ estimatedValue := v, ffcPerCountry := [3900000, 3900000, 3900000] } : Tender).notifiable
      = false := by
  simp [Tender.notifiable, Tender.ffcTest]

/-- Art. 28(1) and (2) differ at exactly EUR 250 million: undivided, notifiable; with lots, not
    ("exceeds"). -/
theorem lots_strict :
    ({ estimatedValue := 250000000, ffcPerCountry := [4000000] } : Tender).notifiable = true ∧
    ({ estimatedValue := 250000000, lots := true, lotsAppliedValue := 250000000,
       ffcPerCountry := [4000000] } : Tender).notifiable = false := by decide

/-- A notifiable operator notifies. -/
theorem notifiable_submission (t : Tender) (h : t.notifiable = true) :
    t.submission = .notification := by
  have hd : t.defence = false := by simp [Tender.notifiable] at h; exact h.1.1.1.1
  have hu : t.extremeUrgency = false := by simp [Tender.notifiable] at h; exact h.1.1.1.2
  have hs : t.singleOperator = false := by simp [Tender.notifiable] at h; exact h.1.1.2
  simp [Tender.submission, hd, hu, hs, h]

/-- Art. 29(5): a subcontractor or supplier is main when it ensures key elements of performance
    and in any case when its share exceeds 20 % of the tender value. -/
def isMain (keyElements : Bool) (share tenderValue : Nat) : Bool :=
  keyElements || decide (20 * tenderValue < 100 * share)

/-- Art. 29(1): number of submissions: once in an open procedure, twice (request to participate,
    then tender) in a multi-stage procedure. -/
def submissions (multiStage : Bool) : Nat := if multiStage then 2 else 1

/-- Art. 29(3), (4): 10 working days to supply a missing notification or complete one. -/
def regularisationDeadline (hol : List Date) (request : Date) : Nat :=
  addWorkingDays hol request.toDays 10

/-! ### Art. 30 and Art. 32: time limits and award -/

/-- Art. 30 options. -/
structure PPReview where
  /-- Art. 30(2): extension of the preliminary review by 10 working days, once. -/
  preliminaryExtended : Bool := false
  /-- Art. 30(3): in-depth investigation opened. -/
  inDepth : Bool := false
  /-- Art. 30(5): extension by 20 working days, once. -/
  inDepthExtended : Bool := false
  deriving Repr

/-- Art. 30(2): 20 or 30 working days from the complete notification. -/
def PPReview.preliminaryDays (r : PPReview) : Nat := if r.preliminaryExtended then 30 else 20

/-- Art. 30(5): 110 or 130 working days from the complete notification. -/
def PPReview.inDepthDays (r : PPReview) : Nat := if r.inDepthExtended then 130 else 110

/-- Art. 30(6): multi-stage procedure, in-depth decision within 90 (or 110) working days of the
    completed updated notification. -/
def PPReview.multiStageInDepthDays (r : PPReview) : Nat := if r.inDepthExtended then 110 else 90

/-- Last day on which the Commission may decide: the award is suspended until then. -/
def PPReview.deadline (hol : List Date) (r : PPReview) (receipt : Date) : Nat :=
  addWorkingDays hol receipt.toDays (if r.inDepth then r.inDepthDays else r.preliminaryDays)

/-- Procurement reviews end within 130 working days, shorter than the 150 of concentrations. -/
theorem pp_overall_bound (r : PPReview) :
    (if r.inDepth then r.inDepthDays else r.preliminaryDays) ≤ 130 := by
  unfold PPReview.inDepthDays PPReview.preliminaryDays; split <;> split <;> omega

/-- Art. 31 decisions. -/
inductive PPDecision where
  | commitments
  | prohibitionOfAward
  | noObjection
  deriving DecidableEq, Repr

/-- Art. 31(1) to (3). -/
def Assessment.procurement (a : Assessment) : PPDecision :=
  if !a.distorts || a.positiveEffectsOutweigh then .noObjection
  else if a.commitmentsSufficient then .commitments else .prohibitionOfAward

/-- Art. 32(1), (2), (5) and (4): may the contract be awarded on day `d` to the notifying
    operator? Other procedural steps continue. -/
def mayAwardToNotifier (hol : List Date) (r : PPReview) (receipt : Date)
    (decision : Option (Nat × PPDecision)) (d : Nat) : Bool :=
  match decision with
  | some (dd, k) =>
    if dd ≤ d then k != .prohibitionOfAward else decide (r.deadline hol receipt < d)
  | none => decide (r.deadline hol receipt < d)

/-- Art. 32(2): if the Commission does not decide in time, the contract may be awarded,
    including to the notifying operator. -/
theorem pp_tacit (hol : List Date) (r : PPReview) (receipt : Date) (d : Nat)
    (h : r.deadline hol receipt < d) : mayAwardToNotifier hol r receipt none d = true := by
  simp [mayAwardToNotifier, h]

/-- Art. 31(2): after a prohibition the contract may never be awarded to that operator. -/
theorem pp_prohibited (hol : List Date) (r : PPReview) (receipt : Date) (dd d : Nat)
    (h : dd ≤ d) : mayAwardToNotifier hol r receipt (some (dd, .prohibitionOfAward)) d = false := by
  simp [mayAwardToNotifier, h]

/-- Art. 32(3): an operator that submitted a declaration may be awarded the contract at once
    unless the Commission opened a review (Arts. 29(8), 30(3), 30(4)). -/
def mayAwardToDeclarant (reviewOpened : Bool) : Bool := !reviewOpened

/-! ## Art. 38: limitation periods -/

/-- The three limitation periods. -/
inductive Power where
  /-- Art. 38(1): ex officio review (Arts. 10 and 11), 10 years from the grant. -/
  | review
  /-- Art. 38(2): fines and periodic penalty payments, 3 years from the infringement. -/
  | fines
  /-- Art. 38(3): enforcement of fines, 5 years from the decision. -/
  | enforcement
  deriving DecidableEq, Repr

def Power.years : Power → Nat
  | .review => 10
  | .fines => 3
  | .enforcement => 5

/-- The facts relevant to limitation. -/
structure Limitation where
  power : Power
  /-- Grant of the subsidy, end of the infringement, or fining decision. -/
  start : Date
  /-- Interrupting actions (Arts. 10, 13, 14, 15 for review), chronological. -/
  interruptions : List Date := []
  /-- Art. 38(4)(a), (b): a decision under Art. 10 or 11, or a fine, has been adopted. -/
  decisionTaken : Bool := false
  /-- Art. 38(5): days of pending proceedings before the Court of Justice. -/
  suspensionDays : Nat := 0
  deriving Repr

/-- Last day of a period of `y` years from `d`. -/
def yearsEnd (y : Nat) (d : Date) : Nat := (d.addMonths (12 * y)).toDays

/-- Art. 38(1) to (3): the date from which the period runs afresh: the last interruption made
    while the period was still running. -/
def anchor (y : Nat) : Date → List Date → Date
  | a, [] => a
  | a, i :: is => if a ≤ i ∧ i.toDays ≤ yearsEnd y a then anchor y i is else anchor y a is

/-- Art. 38(4): the absolute cap of twice the period applies to enforcement always, and to the
    other powers only while no decision has been taken. -/
def Limitation.capped (l : Limitation) : Bool :=
  match l.power with
  | .enforcement => true
  | _ => !l.decisionTaken

/-- Day number of the last day on which the power may be exercised. -/
def Limitation.expiry (l : Limitation) : Nat :=
  let ordinary := yearsEnd l.power.years (anchor l.power.years l.start l.interruptions)
  (if l.capped then min ordinary (yearsEnd (2 * l.power.years) l.start) else ordinary)
    + l.suspensionDays

/-- Exercising the power on `d` comes too late. -/
def Limitation.timeBarred (l : Limitation) (d : Date) : Bool := decide (l.expiry < d.toDays)

/-- Without interruptions the period is the ordinary one, never more. -/
theorem expiry_no_interruption (l : Limitation) (h : l.interruptions = []) :
    l.expiry ≤ yearsEnd l.power.years l.start + l.suspensionDays := by
  unfold Limitation.expiry
  simp only [h, anchor]
  split
  · exact Nat.add_le_add_right (Nat.min_le_left _ _) _
  · exact Nat.le_refl _

/-- While capped, no chain of interruptions extends the period beyond twice its length (plus
    suspensions). -/
theorem expiry_capped (l : Limitation) (h : l.capped = true) :
    l.expiry ≤ yearsEnd (2 * l.power.years) l.start + l.suspensionDays := by
  unfold Limitation.expiry; simp only [h, ite_true]
  exact Nat.add_le_add_right (Nat.min_le_right _ _) _

/-! ## Arts. 46, 49, 50, 52, 53, 54: dates and empowerments -/

/-- Art. 54(2): application from 12 July 2023. -/
def applicationDate : Date := ⟨2023, 7, 12⟩

/-- Art. 54(4): Arts. 21 and 29 (notification obligations) apply from 12 October 2023. -/
def notificationsFrom : Date := ⟨2023, 10, 12⟩

/-- Art. 53(1): subsidies granted in the five years before 12 July 2023 are covered if they
    distort after that date. -/
def subsidyInTime (grant : Date) : Bool := decide (Date.mk 2018 7 12 ≤ grant)

/-- Art. 53(3): concentrations signed (bid announced, control acquired) before 12 July 2023
    are outside the Regulation. -/
def concentrationInTime (signing : Date) : Bool := decide (applicationDate ≤ signing)

/-- Art. 53(4): procurement procedures initiated (or contracts awarded) before 12 July 2023 are
    outside the Regulation. -/
def procurementInTime (initiated : Date) : Bool := decide (applicationDate ≤ initiated)

/-- Art. 46(1): Guidelines due by 12 January 2026; adopted on 9 January 2026. -/
def guidelinesDeadline : Date := ⟨2026, 1, 12⟩
def guidelinesAdopted : Date := ⟨2026, 1, 9⟩

/-- Art. 52(2): review reports due by 13 July 2026 and every three years thereafter. -/
def reviewDue (k : Nat) : Date := ⟨2026 + 3 * k, 7, 13⟩

/-- The first review report, COM(2026) 368, is dated 14 July 2026 in CELLAR. -/
def firstReviewReport : Date := ⟨2026, 7, 14⟩

/-- Art. 49(1), (5): a delegated act may move the concentration turnover threshold and the
    procurement value thresholds by at most 20 % either way. The EUR 50 million and EUR 4 million
    contribution thresholds are not delegated. -/
def admissibleThreshold (base new : Nat) : Bool :=
  decide (base * 80 ≤ new * 100) && decide (new * 100 ≤ base * 120)

/-- Art. 50(2): the power under Art. 49(1) and (5) runs for five years from 12 January 2025,
    without tacit extension (only the Art. 49(9) power, to shorten time limits, is extended
    tacitly under Art. 50(3)). -/
def thresholdDelegationActive (d : Date) : Bool :=
  decide (Date.mk 2025 1 12 ≤ d) && decide (d < Date.mk 2030 1 12)

/-- The concentration threshold may go from EUR 400 to 600 million by delegated act. -/
theorem concentration_threshold_range (n : Nat) (h : admissibleThreshold 500000000 n = true) :
    400000000 ≤ n ∧ n ≤ 600000000 := by
  simp [admissibleThreshold] at h; omega

/-- Art. 49(9): a delegated act may only shorten the review periods. -/
def admissibleTimeline (current new : Nat) : Bool := decide (new ≤ current)

/-! ### Art. 48 of 32022R2560: committee procedure -/

/-- Art. 48(1) of 32022R2560: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art48Committee : String := "a committee"

/-- Art. 48(2) of 32022R2560: where reference is made to that paragraph, Art. 4 of Regulation (EU)
    No 182/2011 applies, that is the advisory procedure. -/
def art48ExaminationProcedure : Bool := false

end EuLaw.Competition.ForeignSubsidies

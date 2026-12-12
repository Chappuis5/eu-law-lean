import EuLawLean.Time.Reg1182_71

/-!
# Council Regulation (EC) No 2012/2002: the European Union Solidarity Fund (EUSF)

Source: Council Regulation (EC) No 2012/2002 of 11 November 2002 establishing the European Union
Solidarity Fund, OJ L 311, 14.11.2002, p. 3, consolidated version 02002R2012-20200401
(<http://publications.europa.eu/resource/celex/02002R2012-20200401>), text retrieved from CELLAR
on 10 December 2026.

## Legal status on 10 December 2026

* In force (CELLAR: in force, no end of validity). CELLAR lists three consolidated versions
  (20021115, 20140628, 20200401); the latest, 02002R2012-20200401, is current.
* Amended only twice (CELLAR "amends" relation): Regulation (EU) No 661/2014 (OJ L 189,
  27.6.2014, p. 143, in force 28 June 2014: regional disasters at 1,5 % of regional GDP, 12-week
  deadline, advances, 18-month implementation, Arts. 13 and 14 deleted) and Regulation
  (EU) 2020/461 (OJ L 99, 31.3.2020, p. 9, in force 1 April 2020: major public health
  emergencies, Art. 2(2a), Art. 3(2)(e), advances raised from 10 % / EUR 30 million to 25 % /
  EUR 100 million, new Art. 8(3)).
* No amendment of the Regulation in 2024 to 2026. The "2024 change" concerns the budget: Council
  Regulation (EU, Euratom) 2024/765 (mid-term revision of the MFF Regulation 2020/2093) split the
  Solidarity and Emergency Aid Reserve into a "European Solidarity Reserve" financing the EUSF
  (at most EUR 1 016 million a year in 2018 prices, Art. 9(2) MFF) and an "Emergency Aid Reserve"
  (EUR 508 million), consolidated text 02020R2093-20260424. Before 2024 the single SEAR was
  capped at EUR 1 200 million (2018 prices) for both purposes. Funding for 2028 onwards depends on
  the next MFF (Commission proposal COM(2025) 571, pending): not modelled.
* Financial Regulation references (966/2012) are to be read as references to the recast
  2024/2509; nothing computable here depends on them.

## Corrections to the task brief

* The aid rate "2,5 % / 6 %" is NOT in the Regulation. It is the Commission's method "decided on
  in 2002 and applied in all subsequent cases" (2024 EUSF Annual Report, COM(2026) 318,
  "Financing"): for a major natural disaster, 2,5 % of the total direct damage up to the major
  disaster threshold plus 6 % of the part above it; regional and neighbouring-country disasters
  receive 2,5 % of the total direct damage. For major public health emergencies the Commission
  (DG REGIO COVID-19 page) applies 2,5 % of the public expenditure up to the health threshold plus
  6 % above it. Modelled as the Commission's method, not as law (Art. 4(2) only says the
  Commission determines the amount "within the limits of the financial resources available").
* The "annual ceiling" is not in the Regulation either (Art. 10(1) only refers to it): it is
  Art. 9(2) of the MFF Regulation 2020/2093 as amended by 2024/765 (see above).
* The 12-week application deadline (Art. 4(1)) is written for natural disasters only; for the
  2020 COVID-19 applications the Commission fixed a deadline of 12 weeks from the entry into
  force of 2020/461 by guidance. Not modelled as a rule for health emergencies.

## What is modelled

* Art. 2: eligible States; thresholds for a major natural disaster (Art. 2(2)), a major public
  health emergency (Art. 2(2a)), a regional natural disaster (Art. 2(3), with the outermost-region
  derogation and the damage-weighted average GDP of several NUTS 2 regions), neighbouring-country
  disasters (Art. 2(1)(a), 2(4)); the "2011 prices" conversion with the 2 % yearly deflator used
  by the Commission.
* Art. 3: eligible operations by type of event, restoration capped at the status quo ante cost,
  non-insurable damage only, VAT and technical assistance, net-cost cap on revenue, the
  1 October quarter (Art. 3(7), also Art. 9(2) second subparagraph MFF).
* Arts. 4 and 4a: application deadline (12 weeks, progressive disasters), six-week assessment
  excluding translation, single instalment and balance after advance, the advance cap (both
  regimes, by date), repayment due date, the EUR 50 million advance provision in the draft budget,
  the 28 June 2014 infringement rule.
* Arts. 5, 8, 10: shared or indirect management, delegation agreement for non-Member States,
  18-month implementation period, report six months later, closure, three-year document
  retention, recovery of unused or ineligible amounts, third-party compensation and lower damage.
* Commission method: amount of aid, pro-rata reduction when the reserve is insufficient.
* MFF Art. 9(2): European Solidarity Reserve ceiling, n+1 carry-over, anticipation of the next
  year's amount up to EUR 400 million.

Amounts are in whole euros (`Nat`). Percentages are exact fractions; where a result is not a
whole number, it is rounded down to the euro (documented at each definition). Strict thresholds
("over", "more than", "in excess of") are strict inequalities.
-/

namespace EuLaw.Regional.SolidarityFund

open EuLaw.Time

/-! ## Art. 2: eligible States and events -/

/-- Art. 2(1): a Member State or "a country involved in accession negotiations with the Union"
    (an intergovernmental accession conference has been opened, recital 3 of 661/2014). -/
inductive StateKind where
  | memberState
  | accessionNegotiations
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1): eligible State. -/
def StateKind.eligible : StateKind → Bool
  | .memberState | .accessionNegotiations => true
  | .other => false

/-- Art. 5(4): management mode of the contribution. -/
inductive Management where
  | shared
  | indirect
  deriving DecidableEq, Repr

/-- Art. 5(4): shared management for a Member State, indirect management otherwise. -/
def management (k : StateKind) : Management :=
  if k = .memberState then .shared else .indirect

/-- Art. 5(2): a delegation agreement must be concluded before paying a non-Member State. -/
def needsDelegationAgreement (k : StateKind) : Bool := k != .memberState

/-- Kind of eligible event. -/
inductive Category where
  /-- Art. 2(2). -/
  | majorNatural
  /-- Art. 2(3). -/
  | regionalNatural
  /-- Art. 2(1)(a) and 2(4): disaster that is a major disaster in a neighbouring eligible State. -/
  | neighbouring
  /-- Art. 2(2a), inserted by 2020/461. -/
  | majorHealth
  deriving DecidableEq, Repr

/-- Art. 2(1)(b): a public health emergency counts only on the territory of the same State
    (no neighbouring-country route), unlike Art. 2(1)(a). -/
def Category.isNatural : Category → Bool
  | .majorHealth => false
  | _ => true

/-! ### Prices of 2011 (Art. 2(2), 2(2a)) -/

/-- The Commission converts "EUR ... in 2011 prices" with the fixed 2 % yearly deflator of the
    MFF technical adjustment: `base * 1,02 ^ (year - 2011)`, rounded down to the euro. For
    EUR 3 billion and 2024 this gives EUR 3 880 819 891; the Commission publishes EUR 3 880,820
    million (Annex I to COM(2026) 318). Years before 2011 are treated as 2011. -/
def in2011Prices (base year : Nat) : Nat :=
  base * 102 ^ (year - 2011) / 100 ^ (year - 2011)

/-- Rounding to the nearest thousand euros, as in the published threshold tables (EUR million
    with three decimals). -/
def roundThousand (x : Nat) : Nat := (x + 500) / 1000 * 1000

/-- Art. 2(2): EUR 3 000 000 000 in 2011 prices. -/
def majorNaturalBase : Nat := 3000000000

/-- Art. 2(2a): EUR 1 500 000 000 in 2011 prices. -/
def majorHealthBase : Nat := 1500000000

/-- Art. 2(2): the major-natural-disaster threshold of a State: the lower of EUR 3 billion in
    2011 prices and 0,6 % of GNI ("either ... or" with "over" / "more than": see
    `isMajorNatural_iff`). `gni` is the State's GNI in euros (in practice, Eurostat GNI of year
    n-2 for applications in year n, Art. 2(5)); `cap` is the euro amount of the 2011-price
    ceiling for that year. 0,6 % of GNI is rounded down. -/
def majorThreshold (cap gni : Nat) : Nat := min cap (gni * 6 / 1000)

/-- Art. 2(2a): major public health emergency threshold: lower of EUR 1,5 billion in 2011 prices
    and 0,3 % of GNI (rounded down). -/
def healthThreshold (cap gni : Nat) : Nat := min cap (gni * 3 / 1000)

/-- Art. 2(2), literally: direct damage over the 2011-price amount, or more than 0,6 % of GNI. -/
def isMajorNatural (cap gni damage : Nat) : Bool :=
  decide (damage > cap) || decide (damage * 1000 > gni * 6)

/-- Art. 2(2a), literally: public financial burden over the amount or more than 0,3 % of GNI. -/
def isMajorHealth (cap gni burden : Nat) : Bool :=
  decide (burden > cap) || decide (burden * 1000 > gni * 3)

/-! ### Regional natural disasters (Art. 2(3)) -/

/-- A NUTS 2 region hit by the disaster: its GDP, the direct damage in it, and whether it is an
    outermost region (Art. 349 TFEU). -/
structure Region where
  gdp : Nat
  damage : Nat
  outermost : Bool
  deriving DecidableEq, Repr

/-- Total direct damage over the regions. -/
def totalDamage (rs : List Region) : Nat := (rs.map Region.damage).sum

/-- Sum of GDP weighted by damage: the weighted average GDP of Art. 2(3) third subparagraph is
    `weightedGdp / totalDamage`. Kept as a numerator to stay exact. -/
def weightedGdp (rs : List Region) : Nat := (rs.map fun r => r.gdp * r.damage).sum

/-- Art. 2(3): threshold rate in thousandths: 15 (1,5 %), or 10 (1 %) for outermost regions.
    Reading for a disaster in several regions: the 1 % derogation applies only if every region
    concerned is outermost ("where the region concerned ... is an outermost region"). -/
def regionalRate (rs : List Region) : Nat :=
  if rs.all (·.outermost) then 10 else 15

/-- Art. 2(3): regional natural disaster: total damage in excess of the rate times the
    damage-weighted average GDP, i.e. `D > rate/1000 * (W / D)`, written without division as
    `D * D * 1000 > rate * W` (exact). -/
def isRegional (rs : List Region) : Bool :=
  rs != [] && decide (totalDamage rs * totalDamage rs * 1000 > regionalRate rs * weightedGdp rs)

/-- Art. 2(1), 2(4): classification of a natural disaster. A major disaster prevails; then the
    regional test; then the neighbouring-country route (`neighbourMajor`: the same disaster is a
    major natural disaster in a neighbouring eligible State). `none`: not eligible. -/
def classifyNatural (threshold : Nat) (rs : List Region) (neighbourMajor : Bool) :
    Option Category :=
  if totalDamage rs > threshold then some .majorNatural
  else if isRegional rs then some .regionalNatural
  else if neighbourMajor then some .neighbouring
  else none

/-! ## Commission method for the amount of aid -/

/-- Two-step method (rounded down to the euro): 2,5 % of the damage up to the threshold and 6 %
    of the part above it. Applies to major natural disasters (threshold of Art. 2(2)) and to
    major public health emergencies (threshold of Art. 2(2a), base = public financial burden). -/
def twoStepAid (threshold base : Nat) : Nat :=
  if base ≤ threshold then base * 25 / 1000
  else (threshold * 25 + (base - threshold) * 60) / 1000

/-- Flat method: 2,5 % of the total direct damage (regional and neighbouring disasters). -/
def flatAid (damage : Nat) : Nat := damage * 25 / 1000

/-- Amount of aid by category, before the cap by eligible operations and any pro-rata reduction.
    `threshold` is the national major threshold (natural or health, by category). -/
def aidAmount (c : Category) (threshold base : Nat) : Nat :=
  match c with
  | .majorNatural | .majorHealth => twoStepAid threshold base
  | .regionalNatural | .neighbouring => flatAid base

/-- Art. 3(1), (2): the Fund covers "part of" the public expenditure on eligible operations, so
    the contribution never exceeds their estimated cost. -/
def contribution (c : Category) (threshold base eligibleCost : Nat) : Nat :=
  min (aidAmount c threshold base) eligibleCost

/-- Art. 4(2) first subparagraph ("within the limits of the financial resources available") and
    third subparagraph (equitable treatment): when the requested amounts exceed the resources,
    each is reduced in the same proportion (rounded down), as the Commission did for the 2020
    COVID-19 applications. -/
def proRata (available : Nat) (amounts : List Nat) : List Nat :=
  let total := amounts.sum
  if total ≤ available then amounts else amounts.map fun a => a * available / total

/-! ## Art. 3: eligible operations and expenditure -/

/-- Art. 3(2) first subparagraph, points (a) to (e). -/
inductive Operation where
  /-- (a) restoring infrastructure and plant (energy, water, telecoms, transport, health,
      education). -/
  | restoreInfrastructure
  /-- (b) temporary accommodation and rescue services. -/
  | temporaryAccommodation
  /-- (c) preventive infrastructure and protection of cultural heritage. -/
  | preventiveAndHeritage
  /-- (d) cleaning up disaster-stricken areas. -/
  | cleanUp
  /-- (e) rapid assistance, including medical, in a major public health emergency. -/
  | healthAssistance
  /-- Art. 3(5) first subparagraph: technical assistance (management, monitoring, control...). -/
  | technicalAssistance
  deriving DecidableEq, Repr

/-- Art. 3(2) "depending on the type of eligible disaster or emergency": points (a) to (d) for
    natural disasters, point (e) for health emergencies; technical assistance is never eligible
    (Art. 3(5)). Reading: (a) to (d) concern natural disasters and (e) health emergencies. -/
def Operation.eligibleFor (o : Operation) (c : Category) : Bool :=
  match o with
  | .technicalAssistance => false
  | .healthAssistance => !c.isNatural
  | _ => c.isNatural

/-- One item of expenditure. -/
structure Expenditure where
  op : Operation
  /-- Actual cost, VAT excluded. -/
  netCost : Nat
  vat : Nat
  /-- Art. 3(4): VAT non-recoverable under national VAT law. -/
  vatNonRecoverable : Bool
  /-- Art. 3(2) second subparagraph: estimated cost of returning to the status quo ante (only
      relevant for point (a); for other items set it to at least `netCost`). -/
  statusQuoAnteCost : Nat
  /-- Art. 3(3): part of the cost covered by insurance. -/
  insured : Nat
  deriving Repr

/-- Eligible part of an item: Art. 3(2) eligible type; Art. 3(2) second and third subparagraphs:
    restoration only up to the status quo ante cost (relocation or improvement paid by the State);
    Art. 3(3): non-insurable damage only; Art. 3(4): VAT only when non-recoverable. -/
def Expenditure.eligible (e : Expenditure) (c : Category) : Nat :=
  if e.op.eligibleFor c then
    let base := if e.op = .restoreInfrastructure then min e.netCost e.statusQuoAnteCost
                else e.netCost
    (base - e.insured) + (if e.vatNonRecoverable then e.vat else 0)
  else 0

/-- Art. 3(6): where operations generate revenue, the total contribution may not exceed the
    total net costs (costs minus revenue). -/
def netCostCap (contrib costs revenue : Nat) : Nat := min contrib (costs - revenue)

/-! ## Arts. 4 and 4a: procedure and advances -/

/-- Art. 4(1): 12 weeks after the first occurrence of damage; Art. 4(1c): for a progressively
    unfolding disaster, from the first official action or the declaration of a state of
    emergency. Reading: whichever of the two happened first. -/
def deadlineStart (firstDamage : Date) (progressive : Option (Date × Date)) : Date :=
  match progressive with
  | none => firstDamage
  | some (action, emergency) => if action ≤ emergency then action else emergency

/-- Commission practice (Annex II of the annual reports): the deadline is the same weekday
    12 weeks later, with no extension for weekends or holidays (Tuscany 2023: first damage
    Sunday 29.10.2023, deadline Sunday 21.1.2024). -/
def applicationDeadlineCommission (start : Date) : Date := start.addDays 84

/-- The same deadline under Reg. 1182/71 (Art. 3(2)(c) and 3(4)): if it ends on a Saturday,
    Sunday or holiday, it is extended to the next working day. -/
def applicationDeadline1182 (hol : List Date) (start : Date) : Date :=
  Reg1182_71.periodEndDate hol start (.weeks 12)

/-- Art. 4(2): the Commission's assessment is due six weeks after receipt of the complete
    application, excluding the time needed for translation (in days). -/
def assessmentDeadline (complete : Date) (translationDays : Nat) : Date :=
  complete.addDays (42 + translationDays)

/-- Art. 4(5): the eligibility period for expenditure starts at the same date as the deadline. -/
def eligibilityStart (firstDamage : Date) (progressive : Option (Date × Date)) : Date :=
  deadlineStart firstDamage progressive

/-- Art. 4(2) second subparagraph: for applications received after 28 June 2014, the Commission
    may reject or reduce where a final CJEU judgment found a failure to implement Union disaster
    risk legislation directly linked to the nature of the disaster. -/
def mayRejectOrReduce (received : Date) (finalJudgmentLinked : Bool) : Bool :=
  decide ((⟨2014, 6, 28⟩ : Date) < received) && finalJudgmentLinked

/-- Art. 4a(2): advance cap as a fraction and an absolute amount, by regime. -/
structure AdvanceRule where
  /-- Percentage of the anticipated contribution. -/
  percent : Nat
  maxEuros : Nat
  deriving DecidableEq, Repr

/-- Art. 4a(2) as inserted by 661/2014 (28 June 2014 to 31 March 2020): 10 %, EUR 30 million. -/
def advance2014 : AdvanceRule := ⟨10, 30000000⟩

/-- Art. 4a(2) as replaced by 2020/461 (from 1 April 2020): 25 %, EUR 100 million. -/
def advance2020 : AdvanceRule := ⟨25, 100000000⟩

/-- Regime applicable to an advance requested on `d` (no advances before 28 June 2014). -/
def advanceRuleAt (d : Date) : Option AdvanceRule :=
  if d < ⟨2014, 6, 28⟩ then none
  else if d < ⟨2020, 4, 1⟩ then some advance2014
  else some advance2020

/-- Art. 4a(2): maximum advance on an anticipated contribution (rounded down). -/
def AdvanceRule.cap (r : AdvanceRule) (anticipated : Nat) : Nat :=
  min (anticipated * r.percent / 100) r.maxEuros

/-- Art. 4(4), Art. 4a(2): only the balance is paid once the contribution is fixed. -/
def balance (contrib advance : Nat) : Nat := contrib - advance

/-- Art. 4a(2): unduly paid advance to be recovered. -/
def advanceRecovery (contrib advance : Nat) : Nat := advance - contrib

/-- Art. 4a(3): the due date of a recovery order is the last day of the second month following
    its issue. -/
def repaymentDueDate (issue : Date) : Date :=
  let idx := issue.year * 12 + (issue.month - 1) + 2
  let y := idx / 12
  let m := idx % 12 + 1
  ⟨y, m, daysInMonth y m⟩

/-- Art. 4a(4): the draft budget may propose up to EUR 50 million for advances. -/
def advanceBudgetMax : Nat := 50000000

/-! ## Arts. 5 and 8: implementation, report, closure, recovery -/

/-- Art. 8(1): the contribution is used within 18 months from the full disbursement. -/
def implementationEnd (disbursed : Date) : Date := disbursed.addMonths 18

/-- Art. 8(3): the implementation report is due no later than six months after the expiry of the
    18-month period. -/
def reportDeadline (disbursed : Date) : Date := (implementationEnd disbursed).addMonths 6

/-- Art. 5(9): documents kept for three years following the closure. -/
def retentionEnd (closure : Date) : Date := closure.addMonths 36

/-- Art. 8(1): recovery of the part not used by the deadline or used for ineligible operations.
    `usedEligible`: amount used for eligible operations within the 18 months. -/
def unusedRecovery (contrib usedEligible : Nat) : Nat := contrib - usedEligible

/-- Art. 8(4), Art. 3(3): reimbursement when a third party later pays for the repair (capped at
    the contribution). -/
def thirdPartyReimbursement (contrib thirdParty : Nat) : Nat := min contrib thirdParty

/-- Art. 10(2): reimbursement on a significantly lower valuation of the damage: the difference
    between the contribution and the amount recomputed on the new valuation. -/
def revaluationReimbursement (contrib recomputed : Nat) : Nat := contrib - recomputed

/-! ## Budget: Art. 3(7), Art. 10(1), MFF Regulation 2020/2093 Art. 9 -/

/-- MFF Art. 9(2) as amended by 2024/765 (from 2024): European Solidarity Reserve, EUR million in
    2018 prices. Before 2024 the Solidarity and Emergency Aid Reserve (EUR 1 200 million) covered
    both the EUSF and emergency aid. -/
def reserveCeiling2018 (year : Nat) : Nat := if year ≥ 2024 then 1016 else 1200

/-- MFF Art. 9(3) (from 2024): Emergency Aid Reserve, EUR million in 2018 prices. -/
def emergencyAidReserve2018 : Nat := 508

/-- MFF Art. 9(2) third subparagraph: anticipation of the next year's ESR, EUR million in 2018
    prices. -/
def anticipationMax2018 : Nat := 400

/-- Art. 3(7) and MFF Art. 9(2) second subparagraph: on 1 October at least a quarter of the
    annual amount must remain available. A commitment of `request` on `d`, with `available` left
    from an annual amount `annual`, is compatible with that rule if it is made on or after
    1 October, or leaves at least a quarter (rounded up) available. -/
def quarterRuleOk (d : Date) (annual available request : Nat) : Bool :=
  request ≤ available &&
    (decide (d.month ≥ 10) || decide (available - request ≥ (annual + 3) / 4))

/-- MFF Art. 9(2) first subparagraph: unused amounts of year n may be used in n+1 and are drawn
    on first. Given the amount carried over from n-1 and the spending in n, the lapsed part of
    the carry-over. -/
def lapsed (carriedOver spending : Nat) : Nat := carriedOver - min carriedOver spending

/-- Art. 10(1), MFF Art. 9(2) third subparagraph: shortfall financed from the next year's amount,
    capped. Returns the part that can be anticipated. -/
def anticipated (shortfall cap : Nat) : Nat := min shortfall cap

/-! ## Theorems -/

/-- Art. 2(2): "over EUR 3 billion or more than 0,6 % of GNI" is the same as exceeding the
    lower of the two amounts (hence the single published threshold, "the lower amount
    applies"). -/
theorem isMajorNatural_iff (cap gni damage : Nat) :
    isMajorNatural cap gni damage = true ↔ damage > majorThreshold cap gni := by
  unfold isMajorNatural majorThreshold
  simp only [Bool.or_eq_true, decide_eq_true_eq]
  constructor
  · rintro (h | h)
    · exact Nat.lt_of_le_of_lt (Nat.min_le_left _ _) h
    · have : gni * 6 / 1000 < damage := by
        apply (Nat.div_lt_iff_lt_mul (by decide)).2; omega
      exact Nat.lt_of_le_of_lt (Nat.min_le_right _ _) this
  · intro h
    rcases Nat.le_total cap (gni * 6 / 1000) with hc | hc
    · left; rw [Nat.min_eq_left hc] at h; exact h
    · right; rw [Nat.min_eq_right hc] at h
      have := (Nat.div_lt_iff_lt_mul (by decide : 0 < 1000)).1 h
      omega

/-- Art. 2(2a): same equivalence for public health emergencies. -/
theorem isMajorHealth_iff (cap gni burden : Nat) :
    isMajorHealth cap gni burden = true ↔ burden > healthThreshold cap gni := by
  unfold isMajorHealth healthThreshold
  simp only [Bool.or_eq_true, decide_eq_true_eq]
  constructor
  · rintro (h | h)
    · exact Nat.lt_of_le_of_lt (Nat.min_le_left _ _) h
    · have : gni * 3 / 1000 < burden := by
        apply (Nat.div_lt_iff_lt_mul (by decide)).2; omega
      exact Nat.lt_of_le_of_lt (Nat.min_le_right _ _) this
  · intro h
    rcases Nat.le_total cap (gni * 3 / 1000) with hc | hc
    · left; rw [Nat.min_eq_left hc] at h; exact h
    · right; rw [Nat.min_eq_right hc] at h
      have := (Nat.div_lt_iff_lt_mul (by decide : 0 < 1000)).1 h
      omega

/-- The health threshold is never above the natural-disaster threshold when the 2011-price caps
    are in the legal ratio (EUR 1,5 billion against EUR 3 billion): 0,3 % against 0,6 % of GNI. -/
theorem healthThreshold_le_majorThreshold (capH capN gni : Nat) (h : capH ≤ capN) :
    healthThreshold capH gni ≤ majorThreshold capN gni := by
  unfold healthThreshold majorThreshold
  have : gni * 3 / 1000 ≤ gni * 6 / 1000 := Nat.div_le_div_right (by omega)
  omega

/-- A richer State never gets a lower threshold (monotone in GNI). -/
theorem majorThreshold_mono_gni (cap : Nat) {g₁ g₂ : Nat} (h : g₁ ≤ g₂) :
    majorThreshold cap g₁ ≤ majorThreshold cap g₂ := by
  unfold majorThreshold
  have : g₁ * 6 / 1000 ≤ g₂ * 6 / 1000 := Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  omega

/-- The 2011-price amount grows with the year (2 % deflator). -/
theorem in2011Prices_ge_base (base year : Nat) : base ≤ in2011Prices base year := by
  unfold in2011Prices
  have hp : 0 < 100 ^ (year - 2011) := Nat.pow_pos (by decide)
  apply (Nat.le_div_iff_mul_le hp).2
  exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide) _)

/-- Art. 2(3): for a single region, the weighted test is the plain test "damage in excess of
    1,5 % (or 1 %) of the region's GDP". -/
theorem isRegional_single (r : Region) (h : 0 < r.damage) :
    isRegional [r] = decide (r.damage * 1000 > (if r.outermost then 10 else 15) * r.gdp) := by
  have hrate : regionalRate [r] = if r.outermost then 10 else 15 := by
    simp [regionalRate]
  have e1 : isRegional [r] =
      decide (r.damage * r.damage * 1000 > regionalRate [r] * (r.gdp * r.damage)) := by
    simp [isRegional, totalDamage, weightedGdp]
  rw [e1, hrate]
  apply decide_eq_decide.2
  generalize (if r.outermost = true then 10 else 15) = k
  have e2 : r.damage * r.damage * 1000 = (r.damage * 1000) * r.damage := by
    rw [Nat.mul_right_comm]
  have e3 : k * (r.gdp * r.damage) = (k * r.gdp) * r.damage := by rw [Nat.mul_assoc]
  rw [e2, e3]
  exact ⟨fun hh => Nat.lt_of_mul_lt_mul_right hh, fun hh => Nat.mul_lt_mul_of_pos_right hh h⟩

/-- Art. 2(3) second subparagraph: the outermost derogation only lowers the bar: a region that
    qualifies at 1,5 % also qualifies when outermost. -/
theorem regional_outermost_weaker (gdp damage : Nat) (h : damage * 1000 > 15 * gdp) :
    damage * 1000 > 10 * gdp := by omega

/-- Classification: a disaster above the national major threshold is always major, whatever
    the regional and neighbour tests say. -/
theorem classify_major (t : Nat) (rs : List Region) (nb : Bool) (h : totalDamage rs > t) :
    classifyNatural t rs nb = some .majorNatural := by
  simp [classifyNatural, h]

/-- Neighbouring-country route only when the disaster is neither major nor regional at home. -/
theorem classify_neighbouring (t : Nat) (rs : List Region) (nb : Bool)
    (h : classifyNatural t rs nb = some .neighbouring) :
    totalDamage rs ≤ t ∧ isRegional rs = false ∧ nb = true := by
  unfold classifyNatural at h
  by_cases h1 : totalDamage rs > t
  · simp [h1] at h
  · by_cases h2 : isRegional rs = true
    · simp [h1, h2] at h
    · cases nb <;> simp_all

/-- Below or at the threshold the two-step method is the flat 2,5 % method (continuity). -/
theorem twoStep_le_threshold (t b : Nat) (h : b ≤ t) : twoStepAid t b = flatAid b := by
  simp [twoStepAid, flatAid, h]

/-- The two-step method is monotone in the damage: more damage never means less aid. -/
theorem twoStep_mono (t : Nat) {a b : Nat} (h : a ≤ b) : twoStepAid t a ≤ twoStepAid t b := by
  unfold twoStepAid
  split <;> split <;> apply Nat.div_le_div_right <;> omega

/-- The two-step method is never below the flat 2,5 % rate. -/
theorem flat_le_twoStep (t b : Nat) : flatAid b ≤ twoStepAid t b := by
  unfold twoStepAid flatAid
  split
  · exact Nat.le_refl _
  · apply Nat.div_le_div_right; omega

/-- The aid never exceeds 6 % of the damage (the effective rate is between 2,5 % and 6 %). -/
theorem twoStep_le_six_percent (t b : Nat) : twoStepAid t b ≤ b * 60 / 1000 := by
  unfold twoStepAid
  split <;> apply Nat.div_le_div_right <;> omega

/-- A lower national threshold (poorer State) never gives less aid for the same damage. -/
theorem twoStep_antitone_threshold (b : Nat) {t₁ t₂ : Nat} (h : t₁ ≤ t₂) :
    twoStepAid t₂ b ≤ twoStepAid t₁ b := by
  unfold twoStepAid
  split <;> split <;> apply Nat.div_le_div_right <;> omega

/-- Art. 3(1), (2): the contribution never exceeds the cost of the eligible operations. -/
theorem contribution_le_cost (c : Category) (t b k : Nat) : contribution c t b k ≤ k :=
  Nat.min_le_right _ _

/-- Pro-rata reduction never increases an amount: when the total exceeds the resources, each
    reduced amount is at most the requested one. -/
theorem proRata_each_le (avail total a : Nat) (h : avail < total) : a * avail / total ≤ a := by
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm]; exact Nat.mul_le_mul_right _ (Nat.le_of_lt h)

/-- Pro-rata reduction keeps every amount when the resources suffice. -/
theorem proRata_enough (avail : Nat) (l : List Nat) (h : l.sum ≤ avail) :
    proRata avail l = l := by
  simp [proRata, h]

private theorem sum_map_div_le (l : List Nat) (k t : Nat) :
    (l.map fun a => a * k / t).sum ≤ l.sum * k / t := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    calc x * k / t + (xs.map fun a => a * k / t).sum
        ≤ x * k / t + xs.sum * k / t := Nat.add_le_add_left ih _
      _ ≤ (x * k + xs.sum * k) / t := Nat.div_add_div_le_add_div
      _ = (x + xs.sum) * k / t := by rw [Nat.add_mul]

/-- Art. 4(2): after pro-rata reduction the awards never exceed the available resources. -/
theorem proRata_sum_le (avail : Nat) (l : List Nat) : (proRata avail l).sum ≤ avail := by
  simp only [proRata]
  split
  · assumption
  · rename_i h
    have hT : 0 < l.sum := by omega
    calc (l.map fun a => a * avail / l.sum).sum ≤ l.sum * avail / l.sum := sum_map_div_le _ _ _
      _ = avail := by rw [Nat.mul_comm]; exact Nat.mul_div_cancel _ hT

/-- Art. 3(5): technical assistance is never eligible. -/
theorem technicalAssistance_ineligible (e : Expenditure) (c : Category)
    (h : e.op = .technicalAssistance) : e.eligible c = 0 := by
  simp [Expenditure.eligible, h, Operation.eligibleFor]

/-- Art. 3(2)(e): health operations are not eligible after a natural disaster, and (a) to (d)
    are not eligible after a health emergency. -/
theorem health_ops_only_for_health (o : Operation) (c : Category) (h : o.eligibleFor c = true) :
    (o = .healthAssistance ↔ c = .majorHealth) := by
  cases o <;> cases c <;> simp_all [Operation.eligibleFor, Category.isNatural]

/-- Art. 3(2) second subparagraph, Art. 3(3), (4): the eligible amount never exceeds the
    status quo ante cost plus non-recoverable VAT, for restoration operations. -/
theorem restoration_capped (e : Expenditure) (c : Category) (h : e.op = .restoreInfrastructure) :
    e.eligible c ≤ e.statusQuoAnteCost + e.vat := by
  unfold Expenditure.eligible
  simp only [h, ite_true]
  split
  · split <;> omega
  · omega

/-- Art. 3(4): recoverable VAT adds nothing to the eligible amount. -/
theorem recoverable_vat_ignored (e : Expenditure) (c : Category) (h : e.vatNonRecoverable = false)
    (v : Nat) : ({ e with vat := v } : Expenditure).eligible c = e.eligible c := by
  simp [Expenditure.eligible, h]

/-- Art. 4a(2): from 1 April 2020 the advance never exceeds EUR 100 million nor a quarter of the
    anticipated contribution. -/
theorem advance2020_bounds (x : Nat) :
    advance2020.cap x ≤ 100000000 ∧ advance2020.cap x ≤ x * 25 / 100 :=
  ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

/-- 2020/461 only increased advances: the 2020 cap is at least the 2014 cap. -/
theorem advance2020_ge_2014 (x : Nat) : advance2014.cap x ≤ advance2020.cap x := by
  simp only [AdvanceRule.cap, advance2014, advance2020]
  have : x * 10 / 100 ≤ x * 25 / 100 := Nat.div_le_div_right (by omega)
  omega

/-- Art. 4a(2): an advance never exceeds the anticipated contribution. -/
theorem advance_le_anticipated (r : AdvanceRule) (hr : r.percent ≤ 100) (x : Nat) :
    r.cap x ≤ x := by
  unfold AdvanceRule.cap
  have : x * r.percent / 100 ≤ x := by
    apply Nat.div_le_of_le_mul; rw [Nat.mul_comm 100]; exact Nat.mul_le_mul_left _ hr
  omega

/-- Art. 4(4): advance plus balance is the contribution (single financial contribution,
    Art. 3(1)), when the advance did not exceed it; otherwise there is no balance and the excess
    is recovered. -/
theorem advance_balance (c a : Nat) :
    (a ≤ c → a + balance c a = c ∧ advanceRecovery c a = 0) ∧
    (c < a → balance c a = 0 ∧ c + advanceRecovery c a = a) := by
  unfold balance advanceRecovery; omega

/-- Commission practice is never later than Reg. 1182/71 (which only extends deadlines). -/
theorem deadline_commission_le_1182 (hol : List Date) (start : Date) :
    applicationDeadlineCommission start ≤ applicationDeadline1182 hol start := by
  show (start.addDays 84).toDays ≤ (Date.ofDays _).toDays
  unfold Date.addDays
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  have := Reg1182_71.lastDay_le_periodEnd hol start (.weeks 12)
  simpa [Reg1182_71.Period.lastDay] using this

/-- Art. 4(1c): for a progressive disaster the clock never starts later than the first official
    action. -/
theorem deadlineStart_le_action (fd a e : Date) : deadlineStart fd (some (a, e)) ≤ a := by
  simp only [deadlineStart]
  split
  · exact Nat.le_refl _
  · rename_i h; exact Nat.le_of_lt (Nat.lt_of_not_le h)

/-- Art. 4(2): translation time only postpones the Commission's assessment deadline. -/
theorem assessment_mono (d : Date) {t₁ t₂ : Nat} (h : t₁ ≤ t₂) :
    assessmentDeadline d t₁ ≤ assessmentDeadline d t₂ :=
  Date.addDays_mono d (by omega)

/-- Art. 3(7): a commitment accepted before 1 October leaves at least a quarter available. -/
theorem quarterRule_before_october (d : Date) (annual avail req : Nat) (hd : d.month < 10)
    (h : quarterRuleOk d annual avail req = true) : avail - req ≥ (annual + 3) / 4 := by
  unfold quarterRuleOk at h
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h
  omega

/-- MFF Art. 9(2): only the carry-over can lapse, never more than it. -/
theorem lapsed_le (c s : Nat) : lapsed c s ≤ c := by unfold lapsed; omega

/-- MFF Art. 9(2): if spending in year n+1 reaches the carry-over, nothing lapses (drawn first). -/
theorem lapsed_zero (c s : Nat) (h : c ≤ s) : lapsed c s = 0 := by unfold lapsed; omega

/-- The 2024 split reduced the reserve available to the EUSF from EUR 1 200 to 1 016 million
    (2018 prices), but the two reserves together (1 524) exceed the former single reserve. -/
theorem reserve_split_2024 :
    reserveCeiling2018 2024 < reserveCeiling2018 2023 ∧
    reserveCeiling2018 2023 < reserveCeiling2018 2024 + emergencyAidReserve2018 := by decide

/-- Art. 4a(3): the recovery due date is always strictly after the issue date (for valid
    dates). -/
theorem repaymentDueDate_after (d : Date) (hd : d.Valid) : d < repaymentDueDate d := by
  obtain ⟨hy, hm1, hm2, hd1, hd2⟩ := hd
  have hdim := daysInMonth_le d.year d.month
  have hmod := Nat.mod_lt (d.year * 12 + (d.month - 1) + 2) (by decide : 12 > 0)
  have hpos := daysInMonth_pos ((d.year * 12 + (d.month - 1) + 2) / 12)
    ((d.year * 12 + (d.month - 1) + 2) % 12 + 1) (by omega) (by omega)
  have hv2 : (repaymentDueDate d).Valid := by
    refine ⟨?_, ?_, ?_, hpos, Nat.le_refl _⟩ <;> simp only [repaymentDueDate] <;> omega
  have key : d.key < (repaymentDueDate d).key := by
    simp only [repaymentDueDate, Date.key]
    omega
  exact Date.toDays_lt_of_key_lt ⟨hy, hm1, hm2, hd1, hd2⟩ hv2 key

/-! ### Art. 15 of 32002R2012: entry into force -/

/-- Art. 15 of 32002R2012: publication in the Official Journal on 14 November 2002. -/
def art15Publication : EuLaw.Time.Date := ⟨2002, 11, 14⟩

/-- Art. 15 of 32002R2012: entry into force on the day following its publication, that is 15 November 2002. -/
def art15EntryIntoForce : EuLaw.Time.Date := ⟨2002, 11, 15⟩

end EuLaw.Regional.SolidarityFund

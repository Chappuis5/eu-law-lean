import EuLawLean.Time.Calendar

/-!
# Anti-Tax Avoidance Directive and Tax Dispute Resolution Directive

## Sources and status at 10 December 2026

* Council Directive (EU) 2016/1164 of 12 July 2016 laying down rules against tax avoidance
  practices that directly affect the functioning of the internal market (ATAD), OJ L 193,
  19.7.2016, p. 1, as amended by Council Directive (EU) 2017/952 of 29 May 2017 (ATAD 2,
  hybrid mismatches with third countries), OJ L 144, 7.6.2017, p. 1. Text: CELLAR consolidated
  version 02016L1164-20220101 (the last one; it only marks the start of application of
  Art. 9a), retrieved on 10 December 2026. CELLAR lists 2017/952 as the only amending act.
* Council Directive (EU) 2017/1852 of 10 October 2017 on tax dispute resolution mechanisms in
  the European Union (DRM Directive), OJ L 265, 14.10.2017, p. 1, never amended (only
  consolidated version 02017L1852-20171014).

Both directives are in force. Pending (not modelled): the Commission "Tax Omnibus" proposal of
24 June 2026 (tax simplification package, with the DAC recast) would, among others, delete the
imported mismatch rule of Art. 9(3), make the 30 % EBITDA rule and a de minimis threshold
mandatory, revise the GAAR, and amend the DRM Directive, with application planned from
1 January 2029. It needs unanimity in the Council and is under negotiation.

## ATAD (namespace `EuLaw.Tax.ATAD`)

* Art. 4: interest limitation. Exceeding borrowing costs (Art. 2(2): deductible borrowing costs
  minus taxable interest revenues) are deductible up to 30 % of tax EBITDA (Art. 4(2): taxable
  income + exceeding borrowing costs + tax depreciation and amortisation, tax exempt income
  excluded). Options: de minimis up to EUR 3 000 000 (Art. 4(3)(a)), standalone entities
  (Art. 4(3)(b)), grandfathered loans concluded before 17 June 2016 (Art. 4(4)(a)), equity
  escape with a 2 percentage point tolerance (Art. 4(5)(a)), group ratio rule (Art. 4(5)(b)),
  carry-forward regimes (Art. 4(6)), exclusion of financial undertakings (Art. 4(7)).
* Art. 5: exit taxation: market value minus tax value; deferral in 5 annual instalments for
  transfers within the EU/EEA (Art. 5(2)); immediate recovery events (Art. 5(4)), with the
  12-month cure period of point (e); temporary transfers reverting within 12 months
  (Art. 5(7)); Estonian derogation (Art. 11(4)).
* Art. 6: general anti-abuse rule.
* Arts. 7 and 8: controlled foreign company rule: control (more than 50 %), low taxation
  (actual tax lower than the difference between the hypothetical domestic tax and the actual
  tax, i.e. lower than half of the domestic tax), model A (passive income categories, substance
  carve-out, one-third option) and model B (non-genuine arrangements, EUR 750 000 / 75 000 and
  10 % exclusions), proportional inclusion (Art. 8(3)), no inclusion of losses (Art. 8(1)).
* Arts. 2(4), 2(9), 9, 9a, 9b: hybrid mismatches: associated enterprise thresholds (25 %,
  replaced by 50 % for some cases), the 12-month reasonable period for financial instruments,
  primary and secondary responses, reverse hybrids (50 %), dual residence.
* Art. 11: dates of application (1 January 2019, 2020, 2022) and the transitional rules.

## DRM Directive (namespace `EuLaw.Tax.DRM`)

* Art. 3: complaint within 3 years of the first notification; acknowledgement within 2 months;
  request for information within 3 months, reply within 3 months; decision on acceptance within
  6 months of the later of receipt and information.
* Art. 5: grounds for rejection; deemed acceptance (Art. 5(2)).
* Art. 4: mutual agreement procedure within 2 years from the last acceptance notification,
  extendable by up to 1 year.
* Art. 6: Advisory Commission: when it is available; request within 50 days; set up within
  120 days; Art. 7(2) referral to a court within 30 days after that period.
* Art. 8: composition. Art. 14: opinion within 6 months, extendable by 3 months; simple majority
  with the chair's casting vote. Art. 15: final decision within 6 months, otherwise the opinion
  binds; acceptance by the affected person within 60 days. Art. 12: fees capped at EUR 1 000 per
  person per day. Art. 16(3): periods start after the end of domestic proceedings. Art. 23:
  temporal scope.

## Conventions

Amounts are natural numbers of euros (taxable income is an integer, it may be a loss); rates are
exact, results rounded down once. Time limits in a directive are applied through national law;
here a period of `n` months from an event ends on the same date `n` months later
(`Date.addMonths`, last day of the month if that date does not exist) and a period of `n` days
ends `n` days later. Moving a last day falling on a weekend or holiday is left to national law
and not modelled.
-/

namespace EuLaw.Tax.ATAD

open EuLaw.Time

/-! ## Art. 4: interest limitation rule -/

/-- Art. 4(1): the ratio, 30 % of EBITDA. -/
def ebitdaPercent : Nat := 30

/-- Art. 4(3)(a): the maximum de minimis threshold, EUR 3 000 000 (for the entire group where
    the rule applies at group level). -/
def maxDeMinimis : Nat := 3000000

/-- Art. 4(4)(a): loans concluded before 17 June 2016 may be grandfathered. -/
def grandfatherCutoff : Date := ⟨2016, 6, 17⟩

/-- Art. 2(2): exceeding borrowing costs, the positive amount by which deductible borrowing
    costs exceed taxable interest revenues (and economically equivalent revenues). -/
def exceedingBorrowingCosts (borrowingCosts interestRevenues : Nat) : Nat :=
  borrowingCosts - interestRevenues

/-- Art. 4(2): tax EBITDA = taxable income (tax exempt income already excluded) + exceeding
    borrowing costs + tax depreciation and amortisation; a negative result counts as zero. -/
def ebitda (taxableIncome : Int) (ebc depreciation : Nat) : Nat :=
  (taxableIncome + ebc + depreciation).toNat

/-- Data for the equity escape (Art. 4(5)(a)) and the group ratio rule (Art. 4(5)(b)) of the
    consolidated group for financial accounting purposes. -/
structure GroupData where
  taxpayerEquity : Nat
  taxpayerAssets : Nat
  groupEquity : Nat
  groupAssets : Nat
  /-- Exceeding borrowing costs of the group vis-a-vis third parties. -/
  groupThirdPartyEBC : Nat
  groupEBITDA : Nat
  deriving Repr, DecidableEq

/-- Member State options under Art. 4. -/
structure Options where
  /-- Art. 4(3)(a): de minimis threshold (0 if not used). -/
  deMinimis : Nat := 0
  /-- Art. 4(3)(b): full deduction for standalone entities. -/
  standalone : Bool := false
  /-- Art. 4(4)(a): grandfathering of loans concluded before 17 June 2016. -/
  grandfathering : Bool := false
  /-- Art. 4(5)(a): equity escape. -/
  equityEscape : Bool := false
  /-- Art. 4(5)(b): group ratio rule. -/
  groupRatio : Bool := false
  /-- Art. 4(7): exclusion of financial undertakings. -/
  excludeFinancial : Bool := false
  deriving Repr, DecidableEq

/-- The options respect the Directive: the de minimis threshold does not exceed EUR 3 000 000. -/
def Options.Valid (o : Options) : Prop := o.deMinimis ≤ maxDeMinimis

instance (o : Options) : Decidable o.Valid := inferInstanceAs (Decidable (_ ≤ _))

/-- The taxpayer, for one tax period. -/
structure Taxpayer where
  /-- Exceeding borrowing costs in scope (after any Art. 4(4) exclusion). -/
  ebc : Nat
  /-- Exceeding borrowing costs on loans concluded before 17 June 2016 and not modified since. -/
  grandfatheredEBC : Nat := 0
  /-- Tax EBITDA (Art. 4(2)), see `ebitda`. -/
  ebitda : Nat
  /-- Art. 4(3), third subparagraph: not part of a consolidated group and no associated
      enterprise or permanent establishment. -/
  standalone : Bool := false
  /-- Art. 2(5). -/
  financialUndertaking : Bool := false
  /-- Consolidated group data, if any. -/
  group : Option GroupData := none
  deriving Repr, DecidableEq

/-- Art. 4(1): 30 % of EBITDA, rounded down. -/
def ebitdaCap (e : Nat) : Nat := e * ebitdaPercent / 100

/-- Art. 4(5)(a)(i): the taxpayer's equity ratio is equal to or higher than the group's, or
    lower by up to two percentage points:
    `Et/At + 2/100 ≥ Eg/Ag`, cross-multiplied (with positive total assets). -/
def equityTest (g : GroupData) : Bool :=
  g.taxpayerAssets > 0 && g.groupAssets > 0 &&
    100 * g.taxpayerEquity * g.groupAssets + 2 * g.taxpayerAssets * g.groupAssets ≥
      100 * g.groupEquity * g.taxpayerAssets

/-- Art. 4(5)(b): the group ratio (third-party exceeding borrowing costs / group EBITDA)
    multiplied by the taxpayer's EBITDA, rounded down; 0 if the group EBITDA is 0. -/
def groupRatioCap (g : GroupData) (e : Nat) : Nat :=
  if g.groupEBITDA = 0 then 0 else g.groupThirdPartyEBC * e / g.groupEBITDA

/-- Fully deductible under one of the escapes: excluded financial undertaking (Art. 4(7)),
    standalone entity (Art. 4(3)(b)) or equity escape (Art. 4(5)(a)). -/
def fullyDeductible (o : Options) (t : Taxpayer) : Bool :=
  (o.excludeFinancial && t.financialUndertaking) || (o.standalone && t.standalone) ||
    (o.equityEscape && match t.group with
      | some g => equityTest g
      | none => false)

/-- The limit on deductible exceeding borrowing costs in scope for the period: the higher of
    30 % of EBITDA, the de minimis threshold and, where opted, the group ratio amount
    ("an amount in excess of what it would be entitled to deduct under paragraph 1"). -/
def limit (o : Options) (t : Taxpayer) : Nat :=
  let base := max (ebitdaCap t.ebitda) o.deMinimis
  match o.groupRatio, t.group with
  | true, some g => max base (groupRatioCap g t.ebitda)
  | _, _ => base

/-- Exceeding borrowing costs that are subject to the limit: grandfathered costs are added back
    unless the Member State uses Art. 4(4)(a). -/
def ebcInScope (o : Options) (t : Taxpayer) : Nat :=
  if o.grandfathering then t.ebc else t.ebc + t.grandfatheredEBC

/-- Art. 4: exceeding borrowing costs deductible in the period. -/
def deductible (o : Options) (t : Taxpayer) : Nat :=
  let outOfScope := if o.grandfathering then t.grandfatheredEBC else 0
  if fullyDeductible o t then t.ebc + t.grandfatheredEBC
  else min (ebcInScope o t) (limit o t) + outOfScope

/-- Exceeding borrowing costs not deductible in the period (candidates for carry forward under
    Art. 4(6)). -/
def nonDeductible (o : Options) (t : Taxpayer) : Nat :=
  t.ebc + t.grandfatheredEBC - deductible o t

/-- Never more than the exceeding borrowing costs are deducted. -/
theorem deductible_le (o : Options) (t : Taxpayer) :
    deductible o t ≤ t.ebc + t.grandfatheredEBC := by
  unfold deductible ebcInScope
  split <;> split <;> simp_all <;> omega

/-- Art. 4(1) is a floor: at least 30 % of EBITDA (or all exceeding borrowing costs, if less)
    is always deductible. -/
theorem min_ebitdaCap_le_deductible (o : Options) (t : Taxpayer) :
    min t.ebc (ebitdaCap t.ebitda) ≤ deductible o t := by
  have hl : ebitdaCap t.ebitda ≤ limit o t := by
    unfold limit
    split <;> simp_all <;> omega
  unfold deductible ebcInScope
  split <;> split <;> simp_all <;> omega

/-- Art. 4(3)(a): if the Member State uses the full EUR 3 000 000 de minimis, exceeding
    borrowing costs up to that amount are always fully deductible. -/
theorem deMinimis_full (o : Options) (t : Taxpayer) (ho : o.deMinimis = maxDeMinimis)
    (h : t.ebc + t.grandfatheredEBC ≤ maxDeMinimis) :
    deductible o t = t.ebc + t.grandfatheredEBC := by
  have hl : o.deMinimis ≤ limit o t := by
    unfold limit
    split <;> simp_all <;> omega
  unfold deductible ebcInScope
  unfold maxDeMinimis at h ho
  split <;> split <;> simp_all <;> omega

/-- Without options, the rule is exactly `min(EBC, 30 % EBITDA)`. -/
theorem deductible_default (t : Taxpayer) :
    deductible {} t = min (t.ebc + t.grandfatheredEBC) (ebitdaCap t.ebitda) := by
  simp [deductible, fullyDeductible, ebcInScope, limit]

/-- Monotonicity of the 30 % cap: more taxable earnings never reduce the limit. -/
theorem ebitdaCap_mono {a b : Nat} (h : a ≤ b) : ebitdaCap a ≤ ebitdaCap b :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 4(5)(a)(i): an equity ratio exactly equal to the group's always passes. -/
theorem equityTest_equal (e a : Nat) (ha : a > 0) (c : Nat) (f : Nat) :
    equityTest ⟨e, a, e, a, c, f⟩ = true := by
  simp [equityTest, ha]

/-! ### Art. 4(6): carry forward of exceeding borrowing costs and unused interest capacity -/

/-- Carry-forward state: exceeding borrowing costs carried forward (no time limit) and unused
    interest capacity of earlier periods, newest first. -/
structure CarryState where
  carriedEBC : Nat := 0
  capacities : List Nat := []
  deriving Repr, DecidableEq

/-- Use `r` of the unused interest capacities, oldest first (the list is newest first). -/
def consumeOldest (r : Nat) (caps : List Nat) : List Nat :=
  (consumeAux r caps.reverse).reverse
where
  consumeAux : Nat → List Nat → List Nat
    | _, [] => []
    | r, c :: cs => if r ≤ c then (c - r) :: cs else 0 :: consumeAux (r - c) cs

/-- One tax period under Art. 4(6)(a) (`capacityYears = 0`: costs carried forward without time
    limit) or Art. 4(6)(c) (`capacityYears = 5`: unused interest capacity carried forward for at
    most five years). `newEBC` is the period's exceeding borrowing costs subject to the limit and
    `lim` the limit (`limit`). Returns the amount deducted and the new state. -/
def carryStep (capacityYears : Nat) (s : CarryState) (newEBC lim : Nat) : Nat × CarryState :=
  let total := s.carriedEBC + newEBC
  let available := lim + s.capacities.sum
  let ded := min total available
  let fromCurrent := min total lim
  let caps := consumeOldest (ded - fromCurrent) s.capacities
  (ded, { carriedEBC := total - ded, capacities := ((lim - fromCurrent) :: caps).take capacityYears })

/-- Conservation: what is deducted plus what is carried forward equals the costs carried in plus
    the new costs; nothing is lost and nothing is deducted twice. -/
theorem carryStep_conservation (k : Nat) (s : CarryState) (e l : Nat) :
    (carryStep k s e l).1 + (carryStep k s e l).2.carriedEBC = s.carriedEBC + e := by
  simp only [carryStep]
  omega

/-- Under Art. 4(6)(a) (no capacity carry forward) the deduction of a period is
    `min(carried + new costs, limit)`. -/
theorem carryStep_regimeA (s : CarryState) (hs : s.capacities = []) (e l : Nat) :
    (carryStep 0 s e l).1 = min (s.carriedEBC + e) l := by
  simp [carryStep, hs]

/-- The deduction of a period never exceeds the limit plus the unused capacity carried in. -/
theorem carryStep_le (k : Nat) (s : CarryState) (e l : Nat) :
    (carryStep k s e l).1 ≤ l + s.capacities.sum := by
  simp only [carryStep]
  omega

/-- No unused interest capacity is kept for more than `capacityYears` periods. -/
theorem carryStep_capacities_length (k : Nat) (s : CarryState) (e l : Nat) :
    (carryStep k s e l).2.capacities.length ≤ k := by
  simp only [carryStep, List.length_take]
  exact Nat.min_le_left _ _

/-- Runs the carry-forward over a sequence of periods `(newEBC, limit)`; returns the deductions
    period by period and the final state. -/
def carryRun (capacityYears : Nat) : CarryState → List (Nat × Nat) → List Nat × CarryState
  | s, [] => ([], s)
  | s, (e, l) :: rest =>
    let r := carryStep capacityYears s e l
    let rr := carryRun capacityYears r.2 rest
    (r.1 :: rr.1, rr.2)

/-- Conservation over several periods: total deductions plus the final carry forward equal the
    initial carry forward plus all exceeding borrowing costs. -/
theorem carryRun_conservation (k : Nat) (s : CarryState) (ps : List (Nat × Nat)) :
    (carryRun k s ps).1.sum + (carryRun k s ps).2.carriedEBC =
      s.carriedEBC + (ps.map Prod.fst).sum := by
  induction ps generalizing s with
  | nil => simp [carryRun]
  | cons p rest ih =>
    obtain ⟨e, l⟩ := p
    have h1 := carryStep_conservation k s e l
    have h2 := ih (carryStep k s e l).2
    simp only [carryRun, List.sum_cons, List.map_cons] at *
    omega

/-! ## Art. 5: exit taxation -/

/-- Art. 5(1): the four exit events. -/
inductive ExitEvent where
  /-- (a) head office to a permanent establishment abroad. -/
  | headOfficeToPE
  /-- (b) permanent establishment to head office or another permanent establishment. -/
  | peToHeadOffice
  /-- (c) transfer of tax residence. -/
  | residence
  /-- (d) transfer of the business carried on by a permanent establishment. -/
  | peBusiness
  deriving DecidableEq, Repr

/-- Where the assets, residence or business go. -/
inductive Destination where
  | memberState
  /-- An EEA country (Iceland, Liechtenstein, Norway); `recoveryAgreement`: an agreement on
      mutual assistance for the recovery of tax claims equivalent to Directive 2010/24/EU. -/
  | eea (recoveryAgreement : Bool)
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 5(1): exit tax = market value at exit minus value for tax purposes (positive amount;
    a loss gives no tax base under this rule). -/
def exitTaxBase (marketValue taxValue : Nat) : Nat := marketValue - taxValue

/-- Art. 5(7): transfers related to securities financing, collateral, prudential capital
    requirements or liquidity management, set to revert within 12 months, are not taxed. -/
def temporaryExempt (financingOrPrudential : Bool) (revertMonths : Nat) : Bool :=
  financingOrPrudential && revertMonths ≤ 12

/-- Art. 5(2) and Art. 11(4): the taxpayer has the right to pay in instalments over five years
    when the transfer is to a Member State or an EEA state with a recovery agreement; Estonia
    may refuse deferral for transfers from a permanent establishment in Estonia
    (`estonianPE`) while it does not tax undistributed profits. -/
def deferralRight (d : Destination) (estonianPE : Bool := false) : Bool :=
  !estonianPE && match d with
    | .memberState => true
    | .eea r => r
    | .thirdCountry => false

/-- Art. 5(2): number of annual instalments. -/
def instalments : Nat := 5

/-- Instalment `i` (0 to 4) of an exit tax `t`: equal fifths rounded down, the last instalment
    takes the rounding remainder. Interest (Art. 5(3)) is left to national law. -/
def instalment (t i : Nat) : Nat :=
  if i < 4 then t / 5 else if i = 4 then t - 4 * (t / 5) else 0

/-- The five instalments add up to the exit tax. -/
theorem instalments_sum (t : Nat) :
    instalment t 0 + instalment t 1 + instalment t 2 + instalment t 3 + instalment t 4 = t := by
  simp [instalment]
  omega

/-- No instalment exceeds the last one, which exceeds a fifth by at most 4 euros. -/
theorem instalment_last (t : Nat) : t / 5 ≤ instalment t 4 ∧ instalment t 4 < t / 5 + 5 := by
  simp [instalment]
  omega

/-- Art. 5(4): events that end the deferral. -/
inductive Discontinuation where
  /-- (a) the assets or business are sold or disposed of. -/
  | disposal
  /-- (b) the assets are subsequently transferred to a third country. -/
  | assetsToThirdCountry (d : Destination)
  /-- (c) the residence or business is subsequently transferred to a third country. -/
  | residenceToThirdCountry (d : Destination)
  /-- (d) bankruptcy or winding up. -/
  | bankruptcy
  /-- (e) failure to pay an instalment not corrected within `monthsUncorrected` months, against
      the reasonable period set by the Member State (`reasonableMonths`, at most 12). -/
  | defaultOnInstalment (monthsUncorrected reasonableMonths : Nat)
  deriving DecidableEq, Repr

/-- Art. 5(4): does the event end the deferral? Transfers to an EEA state with a recovery
    agreement do not count as transfers to a third country (last subparagraph). The reasonable
    period of point (e) cannot exceed 12 months. -/
def discontinues : Discontinuation → Bool
  | .disposal => true
  | .bankruptcy => true
  | .assetsToThirdCountry d | .residenceToThirdCountry d => match d with
    | .memberState => false
    | .eea r => !r
    | .thirdCountry => true
  | .defaultOnInstalment m r => m > min r 12

/-- Point (e): a default left uncorrected for more than 12 months always ends the deferral,
    whatever reasonable period the Member State chose. -/
theorem default_after_12 (m r : Nat) (h : m > 12) :
    discontinues (.defaultOnInstalment m r) = true := by
  simp [discontinues]
  omega

/-- Amount immediately recoverable when the deferral ends after `paid` instalments. -/
def recoverable (t paid : Nat) : Nat :=
  t - (List.range (min paid 5)).foldl (fun acc i => acc + instalment t i) 0

/-! ## Art. 6: general anti-abuse rule -/

/-- Art. 6(1), (2): an arrangement or series of arrangements. -/
structure Arrangement where
  /-- The main purpose, or one of the main purposes, is obtaining a tax advantage. -/
  mainPurposeTaxAdvantage : Bool
  /-- That advantage defeats the object or purpose of the applicable tax law. -/
  defeatsObject : Bool
  /-- Art. 6(2): put into place for valid commercial reasons which reflect economic reality. -/
  genuine : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): the arrangement is ignored for calculating corporate tax; the tax is then
    computed under national law (Art. 6(3)). -/
def ignored (a : Arrangement) : Bool :=
  a.mainPurposeTaxAdvantage && a.defeatsObject && !a.genuine

/-- A genuine arrangement is never ignored, whatever its tax motive. -/
theorem genuine_not_ignored (a : Arrangement) (h : a.genuine = true) : ignored a = false := by
  simp [ignored, h]

/-- The three conditions are cumulative. -/
theorem ignored_iff (a : Arrangement) :
    ignored a = true ↔
      a.mainPurposeTaxAdvantage = true ∧ a.defeatsObject = true ∧ a.genuine = false := by
  cases a with
  | mk m d g => cases m <;> cases d <;> cases g <;> simp [ignored]

/-! ## Arts. 7 and 8: controlled foreign company rule -/

/-- Shares are in basis points (10000 = 100 %). -/
abbrev Bp := Nat

/-- Art. 7(1)(a): participation of the taxpayer together with its associated enterprises. -/
structure Participation where
  votingRights : Bp
  capital : Bp
  profitEntitlement : Bp
  deriving DecidableEq, Repr

/-- Art. 7(1)(a): control test: more than 50 % of voting rights, capital or profits. -/
def controlTest (p : Participation) : Bool :=
  p.votingRights > 5000 || p.capital > 5000 || p.profitEntitlement > 5000

/-- Art. 7(1)(b): low taxation: the actual corporate tax paid by the entity is lower than the
    difference between the tax it would have paid in the taxpayer's Member State and the actual
    tax paid. -/
def lowTaxTest (actualTax hypotheticalTax : Nat) : Bool :=
  decide (actualTax < hypotheticalTax - actualTax)

/-- The low-tax test means: actual tax below half of the hypothetical domestic tax. With a 25 %
    domestic rate, a foreign effective rate below 12.5 % triggers the rule. -/
theorem lowTaxTest_iff (a h : Nat) : lowTaxTest a h = true ↔ 2 * a < h := by
  simp [lowTaxTest]
  omega

/-- 50 % exactly is not control: the test is "more than". -/
theorem fifty_not_control : controlTest ⟨5000, 5000, 5000⟩ = false := by decide

/-- Art. 7(2)(a): categories of tainted income. -/
structure PassiveIncome where
  interest : Nat := 0
  royalties : Nat := 0
  dividendsAndShareGains : Nat := 0
  financialLeasing : Nat := 0
  insuranceBankingFinancial : Nat := 0
  invoicing : Nat := 0
  deriving DecidableEq, Repr

/-- Total income in the categories of Art. 7(2)(a). -/
def PassiveIncome.total (p : PassiveIncome) : Nat :=
  p.interest + p.royalties + p.dividendsAndShareGains + p.financialLeasing +
    p.insuranceBankingFinancial + p.invoicing

/-- Where the entity is. -/
inductive CFCLocation where
  | euEea
  | thirdCountry
  deriving DecidableEq, Repr

/-- Member State choices for the CFC rule. -/
inductive Model where
  /-- Art. 7(2)(a): categorical model. `thirdCountrySubstance`: the substance carve-out is also
      applied to third countries outside the EEA (it may be disapplied there);
      `oneThirdOption`: Art. 7(3) first subparagraph. -/
  | categorical (thirdCountrySubstance oneThirdOption : Bool)
  /-- Art. 7(2)(b): transactional model; `smallExclusion`: Art. 7(4)(a) (accounting profits at
      most EUR 750 000 and non-trading income at most EUR 75 000), `marginExclusion`:
      Art. 7(4)(b) (accounting profits at most 10 % of operating costs). -/
  | nonGenuine (smallExclusion marginExclusion : Bool)
  deriving DecidableEq, Repr

/-- A foreign entity or permanent establishment for one tax year. -/
structure Entity where
  participation : Participation
  actualTax : Nat
  hypotheticalTax : Nat
  location : CFCLocation
  /-- Substantive economic activity supported by staff, equipment, assets and premises. -/
  substance : Bool
  passive : PassiveIncome
  totalIncome : Nat
  /-- Non-distributed income arising from non-genuine arrangements (Art. 7(2)(b)), limited to
      amounts linked to significant people functions of the controlling company (Art. 8(2)). -/
  nonGenuineIncome : Nat
  accountingProfits : Nat
  nonTradingIncome : Nat
  operatingCosts : Nat
  /-- Income of the year; a loss is not included (Art. 8(1)). -/
  isLoss : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1): the entity is a controlled foreign company. -/
def isCFC (e : Entity) : Bool :=
  controlTest e.participation && lowTaxTest e.actualTax e.hypotheticalTax

/-- Art. 7(2)(a), second and third subparagraphs: the substance carve-out applies (always for
    EU/EEA entities, following Cadbury Schweppes C-196/04; optionally for other countries). -/
def substanceCarveOut (thirdCountrySubstance : Bool) (e : Entity) : Bool :=
  e.substance && (e.location == .euEea || thirdCountrySubstance)

/-- The income to include in the taxpayer's base before the proportion of Art. 8(3). -/
def cfcIncome (m : Model) (e : Entity) : Nat :=
  if !isCFC e || e.isLoss then 0 else
  match m with
  | .categorical sub oneThird =>
    if substanceCarveOut sub e then 0
    else if oneThird && 3 * e.passive.total ≤ e.totalIncome then 0
    else e.passive.total
  | .nonGenuine small margin =>
    if small && e.accountingProfits ≤ 750000 && e.nonTradingIncome ≤ 75000 then 0
    else if margin && 10 * e.accountingProfits ≤ e.operatingCosts then 0
    else e.nonGenuineIncome

/-- Art. 8(3): inclusion in proportion to the participation (profit entitlement), rounded down. -/
def inclusion (m : Model) (e : Entity) : Nat :=
  cfcIncome m e * e.participation.profitEntitlement / 10000

/-- An entity paying at least half the domestic tax is never a CFC: no inclusion. -/
theorem no_inclusion_if_taxed (m : Model) (e : Entity) (h : e.hypotheticalTax ≤ 2 * e.actualTax) :
    inclusion m e = 0 := by
  have : lowTaxTest e.actualTax e.hypotheticalTax = false := by
    cases hh : lowTaxTest e.actualTax e.hypotheticalTax
    · rfl
    · rw [lowTaxTest_iff] at hh; omega
  simp [inclusion, cfcIncome, isCFC, this]

/-- Under the categorical model, an EU/EEA entity with substance gives no inclusion
    (Art. 7(2)(a), second subparagraph). -/
theorem euSubstance_no_inclusion (s o : Bool) (e : Entity) (hl : e.location = .euEea)
    (hs : e.substance = true) : inclusion (.categorical s o) e = 0 := by
  simp [inclusion, cfcIncome, substanceCarveOut, hl, hs]

/-- The inclusion never exceeds the CFC income. -/
theorem inclusion_le (m : Model) (e : Entity) (h : e.participation.profitEntitlement ≤ 10000) :
    inclusion m e ≤ cfcIncome m e := by
  unfold inclusion
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm 10000]
  exact Nat.mul_le_mul_left _ h

/-- Art. 8(5), (6): amounts previously included are deducted from a later distribution or
    disposal gain, to avoid double taxation. -/
def taxableDistribution (distribution previouslyIncluded : Nat) : Nat :=
  distribution - previouslyIncluded

/-! ## Arts. 2(9), 9, 9a, 9b: hybrid mismatches -/

/-- Art. 2(9), first subparagraph: the seven kinds of hybrid mismatch. -/
inductive MismatchKind where
  /-- (a) payment under a financial instrument. -/
  | financialInstrument
  /-- (b) payment to a hybrid entity. -/
  | paymentToHybrid
  /-- (c) payment to an entity with permanent establishments (allocation). -/
  | peAllocation
  /-- (d) payment to a disregarded permanent establishment. -/
  | disregardedPE
  /-- (e) payment by a hybrid entity, disregarded by the payee jurisdiction. -/
  | paymentByHybrid
  /-- (f) deemed payment between head office and permanent establishment. -/
  | deemedPEPayment
  /-- (g) double deduction. -/
  | doubleDeduction
  deriving DecidableEq, Repr

/-- Art. 2(9), third subparagraph (a): the outcome of each kind. -/
inductive Outcome where
  | doubleDeduction
  | deductionWithoutInclusion
  deriving DecidableEq, Repr

/-- Kind (g) is a double deduction; all others are deductions without inclusion. -/
def MismatchKind.outcome : MismatchKind → Outcome
  | .doubleDeduction => .doubleDeduction
  | _ => .deductionWithoutInclusion

/-- Art. 2(4), second subparagraph (a): for kinds (b), (c), (d), (e), (g) (and Art. 9(3),
    Art. 9a) the 25 % associated enterprise threshold is replaced by 50 %. Returned in bp. -/
def associationThreshold : MismatchKind → Bp
  | .paymentToHybrid | .peAllocation | .disregardedPE | .paymentByHybrid
  | .doubleDeduction => 5000
  | .financialInstrument | .deemedPEPayment => 2500

/-- Art. 2(9), second subparagraph (c): the relationship condition. `participation` is the
    highest participation linking the parties (bp), `sameEntity` covers head office and
    permanent establishments, `sameConsolidatedGroup` and `significantInfluence` are the
    extensions of Art. 2(4), second subparagraph (c). -/
structure Relationship where
  participation : Bp
  sameEntity : Bool := false
  sameConsolidatedGroup : Bool := false
  significantInfluence : Bool := false
  structuredArrangement : Bool := false
  deriving DecidableEq, Repr

/-- The mismatch is between associated enterprises, within one entity or under a structured
    arrangement. -/
def inScope (k : MismatchKind) (r : Relationship) : Bool :=
  r.sameEntity || r.structuredArrangement || r.sameConsolidatedGroup || r.significantInfluence ||
    decide (r.participation ≥ associationThreshold k)

/-- Art. 2(9), first subparagraph (a), second part: a payment under a financial instrument is
    included within a reasonable period of time if included in a tax period of the payee that
    begins within 12 months of the end of the payer's tax period. -/
def includedInReasonableTime (payerPeriodEnd payeePeriodStart : Date) : Bool :=
  payeePeriodStart.toDays ≤ (payerPeriodEnd.addMonths 12).toDays

/-- Which jurisdiction neutralises the mismatch. -/
inductive Response where
  /-- Deduction denied in the investor jurisdiction (Art. 9(1)(a)). -/
  | denyInvestor
  /-- Deduction denied in the payer jurisdiction (Art. 9(1)(b), Art. 9(2)(a)). -/
  | denyPayer
  /-- Payment included in the payee jurisdiction (Art. 9(2)(b)). -/
  | includePayee
  /-- No Member State is positioned to respond. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 9(1), (2): primary and secondary rules. `primaryIsMS` says whether the primary
    jurisdiction (investor for a double deduction, payer for a deduction without inclusion) is a
    Member State, which then must respond; otherwise the secondary jurisdiction responds if it
    is a Member State. `secondaryExcluded`: the Member State used the option of Art. 9(4)(a) to
    exclude kinds (b), (c), (d), (f) from the secondary rule for deductions without inclusion. -/
def response (k : MismatchKind) (primaryIsMS secondaryIsMS : Bool)
    (secondaryExcluded : Bool := false) : Response :=
  match k.outcome with
  | .doubleDeduction =>
    if primaryIsMS then .denyInvestor else if secondaryIsMS then .denyPayer else .none
  | .deductionWithoutInclusion =>
    if primaryIsMS then .denyPayer
    else if secondaryIsMS && !(secondaryExcluded && (k == .paymentToHybrid ||
      k == .peAllocation || k == .disregardedPE || k == .deemedPEPayment)) then .includePayee
    else .none

/-- When the primary jurisdiction is a Member State, it responds: the secondary rule never
    applies, so the mismatch is neutralised exactly once. -/
theorem primary_first (k : MismatchKind) (s x : Bool) :
    response k true s x = .denyInvestor ∨ response k true s x = .denyPayer := by
  cases k <;> simp [response, MismatchKind.outcome]

/-- The payee never includes income for a double deduction, and the investor never denies a
    deduction without inclusion. -/
theorem response_matches_outcome (k : MismatchKind) (p s x : Bool) :
    (k.outcome = .doubleDeduction → response k p s x ≠ .includePayee) ∧
    (k.outcome = .deductionWithoutInclusion → response k p s x ≠ .denyInvestor) := by
  cases k <;> cases p <;> cases s <;> cases x <;> simp [response, MismatchKind.outcome]

/-- Art. 9(1), second subparagraph: a denied double deduction may still be set off against dual
    inclusion income; the deduction denied is the excess over that income. -/
def deniedDoubleDeduction (deduction dualInclusionIncome : Nat) : Nat :=
  deduction - dualInclusionIncome

/-- Art. 9a(1), (2): reverse hybrid: a hybrid entity incorporated in a Member State is treated
    as resident and taxed when associated non-resident entities holding 50 % or more (bp) are in
    jurisdictions that regard it as taxable; collective investment vehicles are excluded.
    Applies from 1 January 2022 (Art. 2(3) of Directive 2017/952). -/
def reverseHybrid (d : Date) (nonResidentHolding : Bp) (holdersSeeItOpaque civ : Bool) : Bool :=
  decide (⟨2022, 1, 1⟩ ≤ d) && nonResidentHolding ≥ 5000 && holdersSeeItOpaque && !civ

/-- Art. 9a: exactly 50 % suffices ("50 per cent or more"), unlike the CFC control test. -/
theorem reverseHybrid_fifty : reverseHybrid ⟨2026, 1, 1⟩ 5000 true false = true := by decide

/-- Art. 9b: dual resident taxpayer. If both jurisdictions are Member States, the one where the
    taxpayer is not resident under the tax treaty denies the deduction; otherwise the Member
    State denies it to the extent the other jurisdiction allows set-off against non-dual
    inclusion income. Returns whether this Member State denies. -/
def dualResidentDenies (otherIsMS treatyResidentHere otherAllowsSetOff : Bool) : Bool :=
  if otherIsMS then !treatyResidentHere else otherAllowsSetOff

/-- Art. 9b: between two Member States exactly one of them denies the deduction. -/
theorem dualResident_exactlyOne (here : Bool) (s₁ s₂ : Bool) :
    dualResidentDenies true here s₁ != dualResidentDenies true (!here) s₂ := by
  cases here <;> rfl

/-! ## Art. 11 and Directive 2017/952 Art. 2: application dates -/

/-- Provisions with distinct application dates. -/
inductive Provision where
  | interestLimitation
  | exitTax
  | gaar
  | cfc
  | hybrid
  | reverseHybrid
  deriving DecidableEq, Repr

/-- Art. 11(1), (5), (5a); Directive 2017/952 Art. 2(1), (3): date from which national
    provisions apply. -/
def applicationDate : Provision → Date
  | .interestLimitation | .gaar | .cfc => ⟨2019, 1, 1⟩
  | .exitTax | .hybrid => ⟨2020, 1, 1⟩
  | .reverseHybrid => ⟨2022, 1, 1⟩

/-- Art. 11(6): Member States with equally effective national targeted rules at 8 August 2016
    could keep them instead of Art. 4 until the end of the first full fiscal year after the OECD
    publication of the BEPS Action 4 minimum standard, at the latest until 1 January 2024. -/
def targetedRulesLatestEnd : Date := ⟨2024, 1, 1⟩

/-- Art. 9(4)(b): the bank loss-absorbing instrument exclusion applied until 31 December 2022. -/
def lossAbsorbingExclusionEnd : Date := ⟨2022, 12, 31⟩

/-- Is the national transposition of the provision applicable on date `d`? For Art. 4 in a
    Member State using Art. 11(6), only from 1 January 2024 at the latest. -/
def applies (p : Provision) (d : Date) (art11_6 : Bool := false) : Bool :=
  if p == .interestLimitation && art11_6 then decide (targetedRulesLatestEnd ≤ d)
  else decide (applicationDate p ≤ d)

/-- On 10 December 2026 every provision applies in every Member State. -/
theorem all_apply_2026 (p : Provision) (b : Bool) : applies p ⟨2026, 12, 10⟩ b = true := by
  cases p <;> cases b <;> decide

/-- Art. 4(4)(a): a loan may be grandfathered only if concluded before 17 June 2016 and not
    modified since (`modified`). -/
def grandfathered (concluded : Date) (modified : Bool) : Bool :=
  decide (concluded < grandfatherCutoff) && !modified

end EuLaw.Tax.ATAD

/-! # Directive (EU) 2017/1852: tax dispute resolution mechanisms -/

namespace EuLaw.Tax.DRM

open EuLaw.Time

/-- `n` months after `d` (same date, or last day of the month). -/
def months (d : Date) (n : Nat) : Date := d.addMonths n

/-- `n` days after `d`. -/
def days (d : Date) (n : Nat) : Date := d.addDays n

/-- An act on `act` meets a time limit ending on `deadline` (inclusive). -/
def onTime (act deadline : Date) : Bool := decide (act ≤ deadline)

/-! ## Arts. 3 and 5: complaint and acceptance -/

/-- Art. 3(1): the complaint must be submitted within 3 years of the receipt of the first
    notification of the action giving rise to the question in dispute. -/
def complaintDeadline (firstNotification : Date) : Date := months firstNotification 36

/-- Art. 3(2): acknowledgement of receipt (and information of the other authorities) within
    2 months. -/
def acknowledgementDeadline (receipt : Date) : Date := months receipt 2

/-- Art. 3(4): additional information may be requested within 3 months of receipt; the
    affected person replies within 3 months of the request. -/
def infoRequestDeadline (receipt : Date) : Date := months receipt 3

/-- Reply deadline for a request received on `request`. -/
def infoReplyDeadline (request : Date) : Date := months request 3

/-- Art. 3(5): decision on acceptance or rejection within 6 months of receipt of the complaint
    or of the additional information, whichever is later. -/
def acceptanceDeadline (receipt : Date) (infoReceived : Option Date) : Date :=
  match infoReceived with
  | some i => if receipt ≤ i then months i 6 else months receipt 6
  | none => months receipt 6

/-- Art. 16(3): if the affected person seeks domestic remedies, the periods of Arts. 3(5) and
    4(1) start when the judgement becomes final or the proceedings end or are suspended. -/
def effectiveStart (start : Date) (domesticEnd : Option Date) : Date :=
  match domesticEnd with
  | some e => if start ≤ e then e else start
  | none => start

/-- Art. 5(1): grounds on which a competent authority may reject a complaint. -/
structure Complaint where
  firstNotification : Date
  submitted : Date
  /-- All information of Art. 3(3), including requested information in time. -/
  complete : Bool
  questionInDispute : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1): the complaint may be rejected. -/
def rejectable (c : Complaint) : Bool :=
  !c.complete || !c.questionInDispute || !onTime c.submitted (complaintDeadline c.firstNotification)

/-- A competent authority's decision on the complaint. -/
inductive Decision where
  | accepted
  | rejected
  /-- No decision in the Art. 3(5) period. -/
  | silent
  deriving DecidableEq, Repr

/-- Art. 5(2): silence is deemed acceptance; a rejection only stands if a ground of Art. 5(1)
    exists (otherwise the decision is unlawful and treated here as an acceptance). -/
def effectiveDecision (c : Complaint) : Decision → Bool
  | .accepted | .silent => true
  | .rejected => !rejectable c

/-- A complaint that is complete, raises a question in dispute and is filed in time cannot be
    rejected. -/
theorem not_rejectable (c : Complaint) (h1 : c.complete = true) (h2 : c.questionInDispute = true)
    (h3 : onTime c.submitted (complaintDeadline c.firstNotification) = true) :
    rejectable c = false := by
  simp [rejectable, h1, h2, h3]

/-! ## Art. 4: mutual agreement procedure -/

/-- Art. 4(1): end of the mutual agreement procedure, 2 years from the last notification of
    acceptance, extended by `extensionMonths` (capped at 12) at the justified request of a
    competent authority. -/
def mapDeadline (lastAcceptance : Date) (extensionMonths : Nat := 0) : Date :=
  months lastAcceptance (24 + min extensionMonths 12)

private theorem key_step (ia ib da db : Nat) (h : ia < ib) (ha : da ≤ 31) :
    ia / 12 * 10000 + (ia % 12 + 1) * 100 + da ≤ ib / 12 * 10000 + (ib % 12 + 1) * 100 + db := by
  omega

/-- A longer period in months ends later or on the same day. -/
theorem months_mono {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    months d m ≤ months d n := by
  unfold months
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  rcases Nat.lt_or_eq_of_le h with h | h
  · obtain ⟨_, _, _, _, _⟩ := hd
    have := daysInMonth_le d.year d.month
    simp only [Date.addMonths, Date.key]
    have hi : d.year * 12 + (d.month - 1) + m < d.year * 12 + (d.month - 1) + n := by omega
    generalize d.year * 12 + (d.month - 1) + m = ia at *
    generalize d.year * 12 + (d.month - 1) + n = ib at *
    exact key_step ia ib _ _ hi (Nat.le_trans (Nat.min_le_left _ _) (by omega))
  · rw [h]; exact Nat.le_refl _

/-- Art. 4(1): the mutual agreement procedure never lasts more than 3 years, whatever extension
    is requested. -/
theorem mapDeadline_le (d : Date) (hd : d.Valid) (x : Nat) :
    mapDeadline d x ≤ months d 36 :=
  months_mono hd (by omega)

/-- Art. 4(1): it always lasts at least 2 years. -/
theorem le_mapDeadline (d : Date) (hd : d.Valid) (x : Nat) :
    months d 24 ≤ mapDeadline d x :=
  months_mono hd (by omega)

/-- Art. 4(2): the affected person must prove termination of other remedies within 60 days of
    notification of the agreement. -/
def remedyEvidenceDeadline (notified : Date) : Date := days notified 60

/-! ## Art. 6: Advisory Commission -/

/-- Outcome of the first phase, from the decisions of the competent authorities concerned. -/
inductive Route where
  /-- All accepted: mutual agreement procedure (Art. 4). -/
  | map
  /-- Rejected by at least one but not all: Advisory Commission on acceptance (Art. 6(1)(a)). -/
  | advisoryOnAcceptance
  /-- Rejected by all: national appeal only (Art. 5(3)). -/
  | appealOnly
  deriving DecidableEq, Repr

/-- Art. 5(3), 6(1)(a): routing from the effective decisions (true = accepted, including deemed
    acceptance). -/
def route (decisions : List Bool) : Route :=
  if decisions.all id then .map
  else if decisions.any id then .advisoryOnAcceptance
  else .appealOnly

/-- With two Member States, one acceptance and one rejection open the Advisory Commission. -/
theorem split_goes_to_advisory : route [true, false] = .advisoryOnAcceptance := by decide

/-- Art. 6(1): the Advisory Commission is available (a) after a split decision on acceptance or
    (b) after a failed mutual agreement procedure; Art. 16(6), (7): a Member State may deny
    access where penalties for tax fraud, wilful default or gross negligence were imposed, or
    case by case where there is no double taxation. -/
def advisoryAvailable (r : Route) (mapFailed penalties noDoubleTaxation : Bool) : Bool :=
  (r == .advisoryOnAcceptance || (r == .map && mapFailed)) && !penalties && !noDoubleTaxation

/-- Art. 6(1), third subparagraph: the request is made within 50 days of receipt of the
    notification under Art. 3(5) or 4(3) (or of the court decision under Art. 5(3)). -/
def advisoryRequestDeadline (notification : Date) : Date := days notification 50

/-- Art. 6(1): the Advisory Commission is set up within 120 days of the request. -/
def setUpDeadline (request : Date) : Date := days request 120

/-- Art. 7(2): referral to a court or national appointing body after the end of the 120-day
    period and within 30 days after it. Returns the window (first day, last day). -/
def courtReferralWindow (request : Date) : Date × Date :=
  (days request 121, days request 150)

/-- Art. 6(2): on a split decision, the Advisory Commission decides on acceptance within 6 months
    of its establishment and notifies within 30 days of adoption. -/
def acceptanceByCommissionDeadline (setUp : Date) : Date := months setUp 6

/-- Art. 6(2), third subparagraph: if no authority requests the mutual agreement procedure within
    60 days of notification of the acceptance decision, the Commission gives an opinion and is
    deemed set up when that period expires. -/
def deemedSetUp (acceptanceNotified : Date) : Date := days acceptanceNotified 60

/-! ## Arts. 8, 12, 14, 15: commission, costs, opinion, final decision -/

/-- Art. 8(1): members: one chair, 1 or 2 representatives and 1 or 2 independent persons of
    standing per competent authority. -/
def members (authorities reps independents : Nat) : Nat := 1 + authorities * (reps + independents)

/-- Art. 8(1) bounds: 1 or 2 of each per authority. -/
def compositionValid (authorities reps independents : Nat) : Bool :=
  authorities ≥ 2 && 1 ≤ reps && reps ≤ 2 && 1 ≤ independents && independents ≤ 2

/-- When representatives and independent persons are equally numerous (the default 1 and 1),
    the commission has an odd number of members. -/
theorem members_odd (a r : Nat) : members a r r % 2 = 1 := by
  unfold members
  have : a * (r + r) = 2 * (a * r) := by rw [Nat.mul_comm 2, Nat.mul_assoc, Nat.mul_two]
  omega

/-- Default commission for two Member States: five members. -/
example : members 2 1 1 = 5 := rfl

/-- Art. 14(3): the opinion is adopted by simple majority; if no majority is reached, the
    chair's vote decides. `votesFor`, `votesAgainst` are among `n` members. -/
def opinionAdopted (n votesFor votesAgainst : Nat) (chairFor : Bool) : Bool :=
  if 2 * votesFor > n then true
  else if 2 * votesAgainst > n then false
  else chairFor

/-- Art. 14(1): opinion within 6 months of set up, extended by 3 months if needed. -/
def opinionDeadline (setUp : Date) (extended : Bool) : Date :=
  months setUp (if extended then 9 else 6)

/-- Art. 15(1): the competent authorities agree within 6 months of notification of the opinion. -/
def finalDecisionDeadline (opinionNotified : Date) : Date := months opinionNotified 6

/-- Art. 15(2): the final decision: the agreed solution if the authorities agree (possibly
    deviating from the opinion), otherwise the opinion binds them. -/
def finalDecision {α : Type} (opinion : α) (agreement : Option α) : α :=
  agreement.getD opinion

/-- Without agreement, the opinion is the final decision. -/
theorem opinion_binds {α : Type} (o : α) : finalDecision o none = o := rfl

/-- Art. 15(3), (4): notification within 30 days of the decision, otherwise appeal; acceptance
    and renunciation of domestic remedies within 60 days of notification. -/
def notificationDeadline (decision : Date) : Date := days decision 30
def acceptanceOfFinalDecisionDeadline (notified : Date) : Date := days notified 60

/-- Art. 12(1)(b): fees of independent persons capped at EUR 1 000 per person per meeting day. -/
def maxFees (persons meetingDays : Nat) : Nat := 1000 * persons * meetingDays

/-- Art. 12(1): costs shared equally among the Member States (rounded down; the remainder is
    allocated by agreement). Art. 12(2): borne by the affected person after a withdrawal or a
    confirmed rejection, if the authorities agree. -/
def costShare (costs memberStates : Nat) (borneByPerson : Bool) : Nat :=
  if borneByPerson || memberStates = 0 then 0 else costs / memberStates

/-- Equal shares never exceed the total costs. -/
theorem costShare_total (c m : Nat) (b : Bool) : m * costShare c m b ≤ c := by
  unfold costShare
  split
  · simp
  · exact Nat.mul_div_le c m

/-! ## Art. 17, Art. 23: small taxpayers and temporal scope -/

/-- Art. 17: individuals and undertakings that are not large (Directive 2013/34/EU) and not
    part of a large group may communicate only with their Member State of residence, which
    notifies the others within 2 months. -/
def singleAuthorityFiling (individual large partOfLargeGroup : Bool) : Bool :=
  individual || (!large && !partOfLargeGroup)

/-- Notification deadline under Art. 17. -/
def residenceAuthorityNotification (received : Date) : Date := months received 2

/-- Art. 23: the Directive applies to complaints submitted from 1 July 2019 on questions
    relating to income or capital earned in a tax year commencing on or after 1 January 2018,
    unless the competent authorities agree to apply it to earlier ones. -/
def inTemporalScope (complaint taxYearStart : Date) (agreed : Bool) : Bool :=
  agreed || (decide (⟨2019, 7, 1⟩ ≤ complaint) && decide (⟨2018, 1, 1⟩ ≤ taxYearStart))

/-! ## Overall time line -/

/-- Latest date for the final decision when the procedure goes through a failed mutual
    agreement procedure and the Advisory Commission, each step taking the longest time allowed:
    acceptance (6 months), MAP (2 + 1 years), request (50 days), set up (120 days), opinion
    (6 + 3 months), final decision (6 months). -/
def worstCaseFinalDecision (complaintReceived : Date) : Date :=
  let accepted := acceptanceDeadline complaintReceived none
  let mapEnd := mapDeadline accepted 12
  let request := advisoryRequestDeadline mapEnd
  let setUp := setUpDeadline request
  let opinion := opinionDeadline setUp true
  finalDecisionDeadline opinion

/-! ### Art. 12 of 32016L1164: entry into force -/

/-- Art. 12 of 32016L1164: publication in the Official Journal on 19 July 2016. -/
def art12Publication : EuLaw.Time.Date := ⟨2016, 7, 19⟩

/-- Art. 12 of 32016L1164: entry into force on the twentieth day following its publication, that is 8 August 2016. -/
def art12EntryIntoForce : EuLaw.Time.Date := ⟨2016, 8, 8⟩

/-- Art. 24 of 32017L1852: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art24Addressees : List String := ["Member States"]

end EuLaw.Tax.DRM

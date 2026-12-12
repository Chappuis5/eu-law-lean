import EuLawLean.Time.Calendar
import EuLawLean.Tax.Pillar2.TopUpTax

/-!
# Directive (EU) 2022/2523 (Pillar Two): scope, exclusions, safe harbours, filing

Source: Council Directive (EU) 2022/2523, OJ L 328, 22.12.2022, p. 1, text retrieved from
CELLAR on 10 December 2026 (see `EuLaw.Tax.Pillar2` in `TopUpTax.lean`).

## Legal status (10 December 2026)

* The Directive is unamended (EUR-Lex lists corrigenda only). No Council directive implementing
  the G7 "side-by-side" agreement of June 2025 has been adopted or proposed. The tax
  simplification package COM(2026) 560 (24 June 2026, procedure 2026/0163 (CNS))
  amends other direct tax directives (e.g. ATAD CFC carve-out for Pillar Two groups), not
  Directive 2022/2523, and is still a proposal.
* The OECD/G20 Inclusive Framework "Side-by-Side Package" (5 January 2026) applies in the EU
  through Art. 32: Commission Notice C/2026/253 (OJ C, 12.1.2026) states that all Member States
  consented to the Simplified ETR Safe Harbour, the extension of the Transitional CbCR Safe
  Harbour, the Substance-based Tax Incentive Safe Harbour and the Side-by-Side System
  (Side-by-Side Safe Harbour and UPE Safe Harbour), and confirms their application under the
  Directive. Commentators question whether Art. 32 can carry the Side-by-Side Safe Harbour;
  that question is not settled.
* DAC9: Directive (EU) 2025/872 of 14 April 2025 (OJ L, 6.5.2025) amends Directive 2011/16/EU
  (not Directive 2022/2523): standard top-up tax information return template (Annex VII),
  central filing and exchange (Art. 8ae); transposition by 31 December 2025, application from
  1 January 2026; first reporting fiscal year: the first beginning from 31 December 2023;
  exchange 3 months after the filing deadline (6 months for the first year), never before
  1 December 2026 (Art. 27d).
* Art. 50 elections (Commission Notice C/2023/1536): Estonia, Latvia, Lithuania, Malta and
  Slovakia (from secondary sources; the election is a parameter here).

## Content

* Art. 2(1), (2): consolidated revenue of at least EUR 750 000 000 in at least two of the four
  fiscal years immediately preceding the tested year; threshold adjusted proportionally for
  years longer or shorter than 12 months.
* Art. 2(3): excluded entities, with the election of the second subparagraph.
* Art. 30: de minimis exclusion (the brief said Art. 32; it is Art. 30): average qualifying
  revenue below EUR 10 000 000 and average qualifying income or loss a loss or below
  EUR 1 000 000, averaged over the fiscal year and the two preceding years (years without
  constituent entities with revenue or loss left out).
* Art. 49: initial phase of international activity: at most six jurisdictions and at most
  EUR 50 000 000 of tangible assets outside the reference jurisdiction; five years from the
  first fiscal year in scope, or from 31 December 2023 (IIR, Art. 49(1)) and 31 December 2024
  (UTPR, Art. 49(2)) for groups in scope when the Directive entered into force.
* Art. 50: Member States with at most twelve ultimate parent entities may elect not to apply the
  IIR and the UTPR for six consecutive fiscal years beginning from 31 December 2023.
* Art. 32 and the OECD Transitional CbCR Safe Harbour (December 2022 guidance, Annex A1 to the
  Commentary, as extended by the Side-by-Side Package, chapter 3): transition period: fiscal
  years beginning on or before 31 December 2027 (originally 2026) but not ending after
  30 June 2029 (originally 2028); tests: de minimis (CbCR revenue below EUR 10 million and
  profit before tax below EUR 1 million), simplified ETR at least the transition rate (15 % for
  2023 and 2024, 16 % for 2025, 17 % for 2026 and 2027, by the year in which the fiscal year
  begins), routine profits (profit before tax not above the substance-based income exclusion).
* Side-by-Side Package: Side-by-Side Safe Harbour (UPE in a jurisdiction with a Qualified SbS
  Regime listed in the Central Record; fiscal years commencing on or after 1 January 2026 or the
  later year listed; IIR and UTPR top-up tax deemed zero for all constituent entities, QDMTTs
  unaffected), UPE Safe Harbour (Qualified UPE Regime; fiscal years commencing on or after
  1 January 2026; UTPR top-up tax deemed zero for the constituent entities in the UPE
  jurisdiction). Simplified ETR Safe Harbour: fiscal years commencing on or after
  31 December 2026 (optionally 31 December 2025); not modelled beyond its start date.
* Art. 44(7), Art. 51: top-up tax information return due 15 months after the end of the fiscal
  year, 18 months for the transition year.

## Assumptions

* Amounts are natural numbers of euros (income or loss: integers). Shares of value are in basis
  points.
* Art. 2(2): a year of `m` months meets the threshold iff `revenue * 12 ≥ 750 000 000 * m`.
* Art. 30 averages are compared without division: `sum < threshold * number of years`; "is a
  loss or is less than EUR 1 000 000" reduces to the second limb (a loss is below 1 million).
* Art. 49: "the first five years" read as fiscal years beginning before the fifth anniversary of
  the start of the period; Art. 50: "six consecutive fiscal years" read as fiscal years
  beginning from 31 December 2023 and before 31 December 2029 (12-month fiscal years).
* Transitional CbCR Safe Harbour: the simplified ETR test requires a profit (positive profit
  before tax); the routine profits test uses the Art. 28 and Art. 48 carve-out for the fiscal
  year; the "once out, always out" rule and the qualified CbCR data requirements are not
  modelled. Which jurisdictions have a Qualified SbS or UPE Regime is an input (Central Record).
-/

namespace EuLaw.Tax.Pillar2

open EuLaw.Time

/-! ## Revenue threshold (Art. 2(1), (2)) -/

/-- One of the four fiscal years immediately preceding the tested fiscal year. -/
structure PrecedingYear where
  /-- Revenue in the ultimate parent entity's consolidated financial statements, including
      excluded entities, in euros. -/
  revenue : Nat
  /-- Length of the fiscal year in months. -/
  months : Nat := 12
  deriving DecidableEq, Repr

/-- Art. 2(1), (2): the year meets the (proportionally adjusted) EUR 750 million threshold. -/
def PrecedingYear.meetsThreshold (y : PrecedingYear) : Bool :=
  750000000 * y.months ≤ y.revenue * 12

/-- Art. 2(1): the group is in scope if at least two of the four preceding fiscal years meet the
    threshold. `years` lists the preceding years, most recent first; only four are looked at. -/
def inScope (years : List PrecedingYear) : Bool :=
  2 ≤ ((years.take 4).filter PrecedingYear.meetsThreshold).length

/-- A group below the threshold in every preceding year is out of scope. -/
theorem not_inScope_of_below (years : List PrecedingYear)
    (h : ∀ y ∈ years, y.meetsThreshold = false) : inScope years = false := by
  have : (years.take 4).filter PrecedingYear.meetsThreshold = [] :=
    List.filter_eq_nil_iff.2 (fun y hy => by simp [h y (List.mem_of_mem_take hy)])
  simp [inScope, this]

/-- A 12-month year with revenue below EUR 750 million does not meet the threshold. -/
theorem meetsThreshold_false {y : PrecedingYear} (h12 : y.months = 12)
    (h : y.revenue < 750000000) : y.meetsThreshold = false := by
  simp [PrecedingYear.meetsThreshold, h12]
  omega

/-! ## Excluded entities (Art. 2(3)) -/

/-- Art. 2(3)(a): entities excluded by their nature. -/
inductive ExcludedKind where
  | governmentalEntity
  | internationalOrganisation
  | nonProfitOrganisation
  | pensionFund
  /-- Only when it is the ultimate parent entity. -/
  | investmentFundUPE
  /-- Only when it is the ultimate parent entity. -/
  | realEstateInvestmentVehicleUPE
  deriving DecidableEq, Repr

/-- Facts about an entity relevant to Art. 2(3). -/
structure EntityFacts where
  /-- Art. 2(3)(a). -/
  kind : Option ExcludedKind := none
  /-- Share of the value of the entity owned, directly or through excluded entities, by
      entities referred to in Art. 2(3)(a), in basis points. -/
  ownedByExcludedBp : Nat := 0
  /-- Pension services entities are carved out of points (b) and (c). -/
  pensionServicesEntity : Bool := false
  /-- Art. 2(3)(b)(i), (ii): holds assets or invests funds for, or carries out activities
      ancillary to, the point (a) owners (exclusively or almost exclusively). -/
  holdingOrAncillary : Bool := false
  /-- Art. 2(3)(c): substantially all income is excluded dividends or equity gains or losses
      (Art. 16(2)(b), (c)). -/
  excludedDividendIncome : Bool := false
  /-- Art. 2(3), second subparagraph: election not to treat a point (b) or (c) entity as
      excluded (Art. 45(1)). -/
  electionNotExcluded : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(3): the entity is an excluded entity. -/
def EntityFacts.isExcluded (e : EntityFacts) : Bool :=
  e.kind.isSome ||
    (!e.electionNotExcluded && !e.pensionServicesEntity &&
      ((9500 ≤ e.ownedByExcludedBp && e.holdingOrAncillary) ||
        (8500 ≤ e.ownedByExcludedBp && e.excludedDividendIncome)))

/-- The election cannot remove the exclusion of a point (a) entity. -/
theorem isExcluded_of_kind (e : EntityFacts) (k : ExcludedKind) (h : e.kind = some k) :
    e.isExcluded = true := by
  simp [EntityFacts.isExcluded, h]

/-! ## De minimis exclusion (Art. 30) -/

/-- One fiscal year of a jurisdiction for Art. 30. -/
structure DeMinimisYear where
  /-- Art. 30(3): qualifying revenue in euros. -/
  qualifyingRevenue : Nat
  /-- Art. 30(4): net qualifying income or loss in euros. -/
  qualifyingIncome : Int
  deriving DecidableEq, Repr

/-- Art. 30(1), (2): the de minimis conditions, over the fiscal year and the two preceding fiscal
    years (`years`, with years without constituent entities with revenue or loss left out). The
    exclusion applies at the election of the filing constituent entity. -/
def deMinimis (years : List DeMinimisYear) : Bool :=
  let n := (years.take 3).length
  0 < n &&
    sumNat ((years.take 3).map (·.qualifyingRevenue)) < 10000000 * n &&
    decide (((years.take 3).map (·.qualifyingIncome)).foldr (· + ·) 0 < 1000000 * (n : Int))

/-- Art. 30(1)(b): an average loss always satisfies the income condition. -/
theorem deMinimis_of_loss (years : List DeMinimisYear) (hn : 0 < (years.take 3).length)
    (hr : sumNat ((years.take 3).map (·.qualifyingRevenue)) < 10000000 * (years.take 3).length)
    (hl : ((years.take 3).map (·.qualifyingIncome)).foldr (· + ·) 0 < 0) :
    deMinimis years = true := by
  simp only [deMinimis, hn, hr, decide_true, Bool.and_self, Bool.true_and]
  simp only [decide_eq_true_eq]
  omega

/-! ## Initial phase of international activity (Art. 49) and delayed application (Art. 50) -/

/-- Art. 49(3): initial phase of international activity. -/
def initialPhase (jurisdictions assetsOutsideReference : Nat) : Bool :=
  jurisdictions ≤ 6 && assetsOutsideReference ≤ 50000000

/-- Art. 49(4): start of the five-year period. `utpr` selects Art. 49(2) (UTPR) rather than
    Art. 49(1)(a) (domestic IIR top-up tax under Arts. 5(2) and 7(2)). -/
def initialPhaseStart (firstFiscalYearInScope : Date) (inScopeAtEntryIntoForce utpr : Bool) :
    Date :=
  if inScopeAtEntryIntoForce then (if utpr then ⟨2024, 12, 31⟩ else ⟨2023, 12, 31⟩)
  else firstFiscalYearInScope

/-- Art. 49(1), (2): the fiscal year starting on `fyStart` is in the first five years. -/
def withinFiveYears (periodStart fyStart : Date) : Bool :=
  decide (periodStart ≤ fyStart) && decide (fyStart < periodStart.addMonths 60)

/-- Art. 49(1)(a), (2): the top-up tax concerned is reduced to zero. -/
def initialPhaseRelief (jurisdictions assetsOutsideReference : Nat) (firstFiscalYearInScope : Date)
    (inScopeAtEntryIntoForce utpr : Bool) (fyStart : Date) : Bool :=
  initialPhase jurisdictions assetsOutsideReference &&
    withinFiveYears (initialPhaseStart firstFiscalYearInScope inScopeAtEntryIntoForce utpr) fyStart

/-- Art. 50(1): the Member State elected not to apply the IIR and the UTPR, and the fiscal year
    is one of the six beginning from 31 December 2023. -/
def delayedApplication (memberStateElected : Bool) (fyStart : Date) : Bool :=
  memberStateElected && decide ((⟨2023, 12, 31⟩ : Date) ≤ fyStart) &&
    decide (fyStart < (⟨2029, 12, 31⟩ : Date))

/-! ## Transitional CbCR Safe Harbour (Art. 32, OECD guidance) -/

/-- Version of the OECD guidance. -/
inductive TcshVersion where
  /-- Safe Harbours and Penalty Relief, December 2022. -/
  | dec2022
  /-- As extended by the Side-by-Side Package, 5 January 2026 (Notice C/2026/253). -/
  | jan2026
  deriving DecidableEq, Repr

/-- Transition period: fiscal years beginning on or before 31 December 2026 (2027) and not
    ending after 30 June 2028 (2029). -/
def TcshVersion.inTransitionPeriod (v : TcshVersion) (fyStart fyEnd : Date) : Bool :=
  match v with
  | .dec2022 => decide (fyStart ≤ (⟨2026, 12, 31⟩ : Date)) && decide (fyEnd ≤ (⟨2028, 6, 30⟩ : Date))
  | .jan2026 => decide (fyStart ≤ (⟨2027, 12, 31⟩ : Date)) && decide (fyEnd ≤ (⟨2029, 6, 30⟩ : Date))

/-- Transition rate in percent, by the year in which the fiscal year begins. -/
def TcshVersion.transitionRate (v : TcshVersion) (startYear : Nat) : Option Nat :=
  match startYear with
  | 2023 | 2024 => some 15
  | 2025 => some 16
  | 2026 => some 17
  | 2027 => if v = .jan2026 then some 17 else none
  | _ => none

/-- Qualified CbCR figures of a jurisdiction. -/
structure CbcrData where
  /-- Total revenue in euros. -/
  totalRevenue : Nat
  /-- Profit (loss) before income tax in euros. -/
  profitBeforeTax : Int
  /-- Simplified covered taxes in euros. -/
  simplifiedCoveredTaxes : Int
  /-- Eligible payroll costs for the substance-based income exclusion. -/
  eligiblePayroll : Nat := 0
  /-- Eligible tangible assets for the substance-based income exclusion. -/
  eligibleAssets : Nat := 0
  deriving DecidableEq, Repr

/-- De minimis test: revenue below EUR 10 million and profit before tax below EUR 1 million. -/
def CbcrData.deMinimisTest (d : CbcrData) : Bool :=
  d.totalRevenue < 10000000 && decide (d.profitBeforeTax < 1000000)

/-- Simplified ETR test: simplified ETR at least the transition rate (in percent). -/
def CbcrData.simplifiedEtrTest (d : CbcrData) (rate : Nat) : Bool :=
  decide (0 < d.profitBeforeTax) && decide ((rate : Int) * d.profitBeforeTax ≤ 100 * d.simplifiedCoveredTaxes)

/-- Routine profits test: profit before tax not above the substance-based income exclusion. -/
def CbcrData.routineProfitsTest (d : CbcrData) (r : CarveOutRates) : Bool :=
  decide (1000 * d.profitBeforeTax ≤ (d.eligiblePayroll * r.payroll + d.eligibleAssets * r.assets : Nat))

/-- The Transitional CbCR Safe Harbour applies: top-up tax deemed zero (Art. 32). -/
def tcshApplies (v : TcshVersion) (fyStart fyEnd : Date) (d : CbcrData) : Bool :=
  v.inTransitionPeriod fyStart fyEnd &&
    match v.transitionRate fyStart.year, carveOutRates fyStart with
    | some rate, some r => d.deMinimisTest || d.simplifiedEtrTest rate || d.routineProfitsTest r
    | _, _ => false

/-! ## Side-by-Side Package (Art. 32, Notice C/2026/253) -/

/-- Side-by-Side Safe Harbour: the UPE jurisdiction is listed in the Central Record as having a
    Qualified SbS Regime from `listedFrom` (a year); IIR and UTPR top-up tax deemed zero. -/
def sbsSafeHarbour (listedFrom : Option Nat) (elected : Bool) (fyStart : Date) : Bool :=
  elected &&
    match listedFrom with
    | some y => decide ((⟨max y 2026, 1, 1⟩ : Date) ≤ fyStart)
    | none => false

/-- UPE Safe Harbour: Qualified UPE Regime; UTPR top-up tax deemed zero for the constituent
    entities located in the UPE jurisdiction. -/
def upeSafeHarbour (qualifiedUpeRegime elected : Bool) (fyStart : Date) : Bool :=
  qualifiedUpeRegime && elected && decide ((⟨2026, 1, 1⟩ : Date) ≤ fyStart)

/-- IIR or UTPR top-up tax after a safe harbour; QDMTTs are computed separately and are not
    affected. -/
def afterSafeHarbour (applies : Bool) (topUp : Nat) : Nat := if applies then 0 else topUp

/-! ## Top-up tax information return (Arts. 44(7), 51; Directive 2011/16/EU Art. 27d) -/

/-- Art. 44(7), Art. 51: filing deadline. -/
def girDeadline (fyEnd : Date) (transitionYear : Bool) : Date :=
  fyEnd.addMonths (if transitionYear then 18 else 15)

/-- Directive 2011/16/EU, Art. 8ae(3), Art. 27d(3), (4) (inserted by Directive (EU) 2025/872):
    exchange deadline, never before 1 December 2026 (the exchange is due no later than the
    returned date, and not earlier than 1 December 2026). -/
def exchangeDeadline (filingDeadline : Date) (firstReportingYear : Bool) : Date :=
  filingDeadline.addMonths (if firstReportingYear then 6 else 3)

/-- Art. 27d(4): earliest first exchange. -/
def earliestFirstExchange : Date := ⟨2026, 12, 1⟩

/-! ### Art. 58 of 32022L2523: entry into force -/

/-- Art. 58 of 32022L2523: publication in the Official Journal on 22 December 2022. -/
def art58Publication : EuLaw.Time.Date := ⟨2022, 12, 22⟩

/-- Art. 58 of 32022L2523: entry into force on the day following its publication, that is 23 December 2022. -/
def art58EntryIntoForce : EuLaw.Time.Date := ⟨2022, 12, 23⟩

/-- Art. 59 of 32022L2523: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art59Addressees : List String := ["Member States"]

end EuLaw.Tax.Pillar2

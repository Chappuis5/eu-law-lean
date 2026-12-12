import EuLawLean.Time.Reg1182_71

/-!
# Electricity: Directive (EU) 2019/944, Regulation (EU) 2019/943, Regulation (EU) 2019/941

Sources and status on 10 December 2026 (CELLAR):

* Directive (EU) 2019/944 on common rules for the internal market for electricity (recast),
  OJ L 158, 14.6.2019, p. 125. Latest consolidated version 02019L0944-20251012: amended by
  Regulation (EU) 2022/869 (M1), Directive (EU) 2023/1791 (M2) and Directive (EU) 2024/1711
  (M3, electricity market design reform, OJ L, 2024/1711, 26.6.2024), corrigendum of
  17.11.2025. Directive 2024/1711 had to be transposed by 17 January 2025. In force.
* Regulation (EU) 2019/943 on the internal market for electricity (recast), OJ L 158,
  14.6.2019, p. 54. Latest consolidated version 02019R0943-20240716: amended by Regulation
  (EU) 2022/869 and Regulation (EU) 2024/1747 (OJ L, 2024/1747, 26.6.2024). In force.
* Regulation (EU) 2019/941 on risk-preparedness in the electricity sector, OJ L 158, 14.6.2019,
  p. 1. Never amended (no consolidated version in CELLAR). In force. Pending: the Commission
  proposal of 2 December 2026 on energy security in the electricity and gas sectors,
  COM(2026) 1150, procedure 2026/0374(COD), would repeal Regulations 2017/1938 and 2019/941 and
  merge them into one regulation (single joint risk assessment and preparedness plan). Described
  only, not modelled.

Modelled, Directive 2019/944:

* Art. 10(4): notice of a price adjustment (two weeks; one month for household customers);
  Art. 10(12): final closure account within six weeks of a switch.
* Art. 11: fixed-term, fixed-price contracts (suppliers with more than 200 000 final customers,
  derogation, duration of at least one year, no unilateral change), dynamic price contracts
  (smart meter, consent).
* Art. 12: switching within three weeks, technical switch in 24 hours "by no later than 2026",
  switching-related fees and the termination fee derogation capped at the direct economic loss.
* Art. 15a: energy sharing (who may share, supplier-obligation thresholds of 10,8 kW and 50 kW
  and their national ranges, 6 MW limits, 800 W plug-in solar, 10 % target for public projects,
  monthly metering data).
* Art. 27a: supplier of last resort (continuity of at least six months).
* Art. 28a: protection from disconnections.
* Arts. 5 and 66a: public interventions in price setting, the electricity price crisis (2,5
  times the five-year average and 180 EUR/MWh for six months, retail increase of 70 % for three
  months), the 70 % SME and 80 % household volume caps and below-cost pricing.
* Art. 35(4): DSO unbundling exemption (fewer than 100 000 connected customers); Art. 43:
  ownership unbundling of transmission, with the 3 September 2009 alternatives (ISO, ITO).

Modelled, Regulation 2019/943:

* Art. 6(9) to (11): balancing capacity contracting periods (one day, 40 % and 30 % shares, one
  month, twelve months, six months from 1 January 2026).
* Art. 8: intraday gate closure of at most 30 minutes from 1 January 2026, derogations until
  1 January 2029 and by up to two and a half years more; imbalance settlement period of
  15 minutes (30 minutes with the exemption); minimum bid sizes of 100 kW or less.
* Arts. 14 and 15: bidding zone decisions (six months, unanimity, Commission last resort),
  action plans and the linear trajectory to the 70 % minimum by 31 December 2025.
* Art. 16(8) and (9): 70 % minimum cross-zonal capacity, derogation of one or two years.
* Art. 19d: two-way contracts for difference for new wind, solar, geothermal, run-of-river and
  nuclear generation, for contracts concluded on or after 17 July 2027 (17 July 2029 for
  offshore hybrid assets); settlement arithmetic.
* Arts. 21 and 22 and Art. 64(2b) to (2d): capacity mechanisms (adequacy concern, Commission
  opinion, ten-year approval), the 550 g CO2/kWh and 350 kg CO2/kWe limits, the 2019
  grandfathering and the derogation until 31 December 2028.

Modelled, Regulation 2019/941:

* Arts. 3, 5, 6, 7: designation, methodology, regional and national crisis scenarios (six and
  four months, updates every four years); Art. 9: seasonal adequacy assessments (1 December,
  1 June); Arts. 10 and 13: risk-preparedness plans (first by 5 January 2022, updates every four
  years, six-month and nine-month consultation periods, Commission assessment in four months,
  three and two months for replies); Art. 14: early warning and crisis declaration;
  Art. 15: assistance and fair compensation; Art. 16: non-market measures only as a last
  resort; Art. 17: ex post report within three months; Art. 21: Cyprus derogation.

Assumptions (stated where used):

* Periods "within N months" of an event are computed with Regulation 1182/71
  (`EuLaw.Time.Reg1182_71.periodEnd`), with the public holidays as a parameter. Periods that run
  for private parties (switching, closure account) are plain calendar periods
  (`Period.lastDay`).
* Art. 12(1) "by no later than 2026": the 24-hour technical switch is binding at the latest from
  1 January 2027 (the end of 2026 is the last moment); before that the Member State may already
  apply it.
* Art. 66a(1)(b) "in the range of 70 %": read as an increase of at least 70 %. The Council has
  some margin below 70 %; the model is the strict reading.
* Prices are whole EUR/MWh, capacities whole watts or MW, shares whole percent or basis points.
-/

namespace EuLaw.Energy.Electricity

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Customers -/

/-- Categories of final customer used by Directive 2019/944. A small enterprise (fewer than 50
    persons, at most EUR 10 million, Art. 2(7)) includes the microenterprise numerically. -/
inductive CustomerKind where
  | household
  | microEnterprise
  | smallEnterprise
  | mediumEnterprise
  | largeEnterprise
  | publicBody
  deriving DecidableEq, Repr

/-- Small and medium-sized enterprises. -/
def CustomerKind.isSME : CustomerKind → Bool
  | .microEnterprise | .smallEnterprise | .mediumEnterprise => true
  | _ => false

/-- Art. 12(2): "at least household customers and small enterprises" are not charged
    switching-related fees. -/
def CustomerKind.switchFeeProtected : CustomerKind → Bool
  | .household | .microEnterprise | .smallEnterprise => true
  | _ => false

/-! ## Art. 10: notice of price changes and closure account -/

/-- Art. 10(4): a price adjustment is notified in time if it is notified no later than one
    month (household customers) or two weeks (other final customers) before it takes effect. -/
def priceNoticeInTime (k : CustomerKind) (notice effective : Date) : Bool :=
  if k = .household then decide (notice.addMonths 1 ≤ effective)
  else decide (notice.addDays 14 ≤ effective)

/-- Art. 10(12): day number of the last day for the final closure account, six weeks after
    the switch. -/
def closureAccountDeadline (switch : Date) : Nat := (Period.weeks 6).lastDay switch

theorem closureAccountDeadline_eq (s : Date) : closureAccountDeadline s = s.toDays + 42 := rfl

/-! ## Art. 11: fixed-price and dynamic price contracts -/

/-- A supplier, with the facts relevant to Art. 11(1). -/
structure Supplier where
  finalCustomers : Nat
  /-- The supplier offers only dynamic price contracts (Art. 11(1)(a)). -/
  onlyDynamic : Bool := false
  /-- The Member State has granted the exemption of the second subparagraph. -/
  exemptionGranted : Bool := false
  /-- (b) the exemption does not harm competition. -/
  noNegativeImpact : Bool := false
  /-- (c) a sufficient choice of fixed-price contracts remains. -/
  sufficientChoice : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(1), second subparagraph: the exemption is lawful only for a supplier with more than
    200 000 final customers and only if (a), (b) and (c) are all met. -/
def Supplier.exemptionLawful (s : Supplier) : Bool :=
  s.finalCustomers > 200000 && s.onlyDynamic && s.noNegativeImpact && s.sufficientChoice

/-- Art. 11(1), first subparagraph: every supplier with more than 200 000 final customers must
    offer a fixed-term, fixed-price contract, unless lawfully exempted. -/
def Supplier.mustOfferFixedPrice (s : Supplier) : Bool :=
  s.finalCustomers > 200000 && !(s.exemptionGranted && s.exemptionLawful)

/-- Art. 11(1): the fixed-term, fixed-price contract the customer may request lasts at least
    one year. -/
def fixedPriceDurationOk (months : Nat) : Bool := months ≥ 12

/-- Art. 11(1): a final customer can request a dynamic price contract if a smart meter is
    installed; Art. 11(3): the switch to it requires the customer's consent. -/
def dynamicContractLawful (smartMeter consent : Bool) : Bool := smartMeter && consent

/-- Art. 11(1) last subparagraph: no unilateral change and no early termination by the supplier
    of a fixed-term, fixed-price contract. -/
def supplierMayUnilaterallyModify (fixedTermFixedPrice : Bool) : Bool := !fixedTermFixedPrice

/-- Small suppliers are never bound by the supplier-level obligation. -/
theorem small_supplier_not_bound (s : Supplier) (h : s.finalCustomers ≤ 200000) :
    s.mustOfferFixedPrice = false := by
  simp [Supplier.mustOfferFixedPrice, Nat.not_lt.mpr h]

/-- An exemption granted but not meeting (a) to (c) does not release the supplier. -/
theorem unlawful_exemption_no_effect (s : Supplier) (h : s.finalCustomers > 200000)
    (hx : s.exemptionLawful = false) : s.mustOfferFixedPrice = true := by
  simp [Supplier.mustOfferFixedPrice, h, hx]

/-! ## Art. 12: switching -/

/-- Art. 12(1): day number by which a switch requested on `request` must be completed (three
    weeks from the date of the request). -/
def switchDeadline (request : Date) : Nat := (Period.weeks 3).lastDay request

theorem switchDeadline_eq (r : Date) : switchDeadline r = r.toDays + 21 := rfl

/-- Art. 12(1): the 24-hour technical switch on any working day is binding at the latest from
    1 January 2027 (assumption above). -/
def technicalSwitch24hBinding (d : Date) : Bool := decide ((⟨2027, 1, 1⟩ : Date) ≤ d)

/-- Art. 12(1): maximum duration of the technical switching process in hours, when binding. -/
def technicalSwitchMaxHours (d : Date) : Option Nat :=
  if technicalSwitch24hBinding d then some 24 else none

/-- Facts of an early termination of a supply contract (Art. 12(2) and (3)). -/
structure Termination where
  kind : CustomerKind
  fixedTermFixedPrice : Bool
  beforeMaturity : Bool
  /-- The customer terminates voluntarily. -/
  voluntaryTermination : Bool
  /-- The fee is part of a contract the customer entered into voluntarily. -/
  voluntaryContract : Bool
  /-- The fee was clearly communicated before the contract was entered into. -/
  communicatedBefore : Bool
  /-- The Member State uses the derogation of Art. 12(3). -/
  memberStatePermits : Bool
  /-- Direct economic loss of the supplier, proved by the supplier (cents). -/
  directLoss : Nat
  deriving DecidableEq, Repr

/-- Art. 12(3): conditions under which a termination fee may be charged. -/
def Termination.feeConditions (t : Termination) : Bool :=
  t.memberStatePermits && t.fixedTermFixedPrice && t.beforeMaturity && t.voluntaryTermination &&
    t.voluntaryContract && t.communicatedBefore

/-- Art. 12(2) and (3): the fee (cents) is lawful. For customers outside Art. 12(2) the
    Directive sets no limit (the Member State may extend the protection). -/
def Termination.feeLawful (t : Termination) (fee : Nat) : Bool :=
  if t.kind.switchFeeProtected then fee == 0 || (t.feeConditions && fee ≤ t.directLoss)
  else true

/-- Charging nothing is always lawful. -/
theorem zero_fee_lawful (t : Termination) : t.feeLawful 0 = true := by
  unfold Termination.feeLawful; split <;> simp

/-- A protected customer leaving a variable-price contract can never be charged. -/
theorem no_fee_without_fixed_price (t : Termination) (hk : t.kind.switchFeeProtected = true)
    (hf : t.fixedTermFixedPrice = false) (fee : Nat) (hfee : fee > 0) :
    t.feeLawful fee = false := by
  have : fee ≠ 0 := by omega
  simp [Termination.feeLawful, Termination.feeConditions, hk, hf, this]

/-- The fee never exceeds the direct economic loss for a protected customer. -/
theorem fee_le_loss (t : Termination) (hk : t.kind.switchFeeProtected = true) (fee : Nat)
    (h : t.feeLawful fee = true) : fee ≤ t.directLoss := by
  simp [Termination.feeLawful, hk] at h
  rcases h with h | h
  · omega
  · exact h.2

/-- A lower fee is lawful whenever a higher one is. -/
theorem feeLawful_anti (t : Termination) {a b : Nat} (hab : a ≤ b) (h : t.feeLawful b = true) :
    t.feeLawful a = true := by
  unfold Termination.feeLawful at *
  split at h
  · rename_i hk; simp [hk] at h ⊢
    rcases h with h | h
    · left; omega
    · by_cases ha : a = 0
      · left; exact ha
      · right; exact ⟨h.1, by omega⟩
  · rename_i hk; simp [hk]

/-! ## Art. 15a: energy sharing -/

/-- Art. 15a(1): who has the right to share. Large enterprises only if the Member State so
    decided. -/
def mayShare (k : CustomerKind) (memberStateExtends : Bool) : Bool :=
  match k with
  | .largeEnterprise => memberStateExtends
  | _ => true

/-- National thresholds (watts) of Art. 15a(4)(c). -/
structure SharingThresholds where
  singleHouseholdW : Nat := 10800
  multiApartmentW : Nat := 50000
  deriving DecidableEq, Repr

/-- Art. 15a(4), second subparagraph: single households 10,8 kW raised up to 30 kW;
    multi-apartment blocks 50 kW raised up to 100 kW or, with justified specific circumstances,
    lowered to 40 kW. -/
def SharingThresholds.valid (t : SharingThresholds) (justifiedDecrease : Bool) : Bool :=
  10800 ≤ t.singleHouseholdW && t.singleHouseholdW ≤ 30000 &&
    t.multiApartmentW ≤ 100000 &&
    (50000 ≤ t.multiApartmentW || (justifiedDecrease && 40000 ≤ t.multiApartmentW))

/-- Type of household sharing arrangement. -/
inductive SharingSite where
  | singleHousehold
  | multiApartment
  deriving DecidableEq, Repr

/-- Art. 15a(4)(c): no supplier obligations when renewable energy is shared between households
    with installed capacity up to the threshold. -/
def supplierObligationsExempt (t : SharingThresholds) (site : SharingSite) (householdsOnly : Bool)
    (capacityW : Nat) : Bool :=
  householdsOnly &&
    match site with
    | .singleHousehold => capacityW ≤ t.singleHouseholdW
    | .multiApartment => capacityW ≤ t.multiApartmentW

/-- Art. 15a(5): when larger customers than SMEs take part, the generation facility is at most
    6 MW and the sharing is local. -/
def largeParticipantConditions (capacityKW : Nat) (isLocal : Bool) : Bool :=
  capacityKW ≤ 6000 && isLocal

/-- Art. 15a(3): an organiser or third party may own or manage a facility up to 6 MW without
    being an active customer. -/
def organiserNotActiveCustomer (capacityKW : Nat) (isParticipant : Bool) : Bool :=
  capacityKW ≤ 6000 && !isParticipant

/-- Art. 15a(9): plug-in mini-solar systems that Member States may promote (up to 800 W). -/
def plugInSolarPromotable (w : Nat) : Bool := w ≤ 800

/-- Art. 15a(8): target that at least 10 % on average of energy shared by public projects is
    accessible to vulnerable or energy-poor customers. -/
def publicProjectTargetMet (accessible shared : Nat) : Bool := 10 * accessible ≥ shared

/-- Art. 15a(4)(a): shared electricity injected is deducted from metered consumption over an
    interval no longer than the imbalance settlement period; truncated at zero. -/
def nettedConsumption (consumption shared : Nat) : Nat := consumption - shared

/-- Art. 15a(6)(a): metering data on shared electricity are communicated at least every month. -/
def meteringFrequencyOk (intervalDays : Nat) : Bool := intervalDays ≤ 31

/-- The default thresholds are valid. -/
theorem default_thresholds_valid : ({} : SharingThresholds).valid false = true := by decide

/-- A household installation within the Union default is exempt under any valid national
    threshold, since national thresholds for single households can only be raised. -/
theorem default_single_exempt_everywhere (t : SharingThresholds) (j : Bool)
    (hv : t.valid j = true) (w : Nat) (hw : w ≤ 10800) :
    supplierObligationsExempt t .singleHousehold true w = true := by
  simp [SharingThresholds.valid] at hv
  simp [supplierObligationsExempt]; omega

/-! ## Art. 27a: supplier of last resort -/

/-- Art. 27a(3): continuity of service for the period needed to find a new supplier, and at
    least six months from the transfer. Returns the day number until which supply continues. -/
def lastResortContinuityEnd (transfer : Date) (newSupplierFound : Option Date) : Nat :=
  let six := (Period.months 6).lastDay transfer
  match newSupplierFound with
  | some d => max six d.toDays
  | none => six

/-- Continuity always lasts at least six months. -/
theorem lastResort_six_months (t : Date) (o : Option Date) :
    (Period.months 6).lastDay t ≤ lastResortContinuityEnd t o := by
  unfold lastResortContinuityEnd; cases o <;> simp [Nat.le_max_left]

/-- Art. 27a(1): the regime covers at least household customers. -/
def lastResortCovers (k : CustomerKind) (memberStateExtends : Bool) : Bool :=
  k = .household || memberStateExtends

/-! ## Art. 28a: disconnections -/

/-- Facts of a proposed disconnection. -/
structure Disconnection where
  vulnerableOrEnergyPoor : Bool
  /-- The ground of disconnection is the subject of a complaint (Art. 10(9)). -/
  groundUnderComplaint : Bool
  /-- The ground is subject to out-of-court dispute settlement (Art. 26). -/
  groundUnderADR : Bool
  household : Bool
  /-- Art. 10(11): adequate information on alternatives given sufficiently in advance. -/
  alternativesInformed : Bool
  deriving DecidableEq, Repr

/-- Arts. 10(11) and 28a: a disconnection is permitted only if the customer is not vulnerable
    or energy poor (on the reading that the Member State protects them by prohibition), the
    ground is not under complaint or ADR, and households were informed of alternatives. -/
def Disconnection.permitted (d : Disconnection) : Bool :=
  !d.vulnerableOrEnergyPoor && !d.groundUnderComplaint && !d.groundUnderADR &&
    (!d.household || d.alternativesInformed)

/-- Starting a complaint blocks disconnection on that ground. -/
theorem complaint_blocks (d : Disconnection) (h : d.groundUnderComplaint = true) :
    d.permitted = false := by simp [Disconnection.permitted, h]

/-! ## Arts. 5 and 66a: public interventions and the electricity price crisis -/

/-- Wholesale and retail data before a declaration (Art. 66a(1)). -/
structure CrisisData where
  /-- Average wholesale price (EUR/MWh). -/
  wholesalePrice : Nat
  /-- Average price during the previous five years, crisis periods excluded (EUR/MWh). -/
  fiveYearAverage : Nat
  /-- Expected duration of the high prices (months). -/
  priceMonths : Nat
  /-- Retail price increase (percent). -/
  retailIncreasePct : Nat
  /-- Expected duration of the retail increase (months). -/
  retailMonths : Nat
  deriving DecidableEq, Repr

/-- Art. 66a(1): conditions for declaring a regional or Union-wide electricity price crisis. -/
def CrisisData.conditionsMet (c : CrisisData) : Bool :=
  2 * c.wholesalePrice ≥ 5 * c.fiveYearAverage && c.wholesalePrice ≥ 180 &&
    c.priceMonths ≥ 6 && c.retailIncreasePct ≥ 70 && c.retailMonths ≥ 3

/-- Art. 66a(1)(a): monthly prices for the five-year average, each with a flag telling whether a
    crisis was declared then; crisis periods are left out; floor of the mean. -/
def fiveYearAverage (months : List (Nat × Bool)) : Nat :=
  let kept := (months.filter (fun p => !p.2)).map (·.1)
  if kept.length = 0 then 0 else kept.foldl (· + ·) 0 / kept.length

/-- Below 180 EUR/MWh no crisis can be declared, whatever the history. -/
theorem no_crisis_below_180 (c : CrisisData) (h : c.wholesalePrice < 180) :
    c.conditionsMet = false := by
  simp [CrisisData.conditionsMet]; intro _; omega

/-- With a five-year average of 72 EUR/MWh or more, the 2,5 times test already implies the
    180 EUR/MWh floor. -/
theorem multiple_implies_floor (c : CrisisData) (ha : c.fiveYearAverage ≥ 72)
    (h : 2 * c.wholesalePrice ≥ 5 * c.fiveYearAverage) : c.wholesalePrice ≥ 180 := by omega

/-- Art. 66a(2) and (8): validity of the decision and of each extension, at most one year. -/
def crisisPeriodValid (months : Nat) : Bool := 0 < months && months ≤ 12

/-- Legal bases of a public intervention in price setting. -/
inductive InterventionBasis where
  /-- Art. 5(3): energy-poor or vulnerable household customers. -/
  | vulnerable
  /-- Art. 5(6): transitional regulated prices for households and microenterprises. -/
  | transitional
  /-- Art. 66a(6): SMEs during a declared crisis. -/
  | crisisSME
  deriving DecidableEq, Repr

/-- Who may benefit under each basis. -/
def InterventionBasis.beneficiary : InterventionBasis → CustomerKind → Bool
  | .vulnerable, k => k = .household
  | .transitional, k => k = .household || k = .microEnterprise
  | .crisisSME, k => k.isSME

/-- An intervention as proposed by a Member State. -/
structure Intervention where
  basis : InterventionBasis
  beneficiary : CustomerKind
  crisisDeclared : Bool
  belowCost : Bool
  /-- Share of the relevant reference consumption covered (percent): previous-year consumption
      of the beneficiary (Art. 66a(6)(a)) or median household consumption (Art. 66a(7)(a)). -/
  coveredPct : Nat
  /-- Art. 66a(7)(b) to (e): non-discrimination, compensation of suppliers, open eligibility,
      no distortion. -/
  belowCostSafeguards : Bool
  deriving DecidableEq, Repr

/-- Arts. 5 and 66a: the intervention is admissible (the qualitative criteria of Art. 5(4) and
    (7) are assumed to be met, except for the above-cost rule of Art. 5(7)(c)). -/
def Intervention.admissible (i : Intervention) : Bool :=
  i.basis.beneficiary i.beneficiary &&
  (i.basis != .crisisSME || (i.crisisDeclared && i.coveredPct ≤ 70)) &&
  (!i.belowCost || i.basis == .vulnerable ||
    (i.crisisDeclared && i.belowCostSafeguards &&
      (i.beneficiary != .household || i.coveredPct ≤ 80)))

/-- Outside a declared crisis, a transitional regulated price must be above cost
    (Art. 5(7)(c)). -/
theorem transitional_above_cost (i : Intervention) (hb : i.basis = .transitional)
    (hc : i.crisisDeclared = false) (h : i.admissible = true) : i.belowCost = false := by
  cases hbc : i.belowCost <;> simp_all [Intervention.admissible]

/-- SME interventions exist only during a declared crisis. -/
theorem sme_only_in_crisis (i : Intervention) (hb : i.basis = .crisisSME)
    (h : i.admissible = true) : i.crisisDeclared = true := by
  simp_all [Intervention.admissible]

/-! ## Arts. 35 and 43: unbundling -/

/-- Art. 35(4): Member States may exempt integrated undertakings serving fewer than 100 000
    connected customers, or small isolated systems, from DSO unbundling. -/
def dsoUnbundlingExemptable (connectedCustomers : Nat) (smallIsolated : Bool) : Bool :=
  connectedCustomers < 100000 || smallIsolated

/-- The position of one person (Art. 43(5): two separate public bodies are separate persons). -/
structure Position where
  controlsGenSupply : Bool
  /-- Any right in a generation or supply undertaking: voting rights, power to appoint board
      members, majority share (Art. 43(2)). -/
  rightInGenSupply : Bool
  controlsTSO : Bool
  rightInTSO : Bool
  appointsTSOBoard : Bool
  /-- Member of the boards of both a generation or supply undertaking and a TSO. -/
  boardMemberBoth : Bool
  deriving DecidableEq, Repr

/-- Art. 43(1)(b) to (d): the position breaches ownership unbundling. -/
def Position.breaches (p : Position) : Bool :=
  (p.controlsGenSupply && (p.controlsTSO || p.rightInTSO)) ||
  (p.controlsTSO && (p.controlsGenSupply || p.rightInGenSupply)) ||
  (p.appointsTSOBoard && (p.controlsGenSupply || p.rightInGenSupply)) ||
  p.boardMemberBoth

/-- A person with no interest at all on the generation and supply side never breaches through
    its TSO holdings (unless sitting on both boards). -/
theorem pure_network_investor (p : Position) (h1 : p.controlsGenSupply = false)
    (h2 : p.rightInGenSupply = false) (h3 : p.boardMemberBoth = false) : p.breaches = false := by
  simp [Position.breaches, h1, h2, h3]

/-- Control of generation and any right in the TSO is a breach (Art. 43(1)(b)(i)). -/
theorem control_and_right_breach (p : Position) (h1 : p.controlsGenSupply = true)
    (h2 : p.rightInTSO = true) : p.breaches = true := by
  simp [Position.breaches, h1, h2]

/-- Transmission unbundling models (Arts. 43 to 51). -/
inductive TSOModel where
  | ownershipUnbundling
  | independentSystemOperator
  | independentTransmissionOperator
  /-- Art. 43(8): arrangements guaranteeing more effective independence than the ITO model. -/
  | moreEffective
  deriving DecidableEq, Repr

/-- Art. 43(7) and (8): models other than ownership unbundling are available only where the
    transmission system belonged to a vertically integrated undertaking on 3 September 2009;
    Art. 43(9): the "more effective" model needs certification. -/
def TSOModel.available (m : TSOModel) (integratedOn3Sep2009 certified : Bool) : Bool :=
  match m with
  | .ownershipUnbundling => true
  | .independentSystemOperator | .independentTransmissionOperator => integratedOn3Sep2009
  | .moreEffective => integratedOn3Sep2009 && certified

/-! ## Regulation 2019/943, Art. 6: balancing capacity -/

/-- Art. 6(9) to (11): the longest contracting period (months) for the part of balancing
    capacity not subject to the one-day rule. Without approval: one month; with an extension
    under Art. 6(10): twelve months, six months from 1 January 2026 (Art. 6(11)). -/
def maxRemainingPeriodMonths (d : Date) (extended : Bool) : Nat :=
  if !extended then 1
  else if (⟨2026, 1, 1⟩ : Date) ≤ d then 6 else 12

/-- Art. 6(9) second subparagraph: with a derogation, at least 40 % of the standard balancing
    products and 30 % of all products remain contracted at most one day ahead for one day. -/
def shortTermSharesOk (stdPct allPct : Nat) : Bool := stdPct ≥ 40 && allPct ≥ 30

/-- No balancing capacity contract may ever run longer than twelve months. -/
theorem remaining_period_le_12 (d : Date) (e : Bool) : maxRemainingPeriodMonths d e ≤ 12 := by
  unfold maxRemainingPeriodMonths; split
  · decide
  · split <;> decide

/-! ## Art. 8: intraday gate closure, imbalance settlement, bid sizes -/

/-- Derogations from the 30-minute gate closure (Art. 8(1a) and (1b)). -/
inductive GCTDerogation where
  | none
  /-- Art. 8(1a): until 1 January 2029 at the latest. -/
  | first (endDate : Date)
  /-- Art. 8(1b): further derogation, at most two and a half years after 1 January 2029. -/
  | further (endDate : Date)
  deriving DecidableEq, Repr

/-- The derogation's end date respects its ceiling. -/
def GCTDerogation.lawful : GCTDerogation → Bool
  | .none => true
  | .first u => decide (u ≤ (⟨2029, 1, 1⟩ : Date))
  | .further u => decide (u ≤ (⟨2031, 7, 1⟩ : Date))

/-- The derogation covers day `d`. -/
def GCTDerogation.covers : GCTDerogation → Date → Bool
  | .none, _ => false
  | .first u, d => decide (d < u)
  | .further u, d => decide (d < u)

/-- Art. 8(1): the intraday cross-zonal gate closure, `minutes` ahead of real time, complies on
    day `d`. -/
def gateClosureCompliant (d : Date) (minutes : Nat) (der : GCTDerogation) : Bool :=
  decide (d < (⟨2026, 1, 1⟩ : Date)) || minutes ≤ 30 || (der.lawful && der.covers d)

/-- From 1 July 2031 no lawful derogation can cover a gate closure above 30 minutes. -/
theorem gct_30_from_2031 (d : Date) (hd : (⟨2031, 7, 1⟩ : Date) ≤ d) (m : Nat) (hm : m > 30)
    (der : GCTDerogation) : gateClosureCompliant d m der = false := by
  have hd' : (⟨2031, 7, 1⟩ : Date).toDays ≤ d.toDays := hd
  have h26 : (⟨2026, 1, 1⟩ : Date).toDays ≤ (⟨2031, 7, 1⟩ : Date).toDays := by decide
  have h29 : (⟨2029, 1, 1⟩ : Date).toDays ≤ (⟨2031, 7, 1⟩ : Date).toDays := by decide
  unfold gateClosureCompliant
  have hm' : ¬ m ≤ 30 := by omega
  have hlt : ¬ d < (⟨2026, 1, 1⟩ : Date) := fun h => by
    have : d.toDays < (⟨2026, 1, 1⟩ : Date).toDays := h
    omega
  have hc : (der.lawful && der.covers d) = false := by
    cases der with
    | none => rfl
    | first u =>
      cases h1 : decide (u ≤ (⟨2029, 1, 1⟩ : Date)) <;>
        cases h2 : decide (d < u) <;> simp_all [GCTDerogation.lawful, GCTDerogation.covers]
      have : u.toDays ≤ (⟨2029, 1, 1⟩ : Date).toDays := h1
      have : d.toDays < u.toDays := h2
      omega
    | further u =>
      cases h1 : decide (u ≤ (⟨2031, 7, 1⟩ : Date)) <;>
        cases h2 : decide (d < u) <;> simp_all [GCTDerogation.lawful, GCTDerogation.covers]
      have : u.toDays ≤ (⟨2031, 7, 1⟩ : Date).toDays := h1
      have : d.toDays < u.toDays := h2
      omega
  simp [hm', hlt, hc]

/-- Art. 8(4): imbalance settlement period in minutes: 15, or up to 30 where all regulatory
    authorities of the synchronous area granted an exemption. -/
def imbalanceSettlementOk (minutes : Nat) (synchronousAreaExemption : Bool) : Bool :=
  minutes ≤ 15 || (synchronousAreaExemption && minutes ≤ 30)

/-- Art. 8(3): minimum bid size of 100 kW or less. -/
def minBidSizeOk (kW : Nat) : Bool := kW ≤ 100

/-! ## Arts. 14 to 16: bidding zones and cross-zonal capacity -/

/-- Art. 16(8): the minimum of 70 % of the capacity respecting operational security limits is
    made available for cross-zonal trade (flow-based margin or coordinated NTC). -/
def meetsMinimum (available capacity : Nat) : Bool := 100 * available ≥ 70 * capacity

/-- More available capacity never breaks compliance. -/
theorem meetsMinimum_mono {a b c : Nat} (hab : a ≤ b) (h : meetsMinimum a c = true) :
    meetsMinimum b c = true := by
  simp [meetsMinimum] at *; omega

/-- Art. 15(2): starting point of the linear trajectory: the capacity in the year before the
    action plan or the three-year average, whichever is higher (floor of the average). -/
def trajectoryStart (previousYear y1 y2 y3 : Nat) : Nat := max previousYear ((y1 + y2 + y3) / 3)

/-- Art. 15(2): value of the linear trajectory after `k` of `n` years (floor). -/
def trajectory (start target n k : Nat) : Nat := start + (target - start) * k / n

/-- The trajectory reaches the target at the end. -/
theorem trajectory_end (s t n : Nat) (hn : 0 < n) (hst : s ≤ t) : trajectory s t n n = t := by
  unfold trajectory; rw [Nat.mul_div_cancel _ hn]; omega

/-- The trajectory never decreases. -/
theorem trajectory_mono (s t n : Nat) {k l : Nat} (h : k ≤ l) :
    trajectory s t n k ≤ trajectory s t n l := by
  unfold trajectory
  have := Nat.div_le_div_right (c := n) (Nat.mul_le_mul_left (t - s) h)
  omega

/-- Art. 15(2) and 15(4): from 1 January 2026 the minimum of Art. 16(8) itself is the yardstick,
    the trajectory having had to reach it by 31 December 2025. -/
def minimumCapacityBinding (d : Date) : Bool := decide ((⟨2026, 1, 1⟩ : Date) ≤ d)

/-- Art. 16(9): a derogation from the 70 % minimum lasts at most one year, or two years if its
    extent decreases significantly after the first year. -/
def capacityDerogationOk (months : Nat) (decreasesSignificantly : Bool) : Bool :=
  months ≤ 12 || (decreasesSignificantly && months ≤ 24)

/-- Art. 14(8): day number by which the Member States must unanimously decide on a bidding zone
    change (six months from the notification of Art. 14(7)); failing that, the Commission decides
    within six months of the notification of failure. -/
def biddingZoneDecisionDeadline (hol : List Date) (notification : Date) : Nat :=
  periodEnd hol notification (.months 6)

/-- Outcome of the bidding zone decision procedure (Art. 14(8)). -/
inductive ZoneDecisionBy where
  | memberStates
  | commission
  deriving DecidableEq, Repr

/-- Art. 14(8): who decides. Member States only by unanimity within the period. -/
def biddingZoneDecider (unanimous inTime : Bool) : ZoneDecisionBy :=
  if unanimous && inTime then .memberStates else .commission

/-- Art. 15(1): measures in an action plan reduce structural congestion within four years. -/
def actionPlanHorizon (decision : Date) : Nat := (Period.years 4).lastDay decision

/-! ## Art. 19d: two-way contracts for difference -/

/-- Energy sources (Art. 19d(4)). -/
inductive Source where
  | wind
  | solar
  | geothermal
  | hydroWithoutReservoir
  | hydroWithReservoir
  | nuclear
  | biomass
  | fossil
  deriving DecidableEq, Repr

/-- Art. 19d(4): sources covered by the two-way CfD rule. -/
def Source.cfdCovered : Source → Bool
  | .wind | .solar | .geothermal | .hydroWithoutReservoir | .nuclear => true
  | _ => false

/-- Art. 19d(1): direct price support for investment in new generation must take the form of a
    two-way CfD (or equivalent) for contracts concluded on or after 17 July 2027, or 17 July
    2029 for offshore hybrid assets connected to two or more bidding zones; Art. 19d(6):
    small-scale installations and demonstration projects may be exempted. -/
def twoWayCfDRequired (src : Source) (concluded : Date) (offshoreHybrid exempted : Bool) : Bool :=
  src.cfdCovered && !exempted &&
    decide ((if offshoreHybrid then (⟨2029, 7, 17⟩ : Date) else ⟨2027, 7, 17⟩) ≤ concluded)

/-- Settlement of a two-way CfD for one period: positive amounts are paid to the generator,
    negative amounts paid back by the generator (EUR, price in EUR/MWh, volume in MWh). -/
def cfdSettlement (strike market : Int) (volumeMWh : Nat) : Int := (strike - market) * volumeMWh

/-- Market revenue plus settlement equals the strike price times volume. -/
theorem cfd_total_revenue (s m : Int) (v : Nat) :
    m * v + cfdSettlement s m v = s * v := by
  unfold cfdSettlement; rw [Int.sub_mul]; omega

/-- Two-way: when the market price is above the strike price, the generator pays back. -/
theorem cfd_pays_back (s m : Int) (v : Nat) (hv : 0 < v) (h : s < m) :
    cfdSettlement s m v < 0 := by
  unfold cfdSettlement
  exact Int.mul_neg_of_neg_of_pos (by omega) (by omega)

/-! ## Arts. 21, 22 and 64: capacity mechanisms -/

/-- A generation unit offered in a capacity mechanism. -/
structure CapacityUnit where
  commercialStart : Date
  /-- Fossil CO2 per kWh, from design efficiency (g/kWh). -/
  gPerKWh : Nat
  /-- Average fossil CO2 per year per installed kWe (kg). -/
  kgPerKWeYear : Nat
  deriving DecidableEq, Repr

/-- The cut-off date of Art. 22(4). -/
def cutOff : Date := ⟨2019, 7, 4⟩

/-- Art. 22(4), 22(5) and 64(2b) to (2c): the unit may not be committed or paid on day `d`.
    `contractBy2019`: commitment under a mechanism applied on 4 July 2019 concluded by
    31 December 2019 (Art. 22(5)); `derogation`: Art. 64(2c) derogation granted (only until
    31 December 2028). -/
def CapacityUnit.excluded (u : CapacityUnit) (d : Date) (contractBy2019 derogation : Bool) :
    Bool :=
  if cutOff ≤ u.commercialStart then u.gPerKWh > 550
  else
    decide ((⟨2025, 7, 1⟩ : Date) ≤ d) && u.gPerKWh > 550 && u.kgPerKWeYear > 350 &&
      !contractBy2019 && !(derogation && decide (d ≤ (⟨2028, 12, 31⟩ : Date)))

/-- A unit emitting at most 550 g/kWh is never excluded. -/
theorem le_550_never_excluded (u : CapacityUnit) (h : u.gPerKWh ≤ 550) (d : Date) (c g : Bool) :
    u.excluded d c g = false := by
  unfold CapacityUnit.excluded
  have : ¬ u.gPerKWh > 550 := by omega
  split <;> simp [this]

/-- A new unit (after 4 July 2019) above 550 g/kWh is always excluded, even with a 2019
    contract or a derogation. -/
theorem new_unit_over_550 (u : CapacityUnit) (hn : cutOff ≤ u.commercialStart)
    (h : u.gPerKWh > 550) (d : Date) (c g : Bool) : u.excluded d c g = true := by
  simp [CapacityUnit.excluded, hn, h]

/-- An old unit is never excluded before 1 July 2025. -/
theorem old_unit_before_2025 (u : CapacityUnit) (ho : ¬ cutOff ≤ u.commercialStart) (d : Date)
    (hd : d < (⟨2025, 7, 1⟩ : Date)) (c g : Bool) : u.excluded d c g = false := by
  have : ¬ (⟨2025, 7, 1⟩ : Date) ≤ d := fun h' => by
    have h1 : (⟨2025, 7, 1⟩ : Date).toDays ≤ d.toDays := h'
    have h2 : d.toDays < (⟨2025, 7, 1⟩ : Date).toDays := hd
    omega
  simp [CapacityUnit.excluded, ho, this]

/-- Art. 21(4), (5) and (8): a capacity mechanism may be introduced if the European or the
    national resource adequacy assessment identified a concern and the Commission gave its
    opinion on the implementation plan; approval for at most ten years. -/
def capacityMechanismAdmissible (eraaConcern nraaConcern commissionOpinion : Bool)
    (approvalYears : Nat) : Bool :=
  (eraaConcern || nraaConcern) && commissionOpinion && approvalYears ≤ 10

/-- Art. 64(2c)(c): under the derogation, commitments last at most one year. -/
def derogationCommitmentOk (months : Nat) : Bool := months ≤ 12

/-! ## Regulation 2019/941: risk-preparedness -/

/-- Fixed dates of Regulation 2019/941: competent authority (Art. 3(1)) and methodology
    proposal (Art. 5(1)) by 5 January 2020; first plans by 5 January 2022 (Art. 10(8)). -/
def competentAuthorityDeadline : Date := ⟨2020, 1, 5⟩
def methodologyProposalDeadline : Date := ⟨2020, 1, 5⟩
def firstPlanDeadline : Date := ⟨2022, 1, 5⟩

/-- Art. 10(8): the `k`-th update of the risk-preparedness plan, every four years after the
    first plans (k = 0 is the first plan). -/
def planDue (k : Nat) : Date := ⟨2022 + 4 * k, 1, 5⟩

/-- The next plan due on or after `d` (searches the first 100 cycles). -/
def nextPlanDue (d : Date) : Option Date :=
  ((List.range 100).map planDue).find? (fun p => decide (d ≤ p))

/-- Plan cycles are four years apart. -/
theorem planDue_year (k : Nat) : (planDue (k + 1)).year = (planDue k).year + 4 := by
  simp [planDue]; omega

/-- Art. 6(1): regional crisis scenarios within six months of the methodology approval. -/
def regionalScenariosDeadline (hol : List Date) (approval : Date) : Nat :=
  periodEnd hol approval (.months 6)

/-- Art. 7(1) and (4): national crisis scenarios (and the ownership risk information) within
    four months of the regional scenarios. -/
def nationalScenariosDeadline (hol : List Date) (regional : Date) : Nat :=
  periodEnd hol regional (.months 4)

/-- Art. 5(6): ACER approves or amends the methodology within two months. -/
def acerApprovalDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 2)

/-- Arts. 6(3) and 7(3): scenarios are updated every four years (or more often). -/
def scenarioUpdateDue (hol : List Date) (lastIdentified : Date) : Nat :=
  periodEnd hol lastIdentified (.years 4)

/-- Art. 9(2): ENTSO-E publishes the winter adequacy assessment by 1 December and the summer
    one by 1 June of each year. -/
def seasonalAssessmentDeadline (year : Nat) (winter : Bool) : Date :=
  if winter then ⟨year, 12, 1⟩ else ⟨year, 6, 1⟩

/-- Art. 10(5): recommendations on draft plans within six months of receipt. -/
def recommendationsDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 6)

/-- Art. 10(6): adoption of the plan within nine months of submitting the draft. -/
def adoptionDeadline (hol : List Date) (submission : Date) : Nat :=
  periodEnd hol submission (.months 9)

/-- Art. 13: the steps of the Commission assessment. -/
inductive AssessmentStep where
  /-- 13(1): Commission assessment, four months from notification of the plan. -/
  | commissionAssessment
  /-- 13(3): reply of the competent authority, three months from the opinion. -/
  | authorityReply
  /-- 13(4): Commission reaction to an objection, four months. -/
  | commissionReaction
  /-- 13(4): reasons for a diverging final position, two months. -/
  | finalReasons
  deriving DecidableEq, Repr

/-- Length in months of each step of Art. 13. -/
def AssessmentStep.months : AssessmentStep → Nat
  | .commissionAssessment => 4
  | .authorityReply => 3
  | .commissionReaction => 4
  | .finalReasons => 2

/-- Day number at which a step of Art. 13 ends. -/
def assessmentDeadline (hol : List Date) (start : Date) (s : AssessmentStep) : Nat :=
  periodEnd hol start (.months s.months)

/-- Art. 13 in the worst case: at most 13 months of steps. -/
theorem assessment_total_months :
    AssessmentStep.commissionAssessment.months + AssessmentStep.authorityReply.months +
      AssessmentStep.commissionReaction.months + AssessmentStep.finalReasons.months = 13 := rfl

/-- What the competent authority knows (Art. 14). -/
inductive Situation where
  | normal
  /-- Concrete, serious and reliable information that a crisis may occur (Art. 14(1)). -/
  | possibleCrisis
  /-- Confronted with an electricity crisis (Art. 14(2)). -/
  | crisis
  deriving DecidableEq, Repr

/-- The step required of the competent authority. -/
inductive CrisisStep where
  | nothing
  | earlyWarning
  | declareCrisis
  deriving DecidableEq, Repr

/-- Art. 14(1) and (2). -/
def requiredStep : Situation → CrisisStep
  | .normal => .nothing
  | .possibleCrisis => .earlyWarning
  | .crisis => .declareCrisis

/-- Art. 14(2): a declaration requires prior consultation of the TSO. -/
def declarationValid (tsoConsulted : Bool) : Bool := tsoConsulted

/-- Art. 14(4): after an early warning or a declaration, the plan's measures are followed to the
    fullest extent possible. -/
def planMeasuresApply : CrisisStep → Bool
  | .nothing => false
  | _ => true

/-- Art. 16(2): non-market-based measures only in a declared crisis and only as a last resort. -/
def nonMarketMeasureAllowed (declared marketOptionsExhausted marketInsufficient : Bool) : Bool :=
  declared && (marketOptionsExhausted || marketInsufficient)

/-- Never without a declaration. -/
theorem no_nonmarket_without_crisis (a b : Bool) : nonMarketMeasureAllowed false a b = false := rfl

/-- Art. 15(4): minimum fair compensation (EUR): electricity delivered and transmission costs,
    plus other reasonable costs (including assistance prepared but not activated). -/
def fairCompensationFloor (electricity transmission otherReasonable : Nat) : Nat :=
  electricity + transmission + otherReasonable

/-- Art. 15(4) and (8): assistance may be received if compensation was agreed beforehand, or
    the requesting Member State undertakes to pay before receiving it. -/
def assistanceMayFlow (priorAgreement undertakingToPay : Bool) : Bool :=
  priorAgreement || undertakingToPay

/-- Art. 17(1): ex post evaluation report at the latest three months after the end of the
    crisis. -/
def expostDeadline (hol : List Date) (crisisEnd : Date) : Nat :=
  periodEnd hol crisisEnd (.months 3)

/-- Art. 21: until Cyprus is directly connected, Arts. 6, 12 and 15(2) to (9) do not apply
    between Cyprus and other Member States. -/
def regionalRulesApply (involvesCyprus cyprusConnected : Bool) : Bool :=
  !involvesCyprus || cyprusConnected

/-- Deadlines computed with Regulation 1182/71 never come earlier than the calendar period. -/
theorem expost_after_three_months (hol : List Date) (e : Date) :
    (Period.months 3).lastDay e ≤ expostDeadline hol e :=
  lastDay_le_periodEnd hol e _

/-! ### Art. 24 of 32019R0941: entry into force -/

/-- Art. 24 of 32019R0941: publication in the Official Journal on 14 June 2019. -/
def art24Publication : EuLaw.Time.Date := ⟨2019, 6, 14⟩

/-- Art. 24 of 32019R0941: entry into force on the twentieth day following its publication, that is 4 July 2019. -/
def art24EntryIntoForce : EuLaw.Time.Date := ⟨2019, 7, 4⟩

/-! ### Art. 23 of 32019R0941: repeal -/

/-- Art. 23 of 32019R0941: Directive 2005/89/EC is repealed. -/
def art23Repealed : String := "Directive 2005/89/EC"

end EuLaw.Energy.Electricity

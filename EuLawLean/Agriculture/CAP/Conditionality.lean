import EuLawLean.Time.Calendar
/-!
# Regulation (EU) 2021/2115 (CAP Strategic Plans): conditionality

Sources, retrieved from CELLAR on 10 December 2026:
* Regulation (EU) 2021/2115, Arts. 12 and 13 and Annex III, consolidated version
  02021R2115-20260818,
  <https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:02021R2115-20260818>.
* Regulation (EU) 2021/2116 (financing, management and monitoring of the CAP), Arts. 83 to 86,
  consolidated version 02021R2116-20260818,
  <https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:02021R2116-20260818>.
* Commission Delegated Regulation (EU) 2022/1172 (conditionality controls and penalties),
  Arts. 9 to 11, consolidated version 02022R1172-20260101,
  <https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:02022R1172-20260101>.

History of the rules modelled:
* Original text (claim year 2023): GAEC 1 maximum decrease of the permanent grassland ratio
  5 %; GAEC 6 minimum soil cover; GAEC 7 crop rotation; GAEC 8 first requirement: at least 4 %
  of arable land as non-productive areas and features, including fallow (3 % under an enhanced
  eco-scheme of at least 7 %). GAEC 7 and 8 were derogated for claim year 2023 by Commission
  Implementing Regulation (EU) 2022/1317. Organic farmers deemed to comply with GAEC 7 (footnote
  to GAEC 7).
* Regulation (EU) 2024/1468, applying as from claim year 2024 (Art. 3): the GAEC 8 non-productive
  share is removed (replaced by the voluntary eco-scheme of Art. 31(1a)); GAEC 6 periods
  determined by Member States; GAEC 7 may be fulfilled by crop diversification; Art. 13(1),
  second subparagraph: Member States may set specific exemptions from GAEC 5, 6, 7 and 9;
  Regulation 2021/2116 Arts. 83(2) and 84(4): farmers with up to 10 ha of agricultural area are
  exempt from conditionality controls and penalties.
* Regulation (EU) 2025/2649, in force on 1 January 2026: GAEC 1 maximum decrease raised to 10 %;
  GAEC 4 buffer strips (national definition of water courses); Art. 12(1a): conditionality does
  not apply to small farmers paid under Art. 28; Art. 13(1): organic farmers deemed to comply with
  GAEC 1, 3, 4, 5, 6 and 7 for their organic and in-conversion units (Member States may limit this
  to wholly organic holdings); Art. 13(2a): temporary derogations for weather, plant diseases and
  pests; Regulation 2021/2116 Art. 83(1a), 84(1a): no conditionality controls or penalties for
  Art. 28 beneficiaries; Arts. 83(2), 84(4) replaced: the 10 ha exemption now covers all
  beneficiaries and is based on the area eligible for the payments declared in the geo-spatial
  application; Arts. 83(2a), 84(5): farmers with up to 30 ha of agricultural area exempt from
  GAEC 7 controls and penalties.
* Regulations (EU) 2026/471, 2026/1768 and 2026/1739 and Delegated Regulation (EU) 2026/1 do not
  change these rules; Delegated Regulation (EU) 2026/149 amends Delegated Regulation 2022/1172
  but not its Arts. 9 to 11.

Penalties (Regulation 2021/2116, Art. 85; Delegated Regulation 2022/1172, Arts. 9 to 11), as a
percentage of the total payments listed in Art. 83(1) for the calendar year:
* no or insignificant consequences: no penalty (Art. 85(3)); an awareness mechanism informs the
  beneficiary (this replaces the "early warning system" of the former cross-compliance rules,
  Art. 99(2) of Regulation (EU) No 1306/2013);
* non-intentional: as a general rule 3 % (Art. 85(2)); may be decreased to 1 % (DR Art. 9(1));
  where the area monitoring system detected it, lower, at least 0.5 % (Art. 85(4), DR Art. 9(5));
* grave consequences or direct risk to public or animal health: higher than 3 % (Art. 85(5)), up
  to 10 % (DR Art. 9(2));
* reoccurrence once within three consecutive calendar years, the beneficiary having been
  informed: as a general rule 10 % (Art. 85(6), Art. 83(5)(c), DR Art. 9(3)); further
  reoccurrences are intentional;
* intentional: at least 15 % (Art. 85(6)), up to 100 % (DR Art. 10);
* several findings in a year (DR Art. 11): non-recurring non-intentional percentages are added,
  capped at 5 % (10 % if one is grave); recurring ones capped at 20 %; intentional ones at
  100 %; the overall total at 100 %.

Arithmetic and rounding: percentages are in per mille (tenths of a percent), because of the
0.5 % floor; the penalty is `payments * rate / 1000` euros, rounded down (in favour of the
beneficiary). Areas are in ares (1 ha = 100 ares).

Assumptions:
* The claim year is the calendar year of the non-compliance; the 2025/2649 changes apply from
  claim year 2026 and the 2024/1468 exemptions from claim year 2024.
* "Higher than 3 %" for grave cases is read as at least 3.1 % (31 per mille) at this resolution;
  absent a choice by the paying agency, the general rules are applied (3 %, 10 %, 15 %) and, for
  grave cases, the lowest lawful rate; a chosen rate is brought within the lawful range.
* The reoccurrence of Art. 85(6) at 10 % has no delegated range; only 10 % is lawful here.
* Art. 85(3) is applied as written, whatever the intent.
* The organic flag means the units concerned are certified organic or in conversion under
  Regulation (EU) 2018/848 (and, where the Member State so decided, that the whole holding is).
* A non-compliance with a GAEC that is also a non-compliance with an SMR (DR Art. 11(1)) is
  entered once by the user.

Not modelled: the content of national GAEC minimum standards, Art. 13(1) specific exemptions and
Art. 13(2a) temporary derogations (Member State choices), transfers of holdings (Art. 84(2)(a)),
control sampling (Art. 83(6)), social conditionality (Art. 14, Annex IV).
-/

namespace EuLaw.Agriculture.CAP.Conditionality

/-! ## Annex III: requirements and standards -/

/-- Art. 12(1): the areas of conditionality. -/
inductive Area where
  | climateEnvironment
  | publicPlantHealth
  | animalWelfare
  deriving DecidableEq, Repr

/-- Annex III: a statutory management requirement (SMR 1 to 11) or a GAEC standard (1 to 9). -/
inductive Requirement where
  | smr (n : Nat)
  | gaec (n : Nat)
  deriving DecidableEq, Repr

/-- An Annex III entry. -/
structure Entry where
  req : Requirement
  area : Area
  mainIssue : String
  /-- The requirement or standard, in the version applicable from claim year 2026. -/
  content : String
  /-- Main objective (GAEC) or legal act and provisions (SMR). -/
  objective : String
  deriving Repr

/-- Annex III, consolidated version 02021R2115-20260818. -/
def annexIII : List Entry := [
  ⟨.gaec 1, .climateEnvironment, "Climate change",
    "Maintenance of permanent grassland based on a ratio of permanent grassland in relation to " ++
    "agricultural area at national, regional, subregional, group-of-holdings or holding level " ++
    "in comparison to the reference year 2018; maximum decrease of 10 % compared to the " ++
    "reference year",
    "General safeguard against conversion to other agricultural uses to preserve carbon stock"⟩,
  ⟨.gaec 2, .climateEnvironment, "Climate change", "Protection of wetland and peatland",
    "Protection of carbon-rich soils"⟩,
  ⟨.gaec 3, .climateEnvironment, "Climate change",
    "Ban on burning arable stubble, except for plant health reasons",
    "Maintenance of soil organic matter"⟩,
  ⟨.smr 1, .climateEnvironment, "Water",
    "Directive 2000/60/EC: Article 11(3), points (e) and (h), mandatory requirements to " ++
    "control diffuse sources of pollution by phosphates", "Directive 2000/60/EC"⟩,
  ⟨.smr 2, .climateEnvironment, "Water", "Directive 91/676/EEC: Articles 4 and 5",
    "Directive 91/676/EEC"⟩,
  ⟨.gaec 4, .climateEnvironment, "Water",
    "Establishment of buffer strips along water courses (as a general rule at least 3 metres " ++
    "without pesticides and fertilisers)",
    "Protection of water courses against pollution and run-off"⟩,
  ⟨.gaec 5, .climateEnvironment, "Soil",
    "Tillage management, reducing the risk of soil degradation and erosion, including " ++
    "consideration of the slope gradient",
    "Minimum land management reflecting site specific conditions to limit erosion"⟩,
  ⟨.gaec 6, .climateEnvironment, "Soil",
    "Minimum soil cover to avoid bare soil in periods that are most sensitive, as determined " ++
    "by Member States", "Protection of soils in periods that are most sensitive"⟩,
  ⟨.gaec 7, .climateEnvironment, "Soil",
    "Crop rotation in arable land, except for crops growing under water; Member States may " ++
    "allow crop diversification instead", "Preserving the soil potential"⟩,
  ⟨.smr 3, .climateEnvironment, "Biodiversity and landscape",
    "Directive 2009/147/EC: Article 3(1), Article 3(2)(b), Article 4(1), (2) and (4)",
    "Directive 2009/147/EC (wild birds)"⟩,
  ⟨.smr 4, .climateEnvironment, "Biodiversity and landscape",
    "Directive 92/43/EEC: Article 6(1) and (2)", "Directive 92/43/EEC (habitats)"⟩,
  ⟨.gaec 8, .climateEnvironment, "Biodiversity and landscape",
    "Retention of landscape features; ban on cutting hedges and trees during the bird " ++
    "breeding and rearing season; as an option, measures for avoiding invasive plant species",
    "Maintenance of non-productive features to improve on-farm biodiversity"⟩,
  ⟨.gaec 9, .climateEnvironment, "Biodiversity and landscape",
    "Ban on converting or ploughing permanent grassland designated as environmentally-" ++
    "sensitive permanent grasslands in Natura 2000 sites", "Protection of habitats and species"⟩,
  ⟨.smr 5, .publicPlantHealth, "Food safety",
    "Regulation (EC) No 178/2002: Articles 14 and 15, Article 17(1) and Articles 18, 19 and 20",
    "Regulation (EC) No 178/2002 (general food law)"⟩,
  ⟨.smr 6, .publicPlantHealth, "Food safety",
    "Directive 96/22/EC: Article 3, points (a), (b), (d) and (e), and Articles 4, 5 and 7",
    "Directive 96/22/EC (hormonal substances)"⟩,
  ⟨.smr 7, .publicPlantHealth, "Plant protection products",
    "Regulation (EC) No 1107/2009: Article 55, first and second sentence",
    "Regulation (EC) No 1107/2009"⟩,
  ⟨.smr 8, .publicPlantHealth, "Plant protection products",
    "Directive 2009/128/EC: Article 5(2), Article 8(1) to (5), Article 12, Article 13(1) and (3)",
    "Directive 2009/128/EC (sustainable use of pesticides)"⟩,
  ⟨.smr 9, .animalWelfare, "Animal welfare", "Directive 2008/119/EC: Articles 3 and 4",
    "Directive 2008/119/EC (calves)"⟩,
  ⟨.smr 10, .animalWelfare, "Animal welfare", "Directive 2008/120/EC: Articles 3 and 4",
    "Directive 2008/120/EC (pigs)"⟩,
  ⟨.smr 11, .animalWelfare, "Animal welfare", "Directive 98/58/EC: Article 4",
    "Directive 98/58/EC (farmed animals)"⟩
]

/-- Whether the requirement is listed in Annex III. -/
def Requirement.listed (r : Requirement) : Bool := annexIII.any (·.req == r)

/-- Annex III, GAEC 1: maximum decrease of the permanent grassland ratio, in percent: 5 % in the
    original text, 10 % from claim year 2026 (Regulation 2025/2649). -/
def gaec1MaxDecreasePercent (claimYear : Nat) : Nat := if claimYear ≤ 2025 then 5 else 10

/-- Annex III, GAEC 8 (original text): minimum share of arable land devoted to non-productive
    areas and features, in percent, `none` once removed by Regulation 2024/1468 as from claim
    year 2024. Claim year 2023 was derogated by Implementing Regulation 2022/1317 (not modelled). -/
def gaec8NonProductiveShare (claimYear : Nat) (enhancedEcoScheme : Bool) : Option Nat :=
  if claimYear ≤ 2023 then some (if enhancedEcoScheme then 3 else 4) else none

/-- Art. 13(1), second subparagraph (Regulation 2024/1468): GAEC standards for which Member
    States may set specific exemptions. -/
def specificExemptionsAllowed : Requirement → Bool
  | .gaec n => n == 5 || n == 6 || n == 7 || n == 9
  | .smr _ => false

/-- Art. 13(1), third subparagraph (Regulation 2025/2649), and the original footnote to GAEC 7:
    certified organic farmers are deemed to comply with the standard. -/
def organicDeemedCompliant (claimYear : Nat) : Requirement → Bool
  | .gaec n => n == 7 || (2026 ≤ claimYear && (n == 1 || n == 3 || n == 4 || n == 5 || n == 6))
  | .smr _ => false

/-- GAEC 7 footnote: Member States may exempt holdings with arable land up to 10 ha. -/
def gaec7ArableExemptionPossible (arableAres : Nat) : Bool := decide (arableAres ≤ 1000)

/-! ## Beneficiaries and exemptions -/

/-- A beneficiary listed in Art. 83(1) of Regulation 2021/2116. -/
structure Beneficiary where
  /-- A farmer (as opposed to another beneficiary such as a land manager). -/
  isFarmer : Bool := true
  /-- Paid under the small farmer scheme of Art. 28 of Regulation 2021/2115. -/
  smallFarmerScheme : Bool := false
  /-- Area eligible for the payments subject to conditionality, declared in the geo-spatial
      application (Art. 69(1) of Regulation 2021/2116), in ares. -/
  eligibleAres : Nat
  /-- Agricultural area declared (Art. 69(1)), in ares. -/
  agriculturalAres : Nat
  /-- Certified organic or in conversion (Regulation 2018/848) for the units concerned. -/
  organic : Bool := false
  deriving DecidableEq, Repr

/-- The 10 ha threshold, in ares. -/
def smallHoldingAres : Nat := 1000

/-- The 30 ha GAEC 7 threshold, in ares. -/
def gaec7HoldingAres : Nat := 3000

/-- Art. 12(1a) of Regulation 2021/2115 and Art. 84(1a) and (4) of Regulation 2021/2116: the
    beneficiary is outside conditionality penalties for the claim year. -/
def exemptFromPenalties (b : Beneficiary) (claimYear : Nat) : Bool :=
  if 2026 ≤ claimYear then b.smallFarmerScheme || decide (b.eligibleAres ≤ smallHoldingAres)
  else if 2024 ≤ claimYear then b.isFarmer && decide (b.agriculturalAres ≤ smallHoldingAres)
  else false

/-- Art. 83(1a) and (2) of Regulation 2021/2116: exempt from conditionality controls (same
    conditions as for penalties). -/
def exemptFromControls (b : Beneficiary) (claimYear : Nat) : Bool := exemptFromPenalties b claimYear

/-- Art. 84(5) of Regulation 2021/2116 and organic deemed compliance: no penalty for this
    requirement. -/
def requirementExempt (b : Beneficiary) (claimYear : Nat) (r : Requirement) : Bool :=
  (r == .gaec 7 && 2026 ≤ claimYear && b.isFarmer && decide (b.agriculturalAres ≤ gaec7HoldingAres))
    || (b.organic && organicDeemedCompliant claimYear r)

/-! ## Findings and penalty rates -/

/-- Consequences of a non-compliance for the objective of the standard or requirement. -/
inductive Gravity where
  /-- Art. 85(3): no or only insignificant consequences. -/
  | insignificant
  | ordinary
  /-- Art. 85(5): grave consequences or a direct risk to public or animal health. -/
  | grave
  deriving DecidableEq, Repr

/-- A determined non-compliance. -/
structure Finding where
  req : Requirement
  gravity : Gravity := .ordinary
  /-- Earlier findings of the same non-compliance within three consecutive calendar years of
      which the beneficiary was informed (Art. 83(5)(c)). -/
  priorFindings : Nat := 0
  intentional : Bool := false
  /-- Detected by the area monitoring system (Art. 85(4)). -/
  byAreaMonitoring : Bool := false
  /-- Art. 84(2)(c): force majeure, exceptional circumstances or an order from a public
      authority. -/
  excused : Bool := false
  /-- The percentage chosen by the paying agency, in per mille; `none`: the general rule. -/
  chosenRate : Option Nat := none
  deriving DecidableEq, Repr

/-- The penalty category. -/
inductive Category where
  | none
  | nonIntentional
  | grave
  | recurring
  | intentional
  deriving DecidableEq, Repr

/-- Art. 85(3) and (6): the category of a finding. -/
def Finding.category (f : Finding) : Category :=
  if f.gravity = .insignificant then .none
  else if f.intentional || 2 ≤ f.priorFindings then .intentional
  else if f.priorFindings = 1 then .recurring
  else if f.gravity = .grave then .grave
  else .nonIntentional

/-- Lawful range of the rate, in per mille (Art. 85; DR 2022/1172 Arts. 9 and 10). -/
def Finding.range (f : Finding) : Nat × Nat :=
  match f.category with
  | .none => (0, 0)
  | .nonIntentional => (if f.byAreaMonitoring then 5 else 10, 30)
  | .grave => (31, 100)
  | .recurring => (100, 100)
  | .intentional => (150, 1000)

/-- The general rule, in per mille: 3 %, 10 %, 15 %; for grave cases the lowest lawful rate. -/
def Finding.generalRate (f : Finding) : Nat :=
  match f.category with
  | .none => 0
  | .nonIntentional => 30
  | .grave => 31
  | .recurring => 100
  | .intentional => 150

/-- The rate applied to one finding, in per mille: the chosen rate brought within the lawful
    range, or the general rule. -/
def Finding.rate (f : Finding) : Nat :=
  match f.chosenRate with
  | some r => min (max r f.range.1) f.range.2
  | none => f.generalRate

/-- Whether a chosen rate is lawful. -/
def Finding.rateLawful (f : Finding) (r : Nat) : Bool := decide (f.range.1 ≤ r ∧ r ≤ f.range.2)

/-- Sum of the rates of the findings in a category. -/
def sumRates (fs : List Finding) (p : Category → Bool) : Nat :=
  ((fs.filter fun f => p f.category).map Finding.rate).foldl (· + ·) 0

/-- DR 2022/1172 Art. 11: the total rate for the year, in per mille. -/
def totalRate (fs : List Finding) : Nat :=
  let nonRec := sumRates fs fun c => c == .nonIntentional || c == .grave
  let nonRecCap := if fs.any (·.category == .grave) then 100 else 50
  let rec_ := sumRates fs fun c => c == .recurring
  let int := sumRates fs fun c => c == .intentional
  min (min nonRec nonRecCap + min rec_ 200 + min int 1000) 1000

/-- The findings that give rise to a penalty for this beneficiary and claim year. -/
def relevant (b : Beneficiary) (claimYear : Nat) (fs : List Finding) : List Finding :=
  fs.filter fun f => !f.excused && !requirementExempt b claimYear f.req

/-- Art. 85(1): the penalty in euros on the total payments `payments` listed in Art. 83(1).
    `deMinimis`: the Member State uses Art. 84(2)(b) (no penalty of EUR 100 or less). -/
def penalty (b : Beneficiary) (claimYear payments : Nat) (fs : List Finding)
    (deMinimis : Bool := false) : Nat :=
  if exemptFromPenalties b claimYear then 0
  else
    let p := payments * totalRate (relevant b claimYear fs) / 1000
    if deMinimis && p ≤ 100 then 0 else p

/-! ## Theorems -/

/-- Small farmers (from claim year 2026) and holdings with up to 10 ha are never penalised. -/
theorem exempt_never_penalised (b : Beneficiary) (y payments : Nat) (fs : List Finding)
    (dm : Bool) (h : exemptFromPenalties b y = true) : penalty b y payments fs dm = 0 := by
  simp [penalty, h]

/-- Art. 12(1a) (Regulation 2025/2649): small farmers paid under Art. 28 are never penalised
    from claim year 2026, whatever their area. -/
theorem smallFarmer_never_penalised (b : Beneficiary) (y payments : Nat) (fs : List Finding)
    (dm : Bool) (hs : b.smallFarmerScheme = true) (hy : 2026 ≤ y) :
    penalty b y payments fs dm = 0 :=
  exempt_never_penalised b y payments fs dm (by simp [exemptFromPenalties, hs, hy])

/-- Art. 84(4): from claim year 2026, any beneficiary with at most 10 eligible hectares is never
    penalised. -/
theorem tenHectares_never_penalised (b : Beneficiary) (y payments : Nat) (fs : List Finding)
    (dm : Bool) (ha : b.eligibleAres ≤ 1000) (hy : 2026 ≤ y) :
    penalty b y payments fs dm = 0 :=
  exempt_never_penalised b y payments fs dm (by
    simp [exemptFromPenalties, hy, smallHoldingAres, ha])

theorem foldl_add_le_of (l : List Nat) (a : Nat) : a ≤ l.foldl (· + ·) a := by
  induction l generalizing a with
  | nil => exact Nat.le_refl _
  | cons x xs ih => exact Nat.le_trans (Nat.le_add_right _ _) (ih (a + x))

/-- The total rate never exceeds 100 %. -/
theorem totalRate_le (fs : List Finding) : totalRate fs ≤ 1000 := Nat.min_le_right _ _

/-- The penalty never exceeds the payments (at most 100 %). -/
theorem penalty_le_payments (b : Beneficiary) (y payments : Nat) (fs : List Finding)
    (dm : Bool) : penalty b y payments fs dm ≤ payments := by
  unfold penalty
  split
  · exact Nat.zero_le _
  · have h : payments * totalRate (relevant b y fs) / 1000 ≤ payments := by
      calc payments * totalRate (relevant b y fs) / 1000 ≤ payments * 1000 / 1000 :=
            Nat.div_le_div_right (Nat.mul_le_mul_left _ (totalRate_le _))
        _ = payments := Nat.mul_div_cancel _ (by decide)
    dsimp only
    split <;> omega

/-- A larger payment base never gives a smaller penalty (without the de minimis rule). -/
theorem penalty_mono_payments (b : Beneficiary) (y : Nat) (fs : List Finding) {p p' : Nat}
    (h : p ≤ p') : penalty b y p fs ≤ penalty b y p' fs := by
  unfold penalty
  split
  · exact Nat.le_refl _
  · simp only [Bool.false_and, Bool.false_eq_true, ite_false]
    exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- The lawful range is never empty. -/
theorem range_ordered (f : Finding) : f.range.1 ≤ f.range.2 := by
  unfold Finding.range
  split <;> (try split) <;> decide

/-- The rate of a finding lies within its lawful range. -/
theorem rate_in_range (f : Finding) : f.range.1 ≤ f.rate ∧ f.rate ≤ f.range.2 := by
  have ho := range_ordered f
  unfold Finding.rate
  cases f.chosenRate with
  | none =>
    simp only
    unfold Finding.generalRate Finding.range
    split <;> (try split) <;> simp_all
  | some r =>
    simp only
    omega

/-- A rate never exceeds 100 %. -/
theorem rate_le (f : Finding) : f.rate ≤ 1000 := by
  have := (rate_in_range f).2
  unfold Finding.range at this
  split at this <;> (try split at this) <;> omega

/-- Art. 85(3): insignificant consequences, no penalty. -/
theorem insignificant_rate (f : Finding) (h : f.gravity = .insignificant) : f.rate = 0 := by
  have := (rate_in_range f).2
  have hc : f.category = .none := by simp [Finding.category, h]
  simp only [Finding.range, hc] at this
  omega

/-- Intentional non-compliance is always penalised at least as heavily as any non-intentional
    one (first, grave or recurring), whatever rates the paying agency chooses. -/
theorem intentional_ge_negligent (fi fn : Finding) (hi : fi.category = .intentional)
    (hn : fn.category ≠ .intentional) : fn.rate ≤ fi.rate := by
  have h1 := (rate_in_range fi).1
  have h2 := (rate_in_range fn).2
  simp only [Finding.range, hi] at h1
  unfold Finding.range at h2
  split at h2 <;> (try split at h2) <;> first | omega | contradiction

/-- An intentional finding is penalised at least 15 %. -/
theorem intentional_ge_15 (f : Finding) (h : f.category = .intentional) : 150 ≤ f.rate := by
  have := (rate_in_range f).1
  simp only [Finding.range, h] at this
  exact this

/-- Art. 85(6): a second reoccurrence (two earlier findings) is intentional. -/
theorem second_reoccurrence_intentional (f : Finding) (hg : f.gravity ≠ .insignificant)
    (h : 2 ≤ f.priorFindings) : f.category = .intentional := by
  simp [Finding.category, hg, h]

/-- The general rules increase: first non-intentional finding 3 %, reoccurrence 10 %,
    intentional 15 %. -/
theorem general_rates_increase :
    Finding.generalRate { req := .gaec 4 } = 30 ∧
    Finding.generalRate { req := .gaec 4, priorFindings := 1 } = 100 ∧
    Finding.generalRate { req := .gaec 4, intentional := true } = 150 := by decide

/-- Arts. 83(2a) and 84(5) (Regulation 2025/2649): a farmer with up to 30 ha is never penalised
    for GAEC 7 from claim year 2026. -/
theorem gaec7_thirty_hectares (b : Beneficiary) (y : Nat) (hf : b.isFarmer = true)
    (ha : b.agriculturalAres ≤ 3000) (hy : 2026 ≤ y) :
    requirementExempt b y (.gaec 7) = true := by
  simp [requirementExempt, hf, hy, gaec7HoldingAres, ha]

/-- Regulation 2024/1468: no GAEC 8 non-productive share from claim year 2024. -/
theorem gaec8_share_removed (y : Nat) (e : Bool) (h : 2024 ≤ y) :
    gaec8NonProductiveShare y e = none := by
  simp only [gaec8NonProductiveShare]; split <;> first | omega | rfl

/-- Annex III lists 9 GAEC standards and 11 SMRs. -/
theorem annexIII_counts :
    (annexIII.filter fun e => match e.req with | .gaec _ => true | _ => false).length = 9 ∧
    (annexIII.filter fun e => match e.req with | .smr _ => true | _ => false).length = 11 := by
  decide

/-! ### Art. 160 of 32021R2115: entry into force -/

/-- Art. 160 of 32021R2115: publication in the Official Journal on 6 December 2021. -/
def art160Publication : EuLaw.Time.Date := ⟨2021, 12, 6⟩

/-- Art. 160 of 32021R2115: entry into force on the day following its publication, that is 7 December 2021. -/
def art160EntryIntoForce : EuLaw.Time.Date := ⟨2021, 12, 7⟩

end EuLaw.Agriculture.CAP.Conditionality

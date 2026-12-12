import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Environment.WaterFramework
import EuLawLean.Environment.Nitrates

/-!
# Directive 2006/118/EC on the prevention and control of groundwater pollution (Groundwater
  Directive)

Source: consolidated version 02006L0118-20260510 (CELLAR,
<http://publications.europa.eu/resource/celex/02006L0118-20260510>), ELI
<http://data.europa.eu/eli/dir/2006/118/oj>, OJ L 372, 27.12.2006, p. 19. The consolidation includes
the two amending acts recorded by CELLAR: Commission Directive 2014/80/EU of 20 June 2014 (M1,
Annex II) and Directive (EU) 2026/805 of 30 March 2026 (M2, OJ L, 2026/805, 20.4.2026), read on
CELLAR in this run. Directive 2026/805 enters into force on the twentieth day after publication
(its Art. 5), so on 10 May 2026, and must be transposed by 21 December 2027 (its Art. 4(1)). Its
Art. 2 changed the title (formerly "on the protection of groundwater against pollution and
deterioration"), Arts. 1(1), 2(2), 3, 4(2)(b), inserted Arts. 4(2a), 6a and 8a, replaced Arts. 8
and 9, deleted Art. 10 (former review of Annexes I and II), replaced Annex I, amended Annex II
(new Part D), Annex III point 2(c) and Annex IV Part B point 1, and added Annex V. No later
amending act is recorded. The original text (32006L0118) was also read for Annex I.

Checked figures and rules:
* Art. 2(6): the baseline level is the average measured at least in the reference years 2007 and
  2008.
* Art. 3(1): the criteria are the Annex I quality standards, national threshold values (Annex II
  Part A, minimum list of Part B) and the Union threshold values of Annex II Part D.
* Art. 3(1a): the standards for substances 3 to 8 of Annex I take effect from 22 December 2027,
  good status for them by 22 December 2039, supplementary monitoring by 22 December 2027,
  preliminary programme of measures by 22 December 2030, final programme in the 2033 plan;
  extensions limited to one further plan update unless natural conditions prevent it.
* Art. 3(1b): threshold values take effect from the beginning of the plan period following the
  date they were set; the same extension limit.
* Art. 3(5) and (7): national lists to the Commission by 22 December 2027; Commission report by
  22 December 2009. Art. 3(6): removal when the body is no longer at risk.
* Art. 4(2): good chemical status by route (a), (b) or (c); (c) requires the four findings (i) to
  (iv), (iii) only for Art. 7(1) bodies of Directive 2000/60/EC. Art. 4(2a): metabolite list by
  11 May 2028, updated at least every six years. Art. 4(5): measures where status is good under
  (c).
* Art. 5 and Annex IV: trend reversal starts when the concentration reaches 75 % of the standard
  (Part B point 1), with the exceptions (a) to (c) and the Nitrates Directive carve-out; the
  starting point is fixed for the six-year plan cycle (Part B point 2); values below the
  quantification limit are set to half the highest limit in the series, except for total
  pesticides (Part A point 2(d)).
* Art. 6: prevent inputs of hazardous substances (6(1)(a)), limit those of other pollutants
  (6(1)(b)), the six exemptions of 6(3) only with efficient monitoring, the proviso of 6(3)(f),
  the inventory of 6(4).
* Art. 6a: watch list of at most five entries; at least 2 stations plus the groundwater body area
  in km2 divided by 45 000, rounded; 24-month monitoring starting within six months, at least
  once a year; methods identified by 1 December 2027, ECHA report by 1 February 2028 and every
  three years, first list by 1 June 2028 and updated every three years; microplastics and
  antimicrobial resistance indicators not kept for a second consecutive period unless a
  harmonised method shows the data insufficient.
* Art. 7: 16 January 2009 to 22 December 2013 for authorisations under Directive 80/68/EEC.
* Art. 8: reviews of Annex I and Annex II Parts B and D by 11 May 2032 and every six years; ECHA
  report by 11 May 2030 and every six years.
* Art. 8a: delegation for six years from 10 May 2026, report nine months before the end, tacit
  extension, revocation effective the day after publication or later, objection period of two
  months extendable by two months.
* Art. 9(2): no opinion means no adoption.
* Art. 12: transposition before 16 January 2009 (C-276/10 Commission v Czech Republic, operative
  part, read on CELLAR in this run: failure to adopt the measures in time breaches Art. 12).
* Art. 13: entry into force on the twentieth day after publication, 16 January 2007.
* Annex I (as replaced by Directive 2026/805): nitrates 50 mg/l; active substances in pesticides
  0,1 µg/l individual and 0,5 µg/l total; sum of PFAS: the parametric value of Directive
  2020/2184 (a dynamic reference, a parameter here); sum of 4 PFAS 0,0044 µg/l; carbamazepine
  2,5; sulfamethoxazole 0,1; primidone 2,5; non-relevant metabolites 1 µg/l default, up to 5 on
  evidence, totals 5 and 12,5 per category; trichloroethylene and tetrachloroethylene 10 µg/l
  (sum). The values are annual averages (note 3). The original Annex I had only nitrates
  (50 mg/l) and pesticides (0,1 and 0,5 µg/l), with the same values.
* Annex II Part B (minimum list, 12 entries) and Part D (individual pharmaceutical active
  substances 2,5 µg/l unless a specific standard was set).

Differences from the figures given with the task: the values recalled (nitrates 50 mg/l,
pesticides 0,1 and 0,5 µg/l, 75 %) are right. The amending act is Directive (EU) 2026/805 (not a
2024 or 2025 act); it replaced Annex I but kept the two existing values, and the six new entries
take effect on 22 December 2027 only.

Case law: C-535/18 (judgment of 28 May 2020, operative point 3, read on CELLAR in this run) holds
that the exceedance of a quality standard or threshold value of Art. 3(1) of this Directive, and a
foreseeable increase of a concentration already above it, is a deterioration of the chemical
status of a body of groundwater under Art. 4(1)(b)(i) of Directive 2000/60/EC, the values at each
monitoring point being taken individually. It is modelled to contrast with Art. 4(2)(c), under
which the same body can still be of good chemical status.

Units: concentrations in picograms per litre (pg/l), so that 0,0044 µg/l is a natural number.

Not modelled: Art. 1 (purpose), Art. 3(2) to (4) (level of threshold values, coordination),
Art. 4(3) and (4) (siting, summaries), Art. 5(4) and (5) (summaries, plume assessments), the
statistical trend test of Annex IV Part A, Annex II Parts A and C beyond Boolean findings, Annex III
beyond the findings of Art. 4(2)(c), Art. 11 (evaluation), Art. 14 (addressees), Annex V (substances
under review). Pending proposals were not checked against their text; none is modelled.

Assumptions:
* Art. 4(2) is read as written: routes (a), (b) and (c) are alternatives. Route (a) is the
  competent authority's finding that monitoring demonstrates the conditions of Table 2.3.2 of
  Annex V to Directive 2000/60/EC; the model does not check it against the readings.
* "Exceeded" is strict: an annual mean equal to the standard is not an exceedance. The annual
  mean is compared without division (sum of samples against standard times number of samples);
  a point without samples has no exceedance.
* Art. 4(5) applies whenever a standard is exceeded and the findings of Art. 4(2)(c) hold.
* Entries 1 and 2 of Annex I apply from the transposition deadline of Art. 12 (16 January 2009).
* Art. 3(1b) and Annex IV Part B point 2: a river basin management plan period begins on the
  deadline of the plan of Art. 13(6) and (7) of Directive 2000/60/EC (22 December 2009 + 6k);
  "the following period after the date the threshold value was set" begins on the first such
  date strictly after that date.
* Art. 6a(6): "rounded to the nearest integer" rounds halves up.
* Annex IV Part A point 2(d): for total pesticides, values below the quantification limit count
  as zero (note 5 of Annex I counts only pesticides "detected and quantified").
* Annex IV Part B point 1(c): a later starting point is not capped at 100 % by the text.
* Qualitative findings (significant risk, hazardousness, technical impossibility, monitoring
  efficiency, evidence for a metabolite standard) are inputs.
-/

namespace EuLaw.Environment.Groundwater

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Units and dates (Arts. 12 and 13) -/

/-- Annex I, column (6): one µg/l in picograms per litre, the unit of this module. -/
def ugPerL : Nat := 1000000

/-- Art. 13: the Directive was published in OJ L 372 of 27 December 2006. -/
def publication : Date := ⟨2006, 12, 27⟩

/-- Art. 13: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 13: the Directive entered into force on 16 January 2007. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2007, 1, 16⟩ := by decide

/-- Art. 12: national measures in force "before 16 January 2009". -/
def transpositionDeadline : Date := ⟨2009, 1, 16⟩

/-- Art. 12 (C-276/10, operative part): measures brought into force on `d` are in time only if
    `d` is before 16 January 2009. -/
def transposedInTime (d : Date) : Bool := decide (d < transpositionDeadline)

/-- Art. 5 of Directive 2026/805: that amending act, published on 20 April 2026, entered into
    force on the twentieth day following publication. -/
def amendment2026InForce : Date := Institutions.OfficialJournal.entryIntoForce ⟨2026, 4, 20⟩ none

/-- Art. 8a(2): Directive 2026/805 entered into force on 10 May 2026, the start of the
    delegation. -/
theorem amendment2026InForce_eq : amendment2026InForce = ⟨2026, 5, 10⟩ := by decide

/-- Art. 4(1) of Directive 2026/805: transposition of the amendments by 21 December 2027. -/
def amendment2026Transposition : Date := ⟨2027, 12, 21⟩

/-! ## Annex I: groundwater quality standards -/

/-- Annex I: the entries of the table (entry 3 has two sub-entries). -/
inductive Entry where
  /-- Entry 1: nitrates. -/
  | nitrates
  /-- Entry 2: active substances in pesticides with relevant metabolites, degradation and
      reaction products. -/
  | pesticides
  /-- Entry 3.1: sum of PFAS (the 20 PFAS of Directive 2020/2184). -/
  | sumOfPfas
  /-- Entry 3.2: sum of 4 PFAS (PFHxS, PFOS, PFOA, PFNA). -/
  | sumOf4Pfas
  /-- Entry 4: carbamazepine. -/
  | carbamazepine
  /-- Entry 5: sulfamethoxazole. -/
  | sulfamethoxazole
  /-- Entry 6: primidone. -/
  | primidone
  /-- Entry 7: non-relevant metabolites of pesticides (nrMs). -/
  | nonRelevantMetabolites
  /-- Entry 8: trichloroethylene and tetrachloroethylene (sum of two). -/
  | triAndTetrachloroethylene
  deriving DecidableEq, Repr

/-- Annex I: all entries in table order. -/
def allEntries : List Entry :=
  [.nitrates, .pesticides, .sumOfPfas, .sumOf4Pfas, .carbamazepine, .sulfamethoxazole,
    .primidone, .nonRelevantMetabolites, .triAndTetrachloroethylene]

/-- Art. 3(1a): the entries numbered 3 to 8 of Annex I. -/
def Entry.numbered3to8 : Entry → Bool
  | .nitrates | .pesticides => false
  | _ => true

/-- Annex I as replaced by Directive 2026/805: the versions of the Annex over time. -/
inductive AnnexIVersion where
  /-- The original Annex I (nitrates and pesticides only). -/
  | original
  /-- Annex I as replaced by Directive 2026/805, from 10 May 2026. -/
  | amended2026
  deriving DecidableEq, Repr

/-- Annex I: the version in force on `d` (Directive 2026/805 in force on 10 May 2026). -/
def annexIVersion (d : Date) : AnnexIVersion :=
  if d < amendment2026InForce then .original else .amended2026

/-- Annex I: whether an entry is listed in a version. -/
def Entry.listedIn (e : Entry) : AnnexIVersion → Bool
  | .original => !e.numbered3to8
  | .amended2026 => true

/-- Annex I column (6), Art. 3(1a): the individual quality standard of an entry in pg/l (annual
    average, note 3), in a version where it is listed. `pfas20` is the parametric value for the
    sum of PFAS in Part B of Annex I to Directive 2020/2184, to which entry 3.1 refers
    dynamically (note 6). For entry 2 it is the individual value (0,1 µg/l); for entry 7 the
    default individual value (1 µg/l); for entry 8 the value of the sum (10 µg/l). -/
def Entry.standard (pfas20 : Nat) : Entry → Nat
  | .nitrates => 50000000000
  | .pesticides => 100000
  | .sumOfPfas => pfas20
  | .sumOf4Pfas => 4400
  | .carbamazepine => 2500000
  | .sulfamethoxazole => 100000
  | .primidone => 2500000
  | .nonRelevantMetabolites => 1000000
  | .triAndTetrachloroethylene => 10000000

/-- Annex I: the standard of an entry in a given version, if the entry is listed there. -/
def standardIn (v : AnnexIVersion) (pfas20 : Nat) (e : Entry) : Option Nat :=
  if e.listedIn v then some (e.standard pfas20) else none

/-- Annex I in the original text and as replaced: nitrates (50 mg/l) and pesticides (0,1 µg/l)
    have the same value in both versions. -/
theorem legacy_values_unchanged (p : Nat) :
    standardIn .original p .nitrates = standardIn .amended2026 p .nitrates ∧
      standardIn .original p .pesticides = standardIn .amended2026 p .pesticides := by
  simp [standardIn, Entry.listedIn, Entry.numbered3to8]

/-- Annex I entry 1 and Annex I A.2 of Directive 91/676/EEC: the groundwater nitrate standard
    is the Nitrates Directive limit of 50 mg/l (there in µg/l). -/
theorem nitrates_eq_nitratesDirective (p : Nat) :
    Entry.standard p .nitrates = Nitrates.groundwaterLimit * 1000 * 1000 := by
  simp [Entry.standard, Nitrates.groundwaterLimit]

/-- Art. 12 and Art. 3(1a): the date from which an entry's standard takes effect: 16 January 2009
    for entries 1 and 2, 22 December 2027 for entries 3 to 8. -/
def Entry.takesEffect (e : Entry) : Date :=
  if e.numbered3to8 then ⟨2027, 12, 22⟩ else transpositionDeadline

/-- Art. 3(1a) and Annex I: the standard of an entry applies on `d` when the entry is listed in
    the version in force and has taken effect. -/
def applicableOn (d : Date) (e : Entry) : Bool :=
  e.listedIn (annexIVersion d) && decide (e.takesEffect ≤ d)

/-- Art. 3(1a): the new entries are listed from 10 May 2026 but do not apply before
    22 December 2027. -/
theorem new_entries_not_before_2027 (d : Date) (e : Entry) (he : e.numbered3to8 = true)
    (hd : d < (⟨2027, 12, 22⟩ : Date)) : applicableOn d e = false := by
  have h : ¬ ((⟨2027, 12, 22⟩ : Date) ≤ d) := by
    intro h'
    have h1 : d.toDays < (⟨2027, 12, 22⟩ : Date).toDays := hd
    have h2 : (⟨2027, 12, 22⟩ : Date).toDays ≤ d.toDays := h'
    omega
  simp [applicableOn, Entry.takesEffect, he, h]

/-! ### Pesticides (entry 2) and non-relevant metabolites (entry 7) -/

/-- Annex I entry 2: 0,1 µg/l for each active substance. -/
def pesticideIndividual : Nat := 100000

/-- Annex I entry 2 and note 5: 0,5 µg/l for the total of all pesticides detected and
    quantified. -/
def pesticideTotal : Nat := 500000

/-- Annex I entry 2 and note 5: the annual means of the individual pesticides found at a point
    meet both the individual and the total standard. -/
def pesticidesCompliant (cs : List Nat) : Bool :=
  cs.all (fun c => decide (c ≤ pesticideIndividual)) && decide (cs.sum ≤ pesticideTotal)

/-- Helper for Annex I entry 2: a list of values each at most `k` sums to at most its length
    times `k`. -/
theorem sum_le_length_mul (k : Nat) :
    ∀ cs : List Nat, (∀ c ∈ cs, c ≤ k) → cs.sum ≤ cs.length * k
  | [], _ => by simp
  | c :: cs, h => by
    have h1 := h c (by simp)
    have h2 := sum_le_length_mul k cs (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons, List.length_cons]
    rw [Nat.add_mul, Nat.one_mul, Nat.add_comm (cs.length * k)]
    exact Nat.add_le_add h1 h2

/-- Annex I entry 2: with at most five pesticides each within 0,1 µg/l, the 0,5 µg/l total
    cannot be exceeded. -/
theorem total_of_five (cs : List Nat) (hl : cs.length ≤ 5)
    (h : ∀ c ∈ cs, c ≤ pesticideIndividual) : cs.sum ≤ pesticideTotal := by
  have h1 := sum_le_length_mul _ cs h
  have h2 : cs.length * pesticideIndividual ≤ 5 * pesticideIndividual :=
    Nat.mul_le_mul_right _ hl
  unfold pesticideTotal
  unfold pesticideIndividual at h1 h2
  omega

/-- Annex I entry 2, counterexample: six pesticides each exactly at 0,1 µg/l meet every
    individual standard but exceed the total. -/
theorem six_at_individual_fail_total :
    pesticidesCompliant (List.replicate 6 100000) = false := by decide

/-- Annex I entry 7 and note 8: the default individual standard for a non-relevant metabolite,
    1 µg/l. -/
def nrmDefault : Nat := 1000000

/-- Annex I note 8: the highest individual standard a Member State may apply on evidence,
    5 µg/l. -/
def nrmMax : Nat := 5000000

/-- Annex I entry 7 and notes 8 to 11: a non-relevant metabolite at a point. -/
structure NrM where
  /-- Note 8: the individual standard applied, in pg/l. -/
  standard : Nat
  /-- Note 8: reliable evidence (including toxicity tests) justifies a standard other than the
      default. -/
  evidence : Bool
  /-- Note 3: the annual mean concentration, in pg/l. -/
  concentration : Nat
  deriving DecidableEq, Repr

/-- Annex I note 8: the standard is the default, or one justified by evidence up to 5 µg/l. -/
def NrM.validStandard (m : NrM) : Bool :=
  m.standard == nrmDefault || (m.evidence && decide (m.standard ≤ nrmMax))

/-- Annex I notes 9 and 10: the metabolite is in the category of standards above 1 µg/l. -/
def NrM.upperCategory (m : NrM) : Bool := decide (m.standard > nrmDefault)

/-- Annex I notes 9 to 11: the totals per category, 5 µg/l for standards up to 1 µg/l and
    12,5 µg/l for standards above 1 and up to 5 µg/l. -/
def nrmsTotalsCompliant (ms : List NrM) : Bool :=
  decide (((ms.filter (fun m => !m.upperCategory)).map NrM.concentration).sum ≤ 5000000) &&
    decide (((ms.filter NrM.upperCategory).map NrM.concentration).sum ≤ 12500000)

/-- Annex I entry 7: every metabolite has a valid standard and meets it, and both totals are
    met. -/
def nrmsCompliant (ms : List NrM) : Bool :=
  ms.all (fun m => m.validStandard && decide (m.concentration ≤ m.standard)) &&
    nrmsTotalsCompliant ms

/-- Annex I note 8: without evidence, only the default 1 µg/l is a valid standard. -/
theorem nrm_default_without_evidence (m : NrM) (h : m.evidence = false) :
    m.validStandard = true ↔ m.standard = nrmDefault := by
  simp [NrM.validStandard, h]

/-- Annex I note 8: a valid standard never exceeds 5 µg/l. -/
theorem nrm_standard_le_max (m : NrM) (h : m.validStandard = true) : m.standard ≤ nrmMax := by
  simp only [NrM.validStandard, Bool.or_eq_true, beq_iff_eq, Bool.and_eq_true,
    decide_eq_true_eq] at h
  rcases h with h | h
  · rw [h]; decide
  · exact h.2

/-! ### Annex I chapeau and note 12: stricter threshold values -/

/-- Annex I, chapeau, and note 12: a more stringent threshold value is required where the
    standard could cause failure of the objectives for associated surface waters, significant
    deterioration of their quality or significant damage to directly dependent terrestrial
    ecosystems, or, a reliable methodology being available, where groundwater ecosystems are
    present and the standard set for human health does not already protect them. -/
def stricterThresholdRequired (surfaceWaterRisk dependentEcosystemDamage methodologyAvailable
    groundwaterEcosystems healthStandardSufficient : Bool) : Bool :=
  surfaceWaterRisk || dependentEcosystemDamage ||
    (methodologyAvailable && groundwaterEcosystems && !healthStandardSufficient)

/-! ## Art. 3 and Annex II: threshold values -/

/-- Art. 3(1): the three sources of the criteria for chemical status. -/
inductive Criterion where
  /-- Art. 3(1)(a): a groundwater quality standard of Annex I. -/
  | qualityStandard
  /-- Art. 3(1)(b): a threshold value set by the Member State under Annex II Part A. -/
  | nationalThreshold
  /-- Art. 3(1)(c): a Union threshold value of Annex II Part D. -/
  | unionThreshold
  deriving DecidableEq, Repr

/-- Annex II Part B: the minimum list of pollutants and indicators for which Member States
    consider threshold values. -/
inductive PartBEntry where
  | arsenic | cadmium | lead | mercury | ammonium | chloride | sulphate | nitrites
  /-- Phosphorus (total) or phosphates (note 12 of Part B). -/
  | phosphorus
  | trichloroethylene | tetrachloroethylene
  /-- Point 3: conductivity, for saline or other intrusions. -/
  | conductivity
  deriving DecidableEq, Repr

/-- Annex II Part B: the minimum list in text order. -/
def partBList : List PartBEntry :=
  [.arsenic, .cadmium, .lead, .mercury, .ammonium, .chloride, .sulphate, .nitrites, .phosphorus,
    .trichloroethylene, .tetrachloroethylene, .conductivity]

/-- Annex II Part B: twelve pollutants and indicators. -/
theorem partBList_length : partBList.length = 12 := rfl

/-- Annex II Part D and its note 4: the Union threshold value for an individual pharmaceutical
    active substance, 2,5 µg/l, applies unless a standard or threshold value was specifically
    set for the substance at Union or national level for surface or groundwater. -/
def partDPharmaceutical (specificStandardSet : Bool) : Option Nat :=
  if specificStandardSet then none else some 2500000

/-- Art. 3(6), second subparagraph: a national threshold value may be removed from the list only
    when the body is no longer at risk from the pollutant. -/
def thresholdMayBeRemoved (stillAtRisk : Bool) : Bool := !stillAtRisk

/-- Art. 3(5), second subparagraph: lists of national pollutants and threshold values to the
    Commission by 22 December 2027. -/
def nationalListsDeadline : Date := ⟨2027, 12, 22⟩

/-- Art. 3(7): the Commission report on the threshold values, by 22 December 2009. -/
def commissionReportDeadline : Date := ⟨2009, 12, 22⟩

/-! ### Art. 3(1a): the new Annex I substances -/

/-- Art. 3(1a): the standards for substances 3 to 8 take effect, and the supplementary
    monitoring programme is due, on 22 December 2027. -/
def newSubstancesEffect : Date := ⟨2027, 12, 22⟩

/-- Art. 3(1a): the preliminary programme of measures for those substances, by
    22 December 2030. -/
def preliminaryProgrammeDeadline : Date := ⟨2030, 12, 22⟩

/-- Art. 3(1a): the final programme of measures is part of the 2033 river basin management plan
    (Art. 13(7) of Directive 2000/60/EC). -/
def finalProgrammePlan : Date := WaterFramework.planDeadline .general 4

/-- Art. 3(1a): good status for the new substances by 22 December 2039. -/
def newSubstancesGoodStatusBy : Date := ⟨2039, 12, 22⟩

/-- Art. 3(1a): the 2033 plan is the fourth update after the first plan of 2009. -/
theorem finalProgrammePlan_eq : finalProgrammePlan = ⟨2033, 12, 22⟩ := by decide

/-- Art. 3(1a): 22 December 2039 coincides with the 2039 plan update of Directive 2000/60/EC. -/
theorem goodStatusBy_eq_plan : newSubstancesGoodStatusBy = WaterFramework.planDeadline .general 5 := by
  decide

/-- Art. 3(1a) and (1b), second subparagraphs: an extension under Art. 4(4) of Directive
    2000/60/EC is limited to one further plan update, unless natural conditions prevent
    achievement within that period. -/
def extensionAllowed (furtherUpdates : Nat) (naturalConditions : Bool) : Bool :=
  decide (furtherUpdates ≤ 1) || naturalConditions

/-- Art. 3(1a): the extended deadline for the new substances after `n` further plan updates. -/
def newSubstancesExtendedDeadline (n : Nat) : Date := WaterFramework.planDeadline .general (5 + n)

/-- Art. 3(1a): without the natural-conditions exception, the latest deadline is
    22 December 2045. -/
theorem newSubstances_latest (n : Nat) (h : extensionAllowed n false = true) :
    newSubstancesExtendedDeadline n ≤ (⟨2045, 12, 22⟩ : Date) := by
  simp [extensionAllowed] at h
  rcases n with _ | _ | n
  · decide
  · decide
  · omega

/-! ### Art. 3(1b) and Annex IV Part B point 2: plan periods -/

/-- Art. 3(1b), Annex IV Part B point 2: index `k` of the first plan deadline of Directive
    2000/60/EC (22 December 2009 + 6k) strictly after `d`, taken as the beginning of the following
    plan period. -/
def nextPlanIndex (d : Date) : Nat :=
  if d.key < (WaterFramework.planDeadline .general ((d.year - 2009) / 6)).key then
    (d.year - 2009) / 6
  else (d.year - 2009) / 6 + 1

/-- Art. 3(1b): a threshold value set on `d` takes effect from the beginning of the following
    plan period. -/
def thresholdTakesEffect (d : Date) : Date := WaterFramework.planDeadline .general (nextPlanIndex d)

/-- Art. 3(1b): a threshold value always takes effect after the date it was set. -/
theorem thresholdTakesEffect_after (d : Date) (hm : d.month ≤ 12) (hd : d.day ≤ 31) :
    d.key < (thresholdTakesEffect d).key := by
  unfold thresholdTakesEffect nextPlanIndex
  split
  · assumption
  · simp only [WaterFramework.planDeadline, WaterFramework.yearsAfterEntry,
      WaterFramework.entryIntoForce, Date.key] at *
    omega

/-- Art. 3(1b): end of the plan period in which a threshold value set on `d` takes effect; good
    status for the substance is aimed at by then. -/
def thresholdGoodStatusBy (d : Date) : Date :=
  WaterFramework.planDeadline .general (nextPlanIndex d + 1)

/-- Annex IV Part B point 2: two dates fall in the same six-year plan cycle. -/
def samePlanCycle (a b : Date) : Bool := nextPlanIndex a == nextPlanIndex b

/-- Annex IV Part B point 2: a starting point set on `setOn` may be changed on `changeOn` only in
    a later plan cycle. -/
def startingPointMayChange (setOn changeOn : Date) : Bool := !samePlanCycle setOn changeOn

/-! ## Art. 4: assessment of groundwater chemical status -/

/-- Annex I note 3 and Annex III point 2(c): the samples of one year for one pollutant at one
    monitoring point, with the standard or threshold value that applies (pg/l). -/
structure Reading where
  samples : List Nat
  standard : Nat
  deriving DecidableEq, Repr

/-- Art. 4(2)(b) and (c), Annex III point 2(c): the annual arithmetic mean exceeds the standard
    (compared without division). -/
def Reading.exceeds (r : Reading) : Bool :=
  decide (r.samples.sum > r.standard * r.samples.length)

/-- Art. 4(2)(b): if every sample is within the standard, the annual mean is not exceeded. -/
theorem Reading.not_exceeds_of_all_le (r : Reading) (h : ∀ s ∈ r.samples, s ≤ r.standard) :
    r.exceeds = false := by
  have h1 := sum_le_length_mul r.standard r.samples h
  rw [Nat.mul_comm] at h1
  simp only [Reading.exceeds, decide_eq_false_iff_not, Nat.not_lt]
  exact h1

/-- Art. 4(2)(c)(i) to (iv): the findings of the appropriate investigation under Annex III. -/
structure Investigation where
  /-- (c)(i), Annex III point 3: the exceeding concentrations present no significant
      environmental risk, considering the extent of the body affected. -/
  noSignificantRisk : Bool
  /-- (c)(ii), Annex III point 4: the other conditions of Table 2.3.2 of Annex V to Directive
      2000/60/EC are met. -/
  otherConditionsMet : Bool
  /-- (c)(iii), Annex III point 4: the requirements of Art. 7(3) of Directive 2000/60/EC are
      met. -/
  drinkingWaterRequirementsMet : Bool
  /-- (c)(iv): the ability to support human uses is not significantly impaired. -/
  humanUsesNotImpaired : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2)(c): the investigation confirms (i) to (iv); (iii) only binds for bodies identified
    under Art. 7(1) of Directive 2000/60/EC. -/
def Investigation.confirms (i : Investigation) (drinkingWaterBody : Bool) : Bool :=
  i.noSignificantRisk && i.otherConditionsMet &&
    (!drinkingWaterBody || i.drinkingWaterRequirementsMet) && i.humanUsesNotImpaired

/-- Art. 4(1) and (2): the facts of the assessment of a body or group of bodies. -/
structure Assessment where
  /-- Art. 4(2)(a): monitoring demonstrates the conditions of Table 2.3.2 of Annex V to
      Directive 2000/60/EC. -/
  tableConditionsDemonstrated : Bool
  /-- Art. 4(2)(b): the readings at every monitoring point for every applicable standard and
      threshold value of Art. 3(1)(a) to (c). -/
  readings : List Reading
  /-- Art. 4(2)(c)(iii): the body is identified under Art. 7(1) of Directive 2000/60/EC. -/
  drinkingWaterBody : Bool
  /-- Art. 4(2)(c): the Annex III investigation, if carried out. -/
  investigation : Option Investigation
  deriving DecidableEq, Repr

/-- Art. 4(2)(b) and (c): a standard or threshold value is exceeded at one or more points. -/
def Assessment.anyExceedance (a : Assessment) : Bool := a.readings.any Reading.exceeds

/-- Art. 4(2)(c): exceedance at one or more points, and the investigation confirms (i) to (iv). -/
def Assessment.routeC (a : Assessment) : Bool :=
  a.anyExceedance &&
    match a.investigation with
    | some i => i.confirms a.drinkingWaterBody
    | none => false

/-- Art. 4(2): good chemical status by route (a), (b) or (c). -/
def Assessment.good (a : Assessment) : Bool :=
  a.tableConditionsDemonstrated || !a.anyExceedance || a.routeC

/-- Art. 4(2) and Art. 2(25) and (26) of Directive 2000/60/EC: the chemical status class. -/
def Assessment.chemical (a : Assessment) : WaterFramework.GroundwaterClass :=
  if a.good then .good else .poor

/-- Art. 4(5): measures for the part of the body represented by the exceeding points are needed
    where the body is good under Art. 4(2)(c). -/
def Assessment.measuresArt4_5 (a : Assessment) : Bool := a.routeC

/-- Art. 4(2)(b): no exceedance at any point gives good chemical status. -/
theorem good_of_no_exceedance (a : Assessment) (h : a.anyExceedance = false) : a.good = true := by
  simp [Assessment.good, h]

/-- Art. 4(2): with an exceedance, no route (a) finding and no investigation, the status is
    poor. -/
theorem poor_without_investigation (a : Assessment) (ha : a.tableConditionsDemonstrated = false)
    (he : a.anyExceedance = true) (hi : a.investigation = none) : a.chemical = .poor := by
  simp [Assessment.chemical, Assessment.good, Assessment.routeC, ha, he, hi]

/-- Art. 4(2)(c)(iv): if the investigation finds human uses significantly impaired, an exceedance
    makes the status poor (absent route (a)). -/
theorem poor_if_uses_impaired (a : Assessment) (i : Investigation)
    (ha : a.tableConditionsDemonstrated = false) (he : a.anyExceedance = true)
    (hi : a.investigation = some i) (hu : i.humanUsesNotImpaired = false) : a.good = false := by
  simp [Assessment.good, Assessment.routeC, Investigation.confirms, ha, he, hi, hu]

/-- Art. 4(2)(c)(iii): for a body not identified under Art. 7(1) of Directive 2000/60/EC, the
    drinking water finding is irrelevant. -/
theorem drinking_water_irrelevant (i : Investigation) :
    i.confirms false = (i.noSignificantRisk && i.otherConditionsMet && i.humanUsesNotImpaired) := by
  cases i with
  | mk a b c d => cases a <;> cases b <;> cases d <;> rfl

/-- Art. 4(5): measures are needed only where a standard is exceeded at some point. -/
theorem measures_need_exceedance (a : Assessment) (h : a.measuresArt4_5 = true) :
    a.anyExceedance = true := by
  simp only [Assessment.measuresArt4_5, Assessment.routeC, Bool.and_eq_true] at h
  exact h.1

/-! ### C-535/18: deterioration at a monitoring point -/

/-- C-535/18, operative point 3: at a monitoring point taken individually, a project causes a
    deterioration of chemical status if the annual mean comes to exceed a standard or threshold
    value of Art. 3(1), or rises further when it already exceeded it. -/
def deteriorationAtPoint (standard before after : Nat) : Bool :=
  decide (after > standard) && (decide (before ≤ standard) || decide (after > before))

/-- C-535/18, operative point 3: a further increase above the standard is a deterioration. -/
theorem increase_above_standard (s b a : Nat) (hb : s < b) (ha : b < a) :
    deteriorationAtPoint s b a = true := by
  simp only [deteriorationAtPoint, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq]
  omega

/-! ## Art. 5 and Annex IV: trends and trend reversal -/

/-- Annex IV Part B point 1: the default starting point, 75 % of the standard, in basis
    points. -/
def defaultStartBp : Nat := 7500

/-- Annex IV Part B point 1: the concentration `c` has reached `bp` basis points of the
    standard `s`. -/
def reachedStart (s c bp : Nat) : Bool := decide (c * 10000 ≥ s * bp)

/-- Annex IV Part B point 1: the default starting point is reached when 4c ≥ 3s. -/
theorem reachedStart_default (s c : Nat) :
    reachedStart s c defaultStartBp = true ↔ 3 * s ≤ 4 * c := by
  simp [reachedStart, defaultStartBp]
  omega

/-- Annex IV Part B point 1: once reached, the starting point stays reached as the
    concentration rises. -/
theorem reachedStart_mono (s bp : Nat) {c c' : Nat} (h : c ≤ c')
    (hr : reachedStart s c bp = true) : reachedStart s c' bp = true := by
  simp only [reachedStart, decide_eq_true_eq] at *
  exact Nat.le_trans hr (Nat.mul_le_mul_right _ h)

/-- Annex IV Part B point 1: a concentration exceeding the standard has passed the default
    starting point. -/
theorem exceedance_reaches_default (s c : Nat) (h : s < c) :
    reachedStart s c defaultStartBp = true := by
  rw [reachedStart_default]; omega

/-- Annex IV Part B point 1: how the starting point was set, with its value in basis points of
    the standard. -/
inductive StartingPoint where
  /-- Point 1, introductory wording: 75 %. -/
  | default
  /-- Point 1(a): an earlier starting point. -/
  | earlier (bp : Nat)
  /-- Point 1(b): a different point because of the detection limit. -/
  | detectionLimit (bp : Nat)
  /-- Point 1(c): a later starting point. -/
  | later (bp : Nat)
  deriving DecidableEq, Repr

/-- Annex IV Part B point 1: the starting point in basis points of the standard. -/
def StartingPoint.bp : StartingPoint → Nat
  | .default => defaultStartBp
  | .earlier b => b
  | .detectionLimit b => b
  | .later b => b

/-- Annex IV Part B point 1: the findings justifying a departure from 75 %. -/
structure StartingPointCase where
  point : StartingPoint
  /-- Point 1(a): an earlier start is required to prevent or mitigate detrimental changes most
      cost-effectively. -/
  earlierRequired : Bool
  /-- Point 1(b): the detection limit does not allow a trend to be established at 75 %. -/
  detectionLimitBars : Bool
  /-- Point 1(c): rate of increase and reversibility allow a later start that still prevents or
      mitigates detrimental changes. -/
  laterStillEffective : Bool
  /-- Point 1(c), last sentence: no delay in achieving the deadline for the environmental
      objectives. -/
  noDelay : Bool
  deriving DecidableEq, Repr

/-- Annex IV Part B point 1: the starting point is lawfully set. -/
def StartingPointCase.valid (c : StartingPointCase) : Bool :=
  match c.point with
  | .default => true
  | .earlier b => decide (b < defaultStartBp) && c.earlierRequired
  | .detectionLimit b => decide (b ≠ defaultStartBp) && c.detectionLimitBars
  | .later b => decide (b > defaultStartBp) && c.laterStillEffective && c.noDelay

/-- Annex IV Part B point 1(c): a later starting point that delays the objectives is not
    valid. -/
theorem later_needs_noDelay (c : StartingPointCase) (b : Nat) (hp : c.point = .later b)
    (h : c.noDelay = false) : c.valid = false := by
  simp [StartingPointCase.valid, hp, h]

/-- Annex IV Part B point 1, last subparagraph: for activities within the scope of Directive
    91/676/EEC the starting point is set under that Directive and Directive 2000/60/EC, not by
    the 75 % rule. -/
def governedByNitratesDirective (activityUnder91_676 : Bool) : Bool := activityUnder91_676

/-- Art. 5(1) and (2): the facts of a trend in a body or group of bodies. -/
structure TrendCase where
  /-- Art. 5(1): the body is identified as being at risk. -/
  atRisk : Bool
  /-- Art. 2(3) and Annex IV Part A: a significant and sustained upward trend is identified. -/
  significantUpwardTrend : Bool
  /-- Art. 5(2): the trend presents a significant risk of harm to ecosystems, human health or
      legitimate uses. -/
  significantRiskOfHarm : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1): trend identification is required for bodies at risk. -/
def TrendCase.mustIdentify (t : TrendCase) : Bool := t.atRisk

/-- Art. 5(2) and (3), Annex IV Part B point 1: trend reversal measures are due once the
    concentration `c` reaches the starting point `bp` of the standard `s`. -/
def TrendCase.mustReverse (t : TrendCase) (s c bp : Nat) : Bool :=
  t.atRisk && t.significantUpwardTrend && t.significantRiskOfHarm && reachedStart s c bp

/-- Annex IV Part A point 2(d): one measurement of a time series, in pg/l. -/
structure Measurement where
  value : Nat
  /-- The result is below the quantification limit. -/
  belowLoq : Bool
  /-- The quantification limit of the analysis. -/
  loq : Nat
  deriving DecidableEq, Repr

/-- Annex IV Part A point 2(d): the highest quantification limit in the time series. -/
def highestLoq (ms : List Measurement) : Nat := ms.foldr (fun m acc => max m.loq acc) 0

/-- Annex IV Part A point 2(d): the value used for trend analysis; below the quantification
    limit, half the highest limit in the series, except for total pesticides (zero, see the
    assumptions). -/
def trendValue (totalPesticides : Bool) (ms : List Measurement) (m : Measurement) : Nat :=
  if m.belowLoq then (if totalPesticides then 0 else highestLoq ms / 2) else m.value

/-- Annex IV Part A point 2(d): the series used for trend analysis. -/
def trendSeries (totalPesticides : Bool) (ms : List Measurement) : List Nat :=
  ms.map (trendValue totalPesticides ms)

/-! ## Art. 6: prevention and limitation of inputs -/

/-- Art. 6(1): the class of a pollutant. -/
inductive PollutantClass where
  /-- Art. 6(1)(a): a hazardous substance (Annex VIII points 1 to 6, and 7 to 9 where
      hazardous, of Directive 2000/60/EC). -/
  | hazardous
  /-- Art. 6(1)(b): a non-hazardous pollutant of Annex VIII, or another one the Member State
      considers a risk. -/
  | nonHazardousAtRisk
  /-- Any other substance. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(1): the measure the programme of measures must include. -/
inductive InputMeasure where
  /-- Art. 6(1)(a): prevent inputs. -/
  | prevent
  /-- Art. 6(1)(b): limit inputs so that they cause no deterioration or significant and
      sustained upward trend. -/
  | limit
  /-- No measure under Art. 6(1). -/
  | none
  deriving DecidableEq, Repr

/-- Art. 6(1)(a) and (b): the measure required for each class. -/
def requiredMeasure : PollutantClass → InputMeasure
  | .hazardous => .prevent
  | .nonHazardousAtRisk => .limit
  | .other => .none

/-- Art. 6(3)(e): the technical reason why an input cannot be prevented or limited. -/
inductive TechnicalReason where
  /-- (e)(i): measures would increase risks to human health or the environment. -/
  | riskIncrease
  /-- (e)(ii): disproportionately costly measures in contaminated ground or subsoil. -/
  | disproportionateCost
  /-- Any other reason. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(3)(a) to (f): the exemption grounds. -/
inductive ExemptionGround where
  /-- (a): direct discharge authorised under Art. 11(3)(j) of Directive 2000/60/EC. -/
  | authorisedDirectDischarge
  /-- (b): quantity and concentration so small as to obviate any danger of deterioration. -/
  | deMinimis
  /-- (c): accidents or exceptional natural circumstances not reasonably foreseeable. -/
  | accidentOrNatural
  /-- (d): artificial recharge authorised under Art. 11(3)(f) of Directive 2000/60/EC. -/
  | authorisedRecharge
  /-- (e): technically incapable of being prevented or limited. -/
  | technicallyIncapable (r : TechnicalReason)
  /-- (f): interventions in surface waters (floods, droughts, waterway management). -/
  | surfaceWaterIntervention
  deriving DecidableEq, Repr

/-- Art. 6(3): the facts of an exemption claimed for an input. -/
structure ExemptionCase where
  ground : ExemptionGround
  /-- Art. 6(3), last subparagraph: efficient monitoring of the bodies (Annex V point 2.4.2 of
      Directive 2000/60/EC) or other appropriate monitoring is being carried out. -/
  efficientMonitoring : Bool
  /-- Art. 6(3)(f): conducted under general binding rules (and permits under them). -/
  generalBindingRules : Bool
  /-- Art. 6(3)(f): the inputs do not compromise the objectives of Art. 4(1)(b) of Directive
      2000/60/EC. -/
  objectivesNotCompromised : Bool
  /-- Art. 6(3), chapeau: more stringent requirements of other Union legislation apply. -/
  stricterUnionLaw : Bool
  deriving DecidableEq, Repr

/-- Art. 6(3): the ground itself is made out. -/
def ExemptionGround.made (c : ExemptionCase) : ExemptionGround → Bool
  | .technicallyIncapable .other => false
  | .surfaceWaterIntervention => c.generalBindingRules && c.objectivesNotCompromised
  | _ => true

/-- Art. 6(3): the Member State may exempt the input. -/
def ExemptionCase.available (c : ExemptionCase) : Bool :=
  !c.stricterUnionLaw && c.efficientMonitoring && c.ground.made c

/-- Art. 6(4): an exemption used must be entered in the inventory kept for the Commission. -/
def ExemptionCase.inventoryRequired (c : ExemptionCase) : Bool := c.available

/-- Art. 6(3), last subparagraph: no exemption without efficient monitoring. -/
theorem exemption_needs_monitoring (c : ExemptionCase) (h : c.efficientMonitoring = false) :
    c.available = false := by
  simp [ExemptionCase.available, h]

/-- Art. 6(1) to (3): an input of a pollutant that occurs. -/
structure InputCase where
  pollutant : PollutantClass
  /-- Art. 6(1)(b): the input causes deterioration or a significant and sustained upward trend. -/
  causesDeteriorationOrTrend : Bool
  /-- Art. 6(3): the exemption relied on, if any. -/
  exemption : Option ExemptionCase
  deriving DecidableEq, Repr

/-- Art. 6(1) and (3): the input is consistent with the measures required. -/
def InputCase.consistent (i : InputCase) : Bool :=
  (match i.exemption with
    | some e => e.available
    | none => false) ||
  match requiredMeasure i.pollutant with
  | .prevent => false
  | .limit => !i.causesDeteriorationOrTrend
  | .none => true

/-- Art. 6(1)(a): an input of a hazardous substance without a valid exemption is not
    consistent. -/
theorem hazardous_input_needs_exemption (i : InputCase) (hp : i.pollutant = .hazardous)
    (he : i.exemption = none) : i.consistent = false := by
  simp [InputCase.consistent, hp, he, requiredMeasure]

/-- Art. 6(2): inputs from diffuse sources are taken into account whenever technically
    possible. -/
def diffuseSourcesConsidered (technicallyPossible : Bool) : Bool := technicallyPossible

/-! ## Art. 6a: watch list -/

/-- Art. 6a(1): at most five substances, groups or indicators at any one time. -/
def watchListMax : Nat := 5

/-- Art. 6a(1) and (5): a watch list respects the maximum size. -/
def watchListValid {α : Type} (l : List α) : Bool := decide (l.length ≤ watchListMax)

/-- Art. 6a(6), second subparagraph: at least two stations plus the total area of groundwater
    bodies in km2 divided by 45 000, rounded to the nearest integer. -/
def minStations (areaKm2 : Nat) : Nat := 2 + (areaKm2 + 22500) / 45000

/-- Art. 6a(6): at least two stations. -/
theorem minStations_ge_two (a : Nat) : 2 ≤ minStations a := by
  unfold minStations; omega

/-- Art. 6a(6): a larger groundwater area never needs fewer stations. -/
theorem minStations_mono {a b : Nat} (h : a ≤ b) : minStations a ≤ minStations b := by
  unfold minStations
  have := Nat.div_le_div_right (c := 45000) (Nat.add_le_add_right h 22500)
  omega

/-- Art. 6a(6): monitoring over a 24-month period. -/
def monitoringPeriodMonths : Nat := 24

/-- Art. 6a(6): monitoring at least once a year. -/
def frequencyOk (samplesPerYear : Nat) : Bool := decide (1 ≤ samplesPerYear)

/-- Art. 6a(6): the monitoring period commences within six months of the establishment of the
    watch list (Regulation 1182/71, Art. 3). -/
def monitoringStartDeadline (hol : List Date) (established : Date) : Date :=
  periodEndDate hol established (.months 6)

/-- Art. 6a(1), third subparagraph: the Commission identifies sampling and analysis methods for
    microplastics and antimicrobial resistance indicators by 1 December 2027. -/
def methodsDeadline : Date := ⟨2027, 12, 1⟩

/-- Art. 6a(4): the ECHA summary report by 1 February 2028 and every three years thereafter
    (`k` = 0 is the first). -/
def echaWatchListReport (k : Nat) : Date := ⟨2028 + 3 * k, 2, 1⟩

/-- Art. 6a(5): the first watch list by 1 June 2028, updated every three years. -/
def watchListDeadline (k : Nat) : Date := ⟨2028 + 3 * k, 6, 1⟩

/-- Art. 6a(5), second and fourth subparagraphs: an entry may stay for another three-year
    period where more data are needed; microplastics and antimicrobial resistance indicators
    (`special`) not for a second consecutive period unless a harmonised risk assessment method
    shows the first period's data insufficient. -/
def mayKeepOnWatchList (special : Bool) (periodsListed : Nat) (moreDataNeeded
    methodShowsInsufficient : Bool) : Bool :=
  moreDataNeeded && (!special || decide (periodsListed = 0) || methodShowsInsufficient)

/-! ## Arts. 4(2a), 7, 8, 8a and 9: transitional rules, reviews and procedures -/

/-- Art. 4(2a): the implementing act listing pesticide metabolites by 11 May 2028. -/
def metaboliteListDeadline : Date := ⟨2028, 5, 11⟩

/-- Art. 4(2a): the list is updated at least every six years. -/
def metaboliteUpdateInTime (previous next : Date) : Bool := decide (next ≤ previous.addMonths 72)

/-- Art. 7: new authorisations under Arts. 4 and 5 of Directive 80/68/EEC take Arts. 3, 4 and 5
    into account between 16 January 2009 and 22 December 2013. -/
def transitionalAuthorisation (d : Date) : Bool :=
  decide ((⟨2009, 1, 16⟩ : Date) ≤ d) && decide (d ≤ (⟨2013, 12, 22⟩ : Date))

/-- Art. 8(1) to (3): the reviews of Annex I and of Annex II Parts B and D by 11 May 2032 and
    every six years thereafter (`k` = 0 is the first). -/
def reviewDeadline (k : Nat) : Date := ⟨2032 + 6 * k, 5, 11⟩

/-- Art. 8(7): the ECHA summary report, first by 11 May 2030 and every six years. -/
def echaReviewReport (k : Nat) : Date := ⟨2030 + 6 * k, 5, 11⟩

/-- Art. 8(7) and (1): each ECHA report precedes the corresponding review by two years. -/
theorem echa_before_review (k : Nat) : (echaReviewReport k).key < (reviewDeadline k).key := by
  simp only [echaReviewReport, reviewDeadline, Date.key]; omega

/-- Art. 8a(2): the delegation runs six years from 10 May 2026. -/
def delegationStart : Date := ⟨2026, 5, 10⟩

/-- Art. 8a(2): end of the `k`-th delegation period (tacitly extended for identical periods;
    `k` = 0 is the first). -/
def delegationEnd (k : Nat) : Date := delegationStart.addMonths (72 * (k + 1))

/-- Art. 8a(2): the first period ends on 10 May 2032. -/
theorem delegationEnd_zero : delegationEnd 0 = ⟨2032, 5, 10⟩ := by decide

/-- Art. 8a(2): the Commission report is in time if drawn up at least nine months before the end
    of the period. -/
def delegationReportInTime (k : Nat) (report : Date) : Bool :=
  decide (report.addMonths 9 ≤ delegationEnd k)

/-- Art. 8a(2): the period is extended unless Parliament or the Council opposes at least three
    months before its end. -/
def delegationExtended (k : Nat) (opposition : Option Date) : Bool :=
  match opposition with
  | none => true
  | some o => !decide (o.addMonths 3 ≤ delegationEnd k)

/-- Art. 8a(3): a revocation takes effect on the day following publication of the decision or a
    later date specified in it. -/
def revocationEffective (published : Date) (specified : Option Date) : Date :=
  match specified with
  | some s => if published.addDays 1 ≤ s then s else published.addDays 1
  | none => published.addDays 1

/-- Art. 8a(6): end of the objection period, two months from notification, or four if extended
    (Regulation 1182/71, Art. 3). -/
def objectionPeriodEnd (hol : List Date) (notified : Date) (extended : Bool) : Date :=
  periodEndDate hol notified (.months (if extended then 4 else 2))

/-- Art. 8a(6): a delegated act enters into force only if no objection was expressed in the
    period, or both institutions declared early that they will not object. -/
def delegatedActEntersIntoForce (objection bothDeclaredNoObjection : Bool) : Bool :=
  !objection || bothDeclaredNoObjection

/-- Art. 9(2): the committee's opinion under Art. 5 of Regulation 182/2011. -/
inductive Opinion where
  | positive | negative | noOpinion
  deriving DecidableEq, Repr

/-- Art. 9(2): the Commission adopts the draft implementing act only after a positive opinion;
    with no opinion it does not adopt it. -/
def mayAdoptImplementingAct : Opinion → Bool
  | .positive => true
  | .negative => false
  | .noOpinion => false

/-! ## Art. 2: definitions -/

/-- Art. 2(6): the baseline level is measured at least during the reference years 2007 and
    2008; the samples taken in those years. -/
def baselineSamples (s : List (Date × Nat)) : List Nat :=
  (s.filter (fun p => p.1.year == 2007 || p.1.year == 2008)).map Prod.snd

/-- Art. 2(6): the baseline level exceeds `v` (average compared without division). -/
def baselineAbove (s : List (Date × Nat)) (v : Nat) : Bool :=
  decide ((baselineSamples s).sum > v * (baselineSamples s).length)

/-- Art. 2(4): an input is the direct or indirect introduction of pollutants as a result of human
    activity. -/
def isInput (humanActivity : Bool) : Bool := humanActivity

/-- Art. 14 of 32006L0118: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art14Addressees : List String := ["Member States"]

end EuLaw.Environment.Groundwater

import EuLawLean.Time.Calendar

/-!
# Council Directive 86/278/EEC on the protection of the environment, and in particular of the
  soil, when sewage sludge is used in agriculture

Source: consolidated version 01986L0278-20220101 (CELLAR,
<http://publications.europa.eu/resource/celex/01986L0278-20220101>), ELI
<http://data.europa.eu/eli/dir/1986/278/oj>, OJ L 181, 4.7.1986, p. 6. The consolidation
includes Directive 91/692/EEC (M1), Regulation (EC) No 807/2003 (M2), Regulation (EC)
No 219/2009 (M3), Decision (EU) 2018/853 (M4) and Regulation (EU) 2019/1010 (M5), and the 1994
Act of Accession (A1). In the consolidated text, Arts. 13, 15 and 15a read as given by
Decision 2018/853, which also deleted Art. 14; Art. 2(e) and (f), Art. 10 and Art. 17 read as
given by Regulation 2019/1010. No amending act recorded by CELLAR postdates this
consolidation. Pending proposals were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 2(a) to (d): the three kinds of sludge, treated sludge, agriculture and use.
* Art. 3: sludge of Art. 2(a)(i) may be used only in accordance with the Directive; sludge of
  Art. 2(a)(ii) under the conditions a Member State deems necessary; sludge of Art. 2(a)(iii)
  only if its use is regulated by the Member State.
* Art. 4 and Annex I A (soil, mg/kg of dry matter, soil of pH 6 to 7): cadmium 1 to 3,
  copper 50 to 140, nickel 30 to 75, lead 50 to 300, zinc 150 to 300, mercury 1 to 1,5,
  chromium none. Note (1): Member States may permit the limits to be exceeded on land dedicated
  to sludge disposal at notification where commercial food crops are grown exclusively for
  animal consumption. Note (2): for copper, nickel and zinc on soil with a pH consistently
  higher than 7, by at most 50 %.
* Annex I B (sludge, mg/kg of dry matter): cadmium 20 to 40, copper 1 000 to 1 750, nickel
  300 to 400, lead 750 to 1 200, zinc 2 500 to 4 000, mercury 16 to 25, chromium none.
* Annex I C (kg/ha/yr, based on a 10-year average): cadmium 0,15, copper 12, nickel 3,
  lead 15, zinc 30, mercury 0,1, chromium none; same note (1) as Annex I A.
* Art. 5(1): prohibition where the soil concentration of one or more metals exceeds the national
  Annex I A limit. Art. 5(2): either (a) a maximum quantity of sludge in tonnes of dry matter per
  unit area per year, with the Annex I B sludge limits, or (b) the Annex I C loads.
* Art. 6(a): sludge must be treated, unless the Member State authorises untreated sludge injected
  or worked into the soil. Art. 6(b): producers inform users (Annex II A).
* Art. 7: prohibition of use or supply for use (a) on grassland or forage crops to be grazed or
  harvested before a national period of at least three weeks has elapsed, (b) on soil in which
  fruit and vegetable crops are growing, except fruit trees, (c) on ground for fruit and
  vegetable crops normally in direct contact with the soil and normally eaten raw, for 10 months
  preceding the harvest and during the harvest itself.
* Art. 8: on soil of pH below 6 Member States take account of the increased mobility of metals
  and, if necessary, reduce their Annex I A limits.
* Art. 9 and Annex II: sludge analysed at least every six months, more often if the waste water
  changes, at least every 12 months if results do not vary significantly over a full year
  (II A(1)); the initial analysis for Art. 11 plants within 12 months of implementation or six
  months of the authorising decision (II A(2)); the parameters (II A(3), II B(3)); national
  frequency for copper, zinc and chromium if absent or negligible (II A(4)); soil analysis before
  use of sludge other than from Art. 11 plants (II B(1)); 25 cores over at most 5 ha, depth
  25 cm or the surface soil depth but not less than 10 cm, detection limit at most 10 % of the
  limit value (II C).
* Art. 10: records (a) to (e), made public for each calendar year within eight months of its end
  (Art. 10(2)); information to the competent authorities (Art. 10(3)).
* Art. 11: optional exemption from Art. 6(b) and Art. 10(1)(b), (c), (d) and 10(2) for plants
  below 300 kg BOD5 per day (5 000 person equivalents) designed primarily for domestic waste water.
* Art. 12: more stringent national measures are allowed.
* Art. 13: delegated acts may amend the Annexes, but not the Annex I values and parameters or the
  Annex II A and II B parameters. Art. 14 was deleted by Decision (EU) 2018/853.
* Art. 15a: delegation for five years from 4 July 2018, report nine months before the end, tacit
  extension unless opposed three months before the end, objection period of two months extended
  by two months.
* Art. 16: transposition within three years of notification. The text does not give the date;
  the Commission's statement recorded in Case C-260/93 Commission v Belgium (judgment of 3 May
  1994, para. 2) gives 17 June 1989, and the operative part (point 1) declares that Belgium
  failed to adopt the measures within the prescribed period.

Differences from the figures given with the task: Annex I C sets single values, not ranges, as
annual loads based on a 10-year average; Art. 7(b) excepts fruit trees and Art. 7(c) also
covers the harvest itself; Art. 8 is not a prohibition on soil below pH 6 but a duty to take the
mobility of metals into account and reduce the limits if necessary; chromium has no limit value
in any Annex.

Not modelled: the purpose (Art. 1), the duty in the second limb of Art. 5(1) to ensure that
the limits are not exceeded as a result of the use, Art. 10(3), Art. 2(e) and (f) (spatial data), the qualitative first
indent of Art. 8 (a Boolean input), the committee (Art. 15), the implementing format and the
Union-wide overview (Art. 17), the addressees (Art. 18).

Assumptions:
* The checks of Arts. 5 to 10 are the rules for sludge of Art. 2(a)(i) (Art. 3(1)); sludge of
  Art. 2(a)(ii) and (iii) follows the national conditions or regulation of Art. 3(2), so the
  checks take no kind of sludge as input.
* Concentrations in soil are in tenths of mg/kg of dry matter (so that mercury 1,5 and the 50 %
  uplift stay exact), concentrations in sludge in mg/kg of dry matter, loads in g/ha/yr, pH in
  tenths, sludge quantities in kg of dry matter per hectare per year.
* The lower end of the Annex I A and I B ranges is not a binding floor: Art. 5 is "without
  prejudice to Article 12" and Art. 12 allows more stringent measures. A national limit is
  compatible when it does not exceed the upper end; `inAnnexRange` checks the range itself.
* Art. 8: a Member State's reduced limit for soil below pH 6 replaces its Annex I A limit on such
  soil; without a reduction the ordinary limit applies ("if necessary").
* Annex I A note (2): a Member State chooses an uplift of at most 50 %; it applies to copper,
  nickel and zinc on soil with a pH consistently higher than 7, a finding given as input.
* Annex I C: the 10-year average is met when the loads of the last 10 years (missing years
  counting as zero) sum to at most 10 times the limit; a single year may exceed the limit.
* Art. 7(a): with use on day `u` and a national period of `w` days, grazing or harvesting before
  day `u + w` is prohibited; on day `u + w` the period has elapsed. No working-day rollover.
* Art. 7(c): the 10 months preceding a harvest starting on day `s` begin on the day whose date
  plus 10 months (`addMonths`, with end-of-month clamping) is on or after `s`; the prohibition
  lasts until the last day of the harvest. Whether a crop is normally in direct contact with the
  soil and normally eaten raw is an input.
* Art. 7(b): a plot where fruit trees grow together with other fruit or vegetable crops is
  covered; only fruit trees alone are excepted.
* Art. 10(2): eight months from the end of year `Y` end on 31 August `Y + 1`, without rollover.
* Annex II A(1): "increased" frequency means an interval strictly shorter than six months.
* Annex II A(2): where a decision authorising use of sludge from an Art. 11 plant exists, the
  six-month limit from that decision applies; otherwise 12 months from implementation.
* Art. 15a(2): the report and opposition deadlines are counted back from the end of each
  five-year period, so they fall 51 and 57 months after its start.
-/

namespace EuLaw.Environment.SewageSludge

open EuLaw.Time

/-! ## Art. 2 and Art. 3: sludge and its regime -/

/-- Art. 2(a): the three kinds of sludge. -/
inductive SludgeKind where
  /-- Art. 2(a)(i): from plants treating domestic or urban waste water, or similar. -/
  | domesticUrban
  /-- Art. 2(a)(ii): from septic tanks and similar installations. -/
  | septicTank
  /-- Art. 2(a)(iii): from other sewage plants. -/
  | otherPlant
  deriving DecidableEq, Repr

/-- Art. 3: the rules governing use in agriculture of each kind of sludge. -/
inductive Regime where
  /-- Art. 3(1): only in accordance with this Directive. -/
  | directive
  /-- Art. 3(2), first indent: subject to the conditions the Member State deems necessary. -/
  | nationalConditions
  /-- Art. 3(2), second indent: only if the Member State regulates its use. -/
  | nationalRegulationRequired
  deriving DecidableEq, Repr

/-- Art. 3: the regime of each kind of sludge. -/
def regime : SludgeKind → Regime
  | .domesticUrban => .directive
  | .septicTank => .nationalConditions
  | .otherPlant => .nationalRegulationRequired

/-- Art. 3(2), second indent: sludge of Art. 2(a)(iii) may be used in agriculture only if its use
    is regulated by the Member State; the other kinds may be used under their regime. -/
def mayBeUsed (k : SludgeKind) (nationallyRegulated : Bool) : Bool :=
  match regime k with
  | .nationalRegulationRequired => nationallyRegulated
  | _ => true

/-- Art. 2(b): treated sludge has undergone biological, chemical or heat treatment, long-term
    storage or another appropriate process significantly reducing its fermentability and health
    hazards. -/
inductive Treatment where
  /-- Art. 2(b): biological treatment. -/
  | biological
  /-- Art. 2(b): chemical treatment. -/
  | chemical
  /-- Art. 2(b): heat treatment. -/
  | heat
  /-- Art. 2(b): long-term storage. -/
  | longTermStorage
  /-- Art. 2(b): any other appropriate process. -/
  | otherProcess
  deriving DecidableEq, Repr

/-- Art. 2(b): sludge is treated when a process was applied and it significantly reduced
    fermentability and health hazards (the latter a finding given as input). -/
def isTreated (process : Option Treatment) (significantReduction : Bool) : Bool :=
  process.isSome && significantReduction

/-! ## Art. 4 and Annex I: heavy metal limit values -/

/-- Art. 4 and Annexes I A to I C: the parameters. -/
inductive Metal where
  /-- Annex I: cadmium. -/
  | cadmium
  /-- Annex I: copper. -/
  | copper
  /-- Annex I: nickel. -/
  | nickel
  /-- Annex I: lead. -/
  | lead
  /-- Annex I: zinc. -/
  | zinc
  /-- Annex I: mercury. -/
  | mercury
  /-- Annex I: chromium, for which no limit value has been fixed. -/
  | chromium
  deriving DecidableEq, Repr

/-- Annex I: all the parameters. -/
def Metal.all : List Metal := [.cadmium, .copper, .nickel, .lead, .zinc, .mercury, .chromium]

/-- Helper for Annex I: every metal is listed. -/
theorem Metal.mem_all (m : Metal) : m ∈ Metal.all := by
  cases m <;> simp [Metal.all]

/-- Annex I A, note (2): the metals whose limits may be exceeded on soil with a pH consistently
    higher than 7 (copper, nickel and zinc). -/
def Metal.alkalineUplift : Metal → Bool
  | .copper | .nickel | .zinc => true
  | _ => false

/-- Annexes I A and I B: a range within which Member States set a limit value. -/
structure Range where
  /-- Annexes I A and I B: lower end. -/
  lo : Nat
  /-- Annexes I A and I B: upper end. -/
  hi : Nat
  deriving DecidableEq, Repr

/-- Annex I A: limit values for concentrations in soil of pH 6 to 7, in tenths of mg/kg of dry
    matter. Chromium: none (note (3)). -/
def soilRange : Metal → Option Range
  | .cadmium => some ⟨10, 30⟩
  | .copper => some ⟨500, 1400⟩
  | .nickel => some ⟨300, 750⟩
  | .lead => some ⟨500, 3000⟩
  | .zinc => some ⟨1500, 3000⟩
  | .mercury => some ⟨10, 15⟩
  | .chromium => none

/-- Annex I B: limit values for concentrations in sludge for use in agriculture, in mg/kg of dry
    matter. Chromium: none (note (1)). -/
def sludgeRange : Metal → Option Range
  | .cadmium => some ⟨20, 40⟩
  | .copper => some ⟨1000, 1750⟩
  | .nickel => some ⟨300, 400⟩
  | .lead => some ⟨750, 1200⟩
  | .zinc => some ⟨2500, 4000⟩
  | .mercury => some ⟨16, 25⟩
  | .chromium => none

/-- Annex I C: limit values for annual loads to agricultural land, based on a 10-year average, in
    g/ha/yr (the text gives kg/ha/yr). Chromium: none (note (2)). -/
def annualLoadLimit : Metal → Option Nat
  | .cadmium => some 150
  | .copper => some 12000
  | .nickel => some 3000
  | .lead => some 15000
  | .zinc => some 30000
  | .mercury => some 100
  | .chromium => none

/-- Annex I A note (3), I B note (1), I C note (2): no limit value for chromium. -/
theorem chromium_unlimited :
    soilRange .chromium = none ∧ sludgeRange .chromium = none ∧
      annualLoadLimit .chromium = none := ⟨rfl, rfl, rfl⟩

/-- Annexes I A to I C: every other metal has a limit value in each Annex. -/
theorem limited_of_ne_chromium (m : Metal) (h : m ≠ .chromium) :
    (soilRange m).isSome ∧ (sludgeRange m).isSome ∧ (annualLoadLimit m).isSome := by
  cases m <;> simp_all [soilRange, sludgeRange, annualLoadLimit]

/-- Annexes I A and I B: every range is well formed (lower end at most the upper end). -/
theorem ranges_wellFormed (m : Metal) :
    (∀ r, soilRange m = some r → r.lo ≤ r.hi) ∧ (∀ r, sludgeRange m = some r → r.lo ≤ r.hi) := by
  cases m <;> simp [soilRange, sludgeRange]

/-- Annexes I A and I B: for every metal the sludge limit range starts above the top of the soil
    range (compared in the same unit, tenths of mg/kg). -/
theorem sludge_above_soil (m : Metal) (s t : Range) (hs : soilRange m = some s)
    (ht : sludgeRange m = some t) : s.hi < 10 * t.lo := by
  cases m <;> simp [soilRange, sludgeRange] at hs ht <;> subst hs <;> subst ht <;> decide

/-- Annexes I A and I B: a national limit lies within the Annex range. -/
def inAnnexRange (r : Range) (limit : Nat) : Bool := r.lo ≤ limit && limit ≤ r.hi

/-- Annexes I A and I B with Art. 12: a national limit is compatible when the Annex fixes no value
    (chromium), or when the Member State laid one down that does not exceed the upper end; a
    stricter value below the range is a more stringent measure under Art. 12. -/
def limitCompatible (r : Option Range) (limit : Option Nat) : Bool :=
  match r, limit with
  | none, _ => true
  | some r, some l => l ≤ r.hi
  | some _, none => false

/-- Annexes I A and I B with Art. 12: a limit within the Annex range is compatible. -/
theorem compatible_of_inRange (r : Range) (l : Nat) (h : inAnnexRange r l = true) :
    limitCompatible (some r) (some l) = true := by
  simp [inAnnexRange, limitCompatible] at *
  omega

/-- Annexes I A and I B with Art. 12: counterexample to the converse; a cadmium soil limit of
    0,5 mg/kg is below the range yet compatible as a more stringent measure. -/
theorem compatible_below_range :
    inAnnexRange ⟨10, 30⟩ 5 = false ∧ limitCompatible (soilRange .cadmium) (some 5) = true := by
  decide

/-! ## National rules -/

/-- Art. 5(2): the procedure chosen by the Member State. -/
inductive Procedure where
  /-- Art. 5(2)(a): maximum quantities of sludge with the Annex I B sludge limits. -/
  | sludgeQuantity
  /-- Art. 5(2)(b): the Annex I C metal loads. -/
  | metalLoad
  deriving DecidableEq, Repr

/-- Arts. 5 to 8 and Annex I: the choices left to a Member State. -/
structure NationalRules where
  /-- Art. 5(1) and Annex I A: soil limits, tenths of mg/kg of dry matter. -/
  soilLimit : Metal → Option Nat
  /-- Art. 8: reduced soil limits for soil of pH below 6, if the Member State laid any down. -/
  acidSoilLimit : Metal → Option Nat
  /-- Annex I A note (2): uplift in percent allowed on soil of pH consistently above 7. -/
  alkalineUpliftPct : Nat
  /-- Annex I A note (1) and Annex I C note (1): the disposal-land derogation is used. -/
  disposalLandDerogation : Bool
  /-- Art. 5(2): the procedure chosen. -/
  procedure : Procedure
  /-- Art. 5(2)(a) and Annex I B: sludge limits, mg/kg of dry matter. -/
  sludgeLimit : Metal → Option Nat
  /-- Art. 5(2)(a): maximum sludge per hectare per year, kg of dry matter. -/
  maxSludgeKgPerHa : Nat
  /-- Art. 7(a): the national waiting period for grassland and forage crops, in days. -/
  waitingDays : Nat
  /-- Art. 6(a): untreated sludge injected or worked into the soil is authorised. -/
  untreatedInjectionAuthorised : Bool

/-- Art. 5, Art. 7(a), Art. 8, Annex I and Art. 12: the national rules respect the Directive:
    soil limits compatible with Annex I A, reduced limits for acid soil not above the ordinary
    ones, an uplift of at most 50 %, sludge limits compatible with Annex I B where Art. 5(2)(a) is
    chosen, and a waiting period of at least three weeks. -/
def NationalRules.valid (r : NationalRules) : Bool :=
  Metal.all.all (fun m =>
    limitCompatible (soilRange m) (r.soilLimit m) &&
    (match r.acidSoilLimit m, r.soilLimit m with
      | some a, some l => a ≤ l
      | some _, none => false
      | none, _ => true) &&
    (r.procedure != .sludgeQuantity || limitCompatible (sludgeRange m) (r.sludgeLimit m))) &&
  r.alkalineUpliftPct ≤ 50 && 21 ≤ r.waitingDays

/-- Helper for Art. 7(a): valid national rules have a waiting period of at least three weeks. -/
theorem NationalRules.waiting_ge (r : NationalRules) (h : r.valid = true) : 21 ≤ r.waitingDays := by
  simp only [NationalRules.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Helper for Annex I A note (2): valid national rules have an uplift of at most 50 %. -/
theorem NationalRules.uplift_le (r : NationalRules) (h : r.valid = true) :
    r.alkalineUpliftPct ≤ 50 := by
  simp only [NationalRules.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Helper for Art. 8: in valid national rules a reduced limit for acid soil does not exceed the
    ordinary limit. -/
theorem NationalRules.acid_le (r : NationalRules) (h : r.valid = true) (m : Metal) (a l : Nat)
    (ha : r.acidSoilLimit m = some a) (hl : r.soilLimit m = some l) : a ≤ l := by
  simp only [NationalRules.valid, Bool.and_eq_true, List.all_eq_true] at h
  have hm := h.1.1 m (Metal.mem_all m)
  simp only [ha, hl, decide_eq_true_eq] at hm
  exact hm.1.2

/-! ## Art. 5(1), Art. 8 and Annex I A: the soil -/

/-- Art. 5(1), Art. 8 and Annex I A: a soil sample. -/
structure Soil where
  /-- Annex I A and Annex II C: metal concentrations, tenths of mg/kg of dry matter. -/
  conc : Metal → Nat
  /-- Art. 8: pH in tenths. -/
  pHTenths : Nat
  /-- Annex I A note (2): the pH is consistently higher than 7. -/
  consistentlyAbove7 : Bool
  /-- Annex I A note (1): land dedicated to sludge disposal at notification on which commercial
      food crops are grown exclusively for animal consumption. -/
  disposalLand : Bool

/-- Art. 8: soil of pH below 6. -/
def Soil.acid (s : Soil) : Bool := s.pHTenths < 60

/-- Art. 5(1) with Art. 8 and Annex I A note (2): the metal's soil concentration does not exceed
    the applicable national limit. On soil below pH 6 the reduced limit applies if one was laid
    down; on soil of pH consistently above 7 the uplift applies to copper, nickel and zinc. -/
def withinSoilLimit (r : NationalRules) (s : Soil) (m : Metal) : Bool :=
  match r.soilLimit m with
  | none => true
  | some l =>
    if s.acid then decide (s.conc m ≤ (r.acidSoilLimit m).getD l)
    else if s.consistentlyAbove7 && m.alkalineUplift then
      decide (s.conc m * 100 ≤ l * (100 + r.alkalineUpliftPct))
    else decide (s.conc m ≤ l)

/-- Art. 5(1) and Annex I A note (1): use is prohibited where one or more metals exceed the
    limit, unless the disposal-land derogation applies. -/
def soilProhibits (r : NationalRules) (s : Soil) : Bool :=
  !(r.disposalLandDerogation && s.disposalLand) && !(Metal.all.all (withinSoilLimit r s))

/-- Art. 5(1): one metal over its limit is enough to prohibit use (outside the derogation). -/
theorem one_metal_prohibits (r : NationalRules) (s : Soil) (m : Metal)
    (hd : (r.disposalLandDerogation && s.disposalLand) = false)
    (hm : withinSoilLimit r s m = false) : soilProhibits r s = true := by
  simp only [soilProhibits, hd, Bool.not_false, Bool.true_and, Bool.not_eq_true',
    List.all_eq_false]
  exact ⟨m, Metal.mem_all m, by simp [hm]⟩

/-- Art. 8: on soil below pH 6, valid national rules are never more permissive than the
    ordinary Annex I A limit. -/
theorem acid_not_laxer (r : NationalRules) (hv : r.valid = true) (s : Soil) (m : Metal)
    (l : Nat) (hl : r.soilLimit m = some l) (ha : s.acid = true)
    (h : withinSoilLimit r s m = true) : s.conc m ≤ l := by
  simp only [withinSoilLimit, hl, ha, ite_true, decide_eq_true_eq] at h
  cases hc : r.acidSoilLimit m with
  | none => simp [hc] at h; exact h
  | some a =>
    simp [hc] at h
    have := r.acid_le hv m a l hc hl
    omega

/-- Annex I A note (2): with valid national rules the uplift never lets a concentration exceed
    the national limit by more than 50 %. -/
theorem uplift_capped (r : NationalRules) (hv : r.valid = true) (s : Soil) (m : Metal)
    (l : Nat) (hl : r.soilLimit m = some l) (h : withinSoilLimit r s m = true) :
    2 * s.conc m ≤ 3 * l := by
  have hu := r.uplift_le hv
  simp only [withinSoilLimit, hl] at h
  split at h
  · rename_i ha
    have := acid_not_laxer r hv s m l hl ha (by simp [withinSoilLimit, hl, ha, h])
    omega
  · split at h
    · simp only [decide_eq_true_eq] at h
      have h2 : l * (100 + r.alkalineUpliftPct) ≤ l * 150 := Nat.mul_le_mul_left l (by omega)
      omega
    · simp only [decide_eq_true_eq] at h
      omega

/-- Annex I A note (2): lead and cadmium get no uplift on alkaline soil. -/
theorem no_uplift_lead_cadmium : Metal.lead.alkalineUplift = false ∧
    Metal.cadmium.alkalineUplift = false ∧ Metal.mercury.alkalineUplift = false := by decide

/-! ## Art. 5(2): the two procedures -/

/-- Art. 5(2)(a) and Annex I B: the sludge respects the national sludge limits and the quantity
    applied does not exceed the national maximum per hectare per year. -/
def procedureAOk (r : NationalRules) (sludgeConc : Metal → Nat) (kgPerHa : Nat) : Bool :=
  Metal.all.all (fun m => match r.sludgeLimit m with
    | some l => decide (sludgeConc m ≤ l)
    | none => true) &&
  decide (kgPerHa ≤ r.maxSludgeKgPerHa)

/-- Annex I C: the loads of the last 10 years (most recent first, g/ha) average at most the
    limit: their sum is at most 10 times the limit. -/
def tenYearAverageOk (limit : Nat) (loads : List Nat) : Bool :=
  decide ((loads.take 10).sum ≤ 10 * limit)

/-- Art. 5(2)(b) and Annex I C: every metal's loads respect the Annex I C limit. -/
def procedureBOk (loads : Metal → List Nat) : Bool :=
  Metal.all.all (fun m => match annualLoadLimit m with
    | some l => tenYearAverageOk l (loads m)
    | none => true)

/-- Art. 5(2) and Annex I C note (1): the use respects the chosen procedure; the Annex I C loads
    may be exceeded on derogation land. -/
def art5_2Ok (r : NationalRules) (s : Soil) (sludgeConc : Metal → Nat) (kgPerHa : Nat)
    (loads : Metal → List Nat) : Bool :=
  match r.procedure with
  | .sludgeQuantity => procedureAOk r sludgeConc kgPerHa
  | .metalLoad => (r.disposalLandDerogation && s.disposalLand) || procedureBOk loads

/-- Annex I C: a single year may exceed the annual limit if the 10-year average complies
    (counterexample to a yearly reading). -/
theorem one_heavy_year_ok : tenYearAverageOk 150 [400, 100, 100, 100, 100, 100, 100, 100, 100, 100]
    = true ∧ 400 > 150 := by decide

/-- Annex I C: lowering the latest year's load never breaches a limit the higher load met. -/
theorem tenYear_mono_latest (l x y : Nat) (rest : List Nat) (hxy : x ≤ y)
    (h : tenYearAverageOk l (y :: rest) = true) : tenYearAverageOk l (x :: rest) = true := by
  have ex : (x :: rest).take 10 = x :: rest.take 9 := rfl
  have ey : (y :: rest).take 10 = y :: rest.take 9 := rfl
  simp only [tenYearAverageOk, decide_eq_true_eq, ex, ey, List.sum_cons] at *
  omega

/-- Annex I C: only the last 10 years count; an older load drops out of the average. -/
theorem tenYear_window : tenYearAverageOk 150 [150, 150, 150, 150, 150, 150, 150, 150, 150, 150,
    9000] = true := by decide

/-! ## Art. 6: treatment and information -/

/-- Art. 6(a): sludge may be used if treated, or untreated if injected or worked into the soil
    and the Member State authorises it. -/
def treatmentOk (r : NationalRules) (treated injectedOrWorkedIn : Bool) : Bool :=
  treated || (r.untreatedInjectionAuthorised && injectedOrWorkedIn)

/-- Art. 11: a sewage treatment plant. -/
structure Plant where
  /-- Art. 11: treatment capacity in kg BOD5 per day. -/
  bod5KgPerDay : Nat
  /-- Art. 11: designed primarily for the treatment of domestic waste water. -/
  primarilyDomestic : Bool
  deriving DecidableEq, Repr

/-- Art. 11: the plant may be exempted (capacity below 300 kg BOD5 per day, 5 000 person
    equivalents, designed primarily for domestic waste water). -/
def Plant.smallDomestic (p : Plant) : Bool := p.bod5KgPerDay < 300 && p.primarilyDomestic

/-- Art. 6(b) and Art. 11: the producer must inform users (Annex II A) unless the Member State
    uses the Art. 11 exemption for an eligible plant. -/
def informationDuty (exemptionUsed : Bool) (p : Plant) : Bool :=
  !(exemptionUsed && p.smallDomestic)

/-- Art. 11: a plant at exactly 300 kg BOD5 per day is not eligible. -/
theorem plant_300_not_small (d : Bool) : (Plant.mk 300 d).smallDomestic = false := by
  cases d <;> decide

/-! ## Art. 7: prohibited uses -/

/-- Art. 7(b): crops growing on the soil. -/
inductive Crop where
  /-- Art. 7(b): fruit trees (excepted). -/
  | fruitTree
  /-- Art. 7(b): fruit crops other than fruit trees. -/
  | otherFruit
  /-- Art. 7(b): vegetable crops. -/
  | vegetable
  /-- Art. 7: other crops. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 7(b): the crops whose growth prohibits use (fruit and vegetables, not fruit trees). -/
def Crop.restricted : Crop → Bool
  | .otherFruit | .vegetable => true
  | _ => false

/-- Art. 7: the facts of the plot on which sludge would be used or supplied for use. -/
structure Plot where
  /-- Art. 7(a): if grassland or forage crops, the first day of grazing or forage harvest. -/
  grazingOrHarvest : Option Date
  /-- Art. 7(b): the crops growing at the time of use. -/
  growing : List Crop
  /-- Art. 7(c): if intended for fruit and vegetable crops normally in direct contact with the
      soil and normally eaten raw, the first and last day of their harvest. -/
  rawCropHarvest : Option (Date × Date)
  deriving Repr

/-- Art. 7(a): the grazing or harvest is before the national period has elapsed. -/
def art7a (waiting : Nat) (use : Date) (p : Plot) : Bool :=
  match p.grazingOrHarvest with
  | some g => decide (g.toDays < use.toDays + waiting)
  | none => false

/-- Art. 7(b): fruit or vegetable crops other than fruit trees are growing. -/
def art7b (p : Plot) : Bool := p.growing.any Crop.restricted

/-- Art. 7(c): the use falls in the 10 months preceding the harvest or during the harvest. -/
def art7c (use : Date) (p : Plot) : Bool :=
  match p.rawCropHarvest with
  | some (s, e) => decide (s.toDays ≤ (use.addMonths 10).toDays ∧ use.toDays ≤ e.toDays)
  | none => false

/-- Art. 7: use or supply of sludge for use on the plot is prohibited. -/
def art7Prohibited (waiting : Nat) (use : Date) (p : Plot) : Bool :=
  art7a waiting use p || art7b p || art7c use p

/-- Art. 7: the specification read off the text, as a proposition. -/
def Art7Spec (waiting : Nat) (use : Date) (p : Plot) : Prop :=
  (∃ g, p.grazingOrHarvest = some g ∧ g.toDays < use.toDays + waiting) ∨
  (∃ c ∈ p.growing, c = .otherFruit ∨ c = .vegetable) ∨
  (∃ h : Date × Date, p.rawCropHarvest = some h ∧
    h.1.toDays ≤ (use.addMonths 10).toDays ∧ use.toDays ≤ h.2.toDays)

/-- Helper for Art. 7(b). -/
theorem Crop.restricted_iff (c : Crop) : c.restricted = true ↔ c = .otherFruit ∨ c = .vegetable := by
  cases c <;> simp [Crop.restricted]

/-- Art. 7: the decision procedure is sound and complete for the specification. -/
theorem art7_decides (w : Nat) (use : Date) (p : Plot) :
    art7Prohibited w use p = true ↔ Art7Spec w use p := by
  obtain ⟨g, cs, h⟩ := p
  simp only [art7Prohibited, art7a, art7b, art7c, Art7Spec, Bool.or_eq_true, List.any_eq_true,
    Crop.restricted_iff]
  cases g <;> cases h <;> simp [or_assoc]

/-- Art. 7(a): within three weeks of use, grazing or harvest is always prohibited under valid
    national rules, whatever the national period. -/
theorem art7a_three_weeks (r : NationalRules) (hv : r.valid = true) (use g : Date) (p : Plot)
    (hg : p.grazingOrHarvest = some g) (h : g.toDays < use.toDays + 21) :
    art7Prohibited r.waitingDays use p = true := by
  have := r.waiting_ge hv
  simp only [art7Prohibited, art7a, hg, Bool.or_eq_true, decide_eq_true_eq]
  exact Or.inl (Or.inl (by omega))

/-- Art. 7(a): a longer national period never permits more. -/
theorem art7a_mono_waiting {w₁ w₂ : Nat} (hw : w₁ ≤ w₂) (use : Date) (p : Plot)
    (h : art7a w₁ use p = true) : art7a w₂ use p = true := by
  unfold art7a at *
  cases hg : p.grazingOrHarvest with
  | none => simp [hg] at h
  | some g => simp only [hg, decide_eq_true_eq] at h ⊢; omega

/-- Art. 7(a): on the day the period elapses grazing is allowed. -/
theorem art7a_elapsed (w : Nat) (use : Date) (p : Plot) (g : Date)
    (hg : p.grazingOrHarvest = some g) (h : use.toDays + w ≤ g.toDays) : art7a w use p = false := by
  simp only [art7a, hg, decide_eq_false_iff_not]
  omega

/-- Art. 7(b): soil with fruit trees only is excepted. -/
theorem fruitTrees_excepted (n : Nat) :
    art7b ⟨none, List.replicate n .fruitTree, none⟩ = false := by
  simp only [art7b, List.any_eq_false]
  intro c hc
  rw [List.eq_of_mem_replicate hc]
  simp [Crop.restricted]

/-- Art. 7(c): use during the harvest itself is prohibited. -/
theorem art7c_during_harvest (use s e : Date) (hu : use.Valid) (p : Plot)
    (hp : p.rawCropHarvest = some (s, e)) (h1 : s.toDays ≤ use.toDays) (h2 : use.toDays ≤ e.toDays) :
    art7c use p = true := by
  have := Date.toDays_le_addMonths hu 10
  simp only [art7c, hp, decide_eq_true_eq]
  omega

/-- Art. 7(c): use after the harvest has ended is not prohibited by Art. 7(c). -/
theorem art7c_after_harvest (use s e : Date) (p : Plot) (hp : p.rawCropHarvest = some (s, e))
    (h : e.toDays < use.toDays) : art7c use p = false := by
  simp only [art7c, hp, decide_eq_false_iff_not]
  omega

/-- Art. 7(b) and (c): the prohibitions are not exclusive; vegetables growing on ground for raw
    crops harvested within 10 months trigger both. -/
theorem art7b_art7c_overlap :
    art7b ⟨none, [.vegetable], some (⟨2027, 6, 1⟩, ⟨2027, 6, 30⟩)⟩ = true ∧
    art7c ⟨2027, 5, 1⟩ ⟨none, [.vegetable], some (⟨2027, 6, 1⟩, ⟨2027, 6, 30⟩)⟩ = true := by
  decide

/-- Art. 7: non-vacuity; a plot where all three prohibitions apply. -/
theorem art7_all_three :
    art7a 21 ⟨2027, 5, 1⟩ ⟨some ⟨2027, 5, 10⟩, [.vegetable], some (⟨2027, 6, 1⟩, ⟨2027, 6, 30⟩)⟩
      = true ∧
    art7b ⟨some ⟨2027, 5, 10⟩, [.vegetable], some (⟨2027, 6, 1⟩, ⟨2027, 6, 30⟩)⟩ = true ∧
    art7c ⟨2027, 5, 1⟩ ⟨some ⟨2027, 5, 10⟩, [.vegetable], some (⟨2027, 6, 1⟩, ⟨2027, 6, 30⟩)⟩
      = true := by
  decide

/-! ## Art. 9 and Annex II: analyses -/

/-- Annex II A(1) and (2): the situation of a sludge for its analysis frequency. -/
inductive SludgeAnalysisCase where
  /-- Annex II A(1): the rule. -/
  | standard
  /-- Annex II A(1): the characteristics of the waste water treated have changed. -/
  | wasteWaterChanged
  /-- Annex II A(1): the results did not vary significantly over a full year. -/
  | stableOverYear
  /-- Annex II A(2): an Art. 11 plant, after its initial analysis; the Member State decides. -/
  | smallPlant
  deriving DecidableEq, Repr

/-- Annex II A(1) and (2): the interval between two analyses, in months, is permitted. -/
def intervalOk : SludgeAnalysisCase → Nat → Bool
  | .standard, n => n ≤ 6
  | .wasteWaterChanged, n => n < 6
  | .stableOverYear, n => n ≤ 12
  | .smallPlant, _ => true

/-- Annex II A(1): the latest date of the next analysis, where the Directive fixes one. -/
def nextAnalysisDue (c : SludgeAnalysisCase) (last : Date) : Option Date :=
  match c with
  | .standard => some (last.addMonths 6)
  | .stableOverYear => some (last.addMonths 12)
  | _ => none

/-- Annex II A(1): an interval allowed after a change in the waste water is also allowed in the
    standard and the stable cases. -/
theorem interval_order (n : Nat) (h : intervalOk .wasteWaterChanged n = true) :
    intervalOk .standard n = true ∧ intervalOk .stableOverYear n = true := by
  simp [intervalOk] at *
  omega

/-- Annex II A(2): for an Art. 11 plant without an analysis in the 12 months preceding
    implementation, the deadline of the initial analysis: six months from the authorising
    decision if there is one, otherwise 12 months from implementation. -/
def initialAnalysisDeadline (implementation : Date) (authorisation : Option Date) : Date :=
  match authorisation with
  | some d => d.addMonths 6
  | none => implementation.addMonths 12

/-- Annex II A(2): an initial analysis is needed when none was carried out in the 12 months
    preceding implementation. -/
def initialAnalysisNeeded (implementation : Date) (last : Option Date) : Bool :=
  match last with
  | some d => decide ((d.addMonths 12).toDays < implementation.toDays)
  | none => true

/-- Annex II A(3) and II B(3): analysis parameters. -/
inductive Parameter where
  /-- Annex II A(3): dry matter. -/
  | dryMatter
  /-- Annex II A(3): organic matter. -/
  | organicMatter
  /-- Annex II A(3) and II B(3): pH. -/
  | pH
  /-- Annex II A(3): nitrogen. -/
  | nitrogen
  /-- Annex II A(3): phosphorus. -/
  | phosphorus
  /-- Annex II A(3) and II B(3): a heavy metal. -/
  | metal (m : Metal)
  deriving DecidableEq, Repr

/-- Annex II A(3): the sludge parameters. -/
def sludgeParameters : List Parameter :=
  [.dryMatter, .organicMatter, .pH, .nitrogen, .phosphorus] ++ Metal.all.map .metal

/-- Annex II B(3): the soil parameters. -/
def soilParameters : List Parameter := .pH :: Metal.all.map .metal

/-- Annex II A(3) and II B(3): every soil parameter is also a sludge parameter. -/
theorem soil_sub_sludge (x : Parameter) (h : x ∈ soilParameters) : x ∈ sludgeParameters := by
  simp only [soilParameters, sludgeParameters, List.mem_cons, List.mem_append, List.mem_map] at *
  rcases h with h | h
  · subst h; simp
  · exact Or.inr h

/-- Annex II A(4): copper, zinc and chromium shown to be absent or negligible may be analysed at
    a frequency the Member State decides. -/
def Metal.negligibleFrequencyNational : Metal → Bool
  | .copper | .zinc | .chromium => true
  | _ => false

/-- Annex II B(1): the soil must be analysed before use of sludge other than from Art. 11
    plants. -/
def soilAnalysisFirst (fromArt11Plant : Bool) : Bool := !fromArt11Plant

/-- Annex II C(1): a representative soil sample: normally 25 cores over at most 5 ha (in square
    metres) farmed for the same purpose. -/
def soilSampleOk (cores areaM2 : Nat) (samePurpose : Bool) : Bool :=
  cores == 25 && areaM2 ≤ 50000 && samePurpose

/-- Annex II C(1): the sampling depth in cm: 25, or the surface soil depth if shallower, but not
    less than 10. -/
def samplingDepth (surfaceDepthCm : Nat) : Nat :=
  if 25 ≤ surfaceDepthCm then 25 else max surfaceDepthCm 10

/-- Annex II C(1): the sampling depth is between 10 and 25 cm. -/
theorem samplingDepth_bounds (d : Nat) : 10 ≤ samplingDepth d ∧ samplingDepth d ≤ 25 := by
  unfold samplingDepth
  split <;> omega

/-- Annex II C(3): the detection limit is at most 10 % of the limit value. -/
def detectionLimitOk (detection limit : Nat) : Bool := detection * 10 ≤ limit

/-! ## Art. 10 and Art. 11: records -/

/-- Art. 10(1): the items the records register. -/
inductive RecordItem where
  /-- Art. 10(1)(a): quantities produced and supplied for agriculture. -/
  | quantities
  /-- Art. 10(1)(b): composition and properties (Annex II A parameters). -/
  | composition
  /-- Art. 10(1)(c): type of treatment (Art. 2(b)). -/
  | treatment
  /-- Art. 10(1)(d): names and addresses of recipients and place of use. -/
  | recipients
  /-- Art. 10(1)(e): other information supplied to the Commission under Art. 17. -/
  | otherInformation
  deriving DecidableEq, Repr

/-- Art. 10(1) and Art. 11: the items to record; an exempted small plant records only (a) and
    (e). -/
def recordItems (exempt : Bool) : List RecordItem :=
  if exempt then [.quantities, .otherInformation]
  else [.quantities, .composition, .treatment, .recipients, .otherInformation]

/-- Art. 10(2) and Art. 11: whether the records must be made public; not for an exempted small
    plant. -/
def publicationRequired (exempt : Bool) : Bool := !exempt

/-- Art. 10(2): the latest day to make the records of calendar year `y` public: eight months
    after 31 December, so 31 August of the next year. -/
def publicationDeadline (y : Nat) : Date := (Date.mk y 12 31).addMonths 8

/-- Art. 10(2): the deadline is 31 August of the following year. -/
theorem publicationDeadline_eq (y : Nat) : publicationDeadline y = ⟨y + 1, 8, 31⟩ := by
  have h1 : (y * 12 + (12 - 1) + 8) / 12 = y + 1 := by omega
  have h2 : (y * 12 + (12 - 1) + 8) % 12 + 1 = 8 := by omega
  simp only [publicationDeadline, Date.addMonths, h1, h2, daysInMonth]
  simp

/-! ## Art. 13 and Art. 15a: delegated acts -/

/-- Art. 13: the parts of the Annexes. -/
inductive AnnexPart where
  /-- Art. 13: the parameters and values of Annexes I A, I B and I C and factors affecting them. -/
  | annexIValues
  /-- Art. 13: the parameters for analysis of Annexes II A and II B. -/
  | annexIIParameters
  /-- Art. 13: other content of Annexes II A and II B (frequencies). -/
  | annexIIOther
  /-- Art. 13: Annex II C (sampling and analysis methods). -/
  | annexIIC
  deriving DecidableEq, Repr

/-- Art. 13: the Commission may amend this part by delegated act. -/
def delegable : AnnexPart → Bool
  | .annexIValues | .annexIIParameters => false
  | _ => true

/-- Art. 15a(2): start of the delegation. -/
def delegationStart : Date := ⟨2018, 7, 4⟩

/-- Art. 15a(2): end of the `k`-th five-year period (0 is the first), with tacit extensions. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 15a(2): the report is due nine months before the end of the period. -/
def reportDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 15a(2): opposition to the extension must come three months before the end. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 15a(2): the first period ends on 4 July 2023, the report was due by 4 October 2022
    and an opposition by 4 April 2023. -/
theorem first_period :
    delegationPeriodEnd 0 = ⟨2023, 7, 4⟩ ∧ reportDeadline 0 = ⟨2022, 10, 4⟩ ∧
      oppositionDeadline 0 = ⟨2023, 4, 4⟩ := by decide

/-- Art. 15a(2): report, opposition and end of the first two periods are in order. -/
theorem delegation_order :
    reportDeadline 0 < oppositionDeadline 0 ∧ oppositionDeadline 0 < delegationPeriodEnd 0 ∧
      delegationPeriodEnd 0 < reportDeadline 1 ∧ reportDeadline 1 < oppositionDeadline 1 ∧
      oppositionDeadline 1 < delegationPeriodEnd 1 := by decide

/-- Art. 15a(6): end of the objection period, two months from notification, four if extended. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-! ## Art. 16: transposition -/

/-- Art. 16(1): the transposition deadline, three years from notification, as stated by the
    Commission in C-260/93, para. 2 (the text does not give the notification date). -/
def transpositionDeadline : Date := ⟨1989, 6, 17⟩

/-- Art. 16(1) and (2): a Member State complies when it brought its measures into force by the
    deadline and communicated them to the Commission. -/
def transposed (inForce : Option Date) (communicated : Bool) : Bool :=
  match inForce with
  | some d => decide (d ≤ transpositionDeadline) && communicated
  | none => false

/-- Art. 18 of 31986L0278: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art18Addressees : List String := ["Member States"]

/-! ### Art. 15 of 31986L0278: committee procedure -/

/-- Art. 15(1) of 31986L0278: the Commission is assisted by the committee established by Article 39 of Directive 2008/98/EC of the European Parliament and of the Council ( 3 ), a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art15Committee : String := "the committee established by Article 39 of Directive 2008/98/EC of the European Parliament and of the Council ( 3 )"

/-- Art. 15(2) of 31986L0278: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art15ExaminationProcedure : Bool := true

/-- Art. 15(2) of 31986L0278: no provision that a missing opinion bars adoption. -/
def art15NoOpinionBars : Bool := false

end EuLaw.Environment.SewageSludge

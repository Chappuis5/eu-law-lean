import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation
import EuLawLean.InternalMarket.LowVoltage

/-!
# Directive 2013/53/EU: recreational craft and personal watercraft

Directive 2013/53/EU of the European Parliament and of the Council of 20 November 2013 on
recreational craft and personal watercraft and repealing Directive 94/25/EC, OJ L 354,
28.12.2013, p. 90, ELI <http://data.europa.eu/eli/dir/2013/53/oj>, CELEX 32013L0053 (the
Recreational Craft Directive).

Version used: the consolidated text 02013L0053-20131228, retrieved from CELLAR on 11 December
2026. CELLAR records no amending act; the consolidated text includes the corrigendum OJ L 297,
13.11.2015, p. 9 (C1), which corrects Art. 47(a)(i) and point 1.1(b) of Part B of Annex I and
does not change the provisions modelled here. The formulas and thresholds of Tables 1 to 3 of
Part B, of the noise table of Part C and of the durability periods of Part B, Section 3 are
images in the text; they were read in the original Official Journal text (CELLAR, CELEX
32013L0053), whose images were checked one by one against the table cells.

Pending proposals were not checked against their text; none is modelled. CELLAR links no
judgment of the Court of Justice to the Directive; none is relied on.

## Modelled

* Scope (Art. 2(1)) and the three separate lists of exclusions for Part A, Part B and Part C of
  Annex I (Art. 2(2)), with the five-year condition for watercraft built for own use and
  Art. 2(3) (charter use).
* Definitions (Art. 3): recreational craft (2,5 m to 24 m), personal watercraft (under 4 m),
  major engine modification (more than 15 % more power) and major craft conversion.
* Free movement (Art. 6), including engines type-approved under Directive 97/68/EC or
  Regulation (EC) No 595/2009 (Art. 6(4)) and trade fairs (Art. 6(5)); national navigation
  rules (Art. 5).
* Economic operators: authorised representatives (Art. 8), importers and distributors treated
  as manufacturers (Art. 11), private importers (Art. 12), identification of operators
  (Art. 13), 10-year retention (Arts. 7(3), 8(3)(a), 9(8)), reusing the Low Voltage Directive
  model `EuLaw.InternalMarket.LowVoltage`.
* Declarations (Art. 15), CE marking (Arts. 16 to 18), reusing the CE marking model of
  Regulation 765/2008 in `EuLaw.InternalMarket.Accreditation`.
* Conformity assessment: who applies which procedure (Art. 19), the modules for design and
  construction by design category and hull length (Art. 20), for exhaust emissions (Art. 21)
  and for noise emissions (Art. 22), post-construction assessment (Art. 23, Annex V), the
  supplementary requirements of Art. 24(1) and (3).
* Annex I Part A: design categories A to D (point 1), watercraft identification number
  (point 2.1), builder's plate (point 2.2), flotation of craft under 6 m (point 3.3), life raft
  stowage (point 3.7), start-in-gear protection (point 5.1.4).
* Annex I Part B: exhaust emission limits of Tables 1, 2 and 3, engine marking (point 1.1),
  normal life of the engine (Section 3).
* Annex I Part C: noise limits (point 1.1), the Froude number and power to displacement ratio
  alternative (points 1.2 and 1.3).
* Annex II: the list of components.
* Formal non-compliance (Art. 46), reporting (Art. 51), review (Art. 52), transposition
  (Art. 54), transitional periods (Art. 55), repeal (Art. 56), entry into force (Art. 57).

Not modelled: the qualitative essential requirements of Part A of Annex I beyond the points
listed above, the obligations of manufacturers, importers and distributors other than those
listed (Arts. 7, 9, 10 are Boolean inputs at most), the technical documentation (Art. 25,
Annex IX), notified bodies (Arts. 26 to 42), market surveillance and safeguard procedures
(Arts. 43 to 45), delegated and implementing acts and the committee (Arts. 47 to 50),
penalties (Art. 53), the test cycles and fuels of Part B points 2.3 to 2.5 and the statistical
method of Annexes VII and VIII.

## Checked figures and rules

* Art. 2(2)(a): thirteen classes excluded from Part A; Art. 2(2)(b): seven classes of watercraft
  whose engines are excluded from Part B, plus historical engines on historical or own-built
  watercraft and engines built for own use; Art. 2(2)(c): the watercraft of point (b) and
  watercraft built for own use are excluded from Part C.
* Art. 3(2): recreational craft from 2,5 m to 24 m hull length; Art. 3(3): personal watercraft
  of less than 4 m with a water jet pump as primary propulsion, operated on rather than within
  the hull; Art. 3(6): more than 15 % increase of rated power.
* Art. 20(1): for categories A and B, Module A1 only below 12 m, never Module A; for
  category C below 12 m, Module A only where the harmonised standards for stability and
  buoyancy are complied with; from 12 m, only B+C/D/E/F, G or H; category D and personal
  watercraft also allow Module A; Art. 20(3): components B+C/D/E/F, G or H.
* Art. 21: with the harmonised standard B+C/D/E/F, G or H; without, B+C1 or G.
* Art. 22(1), (2): with the harmonised standard A1, G or H; without, G; the Froude route
  (A, G or H) only for craft with inboard or stern drive engines without integral exhaust.
* Art. 7(3), 8(3)(a), 9(8), 13, Annex V points 2, 3, 4.2: 10 years.
* Annex I Part A point 1: A wind force exceeding 8 and significant wave height exceeding 4 m;
  B up to 8 and 4 m; C up to 6 and 2 m; D up to 4 and 0,3 m, occasional waves of 0,5 m.
* Annex I Part A point 3.7: life raft stowage for all craft of categories A and B and for craft
  of categories C and D longer than 6 m; point 3.3: means of flotation for craft of less than
  6 m susceptible to swamping; point 5.1.4: 500 N static thrust.
* Annex I Part B Table 1 (g/kWh, CO = A + B/PN^n, HC = A + B/PN^n): two-stroke SI CO 150, 600,
  1 and HC 30, 100, 0,75, NOx 10; four-stroke SI CO 150, 600, 1 and HC 6, 50, 0,75, NOx 15;
  CI CO 5, 0, 0 and HC 1,5, 2, 0,5, NOx 9,8, PT 1,0.
* Table 2 (CI, PT and HC + NOx in g/kWh): SV < 0,9 L/cyl and PN < 37 kW: Table 1; SV < 0,9 and
  37 <= PN < 75: 0,30 and 4,7 (alternatively 0,20 and 5,8 for SV below 0,9); SV < 0,9 and
  75 <= PN < 3 700: 0,15 and 5,8; PN < 3 700 and SV from 0,9 to below 1,2: 0,14 and 5,8; 1,2 to
  below 2,5: 0,12 and 5,8; 2,5 to below 3,5: 0,12 and 5,8; 3,5 to below 7,0: 0,11 and 5,8; CO
  5,0 for every CI engine.
* Table 3 (SI, CO and HC + NOx in g/kWh): stern-drive and inboard PN <= 373 kW: 75 and 5;
  373 < PN <= 485: 350 and 16; PN > 485: 350 and 22; outboard and PWC engines PN <= 4,3:
  500 - 5,0 PN and 30; 4,3 < PN <= 40: 500 - 5,0 PN and 15,7 + 50/PN^0,9; PN > 40: 300 and
  15,7 + 50/PN^0,9.
* Part B Section 3: normal life CI 480 h or 10 years; SI inboard or stern drive 480 h or
  10 years up to 373 kW, 150 h or 3 years up to 485 kW, 50 h or 1 year above; PWC 350 h or
  5 years; outboard 350 h or 10 years.
* Part C point 1.1: 67 dB for PN <= 10 kW, 72 dB for 10 < PN <= 40, 75 dB above, plus 3 dB for
  twin and multiple engine units; point 1.2: Froude number <= 1,1 and power to displacement
  ratio <= 40; point 1.3: g = 9,8 m/s2.
* Art. 54: transposition by and application from 18 January 2016; Art. 55(1): products under
  Directive 94/25/EC placed before 18 January 2017; Art. 55(2): SME outboard SI engines up to
  15 kW meeting Table 1, placed before 18 January 2020; Art. 56: repeal of Directive 94/25/EC
  from 18 January 2016; Art. 57: twentieth day after publication; Art. 51: questionnaires from
  18 January 2021 and reports from 18 January 2022, every five years; Art. 52: review report by
  18 January 2022.

## Units

Hull length in centimetres, wave height in centimetres, rated power in tenths of a kW
(`powerHW`, hectowatts), emissions in mg/kWh, swept volume in cm3 per cylinder, noise in tenths
of a dB, speed in mm/s, waterline length in mm, displacement in kg. Every threshold of the
Directive is exact in these units. The fractional exponents of Tables 1 and 3 are handled
exactly: `x <= A + B / P^(j/k)` iff `x <= A` or `(x - A)^k * P^j <= B^k` (all terms positive).

## Assumptions

* Annex I Part A point 1: the table says "exceeding 4" m for category A, the explanatory note
  "4 m and above"; since category B already covers exactly 4 m, the boundary is irrelevant to
  the least category required, which is what is modelled.
* Art. 2(2)(c)(i): "all watercraft referred to in point (b)" is read as the watercraft listed
  in point (b)(i) and the historical or own-built watercraft of point (b)(ii) fitted with a
  historical engine.
* Art. 2(2)(a)(vii): the five-year period is counted with Regulation 1182/71 Art. 3(2)(c), so it
  includes the anniversary day; a placing on the market on that day is within the period.
* Table 2: an engine outside every row (swept volume of 7,0 L/cyl or more, or rated power of
  3 700 kW or more) has no limit in the table; the model returns `none`.
* Table 1 applies to SI engines only through Art. 55(2), as point 2.1 says.
* Part C point 1.2: the power to displacement ratio uses the total rated power installed,
  while the limit of point 1.1 uses the power of a single engine.
* Art. 18(3), Annex V point 4.1: the person adapting an engine (Art. 6(4)) is not given the
  right to affix the CE marking; no provision gives it that role.
* Art. 15(3): `Person.mayDeclare` lists who assumes responsibility for compliance; an
  authorised representative may still draw up the declaration under its Art. 8 mandate.
* Art. 18(3): whether a notified body is involved in the production control phase depends on
  the modules of Annex II to Decision No 768/2008/EC, which were not read in this run; it is an
  input, except for post-construction assessment, where Annex V point 3 requires the number.
* Annex I Part A point 2.1: the format of the identification number is left to the harmonised
  standard; only the five elements and the post-construction assessment rule of Annex V point 3
  are modelled.
* Qualitative findings (intended purpose, labels, stability, whether a modification could
  cause an engine to exceed the limits) are Boolean inputs.
-/

namespace EuLaw.InternalMarket.RecreationalCraft

open EuLaw.Time
open EuLaw.InternalMarket.Accreditation (Role CEAffixing)

/-! ## Dates (Arts. 51, 52, 54 to 57) -/

/-- Art. 57: publication in OJ L 354 of 28 December 2013. -/
def published : Date := ⟨2013, 12, 28⟩

/-- Art. 57: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 57: the Directive entered into force on 17 January 2014. -/
theorem inForce_eq : inForce = ⟨2014, 1, 17⟩ := by decide

/-- Art. 54(1): transposition deadline and date from which the national measures apply. -/
def application : Date := ⟨2016, 1, 18⟩

/-- Art. 56: Directive 94/25/EC is repealed with effect from 18 January 2016. -/
def repeal94_25 : Date := ⟨2016, 1, 18⟩

/-- Art. 55(1): end of the period for products conforming to Directive 94/25/EC. -/
def transitionEnd : Date := ⟨2017, 1, 18⟩

/-- Art. 55(2): end of the period for outboard SI engines of SMEs meeting Table 1. -/
def smeOutboardEnd : Date := ⟨2020, 1, 18⟩

/-- Art. 51 first paragraph: the `k`-th questionnaire of the Member States (k = 0 is the
    first, by 18 January 2021, then every five years). -/
def questionnaireDue (k : Nat) : Date := ⟨2021 + 5 * k, 1, 18⟩

/-- Art. 51 second paragraph: the `k`-th report of the Commission (by 18 January 2022, then
    every five years). -/
def reportDue (k : Nat) : Date := ⟨2022 + 5 * k, 1, 18⟩

/-- Art. 52: the review report on emissions and design categories, by 18 January 2022. -/
def reviewDue : Date := ⟨2022, 1, 18⟩

/-- Arts. 54 to 57: the dates are in order, and the repeal coincides with application. -/
theorem dates_ordered :
    published < inForce ∧ inForce < application ∧ application < transitionEnd ∧
      transitionEnd < smeOutboardEnd ∧ repeal94_25 = application := by decide

/-- Art. 51: the first report follows the first questionnaire by one year. -/
theorem first_report_after_questionnaire : questionnaireDue 0 < reportDue 0 ∧
    reportDue 0 = reviewDue := by decide

/-! ## Definitions (Art. 3) -/

/-- Art. 3(2), (3), (10): the facts of a hull. -/
structure Hull where
  /-- Art. 3(10): hull length, measured per the harmonised standard, in centimetres. -/
  lengthCm : Nat
  /-- Art. 3(2), (3): intended for sports and leisure purposes. -/
  sportsAndLeisure : Bool := true
  /-- Art. 3(3): a propulsion engine with a water jet pump is the primary source of
      propulsion. -/
  waterJetPrimary : Bool := false
  /-- Art. 3(3): designed to be operated by persons sitting, standing or kneeling on, rather
      than within the confines of, the hull. -/
  operatedOnHull : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(3): personal watercraft, less than 4 m in hull length. -/
def Hull.isPersonalWatercraft (h : Hull) : Bool :=
  h.sportsAndLeisure && decide (h.lengthCm < 400) && h.waterJetPrimary && h.operatedOnHull

/-- Art. 3(2): recreational craft, other than personal watercraft, of hull length from 2,5 m to
    24 m, regardless of the means of propulsion. -/
def Hull.isRecreationalCraft (h : Hull) : Bool :=
  h.sportsAndLeisure && !h.isPersonalWatercraft && decide (250 ≤ h.lengthCm) &&
    decide (h.lengthCm ≤ 2400)

/-- Art. 3(1): watercraft are recreational craft or personal watercraft. -/
def Hull.isWatercraft (h : Hull) : Bool := h.isRecreationalCraft || h.isPersonalWatercraft

/-- Art. 3(2), (3): a hull is never both a recreational craft and a personal watercraft. -/
theorem craft_pwc_exclusive (h : Hull) :
    ¬ (h.isRecreationalCraft = true ∧ h.isPersonalWatercraft = true) := by
  intro ⟨h1, h2⟩
  simp [Hull.isRecreationalCraft, h2] at h1

/-- Art. 3(2): recreational craft measure between 2,5 m and 24 m inclusive. -/
theorem craft_length_bounds (h : Hull) (hr : h.isRecreationalCraft = true) :
    250 ≤ h.lengthCm ∧ h.lengthCm ≤ 2400 := by
  simp [Hull.isRecreationalCraft] at hr
  omega

/-- Art. 3(3): personal watercraft measure less than 4 m, with no lower bound. -/
theorem pwc_length_bound (h : Hull) (hp : h.isPersonalWatercraft = true) : h.lengthCm < 400 := by
  simp [Hull.isPersonalWatercraft] at hp
  omega

/-- Art. 3(6): a modification is a major engine modification if it could cause the engine to
    exceed the limits of Part B of Annex I or increases the rated power by more than 15 %. -/
def majorEngineModification (couldExceedLimits : Bool) (oldPowerHW newPowerHW : Nat) : Bool :=
  couldExceedLimits || decide (oldPowerHW * 115 < newPowerHW * 100)

/-- Art. 3(6): an increase of exactly 15 % is not major. -/
theorem fifteen_percent_not_major : majorEngineModification false 1000 1150 = false := by decide

/-- Art. 3(6): an increase above 15 % is major. -/
theorem above_fifteen_percent_major : majorEngineModification false 1000 1151 = true := by decide

/-- Art. 3(7): a conversion is a major craft conversion if it changes the means of propulsion,
    involves a major engine modification, or may make the watercraft fail the essential
    requirements. -/
def majorCraftConversion (changesPropulsion majorEngineMod mayFailRequirements : Bool) : Bool :=
  changesPropulsion || majorEngineMod || mayFailRequirements

/-! ## Scope (Arts. 1 and 2, Annex II) -/

/-- Annex II: the components of watercraft covered when placed on the market separately
    (Art. 2(1)(c)). -/
inductive Component where
  /-- Annex II(1): ignition-protected equipment for inboard and stern drive petrol engines and
      petrol tank spaces. -/
  | ignitionProtected
  /-- Annex II(2): start-in-gear protection devices for outboard engines. -/
  | startInGearProtection
  /-- Annex II(3): steering wheels, steering mechanisms and cable assemblies. -/
  | steering
  /-- Annex II(4): fuel tanks for fixed installations and fuel hoses. -/
  | fuelTanksAndHoses
  /-- Annex II(5): prefabricated hatches and port lights. -/
  | hatchesAndPortLights
  deriving DecidableEq, Repr

/-- Annex II: all five components. -/
def Component.all : List Component :=
  [.ignitionProtected, .startInGearProtection, .steering, .fuelTanksAndHoses,
    .hatchesAndPortLights]

/-- Annex II: the list is complete and has five entries. -/
theorem Component.all_complete (c : Component) : c ∈ Component.all ∧ Component.all.length = 5 := by
  cases c <;> decide

/-- Art. 2(1): the kinds of products covered (Art. 1: requirements for their design and
    manufacture and their free movement). -/
inductive ProductKind where
  /-- Art. 2(1)(a), (b), (f): a completed recreational craft or personal watercraft, including
      one after a major craft conversion. -/
  | watercraft
  /-- Art. 2(1)(a), (b): partly completed recreational craft or personal watercraft. -/
  | partlyCompletedWatercraft
  /-- Art. 2(1)(c): a component of Annex II placed on the market separately. -/
  | component
  /-- Art. 2(1)(d), (e): a propulsion engine installed or intended for installation, including
      one after a major engine modification. -/
  | propulsionEngine
  deriving DecidableEq, Repr

/-- Art. 2(2): the classes of watercraft excluded from some requirements. Each constructor
    stands for the class with its conditions (labelling, design before 1950, not placed on the
    market) met; the five-year condition for own use is checked by `ownUseKeepsExclusion`. -/
inductive Exclusion where
  /-- Art. 2(2)(a)(i), (b)(i): intended solely for racing, labelled as such (including rowing
      racing and training boats). -/
  | racing
  /-- Art. 2(2)(a)(ii): canoes and kayaks propelled solely by human power, gondolas, pedalos. -/
  | humanPowered
  /-- Art. 2(2)(a)(iii): surfboards propelled solely by wind, operated standing. -/
  | windSurfboard
  /-- Art. 2(2)(a)(iv): surfboards. -/
  | surfboard
  /-- Art. 2(2)(a)(v): original historical watercraft and individual replicas designed before
      1950, built predominantly with original materials, labelled as such. -/
  | historical
  /-- Art. 2(2)(a)(vi), (b)(i): experimental watercraft not placed on the Union market. -/
  | experimental
  /-- Art. 2(2)(a)(vii), (c)(ii): watercraft built for own use (Art. 3(4)). -/
  | ownUse
  /-- Art. 2(2)(a)(viii), (b)(i): watercraft specifically intended to be crewed and to carry
      passengers for commercial purposes, whatever the number of passengers. -/
  | commercialPassenger
  /-- Art. 2(2)(a)(ix), (b)(i): submersibles. -/
  | submersible
  /-- Art. 2(2)(a)(x), (b)(i): air cushion vehicles. -/
  | airCushion
  /-- Art. 2(2)(a)(xi), (b)(i): hydrofoils. -/
  | hydrofoil
  /-- Art. 2(2)(a)(xii): external combustion steam powered watercraft. -/
  | steam
  /-- Art. 2(2)(a)(xiii), (b)(i): amphibious vehicles. -/
  | amphibious
  deriving DecidableEq, Repr

/-- Art. 2(2)(b)(i): the classes whose propulsion engines are excluded from Part B. -/
def Exclusion.partB : Exclusion → Bool
  | .racing | .experimental | .commercialPassenger | .submersible | .airCushion | .hydrofoil
  | .amphibious => true
  | _ => false

/-- Art. 2(2)(c): the classes excluded from Part C: those of point (b)(i) and watercraft built
    for own use. -/
def Exclusion.partC (e : Exclusion) : Bool := e.partB || e == .ownUse

/-- Art. 2(2)(a)(vii): the five-year period runs from putting into service. -/
def ownUsePeriodEnd (putIntoService : Date) : Date := putIntoService.addMonths 60

/-- Art. 2(2)(a)(vii), (b)(iii), (c)(ii): an own-built watercraft keeps its exclusion unless it
    is placed on the Union market within the five-year period (anniversary day included). -/
def ownUseKeepsExclusion (putIntoService : Date) (placed : Option Date) : Bool :=
  match placed with
  | none => true
  | some p => decide (ownUsePeriodEnd putIntoService < p)

/-- Art. 2(2): the facts relevant to the exclusions. -/
structure ScopeFacts where
  /-- Art. 2(2)(a): the class of the watercraft, if excluded. -/
  exclusion : Option Exclusion := none
  /-- Art. 2(2)(b)(ii): the engine is an original or individual replica of a historical
      propulsion engine based on a pre-1950 design and not produced in series. -/
  historicEngine : Bool := false
  /-- Art. 2(2)(b)(iii): the propulsion engine was built for own use, and not placed on the
      market within five years of putting the watercraft into service. -/
  ownUseEngine : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(2)(b)(ii): a historical engine fitted on historical or own-built watercraft. -/
def ScopeFacts.historicEngineOnListed (f : ScopeFacts) : Bool :=
  f.historicEngine && (f.exclusion == some .historical || f.exclusion == some .ownUse)

/-- Art. 2(2)(a): Part A (design and construction) applies unless the watercraft is in one of
    the thirteen excluded classes. -/
def ScopeFacts.partA (f : ScopeFacts) : Bool := f.exclusion.isNone

/-- Art. 2(2)(b): Part B (exhaust emissions) applies to the propulsion engine unless excluded
    under point (i), (ii) or (iii). -/
def ScopeFacts.partB (f : ScopeFacts) : Bool :=
  !(f.exclusion.any Exclusion.partB) && !f.historicEngineOnListed && !f.ownUseEngine

/-- Art. 2(2)(c): Part C (noise emissions) applies unless the watercraft is one of point (b) or
    built for own use. -/
def ScopeFacts.partC (f : ScopeFacts) : Bool :=
  !(f.exclusion.any Exclusion.partC) && !f.historicEngineOnListed

/-- Art. 2(2)(b), (c): a watercraft subject to Part C is subject to Part B, except where only
    its engine is excluded as built for own use (point (b)(iii)), which `hno` rules out. -/
theorem partC_le_partB_exclusion (f : ScopeFacts) (h : f.partC = true) (hno : f.ownUseEngine = false) :
    f.partB = true := by
  cases f with
  | mk e he oe =>
    cases e with
    | none => simp_all [ScopeFacts.partC, ScopeFacts.partB]
    | some x =>
      cases x <;> simp_all [ScopeFacts.partC, ScopeFacts.partB, Exclusion.partC,
        Exclusion.partB, ScopeFacts.historicEngineOnListed]

/-- Art. 2(2)(a), (b): a historical watercraft is excluded from Part A, but its modern engine is
    subject to Part B (counterexample to "excluded from the Directive"). -/
theorem historical_modern_engine :
    ({ exclusion := some .historical } : ScopeFacts).partA = false ∧
      ({ exclusion := some .historical } : ScopeFacts).partB = true := by decide

/-- Art. 2(2)(b)(ii): with a historical engine it escapes Part B too. -/
theorem historical_historic_engine :
    ({ exclusion := some .historical, historicEngine := true } : ScopeFacts).partB = false := by
  decide

/-- Art. 2(2)(a)(vii), (c)(ii): an own-built watercraft is outside Parts A and C but its engine,
    unless itself built for own use, is subject to Part B. -/
theorem ownUse_partB :
    ({ exclusion := some .ownUse } : ScopeFacts).partA = false ∧
      ({ exclusion := some .ownUse } : ScopeFacts).partB = true ∧
      ({ exclusion := some .ownUse } : ScopeFacts).partC = false := by decide

/-- Art. 2(2): an ordinary watercraft is subject to all three Parts (non-vacuity). -/
theorem ordinary_all_parts :
    ({} : ScopeFacts).partA = true ∧ ({} : ScopeFacts).partB = true ∧
      ({} : ScopeFacts).partC = true := by decide

/-- Art. 2(3): a watercraft placed on the market for recreational purposes is covered even if
    it could also be used for charter or for sports and leisure training. -/
def coveredDespiteCharter (placedForRecreation _alsoCharterOrTraining : Bool) : Bool :=
  placedForRecreation

/-- Art. 2(3): possible charter use does not take a recreational watercraft out of scope. -/
theorem charter_irrelevant (c : Bool) : coveredDespiteCharter true c = true := rfl

/-! ## Essential requirements and free movement (Arts. 4 to 6) -/

/-- Art. 4(1), (2): a product may be made available or put into service only if it does not
    endanger persons, property or the environment when correctly maintained and used, and meets
    the applicable essential requirements of Annex I. -/
def mayBeMadeAvailable (safe meetsAnnexI : Bool) : Bool := safe && meetsAnnexI

/-- Art. 5: national navigation provisions are allowed if they protect the environment, the
    fabric or safety of waterways, do not require modification of conforming watercraft, and are
    justified and proportionate. -/
def navigationRuleAllowed (legitimateAim requiresModification justified proportionate : Bool) :
    Bool :=
  legitimateAim && !requiresModification && justified && proportionate

/-- Art. 5: a rule requiring modification of conforming watercraft is never allowed. -/
theorem navigation_no_modification (a j p : Bool) : navigationRuleAllowed a true j p = false := by
  simp [navigationRuleAllowed]

/-- Art. 6(4): stages of Directive 97/68/EC that qualify (point 4.1.2 of its Annex I). -/
inductive NRMMStage where
  /-- Stage III A. -/
  | IIIA
  /-- Stage III B. -/
  | IIIB
  /-- Stage IV. -/
  | IV
  /-- Any other stage. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(4): the legal basis for the free movement of a propulsion engine. -/
inductive EngineBasis where
  /-- Art. 6(4)(a): complies with this Directive. -/
  | thisDirective
  /-- Art. 6(4)(b): type-approved under Directive 97/68/EC. -/
  | nrmm (s : NRMMStage)
  /-- Art. 6(4)(c): type-approved under Regulation (EC) No 595/2009. -/
  | heavyDuty
  deriving DecidableEq, Repr

/-- Art. 6(4): the facts of a propulsion engine on the market. -/
structure EngineMarketing where
  /-- Art. 6(4): the basis relied on. -/
  basis : EngineBasis := .thisDirective
  /-- Art. 6(4)(b), (c): the engine is installed in a watercraft. -/
  installed : Bool := true
  /-- Art. 6(4): it complies with this Directive (for (b) and (c), apart from Part B of
      Annex I). -/
  compliesDirective : Bool := true
  /-- Art. 6(4) second subparagraph: the engine has been adapted for installation. -/
  adapted : Bool := false
  /-- Art. 6(4) second subparagraph: the adapter has declared (Art. 15) that it still meets the
      exhaust requirements of 97/68/EC or 595/2009. -/
  adapterDeclared : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(4): Member States may not impede the engine. -/
def EngineMarketing.protected (e : EngineMarketing) : Bool :=
  match e.basis with
  | .thisDirective => e.compliesDirective
  | .nrmm s =>
    e.installed && s != .other && e.compliesDirective && (!e.adapted || e.adapterDeclared)
  | .heavyDuty => e.installed && e.compliesDirective && (!e.adapted || e.adapterDeclared)

/-- Art. 6(4)(b): a loose engine approved under Directive 97/68/EC is not covered. -/
theorem nrmm_needs_installation :
    ({ basis := .nrmm .IIIA, installed := false } : EngineMarketing).protected = false := by
  decide

/-- Art. 6(4) second subparagraph: an adapted engine needs the adapter's declaration. -/
theorem adapted_needs_declaration :
    ({ basis := .heavyDuty, adapted := true } : EngineMarketing).protected = false ∧
      ({ basis := .heavyDuty, adapted := true, adapterDeclared := true } :
        EngineMarketing).protected = true := by decide

/-- Art. 6(5): a non-compliant product may be shown at trade fairs only with a visible sign that
    it does not comply and will not be made available until it does. -/
def mayShowAtFair (complies visibleSign : Bool) : Bool := complies || visibleSign

/-- Art. 6(2), Art. 15(5), Annex III: partly completed watercraft move freely with the
    declaration that they are to be completed by others. -/
def partlyCompletedFree (annexIIIDeclaration : Bool) : Bool := annexIIIDeclaration

/-! ## Economic operators and private importers (Arts. 7 to 13) -/

/-- Art. 11: an importer or distributor placing the product on the market under its own name or
    trademark, or modifying it so that compliance may be affected, is a manufacturer (the same
    rule as Art. 10 of the Low Voltage Directive, reused). -/
def effectiveRole (r : Role) (ownNameOrMark modifiesAffectingCompliance : Bool) : Role :=
  LowVoltage.effectiveRole r ownNameOrMark modifiesAffectingCompliance

/-- Art. 11: a distributor that rebrands the craft becomes the manufacturer. -/
theorem rebranding_distributor : effectiveRole .distributor true false = .manufacturer := rfl

/-- Art. 8(1) to (3): a written mandate covering at least the 10-year documents, information on
    request and cooperation, and excluding Art. 7(1) and the technical documentation (the same
    rule as Art. 7 of the Low Voltage Directive, reused). -/
def mandateValid (written : Bool) (tasks : List LowVoltage.ManufacturerTask) : Bool :=
  LowVoltage.mandateValid written tasks

/-- Art. 8(2): a mandate to draw up the technical documentation is invalid. -/
theorem mandate_no_techdoc (w : Bool) (ts : List LowVoltage.ManufacturerTask) :
    mandateValid w (.drawUpTechnicalDocumentation :: ts) = false :=
  LowVoltage.mandate_no_techdoc w ts

/-- Art. 7(3), Art. 8(3)(a), Art. 9(8): technical documentation and declaration are kept for
    10 years after placing on the market. -/
def retentionEnd (placed : Date) : Date := LowVoltage.retentionEnd placed

/-- Art. 13(1), (2): operators and private importers identify their suppliers (and operators
    their customers) for 10 years after being supplied or supplying. -/
def identificationEnd (event : Date) : Date := LowVoltage.identificationEnd event

/-- Art. 13(1): the period after supplying never ends before the period after being supplied. -/
theorem identification_order {received supplied : Date} (h1 : received.Valid)
    (h2 : supplied.Valid) (h : received ≤ supplied) :
    identificationEnd received ≤ identificationEnd supplied :=
  LowVoltage.identification_order h1 h2 h

/-- Art. 13(1), (2): who must be identified on request. -/
inductive Identified where
  /-- Art. 13(1)(a), (2): the supplier. -/
  | supplier
  /-- Art. 13(1)(b): the customer. -/
  | customer
  deriving DecidableEq, Repr

/-- Art. 13: a private importer identifies only its supplier; economic operators both. -/
def mustIdentify (privateImporter : Bool) : Identified → Bool
  | .supplier => true
  | .customer => !privateImporter

/-- Art. 12(1) to (3): a private importer may put the product into service, where the
    manufacturer has not fulfilled its responsibilities, only if it has ensured conformity with
    Art. 4(1) and Annex I, carried out the duties of Art. 7(2), (3), (7) and (9), has the
    technical documentation (drawn up with appropriate expertise if needed) and has the notified
    body's name and address marked on the product. -/
def privateImporterMayPutIntoService (manufacturerFulfilled conforms art7Duties technicalDoc
    notifiedBodyMarked : Bool) : Bool :=
  manufacturerFulfilled || (conforms && art7Duties && technicalDoc && notifiedBodyMarked)

/-! ## Declarations and CE marking (Arts. 14 to 18) -/

/-- Art. 15(4), (5): the declaration that accompanies a product. -/
inductive DeclarationKind where
  /-- Art. 15(1) to (4), Annex IV: EU declaration of conformity. -/
  | euDeclaration
  /-- Art. 15(5), Annex III: declaration for partly completed watercraft. -/
  | annexIII
  deriving DecidableEq, Repr

/-- Art. 15(4), (5): watercraft, separately placed components and propulsion engines carry the
    EU declaration of conformity; partly completed watercraft the Annex III declaration. -/
def ProductKind.declaration : ProductKind → DeclarationKind
  | .partlyCompletedWatercraft => .annexIII
  | _ => .euDeclaration

/-- Art. 17(1): watercraft, components and propulsion engines are subject to CE marking;
    partly completed watercraft are not. -/
def ProductKind.ceMarking : ProductKind → Bool
  | .partlyCompletedWatercraft => false
  | _ => true

/-- Arts. 15 and 17: a product carries the CE marking exactly when it carries an EU
    declaration of conformity. -/
theorem ce_iff_euDeclaration (k : ProductKind) :
    k.ceMarking = true ↔ k.declaration = .euDeclaration := by
  cases k <;> decide

/-- Art. 14, Art. 17(2): grounds of the presumption of conformity. -/
def presumedConforming (bearsCE harmonisedStandardsApplied : Bool) : Bool :=
  bearsCE || harmonisedStandardsApplied

/-- Art. 15(3), Annex IV point 3: who assumes responsibility by drawing up the declaration. -/
inductive Person where
  /-- A role of Regulation 765/2008 (manufacturer, authorised representative, importer,
      distributor, other). -/
  | role (r : Role)
  /-- Art. 3(17): private importer. -/
  | privateImporter
  /-- Art. 6(4) second subparagraph: the person adapting an engine. -/
  | engineAdapter
  /-- Art. 19(3), (4): the person placing on the market after a major modification or
      conversion or a change of intended purpose, or selling an own-built craft early. -/
  | pcaPerson
  deriving DecidableEq, Repr

/-- Art. 15(3), Annex IV point 3: the persons who assume responsibility for compliance by drawing
    up the EU declaration (an authorised representative may draw it up on the manufacturer's
    behalf under Art. 8, without assuming that responsibility). -/
def Person.mayDeclare : Person → Bool
  | .role .manufacturer | .privateImporter | .engineAdapter | .pcaPerson => true
  | _ => false

/-- Art. 18(1): where the CE marking is placed. -/
inductive CEPlace where
  /-- Art. 18(1), Annex I Part A point 2.2: on the builder's plate. -/
  | buildersPlate
  /-- Art. 18(1): on the engine. -/
  | onEngine
  /-- Art. 18(1): on the product itself. -/
  | onProduct
  /-- Art. 18(1): on the packaging and the accompanying documents. -/
  | packagingAndDocuments
  deriving DecidableEq, Repr

/-- Art. 18(1): watercraft on the builder's plate, engines on the engine, components on the
    product or, where not possible or warranted, on packaging and documents. -/
def cePlacementOk (k : ProductKind) (fitsOnComponent : Bool) (p : CEPlace) : Bool :=
  match k with
  | .watercraft => p == .buildersPlate
  | .propulsionEngine => p == .onEngine
  | .component => p == .onProduct || (!fitsOnComponent && p == .packagingAndDocuments)
  | .partlyCompletedWatercraft => false

/-- Art. 16, Art. 18(3), Annex V point 4.1: who may affix the CE marking. Art. 16 refers to
    Art. 30 of Regulation 765/2008 (manufacturer or authorised representative); after a
    post-construction assessment the person of Art. 19(2) to (4) affixes it. -/
def Person.mayAffixCE (p : Person) (afterPCA : Bool) : Bool :=
  match p with
  | .role r => r.mayAffixCE
  | .privateImporter | .pcaPerson => afterPCA
  | .engineAdapter => false  -- assumption: no provision gives the adapter this role

/-- Art. 18(3), Annex V point 4.1: the person of Art. 19(3) affixes the marking after a
    post-construction assessment, although Art. 30(1) of Regulation 765/2008, applied alone,
    would not allow anyone but the manufacturer or representative to do so. -/
theorem pca_person_beyond_765 :
    Person.mayAffixCE .pcaPerson true = true ∧
      ({ affixedBy := .other } : CEAffixing).lawful = false := by decide

/-- Art. 18(2), (3): the facts of a CE marking on a product. -/
structure CEFacts where
  /-- Art. 18(1): where it is placed. -/
  place : CEPlace := .buildersPlate
  /-- Art. 18(1): visible, legible and indelible. -/
  visibleLegibleIndelible : Bool := true
  /-- Art. 18(2): affixed before placing on the market or putting into service. -/
  beforePlacing : Bool := true
  /-- Art. 18(3): a notified body is involved in the production control phase (depends on the
      module of Decision No 768/2008/EC; input). -/
  notifiedBodyInProduction : Bool := false
  /-- Art. 18(3): the product went through post-construction assessment. -/
  postConstruction : Bool := false
  /-- Art. 18(3): the notified body's identification number follows the CE marking. -/
  nbNumberFollows : Bool := false
  deriving DecidableEq, Repr

/-- Art. 18(3): the identification number is required where a notified body is involved in the
    production control phase or in the post-construction assessment. -/
def CEFacts.numberRequired (c : CEFacts) : Bool := c.notifiedBodyInProduction || c.postConstruction

/-- Art. 18(1) to (3): the marking is correctly affixed on a product of kind `k`. -/
def CEFacts.ok (c : CEFacts) (k : ProductKind) (fitsOnComponent : Bool) : Bool :=
  cePlacementOk k fitsOnComponent c.place && c.visibleLegibleIndelible && c.beforePlacing &&
    (!c.numberRequired || c.nbNumberFollows)

/-- Art. 18(3): after post-construction assessment the number must follow the marking. -/
theorem pca_needs_number :
    ({ postConstruction := true } : CEFacts).ok .watercraft true = false := by decide

/-! ## Annex I Part A: design categories, identification, plate -/

/-- Annex I Part A point 1: watercraft design categories. -/
inductive DesignCategory where
  /-- Wind force exceeding 8 (Beaufort), significant wave height exceeding 4 m. -/
  | A
  /-- Wind force up to 8, significant wave height up to 4 m. -/
  | B
  /-- Wind force up to 6, significant wave height up to 2 m. -/
  | C
  /-- Wind force up to 4, significant wave height up to 0,3 m (occasional waves of 0,5 m). -/
  | D
  deriving DecidableEq, Repr

/-- Annex I Part A point 1: the upper limits of wind force (Beaufort) and significant wave
    height (cm) a category is designed for; category A has none (abnormal conditions aside). -/
def DesignCategory.limits : DesignCategory → Option (Nat × Nat)
  | .A => none
  | .B => some (8, 400)
  | .C => some (6, 200)
  | .D => some (4, 30)

/-- Annex I Part A point 1, note D: maximum height of occasional waves for category D (cm). -/
def occasionalWaveD : Nat := 50

/-- Annex I Part A point 1: the order of categories, D the least demanding. -/
def DesignCategory.rank : DesignCategory → Nat
  | .A => 3
  | .B => 2
  | .C => 1
  | .D => 0

/-- Annex I Part A point 1: the category is designed for the given wind force and significant
    wave height. -/
def DesignCategory.covers (c : DesignCategory) (wind waveCm : Nat) : Bool :=
  match c.limits with
  | none => true
  | some (w, h) => decide (wind ≤ w) && decide (waveCm ≤ h)

/-- Annex I Part A point 1: a higher category covers whatever a lower one covers. -/
theorem covers_mono {c d : DesignCategory} (hcd : c.rank ≤ d.rank) {wind wave : Nat}
    (h : c.covers wind wave = true) : d.covers wind wave = true := by
  cases c <;> cases d <;>
    simp_all [DesignCategory.covers, DesignCategory.limits, DesignCategory.rank] <;> omega

/-- Annex I Part A point 1: the least category designed for the given conditions. -/
def requiredCategory (wind waveCm : Nat) : DesignCategory :=
  if wind ≤ 4 ∧ waveCm ≤ 30 then .D
  else if wind ≤ 6 ∧ waveCm ≤ 200 then .C
  else if wind ≤ 8 ∧ waveCm ≤ 400 then .B
  else .A

/-- Annex I Part A point 1: the required category covers the conditions. -/
theorem requiredCategory_covers (wind wave : Nat) :
    (requiredCategory wind wave).covers wind wave = true := by
  unfold requiredCategory
  by_cases h1 : wind ≤ 4 ∧ wave ≤ 30
  · simp [h1, DesignCategory.covers, DesignCategory.limits]
  · by_cases h2 : wind ≤ 6 ∧ wave ≤ 200
    · simp [h1, h2, DesignCategory.covers, DesignCategory.limits]
    · by_cases h3 : wind ≤ 8 ∧ wave ≤ 400
      · simp [h1, h2, h3, DesignCategory.covers, DesignCategory.limits]
      · simp [h1, h2, h3, DesignCategory.covers, DesignCategory.limits]

/-- Annex I Part A point 1: any category covering the conditions is at least the required one. -/
theorem requiredCategory_least (c : DesignCategory) (wind wave : Nat)
    (h : c.covers wind wave = true) : (requiredCategory wind wave).rank ≤ c.rank := by
  unfold requiredCategory
  cases c <;>
    simp only [DesignCategory.covers, DesignCategory.limits, Bool.and_eq_true,
      decide_eq_true_eq] at h <;>
    (repeat' split) <;> simp only [DesignCategory.rank] <;> omega

/-- Annex I Part A point 3.7: life raft stowage points are required for recreational craft of
    categories A and B, and of categories C and D longer than 6 m. -/
def lifeRaftStowage (c : DesignCategory) (lengthCm : Nat) : Bool :=
  match c with
  | .A | .B => true
  | .C | .D => decide (600 < lengthCm)

/-- Annex I Part A point 3.7: a 6 m category C craft needs no stowage point, a 6,01 m one does. -/
theorem lifeRaft_threshold : lifeRaftStowage .C 600 = false ∧ lifeRaftStowage .C 601 = true := by
  decide

/-- Annex I Part A point 3.3: watercraft of less than 6 m susceptible to swamping in their
    design category need means of flotation in the swamped condition. -/
def swampedFlotationRequired (lengthCm : Nat) (susceptibleToSwamping : Bool) : Bool :=
  decide (lengthCm < 600) && susceptibleToSwamping

/-- Annex I Part A point 5.1.4: an outboard engine needs a start-in-gear protection device
    unless its static thrust is below 500 N or a throttle limiting device limits it to 500 N at
    starting. -/
def startInGearDeviceRequired (staticThrustN : Nat) (throttleLimitedTo500 : Bool) : Bool :=
  !(decide (staticThrustN < 500) || throttleLimitedTo500)

/-- Annex I Part A point 2.1: the watercraft identification number (format details are in the
    harmonised standard). -/
structure CIN where
  /-- Point 2.1(1): country code of the manufacturer. -/
  countryCode : String
  /-- Point 2.1(2): unique code of the manufacturer assigned by the national authority. -/
  manufacturerCode : String
  /-- Point 2.1(3): unique serial number. -/
  serial : String
  /-- Point 2.1(4): month of production. -/
  month : Nat
  /-- Point 2.1(4): year of production. -/
  year : Nat
  /-- Point 2.1(5): model year. -/
  modelYear : Nat
  deriving DecidableEq, Repr

/-- Annex I Part A point 2.1: the five elements are present. -/
def CIN.complete (c : CIN) : Bool :=
  !c.countryCode.isEmpty && !c.manufacturerCode.isEmpty && !c.serial.isEmpty &&
    decide (1 ≤ c.month) && decide (c.month ≤ 12) && decide (0 < c.year) &&
    decide (0 < c.modelYear)

/-- Annex V point 3: after post-construction assessment the notified body has the number
    affixed with its country of establishment, its post-construction assessment code, the serial
    number of the certificate and the month and year of the assessment (also as model year). -/
def pcaCIN (nbCountry nbPcaCode certificateSerial : String) (assessed : Date) : CIN :=
  { countryCode := nbCountry, manufacturerCode := nbPcaCode, serial := certificateSerial,
    month := assessed.month, year := assessed.year, modelYear := assessed.year }

/-- Annex V point 3: the post-construction number carries the assessment date, not the
    production date. -/
theorem pcaCIN_date (a b c : String) (d : Date) :
    (pcaCIN a b c d).year = d.year ∧ (pcaCIN a b c d).modelYear = d.year := ⟨rfl, rfl⟩

/-- Annex I Part A point 2.2, Annex V point 4.3: the builder's plate. -/
structure BuildersPlate where
  /-- Point 2.2(a): manufacturer's name or mark and contact address (with those of the
      notified body after post-construction assessment). -/
  manufacturerContact : Bool := true
  /-- Point 2.2(a), Annex V: contact details of the notified body. -/
  notifiedBodyContact : Bool := false
  /-- Point 2.2(b): CE marking. -/
  ceMarking : Bool := true
  /-- Point 2.2(c): design category. -/
  category : Option DesignCategory := none
  /-- Point 2.2(d): maximum recommended load in kg (point 3.6, without fixed tank contents). -/
  maxLoadKg : Option Nat := none
  /-- Point 2.2(e): recommended number of persons. -/
  persons : Option Nat := none
  /-- Point 2.2, Art. 18(1): mounted separately from the identification number. -/
  separateFromCIN : Bool := true
  /-- Annex V point 4.3: the words "post-construction assessment". -/
  pcaWords : Bool := false
  deriving DecidableEq, Repr

/-- Annex I Part A point 2.2, Annex V point 4.3: the plate is complete. -/
def BuildersPlate.ok (p : BuildersPlate) (afterPCA : Bool) : Bool :=
  p.manufacturerContact && p.ceMarking && p.category.isSome && p.maxLoadKg.isSome &&
    p.persons.isSome && p.separateFromCIN && (!afterPCA || (p.notifiedBodyContact && p.pcaWords))

/-! ## Annex I Part B: exhaust emissions -/

/-- Annex I Part B: ignition type. -/
inductive Ignition where
  /-- Spark ignition (SI). -/
  | spark
  /-- Compression ignition (CI). -/
  | compression
  deriving DecidableEq, Repr

/-- Annex I Part B Table 1: two-stroke or four-stroke (SI engines). -/
inductive Stroke where
  /-- Two-stroke. -/
  | two
  /-- Four-stroke. -/
  | four
  deriving DecidableEq, Repr

/-- Annex I Part B Table 3, Part C: installation of the engine. -/
inductive Installation where
  /-- Stern-drive or inboard engine. -/
  | sternDriveOrInboard
  /-- Outboard engine. -/
  | outboard
  /-- Engine of a personal watercraft. -/
  | personalWatercraft
  deriving DecidableEq, Repr

/-- Annex I Part B: an engine. -/
structure Engine where
  /-- Ignition type. -/
  ignition : Ignition := .spark
  /-- Stroke (relevant to Table 1). -/
  stroke : Stroke := .four
  /-- Installation (relevant to Table 3 and Section 3). -/
  installation : Installation := .outboard
  /-- Rated engine power PN in tenths of a kW. -/
  powerHW : Nat
  /-- Table 2: swept volume SV in cm3 per cylinder (CI engines). -/
  sweptCm3 : Nat := 0
  deriving DecidableEq, Repr

/-- Annex I Part B: measured specific emissions in mg/kWh. -/
structure Emissions where
  /-- Carbon monoxide. -/
  co : Nat
  /-- Hydrocarbons. -/
  hc : Nat
  /-- Nitrogen oxides. -/
  nox : Nat
  /-- Particulates. -/
  pt : Nat := 0
  deriving DecidableEq, Repr

/-- Annex I Part B Tables 1 and 3: a limit `a + b / PN^(j/k)` in mg/kWh, PN in kW. -/
structure PowerLaw where
  /-- The constant A. -/
  a : Nat
  /-- The constant B. -/
  b : Nat
  /-- Numerator of the exponent n. -/
  j : Nat
  /-- Denominator of the exponent n. -/
  k : Nat
  deriving DecidableEq, Repr

/-- Helper for Annex I Part B Tables 1 and 3: a constant limit. -/
def PowerLaw.const (a : Nat) : PowerLaw := ⟨a, 0, 0, 1⟩

/-- Helper for Annex I Part B Tables 1 and 3: `x ≤ a + b / (p/10)^(j/k)`, computed exactly as
    `x ≤ a ∨ (x - a)^k * p^j ≤ b^k * 10^j` with `p` in tenths of a kW. -/
def PowerLaw.ok (l : PowerLaw) (powerHW x : Nat) : Bool :=
  decide (x ≤ l.a) || decide ((x - l.a) ^ l.k * powerHW ^ l.j ≤ l.b ^ l.k * 10 ^ l.j)

/-- Helper for Annex I Part B: a lower emission also meets a limit. -/
theorem PowerLaw.ok_mono (l : PowerLaw) (p : Nat) {x y : Nat} (hxy : x ≤ y)
    (h : l.ok p y = true) : l.ok p x = true := by
  unfold PowerLaw.ok at *
  by_cases hx : x ≤ l.a
  · simp [hx]
  · have hy : ¬ y ≤ l.a := by omega
    simp only [hy, decide_false, Bool.false_or, decide_eq_true_eq] at h
    have h1 : x - l.a ≤ y - l.a := by omega
    have h2 : (x - l.a) ^ l.k ≤ (y - l.a) ^ l.k := Nat.pow_le_pow_left h1 l.k
    have h3 := Nat.mul_le_mul_right (p ^ l.j) h2
    simp only [hx, decide_false, Bool.false_or, decide_eq_true_eq]
    omega

/-- Helper for Annex I Part B: the limit is stricter at higher power, so an emission meeting it
    at a higher power meets it at a lower one. -/
theorem PowerLaw.ok_power_antitone (l : PowerLaw) {p q : Nat} (hpq : p ≤ q) (x : Nat)
    (h : l.ok q x = true) : l.ok p x = true := by
  unfold PowerLaw.ok at *
  by_cases hx : x ≤ l.a
  · simp [hx]
  · simp only [hx, decide_false, Bool.false_or, decide_eq_true_eq] at h ⊢
    have h2 : p ^ l.j ≤ q ^ l.j := Nat.pow_le_pow_left hpq l.j
    have h3 := Nat.mul_le_mul_left ((x - l.a) ^ l.k) h2
    omega

/-- Annex I Part B Table 1: the engine types. -/
inductive Table1Type where
  /-- Two-stroke spark ignition. -/
  | twoStrokeSI
  /-- Four-stroke spark ignition. -/
  | fourStrokeSI
  /-- Compression ignition. -/
  | ci
  deriving DecidableEq, Repr

/-- Annex I Part B Table 1: the type of an engine. -/
def Engine.table1Type (e : Engine) : Table1Type :=
  match e.ignition, e.stroke with
  | .compression, _ => .ci
  | .spark, .two => .twoStrokeSI
  | .spark, .four => .fourStrokeSI

/-- Annex I Part B Table 1: CO limit A + B/PN^n (mg/kWh). -/
def table1CO : Table1Type → PowerLaw
  | .twoStrokeSI | .fourStrokeSI => ⟨150000, 600000, 1, 1⟩
  | .ci => ⟨5000, 0, 0, 1⟩

/-- Annex I Part B Table 1: HC limit A + B/PN^n (mg/kWh); n = 0,75 or 0,5. -/
def table1HC : Table1Type → PowerLaw
  | .twoStrokeSI => ⟨30000, 100000, 3, 4⟩
  | .fourStrokeSI => ⟨6000, 50000, 3, 4⟩
  | .ci => ⟨1500, 2000, 1, 2⟩

/-- Annex I Part B Table 1: NOx limit (mg/kWh). -/
def table1NOx : Table1Type → Nat
  | .twoStrokeSI => 10000
  | .fourStrokeSI => 15000
  | .ci => 9800

/-- Annex I Part B Table 1: PT limit (mg/kWh), CI engines only. -/
def table1PT : Table1Type → Option Nat
  | .ci => some 1000
  | _ => none

/-- Annex I Part B point 2.1, Table 1: the emissions meet the Table 1 limits. -/
def table1Compliant (t : Table1Type) (powerHW : Nat) (m : Emissions) : Bool :=
  (table1CO t).ok powerHW m.co && (table1HC t).ok powerHW m.hc && decide (m.nox ≤ table1NOx t) &&
    (match table1PT t with
     | none => true
     | some l => decide (m.pt ≤ l))

/-- Annex I Part B Table 2: the rows for CI engines. -/
inductive CIRow where
  /-- SV < 0,9 and PN < 37: the values of Table 1. -/
  | table1
  /-- SV < 0,9 and 37 ≤ PN < 75. -/
  | small37to75
  /-- SV < 0,9 and 75 ≤ PN < 3 700. -/
  | small75up
  /-- 0,9 ≤ SV < 1,2, PN < 3 700. -/
  | sv09to12
  /-- 1,2 ≤ SV < 2,5, PN < 3 700. -/
  | sv12to25
  /-- 2,5 ≤ SV < 3,5, PN < 3 700. -/
  | sv25to35
  /-- 3,5 ≤ SV < 7,0, PN < 3 700. -/
  | sv35to70
  deriving DecidableEq, Repr

/-- Annex I Part B Table 2: the row of a CI engine (SV in cm3 per cylinder, PN in tenths of a
    kW); `none` outside the table. -/
def ciRow (sv p : Nat) : Option CIRow :=
  if sv < 900 then
    (if p < 370 then some .table1
     else if p < 750 then some .small37to75
     else if p < 37000 then some .small75up
     else none)
  else if p < 37000 then
    (if sv < 1200 then some .sv09to12
     else if sv < 2500 then some .sv12to25
     else if sv < 3500 then some .sv25to35
     else if sv < 7000 then some .sv35to70
     else none)
  else none

/-- Annex I Part B Table 2: PT and HC + NOx limits (mg/kWh) of a row; `none` for the Table 1
    row. -/
def CIRow.limits : CIRow → Option (Nat × Nat)
  | .table1 => none
  | .small37to75 => some (300, 4700)
  | .small75up => some (150, 5800)
  | .sv09to12 => some (140, 5800)
  | .sv12to25 => some (120, 5800)
  | .sv25to35 => some (120, 5800)
  | .sv35to70 => some (110, 5800)

/-- Annex I Part B Table 2, footnote (++): CO limit of every CI engine (mg/kWh). -/
def ciCO : Nat := 5000

/-- Annex I Part B point 2.2, Table 2 with footnotes (+) and (++): a CI engine meets the limits;
    `none` if no row applies. -/
def ciCompliant (sv p : Nat) (m : Emissions) : Option Bool :=
  match ciRow sv p with
  | none => none
  | some r =>
    match r.limits with
    | none => some (table1Compliant .ci p m)
    | some (pt, hn) =>
      some (decide (m.co ≤ ciCO) &&
        ((decide (m.pt ≤ pt) && decide (m.hc + m.nox ≤ hn)) ||
          (r == .small37to75 && decide (m.pt ≤ 200) && decide (m.hc + m.nox ≤ 5800))))

/-- Annex I Part B Table 3: CO limit of SI engines (mg/kWh). -/
def siCO (i : Installation) (p : Nat) : Nat :=
  match i with
  | .sternDriveOrInboard => if p ≤ 3730 then 75000 else 350000
  | .outboard | .personalWatercraft => if p ≤ 400 then 500000 - 500 * p else 300000

/-- Annex I Part B Table 3: HC + NOx limit of SI engines (mg/kWh), with 15,7 + 50/PN^0,9 for
    outboard and PWC engines above 4,3 kW. -/
def siHCNOx (i : Installation) (p : Nat) : PowerLaw :=
  match i with
  | .sternDriveOrInboard =>
    if p ≤ 3730 then .const 5000 else if p ≤ 4850 then .const 16000 else .const 22000
  | .outboard | .personalWatercraft =>
    if p ≤ 43 then .const 30000 else ⟨15700, 50000, 9, 10⟩

/-- Annex I Part B point 2.2, Table 3: an SI engine meets the limits. -/
def siCompliant (i : Installation) (p : Nat) (m : Emissions) : Bool :=
  decide (m.co ≤ siCO i p) && (siHCNOx i p).ok p (m.hc + m.nox)

/-- Annex I Part B point 2: the engine meets the exhaust limits applying from 18 January 2016;
    `none` if Table 2 has no row for it. -/
def exhaustCompliant (e : Engine) (m : Emissions) : Option Bool :=
  match e.ignition with
  | .compression => ciCompliant e.sweptCm3 e.powerHW m
  | .spark => some (siCompliant e.installation e.powerHW m)

/-- Annex I Part B Table 3: the outboard CO rows join at 40 kW (500 - 5 x 40 = 300). -/
theorem outboard_co_continuous : siCO .outboard 400 = 300000 ∧ siCO .outboard 401 = 300000 := by
  decide

/-- Annex I Part B Table 3: the outboard CO limit never rises with power. -/
theorem outboard_co_antitone {p q : Nat} (h : p ≤ q) : siCO .outboard q ≤ siCO .outboard p := by
  unfold siCO
  by_cases hp : p ≤ 400 <;> by_cases hq : q ≤ 400 <;> simp [hp, hq] <;> omega

/-- Annex I Part B Table 3: for stern-drive and inboard engines the limits rise with power
    (counterexample to "more power, stricter limit"). -/
theorem sternDrive_limits_rise :
    siCO .sternDriveOrInboard 3730 < siCO .sternDriveOrInboard 3731 ∧
      (siHCNOx .sternDriveOrInboard 3730).a < (siHCNOx .sternDriveOrInboard 3731).a ∧
      (siHCNOx .sternDriveOrInboard 4850).a < (siHCNOx .sternDriveOrInboard 4851).a := by decide

/-- Annex I Part B Table 3: the HC + NOx limit of outboard engines is not monotone at 4,3 kW:
    29,5 g/kWh passes at 4,3 kW (limit 30) but fails at 4,4 kW (limit about 28,9). -/
theorem outboard_hcnox_jump :
    (siHCNOx .outboard 43).ok 43 29500 = true ∧ (siHCNOx .outboard 44).ok 44 29500 = false := by
  decide

/-- Annex I Part B Table 2: footnote (+) lets a 50 kW engine with SV below 0,9 meet PT 0,20 and
    HC + NOx 5,8 instead of 0,30 and 4,7. -/
theorem ci_footnote_alternative :
    ciCompliant 500 500 ⟨1000, 1000, 4500, 180⟩ = some true ∧
      ciCompliant 1000 500 ⟨1000, 1000, 4500, 180⟩ = some false := by decide

/-- Annex I Part B Table 2: no row covers a swept volume of 7,0 L/cyl or more. -/
theorem ci_outside_table (p : Nat) (m : Emissions) : ciCompliant 7000 p m = none := by
  unfold ciCompliant ciRow
  by_cases hp : p < 37000 <;> simp [hp]

/-- Art. 55(2): an outboard SI engine of an SME up to 15 kW meeting Table 1 and placed on the
    market before 18 January 2020 may not be impeded. -/
def smeOutboardProtected (e : Engine) (sme : Bool) (placed : Date) (m : Emissions) : Bool :=
  e.ignition == .spark && e.installation == .outboard && decide (e.powerHW ≤ 150) && sme &&
    table1Compliant e.table1Type e.powerHW m && decide (placed < smeOutboardEnd)

/-- Annex I Part B Section 3: the normal life of the engine (hours of operation, years), the
    first reached ending it. -/
def normalLife (e : Engine) : Nat × Nat :=
  match e.ignition, e.installation with
  | .compression, _ => (480, 10)
  | .spark, .sternDriveOrInboard =>
    if e.powerHW ≤ 3730 then (480, 10) else if e.powerHW ≤ 4850 then (150, 3) else (50, 1)
  | .spark, .personalWatercraft => (350, 5)
  | .spark, .outboard => (350, 10)

/-- Annex I Part B Section 3: the engine is still within its normal life. -/
def withinNormalLife (e : Engine) (hours years : Nat) : Bool :=
  decide (hours < (normalLife e).1) && decide (years < (normalLife e).2)

/-- Annex I Part B Section 3: for SI inboard engines the normal life shortens as power rises. -/
theorem inboard_life_antitone {p q : Nat} (h : p ≤ q) :
    (normalLife { installation := .sternDriveOrInboard, powerHW := q }).1 ≤
      (normalLife { installation := .sternDriveOrInboard, powerHW := p }).1 := by
  simp only [normalLife]
  by_cases h1 : p ≤ 3730 <;> by_cases h2 : q ≤ 3730 <;> by_cases h3 : p ≤ 4850 <;>
    by_cases h4 : q ≤ 4850 <;> simp [h1, h2, h3, h4] <;> omega

/-- Annex I Part B point 1.1: the engine marking. -/
structure EngineMarking where
  /-- Point 1.1(a): manufacturer's name or mark and contact address. -/
  manufacturer : Bool := true
  /-- Point 1.1(a): name and contact address of the person adapting the engine. -/
  adapter : Bool := false
  /-- Point 1.1(b): engine type and, if applicable, engine family. -/
  typeAndFamily : Bool := true
  /-- Point 1.1(c): unique serial number. -/
  serial : Bool := true
  /-- Point 1.1(d): CE marking. -/
  ceMarking : Bool := true
  deriving DecidableEq, Repr

/-- Annex I Part B point 1.1: the marking is complete for an engine adapted or not. -/
def EngineMarking.ok (m : EngineMarking) (adapted : Bool) : Bool :=
  m.manufacturer && (!adapted || m.adapter) && m.typeAndFamily && m.serial && m.ceMarking

/-! ## Annex I Part C: noise emissions -/

/-- Annex I Part C introduction, Art. 22: the products subject to the noise requirements. -/
inductive NoiseProduct where
  /-- Recreational craft with inboard or stern drive engines without integral exhaust. -/
  | craftInboardNoIntegral
  /-- Personal watercraft. -/
  | personalWatercraft
  /-- Outboard engines. -/
  | outboardEngine
  /-- Stern drive engines with integral exhaust. -/
  | sternDriveIntegral
  deriving DecidableEq, Repr

/-- Annex I Part C point 1.1: maximum sound pressure level LpASmax in tenths of a dB, by rated
    power of a single engine (tenths of a kW), with 3 dB more for twin and multiple engines. -/
def noiseLimit (powerHW : Nat) (multipleEngines : Bool) : Nat :=
  (if powerHW ≤ 100 then 670 else if powerHW ≤ 400 then 720 else 750) +
    (if multipleEngines then 30 else 0)

/-- Annex I Part C point 1.1: the noise limit never falls as power rises. -/
theorem noiseLimit_mono {p q : Nat} (h : p ≤ q) (m : Bool) : noiseLimit p m ≤ noiseLimit q m := by
  unfold noiseLimit
  by_cases h1 : p ≤ 100 <;> by_cases h2 : q ≤ 100 <;> by_cases h3 : p ≤ 400 <;>
    by_cases h4 : q ≤ 400 <;> cases m <;> simp [h1, h2, h3, h4] <;> omega

/-- Annex I Part C point 1.1: the noise limit lies between 67 and 78 dB. -/
theorem noiseLimit_bounds (p : Nat) (m : Bool) : 670 ≤ noiseLimit p m ∧ noiseLimit p m ≤ 780 := by
  unfold noiseLimit
  by_cases h1 : p ≤ 100 <;> by_cases h3 : p ≤ 400 <;> cases m <;> simp [h1, h3]

/-- Annex I Part C points 1.2, 1.3: the Froude number Fn = V / sqrt(g lwl) with g = 9,8 is at
    most 1,1, i.e. V^2 ≤ 11,858 lwl; with V in mm/s and lwl in mm, v^2 ≤ 11 858 l. -/
def froudeOk (speedMmS lwlMm : Nat) : Bool := decide (speedMmS * speedMmS ≤ 11858 * lwlMm)

/-- Annex I Part C points 1.2, 1.3: the power to displacement ratio PN / D (kW per tonne) is at
    most 40, i.e. 5 p ≤ 2 d with p in tenths of a kW and d in kg. -/
def powerDisplacementOk (powerHW displacementKg : Nat) : Bool :=
  decide (5 * powerHW ≤ 2 * displacementKg)

/-- Annex I Part C point 1.2: craft with inboard or stern drive engines without integral exhaust
    are deemed to comply if Fn ≤ 1,1 and the power to displacement ratio is ≤ 40, with engine
    and exhaust installed to the engine manufacturer's specifications. -/
def deemedQuiet (n : NoiseProduct) (speedMmS lwlMm powerHW displacementKg : Nat)
    (installedToSpec : Bool) : Bool :=
  n == .craftInboardNoIntegral && froudeOk speedMmS lwlMm &&
    powerDisplacementOk powerHW displacementKg && installedToSpec

/-- Annex I Part C points 1.1, 1.2: compliance by measurement (limit by the rated power of a
    single engine, `powerHW`) or, for craft, by the Froude route (`froude` carries speed,
    waterline length, total rated power installed, displacement and installation). -/
def noiseCompliant (n : NoiseProduct) (powerHW : Nat) (multipleEngines : Bool)
    (measuredDdB : Option Nat) (froude : Option (Nat × Nat × Nat × Nat × Bool)) : Bool :=
  (match measuredDdB with
   | some l => decide (l ≤ noiseLimit powerHW multipleEngines)
   | none => false) ||
  (match froude with
   | some (v, lwl, total, d, inst) => deemedQuiet n v lwl total d inst
   | none => false)

/-- Annex I Part C point 1.2: the Froude route is not open to personal watercraft. -/
theorem pwc_no_froude (v l p d : Nat) (i : Bool) :
    deemedQuiet .personalWatercraft v l p d i = false := by
  simp [deemedQuiet]

/-! ## Conformity assessment (Arts. 19 to 24, Annex V) -/

/-- Arts. 20 to 23: conformity assessment modules of Annex II to Decision No 768/2008/EC and the
    post-construction assessment of Annex V. -/
inductive Module where
  /-- Module A: internal production control. -/
  | A
  /-- Module A1: internal production control plus supervised product testing. -/
  | A1
  /-- Module B with Module C. -/
  | BC
  /-- Module B with Module D. -/
  | BD
  /-- Module B with Module E. -/
  | BE
  /-- Module B with Module F. -/
  | BF
  /-- Module B with Module C1 (Art. 21(b)(i)). -/
  | BC1
  /-- Module G: unit verification. -/
  | G
  /-- Module H: full quality assurance. -/
  | H
  /-- Annex V: post-construction assessment (Module PCA). -/
  | PCA
  deriving DecidableEq, Repr

/-- Arts. 20 to 22: Module B together with Module C, D, E or F. -/
def bPlus : List Module := [.BC, .BD, .BE, .BF]

/-- Art. 20: the product whose design and construction is assessed. -/
inductive DesignProduct where
  /-- Art. 20(1): a recreational craft of the given category and hull length (cm);
      `stabilityBuoyancyStandards` says that the harmonised standards on points 3.2 and 3.3 of
      Part A of Annex I are complied with. -/
  | craft (c : DesignCategory) (lengthCm : Nat) (stabilityBuoyancyStandards : Bool)
  /-- Art. 20(2): a personal watercraft. -/
  | personalWatercraft
  /-- Art. 20(3): a component. -/
  | component
  deriving DecidableEq, Repr

/-- Art. 20(1) to (3): the modules available for design and construction. -/
def designModules : DesignProduct → List Module
  | .craft c len std =>
    match c with
    | .A | .B => if len < 1200 then .A1 :: bPlus ++ [.G, .H] else bPlus ++ [.G, .H]
    | .C =>
      if len < 1200 then
        (if std then [.A, .A1] ++ bPlus ++ [.G, .H] else .A1 :: bPlus ++ [.G, .H])
      else bPlus ++ [.G, .H]
    | .D => [.A, .A1] ++ bPlus ++ [.G, .H]
  | .personalWatercraft => [.A, .A1] ++ bPlus ++ [.G, .H]
  | .component => bPlus ++ [.G, .H]

/-- Art. 20(1)(a): Module A is never available for categories A and B. -/
theorem no_moduleA_offshore (c : DesignCategory) (hc : c = .A ∨ c = .B) (len : Nat) (s : Bool) :
    Module.A ∉ designModules (.craft c len s) := by
  rcases hc with rfl | rfl <;> simp only [designModules] <;> split <;> decide

/-- Art. 20(1): from 12 m, every category allows only B + C/D/E/F, G or H, except D. -/
theorem long_craft_modules (c : DesignCategory) (hc : c ≠ .D) (len : Nat) (hl : 1200 ≤ len)
    (s : Bool) : designModules (.craft c len s) = bPlus ++ [.G, .H] := by
  have : ¬ len < 1200 := by omega
  cases c with
  | D => exact absurd rfl hc
  | _ => simp only [designModules, this, ↓reduceIte]

/-- Art. 20(1): Modules G and H are always available for design and construction. -/
theorem G_H_always (d : DesignProduct) : Module.G ∈ designModules d ∧ Module.H ∈ designModules d := by
  cases d with
  | craft c len s =>
    cases c <;> simp only [designModules] <;> (repeat' split) <;> decide
  | personalWatercraft => decide
  | component => decide

/-- Art. 20(1)(b)(i): for category C below 12 m, Module A depends on the harmonised standards on
    stability and buoyancy. -/
theorem categoryC_moduleA :
    Module.A ∈ designModules (.craft .C 800 true) ∧ Module.A ∉ designModules (.craft .C 800 false) := by
  decide

/-- Art. 21: the modules for exhaust emissions, depending on whether tests use the harmonised
    standard. -/
def exhaustModules (harmonisedStandard : Bool) : List Module :=
  if harmonisedStandard then bPlus ++ [.G, .H] else [.BC1, .G]

/-- Art. 22: how noise is assessed. -/
inductive NoiseRoute where
  /-- Tests with the harmonised standard for noise measurement. -/
  | harmonisedStandard
  /-- Tests without the harmonised standard. -/
  | otherTests
  /-- The Froude number and power to displacement ratio method. -/
  | froude
  deriving DecidableEq, Repr

/-- Art. 22(1), (2): the modules for noise emissions; the Froude route exists only for craft
    with inboard or stern drive engines without integral exhaust (Art. 22(1)(c)). -/
def noiseModules (n : NoiseProduct) : NoiseRoute → List Module
  | .harmonisedStandard => [.A1, .G, .H]
  | .otherTests => [.G]
  | .froude => if n == .craftInboardNoIntegral then [.A, .G, .H] else []

/-- Arts. 21 and 22: without the harmonised standard, Module G is always available and Module H
    never. -/
theorem no_standard_unit_verification (n : NoiseProduct) :
    Module.G ∈ exhaustModules false ∧ Module.H ∉ exhaustModules false ∧
      noiseModules n .otherTests = [.G] := by
  cases n <;> decide

/-- Art. 19(1) to (4): who must assess the product. -/
inductive Assessor where
  /-- Art. 19(1): the manufacturer before placing on the market. -/
  | manufacturer
  /-- Art. 19(2): a private importer before putting into service. -/
  | privateImporter (manufacturerAssessed : Bool)
  /-- Art. 19(3): a person placing on the market or putting into service an engine or watercraft
      after a major modification or conversion, or changing the intended purpose of a
      watercraft so that it falls within the Directive. -/
  | modifierOrConverter
  /-- Art. 19(4): a person placing on the market a watercraft built for own use within five
      years of putting it into service (`putIntoService`, `placed`). -/
  | ownBuilder (putIntoService placed : Date)
  deriving DecidableEq, Repr

/-- Art. 19: the procedure to follow. -/
inductive Procedure where
  /-- Art. 19(1): the modules of Arts. 20 to 22. -/
  | modules
  /-- Art. 19(2) to (4), Art. 23, Annex V: post-construction assessment. -/
  | postConstruction
  /-- No assessment by this person. -/
  | noneRequired
  deriving DecidableEq, Repr

/-- Art. 19(1) to (4): the procedure that applies. -/
def procedure : Assessor → Procedure
  | .manufacturer => .modules
  | .privateImporter assessed => if assessed then .noneRequired else .postConstruction
  | .modifierOrConverter => .postConstruction
  | .ownBuilder s p => if ownUseKeepsExclusion s (some p) then .noneRequired else .postConstruction

/-- Art. 19(4), Art. 2(2)(a)(vii): selling an own-built boat on the fifth anniversary of putting
    it into service still requires post-construction assessment; the day after, it does not. -/
theorem ownBuilder_five_years :
    procedure (.ownBuilder ⟨2020, 6, 1⟩ ⟨2025, 6, 1⟩) = .postConstruction ∧
      procedure (.ownBuilder ⟨2020, 6, 1⟩ ⟨2025, 6, 2⟩) = .noneRequired := by decide

/-- Art. 23, Annex V: the steps of the post-construction assessment. -/
structure PCAFacts where
  /-- Annex V point 2: application lodged with a notified body with documents and technical
      file. -/
  applicationLodged : Bool := true
  /-- Annex V point 3: certificate and report issued by the notified body. -/
  certificateIssued : Bool := true
  /-- Annex V points 3, 4.1: notified body number next to the CE marking. -/
  nbNumberAffixed : Bool := true
  /-- Annex V point 4.1: CE marking affixed by the person placing on the market. -/
  ceAffixed : Bool := true
  /-- Annex V point 4.2: EU declaration of conformity drawn up. -/
  declaration : Bool := true
  /-- Annex V points 3, 4.3: for watercraft, identification number and builder's plate with
      "post-construction assessment". -/
  cinAndPlate : Bool := true
  deriving DecidableEq, Repr

/-- Art. 23, Annex V: the assessment is complete (the plate and number only for watercraft). -/
def PCAFacts.complete (f : PCAFacts) (watercraft : Bool) : Bool :=
  f.applicationLodged && f.certificateIssued && f.nbNumberAffixed && f.ceAffixed &&
    f.declaration && (!watercraft || f.cinAndPlate)

/-- Annex V points 2, 3, 4.2: the documents, the certificate and the declaration are kept for
    10 years after the assessment or the certificate. -/
def pcaRetentionEnd (certificate : Date) : Date := retentionEnd certificate

/-- Art. 24(3): accredited in-house bodies under Modules A1 and C1 may not be used. -/
def inHouseBodyAllowed (_m : Module) : Bool := false

/-- Art. 24(1): a Module B production type may cover several versions if the differences do not
    affect safety and performance and the versions are referred to in the certificate. -/
def versionsCovered (noEffectOnSafety referencedInCertificate : Bool) : Bool :=
  noEffectOnSafety && referencedInCertificate

/-! ## Formal non-compliance (Art. 46) -/

/-- Art. 46(1)(a) to (g): the formal findings (the same list as Art. 22(1) of the Low Voltage
    Directive, reused; Art. 46(1)(c), (d) also cover the Annex III declaration). -/
def findings (f : LowVoltage.FormalFacts) : List LowVoltage.Finding := LowVoltage.findings f

/-- Art. 46(1), (2): the Member State's response. -/
inductive Art46Response where
  /-- No formal non-compliance. -/
  | none
  /-- Art. 46(1): require the operator or private importer to end it. -/
  | requireEnd
  /-- Art. 46(2): restrict or prohibit making available, recall or withdrawal. -/
  | restrictMarket
  /-- Art. 46(2): for a product imported by a private importer for own use, prohibit or
      restrict its use. -/
  | restrictUse
  deriving DecidableEq, Repr

/-- Art. 46(1), (2): the response, given whether the non-compliance persists and whether the
    product was imported by a private importer for own use. -/
def art46Response (f : LowVoltage.FormalFacts) (persists privateImport : Bool) : Art46Response :=
  if (findings f).isEmpty then .none
  else if !persists then .requireEnd
  else if privateImport then .restrictUse
  else .restrictMarket

/-- Art. 46(2): restriction of use only concerns private imports. -/
theorem restrictUse_private (f : LowVoltage.FormalFacts) (p : Bool)
    (h : art46Response f p false = .restrictUse) : False := by
  unfold art46Response at h
  by_cases h1 : (findings f).isEmpty <;> by_cases h2 : p <;> simp [h1, h2] at h

/-! ## Transitional period (Art. 55) -/

/-- Art. 55(1): Member States may not impede a product complying with this Directive, or one
    complying with Directive 94/25/EC placed on the market or put into service before
    18 January 2017. -/
def mayNotBeImpeded (placed : Date) (compliesNew complies94_25 : Bool) : Bool :=
  compliesNew || (complies94_25 && decide (placed < transitionEnd))

/-- Art. 55(1): the last day for an old-Directive product is 17 January 2017. -/
theorem art55_cutoff : mayNotBeImpeded ⟨2017, 1, 17⟩ false true = true ∧
    mayNotBeImpeded ⟨2017, 1, 18⟩ false true = false := by decide

/-- Art. 58 of 32013L0053: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art58Addressees : List String := ["Member States"]

end EuLaw.InternalMarket.RecreationalCraft

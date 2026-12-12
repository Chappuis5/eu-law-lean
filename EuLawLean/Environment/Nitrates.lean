import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Council Directive 91/676/EEC: the Nitrates Directive

Source: <https://eur-lex.europa.eu/eli/dir/1991/676/oj>, consolidated text 01991L0676-20260302
(<https://eur-lex.europa.eu/eli/dir/1991/676/2026-03-02/eng>), as amended by Regulations (EC)
No 1882/2003 and No 1137/2008 (committee procedure, Arts. 7 to 9 and the last subparagraph of
Annex III(2)) and Commission Directive (EU) 2026/288 (Annex III(2)(c), processed livestock
manure, "RENURE"). The Directive was notified to the Member States on 19 December 1991
(footnote to Art. 12(1)).

## Scope of the model

Modelled:
* the objective (Art. 1) and the definitions used (Art. 2(a), (b), (g), (k));
* identification of waters under Art. 3(1) and Annex I A: groundwater containing or able to
  contain more than 50 mg/l nitrates (Annex I A.2), surface freshwaters above the Directive
  75/440/EEC concentration of 50 mg/l (Annex I A.1, as read in C-293/97 Standley), eutrophic
  waters (Annex I A.3);
* designation of vulnerable zones (Art. 3(2), with the "significant contribution" test of
  C-293/97), notification within six months (Art. 3(2) and (4)), review at least every four
  years (Art. 3(4)) and the whole-territory option (Art. 3(5));
* codes of good agricultural practice (Art. 4(1)(a), Annex II A and B);
* action programmes (Art. 5): the two-year and one-year establishment periods (Art. 5(1)),
  implementation within four years (Art. 5(4)), review at least every four years (Art. 5(7)),
  the monitoring points of Art. 5(6) and the right of individuals recognised in C-197/18;
* Annex III: storage capacity (point 1(2)), the balance of point 1(3) as a numeric test, the
  livestock manure cap of 170 kg N per hectare and year (point 2), the 210 kg option of the
  first four-year programme (point 2(a)), different amounts justified on objective criteria
  and examined by the Commission under Art. 9(2) (point 2(b)), and the additional 80 kg N for
  processed manure materials (point 2(c), Directive 2026/288) with its quality conditions (i)
  to (iv) as numbers and conditions (v) to (x) as inputs;
* monitoring (Art. 6(1)): the four-year repetition and the eight-year exception below 25 mg/l
  (Art. 6(1)(b)), the four-yearly eutrophication review (Art. 6(1)(c));
* reports every four years, due six months after each period (Art. 10);
* the transposition period of two years (Art. 12(1)).

Not modelled: the cross-border concertation of Art. 3(3), the content of Art. 4(1)(b) and
4(2), Art. 5(2), (3) and (5) beyond inputs, the reference methods (Art. 6(2), Annex IV),
the Commission's powers (Arts. 7 to 9, 11), the content of the reports (Annex V) and
Art. 12(2), (3) and 13.

## Assumptions

* Concentrations are in micrograms per litre, so 50 mg/l is 50 000. "More than 50 mg/l" is
  strict: exactly 50 mg/l does not identify a water (`not_identified_at_limit`).
* Annex I A.1 refers to the concentration "laid down in accordance with Directive 75/440/EEC";
  C-293/97 Standley (para. 10 and operative part 1) gives it as 50 mg/l. Directive 75/440/EEC
  has since been repealed by the Water Framework Directive 2000/60/EC; the figure is kept as
  `surfaceLimit`.
* Identification under Art. 3(1) does not depend on the origin of the nitrates; designation
  of the land draining into the water under Art. 3(2) requires, after C-293/97, that
  agricultural sources make a significant contribution. That assessment is an input.
* Lakes and other freshwater bodies (Annex I A.3) are surface freshwaters, so both A.1 and A.3
  apply to them; estuaries, coastal and marine waters fall only under A.3.
* Periods run under Regulation (EEC, Euratom) No 1182/71 (`Reg1182_71.periodEndDate`): a
  period ending on a Saturday, Sunday or holiday is extended. The two-year periods from
  19 December 1991 therefore end on Monday 20 December 1993 (19 December 1993 was a Sunday).
  Holidays are a parameter. `calendarEnd` gives the date before that extension.
* "At least every four years" (Arts. 3(4), 5(7), 6(1)(b) and (c)) is read as: the next review
  takes place no later than the same calendar day four years after the previous one.
* Art. 6(1)(b): the eight-year exception needs at least one previous sample, all below
  25 mg/l, and no new factor.
* Art. 10(1): the k-th four-year period ends 4(k + 1) years after the notification date.
* Annex III(1)(3): the balance is read as "the nitrogen supply does not exceed the foreseeable
  requirement of the crops".
* Annex III(2)(a): the 210 kg option is read per action programme: it lapses when the first
  four-year programme ends (`inFirstProgramme` is an input, so a reading per zone is possible).
* Annex III(2)(b): a different amount counts only once justified on objective criteria and
  examined by the Commission under Art. 9(2) (the committee procedure); before that the
  170 kg cap applies.
* Annex III(2)(c): processed manure is still livestock manure (Art. 2(g)). The unprocessed
  manure stays under the applicable amount, and all manure, processed materials included,
  under 170 + 80 = 250 kg N per hectare (or the applicable amount if higher). Whether the
  80 kg stacks on top of a point (b) amount is not settled by the text ("above the amount of
  170 kg"); this model does not stack it (`totalCeiling`).
* Areas are in ares (1 ha = 100 a) and manure in kg N per year, to avoid division.
-/

namespace EuLaw.Environment.Nitrates

open EuLaw.Time

/-! ## Arts. 1 and 2: objective and definitions -/

/-- Art. 12(1), footnote: the date on which the Directive was notified to the Member States. -/
def notificationDate : Date := ⟨1991, 12, 19⟩

/-- Art. 2(a), (b) and Annex I A: the kinds of water the identification criteria refer to. -/
inductive WaterKind where
  /-- Art. 2(a) and Annex I A.2. -/
  | groundwater
  /-- Art. 2(b) and Annex I A.1 and A.3: rivers, natural freshwater lakes and other freshwater bodies. -/
  | surfaceFreshwater
  /-- Annex I A.3. -/
  | estuary
  /-- Annex I A.3. -/
  | coastal
  /-- Annex I A.3. -/
  | marine
  deriving DecidableEq, Repr

/-- Art. 3(1) and Annex I A: the state of a water. Nitrate concentrations are in micrograms
    per litre; `projectedUg` is the concentration the water could reach "if action pursuant to
    Article 5 is not taken". -/
structure Water where
  /-- Annex I A: kind of water. -/
  kind : WaterKind
  /-- Annex I A.1 and A.2: measured nitrate concentration, µg/l. -/
  nitrateUg : Nat
  /-- Annex I A.1 and A.2: concentration it could reach without Art. 5 action, µg/l. -/
  projectedUg : Nat
  /-- Annex I A.3 and Art. 2(i): found to be eutrophic. -/
  eutrophic : Bool
  /-- Annex I A.3: may become eutrophic in the near future without Art. 5 action. -/
  mayBecomeEutrophic : Bool
  deriving DecidableEq, Repr

/-! ## Art. 3(1) and Annex I: identification of polluted waters -/

/-- Annex I A.2: 50 mg/l nitrates in groundwater, in µg/l. -/
def groundwaterLimit : Nat := 50000

/-- Annex I A.1: the Directive 75/440/EEC concentration for surface freshwaters, 50 mg/l
    (C-293/97 Standley, operative part 1), in µg/l. -/
def surfaceLimit : Nat := 50000

/-- Annex I A.1 and A.2: the water contains, or could contain without Art. 5 action, more
    than `limit`. -/
def exceeds (limit : Nat) (w : Water) : Bool :=
  decide (w.nitrateUg > limit) || decide (w.projectedUg > limit)

/-- Annex I A.3: eutrophic, or may become so in the near future without Art. 5 action. -/
def eutrophicCriterion (w : Water) : Bool := w.eutrophic || w.mayBecomeEutrophic

/-- Art. 3(1) and Annex I A: the water is to be identified as affected, or liable to be
    affected, by pollution. -/
def identified (w : Water) : Bool :=
  match w.kind with
  | .groundwater => exceeds groundwaterLimit w
  | .surfaceFreshwater => exceeds surfaceLimit w || eutrophicCriterion w
  | .estuary | .coastal | .marine => eutrophicCriterion w

/-- Art. 3(2) and C-293/97 Standley, operative part 1: land draining into an identified water
    is to be designated as a vulnerable zone when agricultural sources make a significant
    contribution to its pollution. -/
def mustDesignate (w : Water) (significantAgriculturalContribution : Bool) : Bool :=
  identified w && significantAgriculturalContribution

/-- Art. 3(2), (5) and Art. 5: the two ways of applying the action programmes. -/
inductive Approach where
  /-- Art. 3(2): designated vulnerable zones. -/
  | zones
  /-- Art. 3(5): action programmes throughout the national territory. -/
  | wholeTerritory
  deriving DecidableEq, Repr

/-- Art. 3(5): a Member State applying action programmes throughout its territory is exempt
    from identifying specific vulnerable zones. -/
def mustIdentifyZones : Approach → Bool
  | .zones => true
  | .wholeTerritory => false

/-- Art. 5(6), second subparagraph: under the whole-territory approach nitrate content is
    monitored at selected measuring points. -/
def measuringPointsRequired : Approach → Bool
  | .zones => false
  | .wholeTerritory => true

/-- Art. 5(4) and (5), Annex I A.2 and C-197/18 Wasserleitungsverband Nördliches Burgenland:
    individuals can require the authorities to amend the action programme or adopt additional
    measures when agriculture contributes significantly and the groundwater exceeds, or could
    exceed without those measures, 50 mg/l at one or more measuring points (Art. 5(6)).
    Each point is given as (measured, projected) in µg/l. -/
def individualsCanRequireMeasures (points : List (Nat × Nat))
    (significantAgriculturalContribution : Bool) : Bool :=
  significantAgriculturalContribution &&
    points.any (fun p => decide (p.1 > groundwaterLimit) || decide (p.2 > groundwaterLimit))

/-! ## Time limits (Arts. 3, 4, 5, 10 and 12) -/

/-- Helper for Arts. 3, 4, 5, 6, 10 and 12: end of a period under Regulation 1182/71,
    weekends and the holidays `hol` extending it. -/
def deadline (hol : List Date) (event : Date) (p : Reg1182_71.Period) : Date :=
  Reg1182_71.periodEndDate hol event p

/-- Helper for Arts. 3, 4, 5, 6, 10 and 12: the calendar end of a period, before the
    extension of Art. 3(4) of Regulation 1182/71. -/
def calendarEnd (event : Date) (p : Reg1182_71.Period) : Date :=
  Date.ofDays (Reg1182_71.Period.lastDay event p)

/-- Art. 12(1): transposition within two years of notification. The same two-year period
    governs the initial designation (Art. 3(2)), the codes of good agricultural practice
    (Art. 4(1)) and the first monitoring (Art. 6(1)(a)). -/
def transpositionDeadline (hol : List Date) : Date :=
  deadline hol notificationDate (.years 2)

/-- Arts. 3(2) and 3(4): the Commission is notified of a designation, revision or addition
    within six months. -/
def designationNotificationDeadline (hol : List Date) (designation : Date) : Date :=
  deadline hol designation (.months 6)

/-- Art. 5(1): action programmes within two years of the initial designation, or within one
    year of an additional designation under Art. 3(4). -/
def actionProgrammeDeadline (hol : List Date) (designation : Date) (initial : Bool) : Date :=
  deadline hol designation (if initial then .years 2 else .years 1)

/-- Art. 5(4): an action programme is implemented within four years of its establishment. -/
def implementationDeadline (hol : List Date) (established : Date) : Date :=
  deadline hol established (.years 4)

/-- Art. 10(1): end of the k-th four-year reporting period (k = 0 is the first) following
    notification. -/
def reportPeriodEnd (k : Nat) : Date := notificationDate.addMonths (48 * (k + 1))

/-- Art. 10(2): the report is due within six months of the end of its period. -/
def reportDeadline (hol : List Date) (k : Nat) : Date :=
  deadline hol (reportPeriodEnd k) (.months 6)

/-! ## Reviews and monitoring intervals (Arts. 3(4), 5(7), 6(1)) -/

/-- Arts. 3(4), 5(7) and 6(1)(b), (c): the general review interval, four years. -/
def reviewMonths : Nat := 48

/-- Arts. 3(4), 5(7) and 6(1): the next review comes no later than `months` after the
    previous one. -/
def withinInterval (months : Nat) (prev next : Date) : Bool :=
  decide (next.toDays ≤ (prev.addMonths months).toDays)

/-- Arts. 3(4), 5(7) and 6(1): every consecutive pair of review dates respects the
    interval. -/
def chainOk (months : Nat) : List Date → Bool
  | a :: b :: rest => withinInterval months a b && chainOk months (b :: rest)
  | _ => true

/-- Art. 6(1)(b): repetition interval of the monitoring programme in months: four years, or
    eight years where every previous sample was below 25 mg/l (25 000 µg/l) and no new factor
    likely to increase the nitrate content has appeared. -/
def monitoringIntervalMonths (samplesUg : List Nat) (newFactor : Bool) : Nat :=
  if !samplesUg.isEmpty && samplesUg.all (fun s => decide (s < 25000)) && !newFactor then 96
  else 48

/-! ## Art. 4 and Annex II: codes of good agricultural practice -/

/-- Annex II: the items of a code of good agricultural practice. -/
inductive CodeItem where
  /-- Annex II A.1. -/
  | closedPeriods
  /-- Annex II A.2. -/
  | steepSlopes
  /-- Annex II A.3. -/
  | saturatedFrozenGround
  /-- Annex II A.4. -/
  | nearWaterCourses
  /-- Annex II A.5. -/
  | storageVessels
  /-- Annex II A.6. -/
  | applicationProcedures
  /-- Annex II B.7. -/
  | landUse
  /-- Annex II B.8. -/
  | vegetationCover
  /-- Annex II B.9. -/
  | fertilizerPlans
  /-- Annex II B.10. -/
  | irrigation
  deriving DecidableEq, Repr

/-- Art. 4(1)(a) and Annex II A: the items a code must cover, in so far as relevant. -/
def mandatoryItems : List CodeItem :=
  [.closedPeriods, .steepSlopes, .saturatedFrozenGround, .nearWaterCourses, .storageVessels,
   .applicationProcedures]

/-- Art. 4(1)(a) and Annex II: the code covers every relevant Annex II A item; Annex II B
    items are optional. -/
def codeComplete (relevant : CodeItem → Bool) (items : List CodeItem) : Bool :=
  mandatoryItems.all (fun i => !relevant i || items.contains i)

/-! ## Art. 5 and Annex III: action programmes -/

/-- Annex III(1)(2): storage capacity for livestock manure must exceed the longest period of
    prohibited land application, unless safe disposal of the excess is demonstrated. Periods
    in days. -/
def storageAdequate (capacityDays longestClosedDays : Nat) (safeDisposalShown : Bool) : Bool :=
  decide (capacityDays > longestClosedDays) || safeDisposalShown

/-- Annex III(1)(3): the nitrogen supply to the crops, in kg N per hectare. -/
structure NitrogenBalance where
  /-- Annex III(1)(3)(i): foreseeable nitrogen requirement of the crops. -/
  requirement : Nat
  /-- Annex III(1)(3)(ii), first indent: nitrogen in the soil at the end of winter. -/
  soil : Nat
  /-- Annex III(1)(3)(ii), second indent: net mineralisation. -/
  mineralisation : Nat
  /-- Annex III(1)(3)(ii), third indent: livestock manure. -/
  manure : Nat
  /-- Annex III(1)(3)(ii), fourth indent: chemical and other fertilisers. -/
  fertiliser : Nat
  deriving DecidableEq, Repr

/-- Annex III(1)(3): the supply does not exceed the foreseeable requirement. -/
def balanced (b : NitrogenBalance) : Bool :=
  decide (b.soil + b.mineralisation + b.manure + b.fertiliser ≤ b.requirement)

/-- Annex III(2): the amount of livestock manure, kg N per hectare and year. -/
def standardCap : Nat := 170

/-- Annex III(2)(a): the maximum for the first four-year action programme. -/
def firstProgrammeMax : Nat := 210

/-- Annex III(2)(c): the separate additional limit for processed manure materials. -/
def renureExtra : Nat := 80

/-- Annex III(2): the basis on which the amount per hectare is fixed. -/
inductive CapBasis where
  /-- Annex III(2), second subparagraph: 170 kg N. -/
  | standard
  /-- Annex III(2)(a): an amount up to 210 kg N during the first four-year programme. -/
  | firstProgramme (amount : Nat)
  /-- Annex III(2)(b): a different amount, justified on objective criteria and examined by
      the Commission under Art. 9(2). -/
  | different (amount : Nat) (justified : Bool) (examined : Bool)
  deriving DecidableEq, Repr

/-- Annex III(2): the manure regime of an action programme. -/
structure ManureSetting where
  /-- Annex III(2)(a), (b): how the amount is fixed. -/
  basis : CapBasis
  /-- Annex III(2)(a): the first four-year action programme is running. -/
  inFirstProgramme : Bool
  /-- Annex III(2)(c): the Member State authorises processed manure materials and meets
      conditions (v) to (x) (see `renureLawful`). -/
  renure : Bool
  deriving DecidableEq, Repr

/-- Annex III(2): the amount of livestock manure per hectare and year, in kg N, that applies. -/
def cap (s : ManureSetting) : Nat :=
  match s.basis with
  | .standard => standardCap
  | .firstProgramme a => if s.inFirstProgramme then min a firstProgrammeMax else standardCap
  | .different a justified examined => if justified && examined then a else standardCap

/-- Annex III(2)(c): ceiling for all manure, processed materials included, kg N per hectare
    and year. Without an authorisation it is the applicable amount. -/
def totalCeiling (s : ManureSetting) : Nat :=
  if s.renure then max (cap s) (standardCap + renureExtra) else cap s

/-- Annex III(2) and (3): a farm or livestock unit in a year. Manure includes that deposited
    by the animals themselves. -/
structure Farm where
  /-- Annex III(2): the area, in ares (1 ha = 100 a). -/
  areaAres : Nat
  /-- Annex III(2): unprocessed livestock manure applied, kg N per year. -/
  manureKgN : Nat
  /-- Annex III(2)(c): processed manure materials meeting points (i) to (iv), kg N per year. -/
  processedKgN : Nat
  deriving DecidableEq, Repr

/-- Annex III(2): unprocessed manure within the applicable amount, and all manure within
    `totalCeiling`. -/
def compliant (s : ManureSetting) (f : Farm) : Bool :=
  decide (100 * f.manureKgN ≤ cap s * f.areaAres) &&
    decide (100 * (f.manureKgN + f.processedKgN) ≤ totalCeiling s * f.areaAres)

/-- Annex III(2)(c)(i): the treatment processes. -/
inductive RenureProcess where
  /-- Annex III(2)(c)(i)(1): ammonium salt from air scrubbing. -/
  | scrubbingSalt
  /-- Annex III(2)(c)(i)(2): mineral concentrate from reverse osmosis. -/
  | mineralConcentrate
  /-- Annex III(2)(c)(i)(3): struvite. -/
  | struvite
  deriving DecidableEq, Repr

/-- Annex III(2)(c)(i) to (iv): a processed manure material. -/
structure ProcessedMaterial where
  /-- Annex III(2)(c)(i): the treatment process, if any of the three. -/
  process : Option RenureProcess
  /-- Annex III(2)(c)(ii): consistent quality across batches. -/
  consistentQuality : Bool
  /-- Annex III(2)(c)(ii): mineral N to total N, per mille. -/
  mineralNPermille : Nat
  /-- Annex III(2)(c)(ii): organically bound C to total N, in tenths. -/
  carbonToNitrogenTenths : Nat
  /-- Annex III(2)(c)(iii): copper, mg per kg dry matter. -/
  copperMgPerKg : Nat
  /-- Annex III(2)(c)(iii): zinc, mg per kg dry matter. -/
  zincMgPerKg : Nat
  /-- Annex III(2)(c)(iv): organic carbon, per mille. -/
  organicCarbonPermille : Nat
  /-- Annex III(2)(c)(iv): Salmonella found in any of the 5 samples (25 g or 25 ml). -/
  salmonellaFound : Bool
  /-- Annex III(2)(c)(iv): highest E. coli or enterococci count of the 5 samples, CFU per g. -/
  eColiMaxCfu : Nat
  deriving DecidableEq, Repr

/-- Annex III(2)(c)(i) to (iv): the material qualifies. Pathogen limits apply only above 1 %
    organic carbon; Salmonella must be absent in all 5 samples (c = 0) and no E. coli count
    may exceed M = 1 000 CFU/g. -/
def materialQualifies (m : ProcessedMaterial) : Bool :=
  m.process.isSome && m.consistentQuality &&
    (decide (m.mineralNPermille ≥ 900) || decide (m.carbonToNitrogenTenths ≤ 30)) &&
    decide (m.copperMgPerKg ≤ 300) && decide (m.zincMgPerKg ≤ 800) &&
    (decide (m.organicCarbonPermille ≤ 10) || (!m.salmonellaFound && decide (m.eColiMaxCfu ≤ 1000)))

/-- Annex III(2)(c)(vii): the livestock-density trigger, manure N per hectare of utilised
    agricultural area in tenths of kg, above 75 % of 170 kg (127.5 kg). -/
def densityTriggered (manureNPerHaTenths : Nat) : Bool :=
  decide (4 * manureNPerHaTenths > 3 * 10 * standardCap)

/-- Annex III(2)(c)(v) to (x) and its last subparagraph: Member State conditions. -/
structure RenureConditions where
  /-- Annex III(2)(c)(v): strict quality standards. -/
  qualityStandards : Bool
  /-- Annex III(2)(c)(vi): N and P2O5 documentation within 25 %. -/
  documentation : Bool
  /-- Annex III(2)(c)(vii): national manure N per ha UAA, tenths of kg. -/
  nationalDensityTenths : Nat
  /-- Annex III(2)(c)(vii): NUTS 2 manure N per ha UAA, tenths of kg. -/
  regionalDensityTenths : Nat
  /-- Annex III(2)(c)(vii): livestock numbers and manure production kept from increasing. -/
  noIncreaseEnsured : Bool
  /-- Annex III(2)(c)(viii): fertilisation rates tightened, plant cover, ammonia precautions. -/
  ratesTightened : Bool
  /-- Annex III(2)(c)(ix): storage measures. -/
  storageMeasures : Bool
  /-- Annex III(2)(c)(x): no prejudice to the listed Directives and Natura 2000. -/
  otherDirectives : Bool
  /-- Annex III(2)(c), last subparagraph: Commission notified. -/
  notified : Bool
  deriving DecidableEq, Repr

/-- Annex III(2)(c): an authorisation is lawful when the material qualifies and every Member
    State condition is met; condition (vii) bites only above the density trigger. -/
def renureLawful (c : RenureConditions) (m : ProcessedMaterial) : Bool :=
  materialQualifies m && c.qualityStandards && c.documentation &&
    (!(densityTriggered c.nationalDensityTenths || densityTriggered c.regionalDensityTenths)
      || c.noIncreaseEnsured) &&
    c.ratesTightened && c.storageMeasures && c.otherDirectives && c.notified

/-! ## Theorems -/

/-- Annex III(2): without a point (a), (b) or (c) option the amount is 170 kg N per hectare. -/
theorem cap_standard (inFirst renure : Bool) :
    cap ⟨.standard, inFirst, renure⟩ = 170 := rfl

/-- Annex III(2): absent any derogation, a compliant farm applies at most 170 kg N per hectare
    of livestock manure, processed materials included. -/
theorem compliant_le_170 (inFirst : Bool) (f : Farm)
    (h : compliant ⟨.standard, inFirst, false⟩ f = true) :
    100 * (f.manureKgN + f.processedKgN) ≤ 170 * f.areaAres := by
  simp only [compliant, totalCeiling, cap, standardCap, Bool.and_eq_true] at h
  simpa using h.2

/-- Annex III(2)(a): the first-programme amount never exceeds 210 kg N. -/
theorem firstProgramme_le_210 (a : Nat) (inFirst renure : Bool) :
    cap ⟨.firstProgramme a, inFirst, renure⟩ ≤ 210 := by
  simp only [cap, firstProgrammeMax, standardCap]
  split <;> omega

/-- Annex III(2)(a): after the first four-year programme the 210 kg option lapses. -/
theorem firstProgramme_lapses (a : Nat) (renure : Bool) :
    cap ⟨.firstProgramme a, false, renure⟩ = 170 := rfl

/-- Annex III(2)(b): a different amount not yet examined by the Commission does not apply. -/
theorem different_needs_examination (a : Nat) (justified inFirst renure : Bool) :
    cap ⟨.different a justified false, inFirst, renure⟩ = 170 := by
  simp [cap, standardCap]

/-- Annex III(2): the applicable amount never falls below 170 kg N except under point (b),
    where a lower amount may be fixed. Counterexample to "at least 170": a point (b) amount
    of 150. -/
theorem different_may_be_lower :
    cap ⟨.different 150 true true, false, false⟩ = 150 := rfl

/-- Annex III(2)(c): counterexample to "never more than 170 kg N of manure-derived nitrogen per
    hectare": with an authorisation, 1 ha may receive 170 kg of manure and 80 kg of processed
    material. -/
theorem renure_exceeds_170 :
    compliant ⟨.standard, false, true⟩ ⟨100, 170, 80⟩ = true ∧ 170 + 80 > 170 := by decide

/-- Annex III(2)(c): the processed-material allowance never lets unprocessed manure exceed the
    applicable amount. -/
theorem renure_keeps_manure_cap (s : ManureSetting) (f : Farm) (h : compliant s f = true) :
    100 * f.manureKgN ≤ cap s * f.areaAres := by
  simp only [compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

/-- Annex III(2): non-vacuity witness: 170 kg on one hectare complies, 171 kg does not. -/
theorem cap_boundary :
    compliant ⟨.standard, false, false⟩ ⟨100, 170, 0⟩ = true ∧
    compliant ⟨.standard, false, false⟩ ⟨100, 171, 0⟩ = false := by decide

/-- Annex I A.2 and Art. 3(1): groundwater above 50 mg/l is identified. -/
theorem groundwater_identified (w : Water) (hk : w.kind = .groundwater)
    (h : w.nitrateUg > 50000) : identified w = true := by
  simp [identified, hk, exceeds, groundwaterLimit, h]

/-- Annex I A.1 and Art. 3(1), C-293/97: surface freshwater above 50 mg/l is identified. -/
theorem surface_identified (w : Water) (hk : w.kind = .surfaceFreshwater)
    (h : w.nitrateUg > 50000) : identified w = true := by
  simp [identified, hk, exceeds, surfaceLimit, h]

/-- Annex I A.2: the projected concentration suffices ("could contain"). -/
theorem groundwater_identified_projected (w : Water) (hk : w.kind = .groundwater)
    (h : w.projectedUg > 50000) : identified w = true := by
  simp [identified, hk, exceeds, groundwaterLimit, h]

/-- Annex I A.2: counterexample to "50 mg/l or more": exactly 50 mg/l does not identify a
    groundwater. -/
theorem not_identified_at_limit :
    identified ⟨.groundwater, 50000, 50000, false, false⟩ = false := by decide

/-- Annex I A.2: a groundwater identified at a given concentration stays identified if the
    concentration rises. -/
theorem groundwater_identified_mono (w : Water) (n : Nat) (hk : w.kind = .groundwater)
    (hn : w.nitrateUg ≤ n) (h : identified w = true) :
    identified { w with nitrateUg := n } = true := by
  obtain ⟨k, x, p, e, m⟩ := w
  simp only at hk hn
  subst hk
  simp [identified, exceeds, groundwaterLimit] at h ⊢
  omega

/-- Art. 3(2) and C-293/97: no designation without a significant agricultural contribution,
    whatever the concentration. -/
theorem no_designation_without_contribution (w : Water) : mustDesignate w false = false := by
  simp [mustDesignate]

/-- Art. 3(5): the whole-territory approach exempts from identifying zones but requires
    measuring points (Art. 5(6)). -/
theorem wholeTerritory_exempt :
    mustIdentifyZones .wholeTerritory = false ∧ measuringPointsRequired .wholeTerritory = true :=
  ⟨rfl, rfl⟩

/-- Arts. 3(4), 5(7) and 6(1): in a compliant chain, consecutive reviews are at most the
    interval apart. -/
theorem chainOk_gap (m : Nat) (a b : Date) (rest : List Date)
    (h : chainOk m (a :: b :: rest) = true) : b.toDays ≤ (a.addMonths m).toDays := by
  simp only [chainOk, withinInterval, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

/-- Arts. 3(4), 5(7) and 6(1): a compliant chain stays compliant when its first review is
    dropped. -/
theorem chainOk_tail (m : Nat) (a : Date) (rest : List Date) (h : chainOk m (a :: rest) = true) :
    chainOk m rest = true := by
  cases rest with
  | nil => rfl
  | cons b rest =>
    simp only [chainOk, Bool.and_eq_true] at h
    exact h.2

/-- Art. 6(1)(b): monitoring is repeated at least every eight years in all cases. -/
theorem monitoring_le_eight_years (s : List Nat) (nf : Bool) :
    monitoringIntervalMonths s nf ≤ 96 := by
  unfold monitoringIntervalMonths
  split <;> omega

/-- Art. 6(1)(b): a single sample of 25 mg/l or more brings back the four-year interval. -/
theorem monitoring_four_years_of_high (s : List Nat) (nf : Bool) (x : Nat) (hx : x ∈ s)
    (h : 25000 ≤ x) : monitoringIntervalMonths s nf = 48 := by
  unfold monitoringIntervalMonths
  have : s.all (fun s => decide (s < 25000)) = false := by
    rw [List.all_eq_false]
    exact ⟨x, hx, by simp; omega⟩
  simp [this]

/-- Art. 6(1)(b): a new factor brings back the four-year interval. -/
theorem monitoring_four_years_of_newFactor (s : List Nat) :
    monitoringIntervalMonths s true = 48 := by
  simp [monitoringIntervalMonths]

/-- Art. 6(1)(b): counterexample to "monitoring at most every four years": low samples and
    no new factor allow eight years. -/
theorem monitoring_eight_years_possible : monitoringIntervalMonths [20000, 24999] false = 96 := by
  decide

/-- Annex III(1)(2): storage equal to the longest closed period is not enough ("exceed"),
    unless safe disposal is shown. -/
theorem storage_strict : storageAdequate 120 120 false = false ∧ storageAdequate 121 120 false = true ∧
    storageAdequate 90 120 true = true := by decide

/-- Annex III(2)(c)(iii): copper above 300 mg/kg disqualifies the material. -/
theorem copper_disqualifies (m : ProcessedMaterial) (h : m.copperMgPerKg > 300) :
    materialQualifies m = false := by
  simp only [materialQualifies]
  have : decide (m.copperMgPerKg ≤ 300) = false := by simp; omega
  simp [this]

/-- Arts. 4(1)(a) and Annex II: the optional Annex II B items are never required. -/
theorem optional_items_not_required (relevant : CodeItem → Bool) :
    codeComplete relevant mandatoryItems = true := by
  simp [codeComplete, mandatoryItems]

/-- Art. 13 of 31991L0676: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art13Addressees : List String := ["Member States"]

end EuLaw.Environment.Nitrates

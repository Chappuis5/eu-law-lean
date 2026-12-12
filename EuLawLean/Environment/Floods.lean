import EuLawLean.Environment.WaterFramework
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2007/60/EC on the assessment and management of flood risks (Floods Directive)

Source: Directive 2007/60/EC of the European Parliament and of the Council of 23 October 2007,
OJ L 288, 6.11.2007, p. 27, ELI <http://data.europa.eu/eli/dir/2007/60/oj>, CELEX 32007L0060.
CELLAR records no amending act and no corrigendum for this Directive; the version used is the
original text.

The module models the three-step cycle (preliminary flood risk assessment, flood hazard and flood
risk maps, flood risk management plans) with its dates and six-year reviews, the content of each
step, the transitional measures, the coordination with the Water Framework Directive 2000/60/EC
(reusing `EuLaw.Environment.WaterFramework`) and international river basins.

Checked figures and rules:
* Art. 2(1): a flood is the temporary covering by water of land not normally covered by water,
  including floods from rivers, mountain torrents, Mediterranean ephemeral water courses and the
  sea in coastal areas; floods from sewerage systems may be excluded.
* Art. 3(2): Member States may appoint other competent authorities and other units of
  management; in that case they communicate the Annex I (Directive 2000/60/EC) information by
  26 May 2010, and changes within three months of the change coming into effect.
* Art. 4: the preliminary flood risk assessment, with the mandatory contents of 4(2)(a) to (c),
  the contents of 4(2)(d) depending on national needs, completed by 22 December 2011 (4(4)).
* Art. 5: identification of the areas of potential significant flood risk (5(1)), coordinated
  between Member States for shared areas (5(2)).
* Art. 6: hazard and risk maps for the Art. 5(1) areas; scenarios of 6(3): low probability or
  extreme events, medium probability (likely return period at least 100 years), high probability
  where appropriate; elements of 6(4) and consequences of 6(5); limitation to the low-probability
  scenario for adequately protected coastal areas (6(6)) and groundwater flooding (6(7));
  completion by 22 December 2013 (6(8)).
* Art. 7: plans for the Art. 5(1) areas and the Art. 13(1)(b) areas (7(1)), objectives (7(2)),
  Part A of the Annex (7(3)), the solidarity rule (7(4)), completion and publication by
  22 December 2015 (7(5)).
* Art. 8: one plan or a coordinated set for national districts (8(1)); international districts
  within the Union: coordination with the aim of a single international plan, otherwise plans
  for at least the national part (8(2)); districts extending beyond the Union: endeavour, then
  8(2) (8(3)); more detailed sub-basin plans where the countries sharing the sub-basin consider
  them appropriate (8(4)); the Commission answers a report within six months
  (8(5)).
* Art. 9: maps and their reviews coordinated with Art. 5(2) of Directive 2000/60/EC; plans and
  their reviews with Art. 13(7) of that Directive. The dates coincide: maps 2013, 2019, 2025
  with the Art. 5(2) reviews; plans 2015, 2021, 2027 with the river basin management plan updates.
* Art. 10: public availability of the four documents.
* Art. 11(1): technical formats "should" be adopted at least two years before the dates of
  Arts. 4(4), 6(8) and 7(5) (not binding).
* Art. 13: transitional measures, with the cut-off "before 22 December 2010" (13(1) to (3)),
  without prejudice to Art. 14 (13(4)).
* Art. 14: reviews by 22 December 2018 (assessment), 2019 (maps) and 2021 (plans), and every six
  years thereafter; climate change in the reviews of the assessment and of the plans (14(4)).
* Art. 15: the documents and their reviews made available to the Commission within three months
  after the dates of Arts. 4(4), 6(8), 7(5) and 14 (15(1)); information on Art. 13 decisions by
  the dates of Arts. 4(4), 6(8) and 7(5) (15(2)).
* Art. 16: Commission report by 22 December 2018 and every six years thereafter.
* Art. 17: transposition before 26 November 2009.
* Art. 18: entry into force on the twentieth day following publication on 6 November 2007, so
  26 November 2007.

Difference from the figures given with the task: the reviews are not all six years after the first
step. The maps (2013 to 2019) and plans (2015 to 2021) are reviewed six years after their first
deadline, but the preliminary assessment is reviewed seven years after its first deadline (2011 to
2018); every later review follows the previous one by six years
(`assessment_firstReview_seven`, `not_all_firstReviews_six`).

Not modelled: the purpose (Art. 1), the committee procedures (Arts. 11(2) and 12), the addressees
(Art. 19), and the qualitative content of the assessment, the objectives and the measures, which
are Boolean inputs.

Case law: CELLAR links four judgments to this Directive (C-331/24, C-359/24, C-281/24, C-384/19);
their texts were not read in this run and none is relied on.
Pending proposals were not checked against their text; none is modelled.

Assumptions:
* Fixed calendar deadlines ("by 22 December 2011") are taken as that day, without a rollover to
  the next working day. Periods counted from a date (Arts. 3(2), 8(5) and 15(1)) follow
  Regulation 1182/71 (`periodEndDate`), including the rollover of Art. 3(4) of that Regulation.
* "Before 26 November 2009" (Art. 17) and "before 22 December 2010" (Art. 13) are strict.
* Art. 6(3)(b): the parenthesis fixes only a floor for the medium-probability scenario (likely
  return period of at least 100 years); no figure is set for the low and high scenarios.
* Art. 6(6) and 6(7) limit only the hazard maps; the risk maps are assumed to cover the scenarios
  actually shown on the hazard maps, since they show the consequences of those scenarios
  (Art. 6(5)).
* Art. 6(1) requires maps only for the Art. 5(1) areas; Art. 7(1) adds the Art. 13(1)(b) areas
  for plans. Maps for Art. 13(1)(b) areas follow from the decision taken under that provision and
  are not modelled as a separate duty.
* Annex: a first plan contains Part A; an updated plan contains Part A (Art. 7(3) applies to
  every plan) and Part B (Art. 14(3)). Component A.I.5 is needed only for shared basins and when
  available.
* Art. 6(3)(b) and 6(4): a medium-probability layer that states no likely return period is not
  adequate, since the 100-year floor cannot be checked.
* Art. 8(4): once the countries sharing a sub-basin consider it appropriate, the supplement is
  mandatory; that finding is an input.
* Art. 2(1): the list of sources is not exhaustive; floods from other sources (for instance
  groundwater, which Art. 6(7) mentions) are floods.
* Art. 15(1): the three-month period runs from the dates of Arts. 4(4), 6(8), 7(5) and 14, whatever
  the actual completion date.
-/

namespace EuLaw.Environment.Floods

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Entry into force and transposition (Arts. 17 and 18) -/

/-- Art. 18: publication in OJ L 288 of 6 November 2007. -/
def published : Date := ⟨2007, 11, 6⟩

/-- Art. 18: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 18: the Directive entered into force on 26 November 2007. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2007, 11, 26⟩ := by decide

/-- Art. 17(1): national measures in force "before 26 November 2009". -/
def transpositionLimit : Date := ⟨2009, 11, 26⟩

/-- Art. 17(1): transposition in time is strictly before 26 November 2009. -/
def transposedInTime (d : Date) : Bool := decide (d < transpositionLimit)

/-! ## Definitions (Art. 2) -/

/-- Art. 2(1): the sources of a flood named in the definition, and other sources. -/
inductive FloodSource where
  /-- Rivers. -/
  | river
  /-- Mountain torrents. -/
  | mountainTorrent
  /-- Mediterranean ephemeral water courses. -/
  | mediterraneanEphemeral
  /-- The sea in coastal areas. -/
  | sea
  /-- Sewerage systems (may be excluded). -/
  | sewerage
  /-- Other sources, for instance groundwater (Art. 6(7)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1): a flood is the temporary covering by water of land not normally covered by water;
    sewerage floods are included unless the Member State excludes them. -/
def isFlood (temporaryCovering landNormallyDry : Bool) (src : FloodSource)
    (excludeSewerage : Bool) : Bool :=
  temporaryCovering && landNormallyDry &&
    match src with
    | .sewerage => !excludeSewerage
    | _ => true

/-- Art. 2(1): floods from the sea in coastal areas are always floods. -/
theorem sea_isFlood (ex : Bool) : isFlood true true .sea ex = true := rfl

/-- Art. 2(1): permanent water (land normally covered by water) is never a flood. -/
theorem normallyWet_not_flood (t : Bool) (s : FloodSource) (ex : Bool) :
    isFlood t false s ex = false := by
  simp [isFlood]

/-! ## Units of management (Art. 3) -/

/-- Art. 3(2), second subparagraph: deadline to communicate the Annex I information when a
    Member State uses Art. 3(2)(a) or (b). -/
def unitNotificationDeadline : Date := ⟨2010, 5, 26⟩

/-- Art. 3(2): the communication is due only if the Member State appointed different competent
    authorities (3(2)(a)) or different units of management (3(2)(b)). -/
def unitNotificationDue (differentAuthorities differentUnits : Bool) : Option Date :=
  if differentAuthorities || differentUnits then some unitNotificationDeadline else none

/-- Art. 3(2), last sentence: a change is notified within three months of its coming into
    effect (Regulation 1182/71, with public holidays `hol`). -/
def unitChangeDeadline (hol : List Date) (changeEffective : Date) : Date :=
  periodEndDate hol changeEffective (.months 3)

/-! ## The three-step cycle (Arts. 4(4), 6(8), 7(5) and 14) -/

/-- Arts. 4, 6 and 7: the three steps of the cycle. -/
inductive Step where
  /-- Art. 4: preliminary flood risk assessment. -/
  | assessment
  /-- Art. 6: flood hazard maps and flood risk maps. -/
  | maps
  /-- Art. 7: flood risk management plans. -/
  | plans
  deriving DecidableEq, Repr

/-- Arts. 4(4), 6(8) and 7(5): the year of the first deadline (22 December). -/
def Step.initialYear : Step → Nat
  | .assessment => 2011
  | .maps => 2013
  | .plans => 2015

/-- Art. 14(1) to (3): the year of the first review (22 December). -/
def Step.firstReviewYear : Step → Nat
  | .assessment => 2018
  | .maps => 2019
  | .plans => 2021

/-- Arts. 4(4), 6(8), 7(5) and 14: year of the `k`-th deadline of a step; `k` = 0 is the first
    deadline, `k + 1` the review `k` (every six years after the first review). -/
def cycleYear (s : Step) : Nat → Nat
  | 0 => s.initialYear
  | k + 1 => s.firstReviewYear + 6 * k

/-- Arts. 4(4), 6(8), 7(5) and 14: the `k`-th deadline of a step, always on 22 December. -/
def cycleDeadline (s : Step) (k : Nat) : Date := ⟨cycleYear s k, 12, 22⟩

/-- Arts. 4(4), 6(8) and 7(5): the first deadline of each step. -/
def initialDeadline (s : Step) : Date := cycleDeadline s 0

/-- Art. 14(1) to (3): the `k`-th review deadline (`k` = 0 the first review). -/
def reviewDeadline (s : Step) (k : Nat) : Date := cycleDeadline s (k + 1)

/-- Arts. 4(4), 6(8) and 7(5): 22 December 2011, 2013 and 2015. -/
theorem initialDeadlines :
    initialDeadline .assessment = ⟨2011, 12, 22⟩ ∧ initialDeadline .maps = ⟨2013, 12, 22⟩ ∧
      initialDeadline .plans = ⟨2015, 12, 22⟩ := ⟨rfl, rfl, rfl⟩

/-- Art. 14(1) to (3): first reviews on 22 December 2018, 2019 and 2021. -/
theorem firstReviews :
    reviewDeadline .assessment 0 = ⟨2018, 12, 22⟩ ∧ reviewDeadline .maps 0 = ⟨2019, 12, 22⟩ ∧
      reviewDeadline .plans 0 = ⟨2021, 12, 22⟩ := ⟨rfl, rfl, rfl⟩

/-- Art. 14: "every six years thereafter": each review falls six years after the previous one, on
    22 December. -/
theorem reviewDeadline_succ (s : Step) (k : Nat) :
    (reviewDeadline s (k + 1)).year = (reviewDeadline s k).year + 6 ∧
      (reviewDeadline s (k + 1)).month = 12 ∧ (reviewDeadline s (k + 1)).day = 22 := by
  refine ⟨?_, rfl, rfl⟩
  show s.firstReviewYear + 6 * (k + 1) = s.firstReviewYear + 6 * k + 6
  omega

/-- Arts. 6(8) and 14(2), 7(5) and 14(3): for maps and plans, the first review also falls six
    years after the first deadline. -/
theorem firstReview_six_maps_plans :
    (reviewDeadline .maps 0).year = (initialDeadline .maps).year + 6 ∧
      (reviewDeadline .plans 0).year = (initialDeadline .plans).year + 6 := ⟨rfl, rfl⟩

/-- Arts. 4(4) and 14(1): the first review of the preliminary assessment falls seven years, not
    six, after its first deadline (2011 to 2018). -/
theorem assessment_firstReview_seven :
    (reviewDeadline .assessment 0).year = (initialDeadline .assessment).year + 7 := rfl

/-- Arts. 4(4) and 14(1), counterexample: it is not true that every first review follows the
    first deadline by six years. -/
theorem not_all_firstReviews_six :
    ¬ ∀ s : Step, (reviewDeadline s 0).year = (initialDeadline s).year + 6 := by
  intro h
  exact absurd (h .assessment) (by decide)

/-- Helper for Arts. 4(4), 6(8), 7(5) and 14: 22 December of an earlier year is an earlier
    date. -/
theorem dec22_lt {a b : Nat} (ha : 1 ≤ a) (h : a < b) :
    (⟨a, 12, 22⟩ : Date) < ⟨b, 12, 22⟩ :=
  Date.toDays_lt_of_key_lt (WaterFramework.dec22_valid a ha)
    (WaterFramework.dec22_valid b (by omega)) (by simp only [Date.key]; omega)

/-- Helper for Art. 14: every deadline of the cycle is in 2011 or later. -/
theorem cycleYear_ge (s : Step) (k : Nat) : 2011 ≤ cycleYear s k := by
  cases k with
  | zero => cases s <;> decide
  | succ k =>
    show 2011 ≤ s.firstReviewYear + 6 * k
    cases s <;> simp only [Step.firstReviewYear] <;> omega

/-- Art. 14: the years of the deadlines of a step strictly increase. -/
theorem cycleYear_lt (s : Step) (k : Nat) : cycleYear s k < cycleYear s (k + 1) := by
  cases k with
  | zero => cases s <;> decide
  | succ k =>
    show s.firstReviewYear + 6 * k < s.firstReviewYear + 6 * (k + 1)
    omega

/-- Art. 14: each deadline of a step falls strictly before the next. -/
theorem cycleDeadline_lt (s : Step) (k : Nat) : cycleDeadline s k < cycleDeadline s (k + 1) :=
  dec22_lt (by have := cycleYear_ge s k; omega) (cycleYear_lt s k)

/-- Art. 14: review deadlines strictly increase. -/
theorem reviewDeadline_lt (s : Step) (k : Nat) : reviewDeadline s k < reviewDeadline s (k + 1) :=
  cycleDeadline_lt s (k + 1)

/-- Arts. 4(4), 6(8), 7(5) and 14: within every round, the assessment comes before the maps and
    the maps before the plans. -/
theorem cycleYear_order (k : Nat) :
    cycleYear .assessment k < cycleYear .maps k ∧ cycleYear .maps k < cycleYear .plans k := by
  cases k with
  | zero => decide
  | succ k =>
    show 2018 + 6 * k < 2019 + 6 * k ∧ 2019 + 6 * k < 2021 + 6 * k
    omega

/-- Arts. 4(4), 6(8), 7(5) and 14: the dates of each round are in the order assessment, maps,
    plans. -/
theorem cycleDeadline_order (k : Nat) :
    cycleDeadline .assessment k < cycleDeadline .maps k ∧
      cycleDeadline .maps k < cycleDeadline .plans k :=
  ⟨dec22_lt (by have := cycleYear_ge .assessment k; omega) (cycleYear_order k).1,
   dec22_lt (by have := cycleYear_ge .maps k; omega) (cycleYear_order k).2⟩

/-- Arts. 4(4), 6(8), 7(5) and 14: a step completed on `done` meets its `k`-th deadline. -/
def onTime (s : Step) (k : Nat) (done : Date) : Bool := decide (done ≤ cycleDeadline s k)

/-- Art. 14(4): climate change must be taken into account in the reviews of the preliminary
    assessment (14(1)) and of the plans (14(3)), not by that provision in the review of the maps. -/
def climateChangeRequired : Step → Bool
  | .assessment => true
  | .maps => false
  | .plans => true

/-! ## Reporting (Arts. 15 and 16) and technical formats (Art. 11) -/

/-- Art. 15(1): the step and its `k`-th review are made available to the Commission within three
    months after the date of Art. 4(4), 6(8), 7(5) or 14 (Regulation 1182/71, holidays `hol`). -/
def reportingDeadline (hol : List Date) (s : Step) (k : Nat) : Date :=
  periodEndDate hol (cycleDeadline s k) (.months 3)

/-- Art. 15(2): the decisions under Art. 13(1), (2) and (3) are reported by the date of
    Art. 4(4), 6(8) and 7(5) respectively. -/
def art13DecisionReportDeadline : Step → Date := initialDeadline

/-- Art. 16: the Commission reports by 22 December 2018 and every six years thereafter. -/
def commissionReportDeadline (k : Nat) : Date := ⟨2018 + 6 * k, 12, 22⟩

/-- Arts. 14(1) and 16: the Commission report falls on the review dates of the preliminary
    assessment. -/
theorem commissionReport_eq_assessmentReview (k : Nat) :
    commissionReportDeadline k = reviewDeadline .assessment k := rfl

/-- Art. 11(1): non-binding target ("should") for the adoption of technical formats, two years
    before the first deadline of the step. -/
def technicalFormatTarget (s : Step) : Date := ⟨s.initialYear - 2, 12, 22⟩

/-! ## Preliminary flood risk assessment (Art. 4) -/

/-- Art. 4(2): the contents of the preliminary flood risk assessment. -/
structure PreliminaryAssessment where
  /-- Art. 4(2)(a): maps of the district with borders, topography and land use. -/
  districtMaps : Bool
  /-- Art. 4(2)(b): past floods with significant adverse impacts still relevant. -/
  pastImpactfulFloods : Bool
  /-- Art. 4(2)(c): past significant floods with possible significant future consequences. -/
  pastSignificantFloods : Bool
  /-- Art. 4(2)(d): assessment of potential adverse consequences of future floods. -/
  futureConsequences : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): (a) to (c) are always required; (d) depending on the specific needs of the Member
    State (`needsD`). -/
def PreliminaryAssessment.complete (p : PreliminaryAssessment) (needsD : Bool) : Bool :=
  p.districtMaps && p.pastImpactfulFloods && p.pastSignificantFloods &&
    (!needsD || p.futureConsequences)

/-- Art. 4(2): an assessment complete where (d) is needed is complete in every case. -/
theorem complete_of_complete_needsD (p : PreliminaryAssessment)
    (h : p.complete true = true) (b : Bool) : p.complete b = true := by
  cases b <;> simp_all [PreliminaryAssessment.complete]

/-! ## Areas of potential significant flood risk (Arts. 5, 6(1), 7(1) and 13(1)(b)) -/

/-- Arts. 5, 6 and 13: the facts about an area relevant to the Directive. -/
structure Area where
  /-- Art. 5(1): the Member State concludes that potential significant flood risks exist or might
      be considered likely to occur. -/
  significantRisk : Bool
  /-- Arts. 5(2) and 6(2): the area belongs to an international district or a shared unit of
      management. -/
  shared : Bool
  /-- Art. 6(6): coastal area with an adequate level of protection. -/
  coastalAdequatelyProtected : Bool
  /-- Art. 6(7): flooding from groundwater sources. -/
  groundwaterFlooding : Bool
  /-- Art. 13(1)(b): decision before 22 December 2010 to prepare maps and plans. -/
  covered13_1b : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1): identified area of potential significant flood risk. -/
def Area.identified (a : Area) : Bool := a.significantRisk

/-- Arts. 5(2) and 6(2): identification and map preparation must be coordinated with, or preceded
    by an exchange of information with, the other Member States concerned. -/
def Area.coordinationNeeded (a : Area) : Bool := a.identified && a.shared

/-- Art. 6(1): hazard and risk maps are prepared for the areas identified under Art. 5(1). -/
def Area.mapsRequired (a : Area) : Bool := a.identified

/-- Art. 7(1): plans cover the Art. 5(1) areas and the areas covered by Art. 13(1)(b). -/
def Area.planRequired (a : Area) : Bool := a.identified || a.covered13_1b

/-- Arts. 6(1) and 7(1): every area that needs maps also needs a plan. -/
theorem planRequired_of_mapsRequired (a : Area) (h : a.mapsRequired = true) :
    a.planRequired = true := by
  simp_all [Area.mapsRequired, Area.planRequired]

/-- Art. 7(1): an Art. 13(1)(b) area needs a plan even if not identified under Art. 5(1). -/
theorem planRequired_13_1b_witness :
    (Area.mk false false false false true).planRequired = true ∧
      (Area.mk false false false false true).mapsRequired = false := ⟨rfl, rfl⟩

/-! ## Flood hazard maps and flood risk maps (Art. 6) -/

/-- Art. 6(3): the three flood scenarios. -/
inductive Scenario where
  /-- Art. 6(3)(a): low probability or extreme event scenarios. -/
  | low
  /-- Art. 6(3)(b): medium probability (likely return period at least 100 years). -/
  | medium
  /-- Art. 6(3)(c): high probability, where appropriate. -/
  | high
  deriving DecidableEq, Repr

/-- Art. 6(3)(b): minimum likely return period of the medium scenario, in years. -/
def mediumMinReturnPeriod : Nat := 100

/-- Art. 6(3)(b): a likely return period qualifies for the medium scenario if it is at least
    100 years. -/
def mediumReturnPeriodOk (years : Nat) : Bool := decide (mediumMinReturnPeriod ≤ years)

/-- Art. 6(3)(b): a longer return period still qualifies. -/
theorem mediumReturnPeriodOk_mono {a b : Nat} (hab : a ≤ b) (h : mediumReturnPeriodOk a = true) :
    mediumReturnPeriodOk b = true := by
  unfold mediumReturnPeriodOk mediumMinReturnPeriod at *
  exact decide_eq_true (by have := of_decide_eq_true h; omega)

/-- Arts. 6(3), 6(6) and 6(7): the scenarios a hazard map must show. `limit` is the Member
    State's decision to use 6(6) or 6(7); `highAppropriate` whether 6(3)(c) is appropriate. -/
def requiredScenarios (a : Area) (limit highAppropriate : Bool) : List Scenario :=
  if limit && (a.coastalAdequatelyProtected || a.groundwaterFlooding) then [.low]
  else [.low, .medium] ++ (if highAppropriate then [.high] else [])

/-- Art. 6(3)(a): the low-probability scenario is always shown. -/
theorem low_required (a : Area) (l h : Bool) : Scenario.low ∈ requiredScenarios a l h := by
  unfold requiredScenarios
  split
  · simp
  · cases h <;> simp

/-- Arts. 6(3)(b), 6(6) and 6(7): the medium scenario is required unless the area is an adequately
    protected coastal area or a groundwater area and the Member State limits the maps. -/
theorem medium_required (a : Area) (l h : Bool)
    (hx : (l && (a.coastalAdequatelyProtected || a.groundwaterFlooding)) = false) :
    Scenario.medium ∈ requiredScenarios a l h := by
  simp only [requiredScenarios, hx, Bool.false_eq_true, ↓reduceIte]
  cases h <;> simp

/-- Arts. 6(6) and 6(7): a decision to limit has no effect on an area outside those
    paragraphs. -/
theorem limit_without_ground (a : Area) (h : Bool)
    (hc : a.coastalAdequatelyProtected = false) (hg : a.groundwaterFlooding = false) :
    requiredScenarios a true h = requiredScenarios a false h := by
  simp [requiredScenarios, hc, hg]

/-- Art. 6(4): one scenario layer of a hazard map. -/
structure HazardLayer where
  /-- The scenario shown. -/
  scenario : Scenario
  /-- Art. 6(4)(a): flood extent. -/
  extent : Bool
  /-- Art. 6(4)(b): water depths or water level. -/
  depthOrLevel : Bool
  /-- Art. 6(4)(c): flow velocity or relevant water flow. -/
  velocityOrFlow : Bool
  /-- Art. 6(3)(b): the likely return period, in years, if stated. -/
  returnPeriod : Option Nat
  deriving DecidableEq, Repr

/-- Arts. 6(3)(b) and 6(4): a layer is adequate if it shows extent and depth or level, velocity
    or flow where appropriate (`velocityAppropriate`), and, for the medium scenario, a likely
    return period of at least 100 years. -/
def HazardLayer.adequate (l : HazardLayer) (velocityAppropriate : Bool) : Bool :=
  l.extent && l.depthOrLevel && (!velocityAppropriate || l.velocityOrFlow) &&
    match l.scenario with
    | .medium => match l.returnPeriod with
      | some y => mediumReturnPeriodOk y
      | none => false
    | _ => true

/-- Arts. 6(3) and 6(4): a hazard map complies if every required scenario has an adequate
    layer. -/
def hazardMapCompliant (a : Area) (limit highAppropriate velocityAppropriate : Bool)
    (layers : List HazardLayer) : Bool :=
  (requiredScenarios a limit highAppropriate).all fun s =>
    layers.any fun l => l.scenario == s && l.adequate velocityAppropriate

/-- Art. 6(4): adding a layer never makes a compliant hazard map non-compliant. -/
theorem hazardMapCompliant_cons (a : Area) (lim hi v : Bool) (l : HazardLayer)
    (ls : List HazardLayer) (h : hazardMapCompliant a lim hi v ls = true) :
    hazardMapCompliant a lim hi v (l :: ls) = true := by
  simp only [hazardMapCompliant, List.all_eq_true, List.any_cons, Bool.or_eq_true] at *
  intro s hs
  exact Or.inr (h s hs)

/-- Art. 6(5): one scenario layer of a risk map. -/
structure RiskLayer where
  /-- The scenario whose consequences are shown. -/
  scenario : Scenario
  /-- Art. 6(5)(a): indicative number of inhabitants potentially affected. -/
  inhabitants : Bool
  /-- Art. 6(5)(b): type of economic activity potentially affected. -/
  economicActivity : Bool
  /-- Art. 6(5)(c): IPPC installations and potentially affected protected areas. -/
  installationsAndProtectedAreas : Bool
  /-- Art. 6(5)(d): other useful information (optional). -/
  otherInformation : Bool
  deriving DecidableEq, Repr

/-- Art. 6(5): points (a) to (c) are required; (d) is optional. -/
def RiskLayer.adequate (l : RiskLayer) : Bool :=
  l.inhabitants && l.economicActivity && l.installationsAndProtectedAreas

/-- Art. 6(5): a risk map complies if every scenario of the hazard map has an adequate layer
    (assumption: the risk map follows the scenarios of the hazard map). -/
def riskMapCompliant (a : Area) (limit highAppropriate : Bool) (layers : List RiskLayer) : Bool :=
  (requiredScenarios a limit highAppropriate).all fun s =>
    layers.any fun l => l.scenario == s && l.adequate

/-- Art. 6(5)(d): the optional information never changes the adequacy of a layer. -/
theorem riskLayer_d_optional (l : RiskLayer) (b : Bool) :
    ({ l with otherInformation := b }).adequate = l.adequate := rfl

/-- Art. 6(8): maps completed by 22 December 2013. -/
def mapsDeadline : Date := initialDeadline .maps

/-! ## Flood risk management plans (Arts. 7 and 8, Annex) -/

/-- Annex: the components of flood risk management plans. -/
inductive Component where
  /-- Annex A.I.1: summary map of the Art. 5(1) areas. -/
  | a1SummaryMap
  /-- Annex A.I.2: hazard and risk maps and their conclusions. -/
  | a2Maps
  /-- Annex A.I.3: the objectives under Art. 7(2). -/
  | a3Objectives
  /-- Annex A.I.4: summary and prioritisation of measures. -/
  | a4Measures
  /-- Annex A.I.5: cost-benefit methodology for shared basins, when available. -/
  | a5CostBenefit
  /-- Annex A.II.1: prioritisation and monitoring of progress. -/
  | aii1Monitoring
  /-- Annex A.II.2: public information and consultation. -/
  | aii2Consultation
  /-- Annex A.II.3: competent authorities and coordination processes. -/
  | aii3Authorities
  /-- Annex B.1: changes since the previous version, with the Art. 14 reviews. -/
  | b1Changes
  /-- Annex B.2: progress towards the Art. 7(2) objectives. -/
  | b2Progress
  /-- Annex B.3: measures foreseen but not taken forward. -/
  | b3NotTaken
  /-- Annex B.4: additional measures. -/
  | b4Additional
  deriving DecidableEq, Repr

/-- Art. 7(3) and Annex, Part A: components of every plan; A.I.5 only for a shared basin where the
    methodology is available. -/
def partA (sharedWithMethodology : Bool) : List Component :=
  [.a1SummaryMap, .a2Maps, .a3Objectives, .a4Measures] ++
    (if sharedWithMethodology then [.a5CostBenefit] else []) ++
    [.aii1Monitoring, .aii2Consultation, .aii3Authorities]

/-- Art. 14(3) and Annex, Part B: components of an update. -/
def partB : List Component := [.b1Changes, .b2Progress, .b3NotTaken, .b4Additional]

/-- Arts. 7(3) and 14(3): components required in the plan of round `k` (`k` = 0 the first plan). -/
def requiredComponents (k : Nat) (sharedWithMethodology : Bool) : List Component :=
  if k = 0 then partA sharedWithMethodology else partA sharedWithMethodology ++ partB

/-- Arts. 7(3) and 14(3): a plan contains the required components. -/
def planComponentsComplete (k : Nat) (sharedWithMethodology : Bool)
    (included : List Component) : Bool :=
  (requiredComponents k sharedWithMethodology).all (· ∈ included)

/-- Art. 14(3): an update needs more components than the first plan (Part B). -/
theorem update_needs_partB (k : Nat) (sh : Bool) (c : Component) (hc : c ∈ partB) :
    c ∈ requiredComponents (k + 1) sh := by
  simp [requiredComponents, hc]

/-- Art. 7(3), third subparagraph: the plan addresses prevention, protection and preparedness
    (including forecasts and early warning). -/
structure PlanFocus where
  /-- Prevention. -/
  prevention : Bool
  /-- Protection. -/
  protection : Bool
  /-- Preparedness, including flood forecasts and early warning systems. -/
  preparedness : Bool
  deriving DecidableEq, Repr

/-- Art. 7(3), third subparagraph: all three aspects are addressed. -/
def PlanFocus.complete (f : PlanFocus) : Bool := f.prevention && f.protection && f.preparedness

/-- Art. 7(4): a measure of one Member State in a shared basin or sub-basin. -/
structure Measure where
  /-- The measure, by its extent and impact, significantly increases flood risks upstream or
      downstream of other countries in the same basin or sub-basin. -/
  significantlyIncreasesRiskAbroad : Bool
  /-- The measure has been coordinated under Art. 8. -/
  coordinated : Bool
  /-- An agreed solution has been found among the Member States concerned. -/
  agreedSolution : Bool
  deriving DecidableEq, Repr

/-- Art. 7(4): the solidarity rule. -/
def Measure.allowed (m : Measure) : Bool :=
  !m.significantlyIncreasesRiskAbroad || (m.coordinated && m.agreedSolution)

/-- Art. 7(4): a unilateral measure significantly increasing risks abroad is not allowed. -/
theorem unilateral_not_allowed (m : Measure) (h1 : m.significantlyIncreasesRiskAbroad = true)
    (h2 : m.agreedSolution = false) : m.allowed = false := by
  simp [Measure.allowed, h1, h2]

/-- Art. 7(4): coordination without an agreed solution is not enough. -/
theorem coordination_alone_insufficient :
    (Measure.mk true true false).allowed = false := rfl

/-- Art. 7(5): plans completed and published by 22 December 2015. -/
def plansDeadline : Date := initialDeadline .plans

/-- Art. 8: the geographical situation of a river basin district or unit of management. -/
inductive BasinKind where
  /-- Art. 8(1): entirely within one Member State. -/
  | national
  /-- Art. 8(2): international, entirely within the Union. -/
  | internationalWithinUnion
  /-- Art. 8(3): international, extending beyond the Union. -/
  | internationalBeyondUnion
  deriving DecidableEq, Repr

/-- Art. 8: the plan arrangements. -/
inductive Arrangement where
  /-- One single plan for the (international) district. -/
  | singlePlan
  /-- A set of plans coordinated at the level of the (international) district. -/
  | coordinatedSet
  /-- Plans covering at least the national part of an international district. -/
  | nationalPart
  deriving DecidableEq, Repr

/-- Art. 8: strength of the coordination duty towards a single international plan. -/
inductive CoordinationDuty where
  /-- No international coordination (national district). -/
  | none
  /-- Art. 8(2): "shall ensure coordination". -/
  | ensure
  /-- Art. 8(3): "shall endeavour". -/
  | endeavour
  deriving DecidableEq, Repr

/-- Arts. 8(2) and 8(3): duty for an international plan. -/
def coordinationDuty : BasinKind → CoordinationDuty
  | .national => .none
  | .internationalWithinUnion => .ensure
  | .internationalBeyondUnion => .endeavour

/-- Arts. 8(1) to 8(3): whether an arrangement is acceptable; `internationalFailed` is the finding
    that no international plan or coordinated set was produced (8(2)) or possible (8(3)). -/
def arrangementAcceptable (b : BasinKind) (arr : Arrangement) (internationalFailed : Bool) :
    Bool :=
  match b, arr with
  | .national, .nationalPart => false
  | .national, _ => true
  | _, .nationalPart => internationalFailed
  | _, _ => true

/-- Arts. 8(2) and 8(3): the national-part fallback is available only after the international
    attempt failed. -/
theorem nationalPart_needs_failure (b : BasinKind) (hb : b ≠ .national) :
    arrangementAcceptable b .nationalPart false = false := by
  cases b <;> simp_all [arrangementAcceptable]

/-- Art. 8(4): the plans of Arts. 8(2) and 8(3) "shall be supplemented", where considered
    appropriate by the countries sharing a sub-basin, by more detailed plans at the level of the
    international sub-basin; the duty does not arise for a national district. -/
def subBasinPlanRequired (b : BasinKind) (consideredAppropriate : Bool) : Bool :=
  match b with
  | .national => false
  | _ => consideredAppropriate

/-- Art. 8(5), second subparagraph: the Commission responds within six months (Regulation
    1182/71, holidays `hol`). -/
def commissionResponseDeadline (hol : List Date) (reported : Date) : Date :=
  periodEndDate hol reported (.months 6)

/-! ## Coordination with Directive 2000/60/EC (Art. 9) -/

/-- Art. 9(1): the deadline of the `k`-th maps (first maps and reviews) coincides with the `k`-th
    review of the characterisation under Art. 5(2) of Directive 2000/60/EC (2013, 2019, ...). -/
theorem maps_eq_wfdCharacterisationReview (k : Nat) :
    cycleDeadline .maps k = WaterFramework.characterisationReview k := by
  cases k with
  | zero => rfl
  | succ k =>
    show (⟨2019 + 6 * k, 12, 22⟩ : Date) = ⟨2000 + (13 + 6 * (k + 1)), 12, 22⟩
    congr 1
    omega

/-- Art. 9(2): the deadline of the `k`-th plan coincides with the update `k + 1` of the river
    basin management plans under Art. 13(7) of Directive 2000/60/EC (2015, 2021, 2027, ...). -/
theorem plans_eq_wfdPlanUpdate (k : Nat) :
    cycleDeadline .plans k = WaterFramework.planDeadline .general (k + 1) := by
  cases k with
  | zero => rfl
  | succ k =>
    show (⟨2021 + 6 * k, 12, 22⟩ : Date) = ⟨2000 + (9 + 6 * (k + 1 + 1)), 12, 22⟩
    congr 1
    omega

/-- Art. 9(2): the first flood plan (2015) does not coincide with the first river basin management
    plan (2009), only with its first update. -/
theorem firstPlan_ne_firstRbmp :
    initialDeadline .plans ≠ WaterFramework.planDeadline .general 0 := by decide

/-! ## Public information (Art. 10) -/

/-- Art. 10(1): the documents made available to the public. -/
structure PublicDocuments where
  /-- The preliminary flood risk assessment. -/
  assessment : Bool
  /-- The flood hazard maps. -/
  hazardMaps : Bool
  /-- The flood risk maps. -/
  riskMaps : Bool
  /-- The flood risk management plans. -/
  plans : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1): all four documents are public. -/
def PublicDocuments.complete (p : PublicDocuments) : Bool :=
  p.assessment && p.hazardMaps && p.riskMaps && p.plans

/-! ## Transitional measures (Art. 13) -/

/-- Art. 13(1) to (3): the cut-off date, "before 22 December 2010". -/
def transitionalCutoff : Date := ⟨2010, 12, 22⟩

/-- Helper for Art. 13: an optional date falls strictly before the cut-off. -/
def beforeCutoff : Option Date → Bool
  | some d => decide (d < transitionalCutoff)
  | none => false

/-- Art. 13(1): what a Member State did before the cut-off for a river basin, sub-basin or coastal
    area. -/
structure EarlierWork where
  /-- Art. 13(1)(a): date on which an earlier risk assessment concluded that a potential
      significant flood risk exists. -/
  riskAssessmentConcluded : Option Date
  /-- Art. 13(1)(a): that conclusion led to identifying the area among the Art. 5(1) areas. -/
  ledToIdentification : Bool
  /-- Art. 13(1)(b): date of the decision to prepare maps and plans under this Directive. -/
  decidedMapsAndPlans : Option Date
  deriving DecidableEq, Repr

/-- Art. 13(1): the Member State may decide not to undertake the preliminary assessment. -/
def mayOmitAssessment (w : EarlierWork) : Bool :=
  (beforeCutoff w.riskAssessmentConcluded && w.ledToIdentification) ||
    beforeCutoff w.decidedMapsAndPlans

/-- Art. 13(1): the preliminary assessment is required unless the Member State decides to omit it
    and may do so. -/
def assessmentRequired (w : EarlierWork) (decidesToOmit : Bool) : Bool :=
  !(decidesToOmit && mayOmitAssessment w)

/-- Art. 13(2): maps finalised before the cut-off may be used if they give equivalent
    information to Art. 6. -/
def existingMapsUsable (finalised : Date) (equivalent : Bool) : Bool :=
  decide (finalised < transitionalCutoff) && equivalent

/-- Art. 13(3): plans finalised before the cut-off may be used if their content is equivalent to
    Art. 7. -/
def existingPlanUsable (finalised : Date) (equivalent : Bool) : Bool :=
  decide (finalised < transitionalCutoff) && equivalent

/-- Art. 13(1): a decision taken on 22 December 2010 itself is too late. -/
theorem cutoff_strict (w : EarlierWork) (h1 : w.decidedMapsAndPlans = some transitionalCutoff)
    (h2 : w.riskAssessmentConcluded = none) : mayOmitAssessment w = false := by
  have hc : decide (transitionalCutoff < transitionalCutoff) = false := by decide
  simp only [mayOmitAssessment, beforeCutoff, h1, h2, hc, Bool.false_and, Bool.or_false]

/-- Art. 13(1): an assessment may be omitted only by a Member State that chooses to omit it. -/
theorem assessmentRequired_of_no_decision (w : EarlierWork) : assessmentRequired w false = true :=
  rfl

/-- Arts. 13(4) and 14(1): the review deadlines of the assessment (or of the Art. 13(1)
    assessments and decisions) do not depend on the use of Art. 13: they are the same for every
    area. -/
def assessmentReviewDeadline (_w : EarlierWork) (_omitted : Bool) (k : Nat) : Date :=
  reviewDeadline .assessment k

/-- Art. 13(4): omitting the assessment leaves the Art. 14(1) review deadlines unchanged. -/
theorem transitional_without_prejudice_to_review (w : EarlierWork) (o : Bool) (k : Nat) :
    assessmentReviewDeadline w o k = reviewDeadline .assessment k := rfl

/-- Art. 13(1): non-vacuity witness: a decision of 1 June 2009 allows omitting the assessment. -/
theorem mayOmit_witness : mayOmitAssessment ⟨none, false, some ⟨2009, 6, 1⟩⟩ = true := by decide

/-- Art. 19 of 32007L0060: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art19Addressees : List String := ["Member States"]

end EuLaw.Environment.Floods

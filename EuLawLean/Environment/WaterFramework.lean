import EuLawLean.Time.Reg1182_71

/-!
# Directive 2000/60/EC (Water Framework Directive): status, environmental objectives and
  exemptions, deterioration, river basin districts and the planning cycle

Source: consolidated version 02000L0060-20260510 (CELLAR,
<http://publications.europa.eu/resource/celex/02000L0060-20260510>), ELI
<http://data.europa.eu/eli/dir/2000/60/oj>, the latest consolidated version served by CELLAR on
11 December 2026. It includes Decision 2455/2001/EC, Directives 2008/32/EC, 2008/105/EC,
2009/31/EC, 2013/39/EU, Council Directive 2013/64/EU (Mayotte time limits), Commission Directive
2014/101/EU and Directive (EU) 2026/805 of 30 March 2026 (OJ L, 2026/805, 20.4.2026). Directive
2026/805 entered into force on 10 May 2026 and must be transposed by 21 December 2027 (its
Art. 4(1)). It inserted the definition of deterioration (Art. 2(42)), the exemptions for short-term
impacts and for relocation of water or sediment (Art. 4(7a) and (7b)) and access to justice
(Art. 14a), and replaced Arts. 12 and 16. The later deadlines it sets for revised and new priority
substances (22 December 2033 and 22 December 2039, with extensions limited to one further plan
update) are in Directive 2008/105/EC and Directive 2006/118/EC, not in this Directive, and are not
modelled here.

Modelled:
* Status (Art. 2(17) to (20), Annex V 1.4.2 and 1.4.3): five ecological classes, ecological status
  as the lower of the biological and physico-chemical quality elements (one-out-all-out), good
  surface water status when both ecological and chemical status are good, ecological potential
  of heavily modified and artificial water bodies (Art. 2(8), (9) and (23)), groundwater status.
* Deterioration (Art. 2(42) as inserted by Directive 2026/805, codifying C-461/13 Weser, operative
  point 2): a drop of at least one quality element by one class, or any further decline of an
  element already in the lowest class.
* Environmental objectives (Art. 4(1) and (2)): good status by 15 years after entry into force
  (22 December 2015; Mayotte 22 December 2021), the most stringent objective prevails.
* Exemptions: designation of heavily modified and artificial bodies (Art. 4(3)), extensions
  (Art. 4(4)), less stringent objectives (Art. 4(5)), temporary deterioration (Art. 4(6)), new
  modifications (Art. 4(7)), short-term impacts (Art. 4(7a)), relocation (Art. 4(7b)), and the
  safeguard for other bodies (Art. 4(8)).
* River basin districts (Art. 3) and the plan they need (Art. 13(1) to (3)); drinking water
  thresholds (Art. 7(1)); cost recovery (Art. 9); the combined approach (Art. 10); programmes of
  measures (Art. 11); river basin management plans and reviews (Art. 13(6) and (7)); public
  consultation (Art. 14); the timetable (Arts. 3(8), 3(9), 5, 6(1), 8(2), 24 and 25).

Not modelled: monitoring content (Art. 8 except the date), Art. 12 cooperation, Art. 14a access
to justice, Art. 15 reporting, the pollution strategies of Arts. 16 and 17, Commission reports and
powers (Arts. 18 to 21), the transitional provisions and repeals of Art. 22, penalties (Art. 23),
and the technical content of Annexes II to X.

Assumptions:
* Ecological status is the lower of the biological and physico-chemical quality elements
  (Annex V 1.4.2(i)). Hydromorphological elements only separate high from good (normative
  definitions of Annex V 1.2): a body whose other elements are high is good when a
  hydromorphological element is below high. All elements count for deterioration (Art. 2(42)).
* Ecological potential is assessed on the same five-step scale against maximum ecological
  potential; "good and above" (Annex V 1.4.2(ii)) merges high and good.
* An Art. 4(4) extension over `n` further plan updates runs to the deadline of the plan update `n`
  cycles after the Art. 4(1) time limit. Two further updates after 22 December 2015 thus give
  22 December 2027; the year 2027 is this counting, not a date written in the text.
* The natural-conditions exception of Art. 4(4)(c) is a separate finding from the reason of
  Art. 4(4)(a)(iii).
* Art. 14(1) leaves the beginning of the plan period open; it is an input. The latest publication
  date is the same calendar day one to three years earlier (no rule for 29 February).
* Art. 9(1) "by 2010" names no day; only the year is modelled. An Art. 9(4) exemption covers both
  indents of the second subparagraph of Art. 9(1).
* The proviso at the end of Art. 11(3)(j) (objectives not compromised) binds every authorised
  discharge, geothermal reinjection included.
* Periods counted from an event (Arts. 3(8), 3(9), 11(8) and 14(2)) follow Regulation 1182/71
  (Art. 3(4): a period ending on a Saturday, Sunday or public holiday ends on the next working
  day). Deadlines fixed as a number of years after entry into force are taken as 22 December of
  that year, without that rollover.
* Qualitative findings (feasibility, cost, overriding public interest, mitigation) are inputs.
-/

namespace EuLaw.Environment.WaterFramework

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates and timetable -/

/-- Art. 25: the Directive entered into force on the day of its publication in OJ L 327 of
    22 December 2000. -/
def entryIntoForce : Date := ⟨2000, 12, 22⟩

/-- Helper for Arts. 4, 5, 8, 11 and 13: 22 December, `n` years after entry into force
    (Art. 25). -/
def yearsAfterEntry (n : Nat) : Date := ⟨entryIntoForce.year + n, 12, 22⟩

/-- Art. 4(1), last subparagraph, and Arts. 11(7), 11(8), 13(6) and 13(7) (inserted by Directive
    2013/64/EU): Mayotte has later time limits than every other territory. -/
inductive Region where
  /-- Every territory other than Mayotte. -/
  | general
  /-- Mayotte, outermost region within the meaning of Art. 349 TFEU. -/
  | mayotte
  deriving DecidableEq, Repr

/-- Art. 24(1): transposition deadline, 22 December 2003. -/
def transpositionDeadline : Date := ⟨2003, 12, 22⟩

/-- Art. 3(7) and (8): competent authorities identified by the Art. 24 date and listed to the
    Commission at the latest six months after it (Regulation 1182/71, Art. 3, with the public
    holidays `hol`). -/
def competentAuthorityListDeadline (hol : List Date) : Date :=
  periodEndDate hol transpositionDeadline (.months 6)

/-- Art. 3(9): a change to the information on competent authorities is notified within three
    months of the change taking effect (Regulation 1182/71, Art. 3). -/
def competentAuthorityChangeDeadline (hol : List Date) (changeEffective : Date) : Date :=
  periodEndDate hol changeEffective (.months 3)

/-- Arts. 5(1) and 6(1): characterisation, review of human impact, economic analysis and the
    register of protected areas completed at the latest four years after entry into force. -/
def characterisationDeadline : Date := yearsAfterEntry 4

/-- Art. 5(2): the analyses are reviewed at the latest 13 years after entry into force and every
    six years thereafter; `k` = 0 is the first review. -/
def characterisationReview (k : Nat) : Date := yearsAfterEntry (13 + 6 * k)

/-- Art. 8(2): monitoring programmes operational at the latest six years after entry into
    force. -/
def monitoringOperational : Date := yearsAfterEntry 6

/-- Art. 11(7): programmes of measures established at the latest nine years after entry into
    force; for Mayotte 22 December 2015. -/
def programmeEstablished : Region → Date
  | .general => yearsAfterEntry 9
  | .mayotte => ⟨2015, 12, 22⟩

/-- Art. 11(7): all measures operational at the latest 12 years after entry into force; for
    Mayotte 22 December 2018. -/
def measuresOperational : Region → Date
  | .general => yearsAfterEntry 12
  | .mayotte => ⟨2018, 12, 22⟩

/-- Art. 11(8), second sentence: a new or revised measure is operational within three years of
    its establishment (Regulation 1182/71, Art. 3). -/
def revisedMeasureOperational (hol : List Date) (established : Date) : Date :=
  periodEndDate hol established (.years 3)

/-- Arts. 13(6) and 13(7): the deadline of the `k`-th river basin management plan, `k` = 0 being
    the first plan (nine years after entry into force, 22 December 2009; Mayotte 22 December 2015)
    and each update following six years later (first update 15 years after entry into force,
    22 December 2015; Mayotte 22 December 2021). Art. 11(8) uses the same dates for the review of
    programmes of measures, and Art. 5(2) is offset by two years. -/
def planDeadline (r : Region) (k : Nat) : Date :=
  match r with
  | .general => yearsAfterEntry (9 + 6 * k)
  | .mayotte => ⟨2015 + 6 * k, 12, 22⟩

/-- Art. 11(8): review of the programme of measures; the same cycle as the plan (Art. 13(7)),
    `k` = 1 being the first review. -/
def programmeReview (r : Region) (k : Nat) : Date := planDeadline r k

/-- Art. 4(1)(a)(ii), (a)(iii), (b)(ii) and (c): good status at the latest 15 years after entry
    into force (22 December 2015); for Mayotte 22 December 2021. -/
def objectiveDeadline : Region → Date
  | .general => yearsAfterEntry 15
  | .mayotte => ⟨2021, 12, 22⟩

/-- Helper for Arts. 4(4) and 13(7): 22 December of a year from 1 on is an existing date. -/
theorem dec22_valid (y : Nat) (hy : 1 ≤ y) : (⟨y, 12, 22⟩ : Date).Valid := by
  simp [Date.Valid, daysInMonth, hy]

/-- Arts. 13(6) and 13(7): the plan deadlines are 2009, 2015, 2021 and 2027 (22 December). -/
theorem planDeadlines_general :
    (List.range 4).map (planDeadline .general) =
      [⟨2009, 12, 22⟩, ⟨2015, 12, 22⟩, ⟨2021, 12, 22⟩, ⟨2027, 12, 22⟩] := by decide

/-- Art. 13(7): each review falls exactly six years after the previous plan, on the same day. -/
theorem planDeadline_succ (r : Region) (k : Nat) :
    (planDeadline r (k + 1)).year = (planDeadline r k).year + 6 ∧
      (planDeadline r (k + 1)).month = 12 ∧ (planDeadline r (k + 1)).day = 22 := by
  cases r <;> simp [planDeadline, yearsAfterEntry, entryIntoForce] <;> omega

/-- Art. 13(7): the plan deadlines are strictly increasing. -/
theorem planDeadline_lt (r : Region) (k : Nat) : planDeadline r k < planDeadline r (k + 1) := by
  cases r
  · show (⟨2000 + (9 + 6 * k), 12, 22⟩ : Date) < ⟨2000 + (9 + 6 * (k + 1)), 12, 22⟩
    exact Date.toDays_lt_of_key_lt (dec22_valid _ (by omega)) (dec22_valid _ (by omega))
      (by simp only [Date.key]; omega)
  · show (⟨2015 + 6 * k, 12, 22⟩ : Date) < ⟨2015 + 6 * (k + 1), 12, 22⟩
    exact Date.toDays_lt_of_key_lt (dec22_valid _ (by omega)) (dec22_valid _ (by omega))
      (by simp only [Date.key]; omega)

/-- Arts. 4(1) and 13(7): the Art. 4(1) time limit coincides with the first plan update. -/
theorem objectiveDeadline_eq_firstUpdate (r : Region) :
    objectiveDeadline r = planDeadline r 1 := by
  cases r <;> decide

/-! ## Status classes (Art. 2 and Annex V) -/

/-- Annex V 1.4.2(i): the five ecological status classes, from high to bad. -/
inductive StatusClass where
  | high | good | moderate | poor | bad
  deriving DecidableEq, Repr

/-- Annex V 1.4.2(i): position on the scale, 0 for high and 4 for bad (larger is worse). -/
def StatusClass.rank : StatusClass → Nat
  | .high => 0
  | .good => 1
  | .moderate => 2
  | .poor => 3
  | .bad => 4

/-- Art. 2(22) and Annex V 1.4.2(i): the class is good or high. -/
def StatusClass.atLeastGood (c : StatusClass) : Bool := decide (c.rank ≤ 1)

/-- Annex V 1.4.2(i): the lower (worse) of two classes. -/
def StatusClass.worse (a b : StatusClass) : StatusClass := if a.rank ≤ b.rank then b else a

/-- Helper for Annex V 1.4.2: the rank of the worse class is the maximum of the ranks. -/
theorem StatusClass.rank_worse (a b : StatusClass) :
    (a.worse b).rank = max a.rank b.rank := by
  unfold StatusClass.worse
  split <;> omega

/-- Annex V 1.4.2(ii): ecological potential classes of heavily modified and artificial water
    bodies; "good and above" merges high and good. -/
inductive PotentialClass where
  | goodAndAbove | moderate | poor | bad
  deriving DecidableEq, Repr

/-- Annex V 1.4.2(ii): the potential class of a class assessed against maximum ecological
    potential. -/
def StatusClass.toPotential : StatusClass → PotentialClass
  | .high | .good => .goodAndAbove
  | .moderate => .moderate
  | .poor => .poor
  | .bad => .bad

/-- Annex V 1.1 and 1.2: the groups of quality elements for ecological status. -/
inductive ElementKind where
  | biological | hydromorphological | physicoChemical
  deriving DecidableEq, Repr

/-- Annex V 1.4.2(i): the classification uses the biological and physico-chemical results. -/
def ElementKind.classifies : ElementKind → Bool
  | .hydromorphological => false
  | _ => true

/-- Annex V 1.4.2: the class of one quality element of a body of surface water. -/
structure QualityElement where
  kind : ElementKind
  cls : StatusClass
  deriving DecidableEq, Repr

/-- Annex V 1.4.2(i): the lower of the values of the biological and physico-chemical quality
    elements (one-out-all-out). With no element it is high. -/
def coreStatus : List QualityElement → StatusClass
  | [] => .high
  | e :: es => if e.kind.classifies then e.cls.worse (coreStatus es) else coreStatus es

/-- Annex V 1.2 (normative definitions): a hydromorphological element below high status, which
    rules out high ecological status. -/
def QualityElement.hydroBelowHigh (e : QualityElement) : Bool :=
  e.kind == .hydromorphological && e.cls != .high

/-- Annex V 1.4.2(i) and 1.2, Art. 2(21): ecological status is the lower of the biological and
    physico-chemical elements, lowered from high to good when a hydromorphological element is
    below high. -/
def ecologicalStatus (els : List QualityElement) : StatusClass :=
  if coreStatus els = .high ∧ els.any QualityElement.hydroBelowHigh = true then .good
  else coreStatus els

/-- Helper for Annex V 1.4.2 and 1.2: the rank of ecological status is the maximum of the core
    rank and the hydromorphological cap. -/
theorem rank_ecologicalStatus (els : List QualityElement) :
    (ecologicalStatus els).rank =
      max (coreStatus els).rank (if els.any QualityElement.hydroBelowHigh then 1 else 0) := by
  unfold ecologicalStatus
  cases h1 : coreStatus els <;> cases h2 : els.any QualityElement.hydroBelowHigh <;>
    simp [StatusClass.rank]

/-- Annex V 1.4.2 and 1.2: ecological status is the core one-out-all-out class, except that a
    core class of high is lowered to good by a hydromorphological element. -/
theorem ecologicalStatus_cases (els : List QualityElement) :
    ecologicalStatus els = coreStatus els ∨
      (coreStatus els = .high ∧ ecologicalStatus els = .good) := by
  unfold ecologicalStatus
  split
  · next h => exact Or.inr ⟨h.1, rfl⟩
  · exact Or.inl rfl

/-- Annex V 1.4.2(i), attainment: the core class is high (no classifying element) or is the class
    of some classifying element; with `oneOutAllOut_core` it is the worst of them. -/
theorem coreStatus_attained (els : List QualityElement) :
    coreStatus els = .high ∨
      ∃ e ∈ els, e.kind.classifies = true ∧ e.cls = coreStatus els := by
  induction els with
  | nil => exact Or.inl rfl
  | cons x xs ih =>
    simp only [coreStatus]
    by_cases hx : x.kind.classifies = true
    · rw [ite_eq_left hx]
      unfold StatusClass.worse
      split
      · rcases ih with h | ⟨e, he, hk, hc⟩
        · exact Or.inl h
        · exact Or.inr ⟨e, by simp [he], hk, hc⟩
      · exact Or.inr ⟨x, by simp, hx, rfl⟩
    · rw [ite_eq_right hx]
      rcases ih with h | ⟨e, he, hk, hc⟩
      · exact Or.inl h
      · exact Or.inr ⟨e, by simp [he], hk, hc⟩

/-- Annex V 1.4.2(i), one-out-all-out: the core class is no better than any classifying
    element. -/
theorem oneOutAllOut_core (els : List QualityElement) (e : QualityElement) (he : e ∈ els)
    (hk : e.kind.classifies = true) : e.cls.rank ≤ (coreStatus els).rank := by
  induction els with
  | nil => simp at he
  | cons x xs ih =>
    simp only [List.mem_cons] at he
    simp only [coreStatus]
    by_cases hx : x.kind.classifies = true
    · rw [ite_eq_left hx, StatusClass.rank_worse]
      rcases he with rfl | h
      · exact Nat.le_max_left _ _
      · exact Nat.le_trans (ih h) (Nat.le_max_right _ _)
    · rw [ite_eq_right hx]
      rcases he with rfl | h
      · exact absurd hk hx
      · exact ih h

/-- Annex V 1.4.2(i), one-out-all-out: ecological status is no better than any classifying
    element. -/
theorem oneOutAllOut (els : List QualityElement) (e : QualityElement) (he : e ∈ els)
    (hk : e.kind.classifies = true) : e.cls.rank ≤ (ecologicalStatus els).rank := by
  rw [rank_ecologicalStatus]
  exact Nat.le_trans (oneOutAllOut_core els e he hk) (Nat.le_max_left _ _)

/-- Helper for Annex V 1.4.2(i) and Art. 2(22): the core class is good or high exactly when every
    classifying element is. -/
theorem coreGood_iff (els : List QualityElement) :
    (coreStatus els).atLeastGood = true ↔
      ∀ e ∈ els, e.kind.classifies = true → e.cls.atLeastGood = true := by
  simp only [StatusClass.atLeastGood, decide_eq_true_eq]
  constructor
  · intro h e he hk
    exact Nat.le_trans (oneOutAllOut_core els e he hk) h
  · intro h
    induction els with
    | nil => simp [coreStatus, StatusClass.rank]
    | cons x xs ih =>
      have ih' := ih (fun e he hk => h e (by simp [he]) hk)
      simp only [coreStatus]
      by_cases hx : x.kind.classifies = true
      · rw [ite_eq_left hx, StatusClass.rank_worse]
        exact Nat.max_le.mpr ⟨h x (by simp) hx, ih'⟩
      · rw [ite_eq_right hx]
        exact ih'

/-- Annex V 1.4.2(i) and Art. 2(22): the body has good ecological status exactly when every
    biological and physico-chemical element is good or high (hydromorphological elements only
    decide between high and good). -/
theorem ecologicalGood_iff (els : List QualityElement) :
    (ecologicalStatus els).atLeastGood = true ↔
      ∀ e ∈ els, e.kind.classifies = true → e.cls.atLeastGood = true := by
  rw [← coreGood_iff]
  simp only [StatusClass.atLeastGood, decide_eq_true_eq]
  rw [rank_ecologicalStatus]
  have hcap : (if els.any QualityElement.hydroBelowHigh then 1 else 0) ≤ 1 := by
    split <;> decide
  constructor
  · intro h
    exact Nat.le_trans (Nat.le_max_left _ _) h
  · intro h
    exact Nat.max_le.mpr ⟨h, hcap⟩

/-- Annex V 1.4.3 as amended by Directive 2026/805: chemical status is good or failing to achieve
    good (Art. 2(24)). -/
inductive ChemicalStatus where
  | good | failingToAchieveGood
  deriving DecidableEq, Repr

/-- Art. 2(8) and (9): natural, heavily modified or artificial body of surface water. -/
inductive BodyNature where
  | natural | heavilyModified | artificial
  deriving DecidableEq, Repr

/-- Art. 2(10): a body of surface water with its quality elements and chemical status
    (Annex V 1.4.2 and 1.4.3). For heavily modified and artificial bodies the elements are
    assessed against maximum ecological potential (Annex V 1.4.2(ii)). -/
structure SurfaceWaterBody where
  nature : BodyNature
  elements : List QualityElement
  chemical : ChemicalStatus
  deriving DecidableEq, Repr

/-- Art. 2(18): good surface water status when both ecological and chemical status are at least
    good. -/
def SurfaceWaterBody.goodSurfaceWaterStatus (b : SurfaceWaterBody) : Bool :=
  (ecologicalStatus b.elements).atLeastGood && b.chemical == .good

/-- Art. 2(23) and Annex V 1.4.2(ii): good ecological potential of a heavily modified or
    artificial body. -/
def SurfaceWaterBody.goodEcologicalPotential (b : SurfaceWaterBody) : Bool :=
  b.nature != .natural && (ecologicalStatus b.elements).toPotential == .goodAndAbove

/-- Art. 4(1)(a)(ii) and (iii): the status objective of a body of surface water: good surface
    water status, or for heavily modified and artificial bodies good ecological potential and
    good surface water chemical status. -/
def SurfaceWaterBody.statusObjectiveMet (b : SurfaceWaterBody) : Bool :=
  match b.nature with
  | .natural => b.goodSurfaceWaterStatus
  | _ => b.goodEcologicalPotential && b.chemical == .good

/-- Art. 2(18): good surface water status holds exactly when ecological status and chemical
    status are both good. -/
theorem goodSurfaceWaterStatus_iff (b : SurfaceWaterBody) :
    b.goodSurfaceWaterStatus = true ↔
      (ecologicalStatus b.elements).atLeastGood = true ∧ b.chemical = .good := by
  simp [SurfaceWaterBody.goodSurfaceWaterStatus]

/-- Art. 2(19) and (20): groundwater quantitative and chemical status are good or poor. -/
inductive GroundwaterClass where
  | good | poor
  deriving DecidableEq, Repr

/-- Art. 2(12): a body of groundwater with its quantitative and chemical status. -/
structure GroundwaterBody where
  quantitative : GroundwaterClass
  chemical : GroundwaterClass
  deriving DecidableEq, Repr

/-- Art. 2(19): groundwater status is the poorer of quantitative and chemical status. -/
def GroundwaterBody.status (g : GroundwaterBody) : GroundwaterClass :=
  if g.quantitative = .good ∧ g.chemical = .good then .good else .poor

/-- Art. 2(20): good groundwater status when both statuses are at least good. -/
theorem GroundwaterBody.status_good_iff (g : GroundwaterBody) :
    g.status = .good ↔ g.quantitative = .good ∧ g.chemical = .good := by
  unfold GroundwaterBody.status
  split <;> simp_all

/-! ## Deterioration (Art. 2(42), C-461/13) -/

/-- Art. 2(42): the change of one quality element between two assessments. `declinedWithinClass`
    records a measured decline that does not change the class. -/
structure ElementChange where
  kind : ElementKind
  before : StatusClass
  after : StatusClass
  declinedWithinClass : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(42) as inserted by Directive 2026/805, and C-461/13 Weser, operative point 2: the
    element falls by at least one class, or it was already in the lowest class and declines
    further. -/
def ElementChange.deteriorated (c : ElementChange) : Bool :=
  decide (c.before.rank < c.after.rank) || (c.before == .bad && c.declinedWithinClass)

/-- Art. 2(42): deterioration of the status of a body of water when at least one quality element
    (of any kind, Annex V) deteriorates, even if the body's class does not fall. -/
def bodyDeteriorated (cs : List ElementChange) : Bool := cs.any ElementChange.deteriorated

/-- Art. 2(42): the element as assessed before the change. -/
def ElementChange.beforeElement (c : ElementChange) : QualityElement := ⟨c.kind, c.before⟩

/-- Art. 2(42): the element as assessed after the change. -/
def ElementChange.afterElement (c : ElementChange) : QualityElement := ⟨c.kind, c.after⟩

/-- Helper for Art. 2(42) and Annex V 1.4.2: if no element got worse, the core class did not get
    worse. -/
theorem coreStatus_mono (cs : List ElementChange)
    (h : ∀ c ∈ cs, c.after.rank ≤ c.before.rank) :
    (coreStatus (cs.map ElementChange.afterElement)).rank ≤
      (coreStatus (cs.map ElementChange.beforeElement)).rank := by
  induction cs with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
    have ih' := ih (fun c hc => h c (by simp [hc]))
    have hx := h x (by simp)
    simp only [List.map_cons, coreStatus, ElementChange.afterElement,
      ElementChange.beforeElement]
    by_cases hk : x.kind.classifies = true
    · rw [ite_eq_left hk, ite_eq_left hk, StatusClass.rank_worse, StatusClass.rank_worse]
      exact Nat.max_le.mpr ⟨Nat.le_trans hx (Nat.le_max_left _ _),
        Nat.le_trans ih' (Nat.le_max_right _ _)⟩
    · rw [ite_eq_right hk, ite_eq_right hk]
      exact ih'

/-- Helper for Art. 2(42) and Annex V 1.2: if no element got worse, a hydromorphological element
    below high after the change was already below high before it. -/
theorem hydroCap_mono (cs : List ElementChange)
    (h : ∀ c ∈ cs, c.after.rank ≤ c.before.rank)
    (ha : (cs.map ElementChange.afterElement).any QualityElement.hydroBelowHigh = true) :
    (cs.map ElementChange.beforeElement).any QualityElement.hydroBelowHigh = true := by
  induction cs with
  | nil => simp at ha
  | cons x xs ih =>
    have hr := h x (by simp)
    have ih' := fun hxs => ih (fun c hc => h c (by simp [hc])) hxs
    simp only [List.map_cons, List.any_cons, Bool.or_eq_true] at ha ⊢
    rcases ha with hx | hxs
    · left
      obtain ⟨k, b, a, d⟩ := x
      revert hx hr
      cases k <;> cases a <;> cases b <;> cases d <;> decide
    · exact Or.inr (ih' hxs)

/-- Helper for Art. 2(42) and Annex V 1.4.2: if no element got worse, the ecological status did
    not get worse. -/
theorem ecologicalStatus_mono (cs : List ElementChange)
    (h : ∀ c ∈ cs, c.after.rank ≤ c.before.rank) :
    (ecologicalStatus (cs.map ElementChange.afterElement)).rank ≤
      (ecologicalStatus (cs.map ElementChange.beforeElement)).rank := by
  rw [rank_ecologicalStatus, rank_ecologicalStatus]
  have hc := coreStatus_mono cs h
  have hcap : (if (cs.map ElementChange.afterElement).any QualityElement.hydroBelowHigh then 1
      else 0) ≤
      (if (cs.map ElementChange.beforeElement).any QualityElement.hydroBelowHigh then 1
        else 0) := by
    by_cases ha : (cs.map ElementChange.afterElement).any QualityElement.hydroBelowHigh = true
    · rw [ite_eq_left ha, ite_eq_left (hydroCap_mono cs h ha)]
      exact Nat.le_refl _
    · simp [ha]
  exact Nat.max_le.mpr ⟨Nat.le_trans hc (Nat.le_max_left _ _),
    Nat.le_trans hcap (Nat.le_max_right _ _)⟩

/-- Art. 2(42), C-461/13 operative point 2: a fall in the ecological status class of the body
    is always a deterioration. -/
theorem classDrop_deteriorates (cs : List ElementChange)
    (h : (ecologicalStatus (cs.map ElementChange.beforeElement)).rank <
      (ecologicalStatus (cs.map ElementChange.afterElement)).rank) :
    bodyDeteriorated cs = true := by
  by_cases hd : bodyDeteriorated cs = true
  · exact hd
  · exfalso
    have hall : ∀ c ∈ cs, c.after.rank ≤ c.before.rank := by
      intro c hc
      have hc' : c.deteriorated = false := by
        simp only [bodyDeteriorated, List.any_eq_true, not_exists, not_and,
          Bool.not_eq_true] at hd
        exact hd c hc
      simp only [ElementChange.deteriorated, Bool.or_eq_false_iff,
        decide_eq_false_iff_not] at hc'
      have := hc'.1
      omega
    have := ecologicalStatus_mono cs hall
    omega

/-- Art. 2(42), second part, and C-461/13 operative point 2: an element already in the lowest
    class deteriorates by any further decline. -/
theorem lowestClass_anyDecline (c : ElementChange) (hb : c.before = .bad)
    (hd : c.declinedWithinClass = true) : c.deteriorated = true := by
  simp [ElementChange.deteriorated, hb, hd]

/-- Art. 2(42) and C-461/13: a decline within a class that is not the lowest is not a
    deterioration (counterexample to reading every decline as deterioration). -/
theorem declineWithinGood_notDeterioration :
    (⟨.biological, .good, .good, true⟩ : ElementChange).deteriorated = false := by decide

/-- Art. 2(42) and C-461/13: an element falling from high to good is a deterioration although
    the body's ecological status (moderate, set by another element) does not change. -/
theorem deterioration_without_classDrop :
    ∃ cs : List ElementChange, bodyDeteriorated cs = true ∧
      ecologicalStatus (cs.map ElementChange.beforeElement) =
        ecologicalStatus (cs.map ElementChange.afterElement) :=
  ⟨[⟨.biological, .high, .good, false⟩, ⟨.physicoChemical, .moderate, .moderate, false⟩],
    by decide⟩

/-! ## Environmental objectives (Art. 4(1) and (2)) -/

/-- Art. 4(2): the better (more demanding) of two target classes. -/
def StatusClass.better (a b : StatusClass) : StatusClass := if a.rank ≤ b.rank then a else b

/-- Art. 4(2): where several objectives under Art. 4(1) relate to a body of water, the most
    stringent applies; with none, any class meets it. -/
def mostStringent : List StatusClass → StatusClass
  | [] => .bad
  | t :: ts => t.better (mostStringent ts)

/-- Art. 4(2): meeting the most stringent objective meets every objective. -/
theorem mostStringent_meets_all (ts : List StatusClass) (c : StatusClass)
    (h : c.rank ≤ (mostStringent ts).rank) : ∀ t ∈ ts, c.rank ≤ t.rank := by
  induction ts with
  | nil => intro t ht; simp at ht
  | cons x xs ih =>
    intro t ht
    simp only [mostStringent, StatusClass.better] at h
    simp only [List.mem_cons] at ht
    split at h
    · rcases ht with rfl | ht
      · exact h
      · exact ih (by omega) t ht
    · rcases ht with rfl | ht
      · omega
      · exact ih h t ht

/-! ## Heavily modified and artificial water bodies (Art. 4(3)) -/

/-- Art. 4(3)(a)(i) to (v): uses that the restoration changes would significantly harm. -/
inductive SpecifiedUse where
  /-- (i) the wider environment. -/
  | widerEnvironment
  /-- (ii) navigation, including port facilities, or recreation. -/
  | navigationOrRecreation
  /-- (iii) water storage, such as drinking-water supply, power generation or irrigation. -/
  | waterStorage
  /-- (iv) water regulation, flood protection, land drainage. -/
  | waterRegulation
  /-- (v) other equally important sustainable human development activities. -/
  | otherSustainableDevelopment
  deriving DecidableEq, Repr

/-- Art. 4(3): facts for designating a body as artificial or heavily modified. -/
structure DesignationCase where
  /-- (a): uses on which the hydromorphological changes needed for good ecological status would
      have significant adverse effects. -/
  adverselyAffected : List SpecifiedUse
  /-- (b): the beneficial objectives cannot reasonably be achieved by a significantly better
      environmental option, for technical feasibility or disproportionate cost. -/
  noBetterOption : Bool
  /-- Second subparagraph: designation and reasons set out in the plan, reviewed every six
      years. -/
  reasonsInPlan : Bool
  /-- Art. 4(8): other bodies not permanently excluded or compromised. -/
  otherBodiesNotCompromised : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3) and (8): the designation is allowed. -/
def DesignationCase.allowed (d : DesignationCase) : Bool :=
  !d.adverselyAffected.isEmpty && d.noBetterOption && d.reasonsInPlan &&
    d.otherBodiesNotCompromised

/-! ## Extensions (Art. 4(4)) -/

/-- Art. 4(4)(c): the deadline reached after `n` further updates of the river basin management
    plan, counted from the Art. 4(1) time limit. -/
def extendedDeadline (r : Region) (n : Nat) : Date := planDeadline r (1 + n)

/-- Art. 4(4): facts of an extension of the Art. 4(1) time limit for a body of water. -/
structure ExtensionCase where
  region : Region
  /-- Art. 4(4)(c): number of further plan updates over which the objective is phased. -/
  furtherUpdates : Nat
  /-- Art. 4(4)(a)(i): phases exceeding the timescale for reasons of technical feasibility. -/
  technicalFeasibility : Bool
  /-- Art. 4(4)(a)(ii): completion in time would be disproportionately expensive. -/
  disproportionateCost : Bool
  /-- Art. 4(4)(a)(iii): natural conditions do not allow timely improvement. -/
  naturalConditions : Bool
  /-- Art. 4(4)(b): extension and reasons set out and explained in the plan. -/
  setOutInPlan : Bool
  /-- Art. 4(4)(c), exception: natural conditions prevent achievement within two updates. -/
  naturalConditionsBeyondTwoUpdates : Bool
  /-- Art. 4(4)(d): summary of measures, delays and timetable in the plan. -/
  measuresSummaryInPlan : Bool
  /-- Art. 4(4), chapeau: element changes over the extension (no further deterioration). -/
  statusChanges : List ElementChange
  /-- Art. 4(8): other bodies in the district are not permanently excluded or compromised. -/
  otherBodiesNotCompromised : Bool
  deriving DecidableEq, Repr

/-- Art. 4(4)(a) to (d) and Art. 4(8): the extension is allowed. -/
def ExtensionCase.valid (e : ExtensionCase) : Bool :=
  (e.technicalFeasibility || e.disproportionateCost || e.naturalConditions) &&
    e.setOutInPlan &&
    (decide (e.furtherUpdates ≤ 2) || e.naturalConditionsBeyondTwoUpdates) &&
    e.measuresSummaryInPlan && !bodyDeteriorated e.statusChanges && e.otherBodiesNotCompromised

/-- Art. 4(4)(c): the extended deadline of the case. -/
def ExtensionCase.deadline (e : ExtensionCase) : Date := extendedDeadline e.region e.furtherUpdates

/-- Art. 4(4)(c): outside Mayotte, at most two further updates end no later than
    22 December 2027. -/
theorem extendedDeadline_general_le (n : Nat) (hn : n ≤ 2) :
    extendedDeadline .general n ≤ (⟨2027, 12, 22⟩ : Date) := by
  show (⟨2000 + (9 + 6 * (1 + n)), 12, 22⟩ : Date) ≤ ⟨2027, 12, 22⟩
  exact Date.toDays_le_of_key_le (dec22_valid _ (by omega)) (dec22_valid 2027 (by decide))
    (by simp only [Date.key]; omega)

/-- Art. 4(4)(c): a valid extension outside Mayotte without the natural-conditions exception
    never runs beyond 22 December 2027. -/
theorem extension_deadline_le_2027 (e : ExtensionCase) (hv : e.valid = true)
    (hr : e.region = .general) (hnat : e.naturalConditionsBeyondTwoUpdates = false) :
    e.deadline ≤ (⟨2027, 12, 22⟩ : Date) := by
  have hn : e.furtherUpdates ≤ 2 := by
    revert hv
    unfold ExtensionCase.valid
    rw [hnat]
    by_cases h : e.furtherUpdates ≤ 2 <;> simp [h]
  unfold ExtensionCase.deadline
  rw [hr]
  exact extendedDeadline_general_le _ hn

/-- Art. 4(4), chapeau: an extension is never valid while an element deteriorates. -/
theorem extension_invalid_if_deterioration (e : ExtensionCase)
    (h : bodyDeteriorated e.statusChanges = true) : e.valid = false := by
  simp [ExtensionCase.valid, h]

/-- Art. 4(4)(c), non-vacuity of `extension_deadline_le_2027`: a valid extension over two further
    updates, for disproportionate cost, ends exactly on 22 December 2027. -/
theorem extension_2027_witness :
    ∃ e : ExtensionCase, e.valid = true ∧ e.region = .general ∧
      e.naturalConditionsBeyondTwoUpdates = false ∧ e.deadline = ⟨2027, 12, 22⟩ :=
  ⟨{ region := .general, furtherUpdates := 2, technicalFeasibility := false,
     disproportionateCost := true, naturalConditions := false, setOutInPlan := true,
     naturalConditionsBeyondTwoUpdates := false, measuresSummaryInPlan := true,
     statusChanges := [], otherBodiesNotCompromised := true }, by decide⟩

/-- Art. 4(4)(c) with Art. 4(1), last subparagraph (counterexample): for Mayotte two further
    updates run to 22 December 2033, so the 2027 bound needs the region hypothesis. -/
theorem mayotte_extension_beyond_2027 :
    ∃ e : ExtensionCase, e.valid = true ∧ e.region = .mayotte ∧
      e.naturalConditionsBeyondTwoUpdates = false ∧ ¬ e.deadline ≤ (⟨2027, 12, 22⟩ : Date) :=
  ⟨{ region := .mayotte, furtherUpdates := 2, technicalFeasibility := true,
     disproportionateCost := false, naturalConditions := false, setOutInPlan := true,
     naturalConditionsBeyondTwoUpdates := false, measuresSummaryInPlan := true,
     statusChanges := [], otherBodiesNotCompromised := true }, by decide⟩

/-- Art. 4(4)(c), exception (counterexample): where natural conditions prevent achievement within
    two updates, a valid extension may run past 2027. -/
theorem naturalConditions_extension_beyond_2027 :
    ∃ e : ExtensionCase, e.valid = true ∧ e.region = .general ∧
      ¬ e.deadline ≤ (⟨2027, 12, 22⟩ : Date) :=
  ⟨{ region := .general, furtherUpdates := 3, technicalFeasibility := false,
     disproportionateCost := false, naturalConditions := true, setOutInPlan := true,
     naturalConditionsBeyondTwoUpdates := true, measuresSummaryInPlan := true,
     statusChanges := [], otherBodiesNotCompromised := true }, by decide⟩

/-! ## Less stringent objectives (Art. 4(5)) -/

/-- Art. 4(5): facts for less stringent environmental objectives for a body of water. -/
structure LessStringentCase where
  /-- Chapeau: affected by human activity or natural condition so that the Art. 4(1) objectives
      are infeasible or disproportionately expensive. -/
  infeasibleOrDisproportionate : Bool
  /-- (a): the needs served cannot be met by a significantly better environmental option. -/
  noBetterMeans : Bool
  /-- (b): highest possible status (surface water) or least possible change (groundwater). -/
  bestPossibleStatus : Bool
  /-- (c): element changes (no further deterioration). -/
  statusChanges : List ElementChange
  /-- (d): objectives and reasons in the plan, reviewed every six years. -/
  inPlanAndReviewed : Bool
  /-- Art. 4(8): other bodies not permanently excluded or compromised. -/
  otherBodiesNotCompromised : Bool
  deriving DecidableEq, Repr

/-- Art. 4(5)(a) to (d) and Art. 4(8): less stringent objectives are allowed. -/
def LessStringentCase.allowed (c : LessStringentCase) : Bool :=
  c.infeasibleOrDisproportionate && c.noBetterMeans && c.bestPossibleStatus &&
    !bodyDeteriorated c.statusChanges && c.inPlanAndReviewed && c.otherBodiesNotCompromised

/-! ## Temporary deterioration (Art. 4(6)) -/

/-- Art. 4(6), chapeau: the cause of a temporary deterioration. -/
inductive TemporaryCause where
  /-- Natural cause or force majeure, exceptional or not reasonably foreseeable (extreme floods,
      prolonged droughts). -/
  | naturalOrForceMajeure
  /-- Accident that could not reasonably have been foreseen. -/
  | unforeseeableAccident
  /-- Any other cause, such as a foreseeable event or a planned activity. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(6): facts of a temporary deterioration. -/
structure TemporaryDeteriorationCase where
  cause : TemporaryCause
  /-- (a): practicable steps against further deterioration and for other bodies. -/
  practicableSteps : Bool
  /-- (b): conditions and indicators for declaring such circumstances stated in the plan. -/
  conditionsInPlan : Bool
  /-- (c): measures included in the programme, not compromising recovery. -/
  measuresInProgramme : Bool
  /-- (d): effects reviewed annually and restoration measures taken. -/
  reviewedAnnually : Bool
  /-- (e): summary in the next plan update. -/
  summaryInNextUpdate : Bool
  /-- Art. 4(8): other bodies not permanently excluded or compromised. -/
  otherBodiesNotCompromised : Bool
  deriving DecidableEq, Repr

/-- Art. 4(6)(a) to (e) and Art. 4(8): the temporary deterioration is not a breach. -/
def TemporaryDeteriorationCase.excused (t : TemporaryDeteriorationCase) : Bool :=
  t.cause != .other && t.practicableSteps && t.conditionsInPlan && t.measuresInProgramme &&
    t.reviewedAnnually && t.summaryInNextUpdate && t.otherBodiesNotCompromised

/-- Art. 4(6), chapeau: a deterioration with another cause is never excused under Art. 4(6). -/
theorem temporary_requires_cause (t : TemporaryDeteriorationCase) (h : t.cause = .other) :
    t.excused = false := by
  simp [TemporaryDeteriorationCase.excused, h]

/-! ## New modifications (Art. 4(7)) -/

/-- Art. 4(7), first and second indents: the activity causing the failure. -/
inductive NewActivity where
  /-- New modification of the physical characteristics of a surface water body. -/
  | physicalModification
  /-- Alteration of the level of a body of groundwater. -/
  | groundwaterLevelAlteration
  /-- New sustainable human development activity. -/
  | sustainableHumanDevelopment
  deriving DecidableEq, Repr

/-- Art. 4(7), first and second indents: the failure to be excused. -/
inductive Art4_7Failure where
  /-- Failure to achieve good groundwater status, good ecological status or potential. -/
  | notAchievingGood
  /-- Deterioration of the status of a body of surface water from one class to another. -/
  | surfaceDeterioration (fromClass toClass : StatusClass)
  /-- Deterioration of the status of a body of groundwater. -/
  | groundwaterDeterioration
  deriving DecidableEq, Repr

/-- Art. 4(7): facts of a new modification or new activity. -/
structure NewModificationCase where
  activity : NewActivity
  failure : Art4_7Failure
  /-- (a): all practicable steps to mitigate the adverse impact. -/
  mitigation : Bool
  /-- (b): reasons set out in the plan and objectives reviewed every six years. -/
  reasonsInPlan : Bool
  /-- (c): overriding public interest, or benefits to health, safety or sustainable development
      outweigh the benefits of the objectives. -/
  overridingInterest : Bool
  /-- (d): no significantly better environmental option, for technical feasibility or
      disproportionate cost. -/
  noBetterOption : Bool
  /-- Art. 4(8): other bodies not permanently excluded or compromised. -/
  otherBodiesNotCompromised : Bool
  deriving DecidableEq, Repr

/-- Art. 4(7), indents: the activity can in principle excuse the failure. A new sustainable human
    development activity excuses only a deterioration from high to good status of surface
    water. -/
def NewModificationCase.coveredFailure (m : NewModificationCase) : Bool :=
  match m.activity, m.failure with
  | .sustainableHumanDevelopment, .surfaceDeterioration .high .good => true
  | .sustainableHumanDevelopment, _ => false
  | _, _ => true

/-- Art. 4(7)(a) to (d) and Art. 4(8): no breach of the Directive. -/
def NewModificationCase.excused (m : NewModificationCase) : Bool :=
  m.coveredFailure && m.mitigation && m.reasonsInPlan && m.overridingInterest &&
    m.noBetterOption && m.otherBodiesNotCompromised

/-- Art. 4(7), second indent: a new sustainable human development activity never excuses a
    deterioration other than from high to good, whatever the other conditions. -/
theorem sustainableDevelopment_only_highToGood (m : NewModificationCase)
    (ha : m.activity = .sustainableHumanDevelopment)
    (hf : m.failure ≠ .surfaceDeterioration .high .good) : m.excused = false := by
  unfold NewModificationCase.excused NewModificationCase.coveredFailure
  rw [ha]
  cases hm : m.failure with
  | surfaceDeterioration a b =>
    cases a <;> cases b <;> simp_all
  | _ => simp

/-! ## Short-term impacts and relocation (Art. 4(7a) and (7b), inserted by Directive 2026/805) -/

/-- Art. 4(7a): the impact must cease to be detectable after one year, or after at most three
    years for biological quality elements; in months from the initiation of execution. -/
def shortTermLimitMonths (biological : Bool) : Nat := if biological then 36 else 12

/-- Art. 4(7a): facts of a negative short-term impact of a new or modified project. -/
structure ShortTermImpactCase where
  /-- The impact concerns a biological quality element. -/
  biological : Bool
  /-- Months after initiation of execution until the impact is no longer detectable. -/
  monthsDetectable : Nat
  /-- (a): not the result of direct discharges, emissions or losses of a pollutant. -/
  notFromDischarges : Bool
  /-- (b): reliable ex ante assessment by a competent authority concluding no impact after the
      limit. -/
  exAnteAssessed : Bool
  /-- (c): ex post verification carried out. -/
  exPostVerified : Bool
  /-- (d): all practicable mitigation measures taken. -/
  mitigation : Bool
  /-- (e): summary in the plan. -/
  summaryInPlan : Bool
  /-- Art. 4(8): other bodies not permanently excluded or compromised. -/
  otherBodiesNotCompromised : Bool
  deriving DecidableEq, Repr

/-- Art. 4(7a)(a) to (e) and Art. 4(8): the short-term impact is not a breach. -/
def ShortTermImpactCase.excused (s : ShortTermImpactCase) : Bool :=
  decide (s.monthsDetectable ≤ shortTermLimitMonths s.biological) && s.notFromDischarges &&
    s.exAnteAssessed && s.exPostVerified && s.mitigation && s.summaryInPlan &&
    s.otherBodiesNotCompromised

/-- Art. 4(7a): an impact still detectable after three years is never excused. -/
theorem shortTerm_beyond_three_years (s : ShortTermImpactCase) (h : 36 < s.monthsDetectable) :
    s.excused = false := by
  unfold ShortTermImpactCase.excused shortTermLimitMonths
  have h1 : ¬ s.monthsDetectable ≤ 36 := by omega
  have h2 : ¬ s.monthsDetectable ≤ 12 := by omega
  cases s.biological <;> simp [h1, h2]

/-- Art. 4(7b): facts of a relocation of water or sediment to a receiving body of surface
    water. -/
structure RelocationCase where
  /-- Chapeau: no net increase in pollutant load. -/
  noNetIncreaseInLoad : Bool
  /-- (a): practicable steps, in particular treatment, to minimise pollutant transfer. -/
  practicableSteps : Bool
  /-- (b): composition established; overall risk not increased. -/
  compositionEstablishedNoRiskIncrease : Bool
  /-- (c): receiving body already not in good chemical status for most pollutants relocated, and
      its ecological status or potential not expected to fall a class. -/
  receivingBodyAlreadyFailing : Bool
  /-- (d): no increase in purification treatment for drinking water. -/
  noExtraDrinkingWaterTreatment : Bool
  /-- (e): prohibition zone around drinking water abstraction points. -/
  abstractionZoneProhibited : Bool
  /-- (f): no significantly better environmental option. -/
  noBetterOption : Bool
  /-- (g): prior regulation or authorisation. -/
  priorAuthorisation : Bool
  /-- (h): summary in the plan. -/
  summaryInPlan : Bool
  /-- Art. 4(8): other bodies not permanently excluded or compromised. -/
  otherBodiesNotCompromised : Bool
  deriving DecidableEq, Repr

/-- Art. 4(7b)(a) to (h) and Art. 4(8): deterioration of the receiving body by relocation is not
    a breach. -/
def RelocationCase.excused (r : RelocationCase) : Bool :=
  r.noNetIncreaseInLoad && r.practicableSteps && r.compositionEstablishedNoRiskIncrease &&
    r.receivingBodyAlreadyFailing && r.noExtraDrinkingWaterTreatment &&
    r.abstractionZoneProhibited && r.noBetterOption && r.priorAuthorisation && r.summaryInPlan &&
    r.otherBodiesNotCompromised

/-! ## River basin districts and plans (Arts. 3 and 13) -/

/-- Art. 3(1), (3) and (5): where the river basin lies. -/
inductive BasinExtent where
  /-- Within the territory of one Member State. -/
  | oneMemberState
  /-- Covering the territory of more than one Member State, within the Union. -/
  | severalMemberStates
  /-- Extending beyond the territory of the Union. -/
  | beyondUnion
  deriving DecidableEq, Repr

/-- Art. 3(1), (3) and (5): the kind of river basin district. -/
inductive DistrictKind where
  | national | international | internationalBeyondUnion
  deriving DecidableEq, Repr

/-- Art. 3(1), (3) and (5): a basin covering more than one Member State is assigned to an
    international river basin district; one extending beyond the Union calls for coordination
    with non-member States. -/
def districtKind : BasinExtent → DistrictKind
  | .oneMemberState => .national
  | .severalMemberStates => .international
  | .beyondUnion => .internationalBeyondUnion

/-- Art. 13(1) to (3): the plans produced for a district. -/
inductive PlanArrangement where
  /-- Art. 13(1): one plan for the district. -/
  | nationalPlan
  /-- Art. 13(2) and (3): a single international plan. -/
  | singleInternationalPlan
  /-- Art. 13(2) and (3): plans covering at least each Member State's part. -/
  | nationalPartsOnly
  deriving DecidableEq, Repr

/-- Art. 13(1) to (3): the arrangement meets the Directive. For an international district
    within the Union a single plan is the aim, and national plans covering at least each part are
    the fallback; for one beyond the Union the plan covers at least the national portion. -/
def planArrangementOk (k : DistrictKind) (p : PlanArrangement) : Bool :=
  match k, p with
  | .national, .nationalPlan => true
  | .national, _ => false
  | _, .nationalPlan => false
  | _, _ => true

/-! ## Drinking water (Art. 7) -/

/-- Art. 7(1), first subparagraph: bodies used for drinking water abstraction providing more than
    10 m3 a day on average or serving more than 50 persons, or intended for such future use, are
    identified. -/
def identifiedForDrinkingWater (m3PerDay persons : Nat) (intendedFutureUse : Bool) : Bool :=
  decide (10 < m3PerDay) || decide (50 < persons) || intendedFutureUse

/-- Art. 7(1), second subparagraph: bodies providing more than 100 m3 a day on average are
    monitored under Annex V. -/
def monitoredForDrinkingWater (m3PerDay : Nat) : Bool := decide (100 < m3PerDay)

/-- Art. 7(1): every monitored body is also an identified body. -/
theorem monitored_implies_identified (m3PerDay persons : Nat) (f : Bool)
    (h : monitoredForDrinkingWater m3PerDay = true) :
    identifiedForDrinkingWater m3PerDay persons f = true := by
  simp only [monitoredForDrinkingWater, decide_eq_true_eq] at h
  simp only [identifiedForDrinkingWater, Bool.or_eq_true, decide_eq_true_eq]
  exact Or.inl (Or.inl (by omega))

/-! ## Cost recovery (Art. 9) -/

/-- Art. 9(1), second subparagraph: the year by which water pricing and cost contributions must
    be in place ("by 2010", no day given). -/
def costRecoveryYear : Nat := 2010

/-- Art. 9(1): the water uses whose contribution is shown at least separately. -/
inductive WaterUseSector where
  | industry | households | agriculture
  deriving DecidableEq, Repr

/-- Art. 9(1): every sector, in the order of the text. -/
def WaterUseSector.all : List WaterUseSector := [.industry, .households, .agriculture]

/-- Art. 9(1) and (4): the cost-recovery position of a Member State. -/
structure CostRecoveryPolicy where
  /-- Art. 9(1), first indent: pricing gives adequate incentives for efficient use. -/
  incentivePricing : Bool
  /-- Art. 9(1), second indent: adequate contribution of the sector to cost recovery. -/
  adequateContribution : WaterUseSector → Bool
  /-- Art. 9(4): established practice not to apply Art. 9(1), second sentence, to the sector's
      water-use activity, without compromising the objectives, reasons reported in the plan. -/
  art9_4Exemption : WaterUseSector → Bool

/-- Art. 9(1) and (4): the policy complies. An Art. 9(4) exemption covers both indents of the
    second subparagraph of Art. 9(1). -/
def CostRecoveryPolicy.compliant (p : CostRecoveryPolicy) : Bool :=
  WaterUseSector.all.all fun s =>
    p.art9_4Exemption s || (p.incentivePricing && p.adequateContribution s)

/-! ## Combined approach (Art. 10) -/

/-- Art. 10(2) and (3): the emission limit applied to a discharge, in a common unit: the limit
    based on best available techniques, made more stringent where a quality objective or standard
    requires stricter conditions. -/
def appliedEmissionLimit (batLimit : Nat) (qualityDerivedLimit : Option Nat) : Nat :=
  match qualityDerivedLimit with
  | none => batLimit
  | some q => min batLimit q

/-- Art. 10(3): the applied limit is never laxer than the BAT-based limit nor than what the
    quality standard requires. -/
theorem appliedEmissionLimit_le (bat q : Nat) :
    appliedEmissionLimit bat (some q) ≤ bat ∧ appliedEmissionLimit bat (some q) ≤ q := by
  simp only [appliedEmissionLimit]
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-! ## Programmes of measures (Art. 11) -/

/-- Art. 11(3)(a) to (l): the basic measures. -/
inductive BasicMeasure where
  /-- (a) Union water legislation, Art. 10 and Annex VI part A. -/
  | unionLegislation
  /-- (b) measures for Art. 9. -/
  | costRecovery
  /-- (c) efficient and sustainable water use. -/
  | efficientUse
  /-- (d) Art. 7 drinking water protection. -/
  | drinkingWater
  /-- (e) abstraction and impoundment controls with a register and prior authorisation. -/
  | abstractionControls
  /-- (f) controls on artificial recharge of groundwater. -/
  | artificialRecharge
  /-- (g) prior regulation of point source discharges. -/
  | pointSources
  /-- (h) measures on diffuse sources. -/
  | diffuseSources
  /-- (i) hydromorphological and other significant impacts. -/
  | otherImpacts
  /-- (j) prohibition of direct discharges into groundwater. -/
  | groundwaterDischargeBan
  /-- (k) priority substances (Art. 16). -/
  | prioritySubstances
  /-- (l) accidental pollution. -/
  | accidentalPollution
  deriving DecidableEq, Repr

/-- Art. 11(3): every basic measure, in the order of the text. -/
def BasicMeasure.all : List BasicMeasure :=
  [.unionLegislation, .costRecovery, .efficientUse, .drinkingWater, .abstractionControls,
   .artificialRecharge, .pointSources, .diffuseSources, .otherImpacts, .groundwaterDischargeBan,
   .prioritySubstances, .accidentalPollution]

/-- Art. 11(2) and (3): a programme includes every basic measure ("minimum requirements");
    supplementary measures (Art. 11(4)) are added where necessary. -/
def programmeHasBasicMeasures (ms : List BasicMeasure) : Bool :=
  BasicMeasure.all.all fun b => ms.contains b

/-- Art. 11(3)(j): direct discharges into groundwater that may be authorised. -/
inductive GroundwaterInjection where
  /-- Reinjection of water used for geothermal purposes into the same aquifer. -/
  | geothermalReinjection
  /-- Water from hydrocarbon or mining operations, or for technical reasons, into suitable
      formations. -/
  | hydrocarbonOrMiningWater
  /-- Reinjection of pumped groundwater from mines, quarries or civil engineering works. -/
  | pumpedGroundwater
  /-- Natural gas or LPG storage in permanently unsuitable formations. -/
  | gasStorageUnsuitableFormation
  /-- Carbon dioxide storage under Directive 2009/31/EC. -/
  | carbonDioxideStorage
  /-- Natural gas or LPG storage elsewhere for security of supply, without danger to quality. -/
  | gasStorageSecurityOfSupply
  /-- Construction and civil engineering works in contact with groundwater. -/
  | constructionWorks
  /-- Small quantities for scientific purposes. -/
  | scientificSmallQuantities
  /-- Any other direct discharge of pollutants. -/
  | otherDischarge
  deriving DecidableEq, Repr

/-- Art. 11(3)(j): a direct discharge may be authorised only for a listed case, and only if it
    does not compromise the objectives for the groundwater body. -/
def directDischargeAuthorisable (i : GroundwaterInjection) (objectivesNotCompromised : Bool) :
    Bool :=
  i != .otherDischarge && objectivesNotCompromised

/-- Art. 11(5): the steps taken when objectives are unlikely to be achieved. -/
structure UnlikelyToAchieveResponse where
  /-- First indent: causes investigated. -/
  causesInvestigated : Bool
  /-- Second indent (inserted by Directive 2026/805): permits reviewed and revised. -/
  permitsReviewed : Bool
  /-- Third indent: monitoring programmes reviewed and adjusted. -/
  monitoringAdjusted : Bool
  /-- Fourth indent: additional measures established. -/
  additionalMeasures : Bool
  /-- Second subparagraph: natural cause or force majeure that is exceptional or unforeseeable. -/
  exceptionalNaturalCause : Bool
  deriving DecidableEq, Repr

/-- Art. 11(5): the response complies; for exceptional natural causes the Member State may
    determine that additional measures are not practicable (subject to Art. 4(6)). -/
def UnlikelyToAchieveResponse.compliant (r : UnlikelyToAchieveResponse) : Bool :=
  r.causesInvestigated && r.permitsReviewed && r.monitoringAdjusted &&
    (r.additionalMeasures || r.exceptionalNaturalCause)

/-! ## Public information and consultation (Art. 14) -/

/-- Art. 14(1)(a) to (c): the documents published for comments. -/
inductive ConsultationDocument where
  /-- (a) timetable and work programme, with consultation measures. -/
  | timetable
  /-- (b) interim overview of significant water management issues. -/
  | interimOverview
  /-- (c) draft river basin management plan. -/
  | draftPlan
  deriving DecidableEq, Repr

/-- Art. 14(1)(a) to (c): years before the beginning of the plan period. -/
def ConsultationDocument.yearsBefore : ConsultationDocument → Nat
  | .timetable => 3
  | .interimOverview => 2
  | .draftPlan => 1

/-- Art. 14(1) and (3): latest publication date of a document, for an initial or updated plan
    whose period begins on `periodStart` (an input). -/
def consultationDeadline (d : ConsultationDocument) (periodStart : Date) : Date :=
  ⟨periodStart.year - d.yearsBefore, periodStart.month, periodStart.day⟩

/-- Art. 14(1)(a) to (c): the document is published in time. -/
def publishedInTime (d : ConsultationDocument) (periodStart published : Date) : Bool :=
  decide (published ≤ consultationDeadline d periodStart)

/-- Art. 14(2): at least six months to comment in writing; the comment period may not close
    before the end of the six-month period counted under Regulation 1182/71, Art. 3. -/
def commentPeriodOk (hol : List Date) (opened closes : Date) : Bool :=
  decide (periodEnd hol opened (.months 6) ≤ closes.toDays)

/-- Art. 14(1): the three documents come in the order timetable, overview, draft. -/
theorem consultation_order :
    ConsultationDocument.draftPlan.yearsBefore < ConsultationDocument.interimOverview.yearsBefore ∧
      ConsultationDocument.interimOverview.yearsBefore <
        ConsultationDocument.timetable.yearsBefore := by decide

/-- Art. 26 of 32000L0060: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art26Addressees : List String := ["Member States"]

end EuLaw.Environment.WaterFramework

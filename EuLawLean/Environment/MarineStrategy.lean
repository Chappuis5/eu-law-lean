import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Environment.Natura2000

/-!
# Directive 2008/56/EC (Marine Strategy Framework Directive): marine regions, the marine
  strategy timetable, the six-year review cycle, good environmental status and exceptions

Source: consolidated version 02008L0056-20170607 (CELLAR,
<http://publications.europa.eu/resource/celex/02008L0056-20170607>), ELI
<http://data.europa.eu/eli/dir/2008/56/oj>, OJ L 164, 25.6.2008, p. 19. The only amending act
recorded by CELLAR is Commission Directive (EU) 2017/845 of 17 May 2017 (marker M1), which replaced
Annex III (indicative lists of ecosystem elements, pressures and human activities); it is included
in this consolidation. No later amending act is recorded. Annex III is not modelled beyond its
mention in Arts. 8 to 11.

Checked figures and rules:
* Art. 1(1): good environmental status to be achieved or maintained by the year 2020 at the
  latest (a year, no day).
* Art. 2: scope over marine waters (Art. 2(1)); activities whose sole purpose is defence or
  national security are excluded (Art. 2(2)).
* Art. 3(1): marine waters seaward of the baseline within jurisdiction, except waters adjacent to
  the Annex II TFEU countries and territories and the French overseas departments and
  collectivities, plus coastal waters of Directive 2000/60/EC in so far as the aspect is not
  already addressed there. Art. 3(5): good environmental status is determined at the level of the
  region or subregion on the basis of the Annex I descriptors.
* Art. 4(1): four marine regions (Baltic Sea, North-east Atlantic Ocean, Mediterranean Sea, Black
  Sea). Art. 4(2): eight subregions, four in the North-east Atlantic (Greater North Sea with
  Kattegat and English Channel, Celtic Seas, Bay of Biscay and Iberian Coast, Macaronesia) and four
  in the Mediterranean (Western, Adriatic, Ionian and Central, Aegean-Levantine); none in the
  Baltic or the Black Sea. Subdivisions notified by the Art. 26(1) date (15 July 2010).
* Art. 5(2): initial assessment, determination of good environmental status and targets by
  15 July 2012; monitoring programme by 15 July 2014 unless other Union law provides otherwise;
  programme of measures by 2015 and in operation by 2016 (years only). Art. 5(3): plan of action
  for critical seas, subject to not preventing good status in another region or subregion.
* Art. 7: competent authorities designated by 15 July 2010, list with the Annex II information by
  15 January 2011 (Art. 7(1)); changes notified within six months (Art. 7(2)).
* Art. 8: content of the initial assessment (Art. 8(1)(a) to (c)), use of other assessments
  (Art. 8(2)), consistency and transboundary impacts (Art. 8(3)).
* Art. 9: determination on the basis of Annex I and Annex III (Art. 9(1)); notification of the
  assessment and determination within three months of completion of the determination
  (Art. 9(2)); Commission criteria by 15 July 2010 (Art. 9(3)).
* Art. 10: targets and indicators (Art. 10(1)); notification within three months of establishment
  (Art. 10(2)).
* Art. 11: monitoring programmes, compatible within the region and with the Habitats and Birds
  Directives (Art. 11(1), (2)); notification within three months (Art. 11(3)).
* Arts. 12 and 16: the Commission informs the Member States within six months of receiving all
  notifications.
* Art. 13: programme of measures (Art. 13(1) to (3)), spatial protection measures naming special
  areas of conservation and special protection areas (Art. 13(4)), information on protected areas
  by 2013 (Art. 13(6)), waters beyond (Art. 13(8)), notification to the Commission and other
  Member States concerned within three months (Art. 13(9)), operational within one year of
  establishment, subject to Art. 16 (Art. 13(10)). Annex VI: the eight types of measures.
* Art. 14: grounds (a) to (d) excuse not achieving targets or good status in every aspect, ground
  (e) only the time schedule (Art. 14(1)); ad hoc measures, with prevention of further
  deterioration for grounds (b) to (d); for ground (d) no permanent compromise of good status at
  regional level or in other Member States' waters (Art. 14(2)); dispensation from specific steps
  except for the initial assessment (Art. 14(4)).
* Art. 15: the Commission responds within six months.
* Art. 17(2): review of every element every six years after initial establishment; Art. 17(3):
  updates sent to the Commission, the Regional Sea Conventions and other Member States concerned
  within three months of publication under Art. 19(2).
* Art. 18: interim report within three years of the publication of each programme or update.
* Art. 19(2): publication of summaries of the elements, the event from which Arts. 17(3) and 18
  run; Art. 19(3): data to the EEA within six months.
* Art. 20(1): first Commission evaluation report within two years of receiving all programmes and
  by 2019 at the latest; Art. 20(2): report by 15 July 2012.
* Art. 21: Member State information by 2013, Commission report by 2014.
* Art. 23: Commission review by 15 July 2023.
* Art. 26: transposition by 15 July 2010; land-locked Member States transpose only what Arts. 6
  and 7 require (Art. 26(3)).
* Art. 27: entry into force on the 20th day following publication on 25 June 2008, i.e.
  15 July 2008.
* Annex I: the eleven qualitative descriptors; a Member State may leave a descriptor out only with
  a justification in the Art. 9(2) notification.

Case law read on CELLAR in this run: C-510/20 Commission v Bulgaria (28 April 2022), operative
point 1 (breach of Art. 17(2)(a), (b) and Art. 17(3)); in its grounds (para. 146) the Court counts
the first review from the Art. 5(2) date of 15 July 2012 to 15 July 2018, and the sending of the
updates to 15 October 2018. 15 July 2018 is a Sunday; the Court still treats it as the end of the
time limit (para. 162: a first step on 16 July 2018 was late). C-683/16 (Deutscher Naturschutzring)
interprets Regulation 1380/2013, not this Directive, and is not relied on.

Differences from the figures given with the task: the 2015, 2016 and 2020 limits are years, not
dates; the Art. 9(2) period runs from completion of the determination of good environmental status
and also covers the Art. 8 assessment; Art. 13(9) notification also goes to the other Member States
concerned; Art. 17(3) runs from publication under Art. 19(2), not from establishment; there is no
single transboundary article (Arts. 2(1), 5(3), 8(3)(b), 10(1), 11(2)(b), 13(8), 14(1) and 14(2)).

Pending proposals were not checked against their text; none is modelled.

Not modelled: Art. 6 (regional cooperation), Art. 22 (financing), Arts. 24 and 25 (comitology),
Art. 28, Annexes II to V beyond their mention, the content of the Commission's criteria (Decision
2017/848).

Assumptions:
* Dates fixed in the text (Art. 5(2)(a) and the six-year reviews counted from them) are not
  extended under Regulation 1182/71, following C-510/20 (15 July 2018, a Sunday). Periods running
  from an event (Arts. 7(2), 9(2), 10(2), 11(3), 12, 13(9), 13(10), 15, 16, 17(3), 18, 19(3) and
  20(1)) are counted under Regulation 1182/71.
* "By 2015", "by 2016", "by 2013", "by 2014" and "by 2019 at the latest" are read as 31 December
  of that year.
* The six-year reviews of Art. 17(2) are counted from the Art. 5(2) date of each element, not from
  the date on which the Member State actually established it (C-510/20, para. 146).
* Art. 17(3) runs from publication; where the update is published on the review deadline the
  sending deadline is three months later (C-510/20, para. 146).
* Good environmental status is taken as attained when every descriptor used for the region is
  met; the integration rules of Decision 2017/848 are not modelled.
* In Art. 14(1), third subparagraph, the ad hoc measures are required for every ground; the aim of
  preventing further deterioration attaches to grounds (b), (c) and (d) only.
* Art. 3(1): the exclusion of waters adjacent to overseas countries and territories is read in
  point (a) only; such waters may still be coastal waters under point (b).
* Arts. 5(2)(b)(ii) and 13(10), and Art. 20(1): where two limits apply, the earlier binds.
* Art. 8(2) is a condition of a complete assessment; Art. 8(3) ("every effort") and the
  transboundary clause of Art. 10(1) ("to the extent possible") are not conditions.
* Art. 13(4): any non-empty list of protected areas satisfies the duty; the named examples
  (special areas of conservation, special protection areas, agreed areas) are illustrative.
* Art. 26(3) is modelled as a test on the article number (6 or 7).
* Arts. 5(2) and 17(2): the coordination of the reviews across the region is not modelled; only
  the dates are.
* Qualitative duties (coordination, consideration, cost-effectiveness) are Boolean inputs.
-/

namespace EuLaw.Environment.MarineStrategy

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Dates -/

/-- Art. 27: publication in OJ L 164 of 25 June 2008. -/
def published : Date := ⟨2008, 6, 25⟩

/-- Art. 27: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 27: the Directive entered into force on 15 July 2008. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2008, 7, 15⟩ := by decide

/-- Art. 26(1): transposition by 15 July 2010. -/
def transpositionDeadline : Date := ⟨2010, 7, 15⟩

/-- Art. 7(1), first subparagraph: designation of the competent authorities by 15 July 2010. -/
def competentAuthorityDesignation : Date := ⟨2010, 7, 15⟩

/-- Art. 7(1), second subparagraph: list of competent authorities with the Annex II items by
    15 January 2011. -/
def competentAuthorityList : Date := ⟨2011, 1, 15⟩

/-- Art. 7(2): changes notified within six months of their coming into effect. -/
def competentAuthorityChange (hol : List Date) (effective : Date) : Date :=
  periodEndDate hol effective (.months 6)

/-- Art. 4(2), second subparagraph: subdivisions notified by the Art. 26(1) date. -/
def subdivisionNotification : Date := transpositionDeadline

/-- Art. 9(3): Commission criteria and methodological standards by 15 July 2010. -/
def criteriaDeadline : Date := ⟨2010, 7, 15⟩

/-- Art. 20(2): Commission report on the contribution of the Directive by 15 July 2012. -/
def contributionReport : Date := ⟨2012, 7, 15⟩

/-- Art. 23: Commission review of the Directive by 15 July 2023. -/
def reviewOfDirective : Date := ⟨2023, 7, 15⟩

/-- Art. 13(6) and Art. 21: Member States make information on protected areas available by 2013
    (31 December, see Assumptions). -/
def protectedAreaInformation : Date := ⟨2013, 12, 31⟩

/-- Art. 21: Commission progress report on marine protected areas by 2014 (31 December). -/
def protectedAreaReport : Date := ⟨2014, 12, 31⟩

/-- Art. 1(1): good environmental status by the year 2020 at the latest. -/
def gesTargetYear : Nat := 2020

/-- Art. 26(1): the fixed dates of the Directive fall on 15 July, the anniversary of entry into
    force, two, four and fifteen years later (Arts. 7(1), 9(3), 20(2), 23 and 26(1)). -/
theorem anniversaries :
    transpositionDeadline = ⟨entryIntoForce.year + 2, 7, 15⟩ ∧
      reviewOfDirective = ⟨entryIntoForce.year + 15, 7, 15⟩ ∧
      contributionReport = ⟨entryIntoForce.year + 4, 7, 15⟩ := by
  decide

/-! ## Scope (Arts. 2, 3(1) and 26(3)) -/

/-- Art. 3(1): the facts about a body of water that decide whether it is marine water. -/
structure Waters where
  /-- Art. 3(1)(a): on the seaward side of the baseline. -/
  seawardOfBaseline : Bool
  /-- Art. 3(1)(a): within the area where the Member State has or exercises jurisdictional
      rights under Unclos. -/
  withinJurisdiction : Bool
  /-- Art. 3(1)(a): adjacent to an Annex II TFEU country or territory or a French overseas
      department or collectivity. -/
  adjacentToOverseas : Bool
  /-- Art. 3(1)(b): coastal waters within the meaning of Directive 2000/60/EC. -/
  coastalWFD : Bool
  /-- Art. 3(1)(b): the aspect of environmental status at issue is already addressed by that
      Directive or other Union legislation. -/
  aspectAddressedElsewhere : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): marine waters. -/
def Waters.marine (w : Waters) : Bool :=
  (w.seawardOfBaseline && w.withinJurisdiction && !w.adjacentToOverseas) ||
    (w.coastalWFD && !w.aspectAddressedElsewhere)

/-- Art. 2(1) and (2): the Directive applies to marine waters, except to activities whose sole
    purpose is defence or national security. -/
def applies (w : Waters) (soleDefencePurpose : Bool) : Bool :=
  w.marine && !soleDefencePurpose

/-- Art. 26(3): a Member State without marine waters transposes only the measures needed for
    Arts. 6 and 7. -/
def mustTranspose (hasMarineWaters : Bool) (article : Nat) : Bool :=
  hasMarineWaters || article == 6 || article == 7

/-- Art. 2(2): a defence activity is outside the Directive even in marine waters. -/
theorem defence_excluded (w : Waters) : applies w true = false := by
  simp [applies]

/-- Art. 3(1)(a): waters adjacent to overseas countries and territories are not marine waters
    unless they are coastal waters under Art. 3(1)(b). -/
theorem overseas_excluded (w : Waters) (h : w.adjacentToOverseas = true)
    (hc : w.coastalWFD = false) : w.marine = false := by
  simp [Waters.marine, h, hc]

/-- Art. 26(3): a land-locked Member State need not transpose Art. 13. -/
theorem landlocked_art13 : mustTranspose false 13 = false := by decide

/-! ## Marine regions and subregions (Art. 4) -/

/-- Art. 4(1): the four marine regions. -/
inductive Region where
  | baltic
  | northEastAtlantic
  | mediterranean
  | blackSea
  deriving DecidableEq, Repr

/-- Art. 4(2): the eight marine subregions. -/
inductive Subregion where
  /-- Art. 4(2)(a)(i): the Greater North Sea, including the Kattegat, and the English Channel. -/
  | greaterNorthSea
  /-- Art. 4(2)(a)(ii): the Celtic Seas. -/
  | celticSeas
  /-- Art. 4(2)(a)(iii): the Bay of Biscay and the Iberian Coast. -/
  | biscayIberian
  /-- Art. 4(2)(a)(iv): the Macaronesian biogeographic region (Azores, Madeira, Canaries). -/
  | macaronesia
  /-- Art. 4(2)(b)(i): the Western Mediterranean Sea. -/
  | westernMediterranean
  /-- Art. 4(2)(b)(ii): the Adriatic Sea. -/
  | adriatic
  /-- Art. 4(2)(b)(iii): the Ionian Sea and the Central Mediterranean Sea. -/
  | ionianCentral
  /-- Art. 4(2)(b)(iv): the Aegean-Levantine Sea. -/
  | aegeanLevantine
  deriving DecidableEq, Repr

/-- Art. 4(2): the region each subregion belongs to. -/
def Subregion.region : Subregion → Region
  | .greaterNorthSea | .celticSeas | .biscayIberian | .macaronesia => .northEastAtlantic
  | .westernMediterranean | .adriatic | .ionianCentral | .aegeanLevantine => .mediterranean

/-- Art. 4(1): all regions. -/
def allRegions : List Region := [.baltic, .northEastAtlantic, .mediterranean, .blackSea]

/-- Art. 4(2): all subregions. -/
def allSubregions : List Subregion :=
  [.greaterNorthSea, .celticSeas, .biscayIberian, .macaronesia,
   .westernMediterranean, .adriatic, .ionianCentral, .aegeanLevantine]

/-- Art. 4(2): the subregions of a region. -/
def Region.subregions (r : Region) : List Subregion :=
  allSubregions.filter (fun s => s.region == r)

/-- Art. 4(1) and (2): four regions and eight subregions. -/
theorem counts : allRegions.length = 4 ∧ allSubregions.length = 8 := by decide

/-- Art. 4(1): the list of regions is complete. -/
theorem mem_allRegions (r : Region) : r ∈ allRegions := by cases r <;> decide

/-- Art. 4(2): the list of subregions is complete. -/
theorem mem_allSubregions (s : Subregion) : s ∈ allSubregions := by cases s <;> decide

/-- Art. 4(2): every subregion lies in the North-east Atlantic or the Mediterranean. -/
theorem subregion_region (s : Subregion) :
    s.region = .northEastAtlantic ∨ s.region = .mediterranean := by
  cases s <;> simp [Subregion.region]

/-- Art. 4(2): the Baltic Sea and the Black Sea have no subregion; the other two regions have
    four each. -/
theorem subregion_counts :
    Region.baltic.subregions = [] ∧ Region.blackSea.subregions = [] ∧
      Region.northEastAtlantic.subregions.length = 4 ∧
      Region.mediterranean.subregions.length = 4 := by
  decide

/-- Art. 4(2): a subdivision used by a Member State, delimited within a region and, where it
    lies in a subregion, within that subregion. -/
structure Subdivision where
  /-- Art. 4(1): the region. -/
  region : Region
  /-- Art. 4(2): the subregion it lies in, if any. -/
  subregion : Option Subregion
  /-- Art. 4(2): delimited compatibly with the subregions. -/
  delimitedCompatibly : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): a subdivision is allowed if delimited compatibly and its subregion, if any, is in
    its region. -/
def Subdivision.allowed (d : Subdivision) : Bool :=
  d.delimitedCompatibly &&
    match d.subregion with
    | some s => s.region == d.region
    | none => true

/-! ## The elements of a marine strategy and their first deadlines (Art. 5(2)) -/

/-- Art. 5(2) and Art. 17(2): the elements of a marine strategy. -/
inductive Element where
  /-- Art. 5(2)(a)(i) and Art. 8: initial assessment. -/
  | initialAssessment
  /-- Art. 5(2)(a)(ii) and Art. 9(1): determination of good environmental status. -/
  | gesDetermination
  /-- Art. 5(2)(a)(iii) and Art. 10(1): environmental targets and indicators. -/
  | targets
  /-- Art. 5(2)(a)(iv) and Art. 11(1): monitoring programme. -/
  | monitoring
  /-- Art. 5(2)(b)(i) and Art. 13: programme of measures. -/
  | programme
  deriving DecidableEq, Repr

/-- Art. 5(2) and Art. 17(2): all elements, in the order of the plan of action. -/
def allElements : List Element :=
  [.initialAssessment, .gesDetermination, .targets, .monitoring, .programme]

/-- Art. 5(2): the first deadline of each element. 15 July 2012 for (a)(i) to (iii), 15 July 2014
    for the monitoring programme (a)(iv), and "by 2015 at the latest" for the programme of
    measures (b)(i), read as 31 December 2015. -/
def initialDeadline : Element → Date
  | .initialAssessment | .gesDetermination | .targets => ⟨2012, 7, 15⟩
  | .monitoring => ⟨2014, 7, 15⟩
  | .programme => ⟨2015, 12, 31⟩

/-- Art. 5(2)(a)(iv): the monitoring deadline is 15 July 2014 "except where otherwise specified
    in the relevant Community legislation". -/
def monitoringDeadline (otherUnionRule : Option Date) : Date :=
  otherUnionRule.getD (initialDeadline .monitoring)

/-- Art. 5(2)(b)(ii): the first programme of measures in operation by 2016 (31 December). -/
def programmeOperationalBy : Date := ⟨2016, 12, 31⟩

/-- Art. 13(10): a programme is made operational within one year of its establishment (subject
    to Art. 16). -/
def operationalWithinYear (hol : List Date) (established : Date) : Date :=
  periodEndDate hol established (.years 1)

/-- Arts. 5(2)(b)(ii) and 13(10): the first programme must be operational by the earlier of one
    year after its establishment and the end of 2016. -/
def firstProgrammeOperational (hol : List Date) (established : Date) : Date :=
  if operationalWithinYear hol established ≤ programmeOperationalBy then
    operationalWithinYear hol established
  else programmeOperationalBy

/-- Arts. 5(2)(b)(ii) and 13(10): both limits bind the first programme. -/
theorem firstProgrammeOperational_le (hol : List Date) (est : Date) :
    firstProgrammeOperational hol est ≤ programmeOperationalBy ∧
      firstProgrammeOperational hol est ≤ operationalWithinYear hol est := by
  unfold firstProgrammeOperational
  split
  next h => exact ⟨h, Nat.le_refl _⟩
  next h =>
    refine ⟨Nat.le_refl _, ?_⟩
    show programmeOperationalBy.toDays ≤ (operationalWithinYear hol est).toDays
    have : ¬ (operationalWithinYear hol est).toDays ≤ programmeOperationalBy.toDays := h
    omega

/-- Art. 5(2): the preparation steps (a) come before the programme of measures (b), and the
    programme is due before it must operate. -/
theorem plan_of_action_ordered :
    initialDeadline .initialAssessment ≤ initialDeadline .monitoring ∧
      initialDeadline .monitoring < initialDeadline .programme ∧
      initialDeadline .programme < programmeOperationalBy := by
  decide

/-- Art. 5(3): a plan of action for a sea whose status is critical. -/
structure UrgentPlan where
  /-- Art. 5(3): the status of the sea is so critical as to need urgent action. -/
  critical : Bool
  /-- Art. 5(3): earlier entry into operation of the programme of measures. -/
  earlierOperation : Bool
  /-- Art. 5(3): the plan would prevent good status in another region or subregion. -/
  preventsGesElsewhere : Bool
  /-- Art. 5(3)(a): the Commission is informed of the revised timetable. -/
  commissionInformed : Bool
  deriving DecidableEq, Repr

/-- Art. 5(3): the plan conforms when the sea is critical, the plan does not prevent good status
    in another region or subregion (the transboundary proviso) and the Commission is informed. -/
def UrgentPlan.conforms (p : UrgentPlan) : Bool :=
  p.critical && !p.preventsGesElsewhere && p.commissionInformed

/-- Art. 5(3): a plan harming another region never conforms. -/
theorem urgentPlan_transboundary (p : UrgentPlan) (h : p.preventsGesElsewhere = true) :
    p.conforms = false := by
  simp [UrgentPlan.conforms, h]

/-! ## The six-year review cycle (Art. 17(2)) -/

/-- Art. 17(2): the deadline of the `k`-th review of an element (`k = 0` is the initial deadline
    of Art. 5(2)), every six years after the initial establishment, counted from the Art. 5(2)
    date (C-510/20, para. 146) and not extended under Regulation 1182/71. -/
def reviewDeadline (e : Element) (k : Nat) : Date :=
  ⟨(initialDeadline e).year + 6 * k, (initialDeadline e).month, (initialDeadline e).day⟩

/-- Helper for Art. 17(2): adding 72 months keeps the month and adds six years. -/
theorem addMonths_72 (y m d : Nat) (hm1 : 1 ≤ m) (hm : m ≤ 12) :
    (⟨y, m, d⟩ : Date).addMonths 72 = ⟨y + 6, m, min d (daysInMonth (y + 6) m)⟩ := by
  have h1 : (y * 12 + (m - 1) + 72) / 12 = y + 6 := by omega
  have h2 : (y * 12 + (m - 1) + 72) % 12 + 1 = m := by omega
  simp only [Date.addMonths, h1, h2]

/-- Helper for Art. 17(2): July has 31 days. -/
theorem daysInMonth_seven (y : Nat) : daysInMonth y 7 = 31 := by simp [daysInMonth]

/-- Helper for Art. 17(2): December has 31 days. -/
theorem daysInMonth_twelve (y : Nat) : daysInMonth y 12 = 31 := by simp [daysInMonth]

/-- Arts. 5(2) and 17(2): the zeroth step of the cycle is the initial deadline of Art. 5(2). -/
theorem reviewDeadline_zero (e : Element) : reviewDeadline e 0 = initialDeadline e := by
  cases e <;> rfl

/-- Art. 17(2): each review falls exactly six years (72 months) after the previous step. -/
theorem reviewDeadline_succ (e : Element) (k : Nat) :
    reviewDeadline e (k + 1) = (reviewDeadline e k).addMonths 72 := by
  cases e <;>
    simp only [reviewDeadline, initialDeadline] <;>
    rw [addMonths_72 _ _ _ (by decide) (by decide)] <;>
    simp [daysInMonth_seven, daysInMonth_twelve] <;> omega

/-- Art. 17(2): the year of each review is six years after the previous one, on the same day. -/
theorem reviewDeadline_year (e : Element) (k : Nat) :
    (reviewDeadline e (k + 1)).year = (reviewDeadline e k).year + 6 ∧
      (reviewDeadline e (k + 1)).month = (reviewDeadline e k).month ∧
      (reviewDeadline e (k + 1)).day = (reviewDeadline e k).day := by
  refine ⟨?_, rfl, rfl⟩
  show (initialDeadline e).year + 6 * (k + 1) = (initialDeadline e).year + 6 * k + 6
  omega

/-- Helper for Art. 17(2): 15 July of a year from 1 on is an existing date. -/
theorem jul15_valid (y : Nat) (hy : 1 ≤ y) : (⟨y, 7, 15⟩ : Date).Valid := by
  simp [Date.Valid, daysInMonth, hy]

/-- Helper for Art. 17(2): 31 December of a year from 1 on is an existing date. -/
theorem dec31_valid (y : Nat) (hy : 1 ≤ y) : (⟨y, 12, 31⟩ : Date).Valid := by
  simp [Date.Valid, daysInMonth, hy]

/-- Art. 17(2): every review deadline is an existing date. -/
theorem reviewDeadline_valid (e : Element) (k : Nat) : (reviewDeadline e k).Valid := by
  cases e
  all_goals first
    | exact jul15_valid _ (by simp only [initialDeadline]; omega)
    | exact dec31_valid _ (by simp only [initialDeadline]; omega)

/-- Art. 17(2): the review deadlines are strictly increasing. -/
theorem reviewDeadline_lt (e : Element) (k : Nat) :
    reviewDeadline e k < reviewDeadline e (k + 1) :=
  Date.toDays_lt_of_key_lt (reviewDeadline_valid e k) (reviewDeadline_valid e (k + 1))
    (by cases e <;> simp only [reviewDeadline, initialDeadline, Date.key] <;> omega)

/-- Art. 17(2): reviews of the initial assessment, determination and targets fall on 15 July of
    2012 + 6k (2018, 2024, 2030, ...). -/
theorem reviewDeadline_assessment (k : Nat) :
    reviewDeadline .initialAssessment k = ⟨2012 + 6 * k, 7, 15⟩ ∧
      reviewDeadline .gesDetermination k = ⟨2012 + 6 * k, 7, 15⟩ ∧
      reviewDeadline .targets k = ⟨2012 + 6 * k, 7, 15⟩ := by
  simp [reviewDeadline, initialDeadline]

/-- Art. 17(2): the first reviews: 2018 for the preparation elements, 2020 for monitoring and
    2021 for the programme of measures (C-510/20, para. 146 for 15 July 2018). -/
theorem firstReviews :
    reviewDeadline .initialAssessment 1 = ⟨2018, 7, 15⟩ ∧
      reviewDeadline .monitoring 1 = ⟨2020, 7, 15⟩ ∧
      reviewDeadline .programme 1 = ⟨2021, 12, 31⟩ := by
  decide

/-- Art. 17(2): an element is reviewed in time when its review is completed by the deadline. -/
def reviewedInTime (e : Element) (k : Nat) (completed : Option Date) : Bool :=
  match completed with
  | some d => decide (d ≤ reviewDeadline e k)
  | none => false

/-- Art. 17(2): completing earlier never makes a review late. -/
theorem reviewedInTime_mono (e : Element) (k : Nat) {a b : Date} (hab : a ≤ b)
    (h : reviewedInTime e k (some b) = true) : reviewedInTime e k (some a) = true := by
  simp only [reviewedInTime, decide_eq_true_eq] at *
  exact Nat.le_trans hab h

/-- Art. 17(2): a review never completed is not in time. -/
theorem reviewedInTime_none (e : Element) (k : Nat) : reviewedInTime e k none = false := rfl

/-! ## Notifications and reports (Arts. 9(2), 10(2), 11(3), 12, 13(9), 15 to 20) -/

/-- Arts. 9(2), 10(2), 11(3), 13(9) and 17(3): the bodies to which a notification is sent. -/
inductive Recipient where
  | commission
  | otherMemberStates
  | regionalSeaConventions
  deriving DecidableEq, Repr

/-- Arts. 9(2), 10(2), 11(3), 13(9) and 17(3): the notifications of the marine strategy. -/
inductive Notification where
  /-- Art. 9(2): the initial assessment and the determination of good environmental status. -/
  | assessmentAndGes
  /-- Art. 10(2): the environmental targets. -/
  | targets
  /-- Art. 11(3): the monitoring programmes. -/
  | monitoring
  /-- Art. 13(9): the programmes of measures. -/
  | programme
  /-- Art. 17(3): details of updates after a review. -/
  | updates
  deriving DecidableEq, Repr

/-- Arts. 9(2), 10(2), 11(3), 13(9) and 17(3): the recipients. -/
def Notification.recipients : Notification → List Recipient
  | .assessmentAndGes | .targets | .monitoring => [.commission]
  | .programme => [.commission, .otherMemberStates]
  | .updates => [.commission, .regionalSeaConventions, .otherMemberStates]

/-- Arts. 9(2), 10(2), 11(3), 13(9) and 17(3): every notification is due within three months of
    its event: completion of the determination (Art. 9(2)), establishment (Arts. 10(2), 11(3),
    13(9)) or publication under Art. 19(2) (Art. 17(3)). -/
def notificationDeadline (hol : List Date) (event : Date) : Date :=
  periodEndDate hol event (.months 3)

/-- Art. 17(3): where an update is published on the review deadline, the latest date to send
    its details (C-510/20, para. 146: 15 October 2018). -/
def updateSendingDeadline (hol : List Date) (e : Element) (k : Nat) : Date :=
  notificationDeadline hol (reviewDeadline e k)

/-- Arts. 12 and 16 (also through Art. 17(4)): the Commission informs the Member States within
    six months of receiving all notifications. -/
def commissionOpinionDeadline (hol : List Date) (allReceived : Date) : Date :=
  periodEndDate hol allReceived (.months 6)

/-- Art. 15(1) and (2): the Commission responds within six months. -/
def commissionResponseDeadline (hol : List Date) (received : Date) : Date :=
  periodEndDate hol received (.months 6)

/-- Art. 18: interim report within three years of publication of a programme or its update. -/
def interimReportDeadline (hol : List Date) (publication : Date) : Date :=
  periodEndDate hol publication (.years 3)

/-- Art. 19(3), third subparagraph: data to the European Environment Agency no later than six
    months after they become available. -/
def eeaDataDeadline (hol : List Date) (available : Date) : Date :=
  periodEndDate hol available (.months 6)

/-- Art. 20(1): the first evaluation report is due within two years of receiving all programmes
    of measures and in any case by 2019 (31 December). -/
def firstEvaluationReport (hol : List Date) (allProgrammesReceived : Date) : Date :=
  if periodEndDate hol allProgrammesReceived (.years 2) ≤ (⟨2019, 12, 31⟩ : Date) then
    periodEndDate hol allProgrammesReceived (.years 2)
  else ⟨2019, 12, 31⟩

/-- Art. 20(1): the first evaluation report is never due after 2019. -/
theorem firstEvaluationReport_le (hol : List Date) (d : Date) :
    firstEvaluationReport hol d ≤ (⟨2019, 12, 31⟩ : Date) := by
  unfold firstEvaluationReport
  split
  next h => exact h
  next => exact Nat.le_refl _

/-- Arts. 9(2), 10(2), 11(3), 13(9), 17(3): a notification is never due before its event. -/
theorem event_le_notificationDeadline (hol : List Date) {event : Date} (hd : event.Valid) :
    event ≤ notificationDeadline hol event := by
  show event.toDays ≤ (Date.ofDays (periodEnd hol event (.months 3))).toDays
  rw [(Date.ofDays_spec _).2]
  have h1 := lastDay_le_periodEnd hol event (.months 3)
  have h2 := Date.toDays_le_addMonths hd 3
  simp only [Period.lastDay] at h1
  omega

/-- Arts. 9(2), 10(2), 11(3), 13(9), 17(3): a later event never gives an earlier deadline. -/
theorem notificationDeadline_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : notificationDeadline hol a ≤ notificationDeadline hol b := by
  show (Date.ofDays (periodEnd hol a (.months 3))).toDays ≤
    (Date.ofDays (periodEnd hol b (.months 3))).toDays
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  exact periodEnd_mono ha hb h hol (.months 3)

/-- Art. 13(9) and Art. 17(3): programmes go to other Member States as well; Art. 9(2) goes to the
    Commission alone. -/
theorem programme_to_other_states :
    Recipient.otherMemberStates ∈ Notification.programme.recipients ∧
      Recipient.otherMemberStates ∉ Notification.assessmentAndGes.recipients := by
  decide

/-! ## Good environmental status (Art. 3(5), Art. 9 and Annex I) -/

/-- Annex I: the eleven qualitative descriptors of good environmental status. -/
inductive Descriptor where
  /-- Annex I(1): biological diversity is maintained. -/
  | biodiversity
  /-- Annex I(2): non-indigenous species. -/
  | nonIndigenousSpecies
  /-- Annex I(3): commercially exploited fish and shellfish. -/
  | commercialFish
  /-- Annex I(4): marine food webs. -/
  | foodWebs
  /-- Annex I(5): human-induced eutrophication. -/
  | eutrophication
  /-- Annex I(6): sea-floor integrity. -/
  | seaFloorIntegrity
  /-- Annex I(7): hydrographical conditions. -/
  | hydrographicalConditions
  /-- Annex I(8): contaminants. -/
  | contaminants
  /-- Annex I(9): contaminants in fish and seafood for human consumption. -/
  | seafoodContaminants
  /-- Annex I(10): marine litter. -/
  | marineLitter
  /-- Annex I(11): introduction of energy, including underwater noise. -/
  | energyAndNoise
  deriving DecidableEq, Repr

/-- Annex I: the number of each descriptor. -/
def Descriptor.number : Descriptor → Nat
  | .biodiversity => 1
  | .nonIndigenousSpecies => 2
  | .commercialFish => 3
  | .foodWebs => 4
  | .eutrophication => 5
  | .seaFloorIntegrity => 6
  | .hydrographicalConditions => 7
  | .contaminants => 8
  | .seafoodContaminants => 9
  | .marineLitter => 10
  | .energyAndNoise => 11

/-- Annex I: all descriptors in order. -/
def allDescriptors : List Descriptor :=
  [.biodiversity, .nonIndigenousSpecies, .commercialFish, .foodWebs, .eutrophication,
   .seaFloorIntegrity, .hydrographicalConditions, .contaminants, .seafoodContaminants,
   .marineLitter, .energyAndNoise]

/-- Annex I: eleven descriptors, numbered 1 to 11. -/
theorem descriptors_numbered :
    allDescriptors.map Descriptor.number = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11] := by decide

/-- Annex I: the list of descriptors is complete. -/
theorem mem_allDescriptors (d : Descriptor) : d ∈ allDescriptors := by cases d <;> decide

/-- Art. 9(1) and Annex I, last paragraph: a determination of good environmental status for a
    region or subregion (Art. 3(5)). -/
structure GesDetermination where
  /-- Annex I, last paragraph: the descriptors used for the region or subregion. -/
  used : List Descriptor
  /-- Annex I, last paragraph: a justification for leaving out a descriptor, given in the
      Art. 9(2) notification. -/
  justified : Descriptor → Bool
  /-- Art. 9(1): made by reference to the initial assessment of Art. 8(1). -/
  basedOnInitialAssessment : Bool
  /-- Art. 9(1), second and third subparagraphs: Tables 1 and 2 of Annex III considered. -/
  annexIIIConsidered : Bool

/-- Annex I, last paragraph: the descriptors left out. -/
def GesDetermination.excluded (g : GesDetermination) : List Descriptor :=
  allDescriptors.filter (fun d => !g.used.contains d)

/-- Art. 9(1) and Annex I: the determination is lawful when based on the initial assessment and
    Annex III and every descriptor left out is justified. -/
def GesDetermination.lawful (g : GesDetermination) : Bool :=
  g.basedOnInitialAssessment && g.annexIIIConsidered && g.excluded.all g.justified

/-- Art. 3(5) and Art. 9(1): good environmental status is attained when every descriptor used is
    met (see Assumptions). -/
def GesDetermination.attained (g : GesDetermination) (met : Descriptor → Bool) : Bool :=
  g.used.all met

/-- Annex I: using all eleven descriptors needs no justification. -/
theorem lawful_of_all_used (g : GesDetermination) (hu : ∀ d, d ∈ g.used)
    (ha : g.basedOnInitialAssessment = true) (hb : g.annexIIIConsidered = true) :
    g.lawful = true := by
  have he : g.excluded = [] := by
    simp only [GesDetermination.excluded, List.filter_eq_nil_iff]
    intro d _
    simp [hu d]
  simp [GesDetermination.lawful, ha, hb, he]

/-- Annex I: leaving out a descriptor without justification makes the determination unlawful. -/
theorem unjustified_exclusion (g : GesDetermination) (d : Descriptor) (hd : d ∉ g.used)
    (hj : g.justified d = false) : g.lawful = false := by
  have hmem : d ∈ g.excluded := by
    simp only [GesDetermination.excluded, List.mem_filter]
    exact ⟨mem_allDescriptors d, by simp [hd]⟩
  have : g.excluded.all g.justified = false := by
    rw [List.all_eq_false]
    exact ⟨d, hmem, by simp [hj]⟩
  simp [GesDetermination.lawful, this]

/-- Art. 3(5): meeting more descriptors never loses good status. -/
theorem attained_mono (g : GesDetermination) (m m' : Descriptor → Bool)
    (hm : ∀ d, m d = true → m' d = true) (h : g.attained m = true) : g.attained m' = true := by
  simp only [GesDetermination.attained, List.all_eq_true] at *
  intro d hd
  exact hm d (h d hd)

/-- Art. 3(5): a descriptor not met prevents good status if it is used. -/
theorem attained_requires (g : GesDetermination) (m : Descriptor → Bool) (d : Descriptor)
    (hd : d ∈ g.used) (hm : m d = false) : g.attained m = false := by
  rw [GesDetermination.attained, List.all_eq_false]
  exact ⟨d, hd, by simp [hm]⟩

/-! ## Initial assessment, targets and monitoring (Arts. 8, 10 and 11) -/

/-- Art. 8(1) to (3): the content of the initial assessment. -/
structure Assessment where
  /-- Art. 8(1)(a): features and current status (Annex III, Table 1). -/
  featuresAndStatus : Bool
  /-- Art. 8(1)(b): pressures and impacts, cumulative effects and existing assessments. -/
  pressuresAndImpacts : Bool
  /-- Art. 8(1)(c): economic and social analysis and cost of degradation. -/
  socioEconomic : Bool
  /-- Art. 8(2): coastal waters of Directive 2000/60/EC and Regional Sea Convention assessments. -/
  otherAssessmentsUsed : Bool
  /-- Art. 8(3)(b): transboundary impacts and features taken into account. -/
  transboundaryConsidered : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1): the assessment comprises points (a), (b) and (c) and takes account of the other
    assessments of Art. 8(2). Art. 8(3) is an "every effort" duty and is not a condition. -/
def Assessment.complete (a : Assessment) : Bool :=
  a.featuresAndStatus && a.pressuresAndImpacts && a.socioEconomic && a.otherAssessmentsUsed

/-- Art. 10(1): environmental targets and indicators. -/
structure Targets where
  /-- Art. 10(1): based on the initial assessment, Annex III Table 2 and Annex IV. -/
  basedOnAssessment : Bool
  /-- Art. 10(1), second subparagraph: compatible with existing national, Union or international
      targets. -/
  compatibleWithExisting : Bool
  /-- Art. 10(1), second subparagraph: transboundary impacts taken into account. -/
  transboundaryConsidered : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1): the targets conform when based on the assessment and compatible with existing
    targets; transboundary impacts count "to the extent possible". -/
def Targets.conform (t : Targets) : Bool := t.basedOnAssessment && t.compatibleWithExisting

/-- Art. 11(1) and (2): a monitoring programme. -/
structure Monitoring where
  /-- Art. 11(1): based on the assessment, Annexes III and V, and the targets. -/
  basedOnAssessmentAndTargets : Bool
  /-- Art. 11(1), second subparagraph: compatible within the region or subregion. -/
  compatibleWithinRegion : Bool
  /-- Art. 11(1), second subparagraph: compatible with Union monitoring, including the Habitats
      and Birds Directives. -/
  compatibleWithUnionLaw : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1): the programme conforms when based on the assessment and targets and compatible
    within the region and with Union law. -/
def Monitoring.conforms (m : Monitoring) : Bool :=
  m.basedOnAssessmentAndTargets && m.compatibleWithinRegion && m.compatibleWithUnionLaw

/-! ## Programmes of measures (Art. 13 and Annex VI) -/

/-- Annex VI: the eight types of measures. -/
inductive MeasureType where
  | inputControls
  | outputControls
  | spatialTemporalControls
  | managementCoordination
  | pollutionTraceability
  | economicIncentives
  | mitigationRemediation
  | communication
  deriving DecidableEq, Repr

/-- Art. 13(4): an area contributing to the network of marine protected areas. -/
inductive ProtectedArea where
  /-- A Natura 2000 site, with its status under the Habitats or Birds Directive. -/
  | natura (s : EuLaw.Environment.Natura2000.SiteStatus)
  /-- A marine protected area agreed in an international or regional agreement. -/
  | agreed
  /-- Any other area a Member State protects. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 13(4): the areas the text names as examples ("such as"): special areas of conservation
    under the Habitats Directive, special protection areas under the Birds Directive, and areas
    agreed in international or regional agreements. -/
def ProtectedArea.namedInArt13_4 : ProtectedArea → Bool
  | .natura .sac | .natura .spa | .agreed => true
  | _ => false

/-- Art. 13: a programme of measures. -/
structure Programme where
  /-- Annex VI: the types of measures used. -/
  measures : List MeasureType
  /-- Art. 13(1): devised on the basis of the assessment and the targets. -/
  basedOnAssessmentAndTargets : Bool
  /-- Art. 13(2): measures under Directives 2000/60/EC, 91/271/EEC and 2006/7/EC integrated. -/
  integratesOtherUnionLaw : Bool
  /-- Art. 13(3): measures cost-effective and technically feasible. -/
  costEffective : Bool
  /-- Art. 13(3): impact assessment, including cost-benefit analysis, before new measures. -/
  impactAssessed : Bool
  /-- Art. 13(4): spatial protection measures. -/
  protectedAreas : List ProtectedArea
  /-- Art. 13(7): how the measures are implemented and contribute to the targets. -/
  implementationIndicated : Bool
  /-- Art. 13(8): implications for waters beyond the Member State's marine waters considered. -/
  watersBeyondConsidered : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1) to (4), (7) and (8): the programme conforms. -/
def Programme.conforms (p : Programme) : Bool :=
  p.basedOnAssessmentAndTargets && p.integratesOtherUnionLaw && p.costEffective &&
    p.impactAssessed && !p.protectedAreas.isEmpty && p.implementationIndicated &&
    p.watersBeyondConsidered

/-- Art. 13(4): a programme without spatial protection measures does not conform. -/
theorem programme_needs_spatial (p : Programme) (h : p.protectedAreas = []) :
    p.conforms = false := by
  simp [Programme.conforms, h]

/-- Art. 13(4): SACs and SPAs are named; a site of Community importance not yet designated is not
    named (it may still contribute). -/
theorem art13_4_named :
    (ProtectedArea.natura .sac).namedInArt13_4 = true ∧
      (ProtectedArea.natura .spa).namedInArt13_4 = true ∧
      (ProtectedArea.natura .sci).namedInArt13_4 = false := by
  decide

/-- Art. 13(4): every named Natura 2000 site is in the Natura 2000 network. -/
theorem named_natura_in_network (s : EuLaw.Environment.Natura2000.SiteStatus)
    (h : (ProtectedArea.natura s).namedInArt13_4 = true) : s.inNatura2000 = true := by
  cases s <;> simp_all [ProtectedArea.namedInArt13_4,
    EuLaw.Environment.Natura2000.SiteStatus.inNatura2000]

/-! ## Exceptions (Art. 14) -/

/-- Art. 14(1)(a) to (e): the grounds for an exception. -/
inductive Ground where
  /-- Art. 14(1)(a): action or inaction for which the Member State is not responsible. -/
  | notResponsible
  /-- Art. 14(1)(b): natural causes. -/
  | naturalCauses
  /-- Art. 14(1)(c): force majeure. -/
  | forceMajeure
  /-- Art. 14(1)(d): modifications for reasons of overriding public interest. -/
  | overridingPublicInterest
  /-- Art. 14(1)(e): natural conditions which do not allow timely improvement. -/
  | naturalConditions
  deriving DecidableEq, Repr

/-- Art. 14(1): what an exception excuses. -/
inductive Shortfall where
  /-- Grounds (a) to (d): targets or good status cannot be achieved in every aspect. -/
  | notInEveryAspect
  /-- Ground (e): they cannot be achieved within the time schedule. -/
  | notInTime
  deriving DecidableEq, Repr

/-- Art. 14(1): grounds (a) to (d) excuse a shortfall in substance, ground (e) in time. -/
def Ground.shortfall : Ground → Shortfall
  | .naturalConditions => .notInTime
  | _ => .notInEveryAspect

/-- Art. 14(1), third subparagraph: the ad hoc measures must aim to prevent further deterioration
    for grounds (b), (c) and (d). -/
def Ground.mustPreventDeterioration : Ground → Bool
  | .naturalCauses | .forceMajeure | .overridingPublicInterest => true
  | _ => false

/-- Art. 14(1) to (3): an exception claimed by a Member State. -/
structure ExceptionCase where
  /-- Art. 14(1)(a) to (e): the ground. -/
  ground : Ground
  /-- Art. 14(1): the shortfall claimed. -/
  shortfall : Shortfall
  /-- Art. 14(1), second subparagraph: identified clearly in the programme of measures. -/
  identifiedInProgramme : Bool
  /-- Art. 14(1), second subparagraph: substantiated to the Commission. -/
  substantiated : Bool
  /-- Art. 14(1), second subparagraph: consequences for the other Member States of the region
      considered. -/
  regionalConsequencesConsidered : Bool
  /-- Art. 14(1), third subparagraph, and Art. 14(3): ad hoc measures pursuing the targets and
      mitigating the impact at regional level and in other Member States' waters. -/
  adHocMeasures : Bool
  /-- Art. 14(1), third subparagraph: the ad hoc measures prevent further deterioration. -/
  preventsDeterioration : Bool
  /-- Art. 14(1)(d): the overriding public interest outweighs the negative impact, including any
      transboundary impact. -/
  publicInterestOutweighs : Bool
  /-- Art. 14(2): the modification permanently precludes or compromises good status at the level
      of the region or subregion. -/
  compromisesRegion : Bool
  /-- Art. 14(2): the modification permanently precludes or compromises good status in the marine
      waters of other Member States. -/
  compromisesOtherStates : Bool
  deriving DecidableEq, Repr

/-- Art. 14(1) and (2): conditions for a valid exception. -/
def ExceptionCase.valid (x : ExceptionCase) : Bool :=
  x.shortfall == x.ground.shortfall && x.identifiedInProgramme && x.substantiated &&
    x.regionalConsequencesConsidered && x.adHocMeasures &&
    (!x.ground.mustPreventDeterioration || x.preventsDeterioration) &&
    (x.ground != .overridingPublicInterest ||
      (x.publicInterestOutweighs && !x.compromisesRegion && !x.compromisesOtherStates))

/-- Art. 14(2) (transboundary rule): a valid ground (d) exception never permanently compromises
    good status in other Member States' waters or at regional level. -/
theorem transboundary_rule (x : ExceptionCase) (hg : x.ground = .overridingPublicInterest)
    (hv : x.valid = true) : x.compromisesOtherStates = false ∧ x.compromisesRegion = false := by
  simp [ExceptionCase.valid, hg, Ground.mustPreventDeterioration] at hv
  simp [hv]

/-- Art. 14(1)(e): only natural conditions excuse missing the time schedule. -/
theorem notInTime_only_naturalConditions (x : ExceptionCase) (hv : x.valid = true)
    (hs : x.shortfall = .notInTime) : x.ground = .naturalConditions := by
  cases hg : x.ground <;>
    simp_all [ExceptionCase.valid, Ground.shortfall]

/-- Art. 14(1), third subparagraph: for grounds (b) to (d) a valid exception prevents further
    deterioration. -/
theorem deterioration_prevented (x : ExceptionCase) (hv : x.valid = true)
    (hg : x.ground.mustPreventDeterioration = true) : x.preventsDeterioration = true := by
  simp only [ExceptionCase.valid, Bool.and_eq_true] at hv
  have h := hv.1.2
  simp [hg] at h
  exact h

/-- Art. 14: a valid ground (a) exception. -/
def notResponsibleExample : ExceptionCase :=
  { ground := .notResponsible, shortfall := .notInEveryAspect, identifiedInProgramme := true,
    substantiated := true, regionalConsequencesConsidered := true, adHocMeasures := true,
    preventsDeterioration := false, publicInterestOutweighs := false,
    compromisesRegion := true, compromisesOtherStates := true }

/-- Art. 14(1)(a) and (2): counterexample. Art. 14(2) and the deterioration aim do not reach
    ground (a): this exception is valid although nothing prevents deterioration and the flags
    of Art. 14(2) are set. -/
theorem notResponsible_outside_14_2 : notResponsibleExample.valid = true := by decide

/-- Art. 14: the same facts under ground (d) are not valid. -/
theorem overriding_example_invalid :
    { notResponsibleExample with ground := .overridingPublicInterest }.valid = false := by decide

/-- Art. 14(4): dispensation from specific steps within an element. -/
structure Dispensation where
  /-- Art. 14(4): the element of Art. 5(2) concerned. -/
  element : Element
  /-- Art. 14(4): no significant risk to the marine environment. -/
  noSignificantRisk : Bool
  /-- Art. 14(4): costs disproportionate to the risks. -/
  disproportionateCost : Bool
  /-- Art. 14(4): no further deterioration. -/
  noFurtherDeterioration : Bool
  /-- Art. 14(4), second subparagraph: justification provided to the Commission. -/
  justified : Bool
  /-- Art. 14(4), second subparagraph: good status would be permanently compromised. -/
  permanentlyCompromises : Bool
  deriving DecidableEq, Repr

/-- Art. 14(4): conditions for not taking specific steps. -/
def Dispensation.valid (x : Dispensation) : Bool :=
  x.element != .initialAssessment && (x.noSignificantRisk || x.disproportionateCost) &&
    x.noFurtherDeterioration && x.justified && !x.permanentlyCompromises

/-- Art. 14(4): the initial assessment of Art. 8 is never dispensed with. -/
theorem initialAssessment_never_dispensed (x : Dispensation)
    (h : x.element = .initialAssessment) : x.valid = false := by
  simp [Dispensation.valid, h]

/-- Art. 14(4): a valid dispensation keeps the status from deteriorating. -/
theorem dispensation_no_deterioration (x : Dispensation) (h : x.valid = true) :
    x.noFurtherDeterioration = true := by
  simp only [Dispensation.valid, Bool.and_eq_true] at h
  exact h.1.1.2

/-! ## The 2020 objective (Art. 1(1)) -/

/-- Arts. 1(1) and 5(2)(b)(ii): the first programme had to be operating four years before 2020. -/
theorem programme_before_target :
    programmeOperationalBy.year + 4 = gesTargetYear := by decide

/-- Arts. 1(1) and 17(2): the first review of the preparation elements (2018) falls before 2020,
    but the first review of the programme of measures (2021) falls after it: the cycle does not
    guarantee a reviewed programme by the 2020 target. -/
theorem first_programme_review_after_target :
    (reviewDeadline .initialAssessment 1).year < gesTargetYear ∧
      gesTargetYear < (reviewDeadline .programme 1).year := by
  decide

/-- Art. 17(2): the cycle continues after 2020; from the second review on, every review is
    after the target year. -/
theorem reviews_after_target (e : Element) (k : Nat) (hk : 2 ≤ k) :
    gesTargetYear < (reviewDeadline e k).year := by
  cases e <;> simp only [reviewDeadline, initialDeadline, gesTargetYear] <;> omega

/-- Art. 28 of 32008L0056: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art28Addressees : List String := ["Member States"]

end EuLaw.Environment.MarineStrategy

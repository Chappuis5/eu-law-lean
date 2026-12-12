import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Social.DrivingTime
import EuLawLean.Social.RoadTransportWorkingTime

/-!
# Directive 2006/22/EC: enforcement of the road transport social legislation

Source: Directive 2006/22/EC of the European Parliament and of the Council of 15 March 2006 on
minimum conditions for the implementation of Regulations (EC) No 561/2006 and (EU) No 165/2014
and Directive 2002/15/EC as regards social legislation relating to road transport activities,
and repealing Council Directive 88/599/EEC, OJ L 102, 11.4.2006, p. 35, ELI
<http://data.europa.eu/eli/dir/2006/22/oj>, CELEX 32006L0022.
Version used: the consolidated text 02006L0022-20240620, retrieved from CELLAR on 11 December
2026 (<http://publications.europa.eu/resource/celex/02006L0022-20240620>), which incorporates
Commission Directive 2009/4/EC (M1: Annex I(A)(5), Annex II(3), manipulation devices),
Commission Directive 2009/5/EC (M2: Annex III), Commission Regulation (EU) 2016/403 (M3:
Annex III), Directive (EU) 2020/1057 (M4, mobility package) and Commission Delegated Directive
(EU) 2024/846 (M5: Annex III as now in force). All
five amending acts recorded by CELLAR predate the version used. The levels of Annex III were
read from the HTML table of the consolidated text (columns MSI, VSI, SI, MI). Pending proposals
were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 1: minimum conditions for implementing Regulations 561/2006 and 165/2014 and Directive
  2002/15.
* Art. 2(1): regular checks both at the roadside and at premises; roadside checks on Directive
  2002/15 are limited to what the tachograph shows, a comprehensive check of Directive 2002/15
  only at premises. Art. 2(2): legal powers of inspecting officers by 1 May 2007.
* Art. 2(3): checks cover at least 3 % of days worked by drivers in scope of Regulations 561/2006
  and 165/2014. From 1 January 2012 the Commission may raise the minimum to 4 % by implementing
  act if on average more than 90 % of vehicles checked have a digital tachograph. At least 15 %
  of the working days checked at the roadside and 30 % at premises; from 1 January 2008, at least
  30 % at the roadside and 50 % at premises. During a roadside check the driver may contact the
  head office to provide missing evidence before the end of the check.
* Art. 2(3a): checks on Directive 2002/15 take the Art. 9 risk rating into account and target an
  undertaking whose drivers have continuously or seriously infringed Regulations 561/2006 or
  165/2014. Art. 2(4): content of the information sent to the Commission.
* Art. 3: statistics broken down by road type, country of registration and tachograph type
  (roadside) and by transport activity, fleet size and tachograph type (premises); submitted
  biennially; undertakings keep the documents of checks for one year.
* Art. 4: roadside checks at any time and place on a random rotation basis; Part A of Annex I;
  no discrimination on the five grounds of Art. 4(4), without prejudice to Art. 9(2); mutual
  assistance (Art. 4(6)).
* Art. 5: concerted roadside checks at least six times per year, carried out at the same time by
  two or more Member States, each in its own territory; Member States endeavour to organise
  concerted checks at premises.
* Art. 6: premises checks also where serious infringements were detected at the roadside; Parts
  A and B of Annex I; Art. 6(5): checks at the authority's premises on documents handed over
  have the same status as checks at the undertaking's premises.
* Art. 7: designated liaison body with the four tasks of Art. 7(1)(a) to (d).
* Art. 8(1): exchange of information at least once every six months and on reasoned request.
  Art. 8(2): reply within 25 working days from receipt; a shorter limit may be mutually agreed;
  three working days in urgent cases or for a simple consultation of registers; ten working days
  to say that a request is insufficiently reasoned, or that it is difficult or impossible to
  comply. Art. 8(3): exchanges through IMI, save direct consultation of national registers.
* Art. 9: risk rating by relative number and gravity of infringements; high risk means closer
  and more frequent checks; Annex III lists the infringements and their weighting; the most
  serious category covers serious risk of death or serious personal injury.
* Art. 10: Commission report on penalties by 1 May 2009.
* Art. 11(2): joint training programmes and staff exchanges at least once per year.
* Art. 15a: delegation for five years from 1 August 2020, report nine months and opposition
  three months before the end of each period, tacit extension; two months for objections,
  extendable by two months.
* Art. 16: transposition by 1 April 2007. Art. 17: repeal of Directive 88/599/EEC. Art. 18:
  entry into force on the 20th day following publication (OJ of 11 April 2006, so 1 May 2006).
  Art. 19: addressed to the Member States.
* Annex I, Part A (six points, including speed above 90 km/h for N3 and 105 km/h for M3 for more
  than one minute, momentary speeds over the previous 24 hours and the 60-hour extended weekly
  working time of Art. 4(a) of Directive 2002/15); Part B (five points). Annex II: three items
  of standard equipment.
* Annex III, section 1 (Regulation 561/2006, four levels MSI, VSI, SI, MI): groups A to F with
  rows A1, B1 to B16, C1 to C3, D1 to D24, E1 to E8, F1 to F3. Section 2 (Regulation 165/2014,
  three levels MSI, VSI, SI, no minor level): groups G to J with rows G1, H1 to H18, I1 to I7,
  J1 and J2.

Case law of the Court of Justice (operative parts read):
* C-298/08 Commission v Greece and C-253/08 Commission v Portugal: failure to adopt within the
  prescribed period the measures needed to comply with the Directive (Art. 16).
* C-96/19 (second point of the operative part): nothing affects the validity of the Commission
  attestation form annexed to Decision 2009/959, adopted under Arts. 11(3) and 13; the form is
  not modelled here.

## Assumptions

* Art. 2(3): the inputs are counts of working days. Every checked working day is counted once,
  either at the roadside or at premises (authority premises count as premises, Art. 6(5)); the
  shares are compared exactly in basis points, without rounding.
* Art. 2(3): whether the Commission has adopted an implementing act raising the share is an
  input; the module does not assert that such an act exists.
* Art. 6(1): "serious infringements" is read as any infringement classified at least serious
  (SI, VSI or MSI) in Annex III.
* Art. 8(2): periods in working days run from the day after receipt (Reg 1182/71), with the
  holidays of the requested Member State; a mutually agreed limit only applies when it is
  shorter than the applicable one.
* Art. 9(1): the risk score is the sum of per-level weights over the infringements found; the
  common formula of the Commission implementing act is not modelled.
* Annex III: overlapping bands (B3 "11h <= ..." and B4 "13h30 <= ...", and likewise B7/B8,
  B11/B12, B15/B16) are resolved in favour of the most serious row. Rest rows are measured by
  the shortfall in minutes against the required rest, driving rows by the minutes driven; the
  boundaries follow the strict and non-strict inequalities of each row.
* Annex III and Regulation 561/2006 (`classify`): `dailyDriving` is graded under B1 to B4 or B5
  to B8 according to an input saying whether the extension to 10 hours was allowed; days between
  9 and 10 hours flagged only as a third extended day are not graded; an uncompensated reduced
  weekly rest is not graded, since row D22 covers only two consecutive reduced weekly rests;
  infringements recorded without the magnitude the annex needs give no level.
* Arts. 3, 8(1)(a) and 15a: periods in years or months are computed by calendar months
  (`Date.addMonths`).
* Annex III, E4 to E6: the weekly rest required after 12 consecutive 24-hour periods is taken as
  69 hours (a regular plus a reduced weekly rest), the upper bound of row E4.
-/

namespace EuLaw.Social.RoadTransportEnforcement

open EuLaw.Time
open EuLaw.Institutions.AccessToDocuments (addWorkingDays addWorkingDays_mono le_addWorkingDays)

/-! ## Subject matter and dates (Arts. 1, 2(2), 2(3), 10, 16 to 19) -/

/-- Art. 1: the acts whose implementation the Directive lays down minimum conditions for. -/
def implementedActs : List String :=
  ["Regulation (EC) No 561/2006", "Regulation (EU) No 165/2014", "Directive 2002/15/EC"]

/-- Art. 18: publication in OJ L 102 of 11 April 2006. -/
def published : Date := ⟨2006, 4, 11⟩

/-- Art. 18: entry into force on the 20th day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 18: the Directive entered into force on 1 May 2006. -/
theorem inForce_eq : inForce = ⟨2006, 5, 1⟩ := by decide

/-- Art. 16(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2007, 4, 1⟩

/-- Art. 2(2): deadline for giving inspecting officers the necessary legal powers. -/
def powersDeadline : Date := ⟨2007, 5, 1⟩

/-- Art. 2(3), third subparagraph: date from which the 30 % and 50 % shares apply. -/
def splitChange : Date := ⟨2008, 1, 1⟩

/-- Art. 10: deadline for the Commission report on penalties for serious infringements. -/
def penaltiesReportDue : Date := ⟨2009, 5, 1⟩

/-- Art. 2(3), second subparagraph: date from which the Commission may raise the share. -/
def raiseFrom : Date := ⟨2012, 1, 1⟩

/-- Arts. 2(2), 2(3), 16 and 18: the dates of the Directive are in chronological order. -/
theorem dates_ordered :
    inForce < transpositionDeadline ∧ transpositionDeadline < powersDeadline ∧
      powersDeadline < splitChange ∧ splitChange < penaltiesReportDue ∧
      penaltiesReportDue < raiseFrom := by decide

/-- Art. 17(1): the repealed act. -/
def repealedAct : String := "Directive 88/599/EEC"

/-- Art. 19: the addressees. -/
def addressees : String := "the Member States"

/-! ## Places of checks (Arts. 2(1) and 6(5)) -/

/-- Art. 2(1) and Art. 6(5): where a check takes place. -/
inductive CheckPlace where
  /-- Art. 4: a roadside check. -/
  | roadside
  /-- Art. 6: a check at the premises of the undertaking. -/
  | undertakingPremises
  /-- Art. 6(5): a check at the authority's premises on documents or data handed over. -/
  | authorityPremises
  deriving DecidableEq, Repr

/-- Art. 6(5): checks at the authority's premises have the status of premises checks. -/
def CheckPlace.isPremises : CheckPlace → Bool
  | .roadside => false
  | _ => true

/-- Art. 2(1), second subparagraph: a comprehensive check on Directive 2002/15 may only be
    carried out at the premises. -/
def comprehensiveWorkingTimeCheckAllowed (p : CheckPlace) : Bool := p.isPremises

/-- Art. 2(1): a roadside check never extends to a comprehensive Directive 2002/15 check. -/
theorem roadside_not_comprehensive : comprehensiveWorkingTimeCheckAllowed .roadside = false :=
  rfl

/-! ## Minimum checks (Art. 2(3)) -/

/-- Art. 2(3), first subparagraph: the minimum share of days worked to be checked, 3 %, in
    basis points. -/
def baseShareBp : Nat := 300

/-- Art. 2(3), second subparagraph: the share the Commission may set by implementing act, 4 %. -/
def raisedShareBp : Nat := 400

/-- Art. 2(3), second subparagraph: the average share of vehicles checked with a digital
    tachograph must be more than 90 % (basis points). -/
def digitalThresholdBp : Nat := 9000

/-- Art. 2(3), second subparagraph: the conditions under which the Commission may raise the
    minimum share (on or after 1 January 2012 and more than 90 % digital tachographs). -/
def mayRaise (d : Date) (digitalShareBp : Nat) : Bool :=
  decide (raiseFrom ≤ d) && decide (digitalThresholdBp < digitalShareBp)

/-- Art. 2(3): the minimum share in force, given whether an implementing act raising it
    applies. -/
def minShareBp (raisedByAct : Bool) : Nat := if raisedByAct then raisedShareBp else baseShareBp

/-- Art. 2(3), third subparagraph: minimum share of the working days checked that are checked at
    the roadside (15 %, from 1 January 2008 30 %). -/
def roadsideMinBp (d : Date) : Nat := if splitChange ≤ d then 3000 else 1500

/-- Art. 2(3), third subparagraph: minimum share of the working days checked that are checked at
    premises (30 %, from 1 January 2008 50 %). -/
def premisesMinBp (d : Date) : Nat := if splitChange ≤ d then 5000 else 3000

/-- Art. 2(3): a Member State's checks over a year, counted in working days. -/
structure CheckPlan where
  /-- Days worked by drivers of vehicles in scope of Regulations 561/2006 and 165/2014. -/
  daysWorked : Nat
  /-- Working days checked at the roadside. -/
  roadside : Nat
  /-- Working days checked at premises (Art. 6(5): authority premises included). -/
  premises : Nat
  deriving DecidableEq, Repr

/-- Art. 2(3): total working days checked. -/
def CheckPlan.checked (p : CheckPlan) : Nat := p.roadside + p.premises

/-- Art. 2(3): a plan cannot check more days than were worked (consistency of the inputs). -/
def CheckPlan.wellFormed (p : CheckPlan) : Bool := decide (p.checked ≤ p.daysWorked)

/-- Art. 2(3), first subparagraph: at least `shareBp` of the days worked are checked. -/
def shareOk (p : CheckPlan) (shareBp : Nat) : Bool :=
  decide (p.daysWorked * shareBp ≤ p.checked * 10000)

/-- Art. 2(3), third subparagraph: the roadside and premises minima on the days checked. -/
def splitOk (d : Date) (p : CheckPlan) : Bool :=
  decide (p.checked * roadsideMinBp d ≤ p.roadside * 10000) &&
    decide (p.checked * premisesMinBp d ≤ p.premises * 10000)

/-- Art. 2(3): the plan meets the minimum share and the roadside and premises minima. -/
def compliant (d : Date) (raisedByAct : Bool) (p : CheckPlan) : Bool :=
  shareOk p (minShareBp raisedByAct) && splitOk d p

/-- Art. 2(3): the minimum number of working days to check (rounded up). -/
def requiredDays (daysWorked shareBp : Nat) : Nat := (daysWorked * shareBp + 9999) / 10000

/-- Art. 2(3): the share is met exactly when the days checked reach `requiredDays`. -/
theorem shareOk_iff (p : CheckPlan) (s : Nat) :
    shareOk p s = true ↔ requiredDays p.daysWorked s ≤ p.checked := by
  unfold shareOk requiredDays
  generalize p.daysWorked * s = x
  simp only [decide_eq_true_eq]
  omega

/-- Art. 2(3): the roadside and premises minima add up to at most 100 % of the days checked, so
    they can be met together. -/
theorem split_feasible (d : Date) : roadsideMinBp d + premisesMinBp d ≤ 10000 := by
  unfold roadsideMinBp premisesMinBp
  by_cases h : splitChange ≤ d <;> simp [h]

/-- Art. 2(3): from 1 January 2008 the minima leave exactly 20 % of the days checked to be
    allocated freely. -/
theorem split_free_share (d : Date) (h : splitChange ≤ d) :
    10000 - (roadsideMinBp d + premisesMinBp d) = 2000 := by
  simp [roadsideMinBp, premisesMinBp, h]

/-- Art. 2(3): from 1 January 2008, a plan meeting the minima checks at most 50 % of the days at
    the roadside. -/
theorem roadside_le_half (d : Date) (h : splitChange ≤ d) (p : CheckPlan)
    (hp : splitOk d p = true) : p.roadside * 2 ≤ p.checked := by
  simp only [splitOk, roadsideMinBp, premisesMinBp, h, ↓reduceIte, Bool.and_eq_true,
    decide_eq_true_eq, CheckPlan.checked] at hp ⊢
  omega

/-- Art. 2(3): from 1 January 2008, a plan meeting the minima checks at most 70 % of the days at
    premises. -/
theorem premises_le_seventy (d : Date) (h : splitChange ≤ d) (p : CheckPlan)
    (hp : splitOk d p = true) : p.premises * 10 ≤ p.checked * 7 := by
  simp only [splitOk, roadsideMinBp, premisesMinBp, h, ↓reduceIte, Bool.and_eq_true,
    decide_eq_true_eq, CheckPlan.checked] at hp ⊢
  omega

/-- Art. 2(3): the minima from 1 January 2008 imply the minima before that date. -/
theorem split_2008_implies_earlier (d₁ d₂ : Date) (h₂ : splitChange ≤ d₂) (p : CheckPlan)
    (hp : splitOk d₂ p = true) : splitOk d₁ p = true := by
  simp only [splitOk, roadsideMinBp, premisesMinBp, h₂, ↓reduceIte, Bool.and_eq_true,
    decide_eq_true_eq] at hp ⊢
  obtain ⟨hr, hq⟩ := hp
  have r1 : p.checked * 1500 ≤ p.roadside * 10000 :=
    Nat.le_trans (Nat.mul_le_mul_left _ (by decide)) hr
  have q1 : p.checked * 3000 ≤ p.premises * 10000 :=
    Nat.le_trans (Nat.mul_le_mul_left _ (by decide)) hq
  by_cases h₁ : splitChange ≤ d₁
  · simp only [h₁, ↓reduceIte, decide_eq_true_eq]; exact ⟨hr, hq⟩
  · simp only [h₁, ↓reduceIte, decide_eq_true_eq]; exact ⟨r1, q1⟩

/-- Art. 2(3): a lower minimum share is met whenever a higher one is. -/
theorem shareOk_mono (p : CheckPlan) {s t : Nat} (hst : s ≤ t) (h : shareOk p t = true) :
    shareOk p s = true := by
  simp only [shareOk, decide_eq_true_eq] at h ⊢
  exact Nat.le_trans (Nat.mul_le_mul_left _ hst) h

/-- Art. 2(3): meeting a 4 % minimum set by implementing act implies meeting 3 %. -/
theorem raised_implies_base (p : CheckPlan) (h : shareOk p (minShareBp true) = true) :
    shareOk p (minShareBp false) = true :=
  shareOk_mono p (by decide) h

/-- Art. 2(3): checking more days at premises never breaks the minimum share. -/
theorem shareOk_more_premises (p : CheckPlan) (s k : Nat) (h : shareOk p s = true) :
    shareOk ⟨p.daysWorked, p.roadside, p.premises + k⟩ s = true := by
  unfold shareOk CheckPlan.checked at *
  rw [decide_eq_true_eq] at *
  exact Nat.le_trans h (Nat.mul_le_mul_right _ (Nat.add_le_add_left (Nat.le_add_right _ _) _))

/-- Art. 2(3), non-vacuity: for any multiple of ten days worked, checking 40 % at the roadside
    and 60 % at premises is a well-formed compliant plan, whatever the date and the share. -/
theorem exists_compliant (d : Date) (raised : Bool) (k : Nat) :
    compliant d raised ⟨10 * k, 4 * k, 6 * k⟩ = true ∧
      CheckPlan.wellFormed ⟨10 * k, 4 * k, 6 * k⟩ = true := by
  unfold compliant shareOk splitOk CheckPlan.wellFormed CheckPlan.checked roadsideMinBp
    premisesMinBp minShareBp raisedShareBp baseShareBp
  by_cases h : splitChange ≤ d <;> cases raised <;>
    simp only [h, ↓reduceIte, Bool.and_eq_true, decide_eq_true_eq, Bool.false_eq_true] <;>
    (set_option maxRecDepth 20000 in omega)

/-- Art. 2(3), counterexample: meeting the 3 % share is not enough; a plan with all checks at the
    premises fails the roadside minimum. -/
theorem share_without_roadside :
    shareOk ⟨1000, 0, 30⟩ baseShareBp = true ∧ splitOk ⟨2026, 1, 1⟩ ⟨1000, 0, 30⟩ = false := by
  decide

/-- Art. 2(3), first subparagraph: during a roadside check, evidence missing on board counts if
    the driver obtains it from the head office before the end of the check. -/
def missingEvidenceAccepted (providedBeforeEndOfCheck : Bool) : Bool := providedBeforeEndOfCheck

/-- Art. 2(3a): checks on Directive 2002/15 are targeted at an undertaking whose drivers have
    continuously or seriously infringed Regulation 561/2006 or 165/2014. -/
def workingTimeCheckTargeted (continuousOrSeriousInfringements : Bool) : Bool :=
  continuousOrSeriousInfringements

/-- Art. 2(4): the information sent to the Commission. -/
structure Art2Report where
  /-- Number of drivers checked at the roadside. -/
  driversCheckedRoadside : Nat
  /-- Number of checks at premises. -/
  premisesChecks : Nat
  /-- Number of working days checked. -/
  workingDaysChecked : Nat
  /-- Number of infringements reported, by type (Annex III code). -/
  infringementsByType : List (String × Nat)
  /-- Whether passengers or goods were transported. -/
  passengers : Bool
  deriving Repr

/-! ## Statistics (Art. 3) -/

/-- Art. 3(a)(i): type of road. -/
inductive RoadType where
  | motorway
  | national
  | secondary
  deriving DecidableEq, Repr

/-- Art. 3(a)(ii) and (b)(iii): type of tachograph. -/
inductive TachographType where
  | analogue
  | digital
  deriving DecidableEq, Repr

/-- Art. 3(a): statistical categories of a roadside check. -/
structure RoadsideStat where
  /-- Art. 3(a)(i): type of road. -/
  road : RoadType
  /-- Art. 3(a)(i): country of registration of the vehicle. -/
  registration : String
  /-- Art. 3(a)(ii): tachograph type. -/
  tachograph : TachographType
  deriving Repr

/-- Art. 3(b): statistical categories of a premises check. -/
structure PremisesStat where
  /-- Art. 3(b)(i): international (true) or domestic. -/
  international : Bool
  /-- Art. 3(b)(i): passenger (true) or freight. -/
  passenger : Bool
  /-- Art. 3(b)(i): own account (true) or hire or reward. -/
  ownAccount : Bool
  /-- Art. 3(b)(ii): size of the company fleet. -/
  fleetSize : Nat
  /-- Art. 3(b)(iii): tachograph type. -/
  tachograph : TachographType
  deriving Repr

/-- Art. 3, second subparagraph: statistics are submitted every two years. -/
def statisticsIntervalYears : Nat := 2

/-- Art. 3, fourth subparagraph: undertakings keep the documents of checks for one year from
    receipt (calendar months). -/
def retentionUntil (received : Date) : Date := received.addMonths 12

/-! ## Roadside checks (Art. 4) and items checked (Annex I, Annex II) -/

/-- Art. 4(4): the grounds on which enforcement officers may not discriminate. -/
inductive Ground where
  /-- Art. 4(4)(a). -/
  | registrationCountry
  /-- Art. 4(4)(b). -/
  | driverResidence
  /-- Art. 4(4)(c). -/
  | establishmentCountry
  /-- Art. 4(4)(d). -/
  | originOrDestination
  /-- Art. 4(4)(e). -/
  | tachographType
  deriving DecidableEq, Repr

/-- Arts. 4(2)(b), 4(4) and 9(2): why a vehicle is selected for a roadside check. -/
inductive Selection where
  /-- Art. 4(2)(b): random rotation. -/
  | random
  /-- Art. 9(2): high risk rating of the undertaking. -/
  | riskRating
  /-- Art. 4(4): one of the prohibited grounds. -/
  | ground (g : Ground)
  deriving DecidableEq, Repr

/-- Art. 4(4): the selection is lawful unless it rests on a prohibited ground. -/
def Selection.lawful : Selection → Bool
  | .ground _ => false
  | _ => true

/-- Art. 4(4) and Art. 9(2): risk-based selection is not discrimination. -/
theorem riskRating_lawful : Selection.lawful .riskRating = true := rfl

/-- Annex I: the points to be verified. -/
inductive Item where
  /-- Annex I, Part A(1): driving times, breaks, rest periods and preceding days' records. -/
  | drivingAndRest
  /-- Annex I, Part A(2): exceedances of the vehicle's authorised speed. -/
  | authorisedSpeed
  /-- Annex I, Part A(3): momentary speeds over the previous 24 hours. -/
  | momentarySpeeds
  /-- Annex I, Part A(4): correct functioning of the recording equipment. -/
  | equipmentFunctioning
  /-- Annex I, Part A(5): manipulation devices. -/
  | manipulationDevices
  /-- Annex I, Part A(6): 60-hour extended weekly working time of Directive 2002/15. -/
  | extendedWeeklyWorkingTime
  /-- Annex I, Part B(1): weekly rests and driving times between them. -/
  | weeklyRestAndDriving
  /-- Annex I, Part B(2): two-weekly limit of driving times. -/
  | twoWeeklyDriving
  /-- Annex I, Part B(3): record sheets, vehicle unit and driver card data, printouts. -/
  | recordsAndData
  /-- Annex I, Part B(4): average weekly working time, breaks and night work (Directive
      2002/15, Arts. 4, 5 and 7). -/
  | averageWorkingTime
  /-- Annex I, Part B(5): accommodation costs and organisation of drivers' work
      (Regulation 561/2006, Art. 8(8) and (8a)). -/
  | accommodationAndReturn
  deriving DecidableEq, Repr

/-- Annex I, Part A: roadside points (Art. 4(3)). -/
def partA : List Item :=
  [.drivingAndRest, .authorisedSpeed, .momentarySpeeds, .equipmentFunctioning,
    .manipulationDevices, .extendedWeeklyWorkingTime]

/-- Annex I, Part B: points checked at premises in addition to Part A (Art. 6(2)). -/
def partB : List Item :=
  [.weeklyRestAndDriving, .twoWeeklyDriving, .recordsAndData, .averageWorkingTime,
    .accommodationAndReturn]

/-- Art. 4(3) and Art. 6(2): the points covered by a check at a given place. -/
def itemsFor : CheckPlace → List Item
  | .roadside => partA
  | _ => partA ++ partB

/-- Arts. 4(3) and 6(2): every roadside point is also checked at premises. -/
theorem roadside_items_at_premises (i : Item) (h : i ∈ itemsFor .roadside) (pl : CheckPlace) :
    i ∈ itemsFor pl := by
  cases pl with
  | roadside => exact h
  | undertakingPremises => exact List.mem_append_left _ h
  | authorityPremises => exact List.mem_append_left _ h

/-- Annex I, Part A(2): vehicle categories N3 and M3 (Directive 2007/46). -/
inductive VehicleCategory where
  | n3
  | m3
  deriving DecidableEq, Repr

/-- Annex I, Part A(2): authorised speed, 90 km/h for N3 and 105 km/h for M3. -/
def authorisedSpeedKmh : VehicleCategory → Nat
  | .n3 => 90
  | .m3 => 105

/-- Annex I, Part A(2): an exceedance is a period of more than one minute above the authorised
    speed. -/
def speedExceedance (c : VehicleCategory) (speedKmh seconds : Nat) : Bool :=
  decide (authorisedSpeedKmh c < speedKmh) && decide (60 < seconds)

/-- Annex I, Part A(3): momentary speeds are checked over no more than the previous 24 hours. -/
def momentarySpeedWindowHours : Nat := 24

/-- Annex I, Part A(6): the extended maximum weekly working time of 60 hours of Art. 4(a) of
    Directive 2002/15, in minutes (reused from that module). -/
def extendedWeeklyWorkingTime : Nat := RoadTransportWorkingTime.weeklyMaximum

/-- Annex I, Part A(6): the reused figure is 60 hours. -/
theorem extendedWeeklyWorkingTime_eq : extendedWeeklyWorkingTime = 60 * 60 := rfl

/-- Annex II: standard equipment for enforcement units. -/
inductive Equipment where
  /-- Annex II(1): downloading and analysing digital tachograph data. -/
  | digitalDownload
  /-- Annex II(2): checking tachograph sheets. -/
  | sheetCheck
  /-- Annex II(3): digital signature verification and speed profile software. -/
  | signatureAndSpeedProfile
  deriving DecidableEq, Repr

/-- Annex II, Arts. 4(5)(b) and 6(3)(b): the equipment every enforcement unit has. -/
def standardEquipment : List Equipment := [.digitalDownload, .sheetCheck, .signatureAndSpeedProfile]

/-! ## Concerted checks (Art. 5) -/

/-- Art. 5: a concerted check. -/
structure ConcertedCheck where
  /-- Number of Member States taking part, each in its own territory. -/
  memberStates : Nat
  /-- Carried out at the same time. -/
  simultaneous : Bool
  /-- A roadside check (true) or a check at premises. -/
  roadside : Bool
  deriving DecidableEq, Repr

/-- Art. 5, second paragraph: a concerted roadside check counts if at least two Member States
    carry it out at the same time. -/
def ConcertedCheck.counts (c : ConcertedCheck) : Bool :=
  decide (2 ≤ c.memberStates) && c.simultaneous && c.roadside

/-- Art. 5, first paragraph: at least six concerted roadside checks per year. -/
def minConcertedChecks : Nat := 6

/-- Art. 5: the concerted roadside checks of a year meet the minimum. -/
def concertedOk (cs : List ConcertedCheck) : Bool :=
  decide (minConcertedChecks ≤ (cs.filter ConcertedCheck.counts).length)

/-- Art. 5: further concerted checks never break compliance. -/
theorem concertedOk_append (cs more : List ConcertedCheck) (h : concertedOk cs = true) :
    concertedOk (cs ++ more) = true := by
  simp only [concertedOk, decide_eq_true_eq, List.filter_append, List.length_append] at h ⊢
  omega

/-- Art. 5: a check by a single Member State is not a concerted check. -/
theorem single_state_not_concerted (s r : Bool) : ConcertedCheck.counts ⟨1, s, r⟩ = false := by
  simp [ConcertedCheck.counts]

/-! ## Intracommunity liaison (Art. 7) -/

/-- Art. 7(1): the tasks of the designated liaison body. -/
inductive LiaisonTask where
  /-- Art. 7(1)(a): coordination of concerted checks under Art. 5. -/
  | coordinateConcerted
  /-- Art. 7(1)(b): forwarding the biennial statistics. -/
  | forwardStatistics
  /-- Art. 7(1)(c): assistance under Art. 4(6). -/
  | assistance
  /-- Art. 7(1)(d): exchange of information under Art. 8. -/
  | exchangeInformation
  deriving DecidableEq, Repr

/-- Art. 7(1): all tasks of the liaison body. -/
def liaisonTasks : List LiaisonTask :=
  [.coordinateConcerted, .forwardStatistics, .assistance, .exchangeInformation]

/-! ## Exchange of information (Art. 8) -/

/-- Art. 8(1)(a): periodic exchange at least once every six months. -/
def periodicExchangeDue (last : Date) : Date := last.addMonths 6

/-- Art. 8(1)(a): the next periodic exchange is in time. -/
def periodicExchangeOk (last next : Date) : Bool := decide (next ≤ periodicExchangeDue last)

/-- Art. 8(2), first subparagraph: the default reply period, 25 working days. -/
def standardReplyDays : Nat := 25

/-- Art. 8(2), first subparagraph: urgent cases or simple consultation of registers, three
    working days. -/
def urgentReplyDays : Nat := 3

/-- Art. 8(2), second and third subparagraphs: notice that a request is insufficiently reasoned,
    or that complying is difficult or impossible, within ten working days. -/
def noticeDays : Nat := 10

/-- Art. 8(2): the kind of request. -/
inductive RequestKind where
  /-- A reasoned request in an individual case (Art. 8(1)(b)). -/
  | standard
  /-- An urgent case. -/
  | urgent
  /-- A request requiring only a simple consultation of registers, such as risk rating
      registers. -/
  | simpleRegister
  deriving DecidableEq, Repr

/-- Art. 8(2): the reply period in working days; a mutually agreed limit applies only if
    shorter. -/
def replyDays (k : RequestKind) (agreed : Option Nat) : Nat :=
  let base := match k with
    | .standard => standardReplyDays
    | .urgent => urgentReplyDays
    | .simpleRegister => urgentReplyDays
  match agreed with
  | some a => min a base
  | none => base

/-- Art. 8(2): last day (day number) to reply, counted in working days of the requested Member
    State (`hol`) from the day after receipt. -/
def replyDeadline (hol : List Date) (receipt : Date) (k : RequestKind) (agreed : Option Nat) :
    Nat :=
  addWorkingDays hol receipt.toDays (replyDays k agreed)

/-- Art. 8(2), second and third subparagraphs: last day (day number) for the notice of
    insufficient reasoning or of difficulty. -/
def noticeDeadline (hol : List Date) (receipt : Date) : Nat :=
  addWorkingDays hol receipt.toDays noticeDays

/-- Helper for Art. 8(2): no reply period exceeds 25 working days. -/
theorem replyDays_le (k : RequestKind) (a : Option Nat) : replyDays k a ≤ standardReplyDays := by
  cases k <;> cases a <;> simp [replyDays, standardReplyDays, urgentReplyDays] <;> omega

/-- Helper for Art. 8(2): urgent and register replies take at most three working days. -/
theorem replyDays_urgent_le (k : RequestKind) (hk : k ≠ .standard) (a : Option Nat) :
    replyDays k a ≤ urgentReplyDays := by
  cases k <;> cases a <;> simp_all [replyDays, urgentReplyDays] <;> omega

/-- Art. 8(2): the deadlines are ordered: urgent reply, then notice, then the 25-day reply. -/
theorem deadlines_ordered (hol : List Date) (r : Date) (k : RequestKind) (hk : k ≠ .standard)
    (a : Option Nat) :
    replyDeadline hol r k a ≤ noticeDeadline hol r ∧
      noticeDeadline hol r ≤ replyDeadline hol r .standard none := by
  constructor
  · apply addWorkingDays_mono
    have := replyDays_urgent_le k hk a
    simp only [urgentReplyDays, noticeDays] at *
    omega
  · apply addWorkingDays_mono
    simp [replyDays, standardReplyDays, noticeDays]

/-- Art. 8(2): a mutually agreed limit never ends after the 25-working-day deadline. -/
theorem agreed_le_standard (hol : List Date) (r : Date) (a : Option Nat) :
    replyDeadline hol r .standard a ≤ replyDeadline hol r .standard none :=
  addWorkingDays_mono hol _ (replyDays_le .standard a)

/-- Art. 8(2): the 25-working-day deadline is at least 25 calendar days after receipt. -/
theorem standard_after_receipt (hol : List Date) (r : Date) :
    r.toDays + 25 ≤ replyDeadline hol r .standard none :=
  le_addWorkingDays hol _ _

/-- Art. 8(2), second subparagraph: the requested Member State may reject a request it notified
    in time as insufficiently reasoned, if the requesting Member State cannot substantiate it. -/
def mayReject (insufficientlyReasoned notifiedInTime substantiated : Bool) : Bool :=
  insufficientlyReasoned && notifiedInTime && !substantiated

/-- Art. 8(2), fourth subparagraph: persistent delays are reported to the Commission. -/
def informCommission (persistentDelays : Bool) : Bool := persistentDelays

/-- Art. 8(3): the channel of an exchange. -/
inductive Channel where
  /-- The Internal Market Information System (Regulation 1024/2012). -/
  | imi
  /-- Direct consultation of national electronic registers (Art. 16(5) Reg 1071/2009). -/
  | nationalRegister
  /-- Any other channel. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8(3): exchanges go through IMI, save direct consultation of national registers. -/
def Channel.allowed : Channel → Bool
  | .other => false
  | _ => true

/-! ## Seriousness of infringements (Art. 9(3) and Annex III) -/

/-- Art. 9(3) and Annex III: the levels of seriousness. -/
inductive Seriousness where
  /-- MI. -/
  | minor
  /-- SI. -/
  | serious
  /-- VSI. -/
  | verySerious
  /-- MSI: serious risk of death or serious personal injury (Art. 9(3)). -/
  | mostSerious
  deriving DecidableEq, Repr

/-- Annex III: numeric rank of a level, minor 1 to most serious 4. -/
def Seriousness.rank : Seriousness → Nat
  | .minor => 1
  | .serious => 2
  | .verySerious => 3
  | .mostSerious => 4

/-- Annex III: rank of an optional level, 0 for no infringement. -/
def rankOpt : Option Seriousness → Nat
  | none => 0
  | some s => s.rank

/-- Helper for Annex III: ranks are at most 4. -/
theorem rankOpt_le_four (o : Option Seriousness) : rankOpt o ≤ 4 := by
  cases o with
  | none => decide
  | some s => cases s <;> decide

/-- Annex III: the thresholds of a banded group of rows; the level is that of the highest
    threshold reached. A group without a minor row repeats the serious threshold. -/
structure Bands where
  /-- Lowest value of the MI row. -/
  minor : Nat
  /-- Lowest value of the SI row. -/
  serious : Nat
  /-- Lowest value of the VSI row. -/
  verySerious : Nat
  /-- Lowest value of the MSI row, if the group has one. -/
  mostSerious : Option Nat
  deriving DecidableEq, Repr

/-- Annex III: level from the minor, serious and very serious thresholds. -/
def Bands.grade3 (b : Bands) (x : Nat) : Option Seriousness :=
  if b.verySerious ≤ x then some .verySerious
  else if b.serious ≤ x then some .serious
  else if b.minor ≤ x then some .minor
  else none

/-- Annex III: level of a value; the most serious row prevails where rows overlap. -/
def Bands.grade (b : Bands) (x : Nat) : Option Seriousness :=
  match b.mostSerious with
  | some t => if t ≤ x then some .mostSerious else b.grade3 x
  | none => b.grade3 x

/-- Helper for Annex III: three-level grading is monotone. -/
theorem Bands.grade3_mono (b : Bands) {x y : Nat} (hxy : x ≤ y) :
    rankOpt (b.grade3 x) ≤ rankOpt (b.grade3 y) := by
  unfold Bands.grade3
  repeat' split
  all_goals first | decide | (exfalso; omega)

/-- Annex III: a larger excess or shortfall is never less serious. Because the rows are tested
    from the most serious down, this holds whatever the thresholds. -/
theorem Bands.grade_mono (b : Bands) {x y : Nat} (hxy : x ≤ y) :
    rankOpt (b.grade x) ≤ rankOpt (b.grade y) := by
  unfold Bands.grade
  cases hm : b.mostSerious with
  | none => exact b.grade3_mono hxy
  | some t =>
    simp only []
    by_cases hx : t ≤ x
    · have hy : t ≤ y := Nat.le_trans hx hxy
      simp [hx, hy]
    · by_cases hy : t ≤ y
      · simp only [hx, hy, ↓reduceIte]
        exact rankOpt_le_four _
      · simp only [hx, hy, ↓reduceIte]
        exact b.grade3_mono hxy

/-- Annex III: the thresholds of a group are ordered (a sanity check on the data: each row
    starts where the less serious one ends). -/
def Bands.ordered (b : Bands) : Bool :=
  decide (b.minor ≤ b.serious) && decide (b.serious ≤ b.verySerious) &&
    (match b.mostSerious with
     | some t => decide (b.verySerious ≤ t)
     | none => true)

/-- Annex III, B1 to B4: daily driving time (minutes) where the extension to 10 hours is not
    allowed: above 9h MI, from 10h SI, from 11h VSI, from 13h30 (9h plus 50 %) MSI. -/
def dailyNoExtBands : Bands := ⟨541, 600, 660, some 810⟩

/-- Annex III, B5 to B8: daily driving time (minutes) where the extension is allowed: above 10h
    MI, from 11h SI, from 12h VSI, from 15h (10h plus 50 %) MSI. -/
def dailyExtBands : Bands := ⟨601, 660, 720, some 900⟩

/-- Annex III, B9 to B12: weekly driving time (minutes): above 56h MI, from 60h SI, from 65h VSI,
    from 70h (56h plus 25 %) MSI. -/
def weeklyBands : Bands := ⟨3361, 3600, 3900, some 4200⟩

/-- Annex III, B13 to B16: driving in two consecutive weeks (minutes): above 90h MI, from 100h
    SI, from 105h VSI, from 112h30 (90h plus 25 %) MSI. -/
def fortnightBands : Bands := ⟨5401, 6000, 6300, some 6750⟩

/-- Annex III, C1 to C3: uninterrupted driving before the break (minutes): above 4h30 MI, from
    5h SI, from 6h VSI. -/
def breakBands : Bands := ⟨271, 300, 360, none⟩

/-- Annex III, D1 to D3: shortfall (minutes) against the 11-hour daily rest where a reduced rest
    is not allowed: rest from 10h MI, from 8h30 SI, below 8h30 VSI. -/
def regularDailyRestBands : Bands := ⟨1, 61, 151, none⟩

/-- Annex III, D4 to D12: shortfall (minutes) against 9 hours (reduced daily rest, second part
    of a split rest, multi-manning rest): rest from 8h MI, from 7h SI, below 7h VSI. -/
def nineHourRestBands : Bands := ⟨1, 61, 121, none⟩

/-- Annex III, D13 to D15: shortfall (minutes) against the 24-hour reduced weekly rest: rest from
    22h MI, from 20h SI, below 20h VSI. -/
def reducedWeeklyRestBands : Bands := ⟨1, 121, 241, none⟩

/-- Annex III, D16 to D18: shortfall (minutes) against the 45-hour weekly rest where a reduced
    weekly rest is not allowed: rest from 42h MI, from 36h SI, below 36h VSI. -/
def regularWeeklyRestBands : Bands := ⟨1, 181, 541, none⟩

/-- Annex III, D19 to D21 and E1 to E3: excess (minutes) beyond the 6 (or, under the derogation
    of Art. 8(6a), 12) consecutive 24-hour periods: below 3h MI, from 3h SI, from 12h VSI. -/
def lateWeeklyRestBands : Bands := ⟨1, 180, 720, none⟩

/-- Annex III, E4 to E6: shortfall (minutes) against 69 hours of weekly rest after 12
    consecutive 24-hour periods: above 67h MI, above 65h SI, 65h or less VSI. -/
def twelveDayRestBands : Bands := ⟨1, 120, 240, none⟩

/-- Annex III, E7 and E8: night driving (22:00 to 6:00, single-manned) before the break
    (minutes): above 3h SI, from 4h30 VSI; no minor row. -/
def nightDrivingBands : Bands := ⟨181, 181, 270, none⟩

/-- Annex III: all the bands above are ordered. -/
theorem bands_ordered :
    dailyNoExtBands.ordered ∧ dailyExtBands.ordered ∧ weeklyBands.ordered ∧
      fortnightBands.ordered ∧ breakBands.ordered ∧ regularDailyRestBands.ordered ∧
      nineHourRestBands.ordered ∧ reducedWeeklyRestBands.ordered ∧
      regularWeeklyRestBands.ordered ∧ lateWeeklyRestBands.ordered ∧
      twelveDayRestBands.ordered ∧ nightDrivingBands.ordered := by decide

/-- Annex III, B1 to B16 and C1: the thresholds derive from the limits of Regulation 561/2006
    (Arts. 6 and 7), and the MSI rows are those limits plus 50 % (daily) or 25 % (weekly and
    fortnightly). -/
theorem driving_bands_from_limits :
    dailyNoExtBands.minor = DrivingTime.dailyDrivingLimit + 1 ∧
    dailyNoExtBands.mostSerious =
      some (DrivingTime.dailyDrivingLimit + DrivingTime.dailyDrivingLimit / 2) ∧
    dailyExtBands.minor = DrivingTime.extendedDailyDrivingLimit + 1 ∧
    dailyExtBands.mostSerious =
      some (DrivingTime.extendedDailyDrivingLimit + DrivingTime.extendedDailyDrivingLimit / 2) ∧
    weeklyBands.minor = DrivingTime.weeklyDrivingLimit + 1 ∧
    weeklyBands.mostSerious =
      some (DrivingTime.weeklyDrivingLimit + DrivingTime.weeklyDrivingLimit / 4) ∧
    fortnightBands.minor = DrivingTime.fortnightlyDrivingLimit + 1 ∧
    fortnightBands.mostSerious =
      some (DrivingTime.fortnightlyDrivingLimit + DrivingTime.fortnightlyDrivingLimit / 4) ∧
    breakBands.minor = DrivingTime.drivingPeriodLimit + 1 := by decide

/-- Annex III, D and E groups: the rests measured against are those of Regulation 561/2006: 11h
    and 9h daily, 24h and 45h weekly, 69h after 12 days (45h plus 24h), and the 6 and 12
    consecutive 24-hour periods. -/
theorem rest_bands_from_limits :
    DrivingTime.regularDailyRest = 660 ∧ DrivingTime.reducedDailyRest = 540 ∧
    DrivingTime.reducedWeeklyRest = 1440 ∧ DrivingTime.regularWeeklyRest = 2700 ∧
    DrivingTime.regularWeeklyRest + DrivingTime.reducedWeeklyRest = 69 * 60 ∧
    DrivingTime.weeklyRestDeadline = 6 * 1440 ∧ DrivingTime.twelveDayDeadline = 12 * 1440 := by
  decide

/-- Annex III, B1 to B8: level of a daily driving time in minutes. -/
def dailyDrivingSeriousness (extensionAllowed : Bool) (minutes : Nat) : Option Seriousness :=
  (if extensionAllowed then dailyExtBands else dailyNoExtBands).grade minutes

/-- Annex III, D1 to D12: the kind of daily rest taken. -/
inductive DailyRestKind where
  /-- D1 to D3: a regular daily rest where reduction is not allowed (11 hours). -/
  | regular
  /-- D4 to D6: a reduced daily rest (9 hours). -/
  | reduced
  /-- D7 to D9: the second part of a split daily rest, after 3 hours (9 hours). -/
  | splitSecondPart
  /-- D10 to D12: multi-manning (9 hours within 30 hours). -/
  | multiManning
  deriving DecidableEq, Repr

/-- Annex III, D1 to D12: level of an insufficient daily rest of `minutes`. -/
def dailyRestSeriousness (k : DailyRestKind) (minutes : Nat) : Option Seriousness :=
  match k with
  | .regular => regularDailyRestBands.grade (DrivingTime.regularDailyRest - minutes)
  | _ => nineHourRestBands.grade (DrivingTime.reducedDailyRest - minutes)

/-- Annex III, D13 to D18: level of an insufficient weekly rest of `minutes`. -/
def weeklyRestSeriousness (reducedAllowed : Bool) (minutes : Nat) : Option Seriousness :=
  if reducedAllowed then reducedWeeklyRestBands.grade (DrivingTime.reducedWeeklyRest - minutes)
  else regularWeeklyRestBands.grade (DrivingTime.regularWeeklyRest - minutes)

/-- Annex III, D19 to D21 and E1 to E3: level of a weekly rest started `excess` minutes after the
    end of the 6 (or 12) consecutive 24-hour periods. -/
def lateWeeklyRestSeriousness (excess : Nat) : Option Seriousness :=
  lateWeeklyRestBands.grade excess

/-- Annex III, E4 to E6: level of the weekly rest of `minutes` taken after 12 consecutive 24-hour
    periods. -/
def twelveDayRestSeriousness (minutes : Nat) : Option Seriousness :=
  twelveDayRestBands.grade (DrivingTime.regularWeeklyRest + DrivingTime.reducedWeeklyRest - minutes)

/-- Annex III, E7 and E8: level of night driving of `minutes` before the break under the
    12-day derogation; no infringement if the vehicle is multi-manned. -/
def nightDrivingSeriousness (multiManned : Bool) (minutes : Nat) : Option Seriousness :=
  if multiManned then none else nightDrivingBands.grade minutes

/-- Annex III: the rows that are not banded, with their level. -/
inductive Code where
  /-- A1, Art. 5(1) Reg 561/2006: minimum ages for conductors. -/
  | a1
  /-- D22, Art. 8(6b): no compensation for two consecutive reduced weekly rests. -/
  | d22
  /-- D23, Art. 8(8): regular weekly rest, or weekly rest over 45h, taken in the vehicle. -/
  | d23
  /-- D24, Art. 8(8): the employer not covering accommodation costs outside the vehicle. -/
  | d24
  /-- F1, Art. 8(8a): work not organised so that drivers can return home or to the centre. -/
  | f1
  /-- F2, Art. 10(1): pay linked to distance, speed or goods carried. -/
  | f2
  /-- F3, Art. 10(2): no or improper organisation of, or instructions on, drivers' work. -/
  | f3
  /-- G1, Arts. 3 and 22 Reg 165/2014: no type-approved tachograph installed and used. -/
  | g1
  /-- H1, Art. 23(1): tachograph not inspected by an approved workshop. -/
  | h1
  /-- H2, Art. 27: holding or using more than one own driver card. -/
  | h2
  /-- H3, Art. 27: falsified driver card. -/
  | h3
  /-- H4, Art. 27: driver card of which the driver is not the holder. -/
  | h4
  /-- H5, Art. 27: driver card obtained by false declarations or forged documents. -/
  | h5
  /-- H6, Art. 32(1): tachograph not correctly functioning. -/
  | h6
  /-- H7, Arts. 32(1) and 33(1): tachograph improperly used. -/
  | h7
  /-- H8, Art. 32(3): fraudulent device able to modify records. -/
  | h8
  /-- H9, Art. 32(3): falsifying, concealing, suppressing or destroying data. -/
  | h9
  /-- H10, Art. 33(2): undertaking not keeping record sheets, printouts and downloaded data. -/
  | h10
  /-- H11, Art. 33(2): data not available for at least a year. -/
  | h11
  /-- H12, Art. 34(1): incorrect use of record sheets or driver card. -/
  | h12
  /-- H13, Art. 34(1): unauthorised withdrawal of record sheets or driver card. -/
  | h13
  /-- H14, Art. 34(1): record sheet or card used beyond its period and data lost. -/
  | h14
  /-- H15, Art. 34(2): dirty or damaged sheets or card, data not legible. -/
  | h15
  /-- H16, Art. 34(3): no manual input when required. -/
  | h16
  /-- H17, Art. 34(4): wrong record sheet or card slot (multi-manning). -/
  | h17
  /-- H18, Art. 34(5): incorrect use of the switch mechanism. -/
  | h18
  /-- I1, Art. 34(5)(b)(v): ferry or train sign. -/
  | i1
  /-- I2, Art. 34(6): required information not entered on the record sheet. -/
  | i2
  /-- I3, Art. 34(7): symbols of the countries whose borders were crossed missing. -/
  | i3
  /-- I4, Art. 34(7): symbols of the countries of start and end of the day missing. -/
  | i4
  /-- I5, Art. 36: refusing to be checked. -/
  | i5
  /-- I6, Art. 36: unable to produce the records of the current day and previous 56 days (28
      until 30 December 2024). -/
  | i6
  /-- I7, Art. 36: unable to produce the driver card held. -/
  | i7
  /-- J1, Arts. 37(1) and 22(1): tachograph not repaired by an approved fitter or workshop. -/
  | j1
  /-- J2, Art. 37(2): required information not marked while the tachograph malfunctions. -/
  | j2
  deriving DecidableEq, Repr

/-- Annex III: section 1 (Regulation 561/2006) or section 2 (Regulation 165/2014). -/
def Code.annexSection : Code → Nat
  | .a1 | .d22 | .d23 | .d24 | .f1 | .f2 | .f3 => 1
  | _ => 2

/-- Annex III: the level of each non-banded row, as in the table. -/
def Code.seriousness : Code → Seriousness
  | .a1 => .serious
  | .d22 => .verySerious
  | .d23 => .verySerious
  | .d24 => .serious
  | .f1 | .f2 | .f3 => .verySerious
  | .g1 => .mostSerious
  | .h3 | .h4 | .h5 | .h8 | .h9 => .mostSerious
  | .h17 => .serious
  | .i1 | .i3 | .i4 => .serious
  | _ => .verySerious

/-- Annex III: every non-banded row. -/
def allCodes : List Code :=
  [.a1, .d22, .d23, .d24, .f1, .f2, .f3, .g1, .h1, .h2, .h3, .h4, .h5, .h6, .h7, .h8, .h9,
    .h10, .h11, .h12, .h13, .h14, .h15, .h16, .h17, .h18, .i1, .i2, .i3, .i4, .i5, .i6, .i7,
    .j1, .j2]

/-- Annex III: the list of non-banded rows is complete. -/
theorem allCodes_complete (c : Code) : c ∈ allCodes := by
  cases c <;> decide

/-- Annex III, section 2: no tachograph infringement is minor (the section has no MI column). -/
theorem tachograph_never_minor (c : Code) (h : c.annexSection = 2) : c.seriousness ≠ .minor := by
  revert h; cases c <;> decide

/-- Annex III: a driving-time infringement found by the Regulation 561/2006 module, with its
    level where the module records the magnitude the annex needs; `none` otherwise. -/
def classify (extensionAllowed : Bool) : DrivingTime.Infringement → Option Seriousness
  | .dailyDriving _ m => dailyDrivingSeriousness extensionAllowed m
  | .weeklyDriving _ m => weeklyBands.grade m
  | .fortnightlyDriving _ m => fortnightBands.grade m
  | .noBreak _ m => breakBands.grade m
  | .weeklyRestInVehicle _ => some Code.d23.seriousness
  | .noReturnHome _ => some Code.f1.seriousness
  | _ => none

/-! ## Risk rating and targeted checks (Arts. 6(1), 9) -/

/-- Art. 9(1): risk score of an undertaking, the sum of per-level weights over the infringements
    found (the common formula of the implementing act is not modelled). -/
def riskScore (w : Seriousness → Nat) (found : List Seriousness) : Nat := (found.map w).sum

/-- Art. 9(1): the score of two periods of findings adds up. -/
theorem riskScore_append (w : Seriousness → Nat) (a b : List Seriousness) :
    riskScore w (a ++ b) = riskScore w a + riskScore w b := by
  simp [riskScore, List.map_append, List.sum_append]

/-- Art. 9(1): further infringements never lower the risk score. -/
theorem riskScore_mono (w : Seriousness → Nat) (a b : List Seriousness) :
    riskScore w a ≤ riskScore w (a ++ b) := by
  rw [riskScore_append]; exact Nat.le_add_right _ _

/-- Art. 9(2): an undertaking with a high risk rating is checked more closely and more often. -/
def highRisk (threshold score : Nat) : Bool := decide (threshold ≤ score)

/-- Art. 9(2): once high risk, further infringements keep the undertaking high risk. -/
theorem highRisk_stays (w : Seriousness → Nat) (t : Nat) (a b : List Seriousness)
    (h : highRisk t (riskScore w a) = true) : highRisk t (riskScore w (a ++ b)) = true := by
  simp only [highRisk, decide_eq_true_eq] at h ⊢
  exact Nat.le_trans h (riskScore_mono w a b)

/-- Art. 6(1): a check at premises is also required where at least one serious infringement
    (SI, VSI or MSI) was detected at the roadside. -/
def premisesCheckRequired (found : List Seriousness) : Bool :=
  found.any (fun s => decide (Seriousness.serious.rank ≤ s.rank))

/-- Art. 6(1): minor infringements alone do not trigger a premises check. -/
theorem minor_only_no_trigger (n : Nat) :
    premisesCheckRequired (List.replicate n .minor) = false := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [premisesCheckRequired, List.replicate_succ, List.any_cons] at ih ⊢
    simp [Seriousness.rank]

/-- Art. 6(1): adding a serious infringement always triggers a premises check. -/
theorem serious_triggers (found : List Seriousness) (s : Seriousness)
    (hs : Seriousness.serious.rank ≤ s.rank) : premisesCheckRequired (s :: found) = true := by
  simp [premisesCheckRequired, hs]

/-- Art. 9(4) and (5): the risk rating data is accessible to all national control authorities and,
    through the registers of Art. 16 of Regulation 1071/2009, to other Member States. -/
def riskDataAccessible (national viaRegisters : Bool) : Bool := national && viaRegisters

/-! ## Best practice (Art. 11) and delegated acts (Art. 15a) -/

/-- Art. 11(2): joint training programmes at least once per year. -/
def minTrainingPerYear : Nat := 1

/-- Art. 11(2): staff exchanges of the liaison bodies at least once per year. -/
def minStaffExchangesPerYear : Nat := 1

/-- Art. 15a(2): start of the delegation (Directive 2020/1057). -/
def delegationStart : Date := ⟨2020, 8, 1⟩

/-- Art. 15a(2): end of the `k`-th five-year period (from 0), tacit extensions assumed. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 15a(2): the Commission's report is due nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 15a(2): last day for the Parliament or the Council to oppose the extension. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 15a(6): end of the objection period, two months from notification, extendable by two
    months. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 15a(2): the first period ends on 1 August 2025 and the second on 1 August 2030. -/
theorem delegation_periods :
    delegationPeriodEnd 0 = ⟨2025, 8, 1⟩ ∧ delegationPeriodEnd 1 = ⟨2030, 8, 1⟩ := by decide

/-- Art. 15a(2): report, then opposition deadline, then end of period, for the first two
    periods. -/
theorem delegation_dates_ordered :
    delegationReportDue 0 < oppositionDeadline 0 ∧ oppositionDeadline 0 < delegationPeriodEnd 0 ∧
      delegationReportDue 1 < oppositionDeadline 1 ∧
      oppositionDeadline 1 < delegationPeriodEnd 1 := by decide

/-! ### Art. 12 of 32006L0022: committee procedure -/

/-- Art. 12(1) of 32006L0022: the Commission is assisted by the Committee established by Article 42(1) of Regulation (EU) No 165/2014, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art12Committee : String := "the Committee established by Article 42(1) of Regulation (EU) No 165/2014"

/-- Art. 12(2) of 32006L0022: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art12ExaminationProcedure : Bool := true

/-- Art. 12(2) of 32006L0022: where the committee delivers no opinion, the Commission does not adopt the draft (third subparagraph of Art. 5(4) of Regulation 182/2011). -/
def art12NoOpinionBars : Bool := true

end EuLaw.Social.RoadTransportEnforcement

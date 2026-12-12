import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.DrivingTime

/-!
# Regulation (EU) No 165/2014: tachographs in road transport

Source: Regulation (EU) No 165/2014 of the European Parliament and of the Council of 4 February
2014 on tachographs in road transport, OJ L 60, 28.2.2014, p. 1,
ELI <http://data.europa.eu/eli/reg/2014/165/oj>, CELEX 32014R0165.
Version used: the consolidated text 02014R0165-20241231, retrieved from CELLAR on 11 December
2026 (<http://publications.europa.eu/resource/celex/02014R0165-20241231>), which incorporates
Regulation (EU) 2020/1054 (M1, Mobility Package I) and Regulation (EU) 2024/1230 (M2, which only
replaces Art. 24(5) on the publication of lists of approved workshops). No later amendment is
recorded by CELLAR. The original text of Art. 36 (CELEX 32014R0165) and Art. 3 of Regulation
2020/1054 (point (12) of its Art. 2, the 56 days, applies from 31 December 2024) were read on
CELLAR in this run, as was Art. 2 of Commission Implementing Regulation (EU) 2021/1228 (OJ L 273,
30.7.2021, p. 1: entry into force on the twentieth day following publication, application from
21 August 2023), the "detailed provisions referred to in the second paragraph of Article 11".

This Regulation records what Regulation (EC) No 561/2006 regulates: the activities recorded
(Art. 34(5)(b)) are `DrivingTime.Activity`, and the position records of Art. 8 are computed from
a `DrivingTime` log with `DrivingTime.totalDriving`.

Checked figures and rules:
* Art. 1(1): the Regulation sets requirements for the construction, installation, use, testing
  and control of tachographs to verify compliance with Regulation 561/2006 and other acts.
* Art. 2(2)(g), (h): an analogue tachograph uses a record sheet, a digital one a tachograph card.
* Art. 3(1): tachographs are installed and used in vehicles registered in a Member State used for
  the carriage of passengers or goods by road and to which Regulation 561/2006 applies. Art. 3(2):
  Member States may exempt the vehicles in Art. 13(1) and (3) of 561/2006 (among them the 100 km
  radius derogations); Art. 3(3): and transport operations under Art. 14(1) or (2) of 561/2006.
  Art. 3(5): national transport, Member States may require tachographs in other vehicles.
  Through Art. 3(1), Art. 2(1)(aa) of 561/2006 (inserted by 2020/1054) brings in, from 1 July
  2026, goods vehicles over 2,5 tonnes in international transport or cabotage.
* Art. 3(4): vehicles operating in a Member State other than their Member State of registration
  with an analogue tachograph or a digital tachograph under Annex IB to Regulation 3821/85 (the
  three versions until 30 September 2011, from 1 October 2011 and from 1 October 2012) are fitted
  with a smart tachograph no later than three years from the end of the year of entry into force
  of the detailed provisions of the second paragraph of Art. 11. Art. 3(4a): for smart tachographs
  under Annex IC to Implementing Regulation 2016/799 (version 1), no later than four years after
  that entry into force.
* Art. 8(1): positions recorded at the start and end of the daily working period, every three
  hours of accumulated driving time, at each border crossing and at loading or unloading; the
  border crossing and loading or unloading records apply to vehicles first registered more than
  two years after the entry into force of the detailed provisions of the second paragraph of
  Art. 11 (version 2).
* Art. 22(5): a removed or broken seal is replaced at the latest within seven days.
* Art. 23(1): periodic inspections by approved workshops at least every two years. Art. 23(4):
  inspection reports kept for at least two years.
* Art. 26(1): driver card issued within one month of the request and all documentation.
  Art. 26(4): a temporary non-renewable card valid for at most 185 days. Art. 26(5): the authority
  checks that the applicant does not already hold a valid card. Art. 26(6): a driver card is not
  valid for more than five years.
* Art. 27: the card is personal; a driver holds no more than one valid card, uses only his own,
  and does not use a defective or expired card.
* Art. 29(4): on damage, malfunction, loss or theft the driver applies for a replacement within
  seven calendar days; the authority supplies it within eight working days. Art. 29(5): the driver
  may drive without a card for at most 15 calendar days (longer if needed to return to base).
* Art. 33(2): undertakings keep record sheets and printouts for at least a year after their use.
* Art. 34(3): time away from the vehicle (other work, availability, breaks and rest) is entered
  manually; Art. 34(5)(b): the signs for driving, other work, availability, breaks and rest, and
  ferry or train. Art. 34(6)(f), (7): the country symbol after a border crossing, for digital
  tachographs from 2 February 2022, not needed where the tachograph records location under Art. 8.
* Art. 35(2): with a damaged, malfunctioning, lost or stolen card, a printout at the start and
  at the end of the journey.
* Art. 36: on request the driver produces the records of the current day and the preceding
  56 days (28 days before 31 December 2024: "previous 28 days" in the original text).

Not modelled: type-approval (Arts. 12 to 21), workshops (Arts. 24, 25), remote early detection
(Art. 9) and the ITS interface (Art. 10), data protection (Art. 7), Art. 28 (renewal, 15 working
days before expiry), enforcement and sanctions (Arts. 38 to 45), the 36-month date of Art. 8(1)
third subparagraph, which depends on Implementing Regulation 2016/799 not read in this run.

No judgment of the Court of Justice is relied on.

## Assumptions

* The detailed provisions of the second paragraph of Art. 11 are Implementing Regulation
  2021/1228, in force on 19 August 2021 (twentieth day after publication on 30 July 2021).
* Art. 3(4): "three years from the end of the year" ends on 31 December of the third following
  year, here 31 December 2024; the vehicle must be refitted by the end of that day.
* Art. 3(4a): "no later than four years after" entry into force is read as ending on the day
  before the fourth anniversary (18 August 2025), counting the day of entry into force as the
  first day. The other reading (19 August 2025) changes no theorem below.
* Art. 8(1): "registered more than two years after" is read as first registration from the second
  anniversary (19 August 2023); version 2 equipment is only available from 21 August 2023, the
  date of application of 2021/1228. Version 2 is identified with the `smartV2` generation.
* Art. 3: whether the vehicle is in the scope of Regulation 561/2006 apart from Art. 2(1)(aa), is
  excluded by Art. 3 of 561/2006, or falls under its Arts. 13 and 14 are inputs.
* Art. 23(1), 23(4), 26(6), 33(2): periods in months and years use `Date.addMonths` (Reg 1182/71
  convention); Art. 29(4), (5) and 22(5) periods in days use `Date.addDays`, without moving a last
  day falling on a holiday, as the text speaks of calendar days.
* Art. 36: "the current day and the preceding N days" is the set of days `d` with
  `d ≤ check ≤ d + N`; the applicable N is that of the day of the check.
-/

namespace EuLaw.Social.Tachographs

open EuLaw.Time
open EuLaw.Social.DrivingTime (Activity Interval totalDriving)

/-! ## Key dates (Arts. 3, 8, 11, 34 and 36) -/

/-- Art. 11, second paragraph: publication of Implementing Regulation 2021/1228 (OJ L 273). -/
def detailedProvisionsPublished : Date := ⟨2021, 7, 30⟩

/-- Art. 11, second paragraph: entry into force of the detailed provisions (twentieth day). -/
def detailedProvisionsInForce : Date :=
  Institutions.OfficialJournal.entryIntoForce detailedProvisionsPublished none

/-- Art. 3(4): three years from the end of the year of entry into force of the detailed
provisions. -/
def art3_4Deadline : Date := ⟨detailedProvisionsInForce.year + 3, 12, 31⟩

/-- Art. 3(4a): four years after entry into force of the detailed provisions, last day included
(day before the fourth anniversary; see Assumptions). -/
def art3_4aDeadline : Date :=
  Date.ofDays ((detailedProvisionsInForce.addMonths 48).toDays - 1)

/-- Art. 8(1), fourth subparagraph: first registrations from which border crossings and loading
or unloading are recorded (second anniversary of the detailed provisions). -/
def version2RegistrationFrom : Date := detailedProvisionsInForce.addMonths 24

/-- Art. 3(1) with Art. 2(1)(aa) of Regulation 561/2006 as amended by 2020/1054: light goods
vehicles in international transport are in scope from 1 July 2026. -/
def lightVehiclesFrom : Date := ⟨2026, 7, 1⟩

/-- Art. 3(1) with Art. 2(1)(aa) of Regulation 561/2006: the mass threshold, in kilograms. -/
def lightVehicleMassKg : Nat := 2500

/-- Art. 34(7), second subparagraph: manual border entries on digital tachographs from 2 February
2022. -/
def manualBorderEntryFrom : Date := ⟨2022, 2, 2⟩

/-- Art. 36 as amended by 2020/1054 (its Art. 3): the 56 days apply from 31 December 2024. -/
def lookBackChange : Date := ⟨2024, 12, 31⟩

/-! ## Tachograph generations (Art. 2(2), Art. 3(4), (4a)) -/

/-- Art. 2(2)(g), (h) and Art. 3(4), (4a): the generations of tachograph. -/
inductive Generation where
  /-- Art. 2(2)(g) and Art. 3(4)(a): analogue tachograph with record sheets. -/
  | analogue
  /-- Art. 3(4)(b): digital, Annex IB to Reg 3821/85 applicable until 30 September 2011. -/
  | digitalUntil2011
  /-- Art. 3(4)(c): digital, Annex IB applicable from 1 October 2011. -/
  | digitalFrom2011
  /-- Art. 3(4)(d): digital, Annex IB applicable from 1 October 2012. -/
  | digitalFrom2012
  /-- Art. 3(4a): smart tachograph, Annex IC to Implementing Regulation 2016/799 (version 1). -/
  | smartV1
  /-- Art. 8(1), fourth subparagraph: smart tachograph version 2 (Implementing Regulation
  2021/1228). -/
  | smartV2
  deriving DecidableEq, Repr

/-- Art. 2(2)(g): an analogue tachograph uses record sheets, all others tachograph cards. -/
def Generation.usesRecordSheets : Generation → Bool
  | .analogue => true
  | _ => false

/-- Art. 8: smart tachographs record positions. -/
def Generation.isSmart : Generation → Bool
  | .smartV1 | .smartV2 => true
  | _ => false

/-- Art. 3(4) and (4a): the date by which a vehicle with this tachograph operating outside its
Member State of registration must have a (version 2) smart tachograph; `none` for version 2. -/
def retrofitDeadline : Generation → Option Date
  | .analogue | .digitalUntil2011 | .digitalFrom2011 | .digitalFrom2012 => some art3_4Deadline
  | .smartV1 => some art3_4aDeadline
  | .smartV2 => none

/-! ## Scope (Art. 3) -/

/-- Art. 3: the facts about a vehicle that decide whether a tachograph is required. -/
structure Vehicle where
  /-- Art. 3(1): registered in a Member State. -/
  registeredInMS : Bool := true
  /-- Art. 3(1): used for the carriage of passengers or goods by road. -/
  carriage : Bool := true
  /-- Art. 3(1): in scope of Regulation 561/2006 under its Art. 2(1)(a) or (b) (input). -/
  in561Core : Bool := true
  /-- Art. 3(1): excluded by Art. 3 of Regulation 561/2006 (input). -/
  excluded561 : Bool := false
  /-- Art. 3(1) with Art. 2(1)(aa) of 561/2006: international goods transport or cabotage. -/
  internationalGoods : Bool := false
  /-- Art. 3(1) with Art. 2(1)(aa) of 561/2006: maximum permissible mass with trailer, in kg. -/
  massKg : Nat := 0
  /-- Art. 3(2): the vehicle falls under Art. 13(1) or (3) of 561/2006 (for example the 100 km
  radius derogations). -/
  art13Vehicle : Bool := false
  /-- Art. 3(3): the operation has an exception under Art. 14(1) or (2) of 561/2006. -/
  art14Exception : Bool := false
  /-- Art. 3(2), (3): the Member State has used the option to exempt. -/
  memberStateExempts : Bool := false
  /-- Art. 3(5): a Member State requires a tachograph in national transport. -/
  nationalRequirement : Bool := false
  /-- Art. 3(4), (4a): operates in a Member State other than its Member State of registration. -/
  operatesAbroad : Bool := false
  /-- Art. 3(4), (4a): the tachograph fitted, if any. -/
  fitted : Option Generation := none
  deriving Repr

/-- Art. 3(1): Regulation 561/2006 applies on day `d`, including its Art. 2(1)(aa) from 1 July
2026. -/
def Vehicle.in561 (v : Vehicle) (d : Date) : Bool :=
  !v.excluded561 &&
    (v.in561Core ||
      (decide (lightVehiclesFrom ≤ d) && v.internationalGoods && decide (lightVehicleMassKg < v.massKg)))

/-- Art. 3(2), (3): the Member State has exempted the vehicle or operation. -/
def Vehicle.exempted (v : Vehicle) : Bool :=
  v.memberStateExempts && (v.art13Vehicle || v.art14Exception)

/-- Art. 3(1), (2), (3) and (5): a tachograph must be installed and used on day `d`. -/
def tachographRequired (v : Vehicle) (d : Date) : Bool :=
  v.registeredInMS && v.carriage && ((v.in561 d && !v.exempted) || v.nationalRequirement)

/-- Art. 3(4), (4a): on day `d` the vehicle operates abroad after the retrofit deadline of its
tachograph. -/
def retrofitOverdue (v : Vehicle) (d : Date) : Bool :=
  tachographRequired v d && v.operatesAbroad &&
    match v.fitted with
    | some g =>
      match retrofitDeadline g with
      | some dl => decide (dl < d)
      | none => false
    | none => false

/-- Art. 3(1): a tachograph is required but none is fitted. -/
def missingTachograph (v : Vehicle) (d : Date) : Bool :=
  tachographRequired v d && v.fitted.isNone

/-! ## Position records (Art. 8) -/

/-- Art. 8(1): a position every three hours (180 minutes) of accumulated driving time. -/
def positionInterval : Nat := 180

/-- Art. 8(1): positions recorded in a daily working period with `m` minutes of driving,
`borders` border crossings and `loads` loading or unloading operations. Start and end are always
recorded; the border and load records are for version 2 only (fourth subparagraph). -/
def positionPoints (g : Generation) (m borders loads : Nat) : Nat :=
  if g.isSmart then
    2 + m / positionInterval + (if g = .smartV2 then borders + loads else 0)
  else 0

/-- Art. 8(1): the positions recorded over a `DrivingTime` log of one daily working period. -/
def positionsRecorded (g : Generation) (log : List Interval) (borders loads : Nat) : Nat :=
  positionPoints g (totalDriving log) borders loads

/-- Art. 34(6)(f), (7): the driver must enter the country symbol after a border crossing on day
`d` (always on an analogue record sheet; on a digital tachograph from 2 February 2022 unless it
records location automatically, which version 2 does under Art. 8). -/
def manualBorderEntry (g : Generation) (d : Date) : Bool :=
  match g with
  | .analogue => true
  | .smartV2 => false
  | _ => decide (manualBorderEntryFrom ≤ d)

/-! ## Installation and inspection (Arts. 22, 23) -/

/-- Art. 23(1): the latest date of the next periodic inspection, two years after the last one. -/
def inspectionDue (last : Date) : Date := last.addMonths 24

/-- Art. 23(1): from the installation (or a first inspection) `last`, each later inspection in
the list comes at most two years after the previous one, and `now` is within two years of the
last one. -/
def inspectionsOk : Date → List Date → Date → Bool
  | last, [], now => decide (now ≤ inspectionDue last)
  | last, next :: rest, now => decide (next ≤ inspectionDue last) && inspectionsOk next rest now

/-- Art. 23(4): inspection reports are retained at least until two years after they were made. -/
def reportRetainedUntil (made : Date) : Date := made.addMonths 24

/-- Art. 22(5): a removed or broken seal is replaced at the latest seven days after removal. -/
def sealReplacementDeadline (removed : Date) : Date := removed.addDays 7

/-! ## Driver cards (Arts. 26, 27, 29) -/

/-- Art. 26(6): maximum validity of a driver card, in months (five years). -/
def cardValidityMonths : Nat := 60

/-- Art. 26(4): maximum validity of a temporary driver card, in days. -/
def temporaryCardDays : Nat := 185

/-- Arts. 26 and 27: a driver card. -/
structure DriverCard where
  /-- Art. 27(1): the card is personal; the holder. -/
  holder : Nat
  issued : Date
  expiry : Date
  /-- Art. 26(4): temporary, non-renewable card. -/
  temporary : Bool := false
  /-- Art. 27(2): defective card. -/
  defective : Bool := false
  deriving DecidableEq, Repr

/-- Art. 26(4), (6): the validity period stays within the maximum. -/
def DriverCard.validityOk (c : DriverCard) : Bool :=
  if c.temporary then decide (c.expiry.toDays ≤ c.issued.toDays + temporaryCardDays)
  else decide (c.expiry ≤ c.issued.addMonths cardValidityMonths)

/-- Art. 27(2): the card is valid on day `d` (issued, not expired, not defective). -/
def DriverCard.validOn (c : DriverCard) (d : Date) : Bool :=
  !c.defective && decide (c.issued ≤ d) && decide (d ≤ c.expiry)

/-- Art. 27(2): the valid cards of a driver on day `d`. -/
def validCards (cs : List DriverCard) (driver : Nat) (d : Date) : List DriverCard :=
  cs.filter (fun c => c.holder == driver && c.validOn d)

/-- Art. 26(5): the authority may issue a card only if the applicant holds no valid card. -/
def mayIssue (cs : List DriverCard) (driver : Nat) (d : Date) : Bool :=
  (validCards cs driver d).isEmpty

/-- Art. 27(2): a driver holds no more than one valid driver card. -/
def oneValidCard (cs : List DriverCard) (driver : Nat) (d : Date) : Bool :=
  (validCards cs driver d).length ≤ 1

/-- Art. 27: the driver may use card `c` on day `d` only if it is his own and valid. -/
def mayUse (c : DriverCard) (driver : Nat) (d : Date) : Bool :=
  c.holder == driver && c.validOn d

/-- Art. 26(1): the card is issued within one month of the complete request. -/
def issueDeadline (request : Date) : Date := request.addMonths 1

/-- Art. 29(4): application for a replacement within seven calendar days. -/
def replacementApplicationDeadline (event : Date) : Date := event.addDays 7

/-- Art. 29(4): the authority supplies the replacement within eight working days. -/
def replacementSupplyWorkingDays : Nat := 8

/-- Art. 29(5): last day of driving without a card (15 calendar days), save the return to base. -/
def driveWithoutCardUntil (event : Date) : Date := event.addDays 15

/-- Art. 35(2): journey with a damaged, malfunctioning, lost or stolen card: printouts at the start
and at the end of the journey, with the driver's identification and signature (inputs). -/
def cardFailureJourneyOk (startPrintout endPrintout : Bool) : Bool := startPrintout && endPrintout

/-! ## Use and records (Arts. 33, 34, 36) -/

/-- Art. 34(5)(b): the signs of the tachograph. -/
inductive Sign where
  /-- Art. 34(5)(b)(i). -/
  | driving
  /-- Art. 34(5)(b)(ii). -/
  | otherWork
  /-- Art. 34(5)(b)(iii). -/
  | availability
  /-- Art. 34(5)(b)(iv): breaks, rest, annual leave or sick leave. -/
  | breakOrRest
  deriving DecidableEq, Repr

/-- Art. 34(5)(b): the sign under which a Regulation 561/2006 activity is recorded. -/
def Sign.ofActivity : Activity → Sign
  | .driving => .driving
  | .otherWork => .otherWork
  | .availability => .availability
  | .rest => .breakOrRest

/-- Art. 34(3): periods away from the vehicle that are entered manually (points (ii) to (iv) of
Art. 34(5)(b)); driving is never a manual entry. -/
def manualEntryPermitted (a : Activity) : Bool := Sign.ofActivity a != .driving

/-- Art. 34(1): on every day of driving the driver uses a record sheet or driver card. -/
def dailyUseOk (drove used : Bool) : Bool := !drove || used

/-- Art. 33(2): record sheets and printouts are kept at least until a year after their use. -/
def retentionUntil (used : Date) : Date := used.addMonths 12

/-- Art. 33(2): kept until `kept`, long enough. -/
def retentionOk (used kept : Date) : Bool := decide (retentionUntil used ≤ kept)

/-- Art. 36: the number of preceding days covered on a check on day `check`. -/
def lookBack (check : Date) : Nat := if check < lookBackChange then 28 else 56

/-- Art. 36(1)(i), (iii) and 36(2)(ii), (iii): the record of day `record` must be produced on a
check on day `check` (the current day and the preceding `lookBack` days). -/
def mustProduce (check record : Date) : Bool :=
  decide (record ≤ check) && decide (check.toDays ≤ record.toDays + lookBack check)

/-- Art. 36(1)(ii) and 36(2)(i): the driver card must be produced (with an analogue tachograph only
if one is held). -/
def mustProduceCard (g : Generation) (holdsCard : Bool) : Bool :=
  if g.usesRecordSheets then holdsCard else true

/-! ## Theorems -/

/-- Art. 11, second paragraph: the detailed provisions entered into force on 19 August 2021. -/
theorem detailedProvisionsInForce_eq : detailedProvisionsInForce = ⟨2021, 8, 19⟩ := by decide

/-- Art. 3(4): the retrofit deadline for analogue and digital tachographs is 31 December 2024. -/
theorem art3_4Deadline_eq : art3_4Deadline = ⟨2024, 12, 31⟩ := by decide

/-- Art. 3(4a): the retrofit deadline for version 1 smart tachographs is 18 August 2025. -/
theorem art3_4aDeadline_eq : art3_4aDeadline = ⟨2025, 8, 18⟩ := by decide

/-- Art. 8(1): version 2 records from first registrations on 19 August 2023. -/
theorem version2RegistrationFrom_eq : version2RegistrationFrom = ⟨2023, 8, 19⟩ := by
  rw [version2RegistrationFrom, detailedProvisionsInForce_eq]; decide

/-- Art. 3(4), (4a) and Art. 3(1) with 561/2006 Art. 2(1)(aa): the deadlines are ordered:
analogue and digital, then smart version 1, then light goods vehicles. -/
theorem retrofit_deadlines_ordered :
    art3_4Deadline < art3_4aDeadline ∧ art3_4aDeadline < lightVehiclesFrom := by decide

/-- Art. 3(4), (4a): the version 2 border records (Art. 8(1)) come before both retrofit
deadlines. -/
theorem version2_before_retrofit : version2RegistrationFrom < art3_4Deadline := by decide

/-- Art. 3(4), (4a): a vehicle that does not operate abroad is never overdue for retrofit. -/
theorem retrofit_domestic (v : Vehicle) (d : Date) (h : v.operatesAbroad = false) :
    retrofitOverdue v d = false := by
  simp [retrofitOverdue, h]

/-- Art. 3(4), (4a): a version 2 smart tachograph is never overdue for retrofit. -/
theorem retrofit_smartV2 (v : Vehicle) (d : Date) (h : v.fitted = some .smartV2) :
    retrofitOverdue v d = false := by
  simp [retrofitOverdue, h, retrofitDeadline]

/-- Art. 3(1), (2), (3): an exempted vehicle needs a tachograph only under Art. 3(5). -/
theorem exempted_not_required (v : Vehicle) (d : Date) (h : v.exempted = true)
    (hn : v.nationalRequirement = false) : tachographRequired v d = false := by
  simp [tachographRequired, h, hn]

/-- Art. 3(1) with 561/2006 Art. 2(1)(aa): before 1 July 2026 a light goods vehicle outside the
core scope of 561/2006 needs no tachograph unless required nationally (Art. 3(5)). -/
theorem light_before_2026 (v : Vehicle) (d : Date) (hc : v.in561Core = false)
    (hn : v.nationalRequirement = false) (hd : d < lightVehiclesFrom) :
    tachographRequired v d = false := by
  have : ¬ (lightVehiclesFrom ≤ d) := fun h' => absurd (Nat.lt_of_lt_of_le hd h') (Nat.lt_irrefl _)
  simp [tachographRequired, Vehicle.in561, hc, hn, this]

/-- Art. 3(1) with 561/2006 Art. 2(1)(aa): from 1 July 2026 a non-exempted goods vehicle over
2,5 t in international transport needs a tachograph. -/
theorem light_from_2026 (v : Vehicle) (d : Date) (hr : v.registeredInMS = true)
    (hcar : v.carriage = true) (hx : v.excluded561 = false) (hi : v.internationalGoods = true)
    (hm : lightVehicleMassKg < v.massKg) (he : v.exempted = false) (hd : lightVehiclesFrom ≤ d) :
    tachographRequired v d = true := by
  simp [tachographRequired, Vehicle.in561, hr, hcar, hx, hi, hm, he, hd]

/-- Art. 8(1): more accumulated driving never gives fewer position records. -/
theorem positionPoints_mono (g : Generation) {m₁ m₂ : Nat} (h : m₁ ≤ m₂) (b l : Nat) :
    positionPoints g m₁ b l ≤ positionPoints g m₂ b l := by
  unfold positionPoints positionInterval
  split
  · have : m₁ / 180 ≤ m₂ / 180 := Nat.div_le_div_right h
    omega
  · exact Nat.le_refl _

/-- Art. 8(1): a smart tachograph records at least the start and end of the working period plus
one position per full three hours of driving. -/
theorem positionPoints_lower (g : Generation) (hg : g.isSmart = true) (m b l : Nat) :
    2 + m / 180 ≤ positionPoints g m b l := by
  unfold positionPoints positionInterval
  simp only [hg, ite_true]
  omega

/-- Art. 8(1), fourth subparagraph (counterexample to "every smart tachograph records border
crossings"): a version 1 smart tachograph records the same positions whatever the crossings. -/
theorem smartV1_ignores_borders (m b l : Nat) :
    positionPoints .smartV1 m b l = positionPoints .smartV1 m 0 0 := by
  simp [positionPoints, Generation.isSmart]

/-- Art. 23(1): in a compliant inspection history the first inspection comes at most two years
after the starting date. -/
theorem inspection_interval {a b : Date} {rest : List Date} {now : Date}
    (h : inspectionsOk a (b :: rest) now = true) : b ≤ inspectionDue a := by
  simp only [inspectionsOk, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

/-- Art. 23(1): a history compliant on day `now` was compliant on every earlier day. -/
theorem inspectionsOk_earlier (a : Date) (l : List Date) {now now' : Date} (hle : now' ≤ now)
    (h : inspectionsOk a l now = true) : inspectionsOk a l now' = true := by
  induction l generalizing a with
  | nil =>
    simp only [inspectionsOk, decide_eq_true_eq] at h ⊢
    exact Nat.le_trans hle h
  | cons b rest ih =>
    simp only [inspectionsOk, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
    exact ⟨h.1, ih b h.2⟩

/-- Art. 23(1) (counterexample): "every two years" is not a fixed 730 days; across a leap day it
is 731 days. -/
theorem two_years_not_730 :
    (inspectionDue ⟨2023, 3, 1⟩).toDays = (⟨2023, 3, 1⟩ : Date).toDays + 731 := by decide

/-- Art. 26(5) and 27(2): issuing a card when the authority may issue keeps the driver at one
valid card. -/
theorem issue_keeps_one (cs : List DriverCard) (c : DriverCard) (driver : Nat) (d : Date)
    (h : mayIssue cs driver d = true) : oneValidCard (c :: cs) driver d = true := by
  unfold mayIssue at h
  unfold oneValidCard
  have h0 : validCards cs driver d = [] := List.isEmpty_iff.mp h
  unfold validCards at h0 ⊢
  rw [List.filter_cons]
  split <;> simp [h0]

/-- Art. 27: a driver may never use another driver's card. -/
theorem mayUse_own (c : DriverCard) (driver : Nat) (d : Date) (h : mayUse c driver d = true) :
    c.holder = driver := by
  simp only [mayUse, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1

/-- Art. 27(2): a defective card may never be used. -/
theorem defective_unusable (c : DriverCard) (driver : Nat) (d : Date) (h : c.defective = true) :
    mayUse c driver d = false := by
  simp [mayUse, DriverCard.validOn, h]

/-- Art. 29(4), (5): the replacement application is due before the 15 days of driving without a
card run out. -/
theorem application_before_limit (e : Date) :
    replacementApplicationDeadline e < driveWithoutCardUntil e := by
  show (e.addDays 7).toDays < (e.addDays 15).toDays
  simp only [Date.addDays, (Date.ofDays_spec _).2]
  omega

/-- Art. 34(3): driving is never entered manually. -/
theorem no_manual_driving : manualEntryPermitted .driving = false := by decide

/-- Art. 36: before 31 December 2024 the look-back was 28 days. -/
theorem lookBack_before (d : Date) (h : d < lookBackChange) : lookBack d = 28 := by
  simp [lookBack, h]

/-- Art. 36 as amended by 2020/1054: from 31 December 2024 the look-back is 56 days. -/
theorem lookBack_from (d : Date) (h : lookBackChange ≤ d) : lookBack d = 56 := by
  have : ¬ d < lookBackChange := fun h' => absurd (Nat.lt_of_lt_of_le h' h) (Nat.lt_irrefl _)
  simp [lookBack, this]

/-- Art. 36: the look-back never decreases over time. -/
theorem lookBack_mono {a b : Date} (h : a ≤ b) : lookBack a ≤ lookBack b := by
  unfold lookBack
  by_cases ha : a < lookBackChange <;> by_cases hb : b < lookBackChange <;> simp [ha, hb]
  exact absurd (Nat.lt_of_le_of_lt h hb) ha

/-- Art. 36: a record that must be produced is never older than 56 days. -/
theorem mustProduce_bound (check record : Date) (h : mustProduce check record = true) :
    check.toDays ≤ record.toDays + 56 := by
  unfold mustProduce at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  have : lookBack check ≤ 56 := by unfold lookBack; split <;> omega
  omega

/-- Art. 36 (counterexample to continuity): a record of 20 November 2024 need not be produced on a
check on 30 December 2024, but must be produced on 31 December 2024. -/
theorem lookBack_jump :
    mustProduce ⟨2024, 12, 30⟩ ⟨2024, 11, 20⟩ = false ∧
      mustProduce ⟨2024, 12, 31⟩ ⟨2024, 11, 20⟩ = true := by decide

/-- Arts. 3, 26, 27 and 36 (non-vacuity witness): a heavy goods vehicle needs a tachograph, its
driver holds one valid five-year card, and a record of eight weeks before a 2026 check is
required. -/
theorem witness :
    tachographRequired { fitted := some .smartV2 } ⟨2026, 3, 2⟩ = true ∧
      (DriverCard.validityOk ⟨1, ⟨2024, 1, 15⟩, ⟨2029, 1, 14⟩, false, false⟩) = true ∧
      mayUse ⟨1, ⟨2024, 1, 15⟩, ⟨2029, 1, 14⟩, false, false⟩ 1 ⟨2026, 3, 2⟩ = true ∧
      mustProduce ⟨2026, 3, 2⟩ ⟨2026, 1, 5⟩ = true := by decide

/-! ### Art. 47 of 32014R0165: repeal -/

/-- Art. 47 of 32014R0165: Regulation (EEC) No 3821/85 is repealed. -/
def art47Repealed : String := "Regulation (EEC) No 3821/85"

end EuLaw.Social.Tachographs

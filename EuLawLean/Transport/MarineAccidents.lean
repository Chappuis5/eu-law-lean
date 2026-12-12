import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.ShipPollution

/-!
# Directive 2009/18/EC: investigation of accidents in the maritime transport sector

Source: Directive 2009/18/EC of the European Parliament and of the Council of 23 April 2009
establishing the fundamental principles governing the investigation of accidents in the maritime
transport sector and amending Council Directive 1999/35/EC and Directive 2002/59/EC of the
European Parliament and of the Council, OJ L 131, 28.5.2009, p. 114,
ELI <http://data.europa.eu/eli/dir/2009/18/oj>, CELEX 32009L0018.

Version used: the consolidated text 02009L0018-20241226, retrieved from CELLAR, which includes
Directive (EU) 2024/3017 of 27 November 2024 (OJ L, 2024/3017, 6.12.2024,
ELI <http://data.europa.eu/eli/dir/2024/3017/oj>), the amending Directive of the maritime safety
package. CELLAR records no later amending act. The OJ text of Directive 2024/3017 was read on
CELLAR in this run for its final provisions: Art. 2(1), transposition by 27 June 2027; Art. 3,
Commission Regulation (EU) No 1286/2011 (common methodology) repealed with effect from
27 June 2027; Art. 4, entry into force on the twentieth day following publication, that is
26 December 2024. The original 2009 text (CELEX 32009L0018) was also read in this run, for the
rules that Directive 2024/3017 replaced: Art. 2(2)(d) (fishing vessels under 15 metres excluded),
Art. 5(2) (preliminary assessment of serious casualties), Art. 5(5) (start within two months),
Art. 14(1) and (2) (simplified report, interim report for any casualty). Both texts are modelled,
selected by `Version`.

## Checked figures and rules

* Art. 2(1): marine casualties and incidents that (a) involve ships flying a Member State flag,
  (b) occur within Member States' territorial sea and internal waters as defined in UNCLOS, or
  (c) involve other substantial interests of the Member States. Art. 2(2): not casualties
  involving only (a) ships of war, troop ships and other State ships used only on government
  non-commercial service; (b) ships not propelled by mechanical means, wooden ships of primitive
  build, pleasure yachts and pleasure craft not engaged in trade, unless crewed and carrying more
  than 12 passengers for commercial purposes; (c) inland waterway vessels operating in inland
  waterways; (e) fixed offshore drilling units. Point (d), fishing vessels of less than 15 metres,
  was deleted by Directive 2024/3017 (Art. 1(2)).
* Art. 3(3): "marine casualty", "very serious marine casualty", "marine incident" follow the IMO
  Casualty Investigation Code. Art. 3(10): length of a fishing vessel as in Regulation
  (EU) 2017/1130. Art. 3(11): a fatal injury results in death within 30 days of the accident.
  The original Art. 3(3) also defined "serious casualty" (Circular MSC-MEPC.3/Circ.3); the
  amended text no longer uses that category.
* Art. 5(1): a safety investigation after any very serious marine casualty (a) involving a ship
  flying the flag of the Member State, (b) in its territorial sea and internal waters, or (c)
  involving its substantial interest. Art. 5(2): for a fishing vessel of less than 15 metres, a
  preliminary assessment without delay and no later than two months after the very serious
  casualty; reasons for not investigating recorded and notified within the same two months.
  Art. 5(4): for any other casualty or incident, the authority decides. Art. 5(8): a safety
  investigation starts without delay and no later than two months after the occurrence.
  Original Art. 5(2): preliminary assessment for serious casualties (no time limit); Art. 5(5):
  start "as promptly as is practicable", no later than two months after the occurrence.
* Art. 7(2): each Member State remains responsible until the lead investigating State is agreed.
  Art. 7(4): for a ro-ro passenger ship or high-speed passenger craft, the procedure is launched
  by the coastal Member State, or, in other waters, by the last Member State visited.
* Art. 8(1): impartial, independent and permanent authority, independent in its organisation,
  legal structure and decision-making of any party whose interests could conflict with its task.
* Art. 9(1): records (a) to (h) not made available for other purposes unless the competent
  authority finds an overriding public interest; Art. 9(2): VDR and S-VDR recordings only if
  anonymised or disclosed under secure procedures.
* Art. 11(1): activities free of charge between Member States involved; Art. 11(2): reimbursement
  agreed when a non-involved Member State assists.
* Art. 12(3): where a substantially interested third country leads an investigation conducted in
  accordance with the IMO Code and the Member State does not conduct a parallel one, Art. 14 does
  not apply to it.
* Art. 14(1): a concise report may be published where the investigation does not concern a very
  serious marine casualty, or where the findings have no prevention potential (either suffices).
  The original text allowed a simplified report only where both conditions held (and also
  excluded serious casualties). Art. 14(2): every effort to publish within 12 months of the
  casualty; if, for a very serious casualty, the final report cannot be produced in time, an
  interim report within 12 months. The original text required the interim report for any
  casualty.
* Art. 17(2a): every marine casualty and incident notified to EMCIP; for fishing vessels of less
  than 15 metres only very serious casualties.
* Art. 20(2): delegation from 26 December 2024 for an indeterminate period. Art. 20(6):
  objection period of two months, extended by two months.
* Art. 23: Commission report by 27 June 2032. Art. 25(1): transposition by 17 June 2011.
  Art. 26: entry into force on the 20th day following publication on 28 May 2009, that is
  17 June 2009.

## Case law (operative part read on CELLAR in this run)

* C-257/19 Commission v Ireland (judgment of 9 July 2020): by failing to provide for an
  investigative body independent in its organisation and decision-making of any party whose
  interests could conflict with its task, Ireland failed to fulfil its obligations under
  Art. 8(1). See `Authority.compliant` and `c257_19`.

Pending proposals were not checked against their text; none is modelled.

## Not modelled

Art. 1 (purpose, no inference of liability), Art. 4 (status of investigations), Art. 5(3), (5)
to (7) and (9) (assessment criteria, arrangements, IMO guidelines, port workers, unlawful acts),
Art. 6 (notification without delay), Art. 7(1), (1a) and (3) (single investigation, assistance,
delegation), Art. 8(2) to (8), Art. 10 (permanent cooperation framework), Art. 13 (preservation
of evidence), Art. 14(3) and (4), Art. 15 (recommendations), Art. 16 (early alert), Art. 17(1) to
(5) other than (2a), Art. 17a, Art. 18, Art. 19, Art. 20(3) to (5), Art. 20a, Arts. 21, 22, 24,
27, Annexes I and II.

## Assumptions

1. Version (`versionBinding`): Directive 2024/3017 is in force from 26 December 2024 but Member
   States must comply by 27 June 2027 (its Art. 2(1)); the amended obligations are treated as
   binding from that date, the original ones before it.
2. Art. 2(2): "involving only" means every ship involved falls within an exclusion. A casualty
   recorded with no ship is not excluded. A ship owned or operated by a Member State and not used
   only on government non-commercial service is a merchant ship. An inland waterway vessel is
   excluded only while operating in inland waterways.
3. Art. 2(2)(b): "are or will be crewed and carrying more than 12 passengers for commercial
   purposes" is a pair of inputs (crewed, commercial passengers), current or intended.
4. Art. 5(2) (amended): "in the case of a fishing vessel of less than 15 metres" applies where at
   least one such vessel is involved and every other ship involved is such a vessel or excluded
   under Art. 2(2); if any other ship is involved, Art. 5(1) applies in full.
5. Art. 5(1) and (2): very serious, serious (original text only), other casualty and incident
   are exclusive inputs; the IMO Code definitions are not modelled.
6. Periods in months (Arts. 5(2), 5(8), 14(2), 20(6)) end on the same date in the later month,
   clipped to the month end (`Date.addMonths`), counted from the date of the casualty. The
   extended Art. 20(6) period is four months from notification. Reg 1182/71 is not applied.
7. Art. 14(2): "within 12 months" is met by publication on or before the deadline date; the duty
   to publish the final report is a best-efforts duty, so only the interim report duty is checked.
8. Art. 3(11): death on the day of the accident up to 30 days after it, inclusive.
-/

namespace EuLaw.Transport.MarineAccidents

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Versions and dates -/

/-- Art. 2(2), Art. 5 and Art. 14: the text as originally adopted in 2009, or as amended by
    Directive (EU) 2024/3017 (Assumption 1). -/
inductive Version where
  /-- The original 2009 text. -/
  | original
  /-- The text as amended by Directive (EU) 2024/3017. -/
  | amended
  deriving DecidableEq, Repr

/-- Art. 26: publication of the Directive in the Official Journal, OJ L 131, 28.5.2009. -/
def published2009 : Date := ⟨2009, 5, 28⟩

/-- Art. 26: entry into force, the 20th day following publication. -/
def inForce2009 : Date := ⟨2009, 6, 17⟩

/-- Art. 26: the 20th day following 28 May 2009 is 17 June 2009. -/
theorem art26_inForce : entryIntoForce published2009 none = inForce2009 := by decide

/-- Art. 25(1): transposition deadline of the original Directive. -/
def transposition2009 : Date := ⟨2011, 6, 17⟩

/-- Directive 2024/3017, Art. 4: publication in the Official Journal on 6 December 2024. -/
def amendPublished : Date := ⟨2024, 12, 6⟩

/-- Art. 20(2) and Directive 2024/3017, Art. 4: entry into force of the amendments on
    26 December 2024, the start of the delegation of power. -/
def amendInForce : Date := ⟨2024, 12, 26⟩

/-- Art. 20(2): the twentieth day following 6 December 2024 is 26 December 2024. -/
theorem amend_inForce : entryIntoForce amendPublished none = amendInForce := by decide

/-- Directive 2024/3017, Arts. 2(1) and 3: transposition deadline and repeal of Regulation
    (EU) No 1286/2011. -/
def amendTransposition : Date := ⟨2027, 6, 27⟩

/-- Art. 23: the Commission's implementation report is due by 27 June 2032. -/
def reviewReport : Date := ⟨2032, 6, 27⟩

/-- Art. 23: the review report falls five years after the transposition deadline of the
    amendments. -/
theorem review_after_transposition : amendTransposition < reviewReport := by decide

/-- Directive 2024/3017, Art. 2(1) (Assumption 1): the version of Arts. 2, 5 and 14 binding on
    Member States on a date. -/
def versionBinding (d : Date) : Version :=
  if amendTransposition ≤ d then .amended else .original

/-- Directive 2024/3017, Art. 2(1) (Assumption 1): once the amended text binds, it binds on
    every later date. -/
theorem versionBinding_mono {a b : Date} (hab : a ≤ b) (h : versionBinding a = .amended) :
    versionBinding b = .amended := by
  unfold versionBinding at *
  split at h
  · next h1 =>
    have h2 : amendTransposition ≤ b := Nat.le_trans h1 hab
    simp [h2]
  · cases h

/-! ## Month arithmetic -/

/-- Helper for Arts. 5(8) and 14(2): adding more months gives a strictly later calendar key. -/
theorem addMonths_key_lt (d : Date) {m n : Nat} (h : m < n) :
    (d.addMonths m).key < (d.addMonths n).key := by
  have h1 := Nat.min_le_right d.day
    (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
      ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
  have h2 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
  simp only [Date.addMonths, Date.key]
  omega

/-- Helper for Arts. 5(8), 14(2) and 20(6): for a valid date, adding more months gives a strictly
    later date. -/
theorem addMonths_lt {d : Date} (hd : d.Valid) {m n : Nat} (h : m < n) :
    d.addMonths m < d.addMonths n :=
  Date.toDays_lt_of_key_lt (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
    (addMonths_key_lt d h)

/-! ## Art. 3: severity -/

/-- Art. 3(3) (IMO Casualty Investigation Code) and original Art. 3(3): classes of occurrence
    (Assumption 5). -/
inductive Severity where
  /-- Art. 3(3)(b): very serious marine casualty. -/
  | verySerious
  /-- Original Art. 3(3): serious casualty (MSC-MEPC.3/Circ.3); not used by the amended text. -/
  | serious
  /-- Art. 3(3)(a): any other marine casualty. -/
  | otherCasualty
  /-- Art. 3(3)(c): marine incident. -/
  | incident
  deriving DecidableEq, Repr

/-- Art. 3(3)(b): the occurrence is a very serious marine casualty. -/
def Severity.isVerySerious : Severity → Bool
  | .verySerious => true
  | _ => false

/-- Art. 3(11): an injury is fatal if death follows within 30 days of the date of the accident
    (Assumption 8). -/
def fatalInjury (accident death : Date) : Bool :=
  decide (accident.toDays ≤ death.toDays) && decide (death.toDays ≤ accident.toDays + 30)

/-! ## Art. 2: scope -/

/-- Art. 2(2): kinds of ship relevant to the exclusions. -/
inductive ShipKind where
  /-- Any ship not listed below, including State ships used commercially (Assumption 2). -/
  | merchant
  /-- Art. 2(2)(a): ships of war and troop ships. -/
  | warship
  /-- Art. 2(2)(a): other ships owned or operated by a Member State and used only on government
      non-commercial service. -/
  | stateNonCommercial
  /-- Art. 2(2)(b): ships not propelled by mechanical means. -/
  | notMechanicallyPropelled
  /-- Art. 2(2)(b): wooden ships of primitive build. -/
  | primitiveWooden
  /-- Art. 2(2)(b): pleasure yachts and pleasure craft not engaged in trade. -/
  | pleasureNotInTrade
  /-- Art. 2(2)(c): inland waterway vessels. -/
  | inlandWaterway
  /-- Art. 3(10) and former Art. 2(2)(d): fishing vessels. -/
  | fishing
  /-- Art. 2(2)(e): fixed offshore drilling units. -/
  | fixedOffshoreDrillingUnit
  deriving DecidableEq, Repr

/-- Art. 2: a ship involved in a marine casualty or incident. -/
structure Ship where
  /-- Art. 2(2): kind of ship. -/
  kind : ShipKind := .merchant
  /-- Art. 2(1)(a) and Art. 5(1)(a): flies the flag of a Member State. -/
  flagMemberState : Bool := true
  /-- Art. 3(10): length of a fishing vessel, in centimetres. -/
  lengthCm : Nat := 0
  /-- Art. 2(2)(b): is or will be crewed (Assumption 3). -/
  crewed : Bool := false
  /-- Art. 2(2)(b): passengers carried, or to be carried, for commercial purposes. -/
  commercialPassengers : Nat := 0
  /-- Art. 2(2)(c): operating in inland waterways at the time. -/
  inInlandWaterways : Bool := false
  /-- Art. 3(5), (6) and Art. 7(4): ro-ro passenger ship or high-speed passenger craft. -/
  roRoOrHighSpeed : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(2) and Art. 17(2a): a fishing vessel of less than 15 metres in length. -/
def Ship.smallFishing (s : Ship) : Bool :=
  s.kind == .fishing && decide (s.lengthCm < 1500)

/-- Art. 2(2): the ship falls within an exclusion; point (d), small fishing vessels, only in the
    original text (Assumption 2). -/
def Ship.excluded (v : Version) (s : Ship) : Bool :=
  match s.kind with
  | .warship | .stateNonCommercial | .fixedOffshoreDrillingUnit => true
  | .notMechanicallyPropelled | .primitiveWooden | .pleasureNotInTrade =>
    !(s.crewed && decide (s.commercialPassengers > 12))
  | .inlandWaterway => s.inInlandWaterways
  | .fishing =>
    match v with
    | .original => decide (s.lengthCm < 1500)
    | .amended => false
  | .merchant => false

/-- Art. 2(2): every exclusion of the amended text was already an exclusion of the original. -/
theorem excluded_amended_imp_original (s : Ship) (h : s.excluded .amended = true) :
    s.excluded .original = true := by
  cases hk : s.kind <;> simp_all [Ship.excluded]

/-- Art. 2(2)(b): a crewed pleasure craft carrying more than 12 commercial passengers is not
    excluded. -/
theorem pleasure_commercial_not_excluded (v : Version) (s : Ship)
    (hk : s.kind = .pleasureNotInTrade) (hc : s.crewed = true) (hp : 12 < s.commercialPassengers) :
    s.excluded v = false := by
  simp [Ship.excluded, hk, hc, hp]

/-- Art. 2: a marine casualty or incident. -/
structure Casualty where
  /-- Art. 2(2): the ships involved. -/
  ships : List Ship
  /-- Art. 3(3): class of occurrence. -/
  severity : Severity
  /-- Arts. 5(8) and 14(2): date of the marine casualty or incident. -/
  occurred : Date
  /-- Art. 2(1)(b): kind of sea area, reusing the zones of Directive 2005/35/EC. -/
  zone : ShipPollution.Zone := .highSeas
  /-- Art. 2(1)(b): the waters are those of a Member State. -/
  watersOfMemberState : Bool := false
  /-- Art. 2(1)(c): other substantial interests of the Member States are involved. -/
  otherSubstantialInterest : Bool := false
  deriving Repr

/-- Art. 2(1)(b): the occurrence is within a Member State's territorial sea or internal waters. -/
def Casualty.withinMemberStateWaters (c : Casualty) : Bool :=
  c.watersOfMemberState &&
    (match c.zone with
     | .internalWaters | .territorialSea => true
     | _ => false)

/-- Art. 2(1): one of the three connecting factors (flag, waters, substantial interest). -/
def Casualty.connected (c : Casualty) : Bool :=
  c.ships.any (·.flagMemberState) || c.withinMemberStateWaters || c.otherSubstantialInterest

/-- Art. 2(2): the casualty involves only excluded ships (Assumption 2). -/
def Casualty.excludedOnly (v : Version) (c : Casualty) : Bool :=
  !c.ships.isEmpty && c.ships.all (·.excluded v)

/-- Art. 2: the casualty falls within the scope of the Directive. -/
def Casualty.inScope (v : Version) (c : Casualty) : Bool :=
  c.connected && !c.excludedOnly v

/-- Helper for Art. 2(2): if all ships are excluded under the amended text, so they were under
    the original. -/
theorem excludedOnly_amended_imp (c : Casualty) (h : c.excludedOnly .amended = true) :
    c.excludedOnly .original = true := by
  simp only [Casualty.excludedOnly, Bool.and_eq_true, List.all_eq_true] at h ⊢
  exact ⟨h.1, fun s hs => excluded_amended_imp_original s (h.2 s hs)⟩

/-- Art. 2 as amended by Directive 2024/3017: the scope only widened. -/
theorem inScope_original_imp_amended (c : Casualty) (h : c.inScope .original = true) :
    c.inScope .amended = true := by
  have hi := excludedOnly_amended_imp c
  unfold Casualty.inScope at *
  revert hi h
  cases c.connected <;> cases c.excludedOnly .amended <;> cases c.excludedOnly .original <;> simp

/-! ## Art. 5: obligation to investigate -/

/-- Art. 5(2) (amended): the casualty concerns small fishing vessels only (Assumption 4). -/
def Casualty.smallFishingOnly (c : Casualty) : Bool :=
  c.ships.any Ship.smallFishing && c.ships.all (fun s => s.smallFishing || s.excluded .amended)

/-- Art. 5: how the safety investigation authority must treat an occurrence. -/
inductive Treatment where
  /-- Art. 2: outside the scope of the Directive. -/
  | outOfScope
  /-- Art. 5(1): a safety investigation must be carried out. -/
  | mandatory
  /-- Art. 5(2): a preliminary assessment decides whether to investigate. -/
  | preliminaryAssessment
  /-- Art. 5(4) (original Art. 5(2), second subparagraph): the authority decides. -/
  | discretionary
  deriving DecidableEq, Repr

/-- Art. 5(1), (2) and (4), for a casualty within scope; `smallFishing` is
    `Casualty.smallFishingOnly`. -/
def baseTreatment : Version → Severity → Bool → Treatment
  | .original, .verySerious, _ => .mandatory
  | .original, .serious, _ => .preliminaryAssessment
  | .original, _, _ => .discretionary
  | .amended, .verySerious, true => .preliminaryAssessment
  | .amended, .verySerious, false => .mandatory
  | .amended, _, _ => .discretionary

/-- Arts. 2 and 5: the treatment of a casualty under a version of the text. -/
def treatment (v : Version) (c : Casualty) : Treatment :=
  if c.inScope v then baseTreatment v c.severity c.smallFishingOnly else .outOfScope

/-- Helper for Art. 5(1): only a very serious casualty is subject to a mandatory investigation. -/
theorem baseTreatment_mandatory (v : Version) (s : Severity) (b : Bool)
    (h : baseTreatment v s b = .mandatory) : s = .verySerious := by
  cases v <;> cases s <;> cases b <;> simp_all [baseTreatment]

/-- Art. 5(1): a mandatory investigation concerns a very serious marine casualty. -/
theorem mandatory_verySerious (v : Version) (c : Casualty) (h : treatment v c = .mandatory) :
    c.severity = .verySerious := by
  unfold treatment at h
  split at h
  · exact baseTreatment_mandatory _ _ _ h
  · cases h

/-- Arts. 2 and 5: an occurrence out of scope is never subject to any duty. -/
theorem outOfScope_iff (v : Version) (c : Casualty) :
    treatment v c = .outOfScope ↔ c.inScope v = false := by
  unfold treatment
  cases h : c.inScope v
  · simp
  · cases v <;> cases c.severity <;> cases c.smallFishingOnly <;> simp [baseTreatment]

/-- Art. 5(1) (amended): a very serious casualty in scope that does not concern only small
    fishing vessels must be investigated. -/
theorem verySerious_mandatory (c : Casualty) (hs : c.inScope .amended = true)
    (hv : c.severity = .verySerious) (hf : c.smallFishingOnly = false) :
    treatment .amended c = .mandatory := by
  simp [treatment, hs, hv, hf, baseTreatment]

/-- Art. 5(1)(a) to (c): the links of a Member State with the casualty. -/
structure Link where
  /-- Art. 5(1)(a): a ship flying its flag is involved, wherever the casualty occurs. -/
  flagState : Bool := false
  /-- Art. 5(1)(b): the casualty occurs in its territorial sea or internal waters. -/
  coastalState : Bool := false
  /-- Art. 5(1)(c): its substantial interest is involved. -/
  substantialInterest : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(1): the Member State has one of the three links. -/
def Link.any (l : Link) : Bool := l.flagState || l.coastalState || l.substantialInterest

/-- Art. 5(1): the Member State must ensure that a safety investigation is carried out. -/
def mustEnsureInvestigation (v : Version) (c : Casualty) (l : Link) : Bool :=
  decide (treatment v c = .mandatory) && l.any

/-- Art. 5(1)(a): the flag State's duty applies irrespective of the location of the casualty. -/
theorem flagState_duty (v : Version) (c : Casualty) (l : Link)
    (h : treatment v c = .mandatory) (hf : l.flagState = true) :
    mustEnsureInvestigation v c l = true := by
  simp [mustEnsureInvestigation, Link.any, h, hf]

/-! ### Art. 5: deadlines -/

/-- Art. 5(8) (original Art. 5(5)): a safety investigation starts no later than two months
    after the occurrence. -/
def startDeadline (c : Casualty) : Date := c.occurred.addMonths 2

/-- Art. 5(2) (amended): the preliminary assessment, and the recording and notification of the
    reasons for not investigating, no later than two months after the very serious casualty. The
    original Art. 5(2) set no time limit. -/
def preliminaryDeadline : Version → Casualty → Option Date
  | .original, _ => none
  | .amended, c => some (c.occurred.addMonths 2)

/-- Art. 5(8): the investigation started on `start` complies with the time limit. -/
def startedInTime (c : Casualty) (start : Date) : Bool :=
  decide (c.occurred ≤ start) && decide (start ≤ startDeadline c)

/-- Art. 5(2) and (8): the preliminary assessment and the start of an investigation share the
    same two-month limit. -/
theorem preliminary_eq_start (c : Casualty) :
    preliminaryDeadline .amended c = some (startDeadline c) := rfl

/-- Art. 5(8): the start deadline is not before the casualty. -/
theorem occurred_le_startDeadline (c : Casualty) (h : c.occurred.Valid) :
    c.occurred ≤ startDeadline c :=
  Date.toDays_le_addMonths h 2

/-! ## Art. 14: accident reports -/

/-- Art. 14(2): the 12 months from the date of the marine casualty or incident. -/
def reportDeadline (c : Casualty) : Date := c.occurred.addMonths 12

/-- Arts. 5(8) and 14(2): the start deadline falls strictly before the report deadline. -/
theorem startDeadline_lt_reportDeadline (c : Casualty) (h : c.occurred.Valid) :
    startDeadline c < reportDeadline c :=
  addMonths_lt h (by decide)

/-- Arts. 5(2), 5(8) and 14(2): the deadlines are in order: casualty, then assessment and start,
    then report. -/
theorem deadlines_ordered (c : Casualty) (h : c.occurred.Valid) :
    c.occurred ≤ startDeadline c ∧ preliminaryDeadline .amended c = some (startDeadline c) ∧
      startDeadline c < reportDeadline c :=
  ⟨occurred_le_startDeadline c h, rfl, startDeadline_lt_reportDeadline c h⟩

/-- Art. 14(2): a report published on the given date, if any, is published within 12 months
    (Assumption 7). -/
def publishedInTime (c : Casualty) : Option Date → Bool
  | some d => decide (d ≤ reportDeadline c)
  | none => false

/-- Art. 14(2): an interim report is required because the final report is not published within
    12 months; under the amended text only for a very serious casualty. -/
def interimRequired (v : Version) (c : Casualty) (finalOn : Option Date) : Bool :=
  !publishedInTime c finalOn &&
    (match v with
     | .original => true
     | .amended => c.severity.isVerySerious)

/-- Art. 14(2): the interim report duty is met. -/
def art14_2Met (v : Version) (c : Casualty) (finalOn interimOn : Option Date) : Bool :=
  !interimRequired v c finalOn || publishedInTime c interimOn

/-- Art. 14(2) (amended): no interim report is required for a casualty that is not very
    serious. -/
theorem interim_only_verySerious (c : Casualty) (finalOn : Option Date)
    (h : c.severity.isVerySerious = false) : interimRequired .amended c finalOn = false := by
  simp [interimRequired, h]

/-- Art. 14(2): every interim report required by the amended text was required by the
    original. -/
theorem interim_amended_imp_original (c : Casualty) (finalOn : Option Date)
    (h : interimRequired .amended c finalOn = true) : interimRequired .original c finalOn = true := by
  simp only [interimRequired, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, trivial⟩

/-- Art. 14(1), second subparagraph: a concise report may be published (amended: not very
    serious, or no prevention potential); the original allowed a simplified report only where the
    casualty was neither very serious nor serious and the findings had no prevention
    potential. -/
def conciseAllowed : Version → Severity → (preventionPotential : Bool) → Bool
  | .amended, s, p => !s.isVerySerious || !p
  | .original, .verySerious, _ => false
  | .original, .serious, _ => false
  | .original, _, p => !p

/-- Art. 14(1): whenever the original text allowed a simplified report, the amended text allows
    a concise one. -/
theorem concise_original_imp_amended (s : Severity) (p : Bool)
    (h : conciseAllowed .original s p = true) : conciseAllowed .amended s p = true := by
  cases s <;> cases p <;> simp_all [conciseAllowed, Severity.isVerySerious]

/-- Art. 14(1): the converse fails; a very serious casualty whose findings have no prevention
    potential may now get a concise report. -/
theorem concise_amended_wider :
    conciseAllowed .amended .verySerious false = true ∧
      conciseAllowed .original .verySerious false = false := by decide

/-- Art. 12(3): Art. 14 does not apply where a substantially interested third country leads an
    investigation conducted under the IMO Casualty Investigation Code and the Member State does
    not conduct a parallel one. -/
def art14Applies (thirdCountryLeadsUnderCode parallelInvestigation : Bool) : Bool :=
  !thirdCountryLeadsUnderCode || parallelInvestigation

/-! ## Art. 7: leading the investigation -/

/-- Art. 7(4): for a ro-ro passenger ship or high-speed passenger craft, the Member State that
    launches the procedure: the coastal Member State, or else the last Member State visited. -/
def launchingState {α : Type} (coastal : Option α) (lastVisited : α) : α :=
  coastal.getD lastVisited

/-- Art. 7(2) and (4): the Member State responsible pending agreement on the lead investigating
    State is the launching State until `leadAgreed` names another one. -/
def responsibleState {α : Type} (launching : α) (leadAgreed : Option α) : α :=
  leadAgreed.getD launching

/-! ## Art. 8: safety investigation authority -/

/-- Art. 8(1): features of the safety investigation authority. -/
structure Authority where
  /-- Art. 8(1), first subparagraph: impartial. -/
  impartial : Bool
  /-- Art. 8(1), first subparagraph: permanent. -/
  permanent : Bool
  /-- Art. 8(1), first subparagraph: necessary powers, means and qualified investigators. -/
  adequatelyResourced : Bool
  /-- Art. 8(1), third subparagraph: independent in its organisation, legal structure and
      decision-making of any party whose interests could conflict with its task. -/
  independentOfConflictingParties : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1): the authority meets the requirements. -/
def Authority.compliant (a : Authority) : Bool :=
  a.impartial && a.permanent && a.adequatelyResourced && a.independentOfConflictingParties

/-- Art. 8(1), as applied in C-257/19 Commission v Ireland: an authority that is not independent
    of parties whose interests could conflict with its task does not comply. -/
theorem c257_19 (a : Authority) (h : a.independentOfConflictingParties = false) :
    a.compliant = false := by
  simp [Authority.compliant, h]

/-! ## Art. 9: confidentiality -/

/-- Art. 9(1)(a) to (h) and Art. 9(2): protected records. -/
inductive Record where
  /-- Art. 9(1)(a): statements taken by the authority. -/
  | statements
  /-- Art. 9(1)(b): records revealing the identity of witnesses. -/
  | witnessIdentity
  /-- Art. 9(1)(c): particularly sensitive and personal information, including health. -/
  | sensitivePersonal
  /-- Art. 9(1)(d): notes, drafts and opinions of investigators. -/
  | investigatorMaterial
  /-- Art. 9(1)(e): information from investigators of other States, where so requested. -/
  | foreignInvestigatorInfo
  /-- Art. 9(1)(f): drafts of interim, concise or final reports. -/
  | draftReports
  /-- Art. 9(1)(g): communications between persons involved in the operation of the ship. -/
  | shipCommunications
  /-- Art. 9(1)(h): vessel traffic service recordings and transcriptions. -/
  | vtsRecordings
  /-- Art. 9(2): VDR and S-VDR recordings. -/
  | vdrRecordings
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2): a record may be made available for purposes other than the safety
    investigation (for VDR recordings, also other than ship safety). -/
def disclosureAllowed (r : Record) (overridingPublicInterest anonymisedOrSecure : Bool) : Bool :=
  match r with
  | .vdrRecordings => anonymisedOrSecure
  | _ => overridingPublicInterest

/-! ## Art. 11: costs -/

/-- Art. 11: the cost rule for assistance between Member States. -/
inductive CostRule where
  /-- Art. 11(1): free of charge. -/
  | freeOfCharge
  /-- Art. 11(2): reimbursement agreed between the Member States. -/
  | reimbursementAgreed
  deriving DecidableEq, Repr

/-- Art. 11: activities of Member States involved in the investigation are free of charge;
    assistance from a non-involved Member State is reimbursed as agreed. -/
def costRule (assistingStateInvolved : Bool) : CostRule :=
  if assistingStateInvolved then .freeOfCharge else .reimbursementAgreed

/-! ## Art. 17(2a): EMCIP -/

/-- Art. 17(2a): the casualty must be notified to EMCIP; for small fishing vessels only a very
    serious casualty. -/
def emcipNotificationRequired (c : Casualty) : Bool :=
  c.inScope .amended && (!c.smallFishingOnly || c.severity.isVerySerious)

/-- Art. 17(2a): every very serious casualty in scope is notified to EMCIP. -/
theorem emcip_verySerious (c : Casualty) (hs : c.inScope .amended = true)
    (hv : c.severity = .verySerious) : emcipNotificationRequired c = true := by
  simp [emcipNotificationRequired, hs, hv, Severity.isVerySerious]

/-! ## Art. 20: delegated acts -/

/-- Art. 20(6): end of the objection period, two months from notification, four if extended
    (Assumption 6). -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 20(6): the extension makes the period end strictly later. -/
theorem objection_extension_later (d : Date) (h : d.Valid) :
    objectionPeriodEnd d false < objectionPeriodEnd d true :=
  addMonths_lt h (by decide)

/-! ## Witnesses and counterexamples -/

/-- Art. 2(2)(d) deleted: a 12-metre fishing vessel lost with its crew in French waters. -/
def smallFishingCapsize : Casualty :=
  { ships := [{ kind := .fishing, lengthCm := 1200 }], severity := .verySerious,
    occurred := ⟨2027, 8, 31⟩, zone := .territorialSea, watersOfMemberState := true }

/-- Arts. 2 and 5: out of scope under the original text, preliminary assessment under the
    amended one. -/
theorem smallFishing_changed :
    treatment .original smallFishingCapsize = .outOfScope ∧
      treatment .amended smallFishingCapsize = .preliminaryAssessment := by decide

/-- Art. 5: a serious, not very serious, collision of two cargo ships. -/
def seriousCollision : Casualty :=
  { ships := [{}, { flagMemberState := false }], severity := .serious,
    occurred := ⟨2026, 3, 10⟩, zone := .territorialSea, watersOfMemberState := true }

/-- Art. 5: the amended text is not uniformly stricter; a serious casualty lost its preliminary
    assessment and is left to the authority's decision under Art. 5(4). -/
theorem serious_changed :
    treatment .original seriousCollision = .preliminaryAssessment ∧
      treatment .amended seriousCollision = .discretionary := by decide

/-- Art. 5(1): non-vacuity, a very serious grounding of a Member State ship must be
    investigated under both texts. -/
theorem mandatory_witness :
    treatment .original { seriousCollision with severity := .verySerious } = .mandatory ∧
      treatment .amended { seriousCollision with severity := .verySerious } = .mandatory := by
  decide

/-- Art. 27 of 32009L0018: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art27Addressees : List String := ["Member States"]

end EuLaw.Transport.MarineAccidents

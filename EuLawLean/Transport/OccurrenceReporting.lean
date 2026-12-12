import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.GDPR.Breach
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.EASA

/-!
# Regulation (EU) No 376/2014: reporting, analysis and follow-up of occurrences in civil aviation

Source: Regulation (EU) No 376/2014 of the European Parliament and of the Council of 3 April 2014
on the reporting, analysis and follow-up of occurrences in civil aviation, amending Regulation (EU)
No 996/2010 and repealing Directive 2003/42/EC and Commission Regulations (EC) No 1321/2007 and
(EC) No 1330/2007, OJ L 122, 24.4.2014, p. 18, ELI <http://data.europa.eu/eli/reg/2014/376/oj>,
CELEX 32014R0376.

Version used: the consolidated text 02014R0376-20180911, retrieved from CELLAR. It includes the only
amending act recorded by CELLAR, Regulation (EU) 2018/1139 (OJ L 212, 22.8.2018, p. 1), which
replaced Art. 3(2) (the only provision marked M1 in the consolidated text: scope by reference to
Regulation 2018/1139, and the exclusion of unmanned aircraft).
That amending act predates the version used, so no later change is missing.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1(2): the sole objective of occurrence reporting is prevention, not blame or liability.
* Art. 2(7): occurrence; Art. 2(13): point of contact (competent authority of the Member State of
  establishment, or the Commission for a party established outside the Union).
* Art. 3(2): civil aircraft to which Regulation 2018/1139 applies; unmanned aircraft needing
  neither certificate nor declaration under Art. 56(1) and (5) of that Regulation are excluded
  unless there was a fatal or serious injury or other (manned) aircraft were involved; Member
  States may extend the Regulation to aircraft outside Regulation 2018/1139.
* Art. 4(1): four categories (a) to (d), with 18 listed examples ("such as"), reportable when
  they may represent a significant risk. Art. 4(6): seven groups of persons (a) to (g).
  Art. 4(7): report within 72 hours of becoming aware, unless exceptional circumstances prevent
  this. Art. 4(8): the organisation reports to its competent authority, Art. 4(9): an
  organisation certified or approved by the Agency reports to the Agency, in both cases as soon
  as possible and in any event no later than 72 hours after becoming aware.
* Art. 5(4): voluntary systems take what is not mandatory or comes from persons not listed in
  Art. 4(6). Art. 5(5) and (6): transmission "in a timely manner" (no figure) to the Agency or to
  the competent authority of what may involve a risk; a Member State may require all.
* Art. 6(3): competent authorities (civil aviation authority, safety investigation authority,
  other independent body), one point of contact where several are designated.
* Art. 7(2): safety risk classification, applicable once the Art. 7(6) and (7) acts are in force
  (Art. 24(3)). Art. 7(5): the scheme by 15 May 2017.
* Art. 9(1): transfer to the European Central Repository no later than 30 days after entry in
  the national database.
* Art. 10(1): full online access for regulators and safety investigation authorities;
  Art. 10(2): requests through the point of contact; Art. 10(3): nothing on ongoing safety
  investigations; Art. 10(4): no direct access for interested parties.
* Art. 11(4): information unrelated to the requester's own field only aggregated or anonymised,
  unless a detailed written justification; Art. 11(5): Annex II list (b) only own field;
  Art. 11(6): general decision only for list (a), own field, not the whole database, anonymised.
* Art. 13(4) and (5): where a risk is identified, preliminary results and actions within 30 days
  from the date of notification by the reporter; final results "in principle" no later than three
  months from that date. Art. 13(9): storage in the Repository no later than two months after
  storage in the national database.
* Art. 15(2): information used only for safety, never to attribute blame or liability.
* Art. 16(6), (7), (9): three protections; Art. 16(10): exceptions for (a) wilful misconduct and
  (b) manifest, severe and serious disregard of an obvious risk and profound failure of
  professional responsibility, causing foreseeable damage or seriously compromising safety.
  Art. 16(13): reports on 15 May 2019 and every five years thereafter.
* Art. 18(2): delegation for five years from entry into force, tacitly extended; Art. 18(5):
  objection period of two months, extendable by two months.
* Arts. 22 and 23: Art. 19 of Regulation 996/2010, Directive 2003/42 and Regulations 1321/2007
  and 1330/2007 remain applicable until the date of application.
* Art. 24(1): twentieth day following publication (24 April 2014), so 14 May 2014.
  Art. 24(2): evaluation by 16 November 2020. Art. 24(3): applies from 15 November 2015 and not
  before the implementing acts of Art. 4(5) enter into force.

## Case law (operative part read on CELLAR in this run)

* C-451/22 (judgment of 18 January 2024), on Art. 15 of the Regulation as amended by Regulation
  2018/1139, read with Art. 11 of the Charter: information held by national competent
  authorities on an occurrence (Art. 2(7)) is subject to a confidentiality regime under which
  neither the public nor a media undertaking has a right of access to it in any form
  (`accessRoute`).

## Units

Moments are minutes on a common clock (`GDPR.Breach.minuteOf`); day periods use
Regulation 1182/71 (`Reg1182_71.periodEnd`, with a list of public holidays).

## Assumptions

1. Hour periods (Art. 4(7) to (9)) follow the repository convention `GDPR.Breach.hourPeriodEnd`
   (Regulation 1182/71 Art. 3(1) and 3(2)(a): the hour of awareness does not count); hour periods
   are not extended to a working day.
2. Art. 4(7): exceptional circumstances excuse lateness but not the duty to report. They are an
   input; organisations (Art. 4(8), (9)) have no such excuse in the text. "As soon as possible"
   is not modelled: the 72 hours are a ceiling, not a safe harbour.
3. Art. 4(6): the organisation's system comes first; the Member State's system only "failing
   that"; the Agency's system is read as always available as an alternative.
4. Art. 4(6): the condition attached to each point (registration or oversight of the aircraft,
   oversight of a Member State or the Agency, an airport under Regulation 1008/2008) is a single
   input `qualifyingLink`.
5. Art. 3(2): the Member State extension of the third subparagraph covers only aircraft outside
   Regulation 2018/1139, not the excluded unmanned aircraft.
6. Art. 5(6), second sentence: a requirement of the Member State to report all voluntary reports
   is read as covering "any organisation" established there, Agency-certified or not, and as
   addressed to the competent authority.
7. Art. 10(3): the proviso of Art. 15(2) of Regulation 996/2010 is not modelled; information on
   ongoing safety investigations is never disclosed to interested parties.
8. Art. 11(4): `maxForm` is the most detailed form the point of contact may supply; supply in
   non-aggregated form after a written justification is discretionary ("may").
9. Art. 13(4), (5): the three months are "in principle"; `finalDueInPrinciple` is that soft limit.
   The order 30 days before three months is proved under the hypothesis that three calendar
   months last at least 30 days (`prelim_le_final`); that hypothesis is checked, not proved,
   over four years in the tests.
10. Art. 16(10)(b) is read as: disregard AND profound failure, then (foreseeable damage OR
    seriously compromised safety). The other grouping, in which "or which seriously compromises"
    attaches to the disregard alone, is `grossDisregardAlt`; the tests show a case where they
    differ.
11. Art. 16(6): "without prejudice to applicable national criminal law" is an input
    (`criminalLawRequiresProceedings`) that lifts the bar on proceedings.
12. Art. 16(7), third subparagraph: an extension to civil or criminal proceedings keeps the
    exceptions of Art. 16(10). Art. 16(8) (any higher protection) is not modelled beyond the two
    named options.
13. Art. 18(2): the five-year periods are counted with `Date.addMonths` from the entry into force.
14. Art. 4(1): the categories (a) to (d) are illustrated by sub-points introduced by "such as";
    `Category` uses the 18 listed sub-points as stand-ins for the classification fixed by the
    Art. 4(5) implementing acts, and whether an event falls within it is an input
    (`Occurrence.category`).

Not modelled: the content of occurrence reports (Art. 7(1), Annex I), databases and data quality
(Arts. 6(5) to (10), 7(3), (4), (8)), the Repository management (Art. 8), records of requests
(Art. 12), the analysis processes and safety reviews (Art. 13(1) to (3), (6) to (8), (10) to (12)),
Union-level analysis (Art. 14), confidentiality measures (Art. 15(1), (3), (4)), annex updates,
committee, access to documents and penalties (Arts. 17, 19, 20, 21), the Annex III form.
-/

namespace EuLaw.Transport.OccurrenceReporting

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (periodEnd Period nextWorkingDay nextWorkingDay_mono)

/-! ## Art. 24: dates -/

/-- Art. 24(1): publication in OJ L 122 of 24 April 2014. -/
def published : Date := ⟨2014, 4, 24⟩

/-- Art. 24(1): entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 24(1): the Regulation entered into force on 14 May 2014. -/
theorem inForce_eq : inForce = ⟨2014, 5, 14⟩ := by decide

/-- Art. 24(3): the fixed date of application, 15 November 2015. -/
def applicationBase : Date := ⟨2015, 11, 15⟩

/-- Art. 24(3): the Regulation applies from 15 November 2015 "and not before" the entry into force
    of the implementing acts of Art. 4(5) (their date is an input). -/
def appliesFrom (art4_5ActsInForce : Date) : Date :=
  if applicationBase ≤ art4_5ActsInForce then art4_5ActsInForce else applicationBase

/-- Art. 24(3): never before 15 November 2015. -/
theorem applicationBase_le (acts : Date) : applicationBase ≤ appliesFrom acts := by
  unfold appliesFrom
  split
  · assumption
  · exact Nat.le_refl _

/-- Art. 24(3): never before the Art. 4(5) implementing acts. -/
theorem acts_le_appliesFrom (acts : Date) : acts ≤ appliesFrom acts := by
  unfold appliesFrom
  split
  · exact Nat.le_refl _
  · rename_i h
    show acts.toDays ≤ applicationBase.toDays
    have : ¬ applicationBase.toDays ≤ acts.toDays := h
    omega

/-- Art. 24(3), second sentence: Art. 7(2) applies once the delegated and implementing acts of
    Art. 7(6) and (7) are in force (`none`: not yet). -/
def art7_2Applies (riskSchemeActsInForce : Option Date) (d : Date) : Bool :=
  match riskSchemeActsInForce with
  | none => false
  | some a => decide (a ≤ d)

/-- Arts. 22 and 23: Art. 19 of Regulation 996/2010, Directive 2003/42/EC and Regulations
    1321/2007 and 1330/2007 remain applicable until the date of application (Art. 24(3)). -/
def repealedRulesApply (art4_5ActsInForce d : Date) : Bool :=
  decide (d < appliesFrom art4_5ActsInForce)

/-- Arts. 22, 23 and 24(3): the old and the new regimes never apply on the same day. -/
theorem regimes_exclusive (acts d : Date) (h : repealedRulesApply acts d = true) :
    ¬ appliesFrom acts ≤ d := by
  unfold repealedRulesApply at h
  have h' : d.toDays < (appliesFrom acts).toDays := of_decide_eq_true h
  intro h2
  have : (appliesFrom acts).toDays ≤ d.toDays := h2
  omega

/-- Art. 7(5): the common European risk classification scheme by 15 May 2017. -/
def riskSchemeDeadline : Date := ⟨2017, 5, 15⟩

/-- Art. 24(2): evaluation report by 16 November 2020. -/
def evaluationDeadline : Date := ⟨2020, 11, 16⟩

/-- Art. 16(13): the `n`th report on Art. 16 (n = 0: 15 May 2019, then every five years). -/
def art16ReportDate (n : Nat) : Date := ⟨2019 + 5 * n, 5, 15⟩

/-- Art. 18(2): start of the `n`th five-year period of the delegation of power (n = 0: entry into
    force), tacitly extended unless the Parliament or the Council opposes. -/
def delegationPeriodStart (n : Nat) : Date := inForce.addMonths (60 * n)

/-- Art. 18(5): end of the period for objections to a delegated act notified on `notified`: two
    months, extended by two months at the initiative of the Parliament or the Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-! ## Art. 3: scope -/

/-- Art. 3(2): an occurrence and the aircraft involved. -/
structure Involvement where
  /-- Art. 3(2), first subparagraph: civil aircraft to which Regulation 2018/1139 applies. -/
  under2018_1139 : Bool := true
  /-- Art. 3(2), second subparagraph: the aircraft is unmanned. -/
  unmanned : Bool := false
  /-- Art. 3(2), second subparagraph: the route under Art. 56(1) and (5) of Regulation
      2018/1139 (certificate, declaration or neither). -/
  uasRoute : EASA.UASRoute := EASA.UASRoute.none
  /-- Art. 3(2), second subparagraph: fatal or serious injury to a person. -/
  fatalOrSeriousInjury : Bool := false
  /-- Art. 3(2), second subparagraph: aircraft other than unmanned aircraft were involved. -/
  otherAircraftInvolved : Bool := false
  deriving Repr

/-- Art. 3(2), second subparagraph: an unmanned aircraft for which neither a certificate nor a
    declaration is required. -/
def Involvement.openUnmanned (i : Involvement) : Bool :=
  i.unmanned && i.uasRoute == EASA.UASRoute.none

/-- Art. 3(2): whether the Regulation applies; `msExtension` is the Member State choice of the
    third subparagraph. -/
def inScope (msExtension : Bool) (i : Involvement) : Bool :=
  if i.under2018_1139 then
    !i.openUnmanned || i.fatalOrSeriousInjury || i.otherAircraftInvolved
  else msExtension

/-- Art. 3(2): an injury brings an unmanned occurrence back into scope. -/
theorem injury_in_scope (m : Bool) (i : Involvement) (h1 : i.under2018_1139 = true)
    (h2 : i.fatalOrSeriousInjury = true) : inScope m i = true := by
  simp [inScope, h1, h2]

/-- Art. 3(2): a certified or declared unmanned operation is in scope. -/
theorem declared_in_scope (m : Bool) (i : Involvement) (h1 : i.under2018_1139 = true)
    (h2 : i.uasRoute ≠ EASA.UASRoute.none) : inScope m i = true := by
  simp [inScope, Involvement.openUnmanned, h1, h2]

/-! ## Art. 4: mandatory reporting -/

/-- Art. 4(1): the four groups of occurrences. -/
inductive Group where
  /-- Art. 4(1)(a): operation of the aircraft. -/
  | operation
  /-- Art. 4(1)(b): technical conditions, maintenance and repair. -/
  | technical
  /-- Art. 4(1)(c): air navigation services and facilities. -/
  | airNavigation
  /-- Art. 4(1)(d): aerodromes and ground services. -/
  | aerodrome
  deriving DecidableEq, Repr

/-- Art. 4(1): the categories of occurrences listed in points (a) to (d). -/
inductive Category where
  | collision | takeOffLanding | fuel | inFlight | communication | injuryEmergency | crew
  | meteoSecurity
  | structural | systemMalfunction | maintenanceRepair | propulsionAPU
  | nearCollision | specificATM | atmOperational
  | aerodromeActivities | passengersBaggageCargo | groundHandling
  deriving DecidableEq, Repr

/-- Art. 4(1): the group of each category. -/
def Category.group : Category → Group
  | .collision | .takeOffLanding | .fuel | .inFlight | .communication | .injuryEmergency | .crew
  | .meteoSecurity => .operation
  | .structural | .systemMalfunction | .maintenanceRepair | .propulsionAPU => .technical
  | .nearCollision | .specificATM | .atmOperational => .airNavigation
  | .aerodromeActivities | .passengersBaggageCargo | .groundHandling => .aerodrome

/-- Art. 4(1): all 18 categories. -/
def Category.all : List Category :=
  [.collision, .takeOffLanding, .fuel, .inFlight, .communication, .injuryEmergency, .crew,
   .meteoSecurity, .structural, .systemMalfunction, .maintenanceRepair, .propulsionAPU,
   .nearCollision, .specificATM, .atmOperational, .aerodromeActivities,
   .passengersBaggageCargo, .groundHandling]

/-- Art. 4(1): eight, four, three and three categories in points (a) to (d). -/
theorem category_counts :
    (Category.all.filter (·.group == .operation)).length = 8 ∧
    (Category.all.filter (·.group == .technical)).length = 4 ∧
    (Category.all.filter (·.group == .airNavigation)).length = 3 ∧
    (Category.all.filter (·.group == .aerodrome)).length = 3 := by decide

/-- Art. 2(7) and Art. 4(1): an occurrence (or other safety-related information, `category =
    none`). The classification list of the Art. 4(5) implementing acts is an input. -/
structure Occurrence where
  /-- Art. 4(1): the category, if the event falls into one. -/
  category : Option Category
  /-- Art. 4(1): may represent a significant risk to aviation safety. -/
  significantRisk : Bool
  deriving Repr

/-- Art. 4(1): subject to mandatory reporting. -/
def Occurrence.mandatory (o : Occurrence) : Bool := o.significantRisk && o.category.isSome

/-- Art. 4(6): the persons who must report, points (a) to (g), and everyone else. -/
inductive Role where
  /-- Art. 4(6)(a): the pilot in command. -/
  | pilotInCommand
  /-- Art. 4(6)(a): the next crew member in the chain of command, where the pilot in command is
      unable to report. -/
  | nextCrewMember
  /-- Art. 4(6)(b): design, manufacture, continuing airworthiness monitoring, maintenance or
      modification. -/
  | designMaintenance
  /-- Art. 4(6)(c): signatory of an airworthiness review certificate or release to service. -/
  | certifyingStaff
  /-- Art. 4(6)(d): authorised air traffic service staff or flight information service officer. -/
  | atsStaff
  /-- Art. 4(6)(e): safety management of an airport under Regulation 1008/2008. -/
  | airportSafety
  /-- Art. 4(6)(f): installation, maintenance or inspection of air navigation facilities. -/
  | navFacilities
  /-- Art. 4(6)(g): ground handling at an airport under Regulation 1008/2008. -/
  | groundHandling
  /-- Art. 5(4)(b): any other person (voluntary reporting only). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(6): a natural person who may report. -/
structure Reporter where
  /-- Art. 4(6): the function. -/
  role : Role
  /-- Art. 4(6): the link required by the point (aircraft registered in a Member State or Union
      operator, oversight of a Member State or the Agency, airport under Regulation 1008/2008). -/
  qualifyingLink : Bool := true
  /-- Art. 4(6)(a): the pilot in command is unable to report. -/
  picUnable : Bool := false
  deriving Repr

/-- Art. 4(6): the person is under the duty to report. -/
def Reporter.listed (r : Reporter) : Bool :=
  match r.role with
  | .other => false
  | .nextCrewMember => r.qualifyingLink && r.picUnable
  | _ => r.qualifyingLink

/-- Art. 4(6) and 5(4)(b): a person not listed is never under the duty. -/
theorem other_not_listed (r : Reporter) (h : r.role = .other) : r.listed = false := by
  simp [Reporter.listed, h]

/-- Arts. 4(2) to 4(4): the reporting systems. -/
inductive System where
  /-- Art. 4(2): the system of the organisation. -/
  | organisation
  /-- Art. 4(3): the system of the Member State. -/
  | memberState
  /-- Art. 4(4): the system of the Agency. -/
  | agency
  deriving DecidableEq, Repr

/-- Art. 4(6): systems through which a listed person reports (assumption 3). -/
def mandatoryChannels (hasOrganisation : Bool) : List System :=
  if hasOrganisation then [.organisation, .agency] else [.memberState, .agency]

/-- Art. 4(6): the Member State's system only "failing" an organisation. -/
theorem memberState_only_failing (b : Bool) (h : System.memberState ∈ mandatoryChannels b) :
    b = false := by
  cases b <;> simp_all [mandatoryChannels]

/-- Art. 4(7): first minute after the 72 hours from the moment the person became aware. -/
def reporterDeadline (awareAt : Nat) : Nat := GDPR.Breach.hourPeriodEnd 72 awareAt

/-- Art. 4(7): a report at minute `t` complies, or exceptional circumstances prevented it. -/
def reporterCompliant (awareAt t : Nat) (exceptional : Bool) : Bool :=
  decide (t < reporterDeadline awareAt) || exceptional

/-- Arts. 4(8) and 4(9): the recipient of the organisation's report. -/
inductive Recipient where
  /-- Art. 4(8): the competent authority of the Member State (Art. 6(3)). -/
  | competentAuthority
  /-- Art. 4(9): the Agency. -/
  | agency
  deriving DecidableEq, Repr

/-- Arts. 4(8) and 4(9): an organisation certified or approved by the Agency reports to the Agency;
    any other organisation established in a Member State to its competent authority. -/
def orgRecipient (agencyCertified : Bool) : Recipient :=
  if agencyCertified then .agency else .competentAuthority

/-- Arts. 4(8) and 4(9): first minute after the 72 hours from the organisation's awareness. -/
def orgDeadline (orgAwareAt : Nat) : Nat := GDPR.Breach.hourPeriodEnd 72 orgAwareAt

/-- Arts. 4(8) and 4(9): the outer limit is met (no excuse of exceptional circumstances). -/
def orgWithinLimit (orgAwareAt t : Nat) : Bool := decide (t < orgDeadline orgAwareAt)

/-- Helper for Art. 4(7) to (9): a later awareness never gives an earlier deadline. -/
theorem hourPeriodEnd_mono (h : Nat) {a b : Nat} (hab : a ≤ b) :
    GDPR.Breach.hourPeriodEnd h a ≤ GDPR.Breach.hourPeriodEnd h b := by
  unfold GDPR.Breach.hourPeriodEnd
  have : a / 60 ≤ b / 60 := Nat.div_le_div_right hab
  exact Nat.mul_le_mul_right 60 (by omega)

/-- Art. 4(7): a report within 72 hours of awareness is always on time. -/
theorem within_72_compliant (a t : Nat) (e : Bool) (h : t ≤ a + 72 * 60) :
    reporterCompliant a t e = true := by
  unfold reporterCompliant reporterDeadline GDPR.Breach.hourPeriodEnd
  have : t < (a / 60 + 1 + 72) * 60 := by omega
  simp [this]

/-- Art. 4(7): a report 73 hours or more after awareness is late unless excused. -/
theorem after_73_late (a t : Nat) (h : a + 73 * 60 ≤ t) :
    reporterCompliant a t false = false := by
  unfold reporterCompliant reporterDeadline GDPR.Breach.hourPeriodEnd
  have : ¬ t < (a / 60 + 1 + 72) * 60 := by omega
  simp [this]

/-- Art. 4(8) and (9): exceptional circumstances never excuse the organisation; the same minute
    is late for it whatever happened. -/
theorem org_no_excuse (a t : Nat) (h : a + 73 * 60 ≤ t) : orgWithinLimit a t = false := by
  unfold orgWithinLimit orgDeadline GDPR.Breach.hourPeriodEnd
  have : ¬ t < (a / 60 + 1 + 72) * 60 := by omega
  simp [this]

/-- Arts. 4(7) and 4(8): where the person reports on time and the organisation becomes aware on
    receiving the report, the authority has the details at most 145 hours after the person
    became aware. -/
theorem chain_bound (a t : Nat) (h : t < reporterDeadline a) : orgDeadline t ≤ a + 145 * 60 := by
  simp only [reporterDeadline, orgDeadline, GDPR.Breach.hourPeriodEnd] at *
  omega

/-! ## Art. 5: voluntary reporting -/

/-- Art. 5(4): mandatory or voluntary system. -/
inductive Channel where
  | mandatory | voluntary
  deriving DecidableEq, Repr

/-- Art. 5(4): voluntary systems take occurrences not subject to Art. 4(1) and reports by persons
    not listed in Art. 4(6); a listed person reporting a mandatory occurrence uses Art. 4. -/
def channelFor (r : Reporter) (o : Occurrence) : Channel :=
  if r.listed && o.mandatory then .mandatory else .voluntary

/-- Art. 5(1)(b) and 5(4)(a): other safety-related information always goes to the voluntary
    system. -/
theorem info_voluntary (r : Reporter) (o : Occurrence) (h : o.category = none) :
    channelFor r o = .voluntary := by
  simp [channelFor, Occurrence.mandatory, h]

/-- Arts. 5(5) and 5(6): where the organisation must transmit what it collected voluntarily
    (assumption 6 for the Member State requirement to report all). -/
def voluntaryTransmission (agencyCertified riskInvolved msRequiresAll : Bool) : List Recipient :=
  if agencyCertified then
    (if riskInvolved then [.agency] else []) ++
      (if msRequiresAll then [.competentAuthority] else [])
  else if riskInvolved || msRequiresAll then [.competentAuthority] else []

/-- Arts. 5(5) and 5(6): without risk and without a national requirement nothing is transmitted. -/
theorem no_risk_no_transmission (c : Bool) : voluntaryTransmission c false false = [] := by
  cases c <;> rfl

/-! ## Art. 6: competent authorities -/

/-- Art. 6(3): the bodies a Member State may designate. -/
inductive AuthorityKind where
  /-- Art. 6(3)(a). -/
  | civilAviationAuthority
  /-- Art. 6(3)(b). -/
  | safetyInvestigationAuthority
  /-- Art. 6(3)(c): an independent body or entity based in the Union. -/
  | otherIndependentBody
  deriving DecidableEq, Repr

/-- Art. 6(3), last subparagraph: one of several designated bodies is the point of contact. -/
def needsPointOfContact (designated : List AuthorityKind) : Bool := designated.length > 1

/-! ## Art. 9 and Art. 13(9): transfer to the European Central Repository -/

/-- Art. 9(1): day by which a report entered in the national database on `entered` is transferred
    to the Repository (30 days, Regulation 1182/71). -/
def repositoryTransferDue (hol : List Date) (entered : Date) : Nat :=
  periodEnd hol entered (.days 30)

/-- Art. 13(9): day by which analysis and follow-up stored nationally on `stored` reach the
    Repository (two months). -/
def analysisTransferDue (hol : List Date) (stored : Date) : Nat :=
  periodEnd hol stored (.months 2)

/-! ## Arts. 10 and 11, Annex II: dissemination -/

/-- Annex II: interested parties, list (a) points 1 to 9 and list (b) points 1 to 4. -/
inductive InterestedParty where
  | manufacturer | maintenance | operator | ansp | aerodromeServices | trainingOrganisation
  | thirdCountryAuthority | internationalOrganisation | research
  | pilot | controllerOrATMStaff | engineerOrManager | staffRepresentativeBody
  deriving DecidableEq, Repr

/-- Annex II: the two lists. -/
inductive AnnexIIList where
  | a | b
  deriving DecidableEq, Repr

/-- Annex II: the list of each interested party. -/
def InterestedParty.list : InterestedParty → AnnexIIList
  | .pilot | .controllerOrATMStaff | .engineerOrManager | .staffRepresentativeBody => .b
  | _ => .a

/-- Arts. 2(13) and 10(2): the point of contact of a request. -/
inductive PointOfContact where
  /-- Art. 2(13)(a): the competent authority of the Member State of establishment. -/
  | competentAuthority
  /-- Art. 2(13)(b): the Commission. -/
  | commission
  deriving DecidableEq, Repr

/-- Arts. 2(13) and 10(2): the point of contact by place of establishment. -/
def pointOfContact (establishedInUnion : Bool) : PointOfContact :=
  if establishedInUnion then .competentAuthority else .commission

/-- Art. 10 and C-451/22: who may obtain occurrence information. -/
inductive Requester where
  /-- Art. 10(1): an entity regulating civil aviation safety or a safety investigation authority
      within the Union. -/
  | regulatorOrSIA
  /-- Art. 10(2): an interested party of Annex II. -/
  | interested (p : InterestedParty)
  /-- C-451/22: a member of the public or a media undertaking. -/
  | publicOrMedia
  deriving DecidableEq, Repr

/-- Art. 10: the route to the information in the Repository. -/
inductive AccessRoute where
  /-- Art. 10(1): secure full online access. -/
  | fullOnline
  /-- Arts. 10(2) and 10(4): a request to the point of contact, never direct access. -/
  | requestToPointOfContact
  /-- C-451/22: no right of access in any form. -/
  | noRight
  deriving DecidableEq, Repr

/-- Art. 10(1), (2), (4), and Art. 15 as read in C-451/22. -/
def accessRoute : Requester → AccessRoute
  | .regulatorOrSIA => .fullOnline
  | .interested _ => .requestToPointOfContact
  | .publicOrMedia => .noRight

/-- Art. 10(4): an interested party never has direct (online) access. -/
theorem interested_no_direct (p : InterestedParty) :
    accessRoute (.interested p) ≠ .fullOnline := by simp [accessRoute]

/-- Art. 11(3) and (4): the form of supply, from refusal to non-aggregated information. -/
inductive Form where
  | refused | aggregatedOrAnonymised | nonAggregated
  deriving DecidableEq, Repr

/-- Helper for Art. 11(4): rank of a form. -/
def Form.rank : Form → Nat
  | .refused => 0
  | .aggregatedOrAnonymised => 1
  | .nonAggregated => 2

/-- Art. 11: a request for information in the Repository. -/
structure Request where
  /-- Art. 11(2)(a): the requester, an interested party of Annex II. -/
  party : InterestedParty
  /-- Art. 11(4) and (5): the information relates to the party's own equipment, operations or
      field of activity. -/
  ownField : Bool
  /-- Art. 10(3): it relates to an ongoing safety investigation under Regulation 996/2010. -/
  ongoingInvestigation : Bool := false
  /-- Art. 11(3): justified and practicable, evaluated case by case. -/
  justifiedAndPracticable : Bool := true
  /-- Art. 11(4), second subparagraph: a detailed written justification. -/
  writtenJustification : Bool := false
  deriving Repr

/-- Arts. 10(3), 11(3), 11(4) and 11(5): the most detailed form the point of contact may supply
    (assumptions 7 and 8). -/
def maxForm (r : Request) : Form :=
  if r.ongoingInvestigation || !r.justifiedAndPracticable then .refused
  else if r.ownField then .nonAggregated
  else match r.party.list with
    | .b => .refused
    | .a => if r.writtenJustification then .nonAggregated else .aggregatedOrAnonymised

/-- Art. 11(5): list (b) parties get nothing outside their own field. -/
theorem listB_own_field_only (r : Request) (h1 : r.party.list = .b) (h2 : r.ownField = false) :
    maxForm r = .refused := by
  simp [maxForm, h1, h2]

/-- Art. 10(3): nothing on ongoing investigations. -/
theorem ongoing_refused (r : Request) (h : r.ongoingInvestigation = true) :
    maxForm r = .refused := by
  simp [maxForm, h]

/-- Art. 11(4): a written justification never reduces what may be supplied. -/
theorem justification_monotone (r : Request) :
    (maxForm r).rank ≤ (maxForm { r with writtenJustification := true }).rank := by
  cases r with
  | mk party own ong just wj =>
    cases own <;> cases ong <;> cases just <;> cases wj <;> cases h : party.list <;>
      simp [maxForm, h, Form.rank]

/-- Art. 11(6): a general decision to supply information regularly. -/
def generalDecisionAllowed (p : InterestedParty) (ownField entireDatabase anonymisedOnly : Bool) :
    Bool :=
  p.list == .a && ownField && !entireDatabase && anonymisedOnly

/-- Art. 11(6): never for list (b) parties. -/
theorem no_general_decision_listB (p : InterestedParty) (h : p.list = .b) (x y z : Bool) :
    generalDecisionAllowed p x y z = false := by
  simp [generalDecisionAllowed, h]

/-! ## Art. 13: analysis and follow-up -/

/-- Art. 13(4) and (5): an organisation's analysis of a reported occurrence. -/
structure Analysis where
  /-- Art. 13(5): certified or approved by the Agency. -/
  agencyCertified : Bool
  /-- Art. 13(4) and (5): the analysis identifies an actual or potential safety risk. -/
  riskIdentified : Bool
  /-- Art. 13(4) and (5): date of notification of the occurrence by the reporter. -/
  notifiedOn : Date
  deriving Repr

/-- Art. 13(4) and (5): recipient of the follow-up, only where a risk is identified. -/
def followUpRecipient (a : Analysis) : Option Recipient :=
  if a.riskIdentified then some (orgRecipient a.agencyCertified) else none

/-- Art. 13(4)(a),(b) and 13(5)(a),(b): day by which preliminary results and actions are
    transmitted (30 days from notification). -/
def preliminaryDue (hol : List Date) (a : Analysis) : Option Nat :=
  (followUpRecipient a).map fun _ => periodEnd hol a.notifiedOn (.days 30)

/-- Art. 13(4) and (5), second subparagraph: final results "in principle" no later than three
    months from notification (assumption 9). -/
def finalDueInPrinciple (hol : List Date) (a : Analysis) : Option Nat :=
  (followUpRecipient a).map fun _ => periodEnd hol a.notifiedOn (.months 3)

/-- Art. 13(4) and (5): no identified risk, no transmission duty. -/
theorem no_risk_no_followUp (hol : List Date) (a : Analysis) (h : a.riskIdentified = false) :
    preliminaryDue hol a = none ∧ finalDueInPrinciple hol a = none := by
  simp [preliminaryDue, finalDueInPrinciple, followUpRecipient, h]

/-- Art. 13(4) and (5) follow Art. 4(8) and (9): the same recipient. -/
theorem followUp_same_recipient (a : Analysis) (h : a.riskIdentified = true) :
    followUpRecipient a = some (orgRecipient a.agencyCertified) := by
  simp [followUpRecipient, h]

/-- Art. 13(4): the preliminary deadline falls at least 30 days after notification. -/
theorem preliminary_after_30 (hol : List Date) (e : Date) :
    e.toDays + 30 ≤ periodEnd hol e (.days 30) :=
  Reg1182_71.days_le_periodEnd hol e 30

/-- Art. 13(4) and (5): the 30 days end no later than the three months, provided three months
    from the notification last at least 30 days (checked in the tests). -/
theorem prelim_le_final (hol : List Date) (e : Date)
    (h : e.toDays + 30 ≤ (e.addMonths 3).toDays) :
    periodEnd hol e (.days 30) ≤ periodEnd hol e (.months 3) := by
  have h1 := nextWorkingDay_mono hol h
  unfold periodEnd
  have d30 : (Period.days 30).twoDaysOrMore = true := rfl
  have m3 : (Period.months 3).twoDaysOrMore = true := rfl
  simp only [d30, m3, ↓reduceIte, Period.lastDay]
  omega

/-! ## Art. 15: appropriate use -/

/-- Arts. 1(2) and 15(2): purposes for which occurrence information is made available or used. -/
inductive Purpose where
  /-- Art. 15(2)(b): maintenance or improvement of aviation safety. -/
  | safety
  /-- Arts. 1(2) and 15(2)(a): attributing blame or liability. -/
  | blameOrLiability
  /-- Art. 15(2)(b): any other purpose (commercial, journalistic and so on). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 15(2): only safety. -/
def usePermitted : Purpose → Bool
  | .safety => true
  | _ => false

/-- Arts. 1(2) and 15(2)(a): never to attribute blame or liability. -/
theorem no_blame : usePermitted .blameOrLiability = false := rfl

/-! ## Art. 16: protection of the information source -/

/-- Art. 16(10): the conduct of the reporter or person mentioned. -/
structure Conduct where
  /-- Art. 16(10)(a): wilful misconduct. -/
  wilfulMisconduct : Bool := false
  /-- Art. 16(10)(b): manifest, severe and serious disregard of an obvious risk. -/
  manifestDisregard : Bool := false
  /-- Art. 16(10)(b): profound failure of professional responsibility to take the care evidently
      required. -/
  profoundFailure : Bool := false
  /-- Art. 16(10)(b): causing foreseeable damage to a person or property. -/
  foreseeableDamage : Bool := false
  /-- Art. 16(10)(b): seriously compromising the level of aviation safety. -/
  compromisesSafety : Bool := false
  deriving Repr

/-- Art. 16(10)(b), reading of assumption 10. -/
def Conduct.grossDisregard (c : Conduct) : Bool :=
  c.manifestDisregard && c.profoundFailure && (c.foreseeableDamage || c.compromisesSafety)

/-- Art. 16(10)(b), the other grouping of assumption 10 (not used by the protections). -/
def Conduct.grossDisregardAlt (c : Conduct) : Bool :=
  c.manifestDisregard && (c.profoundFailure && c.foreseeableDamage || c.compromisesSafety)

/-- Art. 16(10): the protections of paragraphs 6, 7 and 9 do not apply. -/
def Conduct.excepted (c : Conduct) : Bool := c.wilfulMisconduct || c.grossDisregard

/-- Art. 16(10)(b): the main reading is the stricter one: it never excepts more than the other. -/
theorem grossDisregard_le_alt (c : Conduct) (h : c.grossDisregard = true) :
    c.grossDisregardAlt = true := by
  cases hm : c.manifestDisregard <;> cases hp : c.profoundFailure <;>
    cases hd : c.foreseeableDamage <;> cases hs : c.compromisesSafety <;>
    simp_all [Conduct.grossDisregard, Conduct.grossDisregardAlt]

/-- Arts. 16(6) and 16(7): options of the Member State for stronger protection. -/
structure NationalOptions where
  /-- Art. 16(6), second subparagraph: no proceedings even in the cases of Art. 16(10). -/
  proceedingsBarWithoutExceptions : Bool := false
  /-- Art. 16(7), third subparagraph: the bar on use extends to civil and criminal proceedings
      (assumption 12). -/
  useBarCivilCriminal : Bool := false
  deriving Repr

/-- Art. 16(6): an infringement of the law that comes to light through a report. -/
structure Infringement where
  /-- Art. 16(6): unpremeditated or inadvertent. -/
  unpremeditated : Bool
  /-- Art. 16(6): it came to the State's attention only because reported under Arts. 4 and 5. -/
  knownOnlyFromReport : Bool
  /-- Art. 16(6): applicable national criminal law requires proceedings (assumption 11). -/
  criminalLawRequiresProceedings : Bool := false
  /-- Art. 16(10): the conduct. -/
  conduct : Conduct := {}
  deriving Repr

/-- Art. 16(6): the Member State refrains from instituting proceedings. -/
def noProceedings (o : NationalOptions) (i : Infringement) : Bool :=
  i.unpremeditated && i.knownOnlyFromReport && !i.criminalLawRequiresProceedings &&
    (!i.conduct.excepted || o.proceedingsBarWithoutExceptions)

/-- Art. 16(7): kinds of proceedings. -/
inductive Proceedings where
  | disciplinary | administrative | civil | criminal
  deriving DecidableEq, Repr

/-- Art. 16(7): information in occurrence reports may not be used against the reporter or a
    person mentioned in the report. -/
def useBarred (o : NationalOptions) (k : Proceedings) (c : Conduct) : Bool :=
  match k with
  | .disciplinary | .administrative => !c.excepted
  | .civil | .criminal => o.useBarCivilCriminal && !c.excepted

/-- Art. 16(9): a worker who reports or is mentioned in a report. -/
structure Worker where
  /-- Art. 16(9): employee or contracted personnel. -/
  employeeOrContracted : Bool := true
  /-- Art. 16(9): reported, or is mentioned in, a report collected under Arts. 4 and 5. -/
  reportedOrMentioned : Bool := true
  /-- Art. 16(10): the conduct. -/
  conduct : Conduct := {}
  deriving Repr

/-- Art. 16(9): no prejudice by the employer or the organisation served, on the basis of the
    information supplied by the reporter. -/
def prejudiceBarred (w : Worker) (basedOnReportedInformation : Bool) : Bool :=
  w.employeeOrContracted && w.reportedOrMentioned && basedOnReportedInformation &&
    !w.conduct.excepted

/-- Art. 16(10)(a): wilful misconduct alone removes the protection of Art. 16(9). -/
theorem wilful_no_protection (w : Worker) (b : Bool) (h : w.conduct.wilfulMisconduct = true) :
    prejudiceBarred w b = false := by
  simp [prejudiceBarred, Conduct.excepted, h]

/-- Art. 16(10)(b): disregard of a risk without profound professional failure stays protected. -/
theorem no_profound_failure_protected (w : Worker) (h1 : w.employeeOrContracted = true)
    (h2 : w.reportedOrMentioned = true) (h3 : w.conduct.wilfulMisconduct = false)
    (h4 : w.conduct.profoundFailure = false) : prejudiceBarred w true = true := by
  simp [prejudiceBarred, Conduct.excepted, Conduct.grossDisregard, h1, h2, h3, h4]

/-- Art. 16(7): outside Art. 16(10), the bar on disciplinary and administrative use holds. -/
theorem disciplinary_barred (o : NationalOptions) (c : Conduct) (h : c.excepted = false) :
    useBarred o .disciplinary c = true ∧ useBarred o .administrative c = true := by
  simp [useBarred, h]

/-- Art. 16(7), third subparagraph: without a national extension, civil and criminal use is
    not barred by this Regulation. -/
theorem civil_not_barred_by_default (c : Conduct) :
    useBarred {} .civil c = false ∧ useBarred {} .criminal c = false := by
  simp [useBarred]

/-- Arts. 16(6) to 16(8): a national option never reduces the bar on proceedings. -/
theorem options_monotone_proceedings (i : Infringement) (o : NationalOptions)
    (h : noProceedings {} i = true) : noProceedings o i = true := by
  simp only [noProceedings, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true'] at *
  rcases h with ⟨h1, h2⟩
  refine ⟨h1, ?_⟩
  rcases h2 with h2 | h2
  · exact Or.inl h2
  · exact absurd h2 (by decide)

/-- Arts. 16(7) and 16(8): a national option never reduces the bar on use. -/
theorem options_monotone_use (o : NationalOptions) (k : Proceedings) (c : Conduct)
    (h : useBarred {} k c = true) : useBarred o k c = true := by
  cases k <;> simp_all [useBarred]

/-- Art. 16(2): personal details reach staff other than the persons designated under Art. 6(1)
    only where absolutely necessary to investigate with a view to enhancing safety. -/
def personalDetailsAccess (designatedPerson absolutelyNecessary : Bool) : Bool :=
  designatedPerson || absolutelyNecessary

/-- Arts. 16(3) and 16(4): a record may enter the national or Agency database only without
    personal details. -/
def databaseRecordAllowed (containsPersonalDetails : Bool) : Bool := !containsPersonalDetails

/-! ### Art. 19 of 32014R0376: committee procedure -/

/-- Art. 19(1) of 32014R0376: the Commission is assisted by the committee established by Article 65 of Regulation (EC) No 216/2008, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art19Committee : String := "the committee established by Article 65 of Regulation (EC) No 216/2008"

/-- Art. 19(2) of 32014R0376: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art19ExaminationProcedure : Bool := true

/-- Art. 19(2) of 32014R0376: where the committee delivers no opinion, the Commission does not adopt the draft (third subparagraph of Art. 5(4) of Regulation 182/2011). -/
def art19NoOpinionBars : Bool := true

end EuLaw.Transport.OccurrenceReporting

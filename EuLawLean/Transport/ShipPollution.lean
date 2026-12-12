import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2005/35/EC: ship-source pollution and administrative penalties

Source: Directive 2005/35/EC of the European Parliament and of the Council of 7 September 2005,
OJ L 255, 30.9.2005, p. 11, ELI <http://data.europa.eu/eli/dir/2005/35/oj>, CELEX 32005L0035.
Directive (EU) 2024/3101 replaced its title, which now reads "on the enforcement of
international standards on pollution from ships and on the introduction of administrative
penalties for pollution offences" (the 2009 title spoke of "penalties, including criminal
penalties").

Version used: the consolidated text 02005L0035-20250105, retrieved from CELLAR, which includes
Directive 2009/123/EC (OJ L 280, 27.10.2009, p. 52), Directive (EU) 2024/3101 (OJ L, 2024/3101,
16.12.2024) and the corrigenda of 2006. CELLAR records no later amending act. The OJ text of
Directive 2024/3101 was read on CELLAR for its own final provisions: Art. 1 deletes Articles 5,
5a, 5b, 8a, 8b, 8c, 11, 12, 14 and 15 of this Directive (the old exceptions of Art. 5 now sit in
Art. 4(1)); Art. 2 sets transposition by 6 July 2027; Art. 3 keeps Directive 2005/35 as amended
by Directive 2009/123 for criminal offences and penalties in Member States not bound by
Directive (EU) 2024/1203; Art. 4: entry into force on the twentieth day after publication,
5 January 2025. Recital 10 of Directive 2024/3101 explains that the criminal penalties
introduced by Directive 2009/123 now fall within the scope of Directive 2024/1203.

## Checked figures and rules

* Art. 1: purpose; Art. 1(2): more stringent national measures in conformity with Union and
  international law.
* Art. 2(2): polluting substances are those of Marpol Annexes I to V plus Exhaust Gas Cleaning
  System residue (six categories). Art. 2(5): a ship is a seagoing vessel of any flag.
  Art. 2(6): States, public bodies exercising State authority and public international
  organisations are not legal persons. Art. 2(7): company.
* Art. 3(1): internal waters including ports (in so far as the Marpol regime is applicable),
  territorial sea, straits under transit passage (to the extent a Member State exercises
  jurisdiction), exclusive economic zone or equivalent zone, high seas. Art. 3(2): any flag,
  except warships, naval auxiliaries and other State ships used, for the time being, only on
  government non-commercial service.
* Art. 4(1): a discharge into an Art. 3(1) area is an infringement unless, for its category,
  it satisfies the listed Marpol provisions: (a) Annex I Regulations 15, 34, 4.1, 4.2, 4.3 and
  Polar Code part II-A section 1.1.1; (b) Annex II Regulations 13, 3.1.1, 3.1.2, 3.1.3 and
  section 2.1; (c) Annex III Regulation 8.1; (d) Annex IV Regulations 3, 11.1, 11.3 and
  section 4.2; (e) Annex V Regulations 4.1, 4.2, 5, 6.1, 6.2, 7 and section 5.2; (f) Annex VI
  Regulations 4, 14.1, 14.4, 14.6, 3.1.1, 3.1.2 for EGCS residue. Art. 4(2): liability of the
  company or other legal or natural person.
* Art. 6(1): inspection of a ship voluntarily in a port or at an off-shore terminal on
  suspicion; Art. 6(2): apply the Directive and inform the flag State; Annex I: indicative list.
* Art. 7(1): areas (b) to (e), ship not calling at a port of the informed Member State: next
  port in another Member State, cooperate; next port in a third State, inform it and request
  measures. Art. 7(2): clear, objective evidence, ship navigating in the territorial sea or
  EEZ, infringement in the EEZ, major damage or threat of it: proceedings including detention.
  Art. 7(3): the flag State is informed in any event.
* Art. 8: administrative penalties without prejudice to Directive 2024/1203, fines on the
  company (Art. 8(2)), court route where the legal system has no administrative penalties
  (Art. 8(3)), notified by 6 July 2027. Art. 8d(1): the eight circumstances (a) to (h).
  Art. 8d(2): not too low. The text sets no amount, minimum or maximum, for any penalty.
* Art. 9: no discrimination against foreign ships; flag State notified.
* Art. 10(1)(d): by 6 July 2030, all high-confidence CleanSeaNet alerts analysed, striving to
  verify at least 25 % of them. Art. 10a(2)(d): penalties reported by 30 June of the year after
  imposition. Art. 12a(1): evaluation by 6 July 2032.
* Art. 16(1): transposition by 1 April 2007. Art. 16(2): Member States without direct access to
  the sea or without seaports need not transpose Art. 6 and Art. 7(2). Art. 17: entry into force
  on the day following publication, 1 October 2005.

## Case law (operative parts read on CELLAR in this run)

* C-15/17 Bosphorus Queen Shipping (judgment of 11 July 2018), on the text as amended by
  Directive 2009/123: point 1, "clear objective evidence" in Art. 7(2) covers the commission of a
  violation and also evidence of its consequences; point 3, resources include harvested species
  and the species dependent on them; point 4, "significant pollution" of Art. 220(5) UNCLOS is
  in principle irrelevant to Art. 7(2). Point 7 read the former Art. 1(2) as not allowing
  measures more stringent than Art. 7(2) where international law applies; Art. 1(2) was reworded
  by Directive 2024/3101, so that point is recorded only as a doc remark (`art7_2Proceedings`).
* C-308/06 Intertanko (judgment of 3 June 2008): point 1, the validity of the Directive cannot be
  assessed in the light of Marpol 73/78 or UNCLOS; point 2, nothing affects the validity of the
  original Art. 4 in the light of legal certainty. Neither point changes the rules modelled here.

Pending proposals were not checked against their text; none is modelled.

## Assumptions

1. Art. 3(2): the qualifier "used, for the time being, only on government non-commercial service"
   attaches to "other ship owned or operated by a State" only; warships and naval auxiliaries are
   excluded whatever their use (the wording of Art. 236 UNCLOS). A State ship in commercial
   service is in scope.
2. Art. 3(1)(a), (b), (d): the waters must belong to a Member State (`ofMemberState`); the
   internal waters of a third State, its territorial sea or EEZ are out of scope. Art. 3(1)(c):
   the condition is that a Member State exercises jurisdiction over the strait.
3. Art. 4(1): the regulations listed in each point are alternative grounds ("or" in points (a)
   and (b); "and" in points (d) to (f) is read as a list of grounds, since the Marpol regulations
   listed regulate different situations; point (c) lists one regulation); a discharge is excepted if it satisfies the conditions of at
   least one listed regulation of its own category. The Polar Code section is an additional
   cumulative condition only for a discharge in polar waters, where the Polar Code applies;
   points (c) and (f) cite no Polar Code section.
4. Whether a discharge satisfies a Marpol regulation, whether there is a suspicion, clear
   evidence or major damage, are findings of fact supplied as Boolean inputs.
5. Art. 4(2) with Art. 2(6): a State, a public body exercising State authority or a public
   international organisation is not a "legal person" and so is not held liable under Art. 4(2).
6. Art. 7(1): the paragraph gives no rule when the next port of call is unknown, or when the ship
   calls at a port of the informed Member State (then Art. 6 applies).
7. Art. 10(1)(d): the 25 % is a target ("striving"), not a condition of compliance.
8. Art. 7(3): "in any event" is read within the situations of Art. 7, that is a suspected
   discharge in an area of Art. 3(1)(b) to (e); a discharge outside those areas gives no Art. 7
   duty to inform the flag State (Art. 6(2) and Art. 9 cover the other cases).
-/

namespace EuLaw.Transport.ShipPollution

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Art. 3(1): maritime zones -/

/-- Art. 3(1)(a) to (e): the five kinds of sea area. -/
inductive Zone where
  /-- Art. 3(1)(a): internal waters, including ports. -/
  | internalWaters
  /-- Art. 3(1)(b): territorial sea. -/
  | territorialSea
  /-- Art. 3(1)(c): straits used for international navigation under transit passage. -/
  | strait
  /-- Art. 3(1)(d): exclusive economic zone or equivalent zone. -/
  | eez
  /-- Art. 3(1)(e): high seas. -/
  | highSeas
  deriving DecidableEq, Repr

/-- Art. 3(1): where a discharge takes place, with the qualifiers of points (a) to (d). -/
structure Location where
  /-- Art. 3(1): the kind of area. -/
  zone : Zone
  /-- Art. 3(1)(a), (b), (d): the waters are those of a Member State. -/
  ofMemberState : Bool := true
  /-- Art. 3(1)(a): the Marpol regime is applicable in those internal waters. -/
  marpolRegimeApplicable : Bool := true
  /-- Art. 3(1)(c): a Member State exercises jurisdiction over the strait. -/
  memberStateJurisdiction : Bool := true
  deriving DecidableEq, Repr

/-- Art. 3(1): the location is one of the areas covered by the Directive. -/
def Location.covered (l : Location) : Bool :=
  match l.zone with
  | .internalWaters => l.ofMemberState && l.marpolRegimeApplicable
  | .territorialSea => l.ofMemberState
  | .strait => l.memberStateJurisdiction
  | .eez => l.ofMemberState
  | .highSeas => true

/-- Art. 3(1)(e): the high seas are always covered. -/
theorem highSeas_covered (l : Location) (h : l.zone = .highSeas) : l.covered = true := by
  simp [Location.covered, h]

/-- Art. 3(1)(b): the territorial sea of a third State is not covered. -/
theorem thirdState_territorialSea_not_covered (l : Location) (h : l.zone = .territorialSea)
    (h2 : l.ofMemberState = false) : l.covered = false := by
  simp [Location.covered, h, h2]

/-! ## Art. 2 and Art. 3(2): ships -/

/-- Art. 3(2): kinds of ship relevant to the State-ship exclusion. -/
inductive ShipKind where
  /-- Art. 3(2): warship. -/
  | warship
  /-- Art. 3(2): naval auxiliary. -/
  | navalAuxiliary
  /-- Art. 3(2): other ship owned or operated by a State. -/
  | stateShip
  /-- Art. 3(2): any other ship (merchant, fishing, pleasure). -/
  | otherShip
  deriving DecidableEq, Repr

/-- Art. 2(5) and Art. 3(2): flag of the ship; the Directive applies irrespective of it. -/
inductive Flag where
  /-- Art. 3(2): flag of a Member State. -/
  | memberState
  /-- Art. 3(2), Art. 9: flag of a third State. -/
  | thirdState
  deriving DecidableEq, Repr

/-- Art. 2(5): a ship, with the facts relevant to Art. 3(2). -/
structure Ship where
  /-- Art. 3(2): kind of ship. -/
  kind : ShipKind := .otherShip
  /-- Art. 3(2): used, for the time being, only on government non-commercial service. -/
  onlyGovernmentNonCommercial : Bool := false
  /-- Art. 2(5): a seagoing vessel operating in the marine environment (including hydrofoil
      boats, air-cushion vehicles, submersibles and floating craft). -/
  seagoing : Bool := true
  /-- Art. 2(5): flag, irrelevant to the scope. -/
  flag : Flag := .memberState
  deriving DecidableEq, Repr

/-- Art. 3(2): the ship is excluded from the Directive (Assumption 1). -/
def Ship.excluded (s : Ship) : Bool :=
  match s.kind with
  | .warship => true
  | .navalAuxiliary => true
  | .stateShip => s.onlyGovernmentNonCommercial
  | .otherShip => false

/-! ## Art. 2(2): polluting substances -/

/-- Art. 2(2): categories of substance discharged. -/
inductive Substance where
  /-- Art. 2(2): Marpol Annex I, oil. -/
  | oil
  /-- Art. 2(2): Marpol Annex II, noxious liquid substances in bulk. -/
  | noxiousLiquid
  /-- Art. 2(2): Marpol Annex III, harmful substances in packaged form. -/
  | packagedHarmful
  /-- Art. 2(2): Marpol Annex IV, sewage. -/
  | sewage
  /-- Art. 2(2): Marpol Annex V, garbage. -/
  | garbage
  /-- Art. 2(2) and (3): Exhaust Gas Cleaning System residue. -/
  | egcsResidue
  /-- Art. 2(2): a substance outside those categories. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(2): the substance is a polluting substance. -/
def Substance.polluting : Substance → Bool
  | .other => false
  | _ => true

/-- Art. 4(1): a Marpol regulation, by annex number and regulation number. -/
structure MarpolReg where
  /-- Art. 4(1): the Marpol annex (1 to 6). -/
  annex : Nat
  /-- Art. 4(1): the regulation, e.g. "15" or "4.1". -/
  reg : String
  deriving DecidableEq, Repr

/-- Art. 4(1)(a) to (f): the Marpol regulations whose conditions except a discharge, by
    category of substance. -/
def exceptionRegs : Substance → List MarpolReg
  | .oil => [⟨1, "15"⟩, ⟨1, "34"⟩, ⟨1, "4.1"⟩, ⟨1, "4.2"⟩, ⟨1, "4.3"⟩]
  | .noxiousLiquid => [⟨2, "13"⟩, ⟨2, "3.1.1"⟩, ⟨2, "3.1.2"⟩, ⟨2, "3.1.3"⟩]
  | .packagedHarmful => [⟨3, "8.1"⟩]
  | .sewage => [⟨4, "3"⟩, ⟨4, "11.1"⟩, ⟨4, "11.3"⟩]
  | .garbage => [⟨5, "4.1"⟩, ⟨5, "4.2"⟩, ⟨5, "5"⟩, ⟨5, "6.1"⟩, ⟨5, "6.2"⟩, ⟨5, "7"⟩]
  | .egcsResidue => [⟨6, "4"⟩, ⟨6, "14.1"⟩, ⟨6, "14.4"⟩, ⟨6, "14.6"⟩, ⟨6, "3.1.1"⟩, ⟨6, "3.1.2"⟩]
  | .other => []

/-- Art. 4(1)(a), (b), (d), (e): the section of part II-A of the Polar Code cited for the
    category; points (c) and (f) cite none. -/
def polarCodeSection : Substance → Option String
  | .oil => some "1.1.1"
  | .noxiousLiquid => some "2.1"
  | .sewage => some "4.2"
  | .garbage => some "5.2"
  | _ => none

/-- Art. 4(1): each exception regulation belongs to the Marpol annex of its category (Annex VI
    for EGCS residue). -/
def annexOf : Substance → Nat
  | .oil => 1
  | .noxiousLiquid => 2
  | .packagedHarmful => 3
  | .sewage => 4
  | .garbage => 5
  | .egcsResidue => 6
  | .other => 0

/-- Art. 4(1): the exception lists are consistent: every listed regulation is in the annex of
    its category. -/
theorem exceptionRegs_annex (s : Substance) : (exceptionRegs s).all (·.annex == annexOf s) = true := by
  cases s <;> decide

/-! ## Arts. 3 and 4: discharges and infringements -/

/-- Art. 2(4): a discharge from a ship, with the findings needed by Arts. 3 and 4. -/
structure Discharge where
  /-- Art. 2(2): category of the substance. -/
  substance : Substance
  /-- Art. 3(1): where it took place. -/
  location : Location
  /-- Art. 3(2): the ship. -/
  ship : Ship := {}
  /-- Art. 4(1): the Marpol regulations whose discharge conditions it satisfies (finding). -/
  satisfiedRegs : List MarpolReg := []
  /-- Art. 4(1): the discharge took place in polar waters, where the Polar Code applies. -/
  inPolarWaters : Bool := false
  /-- Art. 4(1): it satisfies the Polar Code section cited for its category (finding). -/
  polarCodeMet : Bool := false
  deriving Repr

/-- Art. 3: the discharge falls within the scope of the Directive. -/
def Discharge.inScope (d : Discharge) : Bool :=
  d.substance.polluting && d.ship.seagoing && d.location.covered && !d.ship.excluded

/-- Art. 4(1), Assumption 3: the Polar Code condition is met or does not apply. -/
def Discharge.polarOk (d : Discharge) : Bool :=
  !(d.inPolarWaters && (polarCodeSection d.substance).isSome) || d.polarCodeMet

/-- Art. 4(1)(a) to (f): the discharge satisfies an exception of its own category. -/
def Discharge.exceptionMet (d : Discharge) : Bool :=
  (exceptionRegs d.substance).any (fun r => d.satisfiedRegs.contains r) && d.polarOk

/-- Art. 4(1): the discharge is an infringement. -/
def Discharge.infringement (d : Discharge) : Bool :=
  d.inScope && !d.exceptionMet

/-- Art. 3(2): a warship is never within the scope. -/
theorem warship_not_inScope (d : Discharge) (h : d.ship.kind = .warship) :
    d.inScope = false := by
  simp [Discharge.inScope, Ship.excluded, h]

/-- Art. 3(2) and Art. 4(1): a discharge from a warship is never an infringement. -/
theorem warship_no_infringement (d : Discharge) (h : d.ship.kind = .warship) :
    d.infringement = false := by
  simp [Discharge.infringement, warship_not_inScope d h]

/-- Art. 3(2): nor is a discharge from a naval auxiliary (Assumption 1). -/
theorem navalAuxiliary_no_infringement (d : Discharge) (h : d.ship.kind = .navalAuxiliary) :
    d.infringement = false := by
  simp [Discharge.infringement, Discharge.inScope, Ship.excluded, h]

/-- Art. 4(1): a discharge within a Marpol exception is never an infringement. -/
theorem exception_no_infringement (d : Discharge) (h : d.exceptionMet = true) :
    d.infringement = false := by
  simp [Discharge.infringement, h]

/-- Art. 4(1): only a discharge within the scope can be an infringement. -/
theorem infringement_inScope (d : Discharge) (h : d.infringement = true) : d.inScope = true := by
  simp only [Discharge.infringement, Bool.and_eq_true] at h
  exact h.1

/-- Art. 2(2): a substance outside the Marpol categories and EGCS residue is never an
    infringement under the Directive. -/
theorem other_no_infringement (d : Discharge) (h : d.substance = .other) :
    d.infringement = false := by
  simp [Discharge.infringement, Discharge.inScope, Substance.polluting, h]

/-- Art. 3(2) and Art. 9: the scope does not depend on the flag of the ship. -/
theorem inScope_flag (d : Discharge) (f : Flag) :
    ({ d with ship := { d.ship with flag := f } } : Discharge).inScope = d.inScope := by
  simp [Discharge.inScope, Ship.excluded]

/-- Art. 3(2) and Art. 9: nor does the qualification as an infringement. -/
theorem infringement_flag (d : Discharge) (f : Flag) :
    ({ d with ship := { d.ship with flag := f } } : Discharge).infringement = d.infringement := by
  simp [Discharge.infringement, Discharge.inScope, Discharge.exceptionMet, Discharge.polarOk,
    Ship.excluded]

/-- Art. 4(1): in scope and without an exception of its category, the discharge is an
    infringement. -/
theorem infringement_of (d : Discharge) (h1 : d.inScope = true) (h2 : d.exceptionMet = false) :
    d.infringement = true := by
  simp [Discharge.infringement, h1, h2]

/-! ## Art. 4(2) with Art. 2(6) and (7): who is liable -/

/-- Art. 2(6), (7) and Art. 4(2): kinds of person. -/
inductive Person where
  /-- Art. 2(7): the shipowner, manager, bareboat charterer or other operator. -/
  | company
  /-- Art. 2(6): another legal entity. -/
  | legalPerson
  /-- Art. 4(2): a natural person (master, crew member). -/
  | naturalPerson
  /-- Art. 2(6): a State itself. -/
  | state
  /-- Art. 2(6): a public body in the exercise of State authority. -/
  | publicBody
  /-- Art. 2(6): a public international organisation. -/
  | internationalOrganisation
  deriving DecidableEq, Repr

/-- Art. 4(2) with Art. 2(6): the person can be held liable for an infringement (Assumption 5). -/
def Person.liable : Person → Bool
  | .company | .legalPerson | .naturalPerson => true
  | _ => false

/-! ## Art. 6 and Art. 16(2): port State enforcement -/

/-- Art. 16(2): the Member State acting. -/
structure MemberStateProfile where
  /-- Art. 16(2): it has direct access to the sea. -/
  directSeaAccess : Bool := true
  /-- Art. 16(2): it has seaports. -/
  seaports : Bool := true
  deriving DecidableEq, Repr

/-- Art. 16(2): the Member State must transpose Art. 6 and Art. 7(2). -/
def MemberStateProfile.bound (m : MemberStateProfile) : Bool := m.directSeaAccess && m.seaports

/-- Art. 6(1): facts in port. -/
structure PortCase where
  /-- Art. 6(1): the ship is voluntarily within a port or at an off-shore terminal. -/
  voluntarilyInPortOrTerminal : Bool
  /-- Art. 6(1), Annex I: irregularities or information give rise to a suspicion. -/
  suspicion : Bool
  /-- Art. 6(1): where the suspected discharge took place. -/
  suspectedLocation : Location
  /-- Art. 6(2): the inspection reveals facts that could indicate an Art. 4 infringement. -/
  factsIndicateInfringement : Bool := false
  deriving Repr

/-- Art. 6(1) with Art. 16(2): an appropriate inspection or other action must be undertaken. -/
def inspectionRequired (m : MemberStateProfile) (c : PortCase) : Bool :=
  m.bound && c.voluntarilyInPortOrTerminal && c.suspicion && c.suspectedLocation.covered

/-- Art. 6(2): actions after the inspection. -/
inductive PortAction where
  /-- Art. 6(1): inspection or other appropriate action. -/
  | inspect
  /-- Art. 6(2): apply the provisions of the Directive (Art. 8 penalties). -/
  | applyDirective
  /-- Art. 6(2): inform the competent authorities of the flag State. -/
  | informFlagState
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): what the port Member State must do. -/
def portActions (m : MemberStateProfile) (c : PortCase) : List PortAction :=
  if inspectionRequired m c then
    if c.factsIndicateInfringement then [.inspect, .applyDirective, .informFlagState]
    else [.inspect]
  else []

/-- Art. 16(2): a landlocked Member State has no Art. 6 duty. -/
theorem landlocked_no_port_duty (m : MemberStateProfile) (c : PortCase)
    (h : m.directSeaAccess = false) : portActions m c = [] := by
  simp [portActions, inspectionRequired, MemberStateProfile.bound, h]

/-- Art. 6(2): whenever the Directive is applied after an inspection, the flag State is informed. -/
theorem applyDirective_informs (m : MemberStateProfile) (c : PortCase)
    (h : PortAction.applyDirective ∈ portActions m c) : PortAction.informFlagState ∈ portActions m c := by
  unfold portActions at *
  by_cases h1 : inspectionRequired m c = true <;> by_cases h2 : c.factsIndicateInfringement = true <;>
    simp_all

/-! ## Art. 7: coastal State enforcement for ships in transit -/

/-- Art. 7(1): the next port of call of a ship not calling at a port of the informed Member State. -/
inductive NextPort where
  /-- Art. 7(1): the ship calls at a port of the Member State holding the information (Art. 6). -/
  | informedMemberState
  /-- Art. 7(1)(a): next port in another Member State. -/
  | otherMemberState
  /-- Art. 7(1)(b): next port in a State outside the Union. -/
  | thirdState
  /-- Art. 7(1): next port unknown (Assumption 6). -/
  | unknown
  deriving DecidableEq, Repr

/-- Art. 7: measures of the coastal Member State. -/
inductive CoastalAction where
  /-- Art. 7(1)(a): cooperate closely with the Member State of the next port. -/
  | cooperateWithNextPortMemberState
  /-- Art. 7(1)(b): inform the next port State and request appropriate measures. -/
  | informAndRequestThirdState
  /-- Art. 7(2): submit the matter with a view to proceedings, including detention. -/
  | instituteProceedings
  /-- Art. 7(3): inform the flag State. -/
  | informFlagState
  deriving DecidableEq, Repr

/-- Art. 7(1): the suspected discharge is in an area of Art. 3(1)(b), (c), (d) or (e). -/
def transitArea (l : Location) : Bool := l.zone != .internalWaters && l.covered

/-- Art. 7(1)(a) and (b): the measure owed, if any. -/
def art7_1 (l : Location) (next : NextPort) : Option CoastalAction :=
  if transitArea l then
    match next with
    | .otherMemberState => some .cooperateWithNextPortMemberState
    | .thirdState => some .informAndRequestThirdState
    | _ => none
  else none

/-- Art. 7(1)(a): cooperation is owed exactly for a transit-area discharge whose ship's next port
    is in another Member State. -/
theorem art7_1_cooperate_iff (l : Location) (n : NextPort) :
    art7_1 l n = some .cooperateWithNextPortMemberState ↔
      (transitArea l = true ∧ n = .otherMemberState) := by
  unfold art7_1
  by_cases h : transitArea l = true <;> cases n <;> simp [h]

/-- Art. 7(1)(b): informing the third State is owed exactly for a transit-area discharge whose
    ship's next port is outside the Union. -/
theorem art7_1_inform_iff (l : Location) (n : NextPort) :
    art7_1 l n = some .informAndRequestThirdState ↔
      (transitArea l = true ∧ n = .thirdState) := by
  unfold art7_1
  by_cases h : transitArea l = true <;> cases n <;> simp [h]

/-- Art. 7(1): no Art. 7(1) measure for a discharge in internal waters. -/
theorem art7_1_internalWaters (l : Location) (n : NextPort) (h : l.zone = .internalWaters) :
    art7_1 l n = none := by
  simp [art7_1, transitArea, h]

/-- Art. 7(2): facts of a coastal case. -/
structure CoastalCase where
  /-- Art. 7(2): the area in which the ship is navigating. -/
  shipNavigatingIn : Zone
  /-- Art. 7(2): the area in which the infringement was committed. -/
  infringementIn : Zone
  /-- Art. 7(2): those areas are those of the Member State concerned. -/
  ofThisMemberState : Bool := true
  /-- Art. 7(2): an infringement resulting in a discharge was committed (Art. 4). -/
  infringement : Bool
  /-- Art. 7(2): clear, objective evidence; C-15/17 point 1: it may concern the commission of the
      violation and also its consequences. -/
  clearObjectiveEvidence : Bool
  /-- Art. 7(2): major damage or threat of major damage to the coastline or related interests, or
      to any resources of the territorial sea or EEZ; C-15/17 point 3: resources include
      dependent species; point 4: "significant pollution" is in principle irrelevant. -/
  majorDamageOrThreat : Bool
  /-- Art. 7(2): the evidence so warrants. -/
  evidenceWarrants : Bool := true
  deriving Repr

/-- Art. 7(2) with Art. 16(2): the Member State must submit the matter to its competent
    authorities with a view to proceedings, including detention, subject to Part XII, Section 7
    UNCLOS. C-15/17 point 7 read the former Art. 1(2) as not allowing more stringent measures
    where international law applies; Art. 1(2) has since been reworded. -/
def art7_2Proceedings (m : MemberStateProfile) (c : CoastalCase) : Bool :=
  m.bound && (c.shipNavigatingIn == .territorialSea || c.shipNavigatingIn == .eez) &&
    c.infringementIn == .eez && c.ofThisMemberState && c.infringement &&
    c.clearObjectiveEvidence && c.majorDamageOrThreat && c.evidenceWarrants

/-- Art. 7(2): never for an infringement on the high seas. -/
theorem art7_2_not_highSeas (m : MemberStateProfile) (c : CoastalCase)
    (h : c.infringementIn = .highSeas) : art7_2Proceedings m c = false := by
  simp [art7_2Proceedings, h]

/-- Art. 7(2): never for an infringement in internal waters. -/
theorem art7_2_not_internalWaters (m : MemberStateProfile) (c : CoastalCase)
    (h : c.infringementIn = .internalWaters) : art7_2Proceedings m c = false := by
  simp [art7_2Proceedings, h]

/-- Art. 7(2): never against a ship that has left for the high seas. -/
theorem art7_2_ship_on_highSeas (m : MemberStateProfile) (c : CoastalCase)
    (h : c.shipNavigatingIn = .highSeas) : art7_2Proceedings m c = false := by
  simp [art7_2Proceedings, h]

/-- Art. 16(2): a Member State without seaports has no Art. 7(2) duty. -/
theorem art7_2_no_seaports (m : MemberStateProfile) (c : CoastalCase) (h : m.seaports = false) :
    art7_2Proceedings m c = false := by
  simp [art7_2Proceedings, MemberStateProfile.bound, h]

/-- Art. 7(1) to (3): all measures of the coastal Member State for a suspected discharge in an
    area of Art. 3(1)(b) to (e); the flag State is then informed in any event (Art. 7(3),
    Assumption 8). Art. 16(2) does not exempt landlocked Member States from Art. 7(1). -/
def art7Actions (m : MemberStateProfile) (l : Location) (next : NextPort) (c : CoastalCase) :
    List CoastalAction :=
  if transitArea l then
    (art7_1 l next).toList ++ (if art7_2Proceedings m c then [.instituteProceedings] else []) ++
      [.informFlagState]
  else []

/-- Art. 7(3): in an Art. 7 situation the flag State is informed in any event. -/
theorem art7_informs_flagState (m : MemberStateProfile) (l : Location) (n : NextPort)
    (c : CoastalCase) (h : transitArea l = true) :
    CoastalAction.informFlagState ∈ art7Actions m l n c := by
  simp [art7Actions, h]

/-! ## Art. 8 and Art. 8d: administrative penalties -/

/-- Art. 8d(1)(a) to (h): circumstances to take into account. -/
inductive Circumstance where
  /-- Art. 8d(1)(a): nature, gravity and duration of the discharge. -/
  | natureGravityDuration
  /-- Art. 8d(1)(b): degree of culpability or fault. -/
  | culpability
  /-- Art. 8d(1)(c): damage to the environment or human health. -/
  | damage
  /-- Art. 8d(1)(d): financial capacity. -/
  | financialCapacity
  /-- Art. 8d(1)(e): economic benefits generated or expected. -/
  | economicBenefit
  /-- Art. 8d(1)(f): preventive or mitigating measures. -/
  | mitigation
  /-- Art. 8d(1)(g): level of cooperation, including obstruction. -/
  | cooperation
  /-- Art. 8d(1)(h): previous ship-source pollution infringements. -/
  | previousInfringements
  deriving DecidableEq, Repr

/-- Art. 8d(1): the eight circumstances listed. -/
def art8dCircumstances : List Circumstance :=
  [.natureGravityDuration, .culpability, .damage, .financialCapacity, .economicBenefit,
   .mitigation, .cooperation, .previousInfringements]

/-- Art. 8d(1): the list has eight entries. -/
theorem art8dCircumstances_length : art8dCircumstances.length = 8 := rfl

/-- Art. 8: a national penalty system as transposed. -/
structure PenaltySystem where
  /-- Art. 8(3): the national legal system provides for administrative penalties. -/
  hasAdministrativePenalties : Bool := true
  /-- Art. 8(1): administrative penalties are laid down and applied. -/
  administrativePenalties : Bool := true
  /-- Art. 8(3): penalties initiated by the authority and imposed by courts, with equivalent
      effect. -/
  courtRoute : Bool := false
  /-- Art. 8(2): fines imposed on the company held liable. -/
  finesOnCompany : Bool
  /-- Art. 8(1), Art. 8d(2): effective, proportionate and dissuasive, not too low (finding). -/
  effectiveProportionateDissuasive : Bool
  /-- Art. 8d(1): circumstances the competent authorities take into account. -/
  circumstances : List Circumstance := art8dCircumstances
  deriving Repr

/-- Art. 8 and Art. 8d: the system complies. -/
def PenaltySystem.compliant (p : PenaltySystem) : Bool :=
  (p.administrativePenalties || (!p.hasAdministrativePenalties && p.courtRoute)) &&
    p.finesOnCompany && p.effectiveProportionateDissuasive &&
    art8dCircumstances.all (fun c => p.circumstances.contains c)

/-- Art. 8(2): a system without fines on the company does not comply, whatever else it has. -/
theorem no_company_fines_not_compliant (p : PenaltySystem) (h : p.finesOnCompany = false) :
    p.compliant = false := by
  simp [PenaltySystem.compliant, h]

/-- Art. 8(3): the court route is open only where the legal system has no administrative
    penalties. -/
theorem courtRoute_only_without_admin (p : PenaltySystem) (h1 : p.administrativePenalties = false)
    (h2 : p.hasAdministrativePenalties = true) : p.compliant = false := by
  simp [PenaltySystem.compliant, h1, h2]

/-- Art. 8(1), and Art. 3 of Directive 2024/3101: as regards criminal offences and penalties, a
    Member State not bound by Directive 2024/1203 remains bound by this Directive as amended by
    Directive 2009/123 (recital 10 of Directive 2024/3101). -/
def criminal2009ProvisionsApply (boundBy2024_1203 : Bool) : Bool := !boundBy2024_1203

/-! ## Art. 10(1)(d): CleanSeaNet verification target -/

/-- Art. 10(1)(d): the share verified reaches 25 % of the high-confidence alerts (a target,
    Assumption 7). -/
def verificationTargetReached (alerts verified : Nat) : Bool := verified * 100 ≥ alerts * 25

/-- Art. 10(1)(d): verifying more alerts never loses the target. -/
theorem verificationTarget_mono (a v w : Nat) (h : v ≤ w)
    (hv : verificationTargetReached a v = true) : verificationTargetReached a w = true := by
  simp only [verificationTargetReached, decide_eq_true_eq] at *
  omega

/-! ## Dates: Arts. 8(3), 10(1)(d), 10a(2)(d), 12a, 16, 17; Directive 2024/3101 -/

/-- Art. 17: publication in OJ L 255 of 30 September 2005. -/
def publication : Date := ⟨2005, 9, 30⟩

/-- Art. 17: entry into force on the day following publication. -/
def entryIntoForceDate : Date := entryIntoForce publication (some .dayFollowing)

/-- Art. 17: 1 October 2005. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2005, 10, 1⟩ := by decide

/-- Art. 16(1): transposition by 1 April 2007. -/
def transposition : Date := ⟨2007, 4, 1⟩

/-- Art. 1 of Directive 2024/3101 (amending this Directive): publication on 16 December 2024. -/
def amend2024Publication : Date := ⟨2024, 12, 16⟩

/-- Art. 4 of Directive 2024/3101 (amending this Directive): entry into force on the twentieth
    day after publication. -/
def amend2024InForce : Date := entryIntoForce amend2024Publication none

/-- Art. 4 of Directive 2024/3101: 5 January 2025, the date of the consolidated version. -/
theorem amend2024InForce_eq : amend2024InForce = ⟨2025, 1, 5⟩ := by decide

/-- Art. 8(3), and Art. 2 of Directive 2024/3101: transposition of the amendments and
    notification of the court route by 6 July 2027. -/
def amend2024Transposition : Date := ⟨2027, 7, 6⟩

/-- Art. 10(1)(d): the CleanSeaNet analysis and verification duty applies by 6 July 2030. -/
def cleanSeaNetDeadline : Date := ⟨2030, 7, 6⟩

/-- Art. 12a(1): evaluation by 6 July 2032. -/
def evaluationDeadline : Date := ⟨2032, 7, 6⟩

/-- Art. 10a(2)(d): penalties imposed in a calendar year are reported by 30 June of the next
    year. -/
def penaltyReportDeadline (yearImposed : Nat) : Date := ⟨yearImposed + 1, 6, 30⟩

/-- Art. 10a(2)(d): the reporting deadline falls after every day of the year of imposition. -/
theorem penaltyReport_after_year (y m d : Nat) (hm1 : 1 ≤ m) (hm : m ≤ 12)
    (hd : d ≤ daysInMonth y m) :
    (⟨y, m, d⟩ : Date).key < (penaltyReportDeadline y).key := by
  simp only [Date.key, penaltyReportDeadline]
  have := daysInMonth_le y m
  omega

/-- Arts. 17, 16(1), Directive 2024/3101, Arts. 8(3), 10(1)(d) and 12a(1): the dates are in
    order. -/
theorem dates_in_order :
    entryIntoForceDate < transposition ∧ transposition < amend2024Publication ∧
    amend2024Publication < amend2024InForce ∧ amend2024InForce < amend2024Transposition ∧
    amend2024Transposition < cleanSeaNetDeadline ∧ cleanSeaNetDeadline < evaluationDeadline := by
  decide

/-- Art. 18 of 32005L0035: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art18Addressees : List String := ["Member States"]

end EuLaw.Transport.ShipPollution

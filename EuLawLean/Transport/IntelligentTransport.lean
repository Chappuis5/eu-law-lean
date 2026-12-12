import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2010/40/EU: Intelligent Transport Systems in road transport

Source: Directive 2010/40/EU of the European Parliament and of the Council of 7 July 2010 on the
framework for the deployment of Intelligent Transport Systems in the field of road transport and
for interfaces with other modes of transport, OJ L 207, 6.8.2010, p. 1,
ELI <http://data.europa.eu/eli/dir/2010/40/oj>, CELEX 32010L0040.

Version used: the consolidated text 02010L0040-20231220, retrieved from CELLAR, which includes
Decision (EU) 2017/2380 (OJ L 340, 20.12.2017, p. 1) and Directive (EU) 2023/2661 (OJ L,
2023/2661, 30.11.2023). CELLAR records no later amending act. Articles 13 and 14 are deleted
(the consolidated text shows a rule in their place). The final provisions of Directive 2023/2661
(its own transposition date) were not read in this run and are not modelled; the date of the
consolidated version, 20 December 2023, is the twentieth day after its publication
(`amend2023_inForce`), and Art. 7(1a)(c) and Art. 12(2) both refer to that date.

The delegated regulations adopted under the Directive (specifications for priority actions) were
not read in this run and are not modelled.

## Checked figures and rules

* Art. 1(2a): availability of data with the coverage of Annex III and deployment of services with
  the coverage of Annex IV. Art. 1(3): road transport and interfaces with other modes, without
  prejudice to national security and defence.
* Art. 2(1): four priority areas, (a) information and mobility, (b) travel, transport and traffic
  management, (c) road safety and security, (d) cooperative, connected and automated mobility.
  Art. 2(2): scope in Annex I.
* Art. 3: six priority actions (a) to (f); Annex I places (a) under point 1.1 and (b) under 1.2
  (priority area I), (c) under 3.3, (d) under 3.1, (e) and (f) under 3.2 (priority area III).
* Art. 4: definitions; point (21) availability of data (exists in a digital machine-readable
  format), point (22) national access point (NAP), point (23) accessibility of data (possible to
  request and obtain in a digital machine-readable format), point (26) primary road.
* Art. 4a(1): working programme by 21 December 2024, with elements (a) to (c); Art. 4a(2): a new
  programme before each five-year extension of the delegation.
* Art. 5(1): specifications apply to ITS applications and services when deployed, without
  prejudice to each Member State's choice to deploy, which is itself without prejudice to
  Art. 6a.
* Art. 6(2): Commission aim of 27 February 2013; proposal at the latest 12 months after the
  specifications for a priority action. Art. 6(4): four types of provisions. Art. 6(8): delegated
  acts cover no more than one priority area.
* Art. 6a(1): Annex III data. First subparagraph: only where the underlying information already
  exists. Second: data created or updated on or after the third-column date are made available
  without delay. Third: other data created or updated before the fourth-column date are made
  available after that date. Fourth: where the fourth column gives no date, a delegated act sets
  it. Fifth: the deadlines apply to existing infrastructure; for infrastructure completed later
  they are the dates of completion. Sixth: accessibility via the NAPs by the same date.
  Art. 6a(2) and Annex IV: the SRTI service on the core and comprehensive trans-European road
  network by 31 December 2026.
* Art. 7(1a): delegated acts adding data types (a), removing them (b), or defining missing dates
  (c). Art. 7(2): no more than one priority area. Art. 7(4): third-column dates not earlier than
  two years after entry into force of the delegated act; fourth-column dates not earlier than
  four years after; where the third column already has a date, the fourth is not earlier than two
  years after it and two years after entry into force, and not earlier than 31 December 2032 for
  access nodes on the entire transport network; last subparagraph: the fourth column may state
  that the legacy obligation does not apply to quickly outdated information.
* Art. 7a: interim measures in an emergency; conditions of Art. 7a(2); validity of no more than
  8 months (Art. 7a(4)); repeal once the situation ends or the specifications are amended,
  whichever comes first.
* Art. 10(1): personal data processed only where necessary for the Annex I applications, services
  and actions; Art. 10(3) and (4): anonymisation first, then pseudonymisation.
* Art. 10a: three roles of the EU C-ITS security credential management system.
* Art. 12(2): delegation for five years from 20 December 2023, report nine months before the end,
  tacit extension unless opposed three months before the end. Art. 12(3): revocation takes effect
  the day after publication or a later date stated. Art. 12(6): objection within two months of
  notification, extended by two months.
* Art. 17(1): Member State report by 21 March 2025; Art. 17(3): progress reports every three
  years; Art. 17(4): Commission report no later than 12 months after each Member State deadline.
* Art. 18(1): transposition by 27 February 2012. Art. 18a: review by 31 December 2028.
  Art. 19: entry into force on the 20th day following publication (26 August 2010).
* Annex II: the thirteen principles (a) to (m).
* Annex III: the 27 data types of points 1 to 4, each with its coverage and the dates of the
  third and fourth columns, and note 1 ("not applicable").

## Case law (operative part read on CELLAR in this run)

* C-696/15 P Czech Republic v Commission (judgment of 26 July 2017): the appeal was dismissed.
  The Court held (paragraphs 58 to 63) that the former Art. 7(1) (delegated acts, now Art. 6(8)),
  read with Art. 6(4)(c), was an adequate legal basis for the supervisory bodies of Delegated
  Regulations 885/2013 and 886/2013, as organisational provisions describing procedural
  obligations of stakeholders; and (paragraph 65) that Art. 5(1) has no effect on the content of
  the specifications. This is recorded on `ProvisionKind.organisational`.

Pending proposals were not checked against their text; none is modelled.

## Not modelled

Standards (Art. 8), non-binding measures (Art. 9), liability (Art. 11), committee procedure
(Art. 15), the Advisory Group (Art. 16), addressees (Art. 20); the content of Annex I beyond the
mapping of priority actions; the cost-benefit and data-protection considerations of Art. 7(1a)
and (5); the delegated regulations; the Annex III coverage sets themselves (the TEN-T maps of
Regulation 1315/2013, the urban node list) are inputs.

## Assumptions

1. Annex III, point 1.1: in "other motorways and sections of primary roads, where the total annual
   average daily traffic is more than 8 500 vehicles", the traffic threshold qualifies the
   sections of primary roads only; other motorways are covered whatever their traffic.
2. Annex III: a road of the core network is also part of the comprehensive network, so rows for
   "the comprehensive trans-European network" cover core roads too. This changes no result: for
   every data type the core row has dates no later than the comprehensive row
   (`core_rows_not_later`), and the obligation takes the earliest applicable row.
3. Annex III, point 1.1: the option to limit coverage in cities at the centre of Urban Nodes to
   streets with more than 7 000 vehicles a day is a Boolean `limit`; it narrows only the
   urban-node limb of the coverage, not roads already covered as TEN-T, motorway or primary road.
4. Art. 6a(1), third subparagraph: "made available without delay after that date" is due on the
   fourth-column date itself, consistently with the sixth subparagraph ("by the same date").
   The second subparagraph is due on the day the information is created or updated.
5. Art. 6a(1), fifth subparagraph: the deadline is the later of the Annex date and the completion
   date of the infrastructure (`Location.completion`).
6. Rows whose fourth column refers to delegated acts carry no legacy obligation under the
   Directive itself; such delegated acts are not modelled.
7. Art. 7(4): the 31 December 2032 floor for access nodes adds to point (a) of the second
   subparagraph; it does not replace it.
8. Art. 12(2): the five-year period from 20 December 2023 ends with 19 December 2028; "nine months"
   and "three months" before the end are counted back from the anniversary date 20 December 2028
   (20 March and 20 September 2028).
9. Art. 17(3): the three-year cycle runs from the initial deadline of 21 March 2025.
10. Art. 7a: an interim measure suspending Art. 6a obligations is modelled as switching the
    obligation off while it is in effect (`requiredSubjectTo`); this is one example of the
    countermeasures that Art. 7a(1) allows.
-/

namespace EuLaw.Transport.IntelligentTransport

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Dates of the Directive -/

/-- Art. 19: the Directive was published in OJ L 207 of 6 August 2010. -/
def published : Date := ⟨2010, 8, 6⟩

/-- Art. 19: entry into force on the 20th day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 19: the Directive entered into force on 26 August 2010. -/
theorem inForce_eq : inForce = ⟨2010, 8, 26⟩ := by decide

/-- Art. 12(2): Directive (EU) 2023/2661, from which the delegation runs, was published in the OJ
    L series on 30 November 2023. -/
def amend2023Published : Date := ⟨2023, 11, 30⟩

/-- Art. 7(1a)(c) and Art. 12(2): the reference date 20 December 2023. -/
def amend2023InForce : Date := ⟨2023, 12, 20⟩

/-- Art. 7(1a)(c), Art. 12(2): 20 December 2023 is the twentieth day after publication of
    Directive 2023/2661 and the date of the consolidated version used. -/
theorem amend2023_inForce : entryIntoForce amend2023Published none = amend2023InForce := by
  decide

/-- Art. 18(1): transposition by 27 February 2012. -/
def transposition : Date := ⟨2012, 2, 27⟩

/-- Art. 6(2): the Commission aims at adopting specifications by 27 February 2013. -/
def specificationsAim : Date := ⟨2013, 2, 27⟩

/-- Art. 6(2), second subparagraph: the proposal on deployment of a priority action is due at the
    latest 12 months after adoption of its specifications. -/
def deploymentProposalDeadline (specsAdopted : Date) : Date := specsAdopted.addMonths 12

/-- Art. 4a(1): the working programme is adopted by 21 December 2024. -/
def workingProgrammeDeadline : Date := ⟨2024, 12, 21⟩

/-- Art. 18a: review of Art. 6a, Art. 7 and Annexes III and IV by 31 December 2028. -/
def reviewDeadline : Date := ⟨2028, 12, 31⟩

/-- Helper for Annex III and IV: 31 December of a year. -/
def dec31 (y : Nat) : Date := ⟨y, 12, 31⟩

/-! ## Scope, priority areas and priority actions (Arts. 1 to 3, Annex I) -/

/-- Art. 1(3): the Directive applies to ITS in road transport and their interfaces with other
    modes, without prejudice to national security and defence. -/
def inScope (roadTransportOrInterface nationalSecurityOrDefence : Bool) : Bool :=
  roadTransportOrInterface && !nationalSecurityOrDefence

/-- Art. 2(1): the four priority areas. -/
inductive PriorityArea where
  /-- Art. 2(1)(a): priority area I, information and mobility ITS services. -/
  | informationMobility
  /-- Art. 2(1)(b): priority area II, travel, transport and traffic management ITS services. -/
  | trafficManagement
  /-- Art. 2(1)(c): priority area III, road safety and security ITS services. -/
  | roadSafety
  /-- Art. 2(1)(d): priority area IV, cooperative, connected and automated mobility. -/
  | ccam
  deriving DecidableEq, Repr

/-- Art. 2(1): the list of priority areas. -/
def PriorityArea.all : List PriorityArea :=
  [.informationMobility, .trafficManagement, .roadSafety, .ccam]

/-- Art. 2(1): there are four priority areas. -/
theorem PriorityArea.all_length : PriorityArea.all.length = 4 := rfl

/-- Art. 2(1): the list is complete. -/
theorem PriorityArea.mem_all (a : PriorityArea) : a ∈ PriorityArea.all := by
  cases a <;> decide

/-- Art. 3: the six priority actions. -/
inductive PriorityAction where
  /-- Art. 3(a): EU-wide multimodal travel information services. -/
  | multimodalTravelInfo
  /-- Art. 3(b): EU-wide real-time traffic information services. -/
  | realTimeTrafficInfo
  /-- Art. 3(c): road safety related minimum universal traffic information. -/
  | safetyTrafficInfo
  /-- Art. 3(d): interoperable EU-wide eCall. -/
  | eCall
  /-- Art. 3(e): information services for safe and secure truck parking. -/
  | truckParkingInfo
  /-- Art. 3(f): reservation services for safe and secure truck parking. -/
  | truckParkingReservation
  deriving DecidableEq, Repr

/-- Art. 3: the list of priority actions. -/
def PriorityAction.all : List PriorityAction :=
  [.multimodalTravelInfo, .realTimeTrafficInfo, .safetyTrafficInfo, .eCall, .truckParkingInfo,
   .truckParkingReservation]

/-- Art. 3: there are six priority actions. -/
theorem PriorityAction.all_length : PriorityAction.all.length = 6 := rfl

/-- Art. 3 and Annex I: the priority area of each action (points 1.1, 1.2, 3.3, 3.1, 3.2). -/
def PriorityAction.area : PriorityAction → PriorityArea
  | .multimodalTravelInfo => .informationMobility
  | .realTimeTrafficInfo => .informationMobility
  | .safetyTrafficInfo => .roadSafety
  | .eCall => .roadSafety
  | .truckParkingInfo => .roadSafety
  | .truckParkingReservation => .roadSafety

/-- Art. 3 and Annex I: no priority action falls in priority areas II or IV. -/
theorem PriorityAction.area_I_or_III (a : PriorityAction) :
    a.area = .informationMobility ∨ a.area = .roadSafety := by
  cases a <;> decide

/-! ## Definitions (Art. 4) -/

/-- Art. 4(26): facts about a road for the definition of primary road. -/
structure RoadFacts where
  /-- Art. 4(26): the road lies outside urban areas. -/
  outsideUrbanAreas : Bool
  /-- Art. 4(26): designated by a Member State. -/
  designated : Bool
  /-- Art. 4(26): connects major cities or regions, or both. -/
  connectsMajorCitiesOrRegions : Bool
  /-- Art. 4(26): classified as part of the comprehensive trans-European road network. -/
  comprehensiveTenT : Bool
  /-- Art. 4(26): classified as a motorway. -/
  motorway : Bool

/-- Art. 4(26): a primary road is outside urban areas, designated, connects major cities or
    regions, and is neither comprehensive TEN-T nor a motorway. -/
def RoadFacts.isPrimaryRoad (r : RoadFacts) : Bool :=
  r.outsideUrbanAreas && r.designated && r.connectsMajorCitiesOrRegions &&
    !r.comprehensiveTenT && !r.motorway

/-- Art. 4(21) and (23): the state of a data set. -/
structure DataState where
  /-- Art. 4(21): the data exist in a digital machine-readable format. -/
  machineReadable : Bool
  /-- Art. 4(23) and (22): the data can be requested and obtained through the NAP. -/
  obtainableViaNAP : Bool

/-- Art. 4(21): availability of data. -/
def DataState.available (s : DataState) : Bool := s.machineReadable

/-- Art. 4(23), Art. 6a(1) sixth subparagraph: accessibility of data via the NAP. -/
def DataState.accessible (s : DataState) : Bool := s.machineReadable && s.obtainableViaNAP

/-- Art. 4(21) and (23): accessible data are available. -/
theorem DataState.available_of_accessible (s : DataState) (h : s.accessible = true) :
    s.available = true := by
  simp only [DataState.accessible, DataState.available, Bool.and_eq_true] at *
  exact h.1

/-! ## Annex III: data types, coverage and dates -/

/-- Annex III: the data types listed. -/
inductive DataType where
  /-- Annex III, point 1.1: access conditions for tunnels. -/
  | tunnelAccess
  /-- Annex III, point 1.1: access conditions for bridges. -/
  | bridgeAccess
  /-- Annex III, point 1.1: speed limits. -/
  | speedLimits
  /-- Annex III, point 1.1: overtaking bans on heavy goods vehicles. -/
  | hgvOvertakingBan
  /-- Annex III, point 1.1: weight, length, width and height restrictions. -/
  | vehicleRestrictions
  /-- Annex III, point 1.1: one-way streets. -/
  | oneWayStreets
  /-- Annex III, point 1.1: freight delivery regulations. -/
  | freightDelivery
  /-- Annex III, point 1.1: direction of travel on reversible lanes. -/
  | reversibleLanes
  /-- Annex III, point 1.1: traffic circulation plans. -/
  | circulationPlans
  /-- Annex III, point 1.1: permanent access restrictions. -/
  | permanentAccessRestrictions
  /-- Annex III, point 1.1: zonal restrictions and regulated traffic zones. -/
  | zonalRestrictions
  /-- Annex III, point 1.2: road closures. -/
  | roadClosures
  /-- Annex III, point 1.2: lane closures. -/
  | laneClosures
  /-- Annex III, point 1.2: roadworks. -/
  | roadworks
  /-- Annex III, point 1.2: temporary traffic management measures. -/
  | temporaryTrafficManagement
  /-- Annex III, point 2: static data related to the parking areas. -/
  | parkingStatic
  /-- Annex III, point 2: information on safety and equipment of the parking area. -/
  | parkingSafetyEquipment
  /-- Annex III, point 2: dynamic data on availability of parking places. -/
  | parkingAvailability
  /-- Annex III, point 3: temporary slippery road. -/
  | slipperyRoad
  /-- Annex III, point 3: animal, people, obstacles, debris on the road. -/
  | obstacleOnRoad
  /-- Annex III, point 3: unprotected accident area. -/
  | unprotectedAccidentArea
  /-- Annex III, point 3: short-term road works. -/
  | shortTermRoadworks
  /-- Annex III, point 3: wrong-way driver. -/
  | wrongWayDriver
  /-- Annex III, point 3: unmanaged blockage of a road. -/
  | unmanagedBlockage
  /-- Annex III, point 3: reduced visibility. -/
  | reducedVisibility
  /-- Annex III, point 3: exceptional weather conditions. -/
  | exceptionalWeather
  /-- Annex III, point 4: location of identified access nodes for all scheduled modes. -/
  | accessNodes
  deriving DecidableEq, Repr

/-- Annex III: the list of data types. -/
def DataType.all : List DataType :=
  [.tunnelAccess, .bridgeAccess, .speedLimits, .hgvOvertakingBan, .vehicleRestrictions,
   .oneWayStreets, .freightDelivery, .reversibleLanes, .circulationPlans,
   .permanentAccessRestrictions, .zonalRestrictions, .roadClosures, .laneClosures, .roadworks,
   .temporaryTrafficManagement, .parkingStatic, .parkingSafetyEquipment, .parkingAvailability,
   .slipperyRoad, .obstacleOnRoad, .unprotectedAccidentArea, .shortTermRoadworks,
   .wrongWayDriver, .unmanagedBlockage, .reducedVisibility, .exceptionalWeather, .accessNodes]

/-- Annex III: 27 data types. -/
theorem DataType.all_length : DataType.all.length = 27 := rfl

/-- Annex III: the list is complete. -/
theorem DataType.mem_all (t : DataType) : t ∈ DataType.all := by
  cases t <;> decide

/-- Annex III: the point (1 to 4) under which a data type is listed. -/
def DataType.point : DataType → Nat
  | .parkingStatic | .parkingSafetyEquipment | .parkingAvailability => 2
  | .slipperyRoad | .obstacleOnRoad | .unprotectedAccidentArea | .shortTermRoadworks
  | .wrongWayDriver | .unmanagedBlockage | .reducedVisibility | .exceptionalWeather => 3
  | .accessNodes => 4
  | _ => 1

/-- Annex III with Annex I and Art. 7(2): the priority area of each data type (points 1 and 4
    refer to Annex I, priority area I; points 2 and 3 to priority area III). -/
def DataType.area (t : DataType) : PriorityArea :=
  if t.point = 1 || t.point = 4 then .informationMobility else .roadSafety

/-- Annex III: the trans-European road network class of a road. -/
inductive TenT where
  /-- Annex III: the trans-European core network for roads. -/
  | core
  /-- Annex III: the comprehensive trans-European network for roads (outside the core). -/
  | comprehensive
  /-- Annex III: not part of the trans-European network. -/
  | outside
  deriving DecidableEq, Repr

/-- Annex III and Art. 6a(1): a place where the underlying information arises. -/
structure Location where
  /-- Annex III: trans-European network class. -/
  tenT : TenT := .outside
  /-- Annex III: a motorway not included in the trans-European network. -/
  otherMotorway : Bool := false
  /-- Annex III and Art. 4(26): a section of a primary road. -/
  primaryRoad : Bool := false
  /-- Annex III: total annual average daily traffic, in vehicles. -/
  aadt : Nat := 0
  /-- Annex III, point 1.1: a road in a city at the centre of an Urban Node. -/
  urbanNodeCity : Bool := false
  /-- Annex III, point 4: within an urban node of Regulation 1315/2013. -/
  urbanNode : Bool := false
  /-- Art. 6a(1), fifth subparagraph: completion date of infrastructure completed later. -/
  completion : Option Date := none

/-- Annex III: the geographical coverage of a row. -/
inductive Coverage where
  /-- Annex III: the trans-European core network for roads. -/
  | core
  /-- Annex III: the core and comprehensive trans-European network (Assumption 2). -/
  | tenT
  /-- Annex III, point 1.1: the (core and) comprehensive network, other motorways, sections of
      primary roads with more than 8 500 vehicles a day, all roads in cities at the centre of
      Urban Nodes (optionally limited to more than 7 000 vehicles a day). -/
  | extended
  /-- Annex III, point 1.1: road infrastructure in the cities at the centre of Urban Nodes. -/
  | urbanNodeCities
  /-- Annex III, point 3: the core and comprehensive network and other motorways. -/
  | tenTMotorways
  /-- Annex III, point 4: urban nodes. -/
  | urbanNodes
  /-- Annex III, point 4: the entire transport network of the Union. -/
  | entireNetwork
  deriving DecidableEq, Repr

/-- Annex III: whether a coverage includes a location; `limit` is the Member State's option to
    limit urban-node city coverage to streets with more than 7 000 vehicles a day. -/
def Coverage.covers (limit : Bool) (l : Location) : Coverage → Bool
  | .core => l.tenT == .core
  | .tenT => l.tenT != .outside
  | .extended =>
      l.tenT != .outside || l.otherMotorway || (l.primaryRoad && decide (8500 < l.aadt)) ||
        (l.urbanNodeCity && (!limit || decide (7000 < l.aadt)))
  | .urbanNodeCities => l.urbanNodeCity
  | .tenTMotorways => l.tenT != .outside || l.otherMotorway
  | .urbanNodes => l.urbanNode
  | .entireNetwork => true

/-- Annex III, point 1.1: the 7 000 option only narrows coverage. -/
theorem Coverage.covers_limit {l : Location} {c : Coverage} (h : c.covers true l = true) :
    c.covers false l = true := by
  cases c with
  | extended => cases hu : l.urbanNodeCity <;> simp_all [Coverage.covers]
  | _ => simp_all [Coverage.covers]

/-- Annex III, fourth column. -/
inductive Legacy where
  /-- Annex III, fourth column: a date. -/
  | date (d : Date)
  /-- Annex III, note 1: no obligation for data created or updated before the third-column
      date. -/
  | notApplicable
  /-- Annex III and Art. 6a(1), fourth subparagraph: dates to be set by delegated acts under
      Art. 7(1a). -/
  | delegated
  deriving DecidableEq, Repr

/-- Annex III: one row (coverage, third column, fourth column). -/
structure Row where
  /-- Annex III, second column. -/
  coverage : Coverage
  /-- Annex III, third column (Art. 6a(1), second subparagraph). -/
  newData : Date
  /-- Annex III, fourth column (Art. 6a(1), third subparagraph). -/
  legacy : Legacy
  deriving DecidableEq, Repr

/-- Annex III: the rows for each data type. -/
def rows : DataType → List Row
  | .tunnelAccess | .bridgeAccess | .speedLimits | .hgvOvertakingBan | .vehicleRestrictions =>
      [⟨.core, dec31 2025, .date (dec31 2027)⟩, ⟨.extended, dec31 2026, .date (dec31 2028)⟩]
  | .oneWayStreets => [⟨.urbanNodeCities, dec31 2025, .date (dec31 2027)⟩]
  | .freightDelivery => [⟨.urbanNodeCities, dec31 2026, .delegated⟩]
  | .reversibleLanes | .permanentAccessRestrictions | .zonalRestrictions =>
      [⟨.extended, dec31 2026, .delegated⟩]
  | .circulationPlans => [⟨.extended, dec31 2028, .delegated⟩]
  | .roadClosures | .laneClosures | .roadworks =>
      [⟨.core, dec31 2025, .notApplicable⟩, ⟨.tenT, dec31 2026, .notApplicable⟩]
  | .temporaryTrafficManagement => [⟨.tenT, dec31 2028, .notApplicable⟩]
  | .parkingStatic | .parkingSafetyEquipment =>
      [⟨.core, dec31 2025, .date (dec31 2026)⟩, ⟨.tenT, dec31 2026, .date (dec31 2027)⟩]
  | .parkingAvailability => [⟨.tenT, dec31 2027, .notApplicable⟩]
  | .slipperyRoad | .obstacleOnRoad | .unprotectedAccidentArea | .shortTermRoadworks
  | .wrongWayDriver | .unmanagedBlockage => [⟨.tenTMotorways, dec31 2025, .notApplicable⟩]
  | .reducedVisibility | .exceptionalWeather => [⟨.tenTMotorways, dec31 2026, .notApplicable⟩]
  | .accessNodes =>
      [⟨.urbanNodes, dec31 2026, .delegated⟩, ⟨.entireNetwork, dec31 2028, .delegated⟩]

/-- Annex III, point 1.1: deadline for notifying the Commission of the 7 000 vehicle option
    (31 December 2028 for traffic circulation plans, 31 December 2026 otherwise; none for types
    without the urban-node limb). -/
def limitNotificationDeadline : DataType → Option Date
  | .tunnelAccess | .bridgeAccess | .speedLimits | .hgvOvertakingBan | .vehicleRestrictions
  | .reversibleLanes | .permanentAccessRestrictions | .zonalRestrictions => some (dec31 2026)
  | .circulationPlans => some (dec31 2028)
  | _ => none

/-- Helper for Assumption 2 (Annex III): where the first of two rows of a data type is a core
    row, its dates are no later than those of the second row. -/
def coreRowFirst (t : DataType) : Bool :=
  match rows t with
  | [r₁, r₂] =>
      r₁.coverage != .core || decide (r₁.newData ≤ r₂.newData) &&
        (match r₁.legacy, r₂.legacy with
         | .date a, .date b => decide (a ≤ b)
         | .notApplicable, .notApplicable => true
         | _, _ => false)
  | _ => true

/-- Annex III and Assumption 2: wherever a data type has a core row and a comprehensive row, the
    core row's dates are no later, so reading "comprehensive" as including the core changes
    nothing. -/
theorem core_rows_not_later : DataType.all.all coreRowFirst = true := by decide

/-! ## Art. 6a(1): the availability obligation -/

/-- Art. 6a(1), fifth subparagraph: the effective deadline, in days, is the later of the Annex
    date and the completion date of infrastructure completed later. -/
def Location.effectiveDays (l : Location) (d : Date) : Nat :=
  match l.completion with
  | some c => max d.toDays c.toDays
  | none => d.toDays

/-- Art. 6a(1): an item of underlying information. -/
structure Info where
  /-- Annex III: the data type. -/
  dataType : DataType
  /-- Annex III: where the information arises. -/
  location : Location
  /-- Art. 6a(1), second and third subparagraphs: the day the information was created or
      last updated. -/
  createdOrUpdated : Date

/-- Art. 6a(1), third subparagraph, and Annex III, fourth column and note 1: the day by which
    legacy data (created or updated before the fourth-column date) are due, if any. -/
def Legacy.dueDays (l : Location) (c : Date) : Legacy → Option Nat
  | .date f => if c.toDays < l.effectiveDays f then some (l.effectiveDays f) else none
  | _ => none

/-- Art. 6a(1), second and third subparagraphs: the day by which one Annex III row requires the
    item to be available, if any. -/
def Row.dueDays (limit : Bool) (i : Info) (r : Row) : Option Nat :=
  if r.coverage.covers limit i.location then
    if i.location.effectiveDays r.newData ≤ i.createdOrUpdated.toDays then
      some i.createdOrUpdated.toDays
    else r.legacy.dueDays i.location i.createdOrUpdated
  else none

/-- Helper for Art. 6a(1): the earlier of two optional days. -/
def optMin : Option Nat → Option Nat → Option Nat
  | some a, some b => some (min a b)
  | some a, none => some a
  | none, b => b

/-- Art. 6a(1): the day by which the item must be available, the earliest over the Annex III
    rows of its type (`none`: no obligation under the Directive as it stands). -/
def dueDays (limit : Bool) (i : Info) : Option Nat :=
  (rows i.dataType).foldr (fun r acc => optMin (r.dueDays limit i) acc) none

/-- Art. 6a(1): the due date as a calendar date. -/
def dueDate (limit : Bool) (i : Info) : Option Date := (dueDays limit i).map Date.ofDays

/-- Art. 6a(1): the item must be available on `asOf`. -/
def required (limit : Bool) (i : Info) (asOf : Date) : Bool :=
  match dueDays limit i with
  | some n => decide (n ≤ asOf.toDays)
  | none => false

/-- Art. 6a(1), sixth subparagraph: accessibility via the NAP is due by the same date. -/
def napAccessRequired (limit : Bool) (i : Info) (asOf : Date) : Bool := required limit i asOf

/-- Art. 6a(1), sixth subparagraph: the NAP obligation follows the availability obligation. -/
theorem napAccessRequired_eq (limit : Bool) (i : Info) (asOf : Date) :
    napAccessRequired limit i asOf = required limit i asOf := rfl

/-- Art. 6a(1) with Art. 4(21) and (23): compliance on a date; where data are due, they must be
    available and accessible via the NAP. -/
def compliant (limit : Bool) (i : Info) (s : DataState) (asOf : Date) : Bool :=
  !required limit i asOf || (s.available && s.accessible)

/-- Art. 6a(1): once required, always required (for Annex III as it stands; Art. 7(1a)(b) may
    remove data types and Art. 7a may suspend obligations, see `requiredSubjectTo`). -/
theorem required_mono {limit : Bool} {i : Info} {a b : Date} (hab : a ≤ b)
    (h : required limit i a = true) : required limit i b = true := by
  unfold required at h ⊢
  have hab' : a.toDays ≤ b.toDays := hab
  cases hd : dueDays limit i with
  | none => simp [hd] at h
  | some n =>
    simp only [hd, decide_eq_true_eq] at h ⊢
    omega

/-- Helper for Art. 6a(1): a lower bound survives `optMin`. -/
theorem optMin_lower {k : Nat} {a b : Option Nat}
    (ha : ∀ x, a = some x → k ≤ x) (hb : ∀ x, b = some x → k ≤ x) :
    ∀ x, optMin a b = some x → k ≤ x := by
  intro x h
  cases a with
  | none => exact hb x (by simpa [optMin] using h)
  | some a' =>
    cases b with
    | none => exact ha x (by simpa [optMin] using h)
    | some b' =>
      have h1 := ha a' rfl
      have h2 := hb b' rfl
      simp only [optMin, Option.some.injEq] at h
      omega

/-- Helper for Art. 6a(1), first subparagraph: no row requires data before the information
    exists. -/
theorem Row.dueDays_ge {limit : Bool} {i : Info} {r : Row} {x : Nat}
    (h : r.dueDays limit i = some x) : i.createdOrUpdated.toDays ≤ x := by
  unfold Row.dueDays at h
  split at h
  · split at h
    · simp only [Option.some.injEq] at h
      omega
    · unfold Legacy.dueDays at h
      split at h
      · split at h
        · simp only [Option.some.injEq] at h
          omega
        · simp at h
      · simp at h
  · simp at h

/-- Helper for Art. 6a(1), first subparagraph: the bound holds for the earliest row. -/
theorem foldr_dueDays_ge (limit : Bool) (i : Info) :
    ∀ (rs : List Row) (x : Nat),
      rs.foldr (fun r acc => optMin (r.dueDays limit i) acc) none = some x →
        i.createdOrUpdated.toDays ≤ x
  | [], x, h => by simp at h
  | r :: rs, x, h => by
    simp only [List.foldr_cons] at h
    exact optMin_lower (fun y hy => Row.dueDays_ge hy) (fun y hy => foldr_dueDays_ge limit i rs y hy)
      x h

/-- Art. 6a(1), first subparagraph: data are required only once the underlying information
    exists. -/
theorem required_created_le {limit : Bool} {i : Info} {asOf : Date}
    (h : required limit i asOf = true) : i.createdOrUpdated.toDays ≤ asOf.toDays := by
  unfold required at h
  cases hd : dueDays limit i with
  | none => simp [hd] at h
  | some n =>
    simp only [hd, decide_eq_true_eq] at h
    have := foldr_dueDays_ge limit i (rows i.dataType) n hd
    omega

/-! ## Art. 6a(2) and Annex IV: deployment of the SRTI service -/

/-- Art. 6a(2) and Annex IV: the date by which the SRTI service is deployed at a location, if
    it lies on the core or comprehensive trans-European road network. -/
def srtiDeadline (l : Location) : Option Date :=
  if l.tenT != .outside then some (dec31 2026) else none

/-- Art. 6a(2) and Annex IV: the SRTI service must be deployed on `asOf`. -/
def srtiRequired (l : Location) (asOf : Date) : Bool :=
  match srtiDeadline l with
  | some d => decide (d ≤ asOf)
  | none => false

/-! ## Art. 7: amendments to Annex III by delegated acts -/

/-- Art. 7(1a): the three kinds of amendment. -/
inductive AnnexAmendment where
  /-- Art. 7(1a)(a): adding a data type with its dates. -/
  | addDataType
  /-- Art. 7(1a)(b): removing a data type, where clearly justified. -/
  | removeDataType
  /-- Art. 7(1a)(c): defining dates not defined as of 20 December 2023. -/
  | defineDates
  deriving DecidableEq, Repr

/-- Art. 6(8) and Art. 7(2): a delegated act covers no more than one priority area. -/
def singleArea : List PriorityArea → Bool
  | [] => true
  | a :: rest => rest.all (· == a)

/-- Art. 7(4), first subparagraph, point (a): a third-column date set by a delegated act is not
    earlier than two years after its entry into force. -/
def validNewDataDate (actInForce third : Date) : Bool := decide (actInForce.addMonths 24 ≤ third)

/-- Art. 7(4): a fourth-column date set by a delegated act. Without a third-column date already
    in Annex III (`existingThird = none`): not earlier than four years after entry into force.
    With one: not earlier than two years after it and two years after entry into force, and
    for access nodes on the entire transport network not earlier than 31 December 2032
    (Assumption 7). -/
def validLegacyDate (actInForce : Date) (existingThird : Option Date)
    (accessNodesEntireNetwork : Bool) (fourth : Date) : Bool :=
  match existingThird with
  | none => decide (actInForce.addMonths 48 ≤ fourth)
  | some t =>
      decide (t.addMonths 24 ≤ fourth) && decide (actInForce.addMonths 24 ≤ fourth) &&
        (!accessNodesEntireNetwork || decide (dec31 2032 ≤ fourth))

/-- Art. 7(4), last subparagraph: the fourth column of a delegated act may say "not applicable"
    only where the information gets outdated quickly. -/
def validLegacyColumn (actInForce : Date) (existingThird : Option Date)
    (accessNodesEntireNetwork quicklyOutdated : Bool) : Legacy → Bool
  | .date f => validLegacyDate actInForce existingThird accessNodesEntireNetwork f
  | .notApplicable => quicklyOutdated
  | .delegated => false

/-! ## Art. 7a: interim measures -/

/-- Art. 7a(2): the conditions for an interim measure. -/
structure Emergency where
  /-- Art. 7a(2): an unforeseen emergency situation. -/
  unforeseen : Bool
  /-- Art. 7a(2): availability or integrity of ITS services subject to specifications is
      compromised. -/
  servicesCompromised : Bool
  /-- Art. 7a(2): likely to compromise the Union transport system or adverse to road safety. -/
  seriousImpact : Bool
  /-- Art. 7a(2): an incident response mechanism or a change of specifications cannot be
      expected to respond in time. -/
  ordinaryMeansInsufficient : Bool

/-- Art. 7a(2): the Commission may adopt interim measures only if all conditions are met. -/
def Emergency.allowsMeasures (e : Emergency) : Bool :=
  e.unforeseen && e.servicesCompromised && e.seriousImpact && e.ordinaryMeansInsufficient

/-- Art. 7a: an interim implementing act. -/
structure InterimMeasure where
  /-- Art. 7a(1): immediately applicable from adoption. -/
  adopted : Date
  /-- Art. 7a(4): stated period of validity in months. -/
  validityMonths : Nat
  /-- Art. 7a(4): repeal date, if repealed. -/
  repealed : Option Date := none
  /-- Art. 7a(1): whether it suspends Art. 6a obligations. -/
  suspendsDataObligations : Bool := true

/-- Art. 7a(4): the period of validity is no more than 8 months. -/
def InterimMeasure.lawfulValidity (m : InterimMeasure) : Bool := m.validityMonths ≤ 8

/-- Art. 7a(4): the end of validity, capped at 8 months. -/
def InterimMeasure.expiry (m : InterimMeasure) : Date :=
  m.adopted.addMonths (min m.validityMonths 8)

/-- Art. 7a(1) and (4): the measure is in effect on `d`. -/
def InterimMeasure.inEffect (m : InterimMeasure) (d : Date) : Bool :=
  decide (m.adopted ≤ d) && decide (d < m.expiry) &&
    (match m.repealed with
     | some r => decide (d < r)
     | none => true)

/-- Art. 7a(4): the Commission must repeal the measure once the situation has ended or the
    specifications are amended, whichever comes first. -/
def mustRepealBy (situationEnded specsAmended : Option Date) : Option Date :=
  match situationEnded, specsAmended with
  | some a, some b => some (if a ≤ b then a else b)
  | some a, none => some a
  | none, b => b

/-- Art. 6a(1) with Art. 7a(1) (Assumption 10): the obligation, unless a measure in effect
    suspends it. -/
def requiredSubjectTo (limit : Bool) (ms : List InterimMeasure) (i : Info) (asOf : Date) :
    Bool :=
  required limit i asOf && !(ms.any (fun m => m.suspendsDataObligations && m.inEffect asOf))

/-- Art. 7a(1): with no interim measure, the obligation is that of Art. 6a(1). -/
theorem requiredSubjectTo_nil (limit : Bool) (i : Info) (asOf : Date) :
    requiredSubjectTo limit [] i asOf = required limit i asOf := by
  simp [requiredSubjectTo]

/-! ## Art. 10: personal data -/

/-- Art. 10(1): personal data are processed only where necessary for the Annex I applications,
    services and actions for road safety or security, or traffic, mobility or incident
    management. -/
def processingPermitted (personal necessaryForAnnexI : Bool) : Bool :=
  !personal || necessaryForAnnexI

/-- Art. 10(3) and (4): the form in which data are processed. -/
inductive Treatment where
  /-- Art. 10(3): anonymised data. -/
  | anonymised
  /-- Art. 10(4): pseudonymised data. -/
  | pseudonymised
  /-- Art. 10(4): neither is feasible or sufficient. -/
  | identifiable
  deriving DecidableEq, Repr

/-- Art. 10(3) and (4): anonymise where feasible and sufficient, otherwise pseudonymise where
    feasible and sufficient. -/
def treatment (anonFeasible anonSuffices pseudoFeasible pseudoSuffices : Bool) : Treatment :=
  if anonFeasible && anonSuffices then .anonymised
  else if pseudoFeasible && pseudoSuffices then .pseudonymised
  else .identifiable

/-- Art. 10(3): anonymisation prevails whenever feasible and sufficient. -/
theorem treatment_anon (pf ps : Bool) : treatment true true pf ps = .anonymised := rfl

/-! ## Art. 6(4), Art. 10a and Annex II -/

/-- Art. 6(4): the types of provisions a specification may include. -/
inductive ProvisionKind where
  /-- Art. 6(4)(a): functional provisions. -/
  | functional
  /-- Art. 6(4)(b): technical provisions. -/
  | technical
  /-- Art. 6(4)(c): organisational provisions; in C-696/15 P (paragraphs 58 to 63) the Court
      held that the national supervisory bodies of Delegated Regulations 885/2013 and 886/2013
      fall under this point. -/
  | organisational
  /-- Art. 6(4)(d): service provisions. -/
  | service
  deriving DecidableEq, Repr

/-- Art. 10a: the roles of the EU C-ITS security credential management system, for which the
    Commission ensures execution of the duties. -/
inductive CItsRole where
  /-- Art. 10a(a): C-ITS certificate policy authority. -/
  | certificatePolicyAuthority
  /-- Art. 10a(b): C-ITS trust list manager. -/
  | trustListManager
  /-- Art. 10a(c): C-ITS point of contact. -/
  | pointOfContact
  deriving DecidableEq, Repr

/-- Art. 10a: the specifications for priority area IV cover the security credential management
    system. -/
def scmsCoveredBy (a : PriorityArea) : Bool := a == .ccam

/-- Annex II: the principles for specifications and deployment. -/
inductive Principle where
  /-- Annex II(a): effective. -/
  | effective
  /-- Annex II(b): cost-efficient. -/
  | costEfficient
  /-- Annex II(c): proportionate. -/
  | proportionate
  /-- Annex II(d): continuity of services. -/
  | continuity
  /-- Annex II(e): interoperability. -/
  | interoperability
  /-- Annex II(f): backward compatibility. -/
  | backwardCompatibility
  /-- Annex II(g): respect national infrastructure and network characteristics. -/
  | nationalInfrastructure
  /-- Annex II(h): equality of access. -/
  | equalityOfAccess
  /-- Annex II(i): maturity. -/
  | maturity
  /-- Annex II(j): quality of timing and positioning (Galileo, EGNOS; Copernicus). -/
  | timingPositioning
  /-- Annex II(k): intermodality. -/
  | intermodality
  /-- Annex II(l): coherence. -/
  | coherence
  /-- Annex II(m): transparency and trust. -/
  | transparency
  deriving DecidableEq, Repr

/-- Annex II: the list of principles. -/
def Principle.all : List Principle :=
  [.effective, .costEfficient, .proportionate, .continuity, .interoperability,
   .backwardCompatibility, .nationalInfrastructure, .equalityOfAccess, .maturity,
   .timingPositioning, .intermodality, .coherence, .transparency]

/-- Annex II: thirteen principles, (a) to (m). -/
theorem Principle.all_length : Principle.all.length = 13 := rfl

/-- Annex II, with Arts. 5(1), 6(6) and 8(2): a measure complies only if it meets every
    principle (each assessed as a Boolean input). -/
def compliesAnnexII (meets : Principle → Bool) : Bool := Principle.all.all meets

/-- Annex II: failing one principle is enough to fail compliance. -/
theorem not_complies_of_fail (meets : Principle → Bool) (p : Principle) (h : meets p = false) :
    compliesAnnexII meets = false := by
  cases p <;> simp_all [compliesAnnexII, Principle.all]

/-! ## Art. 5(1): application of specifications -/

/-- Art. 5(1): specifications apply to an ITS application or service when it is deployed; the
    choice to deploy is the Member State's, without prejudice to Art. 6a. -/
def specificationsApply (deployed : Bool) : Bool := deployed

/-! ## Art. 12: exercise of the delegation -/

/-- Art. 12(2): the delegation runs for five years from 20 December 2023. -/
def delegationStart : Date := amend2023InForce

/-- Art. 12(2) (Assumption 8): the anniversary date ending period `k` (0 for the first period),
    with tacit extension for identical periods. -/
def periodBoundary (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 12(2): the Commission's report is due nine months before the end of period `k`. -/
def delegationReportDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 12(2): Parliament or Council oppose an extension three months before the end of
    period `k`. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 12(2): for the first period, report (20 March 2028) before opposition (20 September
    2028) before the boundary (20 December 2028). -/
theorem delegation_first_period :
    delegationReportDeadline 0 = ⟨2028, 3, 20⟩ ∧ oppositionDeadline 0 = ⟨2028, 9, 20⟩ ∧
      periodBoundary 0 = ⟨2028, 12, 20⟩ := by decide

/-- Art. 12(3): a revocation decision takes effect on the day following publication or a later
    date specified in it. -/
def revocationEffect (pub : Date) (later : Option Date) : Date :=
  match later with
  | some d => if pub.addDays 1 ≤ d then d else pub.addDays 1
  | none => pub.addDays 1

/-- Art. 12(6): the end of the objection period, two months after notification, four if
    extended. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 12(6): a delegated act may enter into force on `d` if no objection was expressed and
    either the period has expired or both institutions have said they will not object. -/
def mayEnterIntoForce (notified : Date) (extended objected : Bool)
    (bothNoObjection : Option Date) (d : Date) : Bool :=
  !objected &&
    (decide (objectionPeriodEnd notified extended ≤ d) ||
      (match bothNoObjection with
       | some n => decide (n ≤ d)
       | none => false))

/-! ## Art. 17: reporting -/

/-- Art. 17(1): the initial Member State report is due by 21 March 2025. -/
def initialReportDeadline : Date := ⟨2025, 3, 21⟩

/-- Art. 17(1) and (3) (Assumption 9): the deadline of the `k`-th Member State report (0 for the
    initial report), every three years. -/
def memberStateReportDeadline (k : Nat) : Date := initialReportDeadline.addMonths (36 * k)

/-- Art. 17(4): the Commission report is due no later than 12 months after each Member State
    deadline. -/
def commissionReportDeadline (k : Nat) : Date := (memberStateReportDeadline k).addMonths 12

/-- Art. 17(1): the initial deadline is a valid date. -/
theorem initialReportDeadline_valid : initialReportDeadline.Valid := by decide

/-- Art. 17(4): the Commission report never falls due before the Member State reports. -/
theorem commission_after_memberStates (k : Nat) :
    (memberStateReportDeadline k).toDays ≤ (commissionReportDeadline k).toDays :=
  Date.toDays_le_addMonths (Date.addMonths_valid initialReportDeadline_valid _) 12

/-- Art. 17(3): every Member State report falls due on or after the initial deadline. -/
theorem memberState_after_initial (k : Nat) :
    initialReportDeadline.toDays ≤ (memberStateReportDeadline k).toDays :=
  Date.toDays_le_addMonths initialReportDeadline_valid _

/-- Art. 20 of 32010L0040: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art20Addressees : List String := ["Member States"]

end EuLaw.Transport.IntelligentTransport

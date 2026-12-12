import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive (EU) 2017/2397: professional qualifications in inland navigation

Source: Directive (EU) 2017/2397 of the European Parliament and of the Council of 12 December 2017
on the recognition of professional qualifications in inland navigation and repealing Council
Directives 91/672/EEC and 96/50/EC, OJ L 345, 27.12.2017, p. 53,
ELI <http://data.europa.eu/eli/dir/2017/2397/oj>, CELEX 32017L2397.

Version used: the consolidated text 02017L2397-20220303, retrieved from CELLAR, which includes
Directive (EU) 2021/1233 (M1, OJ L 274, 30.7.2021, p. 52: new Art. 10(3) on third-country
certificates and new Art. 38(7)) and Commission Delegated Regulation (EU) 2022/184 (M2,
OJ L 30, 11.2.2022, p. 3: Annex IV, CESNI standards ES-QIN 2018 applicable from
18 January 2022). The header of the consolidated text also records a corrigendum (C1); it touches
only point 1.3 of Annex II (services to passengers), which is not modelled. CELLAR records no
later amending act. CELLAR links no judgment of the Court of Justice to this Directive, and none
is cited. Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: subject matter, certification and recognition of the qualifications of persons
  involved in the operation of craft on Union inland waterways.
* Art. 2(1): craft in scope: vessels of 20 m or more, vessels with length x breadth x draught of
  100 m3 or more, tugs and pushers serving such vessels or floating equipment, passenger vessels,
  vessels needing an ADN certificate of approval (Directive 2008/68/EC), floating equipment.
  Art. 2(2): sport or pleasure, ferries not moving independently, armed forces, public order,
  civil defence, waterway administrations, fire and emergency services are excluded. Art. 2(3):
  in a Member State with no inland waterway linked to another Member State's network, persons
  exclusively navigating local journeys of at most 10 km from departure, or seasonally, are
  excluded.
* Art. 3(6): a passenger vessel carries more than 12 passengers. Art. 3(18): a large convoy is a
  pushed convoy whose pushed craft have a total length x total width of 7 000 m2 or more.
  Art. 3(27): seasonal navigation is at most six months each year. Art. 3(16) and (17):
  management level (boatmaster) and operational level (boatman, able boatman, helmsman).
* Art. 4(1): deck crew carry a Union certificate (Art. 11) or a certificate recognised under
  Art. 10(2) or (3). Art. 4(2): for deck crew other than boatmasters, certificate and service
  record book form a single document. Art. 4(3): STCW certificates of crew other than boatmasters
  are valid on sea-going ships operating on inland waterways. Art. 5: the same for passenger
  navigation experts and LNG experts; Art. 5(2) does not exclude boatmasters.
* Art. 6: five specific authorisations for boatmasters: (a) inland waterways with a maritime
  character, (b) stretches with specific risks, (c) radar, (d) craft using LNG as fuel, (e) large
  convoys.
* Art. 7(1): exemption for persons operating exclusively on national waterways not linked to
  another Member State's network.
* Art. 8(1): classification as maritime character where any of four criteria is met (COLREG
  applicable, maritime buoyage, terrestrial navigation needed, maritime equipment needing special
  knowledge).
* Art. 9(2): measures notified at least six months before adoption; Art. 9(4): the Commission may
  oppose within six months from notification.
* Art. 10(1): Union documents valid on all Union inland waterways. Art. 10(2): documents under the
  Regulations for Rhine Navigation Personnel with identical requirements are valid; if issued by a
  third country, subject to reciprocity. Art. 10(3) to (5): other third-country documents, after a
  Commission implementing act, subject to reciprocity. Art. 10(7): reassessment every eight years.
  Art. 10(8): suspension.
* Art. 11(1): identity, Annex I requirements, medical fitness. Art. 11(4): a deck crew certificate
  is valid until the next medical examination under Art. 23. Art. 11(5): a boatmaster certificate
  is valid for at most 13 years. Art. 11(6): certificates for specific operations are valid for at
  most five years.
* Art. 12(1) and (2): evidence for specific authorisations, including holding a boatmaster
  certificate or meeting its requirements. Art. 12(4): an authorisation ends with the
  boatmaster certificate. Art. 12(5): the LNG authorisation is issued as an LNG expert certificate
  valid under Art. 11(6).
* Art. 13: renewal: (a) deck crew certificates and authorisations other than LNG: identity and
  medical fitness; (b) specific operations: identity and Annex I requirements.
* Art. 14: withdrawal, and temporary suspension for safety or public order.
* Art. 17(3): practical examination for the boatmaster certificate, the radar authorisation, the
  LNG expert and the passenger navigation expert.
* Art. 22(2): navigation time validated up to 15 months before the request. Art. 22(6): a single
  active service record book per crew member and a single active logbook per craft.
* Art. 23(2): medical certificate for the first deck crew certificate, for the boatmaster
  certificate, and for renewals in the case of Art. 23(3); dated no earlier than three months
  before the application. Art. 23(3): from the age of 60 at least every five years, from the age of
  70 every two years.
* Art. 37: Directives 91/672/EEC and 96/50/EC repealed with effect from 18 January 2022.
* Art. 38(1): boatmasters' certificates issued before 18 January 2022 remain valid on the
  waterways for which they were valid for a maximum of ten years; conversion before
  18 January 2032. Art. 38(3): other crew members, ten years; upgrade only with 540 days
  (180 inland) for boatman, 900 (540) for able boatman, 1 080 (720) for helmsman, reducible by
  at most 360 days for a recognised diploma, not more than the training. Art. 38(4): old service
  record books and logbooks, ten years. Art. 38(5): ferry crew national certificates, 20 years.
  Art. 38(6): until 17 January 2038, STCW masters' certificates on sea-going ships, at the
  beginning or end of a maritime journey, where recognised for at least five years on
  16 January 2018. Art. 38(7): until 17 January 2032, national recognition of third-country
  documents issued before 18 January 2024, limited to the Member State's own waterways.
* Art. 39(1): transposition by 17 January 2022. Art. 40: entry into force on the twentieth day
  following publication, 16 January 2018. Art. 22(5): assessment by 17 January 2026.
  Art. 28(1): first independent evaluation by 17 January 2037. Art. 35: information by
  17 January 2028, evaluation by 17 January 2030.
* Annex I (via Art. 11(1)(b) and Art. 12(1)(b)): minimum age, navigation time and other
  requirements per qualification and per route, as in `Route`. The ladder is apprentice and
  deckhand (same level), boatman, able boatman, helmsman, boatmaster. An age is stated on some
  routes only: apprentice 15, deckhand 16, boatman 17 (route (a)) or 18 (route (b)), boatmaster 18
  (routes (a) to (c)); boatman route (c), able boatman, helmsman and boatmaster route (d) state
  none (`routes_without_age`). Boatmaster route (c) needs 540 days (or 180 days plus 500 days as
  deck crew on a sea-going ship); route (b) needs 180 days on top of a helmsman certificate.

## Units

Lengths in centimetres, areas in square centimetres, volumes in cubic centimetres; navigation
time in days (Art. 3(22)); ages in completed years.

## Assumptions

1. Annex I: an age is a requirement of a route only where the route states one; the model does not
   infer an age from prerequisites. The level order is the one of the Annex I chapeau, with
   deckhand and apprentice at the same level.
2. Annex I 3.1(a): "360 days as part of this approved training programme or after completion
   thereof" is the sum of navigation time during and after the programme.
3. Art. 23(3) with Art. 11(4): the first periodic examination falls due on the 60th birthday, an
   examination taken between 60 and 70 is due again five years later but no later than the 70th
   birthday, and from 70 every two years. The lenient reading (first examination within five years
   after the 60th birthday) is `nextMedicalDueLenient`. Birthdays are computed with
   `Date.addMonths`, so a 29 February birthday falls on 28 February in common years.
4. Art. 23(2)(c): the conditions of Art. 23(3) are met when the holder is 60 or older.
5. Art. 22(2) and Art. 23(2): "up to 15 months before" and "no earlier than three months before"
   are computed with `Date.addMonths` from the earlier date.
6. Art. 38(1), (3), (4) and (5): "a maximum of 10 [20] years after" 18 January 2022 ends on
   17 January 2032 [2042] included, consistent with "before 18 January 2032" in Art. 38(1) and with
   "until 17 January 2032" in Art. 38(7). A computation under Regulation (EEC, Euratom)
   No 1182/71 (Art. 3(2)(c), the day from which the period runs) would end it on
   18 January 2032 instead.
7. Art. 38(3): "similar to or lower" competence requirements are compared with the Annex I level
   of the qualification the old certificate corresponds to (an input). The diploma reduction of up
   to 360 days, capped by the duration of the specialised training in days, reduces both the total
   and the inland sub-minimum (saturating).
8. Art. 2(1)(c), Art. 8(1), Art. 10(2) (identical requirements), Art. 20 and the standards of
   competence of Art. 17 and Annex II are Boolean inputs.
-/

namespace EuLaw.Transport.InlandNavigationQualifications

open EuLaw.Time

/-! ## Dates -/

/-- Art. 40: publication in the Official Journal (OJ L 345, 27.12.2017). -/
def published : Date := ⟨2017, 12, 27⟩

/-- Art. 40: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 40: the Directive entered into force on 16 January 2018, the date used in Art. 31(2)
and Art. 38(6)(b). -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2018, 1, 16⟩ := by decide

/-- Art. 39(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2022, 1, 17⟩

/-- Art. 37 and Art. 38(1): repeal of Directives 91/672/EEC and 96/50/EC, reference date of the
transitional provisions. -/
def changeover : Date := ⟨2022, 1, 18⟩

/-- Helper for Art. 38: last day of a period of `y` years running from `start`. -/
def lastDayOfYears (start : Date) (y : Nat) : Date :=
  Date.ofDays ((start.addMonths (12 * y)).toDays - 1)

/-- Art. 38(1), (3) and (4): last day of the ten-year transitional period (Assumption 6). -/
def transitionalLastDay : Date := lastDayOfYears changeover 10

/-- Art. 38(1): the ten years end on 17 January 2032. -/
theorem transitionalLastDay_eq : transitionalLastDay = ⟨2032, 1, 17⟩ := by decide

/-- Art. 38(1): conversion requests must be made before this date. -/
def conversionDeadline : Date := ⟨2032, 1, 18⟩

/-- Art. 38(5): last day of the twenty-year period for ferry crew certificates. -/
def ferryLastDay : Date := lastDayOfYears changeover 20

/-- Art. 38(5): the twenty years end on 17 January 2042. -/
theorem ferryLastDay_eq : ferryLastDay = ⟨2042, 1, 17⟩ := by decide

/-- Art. 38(6): last day of the STCW masters' derogation. -/
def stcwMasterLastDay : Date := ⟨2038, 1, 17⟩

/-- Art. 38(7): last day of national recognition of third-country documents. -/
def thirdCountryLastDay : Date := ⟨2032, 1, 17⟩

/-- Art. 38(7): third-country documents must have been issued before this date. -/
def thirdCountryIssueCutoff : Date := ⟨2024, 1, 18⟩

/-- Art. 22(5): Commission assessment of tamper-proof electronic tools. -/
def electronicToolsAssessment : Date := ⟨2026, 1, 17⟩

/-- Art. 35(2): Member States' information for monitoring. -/
def monitoringInformation : Date := ⟨2028, 1, 17⟩

/-- Art. 35(1): Commission evaluation. -/
def commissionEvaluation : Date := ⟨2030, 1, 17⟩

/-- Art. 28(1): first independent evaluation, then at least every ten years. -/
def firstIndependentEvaluation : Date := ⟨2037, 1, 17⟩

/-- Art. 38(1) and (7): the two transitional periods end on the same day. -/
theorem thirdCountry_same_end : thirdCountryLastDay = transitionalLastDay := by decide

/-- Arts. 37 to 40: the dates are in order. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < changeover ∧
    changeover < thirdCountryIssueCutoff ∧ thirdCountryIssueCutoff < transitionalLastDay ∧
    transitionalLastDay < conversionDeadline ∧ conversionDeadline < stcwMasterLastDay ∧
    stcwMasterLastDay < ferryLastDay := by decide

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 3(2), (3) and (23): a craft is a vessel or floating equipment. -/
inductive CraftKind where
  | vessel
  | floatingEquipment
  deriving DecidableEq, Repr

/-- Art. 2(1) and Art. 3(24) to (26): the facts about a craft. -/
structure Craft where
  /-- Art. 3(2). -/
  kind : CraftKind := .vessel
  /-- Art. 3(24), in centimetres. -/
  lengthCm : Nat := 0
  /-- Art. 3(25), in centimetres. -/
  breadthCm : Nat := 0
  /-- Art. 3(26), in centimetres. -/
  draughtCm : Nat := 0
  /-- Art. 3(4) and (5): a tug or pusher. -/
  tugOrPusher : Bool := false
  /-- Art. 2(1)(c)(i) to (iii): it tows, pushes or moves alongside craft of points (a), (b) or
  floating equipment. -/
  servesScopeCraft : Bool := false
  /-- Art. 3(6): number of passengers it is constructed and equipped to carry. -/
  maxPassengers : Nat := 0
  /-- Art. 2(1)(e): certificate of approval required under Directive 2008/68/EC. -/
  adnApproval : Bool := false
  deriving Repr

/-- Art. 3(6): a passenger vessel carries more than 12 passengers. -/
def Craft.passengerVessel (c : Craft) : Bool := decide (12 < c.maxPassengers)

/-- Art. 2(1)(a): 20 metres in centimetres. -/
def lengthThresholdCm : Nat := 2000

/-- Art. 2(1)(b): 100 cubic metres in cubic centimetres. -/
def volumeThresholdCm3 : Nat := 100 * 1000000

/-- Art. 2(1): the craft is of a type covered by the Directive. -/
def Craft.inScope (c : Craft) : Bool :=
  match c.kind with
  | .floatingEquipment => true
  | .vessel =>
    decide (lengthThresholdCm ≤ c.lengthCm) ||
    decide (volumeThresholdCm3 ≤ c.lengthCm * c.breadthCm * c.draughtCm) ||
    (c.tugOrPusher && c.servesScopeCraft) || c.passengerVessel || c.adnApproval

/-- Art. 2(1)(f): floating equipment is always in scope. -/
theorem floatingEquipment_inScope (c : Craft) (h : c.kind = .floatingEquipment) :
    c.inScope = true := by
  simp [Craft.inScope, h]

/-- Art. 2(1)(a): a vessel of 20 metres or more is in scope. -/
theorem long_vessel_inScope (c : Craft) (hk : c.kind = .vessel) (h : 2000 ≤ c.lengthCm) :
    c.inScope = true := by
  simp [Craft.inScope, hk, lengthThresholdCm, h]

/-- Art. 2(2) and (3): the facts about the person's activity. -/
structure Activity where
  /-- Art. 2(2)(a). -/
  sportOrPleasure : Bool := false
  /-- Art. 2(2)(b). -/
  nonIndependentFerry : Bool := false
  /-- Art. 2(2)(c): armed forces, public order, civil defence, waterway administrations, fire and
  emergency services. -/
  publicServiceCraft : Bool := false
  /-- Art. 2(3): the Member State has no inland waterway linked to another Member State's
  navigable network. -/
  isolatedMemberState : Bool := false
  /-- Art. 2(3)(a): exclusively limited journeys of local interest. -/
  onlyLocalJourneys : Bool := false
  /-- Art. 2(3)(a): greatest distance from the departure point, in metres. -/
  maxDistanceM : Nat := 0
  /-- Art. 2(3)(b) and Art. 3(27): months of navigation each year. -/
  monthsPerYear : Nat := 12
  deriving Repr

/-- Art. 3(27): seasonal navigation is at most six months each year. -/
def Activity.seasonal (a : Activity) : Bool := decide (a.monthsPerYear ≤ 6)

/-- Art. 2(3): the exclusion for isolated Member States (local journeys within 10 km, or seasonal
navigation). -/
def Activity.isolatedExclusion (a : Activity) : Bool :=
  a.isolatedMemberState && ((a.onlyLocalJourneys && decide (a.maxDistanceM ≤ 10000)) || a.seasonal)

/-- Art. 2: the person is covered by the Directive. -/
def covered (a : Activity) (c : Craft) : Bool :=
  c.inScope && !a.sportOrPleasure && !a.nonIndependentFerry && !a.publicServiceCraft &&
  !a.isolatedExclusion

/-- Art. 2(2)(c): crew of fire, emergency or armed forces craft are never covered. -/
theorem publicService_outside (a : Activity) (c : Craft) (h : a.publicServiceCraft = true) :
    covered a c = false := by
  simp [covered, h]

/-- Art. 2(3): the local and seasonal exclusions apply only in isolated Member States. -/
theorem isolatedExclusion_needs_isolation (a : Activity) (h : a.isolatedMemberState = false) :
    a.isolatedExclusion = false := by
  simp [Activity.isolatedExclusion, h]

/-! ## Qualifications and routes (Annex I) -/

/-- Annex I, sections 1 to 3: the deck crew qualifications. -/
inductive DeckQualification where
  | apprentice
  | deckhand
  | boatman
  | ableBoatman
  | helmsman
  | boatmaster
  deriving DecidableEq, Repr

/-- Art. 3(16) and (17), Annex I headings: entry, operational and management level. -/
inductive Level where
  | entry
  | operational
  | management
  deriving DecidableEq, Repr

/-- Annex I, chapeau: the ascending order of the deck crew qualifications; deckhand and apprentice
are at the same level. -/
def DeckQualification.rank : DeckQualification → Nat
  | .apprentice => 0
  | .deckhand => 0
  | .boatman => 1
  | .ableBoatman => 2
  | .helmsman => 3
  | .boatmaster => 4

/-- Art. 3(16) and (17), Annex I headings 1 to 3: the level of each qualification. -/
def DeckQualification.level : DeckQualification → Level
  | .apprentice | .deckhand => .entry
  | .boatman | .ableBoatman | .helmsman => .operational
  | .boatmaster => .management

/-- Annex I: each alternative route, (a) to (d), to a deck crew qualification. -/
inductive Route where
  | apprentice
  | deckhand
  | boatmanA
  | boatmanB
  | boatmanC
  | ableBoatmanA
  | ableBoatmanB
  | helmsmanA
  | helmsmanB
  | helmsmanC
  | boatmasterA
  | boatmasterB
  | boatmasterC
  | boatmasterD
  deriving DecidableEq, Repr

/-- Annex I: the list of all routes. -/
def Route.all : List Route :=
  [.apprentice, .deckhand, .boatmanA, .boatmanB, .boatmanC, .ableBoatmanA, .ableBoatmanB,
   .helmsmanA, .helmsmanB, .helmsmanC, .boatmasterA, .boatmasterB, .boatmasterC, .boatmasterD]

/-- Annex I: the qualification a route leads to. -/
def Route.qualification : Route → DeckQualification
  | .apprentice => .apprentice
  | .deckhand => .deckhand
  | .boatmanA | .boatmanB | .boatmanC => .boatman
  | .ableBoatmanA | .ableBoatmanB => .ableBoatman
  | .helmsmanA | .helmsmanB | .helmsmanC => .helmsman
  | .boatmasterA | .boatmasterB | .boatmasterC | .boatmasterD => .boatmaster

/-- Annex I 1.1, 1.2, 2.1(a), 2.1(b) and 3.1(a) to (c): the minimum age stated by a route, if
any (Assumption 1). -/
def Route.statedAge : Route → Option Nat
  | .apprentice => some 15
  | .deckhand => some 16
  | .boatmanA => some 17
  | .boatmanB => some 18
  | .boatmasterA | .boatmasterB | .boatmasterC => some 18
  | _ => none

/-- Annex I: the routes stating no minimum age. -/
theorem routes_without_age :
    Route.all.filter (fun r => r.statedAge.isNone) =
      [.boatmanC, .ableBoatmanA, .ableBoatmanB, .helmsmanA, .helmsmanB, .helmsmanC,
       .boatmasterD] := by decide

/-- Annex I: a higher qualification never states a lower minimum age than a strictly lower
qualification. -/
theorem statedAge_monotone (r s : Route) (a b : Nat)
    (hrs : r.qualification.rank < s.qualification.rank)
    (ha : r.statedAge = some a) (hb : s.statedAge = some b) : a ≤ b := by
  cases r <;> cases s <;>
    simp_all [Route.qualification, DeckQualification.rank, Route.statedAge] <;> omega

/-- Annex I, chapeau: the property fails for qualifications at the same level (deckhand 16,
apprentice 15). -/
theorem same_level_counterexample :
    DeckQualification.deckhand.rank = DeckQualification.apprentice.rank ∧
    Route.deckhand.statedAge = some 16 ∧ Route.apprentice.statedAge = some 15 := by decide

/-- Annex I: the lowest age floor over the routes of a qualification (0 where one route states no
age). -/
def ageFloor (q : DeckQualification) : Nat :=
  match Route.all.filter (fun r => r.qualification == q) with
  | [] => 0
  | r :: rs => rs.foldl (fun acc s => min acc (s.statedAge.getD 0)) (r.statedAge.getD 0)

/-- Annex I: because boatman route (c) and boatmaster route (d) state no age, the age floor of a
qualification is not monotone in its level. -/
theorem ageFloor_not_monotone :
    DeckQualification.deckhand.rank < DeckQualification.boatmaster.rank ∧
    ageFloor .boatmaster < ageFloor .deckhand := by decide

/-- Annex I 3.1(a) to (c): every boatmaster route that states an age states 18. -/
theorem boatmaster_age (r : Route) (n : Nat) (hq : r.qualification = .boatmaster)
    (h : r.statedAge = some n) : n = 18 := by
  cases r <;> simp_all [Route.qualification, Route.statedAge]

/-- Annex I 2.1(a), (c), 2.2(b), 2.3(b), 3.1(a) and (d): an approved training programme
(Art. 19) completed by the applicant. -/
structure Programme where
  /-- Duration in months. -/
  months : Nat
  /-- The standards of competence covered (Annex II). -/
  level : Level
  /-- Navigation time as part of the programme, in days. -/
  navDaysDuring : Nat
  /-- Navigation time after completion, in days. -/
  navDaysAfter : Nat := 0
  deriving Repr

/-- Art. 11(1)(b) and Annex I: the facts about an applicant for a deck crew certificate. -/
structure Applicant where
  /-- Age in completed years. -/
  age : Nat
  /-- Annex I 1.1: basic safety training under national requirements. -/
  basicSafetyTraining : Bool := false
  /-- Annex I 1.2: apprenticeship agreement providing for an approved programme. -/
  apprenticeshipAgreement : Bool := false
  /-- Annex I: the approved training programme completed, if any. -/
  programme : Option Programme := none
  /-- Art. 18: passed the administrative assessment at operational level. -/
  operationalExam : Bool := false
  /-- Art. 18: passed the administrative assessment at management level. -/
  managementExam : Bool := false
  /-- Art. 3(22): validated navigation time, in days. -/
  navDays : Nat := 0
  /-- Annex I 2.1(b) and 3.1(c): work experience as deck crew on a sea-going ship, in days. -/
  seaDeckDays : Nat := 0
  /-- Annex I 2.1(c) and 3.1(d): work experience before enrolment, in months. -/
  priorWorkMonths : Nat := 0
  /-- Annex I 2.1(c) and 3.1(d): sea-going deck crew experience before enrolment, in days. -/
  priorSeaDeckDays : Nat := 0
  /-- Annex I 2.1(c) and 3.1(d): vocational training before enrolment, in months. -/
  priorVocationalMonths : Nat := 0
  /-- Annex I 2.2(a): navigation time while qualified as boatman, in days. -/
  daysAsBoatman : Nat := 0
  /-- Annex I 2.3(a): navigation time while qualified as able boatman, in days. -/
  daysAsAbleBoatman : Nat := 0
  /-- Annex I 2.3(c): work experience as a maritime master, in days. -/
  maritimeMasterDays : Nat := 0
  /-- Annex I 3.1(b): holds a helmsman certificate (Union or recognised under Art. 10(2) or
  (3)). -/
  holdsHelmsman : Bool := false
  /-- Art. 3(10) and Annex I 2.3 and 3.1: holds a radio operator's certificate. -/
  radioCertificate : Bool := false
  deriving Repr

/-- Annex I 2.1(c) and 3.1(d): five years' work experience, 500 days on a sea-going ship as deck
crew, or three years' vocational training, before enrolment. -/
def Applicant.priorExperience (a : Applicant) : Bool :=
  decide (60 ≤ a.priorWorkMonths) || decide (500 ≤ a.priorSeaDeckDays) ||
  decide (36 ≤ a.priorVocationalMonths)

/-- Annex I: the applicant completed an approved programme of the level and minimum duration
given, with the navigation time required by `days`. -/
def Applicant.programmeSatisfies (a : Applicant) (lvl : Level) (minMonths : Nat)
    (days : Programme → Bool) : Bool :=
  match a.programme with
  | none => false
  | some p => p.level == lvl && decide (minMonths ≤ p.months) && days p

/-- Annex I: the requirements of a route other than age. -/
def Route.requirementsOtherThanAge (r : Route) (a : Applicant) : Bool :=
  match r with
  | .apprentice => a.apprenticeshipAgreement
  | .deckhand => a.basicSafetyTraining
  | .boatmanA => a.programmeSatisfies .operational 24 (fun p => decide (90 ≤ p.navDaysDuring))
  | .boatmanB =>
    a.operationalExam &&
    (decide (360 ≤ a.navDays) || (decide (180 ≤ a.navDays) && decide (250 ≤ a.seaDeckDays)))
  | .boatmanC =>
    a.priorExperience &&
    a.programmeSatisfies .operational 9 (fun p => decide (90 ≤ p.navDaysDuring))
  | .ableBoatmanA => decide (180 ≤ a.daysAsBoatman)
  | .ableBoatmanB =>
    a.programmeSatisfies .operational 36 (fun p => decide (270 ≤ p.navDaysDuring))
  | .helmsmanA => decide (180 ≤ a.daysAsAbleBoatman) && a.radioCertificate
  | .helmsmanB =>
    a.programmeSatisfies .operational 36 (fun p => decide (360 ≤ p.navDaysDuring)) &&
    a.radioCertificate
  | .helmsmanC => decide (500 ≤ a.maritimeMasterDays) && a.operationalExam && a.radioCertificate
  | .boatmasterA =>
    a.programmeSatisfies .management 36
      (fun p => decide (360 ≤ p.navDaysDuring + p.navDaysAfter)) && a.radioCertificate
  | .boatmasterB =>
    a.holdsHelmsman && decide (180 ≤ a.navDays) && a.managementExam && a.radioCertificate
  | .boatmasterC =>
    (decide (540 ≤ a.navDays) || (decide (180 ≤ a.navDays) && decide (500 ≤ a.seaDeckDays))) &&
    a.managementExam && a.radioCertificate
  | .boatmasterD =>
    a.priorExperience &&
    a.programmeSatisfies .management 18
      (fun p => decide (180 ≤ p.navDaysDuring) && decide (180 ≤ p.navDaysAfter)) &&
    a.radioCertificate

/-- Annex I: the age condition of a route (none where no age is stated). -/
def Route.ageOk (r : Route) (age : Nat) : Bool :=
  match r.statedAge with
  | none => true
  | some k => decide (k ≤ age)

/-- Annex I: the applicant meets every requirement of the route. -/
def Route.met (r : Route) (a : Applicant) : Bool :=
  r.ageOk a.age && r.requirementsOtherThanAge a

/-- Art. 11(1)(b) and Annex I: the applicant meets one of the routes to the qualification. -/
def eligible (q : DeckQualification) (a : Applicant) : Bool :=
  Route.all.any (fun r => r.qualification == q && r.met a)

/-- Annex I: an applicant who meets a route is at least the age it states. -/
theorem met_age (r : Route) (a : Applicant) (n : Nat) (h : r.met a = true)
    (hs : r.statedAge = some n) : n ≤ a.age := by
  simp [Route.met, Route.ageOk, hs] at h
  exact h.1

/-- Helper for Annex I: the requirements other than age do not depend on age. -/
theorem requirementsOtherThanAge_age (r : Route) (a : Applicant) (n : Nat) :
    r.requirementsOtherThanAge { a with age := n } = r.requirementsOtherThanAge a := by
  cases r <;> rfl

/-- Annex I: growing older never makes an applicant lose a route. -/
theorem met_mono_age (r : Route) (a : Applicant) (n : Nat) (hn : a.age ≤ n)
    (h : r.met a = true) : r.met { a with age := n } = true := by
  simp only [Route.met, Bool.and_eq_true, requirementsOtherThanAge_age] at h ⊢
  refine ⟨?_, h.2⟩
  have h1 := h.1
  simp only [Route.ageOk] at h1 ⊢
  cases hs : r.statedAge with
  | none => rfl
  | some k =>
    rw [hs] at h1
    simp at h1 ⊢
    omega

/-- Annex I 2.3 and 3.1: every helmsman and boatmaster route requires a radio operator's
certificate. -/
theorem radio_required (r : Route) (a : Applicant)
    (hq : r.qualification = .helmsman ∨ r.qualification = .boatmaster) (h : r.met a = true) :
    a.radioCertificate = true := by
  cases r <;> simp_all [Route.qualification, Route.met, Route.requirementsOtherThanAge]

/-- Annex I 3.1(b): a helmsman with 180 days of navigation time and the management examination. -/
def helmsman180 : Applicant :=
  { age := 30, navDays := 180, holdsHelmsman := true, managementExam := true,
    operationalExam := true, radioCertificate := true }

/-- Annex I 2.1(b) and 3.1(b): the helmsman of `helmsman180` may become boatmaster by route (b)
although the same navigation time would not meet boatman route (b) (360 days): navigation time
per route is not monotone in the level. -/
theorem navigation_not_monotone :
    Route.boatmasterB.met helmsman180 = true ∧ Route.boatmanB.met helmsman180 = false := by
  decide

/-- Annex I 3.1(c): a candidate with 540 days and the management examination. -/
def candidate540 : Applicant :=
  { age := 25, navDays := 540, managementExam := true, radioCertificate := true }

/-- Annex I 3.1(c): non-vacuity, `candidate540` qualifies as boatmaster. -/
theorem boatmaster_witness : eligible .boatmaster candidate540 = true := by decide

/-! ## Specific authorisations (Arts. 6 and 12, Annex I 3.2) -/

/-- Art. 6: the five specific authorisations for boatmasters. -/
inductive SpecificAuthorisation where
  | maritimeCharacter
  | specificRisks
  | radar
  | lng
  | largeConvoys
  deriving DecidableEq, Repr

/-- Art. 3(18): a pushed convoy, measured over the pushed craft. -/
structure PushedConvoy where
  /-- Total length of the pushed craft, in centimetres. -/
  totalLengthCm : Nat
  /-- Total width of the pushed craft, in centimetres. -/
  totalWidthCm : Nat
  deriving Repr

/-- Art. 3(18): 7 000 square metres in square centimetres. -/
def largeConvoyThresholdCm2 : Nat := 7000 * 10000

/-- Art. 3(18): a large convoy. -/
def PushedConvoy.large (c : PushedConvoy) : Bool :=
  decide (largeConvoyThresholdCm2 ≤ c.totalLengthCm * c.totalWidthCm)

/-- Art. 6: the facts about a voyage relevant to the specific authorisations. -/
structure Voyage where
  /-- Art. 6(a) and Art. 8: on an inland waterway with a maritime character. -/
  maritimeCharacter : Bool := false
  /-- Art. 6(b) and Art. 9: on a stretch with specific risks. -/
  specificRiskStretch : Bool := false
  /-- Art. 6(c): sailing with the aid of radar. -/
  withRadar : Bool := false
  /-- Art. 6(d): the craft uses LNG as fuel. -/
  lngFuel : Bool := false
  /-- Art. 6(e): the pushed convoy sailed, if any. -/
  convoy : Option PushedConvoy := none
  deriving Repr

/-- Art. 6(e) and Art. 3(18): the voyage is with a large convoy. -/
def Voyage.largeConvoy (v : Voyage) : Bool :=
  match v.convoy with
  | none => false
  | some c => c.large

/-- Art. 6: the specific authorisations the boatmaster must hold for the voyage. -/
def requiredAuthorisations (v : Voyage) : List SpecificAuthorisation :=
  (if v.maritimeCharacter then [.maritimeCharacter] else []) ++
  (if v.specificRiskStretch then [.specificRisks] else []) ++
  (if v.withRadar then [.radar] else []) ++
  (if v.lngFuel then [.lng] else []) ++
  (if v.largeConvoy then [.largeConvoys] else [])

/-- Art. 6: the boatmaster holds what the voyage requires. -/
def authorised (held : List SpecificAuthorisation) (v : Voyage) : Bool :=
  (requiredAuthorisations v).all (fun s => held.contains s)

/-- Art. 6: an ordinary voyage requires no specific authorisation. -/
theorem ordinary_voyage : requiredAuthorisations {} = [] := by decide

/-- Art. 12(1) and (2), Annex I 3.2: the evidence for a specific authorisation. -/
structure AuthorisationEvidence where
  /-- Art. 12(1)(c) and (2)(c): holds a boatmaster certificate (Union or Art. 10(2) or (3)) or
  meets its requirements. -/
  boatmasterBasis : Bool
  /-- Annex I 3.2.1: standards of competence for waterways with a maritime character. -/
  maritimeCompetence : Bool := false
  /-- Annex I 3.2.2: standards of competence for radar. -/
  radarCompetence : Bool := false
  /-- Art. 12(2)(b) and Art. 20: competence for the specific risks of the stretch. -/
  specificRiskCompetence : Bool := false
  /-- Annex I 3.2.3: holds an LNG expert certificate. -/
  lngExpertCertificate : Bool := false
  /-- Annex I 3.2.4: total navigation time, in days. -/
  navDays : Nat := 0
  /-- Annex I 3.2.4: navigation time while qualified as boatmaster, in days. -/
  daysAsBoatmaster : Nat := 0
  /-- Annex I 3.2.4: days steering a large convoy. -/
  daysSteeringLargeConvoy : Nat := 0
  deriving Repr

/-- Art. 12 and Annex I 3.2: the requirements for each specific authorisation. -/
def authorisationGranted (e : AuthorisationEvidence) : SpecificAuthorisation → Bool
  | .maritimeCharacter => e.boatmasterBasis && e.maritimeCompetence
  | .specificRisks => e.boatmasterBasis && e.specificRiskCompetence
  | .radar => e.boatmasterBasis && e.radarCompetence
  | .lng => e.boatmasterBasis && e.lngExpertCertificate
  | .largeConvoys =>
    e.boatmasterBasis && decide (720 ≤ e.navDays) && decide (540 ≤ e.daysAsBoatmaster) &&
    decide (180 ≤ e.daysSteeringLargeConvoy)

/-- Art. 12(1)(c) and (2)(c): no specific authorisation without a boatmaster basis. -/
theorem authorisation_needs_boatmaster (e : AuthorisationEvidence) (s : SpecificAuthorisation)
    (h : authorisationGranted e s = true) : e.boatmasterBasis = true := by
  cases s <;> simp_all [authorisationGranted]

/-- Annex I 3.2.4: the large convoy authorisation needs at least 540 days as boatmaster. -/
theorem largeConvoys_days (e : AuthorisationEvidence)
    (h : authorisationGranted e .largeConvoys = true) : 540 ≤ e.daysAsBoatmaster := by
  simp [authorisationGranted] at h
  omega

/-- Art. 17(3): documents whose demonstration of competence includes a practical examination. -/
inductive Document where
  | deck (q : DeckQualification)
  | authorisation (s : SpecificAuthorisation)
  | passengerNavigationExpert
  | lngExpert
  deriving DecidableEq, Repr

/-- Art. 17(3)(a) to (d): a practical examination is required. -/
def practicalExamRequired : Document → Bool
  | .deck .boatmaster => true
  | .authorisation .radar => true
  | .lngExpert => true
  | .passengerNavigationExpert => true
  | _ => false

/-! ## Specific operations (Art. 5, Annex I 4) -/

/-- Art. 5 and Art. 3(11), (12): the two qualifications for specific operations. -/
inductive SpecificOperation where
  | passengerNavigationExpert
  | lngExpert
  deriving DecidableEq, Repr

/-- Annex I 4.1 and 4.2: the facts about an applicant for a specific operations certificate. -/
structure OperationEvidence where
  /-- Age in completed years. -/
  age : Nat
  /-- Annex I 4.1 and 4.2: meets the Annex II standards of competence. -/
  competence : Bool := false
  /-- Annex I 4.1: passed a new administrative exam or completed a new approved programme. -/
  newExamOrProgramme : Bool := false
  /-- Annex I 4.2(a): days aboard LNG-fuelled craft during the previous five years. -/
  lngDaysFiveYears : Nat := 0
  /-- Annex I 4.2(a): days aboard LNG-fuelled craft during the previous year. -/
  lngDaysOneYear : Nat := 0
  deriving Repr

/-- Annex I 4.1 and 4.2: first certificate, at least 18 and the standards of competence. -/
def firstOperationCertificate (_ : SpecificOperation) (e : OperationEvidence) : Bool :=
  decide (18 ≤ e.age) && e.competence

/-- Annex I 4.1 and 4.2, Art. 13(b): renewal. -/
def operationRenewal : SpecificOperation → OperationEvidence → Bool
  | .passengerNavigationExpert, e => e.newExamOrProgramme
  | .lngExpert, e =>
    decide (180 ≤ e.lngDaysFiveYears) || decide (90 ≤ e.lngDaysOneYear) || e.competence

/-- Annex I 4.2: an LNG expert with 90 days in the previous year renews without a new
examination. -/
theorem lng_renewal_by_practice (e : OperationEvidence) (h : 90 ≤ e.lngDaysOneYear) :
    operationRenewal .lngExpert e = true := by
  simp [operationRenewal, h]

/-! ## Documents carried (Arts. 4, 5 and 10) -/

/-- Arts. 4 and 5: the role of the person on board. -/
inductive Role where
  | boatmaster
  | otherDeckCrew
  | passengerNavigationExpert
  | lngExpert
  deriving DecidableEq, Repr

/-- Art. 10: where a certificate comes from. -/
inductive Issuer where
  /-- Art. 10(1): issued under this Directive. -/
  | union
  /-- Art. 10(2), first subparagraph, and Art. 10(8): under the Regulations for Rhine Navigation
  Personnel with identical requirements, issued by a Member State or a Rhine authority, unless
  suspended. -/
  | rhine (suspended : Bool)
  /-- Art. 10(2), second subparagraph, and Art. 10(8): the same, issued by a third country. -/
  | rhineThirdCountry (reciprocity suspended : Bool)
  /-- Art. 10(3) to (5) and (8): national rules of a third country. -/
  | thirdCountry (implementingAct reciprocity suspended : Bool)
  /-- Art. 4(3) and Art. 5(2): STCW certificate under Directive 2008/106/EC. -/
  | stcw
  deriving DecidableEq, Repr

/-- Art. 10(1) to (3) and (8): the certificate is valid on all Union inland waterways. -/
def Issuer.validOnUnionWaterways : Issuer → Bool
  | .union => true
  | .rhine susp => !susp
  | .rhineThirdCountry r susp => r && !susp
  | .thirdCountry act r susp => act && r && !susp
  | .stcw => false

/-- Arts. 4(1), 4(3), 5(1) and 5(2): the certificate carried satisfies the obligation, on a
sea-going ship or not. -/
def carriesValidCertificate (role : Role) (seaGoingShip : Bool) (i : Issuer) : Bool :=
  match i with
  | .stcw =>
    seaGoingShip &&
    (match role with
     | .boatmaster => false
     | _ => true)
  | _ => i.validOnUnionWaterways

/-- Art. 4(2): for deck crew other than boatmasters, certificate and service record book form a
single document. -/
def singleDocument (role : Role) : Bool := role == .otherDeckCrew

/-- Art. 4(3): an STCW certificate never replaces a boatmaster certificate (outside the
transitional Art. 38(6)). -/
theorem stcw_not_for_boatmasters (sea : Bool) :
    carriesValidCertificate .boatmaster sea .stcw = false := by
  cases sea <;> rfl

/-- Art. 10(7): the Commission reassesses a recognised third country every eight years. -/
def nextThirdCountryAssessment (recognition : Date) : Date := recognition.addMonths 96

/-! ## Waterways (Arts. 7 to 9) -/

/-- Art. 8(1): the facts about a stretch of inland waterway. -/
structure Stretch where
  /-- Art. 8(1)(a): the COLREG Convention applies. -/
  colregs : Bool := false
  /-- Art. 8(1)(b): buoys and signs follow the maritime system. -/
  maritimeBuoyage : Bool := false
  /-- Art. 8(1)(c): terrestrial navigation is necessary. -/
  terrestrialNavigation : Bool := false
  /-- Art. 8(1)(d): maritime equipment needing special knowledge is necessary. -/
  maritimeEquipment : Bool := false
  deriving Repr

/-- Art. 8(1): the Member State shall classify the stretch as having a maritime character. -/
def Stretch.mustClassifyMaritime (s : Stretch) : Bool :=
  s.colregs || s.maritimeBuoyage || s.terrestrialNavigation || s.maritimeEquipment

/-- Art. 9(2): the measure was notified at least six months before its adoption. -/
def specificRiskNotifiedInTime (notification adoption : Date) : Bool :=
  decide (notification.addMonths 6 ≤ adoption)

/-- Art. 9(4): the Commission opposes within six months from the notification. -/
def oppositionInTime (notification decision : Date) : Bool :=
  decide (decision ≤ notification.addMonths 6)

/-- Art. 7(1): a Member State may exempt persons operating exclusively on national waterways not
linked to another Member State's network. -/
def exemptionPossible (onlyUnlinkedNationalWaterways : Bool) : Bool :=
  onlyUnlinkedNationalWaterways

/-! ## Validity and medical fitness (Arts. 11, 12, 22, 23) -/

/-- Helper for Art. 23(3): the `n`-th birthday (Assumption 3). -/
def birthday (birth : Date) (n : Nat) : Date := birth.addMonths (12 * n)

/-- Helper for Art. 11(4) and (5): the earlier of two dates. -/
def earlier (a b : Date) : Date := if a ≤ b then a else b

/-- Helper for Art. 11(5): the earlier date is not after the second. -/
theorem earlier_le_right (a b : Date) : earlier a b ≤ b := by
  unfold earlier
  by_cases h : a ≤ b
  · simp [h]
  · simp only [h, ite_false]
    exact Nat.le_refl _

/-- Helper for Art. 11(4): the earlier date is not after the first. -/
theorem earlier_le_left (a b : Date) : earlier a b ≤ a := by
  unfold earlier
  by_cases h : a ≤ b
  · simp only [h, ite_true]
    exact Nat.le_refl _
  · simp only [h, ite_false]
    show b.toDays ≤ a.toDays
    have : ¬ a.toDays ≤ b.toDays := h
    omega

/-- Art. 23(3): interval between medical examinations, in months, by age band (none below 60). -/
def medicalIntervalMonths (age : Nat) : Option Nat :=
  if age < 60 then none else if age < 70 then some 60 else some 24

/-- Art. 23(3): from 70 the interval is shorter than between 60 and 70. -/
theorem medicalInterval_shorter (a b : Nat) (ha : 60 ≤ a) (ha' : a < 70) (hb : 70 ≤ b) :
    medicalIntervalMonths a = some 60 ∧ medicalIntervalMonths b = some 24 := by
  unfold medicalIntervalMonths
  constructor
  · simp [show ¬ a < 60 by omega, ha']
  · simp [show ¬ b < 60 by omega, show ¬ b < 70 by omega]

/-- Art. 23(3) and Art. 11(4): the date of the next medical examination after an examination on
`exam`, for a holder born on `birth` (Assumption 3). -/
def nextMedicalDue (birth exam : Date) : Date :=
  if exam < birthday birth 60 then birthday birth 60
  else if exam < birthday birth 70 then earlier (exam.addMonths 60) (birthday birth 70)
  else exam.addMonths 24

/-- Art. 23(3), the lenient reading of Assumption 3: the five years run from the later of the
examination and the 60th birthday, and the two years from the later of the examination and the
70th birthday is not anticipated. -/
def nextMedicalDueLenient (birth exam : Date) : Date :=
  if exam < birthday birth 60 then (birthday birth 60).addMonths 60
  else if exam < birthday birth 70 then exam.addMonths 60
  else exam.addMonths 24

/-- Art. 11(4) and (5): the latest expiry of a deck crew certificate issued on `issue`. -/
def deckCertificateExpiry (q : DeckQualification) (birth issue exam : Date) : Date :=
  match q with
  | .boatmaster => earlier (nextMedicalDue birth exam) (issue.addMonths 156)
  | _ => nextMedicalDue birth exam

/-- Art. 11(5): a boatmaster certificate lasts at most 13 years. -/
theorem boatmaster_at_most_13_years (birth issue exam : Date) :
    deckCertificateExpiry .boatmaster birth issue exam ≤ issue.addMonths 156 :=
  earlier_le_right _ _

/-- Art. 11(4): no deck crew certificate outlasts the next medical examination. -/
theorem expiry_le_medical (q : DeckQualification) (birth issue exam : Date) :
    deckCertificateExpiry q birth issue exam ≤ nextMedicalDue birth exam := by
  cases q
  case boatmaster => exact earlier_le_left _ _
  all_goals
    simp only [deckCertificateExpiry]
    show (nextMedicalDue birth exam).toDays ≤ (nextMedicalDue birth exam).toDays
    exact Nat.le_refl _

/-- Art. 11(6): the latest expiry of a certificate for specific operations (five years). -/
def operationCertificateExpiry (issue : Date) : Date := issue.addMonths 60

/-- Art. 12(4) and (5): expiry of a specific authorisation, given the expiry of the boatmaster
certificate and of the LNG expert certificate. -/
def authorisationExpiry (s : SpecificAuthorisation) (boatmasterExpiry lngExpertExpiry : Date) :
    Date :=
  match s with
  | .lng => lngExpertExpiry
  | _ => boatmasterExpiry

/-- Art. 12(4): an authorisation other than LNG ends with the boatmaster certificate. -/
theorem authorisation_ends_with_certificate (s : SpecificAuthorisation) (h : s ≠ .lng)
    (b l : Date) : authorisationExpiry s b l = b := by
  cases s <;> simp_all [authorisationExpiry]

/-- Art. 23(2): the applications for which a medical certificate is presented. -/
inductive Application where
  | firstDeckCrew
  | boatmaster
  | renewal
  deriving DecidableEq, Repr

/-- Art. 23(2)(a) to (c): a medical certificate is required (Assumption 4 for renewals). -/
def medicalCertificateRequired (app : Application) (age : Nat) : Bool :=
  match app with
  | .firstDeckCrew => true
  | .boatmaster => true
  | .renewal => decide (60 ≤ age)

/-- Art. 23(2), second subparagraph: the medical certificate is dated no earlier than three
months before the application (Assumption 5). -/
def medicalCertificateTimely (certificate application : Date) : Bool :=
  decide (certificate ≤ application) && decide (application ≤ certificate.addMonths 3)

/-- Art. 22(2): navigation time on `sailed` can be validated on a request made on `request`
(Assumption 5). -/
def validatable (sailed request : Date) : Bool :=
  decide (sailed ≤ request) && decide (request ≤ sailed.addMonths 15)

/-- Art. 13: the evidence for renewal. -/
def renewalEvidence (specificOperation identity medicalFitness annexI : Bool) : Bool :=
  if specificOperation then identity && annexI else identity && medicalFitness

/-- Art. 14(1) and (2): the certificate stays in force unless withdrawn or suspended. -/
def certificateInForce (requirementsStillMet suspendedForSafetyOrOrder : Bool) : Bool :=
  requirementsStillMet && !suspendedForSafetyOrOrder

/-! ## Transitional provisions (Art. 38) -/

/-- Art. 38(1): an old boatmaster's certificate (Directive 96/50/EC, Art. 1(5) or (6)) is valid on
`d` on a waterway for which it was valid before. -/
def oldBoatmasterCertificateValid (issued d : Date) (wasValidThere : Bool) : Bool :=
  decide (issued < changeover) && decide (d ≤ transitionalLastDay) && wasValidThere

/-- Art. 38(1): the conversion request is in time. -/
def conversionInTime (request : Date) : Bool := decide (request < conversionDeadline)

/-- Art. 38(3): other crew members may rely on an old certificate on `d`. -/
def oldCrewCertificateValid (issued d : Date) : Bool :=
  decide (issued < changeover) && decide (d ≤ transitionalLastDay)

/-- Art. 38(4): an old service record book or logbook may remain active on `d`. -/
def oldRecordBookActive (issued d : Date) : Bool :=
  decide (issued < changeover) && decide (d ≤ transitionalLastDay)

/-- Art. 38(5): a national ferry crew certificate is valid on `d` on its former waterways. -/
def ferryCertificateValid (issued d : Date) (wasValidThere : Bool) : Bool :=
  decide (issued < changeover) && decide (d ≤ ferryLastDay) && wasValidThere

/-- Art. 38(6): the conditions for an STCW master's certificate on inland waterways. -/
structure StcwMasterCase where
  /-- Art. 38(6): the Member State allows it. -/
  memberStateAllows : Bool
  /-- Art. 38(6)(a): at the beginning or end of a maritime transport journey. -/
  beginningOrEndOfMaritimeJourney : Bool
  /-- Art. 38(6)(b): years of recognition on 16 January 2018 on the waterways concerned. -/
  yearsRecognisedOn2018 : Nat
  deriving Repr

/-- Art. 38(6): the STCW master's certificate may be carried instead of the Art. 4(1)
certificate on `d`. -/
def stcwMasterAccepted (c : StcwMasterCase) (d : Date) : Bool :=
  decide (d ≤ stcwMasterLastDay) && c.memberStateAllows && c.beginningOrEndOfMaritimeJourney &&
  decide (5 ≤ c.yearsRecognisedOn2018)

/-- Art. 38(7): national recognition of a third-country document on the Member State's own
waterways. -/
def thirdCountryNationalRecognition (issued d : Date) (ownWaterway memberStateChooses : Bool) :
    Bool :=
  decide (d ≤ thirdCountryLastDay) && decide (issued < thirdCountryIssueCutoff) && ownWaterway &&
  memberStateChooses

/-- Art. 38(3), second subparagraph: total and inland navigation time for a higher certificate. -/
def upgradeThresholds : DeckQualification → Option (Nat × Nat)
  | .boatman => some (540, 180)
  | .ableBoatman => some (900, 540)
  | .helmsman => some (1080, 720)
  | _ => none

/-- Art. 38(3), fourth subparagraph: reduction for a recognised diploma, at most 360 days and not
more than the training. -/
def diplomaReduction (diploma : Bool) (trainingDays : Nat) : Nat :=
  if diploma then min 360 trainingDays else 0

/-- Art. 38(3): the facts about a crew member converting an old certificate. -/
structure TransitionalCrew where
  /-- Art. 38(3): Annex I qualification matching the old certificate (Assumption 7). -/
  held : DeckQualification
  /-- Art. 38(3): total navigation time, in days. -/
  navDays : Nat
  /-- Art. 38(3): navigation time in inland navigation, in days. -/
  inlandDays : Nat
  /-- Art. 38(3): holds a recognised diploma of specialised training. -/
  diploma : Bool := false
  /-- Art. 38(3): duration of the specialised training, in days. -/
  trainingDays : Nat := 0
  deriving Repr

/-- Art. 38(3): a Union certificate for `target` may be issued (Assumption 7). -/
def transitionalCertificate (c : TransitionalCrew) (target : DeckQualification) : Bool :=
  decide (target.rank ≤ c.held.rank) ||
  match upgradeThresholds target with
  | none => false
  | some (total, inland) =>
    let red := diplomaReduction c.diploma c.trainingDays
    decide (total - red ≤ c.navDays) && decide (inland - red ≤ c.inlandDays)

/-- Art. 38(3): the diploma reduction is at most 360 days. -/
theorem diplomaReduction_le (d : Bool) (t : Nat) : diplomaReduction d t ≤ 360 := by
  cases d <;> simp [diplomaReduction]
  omega

/-- Art. 38(3): the diploma reduction never exceeds the training. -/
theorem diplomaReduction_le_training (d : Bool) (t : Nat) : diplomaReduction d t ≤ t := by
  cases d <;> simp [diplomaReduction]
  omega

/-- Art. 38(3): the upgrade thresholds rise with the qualification. -/
theorem upgradeThresholds_increasing :
    upgradeThresholds .boatman = some (540, 180) ∧ upgradeThresholds .ableBoatman = some (900, 540) ∧
    upgradeThresholds .helmsman = some (1080, 720) ∧ 540 < 900 ∧ 900 < 1080 := by decide

/-- Art. 38(3): crew other than boatmasters cannot obtain a boatmaster certificate by
conversion. -/
theorem transitional_not_boatmaster (c : TransitionalCrew) (h : c.held ≠ .boatmaster) :
    transitionalCertificate c .boatmaster = false := by
  cases hc : c.held <;> simp_all [transitionalCertificate, DeckQualification.rank, upgradeThresholds]

/-- Art. 38(3): a certificate at the same or a lower level is always issued. -/
theorem transitional_lower (c : TransitionalCrew) (t : DeckQualification)
    (h : t.rank ≤ c.held.rank) : transitionalCertificate c t = true := by
  simp [transitionalCertificate, h]

/-- Art. 41 of 32017L2397: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art41Addressees : List String := ["Member States"]

end EuLaw.Transport.InlandNavigationQualifications

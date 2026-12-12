import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Council Directive 96/67/EC: access to the groundhandling market at Community airports

Source: Council Directive 96/67/EC of 15 October 1996 on access to the groundhandling market at
Community airports, OJ L 272, 25.10.1996, p. 36, ELI <http://data.europa.eu/eli/dir/1996/67/oj>,
CELEX 31996L0067.

Version used: the CELLAR consolidated version 01996L0067-20240520, which incorporates
Regulation (EC) No 1882/2003 (M1, comitology reference in Art. 10(4)) and Decision (EU)
2024/1254 (M2, deletion of Art. 1(4)). CELLAR records no later amending act. Pending proposals were not checked against their text;
none is modelled.

The COVID-19 derogation of Art. 24a of Regulation (EC) No 1008/2008 (modelled in
`EuLaw.Aviation.AirServices.groundhandlingProlongationAllowed`) allowed selections under
Art. 11(1)(d) of this Directive to be prolonged beyond the seven-year maximum; the tests
show such a case. No existing module defines an airport type, so `Airport` is defined here.

## Checked figures and rules

* Art. 1(1)(a): self-handling (Art. 7(1)) in categories other than those of Art. 7(2) at every
  airport from 1 January 1998, whatever its traffic.
* Art. 1(1)(b): self-handling in the Art. 7(2) categories from 1 January 1998 at airports with
  at least 1 million passenger movements or 25 000 tonnes of freight a year.
* Art. 1(1)(c): third-party handling (Art. 6) from 1 January 1999 at airports with at least
  3 million passenger movements or 75 000 tonnes a year, or at least 2 million passenger
  movements or 50 000 tonnes in the six months before 1 April or 1 October of the preceding
  year.
* Art. 1(2): the whole Directive from 1 January 2001 at airports with at least 2 million
  passenger movements or 50 000 tonnes of freight a year.
* Art. 1(3): an airport reaching only a freight threshold is not covered for categories
  reserved exclusively for passengers. Art. 1(4): deleted by M2. Art. 1(6): Gibraltar
  suspended.
* Art. 2(f): self-handling; majority holdings make airport users not third parties.
* Art. 5(1): the Airport Users' Committee within twelve months of entry into force.
* Art. 6(2): suppliers may be limited only in baggage, ramp, fuel and oil, and physical freight
  and mail handling between terminal and aircraft, and never to fewer than two.
* Art. 6(3): from 1 January 2001 (31 December 2002 on a deferral) at least one supplier not
  controlled by the managing body or by a user carrying more than 25 % of passengers or
  freight in the year preceding the selection. Art. 6(4): effective choice of two.
* Art. 7(2): self-handling in the same four categories may be reserved to no fewer than two
  users chosen on relevant, objective, transparent and non-discriminatory criteria.
* Art. 8: centralised infrastructures may be reserved where they cannot be divided or
  duplicated, and their use made compulsory.
* Art. 9(1): exemptions (a) to (d); Art. 9(2): content and limits; Art. 9(3): notification at
  least three months before entry into force; Art. 9(5): Commission decision within three
  months of notification; Art. 9(6): at most three years, or two years for a single supplier
  under (b), extendable once by two years; new decision three months before the end.
* Art. 11(1): tender published in the Official Journal, criteria, selection by the managing
  body only if it does not handle, control or take part in a handler, otherwise by an
  independent authority; at most seven years. Art. 11(2): the managing body and undertakings
  it controls or that control it need no selection.
* Art. 12: extension of a public service obligation to island airports of the same region,
  each with at least 100 000 passenger movements a year, approved by the Commission.
* Art. 14(2): approval may be withheld only for criteria not met through the applicant's own
  doing.
* Art. 16(3) and Art. 18: fees for installations follow relevant, objective, transparent and
  non-discriminatory criteria and may include a profit; no access fee for the commercial
  opportunity (C-363/01, para. 63); no component offsetting the cost of not taking over
  workers (C-386/03, operative part, point 1).
* Art. 20: reciprocity suspension on any of the grounds (a) to (c).
* Art. 21: appeal against decisions under Art. 7(2) and Arts. 11 to 16.
* Art. 23(1): transposition within one year of publication. Art. 24: entry into force on the
  20th day following publication, 14 November 1996.

## Case law (operative parts or answers read on CELLAR, 11 December 2026)

* C-363/01 Flughafen Hannover-Langenhagen, 16 October 2003: Art. 16(3) precludes an access
  fee as consideration for the commercial opportunity on top of the fee for the use of
  installations; that fee may take account of the managing body's interest in making a profit
  (para. 63; the English CELLAR rendering leaves the dispositif blank, para. 63 is the answer
  given to the first question).
* C-386/03 Commission v Germany, 14 July 2005: a fee part intended to offset the cost of not
  taking over workers infringes Arts. 16 and 18.

## Assumptions

1. Art. 1(3): the categories "reserved exclusively for passengers" are passenger handling
   (Annex, point 2) and baggage handling (Annex, point 3).
2. Art. 1(1)(c): the half-year figures are those of the six-month period before 1 April or
   1 October of the preceding year, given as inputs; the better of the two periods is passed.
3. Art. 6(3): "directly or indirectly controlled", including through a body controlling or
   controlled by the managing body or the user, is one Boolean per supplier and controller;
   dominance compares shares in basis points strictly above 2 500.
4. Art. 6(3), second subparagraph: a deferral "until 31 December 2002" makes the obligation
   apply from that day.
5. Art. 6(3) does not apply to a single supplier under Art. 9(1)(b), which refers only to
   Art. 6(2) categories and not to Art. 6(3); Art. 9(1)(a) applies Art. 6(2) and (3).
6. Art. 9(1)(c): a "limited number" of self-handlers is at least one (a ban is only allowed by
   Art. 9(1)(d) for the Art. 7(2) categories).
7. Art. 11(1)(c): where the managing body meets the three conditions it is the selector; in all
   other cases only an independent authority may select.
8. Durations are calendar months (`Date.addMonths`): Reg 1182/71 extends only periods that
   end on a non-working day, and the Directive's periods here are limits, not filing periods.
9. Qualitative tests (objective criteria, undue prejudice, distortion of competition, proof of
   constraints) are Boolean inputs.

Not modelled: managing body (Art. 3), separation of accounts (Art. 4), committee membership
beyond the right to sit (Art. 5(2)), the Advisory Committee (Art. 10), consultations (Art. 13),
rules of conduct (Art. 15), safety (Art. 17), national law (Art. 19), the report (Art. 22),
Art. 23(2), Art. 25.

## Units

Traffic in passenger movements and tonnes, shares in basis points (10 000 = 100 %), amounts in
euro cents, durations in calendar months.
-/

namespace EuLaw.Aviation.GroundHandling

open EuLaw.Time

/-! ## Annex: categories of groundhandling services -/

/-- Annex: the eleven categories of groundhandling services (points 1 to 11). -/
inductive Category where
  /-- Annex, point 1: ground administration and supervision. -/
  | groundAdministration
  /-- Annex, point 2: passenger handling. -/
  | passengerHandling
  /-- Annex, point 3: baggage handling. -/
  | baggageHandling
  /-- Annex, point 4: freight and mail handling. -/
  | freightAndMail
  /-- Annex, point 5: ramp handling. -/
  | rampHandling
  /-- Annex, point 6: aircraft services. -/
  | aircraftServices
  /-- Annex, point 7: fuel and oil handling. -/
  | fuelAndOil
  /-- Annex, point 8: aircraft maintenance. -/
  | maintenance
  /-- Annex, point 9: flight operations and crew administration. -/
  | flightOperations
  /-- Annex, point 10: surface transport. -/
  | surfaceTransport
  /-- Annex, point 11: catering services. -/
  | catering
  deriving DecidableEq, Repr

/-- Annex: the point number of each category. -/
def Category.annexPoint : Category → Nat
  | .groundAdministration => 1
  | .passengerHandling => 2
  | .baggageHandling => 3
  | .freightAndMail => 4
  | .rampHandling => 5
  | .aircraftServices => 6
  | .fuelAndOil => 7
  | .maintenance => 8
  | .flightOperations => 9
  | .surfaceTransport => 10
  | .catering => 11

/-- Annex: all categories in Annex order. -/
def Category.all : List Category :=
  [.groundAdministration, .passengerHandling, .baggageHandling, .freightAndMail, .rampHandling,
   .aircraftServices, .fuelAndOil, .maintenance, .flightOperations, .surfaceTransport, .catering]

/-- Annex: the list is complete and numbered 1 to 11. -/
theorem Category.all_points : Category.all.map Category.annexPoint = List.range' 1 11 := by
  decide

/-- Annex: every category is in the list. -/
theorem Category.mem_all (c : Category) : c ∈ Category.all := by
  cases c <;> decide

/-- Art. 2(e), Annex: a groundhandling service. For freight and mail, Art. 6(2) and 7(2) only
    cover the physical handling between the air terminal and the aircraft. -/
structure Service where
  /-- Annex category. -/
  category : Category
  /-- Art. 6(2), fourth indent: physical handling of freight or mail between terminal and
      aircraft (only relevant for Annex point 4). -/
  physicalTerminalAircraft : Bool := true
  deriving DecidableEq, Repr

/-- Art. 6(2) and Art. 7(2): the four categories in which suppliers and self-handlers may be
    limited. -/
def Service.restrictable (s : Service) : Bool :=
  match s.category with
  | .baggageHandling | .rampHandling | .fuelAndOil => true
  | .freightAndMail => s.physicalTerminalAircraft
  | _ => false

/-- Art. 1(3), Assumption 1: categories reserved exclusively for passengers. -/
def Service.passengerOnly (s : Service) : Bool :=
  match s.category with
  | .passengerHandling | .baggageHandling => true
  | _ => false

/-! ## Art. 1: scope by traffic and date -/

/-- Art. 1: traffic figures of an airport. -/
structure Traffic where
  /-- Art. 1(1)(b), (c), 1(2): annual passenger movements. -/
  passengers : Nat
  /-- Art. 1(1)(b), (c), 1(2): annual freight in tonnes. -/
  freightTonnes : Nat
  /-- Art. 1(1)(c), second indent: passenger movements in the six months before 1 April or
      1 October of the preceding year (Assumption 2). -/
  halfYearPassengers : Nat := 0
  /-- Art. 1(1)(c), second indent: freight tonnes in that six-month period. -/
  halfYearFreightTonnes : Nat := 0
  deriving DecidableEq, Repr

/-- Helper for Art. 1: componentwise order on traffic. -/
def Traffic.le (a b : Traffic) : Prop :=
  a.passengers ≤ b.passengers ∧ a.freightTonnes ≤ b.freightTonnes ∧
  a.halfYearPassengers ≤ b.halfYearPassengers ∧ a.halfYearFreightTonnes ≤ b.halfYearFreightTonnes

/-- Art. 1(1)(a) and (b): application date of Art. 7, 1 January 1998. -/
def selfHandlingStart : Date := ⟨1998, 1, 1⟩

/-- Art. 1(1)(c): application date of Art. 6 at the largest airports, 1 January 1999. -/
def thirdPartyStart : Date := ⟨1999, 1, 1⟩

/-- Art. 1(2): application date of the whole Directive above 2 million passengers, 1 January
    2001. -/
def generalStart : Date := ⟨2001, 1, 1⟩

/-- Art. 1(1): the groups of provisions that are phased in. -/
inductive Provision where
  /-- Art. 1(1)(a): Art. 7(1) for categories other than those of Art. 7(2). -/
  | selfHandlingOther
  /-- Art. 1(1)(b): the Art. 7(2) categories of self-handling. -/
  | selfHandlingRestrictable
  /-- Art. 1(1)(c) and 1(2): third-party handling under Art. 6. -/
  | thirdParty
  deriving DecidableEq, Repr

/-- Art. 1(1)(b), (c) and 1(2): the passenger-movement route to application. Art. 1(1)(a)
    needs no threshold and is placed here. -/
def passengerLeg (d : Date) (t : Traffic) : Provision → Bool
  | .selfHandlingOther => decide (selfHandlingStart.toDays ≤ d.toDays)
  | .selfHandlingRestrictable =>
      decide (selfHandlingStart.toDays ≤ d.toDays) && decide (1000000 ≤ t.passengers)
  | .thirdParty =>
      (decide (thirdPartyStart.toDays ≤ d.toDays) &&
        (decide (3000000 ≤ t.passengers) || decide (2000000 ≤ t.halfYearPassengers))) ||
      (decide (generalStart.toDays ≤ d.toDays) && decide (2000000 ≤ t.passengers))

/-- Art. 1(1)(b), (c) and 1(2): the freight route to application (tonnes). -/
def freightLeg (d : Date) (t : Traffic) : Provision → Bool
  | .selfHandlingOther => false
  | .selfHandlingRestrictable =>
      decide (selfHandlingStart.toDays ≤ d.toDays) && decide (25000 ≤ t.freightTonnes)
  | .thirdParty =>
      (decide (thirdPartyStart.toDays ≤ d.toDays) &&
        (decide (75000 ≤ t.freightTonnes) || decide (50000 ≤ t.halfYearFreightTonnes))) ||
      (decide (generalStart.toDays ≤ d.toDays) && decide (50000 ≤ t.freightTonnes))

/-- Art. 1(1) and 1(3): a provision applies to a service on date `d` if the passenger route
    is met, or the freight route is met and the service is not passenger-only. -/
def applies (d : Date) (t : Traffic) (p : Provision) (s : Service) : Bool :=
  passengerLeg d t p || (freightLeg d t p && !s.passengerOnly)

/-- Art. 1(2): the whole Directive applies from 1 January 2001 at 2 million passenger movements
    or 50 000 tonnes of freight. -/
def fullyApplies (d : Date) (t : Traffic) : Bool :=
  decide (generalStart.toDays ≤ d.toDays) &&
    (decide (2000000 ≤ t.passengers) || decide (50000 ≤ t.freightTonnes))

/-- Art. 1(1), 1(6): an airport in a Member State open to commercial traffic. -/
structure Airport where
  /-- Art. 1(1): name, for tests. -/
  name : String
  /-- Art. 1(1): open to commercial traffic. -/
  commercial : Bool := true
  /-- Art. 1(6): Gibraltar airport, whose application is suspended. -/
  gibraltar : Bool := false
  /-- Art. 1: traffic figures. -/
  traffic : Traffic
  deriving Repr

/-- Art. 1(1), 1(3) and 1(6): whether a provision applies at an airport for a service. -/
def Airport.covered (a : Airport) (d : Date) (p : Provision) (s : Service) : Bool :=
  a.commercial && !a.gibraltar && applies d a.traffic p s

/-- Art. 1: the passenger route is monotone in traffic. -/
theorem passengerLeg_mono {d : Date} {t t' : Traffic} (h : t.le t') (p : Provision)
    (hx : passengerLeg d t p = true) : passengerLeg d t' p = true := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  cases p <;> simp only [passengerLeg, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
    at hx ⊢ <;> omega

/-- Art. 1: the freight route is monotone in traffic. -/
theorem freightLeg_mono {d : Date} {t t' : Traffic} (h : t.le t') (p : Provision)
    (hx : freightLeg d t p = true) : freightLeg d t' p = true := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  cases p <;> simp only [freightLeg, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
    at hx ⊢ <;> omega

/-- Art. 1: thresholds are monotone: more traffic never takes an airport out of scope. -/
theorem applies_mono_traffic {d : Date} {t t' : Traffic} (h : t.le t') (p : Provision)
    (s : Service) (hx : applies d t p s = true) : applies d t' p s = true := by
  unfold applies at hx ⊢
  simp only [Bool.or_eq_true, Bool.and_eq_true] at hx ⊢
  rcases hx with hx | ⟨hx, hy⟩
  · exact Or.inl (passengerLeg_mono h p hx)
  · exact Or.inr ⟨freightLeg_mono h p hx, hy⟩

/-- Helper for Art. 1: the passenger route is monotone in time. -/
theorem passengerLeg_mono_date {d d' : Date} (hd : d.toDays ≤ d'.toDays) (t : Traffic)
    (p : Provision) (hx : passengerLeg d t p = true) : passengerLeg d' t p = true := by
  cases p <;> simp only [passengerLeg, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
    at hx ⊢ <;> omega

/-- Helper for Art. 1: the freight route is monotone in time. -/
theorem freightLeg_mono_date {d d' : Date} (hd : d.toDays ≤ d'.toDays) (t : Traffic)
    (p : Provision) (hx : freightLeg d t p = true) : freightLeg d' t p = true := by
  cases p <;> simp only [freightLeg, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq,
    Bool.false_eq_true] at hx ⊢ <;> omega

/-- Art. 1: the phase-in is monotone in time: once applicable, a provision stays applicable. -/
theorem applies_mono_date {d d' : Date} (hd : d.toDays ≤ d'.toDays) (t : Traffic)
    (p : Provision) (s : Service) (hx : applies d t p s = true) : applies d' t p s = true := by
  unfold applies at hx ⊢
  simp only [Bool.or_eq_true, Bool.and_eq_true] at hx ⊢
  rcases hx with hx | ⟨hx, hy⟩
  · exact Or.inl (passengerLeg_mono_date hd t p hx)
  · exact Or.inr ⟨freightLeg_mono_date hd t p hx, hy⟩

/-- Art. 1(1)(a): self-handling outside the Art. 7(2) categories applies at every airport from
    1 January 1998, with no traffic at all. -/
theorem selfHandlingOther_everywhere (d : Date) (hd : selfHandlingStart.toDays ≤ d.toDays)
    (s : Service) : applies d ⟨0, 0, 0, 0⟩ .selfHandlingOther s = true := by
  simp [applies, passengerLeg, hd]

/-- Art. 1(2): where the Directive fully applies, Art. 6 applies to every service that is not
    passenger-only, and to all services if the passenger threshold is met. -/
theorem fullyApplies_thirdParty {d : Date} {t : Traffic} (h : fullyApplies d t = true)
    (s : Service) (hs : s.passengerOnly = false) : applies d t .thirdParty s = true := by
  simp only [fullyApplies, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h
  simp only [applies, passengerLeg, freightLeg, hs, Bool.not_false, Bool.and_true,
    Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Art. 1(3): counterexample: a freight-only airport above every freight threshold is not
    covered for passenger handling, while ramp handling is covered. -/
theorem freightOnly_excludes_passengers :
    applies ⟨2026, 1, 1⟩ ⟨0, 100000, 0, 0⟩ .thirdParty ⟨.passengerHandling, true⟩ = false ∧
    applies ⟨2026, 1, 1⟩ ⟨0, 100000, 0, 0⟩ .thirdParty ⟨.rampHandling, true⟩ = true := by
  decide

/-- Art. 1(1)(c), counterexample to "Art. 6 starts at 2 million": in 1999 and 2000, an airport
    with 2.5 million passengers a year and fewer than 2 million in the reference half-year was
    not yet open to third-party handling; from 2001 it was. -/
theorem thirdParty_phaseIn :
    applies ⟨2000, 6, 1⟩ ⟨2500000, 0, 1300000, 0⟩ .thirdParty ⟨.rampHandling, true⟩ = false ∧
    applies ⟨2001, 6, 1⟩ ⟨2500000, 0, 1300000, 0⟩ .thirdParty ⟨.rampHandling, true⟩ = true := by
  decide

/-! ## Art. 2(f): self-handling -/

/-- Art. 2(f): two airport users are not third parties to each other where one holds a
    majority in the other, or a single body holds a majority in each. -/
def notThirdParties (aHoldsMajorityInB bHoldsMajorityInA commonMajorityHolder : Bool) : Bool :=
  aHoldsMajorityInB || bHoldsMajorityInA || commonMajorityHolder

/-- Art. 2(f): self-handling: the user provides the service itself and contracts with no third
    party for it (a contract with a group company of `notThirdParties` does not count). -/
def isSelfHandling (providesItself contractsWithThirdParty : Bool) : Bool :=
  providesItself && !contractsWithThirdParty

/-! ## Art. 5 and Arts. 23 and 24: dates -/

/-- Art. 24: publication in OJ L 272 of 25 October 1996. -/
def published : Date := ⟨1996, 10, 25⟩

/-- Art. 24: entry into force on the 20th day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 23(1): transposition not later than one year from publication. -/
def transpositionDeadline : Date := published.addMonths 12

/-- Art. 5(1): the Airport Users' Committee is set up twelve months at the latest after entry
    into force. -/
def committeeDeadline : Date := inForce.addMonths 12

/-- Art. 5(2): every airport user may sit on the committee or be represented on it. -/
def mayJoinCommittee (isAirportUser : Bool) : Bool := isAirportUser

/-- Art. 24: entry into force on 14 November 1996. -/
theorem inForce_eq : inForce = ⟨1996, 11, 14⟩ := by decide

/-- Arts. 5(1), 23(1) and 24: the deadlines are in order. -/
theorem deadlines_ordered :
    published.toDays < inForce.toDays ∧ inForce.toDays < transpositionDeadline.toDays ∧
    transpositionDeadline.toDays < committeeDeadline.toDays := by
  decide

/-! ## Art. 6: third-party handling -/

/-- Art. 6(3): an airport user with its share of passengers and freight recorded at the airport
    in the year preceding the selection (basis points). -/
structure AirportUser where
  /-- Art. 6(3): name, for tests. -/
  name : String
  /-- Art. 6(3): share of passengers in basis points. -/
  passengerShareBp : Nat
  /-- Art. 6(3): share of freight in basis points. -/
  freightShareBp : Nat
  deriving DecidableEq, Repr

/-- Art. 6(3): the 25 % threshold in basis points. -/
def dominanceThresholdBp : Nat := 2500

/-- Art. 6(3), second indent: a user carrying more than 25 % of passengers or freight. -/
def AirportUser.dominant (u : AirportUser) : Bool :=
  decide (dominanceThresholdBp < u.passengerShareBp) ||
    decide (dominanceThresholdBp < u.freightShareBp)

/-- Art. 6(3): dominance is monotone in the shares. -/
theorem AirportUser.dominant_mono {u v : AirportUser} (hp : u.passengerShareBp ≤ v.passengerShareBp)
    (hf : u.freightShareBp ≤ v.freightShareBp) (h : u.dominant = true) : v.dominant = true := by
  simp only [AirportUser.dominant, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 6(3): exactly 25 % is not dominant ("more than 25 %"). -/
theorem exactly_quarter_not_dominant : (AirportUser.mk "X" 2500 2500).dominant = false := by
  decide

/-- Art. 6(1) and (3): an authorised supplier and who controls it (Assumption 3). -/
structure Supplier where
  /-- Art. 6(3): name, for tests. -/
  name : String
  /-- Art. 6(3), first and third indents: controlled directly or indirectly by the managing
      body of the airport. -/
  controlledByManagingBody : Bool := false
  /-- Art. 6(3), second and third indents: the airport users controlling it directly or
      indirectly. -/
  controllers : List AirportUser := []
  /-- Art. 6(1), second subparagraph: established within the Union. -/
  establishedInUnion : Bool := true
  deriving Repr

/-- Art. 6(3): a supplier controlled neither by the managing body nor by a dominant user. -/
def Supplier.independent (s : Supplier) : Bool :=
  !s.controlledByManagingBody && s.controllers.all (fun u => !u.dominant)

/-- Art. 6(1), second subparagraph: a Member State may require establishment in the Union. -/
def mayRequireEstablishment (s : Supplier) (required : Bool) : Bool :=
  !required || s.establishedInUnion

/-- Art. 6(2) and Art. 9(1)(a), (b): whether the number of suppliers in a category may be limited
    to `n`. Without an exemption only the four Art. 6(2) categories may be limited, and never
    below two; with an Art. 9 exemption the Art. 6(2) categories may go down to one supplier
    (Art. 9(1)(b)) and other categories may be limited to no fewer than two (Art. 9(1)(a)). -/
def mayLimitSuppliers (s : Service) (exemption : Bool) (n : Nat) : Bool :=
  if s.restrictable then (if exemption then decide (1 ≤ n) else decide (2 ≤ n))
  else exemption && decide (2 ≤ n)

/-- Art. 6(2): without an Art. 9 exemption, a lawful limit leaves at least two suppliers. -/
theorem two_le_of_mayLimitSuppliers {s : Service} {n : Nat}
    (h : mayLimitSuppliers s false n = true) : 2 ≤ n := by
  unfold mayLimitSuppliers at h
  cases hr : s.restrictable <;> simp_all

/-- Art. 9(1)(a), (b): even with an exemption, at least one supplier remains. -/
theorem one_le_of_mayLimitSuppliers {s : Service} {e : Bool} {n : Nat}
    (h : mayLimitSuppliers s e n = true) : 1 ≤ n := by
  unfold mayLimitSuppliers at h
  cases hr : s.restrictable <;> cases e <;> simp_all <;> omega

/-- Art. 6(2): outside the four categories, no limit without an Art. 9 exemption. -/
theorem no_limit_outside_art6_2 {s : Service} (hs : s.restrictable = false) (n : Nat) :
    mayLimitSuppliers s false n = false := by
  simp [mayLimitSuppliers, hs]

/-- Art. 9(1)(b), counterexample to "always two suppliers": a single baggage handler is lawful
    only with an exemption. -/
theorem single_supplier_needs_exemption :
    mayLimitSuppliers ⟨.baggageHandling, true⟩ true 1 = true ∧
    mayLimitSuppliers ⟨.baggageHandling, true⟩ false 1 = false := by
  decide

/-- Art. 6(2), fourth indent: freight handling inside the terminal cannot be limited without an
    exemption, physical handling between terminal and aircraft can. -/
theorem freight_only_physical :
    mayLimitSuppliers ⟨.freightAndMail, false⟩ false 2 = false ∧
    mayLimitSuppliers ⟨.freightAndMail, true⟩ false 2 = true := by
  decide

/-- Art. 6(3), second subparagraph (Assumption 4): date from which the independent supplier is
    required, depending on a deferral granted by the Commission. -/
def independenceRequiredFrom (deferred : Bool) : Date :=
  if deferred then ⟨2002, 12, 31⟩ else ⟨2001, 1, 1⟩

/-- Art. 6(2), (3) and Art. 9(1)(a), (b) (Assumption 5): a limitation to the given authorised
    suppliers is lawful: the number is allowed and, from the date of Art. 6(3), at least one
    supplier is independent, except for a single supplier under Art. 9(1)(b). -/
def limitationLawful (d : Date) (deferred : Bool) (s : Service) (exemption : Bool)
    (suppliers : List Supplier) : Bool :=
  mayLimitSuppliers s exemption suppliers.length &&
    (decide (d.toDays < (independenceRequiredFrom deferred).toDays) ||
      (exemption && s.restrictable && suppliers.length == 1) ||
      suppliers.any Supplier.independent)

/-- Art. 6(3): from 2001 a lawful limitation to two or more suppliers includes an independent
    one. -/
theorem independent_of_limitationLawful {d : Date} {s : Service} {e : Bool}
    {l : List Supplier} {deferred : Bool}
    (hd : (independenceRequiredFrom deferred).toDays ≤ d.toDays) (h2 : 2 ≤ l.length) (h : limitationLawful d deferred s e l = true) :
    ∃ x ∈ l, x.independent = true := by
  unfold limitationLawful at h
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, beq_iff_eq,
    List.any_eq_true] at h
  obtain ⟨_, (hlt | ⟨_, hone⟩) | hx⟩ := h
  · omega
  · omega
  · exact hx

/-- Art. 6(4): every user keeps an effective choice between at least two suppliers in each
    limited category. -/
def effectiveChoice (suppliersAvailableToUser : Nat) : Bool := decide (2 ≤ suppliersAvailableToUser)

/-! ## Art. 7: self-handling -/

/-- Art. 7(2) and Art. 9(1)(c), (d) (Assumption 6): whether self-handling in a category may be
    reserved to `n` users. In the Art. 7(2) categories: at least two users chosen on objective
    criteria, or, with an exemption, a ban or a single user. In other categories: only with an
    exemption, and to a limited number (at least one) chosen on objective criteria. -/
def mayLimitSelfHandlers (s : Service) (exemption criteriaObjective : Bool) (n : Nat) : Bool :=
  if s.restrictable then (exemption && decide (n ≤ 1)) || (criteriaObjective && decide (2 ≤ n))
  else exemption && criteriaObjective && decide (1 ≤ n)

/-- Art. 7(2): without an exemption, self-handling is reserved to no fewer than two users. -/
theorem two_le_of_mayLimitSelfHandlers {s : Service} {c : Bool} {n : Nat}
    (h : mayLimitSelfHandlers s false c n = true) : 2 ≤ n := by
  unfold mayLimitSelfHandlers at h
  cases hr : s.restrictable <;> simp_all

/-- Art. 9(1)(d): with an exemption, self-handling in the Art. 7(2) categories may be banned. -/
theorem ban_needs_exemption :
    mayLimitSelfHandlers ⟨.rampHandling, true⟩ true false 0 = true ∧
    mayLimitSelfHandlers ⟨.rampHandling, true⟩ false true 0 = false := by
  decide

/-- Art. 9(1)(c), Assumption 6: self-handling outside Art. 7(2) can never be banned. -/
theorem no_ban_outside_art7_2 {s : Service} (hs : s.restrictable = false) (e c : Bool) :
    mayLimitSelfHandlers s e c 0 = false := by
  simp [mayLimitSelfHandlers, hs]

/-! ## Art. 8: centralised infrastructures -/

/-- Art. 8(1): the management of a centralised infrastructure may be reserved, and its use made
    compulsory, where complexity, cost or environmental impact do not allow division or
    duplication; Art. 8(2): its management must be transparent, objective and
    non-discriminatory. -/
def mayReserveCentralised (indivisible managementNonDiscriminatory : Bool) : Bool :=
  indivisible && managementNonDiscriminatory

/-! ## Art. 9: exemptions -/

/-- Art. 9(1): the four kinds of exemption. -/
inductive ExemptionKind where
  /-- Art. 9(1)(a): limit suppliers in categories other than those of Art. 6(2). -/
  | limitOtherSuppliers
  /-- Art. 9(1)(b): reserve an Art. 6(2) category to a single supplier. -/
  | singleSupplier
  /-- Art. 9(1)(c): reserve self-handling outside Art. 7(2) to a limited number of users. -/
  | limitOtherSelfHandling
  /-- Art. 9(1)(d): ban self-handling in an Art. 7(2) category or restrict it to one user. -/
  | banSelfHandling
  deriving DecidableEq, Repr

/-- Art. 9(6): maximum duration in months: three years, or two years under Art. 9(1)(b),
    extended once by two years where the Commission so decides. -/
def ExemptionKind.maxMonths : ExemptionKind → Bool → Nat
  | .singleSupplier, false => 24
  | .singleSupplier, true => 48
  | _, _ => 36

/-- Art. 9: an exemption decision of a Member State. -/
structure Exemption where
  /-- Art. 9(1): the kind of exemption. -/
  kind : ExemptionKind
  /-- Art. 9(1): specific constraints of available space or capacity make opening impossible. -/
  constraintProved : Bool
  /-- Art. 9(2)(a): specifies the categories and the constraints. -/
  specifies : Bool
  /-- Art. 9(2)(b): accompanied by a plan of measures to overcome the constraints. -/
  planOfMeasures : Bool
  /-- Art. 9(2)(i) to (iii): unduly prejudices the aims, distorts competition or extends
      further than necessary. -/
  excessive : Bool := false
  /-- Art. 9(3): date of notification to the Commission. -/
  notified : Date
  /-- Art. 9(3): date of entry into force of the exemption. -/
  entry : Date
  /-- Art. 9(6): duration in months. -/
  months : Nat
  /-- Art. 9(6), second subparagraph: the Commission has granted the single two-year extension. -/
  extended : Bool := false
  /-- Art. 9(5): the Commission has not opposed the decision. -/
  notOpposed : Bool := true
  deriving Repr

/-- Art. 9(3): notification at least three months before entry into force. -/
def Exemption.notifiedInTime (e : Exemption) : Bool :=
  decide ((e.notified.addMonths 3).toDays ≤ e.entry.toDays)

/-- Art. 9(5), second subparagraph: the Commission decides within three months of
    notification. -/
def commissionDecisionDeadline (notified : Date) : Date := notified.addMonths 3

/-- Art. 9(6): the duration does not exceed the maximum for its kind. -/
def Exemption.durationOk (e : Exemption) : Bool := decide (e.months ≤ e.kind.maxMonths e.extended)

/-- Art. 9(6): the exemption ends after its duration. -/
def Exemption.endDate (e : Exemption) : Date := e.entry.addMonths e.months

/-- Art. 9(6): a new decision on a renewal request is taken not later than three months before
    the end of the exemption. -/
def Exemption.renewalTimely (e : Exemption) (decision : Date) : Bool :=
  decide ((decision.addMonths 3).toDays ≤ e.endDate.toDays)

/-- Art. 9: the exemption is lawful. -/
def Exemption.lawful (e : Exemption) : Bool :=
  e.constraintProved && e.specifies && e.planOfMeasures && !e.excessive && e.notifiedInTime &&
    e.durationOk && e.notOpposed && (e.kind == .singleSupplier || !e.extended)

/-- Art. 9(6): a lawful exemption lasts at most four years (only a single-supplier exemption
    with its extension reaches four). -/
theorem Exemption.months_le_48 {e : Exemption} (h : e.lawful = true) : e.months ≤ 48 := by
  simp only [Exemption.lawful, Exemption.durationOk, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨_, hd⟩, _⟩, _⟩ := h
  revert hd
  cases e.kind <;> cases e.extended <;> simp [ExemptionKind.maxMonths] <;> omega

/-- Art. 9(6): a lawful exemption other than under Art. 9(1)(b) lasts at most three years. -/
theorem Exemption.months_le_36 {e : Exemption} (h : e.lawful = true)
    (hk : e.kind ≠ .singleSupplier) : e.months ≤ 36 := by
  simp only [Exemption.lawful, Exemption.durationOk, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨_, hd⟩, _⟩, _⟩ := h
  revert hd hk
  cases e.kind <;> simp [ExemptionKind.maxMonths]

/-- Arts. 9(3) and 9(5): for a timely notification, the Commission's deadline falls no later
    than the exemption's entry into force. -/
theorem commissionDecision_before_entry {e : Exemption} (h : e.notifiedInTime = true) :
    (commissionDecisionDeadline e.notified).toDays ≤ e.entry.toDays := by
  simpa [Exemption.notifiedInTime, commissionDecisionDeadline] using h

/-! ## Art. 11: selection of suppliers -/

/-- Art. 11(1)(d): maximum selection period, seven years in months. -/
def maxSelectionMonths : Nat := 84

/-- Art. 11(1)(c): who selects the suppliers. -/
inductive Selector where
  /-- Art. 11(1)(c)(i): the managing body of the airport. -/
  | managingBody
  /-- Art. 11(1)(c)(ii): a competent authority independent of the managing body. -/
  | independentAuthority
  deriving DecidableEq, Repr

/-- Art. 11(1)(c), Assumption 7: the managing body selects if it does not provide similar
    services, controls no handler and has no involvement in one; otherwise an independent
    authority selects. -/
def requiredSelector (providesSimilar controlsHandler involved : Bool) : Selector :=
  if providesSimilar || controlsHandler || involved then .independentAuthority else .managingBody

/-- Art. 11(1): a selection procedure. -/
structure Selection where
  /-- Art. 11(1)(a): criteria and specifications are relevant, objective, transparent and
      non-discriminatory, set after consulting the Airport Users' Committee. -/
  criteriaObjective : Bool
  /-- Art. 11(1)(b): invitation to tender published in the Official Journal. -/
  tenderInOJ : Bool
  /-- Art. 11(1)(c): the Airport Users' Committee is consulted. -/
  usersCommitteeConsulted : Bool
  /-- Art. 11(1)(c): who selected. -/
  selector : Selector
  /-- Art. 11(1)(c)(i): the managing body provides similar services. -/
  mbProvidesSimilar : Bool
  /-- Art. 11(1)(c)(i): the managing body controls a handler. -/
  mbControlsHandler : Bool := false
  /-- Art. 11(1)(c)(i): the managing body is involved in a handler. -/
  mbInvolved : Bool := false
  /-- Art. 11(1)(d): selection period in months. -/
  months : Nat
  deriving Repr

/-- Art. 11(1): the selection complies with the principles (a) to (d). -/
def Selection.lawful (s : Selection) : Bool :=
  s.criteriaObjective && s.tenderInOJ && s.usersCommitteeConsulted &&
    s.selector == requiredSelector s.mbProvidesSimilar s.mbControlsHandler s.mbInvolved &&
    decide (s.months ≤ maxSelectionMonths)

/-- Art. 11(1)(d): a lawful selection lasts at most seven years. -/
theorem Selection.months_le_seven_years {s : Selection} (h : s.lawful = true) :
    s.months ≤ 84 := by
  simp only [Selection.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 11(1)(d): the end of the selection period. -/
def selectionEnd (start : Date) (months : Nat) : Date := start.addMonths months

/-- Art. 11(1)(c)(i): a managing body that provides similar services cannot select. -/
theorem handling_managingBody_cannot_select (c i : Bool) :
    requiredSelector true c i = .independentAuthority := by
  simp [requiredSelector]

/-- Art. 11(2): the managing body itself, and an undertaking it controls or that controls it,
    may handle without a selection procedure. -/
def needsSelection (isManagingBody controlledByMB controlsMB : Bool) : Bool :=
  !(isManagingBody || controlledByMB || controlsMB)

/-! ## Art. 12: island airports -/

/-- Art. 12: an island airport to which a public service obligation may be extended. -/
structure IslandAirport where
  /-- Art. 12, first indent: on an island in the same geographical region. -/
  sameRegion : Bool
  /-- Art. 12, second indent: annual passenger movements. -/
  passengers : Nat
  deriving Repr

/-- Art. 12: the public service obligation may be extended to the listed island airports if each
    is in the same region with at least 100 000 passenger movements a year, and the Commission
    approves. -/
def mayExtendPSO (airports : List IslandAirport) (commissionApproval : Bool) : Bool :=
  commissionApproval && airports.all (fun a => a.sameRegion && decide (100000 ≤ a.passengers))

/-! ## Art. 14: approval -/

/-- Art. 14(2): approval may be withheld or withdrawn only if the criteria are not met for
    reasons of the applicant's own doing. -/
def mayWithholdApproval (meetsCriteria ownDoing : Bool) : Bool := !meetsCriteria && ownDoing

/-- Art. 14(2): approval cannot be withheld from an applicant meeting the criteria. -/
theorem no_withholding_if_criteria_met (o : Bool) : mayWithholdApproval true o = false := by
  simp [mayWithholdApproval]

/-! ## Art. 16 and Art. 18: access to installations and fees -/

/-- Art. 16(3): a fee charged for access to airport installations, broken into components
    (euro cents). -/
structure Fee where
  /-- Art. 16(3): cost of the installations used. -/
  installationCost : Nat
  /-- Art. 16(3), C-363/01: a margin reflecting the managing body's interest in a profit. -/
  profit : Nat := 0
  /-- C-363/01: a charge for access to the market as a commercial opportunity. -/
  marketAccessCharge : Nat := 0
  /-- C-386/03, Arts. 16 and 18: a component offsetting the cost of not taking over workers. -/
  workerTransferOffset : Nat := 0
  /-- Art. 16(3): determined on relevant, objective, transparent, non-discriminatory criteria. -/
  criteriaObjective : Bool := true
  deriving Repr

/-- Art. 16(3) with C-363/01 and C-386/03: the fee is lawful. -/
def Fee.lawful (f : Fee) : Bool :=
  f.criteriaObjective && f.marketAccessCharge == 0 && f.workerTransferOffset == 0

/-- Art. 16(3): the total fee. -/
def Fee.total (f : Fee) : Nat :=
  f.installationCost + f.profit + f.marketAccessCharge + f.workerTransferOffset

/-- Art. 16(3), C-363/01: any positive charge for the commercial opportunity is unlawful. -/
theorem accessCharge_unlawful {f : Fee} (h : 0 < f.marketAccessCharge) : f.lawful = false := by
  simp only [Fee.lawful, Bool.and_eq_false_iff, beq_eq_false_iff_ne]
  omega

/-- Arts. 16 and 18, C-386/03: a component offsetting workers not taken over is unlawful. -/
theorem workerOffset_unlawful {f : Fee} (h : 0 < f.workerTransferOffset) : f.lawful = false := by
  simp only [Fee.lawful, Bool.and_eq_false_iff, beq_eq_false_iff_ne]
  omega

/-- Art. 16(3), C-363/01: non-vacuity: a fee including a profit margin can be lawful. -/
theorem profit_allowed : (Fee.mk 1000000 150000 0 0 true).lawful = true := by decide

/-- Art. 16(1) and (2): access to installations to the extent necessary, on relevant,
    objective, transparent and non-discriminatory conditions. -/
def accessConditionsLawful (necessaryAccessGranted conditionsObjective : Bool) : Bool :=
  necessaryAccessGranted && conditionsObjective

/-! ## Art. 20: reciprocity; Art. 21: appeal -/

/-- Art. 20(1): a Member State may suspend obligations towards a third country that does not
    grant comparable treatment (a), national treatment (b), or treats other third countries
    more favourably (c). -/
def maySuspendForReciprocity (noComparable noNational moreFavourableToOthers : Bool) : Bool :=
  noComparable || noNational || moreFavourableToOthers

/-- Art. 21: decisions open to appeal: those under Art. 7(2) and Arts. 11 to 16. -/
def appealable (article paragraph : Nat) : Bool :=
  (article == 7 && paragraph == 2) || (decide (11 ≤ article) && decide (article ≤ 16))

/-- Art. 21: counterexample: an Art. 9 exemption decision is not in the Art. 21 list (it is
    reviewed by the Commission under Art. 9(4) and (5)). -/
theorem art9_not_in_art21 : appealable 9 1 = false ∧ appealable 16 3 = true := by decide

/-! ## Non-vacuity witness -/

/-- Art. 1(2): a witness airport with 12 million passengers and 80 000 tonnes. -/
def witnessAirport : Airport := { name := "Witness", traffic := ⟨12000000, 80000, 0, 0⟩ }

/-- Art. 11(1): a witness lawful selection by an independent authority for seven years. -/
def witnessSelection : Selection :=
  { criteriaObjective := true, tenderInOJ := true, usersCommitteeConsulted := true,
    selector := .independentAuthority, mbProvidesSimilar := true, months := 84 }

/-- Arts. 1, 6 and 11: non-vacuity: the witness airport is covered for ramp handling, a
    limitation to two suppliers including an independent one is lawful, and the selection is
    lawful. -/
theorem witness_nonvacuous :
    witnessAirport.covered ⟨2026, 12, 11⟩ .thirdParty ⟨.rampHandling, true⟩ = true ∧
    limitationLawful ⟨2026, 12, 11⟩ false ⟨.rampHandling, true⟩ false
      [{ name := "Airport handling", controlledByManagingBody := true },
       { name := "Independent" }] = true ∧
    witnessSelection.lawful = true := by
  decide

/-- Art. 25 of 31996L0067: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art25Addressees : List String := ["Member States"]

end EuLaw.Aviation.GroundHandling

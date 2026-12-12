import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Climate.ETS2
import EuLawLean.Tax.Excise

/-!
# Directive 1999/62/EC: charging of vehicles for the use of road infrastructures (Eurovignette)

## Sources

* Directive 1999/62/EC of the European Parliament and of the Council of 17 June 1999 on the
  charging of vehicles for the use of road infrastructures (title as amended by Directive (EU)
  2022/362; originally "on the charging of heavy goods vehicles for the use of certain
  infrastructures"), OJ L 187, 20.7.1999, p. 42, CELEX 31999L0062,
  ELI <http://data.europa.eu/eli/dir/1999/62/oj>.
* Version used: consolidated text 01999L0062-20251224, retrieved from CELLAR in December 2026.
  It includes Directives 2006/38/EC, 2006/103/EC, 2011/76/EU, 2013/22/EU, (EU) 2022/362
  (with the corrigendum OJ L 227, 1.9.2022) and (EU) 2025/2459, and the Commission update of
  the euro values of Annexes II, IIIb and IIIc, C/2025/1824 (OJ C, 24.3.2025).
* Directive (EU) 2025/2459 (OJ L, 4.12.2025), read on CELLAR: it only replaces, in Art. 7ga(1),
  fifth subparagraph, "31 December 2025" by "30 June 2031" and "1 January 2026" by
  "1 July 2031". It entered into force on 24 December 2025 (`inForce2025_2459`).
* Directive (EU) 2022/362 (OJ L 69, 4.3.2022), read on CELLAR for its Art. 4 (transposition by
  25 March 2024) and Art. 5 (entry into force on the twentieth day after publication:
  24 March 2022, the date used throughout the amended text).
* Directive (EU) 2026/2610 of 25 November 2026 (OJ L, 27.11.2026), read on CELLAR. It is
  adopted but not consolidated, and enters into force on 17 December 2026, after the date of
  this module (11 December 2026); transposition by 31 December 2027, with two points applying
  from 1 January 2028. It replaces the definitions in Art. 2(1), points (28), (29)(a), (30),
  (35), (37) and (38), corrects "point 2" to "point 3" in Art. 2(2), replaces Art. 7ga(1),
  adds subparagraphs to Art. 7ga(2) (reclassification to a 30 % trajectory, vocational
  vehicles, retrofitted zero-emission vehicles in class 1, dual-fuel simulation), deletes
  Art. 7ga(7), adds Art. 7ga(12) (review by 30 June 2029), replaces Art. 8(3) and adds a
  subparagraph to Art. 9b. Only the new Art. 7ga(1) caps on low-emission vehicles and the new
  Art. 8(3) are modelled, as the separate version `Version.amended2610`.
* Court of Justice, C-321/19 *BY and CZ v Bundesrepublik Deutschland*, judgment of
  28 October 2020, operative part read on CELLAR (62019CJ0321): (1) traffic
  police costs are not "costs of operating" under Art. 7(9) as amended by 2006/38; (2) weighted
  average tolls may not exceed the infrastructure costs, even by 3.8 % or 6 %, because of
  calculation errors or costs outside the concept; (3) the obligation has direct effect;
  (4) an excessive toll cannot be justified ex post by a new calculation made in court.
* Reused modules: `EuLaw.Institutions.OfficialJournal.entryIntoForce` and
  `firstDayOfNthMonthFollowing` for dates; `EuLaw.Climate.ETS2.firstCapYear` for the
  Art. 7ga(11) carbon-pricing link; `EuLaw.Tax.Excise.commercialRateLawful`, whose
  `roadCharge` input (Art. 7(4) of Directive 2003/96/EC) is a system of road user charges
  for goods vehicles of the kind this Directive governs.

## Checked figures and rules

* Art. 1: scope (vehicle taxes on heavy goods vehicles; tolls and user charges on vehicles);
  exclusions of Art. 1(2) and (3).
* Art. 2: definitions of toll and user charge (points 7 and 16), the vehicle categories
  (points 17 to 22, 24, 26), zero-emission and low-emission vehicles (points 29, 30),
  substantially amended arrangement (point 41: more than 10 % more revenue).
* Art. 5: taxes charged solely by the Member State of registration.
* Art. 6 and Annex I: minimum annual taxes by axle configuration and mass, air suspension;
  the 65 % derogation for Greece, Italy, Portugal and Spain for two years after 20 July 1999;
  the grounds of Art. 6(2) and (3); the two months of Art. 6(3)(b).
* Art. 7: networks (7(1), 7(2)), passenger cars and light commercial vehicles (7(3)), no
  toll and user charge on the same section except bridges, tunnels, mountain passes (7(4)),
  non-discrimination (7(5)), concession grandfathering before 24 March 2022 (7(7), 7(8)),
  optional exemptions (7(9)), no user charges for heavy-duty vehicles on the core TEN-T from
  25 March 2030 (7(10)) with the derogation of 7(11), common systems by 25 March 2032 (7(12)),
  the 12-tonne option until 25 March 2027 (7(13)), the 7(15) review date.
* Art. 7a: user charges proportionate to duration; heavy-duty vehicles: monthly at most 10 %,
  weekly 5 %, daily 2 % of the annual rate, annual within Annex II; passenger cars: two-monthly
  30 %, monthly 19 %, 10-day 12 %, weekly 11 %, daily 9 %, grandfathering until
  25 March 2030; light commercial vehicles not cheaper than cars (7a(4)).
* Art. 7aa: combined charging system, tolls on the core network before 24 March 2022, impact
  assessment notified at least six months before.
* Annex II (as updated by C/2025/1824): maximum annual user charges in euro, Euro 0 to Euro VI,
  up to three axles and four or more axles.
* Art. 7b and C-321/19: weighted average infrastructure charge within the recoverable costs.
* Art. 7c, Art. 7ca and Annex IIIb: reference values of the external-cost charge (air and
  noise), suburban and interurban, multiplied by at most 2 in mountain areas; exemption of the
  most stringent Euro class for four years; mandatory air-pollution charge from 25 March 2026.
* Art. 7cb and Annex IIIc: CO2 external-cost charge at most twice the reference value; buses
  not above heavy goods vehicles; only the unambiguous cells of Annex IIIc are encoded.
* Art. 7da and Annex V, Table 2: congestion charge equivalence factors 1, 1.9, 2.5, 2.9;
  review at least every three years.
* Art. 7e(3): tolling arrangements in place before 10 June 2008.
* Art. 7f: mark-up of at most 15 %, 25 % (cross-border sections), 50 % (several Member States
  in one corridor, by agreement); not where a congestion charge is levied.
* Art. 7g: time variation at most 175 % above the weighted average, peak at most six hours a
  day; Euro variation at most 100 % above the strictest class.
* Art. 7ga: CO2 emission classes 1 to 5 (more than 5 % and 8 % below the trajectory),
  reductions 5-15 %, 15-30 %, 30-50 %, 50-75 %; zero-emission exemptions until 30 June 2031
  (Directive 2025/2459), at most 75 % from 1 July 2031; reassessment every six years.
* Art. 7h: notification at least six months before. Art. 7i: no discount on the
  external-cost element, frequent-user discount at most 13 %. Art. 7j(2a): evidence of the
  emission class accepted for 30 days or longer.
* Art. 8: common systems within the Art. 7a maxima; Art. 8(3) dates.
* Art. 9: excluded charges; the earmarking of Art. 9(2) is a recommendation ("should").
* Art. 9e(2): delegation for five years from 24 March 2022.
* Art. 10: exchange rates, the 5 % threshold. Art. 10a: biennial HICP update, rounded up, in
  force on the first day of the month following publication (1 April 2025 for C/2025/1824).
* Art. 11: reports by 25 March 2025 and every five years. Arts. 12 and 13: transposition by
  1 July 2000 and entry into force on 20 July 1999.

Not modelled: the list of national taxes (Art. 3), collection procedures (Art. 4), Art. 7d,
the Annex III cost allocation and Annex IIIa methods, Annex 0 (emission limits), Annex IV
(damage classes), Annex VI (congestion reference values), Annex VII (light-duty pollutant
reductions), Art. 7gb beyond its existence, Art. 7k, the monitoring and penalty duties
(Arts. 8a, 9a), the committee and delegated acts (Arts. 9b to 9d), the contents of the
Art. 11 report, the contents of the Art. 7h notifications.

## Units

Amounts in euro cents (Annex I and II figures, given in whole euros, are converted);
reference values of Annexes IIIb and IIIc in tenths of a cent per vehicle-kilometre; rates in
basis points or whole percent as stated; masses in kilograms.

## Assumptions

1. Annexes IIIb and IIIc define four mass classes by mass "or" number of axles. Where the
   two criteria point to different classes, the higher class is used (`massClass`).
   "Between 12 and 18 tonnes" includes 12 t and 18 t; "between 18 and 32" starts above 18 t.
2. Annexes II and IIIb do not list EEV vehicles; EEV is treated like Euro V. Annex II has no
   row for vehicles cleaner than Euro VI; they are treated like Euro VI (`EuroClass.cleaner`).
3. "Until" a date (Art. 6(1) second subparagraph, Art. 7(13)) ends the day before that date;
   "from" a date includes it; "until 30 June 2031" (Art. 7ga(1)) includes 30 June 2031.
4. Art. 7(5) is modelled for direct discrimination only: a charge must not depend on the
   user's nationality, the operator's establishment, the registration, or the origin or
   destination. Indirect discrimination is not captured.
5. Art. 7a: "in proportion to the duration" (Art. 7a(1), Annex II) is read as the ceilings of
   Art. 7a(2); seven daily charges may then exceed the weekly charge (see the tests).
6. Art. 7b and C-321/19: the judgment interprets Art. 7(9) as amended by 2006/38; its rule
   (only infrastructure costs, no tolerance, no traffic police) is read into today's
   Art. 7b(1), which uses the same terms ("construction costs and the costs of operating,
   maintaining and developing"). The allowed return on capital or profit margin is an input.
   The comparison is made on totals (revenue against costs over the same vehicle-kilometres).
7. Art. 7f(1)(b): the 50 % tier requires two or more Member States applying a mark-up in the
   same corridor and the agreement of all those concerned; without agreement the 25 % tier
   applies only if the revenue goes to cross-border sections.
8. Art. 7ga(3): a reduction for class 1 is zero by definition (class 1 is the reference).
   The zero-emission reduction keeps its 50 % floor during the exemption window ("without
   prejudice to the reduction of rates provided for in paragraph 3"), and may reach 100 %.
9. Art. 7ga(11): Directive 2003/87/EC, Chapter IVa (ETS2), is taken to be "another Union road
   transport fuel carbon-pricing measure" once it operates, that is from the first cap year
   (`ETS2.firstCapYear`, 2028 after Regulation 2026/667).
10. Directive 2026/2610: whether its version applies is an input (`Version`); the date on
    which it is in force is `inForce2026_2610`. From 1 July 2031 it allows a low-emission
    reduction only if the zero-emission reduction is strictly higher; read together with the
    30 % floor of Art. 7ga(3)(c), a low-emission reduction is then lawful only if it lies in
    the class 4 band and below the zero-emission reduction.
11. Art. 10a(1): an adapted amount is the base amount times the ratio of index levels,
    rounded up (to the euro for Annex II, to the tenth of a cent for Annexes IIIb and IIIc).
12. Annex I: each band runs from "not less than" its lower mass to "less than" its upper
    mass, except the top band of each configuration, which also includes its upper mass
    (18 t for two axles, 26 t for three, 32 t for four, 40 t for 2+3, 44 t for 3+2 and 3+3).
    Those upper masses are the usual maximum weights, and a strict reading would leave the
    heaviest vehicles of each configuration without a minimum.
-/

namespace EuLaw.Transport.RoadCharging

open EuLaw.Time

/-! ## Dates (Arts. 12 and 13, amending acts) -/

/-- Art. 13: entry into force on the day of publication, OJ L 187, 20.7.1999. -/
def entryIntoForce1999 : Date := ⟨1999, 7, 20⟩

/-- Art. 12(1): original transposition deadline, 1 July 2000. -/
def transposition1999 : Date := ⟨2000, 7, 1⟩

/-- Directive 2022/362 (amending Arts. 1 to 11 and the Annexes): published 4 March 2022. -/
def pub2022_362 : Date := ⟨2022, 3, 4⟩

/-- Art. 5 of Directive 2022/362: in force on the twentieth day following publication. -/
def inForce2022_362 : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce pub2022_362 none

/-- The date 24 March 2022 used in Arts. 7(7), 7(8), 7a(3), 7aa(1), 7ga(1) and 9e(2) is the
    entry into force of Directive 2022/362. -/
theorem inForce2022_362_eq : inForce2022_362 = ⟨2022, 3, 24⟩ := by decide

/-- Art. 4(1) of Directive 2022/362: transposition by 25 March 2024. -/
def transposition2022_362 : Date := ⟨2024, 3, 25⟩

/-- Directive 2025/2459 (Art. 7ga(1) dates): published 4 December 2025. -/
def pub2025_2459 : Date := ⟨2025, 12, 4⟩

/-- Art. 3 of Directive 2025/2459: in force on the twentieth day following publication. -/
def inForce2025_2459 : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce pub2025_2459 none

/-- Directive 2025/2459 entered into force on 24 December 2025, the date of the consolidated
    version used (Art. 7ga). -/
theorem inForce2025_2459_eq : inForce2025_2459 = ⟨2025, 12, 24⟩ := by decide

/-- Directive 2026/2610 (Arts. 2, 7ga, 8, 9b): published 27 November 2026. -/
def pub2026_2610 : Date := ⟨2026, 11, 27⟩

/-- Art. 3 of Directive 2026/2610: in force on the twentieth day following publication. -/
def inForce2026_2610 : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce pub2026_2610 none

/-- Directive 2026/2610 enters into force on 17 December 2026 (Art. 7ga as amended). -/
theorem inForce2026_2610_eq : inForce2026_2610 = ⟨2026, 12, 17⟩ := by decide

/-- Art. 2(1) of Directive 2026/2610: transposition by 31 December 2027 (Art. 7ga as amended). -/
def transposition2026_2610 : Date := ⟨2027, 12, 31⟩

/-- The text of Art. 7ga and Art. 8(3) applied: the consolidated text of 24 December 2025, or
    the text as amended by Directive 2026/2610. -/
inductive Version where
  | consolidated2025
  | amended2610
  deriving DecidableEq, Repr

/-- Art. 7ga as amended by 2026/2610 is part of the Directive from 17 December 2026; before
    that date only the consolidated text exists (Assumption 10). -/
def versionInForce (d : Date) : Version :=
  if inForce2026_2610 ≤ d then .amended2610 else .consolidated2025

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 1(2) and (3): exclusions from the Directive. -/
structure ScopeFacts where
  /-- Art. 1(2): used exclusively in the non-European territories of the Member States. -/
  nonEuropeanOnly : Bool := false
  /-- Art. 1(3): registered in the Canary Islands, Ceuta and Melilla, the Azores or Madeira and
      operating only there or between there and mainland Spain or Portugal. -/
  outermostLocalOnly : Bool := false
  deriving Repr

/-- Art. 1(2) and (3): the vehicle is within the scope of the Directive. -/
def inScope (f : ScopeFacts) : Bool := !f.nonEuropeanOnly && !f.outermostLocalOnly

/-- Art. 2(1), points 17 to 22: what a vehicle is intended for. -/
inductive Purpose where
  /-- Carriage of goods. -/
  | goods
  /-- Carriage of passengers, with the number of seats in addition to the driver. -/
  | passengers (besideDriver : Nat)
  deriving DecidableEq, Repr

/-- Art. 2(1), point 17: a motor vehicle with four or more wheels, or an articulated
    combination, with its technically permissible maximum laden mass in kg. -/
structure Vehicle where
  massKg : Nat
  purpose : Purpose
  deriving DecidableEq, Repr

/-- Art. 2(1), points 19 to 22, 24 and 26: vehicle categories. -/
inductive Category where
  /-- Point 19. -/
  | heavyGoods
  /-- Point 20. -/
  | coachBus
  /-- A heavy-duty vehicle carrying at most eight passengers besides the driver (no name in
      Art. 2). -/
  | otherHeavy
  /-- Point 22. -/
  | passengerCar
  /-- Point 24. -/
  | minibus
  /-- Point 26. -/
  | lightCommercial
  deriving DecidableEq, Repr

/-- Art. 2(1), point 18: heavy-duty vehicle, more than 3,5 tonnes. -/
def Vehicle.heavyDuty (v : Vehicle) : Bool := decide (3500 < v.massKg)

/-- Art. 2(1), points 18 to 22, 24 and 26: the category of a vehicle. -/
def Vehicle.category (v : Vehicle) : Category :=
  if 3500 < v.massKg then
    match v.purpose with
    | .goods => .heavyGoods
    | .passengers n => if 8 < n then .coachBus else .otherHeavy
  else
    match v.purpose with
    | .goods => .lightCommercial
    | .passengers n => if 8 < n then .minibus else .passengerCar

/-- Art. 2(1), points 18 and 21: the heavy-duty categories. -/
def Category.isHeavy : Category → Bool
  | .heavyGoods | .coachBus | .otherHeavy => true
  | _ => false

/-- Art. 2(1), points 18 and 21: heavy-duty and light-duty are exclusive and exhaustive. -/
theorem category_isHeavy (v : Vehicle) : v.category.isHeavy = v.heavyDuty := by
  unfold Vehicle.category Vehicle.heavyDuty
  by_cases h : 3500 < v.massKg
  · cases hp : v.purpose with
    | goods => simp [h, Category.isHeavy]
    | passengers n => by_cases hn : 8 < n <;> simp [h, hn, Category.isHeavy]
  · cases hp : v.purpose with
    | goods => simp [h, Category.isHeavy]
    | passengers n => by_cases hn : 8 < n <;> simp [h, hn, Category.isHeavy]

/-- Art. 1(1)(a): the vehicle taxes covered are those on heavy goods vehicles. -/
def vehicleTaxCovered (v : Vehicle) : Bool := v.category == .heavyGoods

/-- Art. 2(1), point 41: a substantially amended arrangement raises the expected revenue by
    more than 10 % over the previous accounting year, after removing traffic growth and
    inflation (both corrections are done by the caller). -/
def substantiallyAmended (previousRevenue expectedRevenue : Nat) : Bool :=
  decide (previousRevenue * 110 < expectedRevenue * 100)

/-! ## Vehicle taxation (Arts. 5 and 6, Annex I) -/

/-- Art. 5: only the Member State of registration may charge the Art. 3 taxes (Member States
    as numeric codes). -/
def mayChargeVehicleTax (taxingState registrationState : Nat) : Bool :=
  taxingState == registrationState

/-- Annex I: axle configurations of motor vehicles and vehicle combinations. -/
inductive AxleConfig where
  | two | three | four
  | twoPlusOne | twoPlusTwo | twoPlusThree | threePlusTwo | threePlusThree
  deriving DecidableEq, Repr

/-- Annex I: a row of the table, masses in tonnes (not less than `lo`, less than `hi`),
    minimum rates in euro per year. -/
structure TaxRow where
  lo : Nat
  hi : Nat
  /-- Driving axle(s) with air suspension or recognised equivalent. -/
  air : Nat
  /-- Other driving axle suspension systems. -/
  other : Nat
  deriving DecidableEq, Repr

/-- Annex I: minimum rates of tax, euro per year. -/
def annexI : AxleConfig → List TaxRow
  | .two => [⟨12, 13, 0, 31⟩, ⟨13, 14, 31, 86⟩, ⟨14, 15, 86, 121⟩, ⟨15, 18, 121, 274⟩]
  | .three => [⟨15, 17, 31, 54⟩, ⟨17, 19, 54, 111⟩, ⟨19, 21, 111, 144⟩, ⟨21, 23, 144, 222⟩,
      ⟨23, 25, 222, 345⟩, ⟨25, 26, 222, 345⟩]
  | .four => [⟨23, 25, 144, 146⟩, ⟨25, 27, 146, 228⟩, ⟨27, 29, 228, 362⟩, ⟨29, 31, 362, 537⟩,
      ⟨31, 32, 362, 537⟩]
  | .twoPlusOne => [⟨12, 14, 0, 0⟩, ⟨14, 16, 0, 0⟩, ⟨16, 18, 0, 14⟩, ⟨18, 20, 14, 32⟩,
      ⟨20, 22, 32, 75⟩, ⟨22, 23, 75, 97⟩, ⟨23, 25, 97, 175⟩, ⟨25, 28, 175, 307⟩]
  | .twoPlusTwo => [⟨23, 25, 30, 70⟩, ⟨25, 26, 70, 115⟩, ⟨26, 28, 115, 169⟩,
      ⟨28, 29, 169, 204⟩, ⟨29, 31, 204, 335⟩, ⟨31, 33, 335, 465⟩, ⟨33, 36, 465, 706⟩,
      ⟨36, 38, 465, 706⟩]
  | .twoPlusThree => [⟨36, 38, 370, 515⟩, ⟨38, 40, 515, 700⟩]
  | .threePlusTwo => [⟨36, 38, 327, 454⟩, ⟨38, 40, 454, 628⟩, ⟨40, 44, 628, 929⟩]
  | .threePlusThree => [⟨36, 38, 186, 225⟩, ⟨38, 40, 225, 336⟩, ⟨40, 44, 336, 535⟩]

/-- Annex I: the upper mass (tonnes) of the top band of a configuration (Assumption 12). -/
def topMass (c : AxleConfig) : Nat := ((annexI c).getLast?.map (·.hi)).getD 0

/-- Annex I: the row for a configuration and a mass in kg, if the table has one; the top band
    includes its upper mass (Assumption 12). -/
def taxRow (c : AxleConfig) (kg : Nat) : Option TaxRow :=
  (annexI c).find? (fun r =>
    decide (r.lo * 1000 ≤ kg ∧ (kg < r.hi * 1000 ∨ (kg = r.hi * 1000 ∧ r.hi = topMass c))))

/-- Art. 6(1) and Annex I: the minimum annual tax in cents, or `none` where Annex I sets no
    minimum (below 12 tonnes, or outside the masses of the configuration). -/
def minimumTax (c : AxleConfig) (kg : Nat) (airSuspension : Bool) : Option Nat :=
  (taxRow c kg).map (fun r => 100 * (if airSuspension then r.air else r.other))

/-- Annex I: in every row the air-suspension minimum does not exceed the other minimum. -/
theorem annexI_air_le (c : AxleConfig) :
    (annexI c).all (fun r => decide (r.air ≤ r.other)) = true := by
  cases c <;> decide

/-- Annex I: air suspension never raises the minimum tax. -/
theorem minimumTax_air_le {c : AxleConfig} {kg : Nat} {r : TaxRow} (h : taxRow c kg = some r) :
    r.air ≤ r.other := by
  have hm := List.mem_of_find?_eq_some h
  have := List.all_eq_true.mp (annexI_air_le c) r hm
  simpa using this

/-- Art. 6(1), second subparagraph: the 65 % derogation for Greece, Italy, Portugal and Spain
    ran until two years after entry into force (Assumption 3). -/
def art6DerogationEnd : Date := ⟨2001, 7, 20⟩

/-- Art. 6(2) to (4): grounds allowing a rate below the Annex I minimum. -/
inductive Art6Ground where
  | none
  /-- Art. 6(2)(a): national or civil defence, fire and emergency services, police, road
      maintenance. -/
  | publicService
  /-- Art. 6(2)(b): occasional use by persons whose main occupation is not the carriage of
      goods, without distortion of competition, with the Commission's agreement. -/
  | occasionalUse (commissionAgreed : Bool)
  /-- Art. 6(3): Council authorisation (express or deemed) for a well-defined part of the
      territory. -/
  | council (authorised : Bool)
  /-- Art. 6(4): Article 6 of Directive 92/106/EEC (combined transport). -/
  | combinedTransport
  deriving DecidableEq, Repr

/-- Art. 6(2) to (4): whether the ground allows going below the minimum. -/
def Art6Ground.allows : Art6Ground → Bool
  | .none => false
  | .publicService => true
  | .occasionalUse a => a
  | .council a => a
  | .combinedTransport => true

/-- Art. 6(1) and (4): a national annual tax rate (cents) is lawful. `southern` marks Greece,
    Italy, Portugal and Spain. -/
def taxRateLawful (d : Date) (southern : Bool) (c : AxleConfig) (kg : Nat) (air : Bool)
    (rate : Nat) (g : Art6Ground) : Bool :=
  match minimumTax c kg air with
  | none => true
  | some m =>
    decide (m ≤ rate) || (southern && decide (d < art6DerogationEnd) && decide (m * 65 ≤ rate * 100))
      || g.allows

/-- Art. 6(1) and (4): after the derogation and without an Art. 6 ground, a lawful rate is at
    least the Annex I minimum. -/
theorem taxRateLawful_min {d : Date} {s : Bool} {c : AxleConfig} {kg m rate : Nat} {air : Bool}
    (hd : art6DerogationEnd ≤ d) (hm : minimumTax c kg air = some m)
    (h : taxRateLawful d s c kg air rate .none = true) : m ≤ rate := by
  simp only [taxRateLawful, hm, Art6Ground.allows, Bool.or_false, Bool.or_eq_true,
    Bool.and_eq_true, decide_eq_true_eq] at h
  rcases h with h | ⟨⟨_, h2⟩, _⟩
  · exact h
  · have h1 : d.toDays < art6DerogationEnd.toDays := h2
    have h3 : art6DerogationEnd.toDays ≤ d.toDays := hd
    omega

/-- Art. 6(3)(b), first subparagraph: the Commission informs the other Member States within one
    month of the request. -/
def commissionInformsBy (received : Date) : Date := received.addMonths 1

/-- Art. 6(3)(b): the Council is deemed to authorise the exemption two months after the other
    Member States were informed, unless an examination by the Council is requested. -/
def deemedAuthorisation (informed : Date) : Date := informed.addMonths 2

/-! ## Tolls and user charges: networks and double charging (Art. 7) -/

/-- Art. 7: a road section and its features. -/
structure RoadSection where
  /-- Art. 2(1), point 1: part of the trans-European road network. -/
  tenT : Bool
  /-- Art. 2(1), point 2: part of the core trans-European transport network. -/
  core : Bool
  /-- Art. 2(1), point 6: motorway. -/
  motorway : Bool
  /-- Art. 7(4): a bridge, tunnel or mountain pass. -/
  bridgeTunnelPass : Bool := false
  /-- Art. 7da: a congestion charge is levied on the section. -/
  congestionCharged : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): the full regime of Arts. 7(4) to 7k applies on the TEN-T and on
    motorways; on other roads only Art. 7(4), 7(5), 7a and 7j(1), (2), (4) apply. -/
def fullRegime (s : RoadSection) : Bool := s.tenT || s.motorway

/-- Art. 7(4): the charges levied on one section for one category of vehicle. -/
structure SectionCharges where
  toll : Bool
  userCharge : Bool
  deriving DecidableEq, Repr

/-- Art. 7(4), first subparagraph: no toll and user charge on the same section for the same
    category, except tolls on bridges, tunnels and mountain passes in a user-charge network. -/
def noDoubleCharging (s : RoadSection) (c : SectionCharges) : Bool :=
  !(c.toll && c.userCharge) || s.bridgeTunnelPass

/-- Art. 7(4): where a section carries both a toll and a user charge for the same category, it
    is a bridge, tunnel or mountain pass. -/
theorem no_double_charging {s : RoadSection} {c : SectionCharges}
    (h : noDoubleCharging s c = true) (ht : c.toll = true) (hu : c.userCharge = true) :
    s.bridgeTunnelPass = true := by
  simpa [noDoubleCharging, ht, hu] using h

/-- Art. 7(4): counterexample to "never a toll and a user charge on one section": a tunnel
    toll on a user-charge network is allowed. -/
theorem double_charging_tunnel :
    noDoubleCharging { tenT := true, core := true, motorway := true, bridgeTunnelPass := true }
      ⟨true, true⟩ = true := rfl

/-- Art. 7(3): a Member State charging passenger cars also charges light commercial
    vehicles. -/
def carsAndVansConsistent (chargesCars chargesVans : Bool) : Bool := !chargesCars || chargesVans

/-- Art. 7(10): from 25 March 2030, no user charges for heavy-duty vehicles on the core
    TEN-T. -/
def coreUserChargeBan : Date := ⟨2030, 3, 25⟩

/-- Art. 7aa(1) and (4): a combined charging system is open to a Member State that tolled its
    core network before 24 March 2022, if the impact assessment was notified at least six
    months before introduction. -/
def combinedSystemLawful (tolledCoreBefore2022 : Bool) (notified introduced : Date) : Bool :=
  tolledCoreBefore2022 && decide (notified.addMonths 6 ≤ introduced)

/-- Art. 7(10), 7(11) and 7aa(2): a user charge for heavy-duty vehicles on a section on date
    `d` is allowed. `justified` covers the grounds of Art. 7(11)(a) or (b), `notified` the
    prior notification; `combined` a lawful Art. 7aa system. -/
def hdvUserChargeAllowed (d : Date) (s : RoadSection) (justified notified combined : Bool) :
    Bool :=
  if s.core && decide (coreUserChargeBan ≤ d) then (justified && notified) || combined else true

/-- Art. 7(10): from 25 March 2030, a user charge on the core network needs an Art. 7(11)
    derogation or an Art. 7aa combined system. -/
theorem core_user_charge_needs_ground {d : Date} {s : RoadSection} {j n c : Bool}
    (hd : coreUserChargeBan ≤ d) (hc : s.core = true) (h : hdvUserChargeAllowed d s j n c = true) :
    (j = true ∧ n = true) ∨ c = true := by
  simp only [hdvUserChargeAllowed, hc, Bool.true_and] at h
  have hd' : decide (coreUserChargeBan ≤ d) = true := decide_eq_true hd
  rw [hd'] at h
  simpa using h

/-- Art. 7(12): common user-charge systems adapted or discontinued by 25 March 2032. -/
def commonSystemDeadline : Date := ⟨2032, 3, 25⟩

/-- Art. 7(13): until 25 March 2027 a Member State may charge only heavy goods vehicles of
    12 tonnes or more, on one of the grounds of (a) to (c) (Assumption 3). -/
def twelveTonneOptionEnd : Date := ⟨2027, 3, 25⟩

/-- Art. 7(13): a heavy goods vehicle of `kg` may be left uncharged on date `d`. -/
def mayLeaveUncharged (d : Date) (groundShown : Bool) (kg : Nat) : Bool :=
  groundShown && decide (d < twelveTonneOptionEnd) && decide (kg < 12000)

/-- Art. 7(15), 7a(5), 7cb(4) and 7ga(8): Commission assessments by 25 March 2027. -/
def reviewDeadline2027 : Date := ⟨2027, 3, 25⟩

/-- Art. 7(9): optional reductions or exemptions. -/
inductive Art7Exemption where
  /-- Art. 7(9)(a): heavy-duty vehicles exempt from tachographs under Regulation 165/2014. -/
  | noTachograph
  /-- Art. 7(9)(b): goods vehicles over 3,5 and under 7,5 tonnes carrying the driver's work
      material or craft goods, not for hire or reward. -/
  | craftsman (kg : Nat) (ownAccount : Bool)
  /-- Art. 7(9)(c): Art. 6(2)(a) and (b) vehicles, vehicles of persons with disabilities. -/
  | publicOrDisabled
  /-- Art. 7(9)(d): zero-emission vehicles up to 4,25 tonnes. -/
  | zeroEmission (kg : Nat)
  deriving DecidableEq, Repr

/-- Art. 7(9): the conditions of each exemption ground. -/
def Art7Exemption.available : Art7Exemption → Bool
  | .noTachograph => true
  | .craftsman kg own => own && decide (3500 < kg ∧ kg < 7500)
  | .publicOrDisabled => true
  | .zeroEmission kg => decide (kg ≤ 4250)

/-- Art. 7(7) and (8): concessions signed (or tenders received) before 24 March 2022 may stay
    outside Arts. 7ca(3), 7g(1) and (2), 7ga and 7gb until renewal or substantial amendment. -/
def concessionGrandfathered (signed : Date) (renewed substantiallyAmended : Bool) : Bool :=
  decide (signed < inForce2022_362) && !renewed && !substantiallyAmended

/-! ## Non-discrimination (Art. 7(5)) -/

/-- Art. 7(5): a journey with the features a charge may use and the features it may not use
    (countries as numeric codes). -/
structure Trip where
  category : Category
  massKg : Nat
  km : Nat
  userNationality : Nat
  operatorEstablishment : Nat
  registration : Nat
  origin : Nat
  destination : Nat
  deriving DecidableEq, Repr

/-- Art. 7(5): the same journey with every protected feature blanked. -/
def Trip.neutral (t : Trip) : Trip :=
  { t with userNationality := 0, operatorEstablishment := 0, registration := 0, origin := 0,
           destination := 0 }

/-- Art. 7(5)(a) to (d): a charge does not discriminate directly on the protected features
    (Assumption 4). -/
def NonDiscriminatory (f : Trip → Nat) : Prop := ∀ t, f t = f t.neutral

/-- Art. 7(5): a distance-based toll with a rate per category is non-discriminatory. -/
theorem distanceToll_nonDiscriminatory (rate : Category → Nat) :
    NonDiscriminatory (fun t => rate t.category * t.km) := fun _ => rfl

/-- Art. 7(5)(c): a rebate for vehicles registered in country 1 discriminates. -/
theorem residentRebate_discriminates :
    ¬ NonDiscriminatory (fun t => if t.registration = 1 then 0 else t.km) := by
  intro h
  have := h ⟨.heavyGoods, 40000, 100, 1, 1, 1, 1, 1⟩
  simp [Trip.neutral] at this

/-! ## User charges (Art. 7a, Annex II) -/

/-- Annex 0 and Annex II: Euro emission classes of heavy-duty vehicles; `cleaner` is "less
    polluting than Euro VI" of Annex IIIb (Assumption 2). -/
inductive EuroClass where
  | euro0 | euroI | euroII | euroIII | euroIV | euroV | eev | euroVI | cleaner
  deriving DecidableEq, Repr

/-- Annex 0: order of the Euro classes, from the most to the least polluting. -/
def EuroClass.rank : EuroClass → Nat
  | .euro0 => 0 | .euroI => 1 | .euroII => 2 | .euroIII => 3 | .euroIV => 4 | .euroV => 5
  | .eev => 6 | .euroVI => 7 | .cleaner => 8

/-- Annex II (as updated by C/2025/1824): maximum annual user charge in euro, including
    administrative costs, for at most three axles or for four or more axles. -/
def annexIIMaxEuro : EuroClass → Bool → Nat
  | .euro0, false => 2198 | .euro0, true => 3685
  | .euroI, false => 1911 | .euroI, true => 3190
  | .euroII, false => 1653 | .euroII, true => 2770
  | .euroIII, false => 1437 | .euroIII, true => 2399
  | .euroIV, false => 1251 | .euroIV, true => 2086
  | .euroV, false => 1088 | .euroV, true => 1813
  | .eev, false => 1088 | .eev, true => 1813
  | .euroVI, false => 990 | .euroVI, true => 1649
  | .cleaner, false => 990 | .cleaner, true => 1649

/-- Annex II: maximum annual user charge in cents. -/
def annexIIMax (e : EuroClass) (fourOrMoreAxles : Bool) : Nat := 100 * annexIIMaxEuro e fourOrMoreAxles

/-- Annex II: the maximum falls as the Euro class improves. -/
theorem annexII_antitone (e e' : EuroClass) (b : Bool) (h : e.rank ≤ e'.rank) :
    annexIIMaxEuro e' b ≤ annexIIMaxEuro e b := by
  cases e <;> cases e' <;> cases b <;> simp_all [EuroClass.rank, annexIIMaxEuro]

/-- Annex II: four or more axles always pay at least as much as three. -/
theorem annexII_axles (e : EuroClass) : annexIIMaxEuro e false ≤ annexIIMaxEuro e true := by
  cases e <;> decide

/-- Art. 7a(2): user charge rates for a heavy-duty vehicle, in cents, for a day, a week, a
    month and a year. -/
structure HdvSchedule where
  daily : Nat
  weekly : Nat
  monthly : Nat
  annual : Nat
  deriving DecidableEq, Repr

/-- Art. 7a(2): monthly at most 10 %, weekly at most 5 %, daily at most 2 % of the annual rate,
    and the annual rate within the Annex II maximum `maxAnnual`. Also Art. 8(2)(b) for common
    systems. -/
def hdvScheduleLawful (s : HdvSchedule) (maxAnnual : Nat) : Bool :=
  decide (s.annual ≤ maxAnnual) && decide (s.monthly * 100 ≤ s.annual * 10) &&
    decide (s.weekly * 100 ≤ s.annual * 5) && decide (s.daily * 100 ≤ s.annual * 2)

/-- Art. 7a(2) and Annex II: non-vacuity witness: a lawful schedule at the Euro VI,
    four-axle ceiling exists. -/
theorem lawful_vignette_exists :
    ∃ s, hdvScheduleLawful s (annexIIMax .euroVI true) = true :=
  ⟨⟨3298, 8245, 16490, 164900⟩, by decide⟩

/-- Art. 7a(2) and Annex II: a lawful daily charge is at most 2 % of the Annex II maximum. -/
theorem daily_le_two_percent {s : HdvSchedule} {m : Nat} (h : hdvScheduleLawful s m = true) :
    s.daily * 50 ≤ m := by
  simp only [hdvScheduleLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 7a(2): the daily charge is at most 2 % of the annual charge. -/
theorem daily_le_annual {s : HdvSchedule} {m : Nat} (h : hdvScheduleLawful s m = true) :
    s.daily * 50 ≤ s.annual := by
  simp only [hdvScheduleLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 7a(3): user charge rates for passenger cars, in cents; the week or 10-day period and
    the month or two-month period may each be offered or not. -/
structure CarSchedule where
  daily : Nat
  weekly : Option Nat
  tenDay : Option Nat
  monthly : Option Nat
  twoMonth : Option Nat
  annual : Nat
  deriving DecidableEq, Repr

/-- Helper for Art. 7a(3): an offered rate is at most `pct` % of the annual rate. -/
def capOk (v : Option Nat) (annual pct : Nat) : Bool :=
  match v with
  | none => true
  | some x => decide (x * 100 ≤ annual * pct)

/-- Art. 7a(3), first subparagraph: the periods offered and the ceilings of 9, 11, 12, 19 and
    30 % of the annual rate. -/
def carCapsMet (s : CarSchedule) : Bool :=
  (s.weekly.isSome || s.tenDay.isSome) && (s.monthly.isSome || s.twoMonth.isSome) &&
    decide (s.daily * 100 ≤ s.annual * 9) && capOk s.weekly s.annual 11 &&
    capOk s.tenDay s.annual 12 && capOk s.monthly s.annual 19 && capOk s.twoMonth s.annual 30

/-- Art. 7a(3), fourth subparagraph: schemes adopted before 24 March 2022 may keep higher rates
    until substantially amended, and at the latest until 25 March 2030. -/
def carScheduleLawful (d : Date) (adoptedBefore2022 amended : Bool) (s : CarSchedule) : Bool :=
  ((s.weekly.isSome || s.tenDay.isSome) && (s.monthly.isSome || s.twoMonth.isSome)) &&
    (carCapsMet s || (adoptedBefore2022 && !amended && decide (d < coreUserChargeBan)))

/-- Art. 7a(3): from 25 March 2030 the grandfathering ends. -/
theorem car_caps_from_2030 {d : Date} {g a : Bool} {s : CarSchedule} (hd : coreUserChargeBan ≤ d)
    (h : carScheduleLawful d g a s = true) : carCapsMet s = true := by
  simp only [carScheduleLawful, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h
  rcases h with ⟨_, h | ⟨_, h2⟩⟩
  · exact h
  · have h1 : d.toDays < coreUserChargeBan.toDays := h2
    have h3 : coreUserChargeBan.toDays ≤ d.toDays := hd
    omega

/-- Art. 7a(4): where rates differ, light commercial vehicles pay more than passenger cars. -/
def vanRateLawful (carRate vanRate : Nat) : Bool := vanRate == carRate || decide (carRate < vanRate)

/-! ## Infrastructure charge (Art. 7b, Art. 7e) and C-321/19 -/

/-- Art. 7b(1): the costs over the charged network, in cents. -/
structure InfraCosts where
  construction : Nat
  operation : Nat
  maintenance : Nat
  development : Nat
  /-- Art. 7b(1): return on capital or profit margin based on market conditions. -/
  returnOnCapital : Nat := 0
  /-- C-321/19, point 1: traffic police costs are not operating costs. -/
  trafficPolice : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 7b(1) as read in C-321/19: the costs a weighted average infrastructure charge may
    recover; traffic police costs are excluded. -/
def InfraCosts.recoverable (c : InfraCosts) : Nat :=
  c.construction + c.operation + c.maintenance + c.development + c.returnOnCapital

/-- Art. 7b and C-321/19, point 2: infrastructure-charge revenue over the vehicle-kilometres
    concerned does not exceed `pct` % (Art. 7b(2), at most 100) of the recoverable costs. -/
def waicLawful (revenue : Nat) (c : InfraCosts) (pct : Nat := 100) : Bool :=
  decide (pct ≤ 100) && decide (revenue * 100 ≤ c.recoverable * pct)

/-- C-321/19, point 1: traffic police costs never justify a higher charge (Art. 7b). -/
theorem trafficPolice_irrelevant (r : Nat) (c : InfraCosts) (x pct : Nat) :
    waicLawful r { c with trafficPolice := x } pct = waicLawful r c pct := rfl

/-- C-321/19, point 2: there is no tolerance: any revenue above the recoverable costs is
    unlawful (Art. 7b). -/
theorem no_tolerance {r : Nat} {c : InfraCosts} {pct : Nat} (h : c.recoverable < r) :
    waicLawful r c pct = false := by
  simp only [waicLawful, Bool.and_eq_false_iff, decide_eq_false_iff_not, Nat.not_le]
  by_cases hp : pct ≤ 100
  · right
    have : c.recoverable * pct ≤ c.recoverable * 100 := Nat.mul_le_mul_left _ hp
    have : c.recoverable * 100 < r * 100 := by omega
    omega
  · left; omega

/-- C-321/19, point 4: a cost calculation and whether it was produced in court proceedings. -/
structure CostCalculation where
  costs : InfraCosts
  inCourtProceedings : Bool
  deriving DecidableEq, Repr

/-- C-321/19, point 4 (Art. 7b): an excessive toll cannot be justified ex post by a new
    calculation produced in court proceedings. -/
def justifies (revenue : Nat) (k : CostCalculation) : Bool :=
  !k.inCourtProceedings && waicLawful revenue k.costs

/-- Art. 7e(3): arrangements in place (or tenders received) before 10 June 2008 are outside
    Art. 7e(1) and (2) while in force and not substantially amended. -/
def art7eApplies (before2008 substantiallyAmendedSince : Bool) : Bool :=
  !before2008 || substantiallyAmendedSince

/-- Art. 7h(1) and (3): notification at least six months before a new or substantially amended
    infrastructure-charge tolling arrangement. -/
def notifiedInTime (sent implemented : Date) : Bool := decide (sent.addMonths 6 ≤ implemented)

/-! ## External-cost charge (Arts. 7c, 7ca, 7cb, Annexes IIIb and IIIc) -/

/-- Annexes IIIb and IIIc: the four classes of heavy goods vehicles. -/
inductive MassClass where
  /-- Less than 12 tonnes or two axles. -/
  | m1
  /-- Between 12 and 18 tonnes or three axles. -/
  | m2
  /-- Between 18 and 32 tonnes or four axles. -/
  | m3
  /-- Above 32 tonnes or five or more axles. -/
  | m4
  deriving DecidableEq, Repr

/-- Annexes IIIb and IIIc: order of the mass classes. -/
def MassClass.rank : MassClass → Nat
  | .m1 => 1 | .m2 => 2 | .m3 => 3 | .m4 => 4

/-- Annex IIIb: class by mass alone (Assumption 1). -/
def massClassByMass (kg : Nat) : MassClass :=
  if kg < 12000 then .m1 else if kg ≤ 18000 then .m2 else if kg ≤ 32000 then .m3 else .m4

/-- Annex IIIb: class by axles alone. -/
def massClassByAxles (axles : Nat) : MassClass :=
  if axles ≤ 2 then .m1 else if axles = 3 then .m2 else if axles = 4 then .m3 else .m4

/-- Annexes IIIb and IIIc: the higher of the two classes (Assumption 1). -/
def massClass (kg axles : Nat) : MassClass :=
  if (massClassByMass kg).rank ≤ (massClassByAxles axles).rank then massClassByAxles axles
  else massClassByMass kg

/-- Annex IIIb: road type, by population density. -/
inductive Area where
  /-- 150 to 900 inhabitants per km2. -/
  | suburban
  /-- Below 150 inhabitants per km2. -/
  | interurban
  deriving DecidableEq, Repr

/-- Annex IIIb, Table 1: reference values of the external-cost charge (air and noise) for heavy
    goods vehicles, tenths of a cent per vehicle-kilometre (suburban, interurban). EEV takes the
    Euro V values (Assumption 2). -/
def annexIIIbPair : MassClass → EuroClass → Nat × Nat
  | .m1, .euro0 => (216, 115) | .m1, .euroI => (146, 75) | .m1, .euroII => (145, 73)
  | .m1, .euroIII => (112, 56) | .m1, .euroIV => (85, 40) | .m1, .euroV => (51, 21)
  | .m1, .eev => (51, 21) | .m1, .euroVI => (27, 6) | .m1, .cleaner => (24, 4)
  | .m2, .euro0 => (285, 159) | .m2, .euroI => (183, 98) | .m2, .euroII => (183, 98)
  | .m2, .euroIII => (145, 77) | .m2, .euroIV => (107, 53) | .m2, .euroV => (65, 32)
  | .m2, .eev => (65, 32) | .m2, .euroVI => (33, 9) | .m2, .cleaner => (27, 4)
  | .m3, .euro0 => (322, 183) | .m3, .euroI => (237, 131) | .m3, .euroII => (237, 130)
  | .m3, .euroIII => (189, 103) | .m3, .euroIV => (137, 70) | .m3, .euroV => (77, 40)
  | .m3, .eev => (77, 40) | .m3, .euroVI => (36, 10) | .m3, .cleaner => (29, 4)
  | .m4, .euro0 => (388, 225) | .m4, .euroI => (290, 164) | .m4, .euroII => (289, 161)
  | .m4, .euroIII => (233, 129) | .m4, .euroIV => (165, 87) | .m4, .euroV => (88, 44)
  | .m4, .eev => (88, 44) | .m4, .euroVI => (40, 10) | .m4, .cleaner => (33, 4)

/-- Annex IIIb, Table 1: the reference value for an area. -/
def annexIIIb (m : MassClass) (e : EuroClass) : Area → Nat
  | .suburban => (annexIIIbPair m e).1
  | .interurban => (annexIIIbPair m e).2

/-- Annex IIIb: suburban reference values are never below interurban ones. -/
theorem annexIIIb_suburban_ge (m : MassClass) (e : EuroClass) :
    annexIIIb m e .interurban ≤ annexIIIb m e .suburban := by
  cases m <;> cases e <;> decide

/-- Annex IIIb: cleaner Euro classes never have a higher reference value. -/
theorem annexIIIb_antitone (m : MassClass) (a : Area) (e e' : EuroClass) (h : e.rank ≤ e'.rank) :
    annexIIIb m e' a ≤ annexIIIb m e a := by
  cases m <;> cases a <;> cases e <;> cases e' <;>
    simp_all [EuroClass.rank, annexIIIb, annexIIIbPair]

/-- Annex IIIb, last paragraph: the air and noise external-cost charge respects the reference
    value, multiplied by up to 2 in mountain areas and around agglomerations; a higher factor
    needs scientific evidence and a detailed justification (`evidence`). Art. 7c(1). -/
def airNoiseChargeLawful (charge reference : Nat) (mountainOrAgglomeration evidence : Bool) : Bool :=
  evidence || decide (charge ≤ reference * (if mountainOrAgglomeration then 2 else 1))

/-- Art. 7ca(2): the air-pollution charge does not apply to vehicles meeting the most stringent
    Euro standard, until four years after the rules introducing it started to apply. -/
def airChargeExempt (mostStringent : Bool) (standardAppliesFrom d : Date) : Bool :=
  mostStringent && decide (d < standardAppliesFrom.addMonths 48)

/-- Art. 7ca(3): the air-pollution external-cost charge becomes mandatory on 25 March 2026. -/
def airChargeMandatoryFrom : Date := ⟨2026, 3, 25⟩

/-- Art. 7ca(3), Art. 7(4) second subparagraph and Art. 7(7): an air-pollution external-cost
    charge is required for heavy-duty vehicles on a tolled section on date `d`. -/
def airChargeRequired (d : Date) (tolled diversionRisk bridgeOptOut grandfathered : Bool) :
    Bool :=
  tolled && decide (airChargeMandatoryFrom ≤ d) && !diversionRisk && !bridgeOptOut &&
    !grandfathered

/-- Art. 7ga(2): CO2 emission classes of heavy-duty vehicles. -/
inductive Co2Class where
  | c1 | c2 | c3 | c4 | c5
  deriving DecidableEq, Repr

/-- Art. 7ga(2): order of the CO2 emission classes. -/
def Co2Class.rank : Co2Class → Nat
  | .c1 => 1 | .c2 => 2 | .c3 => 3 | .c4 => 4 | .c5 => 5

/-- Annex IIIc, Table 1: reference values of the CO2 external-cost charge on interurban roads,
    tenths of a cent per vehicle-kilometre, for CO2 classes 2 and 3, low-emission (class 4) and
    zero-emission (class 5) vehicles. Class 1 values, which vary by Euro class in merged table
    cells, are not encoded (`none`). -/
def annexIIIc : MassClass → Co2Class → Option Nat
  | _, .c1 => none
  | .m1, .c2 => some 44 | .m1, .c3 => some 42 | .m1, .c4 => some 24
  | .m2, .c2 => some 56 | .m2, .c3 => some 53 | .m2, .c4 => some 29
  | .m3, .c2 => some 75 | .m3, .c3 => some 70 | .m3, .c4 => some 40
  | .m4, .c2 => some 88 | .m4, .c3 => some 84 | .m4, .c4 => some 47
  | _, .c5 => some 0

/-- Annex IIIc: zero-emission vehicles have a CO2 reference value of zero. -/
theorem annexIIIc_zero (m : MassClass) : annexIIIc m .c5 = some 0 := by cases m <;> rfl

/-- Art. 7cb(1): a CO2 external-cost charge at most twice the Annex IIIc reference value;
    above the reference value it must be justified and notified. -/
def co2ChargeLawful (charge reference : Nat) (justifiedAndNotified : Bool) : Bool :=
  decide (charge ≤ 2 * reference) && (decide (charge ≤ reference) || justifiedAndNotified)

/-- Art. 7cb(1): a zero-emission vehicle bears no CO2 external-cost charge. -/
theorem zev_no_co2_charge {charge : Nat} {j : Bool} (h : co2ChargeLawful charge 0 j = true) :
    charge = 0 := by
  simp only [co2ChargeLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 7cb(2): buses and coaches pay the same or less than heavy goods vehicles. -/
def busCo2Lawful (hgvValue busValue : Nat) : Bool := decide (busValue ≤ hgvValue)

/-- Art. 7i(1): no discount on the external-cost element of a toll. -/
def externalCostDiscountLawful (discount : Nat) : Bool := discount == 0

/-! ## Congestion charge (Art. 7da, Annex V) -/

/-- Annex V, Table 2: vehicle categories for the congestion charge. -/
inductive CongestionCategory where
  | lightDuty | rigidHgv | coachBus | articulatedHgv
  deriving DecidableEq, Repr

/-- Annex V, Table 2: equivalence factors, in tenths (1, 1.9, 2.5, 2.9). Art. 7da(3). -/
def equivalenceFactor : CongestionCategory → Nat
  | .lightDuty => 10 | .rigidHgv => 19 | .coachBus => 25 | .articulatedHgv => 29

/-- Art. 7da(3): the congestion charge of a category, from the light-duty charge (cents);
    buses and coaches may be exempted partially or fully (`busExemptPct`). Motor caravans are
    never coaches here. -/
def congestionCharge (lightDutyCharge : Nat) (c : CongestionCategory) (busExemptPct : Nat := 0) :
    Nat :=
  match c with
  | .coachBus => lightDutyCharge * 25 * (100 - busExemptPct) / 1000
  | c => lightDutyCharge * equivalenceFactor c / 10

/-- Art. 7da(3) and Annex V: an articulated heavy goods vehicle never pays less than any other
    category. -/
theorem articulated_max (l : Nat) (c : CongestionCategory) (p : Nat) :
    congestionCharge l c p ≤ congestionCharge l .articulatedHgv p := by
  cases c <;> simp only [congestionCharge, equivalenceFactor]
  · exact Nat.div_le_div_right (by omega)
  · exact Nat.div_le_div_right (by omega)
  · have h1 : l * 25 * (100 - p) ≤ l * 25 * 100 := Nat.mul_le_mul_left _ (by omega)
    have h2 : l * 25 * 100 / 1000 = l * 25 / 10 := by omega
    have h3 : l * 25 * (100 - p) / 1000 ≤ l * 25 * 100 / 1000 := Nat.div_le_div_right h1
    have h4 : l * 25 / 10 ≤ l * 29 / 10 := Nat.div_le_div_right (by omega)
    omega
  · exact Nat.le_refl _

/-- Art. 7da(5): the level of the congestion charge is reviewed at least every three years. -/
def congestionReviewDue (lastReview : Date) : Date := lastReview.addMonths 36

/-! ## Mark-up (Art. 7f) and variation (Arts. 7g and 7i) -/

/-- Art. 7f(1)(b): the tier of the mark-up (Assumption 7). -/
def markupCapPct (crossBorderInvestment sharedCorridorAgreed : Bool) : Nat :=
  if sharedCorridorAgreed then 50 else if crossBorderInvestment then 25 else 15

/-- Art. 7f(1) and (5): a mark-up (cents) on a section with weighted average infrastructure
    charge `waic`; `conditions` covers points (a), (c), (d), (e) and the prior information. -/
def markupLawful (s : RoadSection) (waic markup : Nat) (crossBorder sharedAgreed conditions : Bool) :
    Bool :=
  !s.congestionCharged && conditions &&
    decide (markup * 100 ≤ waic * markupCapPct crossBorder sharedAgreed)

/-- Art. 7f(1)(b): a mark-up never exceeds 50 % of the weighted average infrastructure
    charge. -/
theorem markup_le_half {s : RoadSection} {w m : Nat} {cb sa c : Bool}
    (h : markupLawful s w m cb sa c = true) : m * 2 ≤ w := by
  simp only [markupLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  have hc : markupCapPct cb sa ≤ 50 := by
    unfold markupCapPct; split
    · omega
    · split <;> omega
  have : w * markupCapPct cb sa ≤ w * 50 := Nat.mul_le_mul_left _ hc
  omega

/-- Art. 7f(5): no mark-up on a section with a congestion charge. -/
theorem markup_not_with_congestion {s : RoadSection} {w m : Nat} {cb sa c : Bool}
    (hs : s.congestionCharged = true) : markupLawful s w m cb sa c = false := by
  simp [markupLawful, hs]

/-- Art. 7g(1)(c), (d), (f): time variation: no charge more than 175 % above the maximum
    weighted average (that is, at most 275 % of it), peak periods at most six hours a day, no
    congestion charge on the section. -/
def timeVariationLawful (s : RoadSection) (maxWaic peakCharge peakHours : Nat) : Bool :=
  decide (peakCharge * 100 ≤ maxWaic * 275) && decide (peakHours ≤ 6) && !s.congestionCharged

/-- Art. 7g(2): Euro-class variation: no charge more than 100 % above the charge for the
    strictest Euro class. -/
def euroVariationLawful (strictestCharge charge : Nat) : Bool := decide (charge ≤ 2 * strictestCharge)

/-- Art. 7i(2)(c): a frequent-user discount at most 13 % of the infrastructure charge. -/
def frequentUserDiscountLawful (infraCharge discount : Nat) (savingsReflected : Bool) : Bool :=
  savingsReflected && decide (discount * 100 ≤ infraCharge * 13)

/-! ## CO2 variation (Art. 7ga) -/

/-- Art. 7ga(2): the class of a vehicle from its CO2 emissions and the emission reduction
    trajectory of its sub-group for the year of first registration (same unit). -/
def co2Class (zeroEmission lowEmission : Bool) (co2 trajectory : Nat) : Co2Class :=
  if zeroEmission then .c5
  else if lowEmission then .c4
  else if co2 * 100 < trajectory * 92 then .c3
  else if co2 * 100 < trajectory * 95 then .c2
  else .c1

/-- Helper for Art. 7ga(2): every class has rank at least 1. -/
theorem Co2Class.rank_pos (c : Co2Class) : 1 ≤ c.rank := by cases c <;> decide

/-- Art. 7ga(2): lower emissions never lead to a worse class. -/
theorem co2Class_mono (z l : Bool) (t : Nat) {a b : Nat} (h : a ≤ b) :
    (co2Class z l b t).rank ≤ (co2Class z l a t).rank := by
  unfold co2Class
  cases z <;> cases l <;> simp only [Bool.false_eq_true, ↓reduceIte, Nat.le_refl]
  by_cases h1 : b * 100 < t * 92
  · have h3 : a * 100 < t * 92 := by omega
    simp [h1, h3, Co2Class.rank]
  · by_cases h2 : b * 100 < t * 95
    · by_cases h3 : a * 100 < t * 92
      · simp [h1, h2, h3, Co2Class.rank]
      · have h4 : a * 100 < t * 95 := by omega
        simp [h1, h2, h3, h4, Co2Class.rank]
    · simp only [h1, h2, ↓reduceIte]
      exact Co2Class.rank_pos _

/-- Art. 7ga(1), fifth subparagraph (as amended by 2025/2459): zero-emission exemptions are
    possible until 30 June 2031. -/
def zevWindowEnd : Date := ⟨2031, 6, 30⟩

/-- Art. 7ga(1): whether date `d` is within the zero-emission exemption window. -/
def inZevWindow (d : Date) : Bool := decide (d ≤ zevWindowEnd)

/-- Art. 7ga(3): the band of reductions, in basis points, compared with class 1. -/
def reductionBand : Co2Class → Nat × Nat
  | .c1 => (0, 0)
  | .c2 => (500, 1500)
  | .c3 => (1500, 3000)
  | .c4 => (3000, 5000)
  | .c5 => (5000, 7500)

/-- Art. 7ga(1) and (3): a reduction `r` (basis points) for class `c` on date `d` is lawful;
    `zevR` is the reduction granted to zero-emission vehicles. Under the consolidated text,
    class 5 may reach 100 % during the window; under Directive 2026/2610, class 4 may also
    reach 75 % during the window if zero-emission vehicles are exempt, and from 1 July 2031
    only below the zero-emission reduction (Assumptions 8 and 10). -/
def reductionLawful (v : Version) (d : Date) (c : Co2Class) (r zevR : Nat) : Bool :=
  match c with
  | .c5 => decide (5000 ≤ r) && decide (r ≤ (if inZevWindow d then 10000 else 7500))
  | .c4 =>
    match v with
    | .consolidated2025 => decide (3000 ≤ r ∧ r ≤ 5000)
    | .amended2610 =>
      if inZevWindow d then
        decide (3000 ≤ r) && decide (r ≤ (if zevR = 10000 then 7500 else 5000))
      else decide (3000 ≤ r ∧ r ≤ 5000 ∧ r < zevR)
  | c => decide ((reductionBand c).1 ≤ r ∧ r ≤ (reductionBand c).2)

/-- Art. 7ga(1) and (3)(d): a zero-emission reduction is between 50 % and 100 %. -/
theorem zev_reduction_bounds {v : Version} {d : Date} {r z : Nat}
    (h : reductionLawful v d .c5 r z = true) : 5000 ≤ r ∧ r ≤ 10000 := by
  simp only [reductionLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  refine ⟨h.1, ?_⟩
  have := h.2
  split at this <;> omega

/-- Art. 7ga(1), fifth subparagraph: from 1 July 2031, a zero-emission reduction is between
    50 % and 75 %. -/
theorem zev_reduction_after_2031 {v : Version} {d : Date} {r z : Nat}
    (hd : (⟨2031, 7, 1⟩ : Date) ≤ d) (h : reductionLawful v d .c5 r z = true) :
    5000 ≤ r ∧ r ≤ 7500 := by
  have hw : inZevWindow d = false := by
    simp only [inZevWindow, decide_eq_false_iff_not]
    intro h'
    have h1 : (⟨2031, 7, 1⟩ : Date).toDays ≤ d.toDays := hd
    have h2 : d.toDays ≤ zevWindowEnd.toDays := h'
    have h3 : zevWindowEnd.toDays < (⟨2031, 7, 1⟩ : Date).toDays := by decide
    omega
  simp only [reductionLawful, hw, Bool.false_eq_true, ↓reduceIte, Bool.and_eq_true,
    decide_eq_true_eq] at h
  exact h

/-- Art. 7ga(1), fifth subparagraph: counterexample to "at most 75 %": a full exemption of
    zero-emission vehicles is lawful on 30 June 2031 and unlawful on 1 July 2031. -/
theorem zev_exemption_window :
    reductionLawful .consolidated2025 ⟨2031, 6, 30⟩ .c5 10000 10000 = true ∧
      reductionLawful .consolidated2025 ⟨2031, 7, 1⟩ .c5 10000 10000 = false := by decide

/-- Art. 7ga(3): non-vacuity witness: a 60 % reduction for zero-emission vehicles is lawful
    after 1 July 2031. -/
theorem zev_reduction_witness : reductionLawful .consolidated2025 ⟨2032, 1, 1⟩ .c5 6000 6000 = true := by
  decide

/-- Art. 7ga(3): the charge after a reduction of `r` basis points from the class 1 charge. -/
def reducedCharge (base r : Nat) : Nat := base * (10000 - r) / 10000

/-- Art. 7ga(3)(d): a zero-emission vehicle pays at most half of the class 1 charge. -/
theorem zev_pays_at_most_half {v : Version} {d : Date} {r z : Nat} (base : Nat)
    (h : reductionLawful v d .c5 r z = true) : reducedCharge base r * 2 ≤ base := by
  have hb := (zev_reduction_bounds h).1
  unfold reducedCharge
  have h1 := Nat.div_mul_le_self (base * (10000 - r)) 10000
  have h2 : base * (10000 - r) ≤ base * 5000 := Nat.mul_le_mul_left _ (by omega)
  generalize base * (10000 - r) / 10000 = q at h1
  generalize base * (10000 - r) = m at h1 h2
  omega

/-- Art. 7ga(2), second subparagraph: classes 2 and 3 are reassessed every six years after
    first registration; the `n`th reassessment. -/
def reassessmentDue (firstRegistration : Date) (n : Nat) : Date :=
  firstRegistration.addMonths (72 * n)

/-- Art. 7ga(11) (Assumption 9): ETS2 operates from its first cap year, reused from
    `EuLaw.Climate.ETS2`. -/
def ets2Operating (year : Nat) : Bool := decide (EuLaw.Climate.ETS2.firstCapYear ≤ year)

/-- Art. 7ga(1), (5) and (11): the CO2 variation of infrastructure charges is mandatory unless
    a CO2 external-cost charge varied under Annex IIIc is levied (7ga(5), infrastructure charge
    only) or another Union fuel carbon-pricing measure applies (7ga(11)). -/
def co2VariationMandatory (year : Nat) (co2ExternalChargeVaried : Bool) : Bool :=
  !co2ExternalChargeVaried && !ets2Operating year

/-- Art. 7ga(11): once ETS2 operates (2028), the CO2 variation is no longer mandatory. -/
theorem co2Variation_optional_with_ets2 (b : Bool) : co2VariationMandatory 2028 b = false := by
  simp [co2VariationMandatory, ets2Operating, EuLaw.Climate.ETS2.firstCapYear]

/-- Art. 8(3) as replaced by Directive 2026/2610: in a common user-charge system, the final
    date for the Art. 7ga(1) variation for sub-groups 4-UD to 10-LH is 25 March 2025. -/
def commonSystemVariationDate : Date := ⟨2025, 3, 25⟩

/-! ## Collection (Art. 7j) -/

/-- Art. 7j(2a), third subparagraph: where the Member State accepts later evidence of the
    emission class, it does so for 30 days or a longer period (`extraDays`) after use. -/
def evidenceDeadline (use : Date) (extraDays : Nat) : Date := use.addDays (30 + extraDays)

/-! ## Excluded charges and revenues (Art. 9) -/

/-- Art. 9(1) and (1a): charges the Directive does not prevent, applied without
    discrimination. -/
inductive OtherCharge where
  | registrationTax
  | abnormalLoad
  | parking
  | urbanTraffic
  | urbanRegulatory
  | electricRoadSystem
  deriving DecidableEq, Repr

/-- Art. 9(1) and (1a): each of those charges is allowed if non-discriminatory. -/
def otherChargeAllowed (_c : OtherCharge) (nonDiscriminatory : Bool) : Bool := nonDiscriminatory

/-- Art. 9(2): Member States determine the use of revenues; the earmarking for transport is a
    recommendation ("should"), unlike the congestion-charge revenues of Art. 7da(4) and the
    mark-up revenues of Art. 7f(1)(a), which are binding. -/
def earmarkingBinding : Bool := false

/-- Art. 9e(2): the delegation runs for five years from 24 March 2022. -/
def delegationEnd : Date := inForce2022_362.addMonths 60

/-! ## Exchange rates, indexation, reports (Arts. 10, 10a, 11) -/

/-- Art. 10(2): a Member State outside the euro may keep its amounts if the conversion would
    change them by less than 5 %. -/
def mayKeepNationalAmount (current converted : Nat) : Bool :=
  decide ((if current ≤ converted then converted - current else current - converted) * 100 <
    current * 5)

/-- Helper for Art. 10a: division rounded up. -/
def ceilDiv (a b : Nat) : Nat := (a + b - 1) / b

/-- Helper for Art. 10a: rounding up never undershoots. -/
theorem ceilDiv_spec (a b : Nat) (hb : 0 < b) : a ≤ ceilDiv a b * b := by
  unfold ceilDiv
  have h1 := Nat.div_add_mod (a + b - 1) b
  have h2 := Nat.mod_lt (a + b - 1) hb
  rw [Nat.mul_comm]
  generalize b * ((a + b - 1) / b) = q at h1 ⊢
  generalize (a + b - 1) % b = r at h1 h2
  omega

/-- Art. 10a(1): the adapted amount (whole euros for Annex II, tenths of a cent for Annexes
    IIIb and IIIc) for index levels `oldIndex` and `newIndex`, rounded up (Assumption 11). -/
def adaptAmount (base oldIndex newIndex : Nat) : Nat := ceilDiv (base * newIndex) oldIndex

/-- Art. 10a(1): the adapted amount is never below the exact indexed amount. -/
theorem adaptAmount_ge (base o n : Nat) (ho : 0 < o) : base * n ≤ adaptAmount base o n * o :=
  ceilDiv_spec _ _ ho

/-- Art. 10a(1): the `n`th adaptation (every two years) is due by 31 March of 2025 + 2n. -/
def adaptationDue (n : Nat) : Date := ⟨2025 + 2 * n, 3, 31⟩

/-- Art. 10a(2): the adapted amounts enter into force on the first day of the month following
    publication. -/
def adaptedAmountsInForce (published : Date) : Date :=
  EuLaw.Institutions.OfficialJournal.firstDayOfNthMonthFollowing published 1

/-- Art. 10a(2): the update C/2025/1824, published on 24 March 2025, applies from
    1 April 2025. -/
theorem update2025_inForce : adaptedAmountsInForce ⟨2025, 3, 24⟩ = ⟨2025, 4, 1⟩ := by decide

/-- Art. 11(1): the `n`th report on tolls and user charges is due by 25 March of 2025 + 5n. -/
def reportDue (n : Nat) : Date := ⟨2025 + 5 * n, 3, 25⟩

/-! ## Link with the Energy Taxation Directive (reused from `EuLaw.Tax.Excise`) -/

/-- Art. 7 and Art. 7a: the Member State levies tolls or user charges on goods vehicles,
    which is the "road user charge system" of Art. 7(4) of Directive 2003/96/EC. -/
def chargesGoodsVehicles (tolls userCharges : Bool) : Bool := tolls || userCharges

/-- Art. 7: without tolls or user charges on goods vehicles, the Directive 2003/96/EC rate for
    commercial gas oil may not fall below the national level of 1 January 2003. -/
theorem etd_needs_road_charges {d : Date} {rate n03 : Nat} {be : Bool}
    (h : EuLaw.Tax.Excise.commercialRateLawful d rate n03 (chargesGoodsVehicles false false) be
      = true) : n03 ≤ rate := by
  simp [EuLaw.Tax.Excise.commercialRateLawful, chargesGoodsVehicles] at h
  exact h.2

/-- Art. 14 of 31999L0062: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art14Addressees : List String := ["Member States"]

end EuLaw.Transport.RoadCharging

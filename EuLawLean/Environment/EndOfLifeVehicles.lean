import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.VehicleTypeApproval

/-!
# Directive 2000/53/EC on end-of-life vehicles

Directive 2000/53/EC of the European Parliament and of the Council of 18 September 2000 on
end-of life vehicles, OJ L 269, 21.10.2000, p. 34, ELI <http://data.europa.eu/eli/dir/2000/53/oj>,
CELEX 32000L0053.

Version used: the consolidated text 02000L0053-20230330 (CELLAR), the latest consolidation. It
includes every amending act recorded by CELLAR up to Commission Delegated Directive (EU) 2023/544
of 16 December 2022 (M16, OJ L 73, 10.3.2023, p. 5), whose marker precedes Annex II in the
consolidated text. CELLAR records no
later amending act. It records one later act affecting the Directive, read on CELLAR in this run:
Regulation (EU) 2026/1738 of 8 July 2026 on circularity requirements for vehicle design and on
management of end-of-life vehicles (OJ L, 2026/1738, 24.7.2026). Its Art. 57(1) repeals the
Directive with effect from 1 September 2028, but keeps some provisions applying longer; it entered
into force on the twentieth day after publication, 13 August 2026 (its Art. 59(1)), and from that
date its Art. 53 moves the battery restrictions into Annex I to Regulation (EU) 2023/1542. Only
those repeal and transition rules of Regulation 2026/1738 are modelled here.

Pending proposals were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 2(1): 'vehicle' means category M1 or N1 and three-wheel motor vehicles, but excluding
  motor tricycles. The categories reuse `EuLaw.InternalMarket.VehicleTypeApproval.Category`.
* Art. 3(3): a small-series producer exempt from Directive 70/156/EEC under its Art. 8(2)(a) may be
  exempted from Arts. 7(4), 8 and 9. Art. 3(4): special-purpose vehicles are excluded from Art. 7.
  Art. 3(5): for three-wheel motor vehicles only Arts. 5(1), 5(2) and 6 apply. This is a
  difference from the figures given with the task: three-wheel motor vehicles are within the
  definition of 'vehicle' but outside the heavy-metal ban, free take-back, the certificate of
  destruction and the targets.
* Art. 4(2)(a): materials and components of vehicles put on the market after 1 July 2003 may not
  contain lead, mercury, cadmium or hexavalent chromium, other than in the cases of Annex II.
* Annex II: maximum concentration values of 0.1 % by weight in homogeneous material for lead,
  hexavalent chromium and mercury and 0.01 % for cadmium; spare parts put on the market after
  1 July 2003 for vehicles put on the market before 1 July 2003 are exempt, except wheel balance
  weights, carbon brushes for electric motors and brake linings; the 46 rows of the table (entries
  1(a) to 16, entry 14 split into its points (a) to (c)), with metal, content cap, scope and expiry,
  labelling mark and review notes (2024 or 2025). The table cells were checked against the HTML
  of the consolidated text, not only its flat text.
* Art. 5(3): the certificate of destruction is a condition for deregistration (or is notified to
  the competent authority where a Member State had no deregistration system); it is issued by
  permitted treatment facilities or, where the Member State allows it, by producers, dealers and
  collectors on behalf of an authorised treatment facility who guarantee the transfer and are
  registered; issuing it gives no right to reimbursement unless explicitly arranged.
* Art. 5(4): delivery to an authorised treatment facility without cost for the last holder or
  owner; producers meet all or a significant part of the costs or take vehicles back; the delivery
  may be not fully free of charge when the engine or coachwork is missing or waste was added.
  Case C-64/09 Commission v France (judgment of 15 April 2010, operative point 1, read in this run):
  excluding demolishers which have accepted delivery of an end-of-life vehicle for destruction
  from the system of compensation for treatment costs is an incorrect transposition of Art. 5(4).
* Art. 5(5): mutual recognition of certificates of destruction.
* Art. 6(2): a permit, or registration under the derogation for recovery of waste from vehicles
  already depolluted under Annex I(3), subject to an inspection before registration and once a
  year. Art. 6(3) and Annex I(3): the four depollution operations before further treatment.
* Art. 7(2): from 1 January 2006, reuse and recovery at least 85 % and reuse and recycling at least
  80 % by an average weight per vehicle and year; for vehicles produced before 1 January 1980,
  Member States may set lower targets but not below 75 % and 70 %; from 1 January 2015, 95 % and
  85 %. Meeting the 2015 targets meets the 2006 targets (`meets2015_meets2006`).
  Case C-394/05 Commission v Italy (judgment of 24 May 2007, operative part, read in this run):
  Italy failed to fulfil its obligations under, among others, Art. 3(5) and the second
  subparagraph of Art. 7(2)(a).
* Art. 7(4): type-approved vehicles re-usable and/or recyclable to at least 85 % and re-usable
  and/or recoverable to at least 95 % by weight.
* Art. 8(3): dismantling information within six months after the vehicle is put on the market.
* Art. 9(1a): data on Art. 7(2) reported within 18 months of the end of the reporting year.
* Art. 9a(2) and (6): delegation for five years from 4 July 2018, tacitly extended; objection
  period of two months from notification, extended by two months.
* Art. 10(1): transposition by 21 April 2002. Art. 10(3): Arts. 4(1), 5(1), 7(1), 8(1), 8(3), 9(2)
  and the detailed rules of Art. 5(4) may be transposed by agreements meeting conditions (a) to
  (e); in case of non-compliance the Member State must legislate (f).
* Art. 12: entry into force on the day of publication (21 October 2000); Art. 5(4) applies from
  1 July 2002 for vehicles put on the market as from that date and from 1 January 2007 for earlier
  vehicles; Member States may apply it earlier.
* Regulation (EU) 2026/1738, Art. 57(1): repeal with effect from 1 September 2028; Art. 4(2) and
  Annex II continue until 31 August 2032, except entries 5(a), 5(b)(i), 5(b)(ii) and 16, which
  cease to apply from 13 August 2026; Arts. 5(4) second subparagraph, 6(3) second subparagraph,
  7(1), 8(3) and 8(4), Art. 6(3) first subparagraph and Annex I, and Art. 9(1a) first and third
  subparagraphs, 9(1b) and 9(1d) until 31 August 2029; Art. 7(2)(b) until 31 December 2030;
  Art. 9(1a) second subparagraph until 31 August 2031.

Not modelled: the objectives (Art. 1), the definitions other than Art. 2(1), the prevention duties
of Art. 4(1), the delegation of Art. 4(2)(b) and the spent Art. 4(2)(c), the collection systems of
Art. 5(1), Art. 6(1), (4) and (5), the storage sites and recycling operations of Annex I points 1,
2, 4 and 5, Art. 7(1), (3) and (5), coding standards (Art. 8(1), (2)), Art. 8(4), the publication
duties of Art. 9(2), the Commission review (Arts. 9(1c) and 10a), the committee (Art. 11) and
Art. 13; and Regulation 2026/1738 apart from its Arts. 53, 57 and 59.

Assumptions:
* The references to Annex IIA to Directive 70/156/EEC and to Directive 92/61/EEC are read onto the
  categories of Regulation (EU) 2018/858; no correlation provision was read. Whether a three-wheel
  vehicle is a 'motor tricycle' is an input.
* "After 1 July 2003" (Art. 4(2)(a), Annex II) is strict and "before 1 July 2003" is strict, so a
  vehicle put on the market on 1 July 2003 is outside the ban, and spare parts for it are not
  exempt under the second paragraph of Annex II.
* The second paragraph of Annex II implies that spare parts put on the market after 1 July 2003 are
  within the ban even when the vehicle is older; the ban is therefore applied to such spare parts.
* The content caps of Annex II entries ("containing up to 0,35 % lead by weight") are compared
  with the same concentration figure as the tolerated maximum, in ppm by weight (the brief's
  basis points are too coarse for 0.01 %: 1 ppm = 0.0001 %). The minimum of 85 % lead in entry 8(e)
  and the technical conditions of the entries are matters for the user, who names the entry.
* "Vehicles type approved before D and spare parts for these vehicles" is read as covering a
  material or component whose vehicle was type-approved before D, spare part or not; "as spare
  parts for vehicles put on the market before D" only covers spare parts; entry 8(g)(ii) covers
  vehicles type-approved from 1 October 2022 and their spare parts. A row with an empty scope cell
  or only a review note has no expiry.
* The labelling mark of entry 10(a) is limited to components other than piezo in engines; the
  model records the mark without that limit.
* From 13 August 2026 the battery entries cease to apply under the Directive while Art. 53 of
  Regulation 2026/1738 moves the battery restrictions and exemptions into Annex I to Regulation
  2023/1542. A use claimed under those entries is then reported as governed by that Regulation
  (`Verdict.batteryRegulation`), not as prohibited; the literal text would leave the Directive's
  ban without the battery exemptions until 31 August 2032.
* The Art. 7(2) targets apply per calendar year: point (a) for the years 2006 to 2014, point (b)
  from 2015 to 2030 (Regulation 2026/1738, Art. 57(1)(d)). The lower targets for vehicles produced
  before 1980 belong to point (a) only.
* "Without any cost ... as a result of the vehicle's having no or a negative market value" is read
  as: no charge at all for the delivery, unless the third subparagraph of Art. 5(4) is used.
* Deadlines counted from an event (Arts. 8(3), 9(1a), 9a(6)) follow Regulation 1182/71; the end of
  the reporting year is 31 December.
* Qualitative findings (permits, inspections, guarantees, enforceability of agreements) are inputs.
-/

namespace EuLaw.Environment.EndOfLifeVehicles

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (periodEndDate periodEnd)

/-- Art. 2(1): the vehicle categories of the type-approval legislation, reused from Regulation
    (EU) 2018/858 (see Assumptions). -/
abbrev Category := EuLaw.InternalMarket.VehicleTypeApproval.Category

/-! ## Dates (Arts. 10 and 12; Regulation 2026/1738, Arts. 57 and 59) -/

/-- Art. 12(1): publication in OJ L 269 of 21 October 2000. -/
def published : Date := ⟨2000, 10, 21⟩

/-- Art. 12(1): entry into force on the day of publication. -/
def entryIntoForce : Date := published

/-- Art. 10(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2002, 4, 21⟩

/-- Regulation 2026/1738 (repealing the Directive, Art. 57): publication on 24 July 2026. -/
def reg2026_1738Published : Date := ⟨2026, 7, 24⟩

/-- Regulation 2026/1738, Art. 59(1): entry into force on 13 August 2026. -/
def reg2026_1738InForce : Date := ⟨2026, 8, 13⟩

/-- Regulation 2026/1738, Art. 59(1): twentieth day following publication, computed with the
    Official Journal rules. -/
theorem reg2026_1738_inForce :
    EuLaw.Institutions.OfficialJournal.entryIntoForce reg2026_1738Published none =
      reg2026_1738InForce := by
  decide

/-! ## Scope (Arts. 2(1) and 3) -/

/-- Art. 2(1): the kinds of motor vehicle relevant to the definition of 'vehicle'. -/
inductive Kind where
  /-- A vehicle of a type-approval category (Art. 2(1), first part). -/
  | approved (c : Category)
  /-- A three-wheel motor vehicle other than a motor tricycle (Art. 2(1)). -/
  | threeWheelMotor
  /-- A motor tricycle, excluded by Art. 2(1). -/
  | motorTricycle
  /-- Any other vehicle. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1): whether a kind is a 'vehicle' within the meaning of the Directive. -/
def Kind.isVehicle : Kind → Bool
  | .approved .M1 => true
  | .approved .N1 => true
  | .approved _ => false
  | .threeWheelMotor => true
  | .motorTricycle => false
  | .other => false

/-- Arts. 3(3) to 3(5): the provisions whose application depends on the vehicle. -/
inductive Provision where
  /-- Art. 4(2): heavy metals. -/
  | art4_2
  /-- Art. 5(1): collection systems. -/
  | art5_1
  /-- Art. 5(2): transfer to authorised treatment facilities. -/
  | art5_2
  /-- Art. 5(3): certificate of destruction. -/
  | art5_3
  /-- Art. 5(4): free take-back. -/
  | art5_4
  /-- Art. 5(5): mutual recognition of certificates. -/
  | art5_5
  /-- Art. 6: treatment. -/
  | art6
  /-- Art. 7 other than paragraph 4: reuse and recovery. -/
  | art7
  /-- Art. 7(4): type-approval recyclability. -/
  | art7_4
  /-- Art. 8: coding standards and dismantling information. -/
  | art8
  /-- Art. 9: reporting and information. -/
  | art9
  deriving DecidableEq, Repr

/-- Art. 3: the facts about a vehicle that decide which provisions apply. -/
structure Vehicle where
  /-- Art. 2(1). -/
  kind : Kind
  /-- Art. 3(4): special-purpose vehicle (second indent of Art. 4(1)(a) of Directive
      70/156/EEC). -/
  specialPurpose : Bool := false
  /-- Art. 3(3): the producer only makes or imports vehicles exempt under Art. 8(2)(a) of Directive
      70/156/EEC and the Member State has exempted him. -/
  smallSeriesExempted : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 3(1), 3(3), 3(4) and 3(5): whether a provision applies to a vehicle. -/
def applies (v : Vehicle) (p : Provision) : Bool :=
  match v.kind with
  | .threeWheelMotor => p == .art5_1 || p == .art5_2 || p == .art6
  | k => k.isVehicle &&
      match p with
      | .art7 => !v.specialPurpose
      | .art7_4 => !v.specialPurpose && !v.smallSeriesExempted
      | .art8 => !v.smallSeriesExempted
      | .art9 => !v.smallSeriesExempted
      | _ => true

/-- Art. 3(5): for three-wheel motor vehicles only Arts. 5(1), 5(2) and 6 apply. -/
theorem threeWheel_only (p : Provision) (s e : Bool)
    (h : applies ⟨.threeWheelMotor, s, e⟩ p = true) :
    p = .art5_1 ∨ p = .art5_2 ∨ p = .art6 := by
  revert h; cases p <;> cases s <;> cases e <;> decide

/-- Art. 2(1): a vehicle of category M2 (a bus) is outside the Directive altogether. -/
theorem m2_outside (p : Provision) (s e : Bool) :
    applies ⟨.approved .M2, s, e⟩ p = false := by
  cases p <;> cases s <;> cases e <;> decide

/-- Art. 2(1): motor tricycles are outside the Directive. -/
theorem motorTricycle_outside (p : Provision) (s e : Bool) :
    applies ⟨.motorTricycle, s, e⟩ p = false := by
  cases p <;> cases s <;> cases e <;> decide

/-- Art. 3(4): special-purpose vehicles are excluded from Art. 7, but remain subject to the
    heavy-metal ban of Art. 4(2). -/
theorem specialPurpose_art7 (e : Bool) :
    applies ⟨.approved .M1, true, e⟩ .art7 = false ∧
      applies ⟨.approved .M1, true, e⟩ .art4_2 = true := by
  cases e <;> decide

/-! ## Heavy metals (Art. 4(2) and Annex II) -/

/-- Art. 4(2)(a): the four restricted heavy metals. -/
inductive Metal where
  | lead
  | mercury
  | cadmium
  | hexavalentChromium
  deriving DecidableEq, Repr

/-- Annex II, first paragraph: maximum concentration tolerated, in ppm by weight in homogeneous
    material: 0.1 % (1 000 ppm) for lead, hexavalent chromium and mercury, 0.01 % (100 ppm) for
    cadmium. -/
def maxConcentrationPpm : Metal → Nat
  | .cadmium => 100
  | _ => 1000

/-- Annex II, first paragraph: the cadmium value is ten times stricter than the others. -/
theorem cadmium_ten_times_stricter (m : Metal) (h : m ≠ .cadmium) :
    10 * maxConcentrationPpm .cadmium = maxConcentrationPpm m := by
  revert h; cases m <;> decide

/-- Art. 4(2)(a): the ban covers vehicles put on the market after 1 July 2003. -/
def banDate : Date := ⟨2003, 7, 1⟩

/-- Regulation 2026/1738, Art. 57(1)(a): Art. 4(2) and Annex II continue to apply until
    31 August 2032. -/
def art4_2LastDay : Date := ⟨2032, 8, 31⟩

/-- Regulation 2026/1738, Art. 57(1)(a) and Art. 59(2): entries 5(a), 5(b)(i), 5(b)(ii) and 16 of
    Annex II cease to apply from 13 August 2026. -/
def batteryEntriesCease : Date := reg2026_1738InForce

/-- Annex II, second column: the scope and expiry date of an exemption. -/
inductive ExemptionScope where
  /-- No expiry date (empty cell or only a review note). -/
  | noExpiry
  /-- "Vehicles type approved before D and spare parts for these vehicles". -/
  | typeApprovedBefore (d : Date)
  /-- "Vehicles type-approved from D and spare parts for these vehicles" (entry 8(g)(ii)). -/
  | typeApprovedFrom (d : Date)
  /-- "As spare parts for vehicles put on the market before D". -/
  | sparePartsForVehiclesBefore (d : Date)
  /-- "As spare parts for engine types developed before D" (entry 9). -/
  | sparePartsForEngineTypesBefore (d : Date)
  deriving DecidableEq, Repr

/-- Annex II: the entries of the table, named after their numbers (`e8gii` is entry 8(g)(ii);
    entry 14 is split into its points (a), (b) and (c)). -/
inductive Entry where
  | e1a | e1b | e2a | e2b | e2ci | e2cii | e3 | e4a | e4b
  | e5a | e5bi | e5bii | e6 | e7a | e7b | e7c
  | e8a | e8b | e8c | e8d | e8e | e8fi | e8fii | e8gi | e8gii | e8h | e8i | e8j | e8k
  | e9 | e10a | e10b | e10c | e10d | e11 | e12
  | e13a | e13b | e14a | e14b | e14c | e15a | e15b | e16
  deriving DecidableEq, Repr

/-- Annex II: the metal of each entry (entries 1 to 12 lead, 13 and 14 hexavalent chromium, 15
    mercury, 16 cadmium). -/
def Entry.metal : Entry → Metal
  | .e13a | .e13b | .e14a | .e14b | .e14c => .hexavalentChromium
  | .e15a | .e15b => .mercury
  | .e16 => .cadmium
  | _ => .lead

/-- Annex II: the content cap written in the entry, in ppm by weight (0.35 % in entries 1(a) and
    1(b), 2 % in 2(a), 1.5 % in 2(b), 0.4 % in 2(c), 4 % in 3, 0.5 % in 7(b) and 7(c), 0.75 % of
    the cooling solution in 14). -/
def Entry.capPpm : Entry → Option Nat
  | .e1a | .e1b => some 3500
  | .e2a => some 20000
  | .e2b => some 15000
  | .e2ci | .e2cii => some 4000
  | .e3 => some 40000
  | .e7b | .e7c => some 5000
  | .e14a | .e14b | .e14c => some 7500
  | _ => none

/-- Annex II, second column: the scope and expiry date of each entry. -/
def Entry.scope : Entry → ExemptionScope
  | .e1a => .noExpiry
  | .e1b => .typeApprovedBefore ⟨2016, 1, 1⟩
  | .e2a => .sparePartsForVehiclesBefore ⟨2005, 7, 1⟩
  | .e2b => .sparePartsForVehiclesBefore ⟨2008, 7, 1⟩
  | .e2ci => .typeApprovedBefore ⟨2028, 1, 1⟩
  | .e2cii => .noExpiry
  | .e3 => .noExpiry
  | .e4a => .sparePartsForVehiclesBefore ⟨2008, 7, 1⟩
  | .e4b => .sparePartsForVehiclesBefore ⟨2011, 7, 1⟩
  | .e5a => .typeApprovedBefore ⟨2019, 1, 1⟩
  | .e5bi => .noExpiry
  | .e5bii => .typeApprovedBefore ⟨2024, 1, 1⟩
  | .e6 => .typeApprovedBefore ⟨2016, 1, 1⟩
  | .e7a => .sparePartsForVehiclesBefore ⟨2005, 7, 1⟩
  | .e7b => .sparePartsForVehiclesBefore ⟨2006, 7, 1⟩
  | .e7c => .sparePartsForVehiclesBefore ⟨2009, 7, 1⟩
  | .e8a => .typeApprovedBefore ⟨2016, 1, 1⟩
  | .e8b => .typeApprovedBefore ⟨2011, 1, 1⟩
  | .e8c => .typeApprovedBefore ⟨2013, 1, 1⟩
  | .e8d => .typeApprovedBefore ⟨2015, 1, 1⟩
  | .e8e => .noExpiry
  | .e8fi => .typeApprovedBefore ⟨2017, 1, 1⟩
  | .e8fii => .typeApprovedBefore ⟨2024, 1, 1⟩
  | .e8gi => .typeApprovedBefore ⟨2022, 10, 1⟩
  | .e8gii => .typeApprovedFrom ⟨2022, 10, 1⟩
  | .e8h => .typeApprovedBefore ⟨2016, 1, 1⟩
  | .e8i => .typeApprovedBefore ⟨2016, 1, 1⟩
  | .e8j => .typeApprovedBefore ⟨2020, 1, 1⟩
  | .e8k => .typeApprovedBefore ⟨2024, 1, 1⟩
  | .e9 => .sparePartsForEngineTypesBefore ⟨2003, 7, 1⟩
  | .e10a => .noExpiry
  | .e10b => .noExpiry
  | .e10c => .typeApprovedBefore ⟨2016, 1, 1⟩
  | .e10d => .typeApprovedBefore ⟨2017, 1, 1⟩
  | .e11 => .typeApprovedBefore ⟨2006, 7, 1⟩
  | .e12 => .typeApprovedBefore ⟨2019, 1, 1⟩
  | .e13a => .sparePartsForVehiclesBefore ⟨2007, 7, 1⟩
  | .e13b => .sparePartsForVehiclesBefore ⟨2008, 7, 1⟩
  | .e14a => .typeApprovedBefore ⟨2020, 1, 1⟩
  | .e14b => .typeApprovedBefore ⟨2026, 1, 1⟩
  | .e14c => .noExpiry
  | .e15a => .typeApprovedBefore ⟨2012, 7, 1⟩
  | .e15b => .typeApprovedBefore ⟨2012, 7, 1⟩
  | .e16 => .sparePartsForVehiclesBefore ⟨2008, 12, 31⟩

/-- Annex II, third column and Art. 4(2)(b)(iv): entries marked to be labelled or made
    identifiable (5, 6, 8, 10(a), 12, 14 and 15). -/
def Entry.labelled : Entry → Bool
  | .e5a | .e5bi | .e5bii | .e6 => true
  | .e8a | .e8b | .e8c | .e8d | .e8e | .e8fi | .e8fii | .e8gi | .e8gii | .e8h | .e8i | .e8j
  | .e8k => true
  | .e10a | .e12 | .e14a | .e14b | .e14c | .e15a | .e15b => true
  | _ => false

/-- Annex II, notes (1) and (3): the year in which an entry is to be reviewed. -/
def Entry.reviewYear : Entry → Option Nat
  | .e2cii | .e8e | .e8gii => some 2024
  | .e3 | .e5bi => some 2025
  | _ => none

/-- Regulation 2026/1738, Art. 57(1)(a): the battery entries 5(a), 5(b)(i), 5(b)(ii) and 16. -/
def Entry.batteryEntry : Entry → Bool
  | .e5a | .e5bi | .e5bii | .e16 => true
  | _ => false

/-- Regulation 2026/1738, Art. 57(1)(a): whether an entry still applies on a date. -/
def Entry.inForceOn (e : Entry) (d : Date) : Bool :=
  !(e.batteryEntry && decide (batteryEntriesCease ≤ d))

/-- Art. 4(2)(a) and Annex II: a homogeneous material or component of a vehicle containing one of
    the four metals. -/
structure Use where
  /-- Art. 4(2)(a). -/
  metal : Metal
  /-- Annex II: concentration in ppm by weight in homogeneous material. -/
  concentrationPpm : Nat
  /-- Annex II: date of type-approval of the vehicle. -/
  vehicleTypeApproved : Date
  /-- Art. 4(2)(a): date on which the vehicle was put on the market. -/
  vehiclePutOnMarket : Date
  /-- Annex II, second paragraph: `some d` for a spare part put on the market on `d`. -/
  sparePart : Option Date := none
  /-- Annex II, second paragraph: a wheel balance weight, a carbon brush for electric motors or a
      brake lining. -/
  excludedSparePart : Bool := false
  /-- Annex II, entry 9: the date on which the engine type was developed, if relevant. -/
  engineTypeDeveloped : Option Date := none

/-- Art. 4(2)(a): the ban reaches materials and components of vehicles put on the market after
    1 July 2003, and spare parts put on the market after that date (see Assumptions). -/
def banReaches (u : Use) : Bool :=
  decide (banDate < u.vehiclePutOnMarket) ||
    match u.sparePart with
    | some d => decide (banDate < d)
    | none => false

/-- Annex II, first paragraph: a concentration up to the maximum value is tolerated. -/
def tolerated (u : Use) : Bool :=
  decide (u.concentrationPpm ≤ maxConcentrationPpm u.metal)

/-- Annex II, second paragraph: spare parts put on the market after 1 July 2003 for vehicles put on
    the market before 1 July 2003 are exempt, except wheel balance weights, carbon brushes for
    electric motors and brake linings. -/
def sparePartExemption (u : Use) : Bool :=
  match u.sparePart with
  | some d => decide (banDate < d) && decide (u.vehiclePutOnMarket < banDate) &&
      !u.excludedSparePart
  | none => false

/-- Annex II, second column: whether the scope of an entry covers a use. -/
def ExemptionScope.covers (s : ExemptionScope) (u : Use) : Bool :=
  match s with
  | .noExpiry => true
  | .typeApprovedBefore d => decide (u.vehicleTypeApproved < d)
  | .typeApprovedFrom d => decide (d ≤ u.vehicleTypeApproved)
  | .sparePartsForVehiclesBefore d => u.sparePart.isSome && decide (u.vehiclePutOnMarket < d)
  | .sparePartsForEngineTypesBefore d =>
      u.sparePart.isSome &&
        match u.engineTypeDeveloped with
        | some e => decide (e < d)
        | none => false

/-- Annex II: an entry exempts a use when the metal matches, the content cap (if any) is met, the
    scope covers the use and the entry still applies (Regulation 2026/1738, Art. 57(1)(a)). -/
def Entry.exempts (e : Entry) (u : Use) (asOf : Date) : Bool :=
  e.metal == u.metal &&
    (match e.capPpm with
     | some c => decide (u.concentrationPpm ≤ c)
     | none => true) &&
    e.scope.covers u && e.inForceOn asOf

/-- Art. 4(2)(a) and Annex II: the outcome for a use. -/
inductive Verdict where
  /-- Regulation 2026/1738, Art. 57(1)(a): Art. 4(2) no longer applies. -/
  | noLongerApplies
  /-- Art. 4(2)(a): neither the vehicle nor the spare part was put on the market after
      1 July 2003. -/
  | outsideBan
  /-- Annex II, first paragraph: within the maximum concentration value. -/
  | tolerated
  /-- Annex II, second paragraph: spare part for a vehicle put on the market before
      1 July 2003. -/
  | sparePartExemption
  /-- Annex II: exempt under the named entry. -/
  | annexEntry
  /-- Regulation 2026/1738, Art. 53: a battery entry that has moved to Regulation 2023/1542. -/
  | batteryRegulation
  /-- Art. 4(2)(a): prohibited. -/
  | prohibited
  deriving DecidableEq, Repr

/-- Art. 4(2)(a) and Annex II: assessment of a use on a date, with the Annex II entry claimed (if
    any). -/
def assess (u : Use) (entry : Option Entry) (asOf : Date) : Verdict :=
  if art4_2LastDay < asOf then .noLongerApplies
  else if !banReaches u then .outsideBan
  else if tolerated u then .tolerated
  else if sparePartExemption u then .sparePartExemption
  else match entry with
    | some e =>
        if e.exempts u asOf then .annexEntry
        else if e.batteryEntry && e.metal == u.metal && decide (batteryEntriesCease ≤ asOf) then
          .batteryRegulation
        else .prohibited
    | none => .prohibited

/-- Art. 4(2)(a): whether a use is permitted under the Directive; `none` when the Directive no
    longer governs it (after 31 August 2032, or a battery entry moved to Regulation 2023/1542 by
    Regulation 2026/1738, Art. 53), since the Directive then says nothing either way. -/
def permitted (u : Use) (entry : Option Entry) (asOf : Date) : Option Bool :=
  match assess u entry asOf with
  | .noLongerApplies | .batteryRegulation => none
  | .prohibited => some false
  | _ => some true

/-- Art. 4(2)(a): a vehicle put on the market on or before 1 July 2003, without spare parts, is
    outside the ban. -/
theorem outsideBan_of_old (u : Use) (e : Option Entry) (asOf : Date)
    (h1 : u.vehiclePutOnMarket ≤ banDate) (h2 : u.sparePart = none)
    (h3 : asOf ≤ art4_2LastDay) : assess u e asOf = .outsideBan := by
  have h1' : u.vehiclePutOnMarket.toDays ≤ banDate.toDays := h1
  have h3' : asOf.toDays ≤ art4_2LastDay.toDays := h3
  have hb : ¬ banDate < u.vehiclePutOnMarket := by
    show ¬ banDate.toDays < u.vehiclePutOnMarket.toDays
    omega
  have hl : ¬ art4_2LastDay < asOf := by
    show ¬ art4_2LastDay.toDays < asOf.toDays
    omega
  simp [assess, banReaches, h2, hb, hl]

/-- Annex II, first paragraph: a use within the maximum concentration value is never prohibited. -/
theorem tolerated_permitted (u : Use) (e : Option Entry) (asOf : Date)
    (h : tolerated u = true) : assess u e asOf ≠ .prohibited := by
  unfold assess
  split
  · decide
  · split
    · decide
    · simp_all

/-- Annex II, second paragraph: wheel balance weights, carbon brushes and brake linings never
    benefit from the general spare-part exemption. -/
theorem excluded_spare_not_exempt (u : Use) (h : u.excludedSparePart = true) :
    sparePartExemption u = false := by
  unfold sparePartExemption
  split <;> simp_all

/-- Regulation 2026/1738, Art. 57(1)(a): from 13 August 2026 the battery entries no longer exempt
    anything under the Directive. -/
theorem batteryEntry_ceased (e : Entry) (u : Use) (asOf : Date) (hb : e.batteryEntry = true)
    (h : batteryEntriesCease ≤ asOf) : e.exempts u asOf = false := by
  simp [Entry.exempts, Entry.inForceOn, hb, h]

/-- Annex II: an exemption of the "type approved before" kind is monotone: an earlier type
    approval stays exempt. -/
theorem typeApprovedBefore_mono (d : Date) (u v : Use)
    (h : v.vehicleTypeApproved ≤ u.vehicleTypeApproved)
    (hu : (ExemptionScope.typeApprovedBefore d).covers u = true) :
    (ExemptionScope.typeApprovedBefore d).covers v = true := by
  simp only [ExemptionScope.covers, decide_eq_true_eq] at *
  have h' : v.vehicleTypeApproved.toDays ≤ u.vehicleTypeApproved.toDays := h
  have hu' : u.vehicleTypeApproved.toDays < d.toDays := hu
  show v.vehicleTypeApproved.toDays < d.toDays
  omega

/-! ## Certificate of destruction and free take-back (Arts. 5 and 12) -/

/-- Art. 5(3): who may issue a certificate of destruction. -/
inductive Issuer where
  /-- A treatment facility with a permit under Art. 6. -/
  | authorisedTreatmentFacility
  /-- A producer, on behalf of an authorised treatment facility. -/
  | producer
  /-- A dealer, on behalf of an authorised treatment facility. -/
  | dealer
  /-- A collector, on behalf of an authorised treatment facility. -/
  | collector
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5(3): a certificate of destruction and the conditions under which it was issued. -/
structure Certificate where
  /-- Art. 5(3), first subparagraph. -/
  issuer : Issuer
  /-- Art. 5(3): the issuing Member State permits issue on behalf of an authorised treatment
      facility. -/
  memberStatePermitsOnBehalf : Bool := false
  /-- Art. 5(3): the issuer guarantees the transfer to an authorised treatment facility. -/
  guaranteesTransfer : Bool := false
  /-- Art. 5(3): the issuer is registered with public authorities. -/
  registered : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(3), first subparagraph: whether the certificate was issued by someone permitted to
    issue it. -/
def Certificate.validlyIssued (c : Certificate) : Bool :=
  match c.issuer with
  | .authorisedTreatmentFacility => true
  | .producer | .dealer | .collector =>
      c.memberStatePermitsOnBehalf && c.guaranteesTransfer && c.registered
  | .other => false

/-- Art. 5(5): the competent authorities of every Member State recognise and accept a certificate
    issued in another Member State in accordance with Art. 5(3). -/
def mustBeRecognised (c : Certificate) : Bool := c.validlyIssued

/-- Art. 5(3), second subparagraph: issuing a certificate gives no right to financial
    reimbursement, except where the Member State has explicitly arranged it. -/
def reimbursementClaim (explicitlyArranged : Bool) : Bool := explicitlyArranged

/-- Art. 5(3), first and third subparagraphs: the role of the certificate. -/
inductive CertificateRole where
  /-- Presentation is a condition for deregistration. -/
  | conditionForDeregistration
  /-- Notified to the competent authority (Member States without a deregistration system). -/
  | notifiedToAuthority
  deriving DecidableEq, Repr

/-- Art. 5(3), third subparagraph: the role depends on whether the Member State had a deregistration
    system when the Directive entered into force. -/
def certificateRole (hadDeregistrationSystem : Bool) : CertificateRole :=
  if hadDeregistrationSystem then .conditionForDeregistration else .notifiedToAuthority

/-- Art. 5(3), first subparagraph: deregistration requires the certificate. -/
def mayDeregister (hadDeregistrationSystem : Bool) (certificatePresented : Bool) : Bool :=
  match certificateRole hadDeregistrationSystem with
  | .conditionForDeregistration => certificatePresented
  | .notifiedToAuthority => true

/-- Art. 12(2), first indent: Art. 5(4) applies from 1 July 2002 to vehicles put on the market as
    from that date. -/
def freeTakeBackNewFrom : Date := ⟨2002, 7, 1⟩

/-- Art. 12(2), second indent: Art. 5(4) applies from 1 January 2007 to vehicles put on the market
    earlier. -/
def freeTakeBackAllFrom : Date := ⟨2007, 1, 1⟩

/-- Regulation 2026/1738, Art. 57(1): the first subparagraph of Art. 5(4) is not among the
    surviving provisions; it applies until 31 August 2028. -/
def repealLastDay : Date := ⟨2028, 8, 31⟩

/-- Art. 12(2): the date from which Art. 5(4) applies to a vehicle, by the date it was put on the
    market. -/
def freeTakeBackFrom (putOnMarket : Date) : Date :=
  if freeTakeBackNewFrom ≤ putOnMarket then freeTakeBackNewFrom else freeTakeBackAllFrom

/-- Art. 12(2): every vehicle is covered by 1 January 2007 at the latest. -/
theorem freeTakeBackFrom_le (p : Date) : freeTakeBackFrom p ≤ freeTakeBackAllFrom := by
  unfold freeTakeBackFrom
  split
  · decide
  · exact Nat.le_refl _

/-- Art. 5(4): a delivery of an end-of-life vehicle by its last holder or owner. -/
structure Delivery where
  /-- Art. 12(2): date the vehicle was put on the market. -/
  putOnMarket : Date
  /-- Date of the delivery. -/
  date : Date
  /-- Art. 5(4), first subparagraph: delivery to an authorised treatment facility under Art. 5(3). -/
  toAuthorisedFacility : Bool
  /-- Art. 5(4), third subparagraph: the essential components (engine, coachwork) are missing. -/
  missingEssentialComponents : Bool := false
  /-- Art. 5(4), third subparagraph: waste has been added to the vehicle. -/
  addedWaste : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 5(4) and 12: whether the last holder or owner is entitled to deliver free of charge.
    `earlyApplication` is the Art. 12(3) option; `thirdSubparagraph` is the Member State's use of
    the Art. 5(4) third subparagraph. -/
def freeOfCharge (d : Delivery) (earlyApplication thirdSubparagraph : Bool) : Bool :=
  d.toAuthorisedFacility &&
    (earlyApplication || decide (freeTakeBackFrom d.putOnMarket ≤ d.date)) &&
    decide (d.date ≤ repealLastDay) &&
    !(thirdSubparagraph && (d.missingEssentialComponents || d.addedWaste))

/-- Art. 5(4): a complete vehicle delivered to an authorised facility on or after 1 January 2007
    and before the repeal is taken back free of charge, whatever its age. -/
theorem free_complete_vehicle (d : Delivery) (t : Bool) (h1 : d.toAuthorisedFacility = true)
    (h2 : freeTakeBackAllFrom ≤ d.date) (h3 : d.date ≤ repealLastDay)
    (h4 : d.missingEssentialComponents = false) (h5 : d.addedWaste = false) :
    freeOfCharge d false t = true := by
  have hf : freeTakeBackFrom d.putOnMarket ≤ d.date := by
    have a := freeTakeBackFrom_le d.putOnMarket
    have a' : (freeTakeBackFrom d.putOnMarket).toDays ≤ freeTakeBackAllFrom.toDays := a
    have b : freeTakeBackAllFrom.toDays ≤ d.date.toDays := h2
    show (freeTakeBackFrom d.putOnMarket).toDays ≤ d.date.toDays
    omega
  simp [freeOfCharge, h1, hf, h3, h4, h5]

/-- Art. 5(4), second subparagraph: how producers bear the costs. -/
inductive ProducerCover where
  /-- Producers meet all the costs. -/
  | allCosts
  /-- Producers meet a significant part of the costs. -/
  | significantPart
  /-- Producers take back end-of-life vehicles under the same conditions. -/
  | takeBack
  /-- No producer contribution. -/
  | noContribution
  deriving DecidableEq, Repr

/-- Art. 5(4), second subparagraph: a national cost scheme. -/
structure CostScheme where
  /-- Art. 5(4), second subparagraph. -/
  cover : ProducerCover
  /-- C-64/09, operative point 1: demolishers which have accepted delivery of an end-of-life
      vehicle for destruction are excluded from compensation for treatment costs. -/
  excludesAcceptingDemolishers : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(4), second subparagraph, as interpreted in C-64/09 (operative point 1): producers
    contribute, and no facility which has accepted delivery of an end-of-life vehicle is excluded
    from compensation. -/
def CostScheme.compliant (s : CostScheme) : Bool :=
  s.cover != .noContribution && !s.excludesAcceptingDemolishers

/-! ## Treatment (Art. 6 and Annex I) -/

/-- Art. 6(2): the authorisation of an establishment carrying out treatment operations. -/
structure Operator where
  /-- Art. 6(2), first subparagraph: a permit. -/
  permit : Bool := false
  /-- Art. 6(2), second subparagraph: registration under the derogation. -/
  registered : Bool := false
  /-- Art. 6(2): the operations are recovery operations on waste of end-of-life vehicles already
      treated under Annex I(3). -/
  onlyDepollutedWaste : Bool := false
  /-- Art. 6(2): inspected before registration. -/
  inspectedBeforeRegistration : Bool := false
  /-- Art. 6(2): inspected in the current year. -/
  inspectedThisYear : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(2): a permit, or a registration under the derogation with the inspections. -/
def Operator.authorised (o : Operator) : Bool :=
  o.permit ||
    (o.registered && o.onlyDepollutedWaste && o.inspectedBeforeRegistration && o.inspectedThisYear)

/-- Annex I(3): the depollution operations. -/
inductive Depollution where
  /-- Removal of batteries and liquified gas tanks. -/
  | batteriesAndGasTanks
  /-- Removal or neutralisation of potential explosive components (air bags). -/
  | explosiveComponents
  /-- Removal and separate storage of fuel, oils, cooling liquids and other fluids, unless needed
      for the re-use of the parts. -/
  | fluids
  /-- Removal, as far as feasible, of components containing mercury. -/
  | mercuryComponents
  deriving DecidableEq, Repr

/-- Annex I(3): the full list. -/
def depollutionOps : List Depollution :=
  [.batteriesAndGasTanks, .explosiveComponents, .fluids, .mercuryComponents]

/-- Art. 6(3)(a) and (b), Annex I(3): depollution is complete when every operation is done (or
    excused by its own terms, recorded as done). -/
def depollutionComplete (done : List Depollution) : Bool :=
  depollutionOps.all (fun o => done.contains o)

/-- Art. 6(3)(a): further treatment (such as shredding) only after stripping, by an authorised
    operator. -/
def mayShred (o : Operator) (done : List Depollution) : Bool :=
  o.authorised && depollutionComplete done

/-- Art. 6(3): an end-of-life vehicle with its battery still in place may not be shredded. -/
theorem no_shred_with_battery (o : Operator) (done : List Depollution)
    (h : done.contains .batteriesAndGasTanks = false) : mayShred o done = false := by
  have h' : Depollution.batteriesAndGasTanks ∉ done := by simpa using h
  simp [mayShred, depollutionComplete, depollutionOps, h']

/-! ## Reuse, recovery and recycling targets (Art. 7) -/

/-- Art. 7(2): the two sets of targets. -/
inductive TargetSet where
  /-- Art. 7(2)(a): no later than 1 January 2006. -/
  | from2006
  /-- Art. 7(2)(b): no later than 1 January 2015. -/
  | from2015
  deriving DecidableEq, Repr

/-- Art. 7(2): minimum reuse and recovery, in percent of average weight per vehicle and year. -/
def recoveryTargetPct : TargetSet → Nat
  | .from2006 => 85
  | .from2015 => 95

/-- Art. 7(2): minimum reuse and recycling, in percent of average weight per vehicle and year. -/
def recyclingTargetPct : TargetSet → Nat
  | .from2006 => 80
  | .from2015 => 85

/-- Art. 7(2) and Regulation 2026/1738, Art. 57(1)(d): the targets for a calendar year; point (b)
    survives until 31 December 2030. -/
def targetsForYear (y : Nat) : Option TargetSet :=
  if 2015 ≤ y ∧ y ≤ 2030 then some .from2015
  else if 2006 ≤ y ∧ y < 2015 then some .from2006
  else none

/-- Art. 7(2): data for one year (kilograms of end-of-life vehicles). -/
structure YearData where
  /-- Total weight of end-of-life vehicles. -/
  totalKg : Nat
  /-- Weight reused or recycled. -/
  reuseRecyclingKg : Nat
  /-- Weight reused or recovered (recycling is a form of recovery). -/
  reuseRecoveryKg : Nat
  deriving DecidableEq, Repr

/-- Art. 7(2): the reuse and recovery rate reaches `pct` percent. -/
def meetsRecovery (pct : Nat) (y : YearData) : Bool :=
  decide (pct * y.totalKg ≤ 100 * y.reuseRecoveryKg)

/-- Art. 7(2): the reuse and recycling rate reaches `pct` percent. -/
def meetsRecycling (pct : Nat) (y : YearData) : Bool :=
  decide (pct * y.totalKg ≤ 100 * y.reuseRecyclingKg)

/-- Art. 7(2): both targets of a set are met. -/
def meetsTargets (t : TargetSet) (y : YearData) : Bool :=
  meetsRecovery (recoveryTargetPct t) y && meetsRecycling (recyclingTargetPct t) y

/-- Art. 7(2)(a), second subparagraph: lower targets a Member State may set for vehicles produced
    before 1 January 1980: not below 75 % (recovery) and 70 % (recycling). -/
def lowerTargetsAllowed (recoveryPct recyclingPct : Nat) : Bool :=
  decide (75 ≤ recoveryPct) && decide (70 ≤ recyclingPct)

/-- Art. 7(2): meeting the 2015 targets meets the 2006 targets. -/
theorem meets2015_meets2006 (y : YearData) (h : meetsTargets .from2015 y = true) :
    meetsTargets .from2006 y = true := by
  simp only [meetsTargets, meetsRecovery, meetsRecycling, recoveryTargetPct, recyclingTargetPct,
    Bool.and_eq_true] at *
  have h1 := of_decide_eq_true h.1
  have h2 := of_decide_eq_true h.2
  exact ⟨decide_eq_true (by omega), decide_eq_true (by omega)⟩

/-- Art. 7(2): a target is monotone: meeting a higher percentage meets a lower one. -/
theorem meetsRecovery_mono (y : YearData) {p q : Nat} (hpq : p ≤ q)
    (h : meetsRecovery q y = true) : meetsRecovery p y = true := by
  simp only [meetsRecovery, decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_right _ hpq) h

/-- Art. 7(2): the recycling target is monotone in the same way. -/
theorem meetsRecycling_mono (y : YearData) {p q : Nat} (hpq : p ≤ q)
    (h : meetsRecycling q y = true) : meetsRecycling p y = true := by
  simp only [meetsRecycling, decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_right _ hpq) h

/-- Art. 7(2)(a): meeting the 2006 targets meets any lower targets set for pre-1980 vehicles. -/
theorem meets2006_meets_lower (y : YearData) (r c : Nat) (hr : r ≤ 85) (hc : c ≤ 80)
    (h : meetsTargets .from2006 y = true) : (meetsRecovery r y && meetsRecycling c y) = true := by
  simp only [meetsTargets, Bool.and_eq_true] at h ⊢
  exact ⟨meetsRecovery_mono y hr h.1, meetsRecycling_mono y hc h.2⟩

/-- Art. 7(2)(b): when the 95 % recovery target is met, at most 5 % of the weight is left for
    disposal. -/
theorem disposal_at_most_5pct (y : YearData) (h : meetsRecovery 95 y = true)
    (hw : y.reuseRecoveryKg ≤ y.totalKg) : 20 * (y.totalKg - y.reuseRecoveryKg) ≤ y.totalKg := by
  simp only [meetsRecovery, decide_eq_true_eq] at h
  omega

/-- Art. 7(2)(b): the recovery target alone does not give the recycling target (a counterexample:
    95 % recovered but only 80 % recycled). -/
theorem recovery_not_recycling :
    meetsRecovery 95 ⟨100, 80, 95⟩ = true ∧ meetsRecycling 85 ⟨100, 80, 95⟩ = false := by
  decide

/-- Art. 7(2)(b): non-vacuity witness: the 2015 targets can be met (85 % recycled, 95 %
    recovered). -/
theorem targets_attainable : meetsTargets .from2015 ⟨100, 85, 95⟩ = true := by decide

/-- Art. 7(2): the 2015 recycling target equals the 2006 recovery target. -/
theorem recycling2015_eq_recovery2006 :
    recyclingTargetPct .from2015 = recoveryTargetPct .from2006 := rfl

/-- Art. 7(4): type-approved vehicles re-usable and/or recyclable to at least 85 % by weight. -/
def typeApprovalRecyclablePct : Nat := 85

/-- Art. 7(4): type-approved vehicles re-usable and/or recoverable to at least 95 % by weight. -/
def typeApprovalRecoverablePct : Nat := 95

/-- Arts. 7(2)(b) and 7(4): the design figures equal the 2015 treatment targets. -/
theorem typeApproval_matches_2015 :
    typeApprovalRecyclablePct = recyclingTargetPct .from2015 ∧
      typeApprovalRecoverablePct = recoveryTargetPct .from2015 := ⟨rfl, rfl⟩

/-! ## Dismantling information, reporting and delegation (Arts. 8, 9 and 9a) -/

/-- Art. 8(3): dismantling information within six months after the vehicle type is put on the
    market (Regulation 1182/71 counting). -/
def dismantlingInfoDeadline (hol : List Date) (putOnMarket : Date) : Date :=
  periodEndDate hol putOnMarket (.months 6)

/-- Art. 8(3): a type put on the market later never has an earlier deadline. -/
theorem dismantlingInfoDeadline_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : dismantlingInfoDeadline hol a ≤ dismantlingInfoDeadline hol b := by
  show (Date.ofDays (periodEnd hol a (.months 6))).toDays ≤
    (Date.ofDays (periodEnd hol b (.months 6))).toDays
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  exact EuLaw.Time.Reg1182_71.periodEnd_mono ha hb h hol _

/-- Art. 9(1a), second subparagraph: data reported within 18 months of the end of the reporting
    year (31 December). -/
def reportingDeadline (hol : List Date) (year : Nat) : Date :=
  periodEndDate hol ⟨year, 12, 31⟩ (.months 18)

/-- Art. 9a(2): the delegation of power runs for five years from 4 July 2018. -/
def delegationStart : Date := ⟨2018, 7, 4⟩

/-- Art. 9a(2): end of the `k`-th period of five years (`k = 0` the first), with tacit extension
    for identical periods. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 9a(6): end of the objection period, two months from notification, extended by two
    months at the initiative of the Parliament or the Council. -/
def objectionPeriodEnd (hol : List Date) (notified : Date) (extended : Bool) : Date :=
  periodEndDate hol notified (.months (if extended then 4 else 2))

/-! ## Transposition by agreement and repeal (Art. 10(3); Regulation 2026/1738, Art. 57) -/

/-- Art. 10(3) and Regulation 2026/1738, Art. 57(1): the paragraphs and subparagraphs referred
    to. -/
inductive Ref where
  | art4_1 | art4_2 | annexI | annexII
  | art5_1 | art5_2 | art5_3 | art5_4_first | art5_4_second | art5_4_third | art5_5
  | art6_1 | art6_2 | art6_3_first | art6_3_second
  | art7_1 | art7_2_a | art7_2_b | art7_4
  | art8_1 | art8_3 | art8_4
  | art9_1a_first | art9_1a_second | art9_1a_third | art9_1b | art9_1d | art9_2
  | other
  deriving DecidableEq, Repr

/-- Art. 10(3): provisions that may be transposed by agreements with the economic sectors
    (Arts. 4(1), 5(1), 7(1), 8(1), 8(3), 9(2), and the detailed rules of Art. 5(4)). -/
def transposableByAgreement : Ref → Bool
  | .art4_1 | .art5_1 | .art7_1 | .art8_1 | .art8_3 | .art9_2 => true
  | .art5_4_first | .art5_4_second | .art5_4_third => true
  | _ => false

/-- Art. 10(3): the requirements of an agreement. -/
structure Agreement where
  /-- Art. 10(3)(a). -/
  enforceable : Bool
  /-- Art. 10(3)(b). -/
  objectivesWithDeadlines : Bool
  /-- Art. 10(3)(c): published in the national official journal or an equally accessible
      document and transmitted to the Commission. -/
  publishedAndTransmitted : Bool
  /-- Art. 10(3)(d): results monitored, reported and made available. -/
  resultsMonitored : Bool
  /-- Art. 10(3)(e): competent authorities examine progress. -/
  progressExamined : Bool
  deriving DecidableEq, Repr

/-- Art. 10(3): an agreement transposes a provision only if the provision is open to agreements
    and requirements (a) to (e) are met. -/
def Agreement.transposes (a : Agreement) (r : Ref) : Bool :=
  transposableByAgreement r && a.enforceable && a.objectivesWithDeadlines &&
    a.publishedAndTransmitted && a.resultsMonitored && a.progressExamined

/-- Art. 10(3)(f): in case of non-compliance with an agreement, the Member State must implement
    the provision by legislative, regulatory or administrative measures. -/
def mustLegislate (agreementComplied : Bool) : Bool := !agreementComplied

/-- Art. 10(3): the heavy-metal ban cannot be transposed by agreement. -/
theorem art4_2_not_by_agreement (a : Agreement) : a.transposes .art4_2 = false := by
  simp [Agreement.transposes, transposableByAgreement]

/-- Regulation 2026/1738, Art. 57(1): the last day on which each provision applies; the Directive
    is repealed with effect from 1 September 2028, with the listed exceptions. -/
def lastDayOfApplication : Ref → Date
  | .art4_2 | .annexII => ⟨2032, 8, 31⟩
  | .art5_4_second | .art6_3_second | .art7_1 | .art8_3 | .art8_4 => ⟨2029, 8, 31⟩
  | .art6_3_first | .annexI => ⟨2029, 8, 31⟩
  | .art7_2_b => ⟨2030, 12, 31⟩
  | .art9_1a_first | .art9_1a_third | .art9_1b | .art9_1d => ⟨2029, 8, 31⟩
  | .art9_1a_second => ⟨2031, 8, 31⟩
  | _ => repealLastDay

/-- Regulation 2026/1738, Art. 57(1): whether a provision still applies on a date. -/
def applicableOn (r : Ref) (d : Date) : Bool := decide (d ≤ lastDayOfApplication r)

/-- Regulation 2026/1738, Art. 57(1): every provision applies until at least 31 August 2028 and none
    beyond 31 August 2032. -/
theorem lastDay_bounds (r : Ref) :
    repealLastDay ≤ lastDayOfApplication r ∧ lastDayOfApplication r ≤ art4_2LastDay := by
  cases r <;> decide

/-- Regulation 2026/1738, Art. 57(1): the module's constants agree with the repeal table. -/
theorem lastDay_consistent :
    lastDayOfApplication .art4_2 = art4_2LastDay ∧
      lastDayOfApplication .art5_4_first = repealLastDay := ⟨rfl, rfl⟩

/-- Regulation 2026/1738, Art. 57(1): the heavy-metal ban outlives the recovery targets, which
    outlive the free take-back of Art. 5(4), first subparagraph. -/
theorem repeal_order :
    lastDayOfApplication .art5_4_first < lastDayOfApplication .art7_2_b ∧
      lastDayOfApplication .art7_2_b < lastDayOfApplication .art4_2 := by
  decide

/-- Regulation 2026/1738, Art. 57(1)(d) and Art. 7(2): the 2015 targets apply to the year 2030 but
    not 2031; the 2006 targets (point (a)) are superseded from 2015. -/
theorem targets_until_2030 :
    targetsForYear 2030 = some .from2015 ∧ targetsForYear 2031 = none ∧
      targetsForYear 2014 = some .from2006 := by
  decide

/-- Art. 13 of 32000L0053: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art13Addressees : List String := ["Member States"]

/-! ### Art. 11 of 32000L0053: committee procedure -/

/-- Art. 11(1) of 32000L0053: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art11Committee : String := "a committee"

/-- Art. 11(2) of 32000L0053: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art11ExaminationProcedure : Bool := true

/-- Art. 11(2) of 32000L0053: where the committee delivers no opinion, the Commission does not adopt the draft (third subparagraph of Art. 5(4) of Regulation 182/2011). -/
def art11NoOpinionBars : Bool := true

end EuLaw.Environment.EndOfLifeVehicles

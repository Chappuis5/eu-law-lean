import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.PortServices

/-!
# Directive (EU) 2019/883: port reception facilities for the delivery of waste from ships

Source: Directive (EU) 2019/883 of the European Parliament and of the Council of 17 April 2019 on
port reception facilities for the delivery of waste from ships, amending Directive 2010/65/EU and
repealing Directive 2000/59/EC, OJ L 151, 7.6.2019, p. 116,
ELI <http://data.europa.eu/eli/dir/2019/883/oj>, CELEX 32019L0883.

Version used: the consolidated text 02019L0883-20190607, retrieved from CELLAR. CELLAR records no
amending act. The consolidated text lists one corrigendum (19.12.2025, marked C1), which corrects
footnote (1) to the forms in Annexes 2 and 3 only; no rule modelled here depends on it. No
judgment of the Court of Justice is linked to the act on CELLAR, and none is cited. Pending
proposals were not checked against their text; none is modelled.

## Units

Times of day in minutes on one clock (a day is 1 440 minutes), money in cents, shares in basis
points, volumes of waste in litres, hull lengths in millimetres.

## Checked figures and rules

* Art. 2: ship (seagoing vessel of any type), waste from ships (MARPOL Annexes I, II, IV, V and VI
  plus passively fished waste), cargo residues, recreational craft (hull length of 2,5 m or
  more, sports or leisure, not in trade), scheduled traffic, regular and frequent port calls (at
  least once a fortnight), indirect fee.
* Art. 3(1): all ships calling at a Member State port, except ships engaged in port services
  under Art. 1(2) of Regulation 2017/352 (reused from `Transport.PortServices`) and State ships on
  government non-commercial service; anchorage areas may be excluded for Arts. 6, 7 and 8.
  Art. 3(3): derogations for Member States without ports (and without flag ships); communication
  by 28 June 2021.
* Art. 5: the waste reception and handling plan, the five items of information of Art. 5(2),
  joint plans (Art. 5(3)), re-approval at least every five years and after significant changes,
  validation where nothing significant changed (Art. 5(4)), small non-commercial recreational
  ports (Art. 5(5)).
* Art. 6(1): advance waste notification (a) at least 24 hours before arrival, (b) as soon as the
  port of call is known if that is less than 24 hours before arrival, (c) at the latest on
  departure from the previous port if the voyage lasts less than 24 hours.
* Art. 7(1): delivery of all waste before leaving; Art. 7(2): waste delivery receipt, except
  notified small unmanned or remote ports; Art. 7(3): receipt kept on board for at least two
  years; Art. 7(4): the three exceptions (sufficient dedicated storage capacity, anchorage of
  less than 24 hours or adverse weather unless excluded); Art. 7(5): mandatory delivery if the
  next port is unknown or its facilities cannot be established.
* Art. 8(1): fee covering the costs of reception and treatment of waste other than cargo residues;
  Art. 8(2)(a), (b): indirect fee covering the indirect administrative costs and at least 30 % of
  the total direct costs of actual delivery in the previous year; Art. 8(2)(c): no direct fee for
  MARPOL Annex V waste other than cargo residues, or for passively fished waste, unless the
  volume delivered exceeds the maximum dedicated storage capacity of Annex 2; Art. 8(2)(f): no
  waste from exhaust gas cleaning systems in the indirect fee; Art. 8(3): the rest by types and
  quantities delivered; Art. 8(4): the three grounds of differentiation; Art. 8(5): the two
  grounds of reduction, implementing acts by 28 June 2020; Art. 8(7): Commission report by
  31 December 2022 and every two years thereafter.
* Art. 9(1): the exemption from Art. 6, Art. 7(1) and Art. 8 and its conditions (a) to (c);
  Art. 9(5): an exempted ship still may not leave with insufficient storage capacity.
* Art. 10: every ship may be inspected, exempted or not.
* Art. 11(1): inspections of at least 15 % of the individual ships calling, averaged over the
  previous three years; Art. 11(4): no departure until delivery after an unsatisfactory
  inspection.
* Art. 13(2): the four items reported electronically; Art. 14(2): the three events that trigger
  transfer to the inspection database.
* Art. 18(4): delegated acts at least three months before the MARPOL tacit acceptance date.
* Art. 19(2): delegation for five years from 27 June 2019, report nine months and opposition
  three months before the end; Art. 19(6): objection period of two months, extendable by two.
* Art. 22: repeal of Directive 2000/59/EC. Art. 23(1): evaluation by 28 June 2026.
  Art. 24(1): transposition by 28 June 2021. Art. 25: entry into force on the twentieth day after
  publication (7 June 2019), so 27 June 2019.

## Assumptions

* Art. 6(1): point (c) displaces point (a) for voyages of less than 24 hours (otherwise (a) would
  require notification before departure); if the port of call becomes known only after
  departure, point (b) applies. "As soon as" is modelled as "no later than the moment the port of
  call becomes known".
* Art. 6(1) counts 24 hours backwards from arrival; Regulation 1182/71 does not govern periods
  counted backwards, so the hours are counted exactly in minutes.
* Art. 7(5) prevails over all three exceptions of Art. 7(4), including the anchorage one.
* Art. 7(4)(a) and (b) differ only in the source of the information (Annexes 2 and 3 for ships
  under Directive 2002/59/EC, information on board for the others): one Boolean input.
* Art. 8(2)(c): only whether a direct fee may be charged is modelled; the text does not say
  whether, above the storage capacity, the fee covers the whole volume or only the excess.
* Art. 2(13): "at least once a fortnight" means that two consecutive visits are at most 14 days
  apart; at least two visits are needed to show a pattern.
* Art. 11(1): the average of the previous three years is not rounded; the comparison is exact.
* Arts. 5(4), 7(3) and 19: the five-year, two-year and two-month periods are computed with
  Regulation 1182/71 from the day of the event.
* Art. 22: the repeal takes effect on entry into force (the text sets no other date).
-/

namespace EuLaw.Transport.PortReceptionFacilities

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Art. 2: definitions -/

/-- Art. 2(3), Annexes 2 and 3: the MARPOL Annex V (garbage) categories of the forms. -/
inductive Garbage where
  /-- Annex V, A: plastics. -/
  | plastics
  /-- Annex V, B: food waste. -/
  | food
  /-- Annex V, C: domestic waste. -/
  | domestic
  /-- Annex V, D: cooking oil. -/
  | cookingOil
  /-- Annex V, E: incinerator ashes. -/
  | incineratorAshes
  /-- Annex V, F: operational waste. -/
  | operational
  /-- Annex V, G: animal carcasses. -/
  | animalCarcasses
  /-- Annex V, H: fishing gear. -/
  | fishingGear
  /-- Annex V, I: e-waste. -/
  | eWaste
  /-- Annex V, J: cargo residues harmful to the marine environment. -/
  | cargoResiduesHME
  /-- Annex V, K: cargo residues not harmful to the marine environment. -/
  | cargoResiduesNonHME
  deriving DecidableEq, Repr

/-- Art. 2(5): whether an Annex V category is a cargo residue. -/
def Garbage.isCargoResidue : Garbage → Bool
  | .cargoResiduesHME | .cargoResiduesNonHME => true
  | _ => false

/-- Art. 2(3): waste from ships, by MARPOL Annex, plus passively fished waste (Art. 2(4)). -/
inductive Waste where
  /-- MARPOL Annex I: oily waste; `cargoResidue` for remnants of oil cargo (Art. 2(5)). -/
  | oil (cargoResidue : Bool)
  /-- MARPOL Annex II: noxious liquid substances; `cargoResidue` as for oil. -/
  | noxiousLiquid (cargoResidue : Bool)
  /-- MARPOL Annex IV: sewage. -/
  | sewage
  /-- MARPOL Annex V: garbage. -/
  | garbage (g : Garbage)
  /-- MARPOL Annex VI: ozone-depleting substances and equipment containing them. -/
  | ozoneDepleting
  /-- MARPOL Annex VI: residues from exhaust gas cleaning systems (Art. 8(2)(f)). -/
  | exhaustGasCleaning
  /-- Art. 2(4): waste collected in nets during fishing operations. -/
  | passivelyFished
  deriving DecidableEq, Repr

/-- Art. 2(5): whether the waste is a cargo residue. -/
def Waste.isCargoResidue : Waste → Bool
  | .oil c | .noxiousLiquid c => c
  | .garbage g => g.isCargoResidue
  | _ => false

/-- Art. 8(2)(c): MARPOL Annex V waste other than cargo residues, and passively fished waste, are
    delivered without a direct fee. -/
def Waste.noDirectFeeRegime : Waste → Bool
  | .garbage g => !g.isCargoResidue
  | .passivelyFished => true
  | _ => false

/-- Art. 2(8): a recreational craft has a hull of 2,5 m (2 500 mm) or more, is intended for
    sports or leisure, and is not engaged in trade. -/
def isRecreationalCraft (hullMm : Nat) (leisure inTrade : Bool) : Bool :=
  decide (2500 ≤ hullMm) && leisure && !inTrade

/-- Art. 2(13): frequent port calls, visits to the same port at least once a fortnight. -/
def frequentCalls (visits : List Date) : Bool :=
  decide (2 ≤ visits.length) &&
    (visits.zip visits.tail).all (fun p => decide (p.1 ≤ p.2) && decide (p.2.toDays ≤ p.1.toDays + 14))

/-! ## Art. 3: scope -/

/-- Art. 3(1)(a): how a ship is used, for the exclusions. -/
inductive Operation where
  /-- Any other use: merchant, fishing, recreational. -/
  | ordinary
  /-- Engaged in port services under Art. 1(2) of Regulation 2017/352. -/
  | portService (c : PortServices.ServiceCategory)
  /-- Warship, naval auxiliary or other State ship on government non-commercial service. -/
  | stateNonCommercial
  deriving DecidableEq, Repr

/-- Art. 2(1), Art. 3(1)(a): a ship calling at, or operating within, a Member State port. -/
structure Ship where
  /-- Art. 2(1): a seagoing vessel. -/
  seagoing : Bool := true
  /-- Art. 3(1)(a): its use. -/
  operation : Operation := .ordinary
  /-- Arts. 6(1) and 7(3): within the scope of Directive 2002/59/EC. -/
  inVTMIS : Bool := true
  deriving DecidableEq, Repr

/-- Art. 3(1)(a): whether the Directive applies to the ship. -/
def Ship.inScope (s : Ship) : Bool :=
  s.seagoing && s.operation == .ordinary

/-- Art. 3(3), first subparagraph: a Member State with neither ports nor flag ships in scope may
    derogate from the Directive (except the duty to communicate). -/
def mayDerogateFully (hasPorts hasFlagShips : Bool) : Bool := !hasPorts && !hasFlagShips

/-- Art. 3(3), second subparagraph: without ports in scope, a Member State may derogate from the
    provisions addressed solely to ports. -/
def mayDerogateForPorts (hasPorts : Bool) : Bool := !hasPorts

/-- Art. 3(3), third subparagraph: the date for communicating the intention to derogate. -/
def derogationCommunicationDate : Date := ⟨2021, 6, 28⟩

/-! ## Art. 4: adequacy of port reception facilities -/

/-- Art. 4(2)(a) to (d): the four adequacy requirements, as Boolean findings. -/
structure Adequacy where
  /-- Art. 4(2)(a): capacity for the types and quantities of waste of ships normally using it. -/
  capacity : Bool
  /-- Art. 4(2)(b): simple and expeditious formalities. -/
  simpleFormalities : Bool
  /-- Art. 4(2)(c): fees that do not deter use. -/
  noDisincentiveFees : Bool
  /-- Art. 4(2)(d): environmentally sound management, separate collection. -/
  soundManagement : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1), (2): the facilities are adequate when all four requirements are met. -/
def Adequacy.adequate (a : Adequacy) : Bool :=
  a.capacity && a.simpleFormalities && a.noDisincentiveFees && a.soundManagement

/-! ## Art. 5: waste reception and handling plans -/

/-- Art. 5(2)(a) to (e): the information from the plan communicated to ship operators. -/
inductive PlanInfo where
  /-- Art. 5(2)(a): location of facilities per berth and opening hours. -/
  | location
  /-- Art. 5(2)(b): list of waste normally managed. -/
  | wasteList
  /-- Art. 5(2)(c): contact points, operators and services. -/
  | contacts
  /-- Art. 5(2)(d): procedures for delivery. -/
  | procedures
  /-- Art. 5(2)(e): the cost recovery system. -/
  | costRecovery
  deriving DecidableEq, Repr

/-- Art. 5(2): all five items. -/
def allPlanInfo : List PlanInfo := [.location, .wasteList, .contacts, .procedures, .costRecovery]

/-- Art. 5(2): the list of items is complete. -/
theorem allPlanInfo_complete (i : PlanInfo) : i ∈ allPlanInfo := by cases i <;> decide

/-- Art. 5(2): the published information contains every item. -/
def infoComplete (published : List PlanInfo) : Bool := allPlanInfo.all (published.contains ·)

/-- Art. 5(4), first subparagraph: the latest date for re-approval, five years after the last
    approval or re-approval (periods under Regulation 1182/71). -/
def reapprovalDue (hol : List Date) (lastApproval : Date) : Date :=
  Reg1182_71.periodEndDate hol lastApproval (.years 5)

/-- Art. 5(4): a re-approval on `next` is in time. -/
def reapprovalInTime (hol : List Date) (lastApproval next : Date) : Bool :=
  decide (next ≤ reapprovalDue hol lastApproval)

/-- Art. 5(4): re-approval is also triggered by significant changes in the operation of the port. -/
def reapprovalTriggered (hol : List Date) (lastApproval today : Date) (significantChange : Bool) :
    Bool :=
  significantChange || decide (reapprovalDue hol lastApproval ≤ today)

/-- Art. 5(4), second subparagraph: without significant changes, the re-approval may consist of a
    validation of the existing plan. -/
def validationSuffices (significantChange : Bool) : Bool := !significantChange

/-- Art. 5(3): a joint plan of neighbouring ports must specify need and availability per port. -/
def jointPlanValid (neighbouring sameRegion specifiedPerPort : Bool) : Bool :=
  neighbouring && sameRegion && specifiedPerPort

/-- Art. 5(5): small non-commercial ports with rare or low traffic of recreational craft only, with
    facilities integrated in the municipal waste system and user information, may be exempted
    from Art. 5(1) to (4). -/
def smallPortExemptible (nonCommercial rareOrLowTraffic recreationalOnly municipalSystem
    infoToUsers : Bool) : Bool :=
  nonCommercial && rareOrLowTraffic && recreationalOnly && municipalSystem && infoToUsers

/-! ## Art. 6: advance waste notification -/

/-- Art. 6(1): 24 hours, in minutes. -/
def hours24 : Nat := 24 * 60

/-- Art. 6(1): a voyage to a Union port: departure from the previous port, arrival, and the moment
    the port of call became known (all in minutes). -/
structure Voyage where
  /-- Departure from the previous port. -/
  departure : Nat
  /-- Arrival at the Union port. -/
  arrival : Nat
  /-- When the port of call became known. -/
  portKnownAt : Nat
  deriving DecidableEq, Repr

/-- Art. 6(1)(a) to (c): the latest moment for the advance waste notification. -/
def notificationDeadline (v : Voyage) : Nat :=
  if v.arrival < v.departure + hours24 then
    -- (c), or (b) if the port of call becomes known only after departure
    if v.portKnownAt ≤ v.departure then v.departure else v.portKnownAt
  else if v.portKnownAt + hours24 ≤ v.arrival then v.arrival - hours24   -- (a)
  else v.portKnownAt                                                    -- (b)

/-- Art. 6(1): the notification at minute `t` is in time. -/
def notifiedInTime (v : Voyage) (t : Nat) : Bool := decide (t ≤ notificationDeadline v)

/-- Art. 6(1), Art. 3(1), Art. 9(1): who must notify: a ship in scope and under Directive
    2002/59/EC, not exempted, not calling only at an excluded anchorage. -/
def notificationRequired (s : Ship) (exempted excludedAnchorage : Bool) : Bool :=
  s.inScope && s.inVTMIS && !exempted && !excludedAnchorage

/-- Art. 6(1)(a): on a voyage of 24 hours or more with the port known in time, the deadline is
    exactly 24 hours before arrival. -/
theorem deadline_24h_before (v : Voyage) (hl : v.departure + hours24 ≤ v.arrival)
    (hk : v.portKnownAt + hours24 ≤ v.arrival) : notificationDeadline v + hours24 = v.arrival := by
  unfold notificationDeadline
  repeat' split
  all_goals omega

/-- Art. 6(1)(c): on a voyage of less than 24 hours with the port known before departure, the
    deadline is the departure. -/
theorem deadline_short_voyage (v : Voyage) (hs : v.arrival < v.departure + hours24)
    (hk : v.portKnownAt ≤ v.departure) : notificationDeadline v = v.departure := by
  unfold notificationDeadline
  repeat' split
  all_goals omega

/-- Art. 6(1): the deadline never falls after arrival, if departure and knowledge do not. -/
theorem deadline_le_arrival (v : Voyage) (h1 : v.departure ≤ v.arrival)
    (h2 : v.portKnownAt ≤ v.arrival) : notificationDeadline v ≤ v.arrival := by
  unfold notificationDeadline
  repeat' split
  all_goals omega

/-- Art. 6(1)(b): learning the port of call later never brings the deadline forward. -/
theorem deadline_mono_known (d a k₁ k₂ : Nat) (h : k₁ ≤ k₂) :
    notificationDeadline ⟨d, a, k₁⟩ ≤ notificationDeadline ⟨d, a, k₂⟩ := by
  unfold notificationDeadline
  simp only
  repeat' split
  all_goals omega

/-- Art. 6(1): no deadline falls before the port of call is known. -/
theorem known_le_deadline (v : Voyage) (hk : v.portKnownAt + hours24 ≤ v.arrival) :
    v.portKnownAt ≤ notificationDeadline v := by
  unfold notificationDeadline
  repeat' split
  all_goals omega

/-- Art. 6(1)(c), counterexample: on a ten-hour voyage the deadline (departure) is less than
    24 hours before arrival, so "24 hours before arrival" is not a general rule. -/
theorem short_voyage_counterexample : notificationDeadline ⟨0, 600, 0⟩ + hours24 > 600 := by decide

/-! ## Art. 7: delivery of waste -/

/-- Art. 7(4)(c), Art. 3(1): where the ship calls. -/
inductive CallKind where
  /-- A call at a berth. -/
  | berth
  /-- Art. 7(4)(c): a call at anchorage only, for `minutes`, possibly under adverse weather. -/
  | anchorage (minutes : Nat) (adverseWeather : Bool)
  deriving DecidableEq, Repr

/-- Art. 7(1), (4), (5), Art. 9: the facts of a port call relevant to delivery. -/
structure Call where
  /-- Art. 7(4)(c): berth or anchorage. -/
  kind : CallKind := .berth
  /-- Art. 3(1), second subparagraph: the anchorage area is excluded from the port. -/
  anchorageExcluded : Bool := false
  /-- Art. 9(2): the ship holds an exemption certificate for this port. -/
  exempted : Bool := false
  /-- Art. 7(4)(a), (b), Art. 9(5): sufficient dedicated storage capacity until the next port. -/
  sufficientStorage : Bool
  /-- Art. 7(5)(b): the next port of call is known. -/
  nextPortKnown : Bool := true
  /-- Art. 7(5)(a): adequate facilities in the next port can be established. -/
  nextPortAdequate : Bool := true
  deriving DecidableEq, Repr

/-- Art. 3(1), second subparagraph: the call is only at an excluded anchorage. -/
def Call.atExcludedAnchorage (c : Call) : Bool :=
  match c.kind with
  | .anchorage _ _ => c.anchorageExcluded
  | .berth => false

/-- Art. 7(4)(c): a call at a non-excluded anchorage of less than 24 hours or under adverse
    weather. -/
def Call.shortAnchorage (c : Call) : Bool :=
  match c.kind with
  | .anchorage m w => !c.anchorageExcluded && (decide (m < hours24) || w)
  | .berth => false

/-- Art. 7(1), (4), (5), Art. 9(1), (5), on Boolean facts: whether all waste must be delivered. -/
def deliveryCore (exempted excludedAnchorage storage shortAnch nextKnown nextAdequate : Bool) :
    Bool :=
  if exempted then !storage                                    -- Art. 9(5)
  else if excludedAnchorage then false                         -- Art. 3(1)
  else if !nextKnown || !nextAdequate then true                -- Art. 7(5)
  else !(storage || shortAnch)                                 -- Art. 7(1), (4)

/-- Art. 7(1), (4), (5), Art. 9(5): whether the ship must deliver all its waste before leaving. -/
def Call.mustDeliverAll (c : Call) : Bool :=
  deliveryCore c.exempted c.atExcludedAnchorage c.sufficientStorage c.shortAnchorage
    c.nextPortKnown c.nextPortAdequate

/-- Art. 7(5)(b): with the next port unknown, a non-exempted ship must deliver all its waste,
    whatever its storage capacity. -/
theorem unknown_next_port_delivers :
    ∀ x s a q, deliveryCore false x s a false q = !x := by decide

/-- Art. 7(4), Art. 9(5): more storage capacity never adds a duty to deliver. -/
theorem storage_mono :
    ∀ e x a k q, deliveryCore e x true a k q = true → deliveryCore e x false a k q = true := by
  decide

/-- Art. 9(5): an exempted ship with insufficient storage capacity must still deliver. -/
theorem exempted_insufficient_delivers :
    ∀ x a k q, deliveryCore true x false a k q = true := by decide

/-- Art. 7(4)(a): sufficient storage and a known next port with adequate facilities relieve the
    ship of delivery. -/
theorem storage_relieves : ∀ e x a, deliveryCore e x true a true true = false := by decide

/-- Art. 7(5)(b), counterexample: sufficient storage does not suffice when the next port of call
    is unknown. -/
theorem storage_not_enough : deliveryCore false false true false false true = true := by decide

/-- Art. 7(2): a waste delivery receipt is required, except at small unmanned or remote ports
    notified by the Member State. -/
def receiptRequired (smallPortNotified : Bool) : Bool := !smallPortNotified

/-- Art. 7(3), second subparagraph: the receipt information stays on board for at least two years
    (periods under Regulation 1182/71). -/
def receiptRetentionEnd (hol : List Date) (received : Date) : Date :=
  Reg1182_71.periodEndDate hol received (.years 2)

/-! ## Art. 8: cost recovery systems -/

/-- Art. 8(1): the costs of reception and treatment are covered by a fee from ships, except for
    cargo residues. -/
def Waste.feeFunded (w : Waste) : Bool := !w.isCargoResidue

/-- Art. 8(2)(f): the indirect fee excludes waste from exhaust gas cleaning systems. -/
def Waste.inIndirectFee (w : Waste) : Bool := w.feeFunded && w != .exhaustGasCleaning

/-- Art. 8(2)(c): whether a direct fee may be charged for a delivery of `deliveredL` litres when
    the maximum dedicated storage capacity declared in Annex 2 is `maxStorageL` litres. -/
def directFeeAllowed (w : Waste) (deliveredL maxStorageL : Nat) : Bool :=
  if w.noDirectFeeRegime then decide (maxStorageL < deliveredL) else true

/-- Art. 8(2)(c): fishing gear (Annex V, H) and passively fished waste are delivered without a
    direct fee within the storage capacity. -/
theorem fishing_gear_free (d m : Nat) (h : d ≤ m) :
    directFeeAllowed (.garbage .fishingGear) d m = false ∧
      directFeeAllowed .passivelyFished d m = false := by
  simp [directFeeAllowed, Waste.noDirectFeeRegime, Garbage.isCargoResidue]
  omega

/-- Art. 8(2)(c): Annex V cargo residues are outside the no-direct-fee regime. -/
theorem cargo_residues_may_be_charged (d m : Nat) :
    directFeeAllowed (.garbage .cargoResiduesHME) d m = true := rfl

/-- Art. 8(2)(a), (b): the cost figures of a port for the indirect fee, in cents. -/
structure CostRecovery where
  /-- Art. 8(2)(b)(i), Annex 4: indirect administrative costs. -/
  indirectAdminCosts : Nat
  /-- Art. 8(2)(b)(ii), Annex 4: total direct costs of actual delivery in the previous year. -/
  directCostsPrevYear : Nat
  /-- Revenue raised by the indirect fee. -/
  indirectFeeRevenue : Nat
  deriving DecidableEq, Repr

/-- Art. 8(2)(b): the indirect fee covers the indirect administrative costs and at least 30 %
    (3 000 basis points) of the previous year's direct costs. -/
def CostRecovery.sufficient (c : CostRecovery) : Bool :=
  decide (10000 * c.indirectAdminCosts + 3000 * c.directCostsPrevYear ≤ 10000 * c.indirectFeeRevenue)

/-- Art. 8(2)(b): the minimum indirect fee revenue, rounded up to the cent. -/
def CostRecovery.minIndirect (c : CostRecovery) : Nat :=
  c.indirectAdminCosts + (3000 * c.directCostsPrevYear + 9999) / 10000

/-- Art. 8(2)(b): sufficiency is reaching the rounded-up minimum. -/
theorem sufficient_iff (c : CostRecovery) :
    c.sufficient = true ↔ c.minIndirect ≤ c.indirectFeeRevenue := by
  unfold CostRecovery.sufficient CostRecovery.minIndirect
  simp only [decide_eq_true_eq]
  omega

/-- Art. 8(2)(b): higher direct costs never lower the minimum indirect fee. -/
theorem minIndirect_mono (a d₁ d₂ r : Nat) (h : d₁ ≤ d₂) :
    CostRecovery.minIndirect ⟨a, d₁, r⟩ ≤ CostRecovery.minIndirect ⟨a, d₂, r⟩ := by
  unfold CostRecovery.minIndirect
  simp only
  have : (3000 * d₁ + 9999) / 10000 ≤ (3000 * d₂ + 9999) / 10000 := Nat.div_le_div_right (by omega)
  omega

/-- Art. 8(3): the part of the costs not covered by the indirect fee, charged by type and
    quantity of waste delivered. -/
def CostRecovery.directRemainder (c : CostRecovery) (totalCosts : Nat) : Nat :=
  totalCosts - c.indirectFeeRevenue

/-- Art. 8(4): grounds on which fees may be differentiated. -/
inductive DifferentiationGround where
  /-- Art. 8(4)(a): category, type and size of the ship. -/
  | shipCategory
  /-- Art. 8(4)(b): services outside normal operating hours. -/
  | outsideHours
  /-- Art. 8(4)(c): hazardous nature of the waste. -/
  | hazardous
  /-- Any other ground. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8(4): only the three listed grounds are available. -/
def differentiationAllowed : DifferentiationGround → Bool
  | .other => false
  | _ => true

/-- Art. 8(5)(a), (b): a reduction is due for short sea shipping (or another relevant type of trade)
    or for a ship producing reduced quantities of waste. -/
def reductionDue (relevantTrade greenShip : Bool) : Bool := relevantTrade || greenShip

/-- Art. 8(5), second subparagraph: implementing acts on green ships by 28 June 2020. -/
def greenShipActsDate : Date := ⟨2020, 6, 28⟩

/-- Art. 8(7): the `n`-th Commission report on passively fished waste (n = 0 is the first, by
    31 December 2022; then every two years). -/
def fishedWasteReportDate (n : Nat) : Date := ⟨2022 + 2 * n, 12, 31⟩

/-! ## Art. 9: exemptions -/

/-- Art. 9(1)(a) to (c): the conditions of the exemption for scheduled traffic. -/
structure ExemptionRequest where
  /-- Art. 9(1)(a), Art. 2(11): scheduled traffic. -/
  scheduled : Bool
  /-- Art. 9(1)(a), Art. 2(12): regular port calls. -/
  regular : Bool
  /-- Art. 9(1)(a), Art. 2(13): dates of the visits to the port. -/
  visits : List Date
  /-- Art. 9(1)(b)(i): a signed contract with a port or waste contractor and delivery receipts. -/
  contractAndReceipts : Bool
  /-- Art. 9(1)(b)(ii): the arrangement was notified to all ports on the route. -/
  notifiedToAllPorts : Bool
  /-- Art. 9(1)(b)(iii): accepted by the port of delivery and payment. -/
  acceptedByDeliveryPort : Bool
  /-- Art. 9(1)(b)(iii): that port has adequate facilities (Union port, or established from
      the information system or GISIS). -/
  deliveryPortAdequate : Bool
  /-- Art. 9(1)(c): no negative impact on safety, health, living or working conditions or the
      marine environment. -/
  noNegativeImpact : Bool
  deriving Repr

/-- Art. 9(1): the Member State may grant the exemption. -/
def ExemptionRequest.eligible (r : ExemptionRequest) : Bool :=
  r.scheduled && r.regular && frequentCalls r.visits && r.contractAndReceipts &&
    r.notifiedToAllPorts && r.acceptedByDeliveryPort && r.deliveryPortAdequate && r.noNegativeImpact

/-- Arts. 6 to 11: the duties of a ship at a port. -/
inductive Duty where
  /-- Art. 6: advance waste notification. -/
  | advanceNotification
  /-- Art. 7(1): delivery of all waste. -/
  | delivery
  /-- Art. 8: payment of the fee. -/
  | fee
  /-- Art. 9(5): no departure with insufficient storage. -/
  | storageCheck
  /-- Art. 10: being subject to inspection. -/
  | inspection
  deriving DecidableEq, Repr

/-- Art. 9(1): the exemption covers Art. 6, Art. 7(1) and Art. 8 only. -/
def exemptedFrom : Duty → Bool
  | .advanceNotification | .delivery | .fee => true
  | .storageCheck | .inspection => false

/-- Art. 9(5), Art. 10: an exemption never lifts the storage check or inspections. -/
theorem exemption_keeps_controls :
    exemptedFrom .storageCheck = false ∧ exemptedFrom .inspection = false := ⟨rfl, rfl⟩

/-- Art. 9(1)(a): without frequent calls there is no exemption. -/
theorem no_exemption_without_frequency (r : ExemptionRequest) (h : frequentCalls r.visits = false) :
    r.eligible = false := by
  simp [ExemptionRequest.eligible, h]

/-! ## Arts. 10 and 11: inspections -/

/-- Art. 11(1): inspections in a year meet the commitment of 15 % (1 500 basis points) of the
    average number of individual ships calling over the previous three years. -/
def inspectionCommitmentMet (inspected y1 y2 y3 : Nat) : Bool :=
  decide (1500 * (y1 + y2 + y3) ≤ 30000 * inspected)

/-- Art. 11(1): the minimum number of inspections. -/
def minInspections (y1 y2 y3 : Nat) : Nat := (1500 * (y1 + y2 + y3) + 29999) / 30000

/-- Art. 11(1): meeting the commitment is reaching the minimum number. -/
theorem commitment_iff (i y1 y2 y3 : Nat) :
    inspectionCommitmentMet i y1 y2 y3 = true ↔ minInspections y1 y2 y3 ≤ i := by
  unfold inspectionCommitmentMet minInspections
  simp only [decide_eq_true_eq]
  omega

/-- Art. 11(1): more inspections never break the commitment. -/
theorem commitment_mono (i j y1 y2 y3 : Nat) (h : i ≤ j)
    (hi : inspectionCommitmentMet i y1 y2 y3 = true) : inspectionCommitmentMet j y1 y2 y3 = true := by
  unfold inspectionCommitmentMet at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Art. 11(4): after an unsatisfactory inspection the ship may leave only once it has delivered
    its waste. -/
def mayLeave (inspectionSatisfactory delivered : Bool) : Bool := inspectionSatisfactory || delivered

/-! ## Arts. 13 and 14: information -/

/-- Art. 13(2)(a) to (d): information reported electronically. -/
inductive ReportedInfo where
  /-- Art. 13(2)(a): actual times of arrival and departure. -/
  | arrivalDeparture
  /-- Art. 13(2)(b): advance waste notification (Annex 2). -/
  | advanceNotification
  /-- Art. 13(2)(c): waste delivery receipt (Annex 3). -/
  | deliveryReceipt
  /-- Art. 13(2)(d): exemption certificate (Annex 5). -/
  | exemptionCertificate
  deriving DecidableEq, Repr

/-- Art. 14(2)(a) to (c): events after which inspection information goes to the database. -/
inductive DatabaseTrigger where
  /-- Art. 14(2)(a): the inspection report is completed. -/
  | reportCompleted
  /-- Art. 14(2)(b): the prohibition of departure is lifted. -/
  | prohibitionLifted
  /-- Art. 14(2)(c): an exemption is granted. -/
  | exemptionGranted
  deriving DecidableEq, Repr

/-! ## Arts. 18 to 25: final provisions -/

/-- Art. 25: date of publication in the Official Journal. -/
def published : Date := ⟨2019, 6, 7⟩

/-- Art. 25: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 25: the Directive entered into force on 27 June 2019. -/
theorem inForce_eq : inForce = ⟨2019, 6, 27⟩ := by decide

/-- Art. 24(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2021, 6, 28⟩

/-- Art. 23(1): evaluation by the Commission. -/
def evaluationDeadline : Date := ⟨2026, 6, 28⟩

/-- Art. 22: Directive 2000/59/EC is repealed (from entry into force, see Assumptions). -/
def repealDate : Date := inForce

/-- Art. 18(4): a delegated act adopted on `adopted` is in time for a MARPOL amendment whose
    tacit acceptance period expires (or which enters into force) on `tacit`. -/
def delegatedActInTime (adopted tacit : Date) : Bool := decide (adopted.addMonths 3 ≤ tacit)

/-- Art. 19(2): end of the first five-year delegation from 27 June 2019. -/
def delegationEnd : Date := Reg1182_71.periodEndDate [] ⟨2019, 6, 27⟩ (.years 5)

/-- Art. 19(2): the first delegation ends on 27 June 2024. -/
theorem delegationEnd_eq : delegationEnd = ⟨2024, 6, 27⟩ := by decide

/-- Art. 19(2): report nine months before the end of the period. -/
def delegationReportDate : Date := ⟨2023, 9, 27⟩

/-- Art. 19(2): opposition to tacit extension three months before the end. -/
def oppositionDate : Date := ⟨2024, 3, 27⟩

/-- Art. 19(2): the report and opposition dates are nine and three months before the end. -/
theorem delegation_dates :
    delegationReportDate.addMonths 9 = delegationEnd ∧ oppositionDate.addMonths 3 = delegationEnd := by
  decide

/-- Art. 19(6): end of the objection period to a delegated act notified on `notified`, two months,
    extended by two months on request. -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Date :=
  Reg1182_71.periodEndDate hol notified (.months (if extended then 4 else 2))

/-- Arts. 3, 23, 24, 25: the dates in order. -/
theorem dates_in_order :
    inForce < transpositionDeadline ∧ derogationCommunicationDate = transpositionDeadline ∧
      transpositionDeadline < evaluationDeadline := by
  decide

/-- Art. 26 of 32019L0883: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art26Addressees : List String := ["Member States"]

end EuLaw.Transport.PortReceptionFacilities

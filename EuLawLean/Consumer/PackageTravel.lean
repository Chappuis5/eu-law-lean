import EuLawLean.Time.Reg1182_71
import EuLawLean.AirPassenger.Regime
import EuLawLean.AirPassenger.Reg2026_2202.Care

/-!
# Directive (EU) 2015/2302 on package travel and linked travel arrangements

ELI: <http://data.europa.eu/eli/dir/2015/2302/oj>. Text used: the original text published in
OJ L 326 of 11 December 2015 (CELEX 32015L2302), retrieved from CELLAR on 11 December 2026. It is
still the text that applies on 11 December 2026. CELLAR records two amending acts, both checked:

* Directive (EU) 2025/2647 (OJ L of 30 December 2025), Art. 2: replaces Art. 7(2)(g) (complaint
  handling and ADR, after the discontinuation of the ODR platform). Member States apply it from
  20 September 2028 (its Art. 5(1)). Art. 7 is not modelled.
* Directive (EU) 2026/1024 of 29 April 2026 (OJ L of 8 May 2026), the revision of the Package
  Travel Directive: adopted and in force, but Member States transpose it by 29 September 2028 and
  apply it only from 29 March 2029 (its Art. 3(1)). Among other changes it replaces Art. 2(1)
  and (2) and Art. 3(2), deletes Art. 3(5) (linked travel arrangements, as its recitals explain)
  and deletes Annex II. None of it is modelled: on 11 December 2026 linked
  travel arrangements (Arts. 3(5) and 19) are still the law. `versionAt` records the dates only.

## Checked figures and rules

* Art. 2(2)(a) to (c): exclusions: under 24 hours without overnight accommodation; occasional,
  not-for-profit, limited group; business travel under a general framework agreement.
* Art. 3(1): the four types of travel service (carriage, accommodation, vehicle rental, other
  tourist services).
* Art. 3(2): package: at least two types of travel service for the same trip, combined in one of
  the ways of points (a) and (b)(i) to (v); point (b)(v), the click-through booking: name, payment
  details and e-mail address transmitted and the second contract concluded at the latest
  24 hours after the confirmation of the first booking. Second subparagraph: one main travel
  service plus other tourist services is not a package if the tourist services are not a
  significant proportion of the value and not an essential feature, or are bought only after
  performance has started. Recital 18: 25 % or more of the value is a significant proportion.
* Art. 3(5): linked travel arrangement: not a package, separate contracts, facilitated on a single
  visit (point (a)) or by targeted procurement with a contract within 24 hours (point (b)); the
  same exception for tourist services, without the after-start limb.
* Art. 5(1): pre-contractual information, points (a) to (h) and the standard form of Annex I.
* Art. 10: price increase only if the contract reserves it, states the right to a reduction and
  how revisions are calculated; only for fuel, third-party taxes and fees, or exchange rates;
  notified with justification and calculation on a durable medium at the latest 20 days before
  the start; over 8 % of the total price, Art. 11(2) to (5) apply; symmetric price reduction
  minus actual administrative expenses.
* Art. 11(1): unilateral change of other terms only if reserved, insignificant and notified on a
  durable medium. Art. 11(2): significant alteration, unmet special requirements or an increase
  over 8 % give the traveller the choice to accept or terminate without fee. Art. 11(5): refund
  within 14 days.
* Art. 12(1): termination by the traveller at any time, with an appropriate fee (standardised,
  or price minus cost savings and income from redeployment). Art. 12(2): no fee for unavoidable
  and extraordinary circumstances at the destination. Art. 12(3)(a): cancellation by the
  organiser for too few participants, notified at the latest 20 days (trips over six days), seven
  days (two to six days) or 48 hours (under two days) before the start; Art. 12(3)(b):
  unavoidable and extraordinary circumstances. Art. 12(4): refunds within 14 days.
* Art. 13(3): duty to remedy unless impossible or disproportionate; Art. 13(6): termination for a
  substantial lack of conformity not remedied; Art. 13(7) and (8): accommodation for at most three
  nights unless applicable Union passenger law gives longer. The limit does not apply to a
  qualifying traveller or accompanying person whose particular needs were notified at least
  48 hours before the start, or when the relevant transport provider cannot rely on the
  circumstances to limit accommodation under applicable Union law.
* Art. 14(1) to (6): price reduction; compensation and its three defences; contractual cap at
  least three times the price, not for personal injury or damage caused intentionally or with
  negligence; deduction of compensation under Reg. 261/2004 and the other passenger regulations;
  limitation period of at least two years.
* Art. 17(1) and (2): security for refunds of all payments, and for repatriation where carriage is
  included.
* Art. 19: security and the Annex II information for linked travel arrangements; failing them,
  Arts. 9 and 12 and Chapter IV apply.
* Arts. 28 and 29: transposition by 1 January 2018, application from 1 July 2018, repeal of
  Directive 90/314/EEC from the same date.

## Case law (operative parts read on CELLAR on 11 December 2026)

* UFC-Que choisir and CLCV, C-407/21, 8 June 2023, points 1 and 2: the full refund of
  Art. 12(2) and (3) is a refund in money only, so the organiser cannot impose a voucher (a
  voucher the traveller accepts voluntarily, without losing the right to money, remains possible,
  para. 34; that case is outside the model); Art. 12(2) to (4), read with
  Art. 4, precludes national legislation temporarily releasing organisers from refunding within
  14 days during a health crisis.
* McDonagh, C-12/11, 31 January 2013, paras. 37-42 and 66:
  <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62011CJ0012>. Under the original
  Regulation 261/2004, Arts. 5(1)(b) and 9, an air carrier must provide necessary care while
  a passenger awaits rerouting even after an extraordinary cancellation. Under Art. 13(8)
  of this Directive that carrier rule also affects the organiser. Regulation (EU) 2026/2202,
  Art. 1(12), replaces the airline care rule from 23 October 2027 (Art. 3).
  `CancelledReturnFlight.accommodationDue` selects the applicable air regime by scheduled
  departure, following the assumption in `AirPassenger.Regime`. Directive 2026/1024 does
  not amend Art. 13(7)-(8).
* FTI Touristik, C-396/21, 12 January 2023: under Art. 14(1) the traveller is entitled to a price
  reduction where the lack of conformity is due to restrictions imposed at the destination against
  an infectious disease, even if the same restrictions applied at home and elsewhere; the
  reduction corresponds to the value of the services not in conformity.

## Assumptions

* Recital 18 makes 25 % a sufficient condition for a significant proportion; below 25 % the
  tourist services are treated as not significant.
* The after-start limb of Art. 3(2), second subparagraph, (b) applies when every other tourist
  service was bought after performance started.
* Durations and the notice periods of Art. 12(3)(a) are counted in hours (six days = 144 hours,
  two days = 48 hours, 20 days = 480 hours, seven days = 168 hours); the organiser must respect both
  the statutory period and the (earlier) period fixed in the contract.
* The 20 days of Art. 10(3) are counted backwards in calendar days, without Reg. 1182/71
  extension; the 14 days of Arts. 11(5) and 12(4) run under Reg. 1182/71 (as for withdrawal in
  `EuLaw.Consumer.Dir2011_83`), so paying within 14 calendar days is always in time.
* Evaluative findings (significant alteration, reasonableness of fees, substantial effect,
  attribution of a lack of conformity) are Boolean or numeric inputs.
* Art. 19(3): the package rights apply if the trader failed either the security or the
  information duty.
* Amounts are in euro cents.
-/

namespace EuLaw.Consumer.PackageTravel

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- An amount in euro cents (Arts. 10, 12, 14 and 17). -/
abbrev Cents := Nat

/-! ## Dates and versions (Arts. 28 and 29, Directives 2025/2647 and 2026/1024) -/

/-- Art. 28(1): transposition deadline, 1 January 2018. -/
def transpositionDeadline : Date := ⟨2018, 1, 1⟩

/-- Art. 28(2) and Art. 29: application of the national measures, and repeal of Directive
    90/314/EEC, from 1 July 2018. -/
def applicationDate : Date := ⟨2018, 7, 1⟩

/-- Art. 5(1) of Directive 2025/2647: its new Art. 7(2)(g) applies from 20 September 2028. -/
def adrAmendmentApplies : Date := ⟨2028, 9, 20⟩

/-- Art. 3(1) of Directive 2026/1024: the revised Directive applies from 29 March 2029. -/
def revisionApplies : Date := ⟨2029, 3, 29⟩

/-- The text that governs a package on a given date (Arts. 28 and 29; the amending Directives
    2025/2647 and 2026/1024 are recorded but not modelled). -/
inductive Version where
  /-- Before 1 July 2018: Directive 90/314/EEC (Art. 29). -/
  | directive90_314
  /-- The text modelled here. -/
  | original
  /-- From 20 September 2028: Art. 7(2)(g) as replaced by Directive 2025/2647. -/
  | adrAmended
  /-- From 29 March 2029: the text as revised by Directive 2026/1024. -/
  | revised2026
  deriving DecidableEq, Repr

/-- Arts. 28(2) and 29, with the application dates of the two amending Directives. -/
def versionAt (d : Date) : Version :=
  if d < applicationDate then .directive90_314
  else if d < adrAmendmentApplies then .original
  else if d < revisionApplies then .adrAmended
  else .revised2026

/-- Arts. 28 and 29: on 11 December 2026 the original text applies, unamended. -/
theorem version_today : versionAt ⟨2026, 12, 11⟩ = .original := by decide

/-! ## Scope (Art. 2) -/

/-- The facts relevant to the exclusions of Art. 2(2). -/
structure Context where
  /-- Period covered by the package or linked travel arrangement, in hours. -/
  durationHours : Nat
  /-- Overnight accommodation is included. -/
  overnight : Bool
  /-- Art. 2(2)(b): offered occasionally, not for profit, and only to a limited group. -/
  occasionalNonProfitLimitedGroup : Bool
  /-- Art. 2(2)(c): bought under a general agreement for business travel. -/
  businessFramework : Bool
  deriving Repr

/-- Art. 2(1) and (2)(a) to (c): the Directive applies unless an exclusion applies. -/
def inScope (c : Context) : Bool :=
  !(c.durationHours < 24 && !c.overnight) && !c.occasionalNonProfitLimitedGroup &&
    !c.businessFramework

/-- Art. 2(2)(a): a day trip of under 24 hours without overnight stay is excluded. -/
theorem dayTrip_excluded (c : Context) (h : c.durationHours < 24) (ho : c.overnight = false) :
    inScope c = false := by
  simp [inScope, h, ho]

/-- Art. 2(2)(a): an overnight stay brings a short trip back into scope. -/
theorem overnight_in_scope (c : Context) (ho : c.overnight = true)
    (hb : c.occasionalNonProfitLimitedGroup = false) (hc : c.businessFramework = false) :
    inScope c = true := by
  simp [inScope, ho, hb, hc]

/-! ## Travel services, packages and linked travel arrangements (Art. 3) -/

/-- Art. 3(1)(a) to (d): the types of travel service. -/
inductive ServiceType where
  /-- Art. 3(1)(a). -/
  | carriage
  /-- Art. 3(1)(b): not intrinsically part of carriage, not residential. -/
  | accommodation
  /-- Art. 3(1)(c): cars, motor vehicles, category A motorcycles. -/
  | vehicleRental
  /-- Art. 3(1)(d): any other tourist service. -/
  | otherTourist
  deriving DecidableEq, Repr

/-- Art. 3(1)(a) to (c): the main types, as opposed to other tourist services. -/
def ServiceType.isMain : ServiceType → Bool
  | .otherTourist => false
  | _ => true

/-- One travel service of a combination (Art. 3(1)). -/
structure Service where
  type : ServiceType
  /-- Its value, in cents. -/
  value : Cents
  /-- Art. 3(2), second subparagraph, (a): advertised as, or otherwise representing, an
      essential feature of the combination. -/
  essentialFeature : Bool := false
  /-- Art. 3(2), second subparagraph, (b): selected and bought only after the performance of a
      main travel service started. -/
  boughtAfterStart : Bool := false
  deriving Repr

/-- Art. 3(2) and 3(5): at least two different types of travel service. -/
def twoTypes (s : List Service) : Bool :=
  s.any fun a => s.any fun b => a.type != b.type

/-- Art. 3(2), second subparagraph: the number of distinct main types (points (a) to (c)). -/
def mainTypes (s : List Service) : Nat :=
  ([ServiceType.carriage, .accommodation, .vehicleRental].filter
    fun t => s.any (·.type == t)).length

/-- Art. 3(2), second subparagraph, (a): total value of the combination (recital 18). -/
def totalValue (s : List Service) : Cents := (s.map (·.value)).sum

/-- Art. 3(2), second subparagraph, (a): value of the other tourist services (recital 18). -/
def touristValue (s : List Service) : Cents :=
  ((s.filter (·.type == .otherTourist)).map (·.value)).sum

/-- Art. 3(2), second subparagraph, (a), and Art. 3(5), second subparagraph, as read with
    recital 18: tourist services worth 25 % or more of the combination are a significant
    proportion (cross-multiplied, no division). -/
def significantProportion (s : List Service) : Bool :=
  25 * totalValue s ≤ 100 * touristValue s

/-- Art. 3(2), second subparagraph, (a): some tourist service is an essential feature. -/
def touristEssential (s : List Service) : Bool :=
  s.any fun x => x.type == .otherTourist && x.essentialFeature

/-- Art. 3(2), second subparagraph, (b): every tourist service was bought after the start. -/
def touristAllAfterStart (s : List Service) : Bool :=
  s.all fun x => x.type != .otherTourist || x.boughtAfterStart

/-- Art. 3(2), second subparagraph: one main travel service with tourist services is not a
    package if the latter are not significant and not essential (point (a)) or were bought only
    after performance started (point (b)). -/
def packageException (s : List Service) : Bool :=
  mainTypes s ≤ 1 &&
    ((!significantProportion s && !touristEssential s) || touristAllAfterStart s)

/-- Art. 3(5), second subparagraph: the same exception for linked travel arrangements, without
    the after-start limb. -/
def ltaException (s : List Service) : Bool :=
  mainTypes s ≤ 1 && !significantProportion s && !touristEssential s

/-- Art. 3(2)(b)(v): a click-through booking between separate traders. -/
structure ClickThrough where
  nameTransmitted : Bool
  paymentTransmitted : Bool
  emailTransmitted : Bool
  /-- Hours between the confirmation of the first booking and the second contract. -/
  hoursAfterFirstConfirmation : Nat
  deriving Repr

/-- Art. 3(2)(b)(v): all three data items transmitted, second contract at the latest 24 hours
    after the confirmation of the first booking. -/
def ClickThrough.qualifies (c : ClickThrough) : Bool :=
  c.nameTransmitted && c.paymentTransmitted && c.emailTransmitted &&
    c.hoursAfterFirstConfirmation ≤ 24

/-- A booking, with the facts of Art. 3(2) and 3(5). -/
structure Booking where
  services : List Service
  /-- For the purpose of the same trip or holiday. -/
  sameTrip : Bool := true
  /-- Art. 3(2)(a): combined by one trader before a single contract on all services. -/
  singleContract : Bool := false
  /-- Art. 3(2)(b)(i): single point of sale, selected before the traveller agrees to pay. -/
  singlePointOfSale : Bool := false
  /-- Art. 3(2)(b)(ii): offered, sold or charged at an inclusive or total price. -/
  inclusivePrice : Bool := false
  /-- Art. 3(2)(b)(iii): advertised or sold as a "package" or similar. -/
  soldAsPackage : Bool := false
  /-- Art. 3(2)(b)(iv): combined after a contract entitling the traveller to choose (gift box). -/
  choiceContract : Bool := false
  /-- Art. 3(2)(b)(v): linked online booking with data transmission. -/
  clickThrough : Option ClickThrough := none
  /-- Art. 3(5)(a): separate selection and payment on a single visit or contact. -/
  singleVisitSeparatePayment : Bool := false
  /-- Art. 3(5)(b): targeted procurement of an additional service; hours between the
      confirmation of the first booking and the other contract. -/
  targetedLinkHours : Option Nat := none
  deriving Repr

/-- Art. 3(2)(a) and (b)(i) to (v): the services are combined in a way that makes a package. -/
def Booking.combined (b : Booking) : Bool :=
  b.singleContract || b.singlePointOfSale || b.inclusivePrice || b.soldAsPackage ||
    b.choiceContract || (b.clickThrough.map ClickThrough.qualifies).getD false

/-- Art. 3(2): package. -/
def Booking.isPackage (b : Booking) : Bool :=
  b.sameTrip && twoTypes b.services && b.combined && !packageException b.services

/-- Art. 3(5)(a) and (b): the trader facilitates the arrangement. -/
def Booking.ltaFacilitated (b : Booking) : Bool :=
  b.singleVisitSeparatePayment || (b.targetedLinkHours.map fun h => decide (h ≤ 24)).getD false

/-- Art. 3(5): linked travel arrangement, which is never a package. -/
def Booking.isLTA (b : Booking) : Bool :=
  b.sameTrip && twoTypes b.services && !b.isPackage && b.ltaFacilitated &&
    !ltaException b.services

/-- Art. 3(5): a booking is never both a package and a linked travel arrangement. -/
theorem package_lta_exclusive (b : Booking) (h : b.isPackage = true) : b.isLTA = false := by
  simp [Booking.isLTA, h]

/-- Art. 3(2)(b)(v): the 24 hours are inclusive. -/
theorem clickThrough_24h (c : ClickThrough) (hn : c.nameTransmitted = true)
    (hp : c.paymentTransmitted = true) (he : c.emailTransmitted = true) :
    c.qualifies = true ↔ c.hoursAfterFirstConfirmation ≤ 24 := by
  simp [ClickThrough.qualifies, hn, hp, he]

/-- Art. 3(2)(b)(v): without the e-mail address there is no click-through package, whatever the
    timing. -/
theorem clickThrough_needs_email (c : ClickThrough) (he : c.emailTransmitted = false) :
    c.qualifies = false := by
  simp [ClickThrough.qualifies, he]

/-! ## Pre-contractual information (Art. 5) -/

/-- Art. 5(1): the information given before the traveller is bound. -/
structure PreContractInfo where
  /-- Art. 5(1), first subparagraph: the standard form of Annex I, Part A or B. -/
  standardForm : Bool
  /-- Art. 5(1)(a): main characteristics of the travel services. -/
  mainCharacteristics : Bool
  /-- Art. 5(1)(b): trading name, address, telephone and e-mail of organiser and retailer. -/
  traderIdentity : Bool
  /-- Art. 5(1)(c): total price inclusive of taxes, fees and charges. -/
  totalPrice : Bool
  /-- Art. 5(1)(d): payment arrangements. -/
  paymentArrangements : Bool
  /-- Art. 5(1)(e): minimum number of persons and the Art. 12(3)(a) time limit. -/
  minimumNumber : Bool
  /-- Art. 5(1)(f): passport, visa and health formalities. -/
  formalities : Bool
  /-- Art. 5(1)(g): right to terminate against a termination fee. -/
  terminationRight : Bool
  /-- Art. 5(1)(h): optional or compulsory insurance. -/
  insurance : Bool
  deriving Repr

/-- Art. 5(1): every item of points (a) to (h) and the standard form were given. -/
def PreContractInfo.complete (i : PreContractInfo) : Bool :=
  i.standardForm && i.mainCharacteristics && i.traderIdentity && i.totalPrice &&
    i.paymentArrangements && i.minimumNumber && i.formalities && i.terminationRight && i.insurance

/-! ## Alteration of the price (Art. 10) -/

/-- Art. 10(1)(a) to (c): the only permitted causes of a price increase. -/
inductive PriceCause where
  /-- Art. 10(1)(a): cost of fuel or other power sources for carriage. -/
  | fuel
  /-- Art. 10(1)(b): taxes or fees imposed by third parties. -/
  | thirdPartyTaxes
  /-- Art. 10(1)(c): exchange rates. -/
  | exchangeRate
  /-- Anything else (demand, the organiser's own costs). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 10(1): whether a cause may justify an increase. -/
def PriceCause.permitted : PriceCause → Bool
  | .other => false
  | _ => true

/-- Art. 10(1): the price revision clause of the contract. -/
structure PriceClause where
  /-- The contract expressly reserves price increases. -/
  reserves : Bool
  /-- It states the traveller's right to a price reduction under Art. 10(4). -/
  statesReduction : Bool
  /-- It states how price revisions are calculated. -/
  statesCalculation : Bool
  deriving Repr

/-- Art. 10(3): the notice of a price increase. -/
structure IncreaseNotice where
  cause : PriceCause
  /-- The increase, in cents. -/
  amount : Cents
  notifiedOn : Date
  /-- Clear and comprehensible, with justification and calculation, on a durable medium. -/
  justifiedOnDurableMedium : Bool
  deriving Repr

/-- Art. 10(3): notified at the latest 20 days before the start of the package. -/
def noticeInTime (start notified : Date) : Bool :=
  notified.toDays + 20 ≤ start.toDays

/-- Art. 10(1) and (3): a price increase is possible. -/
def increaseAllowed (cl : PriceClause) (start : Date) (n : IncreaseNotice) : Bool :=
  cl.reserves && cl.statesReduction && cl.statesCalculation && n.cause.permitted &&
    n.justifiedOnDurableMedium && noticeInTime start n.notifiedOn

/-- Art. 10(2): the increase exceeds 8 % of the total price (strict). -/
def exceedsEightPercent (price increase : Cents) : Bool :=
  8 * price < 100 * increase

/-- Art. 10(4) and (5): refund of a cost decrease, minus actual administrative expenses; the right
    exists where the contract stipulates price increases. -/
def decreaseRefund (cl : PriceClause) (costDecrease adminExpenses : Cents) : Cents :=
  if cl.reserves then costDecrease - adminExpenses else 0

/-- Art. 10(1): without a reservation clause no increase is possible. -/
theorem no_clause_no_increase (cl : PriceClause) (start : Date) (n : IncreaseNotice)
    (h : cl.reserves = false) : increaseAllowed cl start n = false := by
  simp [increaseAllowed, h]

/-- Art. 10(3): a notice given less than 20 days before the start is too late, irrespective of
    the extent of the increase. -/
theorem late_notice_no_increase (cl : PriceClause) (start : Date) (n : IncreaseNotice)
    (h : start.toDays < n.notifiedOn.toDays + 20) : increaseAllowed cl start n = false := by
  have : noticeInTime start n.notifiedOn = false := by
    simp only [noticeInTime]; exact decide_eq_false (by omega)
  simp [increaseAllowed, this]

/-- Art. 10(1) and (4): symmetry: wherever an increase is possible, the traveller is entitled to
    a reduction for any decrease in the same costs. -/
theorem increase_implies_reduction (cl : PriceClause) (start : Date) (n : IncreaseNotice)
    (h : increaseAllowed cl start n = true) (d : Cents) : decreaseRefund cl d 0 = d := by
  have hr : cl.reserves = true := by
    simp only [increaseAllowed, Bool.and_eq_true] at h; exact h.1.1.1.1.1
  simp [decreaseRefund, hr]

/-! ## Alteration of other terms (Art. 11) -/

/-- Art. 11(1): a unilateral change of terms other than the price is allowed. -/
def minorChangeAllowed (reserved insignificant informedOnDurableMedium : Bool) : Bool :=
  reserved && insignificant && informedOnDurableMedium

/-- Art. 11(2): a proposed alteration before the start of the package. -/
structure Alteration where
  /-- A significant alteration of a main characteristic of Art. 5(1)(a). -/
  significantChange : Bool := false
  /-- The special requirements of Art. 7(2)(a) cannot be fulfilled. -/
  specialRequirementsUnmet : Bool := false
  /-- The proposed price increase under Art. 10, in cents. -/
  priceIncrease : Cents := 0
  deriving Repr

/-- Art. 11(2)(b), with Art. 10(2): the traveller may terminate without a termination fee. -/
def mayTerminateWithoutFee (price : Cents) (a : Alteration) : Bool :=
  a.significantChange || a.specialRequirementsUnmet || exceedsEightPercent price a.priceIncrease

/-- Arts. 10(2) and 11(2): a price increase over 8 % of the total price allows the traveller to
    terminate without a fee. -/
theorem over8_allows_termination (price : Cents) (a : Alteration)
    (h : 8 * price < 100 * a.priceIncrease) : mayTerminateWithoutFee price a = true := by
  simp [mayTerminateWithoutFee, exceedsEightPercent, h]

/-- Art. 10(2): counterexample: an increase of exactly 8 % does not, by itself, open
    termination (EUR 100 on a EUR 1 250 package). -/
theorem exactly8_no_termination :
    mayTerminateWithoutFee 125000 { priceIncrease := 10000 } = false := by decide

/-! ## Termination before the start (Art. 12) -/

/-- Art. 12(1): basis of the traveller's termination fee. -/
inductive FeeBasis where
  /-- Reasonable standardised fee fixed in the contract. -/
  | standardised (fee : Cents)
  /-- No standardised fee: price minus cost savings and income from redeployment. -/
  | actual (savings income : Cents)
  deriving Repr

/-- Art. 12(1): the termination fee. -/
def terminationFee (price : Cents) : FeeBasis → Cents
  | .standardised f => f
  | .actual s i => price - (s + i)

/-- Art. 12(1) and (2): refund to the traveller who terminates; no fee where unavoidable and
    extraordinary circumstances at the destination significantly affect the package. -/
def travellerRefund (paid price : Cents) (extraordinary : Bool) (b : FeeBasis) : Cents :=
  if extraordinary then paid else paid - terminationFee price b

/-- Art. 12(1): without standardised fees, the fee never exceeds the price. -/
theorem actualFee_le_price (price s i : Nat) : terminationFee price (.actual s i) ≤ price := by
  show price - (s + i) ≤ price
  omega

/-- Art. 12(2): in unavoidable and extraordinary circumstances the refund is full. -/
theorem extraordinary_full_refund (paid price : Cents) (b : FeeBasis) :
    travellerRefund paid price true b = paid := by
  simp [travellerRefund]

/-- Art. 12(3)(a)(i) to (iii): latest notice of cancellation for too few participants, in hours
    before the start, by length of the trip in hours: 20 days over six days, seven days from two
    to six days, 48 hours under two days. -/
def cancellationNoticeHours (tripHours : Nat) : Nat :=
  if 144 < tripHours then 480 else if 48 ≤ tripHours then 168 else 48

/-- Art. 12(3)(a): the notice period never decreases with the length of the trip. -/
theorem cancellationNoticeHours_mono {a b : Nat} (h : a ≤ b) :
    cancellationNoticeHours a ≤ cancellationNoticeHours b := by
  unfold cancellationNoticeHours
  repeat' split
  all_goals omega

/-- Art. 12(3)(a): the notice period is between 48 hours and 20 days. -/
theorem cancellationNoticeHours_bounds (t : Nat) :
    48 ≤ cancellationNoticeHours t ∧ cancellationNoticeHours t ≤ 480 := by
  unfold cancellationNoticeHours
  repeat' split
  all_goals omega

/-- Art. 12(3)(a): facts of a cancellation for too few participants. -/
structure MinParticipants where
  enrolled : Nat
  /-- Minimum number stated in the contract. -/
  minimum : Nat
  /-- Length of the trip, in hours. -/
  tripHours : Nat
  /-- Notice period fixed in the contract, in hours before the start. -/
  contractLeadHours : Nat
  /-- When the organiser notified the termination, in hours before the start. -/
  noticeLeadHours : Nat
  deriving Repr

/-- Art. 12(3)(a): the organiser may terminate for too few participants. -/
def MinParticipants.organiserMayCancel (m : MinParticipants) : Bool :=
  m.enrolled < m.minimum && m.contractLeadHours ≤ m.noticeLeadHours &&
    cancellationNoticeHours m.tripHours ≤ m.noticeLeadHours

/-- Art. 12(3)(a): a notice valid for a trip is valid for any shorter trip. -/
theorem organiserMayCancel_shorter (m : MinParticipants) (t : Nat) (ht : t ≤ m.tripHours)
    (h : m.organiserMayCancel = true) : { m with tripHours := t }.organiserMayCancel = true := by
  have hm := cancellationNoticeHours_mono ht
  simp only [MinParticipants.organiserMayCancel, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, by omega⟩

/-- Art. 12(3)(b): the organiser may terminate for unavoidable and extraordinary circumstances
    notified without undue delay before the start. -/
def organiserMayCancelExtraordinary (prevented notifiedWithoutUndueDelay : Bool) : Bool :=
  prevented && notifiedWithoutUndueDelay

/-- Art. 12(4) and Art. 11(5): last day (day number) for the refund, 14 days after
    termination, counted under Reg. 1182/71. -/
def refundDeadline (hol : List Date) (terminated : Date) : Nat :=
  periodEnd hol terminated (.days 14)

/-- Art. 12(4): the refund was paid in time. -/
def refundTimely (hol : List Date) (terminated paidOn : Date) : Bool :=
  paidOn.toDays ≤ refundDeadline hol terminated

/-- Art. 12(4): a refund paid within 14 calendar days of termination is always in time. -/
theorem refund_within_14 (hol : List Date) (terminated paidOn : Date)
    (h : paidOn.toDays ≤ terminated.toDays + 14) : refundTimely hol terminated paidOn = true := by
  have := days_le_periodEnd hol terminated 14
  simp only [refundTimely, refundDeadline]
  exact decide_eq_true (by omega)

/-- Art. 12(2) to (4), as read in C-407/21 (point 1): the form of a refund. -/
inductive RefundForm where
  | money
  | voucher
  deriving DecidableEq, Repr

/-- Art. 12(2) to (4), C-407/21 (points 1 and 2): the refund discharges the organiser only if it
    is in money and paid in time; a national crisis suspension (`crisisSuspension`) does not
    change that. -/
def refundCompliant (hol : List Date) (terminated paidOn : Date) (form : RefundForm)
    (_crisisSuspension : Bool) : Bool :=
  form == .money && refundTimely hol terminated paidOn

/-- Art. 12(2) and (3), C-407/21 (point 1): a voucher imposed by the organiser is not a full
    refund (voluntary acceptance by the traveller, para. 34, is not modelled). -/
theorem voucher_not_refund (hol : List Date) (t p : Date) (c : Bool) :
    refundCompliant hol t p .voucher c = false := by
  simp [refundCompliant]

/-- Art. 12(4) read with Art. 4, C-407/21 (point 2): national legislation releasing organisers
    during a health crisis does not change the 14-day duty. -/
theorem crisis_suspension_irrelevant (hol : List Date) (t p : Date) (f : RefundForm) :
    refundCompliant hol t p f true = refundCompliant hol t p f false := rfl

/-! ## Lack of conformity (Arts. 13 and 14) -/

/-- Art. 13(3): the organiser must remedy unless impossible or disproportionately costly. -/
def mustRemedy (impossible disproportionate : Bool) : Bool :=
  !impossible && !disproportionate

/-- Art. 13(6), first subparagraph: termination without fee for a substantial lack of conformity
    not remedied within a reasonable period set by the traveller. -/
def mayTerminateForNonConformity (substantial remediedInTime : Bool) : Bool :=
  substantial && !remediedInTime

/-- Art. 13(8): the traveller categories for the exception to the accommodation limit.
    Reduced mobility is assessed under Art. 2(a) of Regulation 1107/2006. -/
inductive AccommodationTraveller where
  | ordinary | reducedMobility | companionOfPersonWithReducedMobility
  | pregnant | unaccompaniedMinor | needsSpecificMedicalAssistance
  deriving DecidableEq, Repr

/-- Art. 13(8), first sentence: the organiser received notice of the particular needs at
    least 48 hours before the package started. For a companion, the relevant needs are those
    of the person with reduced mobility whom the companion accompanies. `none` denotes no notice. -/
def AccommodationTraveller.notifiedException (t : AccommodationTraveller)
    (noticeHoursBeforeStart : Option Nat) : Bool :=
  t != .ordinary && noticeHoursBeforeStart.any (fun hours => decide (48 ≤ hours))

/-- Art. 13(8): for each listed category, notice exactly 48 hours before the start suffices. -/
theorem notified_exception_iff (t : AccommodationTraveller) (h : t ≠ .ordinary) (hours : Nat) :
    t.notifiedException (some hours) = true ↔ 48 ≤ hours := by
  simp [AccommodationTraveller.notifiedException, h]

/-- Art. 13(7)-(8): nights of necessary accommodation per traveller, of equivalent category
    if possible, when unavoidable and extraordinary circumstances prevent the agreed return.
    A longer Union passenger-rights period applies where relevant. Independently of notice of particular needs, the organiser cannot use
    the cap if the relevant transport provider could not invoke those circumstances to limit
    its accommodation liability under the applicable Union law. -/
def accommodationNights (needed unionPeriod : Nat) (vulnerableNotified : Bool)
    (carrierCannotInvokeCircumstances : Bool := false) : Nat :=
  if vulnerableNotified || carrierCannotInvokeCircumstances then needed
  else min needed (max 3 unionPeriod)

/-- Art. 13(7): without a longer Union period or an Art. 13(8) exception, at most three nights. -/
theorem accommodation_three_nights (needed : Nat) :
    accommodationNights needed 0 false ≤ 3 := by
  exact Nat.min_le_right _ _

/-- Art. 13(8), last sentence: the transport provider's inability to rely on the circumstances
    preserves every necessary night independently of the traveller's category or notice. -/
theorem carrier_exception_preserves_accommodation (needed unionPeriod : Nat) (notified : Bool) :
    accommodationNights needed unionPeriod notified true = needed := by
  simp [accommodationNights]

/-- Art. 13(7)-(8): the agreed return cannot be provided because of unavoidable and
    extraordinary circumstances. The return flight is covered by Union air passenger law,
    has been cancelled, and the passenger is awaiting rerouting. `necessaryNights` counts
    only accommodation genuinely required during that wait. -/
structure CancelledReturnFlight where
  scheduledDeparture : EuLaw.AirPassenger.Date
  necessaryNights : Nat
  traveller : AccommodationTraveller := .ordinary
  noticeHoursBeforePackage : Option Nat := none
  /-- Amended Reg. 261/2004, Arts. 6c(2) and 9(6): what the carrier proves about the cause. -/
  carrierDefence : Option EuLaw.AirPassenger.Reg2026_2202.Defence := none
  /-- Amended Reg. 261/2004, Art. 11(3), (10): the passenger or someone they accompany has
      qualifying specific needs. This includes categories distinct from those in Art. 13(8)
      of the Package Travel Directive, for example infants. -/
  specificAirPassengerNeeds : Bool := false
  deriving Repr

/-- Art. 13(7)-(8): the organiser pays for every necessary night of the covered cancelled
    return flight under original Reg. 261/2004, Arts. 5(1)(b) and 9 (C-12/11 McDonagh).
    From 23 October 2027 the carrier's available limitation follows amended Arts. 9(6)
    and 11(10). The package's own notified-needs exception remains independently effective. -/
def CancelledReturnFlight.accommodationDue (f : CancelledReturnFlight) : Nat :=
  let carrierCannotInvoke := match EuLaw.AirPassenger.applicableRegime f.scheduledDeparture with
    | .reg261 => true
    | .reg2026_2202 =>
      -- Art. 9(6) tests only the defence and protected status; elapsed minutes affect other care.
      !EuLaw.AirPassenger.Reg2026_2202.hotelCapApplies {
        trigger := .cancellation, waiting := 0, nightsNeeded := f.necessaryNights,
        defence := f.carrierDefence, specificNeeds := f.specificAirPassengerNeeds }
  accommodationNights f.necessaryNights 0 (f.traveller.notifiedException f.noticeHoursBeforePackage)
    carrierCannotInvoke

/-- Art. 13(8), original Reg. 261/2004, Arts. 5 and 9: a carrier defence that defeats
    monetary compensation leaves these necessary accommodation nights intact (C-12/11). -/
theorem CancelledReturnFlight.necessaryNights_under_original_regime (f : CancelledReturnFlight)
    (h : EuLaw.AirPassenger.applicableRegime f.scheduledDeparture = .reg261) :
    f.accommodationDue = f.necessaryNights := by
  simp [CancelledReturnFlight.accommodationDue, h, carrier_exception_preserves_accommodation]

/-- Art. 14(1), as read in C-396/21: the price reduction, the value of the services not in
    conformity, unless the lack of conformity is attributable to the traveller. -/
def priceReduction (attributableToTraveller : Bool) (valueNotConforming : Cents) : Cents :=
  if attributableToTraveller then 0 else valueNotConforming

/-- Art. 14(3)(a) to (c): the organiser's defences against compensation. -/
inductive Defence where
  /-- Art. 14(3)(a). -/
  | traveller
  /-- Art. 14(3)(b): unconnected third party, unforeseeable or unavoidable. -/
  | thirdParty
  /-- Art. 14(3)(c). -/
  | unavoidableExtraordinary
  deriving DecidableEq, Repr

/-- Art. 14(4), third sentence: a contractual cap applies only if it is at least three times the
    price and the damage is neither personal injury nor caused intentionally or negligently. -/
def capApplies (price cap : Cents) (personalInjury intentOrNegligence : Bool) : Bool :=
  !personalInjury && !intentOrNegligence && 3 * price ≤ cap

/-- Art. 14(2) to (4): compensation for damage, after the defences and a valid contractual cap. -/
def compensation (damage price : Cents) (defence : Option Defence) (cap : Option Cents)
    (personalInjury intentOrNegligence : Bool) : Cents :=
  if defence.isSome then 0
  else match cap with
    | some c => if capApplies price c personalInjury intentOrNegligence then min damage c
                else damage
    | none => damage

/-- Art. 14(4): a valid cap never cuts compensation below three times the price. -/
theorem cap_at_least_three_times (damage price c : Nat) (pi neg : Bool) :
    min damage (3 * price) ≤ compensation damage price none (some c) pi neg := by
  simp only [compensation, Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
  split
  · rename_i h
    simp only [capApplies, Bool.and_eq_true, decide_eq_true_eq] at h
    exact Nat.le_min.mpr ⟨Nat.min_le_left _ _, Nat.le_trans (Nat.min_le_right _ _) h.2⟩
  · omega

/-- Art. 14(1) and (3)(c), C-396/21: restrictions against a pandemic at the destination exclude
    compensation, but not the price reduction. -/
theorem pandemic_reduction_not_compensation (v damage price : Cents) :
    priceReduction false v = v ∧
      compensation damage price (some .unavoidableExtraordinary) none false false = 0 := by
  simp [priceReduction, compensation]

/-- Art. 14(5): amounts under this Directive and under the passenger regulations are deducted
    from each other to avoid overcompensation. -/
def afterDeduction (underDirective underOther : Cents) : Cents :=
  underDirective - underOther

/-- Art. 14(5): compensation under Reg. 261/2004 (in whole euros) converted to cents. -/
def reg261Cents (f : EuLaw.AirPassenger.Flight) (d : EuLaw.AirPassenger.Disruption)
    (extraordinary : Bool) : Cents :=
  100 * EuLaw.AirPassenger.Reg261.compensation f d extraordinary

/-- Art. 14(5): the traveller never gets less, in total, than the larger of the two amounts. -/
theorem deduction_no_overcompensation (a b : Nat) :
    afterDeduction a b + b = max a b := by
  show a - b + b = max a b
  omega

/-- Art. 14(6): the limitation period for claims is at least two years. -/
def limitationValid (years : Nat) : Bool := 2 ≤ years

/-! ## Insolvency protection (Arts. 17 and 19) -/

/-- Art. 17(1) and (2): the security covers all payments and, where carriage is included, the
    estimated cost of repatriation. -/
def securitySufficient (cover payments repatriation : Cents) (carriage : Bool) : Bool :=
  payments + (if carriage then repatriation else 0) ≤ cover

/-- Art. 19(1) and (2): the trader facilitating a linked travel arrangement. -/
structure LTATrader where
  /-- Art. 19(1): security for refunds (and repatriation if responsible for carriage). -/
  providesSecurity : Bool
  /-- Art. 19(2): the Annex II information. -/
  informsAnnexII : Bool
  deriving Repr

/-- Art. 19(3): failing Art. 19(1) or (2), Arts. 9 and 12 and Chapter IV apply. -/
def LTATrader.packageRightsApply (t : LTATrader) : Bool :=
  !(t.providesSecurity && t.informsAnnexII)

/-- Art. 19(3): a compliant trader does not bear the package rights. -/
theorem compliant_trader_no_package_rights (t : LTATrader) (h1 : t.providesSecurity = true)
    (h2 : t.informsAnnexII = true) : t.packageRightsApply = false := by
  simp [LTATrader.packageRightsApply, h1, h2]

/-! ## Non-vacuity -/

/-- Arts. 3(2), 10 and 11: a flight and hotel sold at an inclusive price is a package in which an
    increase over 8 %, validly notified, still opens termination without fee. -/
theorem witness :
    ∃ b : Booking, ∃ cl : PriceClause, ∃ n : IncreaseNotice,
      b.isPackage = true ∧ increaseAllowed cl ⟨2027, 7, 1⟩ n = true ∧
      mayTerminateWithoutFee 100000 { priceIncrease := n.amount } = true :=
  ⟨{ services := [⟨.carriage, 40000, false, false⟩, ⟨.accommodation, 60000, false, false⟩],
     inclusivePrice := true },
   ⟨true, true, true⟩, ⟨.fuel, 9000, ⟨2027, 6, 1⟩, true⟩, by decide⟩

/-! ### Art. 30 of 32015L2302: entry into force -/

/-- Art. 30 of 32015L2302: publication in the Official Journal on 11 December 2015. -/
def art30Publication : EuLaw.Time.Date := ⟨2015, 12, 11⟩

/-- Art. 30 of 32015L2302: entry into force on the twentieth day following its publication, that is 31 December 2015. -/
def art30EntryIntoForce : EuLaw.Time.Date := ⟨2015, 12, 31⟩

end EuLaw.Consumer.PackageTravel

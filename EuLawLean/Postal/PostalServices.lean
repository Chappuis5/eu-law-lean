import EuLawLean.Time.Calendar

/-!
# Directive 97/67/EC: internal market of postal services and the universal service

Source: Directive 97/67/EC of the European Parliament and of the Council of 15 December 1997 on
common rules for the development of the internal market of Community postal services and the
improvement of quality of service, OJ L 15, 21.1.1998, p. 14, ELI
<http://data.europa.eu/eli/dir/1997/67/oj>, in the CELLAR consolidated version 01997L0067-20080227
(<http://publications.europa.eu/resource/celex/01997L0067-20080227>).

## Legal status on 11 December 2026

In force. Amended by Directive 2002/39/EC (M1), Regulation (EC) No 1882/2003 (M2, comitology)
and Directive 2008/6/EC (M3, full market opening); corrected by the corrigendum OJ L 225,
28.8.2015, p. 49 (C1, Art. 7(2)). CELLAR lists no other amending act
(`resource_legal_amends_resource_legal`, queried 11 December 2026), and Regulation (EU)
2019/1243 (alignment of the regulatory procedure with scrutiny) does not list the Directive, so
the 2008 consolidated text is the law in force. Arts. 16 and 21 still refer to the regulatory
procedure with scrutiny of Decision 1999/468/EC.

The dates of full market opening are not in the consolidated text: they are in the amending
Directive 2008/6/EC, Art. 2(1) (transposition by 31 December 2010) and Art. 3 (eleven Member
States may postpone until 31 December 2012, if they notified the Commission by 27 August 2008;
reciprocity refusal of authorisations between 1 January 2011 and 31 December 2012). They are
cited here as "Directive 2008/6, Art. 3".

## What is modelled

* Art. 2: the defined terms used below (postal item, item of correspondence, registered and
  insured item, general authorisation and individual licence, universal service provider).
* Art. 3(3): at least five working days a week, save exceptional circumstances or geographical
  conditions; at least one clearance and one delivery to the home or premises of every natural
  or legal person, or, by NRA derogation, to appropriate installations; notification of each
  exception or derogation.
* Arts. 3(4) and 3(5): weight limits (items up to 2 kg, parcels up to 10 kg, raised by the NRA
  to at most 20 kg; parcels from other Member States delivered up to 20 kg), registered and
  insured items; Art. 3(7) national and cross-border (theorem `coverage_ignores_origin`).
* Art. 4: designation of universal service providers covering the whole territory, notified,
  on transparent, non-discriminatory and proportionate conditions, with periodic review.
* Art. 7(1): no exclusive or special rights (end of reserved areas), with the dates of
  Directive 2008/6 Arts. 2 and 3; Art. 7(3) to (5) and Annex I: net cost and the two
  compensation mechanisms, structurally.
* Art. 9: general authorisations and individual licences, and what a non-designated provider's
  authorisation may not contain.
* Art. 12: tariff principles; special tariffs; C-340/13 bpost (quantity discounts per sender).
* Arts. 16 to 18 and Annex II: quality standards D+3 85 % and D+5 97 %, for the whole of
  intra-Community traffic and every bilateral flow; NRA exemptions under Art. 18(2); Art. 16
  fourth subparagraph and Art. 17: independent monitoring at least once a year with a published
  report, national standards notified and compatible with the cross-border ones.
* Art. 19: complaint procedures and referral to the competent national authority.
* Art. 22: independence of the national regulatory authority and appeal.

Not modelled: Arts. 1, 5, 6, 8, 10, 11, 11a, 13 (terminal dues), 14 and 15 (accounting),
20 (technical standards), 21, 22a, 23, 23a and 28.

## Assumptions

* Weights are in grams and "up to" is inclusive (an item of exactly 2 000 g is covered).
* The national parcel limit of Art. 3(5) is a single figure between 10 kg and 20 kg inclusive.
* A reserved area is still permitted on the deadline day itself (31 December 2010 or
  31 December 2012) and prohibited from the next day.
* Annex II shares are computed from counts (items within D+n over items measured), and an
  objective is met when the share is at least the target ("85 % of items").
* Art. 18(2) exemptions are given as the list of bilateral flows exempted by the NRA; the
  aggregate standard remains.
* Annex I: the net cost is cost with the obligation minus cost without it, minus intangible and
  market benefits, floored at zero (natural-number subtraction).
* A flow with no measured items (`total = 0`) meets Annex II vacuously.
* The scope of the former reserved areas before full market opening (weight and price limits of
  the pre-2008 Art. 7) is not modelled; only whether a reserved area may still exist.
* `reciprocityRefusalPermitted` (Directive 2008/6, Art. 3(3)) does not check that the refusing
  State has itself abolished its reserved area; that is left to the caller.
* Art. 9(2), second subparagraph, is read literally: universal service obligations may be
  imposed only on designated providers. On that reading the third subparagraph's bar on
  cumulating obligations and fund contributions is implied for non-designated providers. The
  other reading, suggested by Art. 7(4) ("or to comply with universal service obligations"),
  would allow obligations on a competitor and bar only the cumulation; see
  `AuthorisationGrant.lawfulAlt`.
* Art. 3(7): the weight rules do not depend on the origin of the item, so they cover national
  and cross-border services alike.
-/

namespace EuLaw.Postal.PostalServices

open EuLaw.Time

/-! ## Member States -/

/-- The Member States, for Art. 3(5) second subparagraph, Annex II bilateral flows and the
dates of Directive 2008/6, Art. 3. -/
inductive MemberState where
  | AT | BE | BG | HR | CY | CZ | DK | EE | FI | FR | DE | GR | HU | IE
  | IT | LV | LT | LU | MT | NL | PL | PT | RO | SK | SI | ES | SE
  deriving DecidableEq, Repr

/-! ## Art. 2: definitions -/

/-- Art. 2(6) and (7): kinds of postal item. Books, catalogues, newspapers and periodicals are
postal items but not items of correspondence. -/
inductive ItemKind where
  | correspondence | book | catalogue | newspaper | periodical | parcel
  deriving DecidableEq, Repr

/-- Art. 2(7): only a written communication is an item of correspondence. -/
def ItemKind.isCorrespondence : ItemKind → Bool
  | .correspondence => true
  | _ => false

/-- Art. 2(6), (9) and (10): a postal item with its weight in grams, its origin and the
service requested. `origin = none` means a domestic item. -/
structure PostalItem where
  kind : ItemKind
  grams : Nat
  origin : Option MemberState := none
  registered : Bool := false
  insured : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(14): the two forms of authorisation. A general authorisation needs no explicit
decision of the NRA; an individual licence does. -/
inductive Authorisation where
  | general | individualLicence
  deriving DecidableEq, Repr

/-- Art. 2(14): whether the provider must wait for an NRA decision before exercising its
rights. -/
def Authorisation.needsDecision : Authorisation → Bool
  | .general => false
  | .individualLicence => true

/-! ## Art. 3(3): frequency of clearance and delivery -/

/-- Art. 3(3): the only grounds on which the universal service may fall below five working
days a week. -/
inductive FrequencyException where
  | none
  | exceptionalCircumstances
  | exceptionalGeography
  deriving DecidableEq, Repr

/-- Art. 3(3) first indent of the second list: where delivery is made. Delivery to
appropriate installations is a derogation at the discretion of the NRA. -/
inductive DeliveryPoint where
  | homeOrPremises
  | appropriateInstallation
  deriving DecidableEq, Repr

/-- Art. 3(3): the universal service as organised in one area. -/
structure ServiceSchedule where
  workingDaysPerWeek : Nat
  clearancesPerDay : Nat
  deliveriesPerDay : Nat
  exception : FrequencyException := .none
  delivery : DeliveryPoint := .homeOrPremises
  /-- Art. 3(3) last subparagraph: the exception or derogation was communicated to the
  Commission and to all national regulatory authorities. -/
  communicated : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(3): an exception or derogation is in use. -/
def ServiceSchedule.usesDerogation (s : ServiceSchedule) : Bool :=
  s.exception != .none || s.delivery == .appropriateInstallation

/-- Art. 3(3): the frequency rule. Not less than five working days a week unless an
exception for exceptional circumstances or geography applies; at least one clearance and one
delivery; any exception or derogation communicated. -/
def ServiceSchedule.compliant (s : ServiceSchedule) : Bool :=
  (s.workingDaysPerWeek ≥ 5 || s.exception != .none)
  && s.clearancesPerDay ≥ 1 && s.deliveriesPerDay ≥ 1
  && (!s.usesDerogation || s.communicated)

/-- Art. 3(3): a compliant schedule without a listed exception runs at least five working
days a week. -/
theorem five_days_unless_exception (s : ServiceSchedule) (h : s.compliant = true)
    (hx : s.exception = .none) : s.workingDaysPerWeek ≥ 5 := by
  simp [ServiceSchedule.compliant, hx] at h
  omega

/-- Art. 3(3): the NRA derogation on the place of delivery does not lower the five-day floor
(it is a separate derogation from the exceptional-circumstances exception). -/
theorem delivery_derogation_keeps_five_days (s : ServiceSchedule) (h : s.compliant = true)
    (_hd : s.delivery = .appropriateInstallation) (hx : s.exception = .none) :
    s.workingDaysPerWeek ≥ 5 :=
  five_days_unless_exception s h hx

/-- Art. 3(3): a compliant schedule always has at least one clearance and one delivery. -/
theorem one_clearance_one_delivery (s : ServiceSchedule) (h : s.compliant = true) :
    s.clearancesPerDay ≥ 1 ∧ s.deliveriesPerDay ≥ 1 := by
  simp [ServiceSchedule.compliant] at h
  omega

/-! ## Arts. 3(4) and 3(5): weight limits -/

/-- Art. 3(4) first indent: postal items up to two kilograms (in grams). -/
def itemLimitGrams : Nat := 2000

/-- Art. 3(4) second indent: postal packages up to 10 kilograms (in grams). -/
def parcelLimitGrams : Nat := 10000

/-- Art. 3(5): the NRA may raise the parcel limit to any weight not exceeding 20 kg; parcels
from other Member States up to 20 kg must be delivered (in grams). -/
def parcelCeilingGrams : Nat := 20000

/-- Art. 3(5) first subparagraph: a national parcel limit is lawful if it is at least the
10 kg minimum and at most 20 kg. -/
def validParcelLimit (g : Nat) : Bool :=
  parcelLimitGrams ≤ g && g ≤ parcelCeilingGrams

/-- Arts. 3(4) and 3(5): the weight limits are ordered, 2 kg < 10 kg ≤ 20 kg. -/
theorem weight_limits_ordered :
    itemLimitGrams < parcelLimitGrams ∧ parcelLimitGrams ≤ parcelCeilingGrams := by decide

/-- Art. 3(4) and 3(5): whether a postal item falls within the universal service of a Member
State whose parcel limit is `limit` grams. -/
def withinUniversalService (limit : Nat) (i : PostalItem) : Bool :=
  match i.kind with
  | .parcel => i.grams ≤ limit
  | _ => i.grams ≤ itemLimitGrams

/-- Art. 3(5) second subparagraph: a parcel received from another Member State must be
delivered if it weighs up to 20 kg, whatever the national limit. -/
def mustDeliverIncoming (here : MemberState) (i : PostalItem) : Bool :=
  match i.origin with
  | some ms => i.kind == .parcel && ms != here && i.grams ≤ parcelCeilingGrams
  | none => false

/-- Art. 3(5): with a lawful national limit, every incoming intra-EU parcel within the
national universal service must also be delivered under the 20 kg rule. -/
theorem incoming_covers_national (here ms : MemberState) (limit : Nat)
    (hl : validParcelLimit limit = true) (i : PostalItem) (hk : i.kind = .parcel)
    (ho : i.origin = some ms) (hne : ms ≠ here)
    (hu : withinUniversalService limit i = true) : mustDeliverIncoming here i = true := by
  have h1 : i.grams ≤ limit := by simpa [withinUniversalService, hk] using hu
  have h2 : limit ≤ 20000 := by
    simp only [validParcelLimit, Bool.and_eq_true, decide_eq_true_eq] at hl
    exact hl.2
  simp [mustDeliverIncoming, ho, hk, hne, parcelCeilingGrams]
  exact decide_eq_true (by omega)

/-- Art. 3(5): raising the national parcel limit never removes a parcel from the universal
service (monotone in the limit). -/
theorem coverage_monotone_in_limit (a b : Nat) (hab : a ≤ b) (i : PostalItem)
    (h : withinUniversalService a i = true) : withinUniversalService b i = true := by
  cases hk : i.kind <;> simp [withinUniversalService, hk] at h ⊢ <;> omega

/-- Art. 3(7): the universal service covers national and cross-border items alike; coverage
does not depend on origin. -/
theorem coverage_ignores_origin (limit : Nat) (i : PostalItem) (o : Option MemberState) :
    withinUniversalService limit { i with origin := o } = withinUniversalService limit i := by
  unfold withinUniversalService
  rfl

/-- Art. 3(4) third indent: the universal service includes registered and insured items; an
item asking for either service is still within it if its weight is. -/
def includesSpecialService (limit : Nat) (i : PostalItem) : Bool :=
  withinUniversalService limit i && (i.registered || i.insured)

/-! ## Art. 4: designation of universal service providers -/

/-- Art. 4(2): one designation of a universal service provider. -/
structure Designation where
  /-- Parts of the national territory covered (regions numbered by the Member State). -/
  regions : List Nat
  notifiedToCommission : Bool
  transparentNonDiscriminatoryProportionate : Bool
  obligationsPublished : Bool
  periodicReview : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): the designations are lawful if together they cover every region of the
territory and each is notified, published, reviewed and on transparent, non-discriminatory and
proportionate conditions. -/
def designationsLawful (territory : List Nat) (ds : List Designation) : Bool :=
  territory.all (fun r => ds.any (fun d => d.regions.contains r))
  && ds.all (fun d => d.notifiedToCommission && d.transparentNonDiscriminatoryProportionate
      && d.obligationsPublished && d.periodicReview)

/-! ## Art. 7(1) with Directive 2008/6, Arts. 2 and 3: end of reserved areas -/

/-- Directive 2008/6, Art. 2(1): transposition deadline, 31 December 2010. -/
def fullMarketOpening : Date := ⟨2010, 12, 31⟩

/-- Directive 2008/6, Art. 3(1): postponement until 31 December 2012. -/
def postponedOpening : Date := ⟨2012, 12, 31⟩

/-- Directive 2008/6, Art. 3(2): deadline to notify the use of the postponement. -/
def postponementNotificationDeadline : Date := ⟨2008, 8, 27⟩

/-- Directive 2008/6, Art. 3(1): the eleven Member States allowed to postpone. -/
def mayPostpone : MemberState → Bool
  | .CZ | .GR | .CY | .LV | .LT | .LU | .HU | .MT | .PL | .RO | .SK => true
  | _ => false

/-- Directive 2008/6, Art. 3: the last day on which a Member State could keep a reserved area.
`notified` is the date on which it notified the Commission of the postponement, if any. -/
def lastReservedDay (ms : MemberState) (notified : Option Date) : Date :=
  match notified with
  | some d => if mayPostpone ms && d ≤ postponementNotificationDeadline then postponedOpening
      else fullMarketOpening
  | none => fullMarketOpening

/-- Art. 7(1) with Directive 2008/6, Arts. 2 and 3: whether exclusive or special rights
(a reserved area) may still be maintained on a date. -/
def reservedAreaPermitted (ms : MemberState) (notified : Option Date) (d : Date) : Bool :=
  d ≤ lastReservedDay ms notified

/-- Directive 2008/6, Art. 3(3): between 1 January 2011 and 31 December 2012 a Member State
that abolished its reserved area may refuse an Art. 9(2) authorisation to a universal service
provider that still enjoys a reserved area in another Member State. -/
def reciprocityRefusalPermitted (d : Date) (applicantHasReservedAreaElsewhere : Bool) : Bool :=
  applicantHasReservedAreaElsewhere && (⟨2011, 1, 1⟩ : Date) ≤ d && d ≤ postponedOpening

/-- Helper for Directive 2008/6, Art. 3: the last reserved day is never after
31 December 2012. -/
theorem lastReservedDay_le (ms : MemberState) (n : Option Date) :
    lastReservedDay ms n ≤ postponedOpening := by
  unfold lastReservedDay
  split
  · split <;> decide
  · decide

/-- Art. 7(1): from 1 January 2013 no Member State may keep a reserved area. -/
theorem no_reserved_area_after_2012 (ms : MemberState) (n : Option Date) (d : Date)
    (h : postponedOpening < d) : reservedAreaPermitted ms n d = false := by
  have h1 := lastReservedDay_le ms n
  simp only [reservedAreaPermitted, decide_eq_false_iff_not]
  show ¬ (d.toDays ≤ (lastReservedDay ms n).toDays)
  have h2 : postponedOpening.toDays < d.toDays := h
  have h3 : (lastReservedDay ms n).toDays ≤ postponedOpening.toDays := h1
  omega

/-- Art. 7(1): a Member State not listed in Directive 2008/6, Art. 3(1) lost its reserved area
after 31 December 2010, even if it notified a postponement. -/
theorem unlisted_opens_2010 (ms : MemberState) (h : mayPostpone ms = false) (n : Option Date) :
    lastReservedDay ms n = fullMarketOpening := by
  unfold lastReservedDay
  split
  · simp [h]
  · rfl

/-! ## Art. 7(3) to (5) and Annex I: net cost and compensation -/

/-- Annex I, Part B: the elements of the net cost calculation, in cents. -/
structure NetCostInputs where
  /-- Net cost of the designated provider operating with the universal service obligations. -/
  costWithUSO : Nat
  /-- Net cost of the same provider operating without them. -/
  costWithoutUSO : Nat
  /-- Intangible and market benefits of being designated. -/
  benefits : Nat
  deriving DecidableEq, Repr

/-- Annex I, Part B: net cost = cost with the obligations minus cost without them, taking
account of the benefits (floored at zero). -/
def NetCostInputs.netCost (n : NetCostInputs) : Nat :=
  n.costWithUSO - n.costWithoutUSO - n.benefits

/-- Art. 7(3)(a) and (b): the two compensation mechanisms. -/
inductive Compensation where
  | publicFunds
  | sharing (fund : Bool) (fundAdministeredIndependently : Bool)
  deriving DecidableEq, Repr

/-- Arts. 7(3) to (5): a compensation mechanism may be introduced only for a positive net
cost that the Member State determines to be an unfair financial burden; a sharing fund
(Art. 7(4)) must be administered by a body independent of the beneficiaries; decisions must be
transparent, non-discriminatory, proportionate and public (Art. 7(5)). -/
def compensationLawful (n : NetCostInputs) (unfairBurden : Bool) (m : Compensation)
    (transparentAndPublic : Bool) : Bool :=
  n.netCost > 0 && unfairBurden && transparentAndPublic &&
  match m with
  | .publicFunds => true
  | .sharing fund indep => !fund || indep

/-- Art. 7(3): any lawful compensation requires a positive net cost. -/
theorem compensation_needs_net_cost (n : NetCostInputs) (u : Bool) (m : Compensation)
    (t : Bool) (h : compensationLawful n u m t = true) : n.netCost > 0 := by
  simp [compensationLawful] at h
  exact h.1.1.1

/-- Annex I, Part B: more benefits never raise the net cost. -/
theorem netCost_antitone_benefits (n : NetCostInputs) (b : Nat) (hb : n.benefits ≤ b) :
    ({ n with benefits := b } : NetCostInputs).netCost ≤ n.netCost := by
  simp only [NetCostInputs.netCost]
  omega

/-! ## Art. 9: authorisations -/

/-- Art. 9: an authorisation granted to a postal service provider. -/
structure AuthorisationGrant where
  form : Authorisation
  /-- The services fall within the scope of the universal service. -/
  withinUniversalScope : Bool
  /-- The holder is a designated universal service provider (Art. 4). -/
  designatedUSP : Bool
  imposesUSO : Bool
  imposesFundContribution : Bool
  /-- Art. 9(2) third subparagraph first indent: the number of authorisations is limited. -/
  limitedInNumber : Bool
  /-- Art. 9(2) third subparagraph third and fourth indents. -/
  duplicatesGeneralLaw : Bool
  excessiveTechnicalConditions : Bool
  /-- Art. 9(3): transparent, non-discriminatory, proportionate and published in advance. -/
  proceduralPrinciples : Bool
  deriving DecidableEq, Repr

/-- Art. 9: lawfulness of an authorisation. Outside the universal service only general
authorisations (Art. 9(1)); universal service obligations only for designated providers
(Art. 9(2) second subparagraph); for any other provider, no limit in number, no cumulation of
obligations and fund contribution, no duplication and no excessive conditions (third
subparagraph); Art. 9(3) principles throughout. -/
def AuthorisationGrant.lawful (a : AuthorisationGrant) : Bool :=
  (a.withinUniversalScope || a.form == .general)
  && (!a.imposesUSO || a.designatedUSP)
  && (a.designatedUSP ||
      (!a.limitedInNumber && !(a.imposesUSO && a.imposesFundContribution)
        && !a.duplicatesGeneralLaw && !a.excessiveTechnicalConditions))
  && a.proceduralPrinciples

/-- Art. 9(2), alternative reading (see Assumptions): universal service obligations may also be
imposed on a non-designated provider, and only their cumulation with a fund contribution is
barred. -/
def AuthorisationGrant.lawfulAlt (a : AuthorisationGrant) : Bool :=
  (a.withinUniversalScope || a.form == .general)
  && (a.designatedUSP ||
      (!a.limitedInNumber && !(a.imposesUSO && a.imposesFundContribution)
        && !a.duplicatesGeneralLaw && !a.excessiveTechnicalConditions))
  && a.proceduralPrinciples

/-- Helper for Art. 9(2): the literal reading is stricter than the alternative one. -/
theorem lawful_implies_lawfulAlt (a : AuthorisationGrant) (h : a.lawful = true) :
    a.lawfulAlt = true := by
  cases a
  simp_all [AuthorisationGrant.lawful, AuthorisationGrant.lawfulAlt]

/-- Art. 9(1): outside the universal service an individual licence is never lawful. -/
theorem no_licence_outside_universal (a : AuthorisationGrant) (h : a.lawful = true)
    (hs : a.withinUniversalScope = false) : a.form = .general := by
  simp [AuthorisationGrant.lawful, hs] at h
  exact h.1.1.1

/-- Art. 9(2): a lawful authorisation of a non-designated provider is not limited in number. -/
theorem not_limited_for_competitors (a : AuthorisationGrant) (h : a.lawful = true)
    (hd : a.designatedUSP = false) : a.limitedInNumber = false := by
  cases a
  simp_all [AuthorisationGrant.lawful]

/-! ## Art. 12: tariff principles -/

/-- Art. 12, last indent, and C-340/13 bpost: the basis of a quantity discount. -/
inductive DiscountBasis where
  | perSender
  | aggregatedForConsolidator
  deriving DecidableEq, Repr

/-- Art. 12: a tariff for a universal service. -/
structure Tariff where
  affordable : Bool
  costOriented : Bool
  transparent : Bool
  nonDiscriminatory : Bool
  /-- Art. 12 second indent: the tariff is a uniform tariff. -/
  uniform : Bool := false
  /-- A public interest reason for the uniform tariff. -/
  publicInterest : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12, first to fourth indents: affordable, cost-oriented, transparent and
non-discriminatory; a uniform tariff only where needed for the public interest. -/
def Tariff.compliant (t : Tariff) : Bool :=
  t.affordable && t.costOriented && t.transparent && t.nonDiscriminatory
  && (!t.uniform || t.publicInterest)

/-- Art. 12, last indent: a special tariff (for businesses, bulk mailers or consolidators). -/
structure SpecialTariff where
  basis : DiscountBasis
  /-- Applies equally between third parties and to the USP's own equivalent services. -/
  equalBetweenThirdPartiesAndUSP : Bool
  /-- Also available to users posting under similar conditions. -/
  availableToSimilarUsers : Bool
  transparentConditions : Bool
  deriving DecidableEq, Repr

/-- Art. 12, last indent, as interpreted in C-340/13 bpost: the non-discrimination principle
does not preclude a system of quantity discounts per sender, so the model imposes no
requirement to aggregate the volumes of the senders whose items a consolidator brings. -/
def SpecialTariff.compliant (s : SpecialTariff) : Bool :=
  s.equalBetweenThirdPartiesAndUSP && s.availableToSimilarUsers && s.transparentConditions

/-- C-340/13 bpost: a per-sender quantity discount satisfying the other conditions of Art. 12
is compliant; no aggregation for consolidators is required. -/
theorem bpost_per_sender_allowed (s : SpecialTariff) (h : s.compliant = true) :
    ({ s with basis := .perSender } : SpecialTariff).compliant = true := by
  simpa [SpecialTariff.compliant] using h

/-! ## Arts. 16 to 18 and Annex II: quality of service -/

/-- Annex II: the D+3 objective, 85 % of items, in basis points. -/
def d3TargetBp : Nat := 8500

/-- Annex II: the D+5 objective, 97 % of items, in basis points. -/
def d5TargetBp : Nat := 9700

/-- Annex II: measured performance on one flow: items delivered by D+3, by D+5 (cumulative)
and items measured. -/
structure FlowResult where
  withinD3 : Nat
  withinD5 : Nat
  total : Nat
  deriving DecidableEq, Repr

/-- Annex II: both objectives met on a flow (share times 10 000 at least the target times the
total). -/
def FlowResult.meetsAnnexII (r : FlowResult) : Bool :=
  r.withinD3 * 10000 ≥ d3TargetBp * r.total && r.withinD5 * 10000 ≥ d5TargetBp * r.total

/-- Annex II: the standards must be met for the entirety of intra-Community traffic and for
each bilateral flow, except flows exempted by the NRA under Art. 18(2). -/
def standardsMet (aggregate : FlowResult)
    (flows : List ((MemberState × MemberState) × FlowResult))
    (exempted : List (MemberState × MemberState)) : Bool :=
  aggregate.meetsAnnexII && flows.all (fun f => exempted.contains f.1 || f.2.meetsAnnexII)

/-- Annex II: monotone in performance. More items on time (same total) never turns a
compliant flow into a non-compliant one. -/
theorem meets_monotone (r : FlowResult) (a b : Nat) (ha : r.withinD3 ≤ a) (hb : r.withinD5 ≤ b)
    (h : r.meetsAnnexII = true) :
    ({ withinD3 := a, withinD5 := b, total := r.total } : FlowResult).meetsAnnexII = true := by
  simp only [FlowResult.meetsAnnexII, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨Nat.le_trans h.1 (Nat.mul_le_mul_right _ ha),
    Nat.le_trans h.2 (Nat.mul_le_mul_right _ hb)⟩

/-- Annex II: a compliant flow reaches at least 85 % by D+3. -/
theorem meets_implies_d3 (r : FlowResult) (h : r.meetsAnnexII = true) :
    r.withinD3 * 10000 ≥ 8500 * r.total := by
  simp [FlowResult.meetsAnnexII, d3TargetBp] at h
  omega

/-- Annex II, counterexample: meeting D+3 does not imply meeting D+5 (90 % by D+3 and 96 % by
D+5 fails). -/
theorem d3_without_d5 :
    ({ withinD3 := 90, withinD5 := 96, total := 100 } : FlowResult).meetsAnnexII = false := by
  decide

/-- Annex II, counterexample: the aggregate can pass while one bilateral flow fails, and then
the standards are not met unless that flow is exempted under Art. 18(2). -/
theorem aggregate_not_enough :
    standardsMet ⟨900, 980, 1000⟩ [((.BE, .FR), ⟨80, 95, 100⟩)] [] = false
    ∧ standardsMet ⟨900, 980, 1000⟩ [((.BE, .FR), ⟨80, 95, 100⟩)] [(.BE, .FR)] = true := by
  decide

/-- Annex II, non-vacuity: exactly 85 % and 97 % meets the standards. -/
theorem boundary_meets :
    ({ withinD3 := 85, withinD5 := 97, total := 100 } : FlowResult).meetsAnnexII = true := by
  decide

/-- Art. 16, fourth subparagraph, and Art. 17, third subparagraph: independent performance
monitoring of the universal service provider. -/
structure Monitoring where
  /-- Carried out by an external body with no links to the universal service providers. -/
  externalIndependentBody : Bool
  /-- Months between two monitoring exercises. -/
  intervalMonths : Nat
  reportPublished : Bool
  deriving DecidableEq, Repr

/-- Art. 16, fourth subparagraph: at least once a year, by an independent external body, with
a report published at least once a year. -/
def Monitoring.compliant (m : Monitoring) : Bool :=
  m.externalIndependentBody && m.intervalMonths ≤ 12 && m.reportPublished

/-- Art. 17, first and second subparagraphs: national quality standards are compatible with
the cross-border ones and notified to the Commission. -/
def nationalStandardsCompliant (compatibleWithAnnexII notifiedToCommission : Bool) : Bool :=
  compatibleWithAnnexII && notifiedToCommission

/-! ## Art. 19: complaints -/

/-- Art. 19: a complaint by a user. -/
structure Complaint where
  /-- The provider offers a transparent, simple and inexpensive procedure (Art. 19(1)). -/
  procedureAvailable : Bool
  /-- The provider operates within the scope of the universal service (Art. 19(2)). -/
  providerInUniversalScope : Bool
  satisfactorilyResolved : Bool
  deriving DecidableEq, Repr

/-- Art. 19(2) first subparagraph: the user may bring the case before the competent national
authority when a complaint to a provider within the scope of the universal service was not
satisfactorily resolved. -/
def Complaint.mayReferToAuthority (c : Complaint) : Bool :=
  c.providerInUniversalScope && !c.satisfactorilyResolved

/-- Art. 19(1): every postal service provider, not only the universal service provider, must
offer a complaint procedure. -/
def Complaint.providerCompliant (c : Complaint) : Bool := c.procedureAvailable

/-! ## Art. 22: national regulatory authority -/

/-- Art. 22: the national regulatory authority and its setting. -/
structure NRA where
  legallySeparate : Bool
  operationallyIndependent : Bool
  /-- The Member State retains ownership or control of a postal service provider. -/
  stateOwnsOperator : Bool
  structuralSeparation : Bool
  /-- Art. 22(3): an appeal body independent of the parties. -/
  independentAppealBody : Bool
  deriving DecidableEq, Repr

/-- Art. 22(1) and (3): legally separate from and operationally independent of the operators,
structural separation where the State owns or controls an operator, independent appeal. -/
def NRA.compliant (n : NRA) : Bool :=
  n.legallySeparate && n.operationallyIndependent
  && (!n.stateOwnsOperator || n.structuralSeparation) && n.independentAppealBody

/-- Art. 22(3): pending appeal the NRA decision stands unless the appeal body decides
otherwise. -/
def decisionInEffectPendingAppeal (appealBodySuspends : Bool) : Bool := !appealBodySuspends

/-- Art. 22(1): a State-owned operator requires structural separation. -/
theorem state_owner_needs_separation (n : NRA) (h : n.compliant = true)
    (ho : n.stateOwnsOperator = true) : n.structuralSeparation = true := by
  simp [NRA.compliant, ho] at h
  exact h.1.2

/-- Art. 28 of 31997L0067: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art28Addressees : List String := ["Member States"]

end EuLaw.Postal.PostalServices

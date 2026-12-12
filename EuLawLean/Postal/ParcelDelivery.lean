import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Postal.PostalServices

/-!
# Regulation (EU) 2018/644: cross-border parcel delivery services

Source: Regulation (EU) 2018/644 of the European Parliament and of the Council of 18 April 2018
on cross-border parcel delivery services, OJ L 112, 2.5.2018, p. 19, ELI
<http://data.europa.eu/eli/reg/2018/644/oj>, in the CELLAR version 32018R0644 (the original
text). CELLAR records no amending act and no corrigendum (checked 11 December 2026), so the
original text is the law in force.

The Regulation supplements Directive 97/67/EC (Art. 1), whose definitions apply (Art. 2); the
Directive is modelled in `EuLawLean.Postal.PostalServices`, from which this module reuses
`ItemKind` and `PostalItem`.

Implementing Regulation (EU) 2018/1263, named by the maintainer as the act establishing the
forms under Art. 4(4), was not read in this run and is not modelled. Pending proposals were not checked
against their text; none is modelled.

## Checked figures and rules

* Art. 2(1): a parcel is a postal item containing goods, other than an item of correspondence,
  of at most 31,5 kg.
* Art. 2(3): a parcel delivery service provider is any undertaking providing parcel delivery
  services, except an undertaking established in one Member State alone which only provides
  domestic delivery as part of its own sales contracts and personally delivers the goods sold.
  C-345/24 (18 December 2025), operative part, point 1: the information duties apply to every
  provider, domestic or cross-border, save a specific exclusion (paras. 39, 41 and 48).
* Art. 3: minimum harmonisation; additional national measures must be necessary,
  proportionate and compatible with Union law.
* Art. 4(1): identity, service characteristics and general terms and conditions; Art. 4(2):
  changes within 30 days; Art. 4(3): by 30 June each year, turnover and parcels (domestic,
  incoming, outgoing), persons working (by employment status), subcontractors, and, where
  available, the price list applicable on 1 January; both "unless the NRA has already
  requested and received it".
* Art. 4(4): the form, by an implementing act adopted by 23 September 2018.
* Art. 4(5): additional requirements only if necessary and proportionate. C-345/24, operative
  part, point 2: requirements on customer conditions, contracts with contributors and workers'
  conditions are not precluded if they enable the NRA's tasks, are necessary and proportionate
  (para. 69: Art. 4(3)(d) covers only information the provider actually holds).
* Art. 4(6): exemption for providers with on average fewer than 50 persons over the previous
  calendar year in their Member State of establishment, unless established in more than one
  Member State; the NRA may count the subcontractors' persons.
* Art. 4(7): the NRA may nonetheless request the information from providers with on average
  25 to 49 persons, where the Member State's specificities so require and it is necessary and
  proportionate.
* Art. 5(1): cross-border providers not excluded by Art. 4(6) and (7) send the NRA by 31 January
  the public list of tariffs applicable on 1 January for the Annex items; Art. 5(2): NRA to the
  Commission by 28 February, Commission publication by 31 March.
* Art. 6: identification of the USO provider's cross-border tariffs; assessment with the
  mandatory elements of Art. 6(2)(a) to (d) and the optional ones of Art. 6(3); evidence within
  one month of the request (Art. 6(6)); assessment to the Commission by 30 June (Art. 6(7));
  publication within one month of receipt (Art. 6(8)).
* Art. 7: pre-contractual information by traders on cross-border delivery options, charges and
  complaints handling policies.
* Art. 8: effective, proportionate and dissuasive penalties, notified by 23 November 2019.
* Art. 11: evaluation report by 23 May 2020 and every three years thereafter.
* Art. 13: entry into force on the twentieth day after publication (22 May 2018), application
  from 22 May 2018, Art. 8 from 23 November 2019.
* Annex: fifteen items (standard, registered and track and trace letters of 500 g, 1 kg and
  2 kg; standard and track and trace parcels of 1 kg, 2 kg and 5 kg); letter size: length,
  width and thickness together at most 900 mm, greatest dimension at most 600 mm, smallest
  above 20 mm; single-piece tariffs without special discounts, net of VAT, delivered to the
  addressee's premises, the least expensive where several items qualify.

Not modelled: Art. 1 (subject matter), Art. 6(4) (Commission guidelines), Art. 9
(confidentiality), Art. 10 (without prejudice clause), Art. 12 (committee procedure), the
contents of Art. 11(a) to (d), and Annex criterion (b) on the size of parcels.

## Assumptions

* Weights are in grams, sizes in millimetres, tariffs in cents net of VAT.
* "Containing goods" (Art. 2(1)) is taken to hold for every postal item that is not an item of
  correspondence.
* The average number of persons (Art. 4(6) and (7)) is a whole number, rounded down. Then
  "fewer than 50" is `< 50` and "between 25 and 49" is `25 ≤ n ≤ 49`, which together read
  Art. 4(7) as covering every average from 25 inclusive to 50 exclusive.
* Art. 4(7) refers to the persons the provider "employed"; the model applies it to the
  provider's own persons, without the subcontractors that the NRA may count under Art. 4(6).
* Art. 4(6) turns on head-count and establishment in several Member States only, not on
  cross-border activity: a small single-State provider with cross-border services is exempt.
* Art. 5(1), "other than those excluded by Article 4(6) and (7)", is read as: excluded are the
  providers exempt under Art. 4(6) that the NRA has not validly reached under Art. 4(7). A
  provider reached under Art. 4(7) is therefore also subject to Art. 5 (recital 20 mentions the
  lower threshold of 25 persons "in order to increase the transparency of the cross-border
  tariffs").
* The fixed dates of Arts. 4(3), 5 and 6(7) are calendar dates, not periods, so Art. 3(4) of
  Regulation 1182/71 does not move them; the periods of Arts. 4(2), 6(6) and 6(8) are computed
  with Regulation 1182/71 (`periodEnd`).
* An Annex tariff is declared by the provider for one Annex item; a provider offering several
  products for the same item reports the least expensive qualifying one (Annex, note (***)).
* The qualitative duties of Arts. 3, 4(5), 4(7), 6, 7 and 8 are Boolean inputs.
-/

namespace EuLaw.Postal.ParcelDelivery

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 13: entry into force and application -/

/-- Art. 13: publication in OJ L 112 of 2 May 2018. -/
def published : Date := ⟨2018, 5, 2⟩

/-- Art. 13, second paragraph: the Regulation applies from 22 May 2018. -/
def applicationDate : Date := ⟨2018, 5, 22⟩

/-- Art. 13, second paragraph: Art. 8 applies from 23 November 2019. -/
def art8ApplicationDate : Date := ⟨2019, 11, 23⟩

/-- Art. 13, first paragraph: entry into force on the twentieth day following publication,
which is the application date of the second paragraph. -/
theorem entryIntoForce_eq_application :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)
      = applicationDate := by
  decide

/-- Art. 13, second paragraph: whether article `art` applies on day `d`. -/
def applies (art : Nat) (d : Date) : Bool :=
  if art = 8 then decide (art8ApplicationDate ≤ d) else decide (applicationDate ≤ d)

/-! ## Art. 2: definitions -/

/-- Art. 2(1): the maximum weight of a parcel, 31,5 kg, in grams. -/
def parcelMaxGrams : Nat := 31500

/-- Art. 2(1): a parcel is a postal item other than an item of correspondence, of at most
31,5 kg (inclusive). -/
def isParcel (i : PostalServices.PostalItem) : Bool :=
  !i.kind.isCorrespondence && decide (i.grams ≤ parcelMaxGrams)

/-- Art. 2(3), Art. 4(6) and Art. 5(1): an undertaking delivering parcels, with the facts that
decide its status. -/
structure Undertaking where
  /-- Art. 2(2): it provides clearance, sorting, transport or distribution of parcels. -/
  providesParcelServices : Bool
  /-- Art. 2(3) and 4(6): number of Member States in which it is established. -/
  statesOfEstablishment : Nat := 1
  /-- Art. 5(1): it provides cross-border parcel delivery services. -/
  crossBorder : Bool := false
  /-- Art. 2(3): it only delivers, personally, goods it sold itself under the sales contract. -/
  ownSalesOnly : Bool := false
  /-- Art. 4(6): average persons working for it over the previous calendar year in the Member
  State of establishment and involved in parcel delivery (rounded down). -/
  averagePersons : Nat
  /-- Art. 4(6), second sentence: the same for its subcontractors (Art. 2(4): undertakings
  clearing, sorting, transporting or distributing parcels for the provider). -/
  subcontractorPersons : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 2(3): a parcel delivery service provider, save the exception for undertakings
established in one Member State alone that only deliver domestically, personally, the goods
they sold. -/
def Undertaking.isProvider (u : Undertaking) : Bool :=
  u.providesParcelServices && !(decide (u.statesOfEstablishment ≤ 1) && !u.crossBorder && u.ownSalesOnly)

/-- Art. 2(3) as interpreted in C-345/24, operative part, point 1, and para. 39: a purely
domestic undertaking that delivers goods sold by third parties is a provider. -/
theorem domestic_third_party_is_provider (u : Undertaking) (h1 : u.providesParcelServices = true)
    (h2 : u.ownSalesOnly = false) : u.isProvider = true := by
  simp [Undertaking.isProvider, h1, h2]

/-- Art. 2(3): the exception is limited to undertakings established in one Member State alone. -/
theorem multi_state_is_provider (u : Undertaking) (h1 : u.providesParcelServices = true)
    (h2 : 2 ≤ u.statesOfEstablishment) : u.isProvider = true := by
  have : ¬ u.statesOfEstablishment ≤ 1 := by omega
  simp [Undertaking.isProvider, h1, this]

/-! ## Art. 3: minimum harmonisation -/

/-- Art. 3: an additional national measure. -/
structure NationalMeasure where
  necessary : Bool
  proportionate : Bool
  compatibleWithUnionLaw : Bool
  deriving DecidableEq, Repr

/-- Art. 3: additional national measures are allowed if necessary, proportionate and
compatible with Union law. -/
def NationalMeasure.permitted (m : NationalMeasure) : Bool :=
  m.necessary && m.proportionate && m.compatibleWithUnionLaw

/-! ## Art. 4: provision of information -/

/-- Art. 4(6) and (7): the choices of the national regulatory authority. -/
structure NRAPolicy where
  /-- Art. 4(6), second sentence: subcontractors' persons count towards the threshold. -/
  includeSubcontractors : Bool := false
  /-- Art. 4(7): the NRA requested the information from a provider below the threshold. -/
  smallProviderRequest : Bool := false
  /-- Art. 4(7): the specificities of the Member State so require, and the request is
  necessary and proportionate. -/
  smallProviderRequestJustified : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(6): the threshold of 50 persons. -/
def personsThreshold : Nat := 50

/-- Art. 4(7): the lower bound of 25 persons. -/
def lowerThreshold : Nat := 25

/-- Art. 4(6): the head-count compared with the threshold, with the subcontractors' persons
if the NRA so decides. -/
def headcount (p : NRAPolicy) (u : Undertaking) : Nat :=
  u.averagePersons + (if p.includeSubcontractors then u.subcontractorPersons else 0)

/-- Art. 4(6): exempt from Art. 4(1) to (5): fewer than 50 persons, and established in one
Member State only. -/
def exemptArt4_6 (p : NRAPolicy) (u : Undertaking) : Bool :=
  decide (u.statesOfEstablishment ≤ 1) && decide (headcount p u < personsThreshold)

/-- Art. 4(7): the NRA validly reaches a provider employing on average 25 to 49 persons. -/
def reachedArt4_7 (p : NRAPolicy) (u : Undertaking) : Bool :=
  p.smallProviderRequest && p.smallProviderRequestJustified
    && decide (lowerThreshold ≤ u.averagePersons) && decide (u.averagePersons ≤ 49)

/-- Art. 4(1) to (5), (6) and (7): the provider is bound by the information duties. -/
def subjectToArt4 (p : NRAPolicy) (u : Undertaking) : Bool :=
  u.isProvider && (!exemptArt4_6 p u || reachedArt4_7 p u)

/-- Art. 4(6): an undertaking established in more than one Member State is never exempt,
whatever its size. -/
theorem multi_state_never_exempt (p : NRAPolicy) (u : Undertaking)
    (h : 2 ≤ u.statesOfEstablishment) : exemptArt4_6 p u = false := by
  have : ¬ u.statesOfEstablishment ≤ 1 := by omega
  simp [exemptArt4_6, this]

/-- Art. 4(6): the exemption is antitone in the head-count: a provider with fewer persons
than an exempt one is exempt as well. -/
theorem exempt_antitone (p : NRAPolicy) (u : Undertaking) (n : Nat) (hn : n ≤ u.averagePersons)
    (h : exemptArt4_6 p u = true) : exemptArt4_6 p { u with averagePersons := n } = true := by
  by_cases hc : p.includeSubcontractors = true <;>
    simp [exemptArt4_6, headcount, personsThreshold, hc] at h ⊢ <;> omega

/-- Art. 4(6), second sentence: counting the subcontractors can only remove the exemption. -/
theorem subcontractors_narrow_exemption (p : NRAPolicy) (u : Undertaking)
    (h : exemptArt4_6 { p with includeSubcontractors := true } u = true) :
    exemptArt4_6 p u = true := by
  by_cases hc : p.includeSubcontractors = true <;>
    simp [exemptArt4_6, headcount, personsThreshold, hc] at h ⊢ <;> omega

/-- Art. 4(7): only providers with on average 25 to 49 persons can be reached. -/
theorem reached_band (p : NRAPolicy) (u : Undertaking) (h : reachedArt4_7 p u = true) :
    25 ≤ u.averagePersons ∧ u.averagePersons ≤ 49 := by
  simp only [reachedArt4_7, Bool.and_eq_true] at h
  exact ⟨of_decide_eq_true h.1.2, of_decide_eq_true h.2⟩

/-- Art. 4(6) and (7): every provider with 50 or more persons of its own is bound. -/
theorem large_provider_bound (p : NRAPolicy) (u : Undertaking) (hp : u.isProvider = true)
    (h : 50 ≤ u.averagePersons) : subjectToArt4 p u = true := by
  have : exemptArt4_6 p u = false := by
    by_cases hc : p.includeSubcontractors = true <;>
      simp [exemptArt4_6, headcount, personsThreshold, hc] <;> omega
  simp [subjectToArt4, hp, this]

/-- Art. 4(1): the information to submit once. -/
inductive Art4_1Item where
  /-- Art. 4(1)(a): name, legal status and form, registration and VAT numbers, address and
  contact person. -/
  | identity
  /-- Art. 4(1)(b): characteristics of the parcel delivery services offered. -/
  | serviceCharacteristics
  /-- Art. 4(1)(c): general terms and conditions, complaints procedures, liability limits. -/
  | termsAndConditions
  deriving DecidableEq, Repr

/-- Art. 4(3): the information to submit every year. -/
inductive Art4_3Item where
  /-- Art. 4(3)(a): annual turnover, domestic, incoming and outgoing. -/
  | turnover
  /-- Art. 4(3)(b): persons working, by employment status. -/
  | persons
  /-- Art. 4(3)(c): parcels handled, domestic, incoming and outgoing. -/
  | parcels
  /-- Art. 4(3)(d): subcontractors and the information held on their services. -/
  | subcontractors
  /-- Art. 4(3)(e): any publicly accessible price list applicable on 1 January. -/
  | priceList
  deriving DecidableEq, Repr

/-- Art. 4(1): all three items are due, except those the NRA has already requested and
received. -/
def dueArt4_1 (received : List Art4_1Item) : List Art4_1Item :=
  [.identity, .serviceCharacteristics, .termsAndConditions].filter (fun i => !received.contains i)

/-- Art. 4(3): the annual items due, the price list only "where available", except those the
NRA has already requested and received. -/
def dueArt4_3 (priceListAvailable : Bool) (received : List Art4_3Item) : List Art4_3Item :=
  [.turnover, .persons, .parcels, .subcontractors, .priceList].filter
    (fun i => (i != .priceList || priceListAvailable) && !received.contains i)

/-- Art. 4(3)(a) and (c): a breakdown into domestic, incoming and outgoing cross-border. -/
structure Breakdown where
  domestic : Nat
  incoming : Nat
  outgoing : Nat
  deriving DecidableEq, Repr

/-- Art. 4(3)(a) and (c): the total of a breakdown. -/
def Breakdown.total (b : Breakdown) : Nat := b.domestic + b.incoming + b.outgoing

/-- Art. 4(3)(b): persons by employment status. -/
structure PersonsBreakdown where
  fullTime : Nat
  partTime : Nat
  temporary : Nat
  selfEmployed : Nat
  deriving DecidableEq, Repr

/-- Art. 4(3)(b): the total of the persons breakdown. -/
def PersonsBreakdown.total (b : PersonsBreakdown) : Nat :=
  b.fullTime + b.partTime + b.temporary + b.selfEmployed

/-- Art. 4(3): an annual submission, with the items it contains. -/
structure AnnualSubmission where
  /-- Art. 4(3): the calendar year of submission; the figures concern the previous year. -/
  year : Nat
  /-- Art. 4(3): date of submission. -/
  submitted : Date
  /-- Art. 4(3): the items contained. -/
  items : List Art4_3Item
  deriving Repr

/-- Art. 4(3): the deadline of 30 June of the calendar year. -/
def annualDeadline (y : Nat) : Date := ⟨y, 6, 30⟩

/-- Art. 4(3): the submission is timely and contains every item due. -/
def AnnualSubmission.compliant (s : AnnualSubmission) (priceListAvailable : Bool)
    (received : List Art4_3Item) : Bool :=
  decide (s.submitted ≤ annualDeadline s.year)
    && (dueArt4_3 priceListAvailable received).all (fun i => s.items.contains i)

/-- Art. 4(3)(e): without an available price list, the price list is never due. -/
theorem priceList_not_due (received : List Art4_3Item) :
    Art4_3Item.priceList ∉ dueArt4_3 false received := by
  simp [dueArt4_3]

/-- Art. 4(2): the last day to inform the NRA of a change, 30 days after it, by Regulation
1182/71. -/
def changeDeadline (hol : List Date) (change : Date) : Nat :=
  periodEnd hol change (.days 30)

/-- Art. 4(2): the deadline is at least 30 days after the change. -/
theorem changeDeadline_ge (hol : List Date) (change : Date) :
    change.toDays + 30 ≤ changeDeadline hol change :=
  days_le_periodEnd hol change 30

/-- Art. 4(4): the deadline for the implementing act establishing the form. -/
def formDeadline : Date := ⟨2018, 9, 23⟩

/-- Art. 4(5) and C-345/24, operative part, point 2: the subject of an additional
information requirement. -/
inductive AdditionalTopic where
  /-- Conditions applied to different types of customers. -/
  | customerConditions
  /-- Contracts with undertakings contributing to the service. -/
  | contractsWithContributors
  /-- Economic conditions and legal protection of workers. -/
  | workerConditions
  /-- Any other topic. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(5): an additional information requirement imposed by the NRA. -/
structure AdditionalRequirement where
  topic : AdditionalTopic
  /-- C-345/24, point 2: it enables the performance of the NRA's tasks. -/
  enablesTasks : Bool
  necessary : Bool
  /-- No undue burden on the providers. -/
  proportionate : Bool
  deriving DecidableEq, Repr

/-- Art. 4(5) as interpreted in C-345/24, operative part, point 2: lawful if it enables the
NRA's tasks, is necessary and is proportionate. -/
def AdditionalRequirement.lawful (r : AdditionalRequirement) : Bool :=
  r.enablesTasks && r.necessary && r.proportionate

/-- Art. 4(5) and C-345/24, point 2: no topic (workers' conditions included) is excluded as
such; lawfulness depends only on the three conditions. -/
theorem lawful_topic_independent (r : AdditionalRequirement) (t : AdditionalTopic) :
    ({ r with topic := t } : AdditionalRequirement).lawful = r.lawful := rfl

/-! ## Art. 5: transparency of cross-border tariffs -/

/-- Art. 5(1): cross-border providers not excluded by Art. 4(6) and (7) (see Assumptions). -/
def subjectToArt5 (p : NRAPolicy) (u : Undertaking) : Bool :=
  u.crossBorder && subjectToArt4 p u

/-- Art. 5(1): every provider bound by Art. 5 is bound by Art. 4. -/
theorem art5_implies_art4 (p : NRAPolicy) (u : Undertaking) (h : subjectToArt5 p u = true) :
    subjectToArt4 p u = true := by
  simp only [subjectToArt5, Bool.and_eq_true] at h
  exact h.2

/-- Art. 5(1) and C-345/24, para. 48: a provider without cross-border services is never
bound by Art. 5. -/
theorem domestic_not_art5 (p : NRAPolicy) (u : Undertaking) (h : u.crossBorder = false) :
    subjectToArt5 p u = false := by
  simp [subjectToArt5, h]

/-- Art. 4 and Art. 5(1), counterexample: Art. 4 does not imply Art. 5; a domestic courier
with 300 persons is bound by the first only (C-345/24, operative part, point 1). -/
theorem art4_not_implies_art5 :
    subjectToArt4 {} { providesParcelServices := true, averagePersons := 300 } = true ∧
    subjectToArt5 {} { providesParcelServices := true, averagePersons := 300 } = false := by
  decide

/-- Art. 4(6), counterexample: a cross-border provider with 30 persons established in one
Member State, not reached under Art. 4(7), is outside both Art. 4 and Art. 5. -/
theorem small_cross_border_outside :
    subjectToArt4 {} { providesParcelServices := true, crossBorder := true, averagePersons := 30 }
      = false ∧
    subjectToArt5 {} { providesParcelServices := true, crossBorder := true, averagePersons := 30 }
      = false := by
  decide

/-- Art. 4(6), (7) and Art. 5(1), non-vacuity witness for the reading in the Assumptions: a
provider exempt under Art. 4(6) but validly reached under Art. 4(7) is subject to Art. 5. -/
theorem reached_small_provider_in_art5 :
    exemptArt4_6 {} { providesParcelServices := true, crossBorder := true, averagePersons := 30 }
      = true ∧
    subjectToArt5 { smallProviderRequest := true, smallProviderRequestJustified := true }
      { providesParcelServices := true, crossBorder := true, averagePersons := 30 } = true := by
  decide

/-- Art. 5(1): the tariffs applicable on 1 January. -/
def tariffReferenceDate (y : Nat) : Date := ⟨y, 1, 1⟩

/-- Art. 5(1): provider to NRA by 31 January. -/
def providerTariffDeadline (y : Nat) : Date := ⟨y, 1, 31⟩

/-- Art. 5(2): NRA to the Commission by 28 February. -/
def nraTariffDeadline (y : Nat) : Date := ⟨y, 2, 28⟩

/-- Art. 5(2): publication by the Commission by 31 March. -/
def commissionPublicationDeadline (y : Nat) : Date := ⟨y, 3, 31⟩

/-- Art. 6(7): NRA assessment to the Commission by 30 June. -/
def assessmentDeadline (y : Nat) : Date := ⟨y, 6, 30⟩

/-- Art. 4(3) and 6(7): the annual information and the tariff assessment share the 30 June
deadline. -/
theorem annual_and_assessment_same_day (y : Nat) : annualDeadline y = assessmentDeadline y := rfl

/-- Helper for Arts. 5 and 6: two valid dates of the same year are ordered by month and day. -/
theorem same_year_lt {y m₁ d₁ m₂ d₂ : Nat} (h1 : (⟨y, m₁, d₁⟩ : Date).Valid)
    (h2 : (⟨y, m₂, d₂⟩ : Date).Valid) (h : m₁ * 100 + d₁ < m₂ * 100 + d₂) :
    (⟨y, m₁, d₁⟩ : Date) < ⟨y, m₂, d₂⟩ :=
  Date.toDays_lt_of_key_lt h1 h2 (by simp only [Date.key]; omega)

/-- Helper for Arts. 5 and 6: validity of a fixed day in any year from year 1. -/
theorem fixed_valid {y m d : Nat} (hy : 1 ≤ y) (hm1 : 1 ≤ m) (hm : m ≤ 12) (hd1 : 1 ≤ d)
    (hd : d ≤ daysInMonth y m) : (⟨y, m, d⟩ : Date).Valid :=
  ⟨hy, hm1, hm, hd1, hd⟩

/-- Arts. 5 and 6(7): in every year the steps of the tariff cycle are in order: reference
date, provider deadline, NRA deadline, Commission publication, assessment. -/
theorem tariff_cycle_ordered (y : Nat) (hy : 1 ≤ y) :
    tariffReferenceDate y < providerTariffDeadline y ∧
    providerTariffDeadline y < nraTariffDeadline y ∧
    nraTariffDeadline y < commissionPublicationDeadline y ∧
    commissionPublicationDeadline y < assessmentDeadline y := by
  have v1 : (⟨y, 1, 1⟩ : Date).Valid :=
    fixed_valid hy (by decide) (by decide) (by decide) (by unfold daysInMonth; simp)
  have v2 : (⟨y, 1, 31⟩ : Date).Valid :=
    fixed_valid hy (by decide) (by decide) (by decide) (by unfold daysInMonth; simp)
  have v3 : (⟨y, 2, 28⟩ : Date).Valid :=
    fixed_valid hy (by decide) (by decide) (by decide)
      (by unfold daysInMonth; by_cases hl : isLeapYear y <;> simp [hl])
  have v4 : (⟨y, 3, 31⟩ : Date).Valid :=
    fixed_valid hy (by decide) (by decide) (by decide) (by unfold daysInMonth; simp)
  have v5 : (⟨y, 6, 30⟩ : Date).Valid :=
    fixed_valid hy (by decide) (by decide) (by decide) (by unfold daysInMonth; simp)
  exact ⟨same_year_lt v1 v2 (by decide), same_year_lt v2 v3 (by decide),
    same_year_lt v3 v4 (by decide), same_year_lt v4 v5 (by decide)⟩

/-! ## Annex: the items covered by Arts. 5 and 6 -/

/-- Annex, points (a) to (o): the five product types. -/
inductive Format where
  | standardLetter
  | registeredLetter
  | trackAndTraceLetter
  | standardParcel
  | trackAndTraceParcel
  deriving DecidableEq, Repr

/-- Annex, criterion (a): points (a) to (i) are letter mail products. -/
def Format.isLetterMail : Format → Bool
  | .standardLetter | .registeredLetter | .trackAndTraceLetter => true
  | _ => false

/-- Annex: an item, a product type and a weight in grams, domestic and intra-Union. -/
structure AnnexItem where
  format : Format
  grams : Nat
  deriving DecidableEq, Repr

/-- Annex, points (a) to (o): the fifteen items. -/
def annexItems : List AnnexItem :=
  [⟨.standardLetter, 500⟩, ⟨.standardLetter, 1000⟩, ⟨.standardLetter, 2000⟩,
   ⟨.registeredLetter, 500⟩, ⟨.registeredLetter, 1000⟩, ⟨.registeredLetter, 2000⟩,
   ⟨.trackAndTraceLetter, 500⟩, ⟨.trackAndTraceLetter, 1000⟩, ⟨.trackAndTraceLetter, 2000⟩,
   ⟨.standardParcel, 1000⟩, ⟨.standardParcel, 2000⟩, ⟨.standardParcel, 5000⟩,
   ⟨.trackAndTraceParcel, 1000⟩, ⟨.trackAndTraceParcel, 2000⟩, ⟨.trackAndTraceParcel, 5000⟩]

/-- Annex: fifteen items, nine letter mail products and six parcels. -/
theorem annexItems_count :
    annexItems.length = 15 ∧ (annexItems.filter (·.format.isLetterMail)).length = 9 := by
  decide

/-- Annex: every item weighs at most 5 kg, well within the 31,5 kg of Art. 2(1). -/
theorem annexItems_within_parcel_limit :
    annexItems.all (fun i => decide (i.grams ≤ parcelMaxGrams)) = true := by
  decide

/-- Annex, criterion (a): dimensions in millimetres. -/
structure Dimensions where
  length : Nat
  width : Nat
  thickness : Nat
  deriving DecidableEq, Repr

/-- Annex, criterion (a): the greatest dimension. -/
def Dimensions.greatest (d : Dimensions) : Nat := max (max d.length d.width) d.thickness

/-- Annex, criterion (a): the smallest dimension. -/
def Dimensions.smallest (d : Dimensions) : Nat := min (min d.length d.width) d.thickness

/-- Annex, criterion (a): letter mail size limits: sum at most 900 mm, greatest dimension at
most 600 mm, smallest dimension above 20 mm. -/
def Dimensions.letterSizeOk (d : Dimensions) : Bool :=
  decide (d.length + d.width + d.thickness ≤ 900) && decide (d.greatest ≤ 600)
    && decide (20 < d.smallest)

/-- Annex: a product offered by the provider for an Annex item. -/
structure Offer where
  item : AnnexItem
  /-- Annex, note (**): the tariff net of VAT, in cents. -/
  netCents : Nat
  /-- Annex, note (*): single-piece tariff. -/
  singlePiece : Bool := true
  /-- Annex, note (*): volume or other special discount. -/
  specialDiscount : Bool := false
  /-- Annex, note (****): delivered to the addressee's home or premises, or other premises
  requested at no extra charge. -/
  deliveredToAddressee : Bool := true
  dims : Dimensions
  deriving DecidableEq, Repr

/-- Annex, criterion (a) and notes (*) and (****): the offer qualifies for the item. -/
def Offer.qualifies (item : AnnexItem) (o : Offer) : Bool :=
  o.item == item && o.singlePiece && !o.specialDiscount && o.deliveredToAddressee
    && (!item.format.isLetterMail || o.dims.letterSizeOk)

/-- Annex, note (***): the least of a list of tariffs. -/
def cheapest : List Nat → Option Nat
  | [] => none
  | n :: ns =>
    match cheapest ns with
    | none => some n
    | some m => some (min n m)

/-- Annex, note (***): the tariff to report for an item: the least expensive qualifying offer. -/
def reportedTariff (item : AnnexItem) (os : List Offer) : Option Nat :=
  cheapest ((os.filter (Offer.qualifies item)).map (·.netCents))

/-- Helper for the Annex, note (***): the least is at most every element. -/
theorem cheapest_le : ∀ (ns : List Nat) (n : Nat), n ∈ ns → ∃ m, cheapest ns = some m ∧ m ≤ n
  | [], n, h => by simp at h
  | k :: ks, n, h => by
    simp only [List.mem_cons] at h
    simp only [cheapest]
    cases hc : cheapest ks with
    | none =>
      rcases h with h | h
      · exact ⟨k, rfl, by omega⟩
      · obtain ⟨m, hm, _⟩ := cheapest_le ks n h
        rw [hc] at hm; cases hm
    | some m =>
      rcases h with h | h
      · exact ⟨min k m, rfl, by omega⟩
      · obtain ⟨m', hm', hle⟩ := cheapest_le ks n h
        rw [hc] at hm'
        cases hm'
        exact ⟨min k m, rfl, by omega⟩

/-- Helper for the Annex, note (***): the least is one of the elements. -/
theorem cheapest_mem : ∀ (ns : List Nat) (m : Nat), cheapest ns = some m → m ∈ ns
  | [], m, h => by simp [cheapest] at h
  | k :: ks, m, h => by
    simp only [cheapest] at h
    cases hc : cheapest ks with
    | none =>
      rw [hc] at h
      cases h
      exact List.mem_cons_self
    | some m' =>
      rw [hc] at h
      cases h
      have := cheapest_mem ks m' hc
      by_cases hle : k ≤ m'
      · rw [Nat.min_eq_left hle]; exact List.mem_cons_self
      · rw [Nat.min_eq_right (by omega)]; exact List.mem_cons_of_mem _ this

/-- Annex, note (***): the reported tariff is at most the tariff of every qualifying offer. -/
theorem reported_le (item : AnnexItem) (os : List Offer) (o : Offer) (ho : o ∈ os)
    (hq : o.qualifies item = true) : ∃ m, reportedTariff item os = some m ∧ m ≤ o.netCents :=
  cheapest_le _ _ (List.mem_map.2 ⟨o, List.mem_filter.2 ⟨ho, hq⟩, rfl⟩)

/-- Annex, note (***): the reported tariff is the tariff of an actual qualifying offer. -/
theorem reported_is_offered (item : AnnexItem) (os : List Offer) (m : Nat)
    (h : reportedTariff item os = some m) :
    ∃ o, o ∈ os ∧ o.qualifies item = true ∧ o.netCents = m := by
  have hm := cheapest_mem _ _ h
  obtain ⟨o, ho, he⟩ := List.mem_map.1 hm
  obtain ⟨ho1, ho2⟩ := List.mem_filter.1 ho
  exact ⟨o, ho1, ho2, he⟩

/-! ## Art. 6: assessment of cross-border single-piece parcel tariffs -/

/-- Art. 6(1): the facts that make a cross-border tariff one the NRA identifies. -/
structure Identification where
  /-- The provider is subject to a universal service obligation. -/
  universalServiceProvider : Bool
  /-- The provider originates in the NRA's Member State. -/
  originatesInState : Bool
  /-- The NRA objectively considers the assessment necessary. -/
  assessmentNecessary : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): the tariff is identified for assessment. -/
def Identification.identified (i : Identification) : Bool :=
  i.universalServiceProvider && i.originatesInState && i.assessmentNecessary

/-- Art. 6(2) and (3): the elements taken into account by the NRA. -/
structure Assessment where
  /-- Art. 6(2): assessment in accordance with Art. 12 of Directive 97/67. -/
  art12Principles : Bool
  /-- Art. 6(2)(a): domestic and other relevant tariffs in origin and destination. -/
  comparableTariffs : Bool
  /-- Art. 6(2)(b): any uniform tariff to two or more Member States. -/
  uniformTariff : Bool
  /-- Art. 6(2)(c): bilateral volumes, costs and service quality standards. -/
  volumesCostsQuality : Bool
  /-- Art. 6(2)(d): impact on individual and SME users, remote areas, persons with
  disabilities. -/
  impactOnUsers : Bool
  /-- Art. 6(2)(d): taking the impact into account would be a disproportionate burden. -/
  impactDisproportionate : Bool := false
  /-- Art. 6(3)(a): specific national price regulation (optional). -/
  priceRegulation : Bool := false
  /-- Art. 6(3)(b): established abuse of dominance (optional). -/
  abuseOfDominance : Bool := false
  /-- Art. 6(2): the NRA's conclusion that the tariff is unreasonably high. -/
  unreasonablyHigh : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(2): the assessment takes every mandatory element into account, element (d) where
possible without disproportionate burden. -/
def Assessment.complete (a : Assessment) : Bool :=
  a.art12Principles && a.comparableTariffs && a.uniformTariff && a.volumesCostsQuality
    && (a.impactOnUsers || a.impactDisproportionate)

/-- Art. 6(3): the optional elements never affect completeness. -/
theorem optional_elements_irrelevant (a : Assessment) (b c : Bool) :
    ({ a with priceRegulation := b, abuseOfDominance := c } : Assessment).complete = a.complete :=
  rfl

/-- Art. 6(2): elements (a) to (c) can never be dispensed with. -/
theorem complete_needs_a_to_c (a : Assessment) (h : a.complete = true) :
    a.comparableTariffs = true ∧ a.uniformTariff = true ∧ a.volumesCostsQuality = true := by
  simp only [Assessment.complete, Bool.and_eq_true] at h
  exact ⟨h.1.1.1.2, h.1.1.2, h.1.2⟩

/-- Art. 6(6): the last day for the evidence, one month after receipt of the request. -/
def evidenceDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-- Art. 6(8): the last day for the Commission to publish, one month after receipt. -/
def assessmentPublicationDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-- Art. 6(6): the evidence period is never shorter than one calendar month. -/
theorem evidenceDeadline_ge (hol : List Date) (receipt : Date) :
    (receipt.addMonths 1).toDays ≤ evidenceDeadline hol receipt :=
  lastDay_le_periodEnd hol receipt (.months 1)

/-! ## Art. 7: information to consumers -/

/-- Art. 7: a trader's sales contract with a consumer. -/
structure TraderContract where
  /-- Within the scope of Directive 2011/83. -/
  inScopeOfDir2011_83 : Bool
  /-- The contract includes sending cross-border parcels. -/
  crossBorderParcel : Bool
  /-- Giving the information is possible and applicable. -/
  possibleAndApplicable : Bool
  /-- The trader has its own complaints handling policy. -/
  hasComplaintsPolicy : Bool
  /-- At the pre-contractual stage: delivery options given. -/
  deliveryOptionsGiven : Bool
  /-- At the pre-contractual stage: delivery charges payable by the consumer given. -/
  chargesGiven : Bool
  /-- At the pre-contractual stage: complaints handling policy given. -/
  complaintsPolicyGiven : Bool
  deriving DecidableEq, Repr

/-- Art. 7: the duty applies. -/
def TraderContract.dutyApplies (c : TraderContract) : Bool :=
  c.inScopeOfDir2011_83 && c.crossBorderParcel && c.possibleAndApplicable

/-- Art. 7: the trader complies: delivery options, charges, and its complaints handling policy
where it has one. -/
def TraderContract.compliant (c : TraderContract) : Bool :=
  !c.dutyApplies || (c.deliveryOptionsGiven && c.chargesGiven
    && (!c.hasComplaintsPolicy || c.complaintsPolicyGiven))

/-- Art. 7: a domestic sale is outside the duty. -/
theorem domestic_sale_compliant (c : TraderContract) (h : c.crossBorderParcel = false) :
    c.compliant = true := by
  simp [TraderContract.compliant, TraderContract.dutyApplies, h]

/-! ## Arts. 8 and 11: penalties and review -/

/-- Art. 8(2): notification of the penalty rules by 23 November 2019. -/
def penaltyNotificationDeadline : Date := ⟨2019, 11, 23⟩

/-- Art. 8(1): the penalties provided for. -/
structure Penalties where
  effective : Bool
  proportionate : Bool
  dissuasive : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1): effective, proportionate and dissuasive. -/
def Penalties.compliant (p : Penalties) : Bool := p.effective && p.proportionate && p.dissuasive

/-- Art. 8(2) and 13: the notification deadline is the day Art. 8 starts to apply. -/
theorem penalty_deadline_eq_application : penaltyNotificationDeadline = art8ApplicationDate := rfl

/-- Art. 11: the first evaluation report, by 23 May 2020. -/
def firstReview : Date := ⟨2020, 5, 23⟩

/-- Art. 11: the `k`-th following report, every three years. -/
def reviewDate (k : Nat) : Date := firstReview.addMonths (36 * k)

/-- Art. 11: the second report is due by 23 May 2023, the third by 23 May 2026. -/
theorem reviewDates : reviewDate 1 = ⟨2023, 5, 23⟩ ∧ reviewDate 2 = ⟨2026, 5, 23⟩ := by
  decide

/-- Arts. 4(4), 8(2), 11 and 13: the fixed dates are in order. -/
theorem fixed_dates_ordered :
    applicationDate < formDeadline ∧ formDeadline < penaltyNotificationDeadline ∧
    penaltyNotificationDeadline < firstReview := by
  decide

/-! ### Art. 12 of 32018R0644: committee procedure -/

/-- Art. 12(1) of 32018R0644: the Commission is assisted by the Postal Directive Committee established by Article 21 of Directive 97/67/EC, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art12Committee : String := "the Postal Directive Committee established by Article 21 of Directive 97/67/EC"

/-- Art. 12(2) of 32018R0644: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art12ExaminationProcedure : Bool := true

/-- Art. 12(2) of 32018R0644: no provision that a missing opinion bars adoption. -/
def art12NoOpinionBars : Bool := false

end EuLaw.Postal.ParcelDelivery

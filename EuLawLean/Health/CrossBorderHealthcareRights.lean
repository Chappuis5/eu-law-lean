import EuLawLean.Health.CrossBorderHealthcare

/-!
# Patients' rights in cross-border healthcare: Directive 2011/24/EU and Regulation 883/2004

Second module on Directive 2011/24/EU of the European Parliament and of the Council of 9 March
2011 on the application of patients' rights in cross-border healthcare (OJ L 88, 4.4.2011,
p. 45), ELI http://data.europa.eu/eli/dir/2011/24/oj. Version used: consolidated text
02011L0024-20250112, the latest consolidated version on CELLAR on 12 December 2026 (the only
earlier one is 02011L0024-20140101). None of the provisions modelled here was amended.

This module extends `EuLawLean/Health/CrossBorderHealthcare.lean` and reuses its `MemberState`
(the type of the Regulation 883/2004 model), `Episode`, `treatmentState`, `affiliationState`,
`Claim`, `reimbursement`, `Request`, `assess`, `amountDue`, `Prescription`, `mustDispense`,
`inForce` and `transpositionDeadline`.

Regulation (EC) No 883/2004 ("Reg 883/2004") and Regulation (EC) No 987/2009 ("Reg 987/2009")
are cited from the consolidated texts 02004R0883-20261101 and 02009R0987-20261101. Only
provisions unchanged by Regulation (EU) 2026/2359 are used: Arts. 20(2), 20(4), 24, 27(2) to (5)
of Reg 883/2004 and Art. 26(1), (6), (7) of Reg 987/2009. The conditions of Reg 883/2004 (its
Art. 20, scheduled treatment) and the content of its Annex IV are inputs here: they belong to
the model of that Regulation.

## What is modelled
1. Arts. 2(m), 7(1), 8(3): the choice of instrument for a request for prior authorisation (the
   Regulation where its conditions are met, unless the patient requests otherwise), and the
   amount under each route: Art. 7(4) of the Directive, and Art. 20(2) of Reg 883/2004 with the
   complement of Art. 26(7) of Reg 987/2009. Art. 2: the acts the Directive does not affect.
2. Art. 3(b), (c): insured persons and the Member State of affiliation, with C-636/19; Art. 3(d)
   telemedicine with C-115/24; Art. 3(a), (f), (k): healthcare, health professional, prescriber.
3. Art. 4(1), (3): law applicable to the healthcare (C-115/24, point 3) and measures regarding
   access to treatment.
4. Art. 7(2): the State that bears the costs (pensioners of Annex IV States; the State in the end
   responsible under Reg 883/2004); Art. 7(3), (6): inputs and transparent mechanism; Art. 7(7):
   conditions and formalities, with C-489/23; Art. 7(9) to (11): limits for overriding reasons
   of general interest and reimbursement of authorised care.
5. Art. 8(1), (2), (4), (7): the system of prior authorisation, rare diseases, publicity.
6. Art. 9(1), (2), (5): procedures, voluntary prior notification, settlement of claims.
7. Art. 10: mutual assistance, as checks; Art. 11(1) to (6): continuity of treatment,
   reimbursement kept apart from recognition, Commission measures and their dates, with
   C-222/18; Art. 12(5): instruments for the network criteria; Art. 13: rare diseases.
8. Arts. 16 to 18: committee and its three-month period, delegation from 24 April 2011,
   tacit extension, report, revocation and its effects.

## Case law (operative parts read on CELLAR)
* C-636/19 Y v CAK (28 October 2021): a pensioner entitled under Art. 24 of Reg 883/2004 to
  benefits in kind in the State of residence at the expense of the pension State is an insured
  person within Art. 3(b)(i) and Art. 7(1), and may obtain reimbursement of cross-border
  healthcare received in a third Member State without being affiliated to the compulsory
  sickness insurance of the pension State.
* C-489/23 AF (4 September 2025), point 1: Art. 7(7), read with Art. 56 TFEU, precludes making
  reimbursement subject to a medical assessment by a health professional of the public health
  insurance system of the Member State of affiliation who issues a document authorising the
  hospitalisation. The condition was the same as for domestic care (not discriminatory,
  para. 44) but an obstacle (para. 48); the financial stability of the social security system
  cannot justify it (para. 53), and cost control does not save it, for lack of proportionality
  (para. 54). Point 2 interprets Art. 20 of Reg 883/2004 and is not modelled here.
* C-115/24 UJ (11 September 2025): telemedicine within Art. 3(d), (e) is only healthcare given
  exclusively via information and communication technologies, at a distance, without patient
  and provider being simultaneously physically present in the same location (point 1); Art. 3(d)
  applies to all fields of the Directive (point 2); telemedicine is provided in accordance with
  the legislation of the State where the provider is established (point 3).
* C-222/18 VIPA (18 September 2019): Art. 3(k) and 11(1) do not preclude refusing to dispense on
  order forms issued in another Member State that do not name the patient.
* C-243/19 (29 October 2020), already in the first module: point 1 (Reg 883/2004 allows the
  refusal) and point 2 (the Directive does not, unless justified) show that the Directive route
  can be open when the Regulation route is closed.

## Assumptions
* Arts. 7(1), 8(3): the two routes are compared for the same provider. The amount under the
  Regulation is the cost assumed by the institution of the place of stay under its legislation
  (`stayCover`, an input, zero for a provider outside that system) plus the complement of
  Art. 26(7) of Reg 987/2009. The "notional cost" of Art. 26(7) is read as the "level of costs
  that would have been assumed" of Art. 7(4) of the Directive, both net of what the patient
  would have paid at home; the further reduction that Art. 26(7) allows ("may take account") is
  not modelled. The full-cost option and related costs of Art. 7(4) are left out of the
  comparison.
* Art. 3(c): for persons under Art. 3(b)(i) the text gives no fallback when no Member State is
  competent under Reg 883/2004; `affiliationFor` returns `none` there, whereas the first
  module's `affiliationState` falls back on the State of insurance for everyone.
* Art. 7(2)(a): "listed in Annex IV and has recognised the rights of the pensioner" is one input.
* Art. 7(7): the clause "unless it is objectively justified" is read as qualifying the obstacle
  to free movement only; a discriminatory condition is never allowed. Planning requirements and
  cost control are the only justifications, and they must be appropriate and necessary
  (C-489/23, paras. 49, 50, 53).
* Art. 7(9): a limitation is modelled as a ceiling on the amount due; Art. 7(10) puts care
  authorised in advance outside it.
* Art. 9(5): the confirmed amount is the Art. 7(4) formula applied to the estimated cost; whether
  the confirmation binds the Member State is not stated by the text and not modelled.
* Art. 17(1): the report "not later than 6 months before the end of the five-year period" is
  read as concerning the first period only (24 October 2015); later periods are extended
  tacitly.
* Art. 18(3): a revocation stated to take effect on a date earlier than its decision takes
  effect on the decision. The text protects delegated acts already in force when it takes
  effect; acts adopted earlier but not yet in force at that date are not decided.

## Not modelled
Art. 4(2)(b) last sentence and Art. 4(5) (information and languages); Arts. 5 and 6 beyond the
Boolean checks of the first module; Art. 7(5) (optional national provisions, nothing to
compute); Art. 12(1), (3), (4), (6) and Art. 14 beyond the first module; the substance of
Arts. 10 and 13 (Boolean checks and the list of aims only); the content of Annex IV of Reg
883/2004 (input); travel and stay costs under the Regulation (Reg 987/2009 Art. 26(8)).
Art. 16(2) refers to Arts. 5 and 7 of Decision 1999/468/EC, which Art. 12 of Regulation (EU)
No 182/2011 repealed; Art. 13 of that Regulation adapts only basic acts adopted before 1 March
2011, and the Directive was adopted on 9 March 2011. Which procedure now applies is not decided
here; the three-month period is modelled as written.
-/

namespace EuLaw.Health.CrossBorderHealthcareRights

open EuLaw.Time EuLaw.Health.CrossBorderHealthcare

/-! ## The Directive and Regulation 883/2004 (Arts. 2, 7(1), 8(3)) -/

/-- Art. 2: the Union acts the Directive applies without prejudice to, points (a) to (s). -/
inductive OtherAct where
  /-- Art. 2(a): Directive 89/105/EEC (transparency of medicine prices). -/
  | medicinePrices
  /-- Art. 2(b): Directives 90/385/EEC, 93/42/EEC and 98/79/EC (medical devices). -/
  | medicalDevices
  /-- Art. 2(c): Directives 95/46/EC and 2002/58/EC (personal data). -/
  | dataProtection
  /-- Art. 2(d): Directive 96/71/EC (posting of workers). -/
  | postingOfWorkers
  /-- Art. 2(e): Directive 2000/31/EC (electronic commerce). -/
  | eCommerce
  /-- Art. 2(f): Directive 2000/43/EC (equal treatment irrespective of racial or ethnic
      origin). -/
  | racialEquality
  /-- Art. 2(g): Directive 2001/20/EC (clinical trials). -/
  | clinicalTrials
  /-- Art. 2(h): Directive 2001/83/EC (medicinal products for human use). -/
  | medicinalProducts
  /-- Art. 2(i): Directive 2002/98/EC (human blood). -/
  | blood
  /-- Art. 2(j): Regulation (EC) No 859/2003 (third-country nationals). -/
  | reg859
  /-- Art. 2(k): Directive 2004/23/EC (tissues and cells). -/
  | tissues
  /-- Art. 2(l): Regulation (EC) No 726/2004 (European Medicines Agency). -/
  | reg726
  /-- Art. 2(m): Regulations (EC) No 883/2004 and No 987/2009 (social security coordination). -/
  | coordination
  /-- Art. 2(n): Directive 2005/36/EC (professional qualifications). -/
  | qualifications
  /-- Art. 2(o): Regulation (EC) No 1082/2006 (EGTC). -/
  | egtc
  /-- Art. 2(p): Regulation (EC) No 1338/2008 (health statistics). -/
  | statistics
  /-- Art. 2(q): Rome I, Rome II and other rules of private international law. -/
  | privateInternationalLaw
  /-- Art. 2(r): Directive 2010/53/EU (organs). -/
  | organs
  /-- Art. 2(s): Regulation (EU) No 1231/2010 (third-country nationals). -/
  | reg1231
  deriving DecidableEq, Repr

/-- Art. 2: the list, in the order of the text. -/
def otherActs : List OtherAct :=
  [.medicinePrices, .medicalDevices, .dataProtection, .postingOfWorkers, .eCommerce,
    .racialEquality, .clinicalTrials, .medicinalProducts, .blood, .reg859, .tissues, .reg726,
    .coordination, .qualifications, .egtc, .statistics, .privateInternationalLaw, .organs,
    .reg1231]

/-- Art. 2: nineteen points, (a) to (s), each naming different acts. -/
theorem otherActs_length : otherActs.length = 19 ∧ otherActs.Nodup := by
  refine ⟨rfl, ?_⟩
  decide

/-- Arts. 2(m), 7(1), 8(3): the instrument under which planned cross-border healthcare is
    assumed. -/
inductive Route where
  /-- Reg 883/2004 Art. 20 (scheduled treatment), with Reg 987/2009 Art. 26. -/
  | regulation
  /-- Chapter III of the Directive. -/
  | directive
  deriving DecidableEq, Repr

/-- Art. 8(3): where the conditions of Reg 883/2004 are met, the authorisation is granted under
    that Regulation, unless the patient requests otherwise; otherwise the Directive applies. -/
def route (r : Request) : Route :=
  if r.reg883Met && !r.patientOptsOut then .regulation else .directive

/-- Art. 8(3): the route is the Regulation exactly when the first module's assessment grants the
    authorisation under Reg 883/2004, whatever the national system. -/
theorem route_regulation_iff (system : Bool) (r : Request) :
    route r = .regulation ↔ assess system r = .grantReg883 := by
  unfold route assess
  by_cases h : (r.reg883Met && !r.patientOptsOut) = true
  · simp [h]
  · simp only [h, Bool.false_eq_true, ↓reduceIte, reduceCtorEq, false_iff]
    split
    · simp
    · split <;> simp

/-- Reg 883/2004 Art. 20(2), second sentence: the conditions under which the authorisation is
    accorded, as inputs (the Regulation is modelled elsewhere). -/
structure Reg883Conditions where
  /-- The treatment is among the benefits provided for by the legislation of the Member State
      where the person resides. -/
  inResidenceBasket : Bool
  /-- The person cannot be given such treatment within a time limit which is medically
      justifiable. -/
  undueDelay : Bool
  deriving DecidableEq, Repr

/-- Reg 883/2004 Art. 20(2): both conditions are met. -/
def Reg883Conditions.met (c : Reg883Conditions) : Bool := c.inResidenceBasket && c.undueDelay

/-- Arts. 8(3), 8(5): where the State of affiliation is also the State of residence, so that the
    entitlement and the time limit are judged on the same basis, every case in which Art. 8(5)
    forbids a refusal meets the Regulation conditions, and goes to the Regulation unless the
    patient requests otherwise. -/
theorem undue_delay_goes_to_regulation (r : Request) (c : Reg883Conditions)
    (hb : c.inResidenceBasket = r.entitled) (hd : c.undueDelay = !r.withinTimeLimit)
    (hm : r.reg883Met = c.met) (he : r.entitled = true) (ht : r.withinTimeLimit = false)
    (ho : r.patientOptsOut = false) : route r = .regulation := by
  simp [route, hm, Reg883Conditions.met, hb, hd, he, ht, ho]

/-- C-243/19, points 1 and 2: counterexample to "the Directive route is only a fallback that
    never gives more than the Regulation": where the domestic care is available in time but
    contrary to the patient's religious beliefs, the Regulation conditions are not met, while
    under the Directive the authorisation must be granted. -/
theorem directive_open_regulation_closed :
    ∃ r : Request, route r = .directive ∧ r.patientOptsOut = false ∧
      assess true r = .mustGrant :=
  ⟨⟨⟨true, 2, false, false, false, false⟩, true, false, false, true, false, false, false, true,
    false⟩, rfl, rfl, by decide⟩

/-- Amounts for one planned treatment under the two routes, same provider, in cents. -/
structure RouteCosts where
  /-- Actual cost of the treatment charged in the Member State of treatment. -/
  invoice : Nat
  /-- Reg 883/2004 Art. 20(2): cost assumed by the institution of the place of stay under the
      legislation it applies, as though the patient were insured there (zero for a provider
      outside that system). -/
  stayCover : Nat
  /-- Art. 7(4) of the Directive: level of costs the Member State of affiliation would have
      assumed at home; read as the notional cost of Reg 987/2009 Art. 26(7). -/
  domesticLevel : Nat
  deriving DecidableEq, Repr

/-- Reg 883/2004 Art. 20(2) and Reg 987/2009 Art. 26(6), (7): the cover of the place of stay,
    then the complement up to the notional cost, never above the costs actually borne by the
    patient. -/
def regulationAmount (c : RouteCosts) : Nat :=
  let cover := min c.stayCover c.invoice
  cover + min (c.domesticLevel - cover) (c.invoice - cover)

/-- Art. 7(4): the amount under the Directive for an entitled patient, by the first module's
    formula, without the full-cost option. -/
def directiveAmount (c : RouteCosts) : Nat :=
  reimbursement ⟨c.invoice, c.domesticLevel, true, false⟩

/-- Arts. 7(1), 8(3): the amount under a route. -/
def amountUnder : Route → RouteCosts → Nat
  | .regulation, c => regulationAmount c
  | .directive, c => directiveAmount c

/-- Reg 987/2009 Art. 26(7): under the Regulation the patient gets the higher of the two
    tariffs, never more than the invoice. -/
theorem regulationAmount_eq (c : RouteCosts) :
    regulationAmount c = min (max c.stayCover c.domesticLevel) c.invoice := by
  simp only [regulationAmount]
  omega

/-- Arts. 2(m), 7(1), 8(3) and recital 31: for the same provider, the Regulation route never
    gives less than the Directive route. -/
theorem directive_le_regulation (c : RouteCosts) : directiveAmount c ≤ regulationAmount c := by
  simp only [directiveAmount, reimbursement, regulationAmount, ↓reduceIte, Bool.false_eq_true]
  omega

/-- Art. 7(4), Reg 987/2009 Art. 26(7): neither route pays more than the invoice. -/
theorem amountUnder_le_invoice (r : Route) (c : RouteCosts) : amountUnder r c ≤ c.invoice := by
  cases r
  · simp only [amountUnder, regulationAmount]
    omega
  · simp only [amountUnder, directiveAmount, reimbursement, ↓reduceIte, Bool.false_eq_true]
    omega

/-- Art. 8(3): a patient who requests the Directive although the Regulation conditions are met
    never obtains more, for the same provider (recital 31: the benefits are then limited to
    those of the Directive). -/
theorem optOut_never_more (r : Request) (c : RouteCosts) (h : r.reg883Met = true) :
    amountUnder (route { r with patientOptsOut := true }) c ≤
      amountUnder (route { r with patientOptsOut := false }) c := by
  simp only [route, h, Bool.not_true, Bool.and_false, Bool.false_eq_true, ↓reduceIte,
    Bool.not_false, Bool.and_self, amountUnder]
  exact directive_le_regulation c

/-- Reg 987/2009 Art. 26(7): counterexample to "the two routes always pay the same": where the
    State of treatment covers more than the State of affiliation would have, the Regulation
    pays more. -/
theorem regulation_strictly_more : ∃ c : RouteCosts, directiveAmount c < regulationAmount c :=
  ⟨⟨1000000, 900000, 700000⟩, by decide⟩

/-- Arts. 7(4), 8(3): for a provider outside the system of the State of treatment the two routes
    give the same amount. -/
theorem routes_equal_without_stay_cover (c : RouteCosts) (h : c.stayCover = 0) :
    regulationAmount c = directiveAmount c := by
  simp only [regulationAmount, directiveAmount, reimbursement, h, ↓reduceIte, Bool.false_eq_true]
  omega

/-! ## Insured persons, affiliation, telemedicine (Art. 3) -/

/-- Art. 3(b): the ground on which a person is an insured person. -/
inductive InsuredGround where
  /-- Art. 3(b)(i): covered by Art. 2 of Reg 883/2004 and insured within its Art. 1(c), with
      family members and survivors. -/
  | coordination
  /-- Art. 3(b)(ii): third-country national covered by Reg 859/2003 or Reg 1231/2010, or
      satisfying the conditions of the legislation of the Member State of affiliation. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 3(b): the facts that decide whether a person is insured. -/
structure Person where
  /-- Art. 3(b)(i): covered by Art. 2 and insured within Art. 1(c) of Reg 883/2004 (including
      family members and survivors). -/
  insured883 : Bool
  /-- C-636/19: in receipt of a pension and entitled under Art. 24 of Reg 883/2004 to benefits in
      kind in the State of residence at the expense of the pension State. -/
  art24Pensioner : Bool
  /-- Art. 3(b)(ii): national of a third country. -/
  thirdCountryNational : Bool
  /-- Art. 3(b)(ii): covered by Reg 859/2003 or Reg 1231/2010. -/
  coveredByThirdCountryRegs : Bool
  /-- Art. 3(b)(ii): satisfies the conditions of the legislation of the Member State of
      affiliation for entitlement to benefits. -/
  nationalConditions : Bool
  deriving DecidableEq, Repr

/-- Art. 3(b): the ground on which the person is insured, if any. -/
def insuredGround (p : Person) : Option InsuredGround :=
  if p.insured883 || p.art24Pensioner then some .coordination
  else if p.thirdCountryNational && (p.coveredByThirdCountryRegs || p.nationalConditions) then
    some .thirdCountry
  else none

/-- Art. 3(b)(i), Art. 7(1) and C-636/19: an Art. 24 pensioner is an insured person under
    point (b)(i) even without compulsory sickness insurance in the pension State. -/
theorem art24_pensioner_insured (p : Person) (h : p.art24Pensioner = true) :
    insuredGround p = some .coordination := by
  simp [insuredGround, h]

/-- Art. 3(b): a Union citizen not insured under Reg 883/2004 is not an insured person. -/
theorem uninsured_citizen (p : Person) (h1 : p.insured883 = false) (h2 : p.art24Pensioner = false)
    (h3 : p.thirdCountryNational = false) : insuredGround p = none := by
  simp [insuredGround, h1, h2, h3]

/-- Art. 3(c): the Member State of affiliation. Point (i): the State competent under Regs
    883/2004 and 987/2009 to authorise treatment outside the State of residence. Point (ii): the
    State competent under Reg 859/2003 or 1231/2010, failing which the State where the person is
    insured or has rights to sickness benefits. -/
def affiliationFor (g : InsuredGround) (competent : Option MemberState)
    (insuredIn : MemberState) : Option MemberState :=
  match g with
  | .coordination => competent
  | .thirdCountry => some (competent.getD insuredIn)

/-- Art. 3(c): wherever a State is competent under the Regulations, the result is the one of the
    first module's `affiliationState`. -/
theorem affiliationFor_agrees (g : InsuredGround) (s insuredIn : MemberState) :
    affiliationFor g (some s) insuredIn = some (affiliationState (some s) insuredIn) := by
  cases g <;> rfl

/-- Art. 3(c)(i): counterexample to "the fallback of point (ii) applies to everyone": the second
    sentence of point (ii) is written for third-country nationals only. -/
theorem fallback_only_third_country :
    affiliationFor .coordination none .FR = none ∧
      affiliationFor .thirdCountry none .FR = some .FR :=
  ⟨rfl, rfl⟩

/-- Art. 3(c)(i) read with Reg 987/2009 Art. 26(1): the State competent to authorise scheduled
    treatment is that of the institution bearing its cost; in the fixed-amount cases of Reg
    883/2004 Arts. 20(4) and 27(5), that of the institution of the place of residence (the cases
    for which Art. 20(3) of the Directive calls on the Administrative Commission). -/
def authorisingState (costBearer residence : MemberState) (fixedAmounts : Bool) : MemberState :=
  if fixedAmounts then residence else costBearer

/-- Art. 3(d) and C-115/24, point 1: how one health service is delivered. -/
structure Delivery where
  /-- Provided exclusively via information and communication technologies. -/
  exclusivelyICT : Bool
  /-- Patient and provider simultaneously physically present in the same location. -/
  together : Bool
  deriving DecidableEq, Repr

/-- Art. 3(d) and C-115/24, point 1: telemedicine is healthcare given exclusively via ICT, at a
    distance, without patient and provider being physically together. -/
def telemedicine (d : Delivery) : Bool := d.exclusivelyICT && !d.together

/-- Art. 3(c) to (e): one health service, its delivery decided by C-115/24. -/
def serviceEpisode (affiliation territory providerEstablished : MemberState) (d : Delivery) :
    Episode :=
  ⟨affiliation, territory, providerEstablished, telemedicine d, none⟩

/-- Art. 3(d), (e) and C-115/24, points 1 and 2: in a complex treatment, the part given in person
    in the State of affiliation by a provider established there stays domestic, even if another
    part is telemedicine from another State. -/
theorem in_person_part_domestic (aff : MemberState) (d : Delivery) (h : d.together = true) :
    (serviceEpisode aff aff aff d).crossBorder = false := by
  simp [serviceEpisode, Episode.crossBorder, Episode.treatment, treatmentState, telemedicine, h]

/-- Art. 3(d), (e) and C-115/24, point 1: the remote part, from a provider established in another
    Member State, is cross-border healthcare provided in that State. -/
theorem remote_part_cross_border (aff other : MemberState) (d : Delivery)
    (h : telemedicine d = true) (ho : other ≠ aff) :
    (serviceEpisode aff aff other d).crossBorder = true ∧
      (serviceEpisode aff aff other d).treatment = other := by
  simp [serviceEpisode, Episode.crossBorder, Episode.treatment, treatmentState, h, ho]

/-- Art. 3(f), (k): the professional standing of a person. -/
structure Professional where
  /-- Art. 3(f): doctor, nurse responsible for general care, dental practitioner, midwife or
      pharmacist within Directive 2005/36/EC. -/
  sectoral : Bool
  /-- Art. 3(f), (k): member of a regulated profession within Art. 3(1)(a) of Directive
      2005/36/EC (for Art. 3(f), in the healthcare sector). -/
  regulated : Bool
  /-- Art. 3(f): considered a health professional by the legislation of the State of treatment. -/
  nationalLaw : Bool
  /-- Art. 3(k): legally entitled to prescribe in the State where the prescription is issued. -/
  entitledToPrescribe : Bool
  deriving DecidableEq, Repr

/-- Art. 3(f): health professional. -/
def healthProfessional (p : Professional) : Bool := p.sectoral || p.regulated || p.nationalLaw

/-- Art. 3(k): the person may issue a "prescription" within the Directive. -/
def mayIssuePrescription (p : Professional) : Bool :=
  (p.sectoral || p.regulated) && p.entitledToPrescribe

/-- Art. 3(a): healthcare is a health service provided by a health professional to a patient to
    assess, maintain or restore the state of health (including prescription, dispensation and
    provision of medicinal products and medical devices). -/
def healthcare (p : Professional) (healthPurpose : Bool) : Bool :=
  healthProfessional p && healthPurpose

/-- Art. 3(f), (k): counterexample to "every health professional entitled to prescribe issues
    prescriptions within the Directive": a person who is a health professional only under the law
    of the State of treatment does not. -/
theorem prescriber_narrower :
    ∃ p : Professional, healthProfessional p = true ∧ p.entitledToPrescribe = true ∧
      mayIssuePrescription p = false :=
  ⟨⟨false, false, true, true⟩, rfl, rfl, rfl⟩

/-! ## Member State of treatment (Art. 4(1), (3)) -/

/-- Art. 4(1)(a) and C-115/24, point 3: the legislation in accordance with which the healthcare
    is provided, that of the Member State of treatment. -/
def applicableLaw (e : Episode) : MemberState := e.treatment

/-- Art. 4(1)(a), Art. 3(d), C-115/24 point 3: telemedicine is provided under the law of the State
    where the provider is established, wherever the patient is. -/
theorem telemedicine_law (e : Episode) (h : e.telemedicine = true) :
    applicableLaw e = e.providerEstablished := by
  simp [applicableLaw, Episode.treatment, treatmentState, h]

/-- Art. 4(3), second subparagraph: a measure of the Member State of treatment regarding access to
    treatment. -/
structure AccessMeasure where
  /-- Justified by overriding reasons of general interest (planning requirements, cost control,
      avoiding waste of resources). -/
  overridingReason : Bool
  /-- Limited to what is necessary and proportionate. -/
  necessaryProportionate : Bool
  /-- A means of arbitrary discrimination. -/
  arbitraryDiscrimination : Bool
  /-- Made publicly available in advance. -/
  publishedInAdvance : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3): the derogation from non-discrimination with regard to nationality is available
    only for such a measure meeting every condition. -/
def accessMeasureLawful (m : AccessMeasure) : Bool :=
  m.overridingReason && m.necessaryProportionate && !m.arbitraryDiscrimination &&
    m.publishedInAdvance

/-- Art. 4(3): a measure not published in advance is never lawful, whatever its reasons. -/
theorem unpublished_measure (m : AccessMeasure) (h : m.publishedInAdvance = false) :
    accessMeasureLawful m = false := by
  simp [accessMeasureLawful, h]

/-! ## Who bears the costs (Art. 7(2), (3)) -/

/-- Art. 7(1), (2): the facts that decide which State bears the costs of cross-border healthcare. -/
structure CostSituation where
  /-- Art. 3(c): Member State of affiliation. -/
  affiliation : MemberState
  /-- Art. 3(d): Member State of treatment. -/
  treatment : MemberState
  /-- Art. 7(2)(a): the State of treatment is listed in Annex IV of Reg 883/2004 and has
      recognised, under that Regulation, the sickness-benefit rights of the person, a pensioner
      or family member resident in another Member State, who stays on its territory. -/
  annexIVPensioner : Bool
  /-- Art. 7(2)(b): the healthcare is subject to prior authorisation. -/
  subjectToAuthorisation : Bool
  /-- Art. 7(2)(b): the healthcare is provided under Title III, Chapter 1 of Reg 883/2004. -/
  underRegulation : Bool
  /-- Art. 7(2)(b): the State which, under Regs 883/2004 and 987/2009, is in the end responsible
      for reimbursement of the costs. -/
  endResponsible : MemberState
  deriving DecidableEq, Repr

/-- Art. 7(1), (2): the rule under which the costs are assumed. -/
inductive CostRule where
  /-- Art. 7(1), (3), (4): by the Member State of affiliation, up to its own level. -/
  | affiliation
  /-- Art. 7(2)(a): by the Annex IV State, at its own expense, under its legislation, as though
      the person were resident there. -/
  | asResident
  /-- Art. 7(2)(b): by the State in the end responsible, which may apply its own terms,
      conditions and formalities compatible with the TFEU. -/
  | endResponsible
  deriving DecidableEq, Repr

/-- Art. 7(2): the derogations from Art. 7(1). -/
def costRule (s : CostSituation) : CostRule :=
  if s.annexIVPensioner then .asResident
  else if !s.subjectToAuthorisation && !s.underRegulation &&
      decide (s.treatment = s.endResponsible) then .endResponsible
  else .affiliation

/-- Art. 7(1), (2): the State that bears the costs. -/
def payer (s : CostSituation) : MemberState :=
  match costRule s with
  | .affiliation => s.affiliation
  | .asResident => s.treatment
  | .endResponsible => s.endResponsible

/-- Art. 7(2): both derogations put the costs on the State where the healthcare is given. -/
theorem derogation_payer_is_treatment (s : CostSituation) (h : costRule s ≠ .affiliation) :
    payer s = s.treatment := by
  unfold payer costRule at *
  by_cases ha : s.annexIVPensioner = true
  · simp [ha]
  · by_cases hb : (!s.subjectToAuthorisation && !s.underRegulation &&
        decide (s.treatment = s.endResponsible)) = true
    · simp only [ha, Bool.false_eq_true, ↓reduceIte, hb]
      simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at hb
      exact hb.2.symm
    · simp [ha, hb] at h

/-- Art. 7(2)(b): healthcare subject to prior authorisation stays with the Member State of
    affiliation (unless point (a) applies). -/
theorem authorised_stays_with_affiliation (s : CostSituation) (ha : s.annexIVPensioner = false)
    (hs : s.subjectToAuthorisation = true) : payer s = s.affiliation := by
  simp [payer, costRule, ha, hs]

/-! ## Conditions and limits (Art. 7(6), (7), (9) to (11)) -/

/-- Art. 7(6): the national mechanism for calculating the amount reimbursed. -/
structure CalculationMechanism where
  /-- Transparent. -/
  transparent : Bool
  /-- Based on objective, non-discriminatory criteria. -/
  objective : Bool
  /-- Criteria known in advance. -/
  knownInAdvance : Bool
  /-- Applied at the relevant (local, regional or national) administrative level. -/
  relevantLevel : Bool
  deriving DecidableEq, Repr

/-- Art. 7(6): the mechanism behind `domesticLevel` (Art. 7(4)) meets the Directive. -/
def mechanismCompliant (m : CalculationMechanism) : Bool :=
  m.transparent && m.objective && m.knownInAdvance && m.relevantLevel

/-- Art. 7(7) and C-489/23: the reasons put forward for a condition. -/
inductive Justification where
  /-- Planning requirements for sufficient and permanent access to a balanced range of
      high-quality treatment. -/
  | planning
  /-- Wish to control costs and avoid waste of financial, technical and human resources. -/
  | costControl
  /-- Financial stability of the social security system (C-489/23, para. 53). -/
  | financialStability
  /-- No reason given. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 7(7): the reasons the last sentence admits. -/
def admitted : Justification → Bool
  | .planning | .costControl => true
  | .financialStability | .none => false

/-- Art. 7(7): a condition, criterion of eligibility or formality imposed on a person seeking
    reimbursement (including an assessment by a health professional of the statutory system). -/
structure Condition where
  /-- The same as would be imposed for the healthcare provided in the territory. -/
  sameAsDomestic : Bool
  /-- Discriminatory. -/
  discriminatory : Bool
  /-- An obstacle to the free movement of patients, services or goods. -/
  obstacle : Bool
  /-- The reason put forward. -/
  justification : Justification
  /-- Appropriate to the reason (C-489/23, para. 50). -/
  appropriate : Bool
  /-- Not going beyond what is necessary (C-489/23, paras. 50, 54). -/
  necessary : Bool
  deriving DecidableEq, Repr

/-- Art. 7(7): the condition may be imposed: same as domestic, not discriminatory, and no obstacle
    unless objectively justified by planning or cost control, appropriately and necessarily. -/
def conditionLawful (c : Condition) : Bool :=
  c.sameAsDomestic && !c.discriminatory &&
    (!c.obstacle || (admitted c.justification && c.appropriate && c.necessary))

/-- C-489/23, point 1 and para. 53: a condition that is an obstacle cannot be saved by the
    financial stability of the social security system. -/
theorem financial_stability_insufficient (c : Condition) (ho : c.obstacle = true)
    (hj : c.justification = .financialStability) : conditionLawful c = false := by
  simp [conditionLawful, admitted, ho, hj]

/-- Art. 7(7): a condition stricter than for domestic care is never lawful. -/
theorem stricter_than_domestic (c : Condition) (h : c.sameAsDomestic = false) :
    conditionLawful c = false := by
  simp [conditionLawful, h]

/-- Art. 7(9), (11): a decision limiting the application of the reimbursement rules. -/
structure Limitation where
  /-- Art. 7(9): based on overriding reasons of general interest (planning, cost control). -/
  overridingReason : Bool
  /-- Art. 7(11): restricted to what is necessary and proportionate. -/
  necessaryProportionate : Bool
  /-- Art. 7(11): a means of arbitrary discrimination or an unjustified obstacle to free
      movement. -/
  discriminatoryOrObstacle : Bool
  /-- Art. 7(11): notified to the Commission. -/
  notified : Bool
  /-- Art. 7(9): the ceiling it puts on the amount due, in cents. -/
  ceiling : Nat
  deriving DecidableEq, Repr

/-- Art. 7(9), (11): the limitation meets the substantive conditions. -/
def limitationValid (l : Limitation) : Bool :=
  l.overridingReason && l.necessaryProportionate && !l.discriminatoryOrObstacle

/-- Art. 7(11), second sentence: the limitation must be notified to the Commission. -/
def notificationOutstanding (l : Limitation) : Bool := limitationValid l && !l.notified

/-- Arts. 7(9), (10): amount due under a limitation; care authorised in advance is reimbursed in
    accordance with the authorisation, notwithstanding the limitation. -/
def amountDueLimited (required authorised prevented : Bool) (lim : Option Limitation)
    (c : Claim) : Nat :=
  let base := amountDue required authorised prevented c
  match lim with
  | some l => if limitationValid l && !authorised then min base l.ceiling else base
  | none => base

/-- Art. 7(10): authorised care is reimbursed in full, whatever the limitation. -/
theorem authorised_not_limited (q p : Bool) (l : Option Limitation) (c : Claim) :
    amountDueLimited q true p l c = amountDue q true p c := by
  cases l <;> simp [amountDueLimited]

/-- Art. 7(9): a limitation never increases the amount due. -/
theorem limited_le (q a p : Bool) (l : Option Limitation) (c : Claim) :
    amountDueLimited q a p l c ≤ amountDue q a p c := by
  unfold amountDueLimited
  cases l with
  | none => exact Nat.le_refl _
  | some l =>
    simp only
    split
    · exact Nat.min_le_left _ _
    · exact Nat.le_refl _

/-- Art. 7(11): a limitation that is not necessary and proportionate has no effect. -/
theorem invalid_limitation_ignored (q a p : Bool) (l : Limitation) (c : Claim)
    (h : l.necessaryProportionate = false) :
    amountDueLimited q a p (some l) c = amountDue q a p c := by
  simp [amountDueLimited, limitationValid, h]

/-! ## Prior authorisation (Art. 8(1), (2), (4), (7)) -/

/-- Art. 8(1), (2), (7): a national system of prior authorisation. -/
structure AuthorisationSystem where
  /-- Art. 8(1): the system, its criteria and their application are necessary and
      proportionate. -/
  necessaryProportionate : Bool
  /-- Art. 8(1): a means of arbitrary discrimination or an unjustified obstacle to the free
      movement of patients. -/
  discriminatoryOrObstacle : Bool
  /-- Art. 8(2), last subparagraph: the categories of point (a) notified to the Commission. -/
  categoriesNotified : Bool
  /-- Art. 8(7): the healthcare subject to it and all relevant information made public. -/
  published : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1), (2), (7): the system meets the duties of Art. 8. -/
def systemCompliant (s : AuthorisationSystem) : Bool :=
  s.necessaryProportionate && !s.discriminatoryOrObstacle && s.categoriesNotified && s.published

/-- Art. 8(4): a patient affected, or suspected of being affected, by a rare disease may have a
    clinical evaluation by experts in that field. -/
def expertEvaluationAllowed (rareDisease : Bool) : Bool := rareDisease

/-- Art. 8(4): the Member State of affiliation may request scientific advice if no experts can be
    found within it or if the expert's opinion is inconclusive. -/
def scientificAdviceAllowed (rareDisease expertsInState inconclusive : Bool) : Bool :=
  rareDisease && (!expertsInState || inconclusive)

/-- Art. 8(4): scientific advice is a second step, available only where an expert evaluation is
    also allowed. -/
theorem advice_needs_rare (r e i : Bool) (h : scientificAdviceAllowed r e i = true) :
    expertEvaluationAllowed r = true := by
  cases r <;> simp_all [scientificAdviceAllowed, expertEvaluationAllowed]

/-! ## Procedures (Art. 9(1), (2), (5)) -/

/-- Art. 9(1), (2): the general requirements on administrative procedures. -/
structure ProcedureBasis where
  /-- Art. 9(1): objective, non-discriminatory criteria, necessary and proportionate. -/
  objectiveCriteria : Bool
  /-- Art. 9(2): easily accessible, information made public at the appropriate level. -/
  accessible : Bool
  /-- Art. 9(2): requests dealt with objectively and impartially. -/
  impartial : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1) to (4): the procedure meets every requirement (with the first module's
    `procedureCompliant` for paragraphs 3 and 4). -/
def proceduresCompliant (b : ProcedureBasis) (p : Procedure) : Bool :=
  b.objectiveCriteria && b.accessible && b.impartial && procedureCompliant p

/-- Art. 9(5), first subparagraph: a voluntary system of prior notification. -/
structure PriorNotification where
  /-- The Member State offers the system. -/
  offered : Bool
  /-- The patient has notified the planned healthcare. -/
  notified : Bool
  /-- The estimate, in cents, taking account of the clinical case and the medical procedures
      likely to apply. -/
  estimatedCost : Nat
  deriving DecidableEq, Repr

/-- Art. 9(5): the amount the written confirmation states, by the Art. 7(4) formula on the
    estimate; `none` if there is no confirmation. -/
def confirmedAmount (n : PriorNotification) (c : Claim) : Option Nat :=
  if n.offered && n.notified then some (reimbursement { c with actualCost := n.estimatedCost })
  else none

/-- Art. 9(5) with Art. 7(4): when the actual cost turns out at or below the estimate, the
    reimbursement does not exceed the confirmed amount. -/
theorem reimbursement_le_confirmed (n : PriorNotification) (c : Claim) (m : Nat)
    (h : confirmedAmount n c = some m) (hc : c.actualCost ≤ n.estimatedCost) :
    reimbursement c ≤ m := by
  unfold confirmedAmount at h
  split at h
  · cases h
    exact reimbursement_mono_actual c n.estimatedCost hc
  · cases h

/-- Art. 9(5), second subparagraph: how the claim is settled. -/
inductive Settlement where
  /-- Financial compensation between competent institutions under Reg 883/2004. -/
  | betweenInstitutions
  /-- Reimbursement to the patient without undue delay. -/
  | toPatient
  deriving DecidableEq, Repr

/-- Art. 9(5), second subparagraph: a Member State that does not apply the compensation
    mechanisms must reimburse the patient without undue delay. -/
def settlement (compensationMechanisms : Bool) : Settlement :=
  if compensationMechanisms then .betweenInstitutions else .toPatient

/-! ## Cooperation (Arts. 10 to 13) -/

/-- Art. 10: mutual assistance and cooperation, as checks. -/
structure MutualAssistance where
  /-- Art. 10(1): assistance necessary for implementation, including on standards, guidelines,
      supervision and invoices, especially between national contact points. -/
  assistance : Bool
  /-- Art. 10(2): cooperation at regional and local level and through ICT. -/
  regionalCooperation : Bool
  /-- Art. 10(4): information on the right to practise of registered health professionals made
      available on request to other Member States' authorities. -/
  rightToPractise : Bool
  /-- Art. 10(4): exchanged via the Internal Market Information system (IMI). -/
  viaIMI : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1), (2), (4): the duties of a Member State (Art. 10(3) binds the Commission). -/
def assistanceCompliant (m : MutualAssistance) : Bool :=
  m.assistance && m.regionalCooperation && m.rightToPractise && m.viaIMI

/-- Art. 11(1), fourth subparagraph: the Member State of affiliation must take measures for
    continuity of treatment where a prescription issued in the Member State of treatment for a
    product available in the Member State of affiliation is presented there. -/
def continuityDuty (affiliation treatment issuedIn dispensedIn : MemberState)
    (availableAtHome : Bool) : Bool :=
  decide (treatment ≠ affiliation) && decide (issuedIn = treatment) &&
    decide (dispensedIn = affiliation) && availableAtHome

/-- Art. 11(1), second subparagraph: counterexample to "a recognised prescription is
    reimbursed": recognition does not affect the rules on reimbursement, which follow
    Chapter III. -/
theorem recognition_not_reimbursement :
    ∃ (p : Prescription) (c : Claim), mustDispense p = true ∧ reimbursement c = 0 :=
  ⟨⟨true, true, false, false, false, false, false⟩, ⟨4500, 0, false, false⟩, rfl, rfl⟩

/-- Art. 3(k), Art. 11(1) and C-222/18: an order form that does not name the patient does not
    have to be dispensed. -/
theorem unnamed_order_form (p : Prescription) (h : p.namedPatient = false) :
    mustDispense p = false := by
  simp [mustDispense, recognitionApplies, h]

/-- Art. 11(2), (5) and Art. 12(4), (5): the measures the Commission adopts. -/
inductive CommissionMeasure where
  /-- Art. 11(2)(a): elements for verifying the authenticity of prescriptions. -/
  | prescriptionElements
  /-- Art. 11(2)(b): guidelines on the interoperability of ePrescriptions. -/
  | ePrescriptionGuidelines
  /-- Art. 11(2)(c): correct identification of products prescribed and dispensed. -/
  | productIdentification
  /-- Art. 11(2)(d): comprehensibility of the information to patients. -/
  | patientInformation
  /-- Art. 11(5): exclusion of categories of products from recognition. -/
  | exclusions
  /-- Art. 12(4)(a): criteria and conditions for reference networks and their members. -/
  | networkCriteria
  /-- Art. 12(4)(b), (c): establishing and evaluating networks, exchange of information. -/
  | networkEvaluation
  deriving DecidableEq, Repr

/-- The procedure under which a Commission measure is adopted. -/
inductive Instrument where
  /-- Art. 16(2): regulatory procedure (Arts. 5 and 7 of Decision 1999/468/EC). -/
  | regulatoryProcedure
  /-- Arts. 17 to 19: delegated act. -/
  | delegatedAct
  deriving DecidableEq, Repr

/-- Art. 11(3), (5) and Art. 12(5): the instrument for each measure. -/
def instrument : CommissionMeasure → Instrument
  | .exclusions | .networkCriteria => .delegatedAct
  | _ => .regulatoryProcedure

/-- Art. 11(2), last subparagraph, and Art. 11(5): deadlines; none for the guidelines of point
    (b) or the measures of Art. 12. -/
def measureDeadline : CommissionMeasure → Option Date
  | .prescriptionElements => some ⟨2012, 12, 25⟩
  | .productIdentification | .patientInformation | .exclusions => some ⟨2012, 10, 25⟩
  | _ => none

/-- Art. 17(1): delegated acts are those of Arts. 11(5) and 12(5); every other measure follows
    the regulatory procedure of Art. 16(2). -/
theorem delegated_iff (m : CommissionMeasure) :
    instrument m = .delegatedAct ↔ m = .exclusions ∨ m = .networkCriteria := by
  cases m <;> simp [instrument]

/-- Arts. 11(2), 11(5), 21(1), 22: every dated Commission measure falls between entry into force
    and the transposition deadline. -/
theorem measures_before_transposition (m : CommissionMeasure) (d : Date)
    (h : measureDeadline m = some d) : inForce ≤ d ∧ d ≤ transpositionDeadline := by
  cases m <;> simp [measureDeadline] at h <;> subst h <;> decide

/-- Art. 13: the aims of the Commission's support on rare diseases. -/
inductive RareDiseaseAim where
  /-- Art. 13(a): make health professionals aware of Union tools (Orphanet, reference
      networks). -/
  | diagnosisTools
  /-- Art. 13(b): make patients, professionals and funders aware of referral under Reg
      883/2004, even for diagnosis and treatment not available at home. -/
  | referralUnderRegulation
  deriving DecidableEq, Repr

/-! ## Committee and delegation (Arts. 16 to 18) -/

/-- Art. 16(2): the period of Art. 5(6) of Decision 1999/468/EC, three months. -/
def councilPeriodMonths : Nat := 3

/-- Art. 16(2): end of the period, counted from the referral to the Council. -/
def councilDeadline (referral : Date) : Date := referral.addMonths councilPeriodMonths

/-- Art. 16(2): the period never ends before the referral. -/
theorem referral_le_councilDeadline {d : Date} (hd : d.Valid) :
    d.key ≤ (councilDeadline d).key :=
  Date.key_le_addMonths hd _

/-- Art. 17(1): end of the `n`th five-year period of delegation (from 0), counted from
    24 April 2011. -/
def delegationPeriodEnd (n : Nat) : Date := inForce.addMonths (60 * (n + 1))

/-- Art. 17(1): the report on the delegated powers, six months before the end of the first
    five-year period. -/
def delegationReportDue : Date := inForce.addMonths 54

/-- Art. 17(1): the first period ends on 24 April 2016 and the report is due by
    24 October 2015. -/
theorem delegation_dates :
    delegationPeriodEnd 0 = ⟨2016, 4, 24⟩ ∧ delegationReportDue = ⟨2015, 10, 24⟩ := by
  decide

/-- Art. 18(1), (3): a decision of the Parliament or the Council revoking the delegation. -/
structure Revocation where
  /-- Date of the decision. -/
  decided : Date
  /-- Art. 18(3): later date specified in the decision, if any. -/
  laterDate : Option Date
  deriving DecidableEq, Repr

/-- Art. 18(3): the revocation takes effect immediately or at the later date it specifies. -/
def Revocation.effective (r : Revocation) : Date :=
  match r.laterDate with
  | some d => if r.decided ≤ d then d else r.decided
  | none => r.decided

/-- Arts. 17(1), 18: the delegation is in force from 24 April 2011, extended tacitly by periods
    of five years, until a revocation takes effect. -/
def delegationActive (rev : Option Revocation) (d : Date) : Bool :=
  decide (inForce ≤ d) &&
    match rev with
    | some r => decide (d < r.effective)
    | none => true

/-- Art. 17(1), third sentence: without revocation the delegation never lapses. -/
theorem delegation_extended (d : Date) (h : inForce ≤ d) : delegationActive none d = true := by
  simp [delegationActive, h]

/-- Art. 18(3): once the revocation has taken effect, no delegated act can be adopted. -/
theorem revoked_inactive (r : Revocation) (d : Date) (h : r.effective ≤ d) :
    delegationActive (some r) d = false := by
  have : ¬ d < r.effective := fun h' =>
    Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (show d.toDays < r.effective.toDays from h')
      (show r.effective.toDays ≤ d.toDays from h))
  simp [delegationActive, this]

/-- Art. 18(3): the delegated act was already in force when the revocation took effect, so the
    revocation does not affect its validity. (The text says nothing of acts not yet in force at
    that date; this function does not decide their fate.) -/
def unaffectedByRevocation (r : Revocation) (enteredIntoForce : Date) : Bool :=
  decide (enteredIntoForce < r.effective)

/-- Arts. 17(1), 18(3): an act that entered into force after 24 April 2011 and before the
    revocation took effect was in force under an active delegation and keeps its validity. -/
theorem in_force_acts_unaffected (r : Revocation) (e : Date) (h1 : inForce ≤ e)
    (h2 : e < r.effective) :
    delegationActive (some r) e = true ∧ unaffectedByRevocation r e = true := by
  simp [delegationActive, unaffectedByRevocation, h1, h2]

/-- Art. 18(3): the revocation never takes effect before it is decided. -/
theorem decided_le_effective (r : Revocation) : r.decided ≤ r.effective := by
  unfold Revocation.effective
  split
  · split
    · assumption
    · exact Nat.le_refl _
  · exact Nat.le_refl _

end EuLaw.Health.CrossBorderHealthcareRights

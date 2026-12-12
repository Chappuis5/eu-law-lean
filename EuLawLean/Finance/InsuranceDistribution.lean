import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.MiFID

/-!
# Insurance Distribution Directive (EU) 2016/97 (partial)

Directive (EU) 2016/97 of the European Parliament and of the Council of 20 January 2016 on
insurance distribution (recast), OJ L 26, 2.2.2016, p. 19,
ELI http://data.europa.eu/eli/dir/2016/97/oj.

## Version used

Consolidated version 02016L0097-20241009 (CELLAR), which incorporates M1 Directive (EU)
2018/411 (dates of transposition and application, Arts. 42 and 44), M2 Commission Delegated
Regulation (EU) 2019/1935 (first indexation of the amounts of Art. 10(4) and (6)), M3 Directive
(EU) 2023/2864 (ESAP, Art. 40a) and M4 Commission Delegated Regulation (EU) 2024/896 (second
indexation of the amounts of Art. 10(4) and (6), applicable from 9 October 2024, the date of the
consolidation). CELLAR records no amending act later than 2024/896, so this text is the text
applicable on 11 December 2026. Pending proposals were not checked against their
text; none is modelled.

## Checked figures and rules

* Art. 1(3): ancillary insurance intermediaries are outside the Directive where the insurance is
  complementary to a good or service and covers (a)(i) breakdown, loss of or damage to the good,
  or non-use of the service, or (a)(ii) baggage and other risks linked to travel booked with
  that provider, and (b) the premium does not exceed EUR 600 on a pro rata annual basis or,
  (c) by derogation, EUR 200 per person where the service lasts three months or less.
* Art. 1(4): even then, the insurance undertaking or intermediary ensures pre-contractual
  identity and complaints information, arrangements for Arts. 17 and 24 and the demands and
  needs test, and the IPID of Art. 20(5). Art. 1(6): risks and commitments outside the Union are
  excluded.
* Art. 2(1)(3), (4), (8), (17) and Art. 2(2): insurance intermediary, ancillary insurance
  intermediary (never a credit institution or investment firm), insurance distributor,
  insurance-based investment product and the activities that are not distribution.
* Art. 3(1): intermediaries register in their home Member State, undertakings do not;
  Art. 3(5): applications dealt with within three months of a complete application;
  Art. 3(6)(a): holdings that exceed 10 % are disclosed for registration.
* Art. 4(2): the home authority forwards a services notification within one month; Arts. 4(3)
  and 6(4): changes notified at least one month before they are implemented.
* Art. 6(2) and (3): the home authority forwards a branch notification, or gives reasons for its
  refusal, within one month; the host authority communicates its general good rules within one
  month of receipt, and without a communication within that period the branch may be
  established.
* Art. 10(2): at least 15 hours of professional training or development per year for
  intermediaries and employees of undertakings and intermediaries (not set for ancillary
  intermediaries, whose requirements the Member States adjust); Annex I lists the minimum
  knowledge per line of business.
* Art. 10(3): good repute; Art. 10(4): professional indemnity insurance of at least
  EUR 1 564 610 per claim and EUR 2 315 610 per year in aggregate (amounts as indexed by
  Delegated Regulation (EU) 2024/896), unless provided by the undertaking represented;
  Art. 10(5): ancillary intermediaries at a national level; Art. 10(6)(b): financial capacity of
  4 % of annual premiums received, at least EUR 23 480.
* Art. 10(7): EIOPA reviews the amounts by 31 December 2017 and every five years thereafter;
  draft standards by 30 June 2018 and every five years thereafter; amounts rounded up to the
  nearest multiple of EUR 10.
* Art. 17(3): no remuneration or sales target giving an incentive to recommend a product when a
  better product could be offered.
* Arts. 18, 19 and 21: pre-contractual disclosures of intermediaries, undertakings and ancillary
  intermediaries; Art. 19(1)(a) and (b): holdings of 10 % or more; Art. 19(2): fee amount.
* Art. 20: demands and needs, personalised recommendation when advice is given, IPID for
  non-life products with the nine items of Art. 20(8) and the title of Art. 20(7)(f).
* Art. 22(1): no Arts. 18 to 20 information for large risks; Member State option for professional
  clients (Arts. 29 and 30 information).
* Art. 23: paper by default; another durable medium if appropriate and chosen; a website if
  personally addressed or appropriate, consented, notified and kept accessible; an e-mail
  address is evidence of regular access to the internet.
* Art. 24(3): the good or service must be offered separately, except for investment services,
  credit agreements and payment accounts.
* Arts. 26 and 30: suitability when advice is given; otherwise appropriateness, with warnings;
  execution-only only where the Member State uses the derogation and the product is non-complex
  (exposure only to instruments non-complex under Directive 2014/65/EU, reusing
  `EuLaw.Finance.MiFID.ExecInstrument.nonComplex`), the sale is at the customer's initiative, the
  customer was warned and Arts. 27 and 28 are complied with; Art. 30(5): suitability statement
  before conclusion, or after it for distance contracts with consent and an option to delay.
* Art. 28(2): disclosure of conflicts when the arrangements are not sufficient; Art. 29(2) and
  (3): third-party inducements.
* Art. 33: breaches; measures for breaches on insurance-based investment products (public
  statement, order, withdrawal, management ban, pecuniary sanctions of at least EUR 5 000 000 or
  up to 5 % of turnover for legal persons, at least EUR 700 000 for natural persons, or twice
  the profit) and for other breaches (order, withdrawal).
* Art. 40a: sanctions information on ESAP from 10 January 2030. Art. 41: Commission report by
  23 February 2021, EIOPA reports by 23 February 2020 and at least every two years thereafter.
  Art. 42 (as amended by 2018/411): transposition by 1 July 2018, application from
  1 October 2018. Art. 43: Chapter IIIA of Directive 2002/92/EC deleted from 23 February 2016.
  Art. 44: Directive 2002/92/EC repealed from 1 October 2018. Art. 45: entry into force on the
  twentieth day following publication on 2 February 2016, that is 22 February 2016.

## Case law

* C-633/20, judgment of 29 September 2022 (operative part read): Art. 2(1)(1), (3) and (8)
  cover a legal person that, for payment received from its customers, offers them membership of
  a group insurance policy it has subscribed to as policyholder. Modelled by
  `role_ignores_policyholder` and `groupPolicySeller_is_intermediary`.

## Assumptions

* Art. 1(3)(c) replaces point (b) for services of three months or less ("by way of derogation"):
  the EUR 200 per person test applies instead of, not in addition to, the EUR 600 test.
* Art. 1(3)(a)(ii): travel booked with the provider is a service, so baggage and travel risks
  qualify only when the insurance complements a service.
* The three months of Art. 1(3)(c) run from the first to the last day of the service, compared
  with `Date.addMonths`. The pro rata annual premium of Art. 1(3)(b) is the premium times 365
  divided by the days of cover, rounded down (`proRataAnnual`).
* Arts. 3(5), 4(2) and 6(2) and (3): periods computed under Regulation 1182/71 from the day of
  receipt. Arts. 4(3) and 6(4): "at least one month before" is read as: the change is
  implemented no earlier than one calendar month after the notification.
* Art. 10(6)(b): 4 % of premiums is rounded up to the cent.
* Art. 19(1)(a) and (b): the intermediary always states whether it has such a holding; the
  model returns whether a holding must be revealed (10 % or more).
* Art. 22(1) also relieves ancillary intermediaries of the Art. 21 information for large risks,
  since Art. 21 refers to points of Arts. 18 and 19.
* Art. 33(2)(e) and (f): the minimum maximum amounts are given as constants; the way the
  alternatives combine is left to national law and not computed.
* Qualitative duties (good repute, best interests, appropriateness of a product, detrimental
  impact of an inducement) are Boolean inputs.

Not modelled: reinsurance distribution, Arts. 5, 7 to 9 (host powers), 11 to 16 (general good
rules, authorities, cooperation, complaints, redress, use of registered intermediaries), 25
(product oversight), 27, 31, 32, 34 to 40 (sanctions procedure, data protection, delegated
acts) and the details of the IPID format.
-/

namespace EuLaw.Finance.InsuranceDistribution

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Finance.MiFID (ExecInstrument)

/-! ## Units and dates -/

/-- Helper for Arts. 1(3), 10 and 33: an amount of `n` whole euro, in cents. -/
def eur (n : Nat) : Nat := n * 100

/-- Art. 45: publication in the Official Journal (OJ L 26, 2.2.2016). -/
def published : Date := ⟨2016, 2, 2⟩

/-- Art. 45: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 45: the Directive entered into force on 22 February 2016. -/
theorem inForce_eq : inForce = ⟨2016, 2, 22⟩ := by decide

/-- Art. 43: Chapter IIIA of Directive 2002/92/EC is deleted with effect from 23 February 2016. -/
def chapterIIIADeleted : Date := ⟨2016, 2, 23⟩

/-- Art. 42(1) as amended by Directive (EU) 2018/411: transposition by 1 July 2018. -/
def transpositionDeadline : Date := ⟨2018, 7, 1⟩

/-- Art. 42(1) as amended by Directive (EU) 2018/411: application from 1 October 2018. -/
def applicationDate : Date := ⟨2018, 10, 1⟩

/-- Art. 44 as amended by Directive (EU) 2018/411: Directive 2002/92/EC is repealed with effect
    from 1 October 2018, the day the Member States apply this Directive. -/
def repeal2002_92 : Date := ⟨2018, 10, 1⟩

/-- Arts. 42 and 44: the repeal of Directive 2002/92/EC coincides with the application of this
    Directive, so there is no gap and no overlap. -/
theorem repeal_eq_application : repeal2002_92 = applicationDate := rfl

/-- Art. 41(1) and (2): Commission report on Art. 1 and review by 23 February 2021. -/
def commissionReview : Date := ⟨2021, 2, 23⟩

/-- Art. 41(4): EIOPA report by 23 February 2020 and at least every two years thereafter; `k`
    counts the reports from 0. -/
def eiopaReportDeadline (k : Nat) : Date := ⟨2020 + 2 * k, 2, 23⟩

/-- Art. 40a: sanctions information is made accessible on ESAP from 10 January 2030. -/
def esapStart : Date := ⟨2030, 1, 10⟩

/-- Art. 40a: whether the ESAP obligation applies on day `d`. -/
def esapApplies (d : Date) : Bool := decide (esapStart ≤ d)

/-! ## Art. 2: definitions -/

/-- Art. 2(1)(1) and Art. 2(2): an activity, to decide whether it is insurance distribution. -/
inductive Activity where
  /-- Art. 2(1)(1): advising on contracts of insurance. -/
  | advising
  /-- Art. 2(1)(1): proposing contracts of insurance. -/
  | proposing
  /-- Art. 2(1)(1): other work preparatory to the conclusion. -/
  | preparatoryWork
  /-- Art. 2(1)(1): concluding contracts of insurance. -/
  | concluding
  /-- Art. 2(1)(1): assisting in the administration and performance, in particular claims. -/
  | assistingAdministration
  /-- Art. 2(1)(1): comparison or ranking through a website or other media; distribution only
      when the customer can conclude a contract directly or indirectly. -/
  | comparisonWebsite (customerCanConclude : Bool)
  /-- Art. 2(2)(a): incidental information in another professional activity. -/
  | incidentalInformation (additionalSteps : Bool)
  /-- Art. 2(2)(b): professional management of an undertaking's claims. -/
  | claimsManagementForUndertaking
  /-- Art. 2(2)(b): loss adjusting and expert appraisal of claims. -/
  | lossAdjusting
  /-- Art. 2(2)(c): mere provision of data on potential policyholders. -/
  | dataOnPotentialPolicyholders (additionalSteps : Bool)
  /-- Art. 2(2)(d): mere provision of information on products or distributors. -/
  | productInformation (additionalSteps : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(1)(1) and Art. 2(2): the activity is insurance distribution. The exclusions of
    Art. 2(2)(a), (c) and (d) cease to apply once additional steps are taken. -/
def Activity.isDistribution : Activity → Bool
  | .comparisonWebsite c => c
  | .incidentalInformation s => s
  | .claimsManagementForUndertaking => false
  | .lossAdjusting => false
  | .dataOnPotentialPolicyholders s => s
  | .productInformation s => s
  | _ => true

/-- Art. 2(1)(3), (4), (6) and (8): the role of a person in insurance distribution. -/
inductive Role where
  /-- Art. 2(1)(6): an insurance undertaking (its employees act for it). -/
  | insuranceUndertaking
  /-- Art. 2(1)(3): an insurance intermediary. -/
  | insuranceIntermediary
  /-- Art. 2(1)(4): an ancillary insurance intermediary. -/
  | ancillaryIntermediary
  /-- Not an insurance distributor within Art. 2(1)(8). -/
  | notDistributor
  deriving DecidableEq, Repr

/-- Art. 2(1)(3) and (4): the facts about a person relevant to its role. -/
structure Person where
  /-- Art. 2(1)(3): an insurance or reinsurance undertaking, or one of its employees. -/
  insurer : Bool
  /-- Art. 2(1)(4): a credit institution or investment firm (Regulation 575/2013). -/
  creditOrInvestmentFirm : Bool
  /-- Art. 2(1)(3) and (9): acts for remuneration of any kind, whoever pays it. -/
  remunerated : Bool
  /-- Art. 2(1)(1): carries out insurance distribution (see `Activity.isDistribution`). -/
  distributes : Bool
  /-- Art. 2(1)(4)(a): the principal professional activity is other than insurance
      distribution. -/
  principalActivityOther : Bool
  /-- Art. 2(1)(4)(b): only distributes products complementary to a good or service. -/
  onlyComplementary : Bool
  /-- Art. 2(1)(4)(c): the products cover life or liability risks that do not complement the
      principal activity. -/
  lifeOrLiabilityNotComplementary : Bool
  /-- C-633/20: the person is itself the policyholder of a group policy (irrelevant). -/
  policyholder : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(4)(a) to (c): the three conditions of an ancillary insurance intermediary. -/
def Person.ancillaryConditions (p : Person) : Bool :=
  p.principalActivityOther && p.onlyComplementary && !p.lifeOrLiabilityNotComplementary

/-- Art. 2(1)(3), (4) and (6): the role of a person. -/
def Person.role (p : Person) : Role :=
  if p.insurer then .insuranceUndertaking
  else if !(p.distributes && p.remunerated) then .notDistributor
  else if !p.creditOrInvestmentFirm && p.ancillaryConditions then .ancillaryIntermediary
  else .insuranceIntermediary

/-- Art. 2(1)(4): a credit institution or investment firm is never an ancillary insurance
    intermediary; when it distributes for remuneration it is an insurance intermediary. -/
theorem credit_never_ancillary (p : Person) (h : p.creditOrInvestmentFirm = true) :
    p.role ≠ .ancillaryIntermediary := by
  unfold Person.role
  by_cases h1 : p.insurer = true <;>
    by_cases h2 : (p.distributes && p.remunerated) = true <;> simp [h1, h2, h]

/-- Art. 2(1)(3): without remuneration there is no intermediary. -/
theorem unremunerated_not_intermediary (p : Person) (h : p.remunerated = false) :
    p.role ≠ .insuranceIntermediary := by
  unfold Person.role
  by_cases h1 : p.insurer = true <;> simp [h1, h]

/-- Art. 2(1)(3) and (8), C-633/20: being the policyholder of the group policy does not change
    the role of a person. -/
theorem role_ignores_policyholder (p : Person) (b : Bool) :
    ({ p with policyholder := b }).role = p.role := rfl

/-- C-633/20: a company that offers its customers, for a payment it receives from them,
    membership of a group travel insurance policy it has subscribed to. -/
def groupPolicySeller : Person :=
  { insurer := false, creditOrInvestmentFirm := false, remunerated := true, distributes := true,
    principalActivityOther := false, onlyComplementary := false,
    lifeOrLiabilityNotComplementary := false, policyholder := true }

/-- Art. 2(1)(3), C-633/20: such a company is an insurance intermediary. -/
theorem groupPolicySeller_is_intermediary :
    groupPolicySeller.role = .insuranceIntermediary := by decide

/-- Art. 2(1)(17): classes excluded from insurance-based investment products, or `other`. -/
inductive ProductClass where
  /-- Art. 2(1)(17)(a): non-life products (Annex I to Directive 2009/138/EC). -/
  | nonLife
  /-- Art. 2(1)(17)(b): life contracts paying only on death or incapacity. -/
  | deathOrIncapacityOnly
  /-- Art. 2(1)(17)(c): pension products recognised under national law. -/
  | recognisedPension
  /-- Art. 2(1)(17)(d): officially recognised occupational pension schemes. -/
  | occupationalPension
  /-- Art. 2(1)(17)(e): individual pension products with mandatory employer contribution. -/
  | mandatoryEmployerPension
  /-- Any other insurance product. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(17): an insurance product. -/
structure Product where
  /-- Art. 2(1)(17)(a) to (e): its class. -/
  cls : ProductClass
  /-- Art. 2(1)(17): it offers a maturity or surrender value. -/
  maturityOrSurrenderValue : Bool
  /-- Art. 2(1)(17): that value is wholly or partly exposed to market fluctuations. -/
  marketExposed : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(17): the product is an insurance-based investment product. -/
def Product.isIbip (p : Product) : Bool :=
  p.maturityOrSurrenderValue && p.marketExposed && p.cls == .other

/-- Art. 2(1)(17): a unit-linked contract with a surrender value is an IBIP, a pension product
    recognised under national law is not. -/
theorem ibip_examples :
    (Product.mk .other true true).isIbip = true ∧
      (Product.mk .recognisedPension true true).isIbip = false := by decide

/-! ## Art. 1: scope and the ancillary intermediary exemption -/

/-- Art. 1(3)(a): what the insurance complements. -/
inductive Supplied where
  /-- A good supplied by the provider. -/
  | good
  /-- A service supplied by the provider, from its first to its last day. -/
  | service (start finish : Date)
  deriving DecidableEq, Repr

/-- Art. 1(3)(a): the risk covered. -/
inductive Risk where
  /-- Art. 1(3)(a)(i): breakdown, loss of or damage to the good. -/
  | breakdownLossDamage
  /-- Art. 1(3)(a)(i): non-use of the service. -/
  | nonUse
  /-- Art. 1(3)(a)(ii): damage to or loss of baggage and other travel risks. -/
  | baggageOrTravel
  /-- Any other risk (for instance life or liability). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(3): the facts of a sale by an ancillary insurance intermediary. -/
structure AncillaryCase where
  /-- Art. 1(3)(a): the good or service complemented. -/
  complement : Supplied
  /-- Art. 1(3)(a): the risk covered. -/
  risk : Risk
  /-- Art. 1(3)(b): the premium on a pro rata annual basis, in cents. -/
  annualisedPremium : Nat
  /-- Art. 1(3)(c): the premium paid per person, in cents. -/
  premiumPerPerson : Nat
  deriving DecidableEq, Repr

/-- Art. 1(3)(b): the premium on a pro rata annual basis (Assumptions: days of cover, rounded
    down; a cover of zero days is taken as is). -/
def proRataAnnual (premium coverDays : Nat) : Nat :=
  if coverDays = 0 then premium else premium * 365 / coverDays

/-- Art. 1(3)(c): the insurance complements a service of three months or less. -/
def Supplied.shortService : Supplied → Bool
  | .good => false
  | .service s f => decide (f ≤ s.addMonths 3)

/-- Art. 1(3)(a): the risk covered is one of those of points (i) and (ii). -/
def AncillaryCase.coverEligible (c : AncillaryCase) : Bool :=
  match c.complement, c.risk with
  | .good, .breakdownLossDamage => true
  | .service _ _, .nonUse => true
  | .service _ _, .baggageOrTravel => true
  | _, _ => false

/-- Art. 1(3)(b) and (c): EUR 600 per year, or EUR 200 per person for a service of three months
    or less. -/
def AncillaryCase.premiumEligible (c : AncillaryCase) : Bool :=
  if c.complement.shortService then decide (c.premiumPerPerson ≤ eur 200)
  else decide (c.annualisedPremium ≤ eur 600)

/-- Art. 1(3): all conditions on the sale are met. -/
def AncillaryCase.conditionsMet (c : AncillaryCase) : Bool :=
  c.coverEligible && c.premiumEligible

/-- Art. 1(3): the Directive does not apply to the ancillary insurance intermediary for this
    sale. -/
def exempt (p : Person) (c : AncillaryCase) : Bool :=
  p.role == .ancillaryIntermediary && c.conditionsMet

/-- Art. 1(1), (3) and (6): the Directive applies to the distribution by this person. -/
def applies (p : Person) (c : AncillaryCase) (riskInUnion : Bool) : Bool :=
  riskInUnion && p.role != .notDistributor && !exempt p c

/-- Art. 1(3): only ancillary insurance intermediaries can be exempt. -/
theorem exempt_only_ancillary (p : Person) (c : AncillaryCase) (h : exempt p c = true) :
    p.role = .ancillaryIntermediary := by
  simp [exempt] at h
  exact h.1

/-- Art. 1(3): an exempt sale never involves a credit institution or investment firm. -/
theorem exempt_not_credit (p : Person) (c : AncillaryCase) (h : exempt p c = true) :
    p.creditOrInvestmentFirm = false := by
  cases hc : p.creditOrInvestmentFirm
  · rfl
  · exact absurd (exempt_only_ancillary p c h) (credit_never_ancillary p hc)

/-- Art. 1(3)(b) and (c): a lower premium never loses the exemption. -/
theorem premiumEligible_mono (c : AncillaryCase) (a q : Nat) (ha : a ≤ c.annualisedPremium)
    (hq : q ≤ c.premiumPerPerson) (h : c.premiumEligible = true) :
    ({ c with annualisedPremium := a, premiumPerPerson := q }).premiumEligible = true := by
  obtain ⟨comp, r, ap, pp⟩ := c
  simp only at ha hq
  simp only [AncillaryCase.premiumEligible] at h ⊢
  cases hs : comp.shortService <;> simp [hs, eur] at h ⊢ <;>
    exact decide_eq_true (by have := of_decide_eq_true h; omega)

/-- Art. 1(6): the Directive never applies to risks located outside the Union. -/
theorem outside_union (p : Person) (c : AncillaryCase) : applies p c false = false := rfl

/-- Art. 1(4): duties that remain with the insurance undertaking or intermediary when it
    distributes through an exempt ancillary intermediary. -/
inductive ResidualDuty where
  /-- Art. 1(4)(a): identity, address and complaints procedures, before the contract. -/
  | identityAndComplaints
  /-- Art. 1(4)(b): arrangements for Arts. 17 and 24 and the demands and needs. -/
  | conductAndDemandsAndNeeds
  /-- Art. 1(4)(c): the IPID of Art. 20(5), before the contract. -/
  | ipid
  deriving DecidableEq, Repr

/-- Art. 1(4): the duties that remain for an exempt sale. -/
def residualDuties (p : Person) (c : AncillaryCase) : List ResidualDuty :=
  if exempt p c then [.identityAndComplaints, .conductAndDemandsAndNeeds, .ipid] else []

/-! ## Art. 3: registration -/

/-- Art. 3(1): the person must be registered with its home Member State; undertakings and their
    employees need not register, and an exempt ancillary sale is outside the Directive. -/
def registrationRequired (p : Person) (c : AncillaryCase) : Bool :=
  match p.role with
  | .insuranceIntermediary => true
  | .ancillaryIntermediary => !exempt p c
  | _ => false

/-- Art. 3(1): insurance undertakings never have to register. -/
theorem undertaking_not_registered (p : Person) (c : AncillaryCase) (h : p.insurer = true) :
    registrationRequired p c = false := by
  simp [registrationRequired, Person.role, h]

/-- Art. 3(5): last day for dealing with a complete application, three months after its
    submission (Regulation 1182/71). -/
def registrationDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.months 3)

/-- Art. 3(5): the deadline is never earlier than three calendar months. -/
theorem registrationDeadline_after (hol : List Date) (c : Date) :
    (c.addMonths 3).toDays ≤ registrationDeadline hol c :=
  lastDay_le_periodEnd hol c (.months 3)

/-- Art. 3(5): the deadline falls on a working day. -/
theorem registrationDeadline_isWorking (hol : List Date) (c : Date) :
    isWorkingDay hol (registrationDeadline hol c) = true :=
  periodEnd_isWorking hol c _

/-- Art. 3(6)(a): a holding in the intermediary, in basis points of capital or voting rights,
    must be reported for registration when it exceeds 10 %. -/
def holdingReportedForRegistration (bp : Nat) : Bool := decide (bp > 1000)

/-! ## Arts. 4 and 6: freedom to provide services and freedom of establishment -/

/-- Art. 4(2): last day for the home authority to forward a services notification to the host
    authority, one month after receipt. -/
def servicesForwardDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 1)

/-- Art. 6(2) first subparagraph and Art. 6(3): last day for the home authority to forward a
    branch notification, or to give reasons for refusing to do so, one month after receipt. -/
def branchForwardDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 1)

/-- Art. 6(2) second subparagraph: last day for the host authority to communicate its general
    good rules, one month after receipt from the home authority. -/
def hostRulesDeadline (hol : List Date) (hostReceived : Date) : Nat :=
  periodEnd hol hostReceived (.months 1)

/-- Art. 6(2): the branch may start once the intermediary has been informed by the home
    authority, or, third subparagraph, once the host period has passed without a
    communication. -/
def branchMayStart (hol : List Date) (hostReceived : Date) (informed : Bool) (today : Date) :
    Bool :=
  informed || decide (hostRulesDeadline hol hostReceived < today.toDays)

/-- Art. 6(2) third subparagraph: the silence of the host authority does not block the branch. -/
theorem branchMayStart_after_silence (hol : List Date) (r t : Date)
    (h : hostRulesDeadline hol r < t.toDays) : branchMayStart hol r false t = true := by
  simp [branchMayStart, h]

/-- Arts. 4(2) and 6(2): a later receipt never gives an earlier deadline. -/
theorem servicesForwardDeadline_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (hol : List Date) : servicesForwardDeadline hol a ≤ servicesForwardDeadline hol b :=
  periodEnd_mono ha hb h hol _

/-- Arts. 4(3) and 6(4): a change notified on `notified` may be implemented on `change` (at
    least one month later). -/
def changeNoticeTimely (notified change : Date) : Bool :=
  decide (notified.addMonths 1 ≤ change)

/-- Arts. 4(3) and 6(4): an earlier notification is still timely. -/
theorem changeNotice_earlier {a b c : Date} (ha : a.Valid) (hb : b.Valid) (hab : a ≤ b)
    (h : changeNoticeTimely b c = true) : changeNoticeTimely a c = true := by
  simp only [changeNoticeTimely, decide_eq_true_eq] at *
  have h1 := Date.addMonths_mono ha hb hab 1
  show (a.addMonths 1).toDays ≤ c.toDays
  exact Nat.le_trans h1 h

/-! ## Art. 10: professional and organisational requirements -/

/-- Art. 10(2): the persons subject to continuing professional training. -/
inductive Trainee where
  /-- An insurance intermediary. -/
  | intermediary
  /-- A reinsurance intermediary. -/
  | reinsuranceIntermediary
  /-- An employee of an insurance or reinsurance undertaking. -/
  | undertakingEmployee
  /-- An employee of an insurance or reinsurance intermediary. -/
  | intermediaryEmployee
  /-- An ancillary insurance intermediary (requirements adjusted by the Member State). -/
  | ancillary
  deriving DecidableEq, Repr

/-- Art. 10(2) second subparagraph: at least 15 hours of training or development per year;
    no Union figure for ancillary intermediaries (fourth subparagraph). -/
def minimumCpdHours : Trainee → Option Nat
  | .ancillary => none
  | _ => some 15

/-- Art. 10(2): the yearly hours meet the Union floor (for ancillary intermediaries, the
    nationally adjusted requirement is an input). -/
def cpdCompliant (t : Trainee) (hours : Nat) (nationalOk : Bool) : Bool :=
  match minimumCpdHours t with
  | some m => decide (m ≤ hours)
  | none => nationalOk

/-- Art. 10(2): more training never breaks compliance. -/
theorem cpdCompliant_mono (t : Trainee) {a b : Nat} (hab : a ≤ b) (n : Bool)
    (h : cpdCompliant t a n = true) : cpdCompliant t b n = true := by
  cases t <;> simp_all [cpdCompliant, minimumCpdHours] <;> omega

/-- Annex I: lines of business. -/
inductive Line where
  /-- Annex I, I: non-life risks, classes 1 to 18 of Directive 2009/138/EC. -/
  | nonLife
  /-- Annex I, II: insurance-based investment products. -/
  | ibip
  /-- Annex I, III: life risks, Annex II to Directive 2009/138/EC. -/
  | life
  deriving DecidableEq, Repr

/-- Annex I: areas of minimum professional knowledge and competence. -/
inductive Knowledge where
  /-- Terms and conditions of the policies (with ancillary risks or guaranteed benefits). -/
  | termsAndConditions
  /-- Applicable law (consumer protection, tax, and so on). -/
  | applicableLaw
  /-- Claims handling. -/
  | claimsHandling
  /-- Complaints handling. -/
  | complaintsHandling
  /-- Assessing customer needs. -/
  | customerNeeds
  /-- The insurance market (and other relevant markets). -/
  | market
  /-- Business ethics standards. -/
  | businessEthics
  /-- Financial competency. -/
  | financialCompetency
  /-- Annex I, II(a): insurance-based investment products. -/
  | ibipProducts
  /-- Annex I, II(b): investment options for policyholders. -/
  | investmentOptions
  /-- Annex I, II(c): financial risks borne by policyholders. -/
  | policyholderRisks
  /-- Annex I, II(d): life policies and other savings products. -/
  | lifeAndSavings
  /-- Annex I, II(e) and III(b): the pension system. -/
  | pensionSystem
  /-- Annex I, II(j) and III(g): conflicts of interest management. -/
  | conflictsOfInterest
  deriving DecidableEq, Repr

/-- Annex I (Art. 10(2) sixth subparagraph): the minimum knowledge per line. -/
def annexI : Line → List Knowledge
  | .nonLife => [.termsAndConditions, .applicableLaw, .claimsHandling, .complaintsHandling,
      .customerNeeds, .market, .businessEthics, .financialCompetency]
  | .ibip => [.ibipProducts, .investmentOptions, .policyholderRisks, .lifeAndSavings,
      .pensionSystem, .applicableLaw, .market, .complaintsHandling, .customerNeeds,
      .conflictsOfInterest, .businessEthics, .financialCompetency]
  | .life => [.termsAndConditions, .pensionSystem, .applicableLaw, .market,
      .complaintsHandling, .customerNeeds, .conflictsOfInterest, .businessEthics,
      .financialCompetency]

/-- Annex I: conflicts of interest are required knowledge for IBIPs and life risks only; claims
    handling for non-life only. -/
theorem annexI_differences :
    (annexI .ibip).contains .conflictsOfInterest = true ∧
      (annexI .life).contains .conflictsOfInterest = true ∧
      (annexI .nonLife).contains .conflictsOfInterest = false ∧
      (annexI .nonLife).contains .claimsHandling = true ∧
      (annexI .life).contains .claimsHandling = false := by decide

/-- Art. 10(3) first subparagraph: good repute (Boolean inputs). -/
def goodRepute (cleanRecord bankruptNotRehabilitated : Bool) : Bool :=
  cleanRecord && !bankruptNotRehabilitated

/-- Art. 10(4) as amended by Delegated Regulation (EU) 2024/896: EUR 1 564 610 per claim. -/
def piiPerClaim : Nat := eur 1564610

/-- Art. 10(4) as amended by Delegated Regulation (EU) 2024/896: EUR 2 315 610 per year. -/
def piiAggregate : Nat := eur 2315610

/-- Art. 10(4) and (5): the professional indemnity cover held. -/
structure Pii where
  /-- Cover per claim, in cents. -/
  perClaim : Nat
  /-- Cover per year for all claims, in cents. -/
  aggregate : Nat
  /-- Art. 10(4): cover provided by the undertaking represented, or full responsibility taken. -/
  providedByPrincipal : Bool
  deriving DecidableEq, Repr

/-- Art. 10(4) and (5): the cover is sufficient; `nationalLevel` is the per-claim level set by
    the Member State for ancillary intermediaries. -/
def piiCompliant (r : Role) (nationalLevel : Nat) (p : Pii) : Bool :=
  match r with
  | .insuranceIntermediary =>
      p.providedByPrincipal || (decide (piiPerClaim ≤ p.perClaim) && decide (piiAggregate ≤ p.aggregate))
  | .ancillaryIntermediary => decide (nationalLevel ≤ p.perClaim)
  | _ => true

/-- Art. 10(4): the aggregate minimum exceeds the per-claim minimum. -/
theorem pii_aggregate_gt_claim : piiPerClaim < piiAggregate := by decide

/-- Art. 10(6)(b) as amended by Delegated Regulation (EU) 2024/896: minimum EUR 23 480. -/
def financialCapacityMin : Nat := eur 23480

/-- Art. 10(6)(b): permanent financial capacity of 4 % of annual premiums received (rounded up
    to the cent), at least EUR 23 480. -/
def financialCapacity (annualPremiums : Nat) : Nat :=
  max ((annualPremiums * 4 + 99) / 100) financialCapacityMin

/-- Art. 10(6)(b): never below the minimum. -/
theorem financialCapacity_ge_min (p : Nat) : financialCapacityMin ≤ financialCapacity p :=
  Nat.le_max_right _ _

/-- Art. 10(6)(b): more premiums never lower the requirement. -/
theorem financialCapacity_mono {a b : Nat} (h : a ≤ b) :
    financialCapacity a ≤ financialCapacity b := by
  unfold financialCapacity
  simp only [Nat.max_def]
  split <;> split <;> omega

/-- Art. 10(6)(b): up to EUR 587 000 of annual premiums, the fixed minimum applies. -/
theorem financialCapacity_floor {p : Nat} (h : p ≤ eur 587000) :
    financialCapacity p = financialCapacityMin := by
  unfold financialCapacity financialCapacityMin eur at *
  simp only [Nat.max_def]
  split <;> omega

/-- Art. 10(6) second subparagraph: forms of customer money protection. -/
inductive ProtectionForm where
  /-- Point (a): money paid to the intermediary is treated as paid to the undertaking. -/
  | agencyRule
  /-- Point (b): permanent financial capacity (`financialCapacity`). -/
  | financialCapacity
  /-- Point (c): strictly segregated customer accounts. -/
  | segregatedAccounts
  /-- Point (d): a guarantee fund. -/
  | guaranteeFund
  deriving DecidableEq, Repr

/-- Art. 10(6): one or more of the forms must be in place. -/
def customerMoneyProtected (forms : List ProtectionForm) : Bool := !forms.isEmpty

/-- Art. 10(7) first subparagraph: EIOPA review number `k` (from 0), by 31 December 2017 and
    every five years thereafter. -/
def reviewDeadline (k : Nat) : Date := ⟨2017 + 5 * k, 12, 31⟩

/-- Art. 10(7) third subparagraph: draft standards number `k` (from 0), by 30 June 2018 and
    every five years thereafter. -/
def draftStandardsDeadline (k : Nat) : Date := ⟨2018 + 5 * k, 6, 30⟩

/-- Art. 10(7): each review comes before the draft standards that follow it. -/
theorem review_before_standards (k : Nat) :
    (reviewDeadline k).key < (draftStandardsDeadline k).key := by
  simp only [reviewDeadline, draftStandardsDeadline, Date.key]
  omega

/-- Art. 10(7) second subparagraph: round an amount in cents up to the nearest multiple of
    EUR 10. -/
def roundUpTen (cents : Nat) : Nat := (cents + 999) / 1000 * 1000

/-- Art. 10(7): rounding up never lowers the amount and adds less than EUR 10. -/
theorem roundUpTen_bounds (x : Nat) : x ≤ roundUpTen x ∧ roundUpTen x < x + 1000 := by
  unfold roundUpTen
  omega

/-- Art. 10(7) second subparagraph: the base amount adapted by the change of the European index
    of consumer prices, given as a ratio in parts per million, then rounded up. -/
def indexedAmount (base ratioPpm : Nat) : Nat := roundUpTen (base * ratioPpm / 1000000)

/-! ## Arts. 17 to 24: information requirements and conduct of business -/

/-- Art. 17(3): a remuneration or sales target arrangement conflicts with the best interests
    duty when it is an incentive to recommend a product although a product better meeting the
    customer's needs could be offered. -/
def remunerationConflicts (incentiveToRecommend betterProductAvailable : Bool) : Bool :=
  incentiveToRecommend && betterProductAvailable

/-- Arts. 18, 19 and 21: pre-contractual disclosures. -/
inductive Disclosure where
  /-- Art. 18(a)(i) and (b)(i): identity, address and status. -/
  | identity
  /-- Art. 18(a)(ii) and (b)(ii): whether advice is provided. -/
  | whetherAdvice
  /-- Art. 18(a)(iii) and (b)(iii): complaints and out-of-court redress. -/
  | complaints
  /-- Art. 18(a)(iv): the register and how to verify registration. -/
  | register
  /-- Art. 18(a)(v): whether it represents the customer or acts for the undertaking. -/
  | actingFor
  /-- Art. 19(1)(a) and (b): holdings of 10 % or more in either direction. -/
  | holdings
  /-- Art. 19(1)(c): the basis of advice and, where relevant, the undertakings' names. -/
  | adviceBasis
  /-- Art. 19(1)(d): the nature of the remuneration. -/
  | remunerationNature
  /-- Art. 19(1)(e): fee, commission, other or combination. -/
  | remunerationBasis
  /-- Art. 19(2): the amount of the fee or how it is calculated. -/
  | feeAmount
  /-- Art. 19(4): the nature of the remuneration of the undertaking's employees. -/
  | employeeRemuneration
  deriving DecidableEq, Repr

/-- Arts. 18, 19, 21 and 22(1): the disclosures owed in good time before the contract. -/
def requiredDisclosures (r : Role) (largeRisk feePaidByCustomer : Bool) : List Disclosure :=
  if largeRisk then [] else
  match r with
  | .insuranceIntermediary =>
      [.identity, .whetherAdvice, .complaints, .register, .actingFor, .holdings, .adviceBasis,
        .remunerationNature, .remunerationBasis] ++ (if feePaidByCustomer then [.feeAmount] else [])
  | .ancillaryIntermediary => [.identity, .complaints, .register, .remunerationNature]
  | .insuranceUndertaking => [.identity, .whetherAdvice, .complaints, .employeeRemuneration]
  | .notDistributor => []

/-- Art. 21: the disclosures of an ancillary intermediary are a subset of those of an insurance
    intermediary. -/
theorem ancillary_disclosures_subset (l f : Bool) :
    (requiredDisclosures .ancillaryIntermediary l f).all
      (fun d => (requiredDisclosures .insuranceIntermediary l f).contains d) = true := by
  cases l <;> cases f <;> decide

/-- Art. 22(1): no Arts. 18 to 21 information for large risks. -/
theorem largeRisk_no_disclosures (r : Role) (f : Bool) : requiredDisclosures r true f = [] := rfl

/-- Art. 19(1)(a) and (b): a holding (basis points) must be revealed to the customer when it
    represents 10 % or more. -/
def holdingRevealedToCustomer (bp : Nat) : Bool := decide (bp ≥ 1000)

/-- Arts. 3(6)(a) and 19(1)(a): a holding reported for registration is also revealed to the
    customer. -/
theorem registration_holding_revealed (bp : Nat) (h : holdingReportedForRegistration bp = true) :
    holdingRevealedToCustomer bp = true := by
  simp [holdingReportedForRegistration, holdingRevealedToCustomer] at *
  omega

/-- Arts. 3(6)(a) and 19(1)(a) (counterexample to the converse): a holding of exactly 10 % is
    revealed to the customer but does not exceed 10 % for registration. -/
theorem exactly_ten_percent :
    holdingRevealedToCustomer 1000 = true ∧ holdingReportedForRegistration 1000 = false := by
  decide

/-- Art. 19(1)(c): the basis on which the intermediary works. -/
inductive AdviceBasis where
  /-- Point (i): advice on the basis of a fair and personal analysis. -/
  | fairAnalysis
  /-- Point (ii): contractually tied to one or more undertakings. -/
  | tied
  /-- Point (iii): neither tied nor giving fair-analysis advice. -/
  | neither
  deriving DecidableEq, Repr

/-- Art. 19(1)(c)(ii) and (iii): the names of the undertakings must be given. -/
def namesRequired : AdviceBasis → Bool
  | .fairAnalysis => false
  | _ => true

/-- Art. 19(1)(e): the type of remuneration. -/
inductive RemunerationBasis where
  /-- Point (i): a fee paid directly by the customer. -/
  | fee
  /-- Point (ii): a commission included in the premium. -/
  | commission
  /-- Point (iii): any other type, including an economic benefit. -/
  | other
  /-- Point (iv): a combination. -/
  | combination
  deriving DecidableEq, Repr

/-- Art. 19(1)(e): the basis to disclose, from the kinds of remuneration received. -/
def remunerationBasis (fee commission other : Bool) : Option RemunerationBasis :=
  match fee, commission, other with
  | false, false, false => none
  | true, false, false => some .fee
  | false, true, false => some .commission
  | false, false, true => some .other
  | _, _, _ => some .combination

/-- Art. 20(1) and Art. 22(1): what must be done before the conclusion of the contract. -/
inductive PreSaleStep where
  /-- Art. 20(1) first subparagraph: specify the demands and needs. -/
  | demandsAndNeeds
  /-- Art. 20(1) third subparagraph: personalised recommendation when advice is given. -/
  | personalisedRecommendation
  /-- Art. 20(4): relevant product information in a comprehensible form. -/
  | productInformation
  /-- Art. 20(5): the insurance product information document for non-life products. -/
  | ipid
  deriving DecidableEq, Repr

/-- Art. 20(1), (4) and (5), Art. 22(1): the pre-sale steps. -/
def preSaleSteps (advice nonLife largeRisk : Bool) : List PreSaleStep :=
  if largeRisk then [] else
  [.demandsAndNeeds] ++ (if advice then [.personalisedRecommendation] else []) ++
    [.productInformation] ++ (if nonLife then [.ipid] else [])

/-- Art. 20(5): an IPID is due for a non-life product that is not a large risk. -/
theorem ipid_for_nonLife (a : Bool) : (preSaleSteps a true false).contains .ipid = true := by
  cases a <;> decide

/-- Art. 20(8): the contents of the insurance product information document. -/
inductive IpidItem where
  /-- Point (a): type of insurance. -/
  | typeOfInsurance
  /-- Point (b): summary of the cover, insured sum, geographical scope, excluded risks. -/
  | coverSummary
  /-- Point (c): means and duration of premium payments. -/
  | premiumPayment
  /-- Point (d): main exclusions. -/
  | mainExclusions
  /-- Point (e): obligations at the start of the contract. -/
  | obligationsAtStart
  /-- Point (f): obligations during the term. -/
  | obligationsDuringTerm
  /-- Point (g): obligations when a claim is made. -/
  | obligationsOnClaim
  /-- Point (h): term, start and end dates. -/
  | term
  /-- Point (i): means of terminating the contract. -/
  | termination
  deriving DecidableEq, Repr

/-- Art. 20(8): the nine required items. -/
def ipidItems : List IpidItem :=
  [.typeOfInsurance, .coverSummary, .premiumPayment, .mainExclusions, .obligationsAtStart,
    .obligationsDuringTerm, .obligationsOnClaim, .term, .termination]

/-- Art. 20(7)(f): the title at the top of the first page. -/
def ipidTitle : String := "insurance product information document"

/-- Art. 20(7)(f) and (8): an IPID with the title and every item. -/
def ipidComplete (title : String) (items : List IpidItem) : Bool :=
  title == ipidTitle && ipidItems.all items.contains

/-- Art. 23: the medium of the information. -/
inductive Medium where
  /-- Art. 23(1)(a): paper. -/
  | paper
  /-- Art. 23(2)(a) and (4): a durable medium other than paper. -/
  | durableMedium
  /-- Art. 23(2)(b) and (5): a website. -/
  | website
  deriving DecidableEq, Repr

/-- Art. 23(4) to (6): facts for the choice of medium. -/
structure MediumFacts where
  /-- Art. 23(6): evidence of regular access to the internet. -/
  regularInternetAccess : Bool
  /-- Art. 23(6): the customer gave an e-mail address for the business. -/
  emailGiven : Bool
  /-- Art. 23(4)(b): offered the choice and chose the durable medium. -/
  choseDurableMedium : Bool
  /-- Art. 23(5): the information is addressed personally to the customer. -/
  personallyAddressed : Bool
  /-- Art. 23(5)(b): consent to the website. -/
  consentedToWebsite : Bool
  /-- Art. 23(5)(c): notified electronically of the address and place. -/
  notified : Bool
  /-- Art. 23(5)(d): accessible for as long as reasonably needed. -/
  accessible : Bool
  deriving DecidableEq, Repr

/-- Art. 23(6): the medium is appropriate to the business. -/
def MediumFacts.appropriate (f : MediumFacts) : Bool := f.regularInternetAccess || f.emailGiven

/-- Art. 23(1), (2), (4) and (5): the information of Arts. 18, 19, 20 and 29 may be given on
    this medium. -/
def mediumAllowed (m : Medium) (f : MediumFacts) : Bool :=
  match m with
  | .paper => true
  | .durableMedium => f.appropriate && f.choseDurableMedium
  | .website =>
      f.personallyAddressed || (f.appropriate && f.consentedToWebsite && f.notified && f.accessible)

/-- Art. 23(3): a free paper copy on request whenever the medium is not paper. -/
def paperCopyOnRequest (m : Medium) : Bool := m != .paper

/-- Art. 23(1)(a): paper is always allowed. -/
theorem paper_allowed (f : MediumFacts) : mediumAllowed .paper f = true := rfl

/-- Art. 23(4) and (6): an e-mail address and the customer's choice suffice for a durable
    medium. -/
theorem email_durable (f : MediumFacts) (h1 : f.emailGiven = true)
    (h2 : f.choseDurableMedium = true) : mediumAllowed .durableMedium f = true := by
  simp [mediumAllowed, MediumFacts.appropriate, h1, h2]

/-- Art. 24(3): what the insurance is ancillary to. -/
inductive Bundle where
  /-- An investment service or activity (Directive 2014/65/EU). -/
  | investmentService
  /-- A credit agreement (Directive 2014/17/EU). -/
  | creditAgreement
  /-- A payment account (Directive 2014/92/EU). -/
  | paymentAccount
  /-- Any other good or service which is not insurance. -/
  | otherGoodOrService
  deriving DecidableEq, Repr

/-- Art. 24(3): the distributor must offer the good or service without the insurance. -/
def mustOfferSeparately : Bundle → Bool
  | .otherGoodOrService => true
  | _ => false

/-! ## Arts. 26 to 30: insurance-based investment products -/

/-- Art. 26: Chapter VI applies to sales of IBIPs by insurance intermediaries and undertakings. -/
def chapterVIApplies (r : Role) (p : Product) : Bool :=
  p.isIbip && (r == .insuranceIntermediary || r == .insuranceUndertaking)

/-- Art. 30(3)(a): the complexity of an IBIP. -/
inductive Complexity where
  /-- Point (i): exposure only to the listed instruments, under MiFID II, with a flag for a
      structure that makes the risks difficult to understand. -/
  | mifidExposure (underlying : List ExecInstrument) (difficultStructure : Bool)
  /-- Point (ii): other non-complex IBIPs (criteria of the delegated acts). -/
  | otherNonComplex
  /-- Any other IBIP. -/
  | complex

/-- Art. 30(3)(a): the IBIP is non-complex; point (i) reuses the MiFID II test of
    `ExecInstrument.nonComplex`. -/
def Complexity.nonComplex : Complexity → Bool
  | .mifidExposure u d => !u.isEmpty && u.all (fun i => i.nonComplex) && !d
  | .otherNonComplex => true
  | .complex => false

/-- Art. 30: the facts of an IBIP sale. -/
structure IbipSale where
  /-- Art. 30(1): advice is provided. -/
  advice : Bool
  /-- Art. 30(3)(a): the product's complexity. -/
  complexity : Complexity
  /-- Art. 30(3)(b): at the initiative of the customer. -/
  customerInitiative : Bool
  /-- Art. 30(3)(c): the customer was clearly warned that appropriateness is not assessed. -/
  warned : Bool
  /-- Art. 30(3)(d): Arts. 27 and 28 are complied with. -/
  conflictsComplied : Bool
  /-- Art. 30(3) second subparagraph: the Member State of the customer's habitual residence
      uses the derogation. -/
  derogationUsed : Bool

/-- Art. 30(3): the sale may proceed without the appropriateness test (execution-only). -/
def IbipSale.executionOnly (s : IbipSale) : Bool :=
  !s.advice && s.derogationUsed && s.complexity.nonComplex && s.customerInitiative &&
    s.warned && s.conflictsComplied

/-- Art. 30(1) to (3): the assessment owed. -/
inductive Assessment where
  /-- Art. 30(1): suitability. -/
  | suitability
  /-- Art. 30(2): appropriateness. -/
  | appropriateness
  /-- Art. 30(3): none. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 30(1) to (3): the assessment owed for an IBIP sale. -/
def requiredAssessment (s : IbipSale) : Assessment :=
  if s.advice then .suitability else if s.executionOnly then .none else .appropriateness

/-- Art. 30(1): advice always requires a suitability assessment. -/
theorem advice_suitability (s : IbipSale) (h : s.advice = true) :
    requiredAssessment s = .suitability := by
  simp [requiredAssessment, h]

/-- Art. 30(3)(a): execution-only requires a non-complex product. -/
theorem executionOnly_nonComplex (s : IbipSale) (h : requiredAssessment s = .none) :
    s.complexity.nonComplex = true := by
  unfold requiredAssessment at h
  by_cases ha : s.advice = true
  · simp [ha] at h
  · by_cases he : s.executionOnly = true
    · simp_all [IbipSale.executionOnly]
    · simp [ha, he] at h

/-- Art. 30(3)(b): execution-only requires the customer's initiative. -/
theorem executionOnly_initiative (s : IbipSale) (h : requiredAssessment s = .none) :
    s.customerInitiative = true := by
  unfold requiredAssessment at h
  by_cases ha : s.advice = true
  · simp [ha] at h
  · by_cases he : s.executionOnly = true
    · simp_all [IbipSale.executionOnly]
    · simp [ha, he] at h

/-- Art. 30(3)(a)(i) (counterexample): a unit-linked contract exposed to a derivative needs an
    appropriateness test even at the customer's initiative, with a warning, in a Member State
    using the derogation. -/
theorem derivative_exposure_appropriateness :
    requiredAssessment ⟨false, .mifidExposure [.ucits false, .complex] false, true, true, true,
      true⟩ = .appropriateness := by decide

/-- Art. 30(3) (non-vacuity): a contract exposed only to non-structured UCITS, bought at the
    customer's initiative after a warning, can be sold execution-only. -/
theorem ucits_executionOnly :
    requiredAssessment ⟨false, .mifidExposure [.ucits false] false, true, true, true, true⟩ =
      .none := by decide

/-- Art. 30(2): the outcome of an appropriateness assessment. -/
inductive Appropriateness where
  /-- The product is appropriate. -/
  | proceed
  /-- Art. 30(2) second subparagraph: warn that the product is not appropriate. -/
  | warnNotAppropriate
  /-- Art. 30(2) third subparagraph: warn that appropriateness cannot be determined. -/
  | warnCannotDetermine
  deriving DecidableEq, Repr

/-- Art. 30(2): outcome from the information received. -/
def appropriatenessOutcome (infoSufficient appropriate : Bool) : Appropriateness :=
  if !infoSufficient then .warnCannotDetermine
  else if appropriate then .proceed else .warnNotAppropriate

/-- Art. 30(5) third subparagraph: the suitability statement may follow the conclusion only for
    a distance contract, with the customer's consent and after an option to delay. -/
def statementAfterConclusionAllowed (distance consent optionToDelay : Bool) : Bool :=
  distance && consent && optionToDelay

/-- Art. 28(2): conflicts must be disclosed (on a durable medium, Art. 28(3)) when the
    arrangements of Art. 27 are not sufficient. -/
def conflictDisclosureRequired (arrangementsSufficient : Bool) : Bool := !arrangementsSufficient

/-- Art. 29(2) and (3), Art. 22(3): a fee, commission or non-monetary benefit. -/
structure Inducement where
  /-- Paid or provided by the customer or a person on its behalf. -/
  fromCustomer : Bool
  /-- Art. 29(2)(a): detrimental impact on the quality of the service. -/
  detrimental : Bool
  /-- Art. 29(2)(b): impairs the duty to act in the customer's best interests. -/
  impairsBestInterests : Bool
  /-- Arts. 22(3) and 29(3): prohibited by the Member State. -/
  nationalBan : Bool
  deriving DecidableEq, Repr

/-- Art. 29(2) and (3): the inducement is permitted. -/
def inducementPermitted (i : Inducement) : Bool :=
  i.fromCustomer || (!i.nationalBan && !i.detrimental && !i.impairsBestInterests)

/-- Art. 22(1) second subparagraph: the Arts. 29 and 30 information is owed, unless the Member
    State exempts professional clients (Directive 2014/65/EU). -/
def ibipInformationOwed (professionalClient memberStateOption : Bool) : Bool :=
  !(professionalClient && memberStateOption)

/-! ## Art. 33: breaches and sanctions -/

/-- Art. 33(1): the breaches. -/
inductive Breach where
  /-- Point (a): failure to register. -/
  | unregistered
  /-- Point (b): using the services of unregistered persons. -/
  | usingUnregistered
  /-- Point (c): registration obtained by false statements. -/
  | irregularRegistration
  /-- Point (d): failure to meet Art. 10. -/
  | professionalRequirements
  /-- Point (e): conduct of business on insurance-based investment products. -/
  | ibipConduct
  /-- Point (f): conduct of business on other products. -/
  | otherConduct
  deriving DecidableEq, Repr

/-- Art. 33(2) and (3): the measures. -/
inductive Measure where
  /-- Art. 33(2)(a): public statement. -/
  | publicStatement
  /-- Arts. 33(2)(b) and 33(3)(a): order to cease and desist. -/
  | ceaseAndDesist
  /-- Arts. 33(2)(c) and 33(3)(b): withdrawal of the registration. -/
  | withdrawal
  /-- Art. 33(2)(d): temporary management ban. -/
  | managementBan
  /-- Art. 33(2)(e) and (f): administrative pecuniary sanctions. -/
  | pecuniary
  deriving DecidableEq, Repr

/-- Art. 33(2) and (3): the minimum set of measures available for a breach. -/
def minimumMeasures : Breach → List Measure
  | .ibipConduct => [.publicStatement, .ceaseAndDesist, .withdrawal, .managementBan, .pecuniary]
  | _ => [.ceaseAndDesist, .withdrawal]

/-- Art. 33(2) and (3): every measure for other breaches is also available for IBIP breaches. -/
theorem measures_subset (b : Breach) :
    (minimumMeasures b).all (fun m => (minimumMeasures .ibipConduct).contains m) = true := by
  cases b <;> decide

/-- Art. 33(2)(e)(i): legal persons, at least EUR 5 000 000. -/
def legalPersonFixed : Nat := eur 5000000

/-- Art. 33(2)(e)(i): legal persons, up to 5 % of annual turnover, in basis points. -/
def legalPersonTurnoverBp : Nat := 500

/-- Art. 33(2)(f)(i): natural persons, at least EUR 700 000. -/
def naturalPersonFixed : Nat := eur 700000

/-- Art. 33(2)(e)(ii) and (f)(ii): up to twice the profits gained or losses avoided. -/
def profitMultiple : Nat := 2

/-- Art. 46 of 32016L0097: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art46Addressees : List String := ["Member States"]

end EuLaw.Finance.InsuranceDistribution

import EuLawLean.Social.SeafarersWorkingTime

/-!
# Directive 2009/13/EC on the Maritime Labour Agreement

[Original act](https://eur-lex.europa.eu/eli/dir/2009/13/oj/eng), OJ L 124, 20.5.2009, p. 30.
[Consolidation](https://eur-lex.europa.eu/eli/dir/2009/13/2018-02-15/eng), CELEX
02009L0013-20180215, including the sole amending act,
[Directive (EU) 2018/131](https://eur-lex.europa.eu/eli/dir/2018/131/oj/eng).
Later amendments to the international MLC are not automatically amendments to the EU Agreement.

This model concerns EU flag-State duties, seafarers' employment agreements, paid leave,
repatriation and financial security. Decisions on doubtful ship or worker classifications
after consultation, national contractual rights, wage rates and valuation of loss are facts.
Accommodation, medical fitness, occupational health, complaints, and enforcement procedures
are outside this module. The baseline rights below concern national implementation of the
specified EU text. International or earlier national protection can already apply.
-/

namespace EuLaw.Social.MaritimeLabour

open EuLaw.Time

/-- Art. 7: entry into force on the MLC's entry into force, 20 August 2013
    ([ILO NORMLEX](https://normlex.ilo.org/dyn/nrmlx_en/f?p=1000:11300:0::NO:11300:P11300_INSTRUMENT_ID:312331)). -/
def entryIntoForce : Date := ⟨2013, 8, 20⟩

/-- Art. 5(1): twelve months to implement the measures by law or by social partner agreement. -/
def originalTranspositionBy : Date := entryIntoForce.addMonths 12

/-- Art. 1 and Directive 2018/131, Arts. 4-5: entry into force of the amendment (OJ publication
    26 January 2018, plus 20 days) and the separate deadline for national implementation. -/
def amendmentInForce : Date := (Date.mk 2018 1 26).addDays 20

/-- Art. 1 and Directive 2018/131, Art. 4(1): latest date for national implementing measures. -/
def amendmentTranspositionBy : Date := ⟨2020, 2, 16⟩

/-- Arts. 1, 5 and 7: minimum EU implementation stage for the flag State at the relevant
    date, allowing earlier national transposition after the respective act entered into force.
    This tests the State's regulatory duty, not horizontal direct effect against a private owner. -/
inductive Regime where
  | beforeImplementation | original | amended
  deriving DecidableEq, Repr

/-- Art. 5(1), Art. 7 and Directive 2018/131 Art. 4(1): earlier national implementation
    is supplied as a finding at the date being assessed. International MLC claims have their
    own temporal and territorial rules. -/
def regimeOn (d : Date) (originalImplemented amendmentImplemented : Bool) : Regime :=
  if amendmentTranspositionBy ≤ d || (decide (amendmentInForce ≤ d) && amendmentImplemented) then .amended
  else if originalTranspositionBy ≤ d || (decide (entryIntoForce ≤ d) && originalImplemented) then .original
  else .beforeImplementation

/-- Art. 1, Annex, definitions 1(e), 4: fishing and similar pursuits, traditionally built
    vessels, warships and naval auxiliaries are excluded. Public ownership alone is immaterial. -/
inductive ShipKind where
  | ordinary | fishingOrSimilar | traditionalBuild | warshipOrNavalAuxiliary
  deriving DecidableEq, Repr

/-- Art. 1, Annex, definitions 1(c), (e), 2-5: resolved facts for duties owed by the flag State.
    A vessel confined to inland, sheltered, adjacent sheltered or port-regulated waters is out.
    A seafarer may serve in any capacity, including under arrangements other than employment. -/
structure Service where
  memberStateFlag : Bool
  ordinarilyCommercial : Bool
  confinedToExcludedWaters : Bool
  kind : ShipKind
  /-- Art. 1, Annex, definitions 1(c) and A2.5.2(9)(c) to (10). Assess service on
      the ship during the engagement. A seafarer may have disembarked by the time of a
      claim, with essential needs and costs of onward travel home still outstanding. -/
  servedOnBoardDuringEngagement : Bool
  deriving Repr

/-- Art. 1, Annex, definitions 1-5: default personal and maritime scope of these flag-State rules. -/
def Service.covered (s : Service) : Bool :=
  s.memberStateFlag && s.ordinarilyCommercial && !s.confinedToExcludedWaters &&
    s.kind == .ordinary && s.servedOnBoardDuringEngagement

/-- Art. 1, Annex, Standard A2.1(4)(g): required particulars depend on the kind of agreement.
    For a voyage, both the destination and the time until discharge after arrival are needed. -/
inductive Term where
  | indefinite (terminationConditionsForBoth : Bool) (ownerDays seafarerDays : Option Nat)
  | fixed (expiry : Option Date)
  | voyage (destinationSpecified : Bool) (timeUntilDischargeSpecified : Bool)
  deriving Repr

/-- Art. 1, Annex, A2.1(4)(g), (5): check ordinary contractual notice against a valid national
    minimum for each party. On an indefinite agreement the owner's period cannot be shorter. -/
def Term.particulars (nationalOwnerMin nationalSeafarerMin : Nat) : Term → Bool
  | .indefinite both (some owner) (some crew) =>
    both && decide (7 ≤ nationalOwnerMin ∧ 7 ≤ nationalSeafarerMin ∧
      nationalOwnerMin ≤ owner ∧ nationalSeafarerMin ≤ crew ∧ crew ≤ owner)
  | .indefinite .. => false
  | .fixed expiry => expiry.any fun d => decide d.Valid
  | .voyage destination delay => destination && delay

/-- Art. 1, Annex, A2.1(5)-(6): ordinary early-termination notice has a national floor of
    at least seven days. The separate short/no-notice route needs recognition under applicable
    national law or a collective agreement, including the authorised duration. Compassionate or
    urgent circumstances must be taken into account for penalty-free termination by the seafarer.
    This checks the statutory minimum, with additional contractual entitlements assessed separately. -/
def earlyNoticeSufficient (nationalMinimum noticeGiven : Nat) (recognisedShortNotice : Bool) : Bool :=
  decide (7 ≤ nationalMinimum) && (decide (nationalMinimum ≤ noticeGiven) || recognisedShortNotice)

/-- Art. 1, Annex, Regulation 2.1 and A2.1(1)(a)-(c): two signed originals and informed,
    free signature for an employee. The non-employee route under (1)(a) requires evidence of
    contractual or similar arrangements providing decent onboard conditions. -/
inductive Engagement where
  | employee (clearWrittenEnforceable bothSigned eachHasOriginal reviewedFreely decentTerms : Bool)
  | other (evidenceOfArrangements decentTerms : Bool)
  deriving Repr

/-- Art. 1, Annex, A2.1(1)(a)-(c): worker status selects the documentary route. -/
def Engagement.evidenced : Engagement → Bool
  | .employee written signed originals free decent => written && signed && originals && free && decent
  | .other evidence decent => evidence && decent

/-- Art. 1, Annex, Reg. 2.1(3), A2.1(2), (4)(j): a collective agreement can apply or
    form part of the individual agreement under the applicable law and practice. -/
inductive CollectiveAgreement where
  | none | applicable | incorporated
  deriving DecidableEq, Repr

/-- Art. 1, Annex, A2.1(2): an incorporated collective agreement stays aboard even on
    domestic voyages. International voyages also require the English standard form and
    the inspectable portions of any applicable collective agreement in English. A document
    already in English satisfies the relevant language requirement. -/
def languageDocuments (collective : CollectiveAgreement) (domesticOnly standardFormEnglish
    collectiveCopyOnBoard inspectablePortionsEnglish : Bool) : Bool :=
  (collective != .incorporated || collectiveCopyOnBoard) &&
    (domesticOnly || (standardFormEnglish && (collective == .none || inspectablePortionsEnglish)))

/-- Art. 1, Annex, A2.1(4)(a)-(k): assessed contents of an employee's agreement governed
    by the Member State's law. Identity includes full name, birthplace and either birth date
    or age. Pay and leave may each be specified by a suitable calculation formula. -/
structure Particulars where
  seafarerIdentity : Bool
  ownerNameAndAddress : Bool
  placeAndDate : Bool
  capacity : Bool
  payAmountOrFormula : Bool
  leaveAmountOrFormula : Bool
  benefits : Bool
  rightToRepatriation : Bool
  collective : CollectiveAgreement
  refersToCollective : Bool
  additionalNationalParticulars : Bool
  term : Term
  deriving Repr

/-- Art. 1, Annex, A2.1(4): apply the term-dependent particulars as well as common content. -/
def Particulars.complete (p : Particulars) (ownerMin crewMin : Nat) : Bool :=
  p.seafarerIdentity && p.ownerNameAndAddress && p.placeAndDate && p.capacity &&
    p.payAmountOrFormula && p.leaveAmountOrFormula && p.benefits && p.rightToRepatriation &&
    (p.collective == .none || p.refersToCollective) && p.additionalNationalParticulars &&
    p.term.particulars ownerMin crewMin

/-- Art. 1, Annex, A2.1(1)(e), (3): a record of service is supplied in the nationally required
    form. Neither an appraisal of the seafarer's work nor a statement of wages belongs in it. -/
def serviceRecordOk (provided nationalForm givesAppraisal givesWages : Bool) : Bool :=
  provided && nationalForm && !givesAppraisal && !givesWages

/-- Art. 2(5), Annex Reg. 2.4 and amended Clause 16 of Directive 1999/63/EC: reuse the
    minimum 2.5 days per month pro rata. Payment in lieu requires the relationship to end.
    The input is the entire entitlement in half days, discharged as leave or, if permitted,
    by its equivalent allowance. -/
def leaveAllocationOk (start finish : Date) (leaveHalfDays allowanceHalfDays : Nat) (terminated : Bool) : Bool :=
  decide (start ≤ finish) && SeafarersWorkingTime.leaveOk start finish (leaveHalfDays + allowanceHalfDays) &&
    (allowanceHalfDays == 0 || SeafarersWorkingTime.allowanceInLieuAllowed terminated)

/-- Art. 1, Annex, A2.5.1(1): expiry abroad, either of the two qualified termination routes,
    or inability to perform the duties (including where performance cannot reasonably be
    expected) independently establishes entitlement. -/
structure Circumstances where
  agreementExpiredAbroad : Bool := false
  terminatedByOwner : Bool := false
  terminatedBySeafarerForJustifiedReason : Bool := false
  cannotPerformOrBeExpectedToPerform : Bool := false
  deriving Repr

/-- Art. 1, Annex, A2.5.1(1): additional national grounds may exist. -/
def Circumstances.independentGround (c : Circumstances) : Bool :=
  c.agreementExpiredAbroad || c.terminatedByOwner || c.terminatedBySeafarerForJustifiedReason ||
    c.cannotPerformOrBeExpectedToPerform

/-- Art. 1, Annex, A2.5.1(2)(b): the service maximum set by law or collective agreement must
    be strictly shorter than twelve calendar months. An actual due date permits non-integer
    month maxima, and avoids treating eleven whole months as the only possible maximum. -/
def lawfulServiceMaximum (start due : Date) : Bool := decide (start ≤ due ∧ due < start.addMonths 12)

/-- Art. 1, Annex, Reg. 2.5 and A2.5.1(1)-(2), (8): entitlement in covered service. The
    original date is the start of continuous onboard service. By the twelve-month anniversary
    every lawful maximum has elapsed. An earlier assessment does not infer a national rule or
    the time of day at which its maximum expires. Where provided, the national due date is
    the first date when entitlement has arisen. Finances and replacement are no defence. -/
def repatriationDue (service : Service) (start asOf : Date) (nationalDue : Option Date)
    (c : Circumstances) : Option Bool :=
  if !service.covered then none
  else if asOf < start then none
  else if c.independentGround || decide (start.addMonths 12 ≤ asOf) then some true
  else do
    let d ← nationalDue
    if lawfulServiceMaximum start d then return decide (d ≤ asOf) else none

/-- Art. 1, Annex, A2.5.1(3)-(5): an upfront deposit for repatriation is prohibited. Later
    wage recovery requires a serious default found according to the applicable rules. -/
inductive CostCharge where
  | startingDeposit | recoverFromWagesOrEntitlements
  deriving DecidableEq, Repr

/-- Art. 1, Annex, A2.5.1(3): the finding allowing recovery does not authorise a deposit. -/
def chargePermitted (charge : CostCharge) (seriousDefaultDulyFound : Bool) : Bool :=
  charge == .recoverFromWagesOrEntitlements && seriousDefaultDulyFound

/-- Art. 1, Annex, A2.5.1(5): mandatory flag-State arrangements upon the owner's failure.
    If the flag State fails, the departure or nationality State may arrange repatriation
    and recover its cost from the flag State. The latter may recover from the owner. -/
inductive RepatriationRoute where
  | noFallback | flagStateMustArrange | departureOrNationalityStateMayArrange
  deriving DecidableEq, Repr

/-- Art. 1, Annex, A2.5.1(5): owner failure includes failure either to arrange or to meet costs. -/
def fallback (entitled ownerArranged ownerMetCost flagStateFailed : Bool) : RepatriationRoute :=
  if !entitled || (ownerArranged && ownerMetCost) then .noFallback
  else if flagStateFailed then .departureOrNationalityStateMayArrange else .flagStateMustArrange

/-- Art. 1, Annex, A2.5.2(2), (5): abandonment requires a violation of the Agreement or
    employment terms. Missing support covers necessary food, lodging, water, fuel or medical
    care. Other unilateral severance can occur before two months of wages go unpaid. -/
structure Abandonment where
  violatesTerms : Bool
  failsRepatriationCost : Bool := false
  leftWithoutNecessarySupport : Bool := false
  otherUnilateralSeverance : Bool := false
  unpaidContractualWageMonths : Nat := 0
  deriving Repr

/-- Art. 1, Annex, A2.5.2(2): two full months suffice for the wage limb; the independent
    grounds carry no two-month waiting period. The input measures the period of unpaid
    contractual wages, not time since the job ended. -/
def Abandonment.established (a : Abandonment) : Bool :=
  a.violatesTerms && (a.failsRepatriationCost || a.leftWithoutNecessarySupport ||
    a.otherUnilateralSeverance || decide (2 ≤ a.unpaidContractualWageMonths))

/-- Art. 1, Annex, A2.5.2(8): the seafarer or their nominated representative may apply. -/
inductive Applicant where
  | seafarer | nominatedRepresentative | other
  deriving DecidableEq, Repr

/-- Art. 1, Annex, A2.5.2(3), (4), (8): abandoned seafarers have direct access to
    sufficient and expedited assistance. A supported request must be granted promptly.
    Use for the amended regime as transposed in the relevant flag State. -/
def promptAssistanceDue (regime : Regime) (s : Service) (a : Abandonment) (byWhom : Applicant)
    (supportingJustification : Bool) : Bool :=
  regime == .amended && s.covered && a.established && byWhom != .other && supportingJustification

/-- Art. 1, Annex, A2.5.2(9)(a): unpaid wages and other entitlements have separate
    four-month caps. Amounts in cents. For variable remuneration the legally established
    four-month value is supplied by the applicable agreement, collective agreement or
    flag-State law; no order of priority between particular months is assumed. -/
structure Arrears where
  amountDue : Nat
  fourMonthsValue : Nat
  deriving Repr

/-- Art. 1, Annex, A2.5.2(9)(a): calculation for a constant monthly entitlement. -/
def fixedRate (monthlyCents dueCents : Nat) : Arrears := ⟨dueCents, 4 * monthlyCents⟩

/-- Art. 1, Annex, A2.5.2(9)(a): the security covers at most four months of each head. -/
def Arrears.covered (a : Arrears) : Nat := min a.amountDue a.fourMonthsValue

/-- Art. 1, Annex, A2.5.2(9)-(10): disjoint cost heads in cents. Travel covers appropriate
    expeditious travel, normally by air, lodging and food en route to home, necessary medical
    care, passage and transport of personal effects. Other expenses were reasonably incurred;
    remaining essentials run from abandonment until arrival home. Avoid overlapping invoices. -/
structure Assistance where
  wages : Arrears
  otherEntitlements : Arrears
  repatriation : Nat
  otherReasonableExpenses : Nat
  remainingEssentialNeeds : Nat
  deriving Repr

/-- Art. 1, Annex, A2.5.2(9)(a)-(c): four-month limitations do not cap travel or essential needs. -/
def Assistance.minimumCover (a : Assistance) : Nat :=
  a.wages.covered + a.otherEntitlements.covered + a.repatriation +
    a.otherReasonableExpenses + a.remainingEssentialNeeds

/-- Art. 1, Annex, A2.5.2(14): offset only if authorised by national law and only for sums
    actually received under other rights, claims or remedies for the same compensable loss.
    Other claims remain available. -/
def Assistance.afterOffset (a : Assistance) (nationalOffset : Bool) (sameLossReceived : Nat) : Nat :=
  a.minimumCover - (if nationalOffset then sameLossReceived else 0)

/-- Art. 1, Annex, A2.5.2(4), (8)-(10), (14): minimum payable under the security on the
    supported request, subject to the supplied national offset rule. A failed route does not
    extinguish other claims against the shipowner. -/
def paymentDue (regime : Regime) (s : Service) (event : Abandonment) (applicant : Applicant) (justified : Bool)
    (claim : Assistance) (nationalOffset : Bool) (sameLossReceived : Nat) : Option Nat :=
  if promptAssistanceDue regime s event applicant justified then
    some (claim.afterOffset nationalOffset sameLossReceived)
  else none

/-- Art. 1, Annex, A2.5.2(6)-(7), A4.2.1(11), (14): two distinct documentary obligations.
    The former applies to ships required by national law to carry an MLC certificate or
    carrying one at the shipowner's request. The latter applies to all covered flag ships. -/
inductive Security where
  | abandonment | occupationalDeathOrDisability
  deriving DecidableEq, Repr

/-- Art. 1, Annex, Reg. 2.5(2): basic financial security for repatriation already predates
    the 2018 addition of abandonment assistance and documentary standards. -/
def repatriationSecurityRequired (regime : Regime) (coveredFlagShip : Bool) : Bool :=
  regime != .beforeImplementation && coveredFlagShip

/-- Art. 1, Annex, A2.5.2(6) and A4.2.1(11): trigger for certificates aboard.
    The underlying abandonment security is required for all covered ships. -/
def evidenceRequired (security : Security) (coveredFlagShip mlcRequired mlcCarriedAtOwnerRequest : Bool) : Bool :=
  coveredFlagShip && (security == .occupationalDeathOrDisability || mlcRequired || mlcCarriedAtOwnerRequest)

/-- Art. 1, Annex, A2.5.2(6)-(7) and A4.2.1(11), (14): evidence for one provider.
    Ship details comprise name, port of registry, call sign and IMO number. The contact must
    handle the relevant kind of claim; the provider attests to the appropriate Standard. -/
structure SecurityDocument where
  providerId : Nat
  security : Security
  issuedByProvider : Bool
  carriedAndCopyConspicuouslyPosted : Bool
  englishOrTranslated : Bool
  shipDetails : Bool
  providerNameAndAddress : Bool
  claimsContact : Bool
  shipownerName : Bool
  validityPeriod : Bool
  attestsRelevantStandard : Bool
  deriving Repr

/-- Art. 1, Annex, A2.5.2(6)-(7) and A4.2.1(11), (14): matching shipboard evidence. -/
def SecurityDocument.suffices (d : SecurityDocument) (provider : Nat) (kind : Security) : Bool :=
  d.providerId == provider && d.security == kind && d.issuedByProvider &&
    d.carriedAndCopyConspicuouslyPosted && d.englishOrTranslated && d.shipDetails &&
    d.providerNameAndAddress && d.claimsContact && d.shipownerName && d.validityPeriod &&
    d.attestsRelevantStandard

/-- Art. 1, Annex, A2.5.2(6)-(7), A4.2.1(11), (14): where documentary evidence is
    required, each provider must supply it. The provider roster and the documents refer to
    this ship and period. An empty roster cannot establish that the ship carries the evidence. -/
def carriesEvidence (kind : Security) (providers : List Nat) (documents : List SecurityDocument) : Bool :=
  !providers.isEmpty && providers.all (fun id => documents.any (·.suffices id kind))

/-- Art. 1, Annex, A2.5.2(11), A4.2.1(12): early cessation needs at least 30 days' prior
    notification by the provider to the competent flag authority. Natural expiry is not an
    early cessation. Inputs use calendar-day precision with the original expiry stated as
    the first day without cover. Other notification duties in A4.2.1(9)-(10) are separate. -/
def cessationTimingOk (regularEnd proposedEnd : Date) (flagNotice : Option Date) : Bool :=
  decide (regularEnd ≤ proposedEnd) || flagNotice.any fun d => decide (d.addDays 30 ≤ proposedEnd)

/-- Art. 1, Annex, A4.2.1(9)-(10), (12): on cancellation or termination of occupational
    claims security, the crew must receive prior notice and the provider must notify the flag
    authority. Only an early cessation imposes the specific 30-day lead time. Assessed upon
    termination: a future notification does not yet discharge the provider's duty. -/
def occupationalTerminationOk (regularEnd actualEnd : Date) (crewPreviouslyNotified : Bool)
    (providerNoticeToFlag : Option Date) : Bool :=
  crewPreviouslyNotified && providerNoticeToFlag.any (fun d => decide (d ≤ actualEnd)) &&
    cessationTimingOk regularEnd actualEnd providerNoticeToFlag

/-- Art. 1, Annex, A2.5.2(12): transferred rights are subject to applicable law and
    limited by both the rights previously held and the amount the provider actually paid. -/
def transferableRights (previousRights payment : Nat) : Nat := min previousRights payment

/-- Art. 1, Annex, A4.2.1(8), (13), A4.2.2(1): qualifying contractual claims for death or
    long-term disability caused by occupational illness, injury or hazard arise during the
    period of cover. Later presentation alone does not exclude such a claim. Dates express
    the actual period of cover, including any lawful early cessation. -/
def coveredContractualClaim (fromDate endExclusive claimArose : Date)
    (deathOrLongTermDisability occupationalCause contractualEntitlement : Bool) : Bool :=
  deathOrLongTermDisability && occupationalCause && contractualEntitlement &&
    decide (fromDate ≤ claimArose ∧ claimArose < endExclusive)

/-- Art. 1, Annex, A4.2.1(8)(a)-(c): compensation fixed in the employment agreement is
    payable in full without delay. Difficult valuation of a long-term disability requires
    interim payment(s) to avoid undue hardship. Pressure to accept less is always prohibited. -/
inductive Compensation where
  | fullWithoutDelay | interimToAvoidHardship | otherApplicableTerms
  deriving DecidableEq, Repr

/-- Art. 1, Annex, A4.2.1(8)(a), (c): treatment once a qualifying claim is established. -/
def compensationRoute (longTermDisability difficultToAssess setInEmploymentAgreement : Bool) : Compensation :=
  if longTermDisability && difficultToAssess then .interimToAvoidHardship
  else if setInEmploymentAgreement then .fullWithoutDelay else .otherApplicableTerms

/-- Art. 1, Annex, A2.5.2(2)(c): a contractual violation with two months of unpaid wages
    establishes abandonment independently of the other routes. -/
theorem twoMonthsSuffice (a : Abandonment) (hv : a.violatesTerms = true)
    (hw : 2 ≤ a.unpaidContractualWageMonths) : a.established = true := by
  simp [Abandonment.established, hv, hw]

/-- Art. 1, Annex, A2.5.2(9): the total minimum cover always includes the full reasonable
    and necessary cost heads, even after the four-month remuneration caps have been reached. -/
theorem costsRemainCovered (a : Assistance) :
    a.repatriation + a.otherReasonableExpenses + a.remainingEssentialNeeds ≤ a.minimumCover := by
  unfold Assistance.minimumCover
  omega

/-- Art. 1, Annex, A2.5.1(3): even proven serious default does not allow an advance deposit. -/
theorem noStartingDeposit (defaultFound : Bool) : chargePermitted .startingDeposit defaultFound = false := rfl

/-- Art. 8 of 32009L0013: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art8Addressees : List String := ["Member States"]

end EuLaw.Social.MaritimeLabour

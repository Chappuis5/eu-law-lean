import EuLawLean.Migration.LongTermResidents

/-!
# Directive (EU) 2026/799 harmonising certain aspects of insolvency law: avoidance actions

Source: <https://eur-lex.europa.eu/eli/dir/2026/799/oj/eng>, OJ L, 2026/799, 1 April 2026.
CELLAR returned the original English text (32026L0799) and no consolidated version on
12 December 2026. Title II requires national law to provide for voidness, voidability or
unenforceability. `requiredGround` checks each of the three EU minimum grounds separately.
A negative result leaves room for more protective national law (Art. 4, subject to Art. 10(3)).

Timing conventions: the look-back runs from the request that led to opening, or the resolution
commencing proceedings if there is no such request. We include the corresponding calendar day
three, twelve or twenty-four months earlier, capped at month-end and without a working-day
extension (Regulation 1182/71, Art. 3(2)(c) and (4), backward periods). We read a reference
to the date of an event as a calendar day. For requests, Arts. 7(1)(b) and 8(1)(b) refer to
submission itself, whereas Art. 9(a) refers to the date of submission (German: "Tag der
Einreichung"). All three articles refer to the date of a resolution. The caller supplies
valid dates and the order of events on a date where the text compares instants. National
treatment of omissions (recital 7) is a fact supplied at classification.

The scope classifications, inability to pay under national law, detriment and evidence of the
parties' knowledge or intent are findings at the relevant time. The ordinary national effect of
avoidance, the restitution claim against a cheque or bill endorser in Art. 7(3), the consequences
in Arts. 10 to 12 and the remaining titles are outside this model.
-/

namespace EuLaw.CivilJustice.InsolvencyAvoidance

open EuLaw.Time
open EuLaw.Migration.LongTermResidents (monthsBefore)

/-- Art. 56: the twentieth day following publication on 1 April 2026. -/
def entryIntoForce : Date := (⟨2026, 4, 1⟩ : Date).addDays 20

/-- Art. 55(1), first subparagraph: general national transposition deadline. -/
def transpositionDeadline : Date := ⟨2029, 1, 22⟩

/-- Arts. 1(3)-(4): the debtor categories relevant to Title II. The mandatory financial
    exclusions are those in points (a)-(f). The discretionary category requires the comparable
    special supervisory or resolution powers specified in Art. 1(4). -/
inductive Debtor where
  | ordinary
  | excludedFinancialInstitution
  | publicBody
  | nonEntrepreneurNaturalPerson
  | financialEntityUnderComparableArrangements
  deriving DecidableEq, Repr

/-- Art. 1(2): collective insolvency proceedings under the definition in Regulation 2015/848,
    Art. 2(1). Title II excludes preventive restructuring and interim proceedings. -/
inductive ProceedingKind where
  | collectiveInsolvency | preventiveRestructuring | interim | other
  deriving DecidableEq, Repr

/-- Arts. 6 to 9: calendar date and relative order on that date. Equal positions represent
    simultaneous events. -/
structure Event where
  date : Date
  orderOnDay : Nat := 0
  deriving DecidableEq, Repr

/-- Arts. 6 to 9: strict chronology of perfection, filing or resolution, and opening. -/
def Event.before (a b : Event) : Bool :=
  decide (a.date < b.date ∨ (a.date = b.date ∧ a.orderOnDay < b.orderOnDay))

/-- Art. 7(1)(a)-(b), Art. 8(1), Art. 9(a): the operative request, or the resolution that
    commences proceedings in a system without such a request. -/
inductive Trigger where
  | request (filed : Event)
  | resolutionWithoutRequest (adopted : Event)
  deriving Repr

/-- Arts. 7 to 9: both legal triggers anchor the same statutory windows. -/
def Trigger.event : Trigger → Event
  | .request filed => filed
  | .resolutionWithoutRequest adopted => adopted

/-- Arts. 1, 6, 7(3)(d) and 55: the proceeding and relevant national implementation options.
    `nationalStart` is the actual entry into force of measures implementing Title II. -/
structure Proceeding where
  kind : ProceedingKind
  debtor : Debtor
  trigger : Trigger
  opening : Event
  nationalStart : Option Date
  excludesComparableFinancialEntities : Bool := false
  usesPreRegistrationPerfection : Bool := false
  protectsSocialSecurityClaims : Bool := false
  deriving Repr

/-- Art. 1(2)-(4): proceedings and debtors subject to the Title II minimum. -/
def Proceeding.inScope (p : Proceeding) : Bool :=
  p.kind == .collectiveInsolvency && match p.debtor with
    | .ordinary => true
    | .financialEntityUnderComparableArrangements => !p.excludesComparableFinancialEntities
    | _ => false

/-- Art. 6: ordinary perfection or, for an act conditional on entry in a public register,
    the earlier moment when all requirements other than entry have been met. -/
inductive Perfection where
  | ordinary (effective : Event)
  | conditionalOnEntry (ordinaryPerfection otherRequirementsMet : Event)
  deriving Repr

/-- Art. 6, second sentence: national law may use the date of satisfaction of all requirements
    other than entry in the public register. -/
def Perfection.event (perfection : Perfection) (useEarlier : Bool) : Event :=
  match perfection with
  | .ordinary e => e
  | .conditionalOnEntry e other => if useEarlier then other else e

/-- Art. 7(1)-(2): a benefit must satisfy or secure creditors. A due claim paid or secured
    as owed requires the additional knowledge test in the Directive's minimum rule. -/
inductive CreditorBenefit where
  | none | dueClaimAsOwed | otherSatisfactionOrSecurity
  deriving DecidableEq, Repr

/-- Art. 7(3): exclusions from the preference ground. A protected bill or cheque is one
    where refusing payment would bar recourse against other bill or cheque debtors. -/
structure PreferenceExclusions where
  directFairExchangeBenefitingEstate : Bool := false
  billOrChequeWithLossOfRecourse : Bool := false
  protectedBySettlementOrCollateralDirectives : Bool := false
  satisfiesOrSecuresSocialSecurityClaim : Bool := false
  coveredMarketNettingOrSupportingAct : Bool := false
  deriving Repr

/-- Art. 7(3)(a)-(e): social security claims depend on the national option. The other
    exclusions apply directly to the preference ground. -/
def PreferenceExclusions.applies (e : PreferenceExclusions) (p : Proceeding) : Bool :=
  e.directFairExchangeBenefitingEstate || e.billOrChequeWithLossOfRecourse ||
    e.protectedBySettlementOrCollateralDirectives || e.coveredMarketNettingOrSupportingAct ||
    (e.satisfiesOrSecuresSocialSecurityClaim && p.protectsSocialSecurityClaims)

/-- Arts. 2(1)(f), 3(1), 3(3)(a), and 6 to 9: facts established about the challenged act.
    `relatedOn` records dates with evidence of a qualifying relationship between the relevant
    counterparty and the debtor; the statutory time test is made against actual perfection.
    Findings on knowledge under Art. 7 and knowledge of intent under Art. 9 are independent. -/
structure Act where
  perfection : Perfection
  deliberateBehaviourWithLegalEffects : Bool
  harmsGeneralBodyOfCreditors : Bool
  relatedOn : List Date := []
  benefit : CreditorBenefit := .none
  debtorUnableToPayAsDue : Bool := false
  creditorKnewInability : Bool := false
  /-- Art. 7(2)(b): actual knowledge at perfection of the operative request or, in its
      absence, the operative resolution. The event must already have occurred. -/
  creditorKnewFilingOrResolution : Bool := false
  preferencePresumptionRebutted : Bool := false
  exclusions : PreferenceExclusions := {}
  debtorActForNoOrManifestlyInadequateConsideration : Bool := false
  symbolicGiftOrDonation : Bool := false
  debtorIntentionallyCausedDetriment : Bool := false
  counterpartyKnewIntent : Bool := false
  intentPresumptionRebutted : Bool := false
  /-- Art. 7(2)(b): another actual request, or resolution in the absence of a request, whose
      submission or adoption the creditor knew of at perfection. Art. 7(1)(a) refers to the
      request leading to opening; Art. 7(2)(b) refers to "a request" (French: "une demande").
      The supplied event date is checked, and it does not anchor the look-back window. -/
  otherFilingKnownAtPerfection : Option Trigger := none
  deriving Repr

/-- Art. 3(3)(a): a relationship on the day of perfection or within the preceding three
    months counts for the Title II presumptions. Classification under Art. 3(1) is an input. -/
def Act.closelyRelated (a : Act) (perfected : Event) : Bool :=
  a.relatedOn.any fun d => decide (monthsBefore perfected.date 3 ≤ d ∧ d ≤ perfected.date)

/-- Art. 7(2)(b): the creditor knew at perfection of inability to pay, of the operative
    filing, or of a separate filing. A filing known to the creditor must predate perfection;
    the mere existence of an earlier request does not establish that the creditor knew of it. -/
def Act.hasActualPreferenceKnowledge (a : Act) (trigger perfected : Event) : Bool :=
  a.creditorKnewInability || (trigger.before perfected && a.creditorKnewFilingOrResolution) ||
    a.otherFilingKnownAtPerfection.any (fun filing => filing.event.before perfected)

/-- Arts. 7(2) and 9(b): independent evidence of knowledge suffices even where the
    presumption from a close relationship has been rebutted. -/
def knowledgeEstablished (actual related rebutted : Bool) : Bool := actual || (related && !rebutted)

/-- Arts. 7, 8 and 9: three independent grounds requiring a national avoidance remedy. -/
inductive Ground where
  | preference | inadequateConsideration | intentionalDetriment
  deriving DecidableEq, Repr

/-- Arts. 7(1), 8(1), 9(a): the look-back ends at submission of the operative request or
    before the calendar date of the resolution. After a request, Arts. 7 and 8 count from
    submission; Art. 9 counts from the next day. After a resolution all three count from the
    next day. Art. 6 separately requires perfection before the opening in every case. -/
def Trigger.withinWindow (t : Trigger) (perfected : Event) (g : Ground)
    (preTriggerCondition : Bool) : Bool :=
  let anchor := t.event
  let months := match g with
    | .preference => 3
    | .inadequateConsideration => 12
    | .intentionalDetriment => 24
  let prior := match t with
    | .request _ => perfected.before anchor
    | .resolutionWithoutRequest _ => decide (perfected.date < anchor.date)
  let after := match t, g with
    | .request _, .preference | .request _, .inadequateConsideration => anchor.before perfected
    | _, _ => decide (anchor.date < perfected.date)
  (prior && decide (monthsBefore anchor.date months ≤ perfected.date) && preTriggerCondition) || after

/-- Arts. 7(1), 8(1), 9(a): neither side of a window expressed by reference to the calendar
    date of a resolution without a request includes that date itself. -/
theorem resolution_day_outside_window (r e : Event) (h : e.date = r.date) (g : Ground)
    (pre : Bool) : (Trigger.resolutionWithoutRequest r).withinWindow e g pre = false := by
  have hlt : ¬r.date < r.date := Nat.lt_irrefl _
  cases g <;> simp [Trigger.withinWindow, Trigger.event, h, hlt]

/-- Arts. 1(2)-(4), 2(1)(f), 6 to 9 and 55(2): whether this ground must be available under
    the EU minimum. The remedy's legal form is left to national law. The findings for an Art. 8
    act concern consideration for the debtor's act. Art. 9 concerns the debtor's intent and the
    other party's knowledge of it. The list in Art. 7(3) excludes the preference ground.
    Independent protections under other applicable Union legislation are outside this model. -/
def requiredGround (p : Proceeding) (a : Act) (ground : Ground) : Bool :=
  let e := a.perfection.event p.usesPreRegistrationPerfection
  let trigger := p.trigger.event
  let active := p.nationalStart.any (fun d => decide (d ≤ e.date))
  p.inScope && active && a.deliberateBehaviourWithLegalEffects && a.harmsGeneralBodyOfCreditors &&
    !p.opening.before trigger && e.before p.opening && match ground with
    | .preference =>
      let knows := a.hasActualPreferenceKnowledge trigger e
      p.trigger.withinWindow e .preference a.debtorUnableToPayAsDue && !a.exclusions.applies p &&
        match a.benefit with
        | .none => false
        | .otherSatisfactionOrSecurity => true
        | .dueClaimAsOwed => knowledgeEstablished knows (a.closelyRelated e) a.preferencePresumptionRebutted
    | .inadequateConsideration =>
      p.trigger.withinWindow e .inadequateConsideration true && a.debtorActForNoOrManifestlyInadequateConsideration &&
        !a.symbolicGiftOrDonation
    | .intentionalDetriment =>
      p.trigger.withinWindow e .intentionalDetriment true && a.debtorIntentionallyCausedDetriment &&
        knowledgeEstablished a.counterpartyKnewIntent (a.closelyRelated e) a.intentPresumptionRebutted

/-- Art. 6: an act that does not harm the creditors as a body cannot satisfy any EU ground. -/
theorem no_detriment_no_required_ground (p : Proceeding) (a : Act) (g : Ground)
    (h : a.harmsGeneralBodyOfCreditors = false) : requiredGround p a g = false := by
  simp [requiredGround, h]

/-- Art. 6: an act perfected at or after opening cannot satisfy a Title II ground. -/
theorem not_before_opening_no_required_ground (p : Proceeding) (a : Act) (g : Ground)
    (h : (a.perfection.event p.usesPreRegistrationPerfection).before p.opening = false) :
    requiredGround p a g = false := by simp [requiredGround, h]

/-- Art. 55(2): without effective national implementing provisions, Title II does not require
    a national remedy for any act. -/
theorem no_implementation_no_required_ground (p : Proceeding) (a : Act) (g : Ground)
    (h : p.nationalStart = none) : requiredGround p a g = false := by simp [requiredGround, h]

/-- Art. 7(2): for a due debt satisfied or secured as owed, avoidance under the EU minimum
    requires proof of one of the statutory facts or an unrebutted presumption of knowledge. -/
theorem due_claim_requires_knowledge (p : Proceeding) (a : Act) (hb : a.benefit = .dueClaimAsOwed)
    (h : requiredGround p a .preference = true) :
    let e := a.perfection.event p.usesPreRegistrationPerfection
    (a.hasActualPreferenceKnowledge p.trigger.event e ||
      (a.closelyRelated e && !a.preferencePresumptionRebutted)) = true := by
  simp only [requiredGround, hb, knowledgeEstablished, Bool.and_eq_true] at h
  exact h.2.2

/-- Art. 7(3): a preference exclusion defeats this ground even if knowledge has been proved. -/
theorem excluded_preference (p : Proceeding) (a : Act) (h : a.exclusions.applies p = true) :
    requiredGround p a .preference = false := by simp [requiredGround, h]

/-- Art. 57 of 32026L0799: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art57Addressees : List String := ["Member States"]

/-! ### Art. 53 of 32026L0799: committee procedure -/

/-- Art. 53(1) of 32026L0799: the Commission is assisted by the Committee on Restructuring and Insolvency established by Article 30 of Directive (EU) 2019/1023, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art53Committee : String := "the Committee on Restructuring and Insolvency established by Article 30 of Directive (EU) 2019/1023"

/-- Art. 53(2) of 32026L0799: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art53ExaminationProcedure : Bool := true

/-- Art. 53(2) of 32026L0799: no provision that a missing opinion bars adoption. -/
def art53NoOpinionBars : Bool := false

end EuLaw.CivilJustice.InsolvencyAvoidance

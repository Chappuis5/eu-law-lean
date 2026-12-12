import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Tax.ExciseCooperation

/-!
# Mutual assistance for the recovery of tax claims: Directive 2010/24/EU

Source: Council Directive 2010/24/EU of 16 March 2010 concerning mutual assistance for the
recovery of claims relating to taxes, duties and other measures (OJ L 84, 31.3.2010, p. 1),
ELI <http://data.europa.eu/eli/dir/2010/24/oj>, text `32010L0024` retrieved from CELLAR on
11 December 2026. CELLAR records no amending act and no corrigendum, so the original text is the
text in force. It replaced Directive 2008/55/EC from 1 January 2012 (Art. 29). The detailed
rules of Art. 26 (implementing acts of the Commission) were not read and are not modelled.

Case law (operative parts read on CELLAR in this run):
* C-34/17 Donnellan (26 April 2018): Art. 14(1) and (2), read with Art. 47 of the Charter, do
  not preclude the requested authority from refusing to enforce a recovery request for a fine
  when the decision imposing it was not properly notified to the person before the request.
* C-695/17 Metirato (14 March 2019): Arts. 13(1) and 14(2) cover proceedings for restitution
  to an insolvency estate of sums recovered at the applicant's request, when they rest on
  disputes about enforcement measures; the requested Member State is then the defendant.
* C-420/19 Heavyinstall (20 January 2021): under Art. 16 the courts of the requested Member
  State are bound by the applicant authorities' assessment that the conditions for
  precautionary measures are met, in particular in the document of Art. 16(1), second
  subparagraph.

## Checked figures and rules

* Art. 2(1): taxes and duties of any kind (Member State, subdivisions, local authorities, or on
  behalf of the Union), EAGF and EAFRD measures, sugar-sector levies.
* Art. 2(2): penalties, fines, fees and surcharges of the competent administrative authorities
  (or confirmed at their request), certificate fees, interest and costs on covered claims.
* Art. 2(3): excluded: compulsory social security contributions, other fees, contractual dues,
  criminal penalties.
* Art. 4(1): competent authorities notified to the Commission by 20 May 2010.
* Art. 5: information that is foreseeably relevant; refusal grounds of Art. 5(2); bank secrecy
  and ownership never a ground alone (Art. 5(3)); grounds communicated (Art. 5(4)). The
  Directive sets no reply period (no "six months" in Arts. 5 to 7).
* Art. 6: spontaneous exchange is optional ("may") and limited to refunds of taxes or duties
  other than VAT.
* Art. 7: presence by agreement and with written authority; interviews and examination of
  records only if the agreement provides it and the requested Member State's law permits.
* Art. 8: notification requested only when own notification is impossible or
  disproportionately difficult; standard form contents (a) to (d).
* Art. 9: notification under the requested Member State's law; direct notification by
  registered mail or electronically always open to the applicant Member State.
* Arts. 10 to 12: recovery of claims with an instrument permitting enforcement; no request while
  the claim or instrument is contested (save Art. 14(4), third subparagraph); prior use of
  domestic procedures save the two exceptions of Art. 11(2); uniform instrument (Art. 12(1)).
* Art. 13(5) and Art. 20(1): amounts and interest remitted, recovery costs retained.
* Art. 14: forum of disputes; suspension of enforcement for the contested part; reasoned request
  to recover a contested claim; mutual agreement procedures suspend recovery save urgency
  because of fraud or insolvency.
* Art. 16: precautionary measures when the claim is contested or has no enforcement instrument
  yet, if both laws allow them.
* Art. 18(1): serious economic or social difficulties (Arts. 10 to 16 only).
* Art. 18(2): claims more than 5 years old at the initial request (Arts. 5 and 7 to 16); the
  period restarts when the claim may no longer be contested or when a payment plan ends, with
  an overall cap of 10 years from the due date.
* Art. 18(3): no obligation when the total is less than EUR 1 500 (150 000 cents): exactly
  EUR 1 500 is not below the threshold.
* Art. 18(4): grounds for refusing are communicated.
* Art. 19: limitation governed by the applicant Member State's law; effect of steps taken by
  the requested authority.
* Art. 20(2), (3): costs renounced, save case-specific arrangements and unfounded actions.
* Art. 23(1), (3), (4): uses of information; social security contributions allowed although
  outside the scope; opposition to onward transmission within ten working days.
* Art. 27(1): annual statistics by 31 March.
* Art. 28: transposition by 31 December 2011, application from 1 January 2012.
* Art. 29: Directive 2008/55/EC repealed from 1 January 2012.
* Art. 30: entry into force on the 20th day after publication, 20 April 2010.

## Assumptions

* A claim exactly 5 (or 10) years old is not "more than" 5 (or 10) years old: the limit is
  passed only from the day after the anniversary (`Date.addMonths`).
* "In those cases" (Art. 18(2), fourth subparagraph) covers both the contested claim and the
  postponement or instalment plan; when both apply the later starting point counts.
* A contest still pending at the initial request (`Claim.contestPending`) means the 5-year
  period has not started; only the 10-year cap from the due date runs.
* The 10-year cap is measured, like the 5 years, to the date of the initial request.
* Only claims within the scope of Art. 2 count towards the EUR 1 500 total of Art. 18(3);
  claims that are too old under Art. 18(2) still count, since the total is of the claims "for
  which assistance is requested".
* A criminal penalty that falls under Art. 2(2)(a) is classified as an administrative penalty;
  the `criminalPenalty` kind is always excluded (Art. 2(3)(d)).
* Qualitative conditions (foreseeable relevance, disproportionate difficulty, serious
  economic or social difficulties, what national law allows) are Boolean inputs.
* Art. 18 only removes the obligation: a Member State may still assist voluntarily.
* The Donnellan ground (no proper notification before the request) is modelled as a further
  condition of the obligation to recover.

Not modelled: Arts. 1, 3, 4(2) to (7), 12(1) contents of the uniform instrument, 13(1) to (4)
beyond the remittance, 14(4) second subparagraph, 15, 17, 21, 22, 23(2), (5), (6), 24 to 26,
27(2), (3), 31.
-/

namespace EuLaw.Tax.RecoveryAssistance

open EuLaw.Time
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays)

/-! ## Dates (Arts. 4, 27 to 30) -/

/-- Art. 30: publication in OJ L 84 of 31 March 2010. -/
def publication : Date := ⟨2010, 3, 31⟩

/-- Art. 30: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 30: the Directive entered into force on 20 April 2010. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2010, 4, 20⟩ := by decide

/-- Art. 4(1): deadline to inform the Commission of the competent authorities. -/
def competentAuthorityDeadline : Date := ⟨2010, 5, 20⟩

/-- Art. 28(1), first subparagraph: transposition deadline. -/
def transpositionDeadline : Date := ⟨2011, 12, 31⟩

/-- Art. 28(1), second subparagraph: national provisions apply from 1 January 2012. -/
def applicationDate : Date := ⟨2012, 1, 1⟩

/-- Art. 29: Directive 2008/55/EC is repealed with effect from 1 January 2012. -/
def repealOf2008_55 : Date := ⟨2012, 1, 1⟩

/-- Arts. 28 and 29: the application date is the day after the transposition deadline and the
    day the old Directive is repealed, so there is no gap between the regimes. -/
theorem no_gap :
    applicationDate = transpositionDeadline.addDays 1 ∧ repealOf2008_55 = applicationDate := by
  decide

/-- Art. 29: regime governing a request made on a given date. -/
inductive Regime where
  /-- Directive 2008/55/EC, repealed from 1 January 2012 (Art. 29). -/
  | dir2008_55
  /-- Directive 2010/24/EU, applicable from 1 January 2012 (Art. 28(1)). -/
  | dir2010_24
  deriving Repr, DecidableEq

/-- Arts. 28(1) and 29: the regime applicable on date `d`. -/
def regime (d : Date) : Regime := if applicationDate ≤ d then .dir2010_24 else .dir2008_55

/-- Art. 27(1): statistics for year `y - 1` are due by 31 March of year `y`. -/
def reportingDeadline (y : Nat) : Date := ⟨y, 3, 31⟩

/-! ## Scope (Art. 2) -/

/-- Art. 2: kinds of claim. -/
inductive ClaimKind where
  /-- Art. 2(1)(a): taxes and duties of any kind levied by or on behalf of a Member State, its
      territorial or administrative subdivisions, local authorities, or on behalf of the Union
      (VAT, excise and customs duties included). -/
  | taxOrDuty
  /-- Art. 2(1)(b): refunds, interventions and other EAGF or EAFRD measures. -/
  | agriculturalFund
  /-- Art. 2(1)(c): levies and duties of the common organisation of the sugar market. -/
  | sugarLevy
  /-- Art. 2(2)(a): administrative penalties, fines, fees and surcharges; `relatesToCovered`:
      relating to a claim of Art. 2(1); `byCompetentAuthority`: imposed by the authorities
      competent to levy the tax or to carry out enquiries, or confirmed by administrative or
      judicial bodies at their request. -/
  | adminPenalty (relatesToCovered byCompetentAuthority : Bool)
  /-- Art. 2(2)(b): fees for certificates and similar documents in tax procedures. -/
  | certificateFee
  /-- Art. 2(2)(c): interest and costs; `onCovered`: relating to a claim of Art. 2(1) or
      Art. 2(2)(a) or (b). -/
  | interestOrCosts (onCovered : Bool)
  /-- Art. 2(3)(a): compulsory social security contributions. -/
  | socialSecurity
  /-- Art. 2(3)(b): fees not referred to in Art. 2(2). -/
  | otherFee
  /-- Art. 2(3)(c): dues of a contractual nature, such as consideration for public utilities. -/
  | contractualDue
  /-- Art. 2(3)(d): criminal penalties (public prosecution, or not covered by Art. 2(2)(a)). -/
  | criminalPenalty
  deriving Repr, DecidableEq

/-- Art. 2: is a claim of this kind within the scope of the Directive? -/
def ClaimKind.inScope : ClaimKind → Bool
  | .taxOrDuty | .agriculturalFund | .sugarLevy | .certificateFee => true
  | .adminPenalty r c => r && c
  | .interestOrCosts r => r
  | .socialSecurity | .otherFee | .contractualDue | .criminalPenalty => false

/-- Art. 2(3): the four exclusions are outside the scope. -/
theorem exclusions_out_of_scope :
    ClaimKind.socialSecurity.inScope = false ∧ ClaimKind.otherFee.inScope = false ∧
    ClaimKind.contractualDue.inScope = false ∧ ClaimKind.criminalPenalty.inScope = false :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Art. 2(2)(a): a fine counts only if it relates to a covered claim and comes from (or is
    confirmed at the request of) the competent tax authorities. -/
theorem adminPenalty_inScope_iff (r c : Bool) :
    (ClaimKind.adminPenalty r c).inScope = true ↔ r = true ∧ c = true := by
  simp [ClaimKind.inScope]

/-- Art. 23: purposes for which information received may be used. -/
inductive InfoUse where
  /-- Art. 23(1), second subparagraph: enforcement or precautionary measures on covered claims. -/
  | enforcement
  /-- Art. 23(1), second subparagraph: assessment and enforcement of compulsory social
      security contributions. -/
  | socialSecurity
  /-- Art. 23(3): other purposes; `providerAllowsSimilar`: the providing Member State's law
      allows use for similar purposes. -/
  | other (providerAllowsSimilar : Bool)
  deriving Repr, DecidableEq

/-- Art. 23(1) and (3): may the receiving Member State use the information for this purpose? -/
def InfoUse.permitted : InfoUse → Bool
  | .enforcement | .socialSecurity => true
  | .other p => p

/-- Arts. 2(3)(a) and 23(1): social security contributions cannot be recovered under the
    Directive, yet information received under it may be used to assess and enforce them. -/
theorem socialSecurity_contrast :
    ClaimKind.socialSecurity.inScope = false ∧ InfoUse.socialSecurity.permitted = true :=
  ⟨rfl, rfl⟩

/-- Art. 23(4): the Member State of origin may oppose onward transmission to a third Member
    State within ten working days of receiving the communication (day number). -/
def oppositionDeadline (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 10

/-- Art. 23(4): the opposition period lasts at least ten calendar days. -/
theorem oppositionDeadline_ge (hol : List Date) (received : Date) :
    received.toDays + 10 ≤ oppositionDeadline hol received :=
  le_addWorkingDays hol received.toDays 10

/-! ## Exchange of information (Arts. 5 to 7) -/

/-- Art. 5: a request for information. -/
structure InfoRequest where
  /-- Art. 5(1): the information is foreseeably relevant to the recovery. -/
  foreseeablyRelevant : Bool
  /-- Art. 5(2)(a): it could be obtained for similar claims of the requested Member State. -/
  obtainableDomestically : Bool
  /-- Art. 5(2)(b): it would disclose a commercial, industrial or professional secret. -/
  disclosesSecret : Bool
  /-- Art. 5(2)(c): disclosure would prejudice security or public policy. -/
  prejudicesPublicPolicy : Bool
  /-- Art. 5(3): held by a bank, financial institution, nominee, agent or fiduciary. -/
  heldByBankOrFiduciary : Bool := false
  /-- Art. 5(3): relates to ownership interests in a person. -/
  relatesToOwnership : Bool := false
  deriving Repr, DecidableEq

/-- Art. 5(1) and (2): the conditions of the duty to supply information. -/
def InfoRequest.conditionsMet (q : InfoRequest) : Bool :=
  q.foreseeablyRelevant && q.obtainableDomestically && !q.disclosesSecret &&
    !q.prejudicesPublicPolicy

/-- Art. 5(3): bank secrecy or ownership interests never justify a refusal by themselves. -/
theorem bank_secrecy_irrelevant (q : InfoRequest) (b o : Bool) :
    ({ q with heldByBankOrFiduciary := b, relatesToOwnership := o } : InfoRequest).conditionsMet =
      q.conditionsMet := rfl

/-- Art. 6: may the refunding Member State inform the Member State of establishment or residence
    of an upcoming refund? Only for taxes or duties other than VAT. -/
def maySpontaneouslyInform (refundOfVAT personInOtherMemberState : Bool) : Bool :=
  !refundOfVAT && personInOtherMemberState

/-- Art. 6: VAT refunds are outside spontaneous exchange under this Directive. -/
theorem no_spontaneous_vat (p : Bool) : maySpontaneouslyInform true p = false := rfl

/-- Art. 7(1) and (2): what officials of the applicant Member State may do. -/
inductive PresenceActivity where
  /-- Art. 7(1)(a): be present in the offices of the requested Member State. -/
  | inOffices
  /-- Art. 7(1)(b): be present during administrative enquiries. -/
  | inEnquiries
  /-- Art. 7(1)(c): assist the competent officials during court proceedings. -/
  | assistInCourt
  /-- Art. 7(2): interview individuals and examine records during enquiries. -/
  | interviewAndExamine
  deriving Repr, DecidableEq

/-- Art. 7: an arrangement for the presence of foreign officials. -/
structure Presence where
  /-- Art. 7(1): agreement between the applicant and requested authorities. -/
  agreed : Bool
  /-- Art. 7(3): written authority stating identity and official capacity. -/
  writtenAuthority : Bool
  /-- Art. 7(2): the agreement provides for interviews and examination of records. -/
  interviewsAgreed : Bool := false
  /-- Art. 7(2): the law of the requested Member State permits them. -/
  requestedLawPermits : Bool := false
  deriving Repr, DecidableEq

/-- Art. 7(1) to (3): may the officials carry out the activity? -/
def Presence.allows (p : Presence) : PresenceActivity → Bool
  | .interviewAndExamine => p.agreed && p.writtenAuthority && p.interviewsAgreed &&
      p.requestedLawPermits
  | _ => p.agreed && p.writtenAuthority

/-- Art. 7(1): nothing without an agreement. -/
theorem no_presence_without_agreement (p : Presence) (h : p.agreed = false)
    (a : PresenceActivity) : p.allows a = false := by
  cases a <;> simp [Presence.allows, h]

/-- Art. 7(2): interviews need the requested Member State's law. -/
theorem interview_needs_law (p : Presence) (h : p.requestedLawPermits = false) :
    p.allows .interviewAndExamine = false := by
  simp [Presence.allows, h]

/-! ## Notification of documents (Arts. 8 and 9) -/

/-- Art. 8: a request for notification. -/
structure NotificationRequest where
  /-- Art. 8(2): the applicant cannot notify under its own rules. -/
  unableUnderOwnRules : Bool
  /-- Art. 8(2): own notification would give rise to disproportionate difficulties. -/
  disproportionate : Bool
  /-- Art. 8(1)(a): identification of the addressee. -/
  addresseeData : Bool
  /-- Art. 8(1)(b): purpose and period of notification. -/
  purposeAndPeriod : Bool
  /-- Art. 8(1)(c): description of the document, nature and amount of the claim. -/
  documentDescribed : Bool
  /-- Art. 8(1)(d): contact details of the responsible offices. -/
  contactOffices : Bool
  deriving Repr, DecidableEq

/-- Art. 8(1), second subparagraph: the standard form has the minimum contents. -/
def NotificationRequest.formComplete (n : NotificationRequest) : Bool :=
  n.addresseeData && n.purposeAndPeriod && n.documentDescribed && n.contactOffices

/-- Art. 8(1) and (2): conditions of the duty to notify. -/
def NotificationRequest.conditionsMet (n : NotificationRequest) : Bool :=
  (n.unableUnderOwnRules || n.disproportionate) && n.formComplete

/-- Art. 8 here and Art. 14(6) of Regulation 389/2012: an excise notification request about a
    recovery document is inadmissible under the excise Regulation; it goes under Art. 8 of this
    Directive. -/
theorem excise_recovery_documents_here (n : ExciseCooperation.NotificationRequest)
    (h : n.recoveryDocument = true) : n.admissible = false := by
  simp [ExciseCooperation.NotificationRequest.admissible, h]

/-- Arts. 9 and 14: the Member States whose law and courts are concerned. -/
inductive Forum where
  /-- The applicant Member State. -/
  | applicantState
  /-- The requested Member State. -/
  | requestedState
  deriving Repr, DecidableEq

/-- Art. 9: means of notification. -/
inductive NotificationMeans where
  /-- Art. 9(1): by the requested authority, under the requested Member State's law. -/
  | viaRequestedAuthority
  /-- Art. 9(2), second subparagraph: directly by registered mail. -/
  | registeredMail
  /-- Art. 9(2), second subparagraph: directly by electronic means. -/
  | electronic
  /-- Art. 9(2), first subparagraph: another form under the applicant Member State's rules. -/
  | otherApplicantForm
  deriving Repr, DecidableEq

/-- Art. 9: is the means available? `applicantRulesAllow` is the applicant's law on other
    forms. -/
def NotificationMeans.available (applicantRulesAllow : Bool) : NotificationMeans → Bool
  | .otherApplicantForm => applicantRulesAllow
  | _ => true

/-- Art. 9: the Member State whose authority made the notification. -/
def NotificationMeans.madeBy : NotificationMeans → Forum
  | .viaRequestedAuthority => .requestedState
  | _ => .applicantState

/-! ## Recovery and precautionary measures (Arts. 10 to 17) -/

/-- Art. 10 to 12, with C-34/17: a request for recovery. -/
structure RecoveryRequest where
  /-- Art. 10(1): an instrument permitting enforcement exists in the applicant Member State. -/
  enforcementInstrument : Bool
  /-- Art. 11(1): the claim or the instrument is contested in the applicant Member State. -/
  contested : Bool := false
  /-- Art. 14(4), third subparagraph: reasoned request to recover a contested claim, allowed
      by the laws of both Member States. -/
  contestedRecoveryRequested : Bool := false
  /-- Art. 11(2): appropriate recovery procedures applied in the applicant Member State. -/
  domesticProceduresApplied : Bool
  /-- Art. 11(2)(a): obviously no assets, or the procedures will not lead to full payment. -/
  insufficientAssetsAtHome : Bool := false
  /-- Art. 11(2)(a): specific information on assets in the requested Member State. -/
  assetsInRequestedState : Bool := false
  /-- Art. 11(2)(b): domestic procedures would give rise to disproportionate difficulty. -/
  disproportionateDifficulty : Bool := false
  /-- Art. 12(1): accompanied by a uniform instrument permitting enforcement. -/
  uniformInstrument : Bool
  /-- C-34/17 Donnellan: the decision on the claim was properly notified to the person before
      the request (Art. 14(1) and (2) read with Art. 47 of the Charter). -/
  notifiedBeforeRequest : Bool := true
  deriving Repr, DecidableEq

/-- Art. 11(1): no request while contested, save Art. 14(4), third subparagraph. -/
def RecoveryRequest.contestOk (q : RecoveryRequest) : Bool :=
  !q.contested || q.contestedRecoveryRequested

/-- Art. 11(2): domestic procedures applied first, save the exceptions (a) and (b). -/
def RecoveryRequest.priorProceduresOk (q : RecoveryRequest) : Bool :=
  q.domesticProceduresApplied || (q.insufficientAssetsAtHome && q.assetsInRequestedState) ||
    q.disproportionateDifficulty

/-- Arts. 10(1), 11 and 12(1): may the applicant authority make the request? -/
def RecoveryRequest.admissible (q : RecoveryRequest) : Bool :=
  q.enforcementInstrument && q.contestOk && q.priorProceduresOk && q.uniformInstrument

/-- Art. 10(1) with C-34/17: conditions of the duty to recover (before the limits of
    Art. 18). -/
def RecoveryRequest.conditionsMet (q : RecoveryRequest) : Bool :=
  q.admissible && q.notifiedBeforeRequest

/-- Art. 11(2)(a): assets in the requested Member State alone do not dispense with domestic
    procedures; it must also be obvious that those procedures will fail. -/
theorem assets_abroad_alone_insufficient (q : RecoveryRequest)
    (h1 : q.domesticProceduresApplied = false) (h2 : q.insufficientAssetsAtHome = false)
    (h3 : q.disproportionateDifficulty = false) : q.admissible = false := by
  simp [RecoveryRequest.admissible, RecoveryRequest.priorProceduresOk, h1, h2, h3]

/-- C-34/17: without proper notification before the request the requested authority may refuse
    to enforce. -/
theorem donnellan (q : RecoveryRequest) (h : q.notifiedBeforeRequest = false) :
    q.conditionsMet = false := by
  simp [RecoveryRequest.conditionsMet, h]

/-- Art. 16(1): a request for precautionary measures. -/
structure PrecautionaryRequest where
  /-- Art. 16(1): the claim or instrument is contested, or there is no instrument permitting
      enforcement yet. -/
  contestedOrNoInstrument : Bool
  /-- Art. 16(1): allowed by the requested Member State's law and practices. -/
  requestedLawAllows : Bool
  /-- Art. 16(1): possible in a similar situation in the applicant Member State, as assessed by
      the applicant authorities (C-420/19). -/
  possibleInApplicantState : Bool
  /-- Art. 16(1), with C-420/19: the requested court's own view of whether the conditions are
      met; it does not count. -/
  requestedCourtView : Bool := true
  deriving Repr, DecidableEq

/-- Art. 16(1): conditions of the duty to take precautionary measures. -/
def PrecautionaryRequest.conditionsMet (p : PrecautionaryRequest) : Bool :=
  p.contestedOrNoInstrument && p.requestedLawAllows && p.possibleInApplicantState

/-- Art. 16 with C-420/19: the courts of the requested Member State are bound by the applicant's
    assessment; their own view changes nothing. -/
theorem heavyinstall (p : PrecautionaryRequest) (v : Bool) :
    ({ p with requestedCourtView := v } : PrecautionaryRequest).conditionsMet =
      p.conditionsMet := rfl

/-- Arts. 11(1) and 16(1): a contested claim bars a recovery request (absent a reasoned request
    under Art. 14(4)), yet it is exactly the case that opens precautionary measures. -/
theorem contested_blocks_recovery_not_precaution (q : RecoveryRequest)
    (h1 : q.contested = true) (h2 : q.contestedRecoveryRequested = false)
    (p : PrecautionaryRequest) (hp : p.contestedOrNoInstrument = true)
    (hl : p.requestedLawAllows = true) (ha : p.possibleInApplicantState = true) :
    q.admissible = false ∧ p.conditionsMet = true := by
  constructor
  · simp [RecoveryRequest.admissible, RecoveryRequest.contestOk, h1, h2]
  · simp [PrecautionaryRequest.conditionsMet, hp, hl, ha]

/-! ## Disputes (Art. 14) -/

/-- Art. 14(1) and (2), with C-695/17: subject matter of a dispute. -/
inductive DisputeSubject where
  /-- Art. 14(1): the claim itself. -/
  | claim
  /-- Art. 14(1): the initial instrument permitting enforcement. -/
  | initialInstrument
  /-- Art. 14(1): the uniform instrument permitting enforcement. -/
  | uniformInstrument
  /-- Art. 14(1): validity of a notification by an authority of the applicant Member State. -/
  | applicantNotification
  /-- Art. 14(2): enforcement measures taken in the requested Member State. -/
  | enforcementMeasure
  /-- Art. 14(2): validity of a notification by an authority of the requested Member State. -/
  | requestedNotification
  /-- Art. 14(2) with C-695/17: restitution to an insolvency estate of sums recovered at the
      applicant's request, based on a dispute about enforcement measures. -/
  | insolvencyRestitution
  deriving Repr, DecidableEq

/-- Art. 14(1) and (2): the Member State whose competent bodies hear the dispute. -/
def DisputeSubject.forum : DisputeSubject → Forum
  | .claim | .initialInstrument | .uniformInstrument | .applicantNotification => .applicantState
  | .enforcementMeasure | .requestedNotification | .insolvencyRestitution => .requestedState

/-- Art. 14(1) and (2) with Art. 9: a dispute about the validity of a notification goes to the
    Member State whose authority made it. -/
theorem notification_dispute_forum (m : NotificationMeans) :
    (if m.madeBy = .requestedState then DisputeSubject.requestedNotification
      else DisputeSubject.applicantNotification).forum = m.madeBy := by
  cases m <;> rfl

/-- Art. 14(3) and (4): state of enforcement when the claim is (partly) contested. -/
structure ContestState where
  /-- The amount of the claim, in cents. -/
  totalCents : Nat
  /-- Art. 14(3): the contested part, in cents. -/
  contestedCents : Nat
  /-- Art. 14(4), third subparagraph: reasoned request to recover the contested part, allowed
      by the laws concerned. -/
  recoverContested : Bool := false
  /-- Art. 14(4), fourth subparagraph: a mutual agreement procedure that may affect the claim. -/
  mapPending : Bool := false
  /-- Art. 14(4), fourth subparagraph: immediate urgency because of fraud or insolvency. -/
  urgency : Bool := false
  deriving Repr, DecidableEq

/-- Art. 14(4): the amount on which enforcement may continue, in cents. -/
def ContestState.enforceableCents (s : ContestState) : Nat :=
  if s.mapPending && !s.urgency then 0
  else if s.recoverContested then s.totalCents
  else s.totalCents - s.contestedCents

/-- Art. 14(4): enforcement never exceeds the claim. -/
theorem enforceable_le_total (s : ContestState) : s.enforceableCents ≤ s.totalCents := by
  unfold ContestState.enforceableCents
  split
  · exact Nat.zero_le _
  · split <;> omega

/-- Art. 14(4), first subparagraph: absent a mutual agreement procedure, the uncontested part is
    always enforceable. -/
theorem uncontested_enforceable (s : ContestState) (h : s.mapPending = false) :
    s.totalCents - s.contestedCents ≤ s.enforceableCents := by
  unfold ContestState.enforceableCents
  cases s.recoverContested <;> simp [h]

/-! ## Remittance and costs (Arts. 13 and 20) -/

/-- Arts. 13(5) and 20(1): amounts recovered by the requested authority, in cents. -/
structure Proceeds where
  /-- Art. 13(5): the claim recovered. -/
  claimCents : Nat
  /-- Art. 13(3) and (4): late-payment and instalment interest. -/
  interestCents : Nat
  /-- Art. 20(1): recovery costs recovered from the person concerned. -/
  costsCents : Nat
  deriving Repr, DecidableEq

/-- Art. 13(5): remitted to the applicant authority. -/
def Proceeds.remitted (p : Proceeds) : Nat := p.claimCents + p.interestCents

/-- Art. 20(1): retained by the requested authority. -/
def Proceeds.retained (p : Proceeds) : Nat := p.costsCents

/-- Arts. 13(5) and 20(1): everything recovered is either remitted or retained. -/
theorem proceeds_split (p : Proceeds) :
    p.remitted + p.retained = p.claimCents + p.interestCents + p.costsCents := rfl

/-- Art. 20(2) and (3): facts on the costs of assistance. -/
structure CostCase where
  /-- Art. 20(2), second subparagraph: recovery creates a specific problem. -/
  specificProblem : Bool := false
  /-- Art. 20(2), second subparagraph: a very large amount in costs. -/
  veryLargeCosts : Bool := false
  /-- Art. 20(2), second subparagraph: organised crime. -/
  organisedCrime : Bool := false
  /-- Art. 20(2), second subparagraph: the authorities agreed a specific arrangement. -/
  arrangementAgreed : Bool := false
  /-- Art. 20(3): actions held unfounded as to the claim or the instrument. -/
  unfoundedAction : Bool := false
  deriving Repr, DecidableEq

/-- Art. 20(2) and (3): does the applicant Member State owe costs to the requested one? -/
def CostCase.reimbursementDue (k : CostCase) : Bool :=
  k.unfoundedAction ||
    ((k.specificProblem || k.veryLargeCosts || k.organisedCrime) && k.arrangementAgreed)

/-- Art. 20(2), first subparagraph: in the ordinary case costs are renounced. -/
theorem costs_renounced : ({} : CostCase).reimbursementDue = false := rfl

/-- Art. 20(2), second subparagraph: an arrangement alone is not enough without one of the three
    special situations. -/
theorem arrangement_needs_reason (k : CostCase) (h1 : k.specificProblem = false)
    (h2 : k.veryLargeCosts = false) (h3 : k.organisedCrime = false)
    (h4 : k.unfoundedAction = false) : k.reimbursementDue = false := by
  simp [CostCase.reimbursementDue, h1, h2, h3, h4]

/-! ## Limitation (Art. 19) -/

/-- Art. 19(1): limitation is governed solely by the applicant Member State's law. -/
def limitationLaw : Forum := .applicantState

/-- Art. 19(2): does a step taken by the requested authority suspend, interrupt or prolong the
    limitation period in the applicant Member State? `requestedLawKnowsEffect`: the requested
    Member State's law provides for such effects at all. -/
def stepEffectInApplicant (requestedLawKnowsEffect effectUnderRequestedLaw
    applicantProvidesCorresponding effectIfTakenInApplicant : Bool) : Bool :=
  if requestedLawKnowsEffect then effectUnderRequestedLaw && applicantProvidesCorresponding
  else effectIfTakenInApplicant

/-- Art. 19(2), first subparagraph: no effect unless the applicant's law provides the
    corresponding effect. -/
theorem step_needs_applicant_law (e x : Bool) :
    stepEffectInApplicant true e false x = false := by
  simp [stepEffectInApplicant]

/-! ## Limits to the obligation (Art. 18) -/

/-- Arts. 5, 7, 8, 10 and 16: the kinds of assistance requested. -/
inductive Assistance where
  /-- Art. 5: information. -/
  | information
  /-- Art. 7: presence and participation in enquiries. -/
  | presence
  /-- Art. 8: notification. -/
  | notification
  /-- Art. 10: recovery. -/
  | recovery
  /-- Art. 16: precautionary measures. -/
  | precautionary
  deriving Repr, DecidableEq

/-- Art. 18(1): the hardship exception covers only the assistance of Arts. 10 to 16. -/
def Assistance.hardshipApplies : Assistance → Bool
  | .recovery | .precautionary => true
  | _ => false

/-- Art. 18(2): the age limit covers the assistance of Arts. 5 and 7 to 16, i.e. every kind. -/
def Assistance.ageLimitApplies (_ : Assistance) : Bool := true

/-- Art. 18(2): a claim, its amount and the dates relevant to its age. -/
structure Claim where
  /-- Art. 2: the kind of claim. -/
  kind : ClaimKind
  /-- Art. 18(3): the amount, in cents. -/
  amountCents : Nat
  /-- Art. 18(2), first subparagraph: due date in the applicant Member State. -/
  dueDate : Date
  /-- Art. 18(2), second subparagraph: when the claim or instrument was contested, the date
      from which it may no longer be contested. -/
  contestFinal : Option Date := none
  /-- Art. 18(2), second subparagraph: at the initial request the claim or instrument is
      contested and may still be contested, so the 5-year period has not started yet. -/
  contestPending : Bool := false
  /-- Art. 18(2), third subparagraph: when a postponement or instalment plan was granted, the
      end of the entire payment period. -/
  planEnd : Option Date := none
  deriving Repr, DecidableEq

/-- Helper for Art. 18(2): the later of `a` and an optional date. -/
def laterOf (a : Date) : Option Date → Date
  | none => a
  | some b => if a ≤ b then b else a

/-- Helper for Art. 18(2): `laterOf` is never earlier than its first argument. -/
theorem le_laterOf (a : Date) (o : Option Date) : a ≤ laterOf a o := by
  cases o with
  | none => exact Nat.le_refl _
  | some b =>
    show a.toDays ≤ (if a ≤ b then b else a).toDays
    split
    · assumption
    · exact Nat.le_refl _

/-- Art. 18(2): start of the 5-year period (due date, or later starting points of the second
    and third subparagraphs). -/
def Claim.fiveYearStart (c : Claim) : Date := laterOf (laterOf c.dueDate c.contestFinal) c.planEnd

/-- Art. 18(2), fourth subparagraph: the claim was contested or had a payment plan. -/
def Claim.extended (c : Claim) : Bool :=
  c.contestPending || c.contestFinal.isSome || c.planEnd.isSome

/-- Art. 18(2): is the claim more than 5 years old (or, in the extended cases, more than 10
    years after its due date) at the initial request? -/
def Claim.tooOld (c : Claim) (initial : Date) : Bool :=
  (!c.contestPending && decide (c.fiveYearStart.addMonths 60 < initial)) ||
    (c.extended && decide (c.dueDate.addMonths 120 < initial))

/-- Art. 18(2): the 5-year period never starts before the due date. -/
theorem dueDate_le_fiveYearStart (c : Claim) : c.dueDate ≤ c.fiveYearStart :=
  Nat.le_trans (le_laterOf c.dueDate c.contestFinal) (le_laterOf _ c.planEnd)

/-- Art. 18(2): a claim that is too old stays too old for any later initial request. -/
theorem tooOld_mono (c : Claim) {d d' : Date} (h : d ≤ d') (hx : c.tooOld d = true) :
    c.tooOld d' = true := by
  have hd : d.toDays ≤ d'.toDays := h
  unfold Claim.tooOld at *
  rw [Bool.or_eq_true, Bool.and_eq_true, Bool.and_eq_true] at hx ⊢
  rcases hx with ⟨h0, h1⟩ | ⟨h2, h3⟩
  · left
    refine ⟨h0, ?_⟩
    have h1' : (c.fiveYearStart.addMonths 60).toDays < d.toDays := of_decide_eq_true h1
    exact decide_eq_true (show c.fiveYearStart.addMonths 60 < d' from Nat.lt_of_lt_of_le h1' hd)
  · right
    have h3' : (c.dueDate.addMonths 120).toDays < d.toDays := of_decide_eq_true h3
    exact ⟨h2, decide_eq_true (show c.dueDate.addMonths 120 < d' from Nat.lt_of_lt_of_le h3' hd)⟩

/-- Art. 18(2): more than 10 years after the due date, a claim is always too old, whatever its
    history (contest or payment plan). -/
theorem tooOld_after_ten_years (c : Claim) (hv : c.dueDate.Valid) (d : Date)
    (h : c.dueDate.addMonths 120 < d) : c.tooOld d = true := by
  have hk := ExciseCooperation.addMonths_key_le hv (show 60 ≤ 120 by decide)
  have h6 : (c.dueDate.addMonths 60).toDays ≤ (c.dueDate.addMonths 120).toDays :=
    Date.toDays_le_of_key_le (Date.addMonths_valid hv 60) (Date.addMonths_valid hv 120) hk
  have h' : (c.dueDate.addMonths 120).toDays < d.toDays := h
  unfold Claim.tooOld Claim.extended Claim.fiveYearStart
  rw [Bool.or_eq_true]
  cases hq : c.contestPending
  · cases hc : c.contestFinal <;> cases hp : c.planEnd
    · left
      rw [Bool.and_eq_true]
      exact ⟨rfl, decide_eq_true (show c.dueDate.addMonths 60 < d from Nat.lt_of_le_of_lt h6 h')⟩
    all_goals
      right
      rw [Bool.and_eq_true]
      exact ⟨rfl, decide_eq_true h⟩
  · right
    rw [Bool.and_eq_true]
    exact ⟨rfl, decide_eq_true h⟩

/-- Art. 18(3): the threshold, EUR 1 500 in cents. -/
def thresholdCents : Nat := 150000

/-- Art. 18(3): total amount of the claims covered by the Directive, in cents. -/
def coveredTotal : List Claim → Nat
  | [] => 0
  | c :: cs => (if c.kind.inScope then c.amountCents else 0) + coveredTotal cs

/-- Art. 18(3): adding a claim never lowers the total. -/
theorem coveredTotal_le_cons (c : Claim) (cs : List Claim) :
    coveredTotal cs ≤ coveredTotal (c :: cs) := by
  simp only [coveredTotal]
  omega

/-- Art. 18(3): if the threshold is met, it stays met when claims are added. -/
theorem threshold_mono (c : Claim) (cs : List Claim) (h : thresholdCents ≤ coveredTotal cs) :
    thresholdCents ≤ coveredTotal (c :: cs) :=
  Nat.le_trans h (coveredTotal_le_cons c cs)

/-- Arts. 5, 7, 8, 10, 16 and 18: a request for assistance. -/
structure Request where
  /-- The kind of assistance requested. -/
  assistance : Assistance
  /-- Art. 18(2): date of the initial request for assistance. -/
  initialDate : Date
  /-- Art. 18(3): the claims for which assistance is requested. -/
  claims : List Claim
  /-- Art. 18(1): recovery would create serious economic or social difficulties because of the
      debtor's situation, and national law allows that exception for national claims. -/
  hardship : Bool := false
  deriving Repr, DecidableEq

/-- Art. 18(1) to (3): the claims for which the requested authority is obliged to assist, given
    whether the conditions of the article concerned (`conditionsMet`, e.g.
    `RecoveryRequest.conditionsMet`) are met. -/
def Request.obligedClaims (r : Request) (conditionsMet : Bool) : List Claim :=
  if conditionsMet && !(r.assistance.hardshipApplies && r.hardship) &&
      decide (thresholdCents ≤ coveredTotal r.claims) then
    r.claims.filter (fun c => c.kind.inScope && !(r.assistance.ageLimitApplies &&
      c.tooOld r.initialDate))
  else []

/-- Art. 18: is the requested authority obliged to grant (some of) the assistance? -/
def Request.obliged (r : Request) (conditionsMet : Bool) : Bool :=
  !(r.obligedClaims conditionsMet).isEmpty

/-- Art. 18: the obligation never extends beyond the claims requested. -/
theorem obligedClaims_sublist (r : Request) (b : Bool) :
    (r.obligedClaims b).Sublist r.claims := by
  unfold Request.obligedClaims
  split
  · exact List.filter_sublist
  · exact List.nil_sublist _

/-- Art. 18(3): below EUR 1 500 in total, assistance is never mandatory, whatever the kind of
    assistance and whatever the other conditions. -/
theorem not_obliged_below_threshold (r : Request) (b : Bool)
    (h : coveredTotal r.claims < thresholdCents) : r.obliged b = false := by
  have hd : decide (thresholdCents ≤ coveredTotal r.claims) = false :=
    decide_eq_false (Nat.not_le.mpr h)
  simp [Request.obliged, Request.obligedClaims, hd]

/-- Art. 18(1): hardship removes the obligation to recover or take precautionary measures. -/
theorem not_obliged_hardship (r : Request) (b : Bool) (h1 : r.assistance.hardshipApplies = true)
    (h2 : r.hardship = true) : r.obliged b = false := by
  simp [Request.obliged, Request.obligedClaims, h1, h2]

/-- Art. 18(2): a claim that is too old is never among the obliged claims. -/
theorem old_claim_not_obliged (r : Request) (b : Bool) (c : Claim)
    (h : c.tooOld r.initialDate = true) : c ∉ r.obligedClaims b := by
  unfold Request.obligedClaims
  split
  · simp [List.mem_filter, h, Assistance.ageLimitApplies]
  · simp

/-- Art. 18: without the conditions of the article concerned there is no obligation. -/
theorem not_obliged_without_conditions (r : Request) : r.obliged false = false := by
  simp [Request.obliged, Request.obligedClaims]

/-- Arts. 5(4) and 18(4): grounds for refusing, to be communicated to the applicant authority. -/
inductive Ground where
  /-- The conditions of the article concerned are not met (Arts. 5(2), 7, 8(2), 10, 11, 16). -/
  | conditionsNotMet
  /-- Art. 18(1): serious economic or social difficulties. -/
  | seriousDifficulties
  /-- Art. 18(2): claims more than 5 years old. -/
  | tooOld
  /-- Art. 18(3): total below EUR 1 500. -/
  | belowThreshold
  deriving Repr, DecidableEq

/-- Arts. 5(4) and 18(4): the grounds the requested authority communicates. -/
def Request.grounds (r : Request) (conditionsMet : Bool) : List Ground :=
  (if conditionsMet then [] else [.conditionsNotMet]) ++
  (if r.assistance.hardshipApplies && r.hardship then [.seriousDifficulties] else []) ++
  (if r.claims.any (fun c => c.tooOld r.initialDate) then [.tooOld] else []) ++
  (if coveredTotal r.claims < thresholdCents then [.belowThreshold] else [])

/-- Art. 18(3) and (4): below the threshold, that ground is always given. -/
theorem belowThreshold_ground (r : Request) (b : Bool)
    (h : coveredTotal r.claims < thresholdCents) : Ground.belowThreshold ∈ r.grounds b := by
  simp [Request.grounds, h]

/-- Art. 18(3): the counterexample at exactly EUR 1 500: one VAT claim of 150 000 cents, due on
    15 January 2025, recovery requested on 1 December 2026. -/
def exactlyThreshold : Request :=
  { assistance := .recovery, initialDate := ⟨2026, 12, 1⟩,
    claims := [{ kind := .taxOrDuty, amountCents := 150000, dueDate := ⟨2025, 1, 15⟩ }] }

/-- Art. 18(3): "less than EUR 1 500" is strict: at exactly EUR 1 500 the obligation remains. -/
theorem obliged_at_exactly_threshold : exactlyThreshold.obliged true = true := by decide

/-- Art. 18(3): one cent less and there is no obligation. -/
theorem not_obliged_one_cent_below :
    ({ exactlyThreshold with
        claims := [{ kind := .taxOrDuty, amountCents := 149999, dueDate := ⟨2025, 1, 15⟩ }] } :
      Request).obliged true = false := by decide

/-- Art. 18(3): the threshold is on the total; two claims each below EUR 1 500 together reach
    it. -/
theorem total_not_per_claim :
    ({ exactlyThreshold with
        claims := [{ kind := .taxOrDuty, amountCents := 100000, dueDate := ⟨2025, 1, 15⟩ },
                   { kind := .taxOrDuty, amountCents := 60000, dueDate := ⟨2025, 6, 30⟩ }] } :
      Request).obliged true = true := by decide

/-- Art. 31 of 32010L0024: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art31Addressees : List String := ["Member States"]

end EuLaw.Tax.RecoveryAssistance

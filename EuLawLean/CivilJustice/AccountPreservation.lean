import EuLawLean.CivilJustice.Jurisdiction
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 655/2014 (European Account Preservation Order)

Regulation (EU) No 655/2014 of the European Parliament and of the Council of 15 May 2014
establishing a European Account Preservation Order procedure to facilitate cross-border debt
recovery in civil and commercial matters (OJ L 189, 27.6.2014, p. 59).

ELI: <https://eur-lex.europa.eu/eli/reg/2014/655/oj>. Version used: consolidated text
02014R0655-20250501 (CELEX 32014R0655), retrieved from CELLAR on 11 December 2026. It
incorporates the only amending act recorded by CELLAR, Regulation (EU) 2023/2844 (digitalisation
of judicial cooperation); the consolidated text cites it in Arts. 8(4), 17(5), 29 and 36
(electronic means of communication). The amending act itself was not read in this run; the
time limits of Arts. 29(2) and 36(4) are taken from the consolidated text.

## Checked figures and rules

* Art. 2: pecuniary claims in civil and commercial matters in cross-border cases; revenue,
  customs, administrative matters and acta iure imperii outside; exclusions of Art. 2(2)(a)
  to (e) (matrimonial property, wills and succession including maintenance by reason of death,
  claims against a debtor in insolvency proceedings, social security, arbitration); accounts
  immune from seizure, settlement-system accounts (Art. 2(3)) and central bank accounts held in
  the capacity of monetary authority (Art. 2(4)) excluded. Maintenance from family relationships
  is not excluded (unlike Brussels Ia Art. 1(2)(e)).
* Recitals 48 to 51 (read in the original text, OJ L 189, 27.6.2014, retrieved from CELLAR on
  11 December 2026): the Regulation applies only to Member States bound by it, creditors must be
  domiciled in, and accounts maintained in, such a Member State (recital 48); Ireland notified
  its wish to take part in the adoption and application under Art. 3 of Protocol No 21
  (recital 49); the United Kingdom (recital 50, Protocol No 21) and Denmark (recital 51,
  Protocol No 22) do not take part and are not bound.
* Art. 3: cross-border if an account is maintained in a Member State other than (a) the Member
  State of the court seised or (b) the creditor's Member State of domicile; assessed at the date
  of lodging.
* Art. 4(4): Member State of the account: the IBAN country, otherwise the bank's head office or
  the branch; Art. 4(6): the creditor is domiciled in a Member State.
* Art. 5: available before or during proceedings on the substance (point (a)) or after a
  judgment, court settlement or authentic instrument (point (b)).
* Art. 6: without a title, the courts with jurisdiction on the substance (6(1)), but only the
  courts of the consumer debtor's domicile for a consumer contract (6(2)); with a judgment or
  court settlement, the courts of the Member State where it was given (6(3)); with an authentic
  instrument, the designated courts of the Member State where it was drawn up (6(4)).
* Art. 7: urgent need because of a real risk to enforcement (7(1)); without a title, also
  likely success on the substance (7(2)).
* Art. 10: proceedings on the substance within 30 days of lodging or 14 days of the issue of the
  Order, whichever is later; otherwise revocation or termination (10(2)).
* Art. 12: security mandatory without a title unless inappropriate (12(1)); discretionary with a
  title (12(2)).
* Art. 13(2) and (4): presumed fault; law of the Member State of enforcement, several of them:
  debtor's habitual residence, failing that the closest connection.
* Art. 14(1): account information only for a creditor with a title: enforceable, or not yet
  enforceable with a substantial amount and an urgent need.
* Arts. 15 and 8(2)(g): interest always, costs only with a title.
* Art. 16(1), (4): no simultaneous applications to different courts by the creditor for a
  European Order for the same claim against the same debtor. If informed of an equivalent
  national order already obtained, the court assesses whether issue remains appropriate in full
  or in part. Art. 13(2)(c) requires a subsequent finding that a breach of Art. 16 caused
  inappropriate or excessive issue.
* Art. 16(2), (3): the filing includes a declaration even where the creditor has no
  equivalent national application to report. During the European issuing proceedings the
  creditor reports national grants and their subsequent implementation without delay, and
  also reports relevant rejections. Art. 8(2)(m) requires the extent of implementation of a
  national order already obtained at the date of filing. Implementing Regulation 2016/1823,
  Annex I, section 13 provides the corresponding form. [Application form](https://eur-lex.europa.eu/eli/reg_impl/2016/1823/oj/eng).
  [Consolidated Regulation](https://eur-lex.europa.eu/eli/reg/2014/655/2025-05-01/eng).
* Art. 17(4): never more than the amount applied for.
* Art. 18: decision by the end of the 10th working day after lodging or completion without a
  title, the 5th with a title, the 5th after an oral hearing; without delay once security is
  provided (18(4)) or account information received (18(5)).
* Art. 20: preservation lasts until revocation, termination of enforcement or an enforcement
  measure taking effect.
* Arts. 21 and 37: appeal of the creditor within 30 days of notice of the rejection, ex parte if
  rejected in whole; either party may appeal decisions under Arts. 33, 34 and 35.
* Art. 24: the amount preserved never exceeds the Order (24(5)) nor the funds available (24(6));
  order of priority of 24(7); release to the creditor only on the three conditions of 24(3);
  an unidentified account is not preserved unless the number came from Art. 14 (24(4)).
* Art. 25: declaration by the end of the 3rd working day after implementation, 8th in
  exceptional circumstances; transmission by the authority by the end of the 1st working day.
* Art. 27(2): request for release of over-preserved amounts by the end of the 3rd working day
  after receipt of the declaration; Art. 28(2) and (3): service initiated within the same time.
* Art. 29(2): acknowledgment of receipt by the end of the following working day.
* Arts. 30 and 31: joint and nominee accounts and amounts exempt from seizure follow the law of
  the Member State of enforcement.
* Art. 33: grounds (a) to (g) for revocation or modification in the Member State of origin;
  service within 14 days of the preservation (33(1)(b)); cure within 14 days of being informed
  of the debtor's application (33(3), (4)); review of the security (33(2)).
* Art. 34: limitation (34(1)(a)) and termination (34(1)(b)(i) to (iv), which takes up only
  points (b) to (g) of Art. 33(1)) in the Member State of enforcement; public policy (34(2)).
* Art. 35: changed circumstances (either party, court of origin), joint settlement, adjustment
  of the exemption at the creditor's request.
* Art. 36(3) and (4): both parties heard except under Arts. 34(1)(a) and 35(3); decision within
  21 days of receiving all the information.
* Art. 38: security in lieu at least equal to the amount of the Order (court of origin) or the
  amount preserved in that Member State (Member State of enforcement).
* Art. 39: third parties contest the Order in the Member State of origin and its enforcement in
  the Member State of enforcement.
* Arts. 41 to 43: representation not mandatory to obtain an Order; fees not higher than for
  equivalent national orders; bank fees for account information not above the actual costs.
* Art. 45: exceptional circumstances only.
* Art. 47(2): data kept at most six months after the proceedings ended.
* Art. 49(1): translation of the Order and the application; other documents only if the court
  so decides.
* Art. 54: entry into force on the twentieth day after publication (17 July 2014); application
  from 18 January 2017, Art. 50 from 18 July 2016.

## Case law (operative parts read on CELLAR)

* C-555/18 K.H.K. Accounting (7 November 2019): a non-enforceable order for payment is not an
  authentic instrument (Art. 4(10)); proceedings for an order for payment are proceedings on the
  substance (Art. 5(a)); judicial vacations are not exceptional circumstances (Art. 45).
* C-291/21 Starkinvest (20 April 2023): a judgment ordering a penalty payment for a future
  breach, which does not definitively set its amount, is not a judgment requiring the debtor to
  pay the claim; the creditor must show likely success (Art. 7(2)).
* C-198/24 TQ v Mr Green Limited (21 May 2026, provisional text): for urgency under Art. 7(1)
  the court may take into account conduct of the debtor several years before the application
  and a law of the debtor's Member State capable of impeding enforcement.

## Assumptions

* Arts. 2(3), (4): an excluded account is not an account to be preserved, so it does not make
  the case cross-border (Art. 3); at the enforcement stage Art. 34(1)(b)(i) applies.
* Art. 10 applies only to an application declared as made before proceedings on the substance;
  a decision that does not require payment (C-291/21) does not by itself trigger it.
* "Without delay" duties (Arts. 17(2), 18(4), (5), 23(2), 24(1)) carry no fixed day and are not
  modelled as deadlines.
* Art. 37 grants the appeal against decisions under Arts. 33 to 35 only; an appeal against a
  decision under Art. 38 is left to national law.
* Art. 3 with several accounts: the case is cross-border if at least one account to be
  preserved is cross-border.
* A decision that does not require the debtor to pay the claim (C-291/21) is treated as no title
  for all purposes (Arts. 6, 7, 12, 14, 15 and 18), not only for Art. 7(2).
* Art. 6(1): the Member States with jurisdiction on the substance are an input; the helper
  `substanceFromBrusselsIa` gives them when Brussels Ia applies, national rules are not modelled.
* Urgency, likely success, the appropriateness of security, exemptions from seizure and the
  extent to which joint accounts may be preserved are findings of fact or of national law, given
  as inputs (Booleans or amounts).
* Art. 24(7) is applied to the accounts given, taken to be held with the same bank.
* Calendar periods (Arts. 10, 21, 33 and 36) follow Regulation 1182/71 with the holidays of the
  court concerned; working-day limits count working days strictly after the triggering day.
* Art. 47(2): six calendar months after the end of the proceedings, without Art. 3(4) of
  Regulation 1182/71.
* Art. 10(1): the extension at the debtor's request is not modelled.

Not modelled: the forms and the remaining content of the application and Order (Arts. 8, 19), taking
of evidence (Art. 9), recognition and enforcement procedure (Arts. 22, 23), ranking (Art. 32),
the information duties and committee (Arts. 50 to 53).
Pending proposals were not checked against their text; none is modelled.
-/

namespace EuLaw.CivilJustice.AccountPreservation

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.CivilJustice.BrusselsIa
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays addWorkingDays_mono
  addWorkingDays_isWorking)

/-! ## Application in time (Art. 54) -/

/-- Art. 54: date of publication in the Official Journal (OJ L 189, 27.6.2014). -/
def published : Date := ⟨2014, 6, 27⟩

/-- Art. 54, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 54: the Regulation entered into force on 17 July 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 7, 17⟩ := by decide

/-- Art. 54, second paragraph: the Regulation applies from 18 January 2017. -/
def applicationDate : Date := ⟨2017, 1, 18⟩

/-- Art. 54, second paragraph: Art. 50 applies from 18 July 2016. -/
def art50Date : Date := ⟨2016, 7, 18⟩

/-- Art. 54: an application lodged on `d` can be made under the Regulation. -/
def appliesOn (d : Date) : Bool := decide (applicationDate ≤ d)

/-! ## Member States bound -/

/-- Art. 54, third paragraph, and recitals 48 to 51: Member States bound by the Regulation in
    accordance with the Treaties: all except Denmark (recital 51, Protocol No 22); Ireland takes
    part (recital 49, Art. 3 of Protocol No 21). -/
def bound (c : Country) : Bool := c.isMS && c != .DK

/-! ## Scope (Art. 2) -/

/-- Art. 2(1) and (2): the subject matter of the claim. -/
inductive Matter where
  /-- Art. 2(1): civil and commercial matters. -/
  | civilCommercial
  /-- Maintenance from family relationships: not excluded by Art. 2(2). -/
  | familyMaintenance
  /-- Art. 2(1): revenue, customs or administrative matters. -/
  | revenueCustomsAdministrative
  /-- Art. 2(1): liability of the State for acta iure imperii. -/
  | actaIureImperii
  /-- Art. 2(2)(a): rights in property arising out of a matrimonial or comparable relationship. -/
  | matrimonialProperty
  /-- Art. 2(2)(b): wills and succession, including maintenance by reason of death. -/
  | succession
  /-- Art. 2(2)(d): social security. -/
  | socialSecurity
  /-- Art. 2(2)(e): arbitration. -/
  | arbitration
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): only civil and commercial matters, family maintenance included. -/
def Matter.inScope : Matter → Bool
  | .civilCommercial | .familyMaintenance => true
  | _ => false

/-- Art. 2(1) and Art. 4(5): the claim to be secured. -/
structure Claim where
  /-- Art. 2(1), (2). -/
  matter : Matter := .civilCommercial
  /-- Art. 2(1) and Art. 4(5): a pecuniary claim (specific or determinable amount). -/
  pecuniary : Bool := true
  /-- Art. 2(2)(c): insolvency or analogous proceedings have been opened against the debtor. -/
  debtorInsolvencyOpened : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): the claim falls within the material scope. -/
def Claim.inScope (c : Claim) : Bool :=
  c.matter.inScope && c.pecuniary && !c.debtorInsolvencyOpened

/-- Art. 24(7): kind of account. -/
inductive AccountKind where
  /-- Art. 24(7)(a), (c): savings account. -/
  | savings
  /-- Art. 24(7)(b), (d): current account. -/
  | current
  deriving DecidableEq, Repr

/-- Art. 4(1) and (4): a bank account of the debtor. Amounts in cents. -/
structure Account where
  /-- Art. 4(4)(a): the Member State indicated in the IBAN, if any. -/
  iban : Option Country := none
  /-- Art. 4(4)(b): the Member State of the bank's head office. -/
  bankHeadOffice : Country
  /-- Art. 4(4)(b): the Member State of the branch holding the account, if any. -/
  branch : Option Country := none
  /-- Art. 2(3): immune from seizure under the law of the Member State of the account. -/
  immuneFromSeizure : Bool := false
  /-- Art. 2(3): account for the operation of a settlement system (Directive 98/26/EC). -/
  settlementSystem : Bool := false
  /-- Art. 2(4): held by or with a central bank acting as monetary authority. -/
  centralBankMonetary : Bool := false
  /-- Art. 24(7). -/
  kind : AccountKind := .current
  /-- Art. 24(7) and Art. 30: held in the sole name of the debtor. -/
  soleName : Bool := true
  /-- Art. 30: may be preserved under the law of the Member State of enforcement (joint and
      nominee accounts). -/
  preservableUnderNationalLaw : Bool := true
  /-- Art. 4(3): funds credited, in cents. -/
  funds : Nat := 0
  /-- Art. 31(1): amount exempt from seizure under the law of the Member State of enforcement. -/
  exempt : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 4(4): the Member State in which the account is maintained. -/
def Account.memberState (a : Account) : Country :=
  match a.iban with
  | some c => c
  | none => a.branch.getD a.bankHeadOffice

/-- Art. 2(3) and (4): the account is outside the scope of the Regulation. -/
def Account.excluded (a : Account) : Bool :=
  a.immuneFromSeizure || a.settlementSystem || a.centralBankMonetary

/-! ## Cross-border cases (Art. 3) -/

/-- Art. 3(1): an account within scope (Art. 2(3), (4)) maintained in a Member State other than
    the Member State of the court (point (a)) or than the creditor's Member State of domicile
    (point (b)). -/
def accountCrossBorder (court creditorDomicile : Country) (a : Account) : Bool :=
  !a.excluded && bound a.memberState &&
    (a.memberState != court || a.memberState != creditorDomicile)

/-- Art. 3(1): the case is cross-border (assumption: one cross-border account suffices). -/
def crossBorder (court creditorDomicile : Country) (accts : List Account) : Bool :=
  accts.any (accountCrossBorder court creditorDomicile)

/-- Art. 3(1): court, creditor and account in the same Member State: not cross-border. -/
theorem domestic_not_crossBorder (c : Country) (a : Account) (h : a.memberState = c) :
    accountCrossBorder c c a = false := by
  simp [accountCrossBorder, h]

/-- Art. 3(1)(b): a creditor domiciled in another Member State makes the case cross-border even
    if the account is in the Member State of the court. -/
theorem crossBorder_by_creditor (court cred : Country) (a : Account) (hb : bound a.memberState)
    (he : a.excluded = false) (h1 : a.memberState = court) (h2 : cred ≠ court) :
    accountCrossBorder court cred a = true := by
  subst h1
  simp [accountCrossBorder, hb, he, Ne.symm h2]

/-! ## Titles and availability (Arts. 4(8) to (10) and 5) -/

/-- Art. 4(8) to (10): the kinds of title. -/
inductive TitleKind where
  /-- Art. 4(8): judgment of a court of a Member State. -/
  | judgment
  /-- Art. 4(9): court settlement. -/
  | courtSettlement
  /-- Art. 4(10): authentic instrument (C-555/18: not a non-enforceable order for payment). -/
  | authenticInstrument
  deriving DecidableEq, Repr

/-- Art. 5(b): a title obtained in a Member State. -/
structure Title where
  /-- Art. 4(8) to (10). -/
  kind : TitleKind
  /-- Art. 6(3), (4): the Member State where it was given, approved, concluded or drawn up. -/
  state : Country
  /-- Art. 5(b) and Art. 7(2): it requires the debtor to pay the claim (C-291/21: not a
      penalty payment whose amount is not definitively set). -/
  requiresPayment : Bool := true
  /-- Art. 14(1): it is enforceable. -/
  enforceable : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5: the situation in which the Order is sought. -/
inductive Basis where
  /-- Art. 5(a): before proceedings on the substance. -/
  | beforeProceedings
  /-- Art. 5(a): during proceedings on the substance, until judgment or settlement. -/
  | duringProceedings
  /-- Art. 5(b): after a judgment, court settlement or authentic instrument. -/
  | title (t : Title)
  deriving DecidableEq, Repr

/-- Arts. 6, 7(2), 12, 14, 15 and 18: the creditor has obtained a judgment, court settlement or
    authentic instrument requiring the debtor to pay the claim (C-291/21). -/
def Basis.hasTitle : Basis → Bool
  | .title t => t.requiresPayment
  | _ => false

/-- Art. 5(a) and C-555/18: pending proceedings for a non-enforceable order for payment are
    proceedings on the substance; the order is not an authentic instrument. -/
def orderForPaymentPending : Basis := .duringProceedings

/-- Art. 4(10), Art. 5(a), C-555/18: such a creditor has no title. -/
theorem orderForPayment_noTitle : orderForPaymentPending.hasTitle = false := rfl

/-! ## Jurisdiction (Art. 6) -/

/-- Art. 6(1): the Member States whose courts have jurisdiction on the substance under
    Brussels Ia (Regulation 1215/2012), when it applies. -/
def substanceFromBrusselsIa (d : Dispute) : List Country := (jurisdiction d).states

/-- Art. 16(1): another European Preservation Order application by this creditor, compared
    with the filing under consideration. Court identity is distinct from Member State identity. -/
structure OtherEuropeanApplication where
  differentCourt : Bool
  simultaneous : Bool
  sameDebtor : Bool
  sameClaim : Bool
  deriving Repr

/-- Art. 16(1): all four comparisons must hold for the prohibition to apply. -/
def OtherEuropeanApplication.prohibitedParallel (p : OtherEuropeanApplication) : Bool :=
  p.differentCourt && p.simultaneous && p.sameDebtor && p.sameClaim

/-- Art. 16(2): status of an application lodged with another court or authority for an
    equivalent national order against the same debtor for the same claim. `lodged` includes
    a filing without a grant or a rejection on either specified ground. -/
inductive NationalApplicationStatus where
  | lodged | granted | rejectedInadmissible | rejectedUnfounded
  deriving DecidableEq, Repr

/-- Art. 8(2)(m): statement of how far a granted national order has been implemented.
    An accurate statement can specify that nothing has yet been preserved. -/
inductive ImplementationStatement where
  | missing | accurate | inaccurate
  deriving DecidableEq, Repr

/-- Art. 16(2), Art. 8(2)(m): compare facts and declaration for one national file, identified
    by its court or authority and reference. Include each actual or declared file once.
    `none` means no such application on that side of the comparison. -/
structure NationalFilingEntry where
  actual : Option NationalApplicationStatus
  declared : Option NationalApplicationStatus
  /-- Art. 8(2)(m): the extent stated for the national order, if obtained. -/
  implementationStatement : ImplementationStatement := .missing
  deriving Repr

/-- Art. 16(3): developments during the European issuing proceedings concerning an equivalent
    national order against the same debtor for the same claim. The implementation event
    concerns a grant obtained during those proceedings, as in the first sentence. -/
inductive NationalDevelopment where
  | filed | granted | subsequentImplementation | rejectedInadmissible | rejectedUnfounded
  deriving DecidableEq, Repr

/-- Art. 16(3): whether the creditor informed the European court of this development.
    Timeliness is a finding in the circumstances, without a fixed number of days. -/
inductive NationalNotice where
  | notGiven | withoutDelay | later
  deriving DecidableEq, Repr

/-- Art. 16(3): one development and the notice actually given to the court. Include each
    subsequent implementation separately. -/
structure NationalUpdate where
  event : NationalDevelopment
  notice : NationalNotice
  deriving Repr

/-- Art. 16(3): the first sentence expressly requires notice without delay. The second
    requires reporting a rejection without specifying that timing. A new national filing
    alone does not trigger a further notification under this paragraph. -/
def NationalUpdate.dutyMet (u : NationalUpdate) : Bool :=
  match u.event with
  | .filed => true
  | .granted | .subsequentImplementation => u.notice == .withoutDelay
  | .rejectedInadmissible | .rejectedUnfounded => u.notice != .notGiven

/-- Art. 16(2), (3): the creditor's declaration at filing and later information. Lists include
    only national measures equivalent in effect, against this debtor for this claim.
    The default represents an express negative declaration with no relevant national file. -/
structure NationalReporting where
  declarationMade : Bool := true
  filings : List NationalFilingEntry := []
  updates : List NationalUpdate := []
  deriving Repr

/-- Art. 16(2): an express declaration that accurately accounts for every relevant filing. -/
def NationalReporting.declarationComplete (r : NationalReporting) : Bool :=
  r.declarationMade && r.filings.all (fun f => f.actual == f.declared)

/-- Art. 8(2)(m): the application must also state the extent of implementation for each
    national grant. This is a separate form-content requirement. -/
def NationalReporting.formDeclarationComplete (r : NationalReporting) : Bool :=
  r.declarationComplete &&
    r.filings.all (fun f => f.actual != some .granted || f.implementationStatement == .accurate)

/-- Arts. 8(2)(m), 17(1), (3): the court can see whether the declaration is present and
    whether an implementation extent was stated for each reported grant. This filing check
    does not assume the court already knows about a concealed grant or an inaccurate statement.
    A visible omission may be completed or rectified under Art. 17(3). -/
def NationalReporting.declarationPresentOnForm (r : NationalReporting) : Bool :=
  r.declarationMade && r.filings.all (fun f => f.declared != some .granted ||
    f.implementationStatement != .missing)

/-- Art. 16(4): whether the creditor's actual communications have informed the court of a
    national grant. Even a late communication informs the court once received. -/
def NationalReporting.grantReported (r : NationalReporting) : Bool :=
  (r.declarationMade && r.filings.any (fun f => f.declared == some .granted)) ||
    r.updates.any (fun u => u.notice != .notGiven &&
      (u.event == .granted || u.event == .subsequentImplementation))

/-- Art. 16(4): if the court is informed of an equivalent national order already obtained for
    the same debtor and claim, it assesses all the circumstances. A national application that
    is merely pending or rejected does not itself trigger this assessment. The findings below
    are supplied by the court. No automatic deduction of national frozen funds is made. -/
inductive NationalOrderReview where
  | noGrantReported
  | awaitingAssessment
  | fullAppropriate
  | appropriateUpTo (cents : Nat)
  | inappropriate
  deriving DecidableEq, Repr

/-- Art. 16(4): whether a positive European Order can proceed at this stage. -/
def NationalOrderReview.permitsIssue : NationalOrderReview → Bool
  | .noGrantReported | .fullAppropriate => true
  | .appropriateUpTo cents => cents != 0
  | .awaitingAssessment | .inappropriate => false

/-- An application for a Preservation Order (Arts. 3, 5, 6, 7 and 16). Amounts in cents. -/
structure Application where
  /-- Art. 3(2): date of lodging. -/
  lodged : Date
  /-- Art. 2. -/
  claim : Claim := {}
  /-- Art. 5. -/
  basis : Basis
  /-- Art. 3(1)(a): the Member State of the court seised. -/
  court : Country
  /-- Arts. 3(1)(b) and 4(6): the creditor's Member State of domicile. -/
  creditorDomicile : Country
  /-- Art. 6(2): the debtor's domicile. -/
  debtorDomicile : Country
  /-- Art. 6(1): Member States with jurisdiction on the substance. -/
  substanceStates : List Country := []
  /-- Art. 6(2): claim relating to a consumer contract concluded by the debtor. -/
  consumerContract : Bool := false
  /-- Art. 8(2)(d), (e): the accounts to be preserved. -/
  accounts : List Account
  /-- Art. 7(1): urgent need because of a real risk to enforcement (C-198/24 TQ v Mr Green:
      the court may consider the debtor's conduct years earlier and obstructive law in the
      debtor's State). -/
  urgentNeed : Bool
  /-- Art. 7(2): likely success on the substance. -/
  likelySuccess : Bool := false
  /-- Art. 16(1): other European applications by the creditor at the time of this filing. -/
  otherEuropeanApplications : List OtherEuropeanApplication := []
  /-- Art. 16(4): state of the seised court's assessment of any reported national grant. -/
  nationalOrderReview : NationalOrderReview := .noGrantReported
  /-- Art. 16(2), (3): the creditor's declaration and notifications to the seised court. -/
  nationalReporting : NationalReporting := {}
  deriving Repr

/-- Art. 16(4): a grant disclosed by the creditor requires an assessment even if no separate
    judicial finding has yet been supplied. The court may also be informed by another source. -/
def Application.nationalReviewPermitsIssue (a : Application) : Bool :=
  match a.nationalOrderReview with
  | .noGrantReported => !a.nationalReporting.grantReported
  | review => review.permitsIssue

/-- Art. 6(1), (2): without a title, the consumer debtor's domicile only, otherwise the courts
    with jurisdiction on the substance. -/
def Application.preTitleStates (a : Application) : List Country :=
  if a.consumerContract then [a.debtorDomicile] else a.substanceStates

/-- Art. 6(3), (4): the Member State where the title was given or drawn up. -/
def Basis.titleStates : Basis → List Country
  | .title t => [t.state]
  | _ => []

/-- Art. 6: the Member States whose courts may issue the Order. -/
def Application.competentStates (a : Application) : List Country :=
  (if a.basis.hasTitle then a.basis.titleStates else a.preTitleStates).filter bound

/-- Art. 6(2): for a consumer contract, without a title, only the courts of the debtor's
    domicile. -/
theorem consumer_only_domicile (a : Application) (hc : a.consumerContract = true)
    (ht : a.basis.hasTitle = false) : ∀ c ∈ a.competentStates, c = a.debtorDomicile := by
  intro c hc'
  simp [Application.competentStates, Application.preTitleStates, hc, ht] at hc'
  exact hc'.1

/-- Art. 6(3), (4): with a title, only the Member State of the title. -/
theorem title_only_origin (a : Application) (t : Title) (hb : a.basis = .title t)
    (ht : t.requiresPayment = true) : ∀ c ∈ a.competentStates, c = t.state := by
  intro c hc
  simp [Application.competentStates, Basis.hasTitle, Basis.titleStates, hb, ht] at hc
  exact hc.1

/-! ## Conditions (Art. 7) -/

/-- Art. 7: urgency, and without a title likely success on the substance. -/
def conditionsMet (b : Basis) (urgent likely : Bool) : Bool :=
  urgent && (b.hasTitle || likely)

/-- Art. 7(1): urgency is always required. -/
theorem conditions_need_urgency (b : Basis) (l : Bool) : conditionsMet b false l = false := by
  simp [conditionsMet]

/-- Art. 7(2): a creditor with a title need not show likely success. -/
theorem title_no_merits (b : Basis) (h : b.hasTitle = true) (l : Bool) :
    conditionsMet b true l = true := by
  simp [conditionsMet, h]

/-- Art. 7(2) and C-291/21: a penalty-payment judgment that does not set the amount does not
    dispense with likely success. -/
theorem starkinvest (s : Country) :
    conditionsMet (.title ⟨.judgment, s, false, true⟩) true false = false := rfl

/-- Art. 7: having a title never makes the conditions harder to meet. -/
theorem conditions_mono_title (b : Basis) (t : Title) (ht : t.requiresPayment = true)
    (u l : Bool) (h : conditionsMet b u l = true) : conditionsMet (.title t) u l = true := by
  simp [conditionsMet, Basis.hasTitle, ht] at *
  exact h.1

/-! ## Issuing (Arts. 2, 3, 4(6), 6, 7, 16, 54) -/

/-- Eligibility on the modelled grounds. Art. 16(1) concerns the creditor's filing of this
    application. It does not determine the remedy against an Order already issued. -/
def Application.issuable (a : Application) : Bool :=
  appliesOn a.lodged &&
    !(a.otherEuropeanApplications.any OtherEuropeanApplication.prohibitedParallel) &&
    a.nationalReporting.declarationPresentOnForm && a.nationalReviewPermitsIssue &&
    a.claim.inScope && bound a.creditorDomicile &&
    crossBorder a.court a.creditorDomicile a.accounts &&
    a.competentStates.contains a.court && conditionsMet a.basis a.urgentNeed a.likelySuccess

/-- Art. 16(1): one qualifying parallel European application bars this filing. -/
theorem parallel_application_bars_issue (a : Application) (p : OtherEuropeanApplication)
    (hp : p ∈ a.otherEuropeanApplications) (h : p.prohibitedParallel = true) :
    a.issuable = false := by
  have hAny : a.otherEuropeanApplications.any OtherEuropeanApplication.prohibitedParallel = true :=
    List.any_eq_true.mpr ⟨p, hp, h⟩
  simp [Application.issuable, hAny]

/-- Art. 16(4): once the creditor has reported a national grant, issue must await the
    court's assessment, even if the remaining conditions are met. -/
theorem reported_national_grant_needs_assessment (a : Application)
    (reported : a.nationalReporting.grantReported = true)
    (unassessed : a.nationalOrderReview = .noGrantReported) : a.issuable = false := by
  simp [Application.issuable, Application.nationalReviewPermitsIssue, reported, unassessed]

/-- Art. 7(1): an issuable application shows urgency. -/
theorem issuable_urgent (a : Application) (h : a.issuable = true) : a.urgentNeed = true := by
  simp only [Application.issuable, conditionsMet, Bool.and_eq_true] at h
  exact h.2.1

/-- Art. 7(2): without a title, an issuable application shows likely success. -/
theorem issuable_noTitle_likely (a : Application) (h : a.issuable = true)
    (ht : a.basis.hasTitle = false) : a.likelySuccess = true := by
  simp only [Application.issuable, conditionsMet, Bool.and_eq_true, ht, Bool.false_or] at h
  exact h.2.2

/-- Art. 2: an issuable application concerns a claim in scope. -/
theorem issuable_inScope (a : Application) (h : a.issuable = true) : a.claim.inScope = true := by
  simp only [Application.issuable, Bool.and_eq_true] at h
  exact h.1.1.1.1.2

/-- Art. 6: the court seised is in a Member State bound by the Regulation. -/
theorem issuable_court_bound (a : Application) (h : a.issuable = true) : bound a.court = true := by
  simp only [Application.issuable, Bool.and_eq_true] at h
  have hm : a.court ∈ a.competentStates := by
    have := h.1.2
    simpa using this
  simp only [Application.competentStates, List.mem_filter] at hm
  exact hm.2

/-- Art. 6(2): an issuable consumer application without title is lodged at the debtor's
    domicile. -/
theorem issuable_consumer (a : Application) (h : a.issuable = true)
    (hc : a.consumerContract = true) (ht : a.basis.hasTitle = false) :
    a.court = a.debtorDomicile := by
  simp only [Application.issuable, Bool.and_eq_true] at h
  have hm : a.court ∈ a.competentStates := by simpa using h.1.2
  exact consumer_only_domicile a hc ht _ hm

/-- Art. 54: no Order under the Regulation for applications before 18 January 2017. -/
theorem not_before_application (a : Application) (h : a.lodged.toDays < applicationDate.toDays) :
    a.issuable = false := by
  have : appliesOn a.lodged = false := by
    simp only [appliesOn, decide_eq_false_iff_not]
    intro hle
    have : applicationDate.toDays ≤ a.lodged.toDays := hle
    omega
  simp [Application.issuable, this]

/-! ## Security (Art. 12) -/

/-- Art. 12(1), (2): whether the court requires security. `inappropriate`: security found
    inappropriate (12(1), second subparagraph); `necessary`: found necessary and appropriate
    (12(2)). -/
def securityRequired (b : Basis) (inappropriate necessary : Bool) : Bool :=
  if b.hasTitle then necessary else !inappropriate

/-- Art. 12(1): without a title, security is the rule. -/
theorem security_default_noTitle (b : Basis) (h : b.hasTitle = false) (n : Bool) :
    securityRequired b false n = true := by
  simp [securityRequired, h]

/-- Art. 12(2): with a title, security is the exception. -/
theorem security_default_title (b : Basis) (h : b.hasTitle = true) (i : Bool) :
    securityRequired b i false = false := by
  simp [securityRequired, h]

/-! ## Interest, costs and amount (Arts. 8(2)(g), 15, 17(4)) -/

/-- Art. 8(2)(g) and Art. 15: amounts claimed, in cents. -/
structure Amounts where
  /-- Art. 8(2)(g): principal claim or part of it. -/
  principal : Nat
  /-- Art. 15(1): interest accrued up to the issue of the Order. -/
  interest : Nat := 0
  /-- Art. 15(2): costs of obtaining the title borne by the debtor. -/
  costs : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 8(2)(g) and Art. 15: the amount that may be sought; costs only with a title. -/
def maxSought (b : Basis) (x : Amounts) : Nat :=
  x.principal + x.interest + (if b.hasTitle then x.costs else 0)

/-- Art. 15(2): without a title, costs are not included. -/
theorem noTitle_no_costs (b : Basis) (h : b.hasTitle = false) (x : Amounts) :
    maxSought b x = x.principal + x.interest := by
  simp [maxSought, h]

/-- Art. 17(4): the Order is issued in the amount justified, never above the amount applied
    for. -/
def orderAmount (applied justified : Nat) : Nat := min applied justified

/-- Art. 17(4), second subparagraph. -/
theorem orderAmount_le_applied (applied justified : Nat) :
    orderAmount applied justified ≤ applied := Nat.min_le_left _ _

/-- Arts. 16(1), (4) and 17(4): amount issuable at this stage, in cents. Zero means no
    amount can currently be issued, including while a required assessment is pending. -/
def Application.issuableAmount (a : Application) (applied justified : Nat) : Nat :=
  if a.issuable then
    match a.nationalOrderReview with
    | .appropriateUpTo cents => min (orderAmount applied justified) cents
    | _ => orderAmount applied justified
  else 0

/-- The Art. 16(4) assessment can only reduce the Art. 17(4) amount. -/
theorem issuableAmount_le_orderAmount (a : Application) (applied justified : Nat) :
    a.issuableAmount applied justified ≤ orderAmount applied justified := by
  unfold Application.issuableAmount
  split
  · cases a.nationalOrderReview <;> simp [Nat.min_le_left]
  · exact Nat.zero_le _

/-! ## Time limits for the decision (Arts. 18 and 45) -/

/-- Art. 18: how the court proceeds. -/
inductive Track where
  /-- Art. 18(1), (2): written procedure (Art. 9(1)). -/
  | written
  /-- Art. 18(3): oral hearing on day number `day` (Art. 9(2)). -/
  | oralHearing (day : Nat)
  /-- Art. 18(5): request for account information (Art. 14). -/
  | accountInformation
  deriving DecidableEq, Repr

/-- Art. 18: day number by whose end the court decides, after lodging or completion of the
    application on day `lodged` (`none`: without delay once the information is received,
    Art. 18(5)). Holidays `hol` of the court. -/
def decisionDeadline (hol : List Date) (b : Basis) (lodged : Nat) : Track → Option Nat
  | .written => some (addWorkingDays hol lodged (if b.hasTitle then 5 else 10))
  | .oralHearing day => some (addWorkingDays hol day 5)
  | .accountInformation => none

/-- Art. 18(4): where security is required, the limits of Art. 18(1) to (3) apply to the decision
    requiring it; the Order itself then follows without delay once security is provided, with no
    fixed day (`none`). -/
def orderDeadline (hol : List Date) (b : Basis) (lodged : Nat) (tr : Track)
    (securityRequired : Bool) : Option Nat :=
  if securityRequired then none else decisionDeadline hol b lodged tr

/-- Art. 18(4): the decision requiring security is subject to the limits of Art. 18(1) to (3). -/
def securityDecisionDeadline (hol : List Date) (b : Basis) (lodged : Nat) (tr : Track) :
    Option Nat :=
  decisionDeadline hol b lodged tr

/-- Art. 18(1), (2): a creditor with a title gets a decision no later than one without. -/
theorem title_deadline_earlier (hol : List Date) (t : Title) (ht : t.requiresPayment = true)
    (b : Basis) (lodged : Nat) :
    (decisionDeadline hol (.title t) lodged .written).getD 0 ≤
      (decisionDeadline hol b lodged .written).getD 0 := by
  have h1 : (Basis.title t).hasTitle = true := by simp [Basis.hasTitle, ht]
  cases hb : b.hasTitle
  · simp only [decisionDeadline, h1, hb, Option.getD_some, ite_true]
    exact addWorkingDays_mono hol lodged (by decide)
  · simp only [decisionDeadline, h1, hb, Option.getD_some, ite_true]
    exact Nat.le_refl _

/-- Art. 18(1), (2): the time limit lasts at least five calendar days. -/
theorem deadline_ge_five (hol : List Date) (b : Basis) (lodged : Nat) :
    lodged + 5 ≤ (decisionDeadline hol b lodged .written).getD 0 := by
  simp only [decisionDeadline, Option.getD_some]
  split
  · exact le_addWorkingDays hol lodged 5
  · have := le_addWorkingDays hol lodged 10; omega

/-- Art. 18(1), (2): the time limit ends on a working day. -/
theorem deadline_working (hol : List Date) (b : Basis) (lodged : Nat) :
    isWorkingDay hol ((decisionDeadline hol b lodged .written).getD 0) = true := by
  simp only [decisionDeadline, Option.getD_some]
  split
  · exact addWorkingDays_isWorking hol lodged 4
  · exact addWorkingDays_isWorking hol lodged 9

/-- Art. 45: reasons a court may give for not respecting a time frame. -/
inductive DelayReason where
  /-- C-555/18: judicial vacations. -/
  | judicialVacation
  /-- C-555/18, para. 199 (recital 37): a legally or factually complex case. -/
  | complexCase
  deriving DecidableEq, Repr

/-- Art. 45: exceptional circumstances; C-555/18: judicial vacations are not. -/
def DelayReason.exceptional : DelayReason → Bool
  | .judicialVacation => false
  | .complexCase => true

/-! ## Initiation of proceedings on the substance (Art. 10) -/

/-- Art. 10(1): day number by whose end proof of initiation of proceedings is due: 30 days from
    lodging or 14 days from the issue of the Order, whichever is later (Reg 1182/71). -/
def proceedingsDeadline (hol : List Date) (lodged issued : Date) : Nat :=
  max (periodEnd hol lodged (.days 30)) (periodEnd hol issued (.days 14))

/-- Art. 10(2): the Order is revoked or terminates if proof (day number) is not received in
    time; Art. 10(1) applies only to an application made before proceedings. -/
def revokedForNoProceedings (hol : List Date) (b : Basis) (lodged issued : Date)
    (proof : Option Nat) : Bool :=
  b == .beforeProceedings &&
    match proof with
    | none => true
    | some p => decide (proceedingsDeadline hol lodged issued < p)

/-- Art. 10(1): the creditor always has at least 30 days from lodging. -/
theorem proceedingsDeadline_ge_30 (hol : List Date) (lodged issued : Date) :
    lodged.toDays + 30 ≤ proceedingsDeadline hol lodged issued := by
  have := days_le_periodEnd hol lodged 30
  unfold proceedingsDeadline; omega

/-- Art. 10(1): and at least 14 days from the issue of the Order. -/
theorem proceedingsDeadline_ge_14 (hol : List Date) (lodged issued : Date) :
    issued.toDays + 14 ≤ proceedingsDeadline hol lodged issued := by
  have := days_le_periodEnd hol issued 14
  unfold proceedingsDeadline; omega

/-! ## Liability of the creditor (Art. 13) -/

/-- Art. 13(2): events giving rise to a claim of the debtor. -/
inductive LiabilityEvent where
  /-- Art. 13(2)(a): revocation for failure to initiate proceedings; `settled`: the omission
      resulted from payment or settlement. -/
  | noProceedings (settled : Bool)
  /-- Art. 13(2)(b): failure to request the release of over-preserved amounts (Art. 27). -/
  | noReleaseRequest
  /-- Art. 13(2)(c): an Art. 16 breach. The input records a subsequent finding that this
      breach caused issue to be inappropriate or appropriate only for a lower amount. -/
  | parallelApplicationBreach (inappropriateOrExcessiveIssueDueToBreach : Bool)
  /-- Art. 13(2)(d): failure as to service or translation. -/
  | serviceOrTranslation
  /-- Art. 13(1): any other damage, fault to be proved by the debtor. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 13(1), (2): rebuttable EU presumption of creditor fault. The debtor's damage and
    its causal link to the Order are separate. Additional national grounds under Art. 13(3)
    are outside this predicate. -/
def LiabilityEvent.faultPresumed : LiabilityEvent → Bool
  | .noProceedings settled => !settled
  | .parallelApplicationBreach causalFinding => causalFinding
  | .noReleaseRequest | .serviceOrTranslation => true
  | .other => false

/-- Art. 13(2)(c): apply the rebuttable fault presumption to an Art. 16(1), (2) or (3)
    breach by the creditor. The later causal finding concerns the unjustified issue or amount.
    Art. 16(4) is the court's duty. An incomplete declaration is not by itself a rejection:
    Art. 17(3) separately provides for completion or rectification of Art. 8 information. -/
def Application.parallelApplicationsFaultPresumed (a : Application) (causalFinding : Bool) : Bool :=
  let creditorBreach := a.otherEuropeanApplications.any OtherEuropeanApplication.prohibitedParallel ||
    !a.nationalReporting.declarationComplete || !a.nationalReporting.updates.all NationalUpdate.dutyMet
  creditorBreach && (LiabilityEvent.parallelApplicationBreach causalFinding).faultPresumed

/-- Art. 13(2)(c): even a reporting breach cannot by itself establish the EU fault presumption. -/
theorem no_parallel_presumption_without_causal_finding (a : Application) :
    a.parallelApplicationsFaultPresumed false = false := by
  simp [Application.parallelApplicationsFaultPresumed, LiabilityEvent.faultPresumed]

/-- Art. 13(4): law applicable to the creditor's liability: the Member State of enforcement;
    with several, the debtor's habitual residence among them, failing that the closest
    connection (an input). -/
def liabilityLaw (enforcement : List Country) (habitual closest : Country) : Country :=
  match enforcement with
  | [s] => s
  | _ => if enforcement.contains habitual then habitual else closest

/-! ## Account information (Art. 14) -/

/-- Art. 14(1): the creditor may request account information: only with a title, enforceable,
    or not yet enforceable with a substantial amount and an urgent need for the information. -/
def accountInfoAvailable (b : Basis) (substantial urgentInfo : Bool) : Bool :=
  match b with
  | .title t => t.requiresPayment && (t.enforceable || (substantial && urgentInfo))
  | _ => false

/-- Art. 14(1): a creditor without a title cannot ask for account information. -/
theorem accountInfo_needs_title (b : Basis) (h : b.hasTitle = false) (s u : Bool) :
    accountInfoAvailable b s u = false := by
  cases b with
  | title t => simp [Basis.hasTitle] at h; simp [accountInfoAvailable, h]
  | _ => rfl

/-! ## Implementation (Arts. 24, 30, 31) -/

/-- Art. 24(7): rank of an account in the order of priority (0 first). -/
def Account.rank (a : Account) : Nat :=
  match a.kind, a.soleName with
  | .savings, true => 0
  | .current, true => 1
  | .savings, false => 2
  | .current, false => 3

/-- Arts. 2(3), (4), 30 and 31(1): the amount of the account that can be preserved. -/
def Account.available (a : Account) : Nat :=
  if a.excluded || !a.preservableUnderNationalLaw then 0 else a.funds - a.exempt

/-- Art. 24(7): the accounts in the order of priority. -/
def prioritised (accts : List Account) : List Account :=
  [0, 1, 2, 3].flatMap fun r => accts.filter (·.rank == r)

/-- Art. 24(2), (5), (6): preserve up to `r` from successive amounts. -/
def fill : Nat → List Nat → List Nat
  | _, [] => []
  | r, f :: fs => min r f :: fill (r - min r f) fs

/-- Helper for Art. 24(5), (6): the total preserved is the smaller of the target and the funds. -/
theorem sum_fill (r : Nat) (fs : List Nat) : (fill r fs).sum = min r fs.sum := by
  induction fs generalizing r with
  | nil => simp [fill]
  | cons f fs ih =>
    simp only [fill, List.sum_cons, ih]
    omega

/-- Art. 24: the amounts preserved in each account, in the order of priority. -/
def implement (order : Nat) (accts : List Account) : List Nat :=
  fill order ((prioritised accts).map Account.available)

/-- Art. 24(5): funds above the amount of the Order remain unaffected. -/
theorem implement_le_order (order : Nat) (accts : List Account) :
    (implement order accts).sum ≤ order := by
  simp only [implement, sum_fill]; omega

/-- Art. 24(6): with insufficient funds, the Order is implemented in the amount available. -/
theorem implement_eq (order : Nat) (accts : List Account) :
    (implement order accts).sum =
      min order ((prioritised accts).map Account.available).sum := by
  simp only [implement, sum_fill]

/-- Art. 24(3): the bank may release preserved funds to the creditor at the debtor's request
    only if authorised in the Order, allowed by national law and with no competing Order. -/
def releaseToCreditor (authorisedInOrder nationalLawAllows noCompeting : Bool) : Bool :=
  authorisedInOrder && nationalLawAllows && noCompeting

/-- Art. 24(4): when the account cannot be identified with certainty. -/
inductive Unidentified where
  /-- Art. 24(4)(a): obtain the number from the information authority. -/
  | askInformationAuthority
  /-- Art. 24(4)(b): do not implement the Order. -/
  | doNotImplement
  deriving DecidableEq, Repr

/-- Art. 24(4): `viaArt14`: the Order indicates that the number was obtained under Art. 14. -/
def unidentifiedAccount (viaArt14 : Bool) : Unidentified :=
  if viaArt14 then .askInformationAuthority else .doNotImplement

/-! ## Declaration, release, service and transmission deadlines (Arts. 25, 27, 28, 29) -/

/-- Art. 25(1): end of the third working day after implementation (day `impl`), or of the
    eighth in exceptional circumstances. -/
def declarationDeadline (hol : List Date) (impl : Nat) (exceptional : Bool) : Nat :=
  addWorkingDays hol impl (if exceptional then 8 else 3)

/-- Art. 25(3), second subparagraph: the competent authority transmits the declaration by the
    end of the first working day after receipt or issue. -/
def declarationTransmission (hol : List Date) (received : Nat) : Nat :=
  addWorkingDays hol received 1

/-- Art. 27(2): request for release of over-preserved amounts by the end of the third working
    day after receipt of the declaration. -/
def releaseRequestDeadline (hol : List Date) (declReceived : Nat) : Nat :=
  addWorkingDays hol declReceived 3

/-- Art. 28(2), (3): service on the debtor is initiated by the end of the third working day
    after receipt of the declaration. -/
def serviceInitiationDeadline (hol : List Date) (declReceived : Nat) : Nat :=
  addWorkingDays hol declReceived 3

/-- Art. 29(2): acknowledgment of receipt by the end of the working day following receipt. -/
def acknowledgmentDeadline (hol : List Date) (received : Nat) : Nat :=
  addWorkingDays hol received 1

/-- Art. 25(1): the exceptional time limit is never shorter than the normal one. -/
theorem declaration_exceptional_later (hol : List Date) (impl : Nat) :
    declarationDeadline hol impl false ≤ declarationDeadline hol impl true :=
  addWorkingDays_mono hol impl (by decide)

/-! ## Duration (Art. 20) -/

/-- Art. 20: the funds remain preserved until revocation (a), termination of enforcement (b) or
    an enforcement measure taking effect (c). -/
def stillPreserved (revoked terminated enforced : Bool) : Bool :=
  !(revoked || terminated || enforced)

/-! ## Appeal against refusal (Art. 21) -/

/-- Art. 21(2): appeal of the creditor within 30 days of notice of the rejection (Reg 1182/71,
    holidays of the appeal court). -/
def refusalAppealDeadline (hol : List Date) (notice : Date) : Nat :=
  periodEnd hol notice (.days 30)

/-- Art. 21(3): the appeal is ex parte when the application was rejected in whole. -/
def refusalAppealExParte (rejectedInWhole : Bool) : Bool := rejectedInWhole

/-! ## Remedies (Arts. 33 to 39) -/

/-- Art. 33(1): grounds for revocation or modification of the Order. -/
inductive Ground33 where
  /-- Art. 33(1)(a): conditions or requirements not met. -/
  | conditionsNotMet
  /-- Art. 33(1)(b): documents not served within 14 days of the preservation. -/
  | lateService
  /-- Art. 33(1)(c): language requirements of Art. 49(1) not met. -/
  | language
  /-- Art. 33(1)(d): over-preserved amounts not released (Art. 27). -/
  | overPreservation
  /-- Art. 33(1)(e): claim paid in full or in part. -/
  | claimPaid
  /-- Art. 33(1)(f): claim dismissed on the substance. -/
  | claimDismissed
  /-- Art. 33(1)(g): judgment, settlement or authentic instrument set aside or annulled. -/
  | titleSetAside
  deriving DecidableEq, Repr

/-- Art. 34: grounds against enforcement in the Member State of enforcement. -/
inductive Ground34 where
  /-- Art. 34(1)(a): exempt amounts (Art. 31): limitation. -/
  | exemptAmounts
  /-- Art. 34(1)(b)(i): account excluded by Art. 2(3), (4). -/
  | accountExcluded
  /-- Art. 34(1)(b)(ii): enforcement of the title refused in the Member State of enforcement. -/
  | enforcementRefused
  /-- Art. 34(1)(b)(iii): enforceability of the judgment suspended in the Member State of
      origin. -/
  | enforceabilitySuspended
  /-- Art. 34(1)(b)(iv): a ground of Art. 33(1)(b) to (g). -/
  | art33 (g : Ground33)
  /-- Art. 34(2): manifestly contrary to public policy of the Member State of enforcement. -/
  | publicPolicy
  deriving DecidableEq, Repr

/-- Arts. 33, 34, 35 and 38: remedies. -/
inductive Remedy where
  /-- Art. 33(1). -/
  | revokeOrModify (g : Ground33)
  /-- Art. 33(2): review of the decision on security. -/
  | reviewSecurity
  /-- Art. 34. -/
  | againstEnforcement (g : Ground34)
  /-- Art. 35(1): changed circumstances; `byCreditor` false: applied for by the debtor. -/
  | changedCircumstances (byCreditor : Bool)
  /-- Art. 35(3): joint application after a settlement; `atOrigin`: to the issuing court. -/
  | jointSettlement (atOrigin : Bool)
  /-- Art. 35(4): adjustment of the exemption applied (creditor). -/
  | adjustExemption
  /-- Art. 38(1): security in lieu of preservation; `atOrigin`: point (a), else point (b). -/
  | securityInLieu (atOrigin : Bool)
  deriving DecidableEq, Repr

/-- Art. 4(11), (12): where a remedy is sought. -/
inductive Place where
  /-- The Member State of origin (Art. 4(11)). -/
  | origin
  /-- The Member State of enforcement (Art. 4(12)). -/
  | enforcement
  deriving DecidableEq, Repr

/-- Arts. 33(1), (2), 34(1), (2), 35, 38(1): where the remedy is sought. -/
def Remedy.place : Remedy → Place
  | .revokeOrModify _ | .reviewSecurity | .changedCircumstances _ => .origin
  | .againstEnforcement _ | .adjustExemption => .enforcement
  | .jointSettlement o | .securityInLieu o => if o then .origin else .enforcement

/-- Arts. 33 to 35 and 38: who may apply for a remedy. -/
inductive Applicant where
  /-- The debtor. -/
  | debtor
  /-- The creditor. -/
  | creditor
  /-- Both parties jointly. -/
  | jointly
  deriving DecidableEq, Repr

/-- Arts. 33 to 35 and 38: who applies. -/
def Remedy.applicant : Remedy → Applicant
  | .revokeOrModify _ | .reviewSecurity | .againstEnforcement _ | .securityInLieu _ => .debtor
  | .changedCircumstances c => if c then .creditor else .debtor
  | .jointSettlement _ => .jointly
  | .adjustExemption => .creditor

/-- Art. 34(1)(b)(iv): only points (b) to (g) of Art. 33(1) can be raised in the Member State of
    enforcement; Art. 33(1)(a) belongs to the Member State of origin. -/
def Remedy.wellFormed : Remedy → Bool
  | .againstEnforcement (.art33 .conditionsNotMet) => false
  | _ => true

/-- Art. 36(3): both parties are heard, except under Art. 34(1)(a) and Art. 35(3). -/
def Remedy.bothHeard : Remedy → Bool
  | .againstEnforcement .exemptAmounts | .jointSettlement _ => false
  | _ => true

/-- Art. 37: either party may appeal decisions under Arts. 33, 34 and 35; Art. 37 grants no
    appeal against a decision under Art. 38 (left to national law). -/
def Remedy.appealable : Remedy → Bool
  | .securityInLieu _ => false
  | _ => true

/-- Arts. 33(1)(a) and 34(1)(b)(iv): the absence of the conditions is a remedy in the Member
    State of origin only. -/
theorem conditions_only_at_origin (r : Remedy) (h : r.wellFormed = true)
    (hr : r = .revokeOrModify .conditionsNotMet ∨
      r = .againstEnforcement (.art33 .conditionsNotMet)) :
    r.place = .origin := by
  rcases hr with rfl | rfl
  · rfl
  · simp [Remedy.wellFormed] at h

/-- Art. 33(1)(b): the documents were not served within 14 days of the preservation (day number
    of service `served`, holidays of the Member State of origin). -/
def lateService (hol : List Date) (preserved : Date) (served : Option Nat) : Bool :=
  match served with
  | none => true
  | some s => decide (periodEnd hol preserved (.days 14) < s)

/-- Art. 33(3), (4): the remedy under Art. 33(1)(b) or (c) is granted unless the lack is cured
    within 14 days of the creditor being informed of the application (`informed`); where the
    creditor had to initiate service, cure counts only if he took all required steps. -/
def cureRemedyGranted (hol : List Date) (informed : Date) (cured : Option Nat)
    (creditorResponsible tookAllSteps : Bool) : Bool :=
  match cured with
  | none => true
  | some c =>
    decide (periodEnd hol informed (.days 14) < c) || (creditorResponsible && !tookAllSteps)

/-- Art. 33(3): a timely cure by a creditor who took all steps defeats the remedy. -/
theorem timely_cure (hol : List Date) (informed : Date) (c : Nat)
    (hc : c ≤ periodEnd hol informed (.days 14)) (r : Bool) :
    cureRemedyGranted hol informed (some c) r true = false := by
  simp [cureRemedyGranted]; omega

/-- Art. 36(4): the decision on a remedy is due no later than 21 days after all the information
    has been received (`complete`). -/
def remedyDecisionDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.days 21)

/-- Art. 38(1): the security offered suffices if at least the amount of the Order (point (a))
    or the amount preserved in that Member State (point (b)). -/
def securityInLieuSuffices (atOrigin : Bool) (offered orderAmt preservedHere : Nat) : Bool :=
  decide ((if atOrigin then orderAmt else preservedHere) ≤ offered)

/-- Art. 38(1): security sufficient for the issuing court suffices in a Member State of
    enforcement where no more than the Order is preserved. -/
theorem securityInLieu_origin_enough (offered orderAmt here : Nat) (h : here ≤ orderAmt)
    (ho : securityInLieuSuffices true offered orderAmt here = true) :
    securityInLieuSuffices false offered orderAmt here = true := by
  simp [securityInLieuSuffices] at *; omega

/-- Art. 39(1) to (3): a third party contests the Order in the Member State of origin and its
    enforcement in the Member State of enforcement (governing law and jurisdiction). -/
def thirdPartyPlace (contestsOrder : Bool) : Place :=
  if contestsOrder then .origin else .enforcement

/-! ## General provisions (Arts. 41 to 43, 47, 49) -/

/-- Art. 41: representation is not mandatory to obtain an Order; in remedy proceedings only if
    national law requires it irrespective of nationality or domicile. -/
def representationMandatory (remedyProceedings nationalRuleNeutral : Bool) : Bool :=
  remedyProceedings && nationalRuleNeutral

/-- Arts. 42 and 43(2): court and bank fees not higher than for equivalent national orders. -/
def feeCompliant (fee nationalFee : Nat) : Bool := decide (fee ≤ nationalFee)

/-- Art. 43(3): bank fees for account information not above the costs actually incurred nor,
    where applicable, the national fee. -/
def infoFeeCompliant (fee actualCost : Nat) (nationalFee : Option Nat) : Bool :=
  decide (fee ≤ actualCost) && nationalFee.all (fee ≤ ·)

/-- Art. 47(2): latest date to keep personal data, six months after the proceedings ended
    (not for courts acting in their judicial functions). -/
def dataRetentionLimit (ended : Date) : Date := ended.addMonths 6

/-- Art. 28(5): documents served on the debtor. -/
inductive ServedDoc where
  /-- Art. 28(5)(a): the Order. -/
  | order
  /-- Art. 28(5)(b): the application. -/
  | application
  /-- Art. 28(5)(c): the supporting documents. -/
  | supporting
  deriving DecidableEq, Repr

/-- Art. 49(1): translation needed unless in an official language of the place of the debtor's
    domicile or another language he understands; supporting documents only if the court so
    decides. -/
def translationNeeded (d : ServedDoc) (understood courtOrders : Bool) : Bool :=
  match d with
  | .supporting => courtOrders
  | _ => !understood

/-! ### Art. 52 of 32014R0655: committee procedure -/

/-- Art. 52(1) of 32014R0655: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art52Committee : String := "a committee"

/-- Art. 52(2) of 32014R0655: where reference is made to that paragraph, Art. 4 of Regulation (EU)
    No 182/2011 applies, that is the advisory procedure. -/
def art52ExaminationProcedure : Bool := false

end EuLaw.CivilJustice.AccountPreservation

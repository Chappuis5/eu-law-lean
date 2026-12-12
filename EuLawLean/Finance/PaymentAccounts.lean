import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Payment Accounts Directive 2014/92/EU (partial)

Directive 2014/92/EU of the European Parliament and of the Council of 23 July 2014 on the
comparability of fees related to payment accounts, payment account switching and access to
payment accounts with basic features, OJ L 257, 28.8.2014, p. 214,
ELI http://data.europa.eu/eli/dir/2014/92/oj.

## Version used

English OJ text 32014L0092. As checked on 12 December 2026, CELLAR lists no amending act.
The three corrigenda concern other language versions. The consolidation 02014L0092-20140828
is available in Czech. Arts. 16 and 19 were checked against the
[English OJ](https://eur-lex.europa.eu/eli/dir/2014/92/oj/eng). The
references to Directive 2007/64/EC (payment services) and Directive 2005/60/EC (money
laundering) are kept as written in the text.

## Checked figures and rules

* Art. 1(3) and (4): Chapters II and III apply to payment service providers, Chapter IV to
  credit institutions (Member States may extend it to other providers); Art. 1(6): accounts
  allowing at least to place funds, withdraw cash and execute and receive payment transactions.
* Art. 2(18): switching (information on standing orders, direct debits, incoming credit
  transfers, the positive balance, or both); Art. 2(24): business day.
* Art. 3(1): provisional list of at least 10 and no more than 20 services; Art. 3(2): EBA
  guidelines by 18 March 2015; Art. 3(3): lists notified by 18 September 2015; Art. 3(4): draft
  RTS by 18 September 2016; Art. 3(5): final list at the latest three months after the delegated
  act enters into force; Art. 3(6): reassessment every four years.
* Art. 4(1) to (3): fee information document with every term of the final list and the fee of
  each service offered; for a package, the package fee, the services and their quantity, and
  the additional fee for each service beyond the quantity; form requirements of Art. 4(2).
* Art. 5(1): statement of fees at least annually and free of charge; Art. 5(2): unit fee and
  number of uses, package fee and number of times charged, additional fees, overdraft and credit
  interest, total of all fees; Art. 5(3): form requirements.
* Art. 6: brand names only as a secondary designation next to the standardised term.
* Art. 7(3)(a) to (g): requirements for comparison websites; Art. 8: packaged accounts.
* Art. 9: switching service between accounts in the same currency (within a Member State).
* Art. 10(1): initiated by the receiving provider; alternative measures if in the consumer's
  interest, with no additional burden and within the same overall time-frame.
* Art. 10(2): authorisation from each holder; the execution date for standing orders and
  direct debits is at least six business days after the receiving provider receives the
  documents from the transferring provider.
* Art. 10(3): request to the transferring provider within two business days from receipt of
  the authorisation; Art. 10(4)(a): information sent within five business days of the request;
  Art. 10(4)(e): closure only if no outstanding obligations and points (a), (b) and (d) are
  completed; Art. 10(5): the receiving provider's tasks within five business days of receipt of
  the information; Art. 10(6): no blocking of payment instruments before the specified date.
* Art. 11(2): cross-border account-opening steps on the date specified by the consumer, at
  least six business days after the request unless otherwise agreed, and only without
  outstanding obligations.
* Art. 12: personal information and the information of Art. 10(4)(a) free of charge;
  termination fees under Art. 45 of Directive 2007/64/EC; other fees reasonable and in line with
  actual costs. Case C-778/18, Association française des usagers de banques v Ministre de
  l'Économie et des Finances (judgment of 15 October 2020), operative part point 2: the loss of an individual advantage granted under a credit agreement
  in exchange for domiciling income, caused by the termination of the account, is not a fee
  within the meaning of Art. 12(3).
* Art. 13: refund of financial loss resulting directly from non-compliance with Art. 10, except
  abnormal and unforeseeable circumstances or other legal obligations.
* Art. 14(1)(a) to (e): information on the switching service.
* Art. 16(2): right of access for consumers legally resident in the Union (including no fixed
  address and asylum seekers) and non-expellable consumers without residence permit; optional
  genuine-interest requirement. Art. 16(3): decision without undue delay and at the latest
  10 business days after a complete application. Art. 16(4): mandatory refusal for money
  laundering or terrorist financing. Art. 16(5): optional refusal where the consumer already
  holds a domestic account with the Art. 17(1) services, save where he declares notice of closure. Art. 16(6): limited
  national cases may permit or require refusal. Art. 16(7): disclosure of the specific
  reason unless national security, public policy or Directive 2005/60/EC preclude it.
  Art. 16(9): no tying.
* Art. 17(1): services (a) to (d); Art. 17(5): for (a), (b), (c) and (d)(ii) except credit
  cards, only reasonable fees irrespective of the number of operations; Art. 17(6): for direct
  debits, credit card payments and credit transfers, an optional minimum number of operations at
  reasonable fees, above it no more than the usual pricing; Art. 17(8): no tying of overdrafts.
* Art. 18(1) and (2): free of charge or reasonable fee; reasonable fees for non-compliance.
* Art. 19(2)(a) to (e): termination grounds, (b) no transaction for more than 24 consecutive
  months; Art. 19(3): national cases; Art. 19(4): two months' notice for (b), (d), (e) and
  national cases, immediate effect for (a) and (c). The combined decision and notification
  check covers written reasons and justification free of charge, the disclosure exception
  and Art. 19(5) complaint procedures and contact information.
* Art. 27(1): Member State information by 18 September 2018 and every two years; Art. 28(1):
  Commission report by 18 September 2019.
* Art. 29(1): transposition and application from 18 September 2016; Art. 29(2)(a): Art. 3 from
  17 September 2014; Art. 29(2)(b): Arts. 4(1) to (5), 5(1) to (3), 6 and 7 nine months after the
  delegated act of Art. 3(4) enters into force; Art. 29(2)(c) and (d): 18 months for national
  equivalents. Art. 30: entry into force on the twentieth day following publication.

## Assumptions

1. Amounts are in euro cents; day numbers are those of `EuLaw.Time.Date.toDays`.
2. Business days (Art. 2(24): days on which the provider is open for business) are taken as
   Monday to Friday except the listed closing days `hol`, counted with `addWorkingDays`. Both
   providers in a switch are in the same Member State (Art. 9) and are given one calendar.
3. Each period of Art. 10 runs from receipt (of the authorisation, the request, the
   information). The overall bounds assume the request and the information are received the day
   they are sent; a counterexample shows the bound fails otherwise.
4. Art. 10(1)(c) "same overall time-frame" is read as 13 business days from receipt of the
   authorisation: 2 + 5 business days to obtain the information and the minimum of six business
   days before the execution date.
5. Art. 9 is read as covering switches between two providers located in the same Member State;
   a switch to a provider in another Member State falls under Art. 11 (see Art. 28(1)(d)).
6. Art. 12(4) "reasonable and in line with the actual costs" is modelled as a fee not exceeding
   the provider's actual cost; reasonableness itself is not quantified.
7. Art. 17(6): above the national minimum number of operations, the fee is capped by the usual
   pricing only; without a national minimum every operation is at the reasonable fee (Art. 18(1)).
   The reasonable fee itself (Art. 18(3) criteria) is an input.
8. Art. 19(2) to (4): once the bank terminates on ground (a) or qualifying ground (c), the
   effect is immediate, represented at day resolution. Otherwise at least two months' notice
   is required. For mixed grounds we apply the immediate rule when the bank relies on an
   established (a) or (c) ground. At least one ground must qualify. For a notice ground
   the two months run from informing the consumer. For an immediate ground the date of effect
   is the date the bank terminates. "More than 24 consecutive months" means strictly after
   the same day 24 months after the last transaction.
   We read "unless such disclosure" as permitting the grounds and justification to be
   withheld for national security or public policy. For a notice ground we still check a
   written, free notification, including when a qualifying immediate ground is also relied on.
   Art. 19(5) applies to both types of termination. It sets no separate deadline for notifying
   an immediate termination. Formalities under any other applicable law are outside this check.
9. Art. 29(2)(b) to (d) and Art. 3(5) run from the entry into force of the delegated act of
   Art. 3(4), taken as an input (it was not checked in this run).

Pending proposals were not checked against their text; none is modelled.

Not modelled: Art. 3 content of the lists, Art. 4(4) to (7) glossary and ITS, Art. 5(4) and
(5), Art. 7(2) and (4), Art. 15, Art. 16(1), (8) and (10), verification under Art. 16(5)
and the notice formalities and complaint information under Art. 16(7), Art. 17(2), (3), (4)
and (7), Art. 18(3) and (4), the Art. 19(1) framework-contract cross-reference,
Art. 20, Arts. 21 to 26 (authorities, cooperation,
dispute resolution, Art. 25 mechanism, penalties), Art. 31.
-/

namespace EuLaw.Finance.PaymentAccounts

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays addWorkingDays_mono
  addWorkingDays_mono_start addWorkingDays_isWorking addWorkingDays_add)

/-! ## Dates (Arts. 3, 27 to 30) -/

/-- Publication in the Official Journal, OJ L 257 of 28 August 2014 (Art. 30). -/
def published : Date := ⟨2014, 8, 28⟩

/-- Art. 30: entry into force on the twentieth day following publication, 17 September 2014. -/
def entryIntoForce : Date := ⟨2014, 9, 17⟩

/-- Art. 30: the twentieth day following publication, computed with the Official Journal
    helper. -/
theorem entryIntoForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = entryIntoForce := by
  decide

/-- Art. 29(1): transposition deadline and general date of application, 18 September 2016. -/
def transpositionDeadline : Date := ⟨2016, 9, 18⟩

/-- Art. 29(2)(a): Art. 3 applies from 17 September 2014. -/
def art3AppliesFrom : Date := ⟨2014, 9, 17⟩

/-- Art. 29(2)(a): Art. 3 applies from the entry into force (Art. 30). -/
theorem art3_from_entryIntoForce : art3AppliesFrom = entryIntoForce := rfl

/-- Art. 3(2): EBA guidelines on the criteria by 18 March 2015. -/
def ebaGuidelinesDeadline : Date := ⟨2015, 3, 18⟩

/-- Art. 3(3): notification of the provisional lists by 18 September 2015. -/
def provisionalListsDeadline : Date := ⟨2015, 9, 18⟩

/-- Art. 3(4): EBA submits the draft RTS on the Union standardised terminology by
    18 September 2016. -/
def draftRtsDeadline : Date := ⟨2016, 9, 18⟩

/-- Art. 3(1): the provisional list has at least 10 and no more than 20 services. -/
def provisionalListSizeOk (n : Nat) : Bool := decide (10 ≤ n) && decide (n ≤ 20)

/-- Art. 3(5): final list published at the latest three months after the delegated act of
    Art. 3(4) enters into force (`rts`). -/
def finalListDeadline (rts : Date) : Date := rts.addMonths 3

/-- Art. 3(6): reassessment of the list every four years after publication of the final list. -/
def listReassessmentDue (finalListPublished : Date) : Date := finalListPublished.addMonths 48

/-- Provisions with their own date of application (Art. 29(2)). -/
inductive Provision where
  /-- Art. 3 (Art. 29(2)(a)). -/
  | art3
  /-- Arts. 4(1) to (5), 5(1) to (3), 6(1) and (2) and 7 (Art. 29(2)(b)). -/
  | feeTransparency
  /-- Every other provision (Art. 29(1) and (2) first subparagraph). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 29(2): date from which a provision applies, given the entry into force `rts` of the
    delegated act of Art. 3(4). -/
def appliesFrom (rts : Date) : Provision → Date
  | .art3 => art3AppliesFrom
  | .feeTransparency => rts.addMonths 9
  | .other => transpositionDeadline

/-- Art. 29(2)(c) and (d): latest date for integrating the common format and symbol where a
    national equivalent of the fee information document or statement of fees exists. -/
def commonFormatLatest (rts : Date) : Date := rts.addMonths 18

/-- Art. 27(1): the `k`-th report of the Member States (k = 0 first) is due on 18 September
    2018 plus two years per report. -/
def evaluationDue (k : Nat) : Date := ⟨2018 + 2 * k, 9, 18⟩

/-- Art. 28(1): Commission review report by 18 September 2019. -/
def reviewReportDeadline : Date := ⟨2019, 9, 18⟩

/-! ## Scope (Art. 1) -/

/-- Art. 1(6): accounts in scope allow at least placing funds, withdrawing cash and executing
    and receiving payment transactions (Member States may extend the scope). -/
def accountInScope (placeFunds withdrawCash executeAndReceive extendedByMemberState : Bool) :
    Bool :=
  (placeFunds && withdrawCash && executeAndReceive) || extendedByMemberState

/-- Chapters of the Directive with rules addressed to providers (Art. 1(3) and (4)). -/
inductive Chapter where
  /-- Chapter II, comparability of fees (Arts. 3 to 8). -/
  | fees
  /-- Chapter III, switching (Arts. 9 to 14). -/
  | switching
  /-- Chapter IV, access to payment accounts (Arts. 15 to 20). -/
  | access
  deriving DecidableEq, Repr

/-- Art. 1(3) and (4): Chapters II and III apply to every payment service provider; Chapter IV
    to credit institutions, and to other providers where the Member State so decides. -/
def chapterApplies (c : Chapter) (creditInstitution memberStateExtendsIV : Bool) : Bool :=
  match c with
  | .fees | .switching => true
  | .access => creditInstitution || memberStateExtendsIV

/-! ## Fee information document (Art. 4) -/

/-- Art. 4(1): a line of the fee information document: a standardised term of the final list
    and the fee for that service, `none` if the provider does not offer it. -/
structure FeeEntry where
  /-- Standardised term of the final list (Art. 3(5)). -/
  term : String
  /-- Fee in cents, `none` if the service is not offered. -/
  fee : Option Nat
  deriving Repr

/-- Art. 4(3): disclosure of a package of services. -/
structure PackageDisclosure where
  /-- Fee for the entire package, in cents. -/
  packageFee : Nat
  /-- Services included and their quantity. -/
  services : List (String × Nat)
  /-- Additional fee for each service beyond the quantity covered. -/
  extraFees : List (String × Nat)
  deriving Repr

/-- Art. 4(1) to (3): a fee information document. -/
structure FeeInformationDocument where
  /-- Lines for the terms of the final list (Art. 4(1)). -/
  entries : List FeeEntry
  /-- Packages offered (Art. 4(3)). -/
  packages : List PackageDisclosure
  /-- Provided in good time before the contract, on paper or another durable medium
      (Art. 4(1)). -/
  providedInGoodTime : Bool
  /-- Short and stand-alone (Art. 4(2)(a)). -/
  shortStandAlone : Bool
  /-- Clear, readable, comprehensible in black and white (Art. 4(2)(b) and (c)). -/
  readable : Bool
  /-- Official language or agreed language (Art. 4(2)(d)). -/
  languageOk : Bool
  /-- Accurate, not misleading, in the account currency or an agreed Union currency
      (Art. 4(2)(e)). -/
  accurateAndCurrencyOk : Bool
  /-- Title 'fee information document' and common symbol (Art. 4(2)(f)). -/
  titleAndSymbol : Bool
  /-- Statement that it covers the most representative services only (Art. 4(2)(g)). -/
  representativeStatement : Bool
  deriving Repr

/-- Art. 4(1): every term of the final list appears in the document. -/
def coversFinalList (finalList : List String) (d : FeeInformationDocument) : Bool :=
  finalList.all (fun t => d.entries.any (fun e => e.term == t))

/-- Art. 4(1): each line shows the fee of the provider for that service (`offered` gives the
    fee, `none` if not offered). -/
def feesAccurate (offered : String → Option Nat) (d : FeeInformationDocument) : Bool :=
  d.entries.all (fun e => e.fee == offered e.term)

/-- Art. 4(3): every service of each package has its additional fee disclosed. -/
def packagesDisclosed (d : FeeInformationDocument) : Bool :=
  d.packages.all (fun p => p.services.all (fun s => p.extraFees.any (fun x => x.1 == s.1)))

/-- Art. 4(1) and (2): form and timing requirements (Boolean inputs). -/
def fidFormOk (d : FeeInformationDocument) : Bool :=
  d.providedInGoodTime && d.shortStandAlone && d.readable && d.languageOk &&
    d.accurateAndCurrencyOk && d.titleAndSymbol && d.representativeStatement

/-- Art. 4(1) to (3): the fee information document is compliant. -/
def fidOk (finalList : List String) (offered : String → Option Nat)
    (d : FeeInformationDocument) : Bool :=
  coversFinalList finalList d && (feesAccurate offered d && packagesDisclosed d && fidFormOk d)

/-- Art. 4(1): a compliant fee information document has a line for every term of the final
    list. -/
theorem fidOk_covers {L : List String} {o : String → Option Nat} {d : FeeInformationDocument}
    (h : fidOk L o d = true) (t : String) (ht : t ∈ L) : ∃ e ∈ d.entries, e.term = t := by
  unfold fidOk at h
  rw [Bool.and_eq_true] at h
  have hc := h.1
  unfold coversFinalList at hc
  rw [List.all_eq_true] at hc
  have h2 := hc t ht
  rw [List.any_eq_true] at h2
  obtain ⟨e, he, heq⟩ := h2
  exact ⟨e, he, beq_iff_eq.mp heq⟩

/-! ## Statement of fees (Art. 5) -/

/-- Art. 5(2)(a) and (b): a service charged per unit during the period. -/
structure ServiceLine where
  /-- Standardised term (Art. 5(1)). -/
  term : String
  /-- Unit fee in cents. -/
  unitFee : Nat
  /-- Number of times the service was used. -/
  uses : Nat
  deriving Repr

/-- Art. 5(2)(a) and (b): a package of services during the period. -/
structure PackageLine where
  /-- Package fee in cents. -/
  packageFee : Nat
  /-- Number of times the package fee was charged. -/
  timesCharged : Nat
  /-- Additional fees charged for services beyond the package quantity, in cents. -/
  excessFees : Nat
  deriving Repr

/-- Art. 5(2)(b): total fees for one service. -/
def ServiceLine.total (l : ServiceLine) : Nat := l.unitFee * l.uses

/-- Art. 5(2)(b): total fees for one package, including services beyond its quantity. -/
def PackageLine.total (p : PackageLine) : Nat := p.packageFee * p.timesCharged + p.excessFees

/-- Art. 5(1) to (3): a statement of fees. -/
structure StatementOfFees where
  /-- First day of the period covered. -/
  periodStart : Date
  /-- Last day of the period covered. -/
  periodEnd : Date
  /-- Services charged per unit (Art. 5(2)(a)). -/
  services : List ServiceLine
  /-- Packages (Art. 5(2)(a)). -/
  packages : List PackageLine
  /-- Overdraft interest rate (basis points) and interest charged (cents), Art. 5(2)(c). -/
  overdraftInterest : Option (Nat × Nat)
  /-- Credit interest rate (basis points) and interest earned (cents), Art. 5(2)(d). -/
  creditInterest : Option (Nat × Nat)
  /-- Total of all fees stated (Art. 5(2)(e)). -/
  statedTotal : Nat
  /-- Fee charged for the statement itself (Art. 5(1): free of charge). -/
  charge : Nat
  /-- Form: readable, accurate, title and symbol, language (Art. 5(3)). -/
  formOk : Bool
  deriving Repr

/-- Art. 5(2)(e): total of the fees for all services during the period. -/
def StatementOfFees.computedTotal (s : StatementOfFees) : Nat :=
  s.services.foldr (fun l acc => l.total + acc) 0 +
    s.packages.foldr (fun p acc => p.total + acc) 0

/-- Art. 5(1): a statement is due at least annually, at the latest 12 months after the
    previous one. -/
def nextStatementDue (previous : Date) : Date := previous.addMonths 12

/-- Art. 5(1) to (3): the statement is free, covers at most a year, and states the correct
    total. -/
def statementOk (s : StatementOfFees) : Bool :=
  s.charge == 0 && decide (s.periodEnd ≤ s.periodStart.addMonths 12) &&
    s.statedTotal == s.computedTotal && s.formOk

/-- Art. 5(2)(e): adding a service line adds its total. -/
theorem computedTotal_cons_service (s : StatementOfFees) (l : ServiceLine) :
    ({ s with services := l :: s.services } : StatementOfFees).computedTotal =
      l.total + s.computedTotal := by
  simp only [StatementOfFees.computedTotal, List.foldr_cons]
  omega

/-- Art. 5(2)(b): the total for a service grows with the number of uses. -/
theorem ServiceLine.total_mono (fee : Nat) {u v : Nat} (h : u ≤ v) (t : String) :
    (ServiceLine.mk t fee u).total ≤ (ServiceLine.mk t fee v).total :=
  Nat.mul_le_mul_left fee h

/-! ## Information and comparison websites (Arts. 6 to 8) -/

/-- Art. 6(1) and (2): a brand name may be used only together with the standardised term of
    the final list, as a secondary designation. -/
def brandNameOk (usesBrandName showsStandardTerm : Bool) : Bool :=
  !usesBrandName || showsStandardTerm

/-- Art. 7(3)(a) to (g): requirements for a comparison website (Boolean inputs). -/
structure ComparisonWebsite where
  /-- (a) operationally independent, equal treatment in search results. -/
  independent : Bool
  /-- (b) owners disclosed. -/
  ownersDisclosed : Bool
  /-- (c) clear, objective criteria. -/
  objectiveCriteria : Bool
  /-- (d) plain language and standardised terms. -/
  plainLanguage : Bool
  /-- (e) accurate, up to date, time of last update stated. -/
  upToDate : Bool
  /-- (f) broad range of offers, or a statement that the overview is incomplete. -/
  broadRange : Bool
  /-- (g) procedure to report incorrect information. -/
  reportingProcedure : Bool
  /-- Art. 7(1): free of charge for consumers. -/
  freeOfCharge : Bool
  deriving Repr

/-- Art. 7(1) and (3): the website meets every requirement. -/
def ComparisonWebsite.compliant (w : ComparisonWebsite) : Bool :=
  w.freeOfCharge && w.independent && w.ownersDisclosed && w.objectiveCriteria &&
    w.plainLanguage && w.upToDate && w.broadRange && w.reportingProcedure

/-- Art. 8: for an account packaged with another product, the consumer is told whether the
    account can be bought separately and, if so, gets separate cost information. -/
def packagedOfferOk (informedOfSeparatePurchase separatelyAvailable separateCostsGiven : Bool) :
    Bool :=
  informedOfSeparatePurchase && (!separatelyAvailable || separateCostsGiven)

/-! ## Switching: scope (Arts. 9 and 11) -/

/-- Which switching rules apply to a consumer's move (Arts. 9 to 11). -/
inductive SwitchRegime where
  /-- Art. 10 switching service. -/
  | switchingService
  /-- Art. 11 assistance for cross-border account-opening. -/
  | crossBorderAssistance
  /-- No switching obligation (same Member State, different currencies). -/
  | none
  deriving DecidableEq, Repr

/-- Arts. 9 and 11(1): the Art. 10 service applies between accounts in the same currency with
    providers in the same Member State; a move to a provider in another Member State gets the
    Art. 11 assistance whatever the currency. -/
def switchRegime (sameMemberState sameCurrency : Bool) : SwitchRegime :=
  if !sameMemberState then .crossBorderAssistance
  else if sameCurrency then .switchingService else .none

/-! ## Switching service: the schedule (Art. 10) -/

/-- Art. 10(2): authorisation signed by each holder of the account (one Boolean per holder). -/
def authorisationComplete (signatures : List Bool) : Bool :=
  !signatures.isEmpty && signatures.all id

/-- The day numbers of one switch (Art. 10(2) to (5)). -/
structure SwitchTimeline where
  /-- Receipt of the consumer's authorisation by the receiving provider (Art. 10(2)). -/
  authorisationReceived : Nat
  /-- Request sent to the transferring provider (Art. 10(3)). -/
  requestSent : Nat
  /-- Receipt of the request by the transferring provider (Art. 10(4)). -/
  requestReceived : Nat
  /-- Information of Art. 10(3)(a) and (b) sent (Art. 10(4)(a)). -/
  infoSent : Nat
  /-- Receipt of that information by the receiving provider (Art. 10(5)). -/
  infoReceived : Nat
  /-- Completion of the receiving provider's tasks (Art. 10(5)). -/
  setupDone : Nat
  /-- Date specified in the authorisation for executing standing orders and direct debits
      from the new account (Art. 10(2), fourth subparagraph). -/
  executionDate : Nat
  deriving Repr, DecidableEq

/-- Art. 10(3): the receiving provider requests the transferring provider within two business
    days from receipt of the authorisation. -/
def requestDeadline (hol : List Date) (t : SwitchTimeline) : Nat :=
  addWorkingDays hol t.authorisationReceived 2

/-- Art. 10(4)(a): the transferring provider sends the information within five business days
    of the request. -/
def infoDeadline (hol : List Date) (t : SwitchTimeline) : Nat :=
  addWorkingDays hol t.requestReceived 5

/-- Art. 10(5): the receiving provider carries out its tasks within five business days of
    receipt of the information. -/
def setupDeadline (hol : List Date) (t : SwitchTimeline) : Nat :=
  addWorkingDays hol t.infoReceived 5

/-- Art. 10(2), fourth subparagraph: the execution date is at least six business days after
    the receiving provider receives the documents from the transferring provider. -/
def earliestExecutionDate (hol : List Date) (t : SwitchTimeline) : Nat :=
  addWorkingDays hol t.infoReceived 6

/-- Art. 10(2) to (5): every step is in order and within its time limit. -/
def compliant (hol : List Date) (t : SwitchTimeline) : Bool :=
  decide (t.authorisationReceived ≤ t.requestSent) &&
  decide (t.requestSent ≤ requestDeadline hol t) &&
  decide (t.requestSent ≤ t.requestReceived) &&
  decide (t.requestReceived ≤ t.infoSent) &&
  decide (t.infoSent ≤ infoDeadline hol t) &&
  decide (t.infoSent ≤ t.infoReceived) &&
  decide (t.infoReceived ≤ t.setupDone) &&
  decide (t.setupDone ≤ setupDeadline hol t) &&
  decide (earliestExecutionDate hol t ≤ t.executionDate)

/-- Assumption 3 (Art. 10(3) to (5)): the request and the information arrive the day they are
    sent. -/
def sameDayTransmission (t : SwitchTimeline) : Bool :=
  t.requestReceived == t.requestSent && t.infoReceived == t.infoSent

/-- Helper for Art. 10: one more business day is strictly later. -/
theorem addWorkingDays_lt_succ (hol : List Date) (s k : Nat) :
    addWorkingDays hol s k < addWorkingDays hol s (k + 1) := by
  have := le_nextWorkingDay hol (addWorkingDays hol s k + 1)
  show addWorkingDays hol s k < nextWorkingDay hol (addWorkingDays hol s k + 1)
  omega

/-- Art. 10(2) and (5): the receiving provider's tasks are always due before the earliest
    execution date (five business days against six). -/
theorem setupDeadline_lt_earliestExecution (hol : List Date) (t : SwitchTimeline) :
    setupDeadline hol t < earliestExecutionDate hol t :=
  addWorkingDays_lt_succ hol t.infoReceived 5

/-- Art. 10(2) and (5): in a compliant switch the new account is set up before standing orders
    and direct debits start to run from it. -/
theorem setup_before_execution {hol : List Date} {t : SwitchTimeline}
    (h : compliant hol t = true) : t.setupDone < t.executionDate := by
  simp only [compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨_, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, h8⟩, h9⟩ := h
  have := setupDeadline_lt_earliestExecution hol t
  omega

/-- Helper for Art. 10: in a compliant switch with same-day transmission the information is
    received within seven business days (2 + 5) of the authorisation. -/
theorem infoReceived_within_seven {hol : List Date} {t : SwitchTimeline}
    (h : compliant hol t = true) (hs : t.requestReceived = t.requestSent)
    (hi : t.infoReceived = t.infoSent) :
    t.infoReceived ≤ addWorkingDays hol t.authorisationReceived 7 := by
  simp only [compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨_, h2⟩, _⟩, _⟩, h5⟩, _⟩, _⟩, _⟩, _⟩ := h
  unfold requestDeadline at h2
  unfold infoDeadline at h5
  rw [show (7 : Nat) = 2 + 5 from rfl, addWorkingDays_add, hi]
  have := addWorkingDays_mono_start hol h2 5
  rw [hs] at h5
  omega

/-- Arts. 10(3), 10(4)(a) and 10(5): with same-day transmission, a compliant switch has every
    provider task done within 12 business days (2 + 5 + 5) of receipt of the authorisation. -/
theorem setup_within_twelve {hol : List Date} {t : SwitchTimeline}
    (h : compliant hol t = true) (hs : t.requestReceived = t.requestSent)
    (hi : t.infoReceived = t.infoSent) :
    t.setupDone ≤ addWorkingDays hol t.authorisationReceived 12 := by
  have hA := infoReceived_within_seven h hs hi
  have hB : addWorkingDays hol t.infoReceived 5 ≤ addWorkingDays hol t.authorisationReceived 12 := by
    rw [show (12 : Nat) = 7 + 5 from rfl, addWorkingDays_add]
    exact addWorkingDays_mono_start hol hA 5
  simp only [compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨_, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩, h8⟩, _⟩ := h
  unfold setupDeadline at h8
  omega

/-- Art. 10(2) and Assumption 4: with same-day transmission, the earliest execution date the
    consumer may be required to accept is at most 13 business days (2 + 5 + 6) after receipt
    of the authorisation. -/
theorem earliestExecution_within_thirteen {hol : List Date} {t : SwitchTimeline}
    (h : compliant hol t = true) (hs : t.requestReceived = t.requestSent)
    (hi : t.infoReceived = t.infoSent) :
    earliestExecutionDate hol t ≤ addWorkingDays hol t.authorisationReceived 13 := by
  have hA := infoReceived_within_seven h hs hi
  unfold earliestExecutionDate
  rw [show (13 : Nat) = 7 + 6 from rfl, addWorkingDays_add]
  exact addWorkingDays_mono_start hol hA 6

/-- Art. 10(3) to (5), counterexample to the 12-day bound without Assumption 3: if the request
    takes a week to reach the transferring provider, every provider can meet its own time limit
    and the set-up still ends after the 12th business day (day 0 is a Monday). -/
theorem delay_breaks_twelve :
    ∃ t : SwitchTimeline, compliant [] t = true ∧
      addWorkingDays [] t.authorisationReceived 12 < t.setupDone :=
  ⟨⟨0, 2, 10, 15, 15, 22, 23⟩, by decide, by decide⟩

/-- Art. 10(1)(c) and Assumption 4: the overall time-frame of the switching service, in
    business days from receipt of the authorisation. -/
def overallTimeFrame : Nat := 2 + 5 + 6

/-- Art. 10(1)(c): the overall time-frame is 13 business days. -/
theorem overallTimeFrame_eq : overallTimeFrame = 13 := rfl

/-- Art. 10(2) to (5): the schedule in which each provider uses its full time limit and the
    consumer chooses the earliest permitted execution date. -/
def statutorySchedule (hol : List Date) (a : Nat) : SwitchTimeline :=
  ⟨a, addWorkingDays hol a 2, addWorkingDays hol a 2,
    addWorkingDays hol (addWorkingDays hol a 2) 5,
    addWorkingDays hol (addWorkingDays hol a 2) 5,
    addWorkingDays hol (addWorkingDays hol (addWorkingDays hol a 2) 5) 5,
    addWorkingDays hol (addWorkingDays hol (addWorkingDays hol a 2) 5) 6⟩

/-- Art. 10(2) to (5): the full-time-limit schedule is compliant (non-vacuity of
    `compliant`). -/
theorem statutorySchedule_compliant (hol : List Date) (a : Nat) :
    compliant hol (statutorySchedule hol a) = true := by
  have h1 := le_addWorkingDays hol a 2
  have h2 := le_addWorkingDays hol (addWorkingDays hol a 2) 5
  have h3 := le_addWorkingDays hol (addWorkingDays hol (addWorkingDays hol a 2) 5) 5
  simp only [compliant, Bool.and_eq_true, decide_eq_true_eq]
  refine ⟨⟨⟨⟨⟨⟨⟨⟨?_, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩ <;>
    simp only [statutorySchedule, requestDeadline, infoDeadline, setupDeadline,
      earliestExecutionDate] <;> omega

/-- Arts. 10(3) to (5): the full-time-limit schedule has the set-up done exactly on the 12th
    business day, and the earliest execution date on the 13th. -/
theorem statutorySchedule_days (hol : List Date) (a : Nat) :
    (statutorySchedule hol a).setupDone = addWorkingDays hol a 12 ∧
      (statutorySchedule hol a).executionDate = addWorkingDays hol a overallTimeFrame := by
  constructor
  · simp only [statutorySchedule]
    rw [show (12 : Nat) = 2 + 5 + 5 from rfl, addWorkingDays_add, addWorkingDays_add]
  · simp only [statutorySchedule]
    rw [show overallTimeFrame = 2 + 5 + 6 from rfl, addWorkingDays_add, addWorkingDays_add]

/-- Art. 10(1), second subparagraph: an alternative national measure is allowed only if it is
    clearly in the consumer's interest, adds no burden, and completes the switch within the
    overall time-frame (`completion` is the day the switch is completed). -/
def alternativeMeasureAllowed (hol : List Date) (authorisation completion : Nat)
    (inConsumerInterest noAdditionalBurden : Bool) : Bool :=
  inConsumerInterest && noAdditionalBurden &&
    decide (completion ≤ addWorkingDays hol authorisation overallTimeFrame)

/-- Art. 10(4)(e): the transferring provider closes the account on the specified date only if
    there are no outstanding obligations and points (a), (b) and (d) have been completed. -/
def mayCloseAccount (noOutstandingObligations infoSent incomingStopped balanceTransferred :
    Bool) : Bool :=
  noOutstandingObligations && infoSent && incomingStopped && balanceTransferred

/-- Art. 10(6): the transferring provider may not block payment instruments before the date
    specified in the authorisation (subject to Art. 55(2) of Directive 2007/64/EC). -/
def mayBlockInstruments (day specifiedDate : Nat) (psdBlockingGround : Bool) : Bool :=
  psdBlockingGround || decide (specifiedDate ≤ day)

/-! ## Cross-border account-opening (Art. 11) -/

/-- Art. 11(2): the earliest date the consumer may specify, six business days after the
    provider receives the request. -/
def crossBorderEarliest (hol : List Date) (request : Nat) : Nat := addWorkingDays hol request 6

/-- Art. 11(2): the date specified is acceptable if at least six business days after the
    request, unless otherwise agreed between the parties. -/
def crossBorderDateOk (hol : List Date) (request date : Nat) (agreedOtherwise : Bool) : Bool :=
  agreedOtherwise || decide (crossBorderEarliest hol request ≤ date)

/-- Art. 11(1)(b) and (2): the balance is transferred only if the request identifies the new
    provider and account, and only without outstanding obligations. -/
def crossBorderBalanceTransfer (fullDetails noOutstandingObligations : Bool) : Bool :=
  fullDetails && noOutstandingObligations

/-- Art. 11(2): the six business days never end before six calendar days. -/
theorem crossBorderEarliest_ge (hol : List Date) (request : Nat) :
    request + 6 ≤ crossBorderEarliest hol request :=
  le_addWorkingDays hol request 6

/-! ## Fees and liability in switching (Arts. 12 and 13) -/

/-- The charges a consumer may face in a switch (Art. 12). -/
inductive SwitchCharge where
  /-- Art. 12(1): access to personal information on standing orders and direct debits. -/
  | personalInformation
  /-- Art. 12(2): the information sent under Art. 10(4)(a). -/
  | transferredInformation
  /-- Art. 12(3): termination of the account with the transferring provider. -/
  | termination
  /-- Art. 12(4): any other service under Art. 10. -/
  | otherService
  deriving DecidableEq, Repr

/-- Art. 12: whether a fee `fee` is allowed, given the provider's actual cost `cost` and
    whether a termination fee complies with Art. 45(2), (4) and (6) of Directive 2007/64/EC. -/
def switchFeeAllowed (c : SwitchCharge) (fee cost : Nat) (psdTerminationRulesMet : Bool) :
    Bool :=
  match c with
  | .personalInformation | .transferredInformation => fee == 0
  | .termination => psdTerminationRulesMet
  | .otherService => decide (fee ≤ cost)

/-- Art. 12(2): the information sent under Art. 10(4)(a) is always free. -/
theorem information_free (fee cost : Nat) (b : Bool) (hf : 0 < fee) :
    switchFeeAllowed .transferredInformation fee cost b = false := by
  simp only [switchFeeAllowed]
  cases fee with
  | zero => omega
  | succ n => rfl

/-- Consequences of closing an account (Art. 12(3) as interpreted in C-778/18). -/
inductive ClosureConsequence where
  /-- A charge or penalty paid to the provider (Art. 2(15)). -/
  | charge (amount : Nat)
  /-- Loss of an individual advantage granted under a credit agreement in exchange for
      domiciling income with the lender. -/
  | lossOfIndividualAdvantage
  deriving DecidableEq, Repr

/-- Art. 12(3) and Art. 2(15), Case C-778/18 operative part point 2: the loss of an individual
    advantage caused by the termination of the account is not a fee. -/
def isTerminationFee : ClosureConsequence → Bool
  | .charge _ => true
  | .lossOfIndividualAdvantage => false

/-- Art. 13: refund due to the consumer for a financial loss `loss` (cents, charges and
    interest included). -/
def lossRefund (nonCompliantWithArt10 directResult abnormalCircumstances
    otherLegalObligation : Bool) (loss : Nat) : Nat :=
  if nonCompliantWithArt10 && directResult && !abnormalCircumstances && !otherLegalObligation
  then loss else 0

/-- Art. 13(2): no refund in abnormal and unforeseeable circumstances. -/
theorem lossRefund_force_majeure (a b c : Bool) (loss : Nat) :
    lossRefund a b true c loss = 0 := by
  cases a <;> cases b <;> rfl

/-- Art. 13(1): the refund never exceeds the loss. -/
theorem lossRefund_le (a b c d : Bool) (loss : Nat) : lossRefund a b c d loss ≤ loss := by
  unfold lossRefund
  split <;> omega

/-- Art. 14(1)(a) to (e): the information on the switching service is complete. -/
def switchInformationOk (roles timeFrames fees informationAsked adr : Bool) : Bool :=
  roles && timeFrames && fees && informationAsked && adr

/-! ## Payment account with basic features: access (Art. 16) -/

/-- Art. 16(2): residence status of the applicant. -/
inductive ResidenceStatus where
  /-- Legally resident in the Union (Art. 2(2)), including no fixed address and asylum
      seekers. -/
  | legallyResident
  /-- No residence permit, but expulsion impossible for legal or factual reasons. -/
  | nonExpellable
  /-- Neither. -/
  | notCovered
  deriving DecidableEq, Repr

/-- Art. 16(2): the right to open and use a basic account, irrespective of the place of
    residence. -/
def hasRightOfAccess : ResidenceStatus → Bool
  | .legallyResident | .nonExpellable => true
  | .notCovered => false

/-- Member State options of Chapter IV (Arts. 16 to 19). -/
structure MemberStateOptions where
  /-- Art. 16(2), second subparagraph: genuine interest may be required. -/
  genuineInterestRequired : Bool
  /-- Art. 16(5): refusal where the consumer holds a domestic account. -/
  existingAccountRefusal : Bool
  /-- Art. 16(6): national law identifies limited and specific cases to facilitate free
      access under Art. 25 or prevent abuse. -/
  nationalRefusalCases : Bool
  /-- Art. 17(6): minimum number of operations at reasonable fees. -/
  minimumOperations : Option Nat
  /-- Art. 19(3): national law identifies additional limited and specific cases to prevent
      abuse of the right to access a basic account. -/
  nationalTerminationCases : Bool
  deriving Repr

/-- Art. 16: no Member State option exercised. -/
def noOptions : MemberStateOptions := ⟨false, false, false, none, false⟩

/-- Art. 16: an application for a basic account. -/
structure Application where
  /-- Residence status (Art. 16(2)). -/
  status : ResidenceStatus
  /-- Genuine interest shown (Art. 16(2), second subparagraph). -/
  genuineInterestShown : Bool
  /-- Opening would infringe the anti-money-laundering rules of Directive 2005/60/EC
      (Art. 16(4)). -/
  moneyLaunderingInfringement : Bool
  /-- Holds an account with a credit institution in the Member State with the Art. 17(1)
      services (Art. 16(5)). -/
  holdsDomesticAccount : Bool
  /-- Declares having received notice that that account will be closed (Art. 16(5)). -/
  declaredClosureNotice : Bool
  /-- Falls in a national refusal case (Art. 16(6)). -/
  nationalCase : Bool
  deriving Repr

/-- Art. 16(2) and (4) to (6): the closed list of reasons for which an application may or must
    be refused. -/
inductive RefusalGround where
  /-- Outside the right of Art. 16(2). -/
  | noRightOfAccess
  /-- Art. 16(2), second subparagraph: no genuine interest where required. -/
  | noGenuineInterest
  /-- Art. 16(4): money laundering or terrorist financing (mandatory). -/
  | moneyLaundering
  /-- Art. 16(5): existing domestic account (optional). -/
  | existingAccount
  /-- Art. 16(6): applicable national case, whose effect depends on its national rule. -/
  | nationalCase
  deriving DecidableEq, Repr

/-- Art. 16(2) and (4) to (6): every refusal ground. -/
def allRefusalGrounds : List RefusalGround :=
  [.noRightOfAccess, .noGenuineInterest, .moneyLaundering, .existingAccount, .nationalCase]

/-- Art. 16(2) and (4) to (6): whether a ground applies to an application. -/
def groundApplies (o : MemberStateOptions) (a : Application) : RefusalGround → Bool
  | .noRightOfAccess => !hasRightOfAccess a.status
  | .noGenuineInterest => o.genuineInterestRequired && !a.genuineInterestShown
  | .moneyLaundering => a.moneyLaunderingInfringement
  | .existingAccount =>
      o.existingAccountRefusal && a.holdsDomesticAccount && !a.declaredClosureNotice
  | .nationalCase => o.nationalRefusalCases && a.nationalCase

/-- Art. 16(6): a qualifying national rule either leaves refusal to the institution
    or requires it in the particular case. -/
inductive NationalRefusalEffect where
  | discretionary | mandatory
  deriving DecidableEq, Repr

/-- Art. 16(4) and (6): refusal is compulsory for an AML infringement and for any applicable
    national case in which the identified rule requires refusal. Without a national rule,
    only the Union obligation under paragraph 4 applies. -/
def refusalMandatory (a : Application) (o : MemberStateOptions := noOptions)
    (nationalEffect : NationalRefusalEffect := .discretionary) : Bool :=
  a.moneyLaunderingInfringement ||
    (groundApplies o a .nationalCase && nationalEffect == .mandatory)

/-- Art. 16(2) to (6): the credit institution may refuse only on a listed ground. -/
def mayRefuse (o : MemberStateOptions) (a : Application) : Bool :=
  allRefusalGrounds.any (groundApplies o a)

/-- Art. 16(2) to (6): the list of grounds is closed. -/
theorem mayRefuse_iff (o : MemberStateOptions) (a : Application) :
    mayRefuse o a = true ↔ ∃ g, groundApplies o a g = true := by
  unfold mayRefuse
  rw [List.any_eq_true]
  constructor
  · rintro ⟨g, _, hg⟩
    exact ⟨g, hg⟩
  · rintro ⟨g, hg⟩
    exact ⟨g, by cases g <;> simp [allRefusalGrounds], hg⟩

/-- Art. 16(4): a mandatory refusal is always a permitted refusal. -/
theorem mandatory_implies_may (o : MemberStateOptions) (a : Application)
    (h : refusalMandatory a = true) : mayRefuse o a = true :=
  (mayRefuse_iff o a).2 ⟨.moneyLaundering, by simpa [refusalMandatory, groundApplies] using h⟩

/-- Art. 16(4) and (6): a duty to refuse, including a national duty, always has a ground
    on which refusal is permitted. -/
theorem mandatory_under_national_rule_implies_may (o : MemberStateOptions) (a : Application)
    (rule : NationalRefusalEffect) (h : refusalMandatory a o rule = true) :
    mayRefuse o a = true := by
  apply (mayRefuse_iff o a).2
  rcases Bool.or_eq_true_iff.mp h with aml | national
  · exact ⟨.moneyLaundering, aml⟩
  · exact ⟨.nationalCase, (Bool.and_eq_true_iff.mp national).1⟩

/-- Art. 16(5): a consumer who declares notice of closure of his account cannot be refused on
    the ground of that account. -/
theorem closureNotice_defeats_existingAccount (o : MemberStateOptions) (a : Application)
    (h : a.declaredClosureNotice = true) : groundApplies o a .existingAccount = false := by
  simp [groundApplies, h]

/-- Art. 16(2) and (4): without Member State options, an entitled consumer with no money
    laundering issue must be given the account. -/
theorem noOptions_must_open (a : Application) (h1 : hasRightOfAccess a.status = true)
    (h2 : a.moneyLaunderingInfringement = false) : mayRefuse noOptions a = false := by
  simp [mayRefuse, allRefusalGrounds, groundApplies, noOptions, h1, h2]

/-- Art. 16(3): latest day for opening the account or refusing the application, 10 business
    days after receipt of a complete application. -/
def accessDecisionDeadline (hol : List Date) (completeApplication : Date) : Nat :=
  addWorkingDays hol completeApplication.toDays 10

/-- Art. 16(3): timeliness of the decision on a completed application, measured from its
    receipt. Undue delay is assessed separately from the ten-business-day limit. -/
def accessDecisionTimely (hol : List Date) (completeApplication decision : Date)
    (withoutUndueDelay : Bool) : Bool :=
  withoutUndueDelay && decide (completeApplication ≤ decision) &&
    decide (decision.toDays ≤ accessDecisionDeadline hol completeApplication)

/-- Art. 16(3): the deadline is a business day. -/
theorem accessDecisionDeadline_isWorking (hol : List Date) (d : Date) :
    isWorkingDay hol (accessDecisionDeadline hol d) = true :=
  addWorkingDays_isWorking hol d.toDays 9

/-- Art. 16(3): the deadline is never less than 10 calendar days after the application. -/
theorem accessDecisionDeadline_ge (hol : List Date) (d : Date) :
    d.toDays + 10 ≤ accessDecisionDeadline hol d :=
  le_addWorkingDays hol d.toDays 10

/-- Art. 16(3): a later complete application never gives an earlier deadline. -/
theorem accessDecisionDeadline_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    accessDecisionDeadline hol a ≤ accessDecisionDeadline hol b :=
  addWorkingDays_mono_start hol h 10

/-- Art. 16(7): the specific reason for the refusal is given unless national security, public
    policy or Directive 2005/60/EC preclude it. -/
def reasonDisclosed (securityPolicyOrAmlObjection : Bool) : Bool := !securityPolicyOrAmlObjection

/-- Conditions a credit institution might attach to a basic account (Arts. 16(9) and 17(8)). -/
inductive TiedProduct where
  /-- Additional services (Art. 16(9)). -/
  | additionalService
  /-- Shares in the credit institution (Art. 16(9)). -/
  | shares
  /-- An overdraft or other credit service (Art. 17(8)). -/
  | overdraft
  deriving DecidableEq, Repr

/-- Arts. 16(9) and 17(8): access may be made conditional only on shares, and only where all
    customers must hold them. -/
def tyingAllowed (p : TiedProduct) (sharesRequiredForAllCustomers : Bool) : Bool :=
  match p with
  | .shares => sharesRequiredForAllCustomers
  | .additionalService | .overdraft => false

/-! ## Basic account: services and fees (Arts. 17 and 18) -/

/-- Art. 17(1): services of a payment account with basic features. -/
inductive BasicService where
  /-- (a) opening, operating and closing. -/
  | accountOperations
  /-- (b) placing funds. -/
  | placingFunds
  /-- (c) cash withdrawals in the Union. -/
  | cashWithdrawal
  /-- (d)(i) direct debits. -/
  | directDebit
  /-- (d)(ii) card payments other than by credit card. -/
  | debitCardPayment
  /-- (d)(ii) payments by credit card. -/
  | creditCardPayment
  /-- (d)(iii) credit transfers, including standing orders. -/
  | creditTransfer
  deriving DecidableEq, Repr

/-- Art. 17(5): services for which only reasonable fees may be charged whatever the number of
    operations. -/
def BasicService.reasonableOnly : BasicService → Bool
  | .accountOperations | .placingFunds | .cashWithdrawal | .debitCardPayment => true
  | .directDebit | .creditCardPayment | .creditTransfer => false

/-- Arts. 17(5), 17(6) and 18(1): maximum fee for the `n`-th operation (from 1) of a service in
    the period, given the reasonable fee and the usual pricing of the institution. -/
def maxOperationFee (minOps : Option Nat) (s : BasicService) (n reasonable usual : Nat) : Nat :=
  if s.reasonableOnly then reasonable
  else match minOps with
    | none => reasonable
    | some m => if n ≤ m then reasonable else usual

/-- Art. 17(5): for the services listed there, the cap does not depend on the number of
    operations. -/
theorem maxOperationFee_irrespective (minOps : Option Nat) (s : BasicService)
    (h : s.reasonableOnly = true) (n k r u : Nat) :
    maxOperationFee minOps s n r u = maxOperationFee minOps s k r u := by
  simp [maxOperationFee, h]

/-- Art. 17(6): within the national minimum number of operations, only the reasonable fee. -/
theorem maxOperationFee_within_minimum (s : BasicService) {m n : Nat} (h : n ≤ m) (r u : Nat) :
    maxOperationFee (some m) s n r u = r := by
  unfold maxOperationFee
  split <;> simp [h]

/-- Arts. 17(5), 17(6) and 18(1): the cap is always the reasonable fee or the usual pricing,
    hence never above the larger of the two. -/
theorem maxOperationFee_le_usual_or_reasonable (o : Option Nat) (s : BasicService) (n r u : Nat) :
    maxOperationFee o s n r u ≤ max r u := by
  unfold maxOperationFee
  split
  · omega
  · split
    · omega
    · split <;> omega

/-- Art. 18(1): a fee for a basic account service is allowed if it does not exceed the cap. -/
def operationFeeAllowed (minOps : Option Nat) (s : BasicService) (n fee reasonable usual : Nat) :
    Bool :=
  decide (fee ≤ maxOperationFee minOps s n reasonable usual)

/-- Art. 18(1): the services of Art. 17 offered free of charge are always allowed. -/
theorem free_allowed (minOps : Option Nat) (s : BasicService) (n r u : Nat) :
    operationFeeAllowed minOps s n 0 r u = true := by
  simp [operationFeeAllowed]

/-! ## Basic account: termination (Art. 19) -/

/-- Art. 19(2) and (3): grounds on which the credit institution may terminate unilaterally. -/
inductive TerminationGround where
  /-- (a) deliberate use for illegal purposes. -/
  | illegalUse
  /-- (b) no transaction for more than 24 consecutive months. -/
  | inactivity
  /-- (c) incorrect information given to obtain the account. The ground qualifies only if the
      correct facts would have excluded the right. The bare constructor denotes this established
      statutory ground. -/
  | incorrectInformation (correctFactsWouldExcludeRight : Bool := true)
  /-- (d) no longer legally resident in the Union. -/
  | noLongerResident
  /-- (e) second account with the Art. 17(1) services opened in the same Member State. -/
  | secondAccount
  /-- Art. 19(3): national case. -/
  | nationalCase
  deriving DecidableEq, Repr

/-- Art. 19(4): grounds (a) and (c) take effect immediately. -/
def TerminationGround.immediate : TerminationGround → Bool
  | .illegalUse => true
  | .incorrectInformation material => material
  | _ => false

/-- Art. 19(4): only grounds (a) and (c) of Art. 19(2) take effect immediately. -/
theorem immediate_iff (g : TerminationGround) :
    g.immediate = true ↔ g = .illegalUse ∨ g = .incorrectInformation := by
  cases g <;> simp [TerminationGround.immediate]

/-- Art. 19(2)(b): no transaction for more than 24 consecutive months, the last one on
    `lastTransaction`. -/
def inactivityGround (lastTransaction asOf : Date) : Bool :=
  decide (lastTransaction.addMonths 24 < asOf)

/-- Art. 19(2)(c) and (3): incorrect information must have affected entitlement, and a
    national case requires a qualifying national rule. Other grounds are supplied as findings. -/
def groundAvailable (o : MemberStateOptions) : TerminationGround → Bool
  | .incorrectInformation material => material
  | .nationalCase => o.nationalTerminationCases
  | _ => true

/-- Art. 19(4) and Assumption 8: earliest date the termination may take effect for grounds
    `gs` notified on `notice`. -/
def earliestTermination (gs : List TerminationGround) (notice : Date) : Date :=
  if gs.any TerminationGround.immediate then notice else notice.addMonths 2

/-- Art. 19(2) to (4): the grounds and date of effect satisfy the termination rule.
    The bank must have at least one valid ground. Once it acts on an immediate ground, effect
    on a later day is excluded. Other notice formalities are assumed satisfied. -/
def terminationLawful (o : MemberStateOptions) (gs : List TerminationGround)
    (notice effect : Date) : Bool :=
  gs.any (groundAvailable o) &&
    if gs.any TerminationGround.immediate then effect == notice
    else decide (notice.addMonths 2 ≤ effect)

/-- Art. 19(4): grounds on which disclosure of the reasons would conflict with a protected
    objective. The bank's preference for confidentiality is insufficient. -/
inductive DisclosureRestriction where
  | nationalSecurity | publicPolicy
  deriving DecidableEq, Repr

/-- Art. 19(5): the notification explains the right to contact a particular body and
    gives its relevant contact details. -/
structure RecourseContact where
  rightExplained : Bool
  detailsGiven : Bool
  deriving Repr

/-- Art. 19(4) and (5): the notification of the bank's decision, as received by the consumer.
    A disclosure restriction is a finding about disclosure in this particular case. -/
structure TerminationNotice where
  informedOn : Date
  written : Bool
  freeOfCharge : Bool
  groundsGiven : Bool
  justificationGiven : Bool
  disclosureRestriction : Option DisclosureRestriction
  complaintProcedureAvailable : Bool
  complaintProcedureExplained : Bool
  competentAuthority : RecourseContact
  designatedADRBody : RecourseContact
  deriving Repr

/-- Art. 19(5): the procedure to challenge the termination is explained if one exists.
    Advice and relevant contact details for both bodies are unconditional. -/
def TerminationNotice.recourseAdviceComplete (n : TerminationNotice) : Bool :=
  (!n.complaintProcedureAvailable || n.complaintProcedureExplained) &&
    n.competentAuthority.rightExplained && n.competentAuthority.detailsGiven &&
    n.designatedADRBody.rightExplained && n.designatedADRBody.detailsGiven

/-- Art. 19(2) to (5): assess the grounds, date of effect and the notification actually given.
    For immediate termination `decided` is the day the bank terminates. A notice period runs
    from `informedOn`. For an invoked qualifying notice ground, check written and free notice
    even when the reasons may be withheld. All notifications must supply the Art. 19(5) advice. -/
def terminationWithNoticeLawful (o : MemberStateOptions) (gs : List TerminationGround)
    (decided effect : Date) (notification : Option TerminationNotice) : Bool :=
  match notification with
  | none => false
  | some n =>
    let timingFrom := if gs.any TerminationGround.immediate then decided else n.informedOn
    let usesNoticeGround := gs.any fun g => groundAvailable o g && !g.immediate
    let reasonsOk := n.disclosureRestriction.isSome || (n.groundsGiven && n.justificationGiven)
    n.recourseAdviceComplete && decide (decided ≤ n.informedOn) &&
      terminationLawful o gs timingFrom effect &&
      (!usesNoticeGround || (n.written && n.freeOfCharge && reasonsOk))

/-- Art. 19(5): every termination accepted by the combined check includes the complaint
    and contact advice, including where reasons are withheld under Art. 19(4). -/
theorem termination_requires_recourse_advice (o : MemberStateOptions) (gs : List TerminationGround)
    (decided effect : Date) (n : TerminationNotice)
    (h : terminationWithNoticeLawful o gs decided effect (some n) = true) :
    n.recourseAdviceComplete = true := by
  simp only [terminationWithNoticeLawful, Bool.and_eq_true] at h
  exact h.1.1.1

/-- Art. 19(4): when a bank terminates on a qualifying immediate ground, a lawful termination
    takes effect on its decision date, including when another ground was also invoked. -/
theorem immediate_termination_same_day (o : MemberStateOptions) (gs : List TerminationGround)
    (notice effect : Date) (hi : gs.any TerminationGround.immediate = true)
    (h : terminationLawful o gs notice effect = true) : effect = notice := by
  simpa [terminationLawful, hi] using (Bool.and_eq_true_iff.mp h).2

/-- Art. 19(2): without any ground there is no unilateral termination. -/
theorem no_ground_no_termination (o : MemberStateOptions) (n e : Date) :
    terminationLawful o [] n e = false := rfl

/-- Art. 19(4): the termination never takes effect before the notice. -/
theorem notice_le_earliestTermination (gs : List TerminationGround) {n : Date} (h : n.Valid) :
    n ≤ earliestTermination gs n := by
  unfold earliestTermination
  split
  · exact Nat.le_refl _
  · exact Date.toDays_le_addMonths h 2

/-- Art. 19(4): for a notice ground alone, two months' notice is required. -/
theorem notice_ground_two_months (g : TerminationGround) (h : g.immediate = false) (n : Date) :
    earliestTermination [g] n = n.addMonths 2 := by
  simp [earliestTermination, h]

/-- Art. 19(4): a later notice never gives an earlier termination date. -/
theorem earliestTermination_mono (gs : List TerminationGround) {a b : Date}
    (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    earliestTermination gs a ≤ earliestTermination gs b := by
  unfold earliestTermination
  split
  · exact h
  · exact Date.addMonths_mono ha hb h 2

/-- Art. 31 of 32014L0092: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art31Addressees : List String := ["Member States"]

end EuLaw.Finance.PaymentAccounts

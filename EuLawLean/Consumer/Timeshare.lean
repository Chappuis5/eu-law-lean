import EuLawLean.Time.Reg1182_71

/-!
# Withdrawal from timeshare and related holiday contracts

Directive 2008/122/EC, OJ L 33, 3.2.2009, p. 10. The original, unamended text is in
force as checked on 12 December 2026: <https://eur-lex.europa.eu/eli/dir/2008/122/oj/eng>.

The caller supplies a trader-to-consumer contract within Art. 1(2), classified under
Art. 2(1)(a)-(d), and valid Gregorian dates. The functions presuppose the Directive applies
to the transaction under the relevant national implementing legislation; they do not decide
transitional law from the contract dates. The clock calculation requires the date the
consumer received their copy of the binding agreement. It computes the EU withdrawal right
and payment ban, independently of other national remedies and penalties.

Art. 6(3)-(4) lists two documentary defects without prescribing their order where both
occur. We apply each protection independently, taking the later expiry. This lets a trader
cure each defect without depriving the consumer of the protection for the other. Recital 13
calls for Regulation 1182/71; the caller supplies the relevant public holidays. Annex V tells
the consumer that each extension has an outside limit. We apply that limit even when a
holiday on the last day for supplying a document would otherwise allow a restarted 14-day
period to end later.

The content of advertising, annex forms and contracts, ancillary contracts, national
remedies and public enforcement are outside this model. For long-term holiday products,
only the recurring right of termination is implemented, not the instalment schedule.
-/

namespace EuLaw.Consumer.Timeshare

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Art. 19: the twentieth day following publication in the Official Journal on 3 February 2009. -/
def entryIntoForce : Date := (⟨2009, 2, 3⟩ : Date).addDays 20

/-- Art. 16(1): Member States had to adopt and publish the transposing provisions by this
date and apply them from this date. -/
def transpositionAndApplication : Date := ⟨2011, 2, 23⟩

/-- Art. 2(1)(a)-(d): the four kinds of contract. Classification is a fact of the case. -/
inductive ContractKind where
  | timeshare | longTermHolidayProduct | resale | exchange
  deriving DecidableEq, Repr

/-- Art. 6(2): conclusion and delivery of the contract or, where one already binds the
consumer, of the binding preliminary contract. -/
structure ContractDates where
  concluded : Date
  copyReceived : Date
  deriving DecidableEq, Repr

/-- Art. 6(1),(5): an independent contract, or the two contracts offered together and at
the same time. In the latter case the model yields one period shared by both. -/
inductive Arrangement where
  | independent (kind : ContractKind) (dates : ContractDates)
  | timeshareWithExchange (timeshareDates exchangeDates : ContractDates)
  deriving DecidableEq, Repr

/-- Art. 6(2),(5): a simultaneously offered exchange takes its dates from the timeshare. -/
def Arrangement.bindingAgreement : Arrangement → ContractDates
  | .independent _ dates => dates
  | .timeshareWithExchange timeshareDates _ => timeshareDates

/-- Art. 6(2)(a),(b): a later receipt of the binding instrument postpones the start. -/
def ContractDates.start (dates : ContractDates) : Date :=
  if dates.concluded < dates.copyReceived then dates.copyReceived else dates.concluded

/-- Art. 6(3)-(4): each date is the first receipt of a *compliant* item on paper or another
durable medium. The signed contract copy is a separate fact. The first item is the separate
withdrawal form filled in by the trader under Art. 5(4). The second is the complete
Art. 4(1) information, including the applicable standard information form. An incomplete
delivery does not supply a date. Art. 6(5) fixes the clock for a joint offer but does not
allocate every possible document between its two contracts. We take each date as the first
receipt on which all material of that type required for the joint offer had been supplied. -/
structure Documents where
  withdrawalForm : Option Date
  information : Option Date
  deriving DecidableEq, Repr

/-- Art. 6(3)(a),(b): one combined period of a year or three months plus 14 calendar days.
The anniversary is a calendar calculation, not an intermediate deadline. Apply the
working-day rules of Regulation 1182/71, Art. 3(4)-(5), to the end of the entire period. -/
private def extendedEnd (holidays : List Date) (start : Date) (months : Nat) : Nat :=
  max (nextWorkingDay holidays ((start.addMonths months).toDays + 14))
      (secondWorkingDay holidays start)

/-- Art. 6(1),(3),(4): timely original provision gives the ordinary 14 days. Subsequent
compliant delivery within the applicable cure window starts a new 14 days from receipt.
Annex V states an outside limit even for later supply: where holiday adjustments would
otherwise make the restarted term exceed that limit, we cap it at the combined expiry.
A delivery after the cure window leaves the extended expiry in place. -/
private def documentEnd (holidays : List Date) (start : Date) (months : Nat)
    (received : Option Date) : Nat :=
  match received with
  | none => extendedEnd holidays start months
  | some day =>
    if day ≤ start then periodEnd holidays start (.days 14)
    else if day.toDays ≤ periodEnd holidays start (.months months) then
      min (periodEnd holidays day (.days 14)) (extendedEnd holidays start months)
    else extendedEnd holidays start months

/-- Art. 6(3)(a),(4): the one-year window for the separate withdrawal form. -/
def withdrawalFormEnd (holidays : List Date) (start : Date) (documents : Documents) : Nat :=
  documentEnd holidays start 12 documents.withdrawalForm

/-- Art. 6(3)(b),(4): the three-month window for complete pre-contractual information. -/
def informationEnd (holidays : List Date) (start : Date) (documents : Documents) : Nat :=
  documentEnd holidays start 3 documents.information

/-- Art. 6(1)-(5): last day for withdrawing without a reason. The period expires at the
end of this day. Both documentary protections must have expired. -/
def withdrawalEnd (holidays : List Date) (contract : Arrangement) (documents : Documents) : Nat :=
  let start := contract.bindingAgreement.start
  max (withdrawalFormEnd holidays start documents) (informationEnd holidays start documents)

/-- Art. 6(3)-(4): supplying one item cannot cut short the protection due for the other. -/
theorem both_document_periods_protected (holidays : List Date) (contract : Arrangement)
    (documents : Documents) :
    withdrawalFormEnd holidays contract.bindingAgreement.start documents ≤
      withdrawalEnd holidays contract documents ∧
    informationEnd holidays contract.bindingAgreement.start documents ≤
      withdrawalEnd holidays contract documents :=
  ⟨Nat.le_max_left _ _, Nat.le_max_right _ _⟩

/-- Art. 6(1)-(4): when both compliant documents have arrived by the start date, the
consumer has precisely the ordinary 14-calendar-day period. -/
theorem complete_documents_give_ordinary_period (holidays : List Date) (contract : Arrangement)
    (form info : Date) (formReady : form ≤ contract.bindingAgreement.start)
    (infoReady : info ≤ contract.bindingAgreement.start) :
    withdrawalEnd holidays contract ⟨some form, some info⟩ =
      periodEnd holidays contract.bindingAgreement.start (.days 14) := by
  simp [withdrawalEnd, withdrawalFormEnd, informationEnd, documentEnd, formReady, infoReady]

/-- Art. 6(5): even if the exchange copy is delivered later, the two contracts offered
together at the same time share the clock based on the timeshare agreement. -/
theorem shared_period_uses_timeshare_dates (holidays : List Date)
    (timeshareDates exchangeDates : ContractDates) (documents : Documents) :
    withdrawalEnd holidays (.timeshareWithExchange timeshareDates exchangeDates) documents =
      withdrawalEnd holidays (.independent .timeshare timeshareDates) documents := rfl

/-- Art. 7: an actual communication of the decision to withdraw, addressed to the trader.
Paper and other durable media both qualify, with or without the optional Annex V form. -/
structure WithdrawalNotice where
  sent : Date
  onPaperOrOtherDurableMedium : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2) and Art. 7: withdrawal from a concluded or binding preliminary agreement is
effective when the decision is dispatched on a qualifying medium before the end of the last
day. A later receipt by the trader does not defeat it. -/
def timelyWithdrawal (holidays : List Date) (contract : Arrangement) (documents : Documents)
    (notice : WithdrawalNotice) : Bool :=
  notice.onPaperOrOtherDurableMedium &&
    decide (contract.bindingAgreement.concluded ≤ notice.sent) &&
    decide (notice.sent.toDays ≤ withdrawalEnd holidays contract documents)

/-- Art. 8(1),(2): effects on the obligations under the withdrawn contract.
All monetary values are in cents. -/
structure WithdrawalEffects where
  partiesMustPerform : Bool
  consumerWithdrawalCost : Nat
  liabilityForPriorServices : Nat
  deriving DecidableEq, Repr

/-- Art. 8(1),(2): valid exercise discharges both parties. The consumer owes neither costs
nor the value of services already performed. Without valid exercise this function assigns
no effects under this article. -/
def withdrawalEffects (holidays : List Date) (contract : Arrangement) (documents : Documents)
    (notice : WithdrawalNotice) : Option WithdrawalEffects :=
  if timelyWithdrawal holidays contract documents notice then some ⟨false, 0, 0⟩ else none

/-- Art. 9(1),(2): whether this article prohibits the proposed consideration from the
consumer to the trader or any third party, including a guarantee, reservation of funds or
express acknowledgment of debt. For resale, the input states whether the actual sale has
already taken place or the resale contract has otherwise terminated *at the time of the
proposed payment*. The result concerns this prohibition alone. -/
def advancePaymentProhibited (holidays : List Date) (contract : Arrangement) (documents : Documents)
    (proposedOn : Date) (resaleSoldOrTerminated : Bool) : Bool :=
  match contract with
  | .independent .resale _ => !resaleSoldOrTerminated
  | _ => decide (proposedOn.toDays ≤ withdrawalEnd holidays contract documents)

/-- Art. 9(2): a resale intermediary still cannot take consideration after the cooling-off
period if neither the actual sale nor other termination has occurred. -/
theorem unsold_active_resale_protects_on_any_date (holidays : List Date) (dates : ContractDates)
    (documents : Documents) (proposedOn : Date) :
    advancePaymentProhibited holidays (.independent .resale dates) documents proposedOn false =
      true := rfl

/-- Art. 10(2): for a long-term holiday product, receiving the request for the second
or any later instalment opens a 14-calendar-day opportunity to give the trader notice
terminating without penalty. Instalments are numbered from one. The notice date is the date
notice is given to the trader; this provision does not import the Art. 7 dispatch rule.
Other national grounds of termination are outside this predicate. -/
def mayTerminateWithoutPenalty (holidays : List Date) (kind : ContractKind) (instalmentNumber : Nat)
    (requestReceived noticeGiven : Date) : Bool :=
  kind == .longTermHolidayProduct && decide (2 ≤ instalmentNumber) &&
    decide (requestReceived ≤ noticeGiven) &&
    decide (noticeGiven.toDays ≤ periodEnd holidays requestReceived (.days 14))

/-! ### Art. 18 of 32008L0122: repeal -/

/-- Art. 18 of 32008L0122: Directive 94/47/EC is repealed. -/
def art18Repealed : String := "Directive 94/47/EC"

/-- Art. 18 of 32008L0122: references to the repealed act are read as references to this act, in
    accordance with the correlation table in Annex VI. -/
def art18CorrelationAnnex : String := "Annex VI"

end EuLaw.Consumer.Timeshare

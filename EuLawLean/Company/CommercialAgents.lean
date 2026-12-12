import EuLawLean.Time.Calendar

/-!
# Self-employed commercial agents: Directive 86/653/EEC

Source: Council Directive 86/653/EEC of 18 December 1986 on the coordination of the laws of the
Member States relating to self-employed commercial agents, OJ L 382, 31.12.1986, p. 17,
ELI <http://data.europa.eu/eli/dir/1986/653/oj>, text retrieved from CELLAR (CELEX 31986L0653).

## Version used

The original text (CELEX 31986L0653). CELLAR records no amending act and no corrigendum, so the
original text is the text in force. All 23 articles are in force; none is deleted.

## Case law

* C-381/98 Ingmar (9 November 2000), operative part read on CELLAR: Arts. 17 and 18 must be
  applied where the commercial agent carried on his activity in a Member State, even though the
  principal is established in a non-member country and the contract chooses that country's law
  (`indemnityRulesApply`).

## Checked figures and rules

* Art. 1(2), (3): a commercial agent is a self-employed intermediary with continuing authority
  to negotiate (or negotiate and conclude) the sale or purchase of goods for a principal;
  company officers, partners and insolvency practitioners are not commercial agents.
* Art. 2: unpaid agents, agents on commodity exchanges or markets and the Crown Agents are
  outside; Art. 2(2) lets a Member State exclude agents whose activity is secondary.
* Arts. 3 to 5: the mutual duties of good faith; no derogation (Art. 5).
* Art. 6: agreed remuneration, else the customary one, else reasonable remuneration; the
  variable part is commission (Art. 6(2)); Arts. 7 to 12 apply only to commission (Art. 6(3)).
* Art. 7: commission on transactions during the contract (own action, repeat customer, area or
  group of customers, with the Member State choosing "entrusted" or "exclusive").
* Arts. 8 and 9: commission after termination, and its priority over the successor's claim.
* Art. 10: when commission falls due (Art. 10(1), at the latest Art. 10(2)); payment not later
  than the last day of the month following the quarter in which it fell due (Art. 10(3)).
* Art. 11: extinction only if the contract will not be executed for a reason for which the
  principal is not to blame; refund of commission already received.
* Art. 12: statement of commission by the same deadline as payment; information right.
* Art. 13: written document on request, not waivable; optional validity only in writing.
* Art. 14: a fixed-term contract still performed after expiry becomes indefinite.
* Art. 15: notice of one, two and three months in the first, second and third and later years;
  optional four, five and six months in the fourth, fifth and sixth and later years; no
  shorter agreed periods; principal's agreed period not shorter than the agent's; end of a
  calendar month unless otherwise agreed; the earlier fixed term counts (Art. 15(6)).
* Art. 16: immediate termination under national law for default or exceptional circumstances.
* Art. 17: indemnity (cap: one year's average annual remuneration over the preceding five years,
  or over the shorter duration of the contract) or compensation; death of the agent; claim
  notified within one year of termination.
* Art. 18: no indemnity or compensation after termination for the agent's default, after
  termination by the agent (unless justified by the principal or by age, infirmity or illness),
  or after an agreed assignment.
* Art. 19: no derogation from Arts. 17 and 18 to the agent's detriment before the contract
  expires.
* Art. 20: restraint of trade valid only in writing, within the agency's area, customers and
  goods, and for at most two years after termination.
* Art. 21: no duty of disclosure contrary to public policy.
* Art. 22: transposition before 1 January 1990 (Ireland and the United Kingdom 1 January 1994;
  Italy 1 January 1993 for the obligations of Art. 17); contracts in operation by
  1 January 1994 at the latest.

## Assumptions

* Art. 15(2): "the second year commenced" is read with completed years: with `c` completed
  years of the contract, notice is `min (c + 1) 3` months (and `min (c + 1) 6` under the
  Art. 15(3) option). The year is fixed at the date notice is given; the Directive does not
  say whether the date of notice or the date of expiry counts.
* Art. 15(3): the two options (longer periods; prohibiting shorter agreed periods) are separate.
  The one-two-three month floor of Art. 15(2) is always mandatory. An agreed period below the
  applicable floor is void and the statutory period applies instead.
* Art. 15(5): the notice period runs `addMonths n` from the date notice is given and is then
  extended to the last day of that calendar month. Reg 1182/71 is not applied: the Directive
  addresses private parties through national law.
* Arts. 10(3) and 12(1): "quarter" is read as a calendar quarter; the deadline is therefore
  30 April, 31 July, 31 October or 31 January.
* Art. 10(1), (2): the events are given as day numbers (`Date.toDays`); absent agreement, the
  commission falls due on the earliest event of Art. 10(1) that has occurred, and in any case
  on the Art. 10(2) date. Art. 10(1) is a default (Art. 10(4) protects only paragraphs 2 and 3).
* Art. 17(2)(b): the cap is computed from monthly remuneration (all remuneration, not only
  commission) of at most the last 60 months: average monthly amount times 12, rounded down to
  the cent; with no month of history the cap is 0.
* Art. 17(5): "within one year following termination" is read as up to and including the same
  calendar date one year later (`addMonths 12`).
* Art. 18: expiry of a fixed term (not converted under Art. 14) is a termination that does not
  exclude the indemnity; Art. 18 lists no such exclusion.
* Art. 20(2): "valid only if and to the extent" is read as validating the clause for the part
  within the agency's area, customers and goods; the input `withinAgencyScope` says whether
  the part relied on is within that scope.
* Art. 20(3): a clause agreed for more than two years is read as cut down to 24 months, not
  void.
* Art. 22(1): the general and Italian deadlines are "before" a date (strict); the contracts in
  operation rule is read as a latest date: national rules apply to them from
  1 January 1994 at the latest.
* Qualitative standards ("dutifully and in good faith", "reasonable period", "equitable",
  "mainly attributable", "substantial benefits") are Boolean inputs.

## Not modelled

Art. 17(6) (Commission report: the date of notification of the Directive is not in the text)
and Art. 23 (addressees).
-/

namespace EuLaw.Company.CommercialAgents

open EuLaw.Time

/-- Amounts in euro cents (Art. 17(2)(b) indemnity). -/
abbrev Cents := Nat

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 1(3): persons who are never commercial agents. -/
inductive Role where
  /-- Art. 1(3), first indent: an officer empowered to bind a company or association. -/
  | officer
  /-- Art. 1(3), second indent: a partner authorised to bind his partners. -/
  | partner
  /-- Art. 1(3), third indent: a receiver, receiver and manager, liquidator or trustee in
  bankruptcy. -/
  | insolvencyPractitioner
  /-- None of the roles of Art. 1(3). -/
  | none
  deriving DecidableEq, Repr

/-- Art. 1(2) and Art. 2: facts about an intermediary. -/
structure Intermediary where
  /-- Art. 1(2): self-employed. -/
  selfEmployed : Bool
  /-- Art. 1(2): continuing authority (not a one-off mandate). -/
  continuingAuthority : Bool
  /-- Art. 1(2): authority to negotiate, or negotiate and conclude, sales or purchases of goods
  on behalf of the principal. -/
  negotiatesGoods : Bool
  /-- Art. 1(3): role excluded from the definition. -/
  role : Role
  /-- Art. 2(1), first indent: the activities are unpaid. -/
  unpaid : Bool
  /-- Art. 2(1), second indent: the agent operates on commodity exchanges or the commodity
  market. -/
  commodityExchange : Bool
  /-- Art. 2(1), third indent: the Crown Agents for Overseas Governments and Administrations or a
  subsidiary. -/
  crownAgents : Bool
  /-- Art. 2(2): the activity as commercial agent is secondary under national law. -/
  secondary : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2): the possibility each Member State must choose. -/
inductive AreaRule where
  /-- Art. 7(2), first indent: the agent is entrusted with an area or group of customers. -/
  | entrusted
  /-- Art. 7(2), second indent: the agent has an exclusive right to the area or group. -/
  | exclusive
  deriving DecidableEq, Repr

/-- Art. 17(1): the scheme chosen by the Member State. -/
inductive Scheme where
  /-- Art. 17(2): indemnity. -/
  | indemnity
  /-- Art. 17(3): compensation for damage. -/
  | compensation
  deriving DecidableEq, Repr

/-- National options left by Arts. 2(2), 7(2), 13(2), 15(3) and 17(1). -/
structure NationalOptions where
  /-- Art. 2(2): agents with a secondary activity are excluded. -/
  excludeSecondary : Bool
  /-- Art. 7(2): the area or customer group rule chosen. -/
  areaRule : AreaRule
  /-- Art. 13(2): an agency contract is valid only if evidenced in writing. -/
  writingRequired : Bool
  /-- Art. 15(3), first sentence: four, five and six months in the fourth, fifth and sixth and
  later years. -/
  longerNotice : Bool
  /-- Art. 15(3), second sentence: the parties may not agree to shorter periods than the
  longer ones. -/
  longerNoticeMandatory : Bool
  /-- Art. 17(1): indemnity or compensation. -/
  scheme : Scheme
  deriving DecidableEq, Repr

/-- Art. 1(2) and (3): the person is a commercial agent within the meaning of the Directive. -/
def isCommercialAgent (i : Intermediary) : Bool :=
  i.selfEmployed && i.continuingAuthority && i.negotiatesGoods && i.role == .none

/-- Art. 2(1) and (2): the person is excluded from the Directive. -/
def excluded (o : NationalOptions) (i : Intermediary) : Bool :=
  i.unpaid || i.commodityExchange || i.crownAgents || (o.excludeSecondary && i.secondary)

/-- Arts. 1 and 2: the Directive applies to the relation. -/
def applies (o : NationalOptions) (i : Intermediary) : Bool :=
  isCommercialAgent i && !excluded o i

/-- Arts. 1 and 2: an excluded role (Art. 1(3)) takes the person outside the Directive. -/
theorem not_applies_of_role (o : NationalOptions) (i : Intermediary) (h : i.role ≠ .none) :
    applies o i = false := by
  have : (i.role == Role.none) = false := by
    cases hr : i.role <;> simp_all
  simp [applies, isCommercialAgent, this]

/-- Art. 2(1): an unpaid agent is always outside the Directive. -/
theorem not_applies_of_unpaid (o : NationalOptions) (i : Intermediary) (h : i.unpaid = true) :
    applies o i = false := by
  simp [applies, excluded, h]

/-- Arts. 17 and 18 as read in C-381/98 Ingmar: they apply where the agent carried on his
activity in a Member State, whatever the principal's seat and the chosen law. -/
def indemnityRulesApply (activityInMemberState _principalInThirdCountry
    _thirdCountryLawChosen : Bool) : Bool :=
  activityInMemberState

/-! ## Rights and obligations (Arts. 3 to 5) -/

/-- Art. 3(2): the agent's specific duties (Art. 3(1): good faith in general). -/
inductive AgentDuty where
  /-- Art. 3(2)(a): proper efforts to negotiate and conclude. -/
  | properEfforts
  /-- Art. 3(2)(b): communicate all necessary information. -/
  | communicateInformation
  /-- Art. 3(2)(c): comply with reasonable instructions. -/
  | followReasonableInstructions
  deriving DecidableEq, Repr

/-- Art. 4(2) and (3): the principal's specific duties (Art. 4(1): good faith in general). -/
inductive PrincipalDuty where
  /-- Art. 4(2)(a): provide the necessary documentation on the goods. -/
  | documentation
  /-- Art. 4(2)(b): obtain the necessary information. -/
  | information
  /-- Art. 4(2)(b): warn within a reasonable period of a significantly lower volume. -/
  | warnLowerVolume
  /-- Art. 4(3): inform of acceptance, refusal or non-execution of a procured transaction. -/
  | informOfOutcome
  deriving DecidableEq, Repr

/-- Art. 3: the agent complied when he acted in good faith and met every specific duty. -/
def agentComplied (goodFaith : Bool) (met : AgentDuty → Bool) : Bool :=
  goodFaith && met .properEfforts && met .communicateInformation &&
    met .followReasonableInstructions

/-- Art. 4: the principal complied when he acted in good faith and met every specific duty. -/
def principalComplied (goodFaith : Bool) (met : PrincipalDuty → Bool) : Bool :=
  goodFaith && met .documentation && met .information && met .warnLowerVolume &&
    met .informOfOutcome

/-- Art. 5: the parties may not derogate from Arts. 3 and 4: a derogating clause is void. -/
def derogationFromDutiesValid (_inFavourOfAgent : Bool) : Bool := false

/-! ## Remuneration (Arts. 6 to 12) -/

/-- Art. 6(1): the source of the agent's remuneration. -/
inductive RemunerationSource where
  /-- Art. 6(1): as agreed between the parties (subject to mandatory national rules). -/
  | agreed
  /-- Art. 6(1), first sentence: customary for the goods at the place of activity. -/
  | customary
  /-- Art. 6(1), second sentence: reasonable remuneration. -/
  | reasonable
  deriving DecidableEq, Repr

/-- Art. 6(1): agreement first, then custom, then reasonable remuneration. -/
def remunerationSource (agreed customExists : Bool) : RemunerationSource :=
  if agreed then .agreed else if customExists then .customary else .reasonable

/-- Art. 6(2): remuneration varying with the number or value of transactions is commission. -/
def isCommission (variesWithTransactions : Bool) : Bool := variesWithTransactions

/-- Art. 6(3): Arts. 7 to 12 apply only if the agent is paid wholly or partly by commission. -/
def commissionRulesApply (paidPartlyByCommission : Bool) : Bool := paidPartlyByCommission

/-- Art. 7: a transaction concluded during the period of the contract. -/
structure Transaction where
  /-- Art. 7(1): concluded during the period covered by the agency contract. -/
  duringContract : Bool
  /-- Art. 7(1)(a): concluded as a result of the agent's action. -/
  agentsAction : Bool
  /-- Art. 7(1)(b): with a third party previously acquired by the agent for transactions of
  the same kind. -/
  repeatCustomer : Bool
  /-- Art. 7(2): the customer belongs to the agent's area or group of customers. -/
  customerInArea : Bool
  /-- Art. 7(2), first indent: the agent is entrusted with that area or group. -/
  entrusted : Bool
  /-- Art. 7(2), second indent: the agent has an exclusive right to that area or group. -/
  exclusive : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2): the area or customer group entitlement under the national choice. -/
def areaEntitled (r : AreaRule) (t : Transaction) : Bool :=
  t.customerInArea && match r with
    | .entrusted => t.entrusted
    | .exclusive => t.exclusive

/-- Art. 7(1) and (2): commission on a transaction concluded during the contract. -/
def commissionDuring (r : AreaRule) (t : Transaction) : Bool :=
  t.duringContract && (t.agentsAction || t.repeatCustomer || areaEntitled r t)

/-- Art. 7(2): where the agent is exclusive and also entrusted, the national choice makes no
difference. -/
theorem areaEntitled_choice_irrelevant (t : Transaction) (h1 : t.entrusted = true)
    (h2 : t.exclusive = true) : areaEntitled .entrusted t = areaEntitled .exclusive t := by
  simp [areaEntitled, h1, h2]

/-- Art. 8: a transaction concluded after the contract terminated. -/
structure LateTransaction where
  /-- Art. 8(a): mainly attributable to the agent's efforts during the contract. -/
  mainlyAttributable : Bool
  /-- Art. 8(a): entered into within a reasonable period after termination. -/
  withinReasonablePeriod : Bool
  /-- Art. 8(b): the third party's order reached the principal or the agent before
  termination. -/
  orderBeforeTermination : Bool
  /-- Art. 8(b): the conditions of Art. 7 are met. -/
  art7Conditions : Bool
  deriving DecidableEq, Repr

/-- Art. 8: commission on a transaction concluded after termination. -/
def commissionAfter (t : LateTransaction) : Bool :=
  (t.mainlyAttributable && t.withinReasonablePeriod) ||
    (t.orderBeforeTermination && t.art7Conditions)

/-- Art. 9: the successor agent's right to Art. 7 commission; he has none if the previous
agent is entitled under Art. 8, unless sharing is equitable. -/
def successorEntitled (art7 previousEntitled equitableToShare : Bool) : Bool :=
  art7 && (!previousEntitled || equitableToShare)

/-- Art. 9: if the predecessor takes the commission under Art. 8 and sharing is not equitable,
the successor gets nothing. -/
theorem successor_excluded (art7 : Bool) :
    successorEntitled art7 true false = false := by
  cases art7 <;> rfl

/-- Helper for Art. 10(1): the earlier of an optional event and a day. -/
def minOpt : Option Nat → Nat → Nat
  | some a, n => min a n
  | none, n => n

/-- Helper for Art. 10(2): `minOpt` never exceeds its bound. -/
theorem minOpt_le (x : Option Nat) (n : Nat) : minOpt x n ≤ n := by
  cases x <;> simp [minOpt]; omega

/-- Art. 10(1) and (2): the events on which commission falls due, as day numbers. -/
structure DueEvents where
  /-- Art. 10(1)(a): the principal executed the transaction. -/
  principalExecuted : Option Nat
  /-- Art. 10(1)(b): the principal should have executed it under his agreement with the third
  party. -/
  principalShould : Option Nat
  /-- Art. 10(1)(c): the third party executed the transaction. -/
  thirdPartyExecuted : Option Nat
  /-- Art. 10(2): the day the third party executed his part, or should have done so had the
  principal executed his. -/
  latest : Nat
  deriving DecidableEq, Repr

/-- Art. 10(1) and (2): the day commission falls due absent agreement (Art. 10(1) is a default
rule; only the Art. 10(2) latest day is mandatory, Art. 10(4)). -/
def dueDay (e : DueEvents) : Nat :=
  minOpt e.principalExecuted (minOpt e.principalShould (minOpt e.thirdPartyExecuted e.latest))

/-- Art. 10(2): commission is due at the latest on the Art. 10(2) day. -/
theorem dueDay_le_latest (e : DueEvents) : dueDay e ≤ e.latest := by
  unfold dueDay
  have h1 := minOpt_le e.thirdPartyExecuted e.latest
  have h2 := minOpt_le e.principalShould (minOpt e.thirdPartyExecuted e.latest)
  have h3 := minOpt_le e.principalExecuted
    (minOpt e.principalShould (minOpt e.thirdPartyExecuted e.latest))
  omega

/-- Arts. 10(3) and 12(1): the last day of the month following the calendar quarter of `d`. -/
def quarterDeadline (d : Date) : Date :=
  if d.month ≤ 3 then ⟨d.year, 4, 30⟩
  else if d.month ≤ 6 then ⟨d.year, 7, 31⟩
  else if d.month ≤ 9 then ⟨d.year, 10, 31⟩
  else ⟨d.year + 1, 1, 31⟩

/-- Art. 10(3): payment deadline for commission that fell due on `due`. -/
def paymentDeadline (due : Date) : Date := quarterDeadline due

/-- Art. 12(1): deadline for the statement of commission that fell due on `due`. -/
def statementDeadline (due : Date) : Date := quarterDeadline due

/-- Arts. 10(3) and 12(1): the statement and the payment share one deadline. -/
theorem statement_eq_payment (d : Date) : statementDeadline d = paymentDeadline d := rfl

/-- Arts. 10(3) and 12(1): the deadline is an existing date. -/
theorem quarterDeadline_valid {d : Date} (hd : d.Valid) : (quarterDeadline d).Valid := by
  obtain ⟨h1, _, _, _, _⟩ := hd
  unfold quarterDeadline
  by_cases a : d.month ≤ 3
  · simp only [a, ite_true]; simp [Date.Valid, daysInMonth]; omega
  · by_cases b : d.month ≤ 6
    · simp only [a, b, ite_true, ite_false]; simp [Date.Valid, daysInMonth]; omega
    · by_cases c : d.month ≤ 9
      · simp only [a, b, c, ite_true, ite_false]; simp [Date.Valid, daysInMonth]; omega
      · simp only [a, b, c, ite_false]; simp [Date.Valid, daysInMonth]

/-- Arts. 10(3) and 12(1): the deadline falls strictly after the day commission fell due. -/
theorem due_lt_quarterDeadline {d : Date} (hd : d.Valid) : d < quarterDeadline d := by
  have hv := quarterDeadline_valid hd
  show d.toDays < (quarterDeadline d).toDays
  apply Date.toDays_lt_of_key_lt hd hv
  obtain ⟨_, _, h3, _, h5⟩ := hd
  have h6 := daysInMonth_le d.year d.month
  unfold quarterDeadline
  by_cases a : d.month ≤ 3
  · simp only [a, ite_true, Date.key]; omega
  · by_cases b : d.month ≤ 6
    · simp only [a, b, ite_true, ite_false, Date.key]; omega
    · by_cases c : d.month ≤ 9
      · simp only [a, b, c, ite_true, ite_false, Date.key]; omega
      · simp only [a, b, c, ite_false, Date.key]; omega

/-- Art. 10(4): an agreement that sets a later deadline than Art. 10(2) or (3) is void
(derogation to the agent's detriment); an earlier one is allowed. -/
def agreedPaymentDayValid (statutory agreed : Nat) : Bool := agreed ≤ statutory

/-- Art. 11(1): the right to commission is extinguished only if the contract will not be
executed and the principal is not to blame. -/
def extinguished (willNotBeExecuted principalToBlame : Bool) : Bool :=
  willNotBeExecuted && !principalToBlame

/-- Art. 11(2): commission already received that must be refunded. -/
def refund (willNotBeExecuted principalToBlame : Bool) (received : Cents) : Cents :=
  if extinguished willNotBeExecuted principalToBlame then received else 0

/-- Art. 11(1): non-execution for which the principal is to blame never extinguishes the
right. -/
theorem not_extinguished_of_blame (w : Bool) : extinguished w true = false := by
  cases w <;> rfl

/-- Art. 12(2): the agent may demand the information, including book extracts, available to the
principal and needed to check the commission; Art. 21: not where disclosure would be contrary
to public policy. -/
def mustDisclose (available neededToCheck contraryToPublicPolicy : Bool) : Bool :=
  available && neededToCheck && !contraryToPublicPolicy

/-- Arts. 10(4), 11(3) and 12(3): a derogation from those rules is void only if it is to the
agent's detriment. -/
def commissionDerogationValid (toAgentsDetriment : Bool) : Bool := !toAgentsDetriment

/-! ## Conclusion and termination (Arts. 13 to 16) -/

/-- Art. 13(1): each party may obtain a signed written document of the terms on request; the
right cannot be waived. Returns whether a document must be supplied. -/
def writtenTermsDue (requested _waived : Bool) : Bool := requested

/-- Art. 13(2): the contract is valid, given the national option requiring writing. -/
def contractValid (o : NationalOptions) (evidencedInWriting : Bool) : Bool :=
  !o.writingRequired || evidencedInWriting

/-- Art. 14: the term of an agency contract. -/
inductive Term where
  /-- A fixed period ending on the given date. -/
  | fixed (expiry : Date)
  /-- An indefinite period. -/
  | indefinite
  deriving DecidableEq, Repr

/-- Art. 14: a fixed-term contract still performed by both parties after expiry becomes
indefinite. -/
def termAfter (t : Term) (performedByBothAfterExpiry : Bool) : Term :=
  match t with
  | .fixed e => if performedByBothAfterExpiry then .indefinite else .fixed e
  | .indefinite => .indefinite

/-- Art. 14: an indefinite contract stays indefinite. -/
theorem termAfter_indefinite (b : Bool) : termAfter .indefinite b = .indefinite := rfl

/-- Art. 15(2) and (6): completed years of the contract from `start` (the start of any earlier
fixed term, Art. 15(6)) to `d`. -/
def completedYears (start d : Date) : Nat :=
  if start.month * 100 + start.day ≤ d.month * 100 + d.day then d.year - start.year
  else d.year - start.year - 1

/-- Art. 15(2): minimum notice in months after `c` completed years: one month in the first
year, two in the second, three in the third and later years. -/
def baseNotice (c : Nat) : Nat := min (c + 1) 3

/-- Art. 15(2) and (3): statutory notice in months after `c` completed years, with the
optional four, five and six months. -/
def statutoryNotice (o : NationalOptions) (c : Nat) : Nat :=
  if o.longerNotice then min (c + 1) 6 else baseNotice c

/-- Art. 15(2) and (3): the shortest period the parties may agree. -/
def noticeFloor (o : NationalOptions) (c : Nat) : Nat :=
  if o.longerNotice && o.longerNoticeMandatory then statutoryNotice o c else baseNotice c

/-- Art. 15(2) and (3): the notice to be observed, given an optional agreed period; an agreed
period below the floor is void and the statutory period applies. -/
def effectiveNotice (o : NationalOptions) (c : Nat) (agreed : Option Nat) : Nat :=
  match agreed with
  | some a => if noticeFloor o c ≤ a then a else statutoryNotice o c
  | none => statutoryNotice o c

/-- Art. 15(4): where the parties agreed longer periods than the statutory ones, the
principal's period must not be shorter than the agent's. -/
def art15_4Compliant (o : NationalOptions) (c agentPeriod principalPeriod : Nat) : Bool :=
  if statutoryNotice o c < agentPeriod || statutoryNotice o c < principalPeriod then
    agentPeriod ≤ principalPeriod
  else true

/-- Art. 15(2): notice is monotone in years served. -/
theorem baseNotice_mono {c₁ c₂ : Nat} (h : c₁ ≤ c₂) : baseNotice c₁ ≤ baseNotice c₂ := by
  unfold baseNotice; omega

/-- Art. 15(2) and (3): statutory notice is monotone in years served. -/
theorem statutoryNotice_mono (o : NationalOptions) {c₁ c₂ : Nat} (h : c₁ ≤ c₂) :
    statutoryNotice o c₁ ≤ statutoryNotice o c₂ := by
  unfold statutoryNotice baseNotice; split <;> omega

/-- Art. 15(2) and (3): notice is between one and six months. -/
theorem statutoryNotice_bounds (o : NationalOptions) (c : Nat) :
    1 ≤ statutoryNotice o c ∧ statutoryNotice o c ≤ 6 := by
  unfold statutoryNotice baseNotice; split <;> omega

/-- Art. 15(3): the optional periods never go below Art. 15(2). -/
theorem baseNotice_le_statutory (o : NationalOptions) (c : Nat) :
    baseNotice c ≤ statutoryNotice o c := by
  unfold statutoryNotice baseNotice; split <;> omega

/-- Art. 15(2): the effective notice is never below the one-two-three month floor. -/
theorem baseNotice_le_effective (o : NationalOptions) (c : Nat) (a : Option Nat) :
    baseNotice c ≤ effectiveNotice o c a := by
  have h1 := baseNotice_le_statutory o c
  have h2 : baseNotice c ≤ noticeFloor o c := by
    unfold noticeFloor; split
    · exact h1
    · exact Nat.le_refl _
  unfold effectiveNotice
  cases a with
  | none => exact h1
  | some a =>
    show baseNotice c ≤ (if noticeFloor o c ≤ a then a else statutoryNotice o c)
    split <;> omega

/-- Art. 15(2): counterexample: notice is monotone but not strictly; it stays at three
months from the third year on without the Art. 15(3) option. -/
theorem baseNotice_plateau : baseNotice 2 = baseNotice 5 := rfl

/-- Art. 15(5): the last day of the month of `d`. -/
def endOfMonth (d : Date) : Date := ⟨d.year, d.month, daysInMonth d.year d.month⟩

/-- Art. 15(5): the date the notice period expires, from the date notice is given; it ends at
the end of a calendar month unless the parties agreed otherwise. -/
def noticeExpiry (noticeDay : Date) (months : Nat) (otherwiseAgreed : Bool) : Date :=
  if otherwiseAgreed then noticeDay.addMonths months else endOfMonth (noticeDay.addMonths months)

/-- Art. 15(5): the notice period never expires before notice is given. -/
theorem given_le_noticeExpiry {g : Date} (hg : g.Valid) (n : Nat) (b : Bool) :
    g ≤ noticeExpiry g n b := by
  have hv := Date.addMonths_valid hg n
  have hk := Date.key_le_addMonths hg n
  show g.toDays ≤ (noticeExpiry g n b).toDays
  unfold noticeExpiry
  cases b with
  | true => exact Date.toDays_le_addMonths hg n
  | false =>
    simp only [Bool.false_eq_true, ite_false]
    obtain ⟨v1, v2, v3, v4, v5⟩ := hv
    have he : (endOfMonth (g.addMonths n)).Valid := by
      exact ⟨v1, v2, v3, Nat.le_trans v4 v5, Nat.le_refl _⟩
    apply Date.toDays_le_of_key_le hg he
    simp only [endOfMonth, Date.key] at hk ⊢
    omega

/-- Art. 16: immediate termination is available where national law provides it for one of the
Art. 16 grounds. -/
def immediateTermination (nationalLawProvides failureToPerform exceptionalCircumstances : Bool) :
    Bool :=
  nationalLawProvides && (failureToPerform || exceptionalCircumstances)

/-! ## Indemnity or compensation (Arts. 17 to 19) -/

/-- Helper for Art. 17(2)(b): the reference period, at most the last 60 months (most recent
first). -/
def referenceMonths (history : List Cents) : List Cents := history.take 60

/-- Helper for Art. 17(2)(b): the sum of a list of amounts. -/
def total (l : List Cents) : Cents := l.foldl (· + ·) 0

/-- Art. 17(2)(b): the cap, one year's average annual remuneration over the preceding five
years, or over the contract's shorter duration; `history` is monthly remuneration, most recent
month first. -/
def indemnityCap (history : List Cents) : Cents :=
  let r := referenceMonths history
  if r.length = 0 then 0 else total r * 12 / r.length

/-- Art. 17(2)(a): the conditions for an indemnity. -/
structure IndemnityFacts where
  /-- Art. 17(2)(a), first indent: new customers or significantly increased business. -/
  newCustomersOrIncrease : Bool
  /-- Art. 17(2)(a), first indent: the principal continues to derive substantial benefits. -/
  principalBenefits : Bool
  /-- Art. 17(2)(a), second indent: payment is equitable in all the circumstances (including,
  where the Member State so provides, a restraint of trade clause under Art. 20). -/
  equitable : Bool
  /-- Art. 17(2)(a): the equitable amount found by the court, before the cap. -/
  equitableAmount : Cents
  /-- Monthly remuneration, most recent month first (Art. 17(2)(b)). -/
  history : List Cents
  deriving DecidableEq, Repr

/-- Art. 17(2)(a) and (b): the indemnity, capped. -/
def indemnity (f : IndemnityFacts) : Cents :=
  if f.newCustomersOrIncrease && f.principalBenefits && f.equitable then
    min f.equitableAmount (indemnityCap f.history)
  else 0

/-- Art. 17(2)(b): the indemnity never exceeds the cap. -/
theorem indemnity_le_cap (f : IndemnityFacts) : indemnity f ≤ indemnityCap f.history := by
  unfold indemnity; split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

/-- Art. 17(1) and (2)(b): the cap applies only where the Member State chose the indemnity
scheme; under the compensation scheme of Art. 17(3) the Directive sets no ceiling. -/
def capUnderScheme (o : NationalOptions) (history : List Cents) : Option Cents :=
  match o.scheme with
  | .indemnity => some (indemnityCap history)
  | .compensation => none

/-- Art. 7(1) and (2): commission during the contract under the Member State's Art. 7(2)
choice. -/
def commissionDuringIn (o : NationalOptions) (t : Transaction) : Bool :=
  commissionDuring o.areaRule t

/-- Art. 17(2)(c): damages come in addition to the indemnity. -/
def indemnityPlusDamages (f : IndemnityFacts) (damages : Cents) : Cents := indemnity f + damages

/-- Art. 17(3): the circumstances in which damage is deemed to occur. -/
def compensationDeemed (lostCommissionWhilePrincipalBenefits unamortisedCosts : Bool) : Bool :=
  lostCommissionWhilePrincipalBenefits || unamortisedCosts

/-- Art. 18: how the contract ended. -/
inductive Ending where
  /-- Art. 18(a): terminated by the principal for the agent's default justifying immediate
  termination. -/
  | principalForAgentDefault
  /-- Termination by the principal on any other ground. -/
  | principalOther
  /-- Art. 18(b): terminated by the agent, justified by circumstances attributable to the
  principal. -/
  | agentJustifiedByPrincipal
  /-- Art. 18(b): terminated by the agent on grounds of age, infirmity or illness. -/
  | agentAgeInfirmityIllness
  /-- Art. 18(b): terminated by the agent on any other ground. -/
  | agentOther
  /-- Art. 17(4): the agent's death. -/
  | agentDeath
  /-- Art. 18(c): assignment of the contract by the agent with the principal's agreement. -/
  | assignment
  /-- Expiry of a fixed term (not converted under Art. 14). -/
  | expiry
  deriving DecidableEq, Repr

/-- Art. 18: the ending excludes indemnity and compensation. -/
def art18Excludes : Ending → Bool
  | .principalForAgentDefault => true
  | .agentOther => true
  | .assignment => true
  | _ => false

/-- Art. 17(5): the agent notified his intention to claim within one year of termination. -/
def notifiedInTime (termination notified : Date) : Bool :=
  decide (notified ≤ termination.addMonths 12)

/-- Arts. 17 and 18: the agent keeps a claim (indemnity or compensation as chosen under
Art. 17(1)) after the contract ended. -/
def claimSurvives (ending : Ending) (termination notified : Date) : Bool :=
  !art18Excludes ending && notifiedInTime termination notified

/-- Art. 17(5): notice given on the day of termination is in time. -/
theorem notifiedInTime_same_day {t : Date} (ht : t.Valid) : notifiedInTime t t = true := by
  unfold notifiedInTime
  exact decide_eq_true (Date.toDays_le_addMonths ht 12)

/-- Art. 17(4): the agent's death does not exclude the claim. -/
theorem death_not_excluded : art18Excludes .agentDeath = false := rfl

/-- Art. 18(b): an agent who resigns for age, infirmity or illness keeps the claim. -/
theorem illness_not_excluded : art18Excludes .agentAgeInfirmityIllness = false := rfl

/-- Art. 19: an agreement on Arts. 17 and 18 is void if made before the contract expires and to
the agent's detriment. -/
def art19DerogationValid (beforeExpiry toAgentsDetriment : Bool) : Bool :=
  !(beforeExpiry && toAgentsDetriment)

/-! ## Restraint of trade (Art. 20) -/

/-- Art. 20(1): a restraint of trade clause. -/
structure Restraint where
  /-- Art. 20(2)(a): concluded in writing. -/
  inWriting : Bool
  /-- Art. 20(2)(b): the clause, or the part relied on, relates to the agency's area or
  customers and area, and its kind of goods; a wider clause is valid only for that part. -/
  withinAgencyScope : Bool
  /-- Art. 20(3): agreed duration in months after termination. -/
  months : Nat
  deriving DecidableEq, Repr

/-- Art. 20(2): the clause is valid at all. -/
def restraintValid (r : Restraint) : Bool := r.inWriting && r.withinAgencyScope

/-- Art. 20(3): the enforceable duration in months, at most two years. -/
def restraintMonths (r : Restraint) : Nat :=
  if restraintValid r then min r.months 24 else 0

/-- Art. 20(3): a restraint never runs more than two years. -/
theorem restraintMonths_le (r : Restraint) : restraintMonths r ≤ 24 := by
  unfold restraintMonths; split <;> omega

/-- Art. 20(2)(a): an oral restraint is unenforceable. -/
theorem restraint_oral (r : Restraint) (h : r.inWriting = false) : restraintMonths r = 0 := by
  simp [restraintMonths, restraintValid, h]

/-! ## Transposition (Art. 22) -/

/-- Art. 22(3): Member States with a special date. -/
inductive Transposer where
  /-- Art. 22(3): Ireland. -/
  | ireland
  /-- Art. 22(3): the United Kingdom (then a Member State). -/
  | unitedKingdom
  /-- Art. 22(3): Italy. -/
  | italy
  /-- Every other Member State. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 22(1) and (3): the date before which national provisions had to be in force;
`art17` selects the obligations deriving from Art. 17. -/
def transpositionDate : Transposer → (art17 : Bool) → Date
  | .ireland, _ => ⟨1994, 1, 1⟩
  | .unitedKingdom, _ => ⟨1994, 1, 1⟩
  | .italy, true => ⟨1993, 1, 1⟩
  | .italy, false => ⟨1990, 1, 1⟩
  | .other, _ => ⟨1990, 1, 1⟩

/-- Art. 22(1): national provisions entered into force in time (strictly before the date). -/
def transposedInTime (s : Transposer) (art17 : Bool) (inForce : Date) : Bool :=
  decide (inForce < transpositionDate s art17)

/-- Art. 22(1): the latest date from which national provisions apply to contracts in operation. -/
def existingContractsDate : Date := ⟨1994, 1, 1⟩

/-- Art. 22(1): the national provisions govern the contract on `asOf`, given the date they
entered into force; contracts concluded earlier are covered at the latest from 1 January 1994. -/
def nationalRulesGovern (nationalInForce concluded asOf : Date) : Bool :=
  decide (nationalInForce ≤ asOf) &&
    (decide (nationalInForce ≤ concluded) || decide (existingContractsDate ≤ asOf))

/-! ## Non-vacuity -/

/-- Arts. 1, 2, 15 and 20: a witness that the Directive applies and its bounds bite. -/
def witnessAgent : Intermediary :=
  { selfEmployed := true, continuingAuthority := true, negotiatesGoods := true, role := .none,
    unpaid := false, commodityExchange := false, crownAgents := false, secondary := false }

/-- Arts. 2(2), 7(2), 13(2), 15(3) and 17: a witness set of national options. -/
def witnessOptions : NationalOptions :=
  { excludeSecondary := true, areaRule := .entrusted, writingRequired := false,
    longerNotice := true, longerNoticeMandatory := false, scheme := .indemnity }

/-- Arts. 1, 2, 15 and 20: non-vacuity: the Directive applies to the witness agent, notice can
reach six months and a five-year restraint is cut to two years. -/
theorem nonVacuity :
    applies witnessOptions witnessAgent = true ∧ statutoryNotice witnessOptions 7 = 6 ∧
      restraintMonths ⟨true, true, 60⟩ = 24 := by
  decide

/-- Art. 17(2)(b) and (c): counterexample: the cap binds the indemnity but not indemnity plus
damages. -/
theorem damages_exceed_cap :
    ∃ f d, indemnityCap f.history < indemnityPlusDamages f d :=
  ⟨⟨true, true, true, 100, [10]⟩, 1000, by decide⟩

/-- Art. 23 of 31986L0653: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art23Addressees : List String := ["Member States"]

end EuLaw.Company.CommercialAgents

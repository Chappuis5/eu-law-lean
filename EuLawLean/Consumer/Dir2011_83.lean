import EuLawLean.Time.Reg1182_71

/-!
# Directive 2011/83/EU (Consumer Rights Directive): right of withdrawal

Right of withdrawal from distance and off-premises contracts, in the consolidated text of
27 September 2026 (as amended by Directives (EU) 2015/2302, 2019/2161, 2023/2673 and 2024/825):
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:02011L0083-20260927>.
Of these amendments, only Directive (EU) 2019/2161 touches the articles modelled here (new
Art. 9(1a) and the 30-day option in Arts. 9(2) and 10(2), new wording of Art. 16(a) and (m)).
Directive (EU) 2023/2673 adds the withdrawal function (Art. 11a), which does not change the
period.

* Art. 3(4) and recital 28: Member States may exclude small off-premises contracts. Add the
  payments for related contracts the consumer concludes at the same time. The threshold does
  not apply to distance contracts. See the [Commission guidance, section 1.8](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:52021XC1229%2804%29).
* Art. 9(1): 14 days to withdraw, save where Art. 16 applies.
* Art. 9(1a): Member States may extend the period to 30 days for contracts concluded during
  unsolicited visits to the consumer's home or commercial excursions (`thirtyDays`).
* Art. 9(2): the day from which the period runs, by type of contract.
* Art. 10(1): if the information on the right of withdrawal (Art. 6(1)(h)) was not given, the
  period expires 12 months from the end of the initial period.
* Art. 10(2): if it is given within 12 months from the day referred to in Art. 9(2), the period
  expires 14 (or 30) days after the day on which the consumer receives it.
* Art. 11(2) and Art. 11a(5): the right is exercised in time if the communication is sent before
  the period has expired.
* Art. 16: exceptions, including separate assessment of the requested work, necessary
  replacement parts and additional supplies during an urgent repair visit under point (h).

Time limits are computed with Regulation (EEC, Euratom) No 1182/71, as recital 41 requires: the
day of the event does not count, and a period ending on a Saturday, Sunday or public holiday ends
at the end of the next working day. Public holidays are those of the Member State concerned and
are a parameter.

Assumptions:
* Art. 28(2) applies the Directive to contracts concluded after 13 June 2014. The caller
  selects a contract governed by the modelled version and supplies any national Art. 3(4)
  rule applicable at conclusion. The model assesses withdrawal under the Directive.
* The "end of the initial withdrawal period" in Art. 10(1) is the end computed under
  Regulation 1182/71, after its Art. 3(4) extension, and the 12 months run from that day.
* The 12-month window of Art. 10(2) is itself a period under Regulation 1182/71.
* Information given after the contract but before the day referred to in Art. 9(2) (for example
  before delivery) cannot shorten the Art. 9 period: the period then ends at the later of the two
  ends. The text does not address this case.
* Information received after the 12-month window leaves Art. 10(1) in place.
* A communication is "sent before that period has expired" if it is sent on or before the last
  day of the period (the period expires at the end of that day).

Not modelled: the conditions for being a distance or off-premises contract (Art. 2(7), (8)) and
the scope exclusions of Art. 3(3); Art. 9(3) (performance during the period); the effects of
withdrawal (Arts. 12 to 15); the financial services rules of Arts. 16a to 16e; the derogations
that Member States may make from Art. 16(a), (b), (c) and (e) for unsolicited visits or
excursions, and the option in Art. 16, final paragraph, for paid repair services. Withdrawing
before the period starts (for example before delivery) is allowed in practice but not
represented: the deadline is all that is computed.
-/

namespace EuLaw.Consumer.Dir2011_83

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Contracts (Art. 9(2)) -/

/-- The subject of the contract, with the dates that Art. 9(2) refers to. -/
inductive Subject where
  /-- Art. 9(2)(a): service contract, concluded on the given day. -/
  | service (concludedOn : Date)
  /-- Art. 9(2)(b): sales contract, goods received by the consumer (or a third party other than
      the carrier indicated by the consumer) on the given day. -/
  | singleGood (receivedOn : Date)
  /-- Art. 9(2)(b)(i): multiple goods ordered in one order and delivered separately. -/
  | multipleGoods (firstReceivedOn : Date) (otherReceipts : List Date)
  /-- Art. 9(2)(b)(ii): a good consisting of multiple lots or pieces. -/
  | goodInLots (firstReceivedOn : Date) (otherReceipts : List Date)
  /-- Art. 9(2)(b)(iii): regular delivery of goods during a defined period: the first good. -/
  | regularDelivery (firstReceivedOn : Date)
  /-- Art. 9(2)(c): water, gas or electricity not put up for sale in a limited volume or set
      quantity, or district heating, concluded on the given day. -/
  | utilities (concludedOn : Date)
  /-- Art. 9(2)(c): digital content not supplied on a tangible medium. -/
  | digitalContent (concludedOn : Date)
  deriving Repr

/-- The latest of a first date and a list of dates. -/
def latest (first : Date) (others : List Date) : Date :=
  others.foldl (fun a b => if a.toDays < b.toDays then b else a) first

/-- Art. 9(2): the day from which the withdrawal period runs. -/
def startDay : Subject → Date
  | .service d | .utilities d | .digitalContent d => d
  | .singleGood d | .regularDelivery d => d
  | .multipleGoods first others | .goodInLots first others => latest first others

/-- Art. 6(1)(h) and Art. 10: whether and when the trader informed the consumer of the right of
    withdrawal. -/
inductive WithdrawalInfo where
  /-- Given before the contract, as Art. 6(1)(h) requires. -/
  | provided
  /-- Given late, received by the consumer on the given day. -/
  | providedLate (receivedOn : Date)
  /-- Never given. -/
  | notProvided
  deriving Repr

/-- Art. 16(h): the service or good being assessed when the consumer specifically requested
    a visit for urgent repairs or maintenance. Assess each supply separately, using the
    applicable contract dates and exceptions for that supply.
    See [Art. 16](https://eur-lex.europa.eu/eli/dir/2011/83/2026-09-27/eng#art_16). -/
inductive RepairVisitSupply where
  | requestedWork
  | necessaryReplacementPart
  | additionalService
  | otherGood
  deriving Repr

/-- Art. 16: the exceptions, with the conditions that the facts must meet. -/
inductive Exception where
  /-- (a) service fully performed; if the consumer must pay, performance began with prior
      express consent and acknowledgement of the loss of the right. -/
  | a_serviceFullyPerformed (consumerPays priorExpressConsent acknowledgement : Bool)
  /-- (b) price dependent on financial market fluctuations outside the trader's control. -/
  | b_financialMarketPrice
  /-- (c) goods made to the consumer's specifications or clearly personalised. -/
  | c_personalisedGoods
  /-- (d) goods liable to deteriorate or expire rapidly. -/
  | d_perishableGoods
  /-- (e) sealed goods unsuitable for return for health or hygiene reasons, unsealed. -/
  | e_hygieneSealBroken
  /-- (f) goods inseparably mixed with other items after delivery. -/
  | f_inseparablyMixed
  /-- (g) alcoholic beverages priced at conclusion, delivered after 30 days, market value. -/
  | g_alcoholicBeverages
  /-- Art. 16(h): the consumer specifically requested the urgent repair or maintenance visit.
      A necessary replacement part is one actually used to carry out that work. -/
  | h_urgentRepairs (supply : RepairVisitSupply := .requestedWork)
  /-- (i) sealed audio, video or software, unsealed after delivery. -/
  | i_sealedMediaUnsealed
  /-- (j) newspaper, periodical or magazine, unless a subscription. -/
  | j_newspaper (subscription : Bool)
  /-- (k) public auction. -/
  | k_publicAuction
  /-- (l) accommodation, transport of goods, car rental, catering or leisure on a specific date
      or period. -/
  | l_datedLeisureServices
  /-- (m) digital content not on a tangible medium, performance begun; if the consumer must pay,
      with (i) prior express consent, (ii) acknowledgement of the loss of the right and
      (iii) confirmation under Art. 7(2) or 8(7). -/
  | m_digitalContentStarted (consumerPays priorExpressConsent acknowledgement confirmation : Bool)
  deriving Repr

/-- Whether the conditions of the exception are met. -/
def Exception.applies : Exception → Bool
  | .a_serviceFullyPerformed pays consent ack => !pays || (consent && ack)
  | .h_urgentRepairs supply =>
    match supply with
    | .requestedWork | .necessaryReplacementPart => true
    | .additionalService | .otherGood => false
  | .j_newspaper subscription => !subscription
  | .m_digitalContentStarted pays consent ack conf => !pays || (consent && ack && conf)
  | _ => true

/-- Art. 3(4): use the smallest monetary unit of the applicable threshold for all amounts.
    For a non-euro currency, supply the legally applicable equivalent of EUR 50 in that
    unit. The model does not select a national currency conversion or exchange rate. -/
inductive PaymentUnit where
  | euroCents
  | nationalCurrency (fiftyEuroEquivalent : Nat)
  deriving Repr

/-- Art. 3(4): maximum value the Member State may choose in the given unit. -/
def PaymentUnit.maximumThreshold : PaymentUnit → Nat
  | .euroCents => 5000
  | .nationalCurrency equivalent => equivalent

/-- Art. 3(4) and recital 28: an adopted national low-value rule and the transaction
    assessed under it. A distance contract has `offPremises = false`. List only the other
    payments owed by this consumer under contracts with related subjects concluded at the
    same time. The payment for the contract being assessed is recorded separately. -/
structure LowValueAssessment where
  offPremises : Bool
  unit : PaymentUnit := .euroCents
  threshold : Nat
  withinMaximum : threshold ≤ unit.maximumThreshold
  /-- Total the consumer commits to pay under this contract, including all instalments
      over an agreed subscription term. -/
  payment : Nat
  otherSimultaneousRelatedPayments : List Nat := []
  deriving Repr

/-- Art. 3(4): the inclusive national threshold applies to the combined payment. -/
def LowValueAssessment.excludes (a : LowValueAssessment) : Bool :=
  a.offPremises && decide (a.payment + a.otherSimultaneousRelatedPayments.sum ≤ a.threshold)

/-- A distance or off-premises contract. -/
structure Contract where
  subject : Subject
  info : WithdrawalInfo := .provided
  /-- Art. 16 points invoked on the facts. -/
  exceptions : List Exception := []
  /-- Art. 9(1a): the Member State extends the period to 30 days for this contract (unsolicited
      visit to the consumer's home or commercial excursion). -/
  thirtyDays : Bool := false
  /-- Art. 3(4): `none` where the applicable law has not adopted the optional exclusion. -/
  lowValue : Option LowValueAssessment := none
  deriving Repr

/-! ## Deadline -/

/-- Art. 9(1), 9(1a), 10(2): 14 days, or 30 where Art. 9(1a) is used. -/
def periodDays (c : Contract) : Nat := if c.thirtyDays then 30 else 14

/-- Art. 9(2): last day of the initial withdrawal period. -/
def initialDeadline (hol : List Date) (c : Contract) : Nat :=
  periodEnd hol (startDay c.subject) (.days (periodDays c))

/-- Art. 10(1): last day of the period when the information was not given: 12 months from the
    end of the initial period. -/
def extendedDeadline (hol : List Date) (c : Contract) : Nat :=
  periodEnd hol (Date.ofDays (initialDeadline hol c)) (.months 12)

/-- Art. 10(2): last day on which information can be given with the effect of Art. 10(2):
    12 months from the day referred to in Art. 9(2). -/
def informationWindowEnd (hol : List Date) (c : Contract) : Nat :=
  periodEnd hol (startDay c.subject) (.months 12)

/-- Last day on which the consumer can send the withdrawal (Arts. 9 and 10). -/
def withdrawalDeadline (hol : List Date) (c : Contract) : Nat :=
  match c.info with
  | .provided => initialDeadline hol c
  | .notProvided => extendedDeadline hol c
  | .providedLate r =>
      if r.toDays ≤ informationWindowEnd hol c then
        max (initialDeadline hol c) (periodEnd hol r (.days (periodDays c)))
      else extendedDeadline hol c

/-- The deadline as a date. -/
def withdrawalDeadlineDate (hol : List Date) (c : Contract) : Date :=
  Date.ofDays (withdrawalDeadline hol c)

/-- Arts. 3(4) and 16: a scope exclusion or a withdrawal exception precludes this right. -/
def excluded (c : Contract) : Bool :=
  c.exceptions.any Exception.applies || c.lowValue.any LowValueAssessment.excludes

/-- Arts. 3(4), 9, 10, 11(2) and 16: a withdrawal sent on `notifiedOn` is in time. -/
def canWithdraw (hol : List Date) (c : Contract) (notifiedOn : Date) : Bool :=
  !excluded c && notifiedOn.toDays ≤ withdrawalDeadline hol c

/-! ## Theorems -/

theorem latest_ge_first (first : Date) (others : List Date) :
    first.toDays ≤ (latest first others).toDays := by
  unfold latest
  induction others generalizing first with
  | nil => exact Nat.le_refl _
  | cons d t ih =>
    simp only [List.foldl_cons]
    refine Nat.le_trans ?_ (ih _)
    split <;> omega

theorem latest_ge_mem (first : Date) (others : List Date) {d : Date} (hd : d ∈ others) :
    d.toDays ≤ (latest first others).toDays := by
  unfold latest
  induction others generalizing first with
  | nil => cases hd
  | cons e t ih =>
    simp only [List.foldl_cons]
    rcases List.mem_cons.mp hd with h | h
    · subst h
      have := latest_ge_first (if first.toDays < d.toDays then d else first) t
      unfold latest at this
      refine Nat.le_trans ?_ this
      split <;> omega
    · exact ih _ h

/-- Art. 9(2)(b)(i): the period for goods delivered separately never starts before the last
    good is received. -/
theorem multipleGoods_start_ge (first : Date) (others : List Date) (d : Date)
    (hd : d = first ∨ d ∈ others) :
    d.toDays ≤ (startDay (.multipleGoods first others)).toDays := by
  rcases hd with rfl | h
  · exact latest_ge_first _ _
  · exact latest_ge_mem _ _ h

/-- The initial period is at least 14 days after the day of Art. 9(2). -/
theorem initialDeadline_ge (hol : List Date) (c : Contract) :
    (startDay c.subject).toDays + 14 ≤ initialDeadline hol c := by
  have h1 := days_le_periodEnd hol (startDay c.subject) (periodDays c)
  have h2 : 14 ≤ periodDays c := by unfold periodDays; split <;> omega
  unfold initialDeadline
  omega

/-- Art. 10(1) only extends the period. -/
theorem initialDeadline_le_extended (hol : List Date) (c : Contract) :
    initialDeadline hol c ≤ extendedDeadline hol c := by
  unfold extendedDeadline
  have h1 := lastDay_le_periodEnd hol (Date.ofDays (initialDeadline hol c)) (.months 12)
  have h2 := Date.toDays_le_addMonths (Date.ofDays_valid (initialDeadline hol c)) 12
  simp only [Period.lastDay, Date.toDays_ofDays] at h1 h2
  omega

/-- Missing or late information never shortens the period. -/
theorem initialDeadline_le_withdrawalDeadline (hol : List Date) (c : Contract) :
    initialDeadline hol c ≤ withdrawalDeadline hol c := by
  unfold withdrawalDeadline
  have := initialDeadline_le_extended hol c
  split
  · exact Nat.le_refl _
  · exact this
  · split
    · exact Nat.le_max_left _ _
    · exact this

/-- The deadline is never earlier than 14 days after the day of Art. 9(2). -/
theorem withdrawalDeadline_ge (hol : List Date) (c : Contract) :
    (startDay c.subject).toDays + 14 ≤ withdrawalDeadline hol c :=
  Nat.le_trans (initialDeadline_ge hol c) (initialDeadline_le_withdrawalDeadline hol c)

/-- Missing information never shortens the period: compared with the same contract where the
    information was duly given, the deadline is the same or later. -/
theorem missing_info_never_shortens (hol : List Date) (c : Contract) (i : WithdrawalInfo) :
    withdrawalDeadline hol { c with info := .provided } ≤
      withdrawalDeadline hol { c with info := i } :=
  initialDeadline_le_withdrawalDeadline hol { c with info := i }

/-- Art. 10(2): information received on or after the day of Art. 9(2) and within 12 months of
    it ends the period 14 days (or 30 under Art. 9(1a)) after its receipt. -/
theorem late_info_deadline (hol : List Date) (c : Contract) (r : Date)
    (hinfo : c.info = .providedLate r) (hs : (startDay c.subject).Valid) (hr : r.Valid)
    (hafter : startDay c.subject ≤ r) (hwin : r.toDays ≤ informationWindowEnd hol c) :
    withdrawalDeadline hol c = periodEnd hol r (.days (periodDays c)) := by
  unfold withdrawalDeadline
  rw [hinfo]
  simp only [hwin, ite_true]
  exact Nat.max_eq_right (periodEnd_mono hs hr hafter hol _)

/-- Art. 10(1): without information, the period ends 12 months after the initial one. -/
theorem no_info_deadline (hol : List Date) (c : Contract) (hinfo : c.info = .notProvided) :
    withdrawalDeadline hol c = extendedDeadline hol c := by
  unfold withdrawalDeadline; rw [hinfo]

/-- The deadline never falls on a Saturday, Sunday or public holiday. -/
theorem withdrawalDeadline_isWorking (hol : List Date) (c : Contract) :
    isWorkingDay hol (withdrawalDeadline hol c) = true := by
  unfold withdrawalDeadline initialDeadline extendedDeadline
  split
  · exact periodEnd_isWorking _ _ _
  · exact periodEnd_isWorking _ _ _
  · split
    · rw [Nat.max_def]; split <;> exact periodEnd_isWorking _ _ _
    · exact periodEnd_isWorking _ _ _

/-- Arts. 3(4) and 16: an excluded contract has no withdrawal right under this Directive. -/
theorem excluded_no_withdrawal (hol : List Date) (c : Contract) (h : excluded c = true)
    (d : Date) : canWithdraw hol c d = false := by
  simp [canWithdraw, h]

/-- Art. 3(4): an eligible low-value off-premises sale cannot be withdrawn under this
    Directive, regardless of the period or any other exceptions. -/
theorem low_value_excludes_withdrawal (hol : List Date) (c : Contract) (a : LowValueAssessment)
    (d : Date) (h : a.excludes = true) :
    canWithdraw hol { c with lowValue := some a } d = false := by
  simp [canWithdraw, excluded, Option.any, h]

/-- Art. 3(4): adopting a national threshold never changes withdrawal for a distance sale. -/
theorem distance_unaffected_by_threshold (hol : List Date) (c : Contract) (a : LowValueAssessment)
    (d : Date) (h : a.offPremises = false) :
    canWithdraw hol { c with lowValue := some a } d = canWithdraw hol { c with lowValue := none } d := by
  simp [canWithdraw, excluded, LowValueAssessment.excludes, Option.any, h]
  rfl

/-- Art. 16(a): a paid service performed without the consumer's prior express consent stays
    open to withdrawal. -/
theorem service_without_consent (ack : Bool) :
    (Exception.a_serviceFullyPerformed true false ack).applies = false := rfl

/-- Art. 16(j): subscriptions to newspapers remain open to withdrawal. -/
theorem newspaper_subscription : (Exception.j_newspaper true).applies = false := rfl

/-- Art. 16(h): a notice within the normal time limit still cannot withdraw the specifically
    requested work or a replacement part necessarily used in it. -/
theorem requested_repair_excluded (hol : List Date) (c : Contract) (notifiedOn : Date)
    (s : RepairVisitSupply) (hs : s = .requestedWork ∨ s = .necessaryReplacementPart) :
    canWithdraw hol { c with exceptions := .h_urgentRepairs s :: c.exceptions } notifiedOn =
      false := by
  rcases hs with rfl | rfl <;> rfl

/-- Art. 16(h): adding the urgent-visit ground for an additional service or good leaves the
    withdrawal decision for that supply to its own deadline and any other applicable grounds. -/
theorem additional_supply_keeps_withdrawal (hol : List Date) (c : Contract) (notifiedOn : Date)
    (s : RepairVisitSupply) (hs : s = .additionalService ∨ s = .otherGood) :
    canWithdraw hol { c with exceptions := .h_urgentRepairs s :: c.exceptions } notifiedOn =
      canWithdraw hol c notifiedOn := by
  rcases hs with rfl | rfl <;> rfl

/-- Sending the withdrawal earlier never makes it late. -/
theorem canWithdraw_earlier (hol : List Date) (c : Contract) {d₁ d₂ : Date} (h : d₁ ≤ d₂)
    (hw : canWithdraw hol c d₂ = true) : canWithdraw hol c d₁ = true := by
  have h' : d₁.toDays ≤ d₂.toDays := h
  simp only [canWithdraw, Bool.and_eq_true, decide_eq_true_eq] at hw ⊢
  exact ⟨hw.1, Nat.le_trans h' hw.2⟩

/-- Within 14 days of the day of Art. 9(2), a contract with no applicable exception can always be
    withdrawn from. -/
theorem canWithdraw_within_fourteen (hol : List Date) (c : Contract) (hx : excluded c = false)
    (d : Date) (h : d.toDays ≤ (startDay c.subject).toDays + 14) : canWithdraw hol c d = true := by
  have := withdrawalDeadline_ge hol c
  simp only [canWithdraw, hx, Bool.not_false, Bool.true_and, decide_eq_true_eq]
  omega

/-! ## Tests -/

/-- Public holidays around Christmas 2025 (25 and 26 December, 1 January), as in Germany. -/
def christmas2025 : List Date := [⟨2025, 12, 25⟩, ⟨2025, 12, 26⟩, ⟨2026, 1, 1⟩]

/-- Goods received on Friday 19 December 2025, information given. -/
def coat : Contract := { subject := .singleGood ⟨2025, 12, 19⟩ }

-- 14 days later is Friday 2 January 2026, a working day.
#guard withdrawalDeadlineDate christmas2025 coat == ⟨2026, 1, 2⟩
#guard canWithdraw christmas2025 coat ⟨2026, 1, 2⟩
#guard !canWithdraw christmas2025 coat ⟨2026, 1, 3⟩

/-- Received on Saturday 20 December 2025: day 14 is Saturday 3 January, so Monday 5 January. -/
def coatSaturday : Contract := { subject := .singleGood ⟨2025, 12, 20⟩ }
#guard withdrawalDeadlineDate christmas2025 coatSaturday == ⟨2026, 1, 5⟩
#guard canWithdraw christmas2025 coatSaturday ⟨2026, 1, 5⟩

/-- Received on Thursday 18 December 2025: day 14 is 1 January (holiday), so 2 January. -/
def coatThursday : Contract := { subject := .singleGood ⟨2025, 12, 18⟩ }
#guard withdrawalDeadlineDate christmas2025 coatThursday == ⟨2026, 1, 2⟩
-- Without the holiday list, the period ends on Thursday 1 January.
#guard withdrawalDeadlineDate [] coatThursday == ⟨2026, 1, 1⟩

/-- Art. 9(2)(b)(i): two goods ordered together, received 10 and 19 December 2025. -/
def twoParcels : Contract := { subject := .multipleGoods ⟨2025, 12, 10⟩ [⟨2025, 12, 19⟩] }
#guard withdrawalDeadlineDate christmas2025 twoParcels == ⟨2026, 1, 2⟩
-- The order of the receipts does not matter.
#guard withdrawalDeadlineDate christmas2025
  { subject := .goodInLots ⟨2025, 12, 19⟩ [⟨2025, 12, 10⟩, ⟨2025, 12, 12⟩] } == ⟨2026, 1, 2⟩

/-- Art. 9(2)(b)(iii): a wine subscription, first box received 5 December 2025: the later boxes
    do not move the start. 19 December is a Friday. -/
def wineClub : Contract := { subject := .regularDelivery ⟨2025, 12, 5⟩ }
#guard withdrawalDeadlineDate christmas2025 wineClub == ⟨2025, 12, 19⟩

/-- Art. 9(2)(a): a service contract concluded on Monday 1 December 2025. -/
def gym : Contract := { subject := .service ⟨2025, 12, 1⟩ }
#guard withdrawalDeadlineDate christmas2025 gym == ⟨2025, 12, 15⟩

/-- Art. 10(1): the same coat, but the trader never gave the information. The initial period
    ends 2 January 2026; 12 months later is Saturday 2 January 2027, so Monday 4 January 2027
    (if 1 January 2027 is listed as a holiday, it does not matter here). -/
def coatNoInfo : Contract := { coat with info := .notProvided }
#guard withdrawalDeadlineDate christmas2025 coatNoInfo == ⟨2027, 1, 4⟩
#guard canWithdraw christmas2025 coatNoInfo ⟨2026, 11, 30⟩
#guard !canWithdraw christmas2025 coatNoInfo ⟨2027, 1, 5⟩

/-- Art. 10(2): information received on Monday 2 March 2026: 14 days later is Monday
    16 March 2026. -/
def coatLateInfo : Contract := { coat with info := .providedLate ⟨2026, 3, 2⟩ }
#guard withdrawalDeadlineDate christmas2025 coatLateInfo == ⟨2026, 3, 16⟩
#guard !canWithdraw christmas2025 coatLateInfo ⟨2026, 3, 17⟩

/-- Information received after the 12-month window (on 22 December 2026): Art. 10(1) applies. -/
def coatTooLate : Contract := { coat with info := .providedLate ⟨2026, 12, 22⟩ }
#guard withdrawalDeadlineDate christmas2025 coatTooLate == ⟨2027, 1, 4⟩

-- Information received on the day of delivery, after the contract: the period is the normal
-- one.
#guard withdrawalDeadlineDate christmas2025 { coat with info := .providedLate ⟨2025, 12, 19⟩ } ==
  ⟨2026, 1, 2⟩

-- Art. 9(1a): 30 days for a contract concluded during an unsolicited visit, where the Member
-- State has used the option: service concluded Monday 1 December 2025, day 30 is Wednesday
-- 31 December 2025.
#guard withdrawalDeadlineDate christmas2025 { gym with thirtyDays := true } == ⟨2025, 12, 31⟩

-- Art. 16(c): a made-to-measure suit cannot be returned.
#guard !canWithdraw christmas2025 { coat with exceptions := [.c_personalisedGoods] }
  ⟨2025, 12, 20⟩

-- Art. 3(4): in Austria a plumber, booked the previous day, makes a separate EUR 20 sale
-- at the consumer's home. The Austrian FAGG, § 1(2)(1), excludes up to EUR 50 inclusive.
-- The figures refer to the additional sale. The earlier repair contract is not simultaneous.
-- <https://ris.bka.gv.at/eli/bgbl/i/2014/33/P1/NOR40279239>
private def smallAlarm : Contract := {
  subject := .singleGood ⟨2026, 12, 4⟩
  exceptions := [.h_urgentRepairs .otherGood]
}
private def austrianSale : LowValueAssessment := {
  offPremises := true, threshold := 5000, withinMaximum := by decide, payment := 2000
}
private def alarmWithdrawal (rule : Option LowValueAssessment) : Bool :=
  canWithdraw [] { smallAlarm with lowValue := rule } ⟨2026, 12, 7⟩

#guard alarmWithdrawal none
#guard !alarmWithdrawal (some austrianSale)
#guard !alarmWithdrawal (some { austrianSale with payment := 5000 })
#guard alarmWithdrawal (some { austrianSale with payment := 5001 })
#guard alarmWithdrawal (some { austrianSale with offPremises := false })
-- Another related contract worth EUR 40 is made simultaneously. The total is EUR 60.
#guard alarmWithdrawal (some { austrianSale with otherSimultaneousRelatedPayments := [4000] })
-- A Member State can choose a lower threshold. Figures below use the same local minor unit.
#guard alarmWithdrawal (some {
  offPremises := true
  unit := .nationalCurrency 25000
  threshold := 10000
  withinMaximum := by decide
  payment := 10001 })

/-- Art. 16(h): on 7 December a plumber makes a requested emergency repair and fits a
    necessary valve. The consumer also buys a standard leak alarm delivered that day and
    books an additional inspection. All contracts are concluded on the day of the visit. -/
private def plumbingVisit (subject : Subject) (supply : RepairVisitSupply) : Contract :=
  { subject, exceptions := [.h_urgentRepairs supply] }

#guard !canWithdraw [] (plumbingVisit (.service ⟨2026, 12, 7⟩) .requestedWork) ⟨2026, 12, 10⟩
#guard !canWithdraw [] (plumbingVisit (.singleGood ⟨2026, 12, 7⟩) .necessaryReplacementPart)
  ⟨2026, 12, 10⟩
#guard canWithdraw [] (plumbingVisit (.singleGood ⟨2026, 12, 7⟩) .otherGood) ⟨2026, 12, 10⟩
#guard canWithdraw [] (plumbingVisit (.service ⟨2026, 12, 7⟩) .additionalService) ⟨2026, 12, 21⟩
#guard !canWithdraw [] (plumbingVisit (.service ⟨2026, 12, 7⟩) .additionalService) ⟨2026, 12, 22⟩

/-- Art. 16(m): a paid download started with consent and acknowledgement but without the
    trader's confirmation remains open to withdrawal. -/
def download : Contract :=
  { subject := .digitalContent ⟨2025, 12, 19⟩,
    exceptions := [.m_digitalContentStarted true true true false] }
#guard canWithdraw christmas2025 download ⟨2025, 12, 22⟩
#guard !canWithdraw christmas2025
  { download with exceptions := [.m_digitalContentStarted true true true true] } ⟨2025, 12, 22⟩

example : withdrawalDeadlineDate christmas2025 coat = ⟨2026, 1, 2⟩ := by decide

/-! ### Art. 27a of 32011L0083: committee procedure -/

/-- Art. 27a(1) of 32011L0083: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art27aCommittee : String := "a committee"

/-- Art. 27a(2) of 32011L0083: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art27aExaminationProcedure : Bool := true

/-- Art. 27a(2) of 32011L0083: no provision that a missing opinion bars adoption. -/
def art27aNoOpinionBars : Bool := false

end EuLaw.Consumer.Dir2011_83

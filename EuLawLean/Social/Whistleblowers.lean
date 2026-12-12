import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive (EU) 2019/1937: protection of persons who report breaches of Union law

Source: Directive (EU) 2019/1937 of the European Parliament and of the Council of 23 October
2019 on the protection of persons who report breaches of Union law, OJ L 305, 26.11.2019, p. 17,
ELI <http://data.europa.eu/eli/dir/2019/1937/oj>, CELEX 32019L1937. Version used: the
consolidated text 02019L1937-20241230, retrieved from CELLAR on 11 December 2026, which
incorporates the amendments of the Annex made by Regulation (EU) 2020/1503 (crowdfunding),
Regulation (EU) 2022/1925 (Digital Markets Act), Regulation (EU) 2023/1114 (MiCA),
Regulation (EU) 2024/573 (fluorinated gases), Directive (EU) 2024/1640 (Part II, the AML
Regulation 2024/1624) and Directive (EU) 2024/1760 (corporate sustainability due diligence).
In the consolidated text all amendment markers (M1 to M6) sit in the Annex: no Article is
amended. CELLAR also records Regulation (EU) 2024/3015 of 27 November 2024 (products made with
forced labour) as amending this Directive; it is absent from the version used and its text was
not read here. Pending proposals amending the Directive were not checked and are not modelled.

Checked figures and rules:
* Art. 2(1): breaches of the Union acts in the Annex in ten areas (a)(i) to (x), breaches of the
  Union's financial interests (Art. 325 TFEU) (b), and internal market breaches including
  competition, State aid and corporate tax (c). Art. 3(2): defence or security procurement is
  excluded unless covered by the relevant Union acts.
* Art. 4(1): workers including civil servants, self-employed persons, shareholders and members
  of management or supervisory bodies, volunteers and paid or unpaid trainees, persons working
  under contractors, subcontractors and suppliers. Art. 4(2): work-based relationships that
  have ended. Art. 4(3): recruitment or pre-contractual negotiations. Art. 4(4): Chapter VI
  protection extends to facilitators, connected third persons such as colleagues or relatives,
  and connected legal entities.
* Art. 6(1): reasonable grounds to believe the information true and within scope, and a report
  under Art. 7 (internal), Art. 10 (external) or a public disclosure under Art. 15. Art. 6(3):
  anonymous reporters later identified are protected. Art. 6(4): reports to Union institutions,
  bodies, offices or agencies count as external reports.
* Art. 7(1) and Art. 10: internal reporting is encouraged but not required before reporting
  externally.
* Art. 8(3): private legal entities with 50 or more workers. Art. 8(4): no threshold for
  entities within Parts I.B and II of the Annex. Art. 8(6): resource sharing for 50 to 249
  workers. Art. 8(7): Member States may require smaller private entities to set up channels
  after a risk assessment. Art. 8(9): all public-sector entities, with an optional exemption for
  municipalities with fewer than 10 000 inhabitants or fewer than 50 workers and for other
  public entities with fewer than 50 workers.
* Art. 9(1)(b): acknowledgment of receipt within seven days. Art. 9(1)(f): feedback within three
  months from the acknowledgment or, absent acknowledgment, from the expiry of the seven-day
  period after the report.
* Art. 11(2)(b): external acknowledgment within seven days; Art. 11(2)(d): feedback within three
  months, or six months in duly justified cases.
* Art. 15(1): public disclosure is protected if (a) the person reported externally (directly or
  after an internal report) and no appropriate action was taken within the Art. 9(1)(f) or
  Art. 11(2)(d) timeframe, or (b) the person has reasonable grounds to believe that (i) there is
  an imminent or manifest danger to the public interest, or (ii) in the case of external
  reporting, there is a risk of retaliation or a low prospect of the breach being effectively
  addressed. Art. 15(2): Art. 15 does not apply to direct disclosure to the press under a
  national freedom-of-expression regime.
* Art. 19: prohibition of retaliation, with the fifteen listed forms (a) to (o).
* Art. 21(5): once the reporting person establishes the report or disclosure and the detriment,
  the detriment is presumed to be retaliation, and the person who took the measure must prove
  duly justified grounds.
* Art. 26(1): transposition by 17 December 2021; Art. 26(2): by 17 December 2023 for the
  Art. 8(3) obligation of private entities with 50 to 249 workers.
* Art. 28: entry into force on the twentieth day following publication (26 November 2019), that
  is 16 December 2019.

Not modelled: the Annex act by act (a Boolean input says whether the breach falls within an
Annex act), the qualitative design duties of Arts. 9(1)(a),(c) to (e),(g), 9(2), 12 to 14, the
confidentiality and record-keeping rules of Arts. 16 to 18, support measures (Art. 20), the
liability shields of Art. 21(2) to (4), (6) to (8), Arts. 22 to 25 and 27. No judgment of the
Court of Justice is relied on.

## Assumptions
* Art. 4(1): the list is open ("including, at least"); `reportingRole` treats it as closed, so a
  person outside the listed roles (`Role.other`) is never a reporting person here.
* Art. 6(1)(a): protection depends on the reporter's reasonable belief that the information was
  true and within scope; whether the breach is actually within Art. 2 is a separate function.
* Arts. 9(1)(b) and 11(2)(b): "within seven days" is a period of seven days running from the
  receipt under Reg 1182/71 (the day of receipt not counted, extended to a working day).
* Art. 9(1)(f): without acknowledgment, the three months run from the last day of that
  seven-day period. Art. 11(2)(d) gives no starting point; the same rule is applied to it. A late
  acknowledgment still starts the three months (literal reading), so it can give a later
  deadline than no acknowledgment at all.
* Periods are computed with Reg 1182/71; in practice national transposing law may count them.
* Art. 15(1)(a): when the person reported both internally and externally, the external
  timeframe of Art. 11(2)(d) is the relevant one; an internal report alone never satisfies
  point (a). Disclosure must be made after the last day of the timeframe.
* Art. 26(2): the later date applies to private entities with 50 to 249 workers whose obligation
  rests on Art. 8(3) only; entities within Art. 8(4) are bound from 17 December 2021. An
  obligation imposed nationally under Art. 8(7) has no Directive date and is outside
  `mustEstablishOn`.
-/

namespace EuLaw.Social.Whistleblowers

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Material scope (Arts. 2 and 3) -/

/-- Art. 2(1)(a)(i) to (x): the ten areas of the Union acts listed in Part I of the Annex. -/
inductive AnnexArea where
  | publicProcurement
  | financialServices
  | productSafety
  | transportSafety
  | environment
  | radiationNuclear
  | foodFeedAnimal
  | publicHealth
  | consumerProtection
  | privacyNetworkSecurity
  deriving DecidableEq, Repr

/-- Art. 2(1): the facts of a breach relevant to the material scope. -/
structure Breach where
  /-- Art. 2(1)(a): the area, if any, of Annex acts concerned. -/
  area : Option AnnexArea
  /-- Art. 2(1)(a): the breach falls within the scope of a Union act listed in the Annex. -/
  withinAnnexAct : Bool
  /-- Art. 2(1)(b): affects the financial interests of the Union (Art. 325 TFEU). -/
  financialInterests : Bool
  /-- Art. 2(1)(c): internal market, competition, State aid or corporate tax breach. -/
  internalMarket : Bool
  /-- Art. 3(2): procurement involving defence or security aspects not covered by Union acts. -/
  defenceProcurementOutsideUnionActs : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1) and Art. 3(2): the breach is within the material scope of the Directive. -/
def materialScope (b : Breach) : Bool :=
  ((b.area.isSome && b.withinAnnexAct) || b.financialInterests || b.internalMarket) &&
    !b.defenceProcurementOutsideUnionActs

/-- Art. 2(1)(a): an area alone is not enough; the breach must concern a listed Annex act. -/
theorem area_without_annex_act (a : AnnexArea) :
    materialScope ⟨some a, false, false, false, false⟩ = false := rfl

/-! ## Personal scope (Art. 4) -/

/-- Art. 4: the position of a person in relation to the work-related context. -/
inductive Role where
  /-- Art. 4(1)(a). -/
  | worker
  /-- Art. 4(1)(a): civil servants are workers. -/
  | civilServant
  /-- Art. 4(1)(b). -/
  | selfEmployed
  /-- Art. 4(1)(c). -/
  | shareholder
  /-- Art. 4(1)(c): administrative, management or supervisory body, non-executives included. -/
  | boardMember
  /-- Art. 4(1)(c). -/
  | volunteer
  /-- Art. 4(1)(c): paid or unpaid. -/
  | trainee
  /-- Art. 4(1)(d): under the supervision and direction of contractors or suppliers. -/
  | contractorStaff
  /-- Art. 4(2): a work-based relationship that has since ended. -/
  | formerWorker
  /-- Art. 4(3): recruitment process or pre-contractual negotiations. -/
  | applicant
  /-- Art. 4(4)(a), Art. 5(8). -/
  | facilitator
  /-- Art. 4(4)(b). -/
  | colleague
  /-- Art. 4(4)(b). -/
  | relative
  /-- Art. 4(4)(c): legal entity owned by, employing or connected with the reporting person. -/
  | connectedEntity
  /-- No work-related link (for example a mere customer). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(1) to (3): roles in which a person can be a reporting person. -/
def reportingRole : Role → Bool
  | .worker | .civilServant | .selfEmployed | .shareholder | .boardMember | .volunteer
  | .trainee | .contractorStaff | .formerWorker | .applicant => true
  | _ => false

/-- Art. 4(4): roles benefiting from the Chapter VI protection measures. -/
def chapterVIRole (r : Role) : Bool :=
  reportingRole r || r == .facilitator || r == .colleague || r == .relative ||
    r == .connectedEntity

/-- Art. 4(4): every reporting role is also protected under Chapter VI. -/
theorem chapterVI_of_reporting (r : Role) (h : reportingRole r = true) :
    chapterVIRole r = true := by
  simp [chapterVIRole, h]

/-- Art. 4(4)(a): a facilitator is protected but is not a reporting person. -/
theorem facilitator_protected_not_reporter :
    chapterVIRole .facilitator = true ∧ reportingRole .facilitator = false := ⟨rfl, rfl⟩

/-! ## Conditions for protection (Arts. 6, 7, 10 and 15) -/

/-- Arts. 9(1)(b) and 11(2)(b): last day for acknowledging receipt, seven days from receipt. -/
def ackDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 7)

/-- Art. 9(1)(f) (and, by assumption, Art. 11(2)(d)): the start of the feedback period, the
    acknowledgment or, without one, the last day of the seven-day period. -/
def feedbackStart (hol : List Date) (receipt : Date) (ack : Option Date) : Date :=
  match ack with
  | some a => a
  | none => Date.ofDays (ackDeadline hol receipt)

/-- Art. 9(1)(f): last day for feedback on an internal report, three months. -/
def internalFeedbackDeadline (hol : List Date) (receipt : Date) (ack : Option Date) : Nat :=
  periodEnd hol (feedbackStart hol receipt ack) (.months 3)

/-- Art. 11(2)(d): last day for feedback on an external report, three months, or six months in
    duly justified cases. -/
def externalFeedbackDeadline (hol : List Date) (receipt : Date) (ack : Option Date)
    (justified : Bool) : Nat :=
  periodEnd hol (feedbackStart hol receipt ack) (.months (if justified then 6 else 3))

/-- Art. 15(1): facts of a public disclosure. -/
structure Disclosure where
  /-- Art. 15(1)(a): receipt by the competent authority of an external report, if any. -/
  externalReceipt : Option Date
  /-- Art. 11(2)(b): acknowledgment of the external report, if any. -/
  externalAck : Option Date
  /-- Art. 11(2)(d): duly justified case, six months for feedback. -/
  justifiedSixMonths : Bool
  /-- Art. 15(1)(a): appropriate action taken in response within the timeframe. -/
  appropriateActionTaken : Bool
  /-- Art. 15(1): date of the public disclosure. -/
  disclosedOn : Date
  /-- Art. 15(1)(b)(i): reasonable grounds to believe in an imminent or manifest danger. -/
  imminentDanger : Bool
  /-- Art. 15(1)(b)(ii): reasonable grounds to believe in a risk of retaliation or a low
      prospect of effective action in case of external reporting. -/
  retaliationRiskOrLowProspect : Bool
  /-- Art. 15(2): direct disclosure to the press under a national freedom-of-expression regime. -/
  nationalPressRegime : Bool

/-- Art. 15(1)(a): external report made, timeframe expired, no appropriate action. -/
def noActionAfterTimeframe (hol : List Date) (d : Disclosure) : Bool :=
  match d.externalReceipt with
  | none => false
  | some r =>
    !d.appropriateActionTaken &&
      decide (externalFeedbackDeadline hol r d.externalAck d.justifiedSixMonths < d.disclosedOn.toDays)

/-- Art. 15: the public disclosure qualifies for protection under Art. 15 (Art. 15(2): Art. 15
    does not apply to direct press disclosure under a national regime). -/
def disclosureProtected (hol : List Date) (d : Disclosure) : Bool :=
  !d.nationalPressRegime &&
    (noActionAfterTimeframe hol d || d.imminentDanger || d.retaliationRiskOrLowProspect)

/-- Art. 6(1)(b): the channel used. -/
inductive Channel where
  /-- Art. 7: internal reporting channel. -/
  | internal
  /-- Art. 10: external reporting channel, directly or after an internal report. -/
  | external
  /-- Art. 6(4): a Union institution, body, office or agency. -/
  | unionBody
  /-- Art. 15: public disclosure. -/
  | publicDisclosure (d : Disclosure)

/-- Art. 6: a report or public disclosure. -/
structure Report where
  /-- Art. 4: the role of the reporting person. -/
  role : Role
  /-- Art. 4(1), Art. 5(9): information acquired in a work-related context. -/
  workRelated : Bool
  /-- Art. 6(1)(a): reasonable grounds to believe the information true. -/
  groundsTrue : Bool
  /-- Art. 6(1)(a): reasonable grounds to believe it within the scope of the Directive. -/
  groundsInScope : Bool
  /-- Art. 6(2), (3): anonymous report (later identified). -/
  anonymous : Bool
  /-- Art. 6(1)(b). -/
  channel : Channel

/-- Art. 6(1)(b), Arts. 7, 10 and 15: the channel condition. -/
def channelOk (hol : List Date) : Channel → Bool
  | .internal | .external | .unionBody => true
  | .publicDisclosure d => disclosureProtected hol d

/-- Art. 6(1), read with Art. 4: the reporting person qualifies for protection. -/
def qualifiesForProtection (hol : List Date) (r : Report) : Bool :=
  reportingRole r.role && r.workRelated && r.groundsTrue && r.groundsInScope &&
    channelOk hol r.channel

/-- Art. 6(3): anonymity, once the person is identified, does not change protection. -/
theorem anonymous_irrelevant (hol : List Date) (r : Report) :
    qualifiesForProtection hol { r with anonymous := true } =
      qualifiesForProtection hol { r with anonymous := false } := rfl

/-- Arts. 7(1) and 10: a direct external report qualifies without prior internal reporting. -/
theorem direct_external_ok (hol : List Date) (r : Report) (hc : r.channel = .external)
    (h1 : reportingRole r.role = true) (h2 : r.workRelated = true) (h3 : r.groundsTrue = true)
    (h4 : r.groundsInScope = true) : qualifiesForProtection hol r = true := by
  simp [qualifiesForProtection, hc, h1, h2, h3, h4, channelOk]

/-! ## Deadlines (Arts. 9 and 11) -/

/-- Helper for Art. 11(2)(d): adding more months never gives an earlier date. -/
theorem addMonths_toDays_mono {d : Date} (hd : d.Valid) {n m : Nat} (h : n ≤ m) :
    (d.addMonths n).toDays ≤ (d.addMonths m).toDays := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd n) (Date.addMonths_valid hd m)
  rcases Nat.eq_or_lt_of_le h with heq | hlt
  · subst heq; exact Nat.le_refl _
  · obtain ⟨_, _, _, hd1, _⟩ := hd
    show ((d.year * 12 + (d.month - 1) + n) / 12) * 10000
        + ((d.year * 12 + (d.month - 1) + n) % 12 + 1) * 100
        + min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + n) / 12)
            ((d.year * 12 + (d.month - 1) + n) % 12 + 1))
      ≤ ((d.year * 12 + (d.month - 1) + m) / 12) * 10000
        + ((d.year * 12 + (d.month - 1) + m) % 12 + 1) * 100
        + min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
            ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
    generalize d.year * 12 + (d.month - 1) = i
    have a1 := daysInMonth_le ((i + n) / 12) ((i + n) % 12 + 1)
    have b1 := daysInMonth_pos ((i + m) / 12) ((i + m) % 12 + 1) (by omega) (by omega)
    have a2 := Nat.min_le_right d.day (daysInMonth ((i + n) / 12) ((i + n) % 12 + 1))
    have b2 : 1 ≤ min d.day (daysInMonth ((i + m) / 12) ((i + m) % 12 + 1)) :=
      Nat.le_min.mpr ⟨hd1, b1⟩
    omega

/-- Helper for Arts. 9(1)(f) and 11(2)(d): a period of more months ends no earlier. -/
theorem periodEnd_months_mono (hol : List Date) {d : Date} (hd : d.Valid) {n m : Nat}
    (h : n ≤ m) : periodEnd hol d (.months n) ≤ periodEnd hol d (.months m) := by
  unfold periodEnd
  simp only [Period.twoDaysOrMore, Period.lastDay]
  have h1 := nextWorkingDay_mono hol (addMonths_toDays_mono hd h)
  by_cases hn : n ≥ 1 <;> by_cases hm : m ≥ 1 <;> simp [hn, hm] <;> omega

/-- Art. 9(1)(b): the acknowledgment deadline is at least seven days after receipt. -/
theorem ackDeadline_ge (hol : List Date) (receipt : Date) :
    receipt.toDays + 7 ≤ ackDeadline hol receipt :=
  days_le_periodEnd hol receipt 7

/-- Helper for Art. 9(1)(f): the feedback period starts on a valid date if the acknowledgment
    date is valid. -/
theorem feedbackStart_valid (hol : List Date) (receipt : Date) (ack : Option Date)
    (h : ∀ a, ack = some a → a.Valid) : (feedbackStart hol receipt ack).Valid := by
  cases ack with
  | none => exact Date.ofDays_valid _
  | some a => exact h a rfl

/-- Art. 9(1)(f): without acknowledgment, feedback is due no earlier than the acknowledgment
    deadline. -/
theorem internalFeedback_after_ack (hol : List Date) (receipt : Date) :
    ackDeadline hol receipt ≤ internalFeedbackDeadline hol receipt none := by
  show ackDeadline hol receipt ≤
    periodEnd hol (Date.ofDays (ackDeadline hol receipt)) (.months 3)
  have hv := Date.ofDays_spec (ackDeadline hol receipt)
  have h1 := Date.toDays_le_addMonths hv.1 3
  have h2 := lastDay_le_periodEnd hol (Date.ofDays (ackDeadline hol receipt)) (.months 3)
  simp only [Period.lastDay] at h2
  omega

/-- Art. 9(1)(f): a timely acknowledgment never pushes the feedback deadline later than if no
    acknowledgment had been sent. -/
theorem timely_ack_not_later (hol : List Date) (receipt a : Date) (ha : a.Valid)
    (ht : a.toDays ≤ ackDeadline hol receipt) :
    internalFeedbackDeadline hol receipt (some a) ≤ internalFeedbackDeadline hol receipt none := by
  unfold internalFeedbackDeadline feedbackStart
  have hv := Date.ofDays_spec (ackDeadline hol receipt)
  apply periodEnd_mono ha hv.1 _ hol
  show a.toDays ≤ (Date.ofDays (ackDeadline hol receipt)).toDays
  omega

/-- Art. 11(2)(d): the three-month timeframe never ends after the six-month one. -/
theorem external_three_le_six (hol : List Date) (receipt : Date) (ack : Option Date)
    (h : ∀ a, ack = some a → a.Valid) :
    externalFeedbackDeadline hol receipt ack false ≤ externalFeedbackDeadline hol receipt ack true :=
  periodEnd_months_mono hol (feedbackStart_valid hol receipt ack h) (by decide)

/-- Arts. 9(1)(f) and 11(2)(d): in an ordinary case the external and internal timeframes
    coincide. -/
theorem external_eq_internal (hol : List Date) (receipt : Date) (ack : Option Date) :
    externalFeedbackDeadline hol receipt ack false = internalFeedbackDeadline hol receipt ack := rfl

/-! ## Public disclosure (Art. 15) -/

/-- Art. 15(1)(a): after an external report, if no appropriate action is taken and the
    timeframe has expired, the public disclosure is protected. -/
theorem disclosure_after_no_action (hol : List Date) (d : Disclosure) (r : Date)
    (hr : d.externalReceipt = some r) (hn : d.appropriateActionTaken = false)
    (hp : d.nationalPressRegime = false)
    (ht : externalFeedbackDeadline hol r d.externalAck d.justifiedSixMonths < d.disclosedOn.toDays) :
    disclosureProtected hol d = true := by
  simp [disclosureProtected, noActionAfterTimeframe, hr, hn, hp, ht]

/-- Art. 15(1)(a): disclosing later never loses the protection gained by expiry. -/
theorem disclosure_later_ok (hol : List Date) (d : Disclosure) (later : Date)
    (hl : d.disclosedOn ≤ later) (h : noActionAfterTimeframe hol d = true) :
    noActionAfterTimeframe hol { d with disclosedOn := later } = true := by
  have hl' : d.disclosedOn.toDays ≤ later.toDays := hl
  unfold noActionAfterTimeframe at *
  cases hr : d.externalReceipt with
  | none => simp [hr] at h
  | some r =>
    simp only [hr, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
    exact ⟨h.1, by omega⟩

/-- Art. 15(1)(a), counterexample: an internal report alone, however long unanswered, does not
    make a later public disclosure protected under point (a). -/
theorem internal_only_not_enough (hol : List Date) (d : Disclosure)
    (hr : d.externalReceipt = none) (hb1 : d.imminentDanger = false)
    (hb2 : d.retaliationRiskOrLowProspect = false) : disclosureProtected hol d = false := by
  simp [disclosureProtected, noActionAfterTimeframe, hr, hb1, hb2]

/-- Art. 15(1)(b)(i): an imminent or manifest danger suffices without any prior report. -/
theorem imminent_danger_ok (hol : List Date) (d : Disclosure) (hp : d.nationalPressRegime = false)
    (hi : d.imminentDanger = true) : disclosureProtected hol d = true := by
  simp [disclosureProtected, hp, hi]

/-! ## Internal reporting channels (Art. 8) and transposition (Art. 26) -/

/-- Art. 8(3) and 8(9): private or public sector. -/
inductive Sector where
  | privateSector
  | publicSector
  deriving DecidableEq, Repr

/-- Art. 8: the facts about a legal entity relevant to the internal channel obligation. -/
structure Entity where
  /-- Art. 8(3), 8(9). -/
  sector : Sector
  /-- Art. 8(3), 8(6), 8(9): number of workers. -/
  workers : Nat
  /-- Art. 8(4): within the scope of Union acts in Parts I.B or II of the Annex. -/
  annexFinancialOrPartII : Bool
  /-- Art. 8(9): a municipality. -/
  municipality : Bool
  /-- Art. 8(9): inhabitants of a municipality. -/
  inhabitants : Nat
  /-- Art. 8(9) second subparagraph: the Member State uses the exemption. -/
  stateExemptsSmallPublic : Bool
  /-- Art. 8(7): the Member State requires this smaller private entity to set up channels. -/
  stateRequiresSmallPrivate : Bool
  deriving DecidableEq, Repr

/-- Art. 8(9) second subparagraph: the public entity may be exempted. -/
def exemptiblePublic (e : Entity) : Bool :=
  if e.municipality then e.inhabitants < 10000 || e.workers < 50 else e.workers < 50

/-- Arts. 8(1), 8(3), 8(4) and 8(9): the Directive itself requires internal channels. -/
def requiredByDirective (e : Entity) : Bool :=
  match e.sector with
  | .privateSector => e.workers ≥ 50 || e.annexFinancialOrPartII
  | .publicSector => !(e.stateExemptsSmallPublic && exemptiblePublic e)

/-- Art. 8, with the option of Art. 8(7): internal channels are required. -/
def mustEstablish (e : Entity) : Bool :=
  requiredByDirective e ||
    (e.sector == .privateSector && e.stateRequiresSmallPrivate)

/-- Art. 8(6): resources may be shared for receipt of reports and investigations. -/
def mayShareResources (e : Entity) : Bool :=
  e.sector == .privateSector && e.workers ≥ 50 && e.workers ≤ 249

/-- Art. 26(1): general transposition deadline. -/
def transpositionGeneral : Date := ⟨2021, 12, 17⟩

/-- Art. 26(2): deadline for private entities with 50 to 249 workers. -/
def transpositionMidSize : Date := ⟨2023, 12, 17⟩

/-- Art. 26: date from which national law must impose the Directive's obligation. -/
def obligationDate (e : Entity) : Date :=
  if e.sector == .privateSector && !e.annexFinancialOrPartII && e.workers ≥ 50 &&
      e.workers ≤ 249 then transpositionMidSize else transpositionGeneral

/-- Arts. 8 and 26: the Directive requires internal channels to be in place on `d`. -/
def mustEstablishOn (e : Entity) (d : Date) : Bool :=
  requiredByDirective e && decide (obligationDate e ≤ d)

/-- Art. 8(3): every private entity with 50 or more workers must establish channels. -/
theorem private_fifty (e : Entity) (hs : e.sector = .privateSector) (hw : 50 ≤ e.workers) :
    requiredByDirective e = true := by
  simp [requiredByDirective, hs, hw]

/-- Art. 8(3) and 8(9): the obligation is monotone in the number of workers. -/
theorem required_mono (e : Entity) {n : Nat} (h : e.workers ≤ n)
    (hr : requiredByDirective e = true) :
    requiredByDirective { e with workers := n } = true := by
  unfold requiredByDirective exemptiblePublic at *
  cases hs : e.sector <;> simp only [hs] at hr ⊢
  · by_cases hw : e.workers ≥ 50
    · simp; omega
    · simp [hw] at hr; simp [hr]
  · by_cases hm : e.municipality <;> simp [hm] at hr ⊢ <;> by_cases he : e.stateExemptsSmallPublic <;>
      simp [he] at hr ⊢ <;> omega

/-- Arts. 8 and 26: the obligation on a date is monotone in the number of workers. -/
theorem mustEstablishOn_mono (e : Entity) (d : Date) {n : Nat} (h : e.workers ≤ n)
    (hr : mustEstablishOn e d = true) : mustEstablishOn { e with workers := n } d = true := by
  unfold mustEstablishOn at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hr ⊢
  refine ⟨required_mono e h hr.1, ?_⟩
  have h2 : (obligationDate e).toDays ≤ d.toDays := hr.2
  show (obligationDate { e with workers := n }).toDays ≤ d.toDays
  have hr1 := hr.1
  unfold obligationDate at *
  unfold requiredByDirective at hr1
  cases hs : e.sector <;> simp only [hs] at h2 hr1 ⊢
  · by_cases ha : e.annexFinancialOrPartII
    · simp [ha] at h2 ⊢; exact h2
    · simp [ha] at h2 hr1 ⊢
      by_cases hn : n ≤ 249
      · have : e.workers ≤ 249 := by omega
        have h50 : 50 ≤ n := by omega
        simp [hr1, this] at h2; simp [hn, h50]; omega
      · simp [hn]
        by_cases hw : e.workers ≤ 249
        · simp [hr1, hw] at h2; simp [transpositionGeneral, transpositionMidSize] at h2 ⊢
          have : (⟨2021, 12, 17⟩ : Date).toDays ≤ (⟨2023, 12, 17⟩ : Date).toDays := by decide
          omega
        · simp [hw] at h2; exact h2
  · simp at h2 ⊢; exact h2

/-- Art. 8(4), counterexample to "fewer than 50 workers, no obligation": a financial-services
    entity with 10 workers must establish channels. -/
theorem small_financial_required :
    requiredByDirective ⟨.privateSector, 10, true, false, 0, false, false⟩ = true := rfl

/-- Art. 8(6): resource sharing never removes the obligation itself. -/
theorem sharing_keeps_obligation (e : Entity) (h : mayShareResources e = true) :
    requiredByDirective e = true := by
  simp [mayShareResources] at h
  exact private_fifty e h.1.1 h.1.2

/-- Art. 8(9): a municipality of 8 000 inhabitants with 120 workers may be exempted. -/
theorem small_municipality_exemptible :
    requiredByDirective ⟨.publicSector, 120, false, true, 8000, true, false⟩ = false := rfl

/-- Art. 26: the general deadline precedes the mid-size deadline. -/
theorem transposition_order : transpositionGeneral < transpositionMidSize := by decide

/-! ## Retaliation (Arts. 19 and 21(5)) -/

/-- Art. 19(a) to (o): the listed forms of retaliation; the list is not exhaustive. -/
inductive Measure where
  | dismissal | demotion | transferOrWageCut | trainingWithheld | negativeAssessment
  | disciplinary | coercion | discrimination | noConversionToPermanent | fixedTermNotRenewed
  | harmOrLoss | blacklisting | contractCancelled | licenceCancelled | medicalReferral
  /-- Art. 19: any other detriment ("in particular" introduces the list). -/
  | otherDetriment
  deriving DecidableEq, Repr

/-- Art. 19: the fifteen forms listed in points (a) to (o). -/
def listedMeasures : List Measure :=
  [.dismissal, .demotion, .transferOrWageCut, .trainingWithheld, .negativeAssessment,
   .disciplinary, .coercion, .discrimination, .noConversionToPermanent, .fixedTermNotRenewed,
   .harmOrLoss, .blacklisting, .contractCancelled, .licenceCancelled, .medicalReferral]

/-- Art. 19: fifteen listed forms. -/
theorem listedMeasures_length : listedMeasures.length = 15 := rfl

/-- Art. 21(5): the detriment is presumed retaliatory once the report and the detriment are
    established. -/
def presumedRetaliation (reported detriment : Bool) : Bool := reported && detriment

/-- Art. 21(5): outcome of the proceedings: retaliation is found unless the person who took the
    measure proves duly justified grounds. -/
def retaliationFound (reported detriment justifiedGroundsProved : Bool) : Bool :=
  presumedRetaliation reported detriment && !justifiedGroundsProved

/-- Art. 21(5): the reporting person need not prove causation; the burden is reversed. -/
theorem burden_reversed (justified : Bool) :
    retaliationFound true true justified = !justified := by
  cases justified <;> rfl

/-- Art. 21(5): without a report or without a detriment there is no presumption. -/
theorem no_presumption_without_report (d j : Bool) : retaliationFound false d j = false := rfl

/-! ## Entry into force (Art. 28) -/

/-- Art. 28: publication in OJ L 305 of 26 November 2019. -/
def published : Date := ⟨2019, 11, 26⟩

/-- Art. 28: entry into force on the twentieth day following publication, 16 December 2019. -/
theorem entryIntoForce_date :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = ⟨2019, 12, 16⟩ := by
  decide

/-! ## Non-vacuity -/

/-- Art. 15(1)(a): a worker who reported externally on 6 January 2025, got no acknowledgment and no action,
    and disclosed publicly on 1 June 2025. -/
def witnessDisclosure : Disclosure :=
  ⟨some ⟨2025, 1, 6⟩, none, false, false, ⟨2025, 6, 1⟩, false, false, false⟩

/-- Art. 6(1) with Art. 15(1)(a): the witness qualifies for protection. -/
theorem witness_protected :
    qualifiesForProtection [] ⟨.worker, true, true, true, false, .publicDisclosure witnessDisclosure⟩
      = true := by
  decide

/-- Art. 29 of 32019L1937: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art29Addressees : List String := ["Member States"]

end EuLaw.Social.Whistleblowers

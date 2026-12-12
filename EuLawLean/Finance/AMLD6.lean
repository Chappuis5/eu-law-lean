import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.AMLD

/-!
# Directive (EU) 2024/1640 (sixth Anti-Money Laundering Directive, AMLD6) (partial)

Directive (EU) 2024/1640 of the European Parliament and of the Council of 31 May 2024 on the
mechanisms to be put in place by Member States for the prevention of the use of the financial
system for the purposes of money laundering or terrorist financing, amending Directive (EU)
2019/1937, and amending and repealing Directive (EU) 2015/849, OJ L, 2024/1640, 19.6.2024,
ELI http://data.europa.eu/eli/dir/2024/1640/oj.

## Version used

The original text 32024L1640 (CELLAR). CELLAR records no amending act and no corrigendum, so the
text as published is the text applicable on 11 December 2026. It works together with Regulation
(EU) 2024/1624 (AMLR, the substantive rules for obliged entities) and Regulation (EU) 2024/1620
(AMLA); only this Directive is modelled here. The repealed Directive (EU) 2015/849 is modelled in
`EuLaw.Finance.AMLD`, whose dates, retention rule and sanctions floor are reused and compared.

## Checked figures and rules

* Art. 3(3): national measures extending the AMLR to other sectors are postponed for 6 months
  from the notification, unless they address a serious and present threat; Art. 3(5): report
  within 2 months of the detailed opinion; Art. 3(6): abstention when the Commission intends to
  propose Union action, again unless there is such a threat.
* Art. 8(1): the national risk assessment is reviewed at least every 4 years.
* Art. 54(4): host supervisors may take temporary measures on their own initiative for serious,
  repeated or systematic breaches requiring immediate remedies; Art. 54(5): AMLA gives its opinion
  on a disagreement within 1 month.
* Art. 6(9): checks on senior management and beneficial owners apply to football agents and
  professional football clubs (AMLR Art. 3(3)(n) and (o)) from 10 July 2029.
* Art. 10(1) to (3): the central register is kept in the Member State where the legal entity is
  created, or where the trustee is established or resides or from where the arrangement is
  administered; foreign entities under AMLR Art. 67; one registration suffices for trustees in
  several Member States; AMLR Art. 65 entities excluded.
* Art. 10(5): with no beneficial owner identified, the statement and justification are visible to
  obliged entities only if they report a discrepancy or prove the steps taken.
* Art. 10(9): indication of a link to targeted financial sanctions (entity sanctioned, controlled
  by a sanctioned person, or beneficial owner sanctioned).
* Art. 10(10): action to resolve a reported discrepancy within 30 working days; a mention is kept
  until it is resolved; complex cases are recorded with the steps taken.
* Art. 10(13) and (14): a certificate may be withheld when verification at submission finds
  inconsistencies or errors; after submission it may be suspended, except for typographical
  errors, transliteration or minor inaccuracies.
* Art. 10(20): information available for 5 years after dissolution, extendable in specific cases
  by at most 5 more years.
* Art. 11(1) and (2): immediate, unfiltered, direct and free access for competent authorities,
  self-regulatory bodies, tax authorities, sanctions authorities, AMLA (joint analyses), EPPO,
  OLAF, Europol and Eurojust; Art. 11(3): timely access for obliged entities taking customer due
  diligence; Art. 11(5): notification of the list by 10 October 2026.
* Art. 12(1): persons with a legitimate interest see the name, month and year of birth, country of
  residence and nationality, and the nature and extent of the interest (legal entities) or the
  nature of the interest (express trusts); historical information and the control structure only
  for the categories of Art. 12(2)(a), (b) and (e); Art. 12(2)(a) to (j): the ten categories
  deemed to have a legitimate interest, plus case-by-case access; Art. 12(3): notification by
  10 July 2026; Art. 12(4): journalists and civil society organisations are not identified to the
  beneficial owner; third-country authorities may ask for non-disclosure for at most 5 years,
  extended by at most 1 year at a time.
* Art. 13(2): legitimate interest assessed on function or occupation and, except for Art. 12(2)(a)
  and (b), on the connection with the entity; Art. 13(3): mutual recognition of a verification by
  another Member State; Art. 13(6): from 10 November 2026, response within 12 working days,
  extendable by 12 and by 12 more in case of a sudden high number of requests; access certificate
  for 3 years; subsequent requests answered within 7 working days; Art. 13(7): exhaustive refusal
  grounds (a) to (f), additional information to be considered before refusing on (a), (b), (c) or
  (e), in which case the deadline is extended by 7 working days; Art. 13(10): re-verification not
  earlier than 12 months after access, unless there are reasonable grounds.
* Art. 15: case-by-case exemptions for disproportionate risk or for minors and incapable persons,
  for the access under Arts. 11(3) and 12(1), never against obliged entities of AMLR
  Art. 3(3)(b) that are public officials.
* Art. 16(1) and (3): the centralised automated mechanisms cover payment accounts, bank accounts
  identified by IBAN, virtual IBANs, securities accounts, crypto-asset accounts and safe-deposit
  boxes; Art. 16(2) and (9): immediate and unfiltered access for FIUs and AMLA, timely access for
  supervisors; Art. 16(6): BARIS by 10 July 2029; Art. 16(7): national extra data not searchable
  through BARIS; Art. 16(8): 5 years after closure, plus at most 5.
* Art. 18(1) and (2): single access point to real estate information, free, immediate and direct
  for competent authorities and AMLA; history covering at least the period from 8 July 2019;
  Art. 18(5): notification by 10 October 2029.
* Art. 24(1): suspension or withholding of consent to a transaction for at most 10 working days;
  Art. 24(2): suspension of an account or business relationship for at most 5 working days;
  longer periods only where the FIU traces, seizes, freezes or confiscates assets, with safeguards
  such as a court challenge.
* Art. 26(2): alerts to obliged entities for at most 6 months.
* Art. 31(6): reply to another FIU within 5 working days, 10 in exceptional cases; Art. 31(7):
  urgent requests within 1 working day, extendable to 3.
* Art. 55(1): pecuniary sanctions for serious, repeated or systematic breaches of AMLR Chapters II,
  III and V and Art. 77; Art. 55(2): maximum of at least twice the benefit or EUR 1 000 000,
  whichever is higher; Art. 55(3): credit and financial institutions, at least EUR 10 000 000 or
  10 % of total annual turnover (legal persons) and EUR 5 000 000 (natural persons).
* Art. 56(2)(a) to (g): administrative measures.
* Art. 57(1): periodic penalty payments for measures (b), (d), (e) and (g); Art. 57(3): at most
  3 % of the average daily turnover (legal persons) or 2 % of the average daily income (natural
  persons); Art. 57(4): at most 6 months, plus at most 6 more months.
* Art. 58(1) to (4): publication of sanctions, of measures (c) to (g) for breaches, and of periodic
  penalty payments; delay, anonymity or no publication; 5 years on the website.
* Art. 74: AMLD4 Arts. 30(5) and 31(4) rewritten (legitimate interest), transposition by
  10 July 2025 (Art. 78(1)); Art. 77: repeal of Directive (EU) 2015/849 from 10 July 2027;
  Art. 78(1): transposition by 10 July 2027, Arts. 11, 12, 13 and 15 by 10 July 2026, Art. 18 by
  10 July 2029; Art. 79: entry into force on the twentieth day after publication (9 July 2024).

## Case law

Judgment of 22 November 2022, WM and Sovim, C-37/20 and C-601/20, EU:C:2022:912 (operative part
read on CELLAR in this run): Art. 1(15)(c) of Directive (EU) 2018/843 is invalid in so far as it
required beneficial ownership information on companies and other legal entities to be accessible
in all cases to any member of the general public. Recital 134 of this Directive refers to it.
`generalPublic_no_access` records that no access route here is open to the general public.

## Assumptions

* Art. 55(3) ("by way of derogation from paragraph 2 ... can also be imposed") is read as
  cumulative with Art. 55(2): the national maximum must reach both floors. The reading in which
  Art. 55(3) replaces Art. 55(2) gives a lower floor (`cumulative_ge_derogationOnly`).
* Art. 13(6): the 12 working days run from the receipt of the request, and apply to requests
  received from 10 November 2026; the surge extension is used at most twice (12 plus 12 more
  working days), as the text provides for an extension and one "additional" extension.
* Art. 15: for a minor or a legally incapable person, minority or incapacity is the ground; a
  case-by-case evaluation is still required.
* Art. 24: the period of suspension runs from the day of the suspension, which is not counted
  (Regulation 1182/71); the national period is an input. A longer period with the asset-recovery
  function is modelled as requiring a court challenge, the safeguard the text cites as example.
* Art. 57(4): the additional period of at most 6 months runs from the expiry of the first period,
  so the maximum end is computed as 6 months, then 6 more months, which can differ from 12 months
  at the end of a month (`twoSixMonths_ne_twelve`).
* Art. 58(3)(a) and (b) are not ranked by the text; `publicationMode` tries the delay first, then
  anonymous publication, and (c) no publication only when both are insufficient.
* Art. 12(4)(b) names civil society organisations; academia is treated as part of them, as
  Art. 12(2)(b) defines civil society organisations as including NGOs and academia.
* Money amounts are in euro cents; the average daily turnover or income is an input.
* Dates of the transposition deadlines are used as the dates from which a regime applies; a
  Member State may have transposed earlier.

Pending proposals were not checked against their text; none is modelled.

Not modelled: subject matter and definitions (Arts. 1 and 2), risk assessments and statistics
(Arts. 7 and 9, and Art. 8 beyond its review cycle), templates and implementing acts (Arts. 14
and 17), the establishment and independence of FIUs (Art. 19), the content requirements of
Arts. 4 and 5, the Fundamental Rights Officer and FIU access to information (Arts. 20 to 23), FIU
reports, feedback and cooperation other than the deadlines (Arts. 25, 27 to 30, 32 to 36), the
powers of supervisors, risk-based supervision and supervisory cooperation (Arts. 37 to 52), the
general provisions of Art. 53 and Art. 54(1) to (3), exchange of information, whistleblowing, cooperation and
data protection (Arts. 59 to 70), procedure and final provisions (Arts. 71 to 73, 75, 76, 80).
-/

namespace EuLaw.Finance.AMLD6

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays addWorkingDays_mono
  addWorkingDays_isWorking)

/-- Helper for Arts. 55 and 57: an amount in euros, expressed in cents. -/
def eur (n : Nat) : Nat := n * 100

/-! ## Dates (Arts. 6(9), 11 to 18, 74, 77 to 79) -/

/-- Art. 79: the Directive was published in OJ L, 2024/1640 of 19 June 2024. -/
def published : Date := ⟨2024, 6, 19⟩

/-- Art. 79: entry into force on the twentieth day following that of publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 79: the Directive entered into force on 9 July 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 7, 9⟩ := by decide

/-- Art. 78(1), first subparagraph: general transposition deadline, 10 July 2027. -/
def generalTransposition : Date := ⟨2027, 7, 10⟩

/-- Art. 78(1): transposition deadline of an article of this Directive (Art. 74 by 10 July 2025,
    Arts. 11, 12, 13 and 15 by 10 July 2026, Art. 18 by 10 July 2029, otherwise 10 July 2027).
    Reuses the table of the AMLD4 module. -/
def transposition (article : Nat) : Date := EuLaw.Finance.AMLD.amld6Transposition article

/-- Art. 78(1): the four deadlines. -/
theorem transposition_values :
    transposition 74 = ⟨2025, 7, 10⟩ ∧ transposition 12 = ⟨2026, 7, 10⟩ ∧
    transposition 15 = ⟨2026, 7, 10⟩ ∧ transposition 18 = ⟨2029, 7, 10⟩ ∧
    transposition 55 = generalTransposition := by decide

/-- Art. 78(1): every article other than Art. 18 is due at the latest on the general date. -/
theorem transposition_le_general (a : Nat) (h : a ≠ 18) :
    transposition a ≤ generalTransposition := by
  unfold transposition EuLaw.Finance.AMLD.amld6Transposition
  by_cases h1 : a = 74
  · simp only [h1, ↓reduceIte]; decide
  · by_cases h2 : a = 11 ∨ a = 12 ∨ a = 13 ∨ a = 15
    · simp only [h1, h2, ↓reduceIte]; decide
    · simp only [h1, h2, h, ↓reduceIte]; decide

/-- Art. 77: Directive (EU) 2015/849 is repealed with effect from 10 July 2027, the general
    transposition date. -/
theorem repeal_eq_generalTransposition :
    EuLaw.Finance.AMLD.repealDate = generalTransposition := rfl

/-- Art. 77: on the general transposition date, Directive (EU) 2015/849 is no longer in force. -/
theorem amld4_not_inForce_on_transposition :
    EuLaw.Finance.AMLD.inForce generalTransposition = false := by decide

/-- Art. 11(5): Member States notify the authorities and obliged entities with access by
    10 October 2026. -/
def accessListNotification : Date := ⟨2026, 10, 10⟩

/-- Art. 12(3): Member States notify the public authorities and additional categories with a
    legitimate interest by 10 July 2026. -/
def legitimateInterestNotification : Date := ⟨2026, 7, 10⟩

/-- Art. 13(6): the 12 working day response rule applies from 10 November 2026. -/
def responseRuleStart : Date := ⟨2026, 11, 10⟩

/-- Art. 16(6): BARIS interconnection by 10 July 2029. -/
def barisDeadline : Date := ⟨2029, 7, 10⟩

/-- Art. 18(5): notification of the single access point by 10 October 2029. -/
def realEstateNotification : Date := ⟨2029, 10, 10⟩

/-- Art. 6(9): checks of Art. 6 apply to football agents and professional football clubs from
    10 July 2029. -/
def footballChecksDate : Date := ⟨2029, 7, 10⟩

/-- Arts. 12(3), 11(5), 13(6), 78 and 16(6): the register dates come in order, from the
    transposition of the register articles to BARIS and the real estate access point. -/
theorem register_dates_in_order :
    transposition 74 < transposition 12 ∧ transposition 12 = legitimateInterestNotification ∧
    legitimateInterestNotification < accessListNotification ∧
    accessListNotification < responseRuleStart ∧ responseRuleStart < generalTransposition ∧
    generalTransposition < barisDeadline ∧ barisDeadline = transposition 18 ∧
    transposition 18 < realEstateNotification := by decide

/-- Art. 6(9) with Art. 78(1): whether the Art. 6 checks apply on day `d` to an obliged entity
    (`football` for AMLR Art. 3(3)(n) and (o)). -/
def art6Applies (football : Bool) (d : Date) : Bool :=
  decide (generalTransposition ≤ d) && (!football || decide (footballChecksDate ≤ d))

/-- Art. 6(9): in 2028, football clubs are not yet subject to the Art. 6 checks, banks are. -/
theorem football_checks_later :
    art6Applies true ⟨2028, 1, 1⟩ = false ∧ art6Applies false ⟨2028, 1, 1⟩ = true := by decide

/-- Arts. 74 and 78(1): the rules governing access to beneficial ownership registers on a day. -/
inductive AccessRegime where
  /-- AMLD4 Art. 30(5) as amended by Directive (EU) 2018/843, as limited by WM and Sovim. -/
  | amld5AsLimitedByCourt
  /-- AMLD4 Arts. 30(5) and 31(4) as rewritten by Art. 74 (legitimate interest). -/
  | amld4AsAmendedByArt74
  /-- Arts. 11 to 15 of this Directive. -/
  | amld6Registers
  deriving DecidableEq, Repr

/-- Arts. 74 and 78(1): the access regime on day `d`, by transposition deadline. -/
def accessRegime (d : Date) : AccessRegime :=
  if d < transposition 74 then .amld5AsLimitedByCourt
  else if d < transposition 12 then .amld4AsAmendedByArt74
  else .amld6Registers

/-- Art. 78(1): on 11 December 2026 the access rules of Arts. 11 to 15 apply, although the rest
    of the Directive and the repeal of AMLD4 follow only on 10 July 2027. -/
theorem accessRegime_december_2026 :
    accessRegime ⟨2026, 12, 11⟩ = .amld6Registers ∧ EuLaw.Finance.AMLD.inForce ⟨2026, 12, 11⟩ = true ∧
    accessRegime ⟨2026, 1, 15⟩ = .amld4AsAmendedByArt74 := by decide

/-! ## National measures in other sectors (Art. 3) -/

/-- Art. 3(3): earliest date of adoption of a national measure applying the AMLR to another
    sector, notified on `notified`; no postponement for a serious and present threat. -/
def earliestNationalAdoption (notified : Date) (seriousPresentThreat : Bool) : Date :=
  if seriousPresentThreat then notified else notified.addMonths 6

/-- Art. 3(5): the Member State reports within 2 months of receiving the detailed opinion. -/
def reportDeadline (opinionReceived : Date) : Date := opinionReceived.addMonths 2

/-- Art. 3(3) and (6): whether the Member State may adopt the measure on `today`. -/
def mayAdoptNationalMeasure (notified today : Date)
    (seriousPresentThreat commissionProposesUnionAction : Bool) : Bool :=
  seriousPresentThreat ||
    (decide (earliestNationalAdoption notified false ≤ today) && !commissionProposesUnionAction)

/-- Art. 3(3) and (6): without a serious and present threat, adoption needs the 6 months to have
    elapsed. -/
theorem adoption_needs_six_months (n t : Date) (c : Bool)
    (h : mayAdoptNationalMeasure n t false c = true) : n.addMonths 6 ≤ t := by
  simp [mayAdoptNationalMeasure, earliestNationalAdoption] at h
  exact h.1

/-- Art. 3(6): an announced Union initiative blocks the national measure unless there is a serious
    and present threat. -/
theorem union_action_blocks (n t : Date) : mayAdoptNationalMeasure n t false true = false := by
  simp [mayAdoptNationalMeasure]

/-! ## Risk assessment and supervision (Arts. 8 and 54) -/

/-- Art. 8(1): latest date of the next review of a national risk assessment last reviewed on
    `lastReview` (at least every 4 years; more often if the risk situation so requires). -/
def nraReviewDue (lastReview : Date) : Date := lastReview.addMonths 48

/-- Art. 54(2) to (4): who acts against an establishment in the host Member State. -/
inductive HostAction where
  /-- Art. 54(2): the host supervisor requests compliance and informs the home supervisor. -/
  | requestAndInformHome
  /-- Art. 54(3): the entity failed to act; the home supervisor takes the measures. -/
  | homeSupervisorActs
  /-- Art. 54(4): the host supervisor takes temporary measures on its own initiative. -/
  | hostTemporaryMeasures
  deriving DecidableEq, Repr

/-- Art. 54(2) to (4): the action, given whether the entity complied with the request, and
    whether the breaches are serious, repeated or systematic and require immediate remedies. -/
def hostAction (seriousRepeatedOrSystematic immediateRemedy entityFailedToAct : Bool) :
    HostAction :=
  if seriousRepeatedOrSystematic && immediateRemedy then .hostTemporaryMeasures
  else if entityFailedToAct then .homeSupervisorActs
  else .requestAndInformHome

/-- Art. 54(4): the host acts alone only for serious, repeated or systematic breaches needing
    immediate remedies. -/
theorem host_alone_only_if_serious (s i f : Bool) (h : hostAction s i f = .hostTemporaryMeasures) :
    s = true ∧ i = true := by
  cases s <;> cases i <;> cases f <;> simp_all [hostAction]

/-- Art. 54(5): AMLA gives its opinion within 1 month of a referral of a disagreement. -/
def amlaOpinionDeadline (referred : Date) : Date := referred.addMonths 1

/-! ## Central beneficial ownership registers (Art. 10) -/

/-- Art. 10(1) and (2): the subject of a registration. Member States are numbered. -/
inductive Subject where
  /-- Art. 10(1): a legal entity, created in a Member State. -/
  | legalEntity (createdIn : Nat)
  /-- Art. 10(1) and (3): an express trust or similar arrangement, with the Member States where
      trustees are established or reside, or from where it is administered. -/
  | arrangement (connectedStates : List Nat)
  /-- Art. 10(2): a foreign entity or arrangement registered under AMLR Art. 67. -/
  | foreign (art67State : Nat)
  /-- Art. 10(1), last sentence: entities and arrangements of AMLR Art. 65. -/
  | art65Excluded
  deriving DecidableEq, Repr

/-- Art. 10(1) to (3): the registration obligation is fulfilled by registrations in
    `registeredIn`; for an arrangement, one registration in a connected Member State suffices. -/
def registrationFulfilled (s : Subject) (registeredIn : List Nat) : Bool :=
  match s with
  | .legalEntity c => registeredIn.contains c
  | .arrangement cs => cs.any registeredIn.contains
  | .foreign m => registeredIn.contains m
  | .art65Excluded => true

/-- Art. 10(3): a trust with trustees in two Member States is registered once. -/
theorem trust_registered_once :
    registrationFulfilled (.arrangement [1, 2]) [2] = true ∧
    registrationFulfilled (.legalEntity 1) [2] = false := by decide

/-- Art. 10(5), second subparagraph: an obliged entity sees the statement that there is no
    beneficial owner, and its justification, only if it reports a discrepancy or proves the steps
    it took. -/
def obligedEntitySeesNoOwnerStatement (reportsDiscrepancy proofOfSteps : Bool) : Bool :=
  reportsDiscrepancy || proofOfSteps

/-- Art. 10(9): the links with targeted financial sanctions. -/
structure SanctionsLink where
  /-- Art. 10(9)(a): the entity or arrangement is itself designated. -/
  entityDesignated : Bool
  /-- Art. 10(9)(b): it is controlled by a designated person or entity. -/
  controlledByDesignated : Bool
  /-- Art. 10(9)(c): a beneficial owner is designated. -/
  ownerDesignated : Bool
  deriving DecidableEq, Repr

/-- Art. 10(9), second and third subparagraphs: the register shows the sanctions indication
    while the sanctions are not lifted. -/
def sanctionsIndication (s : SanctionsLink) (lifted : Bool) : Bool :=
  !lifted && (s.entityDesignated || s.controlledByDesignated || s.ownerDesignated)

/-- Art. 10(9): a designated beneficial owner alone triggers the indication. -/
theorem owner_designated_indicated (s : SanctionsLink) (h : s.ownerDesignated = true) :
    sanctionsIndication s false = true := by
  simp [sanctionsIndication, h]

/-- Art. 10(10): day number by which the register must have acted on a discrepancy reported on
    `reported`: 30 working days. -/
def discrepancyDeadline (hol : List Date) (reported : Date) : Nat :=
  addWorkingDays hol reported.toDays 30

/-- Art. 10(10): status of a reported discrepancy on `today`. -/
inductive DiscrepancyStatus where
  /-- Resolved: the mention is removed. -/
  | resolved
  /-- Still within the 30 working days. -/
  | withinDeadline
  /-- Art. 10(10), second subparagraph: complex, recorded with the steps taken. -/
  | complexRecorded
  /-- Neither resolved in time nor recorded as complex. -/
  | breach
  deriving DecidableEq, Repr

/-- Art. 10(10): the status of a discrepancy. -/
def discrepancyStatus (hol : List Date) (reported today : Date)
    (resolved complex stepsRecorded : Bool) : DiscrepancyStatus :=
  if resolved then .resolved
  else if today.toDays ≤ discrepancyDeadline hol reported then .withinDeadline
  else if complex && stepsRecorded then .complexRecorded
  else .breach

/-- Art. 10(10), first subparagraph: the mention of the discrepancy stays until it is resolved. -/
def discrepancyMention (status : DiscrepancyStatus) : Bool := status != .resolved

/-- Art. 10(10): the register always has at least 30 calendar days, and the deadline falls on a
    working day. -/
theorem discrepancyDeadline_bounds (hol : List Date) (r : Date) :
    r.toDays + 30 ≤ discrepancyDeadline hol r ∧
    isWorkingDay hol (discrepancyDeadline hol r) = true :=
  ⟨le_addWorkingDays hol _ 30, addWorkingDays_isWorking hol _ 29⟩

/-- Art. 10(10): within the deadline there is never a breach. -/
theorem no_breach_within_deadline (hol : List Date) (r t : Date) (res c s : Bool)
    (h : t.toDays ≤ discrepancyDeadline hol r) :
    discrepancyStatus hol r t res c s ≠ .breach := by
  unfold discrepancyStatus
  cases res <;> simp [h]

/-- Art. 10(13) and (14): when the verification takes place. -/
inductive VerificationTime where
  /-- Art. 10(13): at the time of submission. -/
  | atSubmission
  /-- Art. 10(14): after submission. -/
  | afterSubmission
  deriving DecidableEq, Repr

/-- Art. 10(13) and (14): what the register may do with the certificate of proof of
    registration. -/
inductive CertificateAction where
  /-- The certificate is issued or stays valid. -/
  | valid
  /-- Art. 10(13): withhold or refuse the certificate. -/
  | withholdOrRefuse
  /-- Art. 10(14): suspend its validity until the information is in order. -/
  | suspend
  deriving DecidableEq, Repr

/-- Art. 10(13) and (14): the action available given the verification result. `minorOnly` means
    the problems are limited to typographical errors, transliteration or minor inaccuracies that
    do not affect the identification of the beneficial owners. -/
def certificateAction (t : VerificationTime) (inconsistent minorOnly : Bool) : CertificateAction :=
  match t with
  | .atSubmission => if inconsistent then .withholdOrRefuse else .valid
  | .afterSubmission => if inconsistent && !minorOnly then .suspend else .valid

/-- Art. 10(14): minor inaccuracies never lead to suspension after submission; the exception is
    not written into Art. 10(13), so at submission the certificate may still be withheld. -/
theorem minor_exception_only_after_submission :
    certificateAction .afterSubmission true true = .valid ∧
    certificateAction .atSubmission true true = .withholdOrRefuse := by decide

/-- Art. 10(20): end of availability of the register data of an entity dissolved on `dissolved`,
    with `extraYears` of additional national retention (capped at 5, as in AMLD4 Art. 40). -/
def registerRetentionEnd (dissolved : Date) (extraYears : Nat) : Date :=
  dissolved.addMonths (12 * EuLaw.Finance.AMLD.retentionYears extraYears)

/-- Art. 10(20): the retention is 5 years, and at most 10 in total. -/
theorem registerRetention_bounds (n : Nat) :
    5 ≤ EuLaw.Finance.AMLD.retentionYears n ∧ EuLaw.Finance.AMLD.retentionYears n ≤ 10 :=
  EuLaw.Finance.AMLD.retentionYears_bounds n

/-! ## Access to beneficial ownership registers (Arts. 11 to 15) -/

/-- Art. 12(2): the categories of persons deemed to have a legitimate interest. -/
inductive LegitimateCategory where
  /-- Art. 12(2)(a): journalism and media connected with the fight against money laundering. -/
  | media
  /-- Art. 12(2)(b): civil society organisations, including NGOs and academia. -/
  | civilSociety
  /-- Art. 12(2)(c): persons likely to enter into a transaction with the entity. -/
  | prospectiveCounterparty
  /-- Art. 12(2)(d): third-country obliged entities performing due diligence. -/
  | thirdCountryObligedEntity
  /-- Art. 12(2)(e): third-country counterparts of AML/CFT competent authorities. -/
  | thirdCountryAuthority
  /-- Art. 12(2)(f): company law authorities under Directive (EU) 2017/1132. -/
  | companyLawAuthority
  /-- Art. 12(2)(g): programme authorities under Regulation (EU) 2021/1060. -/
  | programmeAuthority
  /-- Art. 12(2)(h): authorities implementing the Recovery and Resilience Facility. -/
  | rrfAuthority
  /-- Art. 12(2)(i): public procurement authorities. -/
  | procurementAuthority
  /-- Art. 12(2)(j): providers of AML/CFT products. -/
  | amlProductProvider
  /-- Art. 12(2), second subparagraph: other persons, case by case. -/
  | caseByCase
  deriving DecidableEq, Repr

/-- Arts. 11 and 12: who asks for access. -/
inductive Requester where
  /-- Art. 11(2)(a): competent authorities. -/
  | competentAuthority
  /-- Art. 11(2)(b): self-regulatory bodies performing supervisory functions. -/
  | selfRegulatoryBody
  /-- Art. 11(2)(c): tax authorities. -/
  | taxAuthority
  /-- Art. 11(2)(d): authorities implementing Union restrictive measures. -/
  | sanctionsAuthority
  /-- Art. 11(2)(e): AMLA for joint analyses. -/
  | amla
  /-- Art. 11(2)(f): EPPO. -/
  | eppo
  /-- Art. 11(2)(g): OLAF. -/
  | olaf
  /-- Art. 11(2)(h): Europol and Eurojust providing operational support. -/
  | europolEurojust
  /-- Art. 11(3): an obliged entity, `inCdd` when taking customer due diligence measures;
      `publicOfficial` for obliged entities of AMLR Art. 3(3)(b) that are public officials
      (Art. 15, second subparagraph). -/
  | obligedEntity (inCdd publicOfficial : Bool)
  /-- Arts. 12 and 13: a person of a legitimate interest category, `verified` when the register
      has verified the legitimate interest. -/
  | legitimate (c : LegitimateCategory) (verified : Bool)
  /-- Any member of the general public. -/
  | generalPublic
  deriving DecidableEq, Repr

/-- Arts. 11 and 12: the level of access. -/
inductive AccessLevel where
  /-- No access. -/
  | none
  /-- Art. 12(1): the limited data set for persons with a legitimate interest. -/
  | legitimateInterest
  /-- Art. 11(3): timely access for customer due diligence. -/
  | dueDiligence
  /-- Art. 11(1): immediate, unfiltered, direct and free access. -/
  | full
  deriving DecidableEq, Repr

/-- Art. 11(2): the authorities with full access. -/
def isArt11Authority : Requester → Bool
  | .competentAuthority | .selfRegulatoryBody | .taxAuthority | .sanctionsAuthority | .amla
  | .eppo | .olaf | .europolEurojust => true
  | _ => false

/-- Arts. 11, 12 and 15: the access level, given whether an Art. 15 exemption was granted for the
    beneficial owner concerned. -/
def accessLevel (exempted : Bool) : Requester → AccessLevel
  | .obligedEntity inCdd po =>
      if inCdd && (!exempted || po) then .dueDiligence else .none
  | .legitimate _ verified => if verified && !exempted then .legitimateInterest else .none
  | .generalPublic => .none
  | _ => .full

/-- Art. 11(1) and Art. 15: an exemption never affects the authorities of Art. 11(2). -/
theorem authorities_full (r : Requester) (e : Bool) (h : isArt11Authority r = true) :
    accessLevel e r = .full := by
  cases r <;> simp_all [isArt11Authority, accessLevel]

/-- WM and Sovim (C-37/20 and C-601/20) and Art. 12: the general public has no access, as under
    the amended AMLD4 (`EuLaw.Finance.AMLD.generalPublic_denied`). -/
theorem generalPublic_no_access (e : Bool) :
    accessLevel e .generalPublic = .none ∧ EuLaw.Finance.AMLD.mayAccess e .generalPublic = false :=
  ⟨rfl, rfl⟩

/-- Art. 15, second subparagraph: an exemption cannot be opposed to a notary or other public
    official obliged entity taking due diligence measures. -/
theorem publicOfficial_not_exempted :
    accessLevel true (.obligedEntity true true) = .dueDiligence ∧
    accessLevel true (.obligedEntity true false) = .none := by decide

/-- Art. 15, second subparagraph: a credit institution facing an exemption: under AMLD4 Art. 30(9)
    credit and financial institutions were never exempted; under Art. 15 only public officials
    are protected from exemptions. -/
theorem credit_institution_exemption_changed :
    EuLaw.Finance.AMLD.mayAccess true (.obligedEntity true true) = true ∧
    accessLevel true (.obligedEntity true false) = .none := by decide

/-- Art. 12(1): data items held on a beneficial owner, those listed in Art. 12(1)(a) to (e) and
    others held in the register. -/
inductive BOField where
  | name | monthAndYearOfBirth | countryOfResidence | nationality
  | natureOfInterest | extentOfInterest
  | history | controlStructure
  | fullDateOfBirth | address | identificationNumber
  deriving DecidableEq, Repr

/-- Art. 12(1), second subparagraph: categories with access to historical information and the
    control structure (Art. 12(2)(a), (b) and (e)). -/
def historicalAccess : LegitimateCategory → Bool
  | .media | .civilSociety | .thirdCountryAuthority => true
  | _ => false

/-- Art. 12(1): the data a person of category `c` with a legitimate interest sees, for a legal
    entity or (`trust`) an express trust or similar arrangement. -/
def legitimateInterestField (trust : Bool) (c : LegitimateCategory) : BOField → Bool
  | .name | .monthAndYearOfBirth | .countryOfResidence | .nationality | .natureOfInterest => true
  | .extentOfInterest => !trust
  | .history | .controlStructure => historicalAccess c
  | .fullDateOfBirth | .address | .identificationNumber => false

/-- Art. 12(1): the full date of birth, the address and identification numbers are never shown to
    persons with a legitimate interest. -/
theorem legitimateInterest_no_identifiers (t : Bool) (c : LegitimateCategory) :
    legitimateInterestField t c .fullDateOfBirth = false ∧
    legitimateInterestField t c .address = false ∧
    legitimateInterestField t c .identificationNumber = false := ⟨rfl, rfl, rfl⟩

/-- Art. 12(1)(e): for trusts only the nature of the interest is shown, whereas AMLD4 Art. 31(4)
    as rewritten by Art. 74 still lists its nature and extent. -/
theorem trust_extent_narrowed (c : LegitimateCategory) :
    legitimateInterestField true c .extentOfInterest = false ∧
    EuLaw.Finance.AMLD.minimumLegitimateInterestData .natureAndExtentOfInterest = true :=
  ⟨rfl, rfl⟩

/-- Art. 13(2)(b): the connection with the specific entity is required, except for journalists
    and civil society organisations. -/
def connectionRequired : LegitimateCategory → Bool
  | .media | .civilSociety => false
  | _ => true

/-- Art. 13(2) and (3): whether the legitimate interest is established. The function or
    occupation condition is met by the register's own check or by proof issued by another
    Member State's register (for case-by-case categories only if the Member State applies the
    procedure to them). -/
def legitimateInterestEstablished (c : LegitimateCategory)
    (ownFunctionCheck proofFromOtherRegister recognisesOtherCategories connection : Bool) : Bool :=
  (ownFunctionCheck ||
      (proofFromOtherRegister && (c != .caseByCase || recognisesOtherCategories))) &&
    (!connectionRequired c || connection)

/-- Art. 13(3): a journalist verified in another Member State needs no new check and no link
    with the entity. -/
theorem journalist_recognised :
    legitimateInterestEstablished .media false true false false = true ∧
    legitimateInterestEstablished .prospectiveCounterparty false true false false = false := by
  decide

/-- Art. 12(4): whether the identity of the person consulting may be disclosed to the beneficial
    owner on a request under Art. 15(1)(c) GDPR. -/
def identityDisclosableToOwner (c : LegitimateCategory) (withinNonDisclosure : Bool) : Bool :=
  match c with
  | .media | .civilSociety => false
  | .thirdCountryAuthority => !withinNonDisclosure
  | _ => true

/-- Art. 12(4), fifth subparagraph: a non-disclosure request of a third-country authority, with
    the initial period and the extensions in years. -/
def nonDisclosureValid (initialYears : Nat) (extensions : List Nat) : Bool :=
  decide (initialYears ≤ 5) && extensions.all (fun e => decide (e ≤ 1))

/-- Art. 12(4): total period of non-disclosure in years. -/
def nonDisclosureYears (initialYears : Nat) (extensions : List Nat) : Nat :=
  initialYears + extensions.foldr (· + ·) 0

/-- Art. 12(4): there is no overall cap: repeated justified extensions of one year can exceed any
    number of years. -/
theorem nonDisclosure_unbounded (n : Nat) :
    nonDisclosureValid 5 (List.replicate n 1) = true ∧
    n < nonDisclosureYears 5 (List.replicate n 1) := by
  have hv : ∀ m, (List.replicate m 1).all (fun e => decide (e ≤ 1)) = true := by
    intro m; induction m with
    | zero => rfl
    | succ m ih => simp [List.replicate_succ, ih]
  have hs : ∀ m, (List.replicate m 1).foldr (· + ·) 0 = m := by
    intro m; induction m with
    | zero => rfl
    | succ m ih => simp [List.replicate_succ, ih]; omega
  refine ⟨?_, ?_⟩
  · simp [nonDisclosureValid, hv]
  · simp [nonDisclosureYears, hs]

/-- Art. 13(6), second subparagraph: the surge extension may be used at most twice. -/
def maxSurgeExtensions : Nat := 2

/-- Art. 13(6) and (7): number of working days to answer an application, with the surge
    extensions used and whether additional information was requested. -/
def responseWorkingDays (surgeExtensions : Nat) (additionalInfo : Bool) : Nat :=
  12 + 12 * min surgeExtensions maxSurgeExtensions + (if additionalInfo then 7 else 0)

/-- Art. 13(6) and (7): day number by which the register answers an application received on
    `received`; no Union deadline for applications received before 10 November 2026. -/
def responseDeadline (hol : List Date) (received : Date) (surgeExtensions : Nat)
    (additionalInfo : Bool) : Option Nat :=
  if received < responseRuleStart then none
  else some (addWorkingDays hol received.toDays (responseWorkingDays surgeExtensions additionalInfo))

/-- Art. 13(6) and (7): the answer takes between 12 and 43 working days. -/
theorem responseWorkingDays_bounds (s : Nat) (a : Bool) :
    12 ≤ responseWorkingDays s a ∧ responseWorkingDays s a ≤ 43 := by
  unfold responseWorkingDays maxSurgeExtensions
  cases a <;> simp <;> omega

/-- Art. 13(6): more extensions never shorten the deadline. -/
theorem responseWorkingDays_mono {s t : Nat} (h : s ≤ t) (a : Bool) :
    responseWorkingDays s a ≤ responseWorkingDays t a := by
  unfold responseWorkingDays maxSurgeExtensions
  cases a <;> simp <;> omega

/-- Art. 13(6), fourth subparagraph: a holder of an access certificate is answered within 7
    working days. -/
def subsequentResponseDeadline (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 7

/-- Art. 13(6): a subsequent request is answered no later than a first application. -/
theorem subsequent_faster (hol : List Date) (r : Date) (s : Nat) (a : Bool) :
    subsequentResponseDeadline hol r ≤ addWorkingDays hol r.toDays (responseWorkingDays s a) :=
  addWorkingDays_mono hol _ (by have := (responseWorkingDays_bounds s a).1; omega)

/-- Art. 13(6), fourth subparagraph: the access certificate is valid for 3 years. -/
def accessCertificateExpiry (granted : Date) : Date := granted.addMonths 36

/-- Art. 13(10): the function or occupation may be re-verified not earlier than 12 months after
    access, unless there are reasonable grounds to believe the interest no longer exists. -/
def reverificationAllowed (granted today : Date) (reasonableGrounds : Bool) : Bool :=
  reasonableGrounds || decide (granted.addMonths 12 ≤ today)

/-- Art. 13(7), first subparagraph: the only grounds of refusal. -/
inductive RefusalGround where
  /-- (a) necessary information or documents not provided. -/
  | missingInformation
  /-- (b) legitimate interest not demonstrated. -/
  | noLegitimateInterest
  /-- (c) reasonable concern about use for other purposes. -/
  | misuseConcern
  /-- (d) an Art. 15 exemption applies. -/
  | art15Exemption
  /-- (e) the interest recognised by another register does not extend to the purpose. -/
  | recognitionDoesNotExtend
  /-- (f) applicant in a third country and Chapter V GDPR not complied with. -/
  | thirdCountryTransfer
  deriving DecidableEq, Repr

/-- Art. 13(7), second subparagraph: grounds before which the register considers requesting
    additional information. -/
def considerFurtherInfoFirst : RefusalGround → Bool
  | .art15Exemption | .thirdCountryTransfer => false
  | _ => true

/-- Art. 13(7): a refusal is lawful only on a listed ground, and for grounds (a), (b), (c) and
    (e) after considering a request for additional information. -/
def refusalLawful (g : Option RefusalGround) (consideredFurtherInfo : Bool) : Bool :=
  match g with
  | none => false
  | some g => !considerFurtherInfoFirst g || consideredFurtherInfo

/-- Art. 13(7): the list is exhaustive; a refusal without a listed ground is never lawful. -/
theorem refusal_needs_ground (b : Bool) : refusalLawful none b = false := rfl

/-- Art. 15: facts on an exemption request. -/
structure ExemptionCase where
  /-- Disproportionate risk of fraud, kidnapping, blackmail, extortion, harassment, violence or
      intimidation. -/
  disproportionateRisk : Bool
  /-- The beneficial owner is a minor or otherwise legally incapable. -/
  minorOrIncapable : Bool
  /-- A detailed case-by-case evaluation was made. -/
  caseByCaseEvaluation : Bool
  deriving DecidableEq, Repr

/-- Art. 15, first subparagraph: an exemption may be granted. -/
def exemptionGrantable (e : ExemptionCase) : Bool :=
  (e.disproportionateRisk || e.minorOrIncapable) && e.caseByCaseEvaluation

/-- Art. 15: no blanket exemptions without a case-by-case evaluation. -/
theorem no_blanket_exemption (r m : Bool) : exemptionGrantable ⟨r, m, false⟩ = false := by
  simp [exemptionGrantable]

/-! ## Bank account registers (Art. 16) -/

/-- Art. 16(1): the accounts and boxes covered by the centralised automated mechanisms. -/
inductive AccountKind where
  | paymentAccount | bankAccountIBAN | virtualIBAN | securitiesAccount | cryptoAssetAccount
  | safeDepositBox
  deriving DecidableEq, Repr

/-- Art. 16(2) and (9): who may access the mechanisms and BARIS. -/
inductive BankRegisterUser where
  | fiu | amlaJointAnalysis | supervisor | otherAuthority
  deriving DecidableEq, Repr

/-- Art. 16(2) and (9): the kind of access. -/
inductive BankAccess where
  | none | timely | immediateUnfiltered
  deriving DecidableEq, Repr

/-- Art. 16(2) and (9): the access granted by this Directive. -/
def bankRegisterAccess : BankRegisterUser → BankAccess
  | .fiu | .amlaJointAnalysis => .immediateUnfiltered
  | .supervisor => .timely
  | .otherAuthority => .none

/-- Art. 16(5) and (7): information is searchable through BARIS only if it is an Art. 16(3) item,
    not additional national data. -/
def barisSearchable (art16_3Item : Bool) : Bool := art16_3Item

/-- Art. 16(8): end of availability of account data after closure on `closed`. -/
def accountDataEnd (closed : Date) (extraYears : Nat) : Date :=
  closed.addMonths (12 * EuLaw.Finance.AMLD.retentionYears extraYears)

/-- Art. 16(8) and Art. 10(20): the same retention rule for account and register data. -/
theorem account_register_same_retention (d : Date) (n : Nat) :
    accountDataEnd d n = registerRetentionEnd d n := rfl

/-! ## Real estate information (Art. 18) -/

/-- Art. 18(1): who has access to the single access point. -/
inductive RealEstateUser where
  | competentAuthority | amlaJointAnalysis | obligedEntity | generalPublic
  deriving DecidableEq, Repr

/-- Art. 18(1): immediate, direct and free access for competent authorities and AMLA only. -/
def realEstateAccess : RealEstateUser → Bool
  | .competentAuthority | .amlaJointAnalysis => true
  | _ => false

/-- Art. 18(2), third subparagraph: the history must reach back at least to 8 July 2019. -/
def realEstateHistoryStart : Date := ⟨2019, 7, 8⟩

/-- Art. 18(2): a history starting on `coveredFrom` is long enough. -/
def realEstateHistoryCompliant (coveredFrom : Date) : Bool :=
  decide (coveredFrom ≤ realEstateHistoryStart)

/-- Art. 18(2): items to be made available (points (a) to (e)). -/
inductive RealEstateItem where
  | cadastralReference | location | area | propertyType
  | ownerName | entityIdentifiers | arrangementIdentifiers | acquisitionPrice | entitlements
  | mortgages | judicialRestrictions | propertyRights | otherGuarantees
  | history | documents
  deriving DecidableEq, Repr

/-- Art. 18(2): the minimum content, item by item, for a property in a parcel (each property of
    a parcel with several properties is covered). -/
def realEstateMinimum : List RealEstateItem :=
  [.cadastralReference, .location, .area, .propertyType, .ownerName, .entityIdentifiers,
   .arrangementIdentifiers, .acquisitionPrice, .entitlements, .mortgages, .judicialRestrictions,
   .propertyRights, .otherGuarantees, .history, .documents]

/-- Art. 18(2): every item is part of the minimum content. -/
theorem realEstateMinimum_complete (i : RealEstateItem) : i ∈ realEstateMinimum := by
  cases i <;> simp [realEstateMinimum]

/-! ## FIUs (Arts. 24, 26 and 31) -/

/-- Art. 24: what is suspended. -/
inductive SuspensionObject where
  /-- Art. 24(1): suspension or withholding of consent to a transaction. -/
  | transaction
  /-- Art. 24(2): suspension of a bank, payment or crypto-asset account or business
      relationship. -/
  | accountOrRelationship
  deriving DecidableEq, Repr

/-- Art. 24(1), fourth subparagraph, and (2), second subparagraph: the maximum period, in
    working days, for the FIU's analytical work. -/
def suspensionCap : SuspensionObject → Nat
  | .transaction => 10
  | .accountOrRelationship => 5

/-- Art. 24: a national period of `days` working days complies; a longer period requires the
    asset-recovery function and safeguards such as a court challenge. -/
def suspensionPeriodCompliant (o : SuspensionObject) (days : Nat)
    (assetRecoveryFunction courtChallenge : Bool) : Bool :=
  decide (days ≤ suspensionCap o) || (assetRecoveryFunction && courtChallenge)

/-- Art. 24: day number at the end of which a suspension imposed on `imposed` for `days` working
    days ends (unless lifted earlier, Art. 24(1), fifth subparagraph). -/
def suspensionEnd (hol : List Date) (imposed : Date) (days : Nat) : Nat :=
  addWorkingDays hol imposed.toDays days

/-- Art. 24: an account can be frozen for a shorter time than a transaction. -/
theorem account_cap_lt_transaction :
    suspensionCap .accountOrRelationship < suspensionCap .transaction := by decide

/-- Art. 24: without the asset-recovery function, a compliant suspension ends at the latest after
    10 working days. -/
theorem suspension_bounded (hol : List Date) (i : Date) (o : SuspensionObject) (d : Nat) (c : Bool)
    (h : suspensionPeriodCompliant o d false c = true) :
    suspensionEnd hol i d ≤ addWorkingDays hol i.toDays 10 := by
  simp [suspensionPeriodCompliant] at h
  apply addWorkingDays_mono
  cases o <;> simp [suspensionCap] at h <;> omega

/-- Art. 26(2): alerts to obliged entities apply for at most 6 months. -/
def alertPeriodCompliant (issued expires : Date) : Bool := decide (expires ≤ issued.addMonths 6)

/-- Art. 31(6) and (7): kind of request between FIUs. -/
inductive FiuRequest where
  /-- Art. 31(6): ordinary request. -/
  | ordinary
  /-- Art. 31(7): exceptional, justified and urgent request. -/
  | urgent
  deriving DecidableEq, Repr

/-- Art. 31(6) and (7): working days to reply, with or without the extension (10 instead of 5 in
    exceptional cases; 3 instead of 1 for urgent requests). -/
def fiuReplyDays (k : FiuRequest) (extended : Bool) : Nat :=
  match k, extended with
  | .ordinary, false => 5
  | .ordinary, true => 10
  | .urgent, false => 1
  | .urgent, true => 3

/-- Art. 31(6) and (7): day number by which the requested FIU replies. -/
def fiuReplyDeadline (hol : List Date) (received : Date) (k : FiuRequest) (extended : Bool) : Nat :=
  addWorkingDays hol received.toDays (fiuReplyDays k extended)

/-- Art. 31(7): an urgent reply is always due no later than an ordinary one. -/
theorem urgent_not_later (hol : List Date) (r : Date) (e e' : Bool) :
    fiuReplyDeadline hol r .urgent e ≤ fiuReplyDeadline hol r .ordinary e' := by
  apply addWorkingDays_mono
  cases e <;> cases e' <;> decide

/-! ## Pecuniary sanctions, administrative measures and periodic penalty payments
    (Arts. 55 to 58) -/

/-- Art. 55(1): the provisions of the AMLR breached. -/
inductive AmlrProvision where
  /-- Chapter II (internal policies, procedures and controls). -/
  | chapterII
  /-- Chapter III (customer due diligence). -/
  | chapterIII
  /-- Chapter V (reporting obligations). -/
  | chapterV
  /-- Art. 77 (record retention). -/
  | art77
  /-- Any other provision of the AMLR or of Regulation (EU) 2023/1113. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 55(1): a breach. -/
structure Breach where
  provision : AmlrProvision
  serious : Bool
  repeated : Bool
  systematic : Bool
  deriving DecidableEq, Repr

/-- Art. 55(1), first subparagraph: a pecuniary sanction must be available (and the minimum
    maxima of Art. 55(2) and (3) apply). -/
def mandatorySanction (b : Breach) : Bool :=
  b.provision != .other && (b.serious || b.repeated || b.systematic)

/-- Art. 55(3): the person held responsible. -/
inductive Offender where
  /-- Art. 55(3)(a): a credit or financial institution that is a legal person, with its total
      annual turnover in cents (consolidated for a group). -/
  | creditFinancialLegal (turnover : Nat)
  /-- Art. 55(3)(b): a natural person, for a credit or financial institution. -/
  | creditFinancialNatural
  /-- Art. 55(2): any other obliged entity or person. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 55(2): at least twice the benefit (where it can be determined) or EUR 1 000 000,
    whichever is higher. -/
def generalFloor (benefit : Option Nat) : Nat := max (2 * benefit.getD 0) (eur 1000000)

/-- Art. 55(3): the floor for credit and financial institutions alone. -/
def financialFloor : Offender → Nat
  | .creditFinancialLegal t => max (eur 10000000) (t / 10)
  | .creditFinancialNatural => eur 5000000
  | .other => 0

/-- Arts. 55(2) to (4): the national maximum must reach this amount (cents); Member States may go
    higher. Assumption: Art. 55(3) is cumulative with Art. 55(2). -/
def minimumMaximum (o : Offender) (benefit : Option Nat) : Nat :=
  max (generalFloor benefit) (financialFloor o)

/-- Art. 55(4): a national maximum complies when it reaches the minimum maximum. -/
def nationalMaxCompliant (nationalMax : Nat) (o : Offender) (benefit : Option Nat) : Bool :=
  decide (minimumMaximum o benefit ≤ nationalMax)

/-- Art. 55(3) read as replacing Art. 55(2) for credit and financial institutions (rejected
    reading, for comparison). -/
def derogationOnly (o : Offender) (benefit : Option Nat) : Nat :=
  match o with
  | .other => generalFloor benefit
  | _ => financialFloor o

/-- Art. 55: the cumulative reading never gives a lower floor than the derogation-only reading. -/
theorem cumulative_ge_derogationOnly (o : Offender) (b : Option Nat) :
    derogationOnly o b ≤ minimumMaximum o b := by
  cases o <;> simp only [derogationOnly, minimumMaximum] <;>
    first | exact Nat.le_max_right _ _ | exact Nat.le_max_left _ _

/-- Art. 55: the readings differ when twice the benefit exceeds the financial floor. -/
theorem readings_differ :
    derogationOnly (.creditFinancialLegal (eur 50000000)) (some (eur 20000000)) = eur 10000000 ∧
    minimumMaximum (.creditFinancialLegal (eur 50000000)) (some (eur 20000000)) =
      eur 40000000 := by decide

/-- Art. 55(2): the floor is always at least EUR 1 000 000 and twice the benefit. -/
theorem minimumMaximum_ge_general (o : Offender) (b : Nat) :
    eur 1000000 ≤ minimumMaximum o (some b) ∧ 2 * b ≤ minimumMaximum o (some b) := by
  simp [minimumMaximum, generalFloor, eur]; omega

/-- Art. 55(3)(a): credit and financial institutions face at least EUR 10 000 000 and 10 % of
    turnover. -/
theorem minimumMaximum_financial (t : Nat) (b : Option Nat) :
    eur 10000000 ≤ minimumMaximum (.creditFinancialLegal t) b ∧
    t / 10 ≤ minimumMaximum (.creditFinancialLegal t) b := by
  simp [minimumMaximum, financialFloor, eur]; omega

/-- Art. 55(2): the floor grows with the benefit. -/
theorem minimumMaximum_mono_benefit (o : Offender) {a b : Nat} (h : a ≤ b) :
    minimumMaximum o (some a) ≤ minimumMaximum o (some b) := by
  simp [minimumMaximum, generalFloor]; omega

/-- Art. 55(3)(a): the floor grows with the turnover. -/
theorem minimumMaximum_mono_turnover (b : Option Nat) {s t : Nat} (h : s ≤ t) :
    minimumMaximum (.creditFinancialLegal s) b ≤ minimumMaximum (.creditFinancialLegal t) b := by
  have : s / 10 ≤ t / 10 := Nat.div_le_div_right h
  simp [minimumMaximum, financialFloor]; omega

/-- Helper for Art. 55: the corresponding offender under AMLD4 Art. 59(3), amounts in euros. -/
def toAMLD : Offender → EuLaw.Finance.AMLD.Offender
  | .creditFinancialLegal t => .creditOrFinancialLegal (t / 100)
  | .creditFinancialNatural => .creditOrFinancialNatural
  | .other => .other

/-- Art. 55 compared with AMLD4 Art. 59: the AMLD6 floor (cents) is never lower than the AMLD4
    floor (euros, converted). -/
theorem floor_ge_amld4 (o : Offender) (b : Nat) :
    100 * EuLaw.Finance.AMLD.minimumMaximum (toAMLD o) (some (b / 100)) ≤
      minimumMaximum o (some b) := by
  cases o <;> simp [toAMLD, EuLaw.Finance.AMLD.minimumMaximum, minimumMaximum, generalFloor,
    financialFloor, eur] <;> omega

/-- Art. 55(3)(a): a bank with EUR 60 million turnover: the AMLD4 floor was EUR 6 million (10 %
    of turnover above EUR 5 million), AMLD6 raises it to EUR 10 million. -/
theorem bank_floor_raised :
    EuLaw.Finance.AMLD.minimumMaximum (.creditOrFinancialLegal 60000000) none = 6000000 ∧
    minimumMaximum (.creditFinancialLegal (eur 60000000)) none = eur 10000000 := by decide

/-- Art. 56(2)(a) to (g): administrative measures. -/
inductive Measure where
  /-- (a) recommendations. -/
  | recommendation
  /-- (b) order to comply, including specific corrective measures. -/
  | orderToComply
  /-- (c) public statement. -/
  | publicStatement
  /-- (d) order to cease the conduct and desist from repetition. -/
  | ceaseAndDesist
  /-- (e) restriction of business, operations or network, or divestment. -/
  | restrictBusiness
  /-- (f) withdrawal or suspension of the authorisation. -/
  | withdrawAuthorisation
  /-- (g) changes in the governance structure. -/
  | governanceChange
  deriving DecidableEq, Repr

/-- Art. 57(1): measures whose non-compliance may be enforced by periodic penalty payments
    (points (b), (d), (e) and (g)). -/
def periodicPenaltyAvailable : Measure → Bool
  | .orderToComply | .ceaseAndDesist | .restrictBusiness | .governanceChange => true
  | _ => false

/-- Art. 57(3): maximum periodic penalty payment per day (cents): 3 % of the average daily
    turnover for legal persons, 2 % of the average daily income for natural persons. -/
def periodicPenaltyCap (legalPerson : Bool) (averageDaily : Nat) : Nat :=
  if legalPerson then averageDaily * 300 / 10000 else averageDaily * 200 / 10000

/-- Art. 57(3): for the same base, the cap for natural persons is not higher. -/
theorem periodicPenaltyCap_natural_le (a : Nat) :
    periodicPenaltyCap false a ≤ periodicPenaltyCap true a := by
  simp [periodicPenaltyCap]; omega

/-- Art. 57(4): the latest date until which periodic penalty payments may run after a decision on
    `decision`, with or without the additional period. -/
def periodicPenaltyEnd (decision : Date) (additional : Bool) : Date :=
  if additional then (decision.addMonths 6).addMonths 6 else decision.addMonths 6

/-- Art. 57(4): six months and six more months is not always twelve months (31 August). -/
theorem twoSixMonths_ne_twelve :
    periodicPenaltyEnd ⟨2026, 8, 31⟩ true ≠ (⟨2026, 8, 31⟩ : Date).addMonths 12 := by decide

/-- Art. 58(1): kind of decision. -/
inductive Decision where
  /-- A pecuniary sanction. -/
  | pecuniary
  /-- An administrative measure, `forBreach` when applied under Art. 56(1)(a). -/
  | measure (m : Measure) (forBreach : Bool)
  /-- A periodic penalty payment. -/
  | periodicPenalty
  deriving DecidableEq, Repr

/-- Art. 58(1): decisions to be published: pecuniary sanctions, measures of Art. 56(2)(c) to (g)
    applied for breaches, and periodic penalty payments. -/
def mustPublish : Decision → Bool
  | .pecuniary | .periodicPenalty => true
  | .measure .recommendation _ | .measure .orderToComply _ => false
  | .measure _ forBreach => forBreach

/-- Art. 58(3): how the decision is published. -/
inductive PublicationMode where
  | named | delayed | anonymous | notPublished
  deriving DecidableEq, Repr

/-- Art. 58(3), second subparagraph: publication when naming the person is disproportionate or
    publication jeopardises financial stability or an investigation; `delayWorks` and
    `anonymityWorks` say whether options (a) and (b) suffice. -/
def publicationMode (problem delayWorks anonymityWorks : Bool) : PublicationMode :=
  if !problem then .named
  else if delayWorks then .delayed
  else if anonymityWorks then .anonymous
  else .notPublished

/-- Art. 58(3)(c): no publication at all only when neither delay nor anonymity suffices. -/
theorem notPublished_last_resort (p d a : Bool) (h : publicationMode p d a = .notPublished) :
    p = true ∧ d = false ∧ a = false := by
  cases p <;> cases d <;> cases a <;> simp_all [publicationMode]

/-- Art. 58(4): publication stays on the website for 5 years, as under AMLD4 Art. 60(3). -/
def publicationEnd (published : Date) : Date := EuLaw.Finance.AMLD.publicationEnd published

/-- Art. 58(4): 5 years are 60 months. -/
theorem publicationEnd_eq (d : Date) : publicationEnd d = d.addMonths 60 := rfl

/-- Non-vacuity: a serious breach of customer due diligence by a bank requires a sanction whose
    maximum reaches EUR 10 million; a minor one does not fall under Art. 55(1). -/
theorem sanction_witness :
    mandatorySanction ⟨.chapterIII, true, false, false⟩ = true ∧
    mandatorySanction ⟨.chapterIII, false, false, false⟩ = false ∧
    nationalMaxCompliant (eur 10000000) (.creditFinancialLegal (eur 80000000)) none = true ∧
    nationalMaxCompliant (eur 5000000) (.creditFinancialLegal (eur 80000000)) none = false := by
  decide

/-- Art. 80 of 32024L1640: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art80Addressees : List String := ["Member States"]

end EuLaw.Finance.AMLD6

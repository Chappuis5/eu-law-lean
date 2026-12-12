import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.PostingOfWorkers

/-!
# Directive 2014/67/EU: enforcement of the Posting of Workers Directive

Source: Directive 2014/67/EU of the European Parliament and of the Council of 15 May 2014 on the
enforcement of Directive 96/71/EC concerning the posting of workers in the framework of the
provision of services and amending Regulation (EU) No 1024/2012 on administrative cooperation
through the Internal Market Information System ("the IMI Regulation"), OJ L 159, 28.5.2014,
p. 11, ELI <http://data.europa.eu/eli/dir/2014/67/oj>, CELEX 32014L0067.

Version used: the original text `32014L0067`, retrieved from CELLAR on 11 December 2026. CELLAR
records no amending act and no corrigendum, so the original text is the text in force. Art. 22
amends the Annex to Regulation (EU) No 1024/2012 (IMI), not the other way round: there is no
"IMI amendment" of this Directive. Directive (EU) 2018/957 amended Directive 96/71/EC but left
this Directive untouched (hence Art. 12(1) still speaks of "minimum rates of pay"). Directive
(EU) 2020/1057 lays down, for drivers in road transport, its own administrative requirements in
derogation from Art. 9 of this Directive without amending its text; that regime is not modelled.

Pending, not modelled: the Commission proposal COM(2024) 531 of 13 November 2024
(2024/0301(COD)) for a Regulation on a public interface connected to IMI for the declaration of
posting of workers, amending Regulation (EU) No 1024/2012 (read from CELLAR, `52024PC0531`). It
does not amend this Directive; whether it was adopted by 11 December 2026 was not verified.

The Directive enforces Directive 96/71/EC, modelled in `EuLaw.Social.PostingOfWorkers`; its
`Situation` (measure, host State, first and last day of the posting, building work of the Annex)
and its pay types `HostPay` and `Pay` are reused here.

## Checked figures and rules

* Art. 1(1): common framework for the enforcement of Directive 96/71/EC, without prejudice to its
  scope. Art. 1(2): no effect on the right to strike or to take collective action.
* Art. 2(b), (c): requesting authority and requested authority (Chapter VI).
* Art. 4(1): overall assessment of all factual elements; the elements are indicative factors and
  are not considered in isolation. Art. 4(2)(a) to (e): elements for an undertaking genuinely
  performing substantial activities in the Member State of establishment. Art. 4(3)(a) to (g):
  elements for a worker temporarily working in another Member State. Art. 4(4): failing one or
  more elements does not automatically preclude a posting. Art. 4(5): the same elements may be
  used to determine whether a person is a worker (Art. 2(2) of Directive 96/71).
* Art. 5(2)(a) to (f): single official national website, information on collective agreements,
  languages and leaflet, contact person at the liaison office, country fiches. Art. 5(4):
  collective agreements made available. Art. 5(5): bodies for general information.
* Art. 6(6)(a): in urgent cases requiring the consultation of registers, a reply as soon as
  possible and at most two working days from receipt; the reason for urgency is stated in the
  request. Art. 6(6)(b): otherwise at most 25 working days from receipt, unless a shorter limit
  is mutually agreed. Art. 6(9): free of charge.
* Art. 7(1): inspection during the posting is the responsibility of the host Member State.
  Art. 7(6): no duty of the Member State of establishment to carry out checks in the territory of
  the host Member State.
* Art. 9(1)(a) to (f): the control measures that Member States may impose, if justified and
  proportionate: a simple declaration at the latest at the commencement of the service provision
  with the contents (i) to (vi); keeping documents during the posting; delivering them after the
  posting on request; translation; a liaison person; a contact person for collective bargaining,
  who need not be present in the host Member State. Art. 9(2): other measures only where the
  existing ones are not sufficient or efficient, and if justified and proportionate.
* Art. 10(1), (2): inspections based primarily on a risk assessment (random checks remain
  possible), not discriminatory or disproportionate; the risk factors listed.
* Art. 11(6)(a) to (d): outstanding net remuneration, back-payments of taxes or contributions,
  refund of excessive accommodation costs, employer's contributions to common funds, also after
  the worker's return.
* Art. 12(1): Member States may make the contractor of which the employer is a direct
  subcontractor liable, in addition to or in place of the employer, for outstanding net
  remuneration corresponding to the minimum rates of pay and contributions to common funds.
  Art. 12(2): for the activities in the Annex to Directive 96/71 (building work) such liability
  is mandatory. Art. 12(3): limited to rights acquired under the contract between the contractor
  and the subcontractor. Art. 12(4): more stringent rules and other sectors allowed. Art. 12(5):
  due diligence may exonerate. Art. 12(6): other enforcement measures instead of Art. 12(2).
* Art. 13: Chapter VI applies to financial administrative penalties and fines imposed on a
  service provider established in a Member State for failure to comply with the posting rules in
  another Member State; not to penalties under Framework Decision 2005/214/JHA, Regulation (EC)
  No 44/2001 or Decision 2006/325/EC.
* Art. 15(1): recovery of a penalty not subject to further appeal, or notification of a
  decision. Art. 15(2), third subparagraph: no request while the penalty is contested in the
  requesting Member State. Art. 15(3): recognition without further formality.
* Art. 16(3): notification of the service provider as soon as possible and no later than one
  month of receipt of the request.
* Art. 17, first paragraph: no obligation to execute an incomplete request (recovery or
  notification). Second paragraph: a request for recovery may be refused where (a) the costs are
  disproportionate, (b) the overall penalty is below EUR 350 or the equivalent, (c) fundamental
  rights or constitutional principles are not respected.
* Art. 18(1): suspension where the penalty is challenged; the challenge is brought in the
  requesting Member State. Art. 18(2): disputes on enforcement measures go to the requested
  Member State.
* Art. 19(1): amounts recovered accrue to the requested authority, converted at the rate of the
  date when the penalty was imposed. Art. 19(2): no reimbursement of costs between Member States.
* Art. 20: effective, proportionate and dissuasive penalties, notified by 18 June 2016.
* Art. 21(1): cooperation under Arts. 6, 7, 10(3) and 14 to 18 through IMI.
* Art. 23(1): transposition by 18 June 2016. Art. 24(1): Commission report by 18 June 2019.
  Art. 25: entry into force on the twentieth day following publication (17 June 2014).

## Case law (operative parts read from CELLAR on 11 December 2026)

Both judgments interpret Art. 56 TFEU, not this Directive; they are context for Arts. 9 and 20.

* C-33/17 Čepelnik (Grand Chamber, 13 November 2018): Art. 56 TFEU precludes legislation under
  which the authorities can order a commissioning party in the host Member State to suspend
  payments to its contractor established in another Member State, or to pay a security equal to
  the price still owed, to guarantee a fine that might be imposed on that contractor.
* C-64/18 Maksimovic (12 September 2019): Art. 56 TFEU precludes legislation which, for breaches
  of obligations on administrative permits and wage records, provides for fines not lower than a
  predefined minimum, applied cumulatively per worker without an upper limit, with a
  contribution to court costs of 20 % if the appeal is dismissed, and replaced by custodial
  sentences in case of non-payment.

## Assumptions

* Art. 4: each factual element is an input ("points towards a genuine posting" or not). The
  overall assessment is the competent authority's and is also an input (`Findings`); the model
  only states the constraint of Art. 4(1) and (4) that no element is decisive on its own. The
  `majority` rule is an illustration that the constraint can be met, not the law.
* Art. 4: a negative finding under Art. 4(2) (no genuine establishment) is read as the
  undertaking not being "established in a Member State" under Art. 1(1) of Directive 96/71, a
  negative finding under Art. 4(3) as the work not being for a limited period (Art. 2(1) of that
  Directive), and Art. 4(5) as the worker test of its Art. 2(2). What law then applies (Rome I)
  is not modelled.
* Art. 6(6)(a) applies only if the request is urgent, requires the consultation of registers and
  states the reason for the urgency; otherwise point (b) applies. "From the receipt" is read
  under Regulation 1182/71: the day of receipt is not counted, and the n-th working day after it
  ends the period (`addWorkingDays`). An agreed limit can only shorten the 25 working days; it
  does not apply to point (a).
* Art. 9(1)(a): "the commencement of the service provision" is the first day of the posting
  (`Situation.start`); a declaration filed on that day is in time.
* Art. 12: "minimum rates of pay" is `HostPay.minimumRate` of the 96/71 module; the shortfall is
  computed against `Pay.counted`. Amounts are in cents and are those acquired under the contract
  between the contractor and the subcontractor (Art. 12(3)); the model does not split them by
  period. The Annex activities are `Situation.buildingWork`.
* Art. 16(3): "no later than one month of receipt" is a period of one month from the day of
  receipt under Regulation 1182/71 (`periodEnd`).
* Art. 17(b): the amount is the overall penalty in euro cents, or its equivalent in euro cents
  for another currency; "below" is strict, so EUR 350 itself is not a ground.
* Art. 20, C-64/18: the precluded combination is modelled as all four features together, with a
  cost contribution of at least 20 %; the judgment says nothing on each feature alone.

Not modelled: Art. 3 (designation of authorities), Art. 6(1) to (5), (7), (8), (10) (general
principles of cooperation), Art. 8 (accompanying measures), Art. 9(3) to (5), Art. 11(1) to (5)
(complaints, standing of trade unions, protection against unfavourable treatment) except as
inputs, Art. 12(7) and (8) (information of the Commission), Art. 14 (designation for Chapter
VI), Art. 16(1) and (2) (contents of the uniform instrument, one input), Art. 21(2) and (3)
(bilateral agreements), Art. 22 (amendment of the IMI Regulation), Art. 26 (addressees).
-/

namespace EuLaw.Social.PostingEnforcement

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Social.PostingOfWorkers (Situation MemberState HostPay Pay Options)

/-- Helper for Art. 6(6): working days, from `EuLaw.Institutions.AccessToDocuments` (the `k`-th
    working day after day number `start`). -/
abbrev addWorkingDays := EuLaw.Institutions.AccessToDocuments.addWorkingDays

/-! ## Dates (Arts. 20, 23, 24 and 25) -/

/-- Art. 26 (closing formula): adopted at Brussels on 15 May 2014. -/
def adopted : Date := ⟨2014, 5, 15⟩

/-- Art. 25: published in OJ L 159 of 28 May 2014, p. 11. -/
def published : Date := ⟨2014, 5, 28⟩

/-- Art. 25: entry into force on the twentieth day following that of publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 23(1): transposition by 18 June 2016. -/
def transposition : Date := ⟨2016, 6, 18⟩

/-- Art. 20: notification of the national rules on penalties by 18 June 2016. -/
def penaltiesNotification : Date := ⟨2016, 6, 18⟩

/-- Art. 24(1): Commission report on application and implementation by 18 June 2019. -/
def reviewReport : Date := ⟨2019, 6, 18⟩

/-- Art. 25: the Directive entered into force on 17 June 2014. -/
theorem inForce_eq : inForce = ⟨2014, 6, 17⟩ := by decide

/-- Arts. 23 to 25: entry into force, transposition and review follow each other, and the
    penalties of Art. 20 are notified on the transposition date. -/
theorem dates_in_order :
    published < inForce ∧ inForce < transposition ∧ transposition < reviewReport ∧
    penaltiesNotification = transposition := by decide

/-! ## Roles (Art. 2) and subject matter (Art. 1) -/

/-- Art. 2(b), (c): the competent authority's role in a request under Chapter VI. -/
inductive AuthorityRole where
  /-- Art. 2(b): the authority which makes the request. -/
  | requesting
  /-- Art. 2(c): the authority to which the request is made. -/
  | requested
  deriving DecidableEq, Repr

/-- Art. 1(2): the Directive does not affect the right or freedom to strike or to take other
    collective action; the model has no rule restricting it. -/
def affectsRightToStrike : Bool := false

/-! ## Genuine posting (Art. 4) -/

/-- Art. 4(2)(a) to (e): factual elements on whether the undertaking genuinely performs
    substantial activities in the Member State of establishment. -/
inductive EstablishmentElement where
  /-- Art. 4(2)(a): registered office and administration, office space, taxes and social
      security contributions, licence or registration. -/
  | registeredOffice
  /-- Art. 4(2)(b): place where posted workers are recruited and from which they are posted. -/
  | recruitmentPlace
  /-- Art. 4(2)(c): law applicable to the contracts with workers and with clients. -/
  | applicableLaw
  /-- Art. 4(2)(d): place of the substantial business activity and of the administrative
      staff. -/
  | substantialActivity
  /-- Art. 4(2)(e): number of contracts and turnover in the Member State of establishment. -/
  | contractsAndTurnover
  deriving DecidableEq, Repr

/-- Art. 4(3)(a) to (g): factual elements on whether the worker temporarily works in a Member
    State other than the one in which he or she normally works. -/
inductive TemporaryElement where
  /-- Art. 4(3)(a): work for a limited period in another Member State. -/
  | limitedPeriod
  /-- Art. 4(3)(b): the date on which the posting starts. -/
  | startDate
  /-- Art. 4(3)(c): posting to a Member State other than the habitual one (Rome I). -/
  | otherState
  /-- Art. 4(3)(d): the worker returns or is expected to resume work in the sending State. -/
  | returnExpected
  /-- Art. 4(3)(e): the nature of activities. -/
  | natureOfActivities
  /-- Art. 4(3)(f): travel, board and lodging provided or reimbursed by the employer. -/
  | travelBoardLodging
  /-- Art. 4(3)(g): previous periods during which the post was filled by the same or another
      (posted) worker (one element only, no ban on replacement: joint statement on
      Art. 4(3)(g)). -/
  | previousPeriods
  deriving DecidableEq, Repr

/-- Art. 4(2): all establishment elements. -/
def establishmentElements : List EstablishmentElement :=
  [.registeredOffice, .recruitmentPlace, .applicableLaw, .substantialActivity,
   .contractsAndTurnover]

/-- Art. 4(3): all temporary-work elements. -/
def temporaryElements : List TemporaryElement :=
  [.limitedPeriod, .startDate, .otherState, .returnExpected, .natureOfActivities,
   .travelBoardLodging, .previousPeriods]

/-- Art. 4(1) and (4): an assessment rule maps the elements found (true: the element points to a
    genuine posting) to an overall finding. Art. 4(4): no element is decisive on its own: for
    every element there is a case where it fails and the finding is still positive. -/
def NoElementDecisive {α : Type} (rule : (α → Bool) → Bool) : Prop :=
  ∀ e : α, ∃ f : α → Bool, f e = false ∧ rule f = true

/-- Art. 4(4) (counterexample rule): requiring every element listed. -/
def allRequired {α : Type} (all : List α) : (α → Bool) → Bool := fun f => all.all f

/-- Art. 4(1), last sentence (counterexample rule): one element considered in isolation. -/
def isolated {α : Type} (e : α) : (α → Bool) → Bool := fun f => f e

/-- Helper for Art. 4(4): an illustrative rule (a strict majority of the elements), not laid
    down by the Directive, used to show that the constraint can be met. -/
def majority {α : Type} (all : List α) : (α → Bool) → Bool :=
  fun f => decide (all.length < 2 * (all.filter f).length)

/-- Art. 4(4): requiring all the listed elements breaks the rule that failing one or more
    elements does not automatically preclude a posting. -/
theorem allRequired_not_allowed {α : Type} (all : List α) (e : α) (he : e ∈ all) :
    ¬ NoElementDecisive (allRequired all) := by
  intro h
  obtain ⟨f, hf, ha⟩ := h e
  unfold allRequired at ha
  have := List.all_eq_true.mp ha e he
  rw [hf] at this
  cases this

/-- Art. 4(1), last sentence: an element considered in isolation is decisive. -/
theorem isolated_not_allowed {α : Type} (e : α) : ¬ NoElementDecisive (isolated e) := by
  intro h
  obtain ⟨f, hf, ha⟩ := h e
  have : f e = true := ha
  rw [hf] at this
  cases this

/-- Art. 4(2) and (4) (non-vacuity): some rule meets the constraint for the establishment
    elements. -/
theorem majority_establishment : NoElementDecisive (majority establishmentElements) := by
  intro e
  refine ⟨fun x => x != e, ?_, ?_⟩ <;> cases e <;> decide

/-- Art. 4(3) and (4) (non-vacuity): some rule meets the constraint for the temporary-work
    elements, among them the previous periods of Art. 4(3)(g). -/
theorem majority_temporary : NoElementDecisive (majority temporaryElements) := by
  intro e
  refine ⟨fun x => x != e, ?_, ?_⟩ <;> cases e <;> decide

/-- Art. 4(1), (2), (3) and (5): the overall findings of the competent authority. -/
structure Findings where
  /-- Art. 4(2): the undertaking genuinely performs substantial activities in the Member State
      of establishment. -/
  genuineEstablishment : Bool
  /-- Art. 4(3): the worker temporarily carries out his or her work in the host Member State. -/
  temporaryWork : Bool
  /-- Art. 4(5): the person is a worker under Art. 2(2) of Directive 96/71. -/
  worker : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(1) and (4): the findings reached by applying assessment rules to the elements. -/
def assess (estRule : (EstablishmentElement → Bool) → Bool)
    (tempRule : (TemporaryElement → Bool) → Bool)
    (est : EstablishmentElement → Bool) (temp : TemporaryElement → Bool) : Findings :=
  ⟨estRule est, tempRule temp, true⟩

/-- Art. 4 with Arts. 1(1), 2(1) and 2(2) of Directive 96/71: the posting as characterised by
    the findings. -/
def withFindings (s : Situation) (fd : Findings) : Situation :=
  { s with establishedInMemberState := fd.genuineEstablishment,
           limitedPeriod := fd.temporaryWork, workerUnderHostLaw := fd.worker }

/-- Art. 4(2): without a genuine establishment (a "letterbox" undertaking) there is no posting
    under Directive 96/71 on any day. -/
theorem letterbox_not_posting (s : Situation) (fd : Findings)
    (h : fd.genuineEstablishment = false) (d : Date) :
    (withFindings s fd).inScope d = false := by
  simp [withFindings, PostingOfWorkers.Situation.inScope, h]

/-- Art. 4(3): work found not to be temporary is not a posting under Directive 96/71. -/
theorem not_temporary_not_posting (s : Situation) (fd : Findings)
    (h : fd.temporaryWork = false) (d : Date) :
    (withFindings s fd).inScope d = false := by
  simp [withFindings, PostingOfWorkers.Situation.inScope, h]

/-! ## Access to information (Art. 5) -/

/-- Art. 5(1), (2), (4) and (5): what a host Member State makes available. -/
structure Information where
  /-- Art. 5(1): free of charge, at a distance, by electronic means, accessible formats. -/
  freeAndAccessible : Bool
  /-- Art. 5(2)(a): applicable terms and conditions on a single official national website. -/
  singleWebsite : Bool
  /-- Art. 5(2)(b): applicable collective agreements and to whom they apply. -/
  collectiveAgreements : Bool
  /-- Art. 5(2)(c): official language(s) and the most relevant languages; leaflet with the
      complaint procedures. -/
  languages : Bool
  /-- Art. 5(2)(e): a contact person at the liaison office. -/
  liaisonContact : Bool
  /-- Art. 5(2)(f): country fiches kept up to date. -/
  countryFiches : Bool
  /-- Art. 5(4): terms laid down in collective agreements, with minimum rates of pay and their
      constituent elements. -/
  agreementTerms : Bool
  /-- Art. 5(5): bodies to which workers and undertakings can turn. -/
  bodiesIndicated : Bool
  deriving DecidableEq, Repr

/-- Art. 5: the host Member State meets the information duties. -/
def Information.compliant (i : Information) : Bool :=
  i.freeAndAccessible && i.singleWebsite && i.collectiveAgreements && i.languages &&
  i.liaisonContact && i.countryFiches && i.agreementTerms && i.bodiesIndicated

/-- Art. 5(2)(a): there is no compliance without a single official national website. -/
theorem compliant_needs_website (i : Information) (h : i.compliant = true) :
    i.singleWebsite = true := by
  simp only [Information.compliant, Bool.and_eq_true] at h
  exact h.1.1.1.1.1.1.2

/-! ## Administrative cooperation (Arts. 6, 7 and 21) -/

/-- Art. 6(6), with Art. 21(1) (IMI): a request for information between competent
    authorities. -/
structure InfoRequest where
  /-- Day number of receipt of the request. -/
  received : Nat
  /-- Art. 6(6)(a): an urgent case requiring the consultation of registers, such as VAT
      registration, to check an establishment in another Member State. -/
  urgentRegisterCheck : Bool := false
  /-- Art. 6(6)(a), second subparagraph: the reason for the urgency is clearly indicated and
      substantiated in the request. -/
  urgencyStated : Bool := false
  /-- Art. 6(6)(b): a shorter time limit mutually agreed, in working days. -/
  agreedLimit : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 6(6)(a): the request falls under the urgent procedure. -/
def InfoRequest.urgent (r : InfoRequest) : Bool := r.urgentRegisterCheck && r.urgencyStated

/-- Art. 6(6): the maximum number of working days for the reply: two in urgent cases, otherwise
    25 or the shorter limit agreed. -/
def InfoRequest.limitDays (r : InfoRequest) : Nat :=
  if r.urgent then 2 else
    match r.agreedLimit with
    | some k => min k 25
    | none => 25

/-- Art. 6(6): day number by which the information is to be supplied. -/
def replyDeadline (hol : List Date) (r : InfoRequest) : Nat :=
  addWorkingDays hol r.received r.limitDays

/-- Art. 6(6)(a): an urgent request is answered within two working days of receipt. -/
theorem urgent_two_working_days (hol : List Date) (r : InfoRequest) (h : r.urgent = true) :
    replyDeadline hol r = addWorkingDays hol r.received 2 := by
  simp [replyDeadline, InfoRequest.limitDays, h]

/-- Art. 6(6): the limit never exceeds 25 working days. -/
theorem limitDays_le (r : InfoRequest) : r.limitDays ≤ 25 := by
  unfold InfoRequest.limitDays
  split
  · decide
  · split
    · exact Nat.min_le_right _ _
    · exact Nat.le_refl _

/-- Art. 6(6)(b): no reply is due later than the 25th working day after receipt; an agreement
    can only shorten it. -/
theorem replyDeadline_le_standard (hol : List Date) (r : InfoRequest) :
    replyDeadline hol r ≤ addWorkingDays hol r.received 25 :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays_mono hol _ (limitDays_le r)

/-- Art. 6(6)(a): the urgent deadline is never later than the standard one. -/
theorem urgent_le_standard (hol : List Date) (n : Nat) :
    addWorkingDays hol n 2 ≤ addWorkingDays hol n 25 :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays_mono hol _ (by decide)

/-- Art. 6(6)(a): the urgent deadline falls on a working day. -/
theorem urgent_deadline_isWorking (hol : List Date) (r : InfoRequest) (h : r.urgent = true) :
    isWorkingDay hol (replyDeadline hol r) = true := by
  rw [urgent_two_working_days hol r h]
  exact EuLaw.Institutions.AccessToDocuments.addWorkingDays_isWorking hol _ 1

/-- Art. 6(6)(a), second subparagraph (counterexample): an urgent register check whose request
    does not state the reason for the urgency gets the standard 25 working days. -/
theorem unstated_urgency_standard (n : Nat) :
    ({ received := n, urgentRegisterCheck := true } : InfoRequest).limitDays = 25 := rfl

/-- Art. 6(9): mutual assistance is free of charge. -/
def assistanceCharged : Bool := false

/-- Art. 7: the Member State concerned by the posting. -/
inductive StateRole where
  /-- Art. 7(1): the Member State to which the worker is posted. -/
  | host
  /-- Art. 7(2): the Member State of establishment of the service provider. -/
  | establishment
  deriving DecidableEq, Repr

/-- Art. 7(1) and (6): the duty to inspect terms and conditions in the host territory during the
    posting lies with the host Member State; the Member State of establishment has no duty to
    carry out factual checks there. -/
def StateRole.inspectsInHostTerritory : StateRole → Bool
  | .host => true
  | .establishment => false

/-- Art. 7(2) and (3): the Member State of establishment keeps monitoring its service providers
    and assists the host Member State; the host Member State's powers are not reduced. -/
def StateRole.monitorsPostedWorkers : StateRole → Bool
  | _ => true

/-! ## Administrative requirements and control measures (Art. 9) -/

/-- Art. 9(1) and (2): the control measures a host Member State may impose. -/
inductive ControlMeasure where
  /-- Art. 9(1)(a): a simple declaration. -/
  | declaration
  /-- Art. 9(1)(b): keeping documents available during the posting. -/
  | keepDocuments
  /-- Art. 9(1)(c): delivering the documents after the posting, on request. -/
  | deliverAfterPosting
  /-- Art. 9(1)(d): translation of the documents. -/
  | translation
  /-- Art. 9(1)(e): a person to liaise with the competent authorities. -/
  | liaisonPerson
  /-- Art. 9(1)(f): a contact person for collective bargaining. -/
  | bargainingContact
  /-- Art. 9(2): another requirement or measure. -/
  | other
  /-- Not an Art. 9 measure: an order to the commissioning party in the host Member State to
      suspend payments to the foreign contractor or to pay a security for a possible fine,
      which Art. 56 TFEU precludes (C-33/17 Čepelnik). -/
  | clientPaymentFreeze
  deriving DecidableEq, Repr

/-- Art. 9(1), (2): the facts on which the lawfulness of a measure depends. -/
structure MeasureContext where
  /-- Art. 9(1) and (2): the measure is justified and proportionate under Union law. -/
  justifiedProportionate : Bool
  /-- Art. 9(2): existing measures are not sufficient or efficient. -/
  existingInsufficient : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2): whether the host Member State may impose the measure. -/
def ControlMeasure.permitted (c : MeasureContext) : ControlMeasure → Bool
  | .clientPaymentFreeze => false
  | .other => c.justifiedProportionate && c.existingInsufficient
  | _ => c.justifiedProportionate

/-- Art. 9(1), first subparagraph: no measure is permitted unless justified and
    proportionate. -/
theorem permitted_needs_proportionality (c : MeasureContext) (m : ControlMeasure)
    (h : c.justifiedProportionate = false) : m.permitted c = false := by
  cases m <;> simp [ControlMeasure.permitted, h]

/-- Art. 9(2) (counterexample): a justified and proportionate measure outside the list of
    Art. 9(1) is still not permitted while existing measures suffice. -/
theorem other_needs_insufficiency :
    ControlMeasure.other.permitted ⟨true, false⟩ = false ∧
    ControlMeasure.declaration.permitted ⟨true, false⟩ = true := by decide

/-- Art. 56 TFEU, C-33/17 Čepelnik: ordering the client to freeze payments or pay a security is
    never permitted. -/
theorem cepelnik (c : MeasureContext) : ControlMeasure.clientPaymentFreeze.permitted c = false :=
  rfl

/-- Art. 9(1)(a): a declaration of posting. -/
structure Declaration where
  /-- Day the declaration is made. -/
  submitted : Date
  /-- Art. 9(1)(a)(i): identity of the service provider. -/
  providerIdentity : Bool := true
  /-- Art. 9(1)(a)(ii): anticipated number of clearly identifiable posted workers. -/
  workers : Bool := true
  /-- Art. 9(1)(a)(iii): the persons under Art. 9(1)(e) and (f). -/
  contactPersons : Bool := true
  /-- Art. 9(1)(a)(iv): anticipated duration, envisaged beginning and end date. -/
  duration : Bool := true
  /-- Art. 9(1)(a)(v): address(es) of the workplace. -/
  workplace : Bool := true
  /-- Art. 9(1)(a)(vi): nature of the services justifying the posting. -/
  natureOfServices : Bool := true
  /-- Art. 9(1)(a): in an official or accepted language of the host Member State. -/
  acceptedLanguage : Bool := true
  deriving DecidableEq, Repr

/-- Art. 9(1)(a): made at the latest at the commencement of the service provision. -/
def Declaration.timely (dcl : Declaration) (s : Situation) : Bool := decide (dcl.submitted ≤ s.start)

/-- Art. 9(1)(a)(i) to (vi): the declaration has the required contents. -/
def Declaration.complete (dcl : Declaration) : Bool :=
  dcl.providerIdentity && dcl.workers && dcl.contactPersons && dcl.duration && dcl.workplace &&
  dcl.natureOfServices

/-- Art. 9(1)(a): a declaration meeting a national requirement adopted under that point. -/
def Declaration.compliant (dcl : Declaration) (s : Situation) : Bool :=
  dcl.timely s && dcl.complete && dcl.acceptedLanguage

/-- Art. 9(1)(a): a declaration made on the first day of the posting is in time. -/
theorem declaration_on_first_day (dcl : Declaration) (s : Situation) (h : dcl.submitted = s.start) :
    dcl.timely s = true := by
  unfold Declaration.timely
  rw [h]
  exact decide_eq_true (Nat.le_refl _)

/-- Art. 9(1)(a): a declaration made after the first day of the posting is late. -/
theorem declaration_after_start_late (dcl : Declaration) (s : Situation)
    (h : s.start.toDays < dcl.submitted.toDays) : dcl.timely s = false := by
  unfold Declaration.timely
  exact decide_eq_false (fun h' => by
    have : dcl.submitted.toDays ≤ s.start.toDays := h'
    omega)

/-- Art. 9(1)(b): on day `d` the documents must be kept available in the host Member State
    (during the period of posting). -/
def documentsOnSite (s : Situation) (d : Date) : Bool := decide (s.start ≤ d) && decide (d ≤ s.lastDay)

/-- Art. 9(1)(c): on day `d`, after the period of posting, the documents are delivered on request
    within a reasonable period. -/
def documentsOnRequest (s : Situation) (d : Date) : Bool := decide (s.lastDay < d)

/-- Art. 9(1)(b) and (c): the two obligations never apply on the same day. -/
theorem documents_exclusive (s : Situation) (d : Date) (h : documentsOnSite s d = true) :
    documentsOnRequest s d = false := by
  unfold documentsOnSite at h
  unfold documentsOnRequest
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  have h2 : d.toDays ≤ s.lastDay.toDays := h.2
  exact decide_eq_false (fun b => by
    have b' : s.lastDay.toDays < d.toDays := b
    omega)

/-- Art. 9(1)(f): the contact person for collective bargaining. -/
structure BargainingContact where
  /-- Present in the host Member State. -/
  presentInHost : Bool
  /-- Available on a reasonable and justified request. -/
  availableOnRequest : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1)(f): the contact person need not be present in the host Member State but must be
    available on request. -/
def BargainingContact.sufficient (c : BargainingContact) : Bool := c.availableOnRequest

/-- Art. 9(1)(f): presence in the host Member State is not required. -/
theorem presence_not_required :
    BargainingContact.sufficient ⟨false, true⟩ = true := rfl

/-! ## Inspections (Art. 10) -/

/-- Art. 10(1): the factors a risk assessment may take into account. -/
inductive RiskFactor where
  /-- Art. 10(1): large infrastructural projects. -/
  | largeInfrastructure
  /-- Art. 10(1): long chains of subcontractors. -/
  | longSubcontractingChain
  /-- Art. 10(1): geographic proximity. -/
  | geographicProximity
  /-- Art. 10(1): special problems and needs of specific sectors. -/
  | sectorProblems
  /-- Art. 10(1): past record of infringement. -/
  | pastInfringements
  /-- Art. 10(1): vulnerability of certain groups of workers. -/
  | vulnerableWorkers
  deriving DecidableEq, Repr

/-- Art. 10(1) and (2): an inspection of a posting. -/
structure Inspection where
  /-- Art. 10(1): selected on the basis of a risk assessment (the risk factors relied on). -/
  riskFactors : List RiskFactor := []
  /-- Art. 10(1): a random check. -/
  random : Bool := false
  /-- Art. 10(2): not discriminatory. -/
  nonDiscriminatory : Bool := true
  /-- Art. 10(2): not disproportionate. -/
  proportionate : Bool := true
  deriving DecidableEq, Repr

/-- Art. 10(1) and (2): the inspection is based on a risk assessment or is a random check, and is
    neither discriminatory nor disproportionate. -/
def Inspection.lawful (i : Inspection) : Bool :=
  (!i.riskFactors.isEmpty || i.random) && i.nonDiscriminatory && i.proportionate

/-! ## Defence of rights and back-payments (Art. 11) -/

/-- Art. 11(6), second subparagraph: what a posted worker can recover from the employer, in
    cents. -/
structure BackPay where
  /-- Art. 11(6)(a): outstanding net remuneration. -/
  outstandingPay : Nat := 0
  /-- Art. 11(6)(b): taxes or social security contributions unduly withheld. -/
  withheldTaxes : Nat := 0
  /-- Art. 11(6)(c): excessive costs withheld for accommodation provided by the employer. -/
  excessiveAccommodation : Nat := 0
  /-- Art. 11(6)(d): employer's contributions to common funds unduly withheld. -/
  fundContributions : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 11(6): the total for which the employer is liable. -/
def BackPay.total (b : BackPay) : Nat :=
  b.outstandingPay + b.withheldTaxes + b.excessiveAccommodation + b.fundContributions

/-- Art. 11(6)(a), with Art. 3(1)(c) and (7) of Directive 96/71: the outstanding remuneration on
    day `d` for a pay period, when remuneration is guaranteed. -/
def outstandingRemuneration (o : Options) (s : Situation) (d : Date) (h : HostPay) (p : Pay) :
    Nat :=
  if s.guaranteed o d .remuneration then h.benchmark (s.versionOn d) s.measure - p.counted else 0

/-- Art. 11(6)(a): pay that complies with Directive 96/71 leaves nothing outstanding. -/
theorem outstanding_zero_of_compliant (o : Options) (s : Situation) (d : Date) (h : HostPay)
    (p : Pay) (hc : s.payCompliant o d h p = true) : outstandingRemuneration o s d h p = 0 := by
  unfold outstandingRemuneration
  unfold PostingOfWorkers.Situation.payCompliant at hc
  by_cases g : s.guaranteed o d .remuneration = true
  · simp only [g, Bool.not_true, Bool.false_or, decide_eq_true_eq] at hc
    simp [g] <;> omega
  · simp [g]

/-- Art. 11(6), last subparagraph: the mechanisms apply also after the worker's return. -/
def claimableAfterReturn : Bool := true

/-! ## Subcontracting liability (Art. 12) -/

/-- Art. 12(1) and (4) to (6): the choices of the host Member State. -/
structure SubcontractingRules where
  /-- Art. 12(1) and (4): liability also outside the activities of the Annex to Directive
      96/71. -/
  allSectors : Bool := false
  /-- Art. 12(4): liability reaching beyond the direct contractor of the employer. -/
  wholeChain : Bool := false
  /-- Art. 12(4): liability for the whole claim, not only minimum pay and funds. -/
  fullScope : Bool := false
  /-- Art. 12(5): a contractor that has met the national due diligence obligations is not
      liable. -/
  dueDiligenceDefence : Bool := false
  /-- Art. 12(6): other enforcement measures instead of the liability of Art. 12(2). -/
  alternativeMeasures : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12: a contractor in the chain above the employer of the posted worker. -/
structure Contractor where
  /-- Number of contracts between the contractor and the employer: 1 if the employer is its
      direct subcontractor. -/
  distance : Nat := 1
  /-- Art. 12(5): the contractor has undertaken the due diligence obligations of national
      law. -/
  dueDiligence : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(1), (2), (4) to (6): the contractor can be held liable by the posted worker. -/
def contractorLiable (r : SubcontractingRules) (s : Situation) (c : Contractor) : Bool :=
  (c.distance == 1 || (r.wholeChain && decide (1 ≤ c.distance))) &&
  ((s.buildingWork && !r.alternativeMeasures) || r.allSectors) &&
  !(r.dueDiligenceDefence && c.dueDiligence)

/-- Art. 12(1) and (3): a claim of a posted worker, in cents, for work under the contract
    between the contractor and the subcontractor. -/
structure ChainClaim where
  /-- Art. 12(1): outstanding net remuneration corresponding to the minimum rates of pay. -/
  minimumPayShortfall : Nat := 0
  /-- Art. 12(1): contributions due to common funds or institutions of social partners. -/
  funds : Nat := 0
  /-- Other outstanding remuneration (above the minimum rates of pay). -/
  other : Nat := 0
  deriving DecidableEq, Repr

/-- Helper for Art. 12(1): shortfall against the minimum rates of pay, with the pay counted under
    Art. 3(7) of Directive 96/71. -/
def minimumPayShortfall (h : HostPay) (p : Pay) : Nat := h.minimumRate - p.counted

/-- Art. 12(1), (3) and (4): the amount for which the contractor is liable. -/
def contractorAmount (r : SubcontractingRules) (s : Situation) (c : Contractor) (k : ChainClaim) :
    Nat :=
  if contractorLiable r s c then
    k.minimumPayShortfall + k.funds + (if r.fullScope then k.other else 0)
  else 0

/-- Art. 11(6) and 12(1): the employer is liable for the whole claim. -/
def ChainClaim.employerAmount (k : ChainClaim) : Nat := k.minimumPayShortfall + k.funds + k.other

/-- Art. 12(2): for building work, a direct contractor is liable unless the Member State chose
    other measures under Art. 12(6) or the contractor did its due diligence under Art. 12(5). -/
theorem annex_direct_liable (r : SubcontractingRules) (s : Situation) (c : Contractor)
    (hb : s.buildingWork = true) (ha : r.alternativeMeasures = false) (hd : c.distance = 1)
    (hdd : c.dueDiligence = false) : contractorLiable r s c = true := by
  simp [contractorLiable, hb, ha, hd, hdd]

/-- Art. 12(1) (counterexample): outside the Annex the Directive requires nothing; without a
    national option the contractor is not liable. -/
theorem non_annex_not_liable (s : Situation) (c : Contractor) (hb : s.buildingWork = false) :
    contractorLiable {} s c = false := by
  simp [contractorLiable, hb]

/-- Art. 12(1) and (2): only the contractor of which the employer is a direct subcontractor is
    liable, unless the Member State goes further under Art. 12(4). -/
theorem indirect_not_liable (s : Situation) (c : Contractor) (hd : c.distance ≠ 1) :
    contractorLiable {} s c = false := by
  simp [contractorLiable, hd]

/-- Art. 12(5): due diligence exonerates where the Member State so provides. -/
theorem dueDiligence_exonerates (r : SubcontractingRules) (s : Situation) (c : Contractor)
    (hr : r.dueDiligenceDefence = true) (hc : c.dueDiligence = true) :
    contractorLiable r s c = false := by
  simp [contractorLiable, hr, hc]

/-- Art. 12(1) and (3): the contractor is never liable for more than the employer. -/
theorem contractor_le_employer (r : SubcontractingRules) (s : Situation) (c : Contractor)
    (k : ChainClaim) : contractorAmount r s c k ≤ k.employerAmount := by
  unfold contractorAmount ChainClaim.employerAmount
  split
  · split <;> omega
  · exact Nat.zero_le _

/-! ## Cross-border enforcement of penalties (Arts. 13 to 19) -/

/-- Art. 15(1): what is requested. -/
inductive RequestKind where
  /-- Art. 15(1)(a): recovery of a penalty or fine. -/
  | recovery
  /-- Art. 15(1)(b): notification of a decision imposing a penalty or fine. -/
  | notification
  deriving DecidableEq, Repr

/-- Arts. 13 and 15 to 18: a request from a requesting authority to a requested authority. -/
structure PenaltyRequest where
  /-- Art. 15(1): recovery or notification. -/
  kind : RequestKind
  /-- Art. 17(b): overall financial penalty or fine, in euro cents or the equivalent. -/
  amount : Nat
  /-- Day of receipt by the requested authority. -/
  received : Date
  /-- Art. 13(1): imposed on a service provider established in a Member State for failure to
      comply with the posting rules in another Member State. -/
  crossBorder : Bool := true
  /-- Art. 13(2): relating to non-compliance with Directive 96/71 or this Directive. -/
  postingRules : Bool := true
  /-- Art. 13(2), second subparagraph: falls under Framework Decision 2005/214/JHA, Regulation
      (EC) No 44/2001 or Decision 2006/325/EC. -/
  otherInstrument : Bool := false
  /-- Art. 15(1)(a) and 16(2)(b): not subject to further appeal. -/
  final : Bool := true
  /-- Art. 15(2), third subparagraph, and Art. 18(1): the penalty or underlying claim is
      contested or challenged in the requesting Member State. -/
  contested : Bool := false
  /-- Art. 17, first paragraph: the request contains the information of Art. 16(1) and (2), is
      complete and corresponds to the underlying decision. -/
  complete : Bool := true
  /-- Art. 17(a): costs or resources disproportionate, or significant difficulties. -/
  disproportionateCost : Bool := false
  /-- Art. 17(c): fundamental rights and constitutional principles of the requested Member State
      not respected. -/
  fundamentalRightsBreach : Bool := false
  deriving DecidableEq, Repr

/-- Art. 17(b): EUR 350, in cents. -/
def refusalThreshold : Nat := 35000

/-- Art. 17: the grounds on which the requested authority need not execute a request. -/
inductive RefusalGround where
  /-- Art. 17, first paragraph: incomplete request (recovery or notification). -/
  | incomplete
  /-- Art. 17(a): disproportionate costs (recovery). -/
  | disproportionateCost
  /-- Art. 17(b): overall penalty below EUR 350 (recovery). -/
  | belowThreshold
  /-- Art. 17(c): fundamental rights (recovery). -/
  | fundamentalRights
  deriving DecidableEq, Repr

/-- Art. 17: every ground. -/
def allGrounds : List RefusalGround :=
  [.incomplete, .disproportionateCost, .belowThreshold, .fundamentalRights]

/-- Art. 17: whether the ground is available for the request. Points (a) to (c) concern requests
    for recovery only. -/
def PenaltyRequest.groundApplies (r : PenaltyRequest) : RefusalGround → Bool
  | .incomplete => !r.complete
  | .disproportionateCost => r.kind == .recovery && r.disproportionateCost
  | .belowThreshold => r.kind == .recovery && decide (r.amount < refusalThreshold)
  | .fundamentalRights => r.kind == .recovery && r.fundamentalRightsBreach

/-- Art. 17: the requested authority may refuse (or is not obliged to execute). -/
def PenaltyRequest.mayRefuse (r : PenaltyRequest) : Bool := allGrounds.any r.groundApplies

/-- Art. 13: the request falls within Chapter VI. -/
def PenaltyRequest.inScope (r : PenaltyRequest) : Bool :=
  r.crossBorder && r.postingRules && !r.otherInstrument

/-- Art. 15(1)(a) and (2), Art. 18(1): the request may be made and pursued: not contested and,
    for recovery, not subject to further appeal. -/
def PenaltyRequest.admissible (r : PenaltyRequest) : Bool :=
  r.inScope && !r.contested && (r.kind == .notification || r.final)

/-- Art. 15(3): the requested authority recognises the request without further formality and
    executes it, unless it invokes a ground of Art. 17. -/
def PenaltyRequest.mustExecute (r : PenaltyRequest) : Bool := r.admissible && !r.mayRefuse

/-- Art. 16(3): day number by which the service provider is notified (one month of receipt). -/
def PenaltyRequest.notifyBy (hol : List Date) (r : PenaltyRequest) : Nat :=
  periodEnd hol r.received (.months 1)

/-- Art. 17(b): any request to recover an overall penalty below EUR 350 may be refused. -/
theorem small_recovery_may_be_refused (r : PenaltyRequest) (hk : r.kind = .recovery)
    (ha : r.amount < 35000) : r.mayRefuse = true := by
  unfold PenaltyRequest.mayRefuse
  apply List.any_eq_true.mpr
  refine ⟨.belowThreshold, by decide, ?_⟩
  simp [PenaltyRequest.groundApplies, hk, refusalThreshold, ha]

/-- Art. 17(b) (boundary): EUR 350 itself is not "below EUR 350". -/
theorem threshold_not_below (r : PenaltyRequest) (ha : r.amount = 35000) :
    r.groundApplies .belowThreshold = false := by
  simp [PenaltyRequest.groundApplies, refusalThreshold, ha]

/-- Art. 17, second paragraph (counterexample): the amount is no ground to refuse a
    notification, however small the fine. -/
theorem notification_amount_no_ground (r : PenaltyRequest) (hk : r.kind = .notification) :
    r.groundApplies .belowThreshold = false := by
  simp [PenaltyRequest.groundApplies, hk]

/-- Helper for Art. 17(b): a smaller amount never removes a ground of refusal. -/
theorem groundApplies_antitone (r : PenaltyRequest) {a b : Nat} (hab : a ≤ b) (g : RefusalGround)
    (h : ({ r with amount := b } : PenaltyRequest).groundApplies g = true) :
    ({ r with amount := a } : PenaltyRequest).groundApplies g = true := by
  cases g
  · exact h
  · exact h
  · simp only [PenaltyRequest.groundApplies, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
    exact ⟨h.1, Nat.lt_of_le_of_lt hab h.2⟩
  · exact h

/-- Art. 17: a request that may be refused may still be refused for a smaller amount. -/
theorem mayRefuse_antitone (r : PenaltyRequest) {a b : Nat} (hab : a ≤ b)
    (h : ({ r with amount := b } : PenaltyRequest).mayRefuse = true) :
    ({ r with amount := a } : PenaltyRequest).mayRefuse = true := by
  unfold PenaltyRequest.mayRefuse at h ⊢
  obtain ⟨g, hg, hga⟩ := List.any_eq_true.mp h
  exact List.any_eq_true.mpr ⟨g, hg, groundApplies_antitone r hab g hga⟩

/-- Art. 15(2) and 18(1): a contested penalty is not enforced. -/
theorem contested_not_executed (r : PenaltyRequest) (h : r.contested = true) :
    r.mustExecute = false := by
  simp [PenaltyRequest.mustExecute, PenaltyRequest.admissible, h]

/-- Art. 15(3) and 17: a complete, final request to recover EUR 350 or more, with no other ground,
    must be executed. -/
theorem must_execute_recovery (r : PenaltyRequest) (hk : r.kind = .recovery)
    (hs : r.inScope = true) (hc : r.contested = false) (hf : r.final = true)
    (hcomp : r.complete = true) (ha : 35000 ≤ r.amount) (hd : r.disproportionateCost = false)
    (hfr : r.fundamentalRightsBreach = false) : r.mustExecute = true := by
  have hlt : ¬ r.amount < 35000 := by omega
  simp [PenaltyRequest.mustExecute, PenaltyRequest.admissible, PenaltyRequest.mayRefuse,
    allGrounds, PenaltyRequest.groundApplies, refusalThreshold, hk, hs, hc, hf, hcomp, hd, hfr,
    hlt]

/-- Art. 16(3): the notification is due no earlier than one month after receipt. -/
theorem notifyBy_ge (hol : List Date) (r : PenaltyRequest) :
    (r.received.addMonths 1).toDays ≤ r.notifyBy hol :=
  lastDay_le_periodEnd hol r.received (.months 1)

/-- Art. 16(3): the notification deadline falls on a working day. -/
theorem notifyBy_isWorking (hol : List Date) (r : PenaltyRequest) :
    isWorkingDay hol (r.notifyBy hol) = true :=
  periodEnd_isWorking hol r.received (.months 1)

/-- Art. 18: what a dispute concerns. -/
inductive Dispute where
  /-- Art. 18(1): the penalty, fine or underlying claim. -/
  | penaltyOrClaim
  /-- Art. 18(2): enforcement measures in the requested Member State or the validity of a
      notification made by the requested authority. -/
  | enforcementMeasure
  deriving DecidableEq, Repr

/-- Art. 18(1), second subparagraph, and Art. 18(2): the Member State whose bodies decide. -/
def Dispute.forum : Dispute → AuthorityRole
  | .penaltyOrClaim => .requesting
  | .enforcementMeasure => .requested

/-- Art. 19(1), first subparagraph: amounts recovered accrue to the requested authority. -/
def accruesTo : AuthorityRole := .requested

/-- Art. 19(1), third subparagraph: conversion into the currency of the requested Member State at
    the rate of exchange on the date the penalty was imposed. `ratePerMillion` is that rate
    times one million (4.25 is 4250000); amount and result are in hundredths of each
    currency, rounded down. -/
def convert (amountCents ratePerMillion : Nat) : Nat := amountCents * ratePerMillion / 1000000

/-- Art. 19(2): Member States do not claim reimbursement of the costs of mutual assistance. -/
def costsReimbursed : Bool := false

/-! ## Penalties (Art. 20) -/

/-- Art. 20: a national penalty scheme, with the features examined in C-64/18 Maksimovic. -/
structure PenaltyScheme where
  /-- Art. 20: effective. -/
  effective : Bool := true
  /-- Art. 20: proportionate. -/
  proportionate : Bool := true
  /-- Art. 20: dissuasive. -/
  dissuasive : Bool := true
  /-- C-64/18: fines may not be lower than a predefined minimum. -/
  minimumFine : Bool := false
  /-- C-64/18: fines apply cumulatively per worker without an upper limit. -/
  cumulativeUncapped : Bool := false
  /-- C-64/18: contribution to costs if the appeal is dismissed, in basis points of the fine. -/
  costContributionBp : Nat := 0
  /-- C-64/18: custodial sentence in case of non-payment. -/
  custodialOnNonPayment : Bool := false
  deriving DecidableEq, Repr

/-- Art. 56 TFEU, C-64/18 Maksimovic: the combination held precluded (a cost contribution of at
    least 20 %). -/
def PenaltyScheme.maksimovicPattern (p : PenaltyScheme) : Bool :=
  p.minimumFine && p.cumulativeUncapped && decide (2000 ≤ p.costContributionBp) &&
  p.custodialOnNonPayment

/-- Art. 20 and Art. 56 TFEU: the scheme is effective, proportionate and dissuasive and does not
    have the combination precluded in C-64/18. -/
def PenaltyScheme.compatible (p : PenaltyScheme) : Bool :=
  p.effective && p.proportionate && p.dissuasive && !p.maksimovicPattern

/-- Art. 20, C-64/18: the combination examined in the judgment. -/
def maksimovicScheme : PenaltyScheme :=
  { minimumFine := true, cumulativeUncapped := true, costContributionBp := 2000,
    custodialOnNonPayment := true }

/-- Art. 20, C-64/18: the combination is incompatible even if declared proportionate. -/
theorem maksimovic_incompatible : maksimovicScheme.compatible = false := by decide

/-- Art. 20 (non-vacuity): a scheme with a fixed maximum per infringement is compatible. -/
theorem plain_scheme_compatible : PenaltyScheme.compatible {} = true := by decide

/-- Art. 26 of 32014L0067: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art26Addressees : List String := ["Member States"]

end EuLaw.Social.PostingEnforcement

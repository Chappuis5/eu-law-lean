import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.Voting

/-!
# Regulation (EU) No 1093/2010 establishing the European Banking Authority (EBA)

Source: consolidated version 02010R1093-20251231 retrieved from CELLAR on 11 December 2026
(ELI <http://data.europa.eu/eli/reg/2010/1093/2025-12-31>). Last amendments consolidated:
Regulation (EU) 2019/2175 (ESA review), Regulation (EU) 2023/1114 (MiCA), Regulation (EU)
2024/1620 (AMLA, removing the AML tasks and rewording Arts. 17(6) and 19(4)) and Regulation (EU)
2025/2088 (opinions on redundant reporting, Art. 16a(1)). No later amending act was found.

## Provisions modelled

* Art. 1(2) and (3): the legislative acts within whose scope the Authority acts, and the
  sectors in which it may act on issues not directly covered by them.
* Art. 8(2): the Authority's instruments; whether they bind, are appealable (Art. 60(1)) or
  open to an action for annulment (Art. 61, C-911/19).
* Arts. 10 and 15: draft regulatory (RTS) and implementing (ITS) technical standards. The
  Commission decides within three months of receipt; only for an ITS may it extend that period
  by one month (Art. 15(1) third subparagraph; since Regulation 2019/2175 Art. 10(1) has no
  extension). If it sends the draft back, the Authority has six weeks to resubmit; the Commission
  may depart from the draft only on expiry of that period without a consistent resubmission.
  Arts. 10(3) and 15(3): the Commission may adopt without a draft only after the new time limit
  of paragraph 2 has also been missed.
* Art. 13: Parliament and Council may object to an RTS within three months of notification,
  extended by three months at the initiative of either; an RTS objected to does not enter into
  force; early publication when both waive. An ITS (an implementing act) has no such scrutiny.
* Art. 14: non-endorsement notice with reasons and the one-month window for an ad hoc meeting.
* Art. 16: guidelines (to all competent authorities or all financial institutions) and
  recommendations (to one or more); comply-or-explain within two months of issuance;
  publication of non-compliance.
* Art. 17: breach of Union law: recommendation not later than two months from initiating the
  investigation; competent authority's reply within ten working days of receipt; Commission
  formal opinion if no compliance within one month of receipt, no later than three months after
  adoption of the recommendation (extendable by one month); reply within ten working days;
  conditions for an Authority decision addressed to a financial institution (Art. 17(6)) and
  its precedence (Art. 17(7)).
* Art. 18: Council emergency decision lapsing after one month unless renewed; conditions for
  decisions to competent authorities (Art. 18(3)) and to financial institutions (Art. 18(4)).
* Art. 19: binding mediation: presumed disagreement after two months (Art. 19(1a)(b)(ii)),
  conciliation phase then binding decision (Art. 19(2), (3)), decision to a financial
  institution (Art. 19(4)).
* Art. 44(1), (3b): Board of Supervisors majorities: simple majority; qualified majority of
  Art. 16(4) TEU with double simple majorities of participating and non-participating members
  present for Arts. 10 to 16 and Chapter VI; three quarters for panels and peer review
  committee absent consensus; double simple majority for Art. 18(3), (4); written procedure
  for Arts. 17 and 19.
* Art. 58(6): Board of Appeal majority of four of six, including one Authority appointee.
* Art. 60: appeal within three months of notification (or publication); Board of Appeal
  decision within three months of lodging; no suspensive effect unless suspended.
* Art. 60a: reasoned advice to the Commission on acts under Arts. 16 and 16b.
* Art. 61 and C-911/19 (FBF, Grand Chamber, 15 July 2021), operative part read on CELLAR:
  EBA guidelines cannot be the subject of an action for annulment under Art. 263 TFEU, but the
  Court may assess their validity under Art. 267 TFEU.

Time limits use Regulation 1182/71 (`EuLaw.Time.Reg1182_71.periodEnd`) and working days use
`addWorkingDays` of `EuLaw.Institutions.AccessToDocuments`. The Council qualified majority is
`EuLaw.Institutions.Qmv`.

## Assumptions

* Regulation 1182/71 governs the periods of this Regulation, including those running for the
  Commission, Parliament and Council.
* Art. 13(1): the extended objection period is read as six months from notification (not
  three months added to the end of the first period); the tests show the two readings differ.
* Art. 16(3): silence after two months is a breach of the duty to confirm; the Regulation does
  not say whether the Authority then publishes the authority as non-compliant, so it is not
  counted as declared non-compliance.
* Art. 18(2): each monthly renewal extends the decision by one month counted from adoption.
* Art. 44(1): "simple majority of its members" is counted over the voting members; for the
  double majorities, a group with no member (for example no non-participating Member State
  present) is taken as satisfied.
* Art. 44(3b): the derogation of the second subparagraph (four or fewer non-participating
  members) replaces both the written procedure and the discussion route.
* Art. 1(2): the reference to Directive 2002/65/EC, repealed by Directive (EU) 2023/2673 with
  effect from 19 June 2026, is kept as a scope entry; its replacement provisions in Directive
  2011/83/EU are not modelled separately.

Not modelled: governance (Arts. 40 to 57 apart from Art. 44(1) and (3b)), peer reviews (Art. 30),
information collection (Art. 35), budget (Chapter VI), colleges (Art. 21), systemic risk
(Arts. 22 to 27), the delegation and revocation of RTS powers (Arts. 11 and 12) and Art. 9.
-/

namespace EuLaw.Banking.EBA

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions (Vote Ballot Qmv)
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays)

/-! ## Helpers for periods in months -/

/-- Helper for Arts. 13(1), 15(1), 17(4) and 60(2): more months never give an earlier date. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {n m : Nat} (h : n ≤ m) :
    (d.addMonths n).toDays ≤ (d.addMonths m).toDays := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd n) (Date.addMonths_valid hd m)
  obtain ⟨_, _, _, _, h5⟩ := hd
  have := daysInMonth_le d.year d.month
  simp only [Date.addMonths, Date.key]
  rcases Nat.lt_or_eq_of_le h with hlt | rfl
  · generalize hia : d.year * 12 + (d.month - 1) + n = ia
    generalize hib : d.year * 12 + (d.month - 1) + m = ib
    have hi : ia < ib := by omega
    have := Nat.min_le_left d.day (daysInMonth (ia / 12) (ia % 12 + 1))
    omega
  · exact Nat.le_refl _

/-- Helper for Arts. 13(1), 15(1), 17(4) and 60(2): a longer period in months never ends earlier
(Reg 1182/71, Art. 3). -/
theorem periodEnd_months_mono (hol : List Date) {e : Date} (he : e.Valid) {v w : Nat}
    (hv : 1 ≤ v) (h : v ≤ w) : periodEnd hol e (.months v) ≤ periodEnd hol e (.months w) := by
  have hv' : (Period.months v).twoDaysOrMore = true := by simp [Period.twoDaysOrMore]; omega
  have hw' : (Period.months w).twoDaysOrMore = true := by simp [Period.twoDaysOrMore]; omega
  unfold periodEnd
  simp only [hv', hw', ↓reduceIte]
  simp only [Period.lastDay]
  have := nextWorkingDay_mono hol (addMonths_le_addMonths he h)
  omega

/-! ## Art. 1: scope -/

/-- Art. 1(2): the legislative acts within whose scope the Authority acts. -/
inductive ScopeAct where
  /-- Directive 2002/87/EC (financial conglomerates). -/
  | dir2002_87
  /-- Directive 2008/48/EC (consumer credit). -/
  | dir2008_48
  /-- Directive 2009/110/EC (e-money). -/
  | dir2009_110
  /-- Regulation (EU) No 575/2013 (CRR). -/
  | reg575_2013
  /-- Directive 2013/36/EU (CRD). -/
  | dir2013_36
  /-- Directive 2014/49/EU (deposit guarantee schemes). -/
  | dir2014_49
  /-- Directive 2014/92/EU (payment accounts). -/
  | dir2014_92
  /-- Directive (EU) 2015/2366 (PSD2). -/
  | dir2015_2366
  /-- Regulation (EU) 2023/1114 (MiCA). -/
  | reg2023_1114
  /-- Directive 2002/65/EC (distance marketing), only so far as it applies to credit and
  financial institutions. -/
  | dir2002_65
  /-- Any further legally binding Union act conferring tasks on the Authority. -/
  | conferringAct
  /-- Any other act. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2): whether the Authority acts within the scope of an act; Directive 2002/65/EC only
to the extent that it applies to credit and financial institutions and their supervisors. -/
def ScopeAct.withinScope (a : ScopeAct) (appliesToInstitutions : Bool) : Bool :=
  match a with
  | .dir2002_65 => appliesToInstitutions
  | .other => false
  | _ => true

/-- Art. 1(3): the entities in whose field of activities the Authority may act. -/
inductive Entity where
  | creditInstitution
  | financialConglomerate
  | investmentFirm
  | paymentInstitution
  | eMoneyInstitution
  | other
  deriving DecidableEq, Repr

/-- Art. 1(3): the Authority may act on issues not directly covered by the Art. 1(2) acts (for
example governance, audit, financial reporting) in the field of the listed entities, provided
that the action is necessary to ensure the effective and consistent application of those acts. -/
def mayActOnUncoveredIssue (e : Entity) (necessary : Bool) : Bool :=
  e != .other && necessary

/-! ## Art. 8(2): instruments, and their legal effect -/

/-- Art. 8(2): the instruments through which the Authority acts. -/
inductive Instrument where
  /-- Art. 8(2)(a), Art. 10: draft regulatory technical standard. -/
  | draftRts
  /-- Art. 8(2)(b), Art. 15: draft implementing technical standard. -/
  | draftIts
  /-- Art. 8(2)(c), Art. 16: guideline. -/
  | guideline
  /-- Art. 8(2)(c), Art. 16: recommendation. -/
  | recommendation
  /-- Art. 8(2)(d), Art. 17(3): recommendation in a breach case. -/
  | breachRecommendation
  /-- Art. 8(2)(da): warning. -/
  | warning
  /-- Art. 8(2)(e), Arts. 18(3) and 19(3): individual decision to competent authorities. -/
  | decisionToAuthority
  /-- Art. 8(2)(f), Arts. 17(6), 18(4) and 19(4): individual decision to a financial
  institution. -/
  | decisionToInstitution
  /-- Art. 8(2)(g), Art. 16a: opinion. -/
  | opinion
  /-- Art. 8(2)(ga), Art. 16b: answer to a question. -/
  | qaAnswer
  /-- Art. 60(1): any other decision under the Art. 1(2) acts. -/
  | otherDecision
  deriving DecidableEq, Repr

/-- Art. 8(2)(e), (f) and Arts. 17(7), 18(5), 19(3): only decisions are legally binding; Art.
16b(2): answers are non-binding; Art. 16(3): guidelines and recommendations call for "every
effort" to comply. -/
def Instrument.binding : Instrument → Bool
  | .decisionToAuthority | .decisionToInstitution | .otherDecision => true
  | _ => false

/-- Art. 60(1): a decision under Arts. 17, 18 and 19, or another decision under the Art. 1(2)
acts, may be appealed by its addressee or by a person to whom it is of direct and individual
concern. -/
def Instrument.appealable (i : Instrument) (addresseeOrConcerned : Bool) : Bool :=
  i.binding && addresseeOrConcerned

/-- Art. 61(2) and C-911/19, point 1 of the operative part: a guideline or recommendation, not
being binding, cannot be the subject of an action for annulment under Art. 263 TFEU; decisions
can (Art. 61(1), after the Board of Appeal where an appeal lies). -/
def Instrument.annullable (i : Instrument) : Bool := i.binding

/-- C-911/19, point 2 of the operative part: the Court may assess the validity of acts such as
EBA guidelines under Art. 267 TFEU. Taken here for every instrument. -/
def Instrument.validityReviewable (_ : Instrument) : Bool := true

/-- Art. 60a: reasoned advice to the Commission on the Authority exceeding its competence when
acting under Arts. 16 and 16b. -/
def Instrument.reasonedAdviceOpen : Instrument → Bool
  | .guideline | .recommendation | .qaAnswer => true
  | _ => false

/-- Art. 61(1): where an appeal lies before the Board of Appeal, proceedings before the Court
contest the Board of Appeal's decision; otherwise the Authority's act. -/
inductive CourtTarget where
  | boardOfAppealDecision
  | authorityAct
  deriving DecidableEq, Repr

/-- Art. 61(1): which decision is contested before the Court of Justice. -/
def courtTarget (i : Instrument) (addresseeOrConcerned : Bool) : CourtTarget :=
  if i.appealable addresseeOrConcerned then .boardOfAppealDecision else .authorityAct

/-- C-911/19: a guideline is not open to annulment, yet its validity can be reviewed. -/
theorem guideline_not_annullable_but_reviewable :
    Instrument.guideline.annullable = false ∧ Instrument.guideline.validityReviewable = true :=
  ⟨rfl, rfl⟩

/-- Art. 60(1): only binding instruments are appealable. -/
theorem appealable_binding (i : Instrument) (c : Bool) (h : i.appealable c = true) :
    i.binding = true := by
  simp only [Instrument.appealable, Bool.and_eq_true] at h
  exact h.1

/-! ## Arts. 10 to 15: technical standards -/

/-- Arts. 10 and 15: regulatory or implementing technical standard. -/
inductive Standard where
  /-- Art. 10: regulatory technical standard (delegated act, Art. 290 TFEU). -/
  | rts
  /-- Art. 15: implementing technical standard (implementing act, Art. 291 TFEU). -/
  | its
  deriving DecidableEq, Repr

/-- Art. 10(1) fourth subparagraph and Art. 15(1) third subparagraph: months the Commission has
to decide on a draft; only for an ITS may it extend the period by one month. -/
def commissionMonths : Standard → Bool → Nat
  | .rts, _ => 3
  | .its, extended => if extended then 4 else 3

/-- Arts. 10(1) and 15(1): last day for the Commission's decision, from receipt of the draft. -/
def commissionDeadline (hol : List Date) (receipt : Date) (s : Standard) (extended : Bool) :
    Nat :=
  periodEnd hol receipt (.months (commissionMonths s extended))

/-- Art. 10(1) fifth subparagraph, Art. 10(3) fourth subparagraph and Art. 15(1) fourth and
15(3) fourth subparagraphs: six weeks for the Authority to amend and resubmit the draft. -/
def resubmissionDeadline (hol : List Date) (sentBack : Date) : Nat :=
  periodEnd hol sentBack (.weeks 6)

/-- Art. 10(1) sixth subparagraph and Art. 15(1) fifth subparagraph: the Commission may adopt
the standard with its own amendments, or reject it, only after sending it back and on expiry of
the six weeks without a resubmission amended consistently with its proposed amendments
(`resubmission` is `some consistent`, or `none` if nothing was resubmitted). -/
def mayDepartFromDraft (sentBack : Bool) (resubmission : Option Bool) (sixWeeksExpired : Bool) :
    Bool :=
  sentBack && sixWeeksExpired && resubmission != some true

/-- Art. 10(1) and 15(1): a consistent resubmission binds the Commission. -/
theorem consistent_resubmission_binds (s e : Bool) : mayDepartFromDraft s (some true) e = false :=
  by cases s <;> cases e <;> rfl

/-- Art. 10(1) and 15(1): without sending the draft back the Commission may not depart from it. -/
theorem no_departure_without_sending_back (r : Option Bool) (e : Bool) :
    mayDepartFromDraft false r e = false := rfl

/-- Arts. 10(1) third subparagraph and 15(1) second subparagraph: open public consultation and
cost-benefit analysis are required unless highly disproportionate or the matter is urgent. -/
def consultationRequired (highlyDisproportionate urgent : Bool) : Bool :=
  !highlyDisproportionate && !urgent

/-- Arts. 10(2), (3) and 15(2), (3): the Commission may adopt a standard without a draft from the
Authority only where the legislative time limit was missed, the Commission set a new time limit
and the Authority missed that one too. -/
def mayAdoptWithoutDraft (missedLegislativeLimit newLimitSet missedNewLimit : Bool) : Bool :=
  missedLegislativeLimit && newLimitSet && missedNewLimit

/-- Arts. 10(3) and 15(3): missing only the original time limit is not enough. -/
theorem without_draft_needs_new_limit (a c : Bool) : mayAdoptWithoutDraft a false c = false := by
  cases a <;> rfl

/-- Art. 10(1): the Commission's period for an RTS cannot be extended. -/
theorem rts_no_extension (hol : List Date) (r : Date) :
    commissionDeadline hol r .rts true = commissionDeadline hol r .rts false := rfl

/-- Art. 15(1): extending the Commission's period for an ITS never ends it earlier. -/
theorem its_extension_later (hol : List Date) {r : Date} (hr : r.Valid) :
    commissionDeadline hol r .its false ≤ commissionDeadline hol r .its true :=
  periodEnd_months_mono hol hr (by decide) (by decide)

/-- Art. 13(1): months of the objection period from notification; extended by three months at
the initiative of Parliament or Council. -/
def objectionMonths (extended : Bool) : Nat := if extended then 6 else 3

/-- Art. 13(1): last day of the objection period. -/
def objectionDeadline (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  periodEnd hol notified (.months (objectionMonths extended))

/-- Art. 13(1): the extension never shortens the objection period. -/
theorem objection_extension_later (hol : List Date) {n : Date} (hn : n.Valid) :
    objectionDeadline hol n false ≤ objectionDeadline hol n true :=
  periodEnd_months_mono hol hn (by decide) (by decide)

/-- Art. 13: the scrutiny of an adopted RTS by Parliament and Council. -/
structure Scrutiny where
  /-- Art. 11(2): date of notification of the adopted RTS. -/
  notified : Date
  /-- Art. 13(1): the period was extended. -/
  extended : Bool
  /-- Date of an objection by the European Parliament, if any. -/
  parliamentObjection : Option Date
  /-- Date of an objection by the Council, if any. -/
  councilObjection : Option Date
  /-- Art. 13(2) second subparagraph: both informed the Commission they will not object. -/
  bothWaived : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1): an objection made within the period. -/
def Scrutiny.timely (hol : List Date) (s : Scrutiny) : Option Date → Bool
  | none => false
  | some d => decide (d.toDays ≤ objectionDeadline hol s.notified s.extended)

/-- Art. 13(3): an RTS objected to in time by either institution does not enter into force. -/
def Scrutiny.blocked (hol : List Date) (s : Scrutiny) : Bool :=
  s.timely hol s.parliamentObjection || s.timely hol s.councilObjection

/-- Art. 13(2): the RTS may be published on `day` if not blocked, and either the period has
expired or both institutions waived. -/
def Scrutiny.mayPublishOn (hol : List Date) (s : Scrutiny) (day : Date) : Bool :=
  !s.blocked hol &&
    (s.bothWaived || decide (objectionDeadline hol s.notified s.extended < day.toDays))

/-- Art. 13 applies to RTS only (delegated acts); an ITS has no objection period. -/
def scrutinyApplies : Standard → Bool
  | .rts => true
  | .its => false

/-- Art. 13(3): a blocked RTS is never published. -/
theorem blocked_never_published (hol : List Date) (s : Scrutiny) (day : Date)
    (h : s.blocked hol = true) : s.mayPublishOn hol day = false := by
  simp [Scrutiny.mayPublishOn, h]

/-- Art. 14(1): the Commission's notice of non-endorsement or amendment states reasons and goes
to the Authority, Parliament and Council. -/
def nonEndorsementNoticeValid (reasons toAuthority toParliament toCouncil : Bool) : Bool :=
  reasons && toAuthority && toParliament && toCouncil

/-- Art. 14(2): the ad hoc meeting may be called within one month of the notice. -/
def adHocMeetingDeadline (hol : List Date) (notice : Date) : Nat :=
  periodEnd hol notice (.months 1)

/-! ## Art. 16: guidelines and recommendations -/

/-- Art. 16(1): guideline or recommendation. -/
inductive SoftLaw where
  | guideline
  | recommendation
  deriving DecidableEq, Repr

/-- Art. 16(1): addressees of a guideline or recommendation. -/
inductive Addressees where
  /-- All competent authorities. -/
  | allAuthorities
  /-- All financial institutions. -/
  | allInstitutions
  /-- `n` named competent authorities. -/
  | someAuthorities (n : Nat)
  /-- `n` named financial institutions. -/
  | someInstitutions (n : Nat)
  deriving DecidableEq, Repr

/-- Art. 16(1): guidelines are addressed to all competent authorities or all financial
institutions; recommendations to one or more of them. -/
def validAddressees : SoftLaw → Addressees → Bool
  | .guideline, .allAuthorities | .guideline, .allInstitutions => true
  | .guideline, _ => false
  | .recommendation, .someAuthorities n | .recommendation, .someInstitutions n => n ≥ 1
  | .recommendation, _ => true

/-- Art. 16(3) second subparagraph: the answer of a competent authority. -/
inductive Response where
  | complies
  | intendsToComply
  | doesNotComply
  | doesNotIntendToComply
  deriving DecidableEq, Repr

/-- Art. 16(3): a response announcing non-compliance. -/
def Response.nonCompliant : Response → Bool
  | .doesNotComply | .doesNotIntendToComply => true
  | _ => false

/-- Art. 16(3) second subparagraph: last day for the confirmation, two months from issuance. -/
def confirmationDeadline (hol : List Date) (issued : Date) : Nat :=
  periodEnd hol issued (.months 2)

/-- Art. 16(3): a competent authority's confirmation for one guideline or recommendation. -/
structure Confirmation where
  /-- Date of issuance of the guideline or recommendation. -/
  issued : Date
  /-- Date and content of the answer, if any. -/
  answer : Option (Date × Response)
  /-- Reasons stated for non-compliance. -/
  reasons : Bool
  deriving DecidableEq, Repr

/-- Art. 16(3) second subparagraph: the answer came within two months. -/
def Confirmation.timely (hol : List Date) (c : Confirmation) : Bool :=
  match c.answer with
  | none => false
  | some (d, _) => decide (d.toDays ≤ confirmationDeadline hol c.issued)

/-- Art. 16(3) second subparagraph: duty met: a timely answer, with reasons if it announces
non-compliance. -/
def Confirmation.dutyMet (hol : List Date) (c : Confirmation) : Bool :=
  c.timely hol &&
    match c.answer with
    | none => false
    | some (_, r) => !r.nonCompliant || c.reasons

/-- Art. 16(3) third subparagraph: the Authority publishes the fact of non-compliance. -/
def Confirmation.publishedAsNonCompliant (c : Confirmation) : Bool :=
  match c.answer with
  | none => false
  | some (_, r) => r.nonCompliant

/-- Art. 16(3): an answer within two calendar months of issuance is always timely. -/
theorem timely_within_two_months (hol : List Date) (issued d : Date) (r : Response) (rs : Bool)
    (h : d.toDays ≤ (issued.addMonths 2).toDays) :
    (Confirmation.mk issued (some (d, r)) rs).timely hol = true := by
  have := lastDay_le_periodEnd hol issued (.months 2)
  simp only [Period.lastDay] at this
  exact decide_eq_true (Nat.le_trans h this)

/-- Art. 16(3): an answer after the confirmation deadline is late. -/
theorem late_after_deadline (hol : List Date) (issued d : Date) (r : Response) (rs : Bool)
    (h : confirmationDeadline hol issued < d.toDays) :
    (Confirmation.mk issued (some (d, r)) rs).timely hol = false := by
  simp only [Confirmation.timely, decide_eq_false_iff_not]
  omega

/-- Art. 16(3): silence never meets the duty to confirm. -/
theorem silence_breaches (hol : List Date) (issued : Date) (rs : Bool) :
    (Confirmation.mk issued none rs).dutyMet hol = false := rfl

/-! ## Art. 17: breach of Union law -/

/-- Art. 17(3) first subparagraph: last day for the recommendation, two months from initiating
the investigation. -/
def recommendationDeadline (hol : List Date) (opened : Date) : Nat :=
  periodEnd hol opened (.months 2)

/-- Art. 17(3) second subparagraph and 17(5): ten working days from receipt (of the
recommendation or of the formal opinion) for the competent authority to inform. -/
def replyDeadline (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 10

/-- Art. 17(4) first subparagraph: end of the month from receipt of the recommendation; the
Commission may act only if the competent authority has not complied by then. -/
def complianceWindowEnd (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 1)

/-- Art. 17(4) second subparagraph: the formal opinion is issued no later than three months
after adoption of the recommendation; the Commission may extend by one month. -/
def formalOpinionDeadline (hol : List Date) (adopted : Date) (extended : Bool) : Nat :=
  periodEnd hol adopted (.months (if extended then 4 else 3))

/-- Art. 17: dates of a breach procedure. -/
structure BreachCase where
  /-- Art. 17(2): initiation of the investigation. -/
  opened : Date
  /-- Art. 17(3): adoption of the recommendation. -/
  adopted : Date
  /-- Art. 17(3): receipt of the recommendation by the competent authority. -/
  received : Date
  /-- Art. 17(4): the competent authority complied with Union law, and when. -/
  complied : Option Date
  /-- Art. 17(4): date of the Commission's formal opinion, if any. -/
  formalOpinion : Option Date
  /-- Art. 17(4): the Commission extended its period by one month. -/
  extended : Bool
  deriving DecidableEq, Repr

/-- Art. 17(3): the recommendation was adopted in time. -/
def BreachCase.recommendationTimely (hol : List Date) (c : BreachCase) : Bool :=
  decide (c.adopted.toDays ≤ recommendationDeadline hol c.opened)

/-- Art. 17(4) first subparagraph: the competent authority had not complied within one month of
receipt. -/
def BreachCase.noComplianceInMonth (hol : List Date) (c : BreachCase) : Bool :=
  match c.complied with
  | none => true
  | some d => decide (complianceWindowEnd hol c.received < d.toDays)

/-- Art. 17(4): the formal opinion is lawful as to time: after the compliance month has run
without compliance, and within three (or four) months of adoption of the recommendation. -/
def BreachCase.opinionTimely (hol : List Date) (c : BreachCase) : Bool :=
  match c.formalOpinion with
  | none => false
  | some d =>
    c.noComplianceInMonth hol &&
      decide (complianceWindowEnd hol c.received < d.toDays) &&
      decide (d.toDays ≤ formalOpinionDeadline hol c.adopted c.extended)

/-- Art. 17(6): conditions for a decision of the Authority addressed to a financial
institution. -/
structure InstitutionDecision where
  /-- Art. 17(4): the Commission issued a formal opinion. -/
  formalOpinionIssued : Bool
  /-- Art. 17(6): the competent authority did not comply within the period specified. -/
  authorityDidNotComply : Bool
  /-- Art. 17(6): timely remedy necessary for neutral competition or orderly functioning and
  integrity of the financial system. -/
  necessary : Bool
  /-- Art. 17(6): the requirements are directly applicable to financial institutions. -/
  directlyApplicable : Bool
  /-- Art. 17(6) second subparagraph: the decision conforms to the formal opinion. -/
  conformsToOpinion : Bool
  deriving DecidableEq, Repr

/-- Art. 17(6): the Authority may adopt the decision. -/
def InstitutionDecision.allowed (d : InstitutionDecision) : Bool :=
  d.formalOpinionIssued && d.authorityDidNotComply && d.necessary && d.directlyApplicable &&
    d.conformsToOpinion

/-- Art. 17(6): no decision to a financial institution without a Commission formal opinion. -/
theorem decision_requires_opinion (d : InstitutionDecision) (h : d.allowed = true) :
    d.formalOpinionIssued = true := by
  simp only [InstitutionDecision.allowed, Bool.and_eq_true] at h
  exact h.1.1.1.1

/-- Non-vacuity witness for Art. 17(6). -/
theorem decision_possible : ∃ d : InstitutionDecision, d.allowed = true :=
  ⟨⟨true, true, true, true, true⟩, rfl⟩

/-- Arts. 17(7), 18(5) and 19(5): whose decision governs a matter. -/
inductive Governing where
  | authorityDecision
  | ebaDecision
  deriving DecidableEq, Repr

/-- Arts. 17(7), 18(5) and 19(5): an Authority decision to a financial institution prevails over
any previous decision of the competent authorities on the same matter. -/
def governing (ebaDecisionToInstitution : Bool) : Governing :=
  if ebaDecisionToInstitution then .ebaDecision else .authorityDecision

/-- Art. 17(3): ten working days take at least ten calendar days. -/
theorem reply_at_least_ten_days (hol : List Date) (r : Date) :
    r.toDays + 10 ≤ replyDeadline hol r :=
  le_addWorkingDays hol r.toDays 10

/-- Art. 17(4): extending the Commission's period never ends it earlier. -/
theorem opinion_extension_later (hol : List Date) {a : Date} (ha : a.Valid) :
    formalOpinionDeadline hol a false ≤ formalOpinionDeadline hol a true :=
  periodEnd_months_mono hol ha (by decide) (by decide)

/-- Arts. 17(3) and 17(4): deadlines in order: the formal opinion deadline never falls before
the recommendation deadline when the recommendation was adopted after the opening. -/
theorem recommendation_before_opinion (hol : List Date) {o a : Date} (ho : o.Valid)
    (ha : a.Valid) (h : o ≤ a) (ext : Bool) :
    recommendationDeadline hol o ≤ formalOpinionDeadline hol a ext := by
  have h1 := periodEnd_mono ho ha h hol (.months 2)
  have h2 : periodEnd hol a (.months 2) ≤ periodEnd hol a (.months (if ext then 4 else 3)) :=
    periodEnd_months_mono hol ha (by decide) (by cases ext <;> decide)
  unfold recommendationDeadline formalOpinionDeadline
  omega

/-! ## Art. 18: emergency situations -/

/-- Art. 18(2): a Council decision determining an emergency situation, renewed monthly. -/
structure Emergency where
  /-- Date of adoption of the Council decision. -/
  adopted : Date
  /-- Number of monthly renewals. -/
  renewals : Nat
  /-- Art. 18(2): date of discontinuation declared by the Council, if any. -/
  discontinued : Option Date
  deriving DecidableEq, Repr

/-- Art. 18(2): if not renewed at the end of a one-month period, the decision expires. -/
def Emergency.expiry (e : Emergency) : Date := e.adopted.addMonths (e.renewals + 1)

/-- Art. 18(2): the emergency situation is in force on `day`. -/
def Emergency.inForce (e : Emergency) (day : Date) : Bool :=
  decide (e.adopted.toDays ≤ day.toDays) && decide (day.toDays < e.expiry.toDays) &&
    match e.discontinued with
    | none => true
    | some d => decide (day.toDays < d.toDays)

/-- Art. 18(2): without renewal, the decision has lapsed one month after adoption. -/
theorem emergency_lapses (e : Emergency) (h0 : e.renewals = 0) (day : Date)
    (h : (e.adopted.addMonths 1).toDays ≤ day.toDays) : e.inForce day = false := by
  simp only [Emergency.inForce, Emergency.expiry, h0, Nat.zero_add]
  have : decide (day.toDays < (e.adopted.addMonths 1).toDays) = false := by
    simp only [decide_eq_false_iff_not]; omega
  simp [this]

/-- Art. 18(3): conditions for a decision of the Authority to competent authorities. -/
def emergencyDecisionAllowed (councilDecisionInForce exceptional coordinatedActionNecessary :
    Bool) : Bool :=
  councilDecisionInForce && exceptional && coordinatedActionNecessary

/-- Art. 18(4): conditions for a decision to a financial institution: an Art. 18(3) decision not
complied with, directly applicable requirements, non-application or manifest breach, and urgent
remedying necessary. -/
def emergencyInstitutionDecisionAllowed (art18_3Decision notComplied directlyApplicable
    manifestBreach urgent : Bool) : Bool :=
  art18_3Decision && notComplied && directlyApplicable && manifestBreach && urgent

/-! ## Art. 19: binding mediation -/

/-- Art. 19(1a)(b)(ii): where no time limit is set, disagreement must be notified once two
months have elapsed from receipt of a request without a satisfying decision. -/
def presumedDisagreementAfter (hol : List Date) (requestReceived : Date) : Nat :=
  periodEnd hol requestReceived (.months 2)

/-- Art. 19(1a)(b)(ii): the authorities must notify the disagreement on `day`. -/
def mustNotifyDisagreement (hol : List Date) (requestReceived day : Date) (satisfied : Bool) :
    Bool :=
  !satisfied && decide (presumedDisagreementAfter hol requestReceived < day.toDays)

/-- Art. 19(2), (3): a mediation. -/
structure Mediation where
  /-- Art. 19(2): end of the conciliation phase set by the Authority. -/
  conciliationEnd : Date
  /-- Art. 19(2): agreement reached in conciliation. -/
  agreement : Bool
  deriving DecidableEq, Repr

/-- Art. 19(3): the Authority may take a binding decision only after the conciliation phase has
ended without agreement. -/
def Mediation.mayDecide (m : Mediation) (day : Date) : Bool :=
  !m.agreement && decide (m.conciliationEnd.toDays < day.toDays)

/-- Art. 19(3): no binding decision during the conciliation phase. -/
theorem no_decision_during_conciliation (m : Mediation) (day : Date)
    (h : day.toDays ≤ m.conciliationEnd.toDays) : m.mayDecide day = false := by
  simp only [Mediation.mayDecide]
  have : decide (m.conciliationEnd.toDays < day.toDays) = false := by
    simp only [decide_eq_false_iff_not]; omega
  simp [this]

/-- Art. 19(3): an agreement ends the matter. -/
theorem no_decision_after_agreement (c : Date) (day : Date) :
    (Mediation.mk c true).mayDecide day = false := rfl

/-- Art. 19(4): a decision to a financial institution requires non-compliance with the Art.
19(3) decision and requirements directly applicable to the institution. -/
def mediationInstitutionDecisionAllowed (art19_3Decision notComplied directlyApplicable : Bool) :
    Bool :=
  art19_3Decision && notComplied && directlyApplicable

/-! ## Art. 44: Board of Supervisors -/

/-- Art. 44(1): a voting member of the Board of Supervisors (head of a national competent
authority). -/
structure Member where
  /-- Population of its Member State (Art. 16(4) TEU). -/
  population : Nat
  /-- From a Member State participating in the SSM (Art. 2(1) of Regulation 1024/2013). -/
  participating : Bool
  /-- Present at the vote. -/
  present : Bool
  /-- Vote cast (an absent member is counted as abstaining). -/
  vote : Vote
  deriving DecidableEq, Repr

/-- Art. 44(1): the voting members of the Board of Supervisors. -/
abbrev Board := List Member

/-- Art. 44(1): the effective vote of a member. -/
def Member.cast (m : Member) : Vote := if m.present then m.vote else .abstain

/-- Art. 44(1) second subparagraph: the board as a Council-type ballot for Art. 16(4) TEU. -/
def ballot (b : Board) : Ballot := b.map fun m => (m.population, m.cast)

/-- Art. 44(1): members in favour, optionally restricted to one group and to those present. -/
def yesIn (b : Board) (p : Member → Bool) : Nat :=
  (b.filter fun m => p m && m.cast == .inFavour).length

/-- Art. 44(1): number of members of a group. -/
def countIn (b : Board) (p : Member → Bool) : Nat := (b.filter p).length

/-- Art. 44(1): a simple majority within a group; an empty group is satisfied (assumption). -/
def majorityIn (b : Board) (p : Member → Bool) : Bool :=
  countIn b p == 0 || decide (2 * yesIn b p > countIn b p)

/-- Art. 44(1) first subparagraph: simple majority of the members. -/
def simpleMajority (b : Board) : Bool := decide (2 * yesIn b (fun _ => true) > b.length)

/-- Art. 44(1) second subparagraph: for Arts. 10 to 16 and Chapter VI, qualified majority under
Art. 16(4) TEU, including a simple majority of the participating and of the non-participating
members present at the vote. -/
def qualifiedMajority (b : Board) : Bool :=
  decide (Qmv (ballot b)) &&
    majorityIn b (fun m => m.participating && m.present) &&
    majorityIn b (fun m => !m.participating && m.present)

/-- Art. 44(1) fourth subparagraph: panels (Art. 41) and peer review committee, absent
consensus: three quarters of the voting members. -/
def threeQuarters (b : Board) : Bool := decide (4 * yesIn b (fun _ => true) ≥ 3 * b.length)

/-- Art. 44(1) fifth subparagraph: Art. 18(3) and (4) decisions: simple majority of the voting
members including simple majorities of the participating and non-participating members. -/
def emergencyMajority (b : Board) : Bool :=
  simpleMajority b && majorityIn b (fun m => m.participating) &&
    majorityIn b (fun m => !m.participating)

/-- Art. 44(3b): members voting against (objecting) in a group. -/
def againstIn (b : Board) (p : Member → Bool) : Nat :=
  (b.filter fun m => p m && m.cast == .against).length

/-- Art. 44(3b): decisions under Arts. 17 and 19. In the written procedure the decision is
adopted unless a simple majority of the participating, or of the non-participating, members
objects; if three members object to the written procedure, the Board decides by
`emergencyMajority`. With four or fewer non-participating members: simple majority including
at least one non-participating vote. -/
def breachMediationAdopted (b : Board) (writtenProcedureObjected : Bool) : Bool :=
  if countIn b (fun m => !m.participating) ≤ 4 then
    simpleMajority b && decide (yesIn b (fun m => !m.participating) ≥ 1)
  else if writtenProcedureObjected then emergencyMajority b
  else
    !decide (2 * againstIn b (fun m => m.participating) > countIn b (fun m => m.participating)) &&
      !decide (2 * againstIn b (fun m => !m.participating) >
        countIn b (fun m => !m.participating))

/-- Art. 44(1): the kinds of decisions of the Board of Supervisors. -/
inductive DecisionKind where
  /-- Acts under Arts. 10 to 16 and Chapter VI (qualified majority). -/
  | standardsOrBudget
  /-- Composition of panels (Art. 41) and peer review committee (Art. 30(2)). -/
  | panels
  /-- Decisions under Art. 18(3) and (4). -/
  | emergency
  /-- Decisions under Arts. 17 and 19 (Art. 44(3b)). -/
  | breachOrMediation
  /-- Any other decision (simple majority). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 44(1) and (3b): whether the Board adopts a decision of the given kind. -/
def adopted (k : DecisionKind) (b : Board) (writtenProcedureObjected : Bool := false) : Bool :=
  match k with
  | .standardsOrBudget => qualifiedMajority b
  | .panels => threeQuarters b
  | .emergency => emergencyMajority b
  | .breachOrMediation => breachMediationAdopted b writtenProcedureObjected
  | .other => simpleMajority b

/-- Art. 44(1): an emergency decision always carries a simple majority of the members. -/
theorem emergency_implies_simple (b : Board) (h : adopted .emergency b = true) :
    simpleMajority b = true := by
  simp only [adopted, emergencyMajority, Bool.and_eq_true] at h
  exact h.1.1

/-! ## Arts. 58 and 60: Board of Appeal -/

/-- Art. 58(6): a vote of the Board of Appeal (six members, two appointed by the Authority). -/
structure AppealVote where
  /-- Members in favour, out of six. -/
  inFavour : Nat
  /-- Of those, members appointed by the Authority (out of two). -/
  authorityAppointeesInFavour : Nat
  deriving DecidableEq, Repr

/-- Art. 58(6): at least four of six in favour; where the decision appealed falls within this
Regulation, including at least one of the two Authority appointees. -/
def AppealVote.adopted (v : AppealVote) (withinThisRegulation : Bool) : Bool :=
  decide (v.inFavour ≥ 4) && (!withinThisRegulation || decide (v.authorityAppointeesInFavour ≥ 1))

/-- Art. 58(6): within this Regulation, an Authority appointee must be in the majority. -/
theorem appeal_needs_appointee (v : AppealVote) (h : v.adopted true = true) :
    v.authorityAppointeesInFavour ≥ 1 := by
  simp only [AppealVote.adopted, Bool.and_eq_true, decide_eq_true_eq, Bool.not_true,
    Bool.false_or] at h
  exact h.2

/-- Art. 60(2): the appeal period runs from notification or, absent notification, from
publication. -/
def appealStart (notified : Option Date) (published : Date) : Date := notified.getD published

/-- Art. 60(2) first subparagraph: last day for filing an appeal, three months. -/
def appealDeadline (hol : List Date) (notified : Option Date) (published : Date) : Nat :=
  periodEnd hol (appealStart notified published) (.months 3)

/-- Art. 60(2) first subparagraph: an appeal filed in time. -/
def appealTimely (hol : List Date) (notified : Option Date) (published filed : Date) : Bool :=
  decide (filed.toDays ≤ appealDeadline hol notified published)

/-- Art. 60(2) second subparagraph: the Board of Appeal decides within three months of lodging. -/
def boardDecisionDeadline (hol : List Date) (lodged : Date) : Nat :=
  periodEnd hol lodged (.months 3)

/-- Art. 60(3): an appeal has no suspensive effect unless the Board of Appeal suspends. -/
def contestedDecisionApplies (boardSuspends : Bool) : Bool := !boardSuspends

/-- Art. 60(2): an appeal filed within three calendar months is always timely. -/
theorem appeal_within_three_months (hol : List Date) (n : Date) (p f : Date)
    (h : f.toDays ≤ (n.addMonths 3).toDays) : appealTimely hol (some n) p f = true := by
  have := lastDay_le_periodEnd hol n (.months 3)
  simp only [Period.lastDay] at this
  exact decide_eq_true (Nat.le_trans h this)

/-- Art. 60(2): an appeal filed after the deadline is out of time. -/
theorem appeal_late (hol : List Date) (n : Option Date) (p f : Date)
    (h : appealDeadline hol n p < f.toDays) : appealTimely hol n p f = false := by
  simp only [appealTimely, decide_eq_false_iff_not]
  omega

/-- Art. 60(2): deadlines in order: for an appeal lodged on or after the start of the appeal
period, the Board's decision deadline is never before the appeal deadline. -/
theorem board_deadline_after_appeal_deadline (hol : List Date) {s l : Date} (hs : s.Valid)
    (hl : l.Valid) (h : s ≤ l) :
    appealDeadline hol (some s) s ≤ boardDecisionDeadline hol l :=
  periodEnd_mono hs hl h hol (.months 3)

/-! ### Art. 80 of 32010R1093: repeal -/

/-- Art. 80 of 32010R1093: Commission Decision 2009/78/EC (establishing CEBS) is repealed with effect from 1 January 2011. -/
def art80Repealed : String := "Commission Decision 2009/78/EC (establishing CEBS)"

/-- Art. 80 of 32010R1093: the repeal takes effect on 1 January 2011. -/
def art80RepealEffective : EuLaw.Time.Date := ⟨2011, 1, 1⟩

end EuLaw.Banking.EBA

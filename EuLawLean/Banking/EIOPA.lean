import EuLawLean.Banking.EBA

/-!
# Regulation (EU) No 1094/2010 establishing the European Insurance and Occupational Pensions Authority (EIOPA)

Source: consolidated version 02010R1094-20251110 retrieved from CELLAR on 11 December 2026
(ELI <http://data.europa.eu/eli/reg/2010/1094/2025-11-10>). Amendments consolidated: Directive
2014/51/EU (Omnibus II, M1), Regulation (EU) 2019/2175 (ESA review, M2), Regulation (EU)
2024/1620 (AMLA, M3: deletions and the AMLA observer of Art. 40(5)) and Regulation (EU)
2025/2088 (M4: opinions on redundant or obsolete reporting, Art. 16a(1)). CELLAR also records
Regulation (EU) No 258/2014 (a funding programme) and Directive (EU) 2025/1 (insurance recovery
and resolution) as amending acts; Directive 2025/1 is not in the consolidated version used and its
text was not read in this run, so any amendment it makes is not modelled.

This is the twin of the EBA Regulation 1093/2010 (`EuLaw.Banking.EBA`). The generic structures of
that module (`Scrutiny`, `Confirmation`, `BreachCase`, `InstitutionDecision`, `Emergency`,
`Mediation`, `AppealVote`) are reused; the time limits are defined again here citing this
Regulation and proved equal to the EBA ones (the texts of Arts. 10, 13 to 17, 19(1a) and 60(2)
are the same).

## Checked figures and rules

* Art. 1(2): the Authority acts within the scope of Directive 2009/138/EC (Solvency II, see
  `EuLaw.Finance.SolvencyII`) except its Title IV, Directives 2002/87/EC, (EU) 2016/97 (IDD) and
  (EU) 2016/2341 (IORP II), and Directive 2002/65/EC to the extent it applies to insurance and
  reinsurance undertakings, IORPs and insurance intermediaries. Art. 1(3): action in the field of
  those entities and financial conglomerates on issues not directly covered, where necessary.
* Art. 8(2): the instruments, including Art. 29a recommendations (point (ca)).
* Art. 9(5): temporary product intervention, reviewed at least every six months; after at least
  two consecutive renewals the Authority may decide on annual renewal; a Member State's request for
  reconsideration is decided by the qualified majority of Art. 44(1) second subparagraph.
* Art. 10(1): the Commission decides on a draft RTS within three months of receipt (no extension);
  six weeks for the Authority to resubmit; Art. 10(2), (3): adoption without a draft only after a
  new time limit is also missed.
* Art. 13(1): objection period of three months from notification, extended by three months.
* Art. 14(2): ad hoc meeting within one month of the non-endorsement notice.
* Art. 15(1): the Commission decides on a draft ITS within three months, extendable by one month.
* Art. 16(3): confirmation of compliance within two months of issuance; reasons for
  non-compliance; publication of non-compliance.
* Art. 16a(3): opinion on a prudential assessment of a cross-border acquisition under Solvency II,
  except on the criterion of point (e) of Art. 59(1) of Directive 2009/138/EC.
* Art. 17: recommendation not later than two months from initiating the investigation; reply
  within ten working days; Commission formal opinion where no compliance within one month of
  receipt, no later than three months after adoption of the recommendation, extendable by one
  month; reply within ten working days (Art. 17(5)); Art. 17(6) decision to a financial
  institution.
* Art. 18(2): Council emergency decision lapsing if not renewed at the end of a one-month period.
* Art. 19(1a)(b)(ii): disagreement presumed two months after receipt of a request.
* Art. 44(1): simple majority of the members; qualified majority of Art. 16(4) TEU (and Art. 3 of
  Protocol No 36) for Arts. 10 to 16, Art. 9(5) third subparagraph and Chapter VI, the Chairperson
  not voting; three quarters of the voting members for panels and the peer review committee
  absent consensus; simple majority of the voting members for Art. 18(3) and (4).
* Art. 44(4): written procedure for Arts. 17, 19 and 30, eight working days to vote, adopted
  unless a simple majority objects, abstentions not counted; three objections to the written
  procedure send the decision to the Board under Art. 44(1).
* Arts. 45(1), (2), 45a(1), (2): Management Board of the Chairperson and six elected members;
  elected members serve two and a half years, extendable once; simple majority, the Chairperson
  voting; the Commission representative votes on Art. 63 matters.
* Art. 48(3), (4): Chairperson's term of five years, extendable once; evaluation by the Board of
  Supervisors in the nine months preceding the end of the five-year term.
* Art. 58(4), (6): Board of Appeal members serve five years, extendable once; decisions by four
  of six, including an Authority appointee where the appealed decision falls within this
  Regulation.
* Art. 60(2), (3): appeal within three months of notification (or publication); the Board of
  Appeal decides within three months of lodging; no suspensive effect unless suspended.
* Art. 60a: reasoned advice to the Commission on acts under Arts. 16 and 16b.

## Differences from the EBA Regulation 1093/2010 (as modelled in `EuLaw.Banking.EBA`)

* Art. 44(1): no double majority of SSM-participating and non-participating members (that
  feature of the EBA text reflects the banking union). The EIOPA text says that the Chairperson
  does not vote on qualified-majority decisions and lists Art. 9(5) third subparagraph among them.
* Art. 44(1) fifth subparagraph: Art. 18(3), (4) decisions by a simple majority of the voting
  members only.
* Art. 44(4) (EBA: Art. 44(3b)): written procedure also for Art. 30 (peer reviews), with eight
  working days to vote and a single objection threshold.
* Art. 8(2)(ca): Art. 29a recommendations are listed as an instrument.
* Art. 19(6) refers to "the report referred to in Article 50(2)"; Art. 50 is not among the
  articles in force of the consolidated text (dangling reference, not modelled).
* Art. 60(2): the Board of Appeal decides within three months of lodging (not two), as in the EBA
  text.

## Assumptions

* Regulation 1182/71 governs the procedural periods, including those running for the Commission,
  Parliament and Council; terms of office are counted in calendar months with `Date.addMonths`.
* Art. 1(2): the condition "to the extent that those acts apply to insurance undertakings, ..." is
  read as limiting only Directive 2002/65/EC (as in the EBA module); that Directive, repealed by
  Directive (EU) 2023/2673 with effect from 19 June 2026, is kept as a scope entry.
* Art. 13(1): the extended objection period is six months from notification.
* Art. 44(1): "simple majority of its members" is counted over the voting members (the Chairperson
  and the heads of the national authorities); an absent member counts as not in favour.
* Art. 44(4): "unless a simple majority of voting members objects" is read with the next sentence
  ("shall not be considered when calculating the number of votes cast"): the decision fails if the
  objections exceed half of the votes cast (approvals and objections). The literal reading (more
  than half of all voting members) is `objectedByMembers`; it is weaker, and the tests show the
  two readings differ.
* Art. 44(4): where three voting members object to the written procedure, "the procedure set out
  in paragraph 1" is the simple majority of its first subparagraph.
* Arts. 45(2), 48(3), 58(4): an extension "once" is of the same length as the term.
* Art. 9(5): "at least every six months" is the maximum interval between reviews; annual renewal
  is available only after two consecutive renewals.

Not modelled: tasks and powers beyond Art. 8(2) (Arts. 2 to 7, 9 apart from 9(5), 9a, 16b, 17a,
20 to 39), the delegation and revocation of RTS powers (Arts. 11, 12), the composition and
independence rules (Arts. 40 to 43a, 46, 49 to 57 apart from those listed), the Board of Appeal's
independence (Art. 59), remedies before the Court (Art. 61), budget and staff (Chapter VI) and the
final provisions.
-/

namespace EuLaw.Banking.EIOPA

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions (Vote Ballot Qmv)
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays)

/-! ## Art. 1: scope -/

/-- Art. 1(2): the legislative acts within whose scope the Authority acts. -/
inductive ScopeAct where
  /-- Directive 2009/138/EC (Solvency II, `EuLaw.Finance.SolvencyII`), except its Title IV. -/
  | dir2009_138
  /-- Directive 2002/87/EC (financial conglomerates). -/
  | dir2002_87
  /-- Directive (EU) 2016/97 (insurance distribution). -/
  | dir2016_97
  /-- Directive (EU) 2016/2341 (IORP II). -/
  | dir2016_2341
  /-- Directive 2002/65/EC (distance marketing), relevant parts, to the extent it applies to the
  insurance sector. -/
  | dir2002_65
  /-- Any further legally binding Union act conferring tasks on the Authority. -/
  | conferringAct
  /-- Any other act. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2): whether the Authority acts within the scope of an act. `inTitleIV`: the matter
falls under Title IV of Solvency II (reorganisation and winding-up), excluded; `appliesToSector`:
Directive 2002/65/EC applies to insurance and reinsurance undertakings, IORPs or insurance
intermediaries. -/
def ScopeAct.withinScope (a : ScopeAct) (inTitleIV appliesToSector : Bool) : Bool :=
  match a with
  | .dir2009_138 => !inTitleIV
  | .dir2002_65 => appliesToSector
  | .other => false
  | _ => true

/-- Art. 1(3): the entities in whose field of activities the Authority acts. -/
inductive Entity where
  | insuranceUndertaking
  | reinsuranceUndertaking
  | financialConglomerate
  | iorp
  | insuranceIntermediary
  | other
  deriving DecidableEq, Repr

/-- Art. 1(3): the Authority acts on issues not directly covered by the Art. 1(2) acts (including
corporate governance, auditing and financial reporting) in the field of the listed entities,
provided that the action is necessary for the effective and consistent application of those acts. -/
def mayActOnUncoveredIssue (e : Entity) (necessary : Bool) : Bool :=
  e != .other && necessary

/-- Art. 1(2): Title IV of Solvency II is outside the Authority's scope. -/
theorem solvencyII_titleIV_excluded (s : Bool) : ScopeAct.dir2009_138.withinScope true s = false :=
  rfl

/-! ## Art. 8(2): instruments -/

/-- Art. 8(2): the instruments through which the Authority acts. -/
inductive Instrument where
  /-- Art. 8(2)(a), Art. 10. -/
  | draftRts
  /-- Art. 8(2)(b), Art. 15. -/
  | draftIts
  /-- Art. 8(2)(c), Art. 16. -/
  | guideline
  /-- Art. 8(2)(c), Art. 16. -/
  | recommendation
  /-- Art. 8(2)(ca), Art. 29a. -/
  | supervisoryPriorityRecommendation
  /-- Art. 8(2)(d), Art. 17(3). -/
  | breachRecommendation
  /-- Art. 8(2)(da), Art. 9(3). -/
  | warning
  /-- Art. 8(2)(e), Arts. 18(3) and 19(3). -/
  | decisionToAuthority
  /-- Art. 8(2)(f), Arts. 17(6), 18(4) and 19(4). -/
  | decisionToInstitution
  /-- Art. 8(2)(g), Art. 16a. -/
  | opinion
  /-- Art. 8(2)(ga), Art. 16b. -/
  | qaAnswer
  /-- Art. 60(1): any other decision under the Art. 1(2) acts (including Art. 9(5) measures). -/
  | otherDecision
  deriving DecidableEq, Repr

/-- Art. 8(2)(e), (f), Arts. 17(7), 18(5), 19(3): only decisions are legally binding. -/
def Instrument.binding : Instrument → Bool
  | .decisionToAuthority | .decisionToInstitution | .otherDecision => true
  | _ => false

/-- Art. 60(1): decisions under Arts. 17, 18 and 19 and other decisions under the Art. 1(2) acts
may be appealed by the addressee or a person directly and individually concerned. -/
def Instrument.appealable (i : Instrument) (addresseeOrConcerned : Bool) : Bool :=
  i.binding && addresseeOrConcerned

/-- Art. 60a: reasoned advice to the Commission is open against action under Arts. 16 and 16b. -/
def Instrument.reasonedAdviceOpen : Instrument → Bool
  | .guideline | .recommendation | .qaAnswer => true
  | _ => false

/-- Art. 60(1): only binding instruments are appealable. -/
theorem appealable_binding (i : Instrument) (c : Bool) (h : i.appealable c = true) :
    i.binding = true := by
  simp only [Instrument.appealable, Bool.and_eq_true] at h
  exact h.1

/-! ## Art. 9(5): temporary product intervention -/

/-- Art. 9(5) second subparagraph: months until the next mandatory review of a prohibition or
restriction: six, or twelve once the Authority has decided on annual renewal after at least two
consecutive renewals. -/
def reviewIntervalMonths (consecutiveRenewals : Nat) (annualDecided : Bool) : Nat :=
  if annualDecided && decide (2 ≤ consecutiveRenewals) then 12 else 6

/-- Art. 9(5) second subparagraph: annual renewal is not available before two renewals. -/
theorem no_annual_before_two (k : Nat) (h : k < 2) (a : Bool) : reviewIntervalMonths k a = 6 := by
  unfold reviewIntervalMonths
  have : decide (2 ≤ k) = false := by simp only [decide_eq_false_iff_not]; omega
  simp [this]

/-- Art. 9(5) second subparagraph: the review interval never exceeds a year. -/
theorem reviewInterval_le_twelve (k : Nat) (a : Bool) : reviewIntervalMonths k a ≤ 12 := by
  unfold reviewIntervalMonths; split <;> omega

/-- Art. 9(5) second subparagraph: last date for the next review from the last decision. -/
def nextReviewBy (decided : Date) (consecutiveRenewals : Nat) (annualDecided : Bool) : Date :=
  decided.addMonths (reviewIntervalMonths consecutiveRenewals annualDecided)

/-! ## Arts. 10 to 15: technical standards -/

/-- Art. 10(1) fourth subparagraph and Art. 15(1) third subparagraph: months the Commission has
to decide; only for an ITS may it extend the period by one month. -/
def commissionMonths : EBA.Standard → Bool → Nat
  | .rts, _ => 3
  | .its, extended => if extended then 4 else 3

/-- Arts. 10(1) and 15(1): last day for the Commission's decision, from receipt of the draft. -/
def commissionDeadline (hol : List Date) (receipt : Date) (s : EBA.Standard) (extended : Bool) :
    Nat :=
  periodEnd hol receipt (.months (commissionMonths s extended))

/-- Art. 10(1) fifth subparagraph, 10(3) fourth subparagraph, 15(1) fourth and 15(3) fourth
subparagraphs: six weeks for the Authority to amend and resubmit. -/
def resubmissionDeadline (hol : List Date) (sentBack : Date) : Nat :=
  periodEnd hol sentBack (.weeks 6)

/-- Art. 13(1): last day of the objection period, three months from notification, six if
extended. -/
def objectionDeadline (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  periodEnd hol notified (.months (if extended then 6 else 3))

/-- Art. 14(2): last day to invite the Commissioner and the Chairperson to an ad hoc meeting. -/
def adHocMeetingDeadline (hol : List Date) (notice : Date) : Nat :=
  periodEnd hol notice (.months 1)

/-- Arts. 10 and 15 of Regulation 1094/2010 give the same Commission deadline as those of
Regulation 1093/2010. -/
theorem commissionDeadline_eq_eba (hol : List Date) (r : Date) (s : EBA.Standard) (e : Bool) :
    commissionDeadline hol r s e = EBA.commissionDeadline hol r s e := by
  cases s <;> rfl

/-- Arts. 13(1) of Regulations 1094/2010 and 1093/2010 give the same objection period, so
`EBA.Scrutiny` applies unchanged. -/
theorem objectionDeadline_eq_eba (hol : List Date) (n : Date) (e : Bool) :
    objectionDeadline hol n e = EBA.objectionDeadline hol n e := rfl

/-- Art. 10(1): the Commission's period for an RTS cannot be extended. -/
theorem rts_no_extension (hol : List Date) (r : Date) :
    commissionDeadline hol r .rts true = commissionDeadline hol r .rts false := rfl

/-- Art. 15(1): the one-month extension for an ITS never ends the period earlier. -/
theorem its_extension_later (hol : List Date) {r : Date} (hr : r.Valid) :
    commissionDeadline hol r .its false ≤ commissionDeadline hol r .its true :=
  EBA.periodEnd_months_mono hol hr (by decide) (by decide)

/-- Art. 13(1): the extension never shortens the objection period. -/
theorem objection_extension_later (hol : List Date) {n : Date} (hn : n.Valid) :
    objectionDeadline hol n false ≤ objectionDeadline hol n true :=
  EBA.periodEnd_months_mono hol hn (by decide) (by decide)

/-- Arts. 10(1) and 13(1): deadlines in order: for an RTS notified on or after receipt of the
draft, the end of the objection period never precedes the Commission's deadline. -/
theorem commission_before_objection (hol : List Date) {r n : Date} (hr : r.Valid) (hn : n.Valid)
    (h : r ≤ n) (ext : Bool) :
    commissionDeadline hol r .rts false ≤ objectionDeadline hol n ext := by
  have h1 := periodEnd_mono hr hn h hol (.months 3)
  have h2 : periodEnd hol n (.months 3) ≤ periodEnd hol n (.months (if ext then 6 else 3)) :=
    EBA.periodEnd_months_mono hol hn (by decide) (by cases ext <;> decide)
  show periodEnd hol r (.months 3) ≤ periodEnd hol n (.months (if ext then 6 else 3))
  omega

/-! ## Art. 16: guidelines and recommendations -/

/-- Art. 16(3) second subparagraph: last day for confirming compliance, two months from issuance. -/
def confirmationDeadline (hol : List Date) (issued : Date) : Nat :=
  periodEnd hol issued (.months 2)

/-- Art. 16(3) is worded as in Regulation 1093/2010, so `EBA.Confirmation` applies unchanged. -/
theorem confirmationDeadline_eq_eba (hol : List Date) (i : Date) :
    confirmationDeadline hol i = EBA.confirmationDeadline hol i := rfl

/-! ## Art. 16a(3): opinions on acquisitions under Solvency II -/

/-- Art. 59(1) of Directive 2009/138/EC: the criteria for assessing a proposed acquisition of a
qualifying holding in an insurance or reinsurance undertaking. -/
inductive AcquisitionCriterion where
  /-- (a) reputation of the proposed acquirer. -/
  | reputationAcquirer
  /-- (b) reputation and experience of those who will direct the business. -/
  | reputationManagement
  /-- (c) financial soundness of the proposed acquirer. -/
  | financialSoundness
  /-- (d) ability to comply with the prudential requirements. -/
  | prudentialCompliance
  /-- (e) money laundering or terrorist financing. -/
  | moneyLaundering
  deriving DecidableEq, Repr

/-- Art. 16a(3): at the request of a competent authority concerned, the Authority may give an
opinion on a cross-border prudential assessment, except on the criterion of Art. 59(1)(e) of
Directive 2009/138/EC, and before the end of the assessment period. -/
def acquisitionOpinionAllowed (requested crossBorder : Bool) (c : AcquisitionCriterion)
    (beforeAssessmentEnd : Bool) : Bool :=
  requested && crossBorder && c != .moneyLaundering && beforeAssessmentEnd

/-- Art. 16a(3): never an opinion on the money laundering criterion. -/
theorem no_opinion_on_aml (r x e : Bool) :
    acquisitionOpinionAllowed r x .moneyLaundering e = false := by
  cases r <;> cases x <;> rfl

/-! ## Art. 17: breach of Union law -/

/-- Art. 17(3) first subparagraph: last day for the recommendation, two months from initiating
the investigation. -/
def recommendationDeadline (hol : List Date) (opened : Date) : Nat :=
  periodEnd hol opened (.months 2)

/-- Art. 17(3) second subparagraph and 17(5): ten working days from receipt. -/
def replyDeadline (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 10

/-- Art. 17(4) first subparagraph: end of the month from receipt of the recommendation. -/
def complianceWindowEnd (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 1)

/-- Art. 17(4) second subparagraph: formal opinion no later than three months after adoption of
the recommendation; four if the Commission extends. -/
def formalOpinionDeadline (hol : List Date) (adopted : Date) (extended : Bool) : Nat :=
  periodEnd hol adopted (.months (if extended then 4 else 3))

/-- Art. 17 is worded as in Regulation 1093/2010 for the time limits, so `EBA.BreachCase` applies
unchanged. -/
theorem breach_deadlines_eq_eba (hol : List Date) (d : Date) (e : Bool) :
    recommendationDeadline hol d = EBA.recommendationDeadline hol d ∧
      replyDeadline hol d = EBA.replyDeadline hol d ∧
      complianceWindowEnd hol d = EBA.complianceWindowEnd hol d ∧
      formalOpinionDeadline hol d e = EBA.formalOpinionDeadline hol d e :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Art. 17(3): ten working days take at least ten calendar days. -/
theorem reply_at_least_ten_days (hol : List Date) (r : Date) :
    r.toDays + 10 ≤ replyDeadline hol r :=
  le_addWorkingDays hol r.toDays 10

/-- Art. 17(4): extending the Commission's period never ends it earlier. -/
theorem opinion_extension_later (hol : List Date) {a : Date} (ha : a.Valid) :
    formalOpinionDeadline hol a false ≤ formalOpinionDeadline hol a true :=
  EBA.periodEnd_months_mono hol ha (by decide) (by decide)

/-- Arts. 17(3), (4): deadlines in order: the formal opinion deadline never falls before the
recommendation deadline when the recommendation is adopted after the opening. -/
theorem recommendation_before_opinion (hol : List Date) {o a : Date} (ho : o.Valid)
    (ha : a.Valid) (h : o ≤ a) (ext : Bool) :
    recommendationDeadline hol o ≤ formalOpinionDeadline hol a ext := by
  have h1 := periodEnd_mono ho ha h hol (.months 2)
  have h2 : periodEnd hol a (.months 2) ≤ periodEnd hol a (.months (if ext then 4 else 3)) :=
    EBA.periodEnd_months_mono hol ha (by decide) (by cases ext <;> decide)
  unfold recommendationDeadline formalOpinionDeadline
  omega

/-- Art. 17(4): the Commission has room for a formal opinion only if the compliance month (from
receipt) ends before its deadline (from adoption). The two periods run from different events, so
a late receipt can close the window (counterexample in the tests). -/
def opinionWindowOpen (hol : List Date) (adopted received : Date) (extended : Bool) : Bool :=
  decide (complianceWindowEnd hol received < formalOpinionDeadline hol adopted extended)

/-! ## Art. 18: emergency situations -/

/-- Art. 18(2): the Council decision expires one month after adoption unless renewed; this is
`EBA.Emergency`, the wording of Art. 18(2) being the same in both Regulations. -/
abbrev Emergency := EBA.Emergency

/-- Art. 18(2): without renewal, the emergency has lapsed one month after adoption. -/
theorem emergency_lapses (e : Emergency) (h0 : e.renewals = 0) (day : Date)
    (h : (e.adopted.addMonths 1).toDays ≤ day.toDays) : e.inForce day = false :=
  EBA.emergency_lapses e h0 day h

/-! ## Art. 19: binding mediation -/

/-- Art. 19(1a)(b)(ii): disagreement must be notified once two months have elapsed from receipt
of a request without a satisfying decision. -/
def presumedDisagreementAfter (hol : List Date) (requestReceived : Date) : Nat :=
  periodEnd hol requestReceived (.months 2)

/-- Art. 19(1a)(b)(ii) is worded as in Regulation 1093/2010. -/
theorem presumedDisagreement_eq_eba (hol : List Date) (r : Date) :
    presumedDisagreementAfter hol r = EBA.presumedDisagreementAfter hol r := rfl

/-! ## Art. 44: Board of Supervisors -/

/-- Art. 40(1)(a), (b) and 44(1): a voting member of the Board of Supervisors: the Chairperson or
the head of a national competent authority. -/
structure Member where
  /-- Art. 40(1)(a): the Chairperson. -/
  chair : Bool
  /-- Population of the Member State (Art. 16(4) TEU); ignored for the Chairperson. -/
  population : Nat
  /-- Present at the vote (or answering in the written procedure). -/
  present : Bool
  /-- Vote cast. -/
  vote : Vote
  deriving DecidableEq, Repr

/-- Art. 44(1): the voting members of the Board of Supervisors. -/
abbrev Board := List Member

/-- Art. 44(1): the effective vote of a member; an absent member abstains. -/
def Member.cast (m : Member) : Vote := if m.present then m.vote else .abstain

/-- Art. 44(1): members in favour. -/
def favourCount (b : Board) : Nat := (b.filter fun m => decide (m.cast = .inFavour)).length

/-- Art. 44(4): members objecting. -/
def objectionCount (b : Board) : Nat := (b.filter fun m => decide (m.cast = .against)).length

/-- Art. 44(1) second and third subparagraphs: the ballot for Art. 16(4) TEU, made of the heads
of the national authorities only; the Chairperson does not vote. -/
def nationalBallot (b : Board) : Ballot :=
  (b.filter fun m => !m.chair).map fun m => (m.population, m.cast)

/-- Art. 44(1) first subparagraph: simple majority of the (voting) members. -/
def simpleMajority (b : Board) : Bool := decide (2 * favourCount b > b.length)

/-- Art. 44(1) second subparagraph: qualified majority of Art. 16(4) TEU and Art. 3 of Protocol
No 36 for Arts. 10 to 16, Art. 9(5) third subparagraph and Chapter VI. -/
def qualifiedMajority (b : Board) : Bool := decide (Qmv (nationalBallot b))

/-- Art. 44(1) fourth subparagraph: panels and peer review committee, absent consensus: three
quarters of the voting members. -/
def threeQuarters (b : Board) : Bool := decide (4 * favourCount b ≥ 3 * b.length)

/-- Art. 44(4): the written-procedure objection threshold, as read in this module: objections are
more than half of the votes cast (approvals and objections; abstentions not counted). -/
def objectedVotesCast (b : Board) : Bool :=
  decide (2 * objectionCount b > favourCount b + objectionCount b)

/-- Art. 44(4), literal alternative: objections by more than half of all voting members. -/
def objectedByMembers (b : Board) : Bool := decide (2 * objectionCount b > b.length)

/-- Art. 44(4) first subparagraph: last day of the eight working days to vote in the written
procedure, from its launch. -/
def writtenVoteDeadline (hol : List Date) (launched : Date) : Nat :=
  addWorkingDays hol launched.toDays 8

/-- Art. 44(4): decisions under Arts. 17, 19 and 30: adopted in the written procedure unless a
simple majority objects; if three or more voting members object to the written procedure, the
Board decides under Art. 44(1) (simple majority). -/
def writtenProcedureAdopted (b : Board) (objectorsToProcedure : Nat) : Bool :=
  if 3 ≤ objectorsToProcedure then simpleMajority b else !objectedVotesCast b

/-- Art. 44(1) and (4): the kinds of decisions of the Board of Supervisors. -/
inductive DecisionKind where
  /-- Acts under Arts. 10 to 16. -/
  | standards
  /-- Art. 9(5) third subparagraph: reconsideration of a product intervention. -/
  | productIntervention
  /-- Chapter VI (financial provisions). -/
  | budget
  /-- Panels (Art. 41(2) to (4)) and peer review committee (Art. 30(2)). -/
  | panels
  /-- Art. 18(3) and (4). -/
  | emergency
  /-- Arts. 17, 19 and 30, written procedure (Art. 44(4)). -/
  | breachMediationPeerReview
  /-- Any other decision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 44(1) and (4): whether the Board adopts a decision of the given kind. -/
def adopted (k : DecisionKind) (b : Board) (objectorsToProcedure : Nat := 0) : Bool :=
  match k with
  | .standards | .productIntervention | .budget => qualifiedMajority b
  | .panels => threeQuarters b
  | .emergency => simpleMajority b
  | .breachMediationPeerReview => writtenProcedureAdopted b objectorsToProcedure
  | .other => simpleMajority b

/-- Helper for Art. 44(4): approvals and objections together never exceed the members. -/
theorem favour_add_objection_le (b : Board) : favourCount b + objectionCount b ≤ b.length := by
  induction b with
  | nil => simp [favourCount, objectionCount]
  | cons m t ih =>
    simp only [favourCount, objectionCount, List.filter_cons] at *
    cases m.cast <;> simp <;> omega

/-- Art. 44(4): an objection by a majority of all members is an objection by a majority of the
votes cast; the reading of the module never adopts what the literal reading rejects. -/
theorem objectedByMembers_imp_votesCast (b : Board) (h : objectedByMembers b = true) :
    objectedVotesCast b = true := by
  have := favour_add_objection_le b
  simp only [objectedByMembers, objectedVotesCast, decide_eq_true_eq] at *
  omega

/-- Art. 44(1) third subparagraph: the Chairperson's vote is irrelevant to a qualified-majority
decision. -/
theorem chair_irrelevant_qmv (c : Member) (hc : c.chair = true) (b : Board) :
    qualifiedMajority (c :: b) = qualifiedMajority b := by
  unfold qualifiedMajority nationalBallot
  rw [List.filter_cons_of_neg (by simp [hc])]

/-- Art. 44(1) fifth subparagraph: unlike the EBA text, an emergency decision needs nothing more
than a simple majority of the voting members. -/
theorem emergency_eq_simple (b : Board) : adopted .emergency b = adopted .other b := rfl

/-- Art. 44(4): three objections to the written procedure lead to a vote under Art. 44(1). -/
theorem three_objectors_simple (b : Board) (k : Nat) (h : 3 ≤ k) :
    adopted .breachMediationPeerReview b k = simpleMajority b := by
  simp [adopted, writtenProcedureAdopted, h]

/-- Art. 44(4): with fewer than three objections to the written procedure, silence adopts: a
board where nobody objects adopts the decision. -/
theorem written_no_objection (b : Board) (h : objectionCount b = 0) (k : Nat) (hk : k < 3) :
    adopted .breachMediationPeerReview b k = true := by
  have : ¬ 3 ≤ k := by omega
  simp [adopted, writtenProcedureAdopted, objectedVotesCast, h, this]

/-! ## Arts. 45 and 45a: Management Board -/

/-- Art. 45(1): the Management Board has the Chairperson and six elected members. -/
def managementBoardSize : Nat := 1 + 6

/-- Art. 45a(1), (2): voting members of the Management Board; the Commission representative also
votes on matters referred to in Art. 63 (budget). -/
def managementBoardVoters (art63Matter : Bool) : Nat :=
  managementBoardSize + if art63Matter then 1 else 0

/-- Art. 45a(1): simple majority of the members, each with one vote. -/
def managementBoardAdopted (inFavour : Nat) (art63Matter : Bool) : Bool :=
  decide (2 * inFavour > managementBoardVoters art63Matter)

/-- Art. 45(2): months of an elected member's term: two and a half years, extended once. -/
def managementBoardTermMonths (extended : Bool) : Nat := if extended then 60 else 30

/-- Art. 45(2): end of an elected member's term. -/
def managementBoardTermEnd (start : Date) (extended : Bool) : Date :=
  start.addMonths (managementBoardTermMonths extended)

/-- Art. 45a(1): four votes adopt an ordinary decision, but not an Art. 63 one (counterexample to
"four always suffice"). -/
theorem four_votes : managementBoardAdopted 4 false = true ∧
    managementBoardAdopted 4 true = false := ⟨rfl, rfl⟩

/-! ## Art. 48: Chairperson -/

/-- Art. 48(3): the Chairperson's term is five years (sixty months), extendable once. -/
def chairTermMonths (extended : Bool) : Nat := if extended then 120 else 60

/-- Art. 48(3), (4): end of the Chairperson's term. -/
def chairTermEnd (start : Date) (extended : Bool) : Date :=
  start.addMonths (chairTermMonths extended)

/-- Art. 48(4) first subparagraph: the evaluation runs in the nine months preceding the end of the
five-year term. -/
def evaluationStart (start : Date) : Date := start.addMonths 51

/-- Art. 48(3), (4) third subparagraph: the term may be extended once only. -/
def mayExtendChair (extensionsSoFar : Nat) (evaluated proposedByBoard : Bool) : Bool :=
  extensionsSoFar == 0 && evaluated && proposedByBoard

/-- Art. 48(3), (4): no second extension. -/
theorem no_second_extension (k : Nat) (hk : 1 ≤ k) (e p : Bool) :
    mayExtendChair k e p = false := by
  unfold mayExtendChair
  have : (k == 0) = false := by simp only [beq_eq_false_iff_ne]; omega
  simp [this]

/-- Non-vacuity witness for Art. 48(4): a first extension is possible. -/
theorem extension_possible : ∃ k e p, mayExtendChair k e p = true := ⟨0, true, true, rfl⟩

/-- Art. 48(3), (4): dates in order: evaluation start, end of the first term, end of the extended
term. -/
theorem chair_dates_ordered {s : Date} (hs : s.Valid) :
    (evaluationStart s).toDays ≤ (chairTermEnd s false).toDays ∧
      (chairTermEnd s false).toDays ≤ (chairTermEnd s true).toDays :=
  ⟨EBA.addMonths_le_addMonths hs (by decide), EBA.addMonths_le_addMonths hs (by decide)⟩

/-- Arts. 45(2) and 48(3): an elected Management Board member who is extended serves as long as
a Chairperson's single term. -/
theorem managementBoard_extended_eq_chair_term (s : Date) :
    managementBoardTermEnd s true = chairTermEnd s false := rfl

/-! ## Arts. 58 and 60: Board of Appeal -/

/-- Art. 58(4): end of a Board of Appeal member's term: five years, extendable once. -/
def appealMemberTermEnd (start : Date) (extended : Bool) : Date :=
  start.addMonths (if extended then 120 else 60)

/-- Art. 58(6): the joint Board of Appeal votes as under the EBA Regulation (`EBA.AppealVote`):
four of six, including an Authority appointee where the decision falls within this Regulation. -/
abbrev AppealVote := EBA.AppealVote

/-- Art. 60(2) first subparagraph: last day for filing an appeal, three months from notification
or, absent notification, from publication. -/
def appealDeadline (hol : List Date) (notified : Option Date) (published : Date) : Nat :=
  periodEnd hol (notified.getD published) (.months 3)

/-- Art. 60(2) second subparagraph: the Board of Appeal decides within three months of lodging. -/
def boardDecisionDeadline (hol : List Date) (lodged : Date) : Nat :=
  periodEnd hol lodged (.months 3)

/-- Art. 60(2): an appeal filed in time. -/
def appealTimely (hol : List Date) (notified : Option Date) (published filed : Date) : Bool :=
  decide (filed.toDays ≤ appealDeadline hol notified published)

/-- Art. 60(2) is worded as in Regulation 1093/2010. -/
theorem appeal_deadlines_eq_eba (hol : List Date) (n : Option Date) (p l : Date) :
    appealDeadline hol n p = EBA.appealDeadline hol n p ∧
      boardDecisionDeadline hol l = EBA.boardDecisionDeadline hol l := ⟨rfl, rfl⟩

/-- Art. 60(2): an appeal filed within three calendar months of notification is timely. -/
theorem appeal_within_three_months (hol : List Date) (n p f : Date)
    (h : f.toDays ≤ (n.addMonths 3).toDays) : appealTimely hol (some n) p f = true := by
  have := lastDay_le_periodEnd hol n (.months 3)
  simp only [Period.lastDay] at this
  exact decide_eq_true (Nat.le_trans h this)

/-- Art. 60(2): deadlines in order: for an appeal lodged on or after the start of the period,
the Board's decision deadline never precedes the appeal deadline. -/
theorem board_deadline_after_appeal_deadline (hol : List Date) {s l : Date} (hs : s.Valid)
    (hl : l.Valid) (h : s ≤ l) : appealDeadline hol (some s) s ≤ boardDecisionDeadline hol l :=
  periodEnd_mono hs hl h hol (.months 3)

/-- Art. 60(3): an appeal has no suspensive effect unless the Board of Appeal suspends. -/
def contestedDecisionApplies (boardSuspends : Bool) : Bool := !boardSuspends

/-! ### Art. 80 of 32010R1094: repeal -/

/-- Art. 80 of 32010R1094: Commission Decision 2009/79/EC (establishing CEIOPS) is repealed with effect from 1 January 2011. -/
def art80Repealed : String := "Commission Decision 2009/79/EC (establishing CEIOPS)"

/-- Art. 80 of 32010R1094: the repeal takes effect on 1 January 2011. -/
def art80RepealEffective : EuLaw.Time.Date := ⟨2011, 1, 1⟩

end EuLaw.Banking.EIOPA

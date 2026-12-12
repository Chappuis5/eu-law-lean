import EuLawLean.Banking.EBA

/-!
# Regulation (EU) No 1095/2010 establishing the European Securities and Markets Authority (ESMA)

Source: consolidated version 02010R1095-20251110 retrieved from CELLAR on 11 December 2026
(ELI <http://data.europa.eu/eli/reg/2010/1095/2025-11-10>). Amendments consolidated in that
version: Directive 2011/61/EU, Directive 2014/51/EU, Regulation (EU) 2019/2175 (ESA review),
Regulation (EU) 2021/23 (CCP recovery and resolution), Regulation (EU) 2023/1114 (MiCA),
Regulation (EU) 2024/1620 (AMLA), Regulation (EU) 2024/2987 and Regulation (EU) 2025/2088
(opinions on redundant reporting, Art. 16a(1)). CELLAR records no later amending act.

This module mirrors `EuLaw.Banking.EBA` (the twin Regulation 1093/2010). Where the text of the
two Regulations is the same, the EBA definitions are reused (`EBA.commissionDeadline`,
`EBA.Scrutiny`, `EBA.Confirmation`, `EBA.BreachCase`, `EBA.Emergency`, `EBA.Mediation`,
`EBA.AppealVote`, `EBA.appealDeadline`, ...); the definitions specific to ESMA (scope, instruments,
Board of Supervisors voting, product intervention, Chairperson's term) are given here.

## Checked figures and rules

* Art. 1(2): the acts within whose scope ESMA acts (Directives 97/9, 98/26, 2001/34, 2002/47,
  2004/109, 2009/65, 2011/61, 2014/65, Regulations 1060/2009, 648/2012, 2017/1129, 2023/1114,
  the relevant parts of Directives 2002/87 and 2002/65, and any further act conferring tasks).
  Art. 1(3): issues not directly covered, provided the action is necessary; "appropriate action"
  on take-over bids, clearing and settlement and derivative issues. Art. 1(3a): authorisation and
  supervision powers conferred by other Union acts.
* Art. 8(2): the instruments, including (ca) Art. 29a and (gb) Art. 9a.
* Art. 9(5): temporary prohibition or restriction in the cases of the sectoral acts or in an
  emergency under Art. 18; review at least every six months; annual renewal only after at least
  two consecutive renewals and an impact analysis; reconsideration at the request of a Member State
  decided by the qualified majority of Art. 44(1) second subparagraph.
* Arts. 10 and 15: the Commission decides within three months of receipt (only for an ITS
  extendable by one month); six weeks to resubmit; Arts. 10(3), 15(3): adoption without a draft.
* Art. 13: objection period of three months from notification, extended by three months.
* Art. 14(2): ad hoc meeting within one month of the notice.
* Art. 16(3): confirmation within two months of issuance.
* Art. 17: recommendation within two months of initiating the investigation; reply within ten
  working days; formal opinion after one month without compliance, no later than three months
  after adoption of the recommendation (extendable by one month); reply within ten working days.
* Art. 18(2): Council decision expiring if not renewed at the end of a one-month period.
* Art. 19(1a)(b)(ii): disagreement after two months; Art. 19(2), (3) conciliation then decision.
* Art. 44(1): simple majority of the members; qualified majority of Art. 16(4) TEU for Arts. 10
  to 16, Art. 9(5) third subparagraph and Chapter VI, the Chairperson not voting; three quarters
  for panels and the peer review committee absent consensus; simple majority of the voting members
  for Art. 18(3), (4). Art. 44(4): written procedure for Arts. 17, 19 and 30, eight working days,
  adopted unless a simple majority objects; three objections to the procedure send it to Art.
  44(1).
* Art. 48(3), (4): Chairperson's term of five years, extendable once; evaluation in the nine
  months preceding the end of the five-year term.
* Art. 58(6): Board of Appeal majority of four of six including one Authority appointee.
* Art. 60(2): appeal within three months of notification or publication; decision within three
  months of lodging; Art. 60(3): no suspensive effect.

## Differences from Regulation 1093/2010 found in the text

Compared with the consolidated EBA Regulation 02010R1093-20251231, read on CELLAR in this run
(word-by-word comparison of Arts. 1, 4, 8 to 10, 13 to 19, 40, 44, 48, 58 to 61 and 81):

* Art. 1(2): different list of acts (securities markets acts instead of banking acts); the
  restriction "to the extent that those acts apply to" investment firms, collective investment
  undertakings and crypto-asset issuers and providers concerns Directives 2002/87 and 2002/65.
* Art. 1(3): ESMA acts in the field of "financial market participants" (Art. 4(1): any person
  subject to a requirement of the Art. 1(2) acts), not a closed list of institutions, and must
  also take action on take-over bids, clearing and settlement and derivative issues.
* Art. 4(1): a "financial market participant" is any person subject to a requirement of the Art.
  1(2) acts (EBA: "financial institution", any undertaking regulated under them); Art. 4(2) adds
  "key financial market participant". Art. 4(3): competent authorities include the bodies of
  investor compensation schemes (Directive 97/9) and CCP resolution authorities (Regulation
  2021/23), instead of the EBA list (ECB, DGS bodies, bank resolution authorities, ...).
* Articles in force: ESMA has Arts. 9a (no-action letters, EBA Art. 9c) and 31b; EBA has Arts.
  9c, 20a, 52a and 81a. Art. 9(1): EBA has an extra point on fostering harmonisation.
* Art. 18(3): "customer and investor protection" (EBA: "customer and consumer protection").
* Art. 40(1): no ECB representative and no observer from the Single Resolution Board.
* Arts. 17(6), 18(4), 19(4): decisions are addressed to a "financial market participant", not to
  a "financial institution".
* Arts. 10(1), 15(1), 16(2), 17(2): the Securities and Markets Stakeholder Group instead of the
  Banking Stakeholder Group.
* Art. 44(1) second subparagraph: plain qualified majority; EBA also requires simple majorities
  of the members present from participating and from non-participating Member States (SSM).
* Art. 44(1) fifth subparagraph: Art. 18(3), (4) decisions by a simple majority of the voting
  members; EBA adds the two simple majorities of participating and non-participating members.
* Art. 44(4): one written procedure for Arts. 17, 19 and 30 (objection by a simple majority of
  voting members; three objectors send the decision to Art. 44(1)). EBA has the same rule only for
  Art. 30 (Art. 44(3a)); for Arts. 17 and 19 (Art. 44(3b)) it uses objections by a majority of
  either group and a derogation when four or fewer members are from non-participating States.
* Art. 44(4) second subparagraph: the exception for discussions on individual participants covers
  the Executive Director only; EBA Art. 44(4) also excepts the ECB representative.
* Art. 19(1b) refers to the procedure of Art. 44(4); EBA Art. 19(1b) refers to Art. 44(3a).
* Art. 81(2b), (2c): review of a possible ESMA supervision of third-country trading venues and
  third-country central securities depositories.
* Identical in both texts apart from wording and spelling of numbers: Art. 9(5) (including the
  six-month review and annual renewal), Arts. 10, 13 to 17, 18(2), 19(1a) to (3), the Chairperson
  not voting on qualified majority decisions, Arts. 48, 58 to 61.

## Case law

* C-270/12 United Kingdom v Parliament and Council (Grand Chamber, 22 January 2014), read on
  CELLAR (62012CJ0270): operative part: the action for annulment of Art. 28 of Regulation (EU)
  No 236/2012 (short selling), which empowers ESMA to take intervention measures, is dismissed.
  Reasoning: the powers are precisely delineated and amenable to judicial review, so they comply
  with Meroni (paras 53, 54); Art. 114 TFEU is an appropriate legal basis (para 117). The case
  concerns a sectoral power of the kind referred to in Art. 9(5) first subparagraph, not this
  Regulation itself.

## Pending proposals

Pending Commission proposals amending this Regulation were not searched in this run; none is
modelled.

## Assumptions

* Art. 1(2): the clause "to the extent that those acts apply to" firms providing investment
  services and the other listed persons is read as limiting only Directives 2002/87/EC and
  2002/65/EC (the consolidated sentence is garbled).
* Art. 1(3) second sentence: the "appropriate action" on take-over bids, clearing and settlement
  and derivative issues is not subject to the necessity proviso of the first sentence.

* Art. 40(1)(a), 44(1): the Chairperson is a voting member (not described as non-voting since
  Regulation 2019/2175), so the simple majority, the three quarters and the written procedure are
  counted over 28 members (27 heads of national authorities and the Chairperson); the qualified
  majority is counted over the heads only (Art. 44(1) third subparagraph). `EBA.lean` counts only
  the heads.
* Art. 44(4): "unless a simple majority of voting members objects", read with the sentence that
  abstentions "shall not be considered when calculating the number of votes cast", is taken as a
  majority of the votes cast (objections against approvals); the reading over all voting members
  is given as `objectsByMembers` and the tests show the two differ.
* Art. 44(4): three or more objectors to the written procedure send the decision to Art. 44(1)
  first subparagraph (simple majority).
* An absent member is counted as abstaining.
* Art. 9(5): the review interval runs from the last decision (adoption or renewal) and is computed
  under Regulation 1182/71; the annual renewal needs at least two consecutive renewals, the impact
  analysis and a decision of the Authority.
* Art. 48(3), (4): the five-year term ends on the day of the fifth anniversary of the appointment
  (excluded); the extension adds five years; the evaluation window opens nine months before.
* Art. 48: removal is regulated twice (Art. 48(2) second subparagraph: Council on a Commission
  proposal approved by Parliament; Art. 48(5): Parliament following a Council decision); neither
  is modelled.
* Direct supervision: the authorisation and supervision powers over credit rating agencies,
  trade repositories, third-country CCPs, benchmark administrators, data reporting service
  providers and securitisation repositories are conferred by the sectoral acts (Art. 1(3a)), not by
  this Regulation; they are listed as scope only, with the act that confers them, not checked
  article by article in this run.

Not modelled: governance beyond Arts. 44 and 48(3), (4) (Arts. 40 to 57), peer reviews (Art. 30),
information collection (Art. 35), budget (Chapter VI), colleges (Art. 21), systemic risk
(Arts. 22 to 27), Art. 29a priorities, Art. 9a no-action letters (only as an instrument), the
delegation and revocation of RTS powers (Arts. 11 and 12).
-/

namespace EuLaw.Banking.ESMA

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions (Vote Ballot Qmv)
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays)

/-! ## Art. 1: scope -/

/-- Art. 1(2): the legislative acts within whose scope the Authority acts. -/
inductive ScopeAct where
  /-- Directive 97/9/EC (investor compensation schemes). -/
  | dir97_9
  /-- Directive 98/26/EC (settlement finality). -/
  | dir98_26
  /-- Directive 2001/34/EC (admission to listing). -/
  | dir2001_34
  /-- Directive 2002/47/EC (financial collateral). -/
  | dir2002_47
  /-- Directive 2004/109/EC (transparency). -/
  | dir2004_109
  /-- Directive 2009/65/EC (UCITS). -/
  | dir2009_65
  /-- Directive 2011/61/EU (AIFMD). -/
  | dir2011_61
  /-- Regulation (EC) No 1060/2009 (credit rating agencies). -/
  | reg1060_2009
  /-- Directive 2014/65/EU (MiFID II). -/
  | dir2014_65
  /-- Regulation (EU) No 648/2012 (EMIR). -/
  | reg648_2012
  /-- Regulation (EU) 2017/1129 (prospectus). -/
  | reg2017_1129
  /-- Regulation (EU) 2023/1114 (MiCA). -/
  | reg2023_1114
  /-- Directive 2002/87/EC (financial conglomerates), relevant parts only. -/
  | dir2002_87
  /-- Directive 2002/65/EC (distance marketing), relevant parts only. -/
  | dir2002_65
  /-- Any further legally binding Union act conferring tasks on the Authority. -/
  | conferringAct
  /-- Any other act. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2): whether the Authority acts within the scope of an act. Directives 2002/87/EC and
2002/65/EC count only to the extent that they apply to firms providing investment services,
collective investment undertakings, issuers or offerors of crypto-assets, persons seeking admission
to trading or crypto-asset service providers, and their supervisors (`relevantPart`). -/
def ScopeAct.withinScope (a : ScopeAct) (relevantPart : Bool) : Bool :=
  match a with
  | .dir2002_87 | .dir2002_65 => relevantPart
  | .other => false
  | _ => true

/-- Art. 1(3): topics not directly covered by the Art. 1(2) acts. -/
inductive Topic where
  /-- Corporate governance, auditing, financial reporting and similar matters. -/
  | governanceAuditReporting
  /-- Take-over bids. -/
  | takeOverBids
  /-- Clearing and settlement. -/
  | clearingSettlement
  /-- Derivative issues. -/
  | derivatives
  deriving DecidableEq, Repr

/-- Art. 1(3): the Authority acts on issues not directly covered provided that the action is
necessary for the effective and consistent application of the Art. 1(2) acts; it also takes
"appropriate action" on take-over bids, clearing and settlement and derivative issues, without
that proviso. -/
def mayActOnUncoveredIssue (t : Topic) (necessary : Bool) : Bool :=
  match t with
  | .governanceAuditReporting => necessary
  | _ => true

/-- Art. 1(3): for take-over bids the necessity proviso does not apply (assumption; Regulation
1093/2010, Art. 1(3), has no such sentence). -/
theorem takeover_without_proviso : mayActOnUncoveredIssue .takeOverBids false = true := rfl

/-- Art. 1(3a) and Art. 62(1)(c): entities directly authorised or supervised by the Authority
under other Union acts (scope only; the powers and the fees are in the sectoral acts). -/
inductive DirectlySupervised where
  /-- Credit rating agencies, Regulation (EC) No 1060/2009. -/
  | creditRatingAgency
  /-- Trade repositories, Regulation (EU) No 648/2012 and Regulation (EU) 2015/2365. -/
  | tradeRepository
  /-- Third-country central counterparties (recognition), Regulation (EU) No 648/2012. -/
  | thirdCountryCcp
  /-- Benchmark administrators (critical and third-country), Regulation (EU) 2016/1011. -/
  | benchmarkAdministrator
  /-- Data reporting service providers, Regulation (EU) No 600/2014. -/
  | dataReportingServiceProvider
  /-- Securitisation repositories, Regulation (EU) 2017/2402. -/
  | securitisationRepository
  deriving DecidableEq, Repr

/-- Art. 1(3a): the act conferring the supervision power, as a citation. -/
def DirectlySupervised.conferringAct : DirectlySupervised → String
  | .creditRatingAgency => "Regulation (EC) No 1060/2009"
  | .tradeRepository => "Regulation (EU) No 648/2012; Regulation (EU) 2015/2365"
  | .thirdCountryCcp => "Regulation (EU) No 648/2012"
  | .benchmarkAdministrator => "Regulation (EU) 2016/1011"
  | .dataReportingServiceProvider => "Regulation (EU) No 600/2014"
  | .securitisationRepository => "Regulation (EU) 2017/2402"

/-- Art. 1(3a): this Regulation applies without prejudice to the acts conferring authorisation
or supervision powers; it does not itself confer them. -/
def DirectlySupervised.conferredByThisRegulation (_ : DirectlySupervised) : Bool := false

/-- Art. 1(2): the conferring acts fall within the Authority's scope as "further legally binding
Union act which confers tasks on the Authority". -/
def DirectlySupervised.scopeAct (_ : DirectlySupervised) : ScopeAct := .conferringAct

/-- Art. 1(2), (3a): every directly supervised entity is within the scope of action. -/
theorem directlySupervised_in_scope (e : DirectlySupervised) (b : Bool) :
    e.scopeAct.withinScope b = true := rfl

/-! ## Art. 8(2): instruments -/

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
  /-- Art. 8(2)(ca), Art. 29a: recommendation. -/
  | priorityRecommendation
  /-- Art. 8(2)(d), Art. 17(3): recommendation in a breach case. -/
  | breachRecommendation
  /-- Art. 8(2)(da), Art. 9(3): warning. -/
  | warning
  /-- Art. 8(2)(e), Arts. 18(3) and 19(3): individual decision to competent authorities. -/
  | decisionToAuthority
  /-- Art. 8(2)(f), Arts. 17(6), 18(4) and 19(4): individual decision to a financial market
  participant. -/
  | decisionToParticipant
  /-- Art. 8(2)(g), Art. 16a: opinion. -/
  | opinion
  /-- Art. 8(2)(ga), Art. 16b: answer to a question. -/
  | qaAnswer
  /-- Art. 8(2)(gb), Art. 9a: action on no-action issues. -/
  | noActionMeasure
  /-- Art. 9(5): temporary prohibition or restriction (a decision). -/
  | productIntervention
  /-- Art. 60(1): any other decision under the Art. 1(2) acts. -/
  | otherDecision
  deriving DecidableEq, Repr

/-- Arts. 8(2)(e), (f), 9(5), 17(7), 18(5), 19(3): only decisions bind. -/
def Instrument.binding : Instrument → Bool
  | .decisionToAuthority | .decisionToParticipant | .productIntervention | .otherDecision => true
  | _ => false

/-- Art. 60(1): a decision under Arts. 17, 18 and 19, or another decision under the Art. 1(2)
acts, may be appealed by its addressee or a person directly and individually concerned. -/
def Instrument.appealable (i : Instrument) (addresseeOrConcerned : Bool) : Bool :=
  i.binding && addresseeOrConcerned

/-- Art. 60a: reasoned advice on the Authority exceeding its competence under Arts. 16, 16b. -/
def Instrument.reasonedAdviceOpen : Instrument → Bool
  | .guideline | .recommendation | .qaAnswer => true
  | _ => false

/-- Art. 61(1): proceedings contest the Board of Appeal's decision where an appeal lies,
otherwise the Authority's act. -/
def courtContestsBoardOfAppeal (i : Instrument) (addresseeOrConcerned : Bool) : Bool :=
  i.appealable addresseeOrConcerned

/-- Art. 60(1): only binding instruments are appealable. -/
theorem appealable_binding (i : Instrument) (c : Bool) (h : i.appealable c = true) :
    i.binding = true := by
  simp only [Instrument.appealable, Bool.and_eq_true] at h
  exact h.1

/-! ## Art. 9(5): product intervention -/

/-- Art. 9(5) first subparagraph: the Authority may temporarily prohibit or restrict products,
instruments or activities with the potential to cause significant financial damage or threatening
markets or financial stability, in the cases and under the conditions of the Art. 1(2) acts, or,
if so required, in an emergency situation under Art. 18. -/
def interventionAllowed (harmOrThreat sectoralConditionsMet emergencyInForce : Bool) : Bool :=
  harmOrThreat && (sectoralConditionsMet || emergencyInForce)

/-- Art. 9(5) and Art. 18(2): outside the sectoral cases, an intervention needs an emergency
situation determined by the Council. -/
theorem intervention_needs_emergency (h e : Bool) (hi : interventionAllowed h false e = true) :
    e = true := by
  cases h <;> cases e <;> simp_all [interventionAllowed]

/-- Art. 9(5) second subparagraph: months until the next review: at least every six months; an
annual renewal only after at least two consecutive renewals, based on an impact analysis. -/
def reviewMonths (consecutiveRenewals : Nat) (impactAnalysis annualDecided : Bool) : Nat :=
  if consecutiveRenewals ≥ 2 && impactAnalysis && annualDecided then 12 else 6

/-- Art. 9(5) second subparagraph: last day for the next review, from the last decision. -/
def reviewDeadline (hol : List Date) (lastDecision : Date) (consecutiveRenewals : Nat)
    (impactAnalysis annualDecided : Bool) : Nat :=
  periodEnd hol lastDecision
    (.months (reviewMonths consecutiveRenewals impactAnalysis annualDecided))

/-- Art. 9(5): before two consecutive renewals the review is at least every six months. -/
theorem six_months_before_two_renewals (r : Nat) (a d : Bool) (h : r < 2) :
    reviewMonths r a d = 6 := by
  have : ¬ r ≥ 2 := by omega
  simp [reviewMonths, this]

/-- Art. 9(5): the review interval is six or twelve months. -/
theorem reviewMonths_cases (r : Nat) (a d : Bool) :
    reviewMonths r a d = 6 ∨ reviewMonths r a d = 12 := by
  unfold reviewMonths
  split
  · exact Or.inr rfl
  · exact Or.inl rfl

/-- Art. 9(5): an annual renewal never brings the review earlier than the six-month rule. -/
theorem review_annual_later (hol : List Date) {e : Date} (he : e.Valid) (r : Nat) (a d : Bool) :
    periodEnd hol e (.months 6) ≤ reviewDeadline hol e r a d := by
  unfold reviewDeadline
  rcases reviewMonths_cases r a d with h | h <;> rw [h]
  · exact Nat.le_refl _
  · exact EBA.periodEnd_months_mono hol he (by decide) (by decide)

/-- C-270/12, paras 53 and 54: a power conferred on ESMA that is precisely delineated and amenable
to judicial review in the light of the objectives set by the delegating authority complies with
Meroni (the Court so held for Art. 28 of Regulation 236/2012, an intervention power of the kind
referred to in Art. 9(5)). -/
def meroniCompliant (preciselyDelineated judiciallyReviewable : Bool) : Bool :=
  preciselyDelineated && judiciallyReviewable

/-! ## Arts. 10 to 16: technical standards and guidelines (same rules as Regulation 1093/2010) -/

/-- Arts. 10(1), 13(1): deadlines in order: for an RTS notified on or after its receipt as a
draft, the Commission's three months end no later than the objection period. -/
theorem rts_deadlines_ordered (hol : List Date) {r n : Date} (hr : r.Valid) (hn : n.Valid)
    (h : r ≤ n) (ext : Bool) :
    EBA.commissionDeadline hol r .rts false ≤ EBA.objectionDeadline hol n ext := by
  have h1 := periodEnd_mono hr hn h hol (.months 3)
  have h2 : periodEnd hol n (.months 3) ≤ periodEnd hol n (.months (EBA.objectionMonths ext)) :=
    EBA.periodEnd_months_mono hol hn (by decide) (by cases ext <;> decide)
  unfold EBA.commissionDeadline EBA.objectionDeadline
  exact Nat.le_trans h1 h2

/-- Arts. 10(1) and 15(1): the six-week resubmission period ends at least 42 days after the
draft is sent back. -/
theorem resubmission_six_weeks (hol : List Date) (s : Date) :
    s.toDays + 42 ≤ EBA.resubmissionDeadline hol s := by
  have := days_le_periodEnd hol s 42
  unfold EBA.resubmissionDeadline
  have h2 := lastDay_le_periodEnd hol s (.weeks 6)
  simp only [Period.lastDay] at h2
  omega

/-- Art. 16(3): silence after issuance of a guideline never meets the duty to confirm. -/
theorem guideline_silence (hol : List Date) (issued : Date) (rs : Bool) :
    (EBA.Confirmation.mk issued none rs).dutyMet hol = false := rfl

/-! ## Arts. 17 to 19 (same time limits as Regulation 1093/2010) -/

/-- Art. 17(6): a decision to a financial market participant needs a Commission formal opinion
(same structure as `EBA.InstitutionDecision`). -/
theorem participant_decision_requires_opinion (d : EBA.InstitutionDecision)
    (h : d.allowed = true) : d.formalOpinionIssued = true :=
  EBA.decision_requires_opinion d h

/-- Art. 17(3) and (5): ten working days for the competent authority's reply. -/
theorem breach_reply_ten_days (hol : List Date) (r : Date) :
    r.toDays + 10 ≤ EBA.replyDeadline hol r :=
  EBA.reply_at_least_ten_days hol r

/-- Art. 18(2): without renewal, the Council decision determining an emergency situation is no
longer in force one month after adoption (the emergency route of Art. 9(5) then no longer
applies). -/
theorem emergency_lapses (e : EBA.Emergency) (h0 : e.renewals = 0) (day : Date)
    (h : (e.adopted.addMonths 1).toDays ≤ day.toDays) : e.inForce day = false :=
  EBA.emergency_lapses e h0 day h

/-! ## Art. 44: Board of Supervisors -/

/-- Art. 40(1)(b): a head of a national competent authority, voting member. -/
structure Head where
  /-- Population of its Member State (Art. 16(4) TEU). -/
  population : Nat
  /-- Present at the vote. -/
  present : Bool
  /-- Vote cast. -/
  vote : Vote
  deriving DecidableEq, Repr

/-- Art. 40(1)(a), (b): the voting members: the heads of the national authorities and the
Chairperson. -/
structure Board where
  /-- Art. 40(1)(b): the heads of the national authorities. -/
  heads : List Head
  /-- Art. 40(1)(a): the Chairperson's vote. -/
  chair : Vote
  deriving DecidableEq, Repr

/-- Art. 44(1): the effective vote of a head (absent: abstention). -/
def Head.cast (h : Head) : Vote := if h.present then h.vote else .abstain

/-- Art. 44(1): number of voting members. -/
def Board.size (b : Board) : Nat := b.heads.length + 1

/-- Art. 44(1): number of voting members casting a given vote. -/
def Board.count (b : Board) (v : Vote) : Nat :=
  (b.heads.filter fun h => h.cast == v).length + (if b.chair == v then 1 else 0)

/-- Art. 44(4): votes cast: abstentions are not considered. -/
def Board.votesCast (b : Board) : Nat := b.size - b.count .abstain

/-- Art. 44(1) first subparagraph: simple majority of the members. -/
def simpleMajority (b : Board) : Bool := decide (2 * b.count .inFavour > b.size)

/-- Art. 44(1) second and third subparagraphs: the Council-type ballot, without the
Chairperson. -/
def ballot (b : Board) : Ballot := b.heads.map fun h => (h.population, h.cast)

/-- Art. 44(1) second subparagraph: qualified majority of Art. 16(4) TEU; the Chairperson does
not vote. -/
def qualifiedMajority (b : Board) : Bool := decide (Qmv (ballot b))

/-- Art. 44(1) fourth subparagraph: three quarters of the voting members. -/
def threeQuarters (b : Board) : Bool := decide (4 * b.count .inFavour ≥ 3 * b.size)

/-- Art. 44(4) first subparagraph: objection by a simple majority, counted over the votes cast
(assumption). -/
def objectsByCast (b : Board) : Bool := decide (2 * b.count .against > b.votesCast)

/-- Art. 44(4) first subparagraph, alternative reading: objection by a simple majority of all
voting members. -/
def objectsByMembers (b : Board) : Bool := decide (2 * b.count .against > b.size)

/-- Art. 44(4): decisions under Arts. 17, 19 and 30 by written procedure: adopted unless a simple
majority objects; if three voting members object to the written procedure, decided under Art.
44(1) first subparagraph. -/
def writtenProcedureAdopted (b : Board) (procedureObjectors : Nat) : Bool :=
  if procedureObjectors ≥ 3 then simpleMajority b else !objectsByCast b

/-- Art. 44(4): the eight working days to vote, from circulation of the proposal. -/
def writtenVoteDeadline (hol : List Date) (circulated : Date) : Nat :=
  addWorkingDays hol circulated.toDays 8

/-- Art. 44(1), (4): the kinds of decisions of the Board of Supervisors. -/
inductive DecisionKind where
  /-- Acts under Arts. 10 to 16 and Chapter VI (qualified majority). -/
  | standardsOrBudget
  /-- Art. 9(5) third subparagraph: reconsideration of an intervention (qualified majority). -/
  | interventionReconsideration
  /-- Panels (Art. 41) and peer review committee (Art. 30(2)), absent consensus. -/
  | panels
  /-- Art. 18(3) and (4) decisions. -/
  | emergency
  /-- Arts. 17, 19 and 30 (written procedure, Art. 44(4)). -/
  | writtenProcedure
  /-- Any other decision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 44(1) and (4): whether the Board adopts a decision of the given kind. -/
def adopted (k : DecisionKind) (b : Board) (procedureObjectors : Nat := 0) : Bool :=
  match k with
  | .standardsOrBudget | .interventionReconsideration => qualifiedMajority b
  | .panels => threeQuarters b
  | .emergency | .other => simpleMajority b
  | .writtenProcedure => writtenProcedureAdopted b procedureObjectors

/-- Art. 44(1) fifth subparagraph: Art. 18 decisions need only the simple majority (no double
majority, unlike Regulation 1093/2010). -/
theorem emergency_is_simple (b : Board) : adopted .emergency b = simpleMajority b := rfl

/-- Arts. 9(5) and 44(1): a reconsideration is decided like a technical standard. -/
theorem reconsideration_is_qmv (b : Board) :
    adopted .interventionReconsideration b = adopted .standardsOrBudget b := rfl

/-- Art. 44(1) third subparagraph: the Chairperson's vote never changes a qualified majority. -/
theorem chair_no_vote_in_qmv (b : Board) (v : Vote) :
    qualifiedMajority { b with chair := v } = qualifiedMajority b := rfl

/-- Art. 44(1): three quarters implies a simple majority. -/
theorem threeQuarters_simple (b : Board) (h : threeQuarters b = true) :
    simpleMajority b = true := by
  unfold threeQuarters at h
  unfold simpleMajority
  have h' := of_decide_eq_true h
  unfold Board.size at *
  exact decide_eq_true (by omega)

/-- Art. 44(4): votes cast never exceed the voting members. -/
theorem votesCast_le (b : Board) : b.votesCast ≤ b.size := by
  unfold Board.votesCast; omega

/-- Art. 44(4): an objection by a majority of all members is an objection by a majority of the
votes cast; the votes-cast reading blocks at least as often. -/
theorem objects_members_cast (b : Board) (h : objectsByMembers b = true) :
    objectsByCast b = true := by
  have := votesCast_le b
  simp only [objectsByMembers, objectsByCast, decide_eq_true_eq] at *
  omega

/-- Art. 44(4): without three objectors to the procedure, a decision objected to by a majority of
the members is not adopted. -/
theorem written_blocked (b : Board) (n : Nat) (hn : n < 3) (h : objectsByMembers b = true) :
    writtenProcedureAdopted b n = false := by
  have := objects_members_cast b h
  have hn' : ¬ n ≥ 3 := by omega
  simp [writtenProcedureAdopted, hn', this]

/-- Art. 44(4): the eight working days take at least eight calendar days. -/
theorem written_vote_eight_days (hol : List Date) (c : Date) :
    c.toDays + 8 ≤ writtenVoteDeadline hol c :=
  le_addWorkingDays hol c.toDays 8

/-- Witness for Art. 44(4): 27 heads (population 1 each) abstaining, the Chairperson in favour. -/
def silentBoard : Board := ⟨List.replicate 27 ⟨1, true, .abstain⟩, .inFavour⟩

/-- Counterexample for Art. 44(4): the written procedure adopts a decision without a majority in
favour (silence is approval). -/
theorem written_without_majority :
    writtenProcedureAdopted silentBoard 0 = true ∧ simpleMajority silentBoard = false := by
  decide

/-- Witness for Art. 44(1): 27 heads (population 1 each) in favour, the Chairperson abstaining. -/
def unanimousBoard : Board := ⟨List.replicate 27 ⟨1, true, .inFavour⟩, .abstain⟩

/-- Non-vacuity witness for Art. 44(1) second subparagraph. -/
theorem qmv_possible : adopted .standardsOrBudget unanimousBoard = true := by decide

/-! ## Art. 48: Chairperson -/

/-- Art. 48(3), (4): end of the Chairperson's term: five years, ten if extended once. -/
def chairTermEnd (appointed : Date) (extended : Bool) : Date :=
  appointed.addMonths (if extended then 120 else 60)

/-- Art. 48(4): the evaluation by the Board of Supervisors opens nine months before the end of
the five-year term. -/
def evaluationStart (appointed : Date) : Date := appointed.addMonths 51

/-- Art. 48(4): `day` is in the nine months preceding the end of the five-year term. -/
def inEvaluationWindow (appointed day : Date) : Bool :=
  decide ((evaluationStart appointed).toDays ≤ day.toDays) &&
    decide (day.toDays < (chairTermEnd appointed false).toDays)

/-- Art. 48(3), (4): the term may be extended once only. -/
def mayExtendTerm (timesExtended : Nat) : Bool := timesExtended == 0

/-- Art. 48(4): the evaluation opens no later than the end of the first term. -/
theorem evaluation_before_end {a : Date} (ha : a.Valid) :
    (evaluationStart a).toDays ≤ (chairTermEnd a false).toDays := by
  simp only [evaluationStart, chairTermEnd]
  exact EBA.addMonths_le_addMonths ha (by decide)

/-- Art. 48(3): the extended term never ends before the first term. -/
theorem extension_later {a : Date} (ha : a.Valid) :
    (chairTermEnd a false).toDays ≤ (chairTermEnd a true).toDays := by
  simp only [chairTermEnd]
  exact EBA.addMonths_le_addMonths ha (by decide)

/-- Art. 48(3): no second extension. -/
theorem no_second_extension : mayExtendTerm 1 = false := rfl

/-! ## Arts. 58 and 60: Board of Appeal (same rules as Regulation 1093/2010) -/

/-- Art. 58(6): within this Regulation an Authority appointee must be in the majority. -/
theorem appeal_needs_appointee (v : EBA.AppealVote) (h : v.adopted true = true) :
    v.authorityAppointeesInFavour ≥ 1 :=
  EBA.appeal_needs_appointee v h

/-- Art. 60(2): deadlines in order: the Board of Appeal's deadline for an appeal lodged on or
after notification is never before the appeal deadline. -/
theorem appeal_deadlines_ordered (hol : List Date) {s l : Date} (hs : s.Valid) (hl : l.Valid)
    (h : s ≤ l) : EBA.appealDeadline hol (some s) s ≤ EBA.boardDecisionDeadline hol l :=
  EBA.board_deadline_after_appeal_deadline hol hs hl h

/-! ### Art. 80 of 32010R1095: repeal -/

/-- Art. 80 of 32010R1095: Commission Decision 2009/77/EC (establishing CESR) is repealed with effect from 1 January 2011. -/
def art80Repealed : String := "Commission Decision 2009/77/EC (establishing CESR)"

/-- Art. 80 of 32010R1095: the repeal takes effect on 1 January 2011. -/
def art80RepealEffective : EuLaw.Time.Date := ⟨2011, 1, 1⟩

end EuLaw.Banking.ESMA

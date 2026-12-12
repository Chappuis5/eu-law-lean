import EuLawLean.Competition.Antitrust

/-!
# Directive 2014/104/EU: actions for damages for infringements of competition law

Source: Directive 2014/104/EU of the European Parliament and of the Council of 26 November 2014
on certain rules governing actions for damages under national law for infringements of the
competition law provisions of the Member States and of the European Union, OJ L 349, 5.12.2014,
p. 1, retrieved from CELLAR on 10 December 2026,
<http://publications.europa.eu/resource/celex/32014L0104>.

## Status as of 10 December 2026

In force (CELLAR `resource_legal_in-force` true). It has never been amended: the only
consolidated version is 02014L0104-20141205, which is the original text, and CELLAR records no
amending act. The Commission's review report under Art. 20 (due 27 December 2020) was not
accompanied by a legislative proposal, and no proposal to amend the Directive is pending. The
Commission's passing-on guidelines under Art. 16 are Communication 2019/C 267/07 (not modelled).

## Modelled

* Art. 2(1), (3), (14), (16), (17): scope (infringement of competition law, national
  competition law applied in parallel), cartel, leniency statement versus pre-existing
  information.
* Art. 3: full compensation (actual loss, loss of profit, interest; no overcompensation), with
  simple interest from the occurrence of harm until payment (recital 12).
* Arts. 5 to 7: disclosure (conditions of Art. 5, black list Art. 6(6), grey list Art. 6(5),
  white list Art. 6(9), partial documents Art. 6(8), subsidiarity of disclosure by the authority
  Art. 6(10)) and limits on the use of evidence obtained through access to the file (Art. 7);
  closing of proceedings after RegioJet (C-57/21).
* Art. 9: effect of national infringement decisions (and, for comparison, Art. 16 of
  Regulation 1/2003 for Commission decisions).
* Art. 10: start of the limitation period, minimum duration of five years, suspension during
  the authority's proceedings ending at the earliest one year after the decision has become
  final; knowledge presumed from publication of the summary of a Commission decision (Volvo and
  DAF Trucks, C-267/20, para. 71; Heureka, C-605/21, paras. 222 to 244); conformity of national
  rules with Art. 10 and with Art. 102 TFEU and effectiveness (Cogeco, C-637/17; Heureka).
* Art. 11: joint and several liability, SME derogation, immunity recipient, contribution.
* Arts. 12 to 15: passing-on along the supply chain (no multiple liability, no absence of
  liability), passing-on defence, presumption for indirect purchasers.
* Art. 17: estimation of harm and the rebuttable presumption that cartels cause harm.
* Arts. 18 and 19: suspension during consensual dispute resolution, stay of proceedings up to
  two years, effect of consensual settlements.
* Arts. 21 and 22: transposition and temporal application, with Cogeco, Volvo and DAF Trucks
  and Heureka.

## Assumptions

* The Directive harmonises minimum standards that Member States must transpose; the functions
  here model the result the Directive requires of national law (the "Directive-compliant"
  national rule), and the checks on national rules test conformity.
* Amounts are natural numbers (euros or cents); shares and rates are in basis points
  (10 000 = 100 %); every division rounds down.
* Limitation: dates are converted to day numbers. A period of `n` years ends on the same day
  `n` years later (`Date.addMonths`), which is the last day on which the action is in time
  (as under most national laws, e.g. Sections 187(1) and 188(2) BGB). Suspensions extend the
  period by the days they cover after the start of the period; they are applied in order and
  assumed disjoint. National rules on interruption (which restart the period) are not modelled.
* Art. 11(2)(a) ("below 5 % at any time during the infringement") is read as requiring that
  the share was below 5 % throughout the infringement, so the maximum share is the input.
-/

namespace EuLaw.Competition.Damages

open EuLaw.Time
open EuLaw.Competition.Antitrust (NationalLaw)

/-! ## Key dates -/

/-- Date of publication in the OJ (L 349, 5.12.2014). -/
def publication : Date := ⟨2014, 12, 5⟩
/-- Art. 23: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := ⟨2014, 12, 25⟩
/-- Art. 22(2): national procedural measures do not apply to actions seised before this date. -/
def proceduralCutoff : Date := ⟨2014, 12, 26⟩
/-- Art. 21(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2016, 12, 27⟩
/-- Art. 20(1): review report deadline. -/
def reviewDeadline : Date := ⟨2020, 12, 27⟩

/-- Art. 23: entry into force is the twentieth day following publication. -/
theorem entryIntoForce_eq : entryIntoForce.toDays = publication.toDays + 20 := by decide

/-! ## Art. 2: scope and definitions -/

/-- The rule infringed. -/
inductive Rule where
  | art101
  | art102
  /-- A provision of national law: its kind (Art. 3(3) of Regulation 1/2003), whether it is
      applied to the same case in parallel to Union competition law (Art. 3(1) of that
      Regulation), and whether it imposes criminal penalties on natural persons other than as
      the means of enforcing the competition rules applying to undertakings. -/
  | national (law : NationalLaw) (parallel : Bool) (criminalOnNaturalPersons : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(1), (3): "infringement of competition law". -/
def Rule.isCompetitionLaw : Rule → Bool
  | .art101 | .art102 => true
  | .national law parallel crim => law == .competition && parallel && !crim

/-- Art. 2(3): purely national competition law, not applied in parallel to Arts. 101 or 102,
    is outside the Directive. -/
theorem purelyNational_outside (crim : Bool) :
    (Rule.national .competition false crim).isCompetitionLaw = false := by
  cases crim <;> rfl

/-- Art. 2(14): a cartel is an agreement or concerted practice between two or more competitors
    aimed at coordinating their competitive behaviour on the market or influencing the relevant
    parameters of competition (price fixing, quotas, market sharing, bid rigging, and so on, the
    list being open). -/
structure Conduct where
  agreementOrConcertedPractice : Bool
  betweenCompetitors : Bool
  coordinationAim : Bool
  deriving DecidableEq, Repr

def Conduct.isCartel (c : Conduct) : Bool :=
  c.agreementOrConcertedPractice && c.betweenCompetitors && c.coordinationAim

/-! ## Art. 3: full compensation -/

/-- The heads of harm of Art. 3(2). -/
structure Harm where
  actualLoss : Nat
  lossOfProfit : Nat
  interest : Nat
  deriving DecidableEq, Repr

/-- Art. 3(2): full compensation covers actual loss, loss of profit and interest. -/
def Harm.full (h : Harm) : Nat := h.actualLoss + h.lossOfProfit + h.interest

/-- Art. 3(1) and (3): an award complies iff it is the full compensation, no less (Art. 3(1))
    and no more (Art. 3(3), no punitive or multiple damages). -/
def awardComplies (h : Harm) (award : Nat) : Bool := award == h.full

/-- Recital 12: interest is due from the time the harm occurred until compensation is paid.
    Simple interest at a national rate in basis points per year (365-day year). -/
def interest (principal rateBp : Nat) (harmOccurred payment : Date) : Nat :=
  principal * rateBp * (payment.toDays - harmOccurred.toDays) / (10000 * 365)

/-- Art. 3(3): multiple damages (at least double) are excluded whenever there is harm. -/
theorem multiple_damages_excluded (h : Harm) (k : Nat) (hk : 2 ≤ k) (hpos : 0 < h.full) :
    awardComplies h (k * h.full) = false := by
  unfold awardComplies
  have : h.full < k * h.full := by
    have := Nat.mul_le_mul_right h.full hk
    omega
  simp only [beq_eq_false_iff_ne, ne_eq]
  omega

/-- Interest grows with the time to payment (Art. 3(2), recital 12). -/
theorem interest_mono (principal rateBp : Nat) (harmOccurred p₁ p₂ : Date)
    (h : p₁.toDays ≤ p₂.toDays) :
    interest principal rateBp harmOccurred p₁ ≤ interest principal rateBp harmOccurred p₂ := by
  unfold interest
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  omega

/-! ## Arts. 5 to 7: disclosure of evidence -/

/-- The categories of evidence of Art. 6. -/
inductive Category where
  /-- Art. 2(16), 6(6)(a): leniency statements (black list). -/
  | leniencyStatement
  /-- Art. 2(18), 6(6)(b): settlement submissions not withdrawn (black list). -/
  | settlementSubmission
  /-- Art. 6(5)(a): information prepared specifically for the authority's proceedings (grey
      list). Only "prepared", not everything "submitted" (RegioJet, C-57/21, point 3). -/
  | preparedForProceedings
  /-- Art. 6(5)(b): information drawn up by the authority and sent to the parties (grey list). -/
  | authorityDocument
  /-- Art. 6(5)(c): settlement submissions that have been withdrawn (grey list). -/
  | withdrawnSettlementSubmission
  /-- Art. 6(9): everything else, including pre-existing information (Art. 2(17)). -/
  | other
  deriving DecidableEq, Repr

def Category.blackListed : Category → Bool
  | .leniencyStatement | .settlementSubmission => true
  | _ => false

def Category.greyListed : Category → Bool
  | .preparedForProceedings | .authorityDocument | .withdrawnSettlementSubmission => true
  | _ => false

/-- Art. 2(16), (17): a presentation drawn up specifically to obtain leniency is a leniency
    statement, but pre-existing information (evidence that exists irrespective of the
    proceedings) never is, even if it is attached to the statement. -/
def classifyLeniencyMaterial (preExisting : Bool) : Category :=
  if preExisting then .other else .leniencyStatement

/-- State of the competition authority's proceedings. -/
inductive Proceedings where
  | ongoing
  /-- Stayed, for example because the Commission opened proceedings: not closed (RegioJet,
      C-57/21, point 2). -/
  | stayed
  | closedByDecision
  | closedOtherwise
  deriving DecidableEq, Repr

/-- Art. 6(5): "closed its proceedings, by adopting a decision or otherwise". -/
def Proceedings.closed : Proceedings → Bool
  | .closedByDecision | .closedOtherwise => true
  | _ => false

/-- The conditions of Art. 5 for a disclosure order. -/
structure Request where
  /-- Art. 5(1): reasoned justification with reasonably available facts and evidence
      sufficient to support the plausibility of the claim. -/
  plausible : Bool
  /-- Art. 5(2): specified items or categories circumscribed as precisely and narrowly as
      possible. The evidence may be documents to be created by compiling data in the holder's
      possession (PACCAR, C-163/21). -/
  specified : Bool
  relevant : Bool
  /-- Art. 5(3) and 6(4): proportionate. -/
  proportionate : Bool
  /-- Art. 5(6): covered by legal professional privilege. -/
  privileged : Bool
  /-- Art. 5(7): the holder has been given an opportunity to be heard. -/
  heard : Bool
  deriving DecidableEq, Repr

def Request.art5Met (r : Request) : Bool :=
  r.plausible && r.specified && r.relevant && r.proportionate && !r.privileged && r.heard

/-- Who holds the evidence. -/
inductive Holder where
  | party | thirdParty | competitionAuthority
  deriving DecidableEq, Repr

/-- Arts. 5 and 6: may a national court order disclosure of evidence of category `c`?
    `othersAble`: a party or third party is reasonably able to provide it (Art. 6(10)). -/
def mayOrder (r : Request) (c : Category) (p : Proceedings) (holder : Holder)
    (othersAble : Bool) : Bool :=
  r.art5Met
    && !c.blackListed
    && (!c.greyListed || p.closed)
    && (holder != .competitionAuthority || !othersAble)

/-- Art. 6(6): leniency statements and settlement submissions can never be ordered to be
    disclosed, whatever the request, the state of proceedings or the holder. -/
theorem blackList_never (r : Request) (c : Category) (p : Proceedings) (h : Holder) (o : Bool)
    (hc : c.blackListed = true) : mayOrder r c p h o = false := by
  simp [mayOrder, hc]

/-- Art. 6(5): grey-listed evidence cannot be ordered while proceedings are not closed; a stay
    is not a closure (RegioJet). -/
theorem greyList_stayed (r : Request) (c : Category) (h : Holder) (o : Bool)
    (hc : c.greyListed = true) : mayOrder r c .stayed h o = false := by
  simp [mayOrder, hc, Proceedings.closed]

/-- Art. 6(9): other evidence may be ordered at any time once Art. 5 is met, from a party. -/
theorem whiteList_anyTime (r : Request) (p : Proceedings) (o : Bool) (hr : r.art5Met = true) :
    mayOrder r .other p .party o = true := by
  simp [mayOrder, hr, Category.blackListed, Category.greyListed]

/-- Art. 6(8): of a document partly covered by Art. 6(6), the other parts are released
    according to their own category. -/
def disclosableParts (r : Request) (p : Proceedings) (h : Holder) (o : Bool)
    (parts : List Category) : List Category :=
  parts.filter (fun c => mayOrder r c p h o)

theorem disclosableParts_no_blackList (r : Request) (p : Proceedings) (h : Holder) (o : Bool)
    (parts : List Category) (c : Category) (hc : c ∈ disclosableParts r p h o parts) :
    c.blackListed = false := by
  unfold disclosableParts at hc
  rw [List.mem_filter] at hc
  cases hb : c.blackListed
  · rfl
  · rw [blackList_never r c p h o hb] at hc; exact absurd hc.2 (by decide)

/-- Art. 7: may evidence obtained solely through access to the authority's file be used in an
    action for damages by `user`? `obtainerOrSuccessor`: the user obtained it or succeeded to
    the rights of the person who did (including an acquirer of the claim). -/
def usable (c : Category) (p : Proceedings) (obtainerOrSuccessor : Bool) : Bool :=
  if c.blackListed then false                          -- Art. 7(1)
  else if c.greyListed && !p.closed then false         -- Art. 7(2)
  else obtainerOrSuccessor                             -- Art. 7(3)

/-- Art. 8(2): penalties available to national courts include adverse inferences and costs. -/
inductive Penalty where
  | adverseInference | dismissalOfClaimOrDefence | costs | other
  deriving DecidableEq, Repr

/-! ## Art. 9: effect of national decisions -/

/-- Who found the infringement. -/
inductive Finder where
  /-- A national competition authority or review court of the Member State of the court seised. -/
  | sameMemberState
  /-- Of another Member State. -/
  | otherMemberState
  /-- The Commission: Art. 16(1) of Regulation 1/2003, outside this Directive. -/
  | commission
  deriving DecidableEq, Repr

/-- Effect of an infringement decision before the court seised, ordered by strength. -/
inductive Effect where
  | freeAssessment | primaFacie | irrefutable
  deriving DecidableEq, Repr

def Effect.rank : Effect → Nat
  | .freeAssessment => 0 | .primaFacie => 1 | .irrefutable => 2

/-- Art. 9(1), (2): the minimum effect national law must give. Only final decisions count
    (Art. 2(12)). A Commission decision binds national courts under Art. 16(1) of Regulation
    1/2003 (they cannot take decisions running counter to it), final or not. -/
def minimumEffect : Finder → (final : Bool) → Effect
  | .commission, _ => .irrefutable
  | .sameMemberState, true => .irrefutable
  | .otherMemberState, true => .primaFacie
  | _, false => .freeAssessment

/-- Art. 9(2): "at least" prima facie evidence; national law may go further. -/
def effectComplies (f : Finder) (final : Bool) (granted : Effect) : Bool :=
  decide ((minimumEffect f final).rank ≤ granted.rank)

/-! ## Art. 10: limitation periods -/

/-- Art. 10(2): the dates at which the claimant knows, or can reasonably be expected to know,
    each element. -/
structure Knowledge where
  /-- (a) the behaviour and the fact that it constitutes an infringement. -/
  infringement : Date
  /-- (b) the fact that it caused harm to the claimant. -/
  harm : Date
  /-- (c) the identity of the infringer. -/
  identity : Date
  deriving DecidableEq, Repr

def Knowledge.day (k : Knowledge) : Nat := max k.infringement.toDays (max k.harm.toDays k.identity.toDays)

/-- Volvo and DAF Trucks (para. 71), Heureka (paras. 222 to 244): the claimant is in principle
    taken to know all elements on publication of the summary of the Commission decision in the
    OJ, whether or not the decision is final, unless an earlier knowledge is shown. -/
def knowledgeDay (ojSummary : Date) (earlierShown : Option Date) : Nat :=
  match earlierShown with
  | some d => min d.toDays ojSummary.toDays
  | none => ojSummary.toDays

theorem knowledgeDay_le_publication (oj : Date) (e : Option Date) : knowledgeDay oj e ≤ oj.toDays := by
  cases e <;> simp [knowledgeDay, Nat.min_le_right]

/-- Art. 10(2): the period does not begin to run before the infringement has ceased and the
    claimant has the knowledge. -/
def startDay (ceased : Nat) (knowledge : Nat) : Nat := max ceased knowledge

theorem startDay_after_cessation (c k : Nat) : c ≤ startDay c k := Nat.le_max_left c k
theorem startDay_after_knowledge (c k : Nat) : k ≤ startDay c k := Nat.le_max_right c k

/-- The last day of a period of `years` years starting on day `start`. -/
def baseEnd (start years : Nat) : Nat := ((Date.ofDays start).addMonths (12 * years)).toDays

/-- A suspension, as day numbers: running days `first ≤ d < stop` do not count. -/
structure Suspension where
  first : Nat
  stop : Nat
  deriving DecidableEq, Repr

/-- Effect of one suspension on the last day `last` of a period starting on `start`: if it
    begins before the period has expired, the period is extended by the suspended days that
    fall after the start. -/
def extend (start last : Nat) (s : Suspension) : Nat :=
  if s.first ≤ last then last + (s.stop - max s.first start) else last

/-- The last day of the period after the suspensions (in order, disjoint). -/
def lastDay (start last : Nat) (ss : List Suspension) : Nat := ss.foldl (extend start) last

/-- A suspension never shortens the period. -/
theorem le_extend (start last : Nat) (s : Suspension) : last ≤ extend start last s := by
  unfold extend; split <;> omega

theorem le_lastDay (start : Nat) (ss : List Suspension) :
    ∀ last, last ≤ lastDay start last ss := by
  induction ss with
  | nil => intro last; exact Nat.le_refl _
  | cons s ss ih =>
    intro last
    exact Nat.le_trans (le_extend start last s) (ih _)

/-- If the suspension begins before the period expires, the period lasts at least until the
    suspension ends: the claimant always keeps the time after the suspension. -/
theorem until_le_extend (start last : Nat) (s : Suspension) (h : s.first ≤ last)
    (hs : start ≤ last) : s.stop ≤ extend start last s := by
  unfold extend
  rw [Nat.max_def]
  split <;> split <;> omega

/-- Art. 10(4): a competition authority takes action for the investigation on `actionTaken`;
    the suspension ends one year after the infringement decision becomes final or the
    proceedings are otherwise terminated (the minimum the Directive allows). -/
def investigationSuspension (actionTaken finalOrTerminated : Date) : Suspension :=
  ⟨actionTaken.toDays, (finalOrTerminated.addMonths 12).toDays⟩

/-- Art. 10(4), Heureka: when the authority acts before the period has expired, the action
    remains possible until at least one year after the decision has become final. -/
theorem oneYearAfterFinal (start last : Nat) (a f : Date) (h : a.toDays ≤ last)
    (hs : start ≤ last) :
    (f.addMonths 12).toDays ≤ extend start last (investigationSuspension a f) :=
  until_le_extend start last (investigationSuspension a f) h hs

/-- Art. 18(1): consensual dispute resolution suspends the period, only for the parties
    involved or represented in it. -/
def cdrSuspensions (involved : Bool) (s : Suspension) : List Suspension :=
  if involved then [s] else []

/-- An action brought on `filed` is in time if filed on or before the last day. -/
def timely (filed : Date) (last : Nat) : Bool := decide (filed.toDays ≤ last)

/-- The full Directive-compliant computation with a five-year period: start (Art. 10(2)),
    five years (Art. 10(3)), suspensions (Arts. 10(4), 18(1)). -/
def directiveLastDay (ceased : Date) (knowledge : Nat) (ss : List Suspension) : Nat :=
  let s := startDay ceased.toDays knowledge
  lastDay s (baseEnd s 5) ss

/-- How a national rule fixes the start of the limitation period. -/
inductive StartRule where
  /-- Art. 10(2): not before cessation and knowledge of all three elements. -/
  | directive
  /-- Knowledge of the right to compensation (harm), even without knowing the identity of the
      infringer (the Portuguese rule in Cogeco). -/
  | knowledgeOfHarmOnly
  /-- Separately for each partial occurrence of harm, without knowledge of the infringement
      and before it ended (the old Czech rule in Heureka). -/
  | perPartialHarm
  deriving DecidableEq, Repr

/-- A national limitation regime. -/
structure NationalRules where
  years : Nat
  start : StartRule
  /-- Suspended or interrupted when an authority acts (Art. 10(4)). -/
  suspendsDuringInvestigation : Bool
  /-- Months after the decision becomes final at which the suspension ends. -/
  monthsAfterFinal : Nat
  deriving DecidableEq, Repr

/-- Art. 10(2) to (4): conformity with the Directive. -/
def NationalRules.conformsArt10 (n : NationalRules) : Bool :=
  decide (5 ≤ n.years) && n.start == .directive && n.suspendsDuringInvestigation
    && decide (12 ≤ n.monthsAfterFinal)

/-- Art. 102 TFEU and the principle of effectiveness, which apply even outside the Directive's
    temporal scope (Cogeco, point 2; Heureka): the period may not start before cessation and
    knowledge, and must be suspended or interrupted during the authority's proceedings. The
    duration itself (three years in both cases) was not condemned on its own. -/
def NationalRules.effective (n : NationalRules) : Bool :=
  n.start == .directive && n.suspendsDuringInvestigation

/-- Art. 10 is stricter than Art. 102 TFEU and effectiveness. -/
theorem conformsArt10_effective (n : NationalRules) (h : n.conformsArt10 = true) :
    n.effective = true := by
  unfold NationalRules.conformsArt10 at h
  unfold NationalRules.effective
  simp only [Bool.and_eq_true] at h ⊢
  exact ⟨h.1.1.2, h.1.2⟩

/-- The converse fails: a three-year period starting at cessation and knowledge and suspended
    during the investigation satisfies Art. 102 TFEU and effectiveness but not Art. 10. -/
theorem effective_not_conformsArt10 :
    ∃ n : NationalRules, n.effective = true ∧ n.conformsArt10 = false :=
  ⟨⟨3, .directive, true, 12⟩, rfl, rfl⟩

/-! ## Art. 11: joint and several liability -/

/-- An infringer that took part in joint behaviour. -/
structure Infringer where
  /-- SME within Commission Recommendation 2003/361/EC. -/
  sme : Bool
  /-- Highest market share in the relevant market during the infringement, basis points. -/
  maxShareBp : Nat
  /-- Normal joint and several liability would irretrievably jeopardise its economic viability
      and cause its assets to lose all their value. -/
  viabilityJeopardised : Bool
  /-- Led the infringement or coerced others to participate. -/
  ledOrCoerced : Bool
  /-- Previously found to have infringed competition law. -/
  previousInfringement : Bool
  /-- Granted immunity from fines under a leniency programme (Art. 2(19)). -/
  immunityRecipient : Bool
  deriving DecidableEq, Repr

/-- Art. 11(2), (3): the SME derogation. -/
def Infringer.smeDerogation (i : Infringer) : Bool :=
  i.sme && decide (i.maxShareBp < 500) && i.viabilityJeopardised
    && !i.ledOrCoerced && !i.previousInfringement

/-- The injured party's relation to the infringer. -/
inductive Relation where
  /-- Its own direct or indirect purchaser. -/
  | ownPurchaser
  /-- Its own direct or indirect provider (Art. 11(4)(a)). -/
  | ownProvider
  /-- Any other injured party (e.g. customers of other infringers, umbrella claimants). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 11(1), (2), (4): is the infringer liable (in full) towards this injured party?
    `othersCanPayInFull`: full compensation can be obtained from the other infringers. -/
def liable (i : Infringer) (r : Relation) (othersCanPayInFull : Bool) : Bool :=
  (!i.smeDerogation || r == .ownPurchaser)
    && (!i.immunityRecipient || r != .other || !othersCanPayInFull)

/-- Art. 11(1): without derogation, each infringer is liable to every injured party. -/
theorem liable_default (i : Infringer) (r : Relation) (o : Bool)
    (hs : i.smeDerogation = false) (hi : i.immunityRecipient = false) : liable i r o = true := by
  simp [liable, hs, hi]

/-- Art. 11(4)(b): the immunity recipient is liable to other injured parties only as a last
    resort. -/
theorem immunity_lastResort (i : Infringer) (hs : i.smeDerogation = false)
    (hi : i.immunityRecipient = true) :
    liable i .other true = false ∧ liable i .other false = true := by
  simp [liable, hs, hi]

/-- Art. 11(3)(a): an SME that led the cartel cannot rely on the derogation. -/
theorem leader_no_smeDerogation (i : Infringer) (h : i.ledOrCoerced = true) :
    i.smeDerogation = false := by
  simp [Infringer.smeDerogation, h]

/-- A relative share of an amount, rounded down. -/
def share (amount bp : Nat) : Nat := amount * bp / 10000

/-- Art. 11(5), (6): contribution an infringer owes to co-infringers that paid, given its
    relative responsibility `bp`, the harm to the infringers' direct or indirect purchasers or
    providers, the harm to other injured parties, and the harm it caused to its own purchasers
    or providers. The immunity recipient's contribution for the former is capped at the latter
    (Art. 11(5)); for the latter, relative responsibility applies (Art. 11(6)). -/
def contribution (i : Infringer) (bp purchaserHarm otherHarm ownCustomersHarm : Nat) : Nat :=
  if i.immunityRecipient then min (share purchaserHarm bp) ownCustomersHarm + share otherHarm bp
  else share (purchaserHarm + otherHarm) bp

/-- The immunity recipient never contributes more than an infringer with the same
    responsibility without immunity. -/
theorem immunity_contribution_le (i j : Infringer) (hi : i.immunityRecipient = true)
    (hj : j.immunityRecipient = false) (bp p o c : Nat) :
    contribution i bp p o c ≤ contribution j bp p o c := by
  simp only [contribution, hi, hj, ite_true, Bool.false_eq_true, ite_false, share]
  rw [Nat.add_mul]
  generalize p * bp = x
  generalize o * bp = y
  have := Nat.min_le_left (x / 10000) c
  omega

/-! ## Arts. 12 to 15: passing-on of overcharges -/

/-- A supply chain: the overcharge `o` paid by the direct purchaser and the amounts passed on
    by each successive level (the last level being the one that bears what it receives). The
    chain is consistent when nobody passes on more than it received. -/
def Chain.valid : Nat → List Nat → Prop
  | _, [] => True
  | o, p :: ps => p ≤ o ∧ Chain.valid p ps

/-- Art. 12(2): actual loss at each level: what it received minus what it passed on. -/
def levelLosses : Nat → List Nat → List Nat
  | o, [] => [o]
  | o, p :: ps => (o - p) :: levelLosses p ps

/-- Arts. 12(1) and 15: when each level recovers its own actual loss, the infringer pays the
    overcharge exactly once, neither multiple liability nor absence of liability. -/
theorem levelLosses_sum : ∀ (o : Nat) (ps : List Nat), Chain.valid o ps →
    (levelLosses o ps).sum = o
  | o, [], _ => by simp [levelLosses]
  | o, p :: ps, ⟨h, hv⟩ => by
    simp only [levelLosses, List.sum_cons]
    rw [levelLosses_sum p ps hv]
    omega

/-- Art. 12(2): actual loss at a level never exceeds the overcharge reaching it. -/
theorem levelLoss_le (o p : Nat) : o - p ≤ o := Nat.sub_le o p

/-- Without the passing-on defence (Art. 13), a direct purchaser recovering the whole overcharge
    while an indirect purchaser recovers what was passed on would make the infringer pay more
    than the overcharge. -/
theorem no_defence_multiple (o p : Nat) (hp : 0 < p) : o < o + p := by omega

/-- Who bears the burden of proof. -/
inductive Side where
  | claimant | defendant
  deriving DecidableEq, Repr

/-- Art. 13: passing-on defence, burden on the defendant. Art. 14(1): passing-on to the
    claimant, burden on the claimant. -/
def burdenDefence : Side := .defendant
def burdenIndirectClaim : Side := .claimant

/-- Art. 13: the direct purchaser's actual loss after the passing-on proven by the defendant;
    loss of profit (Art. 12(3)) is claimed separately. -/
def directActualLoss (overcharge provenPassedOn : Nat) : Nat := overcharge - provenPassedOn

/-- Art. 14(2): what the indirect purchaser has shown. -/
structure IndirectShowing where
  infringement : Bool
  overchargeToDirect : Bool
  purchasedGoodsOrDerived : Bool
  deriving DecidableEq, Repr

/-- Art. 14(2): passing-on to the indirect purchaser is deemed proven on the three showings,
    unless the defendant credibly demonstrates that it was not, or not entirely, passed on; the
    claimant may also prove it directly (Art. 14(1)). -/
def passingOnEstablished (s : IndirectShowing) (credibleRebuttal provenDirectly : Bool) : Bool :=
  (s.infringement && s.overchargeToDirect && s.purchasedGoodsOrDerived && !credibleRebuttal)
    || provenDirectly

/-- Art. 12(5): the court may estimate the share passed on (basis points). -/
def estimatedPassOn (overcharge shareBp : Nat) : Nat := share overcharge shareBp

/-! ## Art. 17: quantification of harm -/

/-- Art. 17(2): harm is established if proven, or presumed for a cartel and not rebutted.
    `presumptionApplies`: the presumption applies in time (see `art17_2Applies`). -/
def harmEstablished (cartel presumptionApplies proven rebutted : Bool) : Bool :=
  proven || (cartel && presumptionApplies && !rebutted)

/-- Art. 17(1): the court may estimate the amount when harm is established but precise
    quantification is practically impossible or excessively difficult. -/
def mayEstimate (established excessivelyDifficult : Bool) : Bool := established && excessivelyDifficult

/-- The presumption covers cartels only: for a non-cartel infringement, harm must be proven. -/
theorem presumption_cartels_only (pa r : Bool) : harmEstablished false pa false r = false := by
  simp [harmEstablished]

/-- A rebutted presumption leaves the claimant to prove harm. -/
theorem rebutted (pa : Bool) : harmEstablished true pa false true = false := by
  simp [harmEstablished]

/-! ## Arts. 18 and 19: consensual dispute resolution -/

/-- Art. 18(2): a court may suspend its proceedings for up to two years. -/
def stayLawful (months : Nat) : Bool := decide (months ≤ 24)

/-- Art. 19: a consensual settlement between an injured party and one co-infringer. -/
structure Settlement where
  /-- The injured party's total harm. -/
  claim : Nat
  /-- The settling co-infringer's share of that harm, basis points. -/
  settlingShareBp : Nat
  /-- What the non-settling co-infringers can pay. -/
  nonSettlingCanPay : Nat
  /-- The settlement expressly excludes the Art. 19(3) derogation. -/
  derogationExcluded : Bool
  deriving DecidableEq, Repr

/-- Art. 19(1): the claim is reduced by the settling co-infringer's share. -/
def Settlement.remaining (s : Settlement) : Nat := s.claim - share s.claim s.settlingShareBp

/-- Art. 19(2): the remaining claim is exercised against non-settling co-infringers. -/
def Settlement.fromNonSettling (s : Settlement) : Nat := min s.remaining s.nonSettlingCanPay

/-- Art. 19(3): if they cannot pay, against the settling co-infringer, unless excluded. -/
def Settlement.fromSettling (s : Settlement) : Nat :=
  if s.derogationExcluded then 0 else s.remaining - s.fromNonSettling

/-- Art. 19(2): non-settling co-infringers recover no contribution for the remaining claim from
    the settling co-infringer. -/
def contributionFromSettling (_s : Settlement) : Nat := 0

/-- After a settlement the injured party never recovers more than the remaining claim. -/
theorem settlement_no_overcompensation (s : Settlement) :
    s.fromNonSettling + s.fromSettling ≤ s.remaining := by
  unfold Settlement.fromSettling Settlement.fromNonSettling
  have := Nat.min_le_left s.remaining s.nonSettlingCanPay
  split <;> omega

/-- Art. 19(3): unless excluded, the remaining claim is always recovered in full. -/
theorem settlement_full (s : Settlement) (h : s.derogationExcluded = false) :
    s.fromNonSettling + s.fromSettling = s.remaining := by
  unfold Settlement.fromSettling Settlement.fromNonSettling
  have := Nat.min_le_left s.remaining s.nonSettlingCanPay
  simp only [h, Bool.false_eq_true, ite_false]
  omega

/-! ## Art. 22: temporal application -/

/-- Provisions whose nature for Art. 22 the Court has decided. -/
inductive Provision where
  | art10 | art17_1 | art17_2
  deriving DecidableEq, Repr

inductive Nature where
  | substantive | procedural
  deriving DecidableEq, Repr

/-- Volvo and DAF Trucks (C-267/20), operative part: Art. 10 and Art. 17(2) are substantive
    (Art. 22(1)); Art. 17(1) is procedural (Art. 22(2)). -/
def nature : Provision → Nature
  | .art10 => .substantive
  | .art17_1 => .procedural
  | .art17_2 => .substantive

/-- An action for damages, for the temporal question. -/
structure Action where
  seised : Date
  /-- Entry into force of the national transposing measures. -/
  transposition : Date
  /-- National law applies its procedural transposing rules to actions already pending
      (Art. 22(2) leaves this to the Member State; Portugal chose not to, Cogeco para. 30). -/
  proceduralToPending : Bool
  infringementCeased : Date
  /-- Last day of the limitation period under the old rules, as corrected by Art. 102 TFEU and
      effectiveness (Heureka, para. 252); `none` if it had not started to run. -/
  oldLimitationEnd : Option Nat
  deriving DecidableEq, Repr

/-- The old limitation period had elapsed before the transposition deadline. -/
def Action.oldElapsed (a : Action) : Bool :=
  match a.oldLimitationEnd with
  | some d => decide (d < transpositionDeadline.toDays)
  | none => false

/-- Volvo, point 1; Heureka: Art. 10 applies to an action brought after the national
    transposing measures entered into force, even for an infringement that ceased before the
    Directive's entry into force, if the old limitation period had not elapsed by
    27 December 2016. -/
def art10Applies (a : Action) : Bool :=
  decide (a.transposition ≤ a.seised) && !a.oldElapsed

/-- Art. 22(2), Cogeco, Volvo point 2: procedural provisions (Art. 17(1)) apply to actions
    seised on or after 26 December 2014 and after the transposing measures, or earlier if
    national law so provides for pending actions. -/
def proceduralApplies (a : Action) : Bool :=
  decide (proceduralCutoff ≤ a.seised)
    && (decide (a.transposition ≤ a.seised) || a.proceduralToPending)

/-- Volvo, point 3: Art. 17(2) does not apply to an infringement that ceased before the
    transposition deadline. Assumption: otherwise it applies to actions brought after the
    transposing measures. -/
def art17_2Applies (a : Action) : Bool :=
  decide (transpositionDeadline ≤ a.infringementCeased) && decide (a.transposition ≤ a.seised)

/-- Whether a provision applies to an action. -/
def applies : Provision → Action → Bool
  | .art10 => art10Applies
  | .art17_1 => proceduralApplies
  | .art17_2 => art17_2Applies

/-- Art. 22(2): no procedural rule of the Directive reaches an action seised before
    26 December 2014. -/
theorem procedural_not_before_cutoff (a : Action) (h : a.seised < proceduralCutoff) :
    proceduralApplies a = false := by
  unfold proceduralApplies
  have : ¬ proceduralCutoff ≤ a.seised := by
    intro h'; exact absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [this]

/-- Art. 22(1), Volvo point 3: the cartel-harm presumption is never retroactive to cartels that
    ended before 27 December 2016. -/
theorem art17_2_not_retroactive (a : Action) (h : a.infringementCeased < transpositionDeadline) :
    art17_2Applies a = false := by
  unfold art17_2Applies
  have : ¬ transpositionDeadline ≤ a.infringementCeased := by
    intro h'; exact absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [this]

/-- Substantive provisions can reach an infringement that ended long before the Directive:
    the temporal tests for Art. 10 and Art. 17(2) differ (Volvo, points 1 and 3). -/
theorem art10_vs_art17_2 :
    ∃ a : Action, art10Applies a = true ∧ art17_2Applies a = false :=
  ⟨⟨⟨2018, 4, 1⟩, ⟨2017, 5, 27⟩, false, ⟨2011, 1, 18⟩, none⟩, by decide, by decide⟩

/-- Art. 24 of 32014L0104: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art24Addressees : List String := ["Member States"]

end EuLaw.Competition.Damages

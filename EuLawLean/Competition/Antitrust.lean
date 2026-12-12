import EuLawLean.Time.Calendar

/-!
# Regulation (EC) No 1/2003: application of Arts. 101 and 102 TFEU

Source: Council Regulation (EC) No 1/2003 of 16 December 2002 on the implementation of the rules
on competition laid down in Articles 81 and 82 of the Treaty, OJ L 1, 4.1.2003, p. 1, latest
consolidated version 02003R0001-20090701, retrieved from CELLAR on 10 December 2026,
<http://publications.europa.eu/resource/celex/02003R0001-20090701>. Since the Treaty of Lisbon
(1 December 2009), Arts. 81 and 82 EC are Arts. 101 and 102 TFEU. Amending acts: Regulations
411/2004, 1419/2006, 169/2009, 246/2009 and 487/2009, all on transport (deletion of Arts. 32 and
36 and of parts of Arts. 38 to 41); none touches the articles modelled here.

## Status as of 10 December 2026: the pending revision

The Commission evaluated Regulations 1/2003 and 773/2004 from March 2022 (Staff Working Document
of September 2024), published a call for evidence and public consultation on their revision on
10 July 2025 (closed 2 October 2025; summary of responses published 19 February 2026) and held a
"reality check" workshop on policy options on 15 December 2025. The topics are inspections
(including digital evidence and remote inspections), requests for information, interim measures,
commitments, complaints and access to file. The Commission's plan presented to the Council
Working Party on Competition foresaw adoption of a proposal and impact assessment in Q3 2026;
press reports of October 2026 (MLex, relayed by CPI) state that the proposal has slipped to 2027.
No proposal (COM document) had been adopted at 10 December 2026, so Regulation 1/2003 applies
unamended, and nothing of the revision is modelled. Sources:
<https://competition-policy.ec.europa.eu/antitrust-and-cartels/legislation/regulation-12003_en>,
<https://competition-policy.ec.europa.eu/public-consultations/eu-antitrust-revision-procedural-rules-revision_en>.

## Modelled

* Art. 1: Art. 101(1) agreements not meeting Art. 101(3) are prohibited, those meeting it are
  not, and abuses under Art. 102 are prohibited, in each case "no prior decision to that effect
  being required" (legal exception system).
* Art. 2: the burden of proving an infringement of Art. 101(1) or 102 rests on the party or
  authority alleging it; the undertaking claiming Art. 101(3) must prove its conditions.
* Art. 3(1): national authorities and courts applying national competition law to agreements
  which may affect trade between Member States must also apply Art. 101; to abuses prohibited by
  Art. 102, also Art. 102. Art. 3(2): national law may not prohibit agreements which may affect
  trade but do not restrict competition under Art. 101(1), meet Art. 101(3) or are block
  exempted; stricter national laws on unilateral conduct are allowed. Art. 3(3): neither applies
  to national merger control or to laws predominantly pursuing a different objective.
* Arts. 7 to 10: Commission decisions (finding and termination with behavioural or structural
  remedies; interim measures; commitments, with reopening; finding of inapplicability).
* Art. 11: cooperation in the European Competition Network (notice of the first formal
  investigative measure, information at least 30 days before a decision, relief of national
  authorities' competence when the Commission initiates proceedings).

## Assumptions and case law

* The conditions (restriction by object or effect, effect on trade, dominance, abuse, the four
  conditions of Art. 101(3)) are inputs; their assessment is not modelled.
* Burden of proof: a fact that is not proven counts as not established (non liquet). For
  Art. 102, case law puts on the dominant undertaking the burden of raising an objective
  justification (Case C-209/10 Post Danmark, ECLI:EU:C:2012:172, para. 42), after which the
  authority must still prove abuse; this is modelled like Art. 101(3).
* Art. 9: recital 13 states that commitment decisions are not appropriate where the Commission
  intends to impose a fine. Under Commission v Alrosa (C-441/07 P, paras. 40 to 42) and
  Orlen v Commission (C-255/22 P, paras. 44 to 47), the proportionality check takes as inputs
  whether the undertakings actually offered a less onerous, adequate alternative and whether
  the Commission took third-party interests into account. It imposes no duty on the Commission
  to devise a less onerous alternative.
* Art. 11(4): "no later than 30 days before" is a period calculated backwards, to which
  Reg 1182/71 Art. 3(4) does not apply; information on day `d` is in time if `d + 30` is not
  after the day of adoption.
-/

namespace EuLaw.Competition.Antitrust

open EuLaw.Time

/-! ## Art. 101 TFEU and Art. 1 -/

/-- Art. 101(3): the four cumulative conditions. -/
structure Exemption where
  /-- Contributes to improving production or distribution or promoting technical or economic
      progress. -/
  efficiencies : Bool
  /-- Allows consumers a fair share of the resulting benefit. -/
  fairShare : Bool
  /-- Imposes only indispensable restrictions. -/
  indispensable : Bool
  /-- Does not eliminate competition for a substantial part of the products. -/
  noElimination : Bool
  deriving DecidableEq, Repr

def Exemption.met (e : Exemption) : Bool :=
  e.efficiencies && e.fairShare && e.indispensable && e.noElimination

/-- An agreement, decision by an association of undertakings or concerted practice. -/
structure Agreement where
  /-- Has as its object or effect the (appreciable) restriction of competition. -/
  restriction : Bool
  /-- May affect trade between Member States. -/
  affectsTrade : Bool
  /-- The Art. 101(3) conditions, as they can be proven by the undertakings. -/
  exemption : Exemption
  /-- Covered by a block exemption regulation (Art. 101(3) applied by regulation). -/
  blockExempted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 101(1): caught by the prohibition. -/
def Agreement.caught (a : Agreement) : Bool := a.restriction && a.affectsTrade

/-- Art. 101(3) is satisfied, individually or by a block exemption. -/
def Agreement.exempt (a : Agreement) : Bool := a.exemption.met || a.blockExempted

/-- Art. 1(1), (2): prohibited, no prior decision being required. -/
def Agreement.prohibited (a : Agreement) : Bool := a.caught && !a.exempt

/-- Art. 102 TFEU: conduct of an undertaking. -/
structure Conduct where
  dominant : Bool
  abuse : Bool
  affectsTrade : Bool
  /-- Objective justification shown by the undertaking (case law). -/
  justified : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(3): the abuse of a dominant position is prohibited. -/
def Conduct.prohibited (c : Conduct) : Bool :=
  c.dominant && c.abuse && c.affectsTrade && !c.justified

/-! ## Art. 2: burden of proof -/

/-- Who bears the burden of proof for an issue. -/
inductive Party where
  /-- The party or authority alleging the infringement. -/
  | alleging
  /-- The undertaking concerned. -/
  | undertaking
  deriving DecidableEq, Repr

/-- The issues in proceedings under Arts. 101 and 102. -/
inductive Issue where
  | art101_1 | art101_3 | art102 | objectiveJustification
  deriving DecidableEq, Repr

/-- Art. 2 (and Post Danmark for objective justification). -/
def burden : Issue → Party
  | .art101_1 => .alleging
  | .art101_3 => .undertaking
  | .art102 => .alleging
  | .objectiveJustification => .undertaking

/-- What has been proven in the proceedings; everything else is not established. -/
structure Proof where
  /-- Art. 101(1) or Art. 102 conditions proven by the alleging party. -/
  infringement : Bool
  /-- Art. 101(3) conditions, or objective justification, proven by the undertaking. -/
  defence : Bool
  deriving DecidableEq, Repr

/-- Art. 2: an infringement is established iff the alleging party proves it and the undertaking
    does not prove its defence. -/
def Proof.infringementEstablished (p : Proof) : Bool := p.infringement && !p.defence

/-! ## Art. 3: relationship with national competition law -/

/-- The national law applied. -/
inductive NationalLaw where
  | competition
  /-- Art. 3(3): national merger control. -/
  | merger
  /-- Art. 3(3): provisions predominantly pursuing an objective different from Arts. 101 and 102
      (for example unfair trading practices law). -/
  | differentObjective
  deriving DecidableEq, Repr

/-- The conduct examined under national law. -/
inductive Subject where
  | agreement (a : Agreement)
  | unilateral (c : Conduct)
  deriving Repr

/-- Art. 3(1): the EU rule that must also be applied, if any. -/
def mustAlsoApply : NationalLaw → Subject → Option Issue
  | .competition, .agreement a => if a.affectsTrade then some .art101_1 else none
  | .competition, .unilateral c => if c.prohibited then some .art102 else none
  | _, _ => none

/-- Art. 3(2): national law may prohibit the conduct. -/
def nationalProhibitionAllowed : NationalLaw → Subject → Bool
  | .competition, .agreement a => !a.affectsTrade || a.prohibited
  | .competition, .unilateral _ => true
  | _, _ => true

/-! ## Arts. 7 to 10: Commission decisions -/

/-- Art. 7(1): remedies. -/
inductive Remedy where
  | behavioural | structural
  deriving DecidableEq, Repr

/-- Art. 7: finding and termination of infringement. -/
structure Art7 where
  infringementFound : Bool
  /-- The infringement has ended before the decision. -/
  past : Bool := false
  /-- Legitimate interest in a finding of a past infringement. -/
  legitimateInterest : Bool := false
  remedy : Option Remedy := none
  /-- The remedy is proportionate and necessary to end the infringement. -/
  proportionate : Bool := true
  /-- There is an equally effective behavioural remedy. -/
  equallyEffectiveBehavioural : Bool := false
  /-- That behavioural remedy would be more burdensome than the structural one. -/
  behaviouralMoreBurdensome : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1): conditions of a lawful decision. -/
def Art7.lawful (d : Art7) : Bool :=
  d.infringementFound && (!d.past || d.legitimateInterest) &&
  match d.remedy with
  | none => true
  | some .behavioural => d.proportionate
  | some .structural =>
      d.proportionate && (!d.equallyEffectiveBehavioural || d.behaviouralMoreBurdensome)

/-- Art. 8: interim measures. -/
structure Art8 where
  /-- Urgency due to the risk of serious and irreparable damage to competition. -/
  urgency : Bool
  primaFacieInfringement : Bool
  ownInitiative : Bool := true
  /-- Art. 8(2): the specified period, in days. -/
  periodDays : Nat
  deriving DecidableEq, Repr

def Art8.lawful (d : Art8) : Bool :=
  d.urgency && d.primaFacieInfringement && d.ownInitiative && decide (0 < d.periodDays)

/-- Art. 9(2): grounds for reopening. -/
inductive ReopenGround where
  | materialChange
  | breachOfCommitments
  /-- Art. 9(2)(c): a decision based on incorrect information provided by the parties. -/
  | incorrectInformation (providedByParties formedBasisOfDecision : Bool)
  /-- Art. 9(2)(c): a decision based on incomplete information provided by the parties. -/
  | incompleteInformation (providedByParties formedBasisOfDecision : Bool)
  /-- Art. 9(2)(c): a decision based on misleading information provided by the parties. -/
  | misleadingInformation (providedByParties formedBasisOfDecision : Bool)
  deriving DecidableEq, Repr

/-- Art. 9: commitment decisions. -/
structure Art9 where
  /-- The Commission intends to adopt a decision requiring an end to the infringement. -/
  intendsArt7 : Bool
  /-- Concerns expressed in a preliminary assessment. -/
  preliminaryAssessment : Bool
  /-- The commitments offered meet those concerns. -/
  meetConcerns : Bool
  /-- Recital 13: the Commission intends to impose a fine. -/
  fineIntended : Bool := false
  /-- Art. 9(1), C-441/07 P, para. 41: the undertakings offered a less onerous commitment
      that also adequately addresses the preliminary concerns. -/
  lessOnerousAdequateOffer : Bool
  /-- Art. 9(1), C-441/07 P, para. 41 and C-255/22 P, paras. 46 and 47: the Commission
      took third-party interests into account. -/
  thirdPartyInterestsConsidered : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1) and recital 13: the conditions for a commitment decision, including the
    proportionality check in C-441/07 P, para. 41 and C-255/22 P, paras. 44 to 47. -/
def Art9.lawful (d : Art9) : Bool :=
  d.intendsArt7 && d.preliminaryAssessment && d.meetConcerns && !d.fineIntended &&
    !d.lessOnerousAdequateOffer && d.thirdPartyInterestsConsidered

/-- Art. 9(2)(a) to (c): the Commission may reopen if at least one ground applies.
    Under point (c), the information must have come from the parties and formed the basis
    of the decision. -/
def mayReopen (grounds : List ReopenGround) : Bool :=
  grounds.any fun
    | .materialChange | .breachOfCommitments => true
    | .incorrectInformation providedByParties formedBasisOfDecision
    | .incompleteInformation providedByParties formedBasisOfDecision
    | .misleadingInformation providedByParties formedBasisOfDecision =>
        providedByParties && formedBasisOfDecision

/-- Art. 10: finding of inapplicability, on the Commission's own initiative, where the
    Community public interest so requires. -/
def art10Lawful (publicInterest ownInitiative : Bool) : Bool := publicInterest && ownInitiative

/-- The decisions of Chapter III. -/
inductive Decision where
  | finding (d : Art7)
  | interim (d : Art8)
  | commitments (d : Art9)
  | inapplicability
  deriving Repr

/-- Only an Art. 7 decision finds an infringement; Art. 9 decisions conclude "that there are no
    longer grounds for action", and Art. 10 decisions find Art. 101 or 102 inapplicable. -/
def Decision.findsInfringement : Decision → Bool
  | .finding d => d.infringementFound
  | _ => false

/-! ## Art. 11: cooperation -/

/-- Art. 11(4): information to the Commission on day `inform` is in time for a decision adopted
    on day `adoption`. -/
def informedInTime (inform adoption : Date) : Bool := decide (inform.toDays + 30 ≤ adoption.toDays)

/-- Art. 11(4): the decisions requiring prior information. -/
inductive NationalDecision where
  | termination | commitments | withdrawalOfBlockExemption | other
  deriving DecidableEq, Repr

def NationalDecision.requiresInformation : NationalDecision → Bool
  | .other => false
  | _ => true

/-- Art. 11(6): national authorities are competent to apply Arts. 101 and 102 unless the
    Commission has initiated proceedings. -/
def ncaCompetent (commissionInitiated : Bool) : Bool := !commissionInitiated

/-- Art. 11(6): the Commission may initiate proceedings, after consulting an NCA already acting. -/
def commissionMayInitiate (ncaActing consulted : Bool) : Bool := !ncaActing || consulted

/-! ## Theorems -/

/-- Art. 1(2): an agreement satisfying Art. 101(3) is never prohibited, without any decision. -/
theorem exempt_not_prohibited (a : Agreement) (h : a.exempt = true) : a.prohibited = false := by
  simp [Agreement.prohibited, h]

/-- Art. 1: an agreement that does not affect trade between Member States is outside
    Art. 101. -/
theorem noTrade_not_prohibited (a : Agreement) (h : a.affectsTrade = false) :
    a.prohibited = false := by
  simp [Agreement.prohibited, Agreement.caught, h]

/-- Art. 2: if the alleging party fails to prove the infringement, none is established. -/
theorem unproven_no_infringement (p : Proof) (h : p.infringement = false) :
    p.infringementEstablished = false := by
  simp [Proof.infringementEstablished, h]

/-- Art. 2: if the undertaking fails to prove Art. 101(3), a proven Art. 101(1) infringement
    stands. -/
theorem unproven_defence (p : Proof) (h1 : p.infringement = true) (h2 : p.defence = false) :
    p.infringementEstablished = true := by
  simp [Proof.infringementEstablished, h1, h2]

/-- Art. 2: the burden of proving the infringement is never on the undertaking. -/
theorem burden_infringement : burden .art101_1 = .alleging ∧ burden .art102 = .alleging :=
  ⟨rfl, rfl⟩

/-- Art. 3(2) convergence: national competition law may prohibit an agreement affecting trade
    only if Art. 101 prohibits it. -/
theorem convergence (a : Agreement) (ht : a.affectsTrade = true)
    (h : nationalProhibitionAllowed .competition (.agreement a) = true) : a.prohibited = true := by
  simp [nationalProhibitionAllowed, ht] at h
  exact h

/-- Art. 3(2): in particular, a block exempted agreement affecting trade cannot be prohibited
    under national competition law. -/
theorem blockExempted_protected (a : Agreement) (ht : a.affectsTrade = true)
    (hb : a.blockExempted = true) :
    nationalProhibitionAllowed .competition (.agreement a) = false := by
  simp [nationalProhibitionAllowed, Agreement.prohibited, Agreement.exempt, ht, hb]

/-- Art. 3(2) second sentence: stricter national laws on unilateral conduct are allowed. -/
theorem stricter_unilateral (c : Conduct) :
    nationalProhibitionAllowed .competition (.unilateral c) = true := rfl

/-- Art. 3(1): national competition law applied to an agreement affecting trade always brings
    Art. 101 in. -/
theorem parallel_application (a : Agreement) (ht : a.affectsTrade = true) :
    mustAlsoApply .competition (.agreement a) = some .art101_1 := by
  simp [mustAlsoApply, ht]

/-- Art. 7(1): a structural remedy is unlawful where an equally effective behavioural remedy
    exists that is not more burdensome. -/
theorem structural_subsidiary (d : Art7) (hr : d.remedy = some .structural)
    (he : d.equallyEffectiveBehavioural = true) (hb : d.behaviouralMoreBurdensome = false) :
    d.lawful = false := by
  simp [Art7.lawful, hr, he, hb]

/-- Art. 7(1): a past infringement can be found only with a legitimate interest. -/
theorem past_needs_interest (d : Art7) (hp : d.past = true) (hl : d.legitimateInterest = false) :
    d.lawful = false := by
  simp [Art7.lawful, hp, hl]

/-- Recital 13: no commitment decision where a fine is intended. -/
theorem commitments_not_with_fine (d : Art9) (h : d.fineIntended = true) : d.lawful = false := by
  simp [Art9.lawful, h]

/-- Art. 9(1), Art. 10: commitment and inapplicability decisions never find an infringement. -/
theorem commitments_no_finding (d : Art9) : (Decision.commitments d).findsInfringement = false :=
  rfl

/-- Art. 11(6): once the Commission initiates proceedings, national authorities lose their
    competence. -/
theorem initiation_relieves : ncaCompetent true = false := rfl

/-- Art. 11(4): information given earlier than a timely one is also timely. -/
theorem informedInTime_earlier {a b adoption : Date} (h : a ≤ b)
    (hb : informedInTime b adoption = true) : informedInTime a adoption = true := by
  have h' : a.toDays ≤ b.toDays := h
  simp only [informedInTime, decide_eq_true_eq] at *
  omega

/-! ### Art. 45 of 32003R0001: entry into force -/

/-- Art. 45 of 32003R0001: publication in the Official Journal on 4 January 2003. -/
def art45Publication : EuLaw.Time.Date := ⟨2003, 1, 4⟩

/-- Art. 45 of 32003R0001: entry into force on the twentieth day following its publication, that is 24 January 2003. -/
def art45EntryIntoForce : EuLaw.Time.Date := ⟨2003, 1, 24⟩

/-- Art. 45 of 32003R0001: it applies from 1 May 2004. -/
def art45Application : EuLaw.Time.Date := ⟨2004, 5, 1⟩

end EuLaw.Competition.Antitrust

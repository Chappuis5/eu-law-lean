import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.FreeMovementWorkers
import EuLawLean.Social.EqualTreatment
import EuLawLean.Citizenship.FamilyMembers

/-!
# Directive 2014/54/EU: enforcing the rights of workers moving within the Union

Source: Directive 2014/54/EU of the European Parliament and of the Council of 16 April 2014 on
measures facilitating the exercise of rights conferred on workers in the context of freedom of
movement for workers, OJ L 128, 30.4.2014, p. 8, ELI <http://data.europa.eu/eli/dir/2014/54/oj>,
CELEX 32014L0054. Version used: the original text 32014L0054, retrieved from CELLAR on
11 December 2026 (<http://publications.europa.eu/resource/celex/32014L0054>). CELLAR records no
amending act and no corrigendum, so the original text is the text in force. Pending proposals
were not checked against their text; none is modelled.

The Directive does not create new substantive rights: it makes the rights of Art. 45 TFEU and of
Arts. 1 to 10 of Regulation (EU) No 492/2011 enforceable in practice. The substantive rules of
that Regulation are in `EuLaw.Social.FreeMovementWorkers`; family members are those of
Directive 2004/38/EC, in `EuLaw.Citizenship.FamilyMembers`.

Checked figures and rules:
* Art. 1: the Directive applies to Union citizens exercising the rights of Art. 45 TFEU and of
  Arts. 1 to 10 of Regulation 492/2011, and to members of their family ("Union workers and
  members of their family"). Recital 1: "members of their family" has the meaning of Art. 2(2)
  of Directive 2004/38/EC, which also applies to family members of frontier workers.
* Art. 2(1): eight matters, (a) access to employment; (b) conditions of employment and work, in
  particular remuneration, dismissal, health and safety at work and reinstatement or
  re-employment; (c) access to social and tax advantages; (d) membership of trade unions and
  eligibility for workers' representative bodies; (e) access to training; (f) access to housing;
  (g) access to education, apprenticeship and vocational training for the children of Union
  workers; (h) assistance afforded by the employment offices. Art. 2(2): the scope is identical
  to that of Regulation 492/2011.
* Art. 3(1): after possible recourse to other competent authorities, including conciliation
  where the Member State deems it appropriate, judicial procedures are available to all Union
  workers and members of their family who consider that they suffer unjustified restrictions
  and obstacles to free movement or a failure to apply equal treatment, even after the
  relationship concerned has ended. Art. 3(2): associations, organisations (including the
  social partners) or other legal entities with a legitimate interest under national criteria
  may engage, on behalf of or in support of the persons concerned and with their approval, in
  any judicial or administrative procedure. Arts. 3(3) and 3(4): without prejudice to collective
  rights of action under national law and to national rules on representation in court.
  Art. 3(5): national time limits are unaffected, but must not render the exercise of the rights
  virtually impossible or excessively difficult. Art. 3(6): protection of Union workers against
  adverse treatment as a reaction to a complaint or proceedings.
* Art. 4(1): one or more bodies for the promotion, analysis, monitoring and support of equal
  treatment, possibly part of existing bodies. Art. 4(2): their competences include (a)
  independent legal or other assistance, (b) acting as contact point, (c) independent surveys
  and analyses, (d) independent reports and recommendations, (e) publishing information on the
  application of the free movement rules; assistance in legal proceedings is free of charge for
  persons who lack sufficient resources, in accordance with national law or practice.
  Art. 4(3): contact points communicated to the Commission, which keeps a list. Art. 4(4):
  cooperation with Your Europe, SOLVIT, EURES, the Enterprise Europe Network and the Points of
  Single Contact. Art. 4(5): coordination where the tasks are allocated to more than one body.
* Art. 5: Member States promote dialogue with the social partners and relevant NGOs.
* Art. 6(1): national provisions brought to the attention of the persons concerned by all
  appropriate means. Art. 6(2): information in more than one official language of the
  institutions, clear, free of charge, easily accessible, comprehensive and up to date; it
  "should" also be accessible through Your Europe and EURES.
* Art. 7(1): more favourable provisions allowed. Art. 7(2): the bodies' competences may be
  extended to all Union citizens exercising free movement and their family members (Art. 21 TFEU
  and Directive 2004/38). Art. 7(3): non-regression; changes to laws in force on 20 May 2014
  remain possible provided the Directive is complied with.
* Art. 8(1): transposition by 21 May 2016, measures communicated forthwith and containing or
  accompanied by a reference to the Directive. Art. 8(2): communication of the main provisions
  adopted in the field.
* Art. 9: Commission report by 21 November 2018.
* Art. 10: entry into force on the twentieth day following publication (30 April 2014), hence
  20 May 2014, the date also used by Art. 7(3).

Not modelled: Art. 11 (addressees).

## Case law

Both judgments were read on CELLAR in this run; they concern Art. 7(2) of Regulation 492/2011
and rely on recital 1 and Arts. 1 and 2(2) of this Directive.
* C-401/15 to C-403/15 Depesme and Others (15 December 2016), ruling and paras. 52 to 54: the
  child of a frontier worker who can benefit indirectly from social advantages includes a child
  of the worker's spouse or registered partner whom the worker supports; support is a factual
  situation, without need to determine the reasons for it or its precise amount.
  `depesme_supported_stepchild`.
* C-802/18 (2 April 2020), point 2 of the ruling and para. 199: the same concept of family member
  (Art. 2(2) of Directive 2004/38) governs a family allowance for frontier workers; refusing it
  for a supported child of the spouse is precluded.

## Assumptions

* Art. 1: a Union citizen "exercising those rights" is modelled, as in the Regulation module, as
  a national of a Member State other than the host State (`isOtherMemberStateNational`). The
  situation of own nationals who return after exercising free movement is not modelled.
* Art. 1 and recital 1: a family member is a relative within Art. 2(2) of Directive 2004/38 of
  such a worker (`FamilyMembers.isFamilyMember`); Art. 3(2) relatives of that Directive are not
  beneficiaries.
* Art. 2: the correspondence between the eight matters and the articles of Regulation 492/2011
  (`Matter.regArticles`) is our reading: (a) Arts. 1 to 4 and 6, (b), (c) and (e) Art. 7, (d)
  Art. 8, (f) Art. 9, (g) Art. 10, (h) Art. 5.
* Art. 3(1): whether prior recourse to other authorities is required, and whether it has been
  completed, are inputs; a complaint outside the matters of Art. 2 is `matter := none`.
* Art. 3(5): the national time limit is a number of calendar days from the start date given
  (national law decides both); whether it makes the exercise of the rights virtually impossible
  or excessively difficult is a Boolean input.
* Art. 3(6): modelled as written, for Union workers only (family members are not named there).
* Art. 4(5): tasks are "allocated to more than one body" when at least two bodies hold at least
  one competence of Art. 4(2).
* Art. 6(2): "more than one official language" means at least two distinct languages; the
  Your Europe and EURES sentence ("should") is not part of compliance.
* Arts. 4, 5, 6 and 7(3): qualitative duties (proper functioning, dialogue, clarity of the
  information, reasons for a reduction of protection) are Boolean inputs.
-/

namespace EuLaw.Social.WorkersFreeMovement

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-- The worker type of Regulation 492/2011 (Art. 1 of the Directive refers to its Arts. 1
    to 10). -/
abbrev Worker := EuLaw.Social.FreeMovementWorkers.Worker

/-! ## Art. 2: scope -/

/-- Art. 2(1): the matters to which the Directive applies, points (a) to (h). -/
inductive Matter where
  /-- Art. 2(1)(a): access to employment. -/
  | accessToEmployment
  /-- Art. 2(1)(b): conditions of employment and work (remuneration, dismissal, health and
      safety at work, reinstatement or re-employment). -/
  | conditionsOfEmployment
  /-- Art. 2(1)(c): access to social and tax advantages. -/
  | socialAndTaxAdvantages
  /-- Art. 2(1)(d): trade union membership and eligibility for workers' representative
      bodies. -/
  | tradeUnions
  /-- Art. 2(1)(e): access to training. -/
  | training
  /-- Art. 2(1)(f): access to housing. -/
  | housing
  /-- Art. 2(1)(g): access to education, apprenticeship and vocational training for the
      children of Union workers. -/
  | childrenEducation
  /-- Art. 2(1)(h): assistance afforded by the employment offices. -/
  | employmentOffices
  deriving DecidableEq, Repr

/-- Art. 2(1): the eight matters. -/
def allMatters : List Matter :=
  [.accessToEmployment, .conditionsOfEmployment, .socialAndTaxAdvantages, .tradeUnions,
    .training, .housing, .childrenEducation, .employmentOffices]

/-- Art. 2(1) and (2): the articles of Regulation 492/2011 dealing with each matter (our
    reading, see Assumptions). -/
def Matter.regArticles : Matter → List Nat
  | .accessToEmployment => [1, 2, 3, 4, 6]
  | .conditionsOfEmployment => [7]
  | .socialAndTaxAdvantages => [7]
  | .tradeUnions => [8]
  | .training => [7]
  | .housing => [9]
  | .childrenEducation => [10]
  | .employmentOffices => [5]

/-- Art. 2(2): every matter lies within Arts. 1 to 10 of Regulation 492/2011. -/
theorem regArticles_within_1_to_10 :
    allMatters.all (fun m => m.regArticles.all (fun a => 1 ≤ a && a ≤ 10)) = true := by decide

/-- Art. 2(2): the scope is identical to that of the Regulation: each of Arts. 1 to 10 of
    Regulation 492/2011 belongs to at least one matter of Art. 2(1). -/
theorem every_regArticle_has_matter :
    (List.range 10).all (fun i => allMatters.any (fun m => m.regArticles.contains (i + 1)))
      = true := by decide

/-- Art. 2(1)(b), (c) and (e): the matter of each domain of Art. 7 of Regulation 492/2011
    (`FreeMovementWorkers.Domain`). -/
def Matter.ofDomain : EuLaw.Social.FreeMovementWorkers.Domain → Matter
  | .remuneration | .dismissal | .reinstatement | .otherConditions => .conditionsOfEmployment
  | .socialAdvantage | .taxAdvantage => .socialAndTaxAdvantages
  | .vocationalTraining => .training

/-- Art. 2(1): every domain of Art. 7 of Regulation 492/2011 maps to a matter dealt with by that
    Art. 7. -/
theorem ofDomain_art7 (d : EuLaw.Social.FreeMovementWorkers.Domain) :
    (Matter.ofDomain d).regArticles = [7] := by
  cases d <;> rfl

/-! ## Art. 1: persons concerned -/

/-- Art. 1: a person who may invoke the Directive, or not. -/
inductive Person where
  /-- Art. 1: a Union citizen working, or seeking work, in the host State of `w`. -/
  | unionWorker (w : Worker)
  /-- Art. 1 and recital 1: a relative `r` of the worker `w`. -/
  | relative (w : Worker) (r : EuLaw.Citizenship.FamilyMembers.Person)
  /-- Anybody else (for example a national of the host State who never moved). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1: the person is a Union worker (Assumptions: a national of another Member State). -/
def Person.isUnionWorker : Person → Bool
  | .unionWorker w => w.isOtherMemberStateNational
  | _ => false

/-- Art. 1 and recital 1: "Union workers and members of their family", family members within
    Art. 2(2) of Directive 2004/38. -/
def Person.isBeneficiary : Person → Bool
  | .unionWorker w => w.isOtherMemberStateNational
  | .relative w r => w.isOtherMemberStateNational && EuLaw.Citizenship.FamilyMembers.isFamilyMember r
  | .other => false

/-- Art. 1: a Union worker is a beneficiary. -/
theorem unionWorker_beneficiary (p : Person) (h : p.isUnionWorker = true) :
    p.isBeneficiary = true := by
  cases p <;> simp_all [Person.isUnionWorker, Person.isBeneficiary]

/-- Art. 1: a third-country national worker, and his relatives, are outside the Directive. -/
theorem thirdCountry_not_beneficiary (s : MemberState)
    (r : EuLaw.Citizenship.FamilyMembers.Person) :
    (Person.unionWorker ⟨.thirdCountry, s⟩).isBeneficiary = false ∧
      (Person.relative ⟨.thirdCountry, s⟩ r).isBeneficiary = false := by
  simp [Person.isBeneficiary, EuLaw.Social.FreeMovementWorkers.Worker.isOtherMemberStateNational]

/-- Art. 1 and recital 1, as read in Depesme (C-401/15 to C-403/15, ruling) and C-802/18
    (para. 199): a child of the worker's spouse whom the worker supports is a family member,
    whatever its age. -/
theorem depesme_supported_stepchild (w : Worker) (hw : w.isOtherMemberStateNational = true)
    (age : Nat) :
    (Person.relative w { relation := .partnerDescendant, age := age, dependent := true }).isBeneficiary
      = true := by
  simp [Person.isBeneficiary, EuLaw.Citizenship.FamilyMembers.isFamilyMember,
    EuLaw.Citizenship.FamilyMembers.partnerQualifies, hw]

/-- Art. 1 and recital 1: a sibling of the worker is not a family member (Art. 2(2) of
    Directive 2004/38), so not a beneficiary, even if dependent. -/
theorem sibling_not_beneficiary (w : Worker) :
    (Person.relative w { relation := .otherRelative, dependent := true }).isBeneficiary
      = false := by
  simp [Person.isBeneficiary, EuLaw.Citizenship.FamilyMembers.isFamilyMember]

/-! ## Art. 3: defence of rights -/

/-- Art. 3(1): the two kinds of grievance. -/
inductive Grievance where
  /-- Art. 3(1): unjustified restrictions and obstacles to the right to free movement. -/
  | restriction
  /-- Art. 3(1): failure to apply the principle of equal treatment. -/
  | unequalTreatment
  deriving DecidableEq, Repr

/-- Art. 3(1): a complaint by a person. -/
structure Complaint where
  /-- The complainant. -/
  person : Person
  /-- The matter of Art. 2(1); `none` if outside the scope (Art. 2(2)). -/
  matter : Option Matter
  /-- The grievance alleged. -/
  grievance : Grievance
  /-- The employment or other relationship in which it occurred has ended. -/
  relationshipEnded : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(5): a national time limit for enforcement, with its effectiveness assessment. -/
structure TimeLimit where
  /-- Length in calendar days from the start date fixed by national law. -/
  days : Nat
  /-- The limit renders the exercise of the rights virtually impossible or excessively
      difficult (an assessment, input). -/
  excessivelyDifficult : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(5), second sentence: the national time limit is compatible with the Directive. -/
def TimeLimit.compatible (t : TimeLimit) : Bool := !t.excessivelyDifficult

/-- Art. 3(5), first sentence: the last day of the national time limit. -/
def TimeLimit.lastDay (t : TimeLimit) (start : Date) : Date := start.addDays t.days

/-- Art. 3(5), first sentence: the action is brought within the national time limit. -/
def TimeLimit.inTime (t : TimeLimit) (start filed : Date) : Bool :=
  decide (filed ≤ t.lastDay start)

/-- Art. 3(1): national rules on prior recourse to other competent authorities. -/
structure PriorRecourse where
  /-- The Member State requires recourse to another authority or conciliation first. -/
  required : Bool := false
  /-- That recourse has been completed. -/
  completed : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1) and (5): a judicial procedure is available to the complainant: a beneficiary, on
    a matter within Art. 2, after any required prior recourse and within the national time
    limit. The end of the relationship is irrelevant. -/
def judicialProcedureAvailable (c : Complaint) (pr : PriorRecourse) (t : TimeLimit)
    (start filed : Date) : Bool :=
  c.person.isBeneficiary && c.matter.isSome && (!pr.required || pr.completed) &&
    t.inTime start filed

/-- Art. 3(1): "even after the relationship ... has ended". -/
theorem relationship_end_irrelevant (c : Complaint) (pr : PriorRecourse) (t : TimeLimit)
    (s f : Date) (b : Bool) :
    judicialProcedureAvailable { c with relationshipEnded := b } pr t s f =
      judicialProcedureAvailable c pr t s f := rfl

/-- Art. 3(1): both grievances open the same procedure. -/
theorem grievance_irrelevant (c : Complaint) (pr : PriorRecourse) (t : TimeLimit) (s f : Date)
    (g : Grievance) :
    judicialProcedureAvailable { c with grievance := g } pr t s f =
      judicialProcedureAvailable c pr t s f := rfl

/-- Art. 3(1): a person who is not a beneficiary cannot rely on the Directive. -/
theorem not_beneficiary_no_procedure (c : Complaint) (h : c.person.isBeneficiary = false)
    (pr : PriorRecourse) (t : TimeLimit) (s f : Date) :
    judicialProcedureAvailable c pr t s f = false := by
  simp [judicialProcedureAvailable, h]

/-- Art. 3(5): a longer national time limit never shortens the time to act (helper for
    Art. 3(5)). -/
theorem inTime_mono {t t' : TimeLimit} (h : t.days ≤ t'.days) (s f : Date)
    (hin : t.inTime s f = true) : t'.inTime s f = true := by
  unfold TimeLimit.inTime TimeLimit.lastDay at *
  exact decide_eq_true (Nat.le_trans (of_decide_eq_true hin) (Date.addDays_mono s h))

/-- Art. 3(5): a later filing date is never more in time (helper for Art. 3(5)). -/
theorem inTime_antitone (t : TimeLimit) (s : Date) {f f' : Date} (h : f ≤ f')
    (hin : t.inTime s f' = true) : t.inTime s f = true := by
  unfold TimeLimit.inTime at *
  exact decide_eq_true (Nat.le_trans h (of_decide_eq_true hin))

/-- Art. 3(2): an association's role in the procedure. -/
inductive Role where
  /-- Acting on behalf of the Union worker or family member. -/
  | onBehalf
  /-- Acting in support of the Union worker or family member. -/
  | inSupport
  deriving DecidableEq, Repr

/-- Art. 3(2): an association, organisation (including the social partners) or other legal entity
    with a legitimate interest under national criteria may engage, with the approval of the
    person concerned, on behalf of or in support of that person. -/
def art3_2Standing (legitimateInterest approval : Bool) (_role : Role) : Bool :=
  legitimateInterest && approval

/-- Arts. 3(2) and 3(3): the entity may act, either under Art. 3(2) or under a collective right of
    action under national law or practice, which Art. 3(3) leaves untouched. -/
def entityMayAct (legitimateInterest approval nationalCollectiveRight : Bool) (role : Role) :
    Bool :=
  art3_2Standing legitimateInterest approval role || nationalCollectiveRight

/-- Art. 3(2): without the approval of the person concerned, the Directive gives no standing. -/
theorem no_standing_without_approval (i : Bool) (r : Role) : art3_2Standing i false r = false := by
  simp [art3_2Standing]

/-- Art. 3(3): a national collective right of action survives the lack of approval
    (counterexample to "approval is always needed"). -/
theorem collective_right_preserved (r : Role) : entityMayAct true false true r = true := rfl

/-- Art. 3(6): adverse treatment of a Union worker as a reaction to a complaint or proceedings is
    prohibited (same test as `EqualTreatment.victimisation`, Art. 11 of Directive 2000/78). -/
def victimisationProhibited (p : Person) (adverse reactionToComplaint : Bool) : Bool :=
  p.isUnionWorker && EuLaw.Social.EqualTreatment.victimisation adverse reactionToComplaint

/-- Art. 3(6): the text protects Union workers; a family member is not named (see the doubt in
    Assumptions). -/
theorem art3_6_text_workers_only (w : Worker) (r : EuLaw.Citizenship.FamilyMembers.Person) :
    victimisationProhibited (.relative w r) true true = false := rfl

/-- Art. 3: a national system of remedies. -/
structure Remedies where
  /-- Art. 3(1): judicial procedures available to all Union workers and family members. -/
  judicialProcedures : Bool
  /-- Art. 3(1): also after the relationship has ended. -/
  afterRelationshipEnded : Bool
  /-- Art. 3(2): entities with a legitimate interest may engage with the person's approval. -/
  associationStanding : Bool
  /-- Art. 3(5): the national time limit. -/
  timeLimit : TimeLimit
  /-- Art. 3(6): protection against victimisation. -/
  victimisationProtection : Bool
  deriving DecidableEq, Repr

/-- Art. 3: the system of remedies complies. -/
def Remedies.compliant (r : Remedies) : Bool :=
  r.judicialProcedures && r.afterRelationshipEnded && r.associationStanding &&
    r.timeLimit.compatible && r.victimisationProtection

/-- Art. 3(5): an excessively difficult time limit makes the system non-compliant, whatever its
    length. -/
theorem excessive_limit_fails (r : Remedies) (h : r.timeLimit.excessivelyDifficult = true) :
    r.compliant = false := by
  simp [Remedies.compliant, TimeLimit.compatible, h]

/-! ## Art. 4: bodies -/

/-- Art. 4(2), first subparagraph: the competences of the bodies, points (a) to (e). -/
inductive Competence where
  /-- Art. 4(2)(a): independent legal or other assistance. -/
  | assistance
  /-- Art. 4(2)(b): contact point vis-a-vis contact points in other Member States. -/
  | contactPoint
  /-- Art. 4(2)(c): independent surveys and analyses. -/
  | surveys
  /-- Art. 4(2)(d): independent reports and recommendations. -/
  | reports
  /-- Art. 4(2)(e): publishing information on the application of the rules. -/
  | information
  deriving DecidableEq, Repr

/-- Art. 4(2): the five competences. -/
def allCompetences : List Competence :=
  [.assistance, .contactPoint, .surveys, .reports, .information]

/-- Art. 4(1): a body (possibly part of an existing body with similar objectives). -/
structure Body where
  /-- The competences of Art. 4(2) it holds. -/
  competences : List Competence
  /-- Art. 4(1): it forms part of an existing national body (allowed). -/
  partOfExistingBody : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4: the bodies designated by a Member State and the related arrangements. -/
structure Bodies where
  /-- Art. 4(1): the bodies designated. -/
  bodies : List Body
  /-- Art. 4(1): necessary arrangements for their proper functioning. -/
  properFunctioning : Bool
  /-- Art. 4(3): contact points communicated to the Commission. -/
  contactPointsCommunicated : Bool
  /-- Art. 4(4): aware of and cooperating with Your Europe, SOLVIT, EURES, EEN and PSCs. -/
  unionServices : Bool
  /-- Art. 4(5): the tasks are adequately coordinated. -/
  coordinated : Bool := false
  /-- Art. 7(2): competences extended to all Union citizens exercising free movement. -/
  extendedToAllCitizens : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(2): some body holds the competence. -/
def Bodies.covers (s : Bodies) (c : Competence) : Bool :=
  s.bodies.any (fun b => b.competences.contains c)

/-- Art. 4(5): the tasks are allocated to more than one body. -/
def Bodies.tasksSplit (s : Bodies) : Bool :=
  decide (2 ≤ (s.bodies.filter (fun b => !b.competences.isEmpty)).length)

/-- Art. 4: the bodies comply: all five competences, proper functioning, contact points
    communicated, cooperation with Union services, and coordination if the tasks are split. -/
def Bodies.compliant (s : Bodies) : Bool :=
  allCompetences.all s.covers && s.properFunctioning && s.contactPointsCommunicated &&
    s.unionServices && (!s.tasksSplit || s.coordinated)

/-- Art. 4(1): a compliant Member State has designated at least one body. -/
theorem compliant_has_body (s : Bodies) (h : s.compliant = true) : s.bodies ≠ [] := by
  intro hb
  simp [Bodies.compliant, allCompetences, Bodies.covers, hb] at h

/-- Art. 4(2): coverage only grows when a body is added (helper for Art. 4(2)). -/
theorem covers_cons (s : Bodies) (b : Body) (c : Competence) (h : s.covers c = true) :
    ({ s with bodies := b :: s.bodies }).covers c = true := by
  simp only [Bodies.covers, List.any_cons] at *
  rw [h, Bool.or_true]

/-- Art. 7(2): extending the bodies' competences to all Union citizens never affects compliance
    with Art. 4 (it is a more favourable option, Art. 7(1)). -/
theorem extension_neutral (s : Bodies) (b : Bool) :
    ({ s with extendedToAllCitizens := b }).compliant = s.compliant := rfl

/-- Art. 4(1) and Art. 7(2): the bodies may handle the case of a beneficiary; the case of another
    Union citizen exercising free movement (or a family member) only if the competences were
    extended. -/
def bodiesMayHandle (s : Bodies) (beneficiary movingCitizen : Bool) : Bool :=
  beneficiary || (s.extendedToAllCitizens && movingCitizen)

/-- Art. 4(2), second subparagraph: the fee for assistance in legal proceedings (cents): free of
    charge for persons who lack sufficient resources; otherwise as national law provides. -/
def assistanceFee (inLegalProceedings lacksResources : Bool) (nationalFee : Nat) : Nat :=
  if inLegalProceedings && lacksResources then 0 else nationalFee

/-- Art. 4(2), second subparagraph: never more than the national fee. -/
theorem assistanceFee_le (p l : Bool) (n : Nat) : assistanceFee p l n ≤ n := by
  unfold assistanceFee
  split <;> omega

/-- Art. 4(2), second subparagraph: free for a person without sufficient resources in legal
    proceedings. -/
theorem assistanceFee_free (n : Nat) : assistanceFee true true n = 0 := rfl

/-- Art. 4(2), second subparagraph: the free-of-charge rule is limited to legal proceedings
    (counterexample to "assistance is always free for persons without resources"). -/
theorem assistanceFee_outside_proceedings : assistanceFee false true 5000 = 5000 := rfl

/-! ## Arts. 5 and 6: dialogue and information -/

/-- Art. 6(2): the information on the rights of workers. -/
structure Information where
  /-- The official languages of the institutions in which it is provided. -/
  languages : List EuLaw.Institutions.OfficialJournal.Language
  /-- Clear. -/
  clear : Bool
  /-- Free of charge. -/
  freeOfCharge : Bool
  /-- Easily accessible. -/
  easilyAccessible : Bool
  /-- Comprehensive. -/
  comprehensive : Bool
  /-- Up to date. -/
  upToDate : Bool
  /-- Also accessible through Your Europe and EURES ("should": not a condition). -/
  viaYourEuropeEures : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(2): the number of distinct languages. -/
def Information.languageCount (i : Information) : Nat := i.languages.eraseDups.length

/-- Art. 6(2): the information complies: more than one official language and the five
    qualities. -/
def Information.compliant (i : Information) : Bool :=
  decide (2 ≤ i.languageCount) && i.clear && i.freeOfCharge && i.easilyAccessible &&
    i.comprehensive && i.upToDate

/-- Art. 6(2), second sentence: Your Europe and EURES availability is recommended, not required. -/
theorem yourEurope_not_required (i : Information) (b : Bool) :
    ({ i with viaYourEuropeEures := b }).compliant = i.compliant := rfl

/-- Art. 6(2): information that is not free of charge never complies. -/
theorem paid_information_fails (i : Information) (h : i.freeOfCharge = false) :
    i.compliant = false := by
  simp [Information.compliant, h]

/-- Arts. 3 to 8: the national measures taken under the Directive. -/
structure NationalMeasures where
  /-- Art. 3. -/
  remedies : Remedies
  /-- Art. 4. -/
  bodies : Bodies
  /-- Art. 5: dialogue with the social partners and NGOs promoted. -/
  dialogue : Bool
  /-- Art. 6(1): provisions brought to the attention of the persons concerned. -/
  dissemination : Bool
  /-- Art. 6(2). -/
  information : Information
  deriving DecidableEq, Repr

/-- Arts. 3 to 6: the national measures comply with the Directive. -/
def NationalMeasures.compliant (m : NationalMeasures) : Bool :=
  m.remedies.compliant && m.bodies.compliant && m.dialogue && m.dissemination &&
    m.information.compliant

/-! ## Art. 7: minimum requirements -/

/-- Art. 7(3): the date of the laws in force from which a Member State may depart. -/
def nonRegressionDate : Date := ⟨2014, 5, 20⟩

/-- Art. 7(3): a reduction of the level of protection is permitted only if the implementation of
    the Directive is not its ground, it responds to a change in the situation, and the Directive
    is complied with. -/
def reductionPermitted (groundIsImplementation respondsToChange directiveComplied : Bool) :
    Bool :=
  !groundIsImplementation && respondsToChange && directiveComplied

/-- Art. 7(3): implementation is never a sufficient ground. -/
theorem implementation_never_ground (r c : Bool) : reductionPermitted true r c = false := rfl

/-! ## Arts. 8 to 10: dates -/

/-- Art. 10: publication in the Official Journal, OJ L 128, 30.4.2014. -/
def publicationDate : Date := ⟨2014, 4, 30⟩

/-- Art. 10: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publicationDate none

/-- Art. 10: the Directive entered into force on 20 May 2014. -/
theorem entryIntoForce_20_May_2014 : entryIntoForceDate = ⟨2014, 5, 20⟩ := by decide

/-- Art. 7(3) and Art. 10: the non-regression date is the date of entry into force. -/
theorem nonRegression_is_entryIntoForce : nonRegressionDate = entryIntoForceDate := by decide

/-- Art. 8(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2016, 5, 21⟩

/-- Art. 9: deadline for the Commission's report. -/
def reportDeadline : Date := ⟨2018, 11, 21⟩

/-- Arts. 8 to 10: entry into force, transposition and report follow each other. -/
theorem dates_in_order :
    entryIntoForceDate < transpositionDeadline ∧ transpositionDeadline < reportDeadline := by
  decide

/-- Art. 8: a Member State's transposition. -/
structure Transposition where
  /-- Art. 8(1): the date on which the national measures entered into force, if any. -/
  inForce : Option Date
  /-- Art. 8(1): the text communicated to the Commission. -/
  communicated : Bool
  /-- Art. 8(1), second subparagraph: reference to the Directive. -/
  reference : Bool
  /-- Art. 8(2): main provisions adopted in the field communicated. -/
  mainProvisionsCommunicated : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1): the measures were in force by 21 May 2016 (inclusive). -/
def Transposition.timely (t : Transposition) : Bool :=
  match t.inForce with
  | some d => decide (d ≤ transpositionDeadline)
  | none => false

/-- Art. 8: the transposition complies. -/
def Transposition.compliant (t : Transposition) : Bool :=
  t.timely && t.communicated && t.reference && t.mainProvisionsCommunicated

/-- Art. 8(1): on a given date, the Member State is in breach of the duty to transpose: the
    deadline has passed and no measure is in force on that date. -/
def Transposition.inBreachOn (t : Transposition) (asOf : Date) : Bool :=
  decide (transpositionDeadline < asOf) &&
    match t.inForce with
    | some d => !decide (d ≤ asOf)
    | none => true

/-- Art. 8(1): no breach can exist on or before the deadline. -/
theorem no_breach_before_deadline (t : Transposition) (d : Date) (h : d ≤ transpositionDeadline) :
    t.inBreachOn d = false := by
  have : ¬ (transpositionDeadline < d) := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h' h)
  simp [Transposition.inBreachOn, this]

/-- Art. 8(1): a timely transposition is never in breach afterwards. -/
theorem timely_never_in_breach (t : Transposition) (h : t.timely = true) (d : Date) :
    t.inBreachOn d = false := by
  unfold Transposition.timely at h
  unfold Transposition.inBreachOn
  cases hi : t.inForce with
  | none => simp [hi] at h
  | some e =>
    simp only [hi, decide_eq_true_eq] at h
    by_cases hd : transpositionDeadline < d
    · have : e ≤ d := Nat.le_of_lt (Nat.lt_of_le_of_lt h hd)
      simp [this]
    · simp [hd]

/-! ## Non-vacuity -/

/-- A Member State whose measures comply with Arts. 3 to 6 (witness that the conditions can be
    met together). -/
def exampleMeasures : NationalMeasures where
  remedies := ⟨true, true, true, ⟨365, false⟩, true⟩
  bodies := ⟨[⟨allCompetences, true⟩], true, true, true, false, false⟩
  dialogue := true
  dissemination := true
  information := ⟨[.en, .fr], true, true, true, true, true, false⟩

/-- Arts. 3 to 6: the witness complies. -/
theorem exampleMeasures_compliant : exampleMeasures.compliant = true := by decide

/-- Art. 4(5): adding a second body without coordination breaks compliance (a counterexample to
    monotonicity in the bodies). -/
theorem second_body_needs_coordination :
    ({ exampleMeasures.bodies with
        bodies := ⟨[.surveys], false⟩ :: exampleMeasures.bodies.bodies }).compliant = false ∧
    ({ exampleMeasures.bodies with
        bodies := ⟨[.surveys], false⟩ :: exampleMeasures.bodies.bodies,
        coordinated := true }).compliant = true := by
  decide

/-- Art. 11 of 32014L0054: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art11Addressees : List String := ["Member States"]

end EuLaw.Social.WorkersFreeMovement

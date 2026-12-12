import EuLawLean.Time.Calendar
import EuLawLean.Social.EqualTreatment

/-!
# Directive 2004/113/EC: equal treatment of men and women in goods and services

Source: Council Directive 2004/113/EC of 13 December 2004 implementing the principle of equal
treatment between men and women in the access to and supply of goods and services, OJ L 373,
21.12.2004, p. 37, ELI <http://data.europa.eu/eli/dir/2004/113/oj>, CELEX 32004L0113.
Version used: the consolidated text 02004L0113-20260619, retrieved from CELLAR on 11 December
2026 (<http://publications.europa.eu/resource/celex/02004L0113-20260619>). Its only amendment
(M1) is Council Directive (EU) 2024/1499 of 7 May 2024 on standards for equality bodies, OJ L,
2024/1499, 29.5.2024, whose text was read on CELLAR in this run: its Art. 23 deletes Chapter III
of this Directive (Art. 12, bodies for the promotion of equal treatment) and construes
references to those bodies as references to the equality bodies of its Art. 2(1); by its
Art. 25, Art. 23 applies from 19 June 2026. The original Art. 12 was read in the text as
published (CELEX 32004L0113). No later amendment is listed by CELLAR. Pending proposals were not
checked against their text; none is modelled.

Checked figures and rules:
* Art. 1: purpose, combating discrimination based on sex in access to and supply of goods and
  services.
* Art. 2: (a) direct discrimination: less favourable treatment on grounds of sex than another in
  a comparable situation; (b) indirect discrimination: an apparently neutral provision,
  criterion or practice puts persons of one sex at a particular disadvantage, unless objectively
  justified by a legitimate aim with appropriate and necessary means; (c) harassment: unwanted
  conduct related to sex with the purpose or effect of violating dignity and of creating an
  intimidating, hostile, degrading, humiliating or offensive environment; (d) sexual harassment:
  unwanted conduct of a sexual nature with the purpose or effect of violating dignity, "in
  particular" when creating such an environment.
* Art. 3(1): persons providing goods and services available to the public, public and private
  sectors, offered outside the area of private and family life. Art. 3(2): freedom to choose a
  contractual partner, as long as the choice is not based on sex. Art. 3(3): not the content of
  media and advertising, nor education. Art. 3(4): not employment and occupation; not
  self-employment insofar as covered by other Community acts.
* Art. 4(1): no direct discrimination, including less favourable treatment of women for reasons
  of pregnancy and maternity, and no indirect discrimination. Art. 4(2): without prejudice to
  more favourable provisions protecting women as regards pregnancy and maternity. Art. 4(3):
  harassment and sexual harassment are discrimination; rejection of or submission to them may
  not be the basis of a decision. Art. 4(4): instruction to discriminate is discrimination.
  Art. 4(5): differences in treatment are not precluded where the provision of the goods and
  services exclusively or primarily to members of one sex is justified by a legitimate aim and
  the means are appropriate and necessary (recital 16 gives examples of legitimate aims).
* Art. 5(1): in all new contracts concluded after 21 December 2007 at the latest, the use of sex
  as a factor in premiums and benefits for insurance and related financial services shall not
  result in differences in individuals' premiums and benefits. Art. 5(2): Member States may
  decide before 21 December 2007 to permit proportionate differences where sex is a determining
  factor in the assessment of risk based on relevant and accurate actuarial and statistical
  data; they inform the Commission, publish the data and review the decision five years after
  21 December 2007. Art. 5(3): in any event, costs related to pregnancy and maternity shall not
  result in differences; implementation may be deferred until two years after 21 December 2007
  at the latest.
* Art. 6: positive action. Art. 7: minimum requirements and non-regression.
* Art. 8(1): procedures available even after the relationship has ended; Art. 8(2): real and
  effective compensation, not restricted by a prior upper limit; Art. 8(3): associations with a
  legitimate interest, on behalf or in support of the complainant, with his or her approval.
* Art. 9(1): burden of proof shifts once facts are established from which discrimination may be
  presumed; Art. 9(2): more favourable rules allowed; Art. 9(3): not criminal procedures;
  Art. 9(4): also Art. 8(3) proceedings; Art. 9(5): optional where the court investigates the
  facts.
* Art. 10: victimisation. Art. 12 (until 18 June 2026): equality bodies with competence for
  (a) independent assistance to victims, (b) independent surveys and (c) independent reports and
  recommendations.
* Art. 14: penalties effective, proportionate and dissuasive, notified by 21 December 2007.
  Art. 16(1): Member State information by 21 December 2009 and every five years thereafter;
  Commission report by 21 December 2010. Art. 17(1): transposition by 21 December 2007.
  Art. 18: entry into force on the day of publication (21 December 2004).

Case law of the Court of Justice (operative parts read on CELLAR in this run):
* C-236/09 Association belge des Consommateurs Test-Achats (1 March 2011): Art. 5(2) is invalid
  with effect from 21 December 2012 (operative part), because it allowed the derogation from
  the unisex rule to persist without temporal limitation, contrary to Arts. 21 and 23 of the
  Charter (paras. 30 to 34).
* C-186/09 Commission v United Kingdom (4 February 2010) and C-326/09 Commission v Poland
  (17 March 2011): failure to adopt the measures necessary to comply with the Directive within
  the prescribed period (point 1 of each operative part).

## Model

A complaint (`Case`) combines the supply (`Supply`), the conduct (`Conduct`) and the defences
(`Defences`). Insurance pricing is modelled separately (`Contract`, `NationalLaw`), since Art. 5
is the specific rule for premiums and benefits. Shared notions are reused from
`EuLaw.Social.EqualTreatment` (Directive 2000/78/EC): the grounds (`Ground`), the three-step
justification test (`Test`), the kinds of proceedings and the burden-of-proof shift
(`Proceedings`, `burdenShifts`) and victimisation.

## Assumptions

* Comparability, less favourable treatment, particular disadvantage, the purpose or effect of
  conduct, legitimacy, appropriateness and necessity are inputs (facts found by the court).
* Art. 3(1): the three conditions (available to the public, outside private and family life,
  not excluded) are cumulative inputs. Art. 3(3) excludes the content of media and advertising,
  not the supply of media services as such; only "content" cases are entered as excluded.
* Recital 15: insurance and pensions are covered only if private, voluntary and separate from
  the employment relationship; other schemes are treated as matters of employment (Art. 3(4)).
* Art. 3(2): a choice of contractual partner on a basis other than sex is entered as a direct
  difference of treatment on another `Ground`, which is outside the Directive.
* Art. 4(1)(a): less favourable treatment of a woman for reasons of pregnancy or maternity is
  direct discrimination without a comparator, and no defence of the Directive excuses it.
* Art. 4(2) (more favourable protection of women for pregnancy and maternity), Art. 4(5)
  (single-sex provision) and Art. 6 (positive action) are taken to excuse a direct difference of
  treatment based on sex; Art. 6 and the objective justification of Art. 2(b) excuse an indirect
  one. Harassment, sexual harassment, decisions based on rejection of or submission to them and
  instructions to discriminate are never excused.
* Recital 16: the five example aims are entered as legitimate; any other aim is an input. The
  means must still be appropriate and necessary.
* Art. 5(1): the rule applies to contracts concluded strictly after 21 December 2007; the
  Directive imposes nothing on earlier contracts. A Member State may go further (Art. 7(1)); that
  is not modelled.
* Art. 5(2): a derogation counts only if decided before 21 December 2007 and backed by published
  data (recital 19: "as long as" the data are reliable, updated and public); the information of
  the Commission and the five-year review are duties, not conditions, and are not modelled.
  The per-contract conditions (sex a determining factor, relevant and accurate data,
  proportionate differences) are inputs.
* C-236/09: the derogation is unavailable for contracts concluded on or after 21 December 2012.
  The judgment does not address contracts concluded before that date; they keep the benefit of
  a valid derogation here. Whether later changes to such contracts make them "new contracts" is
  not modelled.
* Art. 5(3): the pregnancy rule applies to the same new contracts as Art. 5(1), from 21 December
  2007 or from the date chosen by a deferring Member State, capped at 21 December 2009.
* Art. 8(2): a prior upper limit is non-compliant when it is below the loss suffered.

Not modelled: Art. 7 (non-regression), Art. 8(4) (national time limits), Art. 9(2) (more
favourable rules of evidence), Art. 11 (dialogue), Art. 13 (compliance of laws and contracts),
Art. 15 (dissemination), Art. 17(2) and Art. 19; the standards of Directive 2024/1499.
-/

namespace EuLaw.Social.GenderGoodsServices

open EuLaw.Time
open EuLaw.Social.EqualTreatment (Ground Test Proceedings)

/-! ## Art. 3: scope -/

/-- Art. 3(1), (3) and (4): the kind of goods, services or matter complained of. -/
inductive Kind where
  /-- Art. 3(1): goods and services in general, including housing. -/
  | general
  /-- Art. 5 and recital 15: insurance and related financial services; covered only if
      private, voluntary and separate from the employment relationship. -/
  | insurance (separateFromEmployment : Bool)
  /-- Art. 3(3): the content of media and advertising. -/
  | mediaAdvertisingContent
  /-- Art. 3(3): education, public or private (recital 13). -/
  | education
  /-- Art. 3(4), first sentence: employment and occupation. -/
  | employment
  /-- Art. 3(4), second sentence: self-employment, excluded insofar as covered by other acts. -/
  | selfEmployment (coveredByOtherAct : Bool)
  deriving DecidableEq, Repr

/-- Art. 3(3) and (4): the kinds excluded from the Directive. -/
def Kind.excluded : Kind → Bool
  | .general => false
  | .insurance separate => !separate
  | .mediaAdvertisingContent | .education | .employment => true
  | .selfEmployment covered => covered

/-- Art. 3(1): the supply complained of. -/
structure Supply where
  kind : Kind := .general
  /-- Art. 3(1): available to the public irrespective of the person concerned. -/
  availableToPublic : Bool := true
  /-- Art. 3(1): offered outside the area of private and family life and its transactions. -/
  outsidePrivateFamilyLife : Bool := true
  deriving DecidableEq, Repr

/-- Art. 3(1), (3) and (4): the supply is within the scope of the Directive. -/
def Supply.inScope (s : Supply) : Bool :=
  s.availableToPublic && s.outsidePrivateFamilyLife && !s.kind.excluded

/-! ## Arts. 2 and 4: conduct -/

/-- Art. 2 and Art. 4(1), (3) and (4): the conduct complained of. -/
inductive Conduct where
  /-- Art. 2(a): less favourable treatment, on the ground given, than another in a comparable
      situation. Only `Ground.sex` is covered (Art. 1; Art. 3(2) for the choice of partner). -/
  | direct (ground : Ground) (comparable lessFavourable : Bool)
  /-- Art. 4(1)(a): less favourable treatment of a woman for reasons of pregnancy and
      maternity. -/
  | pregnancyMaternity (lessFavourableToWoman : Bool)
  /-- Art. 2(b): an apparently neutral provision, criterion or practice puts persons of one
      sex at a particular disadvantage compared with persons of the other sex. -/
  | indirect (particularDisadvantage : Bool)
  /-- Art. 2(c): unwanted conduct related to sex, with the purpose or effect of violating
      dignity and of creating an intimidating, hostile, degrading, humiliating or offensive
      environment. -/
  | harassment (unwanted relatedToSex violatesDignity hostileEnvironment : Bool)
  /-- Art. 2(d): unwanted physical, verbal or non-verbal conduct of a sexual nature, with the
      purpose or effect of violating dignity; the environment is an example, not a condition. -/
  | sexualHarassment (unwanted sexualNature violatesDignity : Bool)
  /-- Art. 4(3), second sentence: a decision affecting a person based on his or her rejection
      of, or submission to, harassment or sexual harassment. -/
  | decisionOnRejectionOrSubmission (decisionBased : Bool)
  /-- Art. 4(4): an instruction to discriminate directly or indirectly on grounds of sex. -/
  | instruction (toDiscriminate : Bool)
  deriving DecidableEq, Repr

/-- Recital 16 to Art. 4(5): the aims that may justify a single-sex provision. -/
inductive Aim where
  /-- Protection of victims of sex-related violence (single-sex shelters). -/
  | victimProtection
  /-- Privacy and decency (accommodation in a part of the provider's home). -/
  | privacyDecency
  /-- Promotion of gender equality or of the interests of men or women (single-sex voluntary
      bodies). -/
  | genderEqualityPromotion
  /-- Freedom of association (membership of single-sex private clubs). -/
  | freedomOfAssociation
  /-- Organisation of sporting activities (single-sex sports events). -/
  | sport
  /-- Any other aim; whether it is legitimate is found by the court. -/
  | other (legitimate : Bool)
  deriving DecidableEq, Repr

/-- Art. 4(5) with recital 16: whether the aim is legitimate. -/
def Aim.legitimate : Aim → Bool
  | .other l => l
  | _ => true

/-- Art. 4(5): the provision of goods and services exclusively or primarily to members of one
    sex, with its aim and means. -/
structure SingleSexProvision where
  aim : Aim
  /-- The means of achieving the aim are appropriate. -/
  appropriate : Bool
  /-- The means of achieving the aim are necessary. -/
  necessary : Bool
  deriving DecidableEq, Repr

/-- Art. 4(5): the three-step test of `EqualTreatment.Test` applied to the provision. -/
def SingleSexProvision.test (p : SingleSexProvision) : Test :=
  ⟨p.aim.legitimate, p.appropriate, p.necessary⟩

/-- Arts. 2(b), 4(2), 4(5) and 6: defences put forward by the provider. -/
structure Defences where
  /-- Art. 2(b): objective justification of the apparently neutral provision. -/
  objective : Test := Test.none
  /-- Art. 4(5): a single-sex provision. -/
  singleSex : Option SingleSexProvision := none
  /-- Art. 6: a specific measure to prevent or compensate for disadvantages linked to sex. -/
  positiveAction : Bool := false
  /-- Art. 4(2): a more favourable provision protecting women as regards pregnancy and
      maternity. -/
  pregnancyProtection : Bool := false
  deriving Repr

/-- Arts. 2 to 4: a complaint under Directive 2004/113/EC. -/
structure Case where
  supply : Supply := {}
  conduct : Conduct
  defences : Defences := {}
  deriving Repr

/-- Art. 4(5): the single-sex provision is justified. -/
def Case.singleSexJustified (c : Case) : Bool :=
  (c.defences.singleSex.map (·.test.holds)).getD false

/-- Arts. 4(2), 4(5) and 6: a direct difference of treatment based on sex is excused. -/
def Case.directExcused (c : Case) : Bool :=
  c.singleSexJustified || c.defences.positiveAction || c.defences.pregnancyProtection

/-- Art. 2(b) and Art. 6: an indirect difference of treatment is excused. -/
def Case.indirectExcused (c : Case) : Bool :=
  c.defences.objective.holds || c.defences.positiveAction

/-- Arts. 2, 3 and 4: the conduct is discrimination prohibited by the Directive. -/
def Case.discrimination (c : Case) : Bool :=
  c.supply.inScope &&
    match c.conduct with
    | .direct g comparable lessFavourable =>
      g == .sex && comparable && lessFavourable && !c.directExcused
    | .pregnancyMaternity lessFavourable => lessFavourable
    | .indirect disadvantage => disadvantage && !c.indirectExcused
    | .harassment unwanted related dignity environment =>
      unwanted && related && dignity && environment
    | .sexualHarassment unwanted sexual dignity => unwanted && sexual && dignity
    | .decisionOnRejectionOrSubmission based => based
    | .instruction toDiscriminate => toDiscriminate

/-! ## Art. 5: actuarial factors -/

/-- Art. 5(1) and Art. 17(1): the date after which new contracts must be unisex. -/
def art5Date : Date := ⟨2007, 12, 21⟩

/-- C-236/09 Test-Achats, operative part: Art. 5(2) is invalid with effect from this date. -/
def testAchatsDate : Date := ⟨2012, 12, 21⟩

/-- Art. 5(2), third sentence: the review "five years after 21 December 2007". -/
def art5_2Review : Date := ⟨2012, 12, 21⟩

/-- Art. 5(3), second subparagraph: the latest date to which the pregnancy rule may be
    deferred, two years after 21 December 2007. -/
def art5_3LatestDeferral : Date := ⟨2009, 12, 21⟩

/-- Art. 5(2): a Member State's decision to permit proportionate differences. -/
structure Derogation where
  /-- Date of the decision; it must precede 21 December 2007. -/
  decided : Date
  /-- Accurate relevant data are compiled, published and regularly updated (recital 19). -/
  dataPublished : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): the decision was taken in time and is backed by published data. -/
def Derogation.valid (d : Derogation) : Bool :=
  decide (d.decided < art5Date) && d.dataPublished

/-- The Member State's choices under Art. 5(2) and the second subparagraph of Art. 5(3). -/
structure NationalLaw where
  /-- Art. 5(2): the derogation, if any. -/
  derogation : Option Derogation := none
  /-- Art. 5(3), second subparagraph: the date to which the pregnancy rule is deferred. -/
  pregnancyDeferral : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 5: an insurance or related financial services contract. -/
structure Contract where
  /-- Date of conclusion. -/
  concluded : Date
  /-- Art. 5(1): sex is used as a factor in the calculation of premiums or benefits. -/
  sexUsed : Bool
  /-- Art. 5(1): that use results in differences in individuals' premiums or benefits. -/
  sexDifference : Bool
  /-- Art. 5(2): sex is a determining factor in the assessment of risk. -/
  determiningFactor : Bool := false
  /-- Art. 5(2): based on relevant and accurate actuarial and statistical data. -/
  accurateData : Bool := false
  /-- Art. 5(2): the differences are proportionate. -/
  proportionate : Bool := false
  /-- Art. 5(3): costs related to pregnancy and maternity result in differences. -/
  pregnancyCostsDifference : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(1): the contract is a new contract concluded after 21 December 2007. -/
def unisexRequired (c : Contract) : Bool := decide (art5Date < c.concluded)

/-- Art. 5(2) as limited by C-236/09: the derogation covers the contract. -/
def derogationAvailable (law : NationalLaw) (c : Contract) : Bool :=
  (law.derogation.map (·.valid)).getD false && decide (c.concluded < testAchatsDate) &&
    c.determiningFactor && c.accurateData && c.proportionate

/-- Art. 5(1) and (2): a sex-based difference in the contract is lawful. -/
def sexDifferenceLawful (law : NationalLaw) (c : Contract) : Bool :=
  !unisexRequired c || derogationAvailable law c

/-- Art. 5(3), second subparagraph: the date after which the pregnancy rule applies; a deferral
    beyond 21 December 2009 is capped at that date. -/
def pregnancyRuleStart (law : NationalLaw) : Date :=
  match law.pregnancyDeferral with
  | none => art5Date
  | some d => if d ≤ art5_3LatestDeferral then d else art5_3LatestDeferral

/-- Art. 5(3): the pregnancy rule applies to the contract. -/
def pregnancyRuleApplies (law : NationalLaw) (c : Contract) : Bool :=
  decide (pregnancyRuleStart law < c.concluded)

/-- Art. 5: the contract complies with the actuarial rules. -/
def Contract.compliant (law : NationalLaw) (c : Contract) : Bool :=
  (!(c.sexUsed && c.sexDifference) || sexDifferenceLawful law c) &&
    (!c.pregnancyCostsDifference || !pregnancyRuleApplies law c)

/-! ## Arts. 8 to 10: remedies -/

/-- Art. 8(1): procedures are available to a person who considers himself or herself wronged,
    even after the relationship has ended (the second input does not matter). -/
def procedureAvailable (considersWronged _relationshipEnded : Bool) : Bool := considersWronged

/-- Art. 8(2): compensation in cents; a prior upper limit may not restrict compensation of the
    loss. -/
def compensationCompliant (lossCents : Nat) (priorCap : Option Nat) : Bool :=
  match priorCap with
  | none => true
  | some cap => decide (lossCents ≤ cap)

/-- Art. 8(3) and Art. 9(4): who brings the proceedings. -/
inductive Claimant where
  /-- Art. 8(1): the person who considers himself or herself wronged. -/
  | person
  /-- Art. 8(3): an association with a legitimate interest under national criteria, acting
      with the complainant's approval. -/
  | association (legitimateInterest approval : Bool)
  deriving DecidableEq, Repr

/-- Art. 8(3): the claimant may engage in the proceedings. -/
def Claimant.mayAct : Claimant → Bool
  | .person => true
  | .association interest approval => interest && approval

/-- Art. 9(1), (3), (4) and (5): the burden of proof shifts to the respondent, reusing
    `EqualTreatment.burdenShifts` (same structure as Art. 10 of Directive 2000/78). -/
def burdenShifts (cl : Claimant) (p : Proceedings) (inquisitorialShift primaFacie : Bool) :
    Bool :=
  cl.mayAct && EuLaw.Social.EqualTreatment.burdenShifts p inquisitorialShift primaFacie

/-- Art. 9(1): with the burden shifted, the respondent is liable unless it proves that there was
    no breach; otherwise the claimant must prove the breach. -/
def respondentLiable (cl : Claimant) (p : Proceedings)
    (inquisitorialShift primaFacie respondentProvesNoBreach claimantProvesBreach : Bool) : Bool :=
  cl.mayAct &&
    if burdenShifts cl p inquisitorialShift primaFacie then !respondentProvesNoBreach
    else claimantProvesBreach

/-- Art. 10: adverse treatment or consequence as a reaction to a complaint or legal proceedings
    (reusing `EqualTreatment.victimisation`). -/
def victimisation (adverse reactionToComplaint : Bool) : Bool :=
  EuLaw.Social.EqualTreatment.victimisation adverse reactionToComplaint

/-! ## Art. 12 (deleted) and Directive 2024/1499: equality bodies -/

/-- Art. 12(2) (deleted from 19 June 2026): competencies of the body for the promotion of equal
    treatment. -/
structure Art12Competencies where
  /-- Art. 12(2)(a): independent assistance to victims in pursuing their complaints. -/
  assistVictims : Bool
  /-- Art. 12(2)(b): independent surveys concerning discrimination. -/
  surveys : Bool
  /-- Art. 12(2)(c): independent reports and recommendations. -/
  reports : Bool
  deriving DecidableEq, Repr

/-- Art. 12(2): the body has all the required competencies. -/
def Art12Competencies.compliant (b : Art12Competencies) : Bool :=
  b.assistVictims && b.surveys && b.reports

/-- Art. 12 and Art. 23 of Directive 2024/1499: the rules governing the equality body. -/
inductive EqualityBodyRegime where
  /-- Art. 12 of Directive 2004/113/EC, until 18 June 2026. -/
  | art12
  /-- Directive (EU) 2024/1499 (its Art. 2(1) equality bodies), from 19 June 2026. -/
  | dir2024_1499
  deriving DecidableEq, Repr

/-- Art. 25 of Directive 2024/1499: its Art. 23, deleting Art. 12, applies from 19 June 2026. -/
def art12DeletionDate : Date := ⟨2026, 6, 19⟩

/-- Art. 12 and Art. 23 of Directive 2024/1499: the regime applicable on a date. -/
def equalityBodyRegime (d : Date) : EqualityBodyRegime :=
  if art12DeletionDate ≤ d then .dir2024_1499 else .art12

/-! ## Arts. 14 and 16 to 18: penalties and dates -/

/-- Art. 14: penalties, which may include compensation to the victim. -/
structure Penalties where
  effective : Bool
  proportionate : Bool
  dissuasive : Bool
  deriving DecidableEq, Repr

/-- Art. 14: the penalties are effective, proportionate and dissuasive. -/
def Penalties.adequate (p : Penalties) : Bool := p.effective && p.proportionate && p.dissuasive

/-- Art. 18: entry into force on the day of publication, OJ L 373 of 21 December 2004. -/
def entryIntoForce : Date := ⟨2004, 12, 21⟩

/-- Art. 17(1): transposition deadline, also the Art. 14 date for notifying penalties. Missed by
    the United Kingdom (C-186/09) and Poland (C-326/09). -/
def transpositionDeadline : Date := ⟨2007, 12, 21⟩

/-- Art. 16(1): Member State information due on 21 December 2009 and every five years
    thereafter; `n` counts the reports from 0. -/
def memberStateReport (n : Nat) : Date := ⟨2009 + 5 * n, 12, 21⟩

/-- Art. 16(1), second subparagraph: the Commission's summary report. -/
def commissionReport : Date := ⟨2010, 12, 21⟩

/-! ## Theorems: scope and conduct -/

/-- Art. 3(3): the content of media and advertising is outside the Directive. -/
theorem media_content_excluded (c : Case) (h : c.supply.kind = .mediaAdvertisingContent) :
    c.discrimination = false := by
  simp [Case.discrimination, Supply.inScope, h, Kind.excluded]

/-- Art. 3(3): education is outside the Directive. -/
theorem education_excluded (c : Case) (h : c.supply.kind = .education) :
    c.discrimination = false := by
  simp [Case.discrimination, Supply.inScope, h, Kind.excluded]

/-- Art. 3(4): employment and occupation are outside the Directive. -/
theorem employment_excluded (c : Case) (h : c.supply.kind = .employment) :
    c.discrimination = false := by
  simp [Case.discrimination, Supply.inScope, h, Kind.excluded]

/-- Art. 3(1): a transaction within private and family life is outside the Directive. -/
theorem private_life_excluded (c : Case) (h : c.supply.outsidePrivateFamilyLife = false) :
    c.discrimination = false := by
  simp [Case.discrimination, Supply.inScope, h]

/-- Art. 3(2): a choice of contractual partner (or any direct difference) on a ground other than
    sex is never discrimination under the Directive. -/
theorem other_ground_not_discrimination (c : Case) (g : Ground) (hg : g ≠ .sex)
    (comparable lessFavourable : Bool) (h : c.conduct = .direct g comparable lessFavourable) :
    c.discrimination = false := by
  have : (g == Ground.sex) = false := by simpa using hg
  simp [Case.discrimination, h, this]

/-- Art. 4(1)(a): less favourable treatment of a woman for pregnancy or maternity in scope is
    discrimination, whatever the defences. -/
theorem pregnancy_never_excused (c : Case) (hs : c.supply.inScope = true)
    (h : c.conduct = .pregnancyMaternity true) : c.discrimination = true := by
  simp [Case.discrimination, hs, h]

/-- Arts. 2(c) and 4(3): harassment in scope is discrimination, whatever the defences; neither
    Art. 4(5) nor Art. 6 can justify it. -/
theorem harassment_unjustifiable (c : Case) (hs : c.supply.inScope = true)
    (h : c.conduct = .harassment true true true true) : c.discrimination = true := by
  simp [Case.discrimination, hs, h]

/-- Art. 2(c): harassment requires a hostile environment. -/
theorem harassment_needs_environment (c : Case) (u r d : Bool)
    (h : c.conduct = .harassment u r d false) : c.discrimination = false := by
  simp [Case.discrimination, h]

/-- Art. 2(d): sexual harassment does not require a hostile environment (counterexample to
    reading Art. 2(d) like Art. 2(c)). -/
theorem sexual_harassment_without_environment :
    ({ conduct := .sexualHarassment true true true } : Case).discrimination = true := by
  decide

/-- Art. 4(5): a single-sex provision with a legitimate aim but means that are not necessary
    does not excuse a direct difference of treatment. -/
theorem single_sex_needs_necessity (a : Aim) :
    ({ conduct := .direct .sex true true,
       defences := { singleSex := some ⟨a, true, false⟩ } } : Case).discrimination = true := by
  cases a <;> try rfl
  rename_i l; cases l <;> rfl

/-- Art. 4(5) with recital 16: a single-sex shelter for victims of sex-related violence, with
    appropriate and necessary means, is not discrimination (non-vacuity of Art. 4(5)). -/
theorem shelter_justified :
    ({ conduct := .direct .sex true true,
       defences := { singleSex := some ⟨.victimProtection, true, true⟩ } } : Case).discrimination
      = false := by
  decide

/-- Art. 2(b): an objectively justified neutral criterion is not discrimination. -/
theorem indirect_justified (c : Case) (h : c.conduct = .indirect true)
    (hj : c.defences.objective.holds = true) : c.discrimination = false := by
  simp [Case.discrimination, Case.indirectExcused, h, hj]

/-! ## Theorems: actuarial factors (Art. 5 and C-236/09) -/

/-- Helper for Art. 5: 21 December 2007 precedes 21 December 2012. -/
theorem art5Date_lt_testAchats : art5Date.toDays < testAchatsDate.toDays := by decide

/-- Art. 5(2), third sentence, and C-236/09: the review date coincides with the date from which
    Art. 5(2) is invalid. -/
theorem review_eq_testAchats : art5_2Review = testAchatsDate := rfl

/-- Art. 5(1) and C-236/09: for every new contract concluded on or after 21 December 2012, under
    any national law, compliance means that the use of sex as an actuarial factor results in no
    difference in premiums or benefits. -/
theorem no_sex_factor_after_testAchats (law : NationalLaw) (c : Contract)
    (hd : testAchatsDate ≤ c.concluded) (h : c.compliant law = true) :
    ¬ (c.sexUsed = true ∧ c.sexDifference = true) := by
  intro ⟨hs, hdiff⟩
  have hle : testAchatsDate.toDays ≤ c.concluded.toDays := hd
  have h0 := art5Date_lt_testAchats
  have h1 : decide (art5Date < c.concluded) = true := by
    apply decide_eq_true
    show art5Date.toDays < c.concluded.toDays
    omega
  have h2 : decide (c.concluded < testAchatsDate) = false := by
    apply decide_eq_false
    show ¬ c.concluded.toDays < testAchatsDate.toDays
    omega
  simp [Contract.compliant, sexDifferenceLawful, unisexRequired, derogationAvailable, hs, hdiff,
    h1, h2] at h

/-- Art. 5(2) before C-236/09 (non-vacuity): with a derogation decided in 2007, a proportionate
    sex-based difference in a contract concluded in 2010 complied. -/
theorem derogation_before_2012 :
    Contract.compliant { derogation := some ⟨⟨2007, 6, 1⟩, true⟩ }
      { concluded := ⟨2010, 3, 1⟩, sexUsed := true, sexDifference := true,
        determiningFactor := true, accurateData := true, proportionate := true } = true := by
  decide

/-- C-236/09 (counterexample to persistence of Art. 5(2)): the same contract concluded in 2013
    no longer complies. -/
theorem derogation_after_2012 :
    Contract.compliant { derogation := some ⟨⟨2007, 6, 1⟩, true⟩ }
      { concluded := ⟨2013, 3, 1⟩, sexUsed := true, sexDifference := true,
        determiningFactor := true, accurateData := true, proportionate := true } = false := by
  decide

/-- Art. 5(2): a derogation decided on or after 21 December 2007 never covers a contract. -/
theorem late_derogation_void (law : NationalLaw) (d : Derogation) (c : Contract)
    (hl : law.derogation = some d) (hd : art5Date ≤ d.decided) :
    derogationAvailable law c = false := by
  have hd' : art5Date.toDays ≤ d.decided.toDays := hd
  have : decide (d.decided < art5Date) = false := by
    apply decide_eq_false
    show ¬ d.decided.toDays < art5Date.toDays
    omega
  simp [derogationAvailable, hl, Derogation.valid, this]

/-- Art. 5(1): contracts concluded on or before 21 December 2007 are not touched by the
    Directive's unisex rule. -/
theorem old_contracts_untouched (law : NationalLaw) (c : Contract)
    (hd : c.concluded ≤ art5Date) : sexDifferenceLawful law c = true := by
  have hd' : c.concluded.toDays ≤ art5Date.toDays := hd
  have : decide (art5Date < c.concluded) = false := by
    apply decide_eq_false
    show ¬ art5Date.toDays < c.concluded.toDays
    omega
  simp [sexDifferenceLawful, unisexRequired, this]

/-- Art. 5(1) and (2) with C-236/09: the lawfulness of a sex-based difference only shrinks over
    time; if it is lawful for a contract concluded later, it is lawful for the same contract
    concluded earlier. -/
theorem sexDifferenceLawful_antitone (law : NationalLaw) (c : Contract) (d : Date)
    (hle : d ≤ c.concluded) (h : sexDifferenceLawful law c = true) :
    sexDifferenceLawful law { c with concluded := d } = true := by
  have hle' : d.toDays ≤ c.concluded.toDays := hle
  simp only [sexDifferenceLawful, unisexRequired, derogationAvailable, Bool.or_eq_true,
    Bool.not_eq_true', Bool.and_eq_true, decide_eq_true_eq, decide_eq_false_iff_not] at h ⊢
  by_cases hd : art5Date < d
  · right
    rcases h with h | h
    · exact absurd (Nat.lt_of_lt_of_le hd hle') h
    · refine ⟨⟨⟨⟨h.1.1.1.1, ?_⟩, h.1.1.2⟩, h.1.2⟩, h.2⟩
      have : c.concluded.toDays < testAchatsDate.toDays := h.1.1.1.2
      show d.toDays < testAchatsDate.toDays
      omega
  · left; exact hd

/-- Art. 5(3), second subparagraph: the pregnancy rule never starts after 21 December 2009. -/
theorem pregnancyRuleStart_le (law : NationalLaw) :
    pregnancyRuleStart law ≤ art5_3LatestDeferral := by
  unfold pregnancyRuleStart
  split
  · decide
  · split
    · assumption
    · show art5_3LatestDeferral.toDays ≤ art5_3LatestDeferral.toDays
      exact Nat.le_refl _

/-- Art. 5(3) "in any event": after 21 December 2009, a pregnancy cost difference makes a
    contract non-compliant, even under a valid Art. 5(2) derogation. -/
theorem pregnancy_costs_in_any_event (law : NationalLaw) (c : Contract)
    (hd : art5_3LatestDeferral < c.concluded) (hp : c.pregnancyCostsDifference = true) :
    c.compliant law = false := by
  have h1 : (pregnancyRuleStart law).toDays ≤ art5_3LatestDeferral.toDays :=
    pregnancyRuleStart_le law
  have hd' : art5_3LatestDeferral.toDays < c.concluded.toDays := hd
  have : decide (pregnancyRuleStart law < c.concluded) = true := by
    apply decide_eq_true
    show (pregnancyRuleStart law).toDays < c.concluded.toDays
    omega
  simp [Contract.compliant, pregnancyRuleApplies, hp, this]

/-! ## Theorems: remedies, equality bodies and dates -/

/-- Art. 9(3): the burden of proof never shifts in criminal procedures. -/
theorem no_shift_criminal (cl : Claimant) (s pf : Bool) :
    burdenShifts cl .criminal s pf = false := by
  cases cl <;> simp [burdenShifts, EuLaw.Social.EqualTreatment.burdenShifts]

/-- Art. 9(4) with Art. 8(3): an association acting with the complainant's approval benefits
    from the shift in civil proceedings once facts are established. -/
theorem association_shift :
    burdenShifts (.association true true) .civil false true = true := by decide

/-- Art. 8(3): an association acting without the complainant's approval may not engage. -/
theorem association_needs_approval (i : Bool) :
    (Claimant.association i false).mayAct = false := by
  cases i <;> rfl

/-- Art. 8(2): a prior upper limit below the loss is not compliant. -/
theorem cap_below_loss (loss cap : Nat) (h : cap < loss) :
    compensationCompliant loss (some cap) = false := by
  simp [compensationCompliant]; omega

/-- Art. 12 and Directive 2024/1499: once Art. 12 is deleted, it never governs again. -/
theorem equalityBody_after_deletion (d : Date) (h : art12DeletionDate ≤ d) :
    equalityBodyRegime d = .dir2024_1499 := by
  simp [equalityBodyRegime, h]

/-- Art. 18 and Art. 17(1): entry into force precedes the transposition deadline, which precedes
    the date from which Art. 5(2) is invalid. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < testAchatsDate ∧
      transpositionDeadline < memberStateReport 0 ∧ memberStateReport 0 < commissionReport := by
  decide

/-- Art. 19 of 32004L0113: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art19Addressees : List String := ["Member States"]

end EuLaw.Social.GenderGoodsServices

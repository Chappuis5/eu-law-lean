import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Equal treatment in employment: Directive 2000/78/EC and Directive (EU) 2023/970

## Legal status at 10 December 2026

* Council Directive 2000/78/EC of 27 November 2000 establishing a general framework for equal
  treatment in employment and occupation, OJ L 303, 2.12.2000, p. 16,
  <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32000L0078>, text retrieved from
  CELLAR on 10 December 2026. It has never been amended. Transposition was due by 2 December 2003
  (Art. 18, with up to three more years for age and disability). The proposal for a horizontal
  equal treatment directive outside employment, COM(2008) 426, was announced for withdrawal in
  the Commission work programme 2025 (11 February 2025), then maintained by the Commission in
  July 2025; it is still blocked in the Council (unanimity, Art. 19 TFEU). It would not amend
  2000/78 and is not modelled.
* Directive (EU) 2023/970 of 10 May 2023 to strengthen the application of the principle of equal
  pay for equal work or work of equal value between men and women through pay transparency and
  enforcement mechanisms, OJ L 132, 17.5.2023, p. 21,
  <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32023L0970>, text retrieved from
  CELLAR on 10 December 2026, unamended. Transposition deadline 7 June 2026 (Art. 34(1)). The
  Commission rejected calls (BusinessEurope, March 2026; Sweden, March 2026) for a
  "stop-the-clock" or an omnibus amendment, and stated on 22 May 2026 that it did not envisage
  one. Several Member States (for example the Netherlands, Austria, Finland) have transposed late.

## Directive 2000/78/EC, as modelled

* Art. 1 and Art. 3: grounds (religion or belief, disability, age, sexual orientation) and
  material scope (access to employment, vocational training, employment conditions including
  dismissal and pay, membership of organisations); Art. 3(2) excludes nationality, Art. 3(3)
  state social security payments, Art. 3(4) allows excluding the armed forces for disability and
  age.
* Art. 2(2)(a) direct discrimination; Art. 2(2)(b) indirect discrimination, unless (i)
  objectively justified by a legitimate aim with appropriate and necessary means, or (ii) for
  disability, national law requires appropriate Art. 5 measures to eliminate the disadvantage
  (individual applications below, Nobel Plastiques and Bervidi); Art. 2(3)
  harassment; Art. 2(4) instruction to discriminate; Art. 2(5) national measures necessary for
  public security, public order, health or the rights of others (Prigge, C-447/09).
* Art. 4(1) genuine and determining occupational requirement (legitimate objective,
  proportionate); Art. 4(2) occupational requirements of ethos-based organisations, as
  interpreted in Egenberger (C-414/16, 17 April 2018) and IR v JQ (C-68/17, 11 September 2018).
* Art. 5 reasonable accommodation, with the concept of disability of HK Danmark (C-335/11 and
  C-337/11, 11 April 2013). Nobel Plastiques, C-397/18, 11 September 2019, paras. 59 to 75:
  adequacy of measures before an individual disability-related selection dismissal.
  Bervidi, C-38/24, 11 September 2025, paras. 66, 75 to 80: indirect discrimination by
  association and accommodation of a parent assisting their child with a disability.
  Judgments checked against CELLAR: <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62018CJ0397>
  and <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62024CJ0038>.
* Art. 6(1) justification of differences of treatment on grounds of age (Mangold, C-144/04;
  Palacios de la Villa, C-411/05; Age Concern England, C-388/07).
* Art. 10 burden of proof, Art. 11 victimisation.

## Directive (EU) 2023/970, as modelled

* Art. 3(1)(b) to (f): pay level (gross annual and hourly pay), gender pay gap (difference of
  average pay levels as a percentage of the male average), median gender pay gap, quartile pay
  bands.
* Art. 9(1) to (5): reporting by headcount band, verified against the text: 250 or more workers
  by 7 June 2027 and every year thereafter; 150 to 249 by 7 June 2027 and every three years
  thereafter; 100 to 149 by 7 June 2031 and every three years thereafter; each report relates
  to the previous calendar year; fewer than 100: voluntary, unless national law requires it.
* Art. 10(1): joint pay assessment when (a) the reporting shows a difference in average pay
  level of at least 5 % in any category of workers, (b) not justified on objective,
  gender-neutral criteria, and (c) not remedied within six months of the date of submission of
  the pay reporting.
* Art. 5(2) pay history ban, Art. 6(2) exemption of employers with fewer than 50 workers from
  the pay progression criteria, Art. 7(4) two-month period to answer an information request,
  Art. 18(2) shift of the burden of proof when transparency obligations were not complied with,
  Art. 21(1) limitation periods of at least three years.

## Arithmetic and rounding

Pay is in euro cents (natural numbers). Gaps are compared exactly by cross-multiplication: the
female mean `Sf / nf` against the male mean `Sm / nm` is the ratio `Sf * nm` to `Sm * nf`, so
no rounding enters the 5 % test. Reported gaps are in basis points (hundredths of a percent),
rounded towards zero; theorem `fivePercent_iff_bp` shows this rounding never changes the 5 %
test. Medians are computed doubled (`2 * median`), so even counts need no rounding either.

## Assumptions

* Facts that need evaluation (comparability, particular disadvantage, legitimacy of an aim,
  proportionality, existence of a disability) are inputs.
* Art. 4(1) and Art. 6(1) are options for Member States; they are taken to have been used, as
  all Member States have done.
* Art. 4(2) requires national law in force on 2 December 2000 or codifying practice existing at
  that date: the input `grandfathered`.
* Pay transparency: every worker is reported as female or male (the Directive speaks of female
  and male workers only); a category with workers of one sex only shows no difference.
* The difference of Art. 10(1)(a) counts in either direction (women paid more or less).
* Headcount: the Directive leaves the counting method to national law; the headcount is an
  input, taken at the reporting date, and the three-year cycles are anchored on 2027 and 2031
  whatever the employer's history.
* Art. 10(1)(c) and Art. 7(4): the periods are computed with Regulation 1182/71 (months period,
  extended to the next working day), as national transposition usually does; the six months run
  from the date of submission of the report.

Not modelled: Art. 7 positive action and Art. 15 (Northern Ireland) of 2000/78; Arts. 16 to 30
(remedies, compensation, penalties) and Art. 9(1)(e) of 2023/970 beyond a simple proportion.
-/

namespace EuLaw.Social.EqualTreatment

open EuLaw.Time

/-! ## Directive 2000/78/EC: scope -/

/-- Grounds of discrimination. Only the first four are covered by Directive 2000/78/EC. -/
inductive Ground where
  | religionOrBelief | disability | age | sexualOrientation
  /-- Covered by Directive 2006/54/EC and Art. 157 TFEU. -/
  | sex
  /-- Covered by Directive 2000/43/EC. -/
  | racialOrEthnicOrigin
  /-- Excluded by Art. 3(2); see Art. 45 TFEU and Regulation 492/2011. -/
  | nationality
  deriving DecidableEq, Repr

/-- Art. 1: the grounds of Directive 2000/78/EC. -/
def Ground.covered : Ground → Bool
  | .religionOrBelief | .disability | .age | .sexualOrientation => true
  | _ => false

/-- Art. 3(1) fields, plus state social security payments (Art. 3(3)). -/
inductive Field where
  /-- Art. 3(1)(a): access to employment, self-employment and occupation, promotion. -/
  | access
  /-- Art. 3(1)(b): vocational guidance and training. -/
  | vocationalTraining
  /-- Art. 3(1)(c): employment and working conditions, including dismissals and pay. -/
  | conditions
  /-- Art. 3(1)(d): membership of workers' or employers' organisations. -/
  | membership
  /-- Art. 3(3): payments by state schemes, excluded. -/
  | stateSocialSecurity
  deriving DecidableEq, Repr

/-- Art. 3: the Directive applies to the ground and field; `armedForces` with
    `armedForcesExcluded` is the Art. 3(4) exclusion for disability and age. -/
def inScope (g : Ground) (f : Field) (armedForces armedForcesExcluded : Bool) : Bool :=
  g.covered && f != .stateSocialSecurity &&
    !(armedForces && armedForcesExcluded && (g == .disability || g == .age))

/-! ## Justification tests -/

/-- The three-step test common to Art. 2(2)(b)(i), Art. 4(1) and Art. 6(1): a legitimate aim,
    means appropriate to it, and means not going beyond what is necessary. -/
structure Test where
  legitimateAim : Bool
  appropriate : Bool
  necessary : Bool
  deriving DecidableEq, Repr

/-- The test is met. -/
def Test.holds (t : Test) : Bool := t.legitimateAim && t.appropriate && t.necessary

/-- No justification put forward. -/
def Test.none : Test := ⟨false, false, false⟩

/-- Art. 4(1): a genuine and determining occupational requirement, by reason of the nature of
    the activity or its context, with a legitimate objective and proportionate. Prigge
    (C-447/09): an age limit of 60 for airline pilots pursues air safety but is
    disproportionate where national and international rules set 65. -/
structure OccupationalRequirement where
  genuineAndDetermining : Bool
  legitimateObjective : Bool
  proportionate : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1) is met. -/
def OccupationalRequirement.holds (r : OccupationalRequirement) : Bool :=
  r.genuineAndDetermining && r.legitimateObjective && r.proportionate

/-- Art. 4(2) as interpreted in Egenberger (C-414/16): the organisation's ethos is based on
    religion or belief; the national rule is grandfathered (in force on 2 December 2000 or
    codifying practice of that date); the requirement is genuine (professing the religion is
    necessary because of the importance of the activity for the ethos), legitimate (not
    pursuing an aim unrelated to the ethos), and justified, which requires an objectively
    verifiable direct link with the activity (para. 63) and proportionality (para. 68); the
    assessment is subject to effective judicial review (para. 59), so the organisation's own
    view is not decisive. IR v JQ (C-68/17): a loyalty requirement (no remarriage) for a head of
    department of a Catholic hospital was not genuine where the same posts were held by
    non-Catholic doctors. -/
structure EthosRequirement where
  ethosBasedOrganisation : Bool
  grandfathered : Bool
  genuine : Bool
  legitimate : Bool
  directLinkToActivity : Bool
  proportionate : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2) is met (ground aside). -/
def EthosRequirement.holds (e : EthosRequirement) : Bool :=
  e.ethosBasedOrganisation && e.grandfathered && e.genuine && e.legitimate &&
    e.directLinkToActivity && e.proportionate

/-- Art. 6(1) aims for age differences. Age Concern England (C-388/07, para. 46): the legitimate
    aims are social policy objectives of public interest, such as employment policy, the labour
    market or vocational training, distinct from purely individual reasons of the employer such
    as reducing costs or improving competitiveness. Palacios de la Villa (C-411/05): compulsory
    retirement in a collective agreement to share employment between generations is a legitimate
    labour-market aim. -/
inductive AgeAim where
  | employmentPolicy | labourMarket | vocationalTraining
  /-- Another social policy aim of public interest. -/
  | otherSocialPolicy
  /-- A purely individual reason of the employer (costs, competitiveness). -/
  | employerSpecific
  deriving DecidableEq, Repr

/-- Age Concern: only public-interest social policy aims can justify under Art. 6(1). -/
def AgeAim.legitimate : AgeAim → Bool
  | .employerSpecific => false
  | _ => true

/-- Art. 6(1): justification of a difference of treatment on grounds of age: legitimate aim,
    appropriate and necessary means. Mangold (C-144/04): unrestricted fixed-term contracts for
    workers over 52 went beyond what is necessary. -/
structure AgeJustification where
  aim : AgeAim
  appropriate : Bool
  necessary : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1) is met. -/
def AgeJustification.holds (a : AgeJustification) : Bool :=
  a.aim.legitimate && a.appropriate && a.necessary

/-! ## Directive 2000/78/EC: discrimination -/

/-- Arts. 2(2)(b) and 5, Bervidi (C-38/24, paras. 66, 80): the employee's own child and the
    assistance the employee provides. Childhood disability is a separate finding from an
    adult worker's long-term limitation in professional life. The Court did not define a
    general class of caregivers (paras. 81 to 86). -/
structure ChildCare where
  childHasDisability : Bool
  assistanceEnablesRequiredPrimaryCare : Bool
  deriving DecidableEq, Repr

/-- Bervidi, operative points 1 and 2: the assistance enables the child to receive the
    primary care required because of the child's disability. Parenthood alone is insufficient. -/
def ChildCare.qualifies (care : ChildCare) : Bool :=
  care.childHasDisability && care.assistanceEnablesRequiredPrimaryCare

/-- Art. 2(2)(b)(ii) and Art. 5, Nobel Plastiques (C-397/18, paras. 65 to 75): the national
    court determines whether adjustments actually made before dismissal amounted to
    reasonable accommodation, taking account of all evidence. -/
inductive DismissalAccommodation where
  | noneProvided | providedOnlyAfterDismissal | providedBeforeDismissal (appropriate : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(2)(b)(ii): distinguish a challenge to a general criterion from the two individual
    applications decided by the Court. The dismissal constructor concerns a worker found to
    have a disability and selected on productivity, multi-skilling and absenteeism where
    reasonable accommodation was in issue (Nobel Plastiques). It does not decide whether a
    worker can perform the essential functions of a post even with reasonable accommodation
    (recital 17, para. 74). In the parent case, the disadvantage input is the disadvantage
    to the employee because of the assistance they provide, after any adjustments actually made
    (Bervidi). The cases do not exhaust individual applications of the Directive. -/
inductive IndirectContext where
  | generalCriterion
  | disabledWorkerSelectionDismissal (measures : DismissalAccommodation)
  | parentAssistingChild (care : ChildCare)
  deriving DecidableEq, Repr

/-- The conduct complained of. -/
inductive Conduct where
  /-- Art. 2(2)(a): less favourable treatment than another in a comparable situation, on the
      ground. -/
  | direct (comparable lessFavourable : Bool)
  /-- Art. 2(2)(b): an apparently neutral provision, criterion or practice puts persons sharing
      the ground at a particular disadvantage, or disadvantages the parent by association
      in the circumstances established in Bervidi. -/
  | indirect (particularDisadvantage : Bool)
  /-- Art. 2(3): unwanted conduct related to the ground with the purpose or effect of violating
      dignity and of creating an intimidating, hostile, degrading, humiliating or offensive
      environment. -/
  | harassment (unwanted violatesDignity hostileEnvironment : Bool)
  /-- Art. 2(4): an instruction to discriminate. -/
  | instruction
  deriving DecidableEq, Repr

/-- Defences put forward by the respondent. -/
structure Defences where
  /-- Art. 2(2)(b)(i): objective justification of the provision, criterion or practice. -/
  objective : Test := Test.none
  /-- Art. 2(2)(b)(ii): the employer, person or organisation is required under national law
      to take appropriate Art. 5 measures to eliminate the disadvantage from this particular
      provision, criterion or practice. An abstract duty to accommodate does not suffice. -/
  accommodationDuty : Bool := false
  /-- Art. 4(1). -/
  occupational : Option OccupationalRequirement := none
  /-- Art. 4(2). -/
  ethos : Option EthosRequirement := none
  /-- Art. 6(1). -/
  age : Option AgeJustification := none
  /-- Art. 2(5): a measure laid down by national law necessary in a democratic society for
      public security, public order, the prevention of offences, health or the rights of
      others (interpreted strictly, Prigge para. 56). -/
  publicSecurityMeasure : Bool := false
  deriving Repr

/-- A complaint under Directive 2000/78/EC. -/
structure Case where
  ground : Ground
  field : Field := .conditions
  armedForces : Bool := false
  /-- Art. 3(4) used by the Member State. -/
  armedForcesExcluded : Bool := false
  conduct : Conduct
  defences : Defences := {}
  /-- Art. 2(2)(b): the assessment of indirect discrimination in this Directive.
      Specific disability contexts are local to the claim, not to the shared conduct type. -/
  indirectContext : IndirectContext := .generalCriterion
  deriving Repr

/-- Art. 4(2) applies: only for a difference of treatment based on religion or belief ("should
    not justify discrimination on another ground"). -/
def Case.ethosApplies (c : Case) : Bool :=
  c.ground == .religionOrBelief && (c.defences.ethos.map (·.holds)).getD false

/-- Art. 6(1) applies: only to age. -/
def Case.ageJustified (c : Case) : Bool :=
  c.ground == .age && (c.defences.age.map (·.holds)).getD false

/-- Art. 4(1) applies. -/
def Case.occupationalRequirement (c : Case) : Bool :=
  (c.defences.occupational.map (·.holds)).getD false

/-- Direct discrimination is excused only by Art. 4(1), Art. 4(2), Art. 6(1) or Art. 2(5). -/
def Case.directExcused (c : Case) : Bool :=
  c.occupationalRequirement || c.ethosApplies || c.ageJustified ||
    c.defences.publicSecurityMeasure

/-- Art. 2(2)(b)(i), (ii), (5): objective justification and the national public-interest
    measure remain separate. For a general provision, point (ii) asks whether national law
    obliges appropriate measures to eliminate its disadvantage. In the individual dismissal
    in Nobel Plastiques (paras. 69 to 75), the court must additionally find that reasonable
    accommodation was provided beforehand. For a parent under Bervidi, the obligation towards
    the employee cannot itself excuse the disadvantage caused by their child's care needs. -/
def Case.indirectExcused (c : Case) : Bool :=
  let accommodationDefence := match c.indirectContext with
    | .generalCriterion => c.defences.accommodationDuty
    | .disabledWorkerSelectionDismissal (.providedBeforeDismissal true) =>
      c.defences.accommodationDuty
    | _ => false
  c.defences.objective.holds || (c.ground == .disability && accommodationDefence) ||
    c.defences.publicSecurityMeasure

/-- Art. 2: whether the conduct is discrimination prohibited by Directive 2000/78/EC. -/
def Case.discrimination (c : Case) : Bool :=
  inScope c.ground c.field c.armedForces c.armedForcesExcluded &&
    match c.conduct with
    | .direct comparable lessFavourable => comparable && lessFavourable && !c.directExcused
    | .indirect disadvantage =>
      let applicable := match c.indirectContext with
        | .generalCriterion => true
        | .disabledWorkerSelectionDismissal _ => c.ground == .disability && c.field == .conditions
        | .parentAssistingChild care => c.ground == .disability && care.qualifies
      disadvantage && applicable && !c.indirectExcused
    | .harassment unwanted dignity environment => unwanted && dignity && environment
    | .instruction => true

/-! ## Directive 2000/78/EC: disability and reasonable accommodation (Art. 5) -/

/-- HK Danmark (C-335/11 and C-337/11, paras. 38 to 47), following the UN Convention on the
    Rights of Persons with Disabilities: a limitation resulting from long-term physical, mental
    or psychological impairments which, in interaction with various barriers, may hinder full
    and effective participation in professional life on an equal basis with other workers.
    The cause is irrelevant: a curable or incurable illness can qualify. Daouidi (C-395/15):
    long-term is assessed at the time of the act. -/
structure Impairment where
  longTerm : Bool
  mayHinderParticipation : Bool
  deriving DecidableEq, Repr

/-- The HK Danmark concept of disability. -/
def Impairment.disability (i : Impairment) : Bool := i.longTerm && i.mayHinderParticipation

/-- Art. 5: appropriate measures, where needed in a particular case, unless they impose a
    disproportionate burden; the burden is not disproportionate when sufficiently remedied by
    the Member State's disability policy. HK Danmark (paras. 55 and 64): a reduction in working
    hours can be such a measure. -/
structure Accommodation where
  needed : Bool
  disproportionateBurden : Bool
  remediedByPublicMeasures : Bool
  /-- An appropriate accommodation for the identified need was actually provided; this can be
      an effective alternative to the employee's requested adjustment (Bervidi, paras. 76 to 79). -/
  provided : Bool
  deriving DecidableEq, Repr

/-- Art. 5: the employer must accommodate. -/
def Accommodation.required (a : Accommodation) : Bool :=
  a.needed && (!a.disproportionateBurden || a.remediedByPublicMeasures)

/-- Art. 5: failure to provide necessary, reasonable accommodation for the employee's own
    disability or the care of their child within Bervidi (paras. 75 to 80). Whether measures
    are needed, appropriate and disproportionate in the individual case is for the court.
    The findings concern the need arising from the pleaded basis. -/
def accommodationBreach (i : Impairment) (a : Accommodation)
    (care : Option ChildCare := none) : Bool :=
  (i.disability || care.any ChildCare.qualifies) && a.required && !a.provided

/-! ## Directive 2000/78/EC: burden of proof (Art. 10) and victimisation (Art. 11) -/

/-- Kind of proceedings. -/
inductive Proceedings where
  | civil | administrative
  /-- Art. 10(3): Art. 10(1) does not apply. -/
  | criminal
  /-- Art. 10(5): proceedings where the court investigates the facts; Member States need not
      apply Art. 10(1). -/
  | inquisitorial
  deriving DecidableEq, Repr

/-- Art. 10(1): once the claimant establishes facts from which discrimination may be presumed,
    the respondent must prove there was no breach. `inquisitorialShift` is the Member State's
    choice under Art. 10(5). -/
def burdenShifts (p : Proceedings) (inquisitorialShift primaFacie : Bool) : Bool :=
  primaFacie &&
    match p with
    | .civil | .administrative => true
    | .criminal => false
    | .inquisitorial => inquisitorialShift

/-- Outcome: with the burden shifted, the respondent loses unless it proves no breach;
    otherwise the claimant must prove the discrimination. -/
def respondentLiable (p : Proceedings) (inquisitorialShift primaFacie respondentProvesNoBreach
    claimantProvesBreach : Bool) : Bool :=
  if burdenShifts p inquisitorialShift primaFacie then !respondentProvesNoBreach
  else claimantProvesBreach

/-- Art. 11: dismissal or other adverse treatment by the employer as a reaction to a complaint
    within the undertaking or to legal proceedings aimed at enforcing equal treatment. Whether
    the complaint succeeds is irrelevant. -/
def victimisation (adverseTreatment reactionToComplaint : Bool) : Bool :=
  adverseTreatment && reactionToComplaint

/-! ## Theorems: Directive 2000/78/EC -/

/-- Art. 3: a ground outside Art. 1 (sex, race, nationality) is never discrimination under this
    Directive, whatever the facts; other instruments apply. -/
theorem not_covered_no_discrimination (c : Case) (h : c.ground.covered = false) :
    c.discrimination = false := by
  simp [Case.discrimination, inScope, h]

/-- Art. 2(2)(b)(i): indirect discrimination is excluded when the provision, criterion or
    practice is objectively justified (legitimate aim, appropriate and necessary means). -/
theorem indirect_excluded_of_justified (c : Case) (d : Bool)
    (hc : c.conduct = .indirect d)
    (hj : c.defences.objective.holds = true) : c.discrimination = false := by
  simp [Case.discrimination, hc, Case.indirectExcused, hj]

/-- Art. 2(2)(b)(ii): the criterion-level exception requires a national obligation to take
    appropriate measures to eliminate this disadvantage. This theorem concerns the general
    criterion, independently of any later individual selection dismissal. -/
theorem indirect_disability_excluded_of_duty (c : Case) (d : Bool)
    (hc : c.conduct = .indirect d) (hg : c.ground = .disability)
    (hd : c.defences.accommodationDuty = true) (general : c.indirectContext = .generalCriterion) :
    c.discrimination = false := by
  simp [Case.discrimination, hc, Case.indirectExcused, hg, hd, general]

/-- Art. 2(2)(b)(ii), Nobel Plastiques, paras. 69 to 75: of the possible judicial findings in the
    selection dismissal, only appropriate measures provided beforehand support this defence. -/
theorem dismissal_accommodation_defence (c : Case) (m : DismissalAccommodation)
    (hc : c.indirectContext = .disabledWorkerSelectionDismissal m)
    (hg : c.ground = .disability) (duty : c.defences.accommodationDuty = true)
    (noObjective : c.defences.objective.holds = false)
    (noPublicMeasure : c.defences.publicSecurityMeasure = false) :
    c.indirectExcused = (m == .providedBeforeDismissal true) := by
  cases m with
  | providedBeforeDismissal appropriate =>
    cases appropriate <;> simp [Case.indirectExcused, hc, hg, duty, noObjective, noPublicMeasure]
  | _ => simp [Case.indirectExcused, hc, noObjective, noPublicMeasure]

/-- Arts. 1 and 2, Bervidi, operative point 1: a parent disadvantaged because they enable
    the child's necessary primary care can establish indirect discrimination without a personal
    disability. The mere existence of an accommodation duty cannot defeat that claim. -/
theorem indirect_parent_discrimination (c : Case) (care : ChildCare) (disadvantage : Bool)
    (hc : c.conduct = .indirect disadvantage) (context : c.indirectContext = .parentAssistingChild care)
    (hg : c.ground = .disability)
    (hs : inScope .disability c.field c.armedForces c.armedForcesExcluded = true)
    (noObjective : c.defences.objective.holds = false)
    (noPublicMeasure : c.defences.publicSecurityMeasure = false) :
    c.discrimination = (disadvantage && care.qualifies) := by
  simp [Case.discrimination, hs, hc, context, Case.indirectExcused, hg, noObjective, noPublicMeasure]

/-- Art. 5, Bervidi, operative point 2: where the parent's care meets the Court's conditions,
    their personal impairment finding is irrelevant to the obligation. -/
theorem accommodation_for_parent (i : Impairment) (a : Accommodation) (care : ChildCare)
    (h : care.qualifies = true) :
    accommodationBreach i a (some care) = (a.required && !a.provided) := by
  simp [accommodationBreach, Option.any, h]

/-- Direct discrimination is not excused by a general objective justification: a direct
    difference on grounds of sexual orientation remains discrimination even with a legitimate
    aim pursued by appropriate and necessary means, outside Arts. 2(5), 4 and 6 (contrast with
    `indirect_excluded_of_justified`). -/
theorem direct_not_excused_by_objective_justification :
    ∃ c : Case, c.defences.objective.holds = true ∧ c.discrimination = true :=
  ⟨{ ground := .sexualOrientation, conduct := .direct true true,
     defences := { objective := ⟨true, true, true⟩ } }, by decide, by decide⟩

/-- Art. 4(2) covers only religion or belief: an ethos-based organisation cannot rely on it for
    a difference based on sexual orientation, even if all Egenberger conditions are otherwise
    met. -/
theorem ethos_only_religion (c : Case) (h : c.ethosApplies = true) :
    c.ground = .religionOrBelief := by
  simp only [Case.ethosApplies, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1

/-- Art. 6(1) covers only age. -/
theorem ageJustified_only_age (c : Case) (h : c.ageJustified = true) : c.ground = .age := by
  simp only [Case.ageJustified, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1

/-- Age Concern: a purely employer-specific aim (cost reduction, competitiveness) never
    justifies age discrimination under Art. 6(1), however appropriate and necessary the means. -/
theorem employer_specific_aim_never_justifies (a : AgeJustification)
    (h : a.aim = .employerSpecific) : a.holds = false := by
  simp [AgeJustification.holds, h, AgeAim.legitimate]

/-- Harassment admits no justification: if its elements are made out within the scope of the
    Directive, no defence helps. -/
theorem harassment_unjustifiable (c : Case) (hc : c.conduct = .harassment true true true)
    (hs : inScope c.ground c.field c.armedForces c.armedForcesExcluded = true) :
    c.discrimination = true := by
  simp [Case.discrimination, hc, hs]

/-- Art. 3(4): where the Member State excludes the armed forces, age and disability claims of
    members of the armed forces fall outside the Directive. -/
theorem armed_forces_age_excluded (c : Case) (hg : c.ground = .age) (ha : c.armedForces = true)
    (hx : c.armedForcesExcluded = true) : c.discrimination = false := by
  simp [Case.discrimination, inScope, hg, ha, hx]

/-- Art. 5: when public measures sufficiently remedy the burden, accommodation is required
    whenever needed. -/
theorem accommodation_required_of_public_measures (a : Accommodation) (hn : a.needed = true)
    (hp : a.remediedByPublicMeasures = true) : a.required = true := by
  simp [Accommodation.required, hn, hp]

/-- Art. 10(1): without facts from which discrimination may be presumed, the burden stays on
    the claimant. -/
theorem no_shift_without_prima_facie (p : Proceedings) (s r cl : Bool) :
    respondentLiable p s false r cl = cl := by
  simp [respondentLiable, burdenShifts]

/-- Art. 10(1): in civil proceedings, once prima facie facts are established, the respondent
    who fails to prove there was no breach is liable, whatever the claimant proves. -/
theorem shift_civil (r cl : Bool) : respondentLiable .civil false true r cl = !r := by
  simp [respondentLiable, burdenShifts]

/-- Art. 10(3): the shift never applies in criminal proceedings. -/
theorem no_shift_criminal (s pf : Bool) : burdenShifts .criminal s pf = false := by
  cases pf <;> rfl

/-! ## Directive (EU) 2023/970: reporting obligations (Art. 9) -/

/-- Art. 9(2) to (5): reporting cadence by number of workers. -/
inductive Band where
  /-- 250 or more: yearly from 7 June 2027. -/
  | yearly
  /-- 150 to 249: every three years from 7 June 2027. -/
  | triennialFrom2027
  /-- 100 to 149: every three years from 7 June 2031. -/
  | triennialFrom2031
  /-- Fewer than 100: voluntary (Art. 9(5)), unless national law requires it. -/
  | voluntary
  deriving DecidableEq, Repr

/-- The band of an employer with `n` workers. -/
def band (n : Nat) : Band :=
  if 250 ≤ n then .yearly
  else if 150 ≤ n then .triennialFrom2027
  else if 100 ≤ n then .triennialFrom2031
  else .voluntary

/-- Subject to pay reporting under Art. 9 (relevant for Art. 10). -/
def subjectToReporting (n : Nat) : Bool := 100 ≤ n

/-- The year of the first report (7 June of that year), if any. -/
def firstReportYear (n : Nat) : Option Nat :=
  match band n with
  | .yearly | .triennialFrom2027 => some 2027
  | .triennialFrom2031 => some 2031
  | .voluntary => none

/-- Years between reports. -/
def reportInterval (n : Nat) : Option Nat :=
  match band n with
  | .yearly => some 1
  | .triennialFrom2027 | .triennialFrom2031 => some 3
  | .voluntary => none

/-- Whether a report is due by 7 June of `year`, for an employer with `n` workers at that time.
    The report relates to calendar year `year - 1`. -/
def reportDue (n year : Nat) : Bool :=
  match band n with
  | .yearly => 2027 ≤ year
  | .triennialFrom2027 => 2027 ≤ year && (year - 2027) % 3 == 0
  | .triennialFrom2031 => 2031 ≤ year && (year - 2031) % 3 == 0
  | .voluntary => false

/-- The deadline of a report due in `year`: 7 June. -/
def reportDeadline (year : Nat) : Date := ⟨year, 6, 7⟩

/-- Number of reports due from 2027 to `year` included, for a constant headcount `n`, in closed
    form (checked against `reportDue` in the tests). -/
def reportsBy (n year : Nat) : Nat :=
  if 250 ≤ n then (if 2027 ≤ year then year - 2026 else 0)
  else if 150 ≤ n then (if 2027 ≤ year then (year - 2027) / 3 + 1 else 0)
  else if 100 ≤ n then (if 2031 ≤ year then (year - 2031) / 3 + 1 else 0)
  else 0

/-- The same count, by enumeration of the years 2027 to `year`. -/
def reportsByEnum (n year : Nat) : Nat :=
  ((List.range (year + 1 - 2027)).filter (fun i => reportDue n (2027 + i))).length

/-- Being subject to reporting is monotone in headcount. -/
theorem subjectToReporting_mono {n n' : Nat} (h : n ≤ n')
    (hs : subjectToReporting n = true) : subjectToReporting n' = true := by
  simp only [subjectToReporting, decide_eq_true_eq] at *
  omega

/-- A larger employer reports at least as often: the number of reports due by any year is
    monotone in headcount. -/
theorem reportsBy_mono {n n' : Nat} (h : n ≤ n') (year : Nat) :
    reportsBy n year ≤ reportsBy n' year := by
  unfold reportsBy
  repeat' split
  all_goals omega

/-- A larger employer's first report is no later. -/
theorem firstReportYear_antitone {n n' : Nat} (h : n ≤ n') {y : Nat}
    (hy : firstReportYear n = some y) : ∃ y', firstReportYear n' = some y' ∧ y' ≤ y := by
  unfold firstReportYear band at *
  by_cases a : 250 ≤ n <;> by_cases b : 150 ≤ n <;> by_cases c : 100 ≤ n <;>
    by_cases a' : 250 ≤ n' <;> by_cases b' : 150 ≤ n' <;> by_cases c' : 100 ≤ n' <;>
    simp only [a, b, c, a', b', c', ↓reduceIte] at hy ⊢ <;>
    (try simp only [Option.some.injEq, reduceCtorEq] at hy) <;> (try subst hy) <;>
    first | omega | contradiction | exact ⟨_, rfl, by omega⟩

/-- A larger employer reports at intervals no longer than a smaller one. -/
theorem reportInterval_antitone {n n' : Nat} (h : n ≤ n') {k : Nat}
    (hk : reportInterval n = some k) : ∃ k', reportInterval n' = some k' ∧ k' ≤ k := by
  unfold reportInterval band at *
  by_cases a : 250 ≤ n <;> by_cases b : 150 ≤ n <;> by_cases c : 100 ≤ n <;>
    by_cases a' : 250 ≤ n' <;> by_cases b' : 150 ≤ n' <;> by_cases c' : 100 ≤ n' <;>
    simp only [a, b, c, a', b', c', ↓reduceIte] at hk ⊢ <;>
    (try simp only [Option.some.injEq, reduceCtorEq] at hk) <;> (try subst hk) <;>
    first | omega | contradiction | exact ⟨_, rfl, by omega⟩

/-- But "a report is due this year" is not monotone in headcount: in 2031 an employer with 120
    workers must report (first report of its band) while one with 200 workers need not (its
    cycle is 2027, 2030, 2033). -/
theorem reportDue_not_mono :
    ¬ ∀ n n' year, n ≤ n' → reportDue n year = true → reportDue n' year = true := by
  intro h
  have := h 120 200 2031 (by decide) (by decide)
  revert this
  decide

/-- Employers with fewer than 100 workers never have an Art. 9 obligation. -/
theorem reportDue_small (n year : Nat) (h : n < 100) : reportDue n year = false := by
  have : ¬ 100 ≤ n := by omega
  simp [reportDue, band, this, show ¬ 150 ≤ n by omega, show ¬ 250 ≤ n by omega]

/-! ## Directive (EU) 2023/970: pay gap computation (Art. 3(1), Art. 9(1)) -/

/-- A worker, with gross hourly pay in euro cents split into the ordinary basic wage and the
    complementary or variable components (Art. 3(1)(a)). `category` is the category of workers
    (Art. 3(1)(h)). -/
structure Worker where
  female : Bool
  category : Nat
  basicHourly : Nat
  variableHourly : Nat := 0
  deriving DecidableEq, Repr

/-- Gross hourly pay (Art. 3(1)(b)). -/
def Worker.hourly (w : Worker) : Nat := w.basicHourly + w.variableHourly

/-- Hourly pay from gross annual pay and paid hours, rounded down to the cent. -/
def hourlyFromAnnual (annualCents hours : Nat) : Nat := annualCents / hours

/-- Pay amounts (by `pay`) of the workers of one sex. -/
def paysOf (female : Bool) (pay : Worker → Nat) (ws : List Worker) : List Nat :=
  (ws.filter (fun w => w.female == female)).map pay

/-- A relative gap between a male level `m` and a female level `f`, in basis points of `m`,
    rounded towards zero: positive when women earn less. `none` when `m = 0`. -/
def relGapBp (m f : Nat) : Option Int :=
  if m = 0 then none
  else if f ≤ m then some (((m - f) * 10000 / m : Nat) : Int)
  else some (-(((f - m) * 10000 / m : Nat) : Int))

/-- Art. 3(1)(c): the gender pay gap (means). The mean of women's pay `Sf / nf` against the
    men's mean `Sm / nm` is compared through `Sf * nm` and `Sm * nf`. `none` if either sex is
    absent or men's pay is zero. -/
def meanGapBp (pay : Worker → Nat) (ws : List Worker) : Option Int :=
  let m := paysOf false pay ws
  let f := paysOf true pay ws
  if m.length = 0 ∨ f.length = 0 then none
  else relGapBp (m.sum * f.length) (f.sum * m.length)

/-- Insertion into a sorted list. -/
def insertSorted (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: insertSorted x ys

/-- Insertion sort. -/
def sortNat (l : List Nat) : List Nat := l.foldr insertSorted []

/-- Twice the median (Art. 3(1)(d)): the middle value for an odd count, the sum of the two
    middle values for an even count; 0 for an empty list. -/
def median2 (l : List Nat) : Nat :=
  let s := sortNat l
  let n := s.length
  if n = 0 then 0
  else if n % 2 = 1 then 2 * s.getD (n / 2) 0
  else s.getD (n / 2 - 1) 0 + s.getD (n / 2) 0

/-- Art. 3(1)(e): the median gender pay gap. -/
def medianGapBp (pay : Worker → Nat) (ws : List Worker) : Option Int :=
  let m := paysOf false pay ws
  let f := paysOf true pay ws
  if m.length = 0 ∨ f.length = 0 then none
  else relGapBp (median2 m) (median2 f)

/-- Workers of one category. -/
def inCategory (c : Nat) (ws : List Worker) : List Worker := ws.filter (·.category == c)

/-- Art. 9(1)(g): the gap by category of workers. -/
def categoryGapBp (pay : Worker → Nat) (c : Nat) (ws : List Worker) : Option Int :=
  meanGapBp pay (inCategory c ws)

/-- Absolute difference. -/
def absDiff (a b : Nat) : Nat := (a - b) + (b - a)

/-- A difference of at least 5 % of the male level, in either direction, exactly:
    `100 * |m - f| ≥ 5 * m`, that is `20 * |m - f| ≥ m`. -/
def fivePercent (m f : Nat) : Bool := 0 < m && m ≤ 20 * absDiff m f

/-- Art. 10(1)(a): in a set of workers, the average pay levels of women and men differ by at
    least 5 %. -/
def meanFivePercent (pay : Worker → Nat) (ws : List Worker) : Bool :=
  let m := paysOf false pay ws
  let f := paysOf true pay ws
  m.length != 0 && f.length != 0 && fivePercent (m.sum * f.length) (f.sum * m.length)

/-- Art. 9(1)(f): quartile pay bands: workers sorted by pay, band `i` (0 to 3) holding positions
    `i * n / 4` to `(i + 1) * n / 4 - 1` (with `n` not divisible by 4, bands differ by at most
    one worker); returns the number of women and the size of each band. -/
def quartileBands (pay : Worker → Nat) (ws : List Worker) : List (Nat × Nat) :=
  let keyed := ws.map (fun w => pay w * 2 + (if w.female then 1 else 0))
  let s := sortNat keyed
  let n := s.length
  (List.range 4).map fun i =>
    let band := (s.drop (i * n / 4)).take ((i + 1) * n / 4 - i * n / 4)
    ((band.filter (· % 2 == 1)).length, band.length)

/-- Art. 9(1)(e): numbers of women and men receiving complementary or variable components, with
    the numbers of women and men. -/
def variableRecipients (ws : List Worker) : (Nat × Nat) × (Nat × Nat) :=
  let f := ws.filter (·.female)
  let m := ws.filter (!·.female)
  (((f.filter (0 < ·.variableHourly)).length, f.length),
   ((m.filter (0 < ·.variableHourly)).length, m.length))

/-! ## Theorems: pay gap computation -/

/-- The 5 % test does not depend on the rounding of the published figure: it holds exactly when
    the basis-point gap, rounded towards zero, is at least 500 in absolute value. -/
theorem fivePercent_iff_bp (m f : Nat) (hm : 0 < m) :
    fivePercent m f = true ↔ 500 ≤ absDiff m f * 10000 / m := by
  simp only [fivePercent, hm, decide_true, Bool.true_and, decide_eq_true_eq]
  rw [Nat.le_div_iff_mul_le hm]
  omega

private theorem mul_sub_mul (k a b : Nat) : k * a - k * b = k * (a - b) :=
  (Nat.mul_sub k a b).symm

/-- Scale invariance: multiplying both levels by the same positive factor (for example
    converting hourly to annual pay at equal hours, or cents to euros) leaves the gap
    unchanged. -/
theorem relGapBp_scale (k m f : Nat) (hk : 0 < k) : relGapBp (k * m) (k * f) = relGapBp m f := by
  unfold relGapBp
  by_cases hm : m = 0
  · simp [hm]
  · have hkm : k * m ≠ 0 := Nat.mul_ne_zero (by omega) hm
    simp only [hkm, hm, ite_false]
    by_cases hf : f ≤ m
    · have : k * f ≤ k * m := Nat.mul_le_mul_left k hf
      simp only [this, hf, ite_true, mul_sub_mul, Nat.mul_assoc]
      rw [Nat.mul_div_mul_left _ _ hk]
    · have : ¬ k * f ≤ k * m := fun h => hf (Nat.le_of_mul_le_mul_left h hk)
      simp only [this, hf, ite_false, mul_sub_mul, Nat.mul_assoc]
      rw [Nat.mul_div_mul_left _ _ hk]

private theorem sum_const (l : List Nat) (p : Nat) (h : ∀ x ∈ l, x = p) :
    l.sum = l.length * p := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons, List.length_cons]
    rw [h x (by simp), ih (fun y hy => h y (by simp [hy]))]
    rw [Nat.succ_mul, Nat.add_comm]

/-- Equal pay gives a zero gap: if every worker earns the same `p > 0`, and both sexes are
    present, the gender pay gap is exactly 0. -/
theorem meanGapBp_equal_pay (pay : Worker → Nat) (ws : List Worker) (p : Nat) (hp : 0 < p)
    (h : ∀ w ∈ ws, pay w = p) (hm : (paysOf false pay ws).length ≠ 0)
    (hf : (paysOf true pay ws).length ≠ 0) : meanGapBp pay ws = some 0 := by
  have all : ∀ b, ∀ x ∈ paysOf b pay ws, x = p := by
    intro b x hx
    simp only [paysOf, List.mem_map, List.mem_filter] at hx
    obtain ⟨w, ⟨hw, _⟩, rfl⟩ := hx
    exact h w hw
  simp only [meanGapBp, hm, hf, or_self, ite_false]
  rw [sum_const _ p (all false), sum_const _ p (all true)]
  generalize (paysOf false pay ws).length = a at *
  generalize (paysOf true pay ws).length = b at *
  have e : a * p * b = b * p * a := by
    rw [Nat.mul_comm a p, Nat.mul_comm b p, Nat.mul_assoc, Nat.mul_assoc, Nat.mul_comm a b]
  have hne : b * p * a ≠ 0 := Nat.mul_ne_zero (Nat.mul_ne_zero hf (by omega)) hm
  simp only [relGapBp, e, hne, Nat.le_refl, ite_true, ite_false, Nat.sub_self, Nat.zero_mul,
    Nat.zero_div]
  rfl

/-- Raising women's pay never widens a gap against women: if women's level rises from `f` to
    `f' ≥ f` and the gap stays against women, it is no larger. -/
theorem relGapBp_antitone_female (m f f' : Nat) (hm : 0 < m) (hf : f ≤ f') (hf' : f' ≤ m) :
    relGapBp m f' = some (((m - f') * 10000 / m : Nat) : Int) ∧
    relGapBp m f = some (((m - f) * 10000 / m : Nat) : Int) ∧
    (m - f') * 10000 / m ≤ (m - f) * 10000 / m := by
  have h1 : f ≤ m := Nat.le_trans hf hf'
  refine ⟨?_, ?_, ?_⟩
  · simp [relGapBp, hf', show m ≠ 0 by omega]
  · simp [relGapBp, h1, show m ≠ 0 by omega]
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (by omega))

/-! ## Directive (EU) 2023/970: joint pay assessment (Art. 10) -/

/-- The employer's position on a category flagged at 5 % or more. -/
structure CategoryFollowUp where
  /-- Art. 10(1)(b): justified on objective, gender-neutral criteria. -/
  justified : Bool := false
  /-- Art. 10(1)(c): date on which the difference was remedied, if it was. -/
  remediedOn : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 10(1)(c): last day of the six months from the date of submission of the pay reporting,
    under Regulation 1182/71 (`hol`: public holidays). -/
def remedyDeadline (hol : List Date) (submission : Date) : Nat :=
  Reg1182_71.periodEnd hol submission (.months 6)

/-- Art. 10(1)(c): remedied within six months. -/
def CategoryFollowUp.remediedInTime (u : CategoryFollowUp) (hol : List Date)
    (submission : Date) : Bool :=
  match u.remediedOn with
  | some d => d.toDays ≤ remedyDeadline hol submission
  | none => false

/-- Art. 10(1): a category triggers a joint pay assessment. -/
def categoryTriggers (ws : List Worker) (hol : List Date) (submission : Date)
    (follow : Nat → CategoryFollowUp) (c : Nat) : Bool :=
  meanFivePercent Worker.hourly (inCategory c ws) && !(follow c).justified &&
    !(follow c).remediedInTime hol submission

/-- Art. 10(1): an employer with `n` workers that is subject to Art. 9 reporting must conduct a
    joint pay assessment, as of day `today`, when some category triggers it and the six months
    have expired. -/
def jointPayAssessmentRequired (n : Nat) (ws : List Worker) (categories : List Nat)
    (hol : List Date) (submission today : Date) (follow : Nat → CategoryFollowUp) : Bool :=
  subjectToReporting n && remedyDeadline hol submission < today.toDays &&
    categories.any (categoryTriggers ws hol submission follow)

/-- No joint pay assessment for employers with fewer than 100 workers (not subject to
    Art. 9). -/
theorem jpa_small (n : Nat) (h : n < 100) ws cs hol s t f :
    jointPayAssessmentRequired n ws cs hol s t f = false := by
  simp [jointPayAssessmentRequired, subjectToReporting, show ¬ 100 ≤ n by omega]

/-- No joint pay assessment before the six-month remedy period has expired. -/
theorem jpa_not_before_deadline (n ws cs hol s) (t : Date) (f : Nat → CategoryFollowUp)
    (h : t.toDays ≤ remedyDeadline hol s) : jointPayAssessmentRequired n ws cs hol s t f = false := by
  simp [jointPayAssessmentRequired, Nat.not_lt.mpr h]

/-- Art. 10(1)(b): if the employer justified every category on objective, gender-neutral
    criteria, no joint pay assessment is required. -/
theorem jpa_excluded_if_justified (n ws cs hol s t) (f : Nat → CategoryFollowUp)
    (h : ∀ c, (f c).justified = true) : jointPayAssessmentRequired n ws cs hol s t f = false := by
  simp [jointPayAssessmentRequired, categoryTriggers, h]

/-! ## Directive (EU) 2023/970: other computable rules -/

/-- Art. 7(4): the employer answers a request for information within a reasonable period and in
    any event within two months (Regulation 1182/71 applied). -/
def informationDeadline (hol : List Date) (request : Date) : Nat :=
  Reg1182_71.periodEnd hol request (.months 2)

/-- Art. 6(2): Member States may exempt employers with fewer than 50 workers from making the
    pay progression criteria accessible. -/
def mayBeExemptFromProgressionCriteria (n : Nat) : Bool := n < 50

/-- Art. 5(2): an employer shall not ask applicants about their pay history. -/
def payHistoryQuestionAllowed : Bool := false

/-- Art. 21(1): national limitation periods for equal pay claims are at least three years. -/
def limitationCompliant (years : Nat) : Bool := 3 ≤ years

/-- Art. 18(2): in proceedings on pay discrimination, where the employer has not implemented
    the obligations of Arts. 5, 6, 7, 9 and 10, it is for the employer to prove there was no
    discrimination, unless it proves the infringement was manifestly unintentional and of a
    minor character. Art. 18(1) also shifts the burden on prima facie facts. -/
def payBurdenOnEmployer (primaFacie transparencyBreach manifestlyUnintentionalAndMinor : Bool) :
    Bool :=
  primaFacie || (transparencyBreach && !manifestlyUnintentionalAndMinor)

/-- Art. 18(2): breaching the transparency obligations shifts the burden even without prima facie
    facts, unless the breach was manifestly unintentional and minor. -/
theorem transparency_breach_shifts_burden :
    payBurdenOnEmployer false true false = true ∧ payBurdenOnEmployer false true true = false :=
  ⟨rfl, rfl⟩

/-! ### Art. 20 of 32000L0078: entry into force -/

/-- Art. 20 of 32000L0078: publication in the Official Journal on 2 December 2000. -/
def art20Publication : EuLaw.Time.Date := ⟨2000, 12, 2⟩

/-- Art. 20 of 32000L0078: entry into force on the day of its publication, that is 2 December 2000. -/
def art20EntryIntoForce : EuLaw.Time.Date := ⟨2000, 12, 2⟩

/-- Art. 21 of 32000L0078: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art21Addressees : List String := ["Member States"]

/-! ### Art. 36 of 32023L0970: entry into force -/

/-- Art. 36 of 32023L0970: publication in the Official Journal on 17 May 2023. -/
def art36Publication : EuLaw.Time.Date := ⟨2023, 5, 17⟩

/-- Art. 36 of 32023L0970: entry into force on the twentieth day following its publication, that is 6 June 2023. -/
def art36EntryIntoForce : EuLaw.Time.Date := ⟨2023, 6, 6⟩

/-- Art. 37 of 32023L0970: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art37Addressees : List String := ["Member States"]

end EuLaw.Social.EqualTreatment

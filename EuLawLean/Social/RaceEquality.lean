import EuLawLean.Social.EqualTreatment

/-!
# Race Equality Directive: Council Directive 2000/43/EC

## Legal status at 11 December 2026

* Council Directive 2000/43/EC of 29 June 2000 implementing the principle of equal treatment
  between persons irrespective of racial or ethnic origin, OJ L 180, 19.7.2000, p. 22,
  ELI <http://data.europa.eu/eli/dir/2000/43/oj>. Text used: the CELLAR consolidated version
  02000L0043-20260619, retrieved on 11 December 2026.
* Its only amendment is Council Directive (EU) 2024/1499 of 7 May 2024 on standards for
  equality bodies (OJ L, 2024/1499, 29.5.2024). Its Art. 23 deletes Chapter III (Art. 13,
  bodies for the promotion of equal treatment) and construes references to those bodies as
  references to the equality bodies of Art. 2(1) of Directive 2024/1499; Art. 23 applies from
  19 June 2026 (Art. 25 of 2024/1499), the transposition deadline of that Directive (its
  Art. 24(1)). Only this date switch is modelled (`equalityBodyRegime`); the standards of
  Directive 2024/1499 themselves are not.
* The proposal for a horizontal equal treatment directive, COM(2008) 426, is still pending in
  the Council; it is not modelled.

## As modelled

* Art. 1: the ground is racial or ethnic origin; the basis of a difference of treatment is an
  input (`Basis`), built from `EqualTreatment.Ground` with country of birth added.
* Art. 2: direct discrimination (2(2)(a)), indirect discrimination with objective
  justification (2(2)(b)), harassment (2(3)), instruction to discriminate (2(4)); the conduct
  type `EqualTreatment.Conduct` of Directive 2000/78 is reused.
* Art. 3(1)(a) to (h): employment, vocational training, working conditions, membership of
  organisations, social protection, social advantages, education, goods and services including
  housing; Art. 3(2): differences based on nationality, and treatment arising from the entry,
  residence or legal status of third-country nationals and stateless persons, are not covered.
* Art. 4: genuine and determining occupational requirement (reusing
  `EqualTreatment.OccupationalRequirement`); Art. 5: positive action.
* Art. 6(1) together with Art. 7(2): standing of associations (Feryn, C-54/07, para. 27).
* Art. 7(1) procedures available even after the relationship has ended; Art. 8 burden of proof
  (reusing `EqualTreatment.burdenShifts`), including Art. 8(3) criminal procedure, Art. 8(4)
  proceedings brought by associations and Art. 8(5) inquisitorial procedure; Art. 9
  victimisation; Art. 15 sanctions; Arts. 15, 16 and 18 dates.

## Case law (operative parts read on CELLAR on 11 December 2026)

* C-54/07 Feryn (10 July 2008): a public statement by an employer that it will not recruit
  persons of a certain ethnic or racial origin is direct discrimination in recruitment, with no
  identifiable complainant; it raises the Art. 8(1) presumption, which the employer may rebut by
  showing that its actual recruitment practice does not correspond to the statements; Art. 15
  sanctions are required even where there is no identifiable victim.
* C-83/14 CHEZ Razpredelenie Bulgaria (16 July 2015): discrimination on grounds of ethnic origin
  also protects persons who do not have that origin but suffer the less favourable treatment
  together with those who do (para. 56 and point 1); no requirement of prejudice to rights or
  legitimate interests (point 2); an apparently neutral practice is one based on factors
  different from and not equivalent to the protected characteristic, and indirect discrimination
  does not require the disadvantage to be brought about for reasons of ethnic origin (point 4);
  justification requires that the means be appropriate and necessary and that the disadvantages
  caused be not disproportionate to the aims (point 4).
* C-668/15 Jyske Finans (6 April 2017): ethnic origin cannot be determined on a single
  criterion, so a country of birth alone does not establish a direct or inextricable link with
  ethnic origin (paras. 19 and 20); a practice based on country of birth is neither direct nor,
  absent a shown disadvantage to persons of a given ethnic origin, indirect discrimination
  (para. 33 and operative part).

## Assumptions

* Comparability, less favourable treatment, particular disadvantage, legitimacy, necessity and
  proportionality are inputs (Boolean facts found by the court).
* The basis of a difference of treatment is classified once (`Basis`); a criterion "inextricably
  linked" to ethnic origin is entered as `racialOrEthnicOrigin` (Jyske Finans, para. 16).
* Art. 3(2): a difference of treatment based on nationality, or arising from the entry,
  residence or legal status of third-country nationals, is outside the Directive altogether,
  including as a possible indirect discrimination (the text says "does not cover"). The other
  reading, under which a nationality criterion may be an apparently neutral criterion
  disadvantaging an ethnic group, is not modelled.
* Art. 4 is a Member State option and is taken to have been used; it applies only to the
  occupational fields of Art. 3(1)(a) to (d), since it speaks of "occupational activities".
* Art. 5 positive action is taken to excuse both direct and indirect differences, since it
  qualifies "the principle of equal treatment" as a whole; whether a measure qualifies is an
  input.
* CHEZ adds proportionality in the strict sense to the three-step `EqualTreatment.Test`; it is
  the separate input `notDisproportionate`.
* Art. 8(5): whether a Member State applies the shift in inquisitorial proceedings is an input,
  as in `EqualTreatment.burdenShifts`.

Not modelled: Art. 6(2) non-regression, Art. 7(3) national time limits, Art. 8(2) rules of
evidence more favourable to plaintiffs, Art. 10 dissemination, Arts. 11 and 12 social and NGO
dialogue, Art. 14 compliance of contracts and rules, Art. 17 reports, Art. 19 addressees.
-/

namespace EuLaw.Social.RaceEquality

open EuLaw.Time
open EuLaw.Social.EqualTreatment (Ground Test OccupationalRequirement Conduct Proceedings)

/-! ## Art. 1 and Art. 3(2): the basis of a difference of treatment -/

/-- Art. 1 and Art. 3(2): the criterion on which a difference of treatment is based. -/
inductive Basis where
  /-- Art. 1: racial or ethnic origin, or a criterion inextricably linked to it. -/
  | racialOrEthnicOrigin
  /-- Art. 3(2): nationality, not covered. -/
  | nationality
  /-- Art. 3(2): entry into and residence of third-country nationals and stateless persons, or
      treatment arising from their legal status, not covered. -/
  | thirdCountryStatus
  /-- Jyske Finans (C-668/15, paras. 19 and 20): a country of birth alone is not ethnic
      origin. -/
  | countryOfBirth
  /-- Art. 2(2)(b) as read in CHEZ (C-83/14, point 4): an apparently neutral provision,
      criterion or practice, based on factors different from and not equivalent to the
      protected characteristic. -/
  | neutral
  /-- Art. 1: another ground (sex, religion, age and so on), covered by other instruments. -/
  | otherGround
  deriving DecidableEq, Repr

/-- Art. 1 and Art. 3(2): the basis corresponding to a ground of `EqualTreatment.Ground`. -/
def Basis.ofGround : Ground → Basis
  | .racialOrEthnicOrigin => .racialOrEthnicOrigin
  | .nationality => .nationality
  | _ => .otherGround

/-- Art. 3(2): the bases excluded from the Directive. -/
def Basis.excluded : Basis → Bool
  | .nationality | .thirdCountryStatus => true
  | _ => false

/-- Art. 1: the protected ground itself. -/
def Basis.isProtected : Basis → Bool
  | .racialOrEthnicOrigin => true
  | _ => false

/-- Art. 2(2)(b): bases that are apparently neutral (CHEZ, point 4; Jyske Finans, para. 33 for
    country of birth): factors different from and not equivalent to racial or ethnic origin,
    including criteria tied to another ground (for example language or religion). -/
def Basis.apparentlyNeutral : Basis → Bool
  | .neutral | .countryOfBirth | .otherGround => true
  | _ => false

/-! ## Art. 3(1): material scope -/

/-- Art. 3(1): the areas covered, in the public and private sectors. -/
inductive Area where
  /-- Art. 3(1)(a): access to employment, self-employment and occupation, recruitment,
      promotion. -/
  | access
  /-- Art. 3(1)(b): vocational guidance and training. -/
  | vocationalTraining
  /-- Art. 3(1)(c): employment and working conditions, including dismissals and pay. -/
  | conditions
  /-- Art. 3(1)(d): membership of workers', employers' or professional organisations. -/
  | membership
  /-- Art. 3(1)(e): social protection, including social security and healthcare. -/
  | socialProtection
  /-- Art. 3(1)(f): social advantages. -/
  | socialAdvantages
  /-- Art. 3(1)(g): education. -/
  | education
  /-- Art. 3(1)(h): access to and supply of goods and services available to the public,
      including housing. -/
  | goodsAndServices
  /-- Outside Art. 3(1) (for example private and family life, or a transaction not offered to
      the public). -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 3(1): the area is covered. -/
def Area.covered : Area → Bool
  | .outside => false
  | _ => true

/-- Art. 4: the occupational areas, Art. 3(1)(a) to (d) (see Assumptions). -/
def Area.occupational : Area → Bool
  | .access | .vocationalTraining | .conditions | .membership => true
  | _ => false

/-! ## Art. 2, Art. 4 and Art. 5: discrimination and its exceptions -/

/-- Art. 2(2)(b) as read in CHEZ (C-83/14, point 4): a legitimate aim, means appropriate and
    necessary (`EqualTreatment.Test`), and disadvantages not disproportionate to the aims. -/
structure Justification where
  test : Test := Test.none
  notDisproportionate : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(2)(b): the objective justification holds. -/
def Justification.holds (j : Justification) : Bool := j.test.holds && j.notDisproportionate

/-- Defences available to the respondent under Arts. 2(2)(b), 4 and 5. -/
structure Defences where
  /-- Art. 2(2)(b): objective justification, for indirect discrimination only. -/
  objective : Justification := {}
  /-- Art. 4: genuine and determining occupational requirement. -/
  occupational : Option OccupationalRequirement := none
  /-- Art. 5: a specific measure to prevent or compensate for disadvantages linked to racial or
      ethnic origin. -/
  positiveAction : Bool := false
  deriving DecidableEq, Repr

/-- A complaint under Arts. 2 and 3. `claimantHasOrigin` (CHEZ) and `identifiableVictim`
    (Feryn) are recorded but, as the case law holds, play no role in `discrimination`. -/
structure RaceCase where
  area : Area
  basis : Basis
  conduct : Conduct
  defences : Defences := {}
  /-- CHEZ (C-83/14, para. 56): the claimant need not have the origin concerned. -/
  claimantHasOrigin : Bool := true
  /-- Feryn (C-54/07, point 1): no identifiable victim is needed. -/
  identifiableVictim : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4: the occupational requirement applies (occupational area, conditions met). -/
def RaceCase.occupationalRequirement (c : RaceCase) : Bool :=
  c.area.occupational && (c.defences.occupational.map (·.holds)).getD false

/-- Arts. 4 and 5: the only exceptions to direct discrimination. -/
def RaceCase.directExcused (c : RaceCase) : Bool :=
  c.occupationalRequirement || c.defences.positiveAction

/-- Art. 2(2)(b), Art. 4 and Art. 5: exceptions to indirect discrimination. -/
def RaceCase.indirectExcused (c : RaceCase) : Bool :=
  c.defences.objective.holds || c.occupationalRequirement || c.defences.positiveAction

/-- Arts. 2 and 3: whether the conduct is discrimination prohibited by the Directive. -/
def RaceCase.discrimination (c : RaceCase) : Bool :=
  c.area.covered && !c.basis.excluded &&
    match c.conduct with
    | .direct comparable lessFavourable =>
        c.basis.isProtected && comparable && lessFavourable && !c.directExcused
    | .indirect disadvantage => c.basis.apparentlyNeutral && disadvantage && !c.indirectExcused
    | .harassment unwanted dignity environment =>
        c.basis.isProtected && unwanted && dignity && environment
    | .instruction => c.basis.isProtected

/-! ## Art. 6(1), Art. 7 and Art. 8: defence of rights and burden of proof -/

/-- Art. 7(1): procedures are available to every person who considers themselves wronged, even
    after the relationship in which the discrimination is alleged has ended. -/
def procedureAvailable (considersWronged _relationshipEnded : Bool) : Bool := considersWronged

/-- Who brings the proceedings (Art. 7). -/
inductive Claimant where
  /-- Art. 7(1): the person who considers themselves wronged. -/
  | person
  /-- Art. 7(2): an association, organisation or other legal entity with a legitimate interest
      under national criteria; `approval` is the complainant's approval; `nationalStanding` is a
      more favourable national rule (Art. 6(1)) letting it act without a complainant (Feryn,
      C-54/07, para. 27). -/
  | association (legitimateInterest approval nationalStanding : Bool)
  deriving DecidableEq, Repr

/-- Arts. 7(1), 7(2) and 6(1): the claimant may engage in the proceedings. -/
def Claimant.mayAct : Claimant → Bool
  | .person => true
  | .association interest approval national => interest && (approval || national)

/-- Art. 8(1), (3), (4) and (5): the burden shifts to the respondent once facts are established
    from which discrimination may be presumed, in proceedings the claimant may bring; Art. 8(4)
    extends the rule to Art. 7(2) proceedings. `inquisitorialShift` is the Art. 8(5) choice. -/
def burdenShifts (cl : Claimant) (p : Proceedings) (inquisitorialShift primaFacie : Bool) :
    Bool :=
  cl.mayAct && EqualTreatment.burdenShifts p inquisitorialShift primaFacie

/-- Art. 8(1): the respondent is liable unless it proves no breach once the burden has shifted;
    otherwise the claimant must prove the discrimination. -/
def respondentLiable (cl : Claimant) (p : Proceedings)
    (inquisitorialShift primaFacie respondentProvesNoBreach claimantProvesBreach : Bool) : Bool :=
  cl.mayAct &&
    if burdenShifts cl p inquisitorialShift primaFacie then !respondentProvesNoBreach
    else claimantProvesBreach

/-- Feryn (C-54/07, point 2): a public statement that persons of a certain ethnic or racial
    origin will not be recruited establishes the Art. 8(1) presumption of a directly
    discriminatory recruitment policy. -/
def ferynPresumption (publicStatement : Bool) : Bool := publicStatement

/-- Feryn (C-54/07, point 2): the employer rebuts the presumption by showing that its actual
    recruitment practice does not correspond to the statements. -/
def ferynRebutted (actualPracticeDiffers : Bool) : Bool := actualPracticeDiffers

/-! ## Art. 9 victimisation and Art. 15 sanctions -/

/-- Art. 9: any adverse treatment or adverse consequence as a reaction to a complaint or to
    proceedings aimed at enforcing the principle of equal treatment (same test as Art. 11 of
    Directive 2000/78, `EqualTreatment.victimisation`). -/
def victimisation (adverse reactionToComplaint : Bool) : Bool :=
  EqualTreatment.victimisation adverse reactionToComplaint

/-- Art. 15: national sanctions, which may include compensation to the victim. -/
structure Sanctions where
  effective : Bool
  proportionate : Bool
  dissuasive : Bool
  deriving DecidableEq, Repr

/-- Art. 15: the sanctions are effective, proportionate and dissuasive. -/
def Sanctions.adequate (s : Sanctions) : Bool := s.effective && s.proportionate && s.dissuasive

/-- Art. 15 as read in Feryn (C-54/07, point 3): adequate sanctions are required for every
    infringement, even where there is no identifiable victim. -/
def sanctionsRequired (infringement _identifiableVictim : Bool) : Bool := infringement

/-! ## Arts. 15, 16 and 18: dates; Art. 13 and Directive 2024/1499 -/

/-- Art. 18: entry into force on the day of publication, OJ L 180 of 19 July 2000. -/
def entryIntoForce : Date := ⟨2000, 7, 19⟩

/-- Art. 16: transposition deadline, also the Art. 15 date for notifying sanctions. -/
def transpositionDeadline : Date := ⟨2003, 7, 19⟩

/-- Art. 13 (deleted) and Art. 23 of Directive 2024/1499: the rules governing the body for the
    promotion of equal treatment. -/
inductive EqualityBodyRegime where
  /-- Art. 13 of Directive 2000/43/EC, until 18 June 2026. -/
  | art13
  /-- Directive (EU) 2024/1499 (its Art. 2(1) equality bodies), from 19 June 2026. -/
  | dir2024_1499
  deriving DecidableEq, Repr

/-- Art. 25 of Directive 2024/1499: its Art. 23, deleting Art. 13, applies from 19 June 2026. -/
def art13DeletionDate : Date := ⟨2026, 6, 19⟩

/-- Art. 13 and Art. 23 of Directive 2024/1499: the regime applicable on a date. -/
def equalityBodyRegime (d : Date) : EqualityBodyRegime :=
  if art13DeletionDate ≤ d then .dir2024_1499 else .art13

/-! ## Theorems -/

/-- Art. 3(2): a difference of treatment based on nationality is never discrimination under the
    Directive, whatever the area, conduct and defences. -/
theorem nationality_outside_scope (c : RaceCase) (h : c.basis = .nationality) :
    c.discrimination = false := by
  simp [RaceCase.discrimination, h, Basis.excluded]

/-- Art. 3(2): the same for treatment arising from the legal status of third-country
    nationals. -/
theorem thirdCountryStatus_outside_scope (c : RaceCase) (h : c.basis = .thirdCountryStatus) :
    c.discrimination = false := by
  simp [RaceCase.discrimination, h, Basis.excluded]

/-- Art. 3(1): nothing outside the listed areas is discrimination under the Directive. -/
theorem outside_area_no_discrimination (c : RaceCase) (h : c.area = .outside) :
    c.discrimination = false := by
  simp [RaceCase.discrimination, h, Area.covered]

/-- Art. 1 with `EqualTreatment.Ground`: of the grounds of Directive 2000/78's ground type, only
    racial or ethnic origin is protected here. -/
theorem ofGround_protected (g : Ground) :
    (Basis.ofGround g).isProtected = true ↔ g = .racialOrEthnicOrigin := by
  cases g <;> decide

/-- Arts. 2(2)(a), 4 and 5: direct discrimination admits no general justification. Every
    in-scope direct difference on grounds of racial or ethnic origin with a comparable and less
    favourable treatment is discrimination unless Art. 4 or Art. 5 applies, whatever the
    objective justification put forward. -/
theorem direct_only_art4_art5 (c : RaceCase) (ha : c.area.covered = true)
    (hb : c.basis = .racialOrEthnicOrigin) (hc : c.conduct = .direct true true)
    (h4 : c.occupationalRequirement = false) (h5 : c.defences.positiveAction = false) :
    c.discrimination = true := by
  simp [RaceCase.discrimination, ha, hb, hc, RaceCase.directExcused, h4, h5, Basis.excluded,
    Basis.isProtected]

/-- Arts. 2(2)(a) and 2(2)(b): an objective justification excuses indirect but not direct
    discrimination (witness). -/
theorem direct_not_excused_by_objective_justification :
    ∃ c : RaceCase, c.defences.objective.holds = true ∧ c.discrimination = true :=
  ⟨{ area := .goodsAndServices, basis := .racialOrEthnicOrigin, conduct := .direct true true,
     defences := { objective := ⟨⟨true, true, true⟩, true⟩ } }, by decide, by decide⟩

/-- Art. 2(2)(b): an indirect difference is excused when objectively justified. -/
theorem indirect_excused_of_justified (c : RaceCase) (d : Bool) (hc : c.conduct = .indirect d)
    (hj : c.defences.objective.holds = true) : c.discrimination = false := by
  simp [RaceCase.discrimination, hc, RaceCase.indirectExcused, hj]

/-- CHEZ (C-83/14, point 4): appropriate and necessary means are not enough; disadvantages
    disproportionate to the aims leave indirect discrimination in place. -/
theorem chez_strict_proportionality :
    ∃ c : RaceCase, c.defences.objective.test.holds = true ∧ c.discrimination = true :=
  ⟨{ area := .goodsAndServices, basis := .neutral, conduct := .indirect true,
     defences := { objective := ⟨⟨true, true, true⟩, false⟩ } }, by decide, by decide⟩

/-- Art. 4: the occupational requirement cannot excuse discrimination in goods and services
    (Art. 3(1)(h)) or other non-occupational areas. -/
theorem occupational_only_in_employment (c : RaceCase) (h : c.occupationalRequirement = true) :
    c.area.occupational = true := by
  simp only [RaceCase.occupationalRequirement, Bool.and_eq_true] at h
  exact h.1

/-- Art. 2(3): harassment admits no justification: objective justification and Art. 4 do not
    remove it. -/
theorem harassment_unjustifiable (c : RaceCase) (ha : c.area.covered = true)
    (hb : c.basis = .racialOrEthnicOrigin) (hc : c.conduct = .harassment true true true) :
    c.discrimination = true := by
  simp [RaceCase.discrimination, ha, hb, hc, Basis.excluded, Basis.isProtected]

/-- CHEZ (C-83/14, para. 56 and point 1): discrimination by association; whether the claimant
    has the origin concerned does not matter. -/
theorem chez_association (c : RaceCase) (b : Bool) :
    ({ c with claimantHasOrigin := b }).discrimination = c.discrimination := rfl

/-- Feryn (C-54/07, point 1): no identifiable victim is needed for direct discrimination. -/
theorem feryn_no_victim_needed (c : RaceCase) (b : Bool) :
    ({ c with identifiableVictim := b }).discrimination = c.discrimination := rfl

/-- Jyske Finans (C-668/15, paras. 19 and 20): a difference based on country of birth alone is
    never direct discrimination, nor harassment or instruction, on grounds of ethnic origin. -/
theorem countryOfBirth_not_direct (c : RaceCase) (h : c.basis = .countryOfBirth)
    (hd : ∀ d, c.conduct ≠ .indirect d) : c.discrimination = false := by
  cases hc : c.conduct with
  | indirect d => exact absurd hc (hd d)
  | _ => simp [RaceCase.discrimination, hc, h, Basis.isProtected]

/-- Jyske Finans (C-668/15, operative part): counterexample to "a country-of-birth criterion is
    discrimination on grounds of ethnic origin": the extra identification required of a loan
    applicant born outside the EU and EFTA is neither direct discrimination nor, absent a shown
    particular disadvantage to persons of a given ethnic origin, indirect discrimination. -/
theorem jyske_finans_counterexample :
    ({ area := .goodsAndServices, basis := .countryOfBirth, conduct := .direct true true }
      : RaceCase).discrimination = false ∧
    ({ area := .goodsAndServices, basis := .countryOfBirth, conduct := .indirect false }
      : RaceCase).discrimination = false := by decide

/-- Non-vacuity witness (Feryn, C-54/07, point 1): a public refusal to recruit persons of a
    certain origin is direct discrimination in access to employment (Art. 3(1)(a)), with no
    identifiable victim. -/
theorem feryn_witness :
    ({ area := .access, basis := .racialOrEthnicOrigin, conduct := .direct true true,
       identifiableVictim := false } : RaceCase).discrimination = true := by decide

/-- Art. 8(1): once a prima facie case is shown by a person in civil proceedings, the respondent
    is liable unless it proves that there was no breach. -/
theorem burden_shifts_prima_facie (r cl : Bool) :
    respondentLiable .person .civil false true r cl = !r := by
  cases r <;> rfl

/-- Arts. 8(1) and 8(4): in civil or administrative proceedings brought by any claimant entitled
    to act (Art. 7), establishing facts from which discrimination may be presumed always shifts
    the burden to the respondent, whatever the Art. 8(5) choice. -/
theorem shift_of_prima_facie (cl : Claimant) (h : cl.mayAct = true) (p : Proceedings)
    (hp : p = .civil ∨ p = .administrative) (s : Bool) : burdenShifts cl p s true = true := by
  rcases hp with rfl | rfl <;> simp [burdenShifts, EqualTreatment.burdenShifts, h]

/-- Art. 8(1): without facts from which discrimination may be presumed, the burden never
    shifts. -/
theorem no_shift_without_prima_facie (c : Claimant) (p : Proceedings) (s : Bool) :
    burdenShifts c p s false = false := by
  cases c <;> cases p <;> simp [burdenShifts, EqualTreatment.burdenShifts, Claimant.mayAct]

/-- Art. 8(3): the burden never shifts in criminal procedure. -/
theorem no_shift_criminal (c : Claimant) (s pf : Bool) :
    burdenShifts c .criminal s pf = false := by
  cases c <;> cases pf <;> simp [burdenShifts, EqualTreatment.burdenShifts]

/-- Art. 8(4): in proceedings brought by an association entitled to act under Art. 7(2), the
    burden shifts exactly as for the person concerned. -/
theorem association_same_burden (i a n : Bool) (h : (Claimant.association i a n).mayAct = true)
    (p : Proceedings) (s pf : Bool) :
    burdenShifts (.association i a n) p s pf = burdenShifts .person p s pf := by
  unfold burdenShifts
  rw [h]; rfl

/-- Art. 7(2) and Feryn (C-54/07, para. 27): without the complainant's approval an association
    may act only under a more favourable national rule (Art. 6(1)). -/
theorem association_needs_approval_or_national (i n : Bool)
    (h : (Claimant.association i false n).mayAct = true) : n = true := by
  cases i <;> cases n <;> simp_all [Claimant.mayAct]

/-- Feryn (C-54/07, point 2): a public statement shifts the burden to the employer in civil
    proceedings (here brought by a body acting under a national rule without complainant). -/
theorem feryn_statement_shifts_burden :
    burdenShifts (.association true false true) .civil false (ferynPresumption true) = true := by
  decide

/-- Art. 7(1): the procedure stays available after the relationship has ended. -/
theorem procedure_after_relationship (w : Bool) :
    procedureAvailable w true = procedureAvailable w false := rfl

/-- Art. 15 and Feryn (C-54/07, point 3): sanctions are required whether or not there is an
    identifiable victim. -/
theorem sanctions_without_victim (i : Bool) :
    sanctionsRequired i false = sanctionsRequired i true := rfl

/-- Arts. 16 and 18: the transposition deadline falls after entry into force. -/
theorem entryIntoForce_before_deadline : entryIntoForce < transpositionDeadline := by decide

/-- Art. 13 and Art. 25 of Directive 2024/1499: Art. 13 governs until 18 June 2026; from
    19 June 2026 Directive 2024/1499 does. -/
theorem equalityBody_switch :
    equalityBodyRegime ⟨2026, 6, 18⟩ = .art13 ∧
    equalityBodyRegime ⟨2026, 6, 19⟩ = .dir2024_1499 := by decide

/-- Art. 19 of 32000L0043: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art19Addressees : List String := ["Member States"]

end EuLaw.Social.RaceEquality

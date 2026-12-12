import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Directive 2005/36/EC on the recognition of professional qualifications

Source: Directive 2005/36/EC of the European Parliament and of the Council of 7 September 2005 on
the recognition of professional qualifications, OJ L 255, 30.9.2005, p. 22,
ELI <http://data.europa.eu/eli/dir/2005/36/oj>. Text used: the latest CELLAR consolidated version
02005L0036-20251029 (29 October 2025), retrieved on 11 December 2026 from
<http://publications.europa.eu/resource/celex/02005L0036-20251029>.

## Status on 11 December 2026

* In force. The consolidation includes Directive 2013/55/EU (the main reform: European
  Professional Card, partial access, one year of practice instead of two in Arts. 5(1)(b) and
  13(2), new levels rule in Art. 14(3), training hours), Directive 2024/505 (Romanian nurses,
  Arts. 33a and 33b), Delegated Directive 2024/782 (knowledge and skills of nurses, dentists
  and pharmacists, Arts. 31(6), 34(3), 44(3)), Delegated Directive 2025/1223 (veterinary
  surgeons, Art. 38(3)) and the delegated decisions updating Annex V.
* Not yet consolidated: Commission Delegated Decision (EU) 2026/1814 of 24 July 2026 (OJ L,
  9.11.2026), adopted under Art. 21a(4). It replaces points 5.1.1 to 5.7.1 of Annex V (titles of
  qualifications) and changes no article; no rule modelled here depends on it.
* Pending proposals, if any, are not modelled (none was checked in this run).

## Provisions modelled

* Title I: Art. 3(1)(f) (part-time experience counted pro rata), Art. 3(3) (third-country
  qualifications after three years in the recognising Member State), Art. 4f (partial access),
  European Professional Card time limits: Art. 4b(3) (one week to acknowledge), Art. 4c(1) (three
  weeks to issue for services, no further declaration for 18 months), Art. 4d (one month for the
  home State, one or two months for the host State, two-week extensions at most twice, deemed
  issuance on silence under Art. 4d(5)).
* Title II, services: Art. 5(1) and (2) (established provider, one year of practice in the last
  ten years when neither the profession nor the training is regulated in the State of
  establishment), Art. 7(1) (annual renewal of the declaration), Art. 7(3) (title used), Art. 7(4)
  (prior check of public health or safety professions: one month, or notice of a difficulty, one
  month to solve it and two months to decide; tacit permission on silence; the service must be
  possible within one month of the decision).
* Title III, Chapter I, general system: Art. 10 (the cases of the general system that matter for
  Art. 14(3)), Art. 11 (five levels), Art. 13 (conditions, one year of full-time practice in the
  last ten years if the home State does not regulate, Art. 13(4) refusal a against e), Art. 14
  (substantial differences, proportionality, adaptation period of at most three years or aptitude
  test, the applicant's choice and its exceptions, both measures for a against d, the Commission's
  three months under Art. 14(2), the aptitude test within six months under Art. 14(7)).
* Chapter II: Arts. 16 to 19 (durations of professional experience for lists I, II and III of
  Annex IV, with the ten-year recency rules of Arts. 17(2), 18(2) and 19(2) and the hairdressing
  exclusion of Art. 17(3)).
* Chapter III, automatic recognition: Art. 21(1), (3) and (6), and the minimum training conditions
  of Arts. 24 (doctors), 31 (nurses), 34 (dentists), 38 (veterinary surgeons), 40 and 41
  (midwives, with Art. 43(1a)), 44 (pharmacists), 46 (architects); Art. 21(4) (new pharmacies);
  acquired rights under Art. 23(1), (3), (4) and (5).
* Art. 51: acknowledgement within one month, decision within three months of the complete file,
  extendable by one month for Chapters I and II.

## Not modelled

Arts. 1, 2, 4(1) and (2), 4a, 4e, 6, 8, 9, 12, 20, 22, 25 to 30 and Annex V point 5.1.3 (specialist
and general medical training), 32, 33, 33a, 33b, 35 to 37, 39, 42, 43 (except para. 1a), 43b, 45,
47 to 49b (including the common training frameworks of Chapter IIIa), 50, 52 to 65 (language
knowledge, IMI, alerts, points of single contact, committee, transposition), and Annexes IV and V
(the lists of activities and of titles are inputs).

## Case law

* Case C-340/89 Vlassopoulou (judgment of 7 May 1991, read on CELLAR): under Art. 52 EEC (now
  Art. 49 TFEU) the host State must compare the knowledge and qualifications attested by the
  foreign diploma with those it requires, and may require proof of what is lacking only where they
  correspond partially. Arts. 14(1), (4) and (5) codify this comparison.
* Case C-575/11 Nasiopoulos (judgment of 27 June 2013, read on CELLAR): Art. 49 TFEU precludes a
  total exclusion of partial access where the differences between the fields of activity are so
  great that the applicant would have to follow a full programme of training; where the two
  professions are comparable, compensation measures under Art. 14(1) apply instead (para. 34 of
  the judgment). The criteria were then written into Art. 4f by Directive 2013/55. The judgment
  rules on Art. 49 TFEU, not on Art. 4f.

## Assumptions

* Durations are in months, hours of training are whole hours; years of professional experience
  under Arts. 17 to 19 are whole consecutive years.
* Whether matters differ substantially, whether experience or validated lifelong learning covers
  them, whether an activity is separable, whether the profession needs precise knowledge of
  national law, and the list of Annex IV to which an activity belongs, are inputs.
* Art. 7(1): a declaration covers the twelve months after it is made (one year under
  Reg. 1182/71); the text says only "once a year".
* Art. 7(4), third and fifth subparagraphs: a difficulty notified after the first month does not
  extend the one-month deadline, and a difficulty solved late counts as solved one month after
  its notification, so tacit permission follows once every deadline of the text has passed.
* Art. 23: the Annex V reference date of Art. 23(1) is an input; the former German Democratic
  Republic (Art. 23(2)) and the profession-specific acquired rights (Arts. 27, 30, 33, 33a, 37,
  39, 43, 43a, 49) are not modelled.
* Art. 31(3): the shares of theoretical (one third) and clinical (one half) training, and the
  clinical third of Art. 41(1)(a), are measured against the minimum of 4 600 hours.
* Art. 51(2): the one-month extension runs from the expiry of the three-month period (after
  Art. 3(4) of Reg. 1182/71). Four months from the complete file can give another day; see the
  tests.
* Art. 4d(5): each two-week extension adds 14 days to the last day of the base period; Art. 3(4)
  of Reg. 1182/71 then applies.
* Art. 17(1)(e): an executive position is held on an employed basis (Arts. 18(1)(e), (f) and
  19(1)(d) then apply to it); a person who was a manager of an undertaking within Art. 3(1)(i)
  for the whole period is entered as a manager, and point (e) is then not needed.
* Art. 14(3): the cases of a holder of level (a) against a host requirement at level (e) are not
  listed; read literally, if the host does not refuse under Art. 13(4), the applicant chooses.
-/

namespace EuLaw.Social.ProfessionalQualifications

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Helpers on periods in months (Reg. 1182/71) -/

private theorem key_step' (i j da db : Nat) (h : i < j) (ha : da ≤ 31) :
    i / 12 * 10000 + (i % 12 + 1) * 100 + da ≤ j / 12 * 10000 + (j % 12 + 1) * 100 + db := by
  omega

/-- Helper for Art. 51 and Art. 7(4): a longer period in months from the same date never ends
    earlier (before Reg. 1182/71 Art. 3(4)). -/
theorem addMonths_toDays_le {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    (d.addMonths m).toDays ≤ (d.addMonths n).toDays := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  rcases Nat.lt_or_eq_of_le h with hlt | heq
  · simp only [Date.addMonths, Date.key]
    have := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
      ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
    exact key_step' _ _ _ _ (by omega) (Nat.le_trans (Nat.min_le_right _ _) this)
  · subst heq; exact Nat.le_refl _

/-- Helper for Art. 51 and Art. 7(4): a period of `m` months ends no later than a period of `n`
    months from the same event, under Reg. 1182/71 Art. 3, when `1 ≤ m ≤ n`. -/
theorem periodEnd_months_le (hol : List Date) {d : Date} (hd : d.Valid) {m n : Nat}
    (h1 : 1 ≤ m) (h : m ≤ n) :
    periodEnd hol d (.months m) ≤ periodEnd hol d (.months n) := by
  have hm : (Period.months m).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore]; exact decide_eq_true (by omega)
  have hn : (Period.months n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore]; exact decide_eq_true (by omega)
  have hl := nextWorkingDay_mono hol (addMonths_toDays_le hd h)
  unfold periodEnd
  simp only [hm, hn, ↓reduceIte]
  simp only [Period.lastDay] at *
  omega

/-- Helper for Art. 51(2) and Art. 7(4): a period counted from the end of another period ends no
    earlier than that end. -/
theorem le_periodEnd_from (hol : List Date) (x : Nat) (n : Nat) :
    x ≤ periodEnd hol (Date.ofDays x) (.months n) := by
  have h1 := lastDay_le_periodEnd hol (Date.ofDays x) (.months n)
  have h2 := Date.toDays_le_addMonths (Date.ofDays_valid x) n
  have h3 := (Date.ofDays_spec x).2
  simp only [Period.lastDay] at h1
  omega

/-! ## Title I: experience, third-country qualifications, partial access -/

/-- Art. 3(1)(f): a spell of professional experience, full-time (`percent = 100`) or part-time. -/
structure Spell where
  months : Nat
  percent : Nat := 100
  deriving Repr, DecidableEq

/-- Art. 3(1)(f): full-time-equivalent months times 100 (part-time counted pro rata). -/
def fteHundredths (spells : List Spell) : Nat :=
  spells.foldl (fun acc s => acc + s.months * s.percent) 0

/-- Art. 3(1)(f) with Arts. 5(1)(b) and 13(2): at least `months` of full-time pursuit, or an
    equivalent overall duration part-time. -/
def fteAtLeast (spells : List Spell) (months : Nat) : Bool :=
  decide (months * 100 ≤ fteHundredths spells)

/-- Art. 3(3): third-country evidence of formal qualifications counts once the holder has three
    years' professional experience in the Member State that recognised it under Art. 2(2),
    certified by that State. -/
def thirdCountryQualificationCounts (yearsInRecognisingState : Nat) (certified : Bool) : Bool :=
  certified && decide (3 ≤ yearsInRecognisingState)

/-- Art. 4f(1) and (2), (6): the facts relevant to partial access. -/
structure PartialAccessCase where
  /-- Art. 4f(1)(a). -/
  fullyQualifiedInHome : Bool
  /-- Art. 4f(1)(b): compensation measures would amount to the full programme of training. -/
  differencesAmountToFullTraining : Bool
  /-- Art. 4f(1)(c): the activity can objectively be separated (autonomy in the home State is
      the guide). -/
  separable : Bool
  /-- Art. 4f(2): refusal justified by overriding reasons of general interest, suitable and
      proportionate. -/
  overridingReasonsForRefusal : Bool := false
  /-- Art. 4f(6): the professional benefits from automatic recognition (Chapters II, III, IIIa). -/
  automaticRecognition : Bool := false
  deriving Repr, DecidableEq

/-- Art. 4f(1), (2) and (6): partial access is granted. -/
def grantsPartialAccess (c : PartialAccessCase) : Bool :=
  !c.automaticRecognition && c.fullyQualifiedInHome && c.differencesAmountToFullTraining &&
    c.separable && !c.overridingReasonsForRefusal

/-- Art. 4f(1)(b), following C-575/11 Nasiopoulos (para. 34): where the professions are comparable,
    so that compensation measures under Art. 14 can close the gap, there is no partial access. -/
theorem no_partial_access_if_comparable (c : PartialAccessCase)
    (h : c.differencesAmountToFullTraining = false) : grantsPartialAccess c = false := by
  simp [grantsPartialAccess, h]

/-- Art. 4f(6): professionals with automatic recognition never get partial access. -/
theorem no_partial_access_if_automatic (c : PartialAccessCase)
    (h : c.automaticRecognition = true) : grantsPartialAccess c = false := by
  simp [grantsPartialAccess, h]

/-- Art. 4f(1): non-vacuity witness, all conditions met. -/
theorem partial_access_witness :
    grantsPartialAccess ⟨true, true, true, false, false⟩ = true := by decide

/-! ## Title II: temporary and occasional provision of services -/

/-- Art. 5(1) and (2): the service provider. -/
structure Provider where
  /-- Art. 5(1)(a): legally established in a Member State for the same profession. -/
  legallyEstablished : Bool
  /-- Art. 5(1)(b): the profession is regulated in the State of establishment. -/
  professionRegulated : Bool
  /-- Art. 5(1)(b), last sentence: the education and training leading to it is regulated. -/
  trainingRegulated : Bool := false
  /-- Art. 5(1)(b): months of pursuit in one or several Member States in the last ten years. -/
  monthsInLastTenYears : Nat := 0
  /-- Art. 5(2): the provision is temporary and occasional (case by case). -/
  temporaryAndOccasional : Bool := true
  deriving Repr, DecidableEq

/-- Art. 5(1)(b) in force (as amended by Directive 2013/55): one year of pursuit in the last ten
    years. The original 2005 text required two years. -/
def practiceMonthsRequired : Nat := 12

/-- Art. 5(1)(b) in its original 2005 wording (before Directive 2013/55): two years. -/
def practiceMonthsRequired2005 : Nat := 24

/-- Arts. 5(1) and 5(2): Title II applies and the host State may not restrict the services for
    reasons relating to professional qualifications. -/
def freeProvisionWith (required : Nat) (p : Provider) : Bool :=
  p.temporaryAndOccasional && p.legallyEstablished &&
    (p.professionRegulated || p.trainingRegulated || decide (required ≤ p.monthsInLastTenYears))

/-- Arts. 5(1) and 5(2) as in force. -/
def freeProvision (p : Provider) : Bool := freeProvisionWith practiceMonthsRequired p

/-- Art. 5(1)(b): the 2013 amendment only relaxed the condition: whoever met the two-year rule
    meets the one-year rule. -/
theorem freeProvision_of_2005 (p : Provider)
    (h : freeProvisionWith practiceMonthsRequired2005 p = true) : freeProvision p = true := by
  obtain ⟨e, r, t, m, o⟩ := p
  unfold freeProvision freeProvisionWith practiceMonthsRequired at *
  unfold practiceMonthsRequired2005 at h
  cases e <;> cases r <;> cases t <;> cases o <;> simp_all <;> omega

/-- Art. 5(1)(b): counterexample to the converse: 18 months suffice today, not under the 2005
    text. -/
theorem relaxation_strict :
    freeProvision ⟨true, false, false, 18, true⟩ = true ∧
    freeProvisionWith practiceMonthsRequired2005 ⟨true, false, false, 18, true⟩ = false := by
  decide

/-- Art. 5(1)(b): when the profession is regulated in the State of establishment, no practice is
    required. -/
theorem freeProvision_regulated (p : Provider) (h1 : p.temporaryAndOccasional = true)
    (h2 : p.legallyEstablished = true) (h3 : p.professionRegulated = true) :
    freeProvision p = true := by
  simp [freeProvision, freeProvisionWith, h1, h2, h3]

/-- Art. 7(1): a new declaration is due for a service on `service`, given the last declaration
    (none, or the date it was made). Assumption: a declaration covers one year under
    Reg. 1182/71. -/
def declarationDue (last : Option Date) (service : Date) : Bool :=
  match last with
  | none => true
  | some d => decide ((Period.years 1).lastDay d < service.toDays)

/-- Art. 4c(1): after a European Professional Card for services is issued, the host State may not
    require a further declaration under Art. 7 for the following 18 months. -/
def epcDispensesDeclaration (issued service : Date) : Bool :=
  decide (service.toDays ≤ (Period.months 18).lastDay issued)

/-- Arts. 4c(1) and 7(1): the card's 18 months cover at least the year of an annual declaration
    made on the same day. -/
theorem epc_outlasts_declaration {d : Date} (hd : d.Valid) :
    (Period.years 1).lastDay d ≤ (Period.months 18).lastDay d := by
  simp only [Period.lastDay]
  exact addMonths_toDays_le hd (by omega)

/-- Art. 7(4), first subparagraph: the host State may check qualifications before the first
    provision only for regulated professions with public health or safety implications that do
    not benefit from automatic recognition under Chapters II, III or IIIa of Title III. -/
def priorCheckAllowed (firstProvision publicHealthOrSafety automaticRecognition : Bool) : Bool :=
  firstProvision && publicHealthOrSafety && !automaticRecognition

/-- Art. 7(4), second subparagraph: the competent authority informs the provider of its decision
    no later than one month after receipt of the declaration and documents (Reg. 1182/71). -/
def checkDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-- Art. 7(4), third subparagraph: the course of the check, either normal or delayed by a
    difficulty notified on `notified` and solved on `solved`. -/
inductive CheckTrack where
  | normal
  | difficulty (notified solved : Date)
  deriving Repr, DecidableEq

/-- Art. 7(4), third subparagraph: the difficulty is notified within the first month and solved
    within one month of the notification. -/
def CheckTrack.timely (hol : List Date) (receipt : Date) : CheckTrack → Bool
  | .normal => true
  | .difficulty n s =>
    decide (n.toDays ≤ checkDeadline hol receipt) &&
      decide (s.toDays ≤ periodEnd hol n (.months 1))

/-- Art. 7(4), second and third subparagraphs: the decision deadline: one month after receipt;
    or, after a difficulty notified within that month, two months after the difficulty is solved,
    the solution counting at the latest one month after the notification (the time allowed to
    solve it). A notice sent after the first month does not extend the first deadline. -/
def checkDecisionDeadline (hol : List Date) (receipt : Date) : CheckTrack → Nat
  | .normal => checkDeadline hol receipt
  | .difficulty n s =>
    if n.toDays ≤ checkDeadline hol receipt then
      periodEnd hol (Date.ofDays (min s.toDays (periodEnd hol n (.months 1)))) (.months 2)
    else checkDeadline hol receipt

/-- Art. 7(4), third subparagraph: the latest possible decision date when every step uses its full
    time: notice at the end of the first month, solution one month later, decision two months
    after that. -/
def worstCaseDecision (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol (Date.ofDays (periodEnd hol (Date.ofDays (checkDeadline hol receipt)) (.months 1)))
    (.months 2)

/-- Art. 7(4): the normal one-month deadline is never later than the worst case. -/
theorem checkDeadline_le_worstCase (hol : List Date) (receipt : Date) :
    checkDeadline hol receipt ≤ worstCaseDecision hol receipt := by
  have a := le_periodEnd_from hol (checkDeadline hol receipt) 1
  have b := le_periodEnd_from hol
    (periodEnd hol (Date.ofDays (checkDeadline hol receipt)) (.months 1)) 2
  unfold worstCaseDecision
  omega

/-- Art. 7(4), third subparagraph: whatever the dates of notice and solution, the decision deadline
    never passes the worst case. -/
theorem checkDecision_le_worstCase (hol : List Date) (receipt n s : Date) (hn : n.Valid) :
    checkDecisionDeadline hol receipt (.difficulty n s) ≤ worstCaseDecision hol receipt := by
  by_cases h1 : n.toDays ≤ checkDeadline hol receipt
  · simp only [checkDecisionDeadline, h1, ↓reduceIte]
    let c := checkDeadline hol receipt
    let x := min s.toDays (periodEnd hol n (.months 1))
    let y := periodEnd hol (Date.ofDays c) (.months 1)
    have e1 : (Date.ofDays c).toDays = c := (Date.ofDays_spec c).2
    have m1 : periodEnd hol n (.months 1) ≤ y :=
      periodEnd_mono hn (Date.ofDays_valid c) (show n.toDays ≤ (Date.ofDays c).toDays by omega)
        hol _
    have e2 : (Date.ofDays y).toDays = y := (Date.ofDays_spec y).2
    have e3 : (Date.ofDays x).toDays = x := (Date.ofDays_spec x).2
    have hx : x ≤ periodEnd hol n (.months 1) := Nat.min_le_right _ _
    have hle : Date.ofDays x ≤ Date.ofDays y :=
      show (Date.ofDays x).toDays ≤ (Date.ofDays y).toDays by omega
    exact periodEnd_mono (Date.ofDays_valid x) (Date.ofDays_valid y) hle hol _
  · simp only [checkDecisionDeadline, h1, ↓reduceIte]
    exact checkDeadline_le_worstCase hol receipt

/-- Art. 7(4), fifth subparagraph: in the absence of a reaction within the deadline, the service
    may be provided (from the day after the deadline). -/
def tacitPermission (hol : List Date) (receipt : Date) (track : CheckTrack)
    (decided : Bool) (day : Date) : Bool :=
  !decided && decide (checkDecisionDeadline hol receipt track < day.toDays)

/-- Art. 7(4), fourth subparagraph: after an aptitude test is imposed, it must be possible to
    provide the service within one month of the decision. -/
def serviceAfterTestBy (hol : List Date) (decision : Date) : Nat :=
  periodEnd hol decision (.months 1)

/-- Art. 7(3) and Art. 7(4), sixth subparagraph: the title under which the service is provided. -/
inductive TitleUsed where
  | establishmentTitle
  | hostTitle
  deriving Repr, DecidableEq

/-- Art. 7(3): the title of the State of establishment, except for Chapter III professions and,
    under Art. 7(4) sixth subparagraph, where qualifications were checked. -/
def titleUsed (chapterIII checked : Bool) : TitleUsed :=
  if chapterIII || checked then .hostTitle else .establishmentTitle

/-! ## Title III, Chapter I: the general system -/

/-- Art. 11: the five levels of qualification, (a) attestation of competence to (e) post-secondary
    course of at least four years. -/
inductive Level where
  | a | b | c | d | e
  deriving Repr, DecidableEq

/-- Art. 11: rank of a level, (a) = 1 to (e) = 5. -/
def Level.rank : Level → Nat
  | .a => 1 | .b => 2 | .c => 3 | .d => 4 | .e => 5

/-- Art. 11(c)(i), (d), (e): the level of a post-secondary diploma by duration in months (at least
    one year for (c), three to four years for (d), at least four years for (e)); `none` below one
    year. A course of exactly four years fits both (d) and (e); the higher level is returned. -/
def levelOfPostSecondary (months : Nat) : Option Level :=
  if 48 ≤ months then some .e
  else if 36 ≤ months then some .d
  else if 12 ≤ months then some .c
  else none

/-- Art. 13: the applicant under the general system. -/
structure Applicant where
  /-- Art. 11: level of the applicant's qualification (Art. 13(3): as attested by the home
      State). -/
  level : Level
  /-- Art. 13(1): the profession is regulated in the home State. -/
  homeRegulates : Bool
  /-- Art. 13(1), second subparagraph, and Art. 13(2)(a): issued by a designated authority. -/
  issuedByCompetentAuthority : Bool := true
  /-- Art. 13(2)(b): attests preparation for the pursuit of the profession. -/
  preparedForProfession : Bool := true
  /-- Art. 13(2), third subparagraph: the evidence certifies regulated education and training. -/
  regulatedTraining : Bool := false
  /-- Art. 13(2): pursuit of the profession in the previous ten years in a non-regulating State. -/
  experience : List Spell := []
  deriving Repr, DecidableEq

/-- Art. 13(1) and (2): the conditions for recognition are met. -/
def eligible (a : Applicant) : Bool :=
  a.issuedByCompetentAuthority &&
    (a.homeRegulates ||
      (a.preparedForProfession && (a.regulatedTraining || fteAtLeast a.experience 12)))

/-- Art. 13(4): the host may refuse a holder of level (a) where it requires level (e). -/
def mayRefuseLevelGap (a : Applicant) (required : Level) : Bool :=
  a.level == .a && required == .e

/-- Art. 13(2): with the profession unregulated in the home State and no regulated training,
    eleven months of full-time practice never suffice. -/
theorem not_eligible_short_practice (a : Applicant) (h1 : a.homeRegulates = false)
    (h2 : a.regulatedTraining = false) (h3 : fteHundredths a.experience < 1200) :
    eligible a = false := by
  simp only [eligible, fteAtLeast, h1, h2, Bool.false_or]
  have : decide (12 * 100 ≤ fteHundredths a.experience) = false := decide_eq_false (by omega)
  simp [this]

/-- Art. 10: the cases in which an applicant falls under the general system (relevant for
    Art. 14(3)). `ordinary` is a profession outside Chapters II and III. -/
inductive Art10Case where
  | ordinary
  /-- Art. 10(a): Annex IV activities without the experience of Arts. 17 to 19. -/
  | a
  /-- Art. 10(b): Chapter III professions without the practice for acquired rights. -/
  | b
  /-- Art. 10(c): architects with a qualification not listed in Annex V point 5.7. -/
  | c
  /-- Art. 10(d) for doctors and dental practitioners (specialists). -/
  | dDoctorOrDentist
  /-- Art. 10(d) for the other Chapter III professions. -/
  | dOther
  /-- Art. 10(e). -/
  | e
  /-- Art. 10(f) where the activities are pursued in the host by general care nurses or
      specialised nurses with a specialist title of point 5.2.2. -/
  | fGeneralCareHost
  /-- Art. 10(f), other hosts. -/
  | fOther
  /-- Art. 10(g): migrants under Art. 3(3) (third-country qualifications). -/
  | g
  deriving Repr, DecidableEq

/-- Art. 14: the facts on which compensation measures depend. -/
structure Compensation where
  /-- Art. 14(1)(a), (b) and (4): substantially different matters. -/
  substantialDifferences : Bool
  /-- Art. 14(5): experience or validated lifelong learning covers them in full. -/
  coveredByExperience : Bool := false
  /-- Art. 14(3), first subparagraph: precise knowledge of national law is essential. -/
  nationalLawProfession : Bool := false
  /-- Art. 10: the case of the general system. -/
  art10 : Art10Case := .ordinary
  /-- Art. 14(3), third subparagraph: for Art. 10(a), self-employed or manager activities that
      require knowledge of specific national rules also required of nationals. -/
  specificNationalRules : Bool := false
  /-- Art. 14(2), second and third subparagraphs: a derogation notified in advance and not
      blocked by the Commission within three months. -/
  notifiedDerogation : Bool := false
  deriving Repr, DecidableEq

/-- Art. 14(1), (4) and (5): the host may require an adaptation period or an aptitude test. -/
def mayRequireCompensation (c : Compensation) : Bool :=
  c.substantialDifferences && !c.coveredByExperience

/-- Art. 14(3), fourth subparagraph: levels for which the host may stipulate the measure: (a)
    against (c), and (b) against (d) or (e). -/
def levelDerogation (held required : Level) : Bool :=
  (held == .a && required == .c) || (held == .b && (required == .d || required == .e))

/-- Art. 14(3), fifth subparagraph: a holder of level (a) against level (d) may be required to
    take both an adaptation period and an aptitude test. -/
def mayImposeBoth (held required : Level) : Bool :=
  held == .a && required == .d

/-- Art. 14(3), second subparagraph: the Art. 10 cases where the host stipulates the measure. -/
def art10Derogation : Art10Case → Bool
  | .b | .c | .dDoctorOrDentist | .fGeneralCareHost | .g => true
  | _ => false

/-- Art. 14(2) and (3): the host State may stipulate which measure applies (no choice for the
    applicant). -/
def hostStipulates (c : Compensation) (held required : Level) : Bool :=
  c.nationalLawProfession || art10Derogation c.art10 ||
    (c.art10 == .a && c.specificNationalRules) || levelDerogation held required ||
    mayImposeBoth held required || c.notifiedDerogation

/-- Art. 14(2), first subparagraph: when a measure may be required, the applicant chooses between
    an adaptation period and an aptitude test, unless the host may stipulate it. -/
def applicantChooses (c : Compensation) (held required : Level) : Bool :=
  mayRequireCompensation c && !hostStipulates c held required

/-- Art. 14(1): the maximum length of an adaptation period, three years. -/
def maxAdaptationMonths : Nat := 36

/-- Art. 14(1) and (3): the measures. -/
inductive Measure where
  | none
  | adaptation (months : Nat)
  | aptitudeTest
  | both (months : Nat)
  deriving Repr, DecidableEq

/-- Art. 14(1), (3) and (5): the measure imposed is lawful in kind and length. -/
def measureLawful (c : Compensation) (held required : Level) : Measure → Bool
  | .none => true
  | .adaptation m => mayRequireCompensation c && decide (m ≤ maxAdaptationMonths)
  | .aptitudeTest => mayRequireCompensation c
  | .both m => mayRequireCompensation c && mayImposeBoth held required &&
      decide (m ≤ maxAdaptationMonths)

/-- Art. 14(2): outside the listed exceptions, the applicant chooses. -/
theorem applicantChooses_of_no_exception (c : Compensation) (held required : Level)
    (h1 : mayRequireCompensation c = true) (h2 : c.nationalLawProfession = false)
    (h3 : c.art10 = .ordinary) (h4 : c.notifiedDerogation = false)
    (h5 : levelDerogation held required = false) (h6 : mayImposeBoth held required = false) :
    applicantChooses c held required = true := by
  simp [applicantChooses, hostStipulates, h1, h2, h3, h4, h5, h6, art10Derogation]

/-- Art. 14(3), fourth subparagraph: a holder of level (b) facing a host requirement at level (e)
    has no choice. -/
theorem no_choice_b_against_e (c : Compensation) :
    applicantChooses c .b .e = false := by
  simp [applicantChooses, hostStipulates, levelDerogation]

/-- Art. 14(5): when experience or validated learning covers the differences, no measure may be
    required. -/
theorem no_compensation_if_covered (c : Compensation) (h : c.coveredByExperience = true) :
    mayRequireCompensation c = false := by
  simp [mayRequireCompensation, h]

/-- Art. 14(1): an adaptation period longer than three years is never lawful. -/
theorem adaptation_over_three_years_unlawful (c : Compensation) (held required : Level) (m : Nat)
    (h : 36 < m) : measureLawful c held required (.adaptation m) = false ∧
      measureLawful c held required (.both m) = false := by
  have : decide (m ≤ maxAdaptationMonths) = false :=
    decide_eq_false (by simp [maxAdaptationMonths]; omega)
  simp [measureLawful, this]

/-- Art. 14(3), fifth subparagraph: both measures only for (a) against (d). -/
theorem both_only_a_against_d (held required : Level) :
    mayImposeBoth held required = true ↔ held = .a ∧ required = .d := by
  cases held <;> cases required <;> decide

/-- Art. 14(7): the applicant may take the aptitude test no later than six months after the
    initial decision imposing it. -/
def aptitudeTestDeadline (hol : List Date) (decision : Date) : Nat :=
  periodEnd hol decision (.months 6)

/-- Art. 14(2), third subparagraph: the Commission may object to a notified derogation within
    three months of receiving all necessary information; otherwise it may be applied. -/
def commissionObjectionDeadline (hol : List Date) (infoComplete : Date) : Nat :=
  periodEnd hol infoComplete (.months 3)

/-! ## Title III, Chapter II: professional experience (Arts. 16 to 19) -/

/-- Annex IV: the three lists of activities. -/
inductive AnnexIVList where
  | I | II | III
  deriving Repr, DecidableEq

/-- Arts. 17 to 19: the capacity in which the activity was pursued. An executive position
    (Art. 17(1)(e)) is held on an employed basis; a person who was a manager of an undertaking
    within Art. 3(1)(i) throughout the period has the capacity `manager`. -/
inductive Capacity where
  | selfEmployed
  | manager
  | executive
  | employed
  deriving Repr, DecidableEq

/-- Arts. 17 to 19: the professional experience relied on. -/
structure Experience where
  /-- Annex IV: list of the activity. -/
  list : AnnexIVList
  /-- Capacity of the consecutive period. -/
  capacity : Capacity
  /-- Consecutive years in that capacity. -/
  years : Nat
  /-- Art. 17(1)(e): years of the executive position with technical duties and responsibility
      for at least one department. -/
  technicalYears : Nat := 0
  /-- Arts. 17(1)(d), 18(1)(d), 19(1)(c): years on an employed basis before. -/
  priorEmployedYears : Nat := 0
  /-- Previous training attested by a recognised certificate. -/
  trainingCertified : Bool := false
  /-- Duration of that training in years. -/
  trainingYears : Nat := 0
  /-- End of the activity. -/
  ended : Date
  /-- Submission of the complete application (Art. 56 authority). -/
  application : Date
  /-- Art. 17(3): group ex 855 ISIC, hairdressing. -/
  hairdressing : Bool := false
  deriving Repr, DecidableEq

/-- Arts. 17 to 19: self-employed or manager of an undertaking. -/
def Experience.selfEmployedOrManager (x : Experience) : Bool :=
  x.capacity == .selfEmployed || x.capacity == .manager

/-- Arts. 18(1)(e), (f) and 19(1)(d): on an employed basis (an executive position included). -/
def Experience.employedBasis (x : Experience) : Bool :=
  x.capacity == .employed || x.capacity == .executive

/-- Arts. 17(2), 18(2), 19(2): the activity did not finish more than ten years before the complete
    application. -/
def Experience.recent (x : Experience) : Bool :=
  decide (x.application.toDays ≤ (Period.years 10).lastDay x.ended)

/-- Arts. 17 to 19: certified previous training of at least `n` years. -/
def Experience.trainingAtLeast (x : Experience) (n : Nat) : Bool :=
  x.trainingCertified && decide (n ≤ x.trainingYears)

/-- Art. 17(1) and (2), (3): list I of Annex IV. -/
def art17 (x : Experience) : Bool :=
  (x.selfEmployedOrManager && decide (6 ≤ x.years) && x.recent) ||
  (x.selfEmployedOrManager && decide (3 ≤ x.years) && x.trainingAtLeast 3) ||
  (x.selfEmployedOrManager && decide (4 ≤ x.years) && x.trainingAtLeast 2) ||
  (x.capacity == .selfEmployed && decide (3 ≤ x.years) && decide (5 ≤ x.priorEmployedYears) &&
    x.recent) ||
  (x.capacity == .executive && decide (5 ≤ x.years) && decide (3 ≤ x.technicalYears) &&
    x.trainingAtLeast 3 && !x.hairdressing)

/-- Art. 18(1) and (2): list II of Annex IV. -/
def art18 (x : Experience) : Bool :=
  (x.selfEmployedOrManager && decide (5 ≤ x.years) && x.recent) ||
  (x.selfEmployedOrManager && decide (3 ≤ x.years) && x.trainingAtLeast 3) ||
  (x.selfEmployedOrManager && decide (4 ≤ x.years) && x.trainingAtLeast 2) ||
  (x.selfEmployedOrManager && decide (3 ≤ x.years) && decide (5 ≤ x.priorEmployedYears) &&
    x.recent) ||
  (x.employedBasis && decide (5 ≤ x.years) && x.trainingAtLeast 3) ||
  (x.employedBasis && decide (6 ≤ x.years) && x.trainingAtLeast 2)

/-- Art. 19(1) and (2): list III of Annex IV. -/
def art19 (x : Experience) : Bool :=
  (x.selfEmployedOrManager && decide (3 ≤ x.years) && x.recent) ||
  (x.selfEmployedOrManager && decide (2 ≤ x.years) && x.trainingCertified) ||
  (x.selfEmployedOrManager && decide (2 ≤ x.years) && decide (3 ≤ x.priorEmployedYears) &&
    x.recent) ||
  (x.employedBasis && decide (3 ≤ x.years) && x.trainingCertified)

/-- Art. 16: previous pursuit is sufficient proof of knowledge and aptitudes when it meets
    Art. 17, 18 or 19 according to the list. -/
def recognisedByExperience (x : Experience) : Bool :=
  match x.list with
  | .I => art17 x
  | .II => art18 x
  | .III => art19 x

/-- Arts. 17 and 18: whatever suffices for list I suffices for list II. -/
theorem art17_imp_art18 (x : Experience) (h : art17 x = true) : art18 x = true := by
  unfold art17 at h
  unfold art18
  cases hc : x.capacity <;> cases ht : x.trainingCertified <;> cases hr : x.recent <;>
    cases hh : x.hairdressing <;>
    simp_all [Experience.selfEmployedOrManager, Experience.employedBasis,
      Experience.trainingAtLeast] <;>
    omega

/-- Arts. 18 and 19: whatever suffices for list II suffices for list III. -/
theorem art18_imp_art19 (x : Experience) (h : art18 x = true) : art19 x = true := by
  unfold art18 at h
  unfold art19
  cases hc : x.capacity <;> cases ht : x.trainingCertified <;> cases hr : x.recent <;>
    simp_all [Experience.selfEmployedOrManager, Experience.employedBasis,
      Experience.trainingAtLeast] <;>
    omega

/-- Art. 17(3): an executive in hairdressing never qualifies under list I: point (e) is excluded
    and points (a) to (d) need self-employment or management. -/
theorem hairdressing_executive_excluded (x : Experience) (h1 : x.capacity = .executive)
    (h2 : x.hairdressing = true) : art17 x = false := by
  simp [art17, Experience.selfEmployedOrManager, h1, h2]

/-- Arts. 17(3) and 18(1)(e): counterexample: the same executive hairdresser with five years and
    three years of training qualifies under list II, as employed. -/
theorem hairdressing_executive_list_II (x : Experience) (h1 : x.capacity = .executive)
    (h2 : 5 ≤ x.years) (h3 : x.trainingAtLeast 3 = true) : art18 x = true := by
  simp only [Experience.trainingAtLeast, Bool.and_eq_true, decide_eq_true_eq] at h3
  simp [art18, Experience.selfEmployedOrManager, Experience.employedBasis,
    Experience.trainingAtLeast, h1, h3.1]
  omega

/-! ## Title III, Chapter III: automatic recognition -/

/-- Art. 21: the sectoral professions with automatic recognition modelled here (basic training). -/
inductive Profession where
  | doctor | nurse | dentist | veterinarian | midwife | pharmacist | architect
  deriving Repr, DecidableEq

/-- Arts. 24, 31, 34, 38, 40, 41, 44 and 46: the training relied on. Durations are full-time
    equivalents (Art. 22(a)). For architects, `months` counts the study only. -/
structure Training where
  /-- Duration of the training (for pharmacists including the traineeship). -/
  months : Nat
  /-- Hours of theoretical and practical (or clinical) training. -/
  hours : Nat := 0
  /-- Art. 31(3): hours of theoretical training. -/
  theoryHours : Nat := 0
  /-- Arts. 31(3) and 41(1)(a): hours of clinical training. -/
  clinicalHours : Nat := 0
  /-- Arts. 31(1) and 40(2)(a): years of general education before admission. -/
  generalEducationYears : Nat := 12
  /-- Arts. 24(1), 34(1), 38(2), 44(1): admission on a diploma giving access to university. -/
  universityAccess : Bool := true
  /-- Art. 44(2)(a): months of full-time theoretical and practical training at university. -/
  universityMonths : Nat := 0
  /-- Arts. 44(2)(b) and 46(1)(b): months of traineeship. -/
  traineeshipMonths : Nat := 0
  /-- Art. 46(4): the traineeship started after the first three years of study. -/
  traineeshipAfterThirdYear : Bool := true
  /-- Arts. 40(2)(b), 41(1)(b) and (c): the midwife holds a nurse qualification (point 5.2.2). -/
  nurseQualified : Bool := false
  /-- Art. 41(1)(c) and (2): certificate of one year's professional practice as a midwife. -/
  practiceCertificate : Bool := false
  /-- Art. 43(1a): start of the training. -/
  started : Date := ⟨2020, 9, 1⟩
  /-- Art. 21(6) with Arts. 24(3), 31(6), (7), 34(3), 38(3), 40(3), 44(3), 46(2) and Annex V:
      the programme, knowledge, skills and competences are attested. -/
  contentAttested : Bool := true
  deriving Repr, DecidableEq

/-- Art. 43(1a): 18 January 2016, before which route I midwife training could admit students after
    ten years of general education. -/
def midwifeOldAdmissionCutoff : Date := ⟨2016, 1, 18⟩

/-- Art. 40(1)(a) and (2)(a), with Art. 43(1a): midwife route I. -/
def midwifeRouteI (t : Training) : Bool :=
  (decide (12 ≤ t.generalEducationYears) ||
    (decide (t.started < midwifeOldAdmissionCutoff) && decide (10 ≤ t.generalEducationYears))) &&
  decide (36 ≤ t.months)

/-- Art. 40(1)(b) and (2)(b): midwife route II (nurse, 18 months). -/
def midwifeRouteII (t : Training) : Bool :=
  t.nurseQualified && decide (18 ≤ t.months)

/-- Art. 41(1): one of the three criteria for automatic recognition of midwives. -/
def midwifeArt41 (t : Training) : Bool :=
  (decide (36 ≤ t.months) && decide (4600 ≤ t.hours) &&
    decide (4600 ≤ 3 * t.clinicalHours)) ||
  (t.nurseQualified && decide (24 ≤ t.months) && decide (3600 ≤ t.hours)) ||
  (t.nurseQualified && decide (18 ≤ t.months) && decide (3000 ≤ t.hours) &&
    t.practiceCertificate)

/-- Arts. 24, 31, 34, 38, 40 and 41, 44 and 46: the minimum training conditions. -/
def meetsMinimum : Profession → Training → Bool
  | .doctor, t => t.contentAttested && t.universityAccess && decide (60 ≤ t.months) &&
      decide (5500 ≤ t.hours)
  | .nurse, t => t.contentAttested && decide (10 ≤ t.generalEducationYears) &&
      decide (36 ≤ t.months) && decide (4600 ≤ t.hours) &&
      decide (4600 ≤ 3 * t.theoryHours) &&
      decide (4600 ≤ 2 * t.clinicalHours)
  | .dentist, t => t.contentAttested && t.universityAccess && decide (60 ≤ t.months) &&
      decide (5000 ≤ t.hours)
  | .veterinarian, t => t.contentAttested && t.universityAccess && decide (60 ≤ t.months)
  | .midwife, t => t.contentAttested && (midwifeRouteI t || midwifeRouteII t) && midwifeArt41 t
  | .pharmacist, t => t.contentAttested && t.universityAccess && decide (60 ≤ t.months) &&
      decide (48 ≤ t.universityMonths) && decide (6 ≤ t.traineeshipMonths)
  | .architect, t => t.contentAttested &&
      (decide (60 ≤ t.months) ||
        (decide (48 ≤ t.months) && decide (24 ≤ t.traineeshipMonths) &&
          t.traineeshipAfterThirdYear))

/-- Arts. 24(2), 31(3), 34(2), 38(1), 40(1)(b), 44(2), 46(1)(b): the shortest duration in months
    with which each profession can meet the minimum conditions. -/
def minMonths : Profession → Nat
  | .doctor => 60 | .nurse => 36 | .dentist => 60 | .veterinarian => 60
  | .midwife => 18 | .pharmacist => 60 | .architect => 48

/-- Arts. 24(2), 31(3), 34(2), 41(1)(c): minimum hours, where the Directive sets any. -/
def minHours : Profession → Nat
  | .doctor => 5500 | .nurse => 4600 | .dentist => 5000 | .midwife => 3000 | _ => 0

/-- Art. 21(1) and (3): training shorter than the minimum duration never meets the minimum
    conditions, whatever the hours. -/
theorem below_minimum_months (p : Profession) (t : Training) (h : t.months < minMonths p) :
    meetsMinimum p t = false := by
  cases p <;>
    simp only [minMonths] at h <;>
    simp [meetsMinimum, midwifeRouteI, midwifeRouteII, midwifeArt41] <;>
    omega

/-- Arts. 24(2), 31(3), 34(2), 41(1): training with fewer hours than the minimum never meets the
    minimum conditions. -/
theorem below_minimum_hours (p : Profession) (t : Training) (h : t.hours < minHours p) :
    meetsMinimum p t = false := by
  cases p <;>
    simp only [minHours] at h <;>
    simp [meetsMinimum, midwifeArt41] <;>
    omega

/-- Art. 24(2): counterexample: 6 000 hours (more than 5 500) in four years do not make a doctor;
    hours do not replace years. -/
theorem doctor_hours_not_years :
    meetsMinimum .doctor { months := 48, hours := 6000 } = false := by decide

/-- Art. 24(2): non-vacuity witness: six years and 5 500 hours meet the minimum. -/
theorem doctor_witness :
    meetsMinimum .doctor { months := 72, hours := 5500 } = true := by decide

/-- Art. 46(1): four years of study meet the minimum only with two years of traineeship. -/
theorem architect_four_years :
    meetsMinimum .architect { months := 48 } = false ∧
    meetsMinimum .architect { months := 48, traineeshipMonths := 24 } = true := by decide

/-- Art. 23(3) to (5): former States whose qualifications are covered (the former German
    Democratic Republic of Art. 23(2) is not modelled). -/
inductive FormerState where
  | czechoslovakia | estonia | latvia | lithuania | slovenia | croatia
  deriving Repr, DecidableEq

/-- Art. 23(3) to (5): training must have commenced before these dates. -/
def formerStateCutoff : FormerState → Date
  | .czechoslovakia => ⟨1993, 1, 1⟩
  | .estonia => ⟨1991, 8, 20⟩
  | .latvia => ⟨1991, 8, 21⟩
  | .lithuania => ⟨1990, 3, 11⟩
  | .slovenia => ⟨1991, 6, 25⟩
  | .croatia => ⟨1991, 10, 8⟩

/-- Art. 23: the basis of acquired rights: the general rule of Art. 23(1) with the reference date
    of Annex V for the profession and State, or a former State under Art. 23(3) to (5). -/
inductive AcquiredBasis where
  | general (referenceDate : Date)
  | formerState (s : FormerState)
  deriving Repr, DecidableEq

/-- Art. 23(1), (3), (4), (5): acquired rights for training that does not meet the minimum. -/
structure AcquiredRights where
  /-- The paragraph of Art. 23 relied on. -/
  basis : AcquiredBasis
  /-- Start of the training. -/
  trainingStarted : Date
  /-- Consecutive years of effective and lawful practice attested for the five years (seven for
      Estonian veterinary surgeons) before the certificate. -/
  consecutiveYears : Nat
  deriving Repr, DecidableEq

/-- Art. 23(1), (3) to (5): the date before which the training must have begun. -/
def AcquiredRights.cutoff (r : AcquiredRights) : Date :=
  match r.basis with
  | .general d => d
  | .formerState s => formerStateCutoff s

/-- Art. 23(1) lists doctors, nurses, dentists, veterinary surgeons, midwives and pharmacists (not
    architects); Art. 23(3) (former Czechoslovakia) does not list dental practitioners; Art. 23(4)
    and (5) list all seven professions. -/
def AcquiredRights.covers (r : AcquiredRights) (p : Profession) : Bool :=
  match r.basis with
  | .general _ => p != .architect
  | .formerState .czechoslovakia => p != .dentist
  | .formerState _ => true

/-- Art. 23(1), (3) to (5): three consecutive years in the last five, or five in the last seven
    for Estonian veterinary surgeons (Art. 23(4), third subparagraph). -/
def AcquiredRights.requiredYears (r : AcquiredRights) (p : Profession) : Nat :=
  if r.basis = .formerState .estonia ∧ p = .veterinarian then 5 else 3

/-- Art. 23(1), (3) to (5): the profession is covered, the training began before the cut-off and
    the certificate attests the required consecutive years of practice. -/
def AcquiredRights.holds (r : AcquiredRights) (p : Profession) : Bool :=
  r.covers p && decide (r.trainingStarted < r.cutoff) &&
    decide (r.requiredYears p ≤ r.consecutiveYears)

/-- Arts. 21(1), 21(3) and 23: automatic recognition, by the minimum conditions or by acquired
    rights. -/
def automaticRecognition (p : Profession) (t : Training) (acq : Option AcquiredRights) : Bool :=
  meetsMinimum p t ||
    match acq with
    | some r => r.holds p
    | none => false

/-- Art. 23(1): architects have no acquired rights under the general rule. -/
theorem no_general_acquired_rights_for_architects (d started : Date) (y : Nat) :
    AcquiredRights.holds ⟨.general d, started, y⟩ .architect = false := by
  simp [AcquiredRights.holds, AcquiredRights.covers]

/-- Arts. 21 and 23: training below the minimum duration is recognised automatically only through
    acquired rights. -/
theorem below_minimum_needs_acquired_rights (p : Profession) (t : Training)
    (acq : Option AcquiredRights) (h : t.months < minMonths p)
    (hr : automaticRecognition p t acq = true) : ∃ r, acq = some r ∧ r.holds p = true := by
  unfold automaticRecognition at hr
  rw [below_minimum_months p t h, Bool.false_or] at hr
  cases acq with
  | none => simp at hr
  | some r => exact ⟨r, rfl, hr⟩

/-- Art. 21(4): a Member State may decline to give effect to a pharmacist's qualification for
    setting up a new pharmacy (open for less than three years) where pharmacies are not subject to
    territorial restrictions, except for pharmacists already recognised for other purposes with
    three consecutive years of practice in that State. -/
def mayRefuseNewPharmacy (stateUsesDerogation : Bool) (monthsOpen : Option Nat)
    (recognisedForOtherPurposes : Bool) (yearsPracticeInHost : Nat) : Bool :=
  let isNew := match monthsOpen with
    | none => true
    | some m => decide (m < 36)
  stateUsesDerogation && isNew &&
    !(recognisedForOtherPurposes && decide (3 ≤ yearsPracticeInHost))

/-! ## Procedure (Art. 51) -/

/-- Art. 51(2): the chapter of Title III under which the application falls. -/
inductive Chapter where
  | generalSystem
  | experience
  | automatic
  | commonTraining
  deriving Repr, DecidableEq

/-- Art. 51(2): the one-month extension is available for Chapters I and II only. -/
def Chapter.extendable : Chapter → Bool
  | .generalSystem | .experience => true
  | _ => false

/-- Art. 51(1): acknowledgement of receipt within one month of receipt. -/
def ackDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-- Art. 51(2): decision within three months of the complete file, extended by one month (from the
    expiry of the three months) in Chapters I and II when the authority extends. -/
def decisionDeadline (hol : List Date) (complete : Date) (c : Chapter) (extended : Bool) : Nat :=
  let base := periodEnd hol complete (.months 3)
  if extended && c.extendable then periodEnd hol (Date.ofDays base) (.months 1) else base

/-- Art. 51(2): automatic recognition (Chapter III) cannot be extended. -/
theorem decisionDeadline_automatic (hol : List Date) (complete : Date) (e : Bool) :
    decisionDeadline hol complete .automatic e = periodEnd hol complete (.months 3) := by
  simp [decisionDeadline, Chapter.extendable]

/-- Art. 51(2): an extension never shortens the deadline. -/
theorem decisionDeadline_extension_ge (hol : List Date) (complete : Date) (c : Chapter) (e : Bool) :
    periodEnd hol complete (.months 3) ≤ decisionDeadline hol complete c e := by
  unfold decisionDeadline
  split
  · exact le_periodEnd_from hol _ 1
  · exact Nat.le_refl _

/-- Art. 51(1) and (2): when the file is completed on or after receipt, the acknowledgement
    deadline comes no later than the decision deadline. -/
theorem ack_le_decision (hol : List Date) {receipt complete : Date} (hr : receipt.Valid)
    (hc : complete.Valid) (h : receipt ≤ complete) (c : Chapter) (e : Bool) :
    ackDeadline hol receipt ≤ decisionDeadline hol complete c e := by
  have h1 := periodEnd_months_le hol hr (m := 1) (n := 3) (by omega) (by omega)
  have h2 := periodEnd_mono hr hc h hol (.months 3)
  have h3 := decisionDeadline_extension_ge hol complete c e
  unfold ackDeadline
  omega

/-! ## European Professional Card (Arts. 4b to 4d) -/

/-- Art. 4b(3): the home State acknowledges receipt and asks for missing documents within one
    week. -/
def epcAckDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.weeks 1)

/-- Arts. 4c(1) and 4d(1): the processing period starts on receipt of the missing documents or,
    if none were requested, on the expiry of the one-week period (last day under Reg. 1182/71
    Art. 3(2)(c), before Art. 3(4)). -/
def epcClockStart (received : Date) (missingDocs : Option Date) : Date :=
  match missingDocs with
  | some d => d
  | none => Date.ofDays ((Period.weeks 1).lastDay received)

/-- Art. 4c(1): the home State issues the card for services (other than Art. 7(4)) within three
    weeks. -/
def epcServicesDeadline (hol : List Date) (received : Date) (missingDocs : Option Date) : Nat :=
  periodEnd hol (epcClockStart received missingDocs) (.weeks 3)

/-- Art. 4d(1): the home State verifies the file and transmits it within one month. -/
def epcHomeDeadline (hol : List Date) (received : Date) (missingDocs : Option Date) : Nat :=
  periodEnd hol (epcClockStart received missingDocs) (.months 1)

/-- Art. 4d(2) and (3): the host's base period: one month in the cases of Arts. 16, 21, 49a and
    49b, two months in the cases of Arts. 7(4) and 14. -/
inductive EpcHostCase where
  | automaticOrExperience
  | compensationOrCheck
  deriving Repr, DecidableEq

/-- Art. 4d(2) and (3): months of the host's base period. -/
def EpcHostCase.months : EpcHostCase → Nat
  | .automaticOrExperience => 1
  | .compensationOrCheck => 2

/-- Art. 4d(5), second subparagraph: two-week extensions, at most two (one repetition). -/
def epcExtensions (requested : Nat) : Nat := min requested 2

/-- Art. 4d(2), (3) and (5): the host's decision deadline from receipt of the transmitted
    application, with extensions; Art. 3(4) of Reg. 1182/71 moves it to a working day. -/
def epcHostDeadline (hol : List Date) (transmitted : Date) (c : EpcHostCase)
    (extensions : Nat) : Nat :=
  nextWorkingDay hol ((Period.months c.months).lastDay transmitted + 14 * epcExtensions extensions)

/-- Art. 4d(5): more than two extensions are of no effect. -/
theorem epcHostDeadline_cap (hol : List Date) (t : Date) (c : EpcHostCase) (n : Nat)
    (h : 2 ≤ n) : epcHostDeadline hol t c n = epcHostDeadline hol t c 2 := by
  simp only [epcHostDeadline, epcExtensions, Nat.min_eq_right h, Nat.min_self]

/-- Art. 4d(5): an extension never shortens the host's deadline. -/
theorem epcHostDeadline_mono (hol : List Date) (t : Date) (c : EpcHostCase) {m n : Nat}
    (h : m ≤ n) : epcHostDeadline hol t c m ≤ epcHostDeadline hol t c n := by
  unfold epcHostDeadline epcExtensions
  apply nextWorkingDay_mono
  omega

/-- Art. 4d(5), first subparagraph: if the host does not decide within the deadline, the card is
    deemed issued (from the day after the deadline). -/
def epcDeemedIssued (hol : List Date) (transmitted : Date) (c : EpcHostCase) (extensions : Nat)
    (decided : Bool) (day : Date) : Bool :=
  !decided && decide (epcHostDeadline hol transmitted c extensions < day.toDays)

/-- Art. 65 of 32005L0036: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art65Addressees : List String := ["Member States"]

end EuLaw.Social.ProfessionalQualifications

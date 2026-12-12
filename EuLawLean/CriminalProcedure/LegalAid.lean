import EuLawLean.Time.Calendar
import EuLawLean.CriminalProcedure.AccessToLawyer

/-!
# Directive (EU) 2016/1919: legal aid in criminal proceedings and in EAW proceedings

Source: Directive (EU) 2016/1919 of the European Parliament and of the Council of 26 October 2016
on legal aid for suspects and accused persons in criminal proceedings and for requested persons
in European arrest warrant proceedings, OJ L 297, 4.11.2016, p. 1, ELI
<http://data.europa.eu/eli/dir/2016/1919/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32016L1919>). Version used: the consolidated
version `02016L1919-20161104`, which incorporates the corrigendum OJ L 91, 5.4.2017, p. 40 (marked
C1 in the consolidated text: it corrects the dates of Art. 10(1), Art. 10(2) and Art. 12(1), which
read 5 May 2021, 5 May 2022 and 5 May 2019). CELLAR records no amending act.

The Directive complements Directive 2013/48/EU (Art. 1(2)); its scope presupposes a right of
access to a lawyer under that Directive (Art. 2(1) and (2)). The scope test, the minor-offence
types, the forum and the list of investigative acts are therefore reused from
`CriminalProcedure/AccessToLawyer`.

## Checked figures and rules

* Art. 1: legal aid for suspects and accused persons, and for requested persons in EAW
  proceedings; complements Directives 2013/48 and 2016/800.
* Art. 2(1): suspects and accused persons with a right of access to a lawyer under Directive
  2013/48 who are (a) deprived of liberty, (b) required to be assisted by a lawyer under Union or
  national law, or (c) required or permitted to attend an investigative or evidence-gathering act,
  including as a minimum identity parades, confrontations and reconstructions of the scene of a
  crime. Art. 2(2): requested persons upon arrest in the executing State. Art. 2(3): persons who
  become suspects during questioning, under the same conditions. Art. 2(4): for minor offences
  sanctioned by a non-criminal authority with appeal to a criminal court, or where deprivation of
  liberty cannot be imposed, only the proceedings before a criminal court are covered; in any
  event the Directive applies when a decision on detention is taken and during detention.
* Art. 3: legal aid is funding by a Member State of the assistance of a lawyer.
* Art. 4(1): right to legal aid for persons lacking sufficient resources when the interests of
  justice so require. Art. 4(2): a means test, a merits test, or both. Art. 4(3): factors of the
  means test. Art. 4(4): factors of the merits test; the merits test is deemed met (a) when the
  person is brought before a court or judge to decide on detention and (b) during detention.
  Art. 4(5): legal aid without undue delay and at the latest before questioning or the acts of
  Art. 2(1)(c). Art. 4(6): legal aid only for the proceedings in which the person is suspected.
* Art. 5(1): the executing State grants legal aid from arrest until surrender or until the
  decision not to surrender becomes final. Art. 5(2): the issuing State grants legal aid for an
  EAW issued for a prosecution where the person appoints a lawyer there under Art. 10(4) and (5)
  of Directive 2013/48, in so far as necessary for effective access to justice. Art. 5(3): a means
  test only, under Art. 4(3) mutatis mutandis.
* Art. 6(1): decisions without undue delay, by a competent authority, diligently, respecting the
  rights of the defence. Art. 6(2): written information on refusal in full or in part.
* Art. 7: effective system of adequate quality (7(1)), training (7(2), 7(3)), replacement of the
  assigned lawyer on request where the specific circumstances so justify (7(4)).
* Art. 8: effective remedy for a breach. Art. 9: needs of vulnerable persons taken into account.
* Art. 10: data by 5 May 2021 and every three years; Commission report by 5 May 2022 and every
  three years. Art. 12(1): transposition by 5 May 2019. Art. 13: entry into force on the twentieth
  day after publication (4 November 2016), so 24 November 2016.

## Case law (operative parts read on CELLAR in this run)

* C-530/23 (8 May 2025), point 1: under Arts. 2(1)(b), 4(5) and 9, read with Art. 3(2)(a) to (c)
  and 3(3) of Directive 2013/48, the vulnerability of a suspect must be ascertained and
  acknowledged before questioning or before the investigative or evidence-gathering act, and
  legal aid granted without undue delay and at the latest before them (`vulnerabilityCheckTimely`,
  `grantTimely`). Point 2: under Art. 8, read with Art. 12 of Directive 2013/48, the decision
  assessing potential vulnerability and the decision refusing legal aid to a vulnerable person and
  choosing to question that person without a lawyer must be reasoned and open to an effective
  remedy (`mustBeReasonedAndChallengeable`). The rest of point 2 (no automatic inadmissibility
  of evidence) is not modelled.

## Assumptions

* "Deprived of liberty" (Art. 2(1)(a)) and "detention" (Art. 2(4) and Art. 4(4)(b)) are different
  words. The text-exact rule is that detention, or being brought before the detention court,
  meets the merits test (`detained_meets_merits`, `detentionCourt_meets_merits`). That every
  deprivation of liberty (police custody included) counts as detention is a reading, kept as the
  parameter `DetentionReading` and applied by one helper (`inDetention`) to both Art. 2(4) and
  Art. 4(4)(b): under `.broad` a person deprived of liberty meets the merits test
  (`deprived_meets_merits`) and is in scope whatever the offence (`deprived_in_scope_broad`);
  under `.strict` neither holds (`strict_reading_counterexample`, `strict_reading_scope_gap`).
  The recitals that might settle the point were not in the text read in this run.
* Art. 2(1)(c): the three listed acts are a minimum. Another act is covered only where national
  law extends the right of access to it (the parameter `nationalExtension`).
* Art. 4(2) says "may": a Member State may apply no test at all (`TestRegime.noTest`), which is
  more favourable and preserved by Art. 11.
* The outcome of the means test (Art. 4(3)) and of the merits assessment (Art. 4(4), first
  sentence) are Boolean inputs from the national authority.
* Time points are abstract naturals, later means larger. "Before questioning" (Art. 4(5)) is
  strict: the grant must precede the start of questioning or of the act.
* Art. 5(1): the executing State's period includes the day of surrender or of the final refusal.
* Arts. 6 to 9 are qualitative duties modelled as Boolean inputs.
* The recitals on Protocols No 21 and No 22 are not in the consolidated text read in this run, so
  the Member States bound by the Directive are not modelled.

Pending proposals were not checked against their text; none is modelled.

Not modelled: Art. 1(2) and Art. 11 (non-regression), Art. 7(2) and (3) (training), Art. 12(2)
and Art. 14 as rules with no computable content, and national legal aid schemes.
-/

namespace EuLaw.CriminalProcedure.LegalAid

open EuLaw.Time
open EuLaw.CriminalProcedure.AccessToLawyer (MinorOffence Forum InvestigativeAct minOpt)

/-! ## Art. 1: beneficiaries -/

/-- Art. 1(1): the two classes of beneficiaries. -/
inductive Beneficiary where
  /-- Art. 1(1)(a): a suspect or accused person in criminal proceedings. -/
  | suspectOrAccused
  /-- Art. 1(1)(b): a requested person in EAW proceedings under Framework Decision
      2002/584/JHA. -/
  | requested
  deriving DecidableEq, Repr

/-! ## Art. 2: scope -/

/-- Art. 2(1)(c): an act is covered if it is one of the minimum list (identity parade,
    confrontation, reconstruction) or national law extends the right of access to it. -/
def actCovered (a : InvestigativeAct) (nationalExtension : Bool) : Bool :=
  a != .other || nationalExtension

/-- Art. 2(4), last subparagraph, and Art. 4(4)(b): the reading of "detention" (see Assumptions). -/
inductive DetentionReading where
  /-- Every deprivation of liberty, police custody included, is detention. -/
  | broad
  /-- Only detention in the strict sense (ordered by a court or judge). -/
  | strict
  deriving DecidableEq, Repr

/-- Art. 2(4), last subparagraph, and Art. 4(4)(b): the person is in detention, on the reading
    `r`; the same helper serves both articles, which use the same word. -/
def inDetention (r : DetentionReading) (detained deprived : Bool) : Bool :=
  detained || (r == .broad && deprived)

/-- Art. 2(1) to (4): the facts of a criminal case relevant to scope. -/
structure Situation where
  /-- Art. 2(1) and (3): phase of the proceedings (as in Directive 2013/48; a person who becomes
      a suspect during questioning is in the ongoing phase from then on). -/
  phase : RightToInformation.Phase
  /-- Art. 2(4): the minor-offence type. -/
  minor : MinorOffence
  /-- Art. 2(4): the forum of the current step. -/
  forum : Forum
  /-- Art. 2(1)(a): the person is deprived of liberty. -/
  deprivedOfLiberty : Bool
  /-- Art. 2(1)(b): the person is required to be assisted by a lawyer by Union or national
      law. -/
  lawyerRequired : Bool
  /-- Art. 2(1)(c): the act the person is required or permitted to attend, if any. -/
  attends : Option InvestigativeAct
  /-- Art. 2(1)(c): national law extends the right of access to acts outside the minimum
      list. -/
  nationalExtension : Bool
  /-- Art. 2(4), last subparagraph: a decision on detention is being taken. -/
  detentionDecision : Bool
  /-- Art. 2(4), last subparagraph: the person is in detention. -/
  detained : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(c): the person attends a covered act. -/
def Situation.attendsCoveredAct (s : Situation) : Bool :=
  match s.attends with
  | some a => actCovered a s.nationalExtension
  | none => false

/-- Art. 2(1)(a) to (c): one of the three gateways. -/
def Situation.gateway (s : Situation) : Bool :=
  s.deprivedOfLiberty || s.lawyerRequired || s.attendsCoveredAct

/-- Art. 2(4): the minor-offence limitation is satisfied: not a minor offence of Art. 2(4)(a)
    or (b), a step before a criminal court, or a detention stage (last subparagraph). -/
def Situation.minorOk (r : DetentionReading) (s : Situation) : Bool :=
  s.minor == .notMinor || s.forum == .criminalCourt || s.detentionDecision ||
    inDetention r s.detained s.deprivedOfLiberty

/-- Art. 2(1), (3) and (4): the Directive applies: a right of access to a lawyer under
    Directive 2013/48 (`AccessToLawyer.applies`), one of the gateways, and the minor-offence
    limitation of this Directive. -/
def Situation.inScope (r : DetentionReading) (s : Situation) : Bool :=
  AccessToLawyer.applies s.phase s.minor s.forum s.deprivedOfLiberty && s.gateway &&
    s.minorOk r

/-- Art. 2(2): in EAW proceedings the Directive applies upon arrest in the executing State
    (reusing Directive 2013/48, Art. 2(2)). -/
def appliesEAW (arrestedInExecutingState : Bool) : Bool :=
  AccessToLawyer.appliesEAW arrestedInExecutingState

/-- Art. 2(4), last subparagraph: a detained person in the ongoing phase is in scope whatever
    the offence and forum. -/
theorem detained_in_scope (r : DetentionReading) (s : Situation) (hp : s.phase = .ongoing)
    (hd : s.detained = true) (hl : s.deprivedOfLiberty = true) : s.inScope r = true := by
  have h1 : AccessToLawyer.applies s.phase s.minor s.forum s.deprivedOfLiberty = true := by
    rw [hp, hl]; exact AccessToLawyer.applies_of_deprived _ _
  unfold Situation.inScope Situation.gateway Situation.minorOk inDetention
  rw [h1]; simp [hd, hl]

/-- Art. 2(1)(a) and 2(4) on the broad reading of detention: anyone deprived of liberty in the
    ongoing phase is in scope whatever the offence and forum. -/
theorem deprived_in_scope_broad (s : Situation) (hp : s.phase = .ongoing)
    (hl : s.deprivedOfLiberty = true) : s.inScope .broad = true := by
  have h1 : AccessToLawyer.applies s.phase s.minor s.forum s.deprivedOfLiberty = true := by
    rw [hp, hl]; exact AccessToLawyer.applies_of_deprived _ _
  unfold Situation.inScope Situation.gateway Situation.minorOk inDetention
  rw [h1]; simp [hl]

/-- Art. 2(4): a person held briefly by the police for a minor offence sanctioned by a
    non-criminal authority, with no detention decision. -/
def minorOffenceCustody : Situation :=
  { phase := .ongoing, minor := .nonCriminalAuthority, forum := .otherAuthority,
    deprivedOfLiberty := true, lawyerRequired := false, attends := none,
    nationalExtension := false, detentionDecision := false, detained := false }

/-- Art. 2(4): on the strict reading of detention, `minorOffenceCustody` has a right of access to
    a lawyer under Directive 2013/48 (whose Art. 2(4) override covers every deprivation of
    liberty) but is outside this Directive. -/
theorem strict_reading_scope_gap :
    AccessToLawyer.applies minorOffenceCustody.phase minorOffenceCustody.minor
        minorOffenceCustody.forum minorOffenceCustody.deprivedOfLiberty = true ∧
      minorOffenceCustody.inScope .strict = false ∧ minorOffenceCustody.inScope .broad = true := by
  decide

/-- Art. 2(1): nothing applies before the person is made aware of the suspicion. -/
theorem not_in_scope_before_awareness (r : DetentionReading) (s : Situation)
    (hp : s.phase = .beforeAwareness) : s.inScope r = false := by
  simp [Situation.inScope, hp, AccessToLawyer.not_applies_before_awareness]

/-- Art. 2(1)(c): the three listed acts are always covered. -/
theorem listed_act_covered (a : InvestigativeAct) (ha : a ≠ .other) (e : Bool) :
    actCovered a e = true := by
  cases a <;> simp_all [actCovered]

/-! ## Art. 3: definition -/

/-- Art. 3: legal aid is funding by a Member State of the assistance of a lawyer; Art. 6(2)
    distinguishes refusal in full or in part, so a grant is full or partial. -/
inductive Outcome where
  /-- Art. 3: the assistance of the lawyer is funded in full. -/
  | granted
  /-- Art. 6(2): the request is refused in part. -/
  | refusedInPart
  /-- Art. 6(2): the request is refused in full. -/
  | refusedInFull
  deriving DecidableEq, Repr

/-- Art. 6(2): the outcome is a refusal, in full or in part. -/
def Outcome.isRefusal : Outcome → Bool
  | .granted => false
  | .refusedInPart => true
  | .refusedInFull => true

/-! ## Art. 4: legal aid in criminal proceedings -/

/-- Art. 4(2): the tests a Member State applies. -/
inductive TestRegime where
  /-- Art. 4(2): no test (assumption: "may" allows it). -/
  | noTest
  /-- Art. 4(2) and (3): a means test only. -/
  | meansOnly
  /-- Art. 4(2) and (4): a merits test only. -/
  | meritsOnly
  /-- Art. 4(2): both tests. -/
  | both
  deriving DecidableEq, Repr

/-- Art. 4(2): the regime uses a means test. -/
def TestRegime.usesMeans : TestRegime → Bool
  | .meansOnly => true
  | .both => true
  | _ => false

/-- Art. 4(2): the regime uses a merits test. -/
def TestRegime.usesMerits : TestRegime → Bool
  | .meritsOnly => true
  | .both => true
  | _ => false

/-- Art. 4(1), (3) and (4): the facts of an application for legal aid. -/
structure Applicant where
  /-- Art. 4(1) and (3): the means test finds that the person lacks sufficient resources. -/
  lacksResources : Bool
  /-- Art. 4(4), first sentence: seriousness of the offence, complexity of the case and severity
      of the sanction lead the authority to find that the interests of justice require aid. -/
  interestsOfJustice : Bool
  /-- Art. 4(4)(a): brought before a court or judge to decide on detention. -/
  beforeDetentionCourt : Bool
  /-- Art. 4(4)(b): in detention. -/
  detained : Bool
  /-- Art. 2(1)(a): deprived of liberty. -/
  deprivedOfLiberty : Bool
  deriving DecidableEq, Repr

/-- Art. 4(4): the merits test is met: on the assessment, or deemed met in the situations of
    points (a) and (b). -/
def meritsMet (r : DetentionReading) (a : Applicant) : Bool :=
  a.interestsOfJustice || a.beforeDetentionCourt || inDetention r a.detained a.deprivedOfLiberty

/-- Art. 4(1) and (2): entitlement to legal aid under the regime applied. -/
def entitled (t : TestRegime) (r : DetentionReading) (a : Applicant) : Bool :=
  (!t.usesMeans || a.lacksResources) && (!t.usesMerits || meritsMet r a)

/-- Art. 4(4)(b): a detained person always meets the merits test, on any reading. -/
theorem detained_meets_merits (r : DetentionReading) (a : Applicant) (h : a.detained = true) :
    meritsMet r a = true := by
  simp [meritsMet, inDetention, h]

/-- Art. 4(4)(a): a person brought before the detention court always meets the merits test. -/
theorem detentionCourt_meets_merits (r : DetentionReading) (a : Applicant)
    (h : a.beforeDetentionCourt = true) : meritsMet r a = true := by
  simp [meritsMet, inDetention, h]

/-- Art. 4(4)(b) on the broad reading: a person deprived of liberty always meets the merits
    test. -/
theorem deprived_meets_merits (a : Applicant) (h : a.deprivedOfLiberty = true) :
    meritsMet .broad a = true := by
  simp [meritsMet, inDetention, h]

/-- Art. 4(4): a person in police custody but not in detention in the strict sense, with a
    negative merits assessment, does not meet the merits test on the strict reading. -/
def policeCustodyOnly : Applicant :=
  ⟨true, false, false, false, true⟩

/-- Art. 4(4): counterexample showing that `deprived_meets_merits` depends on the reading. -/
theorem strict_reading_counterexample :
    policeCustodyOnly.deprivedOfLiberty = true ∧ meritsMet .strict policeCustodyOnly = false := by
  decide

/-- Art. 4(1) and (4): a detained person with sufficient resources, under a means test. -/
def detainedWithResources : Applicant :=
  ⟨false, false, false, true, true⟩

/-- Art. 4(4) deems only the merits test met: a detained person with sufficient resources is not
    entitled where a means test applies. -/
theorem detention_not_enough_under_means (t : TestRegime) (ht : t.usesMeans = true)
    (r : DetentionReading) : entitled t r detainedWithResources = false := by
  simp [entitled, ht, detainedWithResources]

/-- Art. 4(2) and (4): under a merits test only, a detained person is always entitled. -/
theorem detained_entitled_meritsOnly (r : DetentionReading) (a : Applicant)
    (h : a.detained = true) : entitled .meritsOnly r a = true := by
  simp [entitled, TestRegime.usesMeans, TestRegime.usesMerits, detained_meets_merits r a h]

/-- Art. 4(1) and (4): under both tests, a detained person is entitled if and only if the
    person lacks sufficient resources. -/
theorem detained_entitled_both (r : DetentionReading) (a : Applicant) (h : a.detained = true) :
    entitled .both r a = a.lacksResources := by
  simp [entitled, TestRegime.usesMeans, TestRegime.usesMerits, detained_meets_merits r a h]

/-- Art. 4(2): applying both tests is the strictest regime: entitlement under both implies
    entitlement under any regime. -/
theorem both_strictest (t : TestRegime) (r : DetentionReading) (a : Applicant)
    (h : entitled .both r a = true) : entitled t r a = true := by
  cases t <;>
    simp_all [entitled, TestRegime.usesMeans, TestRegime.usesMerits]

/-- Art. 4(2): with no test, everyone in scope is entitled. -/
theorem noTest_entitled (r : DetentionReading) (a : Applicant) :
    entitled .noTest r a = true := by
  simp [entitled, TestRegime.usesMeans, TestRegime.usesMerits]

/-- Art. 4(4): the broad reading is more favourable than the strict reading. -/
theorem broad_ge_strict (t : TestRegime) (a : Applicant)
    (h : entitled t .strict a = true) : entitled t .broad a = true := by
  obtain ⟨l, i, b, d, p⟩ := a
  revert h
  cases t <;> cases l <;> cases i <;> cases b <;> cases d <;> cases p <;> decide

/-- Art. 4(1): entitlement is monotone in the lack of resources. -/
theorem entitled_mono_resources (t : TestRegime) (r : DetentionReading) (a : Applicant)
    (h : entitled t r a = true) : entitled t r { a with lacksResources := true } = true := by
  cases hm : t.usesMerits <;> cases hn : t.usesMeans <;>
    simp_all [entitled, meritsMet, inDetention]

/-- Art. 4(5): the deadline for the grant: the earliest of the first questioning and the first
    Art. 2(1)(c) act (`minOpt` reused from Directive 2013/48). -/
def grantDeadline (questioning act : Option Nat) : Option Nat := minOpt questioning act

/-- Art. 4(5): the grant is made before the deadline, if there is one. -/
def grantTimely (questioning act grant : Option Nat) : Bool :=
  match grantDeadline questioning act, grant with
  | none, _ => true
  | some d, some g => decide (g < d)
  | some _, none => false

/-- Art. 4(5): a timely grant precedes the questioning. -/
theorem grantTimely_before_questioning {q g : Nat} {act : Option Nat}
    (h : grantTimely (some q) act (some g) = true) : g < q := by
  unfold grantTimely at h
  cases hd : grantDeadline (some q) act with
  | none => simp [grantDeadline, minOpt] at hd; cases act <;> simp at hd
  | some d =>
    rw [hd] at h
    simp at h
    have := AccessToLawyer.minOpt_le hd (Or.inl rfl)
    omega

/-- Art. 4(5): a timely grant precedes the investigative or evidence-gathering act. -/
theorem grantTimely_before_act {x g : Nat} {q : Option Nat}
    (h : grantTimely q (some x) (some g) = true) : g < x := by
  unfold grantTimely at h
  cases hd : grantDeadline q (some x) with
  | none => cases q <;> simp [grantDeadline, minOpt] at hd
  | some d =>
    rw [hd] at h
    simp at h
    have := AccessToLawyer.minOpt_le hd (Or.inr rfl)
    omega

/-- Art. 4(5): a grant is due once questioning is planned; no grant is untimely. -/
theorem no_grant_untimely (q : Nat) (act : Option Nat) :
    grantTimely (some q) act none = false := by
  cases act <;> simp [grantTimely, grantDeadline, minOpt]

/-- Art. 4(5): legal aid is granted without undue delay (an input) and before the deadline. -/
def art4_5Compliant (withoutUndueDelay : Bool) (questioning act grant : Option Nat) : Bool :=
  withoutUndueDelay && grantTimely questioning act grant

/-- Art. 4(5) as read in C-530/23, point 1: the vulnerability of the person is ascertained
    before the same deadline. -/
def vulnerabilityCheckTimely (questioning act assessedAt : Option Nat) : Bool :=
  grantTimely questioning act assessedAt

/-- Art. 4(6): legal aid is used only for the proceedings for which it was granted. -/
def purposeOk (grantedFor usedFor : Nat) : Bool := grantedFor == usedFor

/-! ## Art. 5: European arrest warrant proceedings -/

/-- Art. 5(1): how the EAW proceedings in the executing State stand. -/
inductive EAWStatus where
  /-- Art. 5(1): the proceedings are pending. -/
  | pending
  /-- Art. 5(1): the person was surrendered at the given time. -/
  | surrendered (time : Nat)
  /-- Art. 5(1): the decision not to surrender became final at the given time. -/
  | refusalFinal (time : Nat)
  deriving DecidableEq, Repr

/-- Art. 5(1): the executing State's duty covers time `t` from the arrest until surrender or
    the final refusal. -/
def executingCovers (arrest : Nat) (st : EAWStatus) (t : Nat) : Bool :=
  decide (arrest ≤ t) &&
    match st with
    | .pending => true
    | .surrendered e => decide (t ≤ e)
    | .refusalFinal e => decide (t ≤ e)

/-- Art. 5(1): nothing is covered before the arrest. -/
theorem executing_not_before_arrest (arrest t : Nat) (st : EAWStatus) (h : t < arrest) :
    executingCovers arrest st t = false := by
  have : ¬ arrest ≤ t := by omega
  simp [executingCovers, this]

/-- Art. 5(1): nothing is covered after surrender. -/
theorem executing_ends_on_surrender (arrest e t : Nat) (h : e < t) :
    executingCovers arrest (.surrendered e) t = false := by
  have : ¬ t ≤ e := by omega
  simp [executingCovers, this]

/-- Art. 5(2): purpose of the EAW. -/
inductive EAWPurpose where
  /-- Art. 5(2): conducting a criminal prosecution. -/
  | prosecution
  /-- Execution of a custodial sentence or detention order (outside Art. 5(2)). -/
  | sentence
  deriving DecidableEq, Repr

/-- Art. 5(2): the facts relevant to legal aid in the issuing State. -/
structure IssuingCase where
  /-- Art. 5(2): the purpose of the EAW. -/
  purpose : EAWPurpose
  /-- Art. 5(2): the person exercises the right to appoint a lawyer in the issuing State under
      Art. 10(4) and (5) of Directive 2013/48. -/
  appointsIssuingLawyer : Bool
  /-- Art. 5(2): legal aid is necessary to ensure effective access to justice. -/
  necessary : Bool
  deriving DecidableEq, Repr

/-- Art. 5(3): EAW legal aid may be subject to a means test only (Art. 4(3) mutatis
    mutandis); `meansTest` says whether the State applies one. -/
def eawMeansOk (meansTest : Bool) (a : Applicant) : Bool := !meansTest || a.lacksResources

/-- Art. 5(1) and (3): legal aid in the executing State. -/
def executingAidDue (arrestedUnderEAW meansTest : Bool) (a : Applicant) : Bool :=
  arrestedUnderEAW && eawMeansOk meansTest a

/-- Art. 5(2) and (3): legal aid in the issuing State. -/
def issuingAidDue (c : IssuingCase) (meansTest : Bool) (a : Applicant) : Bool :=
  c.purpose == .prosecution && c.appointsIssuingLawyer && c.necessary && eawMeansOk meansTest a

/-- Art. 5(3): no merits test in EAW proceedings: two applicants with the same resources get
    the same answer whatever their merits. -/
theorem eaw_merits_irrelevant (m : Bool) (a b : Applicant)
    (h : a.lacksResources = b.lacksResources) : eawMeansOk m a = eawMeansOk m b := by
  simp [eawMeansOk, h]

/-- Art. 5(2): no issuing-State aid for an EAW issued to execute a sentence. -/
theorem no_issuing_aid_for_sentence (c : IssuingCase) (hc : c.purpose = .sentence) (m : Bool)
    (a : Applicant) : issuingAidDue c m a = false := by
  simp [issuingAidDue, hc]

/-- Art. 5(2): no issuing-State aid unless a lawyer is appointed there. -/
theorem no_issuing_aid_without_lawyer (c : IssuingCase) (hc : c.appointsIssuingLawyer = false)
    (m : Bool) (a : Applicant) : issuingAidDue c m a = false := by
  simp [issuingAidDue, hc]

/-! ## Art. 6: decisions -/

/-- Art. 6: a decision on legal aid or on the assignment of a lawyer. -/
structure Decision where
  /-- Art. 6(1): taken by a competent authority. -/
  competentAuthority : Bool
  /-- Art. 6(1): taken without undue delay. -/
  withoutUndueDelay : Bool
  /-- Art. 6(1): taken diligently, respecting the rights of the defence. -/
  diligent : Bool
  /-- Art. 6(2): the outcome. -/
  outcome : Outcome
  /-- Art. 6(2): the person was informed in writing. -/
  informedInWriting : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): the decision complies; a refusal in full or in part is notified in
    writing. -/
def Decision.compliant (d : Decision) : Bool :=
  d.competentAuthority && d.withoutUndueDelay && d.diligent &&
    (!d.outcome.isRefusal || d.informedInWriting)

/-- Art. 6(2): a refusal, even in part, without written information never complies. -/
theorem refusal_needs_writing (d : Decision) (hr : d.outcome.isRefusal = true)
    (hw : d.informedInWriting = false) : d.compliant = false := by
  simp [Decision.compliant, hr, hw]

/-! ## Art. 7: quality and replacement of the lawyer -/

/-- Art. 7(1): an effective legal aid system of adequate quality, and services adequate to
    safeguard fairness with respect for the independence of the profession. -/
def art7_1Compliant (effectiveSystem adequateServices : Bool) : Bool :=
  effectiveSystem && adequateServices

/-- Art. 7(4): the assigned lawyer is replaced upon request where the specific circumstances so
    justify. -/
def replacementDue (requested justified : Bool) : Bool := requested && justified

/-- Art. 7(4): no replacement is due without a request. -/
theorem no_replacement_without_request (j : Bool) : replacementDue false j = false := rfl

/-! ## Arts. 8 and 9: remedies and vulnerable persons -/

/-- Art. 8 as read in C-530/23, point 2: decisions that must be reasoned and open to an
    effective remedy. -/
inductive DecisionKind where
  /-- C-530/23, point 2: the assessment of the potential vulnerability of a suspect. -/
  | vulnerabilityAssessment
  /-- C-530/23, point 2: the refusal of legal aid to a vulnerable person, choosing to question
      that person without a lawyer. -/
  | refusalToVulnerable
  /-- Any other decision: the ruling does not address it (Art. 8 still requires a remedy for a
      breach). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8 with C-530/23, point 2: the decision must be reasoned and open to a remedy. -/
def mustBeReasonedAndChallengeable : DecisionKind → Bool
  | .vulnerabilityAssessment => true
  | .refusalToVulnerable => true
  | .other => false

/-- Art. 8: an effective remedy under national law is due for any breach. -/
def remedyDue (breach : Bool) : Bool := breach

/-- Art. 9: the particular needs of vulnerable persons are taken into account. -/
def art9Compliant (vulnerable needsTakenIntoAccount : Bool) : Bool :=
  !vulnerable || needsTakenIntoAccount

/-! ## Arts. 10, 12 and 13: dates -/

/-- Art. 13: publication in the Official Journal (OJ L 297, 4.11.2016). -/
def publication : Date := ⟨2016, 11, 4⟩

/-- Art. 13: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 12(1) (as corrected, C1): transposition deadline, 5 May 2019. -/
def transpositionDeadline : Date := ⟨2019, 5, 5⟩

/-- Art. 10(1) (as corrected, C1): Member States' data, 5 May 2021 and every three years
    thereafter (`k` = 0 for the first). -/
def dataDue (k : Nat) : Date := ⟨2021 + 3 * k, 5, 5⟩

/-- Art. 10(2) (as corrected, C1): Commission report, 5 May 2022 and every three years
    thereafter. -/
def reportDue (k : Nat) : Date := ⟨2022 + 3 * k, 5, 5⟩

/-- Arts. 10, 12 and 13: entry into force, transposition, first data and first report are in
    order. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < dataDue 0 ∧
      dataDue 0 < reportDue 0 := by
  decide

/-! ## Witness -/

/-- Art. 2 and Art. 4(4) (non-vacuity): a suspect held in police custody on a burglary charge,
    questioned by the police. -/
def custodySuspect : Situation :=
  { phase := .ongoing, minor := .notMinor, forum := .otherAuthority, deprivedOfLiberty := true,
    lawyerRequired := false, attends := none, nationalExtension := false,
    detentionDecision := false, detained := false }

/-- Art. 2(1)(a): the witness is in scope (non-vacuity). -/
theorem custodySuspect_in_scope : custodySuspect.inScope .strict = true := by decide

/-- Art. 14 of 32016L1919: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art14Addressees : List String := ["Member States"]

end EuLaw.CriminalProcedure.LegalAid

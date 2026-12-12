import EuLawLean.Social.SocialSecurity

/-!
# Sickness benefits of pension claimants and pensioners in Regulation (EC) No 883/2004

Title III, Chapter 1: Art. 22 (pension claimants) and Section 2, Arts. 23 to 30 (pensioners and
members of their families). The central question is which Member State bears the cost of a
pensioner's benefits in kind, and which may deduct sickness contributions from the pension.

Source: Regulation (EC) No 883/2004 on the coordination of social security systems,
<https://eur-lex.europa.eu/eli/reg/2004/883/oj>, consolidated text `02004R0883-20261101`
retrieved from CELLAR, compared with the previous consolidated text `02004R0883-20190731` and
with Regulation (EU) 2026/2359 (CELEX 32026R2359), which amended it.

## Versions

* Arts. 22 to 29 are unchanged since 2004, except Art. 28(1), in the version of Regulation (EC)
  No 988/2009.
* Art. 30 was replaced by Regulation (EU) 2026/2359; the only change is the mention of
  long-term care contributions. Under Art. 91, third paragraph, point (2)(i), the new version
  applies from 2 November 2028, so on 12 December 2026 the previous version ("sickness,
  maternity and equivalent paternity benefits") applies. Both are modelled and selected by date
  with `versionOn`. Art. 87b(5): the previous Chapter 1 continues to apply to long-term care
  benefits applied for before 2 November 2028.
* Art. 27(1) and (3) apply Arts. 19 and 20 mutatis mutandis. Art. 19(1) (benefits necessary
  "on medical grounds or due to the need for long-term care") and Art. 20(1) (authorisation only
  for the benefits in kind of Art. 1, point (va)(i)) apply in their new version from
  2 November 2028 (Art. 91, third paragraph, point (2)(g) and (h)); both versions are modelled.
* Annexes III and IV as amended by Regulation (EU) 2026/2359 apply from 1 November 2026
  (Art. 91, third paragraph, point (1)(g)); the previous lists are kept for earlier dates.
  Annex V is unchanged.

## What is modelled

1. Arts. 23 to 25: the outcome for a pensioner (the legal basis and the Member State bearing the
   cost of benefits in kind), from the State of residence, the pensions, whether the person is
   entitled under the legislation of residence, whether that legislation is residence based,
   and, for each pension State, whether the person would be entitled there and the length and
   recency of the periods subject to its legislation (Art. 24(2)).
2. Art. 22: the State charged with the benefits in kind of a pension claimant.
3. Art. 26: family members residing in another Member State.
4. Art. 27: stays (Art. 19 mutatis mutandis), stays in the competent State listed in Annex IV
   (Art. 18(1) mutatis mutandis), planned treatment (Art. 20 mutatis mutandis), and the cost
   (paras. 4 and 5).
5. Art. 28: continuation of treatment of retired frontier workers (Annex III for family
   members), the Annex V right, its limit in time, and the cost.
6. Art. 29: the Member State paying sickness cash benefits to pensioners.
7. Art. 30: deductions of contributions only by the State bearing the cost, and no
   residence-based contributions in the cases of Art. 25, in both versions.

## Assumptions

* Each pension State appears once in the list of pensions. `months` is the period during which
  the person was subject to that State's legislation, and `lastSubject` ranks the end of that
  period (a larger number is later).
* Art. 24(2)(b): the longest period is compared among the pension States under whose
  legislation the person would be entitled to benefits in kind; the last-legislation rule breaks
  a tie among the tied States only. If two States are still tied, which Art. 11(1) excludes,
  the first one listed is chosen.
* A person whose only pension comes from the State of residence, and who is entitled there, is
  in a purely national situation. The model gives the same outcome as Art. 23.
* "Entitled under the legislation of the State of residence" means an independent right, not a
  derivative right as a member of the family of an insured person. Art. 32(1) gives an
  independent right based on this Chapter (for example under Art. 24) priority over a derivative
  right, and the reverse where the independent right in the State of residence exists solely on
  the basis of residence; these priority rules are not modelled (Art. 32 belongs to claim #973).
* Art. 25, "to the extent that": when no pension State would grant benefits in kind, the State
  of residence keeps the cost under its own legislation (`Outcome.residual`). It is then
  treated as the institution bearing the cost pursuant to Art. 25 for Arts. 26, 28, 29 and
  30(1): it may levy contributions, and Art. 30(2) does not apply. Art. 27 does not apply, as
  the State of residence pays no pension (Art. 27(1)). The cost is shifted all or nothing; a
  partial shift is not modelled.
* A person with an independent right under the insurance-based legislation of the State of
  residence (for example through voluntary insurance) who receives no pension from it falls
  under none of Arts. 23 to 25 (`Outcome.otherBasis`). No institution then bears a cost under
  Arts. 23 to 26, so Art. 30(1) lets no State deduct sickness contributions from the pensions;
  the contributions due for that other insurance are not modelled.
* Art. 30 in the version applicable until 1 November 2028 does not name long-term care. The
  previous Art. 34(1) said that long-term care benefits in cash "have to be treated as sickness
  benefits", so contributions for long-term care are read as sickness contributions
  (`LtcReading.asSickness`); `LtcReading.literal` gives the other reading.
* Listing in Annex IV or V is read as having opted for it. The Regulation's Annexes list no
  EEA EFTA State and not Switzerland; the adaptations made by the EEA Agreement and the
  Agreement with Switzerland were not read, so those States are treated as not listed.
* Art. 27(2): a pensioner entitled to all benefits in kind in an Annex IV State needs no
  authorisation for treatment there (Art. 20(1), "unless otherwise provided for by this
  Regulation").
* Art. 28(2): the two years are 24 months, not necessarily continuous, within the 60 months
  preceding the effective date of the pension (or the death, Art. 28(3)).

## Not modelled

National law: the conditions of entitlement to benefits in kind under each legislation, the
benefits provided, and the amount of contributions (inputs). Arts. 17 to 21 and 31 to 35 (the
sickness benefits of insured persons; Art. 31 itself, which is only used to switch off Arts. 23
to 30; the priority rules of Art. 32, in particular the second sentence of Art. 32(1), under
which a derivative right prevails over an independent right existing solely on the basis of
residence, which can displace Art. 25), the calculation of cash benefits under Art. 21 applied
by Art. 29, Arts. 33a and 34 (long-term care). Regulation (EC) No 987/2009: Arts. 22 to 32,
in particular Art. 30 (the deductions from several pensions may never exceed those due on the
same amount of pension from the competent State) and Annex 3 (Member States reimbursed on the
basis of fixed amounts, an input for Art. 27(5)). The entries for the United Kingdom in
Annexes III and IV (`MemberState` has no United Kingdom).
-/

namespace EuLaw.Social.PensionersSickness

open EuLaw.Time EuLaw.Social.SocialSecurity

/-! ## Annexes III, IV and V -/

/-- Art. 91, third paragraph, point (1)(g): the Annexes as amended by Regulation (EU) 2026/2359
    apply from 1 November 2026. -/
def annexDate : Date := ⟨2026, 11, 1⟩

/-- Annex III (Art. 18(2), Art. 28(1)) as applicable from 1 May 2014, when the entries for
    Estonia, Spain, Italy, Lithuania, Hungary and the Netherlands ceased to have effect (former
    Art. 87(10a)), until 31 October 2026. Earlier dates are not modelled. -/
def annexIIIBefore : List MemberState := [.DK, .IE, .HR, .FI, .SE]

/-- Annex III from 1 November 2026: Regulation (EU) 2026/2359, Art. 1, deletes the entries for
    Estonia, Spain, Croatia, Italy, Lithuania, Hungary, the Netherlands, Finland and Sweden. -/
def annexIIIFrom2026 : List MemberState := [.DK, .IE]

/-- Annex III on a date. -/
def annexIII (d : Date) : List MemberState :=
  if annexDate ≤ d then annexIIIFrom2026 else annexIIIBefore

/-- Annex IV (Art. 27(2)): more rights for pensioners returning to the competent Member State,
    as in the consolidated text of 31 July 2019, applicable until 31 October 2026. Earlier
    versions are not modelled. -/
def annexIVBefore : List MemberState :=
  [.BE, .BG, .CZ, .DE, .EL, .ES, .FR, .CY, .LU, .HU, .NL, .AT, .PL, .SI, .SE]

/-- Annex IV from 1 November 2026: Regulation (EU) 2026/2359 inserts Estonia, Latvia,
    Lithuania, Malta, Portugal, Romania, Slovakia and Finland (and the United Kingdom). -/
def annexIVFrom2026 : List MemberState :=
  [.BE, .BG, .CZ, .DE, .EE, .EL, .ES, .FR, .CY, .LV, .LT, .LU, .HU, .MT, .NL, .AT, .PL, .PT,
   .RO, .SI, .SK, .FI, .SE]

/-- Annex IV on a date. -/
def annexIV (d : Date) : List MemberState :=
  if annexDate ≤ d then annexIVFrom2026 else annexIVBefore

/-- Annex V (Art. 28(2)): more rights for former frontier workers who return to their previous
    Member State of activity; unchanged since 2004. -/
def annexV : List MemberState := [.BE, .DE, .ES, .FR, .LU, .AT, .PT]

/-- Regulation (EU) 2026/2359 only added States to Annex IV. -/
theorem annexIV_extended : ∀ s ∈ annexIVBefore, s ∈ annexIVFrom2026 := by decide

/-- ... and only removed States from Annex III. -/
theorem annexIII_reduced : ∀ s ∈ annexIIIFrom2026, s ∈ annexIIIBefore := by decide

/-- Art. 27(2): a State listed in Annex IV on a date is still listed later; the amendment of
    2026 never took away the right of pensioners returning to the competent State. -/
theorem annexIV_monotone (d d' : Date) (h : d ≤ d') (s : MemberState) (hs : s ∈ annexIV d) :
    s ∈ annexIV d' := by
  unfold annexIV at hs ⊢
  by_cases h1 : annexDate ≤ d
  · have h2 : annexDate ≤ d' := Nat.le_trans h1 h
    simp only [h1, h2, ↓reduceIte] at hs ⊢
    exact hs
  · simp only [h1, ↓reduceIte] at hs
    split
    · exact annexIV_extended s hs
    · exact hs

/-! ## The pensioner's situation -/

/-- A pension received under the legislation of one Member State. -/
structure PensionSource where
  state : MemberState
  /-- Art. 24(1): the person would be entitled to benefits in kind under this legislation if
      he or she resided in this State (national law, an input). -/
  entitledInKind : Bool
  /-- Art. 24(2)(b): months during which the person was subject to this legislation. -/
  months : Nat
  /-- Art. 24(2)(b): rank of the end of the last period subject to this legislation; a larger
      number is later. -/
  lastSubject : Nat
  deriving DecidableEq, Repr

/-- A person receiving a pension or pensions under the legislation of one or more Member
    States. -/
structure Pensioner where
  residence : MemberState
  pensions : List PensionSource
  /-- Arts. 23 and 24(1): entitled to benefits in kind under the legislation of the State of
      residence by an independent right, not as a member of the family of an insured person
      (national law, an input; Art. 32 priorities not modelled). -/
  entitledInResidence : Bool
  /-- Art. 25: under the legislation of the State of residence the right to benefits in kind is
      not subject to conditions of insurance or of activity. -/
  residenceBasedScheme : Bool
  /-- Art. 31: entitled to benefits under the legislation of a Member State on the basis of an
      activity as an employed or self-employed person; Arts. 23 to 30 then do not apply. -/
  activity : Bool := false
  deriving Repr

/-- The person receives a pension from the State. -/
def paysPension (p : Pensioner) (s : MemberState) : Bool := p.pensions.any (·.state == s)

/-- Art. 24(1) and (2): the pension States, other than the State of residence, under whose
    legislation the person would be entitled to benefits in kind if residing there. -/
def candidates (p : Pensioner) : List PensionSource :=
  p.pensions.filter fun c => c.entitledInKind && c.state != p.residence

/-- Art. 24(2): (a) a single State, or (b) the State whose legislation the person was subject to
    for the longest period and, in a tie, the one to which the person was last subject. -/
def pick : List PensionSource → Option PensionSource
  | [] => none
  | a :: l =>
    match pick l with
    | none => some a
    | some b =>
      if a.months < b.months ∨ (a.months = b.months ∧ a.lastSubject < b.lastSubject) then some b
      else some a

/-- The legal basis of the pensioner's benefits in kind, with the Member State bearing their
    cost. -/
inductive Outcome where
  /-- Art. 23: the State of residence pays a pension and the person is entitled under its
      legislation; it provides the benefits at its own expense. -/
  | art23 (s : MemberState)
  /-- Art. 24: no right in the State of residence; the institution of residence provides the
      benefits at the expense of the pension State `s` chosen under Art. 24(2). -/
  | art24 (s : MemberState)
  /-- Art. 25: residence-based scheme and no pension from the State of residence; the cost is
      borne by the pension State `s` chosen under Art. 24(2). -/
  | art25 (s : MemberState)
  /-- Art. 25, when no pension State would grant benefits in kind: the State of residence keeps
      the cost under its own legislation (assumption). -/
  | residual (s : MemberState)
  /-- Art. 24(1): no right in the State of residence and none in any pension State. -/
  | noRight
  /-- An independent right under the insurance-based legislation of the State of residence,
      which pays no pension: none of Arts. 23 to 25 applies (assumption). -/
  | otherBasis
  /-- Art. 31: entitled on the basis of an activity; Arts. 17 to 21 apply instead. -/
  | activity
  /-- No pension. -/
  | notPensioner
  deriving DecidableEq, Repr

/-- The Member State bearing the cost of benefits in kind under Arts. 23 to 25. -/
def Outcome.bearer : Outcome → Option MemberState
  | .art23 s | .art24 s | .art25 s | .residual s => some s
  | _ => none

/-- Arts. 23 to 25. -/
def outcome (p : Pensioner) : Outcome :=
  if p.activity then .activity
  else if p.pensions.isEmpty then .notPensioner
  else if paysPension p p.residence && p.entitledInResidence then .art23 p.residence
  else if !p.entitledInResidence then
    match pick (candidates p) with
    | some c => .art24 c.state
    | none => .noRight
  else if p.residenceBasedScheme then
    match pick (candidates p) with
    | some c => .art25 c.state
    | none => .residual p.residence
  else .otherBasis

/-- The Member State bearing the cost of the pensioner's benefits in kind in the State of
    residence: "the competent institution responsible for the cost of the benefits in kind
    provided to the pensioner in his/her Member State of residence" of Arts. 26 to 29. -/
def costBearer (p : Pensioner) : Option MemberState := (outcome p).bearer

/-! ### The choice under Art. 24(2) -/

theorem pick_eq_none (l : List PensionSource) : pick l = none ↔ l = [] := by
  cases l with
  | nil => simp [pick]
  | cons a l =>
    simp only [pick, reduceCtorEq, iff_false]
    split
    · simp
    · split <;> simp

theorem pick_mem : ∀ (l : List PensionSource) (b : PensionSource), pick l = some b → b ∈ l
  | [], b, h => by simp [pick] at h
  | a :: l, b, h => by
    simp only [pick] at h
    split at h
    · simp only [Option.some.injEq] at h
      simp [h]
    · rename_i b' hb'
      split at h
      · simp only [Option.some.injEq] at h
        subst h
        exact List.mem_cons_of_mem a (pick_mem l b' hb')
      · simp only [Option.some.injEq] at h
        simp [h]

/-- Art. 24(2)(b): the State chosen has the longest period, and among the States with that
    period it is the one to which the person was last subject. -/
theorem pick_max : ∀ (l : List PensionSource) (b : PensionSource), pick l = some b →
    ∀ c ∈ l, c.months ≤ b.months ∧ (c.months = b.months → c.lastSubject ≤ b.lastSubject)
  | [], b, h => by simp [pick] at h
  | a :: l, b, h => by
    intro c hc
    simp only [pick] at h
    split at h
    · rename_i hn
      have hl : l = [] := (pick_eq_none l).1 hn
      subst hl
      simp only [Option.some.injEq] at h
      subst h
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
      subst hc
      exact ⟨Nat.le_refl _, fun _ => Nat.le_refl _⟩
    · rename_i b' hb'
      have ih := pick_max l b' hb'
      split at h
      · rename_i hcond
        simp only [Option.some.injEq] at h
        subst h
        rcases List.mem_cons.1 hc with rfl | hc
        · refine ⟨by omega, fun _ => by omega⟩
        · exact ih c hc
      · rename_i hcond
        simp only [Option.some.injEq] at h
        subst h
        rcases List.mem_cons.1 hc with rfl | hc
        · exact ⟨Nat.le_refl _, fun _ => Nat.le_refl _⟩
        · obtain ⟨h1, h2⟩ := ih c hc
          refine ⟨by omega, fun he => ?_⟩
          have := h2 (by omega)
          omega

theorem mem_candidates {p : Pensioner} {c : PensionSource} (h : c ∈ candidates p) :
    c ∈ p.pensions ∧ c.entitledInKind = true ∧ c.state ≠ p.residence := by
  simp only [candidates, List.mem_filter, Bool.and_eq_true, bne_iff_ne, ne_eq] at h
  exact ⟨h.1, h.2.1, h.2.2⟩

theorem paysPension_iff (p : Pensioner) (s : MemberState) :
    paysPension p s = true ↔ ∃ c ∈ p.pensions, c.state = s := by
  simp [paysPension]

/-- Under Arts. 24 and 25 the cost bearer comes from the Art. 24(2) choice. -/
theorem outcome_pick (p : Pensioner) (s : MemberState)
    (h : outcome p = .art24 s ∨ outcome p = .art25 s) :
    ∃ c, pick (candidates p) = some c ∧ c.state = s := by
  unfold outcome at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · simp at h
      · split at h
        · split at h
          · rename_i c hc
            simp only [Outcome.art24.injEq, reduceCtorEq, or_false] at h
            exact ⟨c, hc, h⟩
          · simp at h
        · split at h
          · split at h
            · rename_i c hc
              simp only [reduceCtorEq, Outcome.art25.injEq, false_or] at h
              exact ⟨c, hc, h⟩
            · simp at h
          · simp at h

/-- Art. 23 needs a pension from the State of residence. -/
theorem outcome_art23 (p : Pensioner) (s : MemberState) (h : outcome p = .art23 s) :
    s = p.residence ∧ paysPension p p.residence = true ∧ p.entitledInResidence = true := by
  unfold outcome at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · rename_i hc
        simp only [Outcome.art23.injEq] at h
        simp only [Bool.and_eq_true] at hc
        exact ⟨h.symm, hc.1, hc.2⟩
      · split at h
        · split at h <;> simp at h
        · split at h
          · split at h <;> simp at h
          · simp at h

/-! ### Theorems on the cost bearer (Arts. 23 to 25) -/

/-- Art. 23: a pensioner entitled under the legislation of the State of residence, which pays
    him or her a pension, is always covered by that State, whatever the length of the periods
    completed there. -/
theorem art23_residence (p : Pensioner) (ha : p.activity = false)
    (hp : paysPension p p.residence = true) (he : p.entitledInResidence = true) :
    outcome p = .art23 p.residence := by
  have hne : p.pensions.isEmpty = false := by
    obtain ⟨c, hc, _⟩ := (paysPension_iff p p.residence).1 hp
    cases h : p.pensions with
    | nil => simp [h] at hc
    | cons _ _ => rfl
  simp [outcome, ha, hne, hp, he]

/-- Arts. 23 to 25: the cost is always borne by a Member State that pays the person a
    pension. -/
theorem bearer_pays_pension (p : Pensioner) (s : MemberState)
    (h : outcome p = .art23 s ∨ outcome p = .art24 s ∨ outcome p = .art25 s) :
    paysPension p s = true := by
  rcases h with h | h
  · obtain ⟨rfl, hp, _⟩ := outcome_art23 p s h
    exact hp
  · obtain ⟨c, hc, rfl⟩ := outcome_pick p s h
    have := mem_candidates (pick_mem _ _ hc)
    exact (paysPension_iff p c.state).2 ⟨c, this.1, rfl⟩

/-- Arts. 24(1) and 25: the cost bearer is a pension State other than the State of residence
    under whose legislation the person would be entitled to benefits in kind. -/
theorem bearer_entitled (p : Pensioner) (s : MemberState)
    (h : outcome p = .art24 s ∨ outcome p = .art25 s) :
    ∃ c ∈ p.pensions, c.state = s ∧ c.entitledInKind = true ∧ s ≠ p.residence := by
  obtain ⟨c, hc, rfl⟩ := outcome_pick p s h
  obtain ⟨h1, h2, h3⟩ := mem_candidates (pick_mem _ _ hc)
  exact ⟨c, h1, rfl, h2, h3⟩

/-- Art. 24(2)(b): the cost bearer under Arts. 24 and 25 has the longest period among the
    entitled pension States, and among those with the same period it is the last one. -/
theorem bearer_longest (p : Pensioner) (s : MemberState)
    (h : outcome p = .art24 s ∨ outcome p = .art25 s) :
    ∃ c ∈ candidates p, c.state = s ∧ ∀ d ∈ candidates p,
      d.months ≤ c.months ∧ (d.months = c.months → d.lastSubject ≤ c.lastSubject) := by
  obtain ⟨c, hc, rfl⟩ := outcome_pick p s h
  exact ⟨c, pick_mem _ _ hc, rfl, pick_max _ _ hc⟩

/-- Art. 24(2)(b): the State whose legislation applied last does not always bear the cost; the
    longest period comes first. Here Belgium applied last (2018) but France, with 25 years
    against 20, bears the cost. -/
theorem last_legislation_not_decisive :
    ∃ p : Pensioner, ∃ c ∈ candidates p,
      (∀ d ∈ candidates p, d.lastSubject ≤ c.lastSubject) ∧ costBearer p ≠ some c.state :=
  ⟨{ residence := .IT, pensions := [⟨.FR, true, 300, 2010⟩, ⟨.BE, true, 240, 2018⟩],
     entitledInResidence := false, residenceBasedScheme := false },
   ⟨.BE, true, 240, 2018⟩, by decide, by decide, by decide⟩

/-- Art. 30(2) relies on this: under Art. 25 the State of residence never bears the cost. -/
theorem art25_not_residence (p : Pensioner) (s : MemberState) (h : outcome p = .art25 s) :
    s ≠ p.residence := by
  obtain ⟨_, _, _, _, hs⟩ := bearer_entitled p s (Or.inr h)
  exact hs

/-! ## Pension claimants (Art. 22) -/

/-- A person who has claimed a pension. -/
structure Claimant where
  /-- The situation as it would be if the pension claimed were awarded. -/
  awarded : Pensioner
  /-- Art. 22(1): on making the claim, or during its investigation, the person ceases to be
      entitled to benefits in kind under the legislation of the Member State last competent. -/
  ceasesEntitlement : Bool
  /-- Art. 22(1): the person satisfies the insurance conditions of the legislation of the State
      referred to in Art. 22(2). -/
  satisfiesInsuranceConditions : Bool
  deriving Repr

/-- Art. 22: the claimant and the members of his or her family remain entitled to benefits in
    kind under the legislation of the State of residence, chargeable to the State that would
    become competent under Arts. 23 to 25 if the pension were awarded. `none`: Art. 22 gives no
    right. -/
def claimantCharge (c : Claimant) : Option MemberState :=
  if c.ceasesEntitlement && c.satisfiesInsuranceConditions then costBearer c.awarded else none

/-- Art. 22(2): when the pension is awarded the cost stays with the same State. -/
theorem claimant_continuity (c : Claimant) (s : MemberState) (h : claimantCharge c = some s) :
    costBearer c.awarded = some s := by
  unfold claimantCharge at h
  split at h
  · exact h
  · simp at h

/-- Art. 22(1): no right as a claimant without the insurance conditions of the State that would
    become competent. -/
theorem claimant_needs_conditions (c : Claimant) (h : c.satisfiesInsuranceConditions = false) :
    claimantCharge c = none := by
  simp [claimantCharge, h]

/-! ## Members of the family (Arts. 23 to 26) -/

/-- Arts. 23, 24(1), 25 and 26: benefits in kind for the pensioner or a member of the family
    residing in `home`: the institution of `home` provides them under its legislation, at the
    expense of the pensioner's cost bearer (the pair is provider and payer). Art. 26: members of
    the family residing elsewhere are entitled only in so far as the pensioner is entitled. -/
def inKind (p : Pensioner) (home : MemberState) : Option (MemberState × MemberState) :=
  (costBearer p).map fun s => (home, s)

/-! ## Stays and planned treatment (Art. 27) -/

/-- The right of a pensioner or family member staying outside the State of residence. -/
inductive StayRight where
  /-- Art. 27(2) with Art. 18(1): all benefits in kind, from the competent institution at its own
      expense, as though residing in that State. -/
  | full
  /-- Art. 27(1) with Art. 19: the benefits in kind that become necessary during the stay. -/
  | necessary
  /-- Art. 27 does not apply (no stay, or no right under the legislation of a pension State). -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 27(1) and (2) for a person whose home (residence) is `home`, staying in `stay` on date
    `d`. Art. 27(1) requires a right under the legislation of a State that pays a pension
    (Arts. 23 to 25). -/
def stayRight (p : Pensioner) (d : Date) (home stay : MemberState) : StayRight :=
  match outcome p with
  | .art23 s | .art24 s | .art25 s =>
    if stay = home then .outside
    else if stay = s ∧ s ∈ annexIV d then .full
    else .necessary
  | _ => .outside

/-- Art. 19(1) applied by Art. 27(1): the benefit is covered during the stay. Until
    1 November 2028, benefits that become necessary on medical grounds; from
    2 November 2028, also those necessary due to the need for long-term care. With a full right
    (Art. 27(2)) every benefit in kind is covered. -/
def coveredDuringStay (p : Pensioner) (d : Date) (home stay : MemberState)
    (medicallyNecessary longTermCareNeed : Bool) : Bool :=
  match stayRight p d home stay with
  | .full => true
  | .necessary =>
    match versionOn d with
    | .current => medicallyNecessary
    | .reformed => medicallyNecessary || longTermCareNeed
  | .outside => false

/-- Art. 27(3) with Art. 20(1): travelling to another State to receive benefits in kind requires
    authorisation; from 2 November 2028 only for the benefits in kind of Art. 1, point (va)(i),
    not for long-term care benefits in kind. No authorisation is needed where the person has the
    full right of Art. 27(2) in that State (assumption). -/
def authorisationNeeded (p : Pensioner) (d : Date) (home dest : MemberState)
    (longTermCareBenefit : Bool) : Bool :=
  stayRight p d home dest != .full &&
    match versionOn d with
    | .current => true
    | .reformed => !longTermCareBenefit

/-- Art. 20(2), second sentence, applied by Art. 27(3): the authorisation must be granted where
    the treatment is among the benefits provided by the legislation of the State of residence and
    cannot be given there within a medically justifiable time limit; otherwise the competent
    institution decides. -/
def authorisationMandatory (inResidenceBasket timelyInResidence : Bool) : Bool :=
  inResidenceBasket && !timelyInResidence

/-- The kind of benefit in kind received outside the State of residence. -/
inductive StayKind where
  /-- Art. 27(1) or (2). -/
  | stay
  /-- Art. 27(3): planned treatment. -/
  | plannedTreatment
  deriving DecidableEq, Repr

/-- Art. 27(4) and (5): who bears the cost. For planned treatment, if the State where the
    person resides (`home`) has opted for reimbursement on the basis of fixed amounts (Annex 3 to
    Regulation 987/2009, an input), its institution bears the cost and is regarded as the
    competent institution, including for the authorisation. -/
def stayCostBearer (p : Pensioner) (k : StayKind) (home : MemberState) (fixedAmounts : Bool) :
    Option MemberState :=
  match k with
  | .plannedTreatment => if fixedAmounts then some home else costBearer p
  | .stay => costBearer p

/-- Art. 27(2): a pensioner whose cost is borne by the State of residence (Art. 23) never has
    the full right elsewhere. -/
theorem art23_no_full_stay (p : Pensioner) (d : Date) (stay : MemberState)
    (h : outcome p = .art23 p.residence) : stayRight p d p.residence stay ≠ .full := by
  unfold stayRight
  rw [h]
  simp only
  split
  · simp
  · rename_i h1
    split
    · rename_i h2
      exact absurd h2.1 h1
    · simp

/-- Art. 27(2): only the State bearing the cost can give the full right, and only if it is in
    Annex IV. -/
theorem full_stay_bearer (p : Pensioner) (d : Date) (home stay : MemberState)
    (h : stayRight p d home stay = .full) : costBearer p = some stay ∧ stay ∈ annexIV d := by
  unfold stayRight at h
  unfold costBearer
  cases ho : outcome p with
  | art23 s | art24 s | art25 s =>
    rw [ho] at h
    simp only at h
    split at h
    · simp at h
    · split at h
      · rename_i hc
        obtain ⟨rfl, h2⟩ := hc
        exact ⟨rfl, h2⟩
      · simp at h
  | _ => rw [ho] at h; simp at h

/-! ## Retired frontier workers (Art. 28) -/

/-- A former frontier worker (Art. 1(f)) who has retired because of old age or invalidity, or a
    member of the family or survivor of one. -/
structure FormerFrontierWorker where
  /-- Art. 28(1): the State where the person last pursued an activity. -/
  lastActivityState : MemberState
  /-- Art. 28(2): the State where the person pursued the activity as a frontier worker. -/
  frontierState : MemberState
  /-- Art. 28(2) and (3): months of activity as a frontier worker in the five years before the
      effective date of the old-age or invalidity pension (or before the death). -/
  frontierMonths : Nat
  /-- Art. 28(4): the person has since become subject to the legislation of a Member State on
      the basis of an activity. -/
  activeAgain : Bool := false
  deriving DecidableEq, Repr

/-- Art. 28(2): two years. -/
def frontierMonthsRequired : Nat := 24

/-- Art. 28(1): continuation of treatment begun in the State of last activity. For members of
    the family, not if that State is listed in Annex III. Art. 28(5): the cost is borne by
    `costBearer` of the pensioner. -/
def continuationOfTreatment (d : Date) (w : FormerFrontierWorker) (familyMember : Bool)
    (treatmentBegunThere : Bool) : Bool :=
  treatmentBegunThere && (!familyMember || !(w.lastActivityState ∈ annexIII d))

/-- Art. 28(2) to (4): benefits in kind in the former State of frontier activity, if both that
    State and the State bearing the cost (`p` is the situation of the pensioner, or of the
    survivor) are in Annex V. Art. 28(3): a member of the family or survivor must have been
    entitled under Art. 18(2) during those periods (`familyEntitled18_2`; `true` for the former
    frontier worker). Art. 28(5): the cost is borne by `costBearer p`. -/
def annexVRight (p : Pensioner) (w : FormerFrontierWorker) (familyEntitled18_2 : Bool) : Bool :=
  match costBearer p with
  | some s =>
    decide (frontierMonthsRequired ≤ w.frontierMonths) && w.frontierState ∈ annexV &&
      s ∈ annexV && !w.activeAgain && familyEntitled18_2
  | none => false

/-- Art. 28(2): less than two years of frontier work in the last five years gives no right. -/
theorem annexV_needs_two_years (p : Pensioner) (w : FormerFrontierWorker) (e : Bool)
    (h : w.frontierMonths < 24) : annexVRight p w e = false := by
  have : ¬ frontierMonthsRequired ≤ w.frontierMonths := by
    unfold frontierMonthsRequired; omega
  unfold annexVRight
  split <;> simp [this]

/-- Art. 28(2): the State bearing the cost must also be in Annex V. -/
theorem annexV_needs_bearer (p : Pensioner) (w : FormerFrontierWorker) (e : Bool)
    (s : MemberState) (hs : costBearer p = some s) (h : s ∉ annexV) :
    annexVRight p w e = false := by
  simp [annexVRight, hs, h]

/-- Art. 28(4): the right ends once the person is again subject to a legislation on the basis of
    an activity. -/
theorem annexV_ends_with_activity (p : Pensioner) (w : FormerFrontierWorker) (e : Bool)
    (h : w.activeAgain = true) : annexVRight p w e = false := by
  unfold annexVRight
  split <;> simp [h]

/-- Art. 28(1): since 1 November 2026, members of the family of a former frontier worker who
    last worked in Finland or Sweden may continue a treatment begun there. -/
theorem continuation_family_FI_2026 (d : Date) (h : annexDate ≤ d) (w : FormerFrontierWorker)
    (hw : w.lastActivityState = .FI ∨ w.lastActivityState = .SE) :
    continuationOfTreatment d w true true = true := by
  rcases hw with hw | hw <;> simp [continuationOfTreatment, annexIII, h, hw, annexIIIFrom2026]

/-! ## Cash benefits (Art. 29) and contributions (Art. 30) -/

/-- Art. 29: the Member State whose competent institution pays sickness cash benefits to the
    pensioner and the members of the family: that of the institution bearing the cost of
    benefits in kind. -/
def cashBenefitsState (p : Pensioner) : Option MemberState := costBearer p

/-- Arts. 22(2), 26, 27(4), 28(5) and 29(1): one institution throughout the chapter. -/
theorem single_institution (p : Pensioner) (home : MemberState) (f : Bool) :
    cashBenefitsState p = costBearer p ∧ ((inKind p home).map Prod.snd) = costBearer p ∧
    stayCostBearer p .stay home f = costBearer p ∧
    (∀ c : Claimant, c.awarded = p → c.ceasesEntitlement = true →
      c.satisfiesInsuranceConditions = true → claimantCharge c = costBearer p) := by
  refine ⟨rfl, ?_, rfl, ?_⟩
  · unfold inKind
    cases costBearer p <;> rfl
  · intro c h1 h2 h3
    simp [claimantCharge, h1, h2, h3]

/-- The branches whose contributions are concerned. -/
inductive Branch where
  | sickness
  | longTermCare
  | maternity
  /-- Equivalent paternity benefits. -/
  | paternity
  deriving DecidableEq, Repr

/-- How long-term care contributions are read under the version of Art. 30 applicable until
    1 November 2028, which does not name them. -/
inductive LtcReading where
  /-- As sickness contributions (former Art. 34(1): long-term care benefits in cash "have to be
      treated as sickness benefits"); the default. -/
  | asSickness
  /-- Literally: not covered. -/
  | literal
  deriving DecidableEq, Repr

/-- Art. 30(1) and (2): the contributions concerned, in each version. -/
def art30Covers (v : Version) (r : LtcReading) : Branch → Bool
  | .longTermCare => v == .reformed || r == .asSickness
  | _ => true

/-- Art. 30(1): the deduction from the pensions that the institution of State `s` may request
    and recover, `computed s` being the deduction calculated under its legislation: all of it if
    an institution of `s` bears the cost of the benefits under Arts. 23 to 26, nothing
    otherwise. Art. 31: Art. 30 does not apply to a person entitled on the basis of an activity,
    nor (if not covered) to the branch. -/
def allowedDeduction (v : Version) (r : LtcReading) (b : Branch) (p : Pensioner)
    (computed : MemberState → Nat) (s : MemberState) : Nat :=
  if p.activity || !art30Covers v r b then computed s
  else if costBearer p = some s then computed s else 0

/-- Art. 30(1) on a date. -/
def allowedDeductionOn (d : Date) (b : Branch) (p : Pensioner) (computed : MemberState → Nat)
    (s : MemberState) : Nat :=
  allowedDeduction (versionOn d) .asSickness b p computed s

/-- Art. 30(2): contributions due under the legislation of the State of residence by virtue of
    residence (`due`) are not payable in the cases of Art. 25. -/
def residenceContribution (v : Version) (r : LtcReading) (b : Branch) (p : Pensioner)
    (due : Nat) : Nat :=
  match outcome p with
  | .art25 _ => if art30Covers v r b then 0 else due
  | _ => due

/-- The deduction calculated under the legislation of the State bearing the cost. -/
def bearerAmount (p : Pensioner) (computed : MemberState → Nat) : Nat :=
  match costBearer p with
  | some s => computed s
  | none => 0

/-- Art. 30(1): the deduction never exceeds what the legislation applied calculates. -/
theorem deduction_le_computed (v : Version) (r : LtcReading) (b : Branch) (p : Pensioner)
    (computed : MemberState → Nat) (s : MemberState) :
    allowedDeduction v r b p computed s ≤ computed s := by
  unfold allowedDeduction
  split
  · exact Nat.le_refl _
  · split
    · exact Nat.le_refl _
    · exact Nat.zero_le _

/-- Art. 30(1): contributions only where the cost is borne. -/
theorem deduction_only_bearer (v : Version) (r : LtcReading) (b : Branch) (p : Pensioner)
    (computed : MemberState → Nat) (s : MemberState) (ha : p.activity = false)
    (hc : art30Covers v r b = true) (h : 0 < allowedDeduction v r b p computed s) :
    costBearer p = some s := by
  unfold allowedDeduction at h
  simp only [ha, hc, Bool.not_true, Bool.or_self, Bool.false_eq_true, ↓reduceIte] at h
  split at h
  · assumption
  · exact absurd h (Nat.lt_irrefl 0)

/-- Art. 30(1): at most one Member State deducts contributions from the pensions. -/
theorem at_most_one_deducts (v : Version) (r : LtcReading) (b : Branch) (p : Pensioner)
    (computed : MemberState → Nat) (s t : MemberState) (ha : p.activity = false)
    (hc : art30Covers v r b = true) (hs : 0 < allowedDeduction v r b p computed s)
    (ht : 0 < allowedDeduction v r b p computed t) : s = t := by
  have h1 := deduction_only_bearer v r b p computed s ha hc hs
  have h2 := deduction_only_bearer v r b p computed t ha hc ht
  rw [h1] at h2
  exact Option.some.inj h2

theorem total_zero_without_bearer (v : Version) (r : LtcReading) (b : Branch) (p : Pensioner)
    (computed : MemberState → Nat) (ha : p.activity = false) (hc : art30Covers v r b = true)
    (l : List MemberState) (hl : ∀ t ∈ l, costBearer p ≠ some t) :
    total (l.map (allowedDeduction v r b p computed)) = 0 := by
  induction l with
  | nil => rfl
  | cons t l ih =>
    have ht := hl t (List.mem_cons_self ..)
    have ih := ih (fun u hu => hl u (List.mem_cons_of_mem t hu))
    simp [total, allowedDeduction, ha, hc, ht, ih]

/-- Art. 30(1): summed over the Member States (each counted once), the deductions from the
    pensions never exceed the deduction calculated under the legislation of the State bearing
    the cost, and are nil if no State bears it under Arts. 23 to 25. -/
theorem total_deductions_le (v : Version) (r : LtcReading) (b : Branch) (p : Pensioner)
    (computed : MemberState → Nat) (ha : p.activity = false) (hc : art30Covers v r b = true)
    (l : List MemberState) (hl : l.Nodup) :
    total (l.map (allowedDeduction v r b p computed)) ≤ bearerAmount p computed := by
  induction l with
  | nil => exact Nat.zero_le _
  | cons s l ih =>
    rw [List.nodup_cons] at hl
    simp only [List.map_cons, total]
    by_cases hs : costBearer p = some s
    · have hz : total (l.map (allowedDeduction v r b p computed)) = 0 := by
        apply total_zero_without_bearer v r b p computed ha hc l
        intro t ht h
        rw [hs] at h
        exact hl.1 (Option.some.inj h ▸ ht)
      simp [allowedDeduction, ha, hc, hs, hz, bearerAmount]
    · have := ih hl.2
      simp [allowedDeduction, ha, hc, hs]
      exact this

/-- Art. 30(1) and (2): in the cases of Art. 25 the State of residence collects nothing, neither
    a deduction from the pensions nor a contribution by virtue of residence. -/
theorem art25_residence_free (v : Version) (r : LtcReading) (b : Branch) (p : Pensioner)
    (computed : MemberState → Nat) (due : Nat) (s : MemberState) (h : outcome p = .art25 s)
    (ha : p.activity = false) (hc : art30Covers v r b = true) :
    allowedDeduction v r b p computed p.residence = 0 ∧
      residenceContribution v r b p due = 0 := by
  have hne := art25_not_residence p s h
  have hb : costBearer p ≠ some p.residence := by
    simp only [costBearer, h, Outcome.bearer, ne_eq, Option.some.injEq]
    exact hne
  constructor
  · simp [allowedDeduction, ha, hc, hb]
  · simp [residenceContribution, h, hc]

/-- Art. 29 and Art. 30(1): only the State paying the sickness cash benefits may deduct
    contributions from the pensions. -/
theorem deduction_by_cash_payer (v : Version) (r : LtcReading) (b : Branch) (p : Pensioner)
    (computed : MemberState → Nat) (s : MemberState) (ha : p.activity = false)
    (hc : art30Covers v r b = true) (h : 0 < allowedDeduction v r b p computed s) :
    cashBenefitsState p = some s :=
  deduction_only_bearer v r b p computed s ha hc h

/-- Art. 30, both versions: with long-term care contributions read as sickness contributions,
    the replacement of Art. 30 changes nothing. -/
theorem art30_versions_agree (r : LtcReading) (b : Branch) :
    art30Covers .current .asSickness b = art30Covers .reformed r b := by
  cases b <;> rfl

/-- Art. 30, literal reading of the current version: long-term care contributions are outside
    it until 1 November 2028. -/
theorem art30_literal_differs :
    art30Covers .current .literal .longTermCare = false ∧
    art30Covers .reformed .literal .longTermCare = true := ⟨rfl, rfl⟩

end EuLaw.Social.PensionersSickness

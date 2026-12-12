import EuLawLean.Time.Calendar

/-!
# Directive 2014/26/EU: collective management of copyright and multi-territorial licensing

Source: Directive 2014/26/EU of the European Parliament and of the Council of 26 February 2014
on collective management of copyright and related rights and multi-territorial licensing of
rights in musical works for online use in the internal market, OJ L 84, 20.3.2014, p. 72,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32014L0026>, text retrieved
from CELLAR on 10 December 2026.

## Legal status on 10 December 2026

In force (CELLAR: in force, end of validity 9999-12-31) and never amended: the only
consolidated version in CELLAR is `02014L0026-20140409`, i.e. the original text. Transposition
deadline 10 April 2016 (Art. 43(1)). Directive (EU) 2019/790 builds on it (extended collective
licensing, Art. 12 of 2019/790; out-of-commerce works, Art. 8) without amending it. The review
report of Art. 40 was due by 10 April 2021; no amending proposal is pending (not modelled).

## What is modelled

* Scope (Arts. 2 and 3(a), (b)): collective management organisation (CMO) and independent
  management entity (IME), which provisions apply to each, Title III only for CMOs licensing
  online music rights on a multi-territorial basis, Art. 2(3) controlled entities.
* Rights of rightholders (Art. 5): choice of CMO irrespective of nationality, residence or
  establishment (Art. 5(2)); termination or withdrawal with reasonable notice of at most six
  months, optionally deferred to the end of the financial year (Art. 5(4)); retained rights for
  earlier exploitation (Art. 5(5)); no condition of entrusting another CMO (Art. 5(6)).
* General assembly (Art. 8): annual meeting, reserved matters, matters delegable to the
  supervisory body (Art. 8(6)), voting restrictions (Art. 8(9)), proxies (Art. 8(10)),
  assembly of delegates elected at least every four years (Art. 8(11)).
* Rights revenue (Arts. 11 to 15): management fees capped at justified and documented costs
  (Art. 12(3)), other deductions under representation agreements only with consent
  (Art. 15(1)), non-discrimination (Art. 14), distribution within nine months from the end of
  the financial year (Arts. 13(1), 15(3)), onward payment within six months of receipt
  (Art. 15(3)), the unidentified-rightholder procedure (Art. 13(2) and (3)) and
  non-distributable amounts after three years (Art. 13(4)).
* Users (Art. 16(2)): no precedent from a new type of online service available for less than
  three years.
* Transparency (Arts. 18, 19, 22): annual information; annual transparency report within eight
  months of the end of the financial year, kept online for five years.
* Title III (Arts. 23 to 32): processing capacity (Art. 24(2)), reporting and invoicing formats
  (Art. 27), non-exclusive representation agreements (Art. 29), the obligation to represent
  (Art. 30, the "passport" of recitals 40 to 44), access to multi-territorial licensing
  (Art. 31), the broadcaster derogation (Art. 32).
* Enforcement (Arts. 34(2), 37(2)): mandatory ADR for Title III disputes; reasoned reply
  within three months.

Correction to the task brief: the Directive contains no "passport" provision as such; the
expression used in the recitals describes the combined effect of Arts. 29 and 30 (a CMO that
cannot license multi-territorially may have its repertoire represented by one that does).

## Case law

* C-10/22 LEA v Jamendo (21 March 2024): the Directive, read with Art. 56 TFEU, precludes
  national law that completely excludes IMEs established in another Member State from providing
  copyright management services (`nationalReservationCompatible`).
* C-372/19 SABAM v Weareone.World (25 November 2020): tariffs (Art. 16(2)) are a question of
  reasonableness and Art. 102 TFEU; not computed here.

## Time computation

Periods "from the end of the financial year" or "after" an event are computed with
`Date.addMonths` (same day of month, or the last day of the month if it does not exist), which
is the rule of Art. 3(2)(c) of Regulation 1182/71. The Directive addresses Member States, so
the weekend and holiday extension of Art. 3(4) of that Regulation is left to national law and
not applied. Chained periods are computed in sequence, as the text chains them (Art. 13(3):
"three months after the expiry of the deadline"), which is not always the same as adding the
months at once (`chained_ne_direct`).

Money is in natural numbers of cents; percentages are in basis points.
-/

namespace EuLaw.Copyright.CollectiveManagement

open EuLaw.Time

/-! ## Calendar helpers -/

/-- Adding `m` then `k` months never ends later than adding `m + k` months at once. -/
theorem addMonths_addMonths_key_le (d : Date) (m k : Nat) :
    ((d.addMonths m).addMonths k).key ≤ (d.addMonths (m + k)).key := by
  simp only [Date.addMonths, Date.key]
  have e : (d.year * 12 + (d.month - 1) + m) / 12 * 12 +
      ((d.year * 12 + (d.month - 1) + m) % 12 + 1 - 1) + k =
      d.year * 12 + (d.month - 1) + (m + k) := by omega
  rw [e]
  have := Nat.min_le_left d.day
    (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
      ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
  omega

/-- The same, on the timeline. -/
theorem addMonths_addMonths_le {d : Date} (hd : d.Valid) (m k : Nat) :
    (d.addMonths m).addMonths k ≤ d.addMonths (m + k) :=
  Date.toDays_le_of_key_le (Date.addMonths_valid (Date.addMonths_valid hd m) k)
    (Date.addMonths_valid hd (m + k)) (addMonths_addMonths_key_le d m k)

/-- Adding more months never gives an earlier date. -/
theorem addMonths_le_of_le {d : Date} (hd : d.Valid) {n m : Nat} (h : n ≤ m) :
    d.addMonths n ≤ d.addMonths m := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd n) (Date.addMonths_valid hd m)
  by_cases hnm : n = m
  · subst hnm; exact Nat.le_refl _
  · have hl := Date.addMonths_valid hd n
    obtain ⟨_, _, _, _, h5⟩ := hl
    have := daysInMonth_le ((d.year * 12 + (d.month - 1) + n) / 12)
      ((d.year * 12 + (d.month - 1) + n) % 12 + 1)
    simp only [Date.addMonths, Date.key] at h5 ⊢
    have hi : d.year * 12 + (d.month - 1) + n < d.year * 12 + (d.month - 1) + m := by omega
    generalize d.year * 12 + (d.month - 1) + n = ia at *
    generalize d.year * 12 + (d.month - 1) + m = ib at *
    have := Nat.min_le_left d.day (daysInMonth (ia / 12) (ia % 12 + 1))
    omega

/-- Calendar year in which the financial year containing `d` ends, for a financial year ending
    on the last day of month `m`. -/
def fyEndYear (m : Nat) (d : Date) : Nat := if d.month ≤ m then d.year else d.year + 1

/-- End of the financial year containing `d`, when financial years end on the last day of
    month `m` (12 for a calendar financial year). -/
def fyEndOf (m : Nat) (d : Date) : Date := ⟨fyEndYear m d, m, daysInMonth (fyEndYear m d) m⟩

theorem fyEndOf_valid {m : Nat} (h1 : 1 ≤ m) (h2 : m ≤ 12) {d : Date} (hd : d.Valid) :
    (fyEndOf m d).Valid := by
  obtain ⟨hy, _, _, _, _⟩ := hd
  have := daysInMonth_pos (fyEndYear m d) m h1 h2
  have : 1 ≤ fyEndYear m d := by unfold fyEndYear; split <;> omega
  simp only [fyEndOf, Date.Valid]
  omega

/-- The financial year containing `d` ends on or after `d`. -/
theorem le_fyEndOf {m : Nat} (h1 : 1 ≤ m) (h2 : m ≤ 12) {d : Date} (hd : d.Valid) :
    d ≤ fyEndOf m d := by
  apply Date.toDays_le_of_key_le hd (fyEndOf_valid h1 h2 hd)
  have hv := hd
  obtain ⟨_, _, h3, _, h5⟩ := hv
  have := daysInMonth_le d.year d.month
  by_cases h : d.month ≤ m
  · simp only [fyEndOf, fyEndYear, h, ↓reduceIte, Date.key]
    by_cases he : d.month = m
    · subst he; omega
    · omega
  · simp only [fyEndOf, fyEndYear, h, ↓reduceIte, Date.key]
    omega

/-- The financial year containing `d` ends at the latest twelve months after `d`. -/
theorem fyEndOf_le_addMonths {m : Nat} (h1 : 1 ≤ m) (h2 : m ≤ 12) {d : Date} (hd : d.Valid) :
    fyEndOf m d ≤ d.addMonths 12 := by
  apply Date.toDays_le_of_key_le (fyEndOf_valid h1 h2 hd) (Date.addMonths_valid hd 12)
  have hv := hd
  obtain ⟨_, h2', h3, h4, _⟩ := hv
  have e1 : (d.year * 12 + (d.month - 1) + 12) / 12 = d.year + 1 := by omega
  have e2 : (d.year * 12 + (d.month - 1) + 12) % 12 + 1 = d.month := by omega
  have hp := daysInMonth_pos (d.year + 1) d.month h2' h3
  have hmin : 1 ≤ min d.day (daysInMonth (d.year + 1) d.month) := by rw [Nat.le_min]; omega
  have l1 := daysInMonth_le d.year m
  have l2 := daysInMonth_le (d.year + 1) m
  by_cases h : d.month ≤ m
  · simp only [fyEndOf, fyEndYear, h, ↓reduceIte, Date.key, Date.addMonths]
    rw [e1, e2]; omega
  · simp only [fyEndOf, fyEndYear, h, ↓reduceIte, Date.key, Date.addMonths]
    rw [e1, e2]; omega

/-! ## Scope (Arts. 2 and 3) -/

/-- An organisation managing copyright or related rights, as described by the facts relevant
    to Art. 3(a) and (b) and Art. 2. -/
structure Organisation where
  /-- Authorised by law, assignment, licence or other contract to manage rights. -/
  authorisedToManage : Bool := true
  /-- On behalf of more than one rightholder. -/
  moreThanOneRightholder : Bool := true
  /-- For the collective benefit of those rightholders. -/
  collectiveBenefit : Bool := true
  /-- As its sole or main purpose. -/
  soleOrMainPurpose : Bool := true
  /-- Art. 3(a)(i): owned or controlled by its members. -/
  ownedOrControlledByMembers : Bool := false
  /-- Art. 3(b)(i): owned or controlled, directly or indirectly, wholly or in part, by
      rightholders. -/
  ownedOrControlledByRightholders : Bool := false
  /-- Art. 3(a)(ii) and (b)(ii): organised on a for-profit basis. -/
  forProfit : Bool := false
  /-- Art. 2(1), (2) and (4): established in the Union. -/
  establishedInUnion : Bool := true
  /-- Art. 2(2): manages authors' rights in musical works for online use on a multi-territorial
      basis. -/
  multiTerritorialOnlineMusic : Bool := false
  deriving Repr, DecidableEq

namespace Organisation

/-- The common part of Art. 3(a) and (b): collective management as sole or main purpose. -/
def managesCollectively (o : Organisation) : Bool :=
  o.authorisedToManage && o.moreThanOneRightholder && o.collectiveBenefit && o.soleOrMainPurpose

/-- Art. 3(a): collective management organisation (owned or controlled by members, or
    not-for-profit, or both). -/
def isCMO (o : Organisation) : Bool :=
  o.managesCollectively && (o.ownedOrControlledByMembers || !o.forProfit)

/-- Art. 3(b): independent management entity (not owned or controlled by rightholders, and
    for-profit). -/
def isIME (o : Organisation) : Bool :=
  o.managesCollectively && !o.ownedOrControlledByRightholders && o.forProfit

/-- Assumption: members are rightholders or entities representing them (Art. 3(d)), so
    ownership or control by members is (indirect) ownership or control by rightholders. -/
def Coherent (o : Organisation) : Prop :=
  o.ownedOrControlledByMembers = true → o.ownedOrControlledByRightholders = true

end Organisation

/-- Titles of the Directive. -/
inductive Title where
  | I | II | III | IV | V
  deriving DecidableEq, Repr

/-- Title of an article: I (Arts. 1 to 3), II (4 to 22), III (23 to 32), IV (33 to 38),
    V (39 to 45). -/
def titleOf (a : Nat) : Option Title :=
  if 1 ≤ a ∧ a ≤ 3 then some .I
  else if 4 ≤ a ∧ a ≤ 22 then some .II
  else if 23 ≤ a ∧ a ≤ 32 then some .III
  else if 33 ≤ a ∧ a ≤ 38 then some .IV
  else if 39 ≤ a ∧ a ≤ 45 then some .V
  else none

/-- A provision: article, paragraph (0 for the whole article) and point (0 for the whole
    paragraph, 1 for (a), 2 for (b), ...). -/
structure Provision where
  article : Nat
  paragraph : Nat := 0
  point : Nat := 0
  deriving Repr, DecidableEq

/-- Art. 2(1) and (2): Title III, Art. 34(2) and Art. 38 apply only to CMOs licensing online
    music on a multi-territorial basis. -/
def multiTerritorialOnly (p : Provision) : Bool :=
  titleOf p.article == some .III || (p.article == 34 && p.paragraph == 2) || p.article == 38

/-- Art. 2(1) and (2): the provision applies to the organisation as a CMO. -/
def appliesToCMO (o : Organisation) (p : Provision) : Bool :=
  o.isCMO && o.establishedInUnion && (titleOf p.article).isSome &&
    (!multiTerritorialOnly p || o.multiTerritorialOnlineMusic)

/-- Art. 2(4): the provisions applying to IMEs: Art. 16(1), Arts. 18 and 20, points (a), (b),
    (c), (e), (f) and (g) of Art. 21(1), Arts. 36 and 42. A reference to the whole of Art. 21(1)
    (point 0) is not covered, since point (d) does not apply. -/
def imeProvision (p : Provision) : Bool :=
  (p.article == 16 && p.paragraph == 1) || p.article == 18 || p.article == 20 ||
    (p.article == 21 && p.paragraph == 1 && [1, 2, 3, 5, 6, 7].contains p.point) ||
    p.article == 36 || p.article == 42

/-- Art. 2(4): the provision applies to the organisation as an IME. -/
def appliesToIME (o : Organisation) (p : Provision) : Bool :=
  o.isIME && o.establishedInUnion && imeProvision p

/-- Art. 2(3): an entity owned or controlled by a CMO is subject to the relevant provisions
    when its activity would be subject to them if carried out by the CMO itself. -/
def appliesToControlledEntity (parent : Organisation) (activityWouldBeSubject : Bool)
    (p : Provision) : Bool :=
  activityWouldBeSubject && appliesToCMO parent p

/-- C-10/22 LEA v Jamendo: national law that completely excludes IMEs established in another
    Member State from providing management services is precluded (Directive 2014/26/EU with
    Art. 56 TFEU). -/
def nationalReservationCompatible (excludesOtherMemberStateIMEs : Bool) : Bool :=
  !excludesOtherMemberStateIMEs

/-- Art. 3(a), (b): under the coherence assumption, an organisation is never both a CMO and an
    IME. -/
theorem not_cmo_and_ime (o : Organisation) (hc : o.Coherent) :
    ¬ (o.isCMO = true ∧ o.isIME = true) := by
  intro ⟨h1, h2⟩
  unfold Organisation.Coherent at hc
  simp only [Organisation.isCMO, Organisation.isIME, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true'] at h1 h2
  rcases h1.2 with h | h
  · have := hc h; simp_all
  · simp_all

/-- Without the coherence assumption the definitions can overlap: a for-profit body controlled
    by members who are not themselves rightholders (for example only other CMOs) meets both. -/
theorem overlap_without_coherence :
    ∃ o : Organisation, o.isCMO = true ∧ o.isIME = true :=
  ⟨{ ownedOrControlledByMembers := true, forProfit := true }, rfl, rfl⟩

theorem imeProvision_article {p : Provision} (h : imeProvision p = true) :
    p.article = 16 ∨ p.article = 18 ∨ p.article = 20 ∨ p.article = 21 ∨ p.article = 36 ∨
      p.article = 42 := by
  simp only [imeProvision, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at h
  omega

/-- Art. 2(4): no provision of Title III (multi-territorial licensing) applies to an IME. -/
theorem ime_never_titleIII {o : Organisation} {p : Provision} (h : appliesToIME o p = true) :
    multiTerritorialOnly p = false := by
  simp only [appliesToIME, Bool.and_eq_true] at h
  rcases imeProvision_article h.2 with h' | h' | h' | h' | h' | h' <;>
    simp [multiTerritorialOnly, titleOf, h']

/-- Art. 2(1) and (4): every provision applying to IMEs also applies to every CMO established in
    the Union, multi-territorial or not. -/
theorem ime_provision_applies_to_cmo {o : Organisation} (hc : o.isCMO = true)
    (hu : o.establishedInUnion = true) {p : Provision} (h : imeProvision p = true) :
    appliesToCMO o p = true := by
  rcases imeProvision_article h with h' | h' | h' | h' | h' | h' <;>
    simp [appliesToCMO, multiTerritorialOnly, titleOf, h', hc, hu]

/-- Title III never applies to a CMO that does not license online music multi-territorially. -/
theorem titleIII_needs_multiterritorial {o : Organisation} {p : Provision}
    (hp : multiTerritorialOnly p = true) (h : appliesToCMO o p = true) :
    o.multiTerritorialOnlineMusic = true := by
  simp only [appliesToCMO, hp, Bool.not_true, Bool.false_or, Bool.and_eq_true] at h
  exact h.2

/-! ## Rights of rightholders (Art. 5) -/

/-- A request by a rightholder that a CMO manage rights (Art. 5(2)). -/
structure ManagementRequest where
  /-- The management falls within the scope of the CMO's activity. -/
  withinScopeOfActivity : Bool
  /-- The CMO has objectively justified reasons to refuse. -/
  objectivelyJustifiedRefusal : Bool := false
  /-- Member States of nationality, residence or establishment (codes), irrelevant by law. -/
  rightholderState : Nat := 0
  cmoState : Nat := 0
  deriving Repr, DecidableEq

/-- Art. 5(2): the CMO must manage the rights unless it has objectively justified reasons to
    refuse, provided their management is within the scope of its activity. -/
def mustAcceptManagement (r : ManagementRequest) : Bool :=
  r.withinScopeOfActivity && !r.objectivelyJustifiedRefusal

/-- Art. 5(2): the obligation does not depend on the Member State of nationality, residence or
    establishment of the rightholder or the CMO. -/
theorem mustAccept_irrespective_of_state (r : ManagementRequest) (a b : Nat) :
    mustAcceptManagement { r with rightholderState := a, cmoState := b } =
      mustAcceptManagement r := rfl

/-- Art. 5(4): maximum notice for termination or withdrawal, in months. -/
def maxNoticeMonths : Nat := 6

/-- A termination of the authorisation, or a withdrawal of rights, under Art. 5(4). -/
structure Withdrawal where
  /-- Date on which notice is served. -/
  served : Date
  /-- Notice period required by the CMO, in months. -/
  noticeMonths : Nat
  /-- The CMO has decided that the termination or withdrawal takes effect only at the end of
      the financial year (Art. 5(4), second sentence). -/
  endOfFinancialYear : Bool := false
  /-- The CMO makes the withdrawal conditional on entrusting the rights to another CMO
      (prohibited by Art. 5(6)). -/
  conditionedOnOtherCMO : Bool := false
  deriving Repr, DecidableEq

namespace Withdrawal

/-- Art. 5(4) and (6): notice not exceeding six months, and no condition of entrusting another
    CMO. Whether a shorter notice is "reasonable" is a question of fact, not modelled. -/
def lawful (w : Withdrawal) : Bool :=
  w.noticeMonths ≤ maxNoticeMonths && !w.conditionedOnOtherCMO

/-- Expiry of the notice period. -/
def noticeExpiry (w : Withdrawal) : Date := w.served.addMonths w.noticeMonths

/-- Art. 5(4): date on which the termination or withdrawal takes effect, for financial years
    ending on the last day of month `fy`. -/
def effective (fy : Nat) (w : Withdrawal) : Date :=
  if w.endOfFinancialYear then fyEndOf fy w.noticeExpiry else w.noticeExpiry

/-- Art. 5(5): the rightholder keeps the rights under Arts. 12, 13, 18, 20, 28 and 33 for
    exploitation before the termination or withdrawal took effect (the effective day itself
    still counts as before). -/
def retainsRightsFor (fy : Nat) (w : Withdrawal) (exploitation : Date) : Bool :=
  decide (exploitation ≤ w.effective fy)

/-- Art. 5(4): the end-of-financial-year option can only defer, never advance, the effect. -/
theorem noticeExpiry_le_effective {fy : Nat} (h1 : 1 ≤ fy) (h2 : fy ≤ 12) (w : Withdrawal)
    (hv : w.served.Valid) : w.noticeExpiry ≤ w.effective fy := by
  unfold effective
  split
  · exact le_fyEndOf h1 h2 (Date.addMonths_valid hv _)
  · exact Nat.le_refl _

/-- Art. 5(4): without the end-of-financial-year option, a lawful withdrawal takes effect at
    the latest six months after notice. -/
theorem effective_le_six_months (fy : Nat) (w : Withdrawal) (hv : w.served.Valid)
    (hl : w.lawful = true) (hn : w.endOfFinancialYear = false) :
    w.effective fy ≤ w.served.addMonths 6 := by
  have h6 : w.noticeMonths ≤ 6 := by simp [lawful, maxNoticeMonths] at hl; exact of_decide_eq_true hl.1
  simp only [effective, hn]
  exact addMonths_le_of_le hv h6

/-- Art. 5(4): in all cases a lawful withdrawal takes effect at the latest eighteen months
    after notice (six months' notice, then at worst the rest of a financial year). -/
theorem effective_le_eighteen_months {fy : Nat} (h1 : 1 ≤ fy) (h2 : fy ≤ 12) (w : Withdrawal)
    (hv : w.served.Valid) (hl : w.lawful = true) :
    w.effective fy ≤ w.served.addMonths 18 := by
  have h6 : w.noticeMonths ≤ 6 := by simp [lawful, maxNoticeMonths] at hl; exact of_decide_eq_true hl.1
  have hb : w.served.addMonths (w.noticeMonths + 12) ≤ w.served.addMonths 18 :=
    addMonths_le_of_le hv (by omega)
  have hc : (w.served.addMonths w.noticeMonths).addMonths 12 ≤
      w.served.addMonths (w.noticeMonths + 12) := addMonths_addMonths_le hv _ _
  unfold effective
  split
  · have ha : fyEndOf fy w.noticeExpiry ≤ w.noticeExpiry.addMonths 12 :=
      fyEndOf_le_addMonths h1 h2 (Date.addMonths_valid hv _)
    exact Nat.le_trans ha (Nat.le_trans hc hb)
  · exact Nat.le_trans (addMonths_le_of_le hv (by omega : w.noticeMonths ≤ 18)) (Nat.le_refl _)

/-- Art. 5(6): a withdrawal conditioned on entrusting the rights to another CMO is unlawful,
    whatever the notice. -/
theorem conditioned_unlawful (w : Withdrawal) (h : w.conditionedOnOtherCMO = true) :
    w.lawful = false := by
  simp [lawful, h]

end Withdrawal

/-! ## General assembly of members (Art. 8) -/

/-- Matters decided by the general assembly (Art. 8(3), (4), (5) and (8)). -/
inductive Matter where
  /-- Art. 8(3). -/
  | statuteAmendment | membershipTerms
  /-- Art. 8(4). -/
  | appointDismissDirectors | directorsRemuneration
  /-- Art. 8(5)(a) to (i). -/
  | distributionPolicy | nonDistributablePolicy | investmentPolicy | deductionsPolicy
  | useOfNonDistributable | riskManagementPolicy | immovableProperty | mergersSubsidiaries
  | loans
  /-- Art. 8(8). -/
  | auditor | transparencyReport
  deriving DecidableEq, Repr

/-- Art. 8(6): powers in points (f), (g), (h) and (i) of Art. 8(5) may be delegated to the
    supervisory body. Art. 8(4), second subparagraph: in a dual board system, decisions on
    the management board may be delegated to the supervisory board. -/
def delegableToSupervisory (dualBoard : Bool) : Matter → Bool
  | .riskManagementPolicy | .immovableProperty | .mergersSubsidiaries | .loans => true
  | .appointDismissDirectors | .directorsRemuneration => dualBoard
  | _ => false

/-- Art. 8(2), and likewise Art. 9(5), Art. 18(1), Art. 19: something held or provided at
    least once a year, checked for each calendar year from `first` to `last`. -/
def heldEachYear (dates : List Date) (first last : Nat) : Bool :=
  (List.range' first (last + 1 - first)).all (fun y => dates.any (·.year == y))

/-- Criteria on which Member States may allow restrictions of participation and voting
    (Art. 8(9)). -/
inductive VotingCriterion where
  | durationOfMembership | amountsReceivedOrDue | other
  deriving DecidableEq, Repr

/-- A restriction of members' participation or voting rights (Art. 8(9)). -/
structure VotingRestriction where
  criteria : List VotingCriterion
  memberStateAllows : Bool
  fairAndProportionate : Bool
  inStatuteAndPublic : Bool
  deriving Repr, DecidableEq

/-- Art. 8(9): a restriction is lawful only if the Member State allows it, it is based only on
    duration of membership or amounts received or due, applied fairly and proportionately, and
    included in the statute or membership terms and made public. No restriction is always
    lawful. -/
def VotingRestriction.lawful (r : VotingRestriction) : Bool :=
  r.criteria.isEmpty ||
    (r.memberStateAllows && r.criteria.all (· != .other) && r.fairAndProportionate &&
      r.inStatuteAndPublic)

/-- A proxy appointment (Art. 8(10)). -/
structure Proxy where
  conflictOfInterest : Bool
  /-- Number of general assemblies for which the proxy is given. -/
  assemblies : Nat := 1
  deriving Repr, DecidableEq

/-- Art. 8(10): valid if no conflict of interest and for a single general assembly. -/
def Proxy.valid (p : Proxy) : Bool := !p.conflictOfInterest && p.assemblies == 1

/-- Art. 8(11): delegates are elected at least every four years. -/
def maxDelegateTermYears : Nat := 4

/-- Art. 8(11): an assembly of delegates elected `termYears` years ago may exercise the powers
    of the general assembly if the Member State allows it and the election is recent enough. -/
def delegatesMayAct (memberStateAllows : Bool) (termYears : Nat) : Bool :=
  memberStateAllows && termYears ≤ maxDelegateTermYears

/-- Art. 8(5)(a) and 8(6): the distribution policy can never be delegated. -/
theorem distributionPolicy_not_delegable (dual : Bool) :
    delegableToSupervisory dual .distributionPolicy = false := rfl

/-- Art. 8(6): a matter delegable in a unitary board system remains delegable in a dual one. -/
theorem delegable_mono (m : Matter) (h : delegableToSupervisory false m = true) :
    delegableToSupervisory true m = true := by
  cases m <;> simp_all [delegableToSupervisory]

/-- Art. 8(9): a restriction based on any other criterion is unlawful. -/
theorem other_criterion_unlawful (r : VotingRestriction) (h : VotingCriterion.other ∈ r.criteria) :
    r.lawful = false := by
  have hne : r.criteria.isEmpty = false := by
    cases hc : r.criteria with
    | nil => simp [hc] at h
    | cons _ _ => rfl
  have hall : r.criteria.all (· != .other) = false := by
    rw [List.all_eq_false]; exact ⟨_, h, by decide⟩
  simp [VotingRestriction.lawful, hne, hall]

/-! ## Rights revenue, deductions and distribution (Arts. 11 to 15) -/

/-- The rights revenue of one rightholder (or one represented CMO) for one financial year,
    in cents. -/
structure Revenue where
  amount : Nat
  managementFee : Nat
  /-- Deductions other than management fees (for example social, cultural, educational). -/
  otherDeductions : Nat := 0
  /-- Justified and documented costs of managing the rights (Art. 12(3)). -/
  justifiedCosts : Nat
  /-- Managed under a representation agreement (Arts. 14 and 15). -/
  underRepresentationAgreement : Bool := false
  /-- The other CMO expressly consented to the other deductions (Art. 15(1)). -/
  otherCMOConsented : Bool := false
  deriving Repr, DecidableEq

namespace Revenue

/-- Art. 12(3): management fees do not exceed the justified and documented costs. -/
def feeLawful (r : Revenue) : Bool := r.managementFee ≤ r.justifiedCosts

/-- Art. 15(1): under a representation agreement, no deductions other than management fees
    without the express consent of the other CMO. -/
def otherDeductionsLawful (r : Revenue) : Bool :=
  !r.underRepresentationAgreement || r.otherDeductions == 0 || r.otherCMOConsented

/-- All deductions are lawful and covered by the revenue. -/
def deductionsLawful (r : Revenue) : Bool :=
  r.feeLawful && r.otherDeductionsLawful && r.managementFee + r.otherDeductions ≤ r.amount

/-- Art. 11(4) and 13(1): the amount to distribute after deductions. -/
def distributable (r : Revenue) : Nat := r.amount - r.managementFee - r.otherDeductions

/-- Art. 11(4): with lawful deductions, revenue is fully accounted for: what is distributed
    plus what is deducted is exactly the revenue. -/
theorem distributable_add (r : Revenue) (h : r.deductionsLawful = true) :
    r.distributable + r.managementFee + r.otherDeductions = r.amount := by
  simp only [deductionsLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  unfold distributable; omega

/-- Art. 12(3): with a lawful fee, rightholders receive at least the revenue minus the costs
    and the other deductions. -/
theorem distributable_ge (r : Revenue) (h : r.feeLawful = true) :
    r.amount - r.justifiedCosts - r.otherDeductions ≤ r.distributable := by
  simp only [feeLawful, decide_eq_true_eq] at h
  unfold distributable; omega

/-- Art. 15(1): under a representation agreement without consent, lawful deductions consist of
    the management fee only. -/
theorem representation_fee_only (r : Revenue) (h : r.deductionsLawful = true)
    (hr : r.underRepresentationAgreement = true) (hc : r.otherCMOConsented = false) :
    r.distributable = r.amount - r.managementFee := by
  simp only [deductionsLawful, otherDeductionsLawful, hr, hc, Bool.and_eq_true, Bool.not_true,
    Bool.false_or, Bool.or_false, beq_iff_eq] at h
  unfold distributable; omega

end Revenue

/-- Art. 14: a CMO does not discriminate against rightholders it represents under a
    representation agreement: their management fee rate (basis points) is not higher than for
    its own rightholders. -/
def nonDiscriminatory (ownRateBp representedRateBp : Nat) : Bool :=
  representedRateBp ≤ ownRateBp

/-- Art. 30(5): the fee of the requested CMO does not exceed the costs reasonably incurred. -/
def art30FeeLawful (fee reasonableCosts : Nat) : Bool := fee ≤ reasonableCosts

/-- Arts. 13(1) and 15(3): distribution within nine months from the end of the financial year
    in which the rights revenue was collected. -/
def distributionDeadline (fyEnd : Date) : Date := fyEnd.addMonths 9

/-- Art. 15(3), second subparagraph: the receiving CMO (or its member entities) pays
    rightholders within six months of receipt. -/
def onwardDeadline (received : Date) : Date := received.addMonths 6

/-- Art. 13(3): information on unidentified rightholders, at the latest three months after the
    expiry of the Art. 13(1) deadline. -/
def unidentifiedInfoDeadline (fyEnd : Date) : Date := (distributionDeadline fyEnd).addMonths 3

/-- Art. 13(3), last subparagraph: if the measures fail, information made public at the latest
    one year after the expiry of the three-month period. -/
def publicInfoDeadline (fyEnd : Date) : Date := (unidentifiedInfoDeadline fyEnd).addMonths 12

/-- Art. 13(4): three years from the end of the financial year of collection. -/
def nonDistributableFrom (fyEnd : Date) : Date := fyEnd.addMonths 36

/-- Status of an amount due to rightholders (Art. 13). -/
inductive AmountStatus where
  | pendingWithinDeadline
  | paidOnTime
  /-- Paid or unpaid after the deadline, justified by objective reasons (Art. 13(1)). -/
  | excused
  | paidLate
  | overdue
  /-- Art. 13(2): unidentified or unlocated rightholders: kept separate in the accounts. -/
  | heldSeparately
  /-- Art. 13(4). -/
  | nonDistributable
  deriving DecidableEq, Repr

/-- An amount due to rightholders, collected in the financial year ending `fyEnd`. -/
structure Amount where
  fyEnd : Date
  paidOn : Option Date := none
  /-- Objective reasons (user reporting, identification, matching) prevent meeting the deadline
      (Art. 13(1)). -/
  objectiveReasons : Bool := false
  /-- The rightholders cannot be identified or located (Art. 13(2)). -/
  rightholderUnidentified : Bool := false
  /-- All necessary measures to identify and locate them were taken (Art. 13(3) and (4)). -/
  allMeasuresTaken : Bool := false
  deriving Repr, DecidableEq

/-- Art. 13(1), (2) and (4): status of an amount on day `today`. -/
def Amount.status (a : Amount) (today : Date) : AmountStatus :=
  match a.paidOn with
  | some p =>
      if p ≤ distributionDeadline a.fyEnd then .paidOnTime
      else if a.objectiveReasons then .excused else .paidLate
  | none =>
      if today ≤ distributionDeadline a.fyEnd then .pendingWithinDeadline
      else if a.objectiveReasons then .excused
      else if a.rightholderUnidentified then
        (if nonDistributableFrom a.fyEnd < today && a.allMeasuresTaken then .nonDistributable
         else .heldSeparately)
      else .overdue

/-- A breach of the distribution obligation. -/
def AmountStatus.breach : AmountStatus → Bool
  | .paidLate | .overdue => true
  | _ => false

/-- Art. 13(4): an amount becomes non-distributable only after three years from the end of the
    financial year, and only if all necessary measures were taken. -/
theorem nonDistributable_conditions (a : Amount) (today : Date)
    (h : a.status today = .nonDistributable) :
    nonDistributableFrom a.fyEnd < today ∧ a.allMeasuresTaken = true ∧
      a.rightholderUnidentified = true := by
  unfold Amount.status at h
  split at h
  · split at h
    · cases h
    · split at h <;> cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · split at h
        · split at h
          · refine ⟨?_, ?_, ?_⟩ <;> simp_all
          · cases h
        · cases h

/-- Art. 13(1): before the deadline an unpaid amount is never in breach. -/
theorem no_breach_before_deadline (a : Amount) (today : Date) (hp : a.paidOn = none)
    (ht : today ≤ distributionDeadline a.fyEnd) : (a.status today).breach = false := by
  simp [Amount.status, hp, ht, AmountStatus.breach]

/-- Art. 13(1): objective reasons always exclude a breach. -/
theorem no_breach_with_objective_reasons (a : Amount) (today : Date)
    (h : a.objectiveReasons = true) : (a.status today).breach = false := by
  unfold Amount.status
  split <;> split <;> simp_all [AmountStatus.breach]

/-- Art. 13(3) and (4): the unidentified-rightholder procedure (information to members and
    partner CMOs, then publication) is always due before the amount may become
    non-distributable. -/
theorem publication_before_nonDistributable {fyEnd : Date} (hv : fyEnd.Valid) :
    publicInfoDeadline fyEnd ≤ nonDistributableFrom fyEnd := by
  have v9 := Date.addMonths_valid hv 9
  have h1 : ((fyEnd.addMonths 9).addMonths 3).addMonths 12 ≤ (fyEnd.addMonths 9).addMonths 15 :=
    addMonths_addMonths_le v9 3 12
  have h2 : (fyEnd.addMonths 9).addMonths 15 ≤ fyEnd.addMonths 24 := addMonths_addMonths_le hv 9 15
  have h3 : fyEnd.addMonths 24 ≤ fyEnd.addMonths 36 := addMonths_le_of_le hv (by omega)
  exact Nat.le_trans h1 (Nat.le_trans h2 h3)

/-- Art. 15(3): if the collecting CMO pays the receiving CMO on time, rightholders are paid at
    the latest fifteen months after the end of the financial year. -/
theorem chain_within_fifteen_months {fyEnd received : Date} (hv : fyEnd.Valid)
    (hr : received.Valid) (h : received ≤ distributionDeadline fyEnd) :
    onwardDeadline received ≤ fyEnd.addMonths 15 := by
  have h1 : received.addMonths 6 ≤ (fyEnd.addMonths 9).addMonths 6 :=
    Date.addMonths_mono hr (Date.addMonths_valid hv 9) h 6
  exact Nat.le_trans h1 (addMonths_addMonths_le hv 9 6)

/-- Chaining periods is not the same as adding them: from a financial year ending on
    31 December 2025, the Art. 13(3) information is due by 30 December 2026 (nine months to
    30 September, then three months), not 31 December 2026. -/
theorem chained_ne_direct :
    unidentifiedInfoDeadline ⟨2025, 12, 31⟩ = ⟨2026, 12, 30⟩ ∧
      (⟨2025, 12, 31⟩ : Date).addMonths 12 = ⟨2026, 12, 31⟩ := by decide

/-! ## Users (Art. 16) and transparency (Art. 22) -/

/-- Art. 16(2): licensing terms agreed with a user providing a new type of online service
    available in the Union for less than three years need not be used as a precedent. -/
def mustUseAsPrecedent (launched agreed : Date) : Bool :=
  decide ((launched.addMonths 36) ≤ agreed)

/-- Art. 22(1): annual transparency report no later than eight months after the end of the
    financial year. -/
def transparencyReportDeadline (fyEnd : Date) : Date := fyEnd.addMonths 8

/-- Art. 22(1): the report remains available on the website for at least five years. -/
def transparencyReportAvailableUntil (published : Date) : Date := published.addMonths 60

/-- Arts. 22(1) and 13(1): the transparency report is due before the distribution deadline of
    the same financial year. -/
theorem report_before_distribution {fyEnd : Date} (hv : fyEnd.Valid) :
    transparencyReportDeadline fyEnd ≤ distributionDeadline fyEnd :=
  addMonths_le_of_le hv (by omega)

/-! ## Title III: multi-territorial licensing of online rights in musical works -/

/-- Art. 24(2): conditions for sufficient processing capacity. -/
structure Capacity where
  /-- (a) identify the musical works it represents. -/
  identifyWorks : Bool
  /-- (b) identify, per territory, the rights and rightholders. -/
  identifyRightsPerTerritory : Bool
  /-- (c) use unique identifiers. -/
  uniqueIdentifiers : Bool
  /-- (d) identify and resolve data inconsistencies with other CMOs. -/
  resolveInconsistencies : Bool
  deriving Repr, DecidableEq

/-- Art. 24: all four conditions are met. -/
def Capacity.sufficient (c : Capacity) : Bool :=
  c.identifyWorks && c.identifyRightsPerTerritory && c.uniqueIdentifiers && c.resolveInconsistencies

/-- Data exchange formats (Art. 27). -/
inductive Format where
  | industryStandard | proprietary
  deriving DecidableEq, Repr

/-- Art. 27(2): the CMO may refuse a usage report in a proprietary format if it allows
    reporting in an industry standard. -/
def cmoMayRefuseReport (cmoAcceptsIndustryStandard : Bool) (report : Format) : Bool :=
  report == .proprietary && cmoAcceptsIndustryStandard

/-- Art. 27(3): the online service provider may not refuse an invoice because of its format if
    the CMO uses an industry standard. -/
def ospMayRefuseInvoiceForFormat (invoice : Format) : Bool := invoice == .proprietary

/-- Art. 29(1): a representation agreement for multi-territorial licensing must be
    non-exclusive. -/
def representationAgreementLawful (exclusive : Bool) : Bool := !exclusive

/-- A request under Art. 30(1) by a CMO to another CMO to represent its online music
    repertoire. -/
structure RepresentationRequest where
  /-- The requesting CMO grants or offers multi-territorial licences for its own repertoire. -/
  requestingLicensesItself : Bool
  /-- The requested CMO already grants or offers multi-territorial licences for the same
      category of online rights in the repertoire of one or more other CMOs. -/
  requestedLicensesOthers : Bool
  deriving Repr, DecidableEq

/-- Art. 30(1): the requested CMO must agree. -/
def RepresentationRequest.mustAgree (r : RepresentationRequest) : Bool :=
  !r.requestingLicensesItself && r.requestedLicensesOthers

/-- Art. 30(6): consequence of insufficient repertoire information from the requesting CMO. -/
inductive InsufficientInfoOption where
  | chargeReasonableCosts | excludeWorks
  deriving DecidableEq, Repr

/-- Art. 31: from 10 April 2017. -/
def art31Date : Date := ⟨2017, 4, 10⟩

/-- Art. 31: a rightholder may withdraw online rights for multi-territorial licensing (for all
    territories, keeping mono-territorial licensing with the CMO) if the CMO neither grants or
    offers multi-territorial licences nor lets another CMO represent those rights. Assumption:
    the condition is assessed on the day of withdrawal, which must be after 10 April 2017. -/
def mayWithdrawForMultiTerritorial (cmoLicenses cmoMandatesAnother : Bool) (today : Date) : Bool :=
  !cmoLicenses && !cmoMandatesAnother && decide (art31Date < today)

/-- A multi-territorial licence for the online rights in musical works. -/
structure Licence where
  /-- Granted to a broadcaster for its radio or television programmes (simulcast, later
      availability, or ancillary online material). -/
  broadcasterPrograms : Bool := false
  /-- On the basis of voluntary aggregation of the required rights. -/
  voluntaryAggregation : Bool := false
  /-- In compliance with Arts. 101 and 102 TFEU. -/
  competitionCompliant : Bool := true
  deriving Repr, DecidableEq

/-- Art. 32: Title III does not apply to such broadcaster licences. -/
def titleIIIApplies (l : Licence) : Bool :=
  !(l.broadcasterPrograms && l.voluntaryAggregation && l.competitionCompliant)

/-- Art. 30(1): a CMO that licenses its own repertoire multi-territorially cannot force
    another to represent it. -/
theorem no_obligation_if_self_licensing (r : RepresentationRequest)
    (h : r.requestingLicensesItself = true) : r.mustAgree = false := by
  simp [RepresentationRequest.mustAgree, h]

/-- Arts. 30 and 31: when the requested CMO must agree but has not, and the requesting CMO
    neither licenses nor mandates, its rightholders may take back their multi-territorial
    online rights (after 10 April 2017). -/
theorem art31_fallback (today : Date) (h : art31Date < today) :
    mayWithdrawForMultiTerritorial false false today = true := by
  simp [mayWithdrawForMultiTerritorial, h]

/-- Art. 27(2) and (3): with industry-standard formats on both sides, neither party may refuse
    the other's document for its format. -/
theorem industry_standard_no_refusal (b : Bool) :
    cmoMayRefuseReport b .industryStandard = false ∧
      ospMayRefuseInvoiceForFormat .industryStandard = false := by
  cases b <;> decide

/-! ## Enforcement (Title IV) -/

/-- Parties to a dispute with a CMO licensing multi-territorially (Art. 34(2)). -/
inductive Party where
  | onlineServiceProvider | rightholder | otherCMO
  deriving DecidableEq, Repr

/-- Art. 34(2): disputes that Member States must allow to go to independent ADR, by party and
    article of the Directive concerned. -/
def adrMandatory : Party → Nat → Bool
  | .onlineServiceProvider, a => [16, 25, 26, 27].contains a
  | .rightholder, a => [25, 26, 27, 28, 29, 30, 31].contains a
  | .otherCMO, a => [25, 26, 27, 28, 29, 30].contains a

/-- Art. 37(2): the requested competent authority gives a reasoned reply within three months. -/
def authorityReplyDeadline (received : Date) : Date := received.addMonths 3

/-- Art. 34(2): every dispute for which ADR is mandatory concerns Art. 16 or Title III. -/
theorem adr_titleIII_or_16 (p : Party) (a : Nat) (h : adrMandatory p a = true) :
    a = 16 ∨ titleOf a = some .III := by
  cases p <;> simp only [adrMandatory, List.contains, List.elem] at h <;>
    (repeat' split at h) <;> simp_all [titleOf]

/-! ## Key dates -/

/-- Art. 43(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2016, 4, 10⟩
/-- Art. 5(8), second subparagraph: existing rightholders informed of their rights. -/
def informExistingRightholdersBy : Date := ⟨2016, 10, 10⟩
/-- Art. 38(3): national reports on multi-territorial licensing. -/
def multiTerritorialReportsBy : Date := ⟨2017, 10, 10⟩
/-- Art. 40: Commission report on the application of the Directive. -/
def commissionReportBy : Date := ⟨2021, 4, 10⟩

/-! ### Art. 44 of 32014L0026: entry into force -/

/-- Art. 44 of 32014L0026: publication in the Official Journal on 20 March 2014. -/
def art44Publication : EuLaw.Time.Date := ⟨2014, 3, 20⟩

/-- Art. 44 of 32014L0026: entry into force on the twentieth day following its publication, that is 9 April 2014. -/
def art44EntryIntoForce : EuLaw.Time.Date := ⟨2014, 4, 9⟩

/-- Art. 45 of 32014L0026: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art45Addressees : List String := ["Member States"]

end EuLaw.Copyright.CollectiveManagement

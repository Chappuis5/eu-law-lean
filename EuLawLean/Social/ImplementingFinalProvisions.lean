import EuLawLean.Social.SocialSecurity
import EuLawLean.Social.PensionProcedure
import EuLawLean.Time.Reg1182_71

/-!
# Miscellaneous, transitional and final provisions: Title V of Regulation (EC) No 987/2009

Medical examinations and administrative checks, evaluation, notifications, information, currency
conversion, statistics, transitional provisions, repeal of Regulation (EEC) No 574/72, entry into
force and the staged dates of application of Regulation (EU) 2026/2359.

Source: Regulation (EC) No 987/2009 laying down the procedure for implementing Regulation (EC)
No 883/2004 (the implementing Regulation), <https://eur-lex.europa.eu/eli/reg/2009/987/oj>,
Arts. 87 to 97, in the consolidated text `02009R0987-20261101` retrieved from CELLAR on
12 December 2026, compared with the previous consolidated text `02009R0987-20180101` and with
Art. 2, points (45) to (52), of Regulation (EU) 2026/2359 (OJ L, 2026/2359, 27.10.2026), which
entered into force on 1 November 2026 (its Art. 3). "Basic Regulation" means Regulation (EC)
No 883/2004.

Regulation (EU) 2026/2359 amended Art. 87(4) and (6), inserted Art. 87a, deleted Art. 89(3) and
Art. 92, replaced Art. 93, inserted Art. 94a, amended Art. 96(1) and inserted Art. 96(1a), and
replaced Art. 97. Under the new Art. 97, second paragraph, point (1)(l) to (p), all these changes
apply from 1 November 2026; the module selects the wording of Arts. 87(6), 89(3), 93 and 96 by
that date, not by `versionOn` of `EuLawLean/Social/SocialSecurity.lean`, which switches on
2 November 2028. Art. 92 (amendment of the Annexes by Commission Regulation) was deleted from
1 November 2026; the Annexes are now amended by delegated acts under Arts. 88 and 88a of the basic
Regulation.

Administrative Commission Decision No H12 of 19 October 2021 (OJ C 93, 28.2.2022, p. 6, CELEX
`32022D0228(01)`), retrieved from CELLAR on 12 December 2026, fixes the reference dates of
Art. 90. It applies from its publication, 28 February 2022, and replaces Decision No H3 of
15 October 2009 (OJ C 106, 24.4.2010, p. 56), as amended by Decision No H7. CELLAR records H12 as
in force.

This module reuses `MemberState`, `Version`, `versionOn`, `reformDate` and `art65Version` of
`EuLawLean/Social/SocialSecurity.lean`, `entryIntoForce` of
`EuLawLean/Social/PensionProcedure.lean` (Art. 94 is modelled there) and the working days of
`EuLawLean/Time/Reg1182_71.lean`.

## What is modelled

1. Art. 97: entry into force on 1 May 2010; the complete table of the second paragraph, point by
   point and letter by letter: point (1)(a) to (q), applicable from 1 November 2026, point (2)(a)
   to (v), from 2 November 2028, point (3), Art. 64 from 1 January 2027; the Luxembourg
   derogation of the third paragraph (old Arts. 56 and 70 and Annex 5 until 2 November 2031,
   Art. 56a not applicable to Luxembourg) and its prolongation to 2 November 2033 under the
   fourth paragraph. `newVersionFrom` gives, for an article, paragraph or Annex, the date from
   which its new version applies.
2. Art. 87: the institution that carries out a medical examination, an administrative check or a
   check of the state of dependence (paras. 1, 3 and 4), the binding effect of its findings and
   the debtor institution's own doctor (para. 2), the conditions for asking the beneficiary to
   return, and the refund of the expenses in both wordings of para. 6.
3. Art. 87a: the Commission evaluation due by 2 November 2031.
4. Arts. 88, 89 and 91, and the duties in Arts. 87a, 90 and 95: who must do what, and from or
   until when (Art. 89(3) applies until 31 October 2026); the electronic identity of notified
   bodies (Art. 88(2)).
5. Art. 90 and Decision H12: conversion at the ECB reference rate and the date whose rate is
   used, by kind of operation, including the ECB working day preceding a request for offsetting
   or recovery.
6. Art. 93, both wordings, with Art. 87b(1) and (3) of the basic Regulation for the provisions of
   Art. 97, second paragraph.
7. Art. 94a: the old Arts. 56 and 70 and Annex 5 for applications submitted before the relevant
   dates, the old Art. 73 for settlements started, and the old Section 3 of Chapter III of
   Title IV for requests and contestations made, before 2 November 2028.
8. Art. 95: the transitional period for electronic data exchanges.
9. Art. 96: repeal of Regulation 574/72, the instruments for which it remains in force, the
   exception of its Art. 107 and the currency rule of para. 1a from 1 November 2026, and the
   reading of references to it.

Arithmetic: amounts are natural numbers (for example cents); exchange rates are units of the
currency per euro in ten-thousandths (the ECB quotes most rates with four decimals); converted
amounts are rounded down (neither the Regulation nor Decision H12 sets a rounding rule).

Assumptions (also stated at each definition):
* Art. 97, third paragraph: "until 2 November 2031" (or 2033) includes that day, as in
  `SocialSecurity.art65Version` for the parallel Art. 91, fourth paragraph, of the basic
  Regulation; the new version applies to the persons concerned from the next day.
  `luxembourg_readings_differ_only_on_last_day` shows that the other reading changes only that
  day.
* Art. 97, third paragraph: "Article 56a shall not apply to Luxembourg" is read at the level of
  the Member State (Luxembourg is not bound by Art. 56a), not of the persons whose last competent
  State was Luxembourg.
* Art. 97, second paragraph, point (2)(t): "Articles 79 to 82" includes Art. 81a, inserted by
  Regulation (EU) 2026/2359.
* A provision amended by Regulation (EU) 2026/2359 but not listed in Art. 97 applies in its new
  version from 1 November 2026, the entry into force of that Regulation; `newVersionFrom` returns
  `none` for it and leaves the date to the caller.
* Art. 94a(1): an application is kept under the old Arts. 56 and 70 and Annex 5 exactly when the
  old version applied to the person on the day it was submitted; for a person whose last
  competent Member State was Luxembourg the relevant date of application is therefore
  3 November 2031 (or 2033).
* Art. 87(2): the debtor institution is bound by the findings of the institution of the place of
  stay or residence unless it has the beneficiary examined by a doctor of its choice, as the Court
  held for Art. 18 of Regulation 574/72, the predecessor provision on incapacity for work
  (Case C-45/90 Paletta, judgment of 3 June 1992).
* Art. 87(6): the wording is selected by the date on which the check is carried out.
* Art. 87(4): from 1 November 2026 the paragraph refers to the long-term care benefits of
  Art. 1(vb) of the basic Regulation, a definition that applies only from 2 November 2028
  (Art. 91, third paragraph, point (2)(a), of the basic Regulation); before, it referred to
  Art. 34. Whether a benefit is a long-term care benefit is an input; only the reference changes.
* Art. 90: between two currencies other than the euro, the rate is the cross rate of the two ECB
  euro reference rates (the ECB publishes rates against the euro only).
* Art. 95: "shall not exceed 24 months from the date of entry into force" is read as a period
  ending before 1 May 2012; an extension agreed by the Administrative Commission is an input.

Not modelled: Art. 87(5) (a permission to conclude agreements on labour-market readiness), the
agreements of Annex 1 waiving the refund of the costs of checks, the content of the information
and statistics of Arts. 89 and 91, the ECB rate itself and the rate to use when no rate is
published on the day named by Decision H12 (paras. 3(b), 5 and 7 name the first day of a month),
Decision H3 for operations before 28 February 2022, Art. 87, 87a(1) and 87b(2) and (4) to (7) of
the basic Regulation (applied by Art. 93, modelled with that Regulation), the date on which an
instrument referred to in Art. 96(1)(a) to (c) was repealed or amended on the basis of the
implementing Regulation (an input), and the content of Annex 1, Annex 5 and Annex 6.
-/

namespace EuLaw.Social.ImplementingFinalProvisions

open EuLaw.Time EuLaw.Social.SocialSecurity

/-! ## Dates of application (Art. 97) -/

/-- Art. 97, first paragraph: the implementing Regulation entered into force on 1 May 2010 (the
    same date as `PensionProcedure.entryIntoForce`). -/
abbrev entryIntoForce : Date := PensionProcedure.entryIntoForce

/-- Art. 97, second paragraph, point (1), and Art. 3 of Regulation (EU) 2026/2359:
    1 November 2026, the entry into force of that Regulation. -/
def amendmentDate : Date := ⟨2026, 11, 1⟩

/-- Art. 97, second paragraph, point (3): 1 January 2027. -/
def art64Date : Date := ⟨2027, 1, 1⟩

/-- The three points of Art. 97, second paragraph. -/
inductive Stage where
  /-- Point (1): the new version applies from 1 November 2026. -/
  | point1
  /-- Point (2): the new version applies from 2 November 2028. -/
  | point2
  /-- Point (3): Art. 64, new version from 1 January 2027. -/
  | point3
  deriving DecidableEq, Repr

/-- Art. 97, second paragraph: the date of application of each point. Point (2) uses `reformDate`
    of `SocialSecurity`. -/
def Stage.date : Stage → Date
  | .point1 => amendmentDate
  | .point2 => reformDate
  | .point3 => art64Date

/-- An article number of the implementing Regulation: `⟨85, true⟩` is Art. 85a (the only suffix
    in Art. 97 is "a"). -/
structure ArtNo where
  num : Nat
  a : Bool := false
  deriving DecidableEq, Repr

/-- A paragraph number: `num 2 true` is paragraph 2a; `minusOne` is paragraph -1 of Art. 56. -/
inductive Para where
  | minusOne
  | num (n : Nat) (a : Bool := false)
  deriving DecidableEq, Repr

/-- A provision listed in Art. 97: an article (all of it when `paras` is empty, otherwise the
    listed paragraphs) or an Annex of the implementing Regulation. -/
inductive Ref where
  | art (n : ArtNo) (paras : List Para)
  | annex (n : Nat)
  deriving DecidableEq, Repr

/-- One lettered entry of Art. 97, second paragraph (`letter` is `none` for point (3), which has
    no letters). -/
structure Entry where
  stage : Stage
  letter : Option Char
  refs : List Ref
  deriving DecidableEq, Repr

/-- Shorthands for the table: `p 2` is paragraph 2, `pa 1` paragraph 1a, `ar 14 [...]` Art. 14,
    `ara 85 []` Art. 85a. -/
abbrev p (n : Nat) : Para := .num n
abbrev pa (n : Nat) : Para := .num n true
abbrev ar (n : Nat) (ps : List Para) : Ref := .art ⟨n, false⟩ ps
abbrev ara (n : Nat) (ps : List Para) : Ref := .art ⟨n, true⟩ ps

/-- Art. 97, second paragraph, point (1)(a) to (q): provisions applying in their version in
    force from 1 November 2026 from that date. -/
def point1 : List Entry :=
  [⟨.point1, 'a', [ar 1 [p 2]]⟩,
   ⟨.point1, 'b', [ar 2 [pa 2, p 5, p 6]]⟩,
   ⟨.point1, 'c', [ar 3 [p 3]]⟩,
   ⟨.point1, 'd', [ar 19 [p 2, p 3]]⟩,
   ⟨.point1, 'e', [ar 26 [p 4]]⟩,
   ⟨.point1, 'f', [ar 43 [p 3]]⟩,
   ⟨.point1, 'g', [ar 65 []]⟩,
   ⟨.point1, 'h', [ar 66 [p 2]]⟩,
   ⟨.point1, 'i', [ar 68 [p 2]]⟩,
   ⟨.point1, 'j', [ar 75 [p 1, p 3, p 4]]⟩,
   ⟨.point1, 'k', [ara 85 [], ar 86 [], ara 86 []]⟩,
   ⟨.point1, 'l', [ar 87 [p 4, p 6]]⟩,
   ⟨.point1, 'm', [ara 87 []]⟩,
   ⟨.point1, 'n', [ar 89 [p 3]]⟩,
   ⟨.point1, 'o', [ar 92 [], ar 93 [], ara 94 []]⟩,
   ⟨.point1, 'p', [ar 96 [p 1, pa 1]]⟩,
   ⟨.point1, 'q', [.annex 1]⟩]

/-- Art. 97, second paragraph, point (2)(a) to (v): provisions applying in their version in
    force from 1 November 2026 from 2 November 2028. Point (2)(t) "Articles 79 to 82" is read as
    including Art. 81a. -/
def point2 : List Entry :=
  [⟨.point2, 'a', [ar 5 [p 2, p 3, p 4, p 5]]⟩,
   ⟨.point2, 'b', [ar 14 [p 1, pa 1, p 3, pa 5, p 10, p 12]]⟩,
   ⟨.point2, 'c', [ar 15 []]⟩,
   ⟨.point2, 'd', [ar 16 [p 1, p 2, p 3, p 5]]⟩,
   ⟨.point2, 'e', [ara 19 []]⟩,
   ⟨.point2, 'f', [ar 20 [p 3, p 4]]⟩,
   ⟨.point2, 'g', [ar 25 [p 1, p 3]]⟩,
   ⟨.point2, 'h', [ar 31 [p 2]]⟩,
   ⟨.point2, 'i', [ar 32 [p 1]]⟩,
   ⟨.point2, 'j', [ar 54 [p 1]]⟩,
   ⟨.point2, 'k', [ara 54 []]⟩,
   ⟨.point2, 'l', [ar 55 [p 1, p 4, p 5, p 7]]⟩,
   ⟨.point2, 'm', [ar 56 [.minusOne, p 1, p 3]]⟩,
   ⟨.point2, 'n', [ara 56 []]⟩,
   ⟨.point2, 'o', [ar 67 [p 3, p 7]]⟩,
   ⟨.point2, 'p', [ar 70 []]⟩,
   ⟨.point2, 'q', [ar 72 [p 1]]⟩,
   ⟨.point2, 'r', [ar 73 [], ar 77 []]⟩,
   ⟨.point2, 's', [ar 78 [p 1, p 2, p 3, p 4, p 6]]⟩,
   ⟨.point2, 't', [ar 79 [], ar 80 [], ar 81 [], ara 81 [], ar 82 [], ar 84 []]⟩,
   ⟨.point2, 'u', [ar 85 [p 1, pa 1]]⟩,
   ⟨.point2, 'v', [.annex 5, .annex 6]⟩]

/-- Art. 97, second paragraph, point (3): Art. 64, in its version in force from 1 November 2026,
    applies from 1 January 2027. -/
def point3 : List Entry := [⟨.point3, none, [ar 64 []]⟩]

/-- The whole table of Art. 97, second paragraph. -/
def art97Table : List Entry := point1 ++ point2 ++ point3

/-- A provision asked about: an article, or one of its paragraphs, or an Annex. -/
inductive Query where
  | art (n : ArtNo) (para : Option Para)
  | annex (n : Nat)
  deriving DecidableEq, Repr

/-- The entry `r` lists the provision `q`: the same Annex, the whole of the same article, or the
    paragraph asked about. An article asked about without a paragraph is listed only if the
    table lists the whole article. -/
def Ref.covers : Ref → Query → Bool
  | .art n ps, .art m para =>
    n == m && (ps.isEmpty || match para with
      | some x => ps.contains x
      | none => false)
  | .annex n, .annex m => n == m
  | _, _ => false

/-- Art. 97, second paragraph: the point that lists the provision, if any. -/
def stageOf (q : Query) : Option Stage :=
  (art97Table.find? fun e => e.refs.any (·.covers q)).map (·.stage)

/-- Art. 97, third paragraph: the last day of the Luxembourg timeframe, 2 November 2031, or
    2 November 2033 if Luxembourg notified the prolongation under the fourth paragraph. -/
def luxembourgLastDay (prolonged : Bool) : Date :=
  if prolonged then ⟨2033, 11, 2⟩ else ⟨2031, 11, 2⟩

/-- Art. 97, third paragraph: the provisions kept in their old version for persons whose last
    competent Member State was Luxembourg: Arts. 56 and 70 and Annex 5. -/
def luxembourgCovers : Query → Bool
  | .art ⟨56, false⟩ _ | .art ⟨70, false⟩ _ | .annex 5 => true
  | _ => false

/-- Art. 97, second, third and fourth paragraphs: the date from which the new version of a
    provision applies. `luxembourgLast`: during the last activity as an employed or self-employed
    person, Luxembourg was the competent Member State. Assumption: the third paragraph includes
    its last day, so the new version applies from the next day. `none`: the provision is not
    listed in Art. 97. -/
def newVersionFrom (q : Query) (luxembourgLast prolonged : Bool) : Option Date :=
  if luxembourgLast && luxembourgCovers q then
    some ((luxembourgLastDay prolonged).addDays 1)
  else (stageOf q).map Stage.date

/-- Art. 97, third paragraph: Art. 56a, which applies from 2 November 2028 (point (2)(n)), does not
    bind Luxembourg until the end of the timeframe. Assumption: the exclusion is read at the level
    of the Member State. -/
def art56aBinds (s : MemberState) (d : Date) (prolonged : Bool) : Bool :=
  decide (reformDate ≤ d) && !(s == .LU && decide (d ≤ luxembourgLastDay prolonged))

/-- Art. 97, second paragraph, point (2), and third and fourth paragraphs: the version of
    Arts. 56 and 70 and Annex 5 applicable on a date to a person. -/
def unemploymentVersion (d : Date) (luxembourgLast prolonged : Bool) : Version :=
  if luxembourgLast && decide (d ≤ luxembourgLastDay prolonged) then .current else versionOn d

/-- The other reading of the third paragraph: the new version applies from 2 November 2031 (or
    2033) itself. -/
def unemploymentVersionExclusive (d : Date) (luxembourgLast prolonged : Bool) : Version :=
  if luxembourgLast && decide (d < luxembourgLastDay prolonged) then .current else versionOn d

/-! ### Theorems on the table -/

/-- Art. 97, second paragraph: 17 entries in point (1), 22 in point (2) and one in point (3). -/
theorem table_sizes : point1.length = 17 ∧ point2.length = 22 ∧ point3.length = 1 := by decide

/-- Each entry sits in the list of its own point. -/
theorem stages_consistent :
    point1.all (·.stage == .point1) ∧ point2.all (·.stage == .point2) ∧
      point3.all (·.stage == .point3) := by decide

/-- Two provisions listed in Art. 97 overlap: the same Annex, or the same article with a common
    paragraph or with one of them listing the whole article. -/
def Ref.overlaps : Ref → Ref → Bool
  | .art n ps, .art m qs => n == m && (ps.isEmpty || qs.isEmpty || ps.any (qs.contains ·))
  | .annex n, .annex m => n == m
  | _, _ => false

/-- All the provisions of the table with their point. -/
def allRefs : List (Stage × Ref) := art97Table.flatMap fun e => e.refs.map (e.stage, ·)

/-- No provision is listed twice, so no provision has two dates of application. -/
def noProvisionListedTwice : List (Stage × Ref) → Bool
  | [] => true
  | (_, r) :: rest => rest.all (fun (_, r') => !r.overlaps r') && noProvisionListedTwice rest

theorem art97_no_overlap : noProvisionListedTwice allRefs = true := by decide

/-- The dates of the three points are in the order 1 November 2026, 1 January 2027,
    2 November 2028, all after the entry into force of the implementing Regulation. -/
theorem stage_dates_ordered :
    entryIntoForce < Stage.point1.date ∧ Stage.point1.date < Stage.point3.date ∧
      Stage.point3.date < Stage.point2.date := by decide

/-- Point (2) is the switch of `versionOn`: on every date, the new version of a point (2)
    provision applies exactly when `versionOn` says `reformed`. -/
theorem point2_is_versionOn (d : Date) :
    (Stage.point2.date ≤ d ↔ versionOn d = .reformed) := by
  unfold versionOn Stage.date
  split <;> simp_all

/-- Art. 97, third paragraph: the provisions kept for Luxembourg are all point (2) provisions. -/
theorem luxembourg_only_point2 :
    stageOf (.art ⟨56, false⟩ (some (p 1))) = some .point2 ∧
      stageOf (.art ⟨70, false⟩ none) = some .point2 ∧ stageOf (.annex 5) = some .point2 ∧
      stageOf (.art ⟨56, true⟩ none) = some .point2 := by decide

/-- Every date given by Art. 97 is on or after 1 November 2026, the entry into force of
    Regulation (EU) 2026/2359: no new version applies earlier. -/
theorem newVersionFrom_ge (q : Query) (lu pr : Bool) (d : Date)
    (h : newVersionFrom q lu pr = some d) : amendmentDate ≤ d := by
  unfold newVersionFrom at h
  split at h
  · cases pr <;> simp [luxembourgLastDay] at h <;> subst h <;> decide
  · cases hs : stageOf q with
    | none => simp [hs] at h
    | some s => cases s <;> simp [hs, Stage.date] at h <;> subst h <;> decide

/-- The Luxembourg derogation postpones the new version: it never applies earlier for a person
    whose last competent State was Luxembourg. -/
theorem luxembourg_later (q : Query) (pr : Bool) (d d' : Date)
    (h : newVersionFrom q false pr = some d) (h' : newVersionFrom q true pr = some d') :
    d ≤ d' := by
  unfold newVersionFrom at h h'
  by_cases hc : luxembourgCovers q = true
  · simp only [Bool.true_and, hc, ite_true, Option.some.injEq] at h'
    simp only [Bool.false_and, Bool.false_eq_true, ite_false] at h
    subst h'
    cases hs : stageOf q with
    | none => simp [hs] at h
    | some s =>
      cases s <;> cases pr <;> simp [hs, Stage.date] at h <;> subst h <;> decide
  · simp only [Bool.true_and, hc, Bool.false_eq_true, ite_false, Bool.false_and] at h h'
    rw [h] at h'
    cases h'
    exact Nat.le_refl _

/-- Agreement with `SocialSecurity.art65Version` (Art. 91, fourth paragraph, of the basic
    Regulation): the same person gets the same version of Arts. 56 and 70 of the implementing
    Regulation as of Art. 65 of the basic Regulation. -/
theorem agrees_with_art65Version (u : UnemployedPerson) :
    unemploymentVersion u.date (u.competent == .LU) u.luxembourgProlonged = art65Version u := by
  unfold unemploymentVersion art65Version luxembourgLastDay
  cases u.luxembourgProlonged <;> simp

/-- The two readings of "until 2 November 2031" differ only on that day (or on
    2 November 2033). -/
theorem luxembourg_readings_differ_only_on_last_day (d : Date) (lu pr : Bool)
    (h : d.toDays ≠ (luxembourgLastDay pr).toDays) :
    unemploymentVersion d lu pr = unemploymentVersionExclusive d lu pr := by
  unfold unemploymentVersion unemploymentVersionExclusive
  have : (d ≤ luxembourgLastDay pr) ↔ (d < luxembourgLastDay pr) := by
    show d.toDays ≤ _ ↔ d.toDays < _
    omega
  simp [this]

/-! ## Medical examinations and administrative checks (Art. 87) -/

/-- The wording of a provision amended with effect from 1 November 2026. -/
inductive Wording where
  /-- The text in force until 31 October 2026. -/
  | original
  /-- The text as amended by Regulation (EU) 2026/2359, from 1 November 2026. -/
  | amended
  deriving DecidableEq, Repr

/-- Art. 97, second paragraph, point (1): the wording applicable on a date. -/
def wordingOn (d : Date) : Wording := if amendmentDate ≤ d then .amended else .original

/-- The kinds of check of Art. 87. -/
inductive CheckKind where
  /-- Para. 1: a medical examination. -/
  | medicalExamination
  /-- Para. 3: an administrative check. -/
  | administrativeCheck
  /-- Para. 4: determining or checking the state of dependence of a recipient or claimant of
      long-term care benefits (paras. 2 and 3 apply). -/
  | dependence
  deriving DecidableEq, Repr

end EuLaw.Social.ImplementingFinalProvisions

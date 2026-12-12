import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# EMIR, Regulation (EU) No 648/2012 (partial)

Regulation (EU) No 648/2012 of the European Parliament and of the Council of 4 July 2012 on OTC
derivatives, central counterparties and trade repositories, OJ L 201, 27.7.2012, p. 1,
ELI http://data.europa.eu/eli/reg/2012/648/oj.

## Version used

Consolidated version 02012R0648-20250117 (CELLAR). It incorporates, among others, EMIR Refit
Regulation (EU) 2019/834, EMIR 2.2 Regulation (EU) 2019/2099 (tiering of third-country CCPs),
the CCP Recovery and Resolution Regulation (EU) 2021/23, DORA Regulation (EU) 2022/2554 and
EMIR 3 Regulation (EU) 2024/2987. CELLAR records no amending act later than 2024/2987 and
Directive (EU) 2025/1. Directive 2025/1 (Art. 93, read) only adds Art. 81(3)(s), from
30 January 2027 (consolidation 02012R0648-20270130); it does not touch the articles modelled.

Dates of the main amending acts, read in their OJ texts: Regulation 2019/834 (EMIR Refit),
OJ L 141 of 28 May 2019, in force on 17 June 2019 and applicable from then, except Art. 9(1a)
to (1d) (from 18 June 2020) and Arts. 4(3a), 38(6) and (7), 39(11), 78(9) and (10) (later
dates); Regulation 2019/2099 (EMIR 2.2), OJ L 322 of 12 December 2019, in force on
1 January 2020.

EMIR 3 deferral, read in the OJ text of Regulation (EU) 2024/2987 (Art. 2): it applies from
24 December 2024, except Art. 1 points (4) and (9) (the new Art. 4a(1) to (3) and Art. 10(1) to
(3)), which apply only from the entry into force of the regulatory technical standards under
Art. 10(4). Those standards are Commission Delegated Regulation (EU) 2026/2343 of 14 July 2026
(OJ L, 21.10.2026), which enters into force on the twentieth day following publication, that is
10 November 2026 (proved below with `entryIntoForce`). The 2025 consolidation still prints the
former wording of Arts. 4a(1) to (3) and 10(1) to (3); this module reads the new wording in the
OJ text of 2024/2987 and switches regime on 10 November 2026 (`regimeAt`).

Clearing thresholds: Delegated Regulation (EU) No 149/2013, read in its original OJ text, in the
consolidated versions 02013R0149-20221129 (after Delegated Regulation (EU) 2022/2310) and
02013R0149-20261110 (after 2026/2343), and in the OJ text of 2026/2343.

Art. 89(1) transitional period for pension scheme arrangements: extended to 18 June 2022 by
Delegated Regulation (EU) 2021/962 and to 18 June 2023 by Delegated Regulation (EU) 2022/1671
(both read, Art. 1).

## Checked figures and rules

* Art. 3: intragroup transactions of non-financial (para. 1) and financial counterparties
  (para. 2, points (a) to (d)); same consolidation (para. 3); no intragroup exemption for
  counterparties in third countries that are high-risk under Art. 9 of Directive 2015/849 or in
  Annex I of the EU list of non-cooperative tax jurisdictions (para. 4) or designated by
  delegated act (para. 5).
* Art. 4(1): clearing obligation for declared classes, for the five pairings of points (a)(i) to
  (v), contracts entered into or novated on or after the date the obligation takes effect, both
  counterparties qualifying on that date; second subparagraph: third-country pension scheme
  arrangements exempted under national law. Art. 4(2): intragroup exemption, notification not
  less than 30 calendar days before use (two Union counterparties) or authorisation within 30
  calendar days (Union and third-country counterparty). Art. 4(5): covered bonds and STS
  securitisations. Art. 4b: post-trade risk reduction transactions.
* Art. 4a (EMIR 3 wording, from 10 November 2026): a financial counterparty is subject to the
  clearing obligation for all classes when it does not calculate, or when its uncleared
  positions exceed any uncleared threshold, or its aggregate positions exceed any aggregate
  threshold; notification, four months to establish clearing arrangements, obligation for
  contracts entered into more than four months after notification; para. 2: remains subject
  until it demonstrates it is below; para. 3: group-wide, fund level for UCITS and AIFs;
  para. 5: uncleared position defined. Former wording (until 9 November 2026): aggregate
  month-end average position of the group against the Art. 10(4)(b) thresholds.
* Art. 10 (EMIR 3 wording, from 10 November 2026): a non-financial counterparty whose uncleared
  non-hedging positions exceed the threshold in one or more classes is subject only for those
  classes (all classes if it does not calculate); para. 3 counts only its own contracts not
  cleared at an authorised or recognised CCP and not objectively reducing risk. Former wording:
  positions of the counterparty and the other non-financial entities of its group, cleared or
  not.
* Delegated Regulation 149/2013 Art. 11 (original): EUR 1 billion credit, 1 billion equity,
  3 billion interest rate, 3 billion FX, 3 billion commodity and other; 2022/2310 raised the
  last to EUR 4 billion (consolidation of 29 November 2022). From 10 November 2026: Art. 11
  (aggregate positions of financial counterparties) EUR 1 billion credit, EUR 3 billion interest
  rate; Art. 11a (uncleared positions) EUR 0,8 billion credit, 0,7 billion equity, 2,2 billion
  interest rate, 3 billion FX, 4 billion commodity and emission allowance combined.
* Art. 7a: active account for counterparties subject to the clearing obligation on 24 December
  2024 or later that exceed the threshold in the Art. 7a(6) categories (euro and zloty interest
  rate derivatives, euro short-term interest rate derivatives); establish within six months;
  representativeness not applicable below EUR 6 billion of notional clearing volume
  outstanding (client clearing excluded); five trades per most relevant subcategory, one trade
  where five-trade total exceeds half of the trades of the preceding 12 months; exemption from
  para. 3(a) to (c) at 85 % cleared at Union CCPs; reference period at least six months below
  EUR 100 billion, at least one month above; at most three classes, four maturity ranges, three
  size ranges, five most relevant subcategories; periodic penalty payment at most 3 % of the
  average daily turnover, for at most six months. Art. 7b(1): reporting every six months.
* Art. 9: reporting no later than the working day following conclusion, modification or
  termination; contracts outstanding on or entered into after 12 February 2014; records kept
  five years after termination; para. 1a: the financial counterparty reports for a
  non-financial counterparty below the threshold unless the latter opts to report; third-country
  financial counterparty carve-out; paras. 1b and 1c: UCITS management company and AIFM;
  intragroup exemption with a non-financial counterparty, valid unless the authorities disagree
  within three months.
* Art. 11: confirmation, reconciliation (para. 1); daily mark-to-market for financial and
  non-financial counterparties above the threshold (para. 2); exchange of collateral for
  financial counterparties for contracts from 16 August 2012 and for non-financial
  counterparties after the threshold is exceeded, with a four-month grace period after the
  notification (para. 3); initial margin model authorisation within six months (new model) or
  three months (change); para. 3a: single stock and equity index options exempt; paras. 5 to
  10: intragroup exemptions and their procedures.
* Delegated Regulation 149/2013 Arts. 12 to 15 (risk mitigation detail): confirmation by the end
  of the business day after execution (financial and non-financial counterparties above the
  threshold) or the second business day (others), plus one business day after 16.00 or across
  time zones; reconciliation every business day at 500 contracts, weekly at 51 to 499,
  quarterly at 50 or fewer; for non-financial counterparties below the threshold quarterly above
  100 contracts, yearly otherwise; compression analysis at 500 uncleared contracts; disputes
  above EUR 15 million outstanding at least 15 business days reported.
* Arts. 14 and 16: authorisation valid in the whole Union; initial capital at least
  EUR 7,5 million.
* Art. 17: acknowledgement within 2 working days; completeness within 20 working days (10 for an
  extension under Art. 15); risk assessment within 80 working days (40), extendable once by at
  most 10 working days; ESMA and college opinions within 15 working days; decision within 10
  working days of the opinions.
* Art. 25: Tier 1 recognition conditions (para. 2(a) to (e)); Tier 2 determination (para. 2a)
  and additional conditions (para. 2b(a), (b)); para. 2c: services of substantial systemic
  importance only by an authorised CCP after an adaptation period of at most two years,
  extendable once by six months; completeness within 30 working days, Tier 1 information within
  30 working days and decision within 180 working days of completeness; review at least every
  five years.
* Art. 42(3): default fund covers the default of the largest clearing member or of the second
  and third largest if larger; Art. 43(2): default fund and other resources cover the two
  largest; Art. 45: default waterfall.
* Art. 89(1): pension scheme arrangements' solvency hedges exempt from clearing until
  18 June 2023 (as extended).
* Art. 91: entry into force on the twentieth day following publication (27 July 2012), that is
  16 August 2012.

## Assumptions

* `Regime.legacy` models the Refit wording of Arts. 4a and 10, applicable from 17 June 2019 to
  9 November 2026. The original 2012 wording (before Refit) was not read and earlier dates are
  not modelled, although `regimeAt` returns `.legacy` for them.

* A position is given per threshold bucket as the list of the twelve month-end values; the
  average exceeds a threshold when the sum exceeds twelve times the threshold ("exceeds" is
  strict). Commodity and emission allowance positions (and, before 10 November 2026, other
  derivatives) are entered combined in the commodity bucket; after that date, derivatives in no
  bucket of Art. 11a count for no threshold.
* Both regimes are switched on the same day (10 November 2026), for all counterparties; the
  model does not address counterparties that had notified under the former wording before then.
* Under the new Art. 4a(1) a financial counterparty is subject when either the uncleared or the
  aggregate test is failed (or not calculated), as points (a) and (b) are joined by "or".
* Art. 7a(1) does not say which threshold is "the clearing threshold in any of the categories"
  of para. 6; the model takes that test as a Boolean input. "The resulting number of trades" in
  para. 4, fifth subparagraph, is read as the trades the five-trade rule would require over the
  preceding 12 months. A notional of exactly EUR 100 billion falls in neither branch of para. 8,
  fourth subparagraph (the model returns `none`).
* Art. 9(1), sixth subparagraph, refers to "the exemption referred to in the third
  subparagraph"; the exemption is in the fifth subparagraph, and the model reads it so.
* Working days are counted with the holiday list supplied by the caller; the Act does not say
  whose calendar applies. Months and the 30-calendar-day notice of Art. 4(2) are counted under
  Regulation 1182/71 (`periodEnd`) or as plain calendar days (`addDays`) as stated per function.
* "Until 18 June 2023" in Art. 89(1) as extended is read inclusively.
* Art. 45 fixes the order defaulter margin, defaulter default fund contribution, dedicated own
  resources, then non-defaulters' contributions and other resources, but not the order between
  the last two; the model uses non-defaulters' default fund contributions first.
* Qualitative conditions (consolidation, centralised risk procedures, no impediment to transfer
  of funds, Tier 2 compliance, PTRR conditions) are Boolean inputs.

Not modelled: the procedure to declare classes (Arts. 5 and 6), trading venue and CCP access
(Arts. 7, 8), clearing services terms (Art. 4(3a)), sanctions (Art. 12), equivalence (Art. 13),
CCP organisation and conduct (Arts. 26 to 41, 44, 46 to 50), interoperability (Arts. 51 to
54), trade repositories (Arts. 55 to 82), ESMA powers over Tier 2 CCPs and trade
repositories. No judgment of the Court of Justice interpreting these articles was read in this
run.
-/

namespace EuLaw.Finance.EMIR

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays addWorkingDays_add le_addWorkingDays
  addWorkingDays_mono_start)

/-- Amounts are in euro cents (Arts. 7a, 16; Delegated Regulation 149/2013 Arts. 11, 11a, 15). -/
def eur (n : Nat) : Nat := n * 100

/-- EUR million, in cents (Delegated Regulation 149/2013 Arts. 11 and 11a). -/
def mio (n : Nat) : Nat := eur (n * 1000000)

/-! ## Dates (Art. 91; Regulation 2024/2987 Art. 2; Delegated Regulation 2026/2343 Art. 2) -/

/-- Art. 91: publication in OJ L 201 of 27 July 2012. -/
def published : Date := ⟨2012, 7, 27⟩

/-- Art. 91: entry into force, 16 August 2012. -/
def inForce : Date := ⟨2012, 8, 16⟩

/-- Art. 91: twentieth day following publication. -/
theorem inForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by decide

/-- Arts. 4a(2) and 10(2): Regulation 2019/834 (EMIR Refit) published 28 May 2019. -/
def refitPublished : Date := ⟨2019, 5, 28⟩

/-- Regulation 2019/834: in force 17 June 2019 (the date of Arts. 4a(2) and 10(2)). -/
def refitInForce : Date := ⟨2019, 6, 17⟩

/-- Arts. 4a(2) and 10(2): Regulation 2019/834 entered into force on the twentieth day
    following publication. -/
theorem refitInForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce refitPublished none = refitInForce := by
  decide

/-- Regulation 2024/2987 (EMIR 3) Art. 2: published 4 December 2024. -/
def emir3Published : Date := ⟨2024, 12, 4⟩

/-- Regulation 2024/2987 Art. 2: in force and applicable from 24 December 2024 (Art. 7a(1)). -/
def emir3Applies : Date := ⟨2024, 12, 24⟩

/-- Regulation 2024/2987 Art. 2: twentieth day following publication. -/
theorem emir3Applies_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce emir3Published none = emir3Applies := by
  decide

/-- Delegated Regulation 2026/2343 (thresholds RTS under Art. 10(4)): published 21 October 2026. -/
def rts2026Published : Date := ⟨2026, 10, 21⟩

/-- Delegated Regulation 2026/2343 Art. 2, and Regulation 2024/2987 Art. 2: date from which the
    new Arts. 4a(1) to (3) and 10(1) to (3) and the new thresholds apply, 10 November 2026. -/
def rts2026InForce : Date := ⟨2026, 11, 10⟩

/-- Delegated Regulation 2026/2343 Art. 2: twentieth day following publication. -/
theorem rts2026InForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce rts2026Published none = rts2026InForce := by
  decide

/-- Delegated Regulation 149/2013 Art. 11(e) as amended by 2022/2310: from 29 November 2022
    (date of the consolidated version incorporating it). -/
def commodity4bnFrom : Date := ⟨2022, 11, 29⟩

/-- Arts. 4a and 10: the wording of the threshold tests in force on a date. -/
inductive Regime where
  /-- Former Arts. 4a(1) to (3) and 10(1) to (3), until 9 November 2026. -/
  | legacy
  /-- Arts. 4a(1) to (3) and 10(1) to (3) as replaced by Regulation 2024/2987. -/
  | emir3
  deriving DecidableEq, Repr

/-- Regulation 2024/2987 Art. 2: the EMIR 3 threshold tests apply from 10 November 2026. -/
def regimeAt (d : Date) : Regime := if d < rts2026InForce then .legacy else .emir3

/-! ## Clearing thresholds (Art. 10(4)(b), Art. 4a(4); Delegated Regulation 149/2013) -/

/-- Delegated Regulation 149/2013 Arts. 11 and 11a: the asset classes for which a threshold is
    set. `commodity` covers commodity and emission allowance derivatives (and, under the
    former Art. 11(e), all other derivatives). -/
inductive Bucket where
  | credit
  | equity
  | interestRate
  | fx
  | commodity
  deriving DecidableEq, Repr

/-- Delegated Regulation 149/2013 Arts. 11 and 11a: the five buckets. -/
def Bucket.all : List Bucket := [.credit, .equity, .interestRate, .fx, .commodity]

/-- Every bucket is listed (helper for Art. 10(1)). -/
theorem Bucket.mem_all (b : Bucket) : b ∈ Bucket.all := by cases b <;> simp [Bucket.all]

/-- Delegated Regulation 149/2013 Art. 11, until 9 November 2026: thresholds on all positions,
    EUR 1 billion credit and equity, 3 billion interest rate and FX, 3 billion (4 billion from
    29 November 2022, Delegated Regulation 2022/2310) commodity and other. -/
def legacyThreshold (d : Date) : Bucket → Nat
  | .credit => mio 1000
  | .equity => mio 1000
  | .interestRate => mio 3000
  | .fx => mio 3000
  | .commodity => if d < commodity4bnFrom then mio 3000 else mio 4000

/-- Delegated Regulation 149/2013 Art. 11a (inserted by 2026/2343), Art. 10(4)(b): thresholds
    for uncleared positions. -/
def unclearedThreshold : Bucket → Nat
  | .credit => mio 800
  | .equity => mio 700
  | .interestRate => mio 2200
  | .fx => mio 3000
  | .commodity => mio 4000

/-- Delegated Regulation 149/2013 Art. 11 (replaced by 2026/2343), Art. 4a(4): thresholds for
    aggregate positions of financial counterparties, credit and interest rate only. -/
def aggregateThreshold : Bucket → Option Nat
  | .credit => some (mio 1000)
  | .interestRate => some (mio 3000)
  | _ => none

/-- Arts. 4a(1), 4a(5) and 10(1): the month-end average of `monthEnds` (the previous 12
    month-ends) exceeds `thr`; compared as sum against count times threshold. -/
def avgExceeds (monthEnds : List Nat) (thr : Nat) : Bool :=
  decide (monthEnds.length * thr < monthEnds.sum)

/-- Helper for Art. 10(1): a higher threshold is harder to exceed. -/
theorem avgExceeds_antitone (m : List Nat) {t₁ t₂ : Nat} (h : t₁ ≤ t₂)
    (hx : avgExceeds m t₂ = true) : avgExceeds m t₁ = true := by
  simp only [avgExceeds, decide_eq_true_eq] at *
  have := Nat.mul_le_mul_left m.length h
  omega

/-- Helper for Art. 10(1): twelve equal month-ends exceed the threshold exactly when the
    position exceeds it. -/
theorem avgExceeds_constant (x t : Nat) :
    avgExceeds [x, x, x, x, x, x, x, x, x, x, x, x] t = decide (t < x) := by
  simp only [avgExceeds, List.length_cons, List.length_nil, List.sum_cons, List.sum_nil]
  apply decide_eq_decide.mpr
  constructor <;> intro <;> omega

/-- Art. 10(4)(b), Delegated Regulation 2026/2343: every uncleared threshold is at most the
    former threshold of the same class in force since 29 November 2022 (not before: the
    commodity threshold was then EUR 3 billion, below the new EUR 4 billion). -/
theorem uncleared_le_legacy (d : Date) (hd : commodity4bnFrom ≤ d) (b : Bucket) :
    unclearedThreshold b ≤ legacyThreshold d b := by
  have h : ¬ d < commodity4bnFrom := fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h hd)
  cases b <;> simp only [unclearedThreshold, legacyThreshold, h, ↓reduceIte] <;> decide

/-! ## Financial counterparties (Art. 4a) -/

/-- Art. 4a(1) and (3): the positions a financial counterparty may calculate, per bucket, as the
    twelve month-end values, group-wide (fund level for UCITS and AIFs). -/
structure FCPositions where
  /-- Art. 4a(1): whether it calculated its positions. -/
  calculated : Bool
  /-- Art. 4a(1)(a), (3) and (5): contracts not cleared at an authorised or recognised CCP. -/
  uncleared : Bucket → List Nat
  /-- Art. 4a(1)(b) and (3): cleared and uncleared contracts. -/
  aggregate : Bucket → List Nat

/-- Art. 4a(1), second subparagraph: the financial counterparty meets the conditions for the
    clearing obligation (for all classes). Former wording until 9 November 2026: aggregate
    positions against the Art. 11 thresholds; EMIR 3 wording: uncleared positions against
    Art. 11a or aggregate positions against Art. 11. -/
def fcAbove (d : Date) (p : FCPositions) : Bool :=
  !p.calculated ||
    match regimeAt d with
    | .legacy => Bucket.all.any (fun b => avgExceeds (p.aggregate b) (legacyThreshold d b))
    | .emir3 =>
        Bucket.all.any (fun b => avgExceeds (p.uncleared b) (unclearedThreshold b)) ||
        Bucket.all.any (fun b => match aggregateThreshold b with
          | some t => avgExceeds (p.aggregate b) t
          | none => false)

/-- Art. 4a(1): a financial counterparty that does not calculate is subject. -/
theorem fcAbove_of_not_calculated (d : Date) (p : FCPositions) (h : p.calculated = false) :
    fcAbove d p = true := by
  simp [fcAbove, h]

/-- Art. 4a(1)(a): under EMIR 3, exceeding one uncleared threshold suffices. -/
theorem fcAbove_of_uncleared (d : Date) (p : FCPositions) (hd : regimeAt d = .emir3) (b : Bucket)
    (h : avgExceeds (p.uncleared b) (unclearedThreshold b) = true) : fcAbove d p = true := by
  simp only [fcAbove, hd, Bool.or_eq_true, List.any_eq_true]
  exact Or.inr (Or.inl ⟨b, Bucket.mem_all b, h⟩)

/-! ## Non-financial counterparties (Art. 10) -/

/-- Art. 10(1) and (3): the positions of a non-financial counterparty, per bucket, as twelve
    month-end values, excluding contracts objectively reducing commercial or treasury risk. -/
structure NFCPositions where
  /-- Art. 10(1): whether it calculated its positions. -/
  calculated : Bool
  /-- Former Art. 10(3): its and its group's non-financial entities' contracts, cleared or not. -/
  groupNonHedging : Bucket → List Nat
  /-- Art. 10(3) as replaced by 2024/2987: its own contracts not cleared at an authorised or
      recognised CCP. -/
  ownUnclearedNonHedging : Bucket → List Nat

/-- Art. 10(1)(c): the classes for which the non-financial counterparty is subject to the
    clearing obligation: those whose threshold is exceeded, or all if it did not calculate. -/
def nfcClass (d : Date) (p : NFCPositions) (b : Bucket) : Bool :=
  !p.calculated ||
    match regimeAt d with
    | .legacy => avgExceeds (p.groupNonHedging b) (legacyThreshold d b)
    | .emir3 => avgExceeds (p.ownUnclearedNonHedging b) (unclearedThreshold b)

/-- Art. 10(1), second subparagraph: the non-financial counterparty exceeds in some class. -/
def nfcAbove (d : Date) (p : NFCPositions) : Bool := Bucket.all.any (nfcClass d p)

/-- Art. 10(1)(c): subject in a class only if above in some class. -/
theorem nfcAbove_of_class (d : Date) (p : NFCPositions) (b : Bucket)
    (h : nfcClass d p b = true) : nfcAbove d p = true := by
  simp only [nfcAbove, List.any_eq_true]
  exact ⟨b, Bucket.mem_all b, h⟩

/-- Art. 10(1)(c): a non-financial counterparty that does not calculate is subject in all
    classes. -/
theorem nfcClass_of_not_calculated (d : Date) (p : NFCPositions) (h : p.calculated = false)
    (b : Bucket) : nfcClass d p b = true := by
  simp [nfcClass, h]

/-! ## Onset and exit (Arts. 4a(1)-(2), 10(1)-(2)) -/

/-- Arts. 4a(1)(iii) and 10(1)(c): contracts entered into or novated more than four months
    after the notification are subject. -/
def coveredAfterNotification (notified entered : Date) : Bool :=
  decide (notified.addMonths 4 < entered)

/-- Arts. 4a(1)(ii) and 10(1)(b): clearing arrangements within four months of the
    notification (day number, Reg 1182/71). -/
def arrangementsDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.months 4)

/-- Arts. 4a(1) and 10(1): the obligation never reaches contracts entered on or before the
    four-month mark, and the arrangements deadline falls on or after that mark. -/
theorem fourMonths_order (hol : List Date) (notified : Date) :
    coveredAfterNotification notified (notified.addMonths 4) = false ∧
    (notified.addMonths 4).toDays ≤ arrangementsDeadline hol notified := by
  refine ⟨?_, ?_⟩
  · simp only [coveredAfterNotification, decide_eq_false_iff_not]
    exact Nat.lt_irrefl _
  · exact lastDay_le_periodEnd hol notified (.months 4)

/-- Arts. 4a(1) and 10(1): a later contract is covered whenever an earlier one is. -/
theorem coveredAfterNotification_mono (n : Date) {e₁ e₂ : Date} (h : e₁ ≤ e₂)
    (h₁ : coveredAfterNotification n e₁ = true) : coveredAfterNotification n e₂ = true := by
  unfold coveredAfterNotification at *
  simp only [decide_eq_true_eq] at *
  exact Nat.lt_of_lt_of_le h₁ h

/-- Arts. 4a(2) and 10(2): a counterparty subject to the clearing obligation remains subject
    until it demonstrates to its authority that it is below the thresholds. -/
def remainsSubject (subject demonstratedBelow : Bool) : Bool := subject && !demonstratedBelow

/-- Arts. 4a(2) and 10(2): falling below without demonstration does not end the obligation. -/
theorem remainsSubject_sticky : remainsSubject true false = true := rfl

/-! ## Intragroup transactions (Art. 3) -/

/-- Art. 3: the category of each counterparty to an intragroup transaction. -/
inductive GroupEntity where
  /-- Art. 2(8): financial counterparty. -/
  | fc
  /-- Art. 2(9): non-financial counterparty. -/
  | nfc
  /-- Art. 3(2)(a)(ii): financial holding company, financial institution or ancillary services
      undertaking subject to appropriate prudential requirements. -/
  | otherFinancial
  deriving DecidableEq, Repr

/-- Art. 3: the facts on the link between two counterparties. -/
structure GroupLink where
  /-- Art. 3(1)(a), 3(2)(a)(iii), (d)(i), 3(3): same consolidation on a full basis. -/
  sameConsolidation : Bool
  /-- Art. 3(1)(a), 3(2)(a)(iv), (d)(i): centralised risk evaluation and control. -/
  centralisedRisk : Bool
  /-- Art. 3(2)(b): same institutional protection scheme (Art. 113(7) CRR). -/
  sameIPS : Bool
  /-- Art. 3(2)(c): credit institutions affiliated to the same central body. -/
  sameCentralBody : Bool
  /-- Art. 3(4) and (5): a counterparty is established in a listed third country. -/
  listedThirdCountry : Bool

/-- Art. 3(1) and (2): whether a contract of `self` with `other` is an intragroup transaction. -/
def isIntragroup (self other : GroupEntity) (l : GroupLink) : Bool :=
  !l.listedThirdCountry &&
    match self with
    | .nfc => l.sameConsolidation && l.centralisedRisk
    | .fc =>
        ((other != .nfc) && l.sameConsolidation && l.centralisedRisk) ||
        ((other != .nfc) && l.sameIPS) ||
        l.sameCentralBody ||
        ((other == .nfc) && l.sameConsolidation && l.centralisedRisk)
    | .otherFinancial => false

/-- Art. 3(4): no intragroup exemption with a listed third country. -/
theorem not_intragroup_listed (s o : GroupEntity) (l : GroupLink)
    (h : l.listedThirdCountry = true) : isIntragroup s o l = false := by
  simp [isIntragroup, h]

/-- Art. 4(2): the setting of an intragroup clearing exemption. -/
inductive IGSetting where
  /-- Art. 4(2)(a): both counterparties established in the Union. -/
  | bothUnion
  /-- Art. 4(2)(b): one in a Member State, one in a third country. -/
  | unionAndThirdCountry
  deriving DecidableEq, Repr

/-- Art. 4(2)(a): first day the exemption may be used, 30 calendar days after notification. -/
def igUsableFrom (notified : Date) : Date := notified.addDays 30

/-- Art. 4(2): whether the intragroup clearing exemption covers a contract entered on `d`:
    (a) notified at least 30 calendar days before and not objected to; (b) authorised (the
    authority decides within 30 calendar days of notification). -/
def igClearingExempt (s : IGSetting) (intragroup : Bool) (notified : Date) (objected : Bool)
    (authorisedOn : Option Date) (d : Date) : Bool :=
  intragroup &&
    match s with
    | .bothUnion => !objected && decide (igUsableFrom notified ≤ d)
    | .unionAndThirdCountry =>
        match authorisedOn with
        | some a => decide (a ≤ d)
        | none => false

/-- Art. 4(2)(a): no exemption for a contract entered within 30 days of the notification. -/
theorem igClearingExempt_notice (i : Bool) (n : Date) (o : Bool) (a : Option Date) (d : Date)
    (h : d.toDays < n.toDays + 30) : igClearingExempt .bothUnion i n o a d = false := by
  have hv := (Date.ofDays_spec (n.toDays + 30)).2
  simp only [igClearingExempt, igUsableFrom, Date.addDays, LE.le, hv]
  cases i <;> cases o <;> simp <;> omega

/-! ## The clearing obligation (Arts. 4, 4b, 89) -/

/-- Art. 4(1)(a): the kind of each counterparty. -/
inductive Kind where
  /-- Art. 2(8). -/
  | fc
  /-- Art. 2(9). -/
  | nfc
  /-- An entity established in a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 4(1)(a): a counterparty to the contract. -/
structure Counterparty where
  /-- Art. 4(1)(a). -/
  kind : Kind
  /-- Arts. 4a(1) and 10(1), second subparagraph, for the class of the contract on the date it
      is entered into (Art. 4(1)(b)); for a third-country entity, that it would be subject if
      established in the Union. -/
  above : Bool
  /-- Art. 4(1), second subparagraph: third-country pension scheme arrangement operating on a
      national basis, authorised, supervised and exempted under national law. -/
  tcPensionScheme : Bool := false

/-- Art. 4(1)(a)(i) to (v): the pairing of counterparties falls under the clearing obligation.
    `euEffect` is the direct, substantial and foreseeable effect in the Union of point (v). -/
def pairCovered (a b : Counterparty) (euEffect : Bool) : Bool :=
  match a.kind, b.kind with
  | .thirdCountry, .thirdCountry => a.above && b.above && euEffect
  | .thirdCountry, _ => a.above && b.above && !a.tcPensionScheme
  | _, .thirdCountry => a.above && b.above && !b.tcPensionScheme
  | _, _ => a.above && b.above

/-- Art. 89(1) as extended by Delegated Regulations 2021/962 and 2022/1671: end of the
    transitional exemption of pension scheme arrangements, 18 June 2023. -/
def psaTransitionEnd : Date := ⟨2023, 6, 18⟩

/-- Art. 4(1): an OTC derivative contract and the exemptions that may apply to it. -/
structure Contract where
  /-- Art. 4(1): the class has been declared subject (Art. 5(2)). -/
  classDeclared : Bool
  /-- Art. 4(1)(b): date the clearing obligation takes effect for the class. -/
  effective : Date
  /-- Art. 4(1)(b): date entered into or novated. -/
  entered : Date
  /-- Art. 4(1)(a)(v). -/
  euEffect : Bool := false
  /-- Art. 4(2): intragroup exemption usable (see `igClearingExempt`). -/
  intragroupExempt : Bool := false
  /-- Art. 4(5): covered bond or STS securitisation hedge meeting points (a) to (c). -/
  coveredBondOrSTS : Bool := false
  /-- Art. 4b: concluded in an eligible post-trade risk reduction exercise. -/
  ptrr : Bool := false
  /-- Art. 89(1): solvency hedge of a pension scheme arrangement. -/
  psaSolvencyHedge : Bool := false

/-- Art. 4(1): the contract must be cleared at an authorised or recognised CCP (Art. 4(3)). -/
def mustClear (c : Contract) (a b : Counterparty) : Bool :=
  c.classDeclared && decide (c.effective ≤ c.entered) && pairCovered a b c.euEffect &&
    !c.intragroupExempt && !c.coveredBondOrSTS && !c.ptrr &&
    !(c.psaSolvencyHedge && decide (c.entered ≤ psaTransitionEnd))

/-- Art. 4(1)(a): a counterparty below the thresholds never has to clear. -/
theorem mustClear_below (c : Contract) (a b : Counterparty) (h : a.above = false) :
    mustClear c a b = false := by
  rcases a with ⟨ka, aa, pa⟩
  rcases b with ⟨kb, ab, pb⟩
  simp only at h
  subst h
  cases ka <;> cases kb <;> simp [mustClear, pairCovered]

/-- Art. 4(1)(a): the obligation is symmetric in the two counterparties. -/
theorem mustClear_symm (c : Contract) (a b : Counterparty) :
    mustClear c a b = mustClear c b a := by
  rcases a with ⟨ka, aa, pa⟩
  rcases b with ⟨kb, ab, pb⟩
  cases ka <;> cases kb <;> cases aa <;> cases ab <;> simp [mustClear, pairCovered]

/-- Art. 4(1)(b): contracts entered before the obligation takes effect are not subject. -/
theorem mustClear_before (c : Contract) (a b : Counterparty) (h : c.entered < c.effective) :
    mustClear c a b = false := by
  have : ¬ (c.effective ≤ c.entered) := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [mustClear, this]

/-- Art. 4(2): intragroup transactions are not subject. -/
theorem mustClear_intragroup (c : Contract) (a b : Counterparty) (h : c.intragroupExempt = true) :
    mustClear c a b = false := by
  simp [mustClear, h]

/-- Art. 4b(3): conditions of an eligible post-trade risk reduction exercise, points (a) to (h). -/
structure PTRRExercise where
  /-- Art. 4b(3)(a): independent provider authorised under Art. 7 of Directive 2014/65. -/
  independentAuthorisedProvider : Bool
  /-- Art. 4b(3)(b): risk reduced in each portfolio. -/
  reducesRiskEachPortfolio : Bool
  /-- Art. 4b(3)(c): accepted in full. -/
  acceptedInFull : Bool
  /-- Art. 4b(3)(d): open only to entities that submitted a portfolio. -/
  closedParticipation : Bool
  /-- Art. 4b(3)(e): market risk neutral. -/
  marketRiskNeutral : Bool
  /-- Art. 4b(3)(f): no contribution to price formation. -/
  noPriceFormation : Bool
  /-- Art. 4b(3)(g): compression, rebalancing or optimisation. -/
  eligibleForm : Bool

/-- Art. 4b(2) and (3): the exercise is eligible (point (h), bilateral or multilateral, always
    holds). Provider duties of para. 4 are not modelled. -/
def PTRRExercise.eligible (x : PTRRExercise) : Bool :=
  x.independentAuthorisedProvider && x.reducesRiskEachPortfolio && x.acceptedInFull &&
    x.closedParticipation && x.marketRiskNeutral && x.noPriceFormation && x.eligibleForm

/-! ## Active account (Arts. 7a, 7b) -/

/-- Art. 7a(1): first date of the active account obligation (EMIR 3). -/
def activeAccountFrom : Date := emir3Applies

/-- Art. 7a(6): the categories of derivatives subject to the active account obligation. -/
inductive AACategory where
  /-- Art. 7a(6)(a): interest rate derivatives denominated in euro. -/
  | irdEUR
  /-- Art. 7a(6)(a): interest rate derivatives denominated in Polish zloty. -/
  | irdPLN
  /-- Art. 7a(6)(b): short-term interest rate derivatives denominated in euro. -/
  | stirEUR
  deriving DecidableEq, Repr

/-- Art. 7a: the facts on a counterparty. -/
structure ActiveAccountFacts where
  /-- Art. 7a(1): subject to the clearing obligation under Arts. 4a or 10. -/
  subjectToClearing : Bool
  /-- Art. 7a(1): exceeds the threshold in a para. 6 category, individually or on aggregate. -/
  exceedsInCategory : Bool
  /-- Art. 7a(5): share of para. 6 contracts cleared at an Art. 14 CCP, in basis points. -/
  shareAtUnionCCPbp : Nat
  /-- Art. 7a(4) and (8): notional clearing volume outstanding in para. 6 contracts, in cents,
      excluding client clearing. -/
  notionalOutstanding : Nat

/-- Art. 7a(1): the counterparty must hold an active account at an Art. 14 CCP. -/
def activeAccountRequired (a : ActiveAccountFacts) : Bool :=
  a.subjectToClearing && a.exceedsInCategory

/-- Art. 7a(5): at least 85 % cleared at Union CCPs exempts from para. 3(a) to (c), the stress
    testing of para. 4 and the additional reporting of Art. 7b(2). -/
def operationalExempt (a : ActiveAccountFacts) : Bool :=
  activeAccountRequired a && decide (8500 ≤ a.shareAtUnionCCPbp)

/-- Art. 7a(4), second subparagraph: representativeness applies only from EUR 6 billion. -/
def representativenessApplies (a : ActiveAccountFacts) : Bool :=
  activeAccountRequired a && decide (mio 6000 ≤ a.notionalOutstanding)

/-- Art. 7a(4), fifth subparagraph: trades to clear per most relevant subcategory and reference
    period: five, or one where the five-trade total exceeds half the trades of the preceding
    12 months. -/
def tradesPerSubcategory (fiveTradeTotal trades12m : Nat) : Nat :=
  if trades12m < 2 * fiveTradeTotal then 1 else 5

/-- Art. 7a(8), fourth subparagraph: minimum reference period in months; `none` at exactly
    EUR 100 billion, which neither branch covers. -/
def minReferencePeriodMonths (notional : Nat) : Option Nat :=
  if notional < mio 100000 then some 6
  else if mio 100000 < notional then some 1
  else none

/-- Art. 7a(8), second subparagraph: at most three classes. -/
def maxClasses : Nat := 3
/-- Art. 7a(8), second subparagraph: at most four maturity ranges. -/
def maxMaturityRanges : Nat := 4
/-- Art. 7a(8), second subparagraph: at most three trade size ranges. -/
def maxSizeRanges : Nat := 3
/-- Art. 7a(8), third subparagraph: at most five most relevant subcategories per class. -/
def maxRelevantSubcategories : Nat := 5

/-- Art. 7a(4), third subparagraph, with para. 8: the relevant subcategories per class are at
    most the subcategories that can exist (four maturities times three sizes). -/
theorem relevant_le_subcategories : maxRelevantSubcategories ≤ maxMaturityRanges * maxSizeRanges :=
  by decide

/-- Art. 7a(1), second subparagraph, and (4), fourth subparagraph: account established and
    para. 3(a) to (c) met within six months of becoming subject (day number). -/
def activeAccountDeadline (hol : List Date) (becameSubject : Date) : Nat :=
  periodEnd hol becameSubject (.months 6)

/-- Art. 7a(9), third subparagraph: maximum periodic penalty per day, 3 % of the average daily
    turnover of the preceding business year (cents). -/
def maxDailyPenalty (avgDailyTurnover : Nat) : Nat := avgDailyTurnover * 300 / 10000

/-- Art. 7a(9), fourth subparagraph: penalty period at most six months before review. -/
def penaltyMaxMonths : Nat := 6

/-- Art. 7b(1) and (2): reporting every six months. -/
def monitoringReportMonths : Nat := 6

/-- Art. 7a(5): the 85 % exemption presupposes the obligation. -/
theorem operationalExempt_required (a : ActiveAccountFacts) (h : operationalExempt a = true) :
    activeAccountRequired a = true := by
  simp only [operationalExempt, Bool.and_eq_true] at h
  exact h.1

/-- Art. 7a(4): the number of trades per subcategory is one or five. -/
theorem tradesPerSubcategory_bounds (f t : Nat) :
    1 ≤ tradesPerSubcategory f t ∧ tradesPerSubcategory f t ≤ 5 := by
  unfold tradesPerSubcategory; split <;> omega

/-- Art. 7a(4), second subparagraph: representativeness is monotone in the volume. -/
theorem representativeness_mono (a : ActiveAccountFacts) (n : Nat) (h : a.notionalOutstanding ≤ n)
    (hr : representativenessApplies a = true) :
    representativenessApplies { a with notionalOutstanding := n } = true := by
  simp only [representativenessApplies, activeAccountRequired, Bool.and_eq_true,
    decide_eq_true_eq] at *
  exact ⟨hr.1, Nat.le_trans hr.2 h⟩

/-- Art. 7a(8): the penalty cap never exceeds the daily turnover. -/
theorem maxDailyPenalty_le (t : Nat) : maxDailyPenalty t ≤ t := by
  unfold maxDailyPenalty; omega

/-! ## Reporting (Art. 9) -/

/-- Art. 9(1), fourth subparagraph: start of the reporting obligation, 12 February 2014. -/
def reportingStart : Date := ⟨2014, 2, 12⟩

/-- Art. 9(1), fourth subparagraph: a contract entered into on or after 12 February 2014, or
    earlier and outstanding on that date, is reportable. -/
def reportable (entered : Date) (outstandingOnStart : Bool) : Bool :=
  decide (reportingStart ≤ entered) || outstandingOnStart

/-- Art. 9(1), first subparagraph: report no later than the working day following conclusion,
    modification or termination (day number). -/
def reportingDeadline (hol : List Date) (event : Date) : Nat :=
  addWorkingDays hol event.toDays 1

/-- Art. 9(1): the report is due after the event, on a working day. -/
theorem reportingDeadline_spec (hol : List Date) (e : Date) :
    e.toDays < reportingDeadline hol e ∧ isWorkingDay hol (reportingDeadline hol e) = true := by
  refine ⟨?_, EuLaw.Institutions.AccessToDocuments.addWorkingDays_isWorking hol _ 0⟩
  have := le_addWorkingDays hol e.toDays 1
  unfold reportingDeadline; omega

/-- Art. 9(2): records kept at least five years after termination. -/
def recordsUntil (termination : Date) : Date := termination.addMonths 60

/-- Art. 9(1a) to (1c): who reports a side of the contract. -/
inductive Reporter where
  /-- Art. 9(1): the counterparty itself. -/
  | itself
  /-- Art. 9(1a), first subparagraph: the financial counterparty, for both. -/
  | fcForBoth
  /-- Art. 9(1a), fourth subparagraph: nobody in the Union (third-country report). -/
  | noUnionReport
  /-- Art. 9(1b): the UCITS management company. -/
  | ucitsManager
  /-- Art. 9(1c): the AIFM. -/
  | aifm
  deriving DecidableEq, Repr

/-- Art. 9(1), 9(1a) to (1c): the counterparty whose side is reported. -/
inductive ReportingSide where
  /-- A financial counterparty other than a fund. -/
  | fc
  /-- A UCITS (Art. 9(1b)). -/
  | ucits
  /-- An AIF (Art. 9(1c)). -/
  | aif
  /-- A non-financial counterparty above the threshold. -/
  | nfcAbove
  /-- A non-financial counterparty below the threshold. -/
  | nfcBelow
  deriving DecidableEq, Repr

/-- Art. 9(1a) to (1c), applicable from 18 June 2020: responsible reporter for `side`;
    `facingUnionFC` and `facingTC` describe the other side; `optedOut` is the
    election of a non-financial counterparty below the threshold to report itself (Art. 9(1a),
    third subparagraph); `tcFcReported` the third-country carve-out (fourth subparagraph). -/
def reporterFor (side : ReportingSide) (facingUnionFC facingTC optedOut tcFcReported : Bool) :
    Reporter :=
  match side with
  | .ucits => .ucitsManager
  | .aif => .aifm
  | .nfcBelow =>
      if facingUnionFC then (if optedOut then .itself else .fcForBoth)
      else if facingTC && tcFcReported then .noUnionReport
      else .itself
  | _ => .itself

/-- Art. 9(1), fifth and sixth subparagraphs: intragroup reporting exemption where one party is
    a non-financial counterparty, valid unless the authorities disagree within three months. -/
def igReportingExempt (oneIsNFC sameConsolidation centralisedRisk parentIsFC disagreed : Bool) :
    Bool :=
  oneIsNFC && sameConsolidation && centralisedRisk && !parentIsFC && !disagreed

/-! ## Risk mitigation for uncleared contracts (Art. 11; Delegated Regulation 149/2013) -/

/-- Art. 11(2): daily mark-to-market for financial counterparties and non-financial
    counterparties above the threshold; `above` is the status of Art. 10(1) in any class
    (`nfcAbove`), not only the class of the contract. -/
def dailyValuation (k : Kind) (above : Bool) : Bool :=
  match k with
  | .fc => true
  | .nfc => above
  | .thirdCountry => false

/-- Art. 11(3a): option type of an uncleared contract. -/
inductive OptionType where
  /-- Art. 11(3a): single stock option. -/
  | singleStock
  /-- Art. 11(3a): equity index option. -/
  | equityIndex
  /-- Any other contract. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 11(3): exchange of collateral required: financial counterparties for contracts from
    16 August 2012; non-financial counterparties above the threshold for contracts entered more
    than four months after the Art. 10(1) notification; never for single stock and equity index
    options (para. 3a) or exempt intragroup transactions (paras. 5 to 10). `above` is the
    status of Art. 10(1) in any class (`nfcAbove`). -/
def collateralRequired (k : Kind) (above : Bool) (nfcNotified : Date) (o : OptionType)
    (igExempt : Bool) (entered : Date) : Bool :=
  o == .other && !igExempt &&
    match k with
    | .fc => decide (inForce ≤ entered)
    | .nfc => above && coveredAfterNotification nfcNotified entered
    | .thirdCountry => false

/-- Art. 11(3a): single stock and equity index options need no collateral exchange. -/
theorem collateral_equity_options (k : Kind) (a : Bool) (n : Date) (i : Bool) (e : Date) :
    collateralRequired k a n .singleStock i e = false ∧
      collateralRequired k a n .equityIndex i e = false := by
  simp [collateralRequired]

/-- Art. 11(3), third subparagraph: decision on an initial margin model within six months
    (new) or three months (change) of the application (day number). -/
def imModelDecisionDeadline (hol : List Date) (received : Date) (change : Bool) : Nat :=
  periodEnd hol received (.months (if change then 3 else 6))

/-- Art. 11(5) to (10): the configuration of an intragroup transaction. -/
inductive IGRoute where
  /-- Art. 11(5): same Member State. -/
  | sameMemberState
  /-- Art. 11(6): Art. 3(2)(a) to (c) transactions, different Member States. -/
  | financialCrossBorder
  /-- Art. 11(7): two non-financial counterparties, different Member States. -/
  | nfcCrossBorder
  /-- Art. 11(8): Union and third-country counterparty, Art. 3(2) transaction. -/
  | financialThirdCountry
  /-- Art. 11(9): Union non-financial and third-country counterparty. -/
  | nfcThirdCountry
  /-- Art. 11(10): non-financial and financial counterparty, different Member States. -/
  | nfcWithFcCrossBorder
  deriving DecidableEq, Repr

/-- Art. 11(5) to (10): how the intragroup collateral exemption is obtained. -/
inductive IGProcedure where
  /-- Art. 11(5): applies by law. -/
  | byLaw
  /-- Art. 11(6): positive decision of both authorities. -/
  | decisionOfBoth
  /-- Art. 11(8): positive decision of the Union counterparty's authority. -/
  | decisionOfUnionAuthority
  /-- Art. 11(10): decision of the financial counterparty's authority, notified. -/
  | decisionOfFcAuthority
  /-- Art. 11(7) and (9): notification, valid unless objection within three months. -/
  | notification
  deriving DecidableEq, Repr

/-- Art. 11(5) to (10): the procedure for each route. -/
def igProcedure : IGRoute → IGProcedure
  | .sameMemberState => .byLaw
  | .financialCrossBorder => .decisionOfBoth
  | .nfcCrossBorder => .notification
  | .financialThirdCountry => .decisionOfUnionAuthority
  | .nfcThirdCountry => .notification
  | .nfcWithFcCrossBorder => .decisionOfFcAuthority

/-- Art. 11(5) to (10): the exemption is granted where its conditions hold (no impediment to
    transfer of funds; sound risk management except para. 5) and the procedure succeeded;
    `outcome` is the decision or the absence of objection. -/
def igCollateralExempt (r : IGRoute) (noImpediment soundRisk outcome : Bool) : Bool :=
  noImpediment && match igProcedure r with
    | .byLaw => true
    | _ => soundRisk && outcome

/-- Delegated Regulation 149/2013 Art. 12(1), (2)(c), (f), (3): confirmation deadline (day
    number) for contracts concluded after 31 August 2014: end of the business day after execution
    for financial and non-financial counterparties above the threshold, the second business day
    otherwise, one business day more after 16.00 or across time zones. `fcOrAbove` holds only
    when both counterparties are financial or above the threshold: Art. 12(2) applies as soon
    as one of them is a non-financial counterparty below it. -/
def confirmationDeadline (hol : List Date) (execution : Date) (fcOrAbove late : Bool) : Nat :=
  addWorkingDays hol execution.toDays ((if fcOrAbove then 1 else 2) + (if late then 1 else 0))

/-- Delegated Regulation 149/2013 Art. 13(3): portfolio reconciliation frequency. -/
inductive ReconFrequency where
  /-- Each business day. -/
  | daily
  /-- Once a week. -/
  | weekly
  /-- Once a quarter. -/
  | quarterly
  /-- Once a year. -/
  | yearly
  deriving DecidableEq, Repr

/-- Helper for Delegated Regulation 149/2013 Art. 13(3): frequency rank, higher is more often. -/
def ReconFrequency.rank : ReconFrequency → Nat
  | .daily => 3
  | .weekly => 2
  | .quarterly => 1
  | .yearly => 0

/-- Delegated Regulation 149/2013 Art. 13(3): frequency by number of outstanding contracts with
    the counterparty: (a) financial and non-financial above the threshold, 500 daily, 51 to 499
    weekly, 50 or fewer quarterly; (b) others, more than 100 quarterly, otherwise yearly.
    `fcOrAbove` is the status of the counterparty whose duty is assessed. -/
def reconciliation (fcOrAbove : Bool) (n : Nat) : ReconFrequency :=
  if fcOrAbove then (if 500 ≤ n then .daily else if 51 ≤ n then .weekly else .quarterly)
  else if 100 < n then .quarterly else .yearly

/-- Delegated Regulation 149/2013 Art. 13(3): more contracts never mean less frequent
    reconciliation. -/
theorem reconciliation_mono (f : Bool) {n m : Nat} (h : n ≤ m) :
    (reconciliation f n).rank ≤ (reconciliation f m).rank := by
  unfold reconciliation
  cases f <;> simp only [Bool.false_eq_true, ↓reduceIte] <;>
    repeat (first | split | simp only [ReconFrequency.rank] | omega)

/-- Delegated Regulation 149/2013 Art. 13(3): counterparties above the threshold reconcile at
    least as often as those below. -/
theorem reconciliation_above (n : Nat) :
    (reconciliation false n).rank ≤ (reconciliation true n).rank := by
  unfold reconciliation
  simp only [Bool.false_eq_true, ↓reduceIte]
  repeat (first | split | simp only [ReconFrequency.rank] | omega)

/-- Delegated Regulation 149/2013 Art. 14: compression analysis twice a year from 500 uncleared
    contracts with a counterparty. -/
def compressionAnalysis (n : Nat) : Bool := decide (500 ≤ n)

/-- Delegated Regulation 149/2013 Art. 15(2): a financial counterparty reports disputes above
    EUR 15 million outstanding for at least 15 business days. -/
def disputeReportable (amount businessDays : Nat) : Bool :=
  decide (mio 15 < amount) && decide (15 ≤ businessDays)

/-! ## CCP authorisation (Arts. 14 to 17) -/

/-- Art. 16(1): minimum permanent and available initial capital, EUR 7,5 million. -/
def minInitialCapital : Nat := eur 7500000

/-- Art. 16(1): the capital condition for authorisation. -/
def capitalSufficient (capital : Nat) : Bool := decide (minInitialCapital ≤ capital)

/-- Art. 17: the end (day numbers) of each stage of the authorisation procedure. -/
structure Stages where
  /-- Art. 17(1): acknowledgement of receipt. -/
  ack : Nat
  /-- Art. 17(2): completeness notification. -/
  completeness : Nat
  /-- Art. 17(3): end of the risk assessment period (with any Art. 17(3b) extension). -/
  riskAssessment : Nat
  /-- Art. 17(3): opinions of ESMA and the college. -/
  opinions : Nat
  /-- Art. 17(3c): decision of the CCP's authority. -/
  decision : Nat

/-- Art. 17: latest stage ends for an application submitted on `submitted`; `extension` for an
    Art. 15 extension of authorisation; `riskExtension` the Art. 17(3b) extension (capped at 10
    working days). -/
def stages (hol : List Date) (submitted : Date) (extension : Bool) (riskExtension : Nat) :
    Stages :=
  let ack := addWorkingDays hol submitted.toDays 2
  let comp := addWorkingDays hol ack (if extension then 10 else 20)
  let risk := addWorkingDays hol comp ((if extension then 40 else 80) + min riskExtension 10)
  let op := addWorkingDays hol risk 15
  ⟨ack, comp, risk, op, addWorkingDays hol op 10⟩

/-- Art. 17: the stages follow one another. -/
theorem stages_ordered (hol : List Date) (s : Date) (e : Bool) (r : Nat) :
    s.toDays < (stages hol s e r).ack ∧
    (stages hol s e r).ack < (stages hol s e r).completeness ∧
    (stages hol s e r).completeness < (stages hol s e r).riskAssessment ∧
    (stages hol s e r).riskAssessment < (stages hol s e r).opinions ∧
    (stages hol s e r).opinions < (stages hol s e r).decision := by
  simp only [stages]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · have := le_addWorkingDays hol s.toDays 2; omega
  · have := le_addWorkingDays hol (addWorkingDays hol s.toDays 2) (if e then 10 else 20)
    cases e <;> simp only [Bool.false_eq_true, ↓reduceIte] at * <;> omega
  · have := le_addWorkingDays hol
      (addWorkingDays hol (addWorkingDays hol s.toDays 2) (if e then 10 else 20))
      ((if e then 40 else 80) + min r 10)
    cases e <;> simp only [Bool.false_eq_true, ↓reduceIte] at * <;> omega
  · exact Nat.lt_of_lt_of_le (Nat.lt_succ_self _) (by
      have := le_addWorkingDays hol (addWorkingDays hol (addWorkingDays hol
        (addWorkingDays hol s.toDays 2) (if e then 10 else 20))
        ((if e then 40 else 80) + min r 10)) 15
      omega)
  · exact Nat.lt_of_lt_of_le (Nat.lt_succ_self _) (by
      have := le_addWorkingDays hol (addWorkingDays hol (addWorkingDays hol (addWorkingDays hol
        (addWorkingDays hol s.toDays 2) (if e then 10 else 20))
        ((if e then 40 else 80) + min r 10)) 15) 10
      omega)

/-- Art. 17: an initial authorisation is decided at the latest 127 working days after
    submission (2 + 20 + 80 + 15 + 10), without extension of the risk assessment. -/
theorem stages_initial_total (hol : List Date) (s : Date) :
    (stages hol s false 0).decision = addWorkingDays hol s.toDays 127 := by
  simp only [stages, Bool.false_eq_true, ↓reduceIte, Nat.zero_min, Nat.add_zero,
    ← addWorkingDays_add]

/-- Art. 17: an extension of authorisation is decided at the latest 77 working days after
    submission (2 + 10 + 40 + 15 + 10). -/
theorem stages_extension_total (hol : List Date) (s : Date) :
    (stages hol s true 0).decision = addWorkingDays hol s.toDays 77 := by
  simp only [stages, ↓reduceIte, Nat.zero_min, Nat.add_zero, ← addWorkingDays_add]

/-! ## Default fund, other resources and waterfall (Arts. 42, 43, 45) -/

/-- Arts. 42(3) and 43(2): stressed exposures to the three largest clearing members, in
    decreasing order. -/
structure TopExposures where
  /-- Largest. -/
  e1 : Nat
  /-- Second largest. -/
  e2 : Nat
  /-- Third largest. -/
  e3 : Nat

/-- Art. 42(3): minimum default fund, the largest member or the second and third together. -/
def dfMinimum (x : TopExposures) : Nat := max x.e1 (x.e2 + x.e3)

/-- Art. 43(2): default fund and other resources cover the two largest members. -/
def cover2 (x : TopExposures) : Nat := x.e1 + x.e2

/-- Arts. 42(3) and 43(2): both coverage tests met. -/
def resourcesAdequate (defaultFund otherResources : Nat) (x : TopExposures) : Bool :=
  decide (dfMinimum x ≤ defaultFund) && decide (cover2 x ≤ defaultFund + otherResources)

/-- Arts. 42(3) and 43(2): with ordered exposures, the default fund minimum is within cover 2. -/
theorem dfMinimum_le_cover2 (x : TopExposures) (h : x.e3 ≤ x.e1) : dfMinimum x ≤ cover2 x := by
  unfold dfMinimum cover2; omega

/-- Art. 45: the financial resources of the CCP, in cents. Non-defaulters' margins are kept to
    show they are never used (Art. 45(4)). -/
structure Resources where
  /-- Art. 45(1). -/
  defaulterMargin : Nat
  /-- Art. 45(2). -/
  defaulterDF : Nat
  /-- Art. 45(4): dedicated own resources of the CCP. -/
  skin : Nat
  /-- Art. 45(3): non-defaulting members' default fund contributions. -/
  survivorsDF : Nat
  /-- Art. 45(3), 43(1): other pre-funded financial resources. -/
  other : Nat
  /-- Art. 45(4): margins posted by non-defaulting members. -/
  survivorsMargin : Nat

/-- Art. 45: total usable resources (excluding non-defaulters' margins). -/
def Resources.usable (r : Resources) : Nat :=
  r.defaulterMargin + r.defaulterDF + r.skin + r.survivorsDF + r.other

/-- Art. 45: the loss borne by each layer. -/
structure Allocation where
  /-- Art. 45(1). -/
  defaulterMargin : Nat
  /-- Art. 45(2). -/
  defaulterDF : Nat
  /-- Art. 45(4). -/
  skin : Nat
  /-- Art. 45(3). -/
  survivorsDF : Nat
  /-- Art. 45(3). -/
  other : Nat
  /-- Art. 45(4): always zero. -/
  survivorsMargin : Nat
  deriving BEq, Repr

/-- Art. 45: total loss covered. -/
def Allocation.total (a : Allocation) : Nat :=
  a.defaulterMargin + a.defaulterDF + a.skin + a.survivorsDF + a.other + a.survivorsMargin

/-- Art. 45(1) to (4): the default waterfall, each layer used only once the previous is
    exhausted. -/
def waterfall (r : Resources) (loss : Nat) : Allocation :=
  let a1 := min loss r.defaulterMargin
  let a2 := min (loss - a1) r.defaulterDF
  let a3 := min (loss - a1 - a2) r.skin
  let a4 := min (loss - a1 - a2 - a3) r.survivorsDF
  let a5 := min (loss - a1 - a2 - a3 - a4) r.other
  ⟨a1, a2, a3, a4, a5, 0⟩

/-- Art. 45: the waterfall covers the loss up to the usable resources. -/
theorem waterfall_total (r : Resources) (loss : Nat) :
    (waterfall r loss).total = min loss r.usable := by
  simp only [waterfall, Allocation.total, Resources.usable]
  omega

/-- Art. 45(4): margins of non-defaulting members are never used. -/
theorem waterfall_survivorsMargin (r : Resources) (loss : Nat) :
    (waterfall r loss).survivorsMargin = 0 := rfl

/-- Art. 45(2) to (4): a layer is touched only when the earlier layers are exhausted. -/
theorem waterfall_order (r : Resources) (loss : Nat) :
    (0 < (waterfall r loss).defaulterDF → (waterfall r loss).defaulterMargin = r.defaulterMargin) ∧
    (0 < (waterfall r loss).skin → (waterfall r loss).defaulterDF = r.defaulterDF) ∧
    (0 < (waterfall r loss).survivorsDF → (waterfall r loss).skin = r.skin) ∧
    (0 < (waterfall r loss).other → (waterfall r loss).survivorsDF = r.survivorsDF) := by
  simp only [waterfall]
  omega

/-- Art. 45: a larger loss never reduces what any layer bears. -/
theorem waterfall_mono (r : Resources) {l₁ l₂ : Nat} (h : l₁ ≤ l₂) :
    (waterfall r l₁).defaulterMargin ≤ (waterfall r l₂).defaulterMargin ∧
    (waterfall r l₁).defaulterDF ≤ (waterfall r l₂).defaulterDF ∧
    (waterfall r l₁).skin ≤ (waterfall r l₂).skin ∧
    (waterfall r l₁).survivorsDF ≤ (waterfall r l₂).survivorsDF ∧
    (waterfall r l₁).other ≤ (waterfall r l₂).other := by
  simp only [waterfall]
  omega

/-! ## Third-country CCPs (Art. 25) -/

/-- Art. 25: the facts on a third-country CCP applying for recognition. -/
structure TCCCP where
  /-- Art. 25(2)(a): Commission equivalence implementing act. -/
  equivalence : Bool
  /-- Art. 25(2)(b): authorised and effectively supervised at home. -/
  supervised : Bool
  /-- Art. 25(2)(c): cooperation arrangements. -/
  cooperation : Bool
  /-- Art. 25(2)(d): home country without strategic AML/CFT deficiencies. -/
  noAmlDeficiency : Bool
  /-- Art. 25(2a): determined systemically important (Tier 2). -/
  systemicallyImportant : Bool
  /-- Art. 25(2b)(a): complies with Art. 16 and Titles IV and V (comparable compliance). -/
  compliesUnionRules : Bool
  /-- Art. 25(2b)(b): written confirmation of the central banks of issue. -/
  centralBankConfirmation : Bool
  /-- Art. 25(2c): implementing act on substantial systemic importance, adaptation period
      over. -/
  substantialImportance : Bool

/-- Art. 25: outcome of the recognition procedure. -/
inductive Recognition where
  /-- Art. 25(2)(e): Tier 1 CCP. -/
  | tier1
  /-- Art. 25(2b): Tier 2 CCP. -/
  | tier2
  /-- Art. 25(2c)(a): must be authorised under Art. 14 for the services concerned. -/
  | authorisationRequired
  /-- Conditions not met. -/
  | refused
  deriving DecidableEq, Repr

/-- Art. 25(2), (2a) to (2c): recognition outcome. -/
def recognition (c : TCCCP) : Recognition :=
  if !(c.equivalence && c.supervised && c.cooperation && c.noAmlDeficiency) then .refused
  else if !c.systemicallyImportant then .tier1
  else if c.substantialImportance then .authorisationRequired
  else if c.compliesUnionRules && c.centralBankConfirmation then .tier2
  else .refused

/-- Art. 25(2) and (2b): a recognised CCP meets points (a) to (d); a Tier 2 CCP also complies
    with the Union requirements and has the central bank confirmation. -/
theorem recognition_conditions (c : TCCCP) :
    (recognition c = .tier1 ∨ recognition c = .tier2 →
      c.equivalence && c.supervised && c.cooperation && c.noAmlDeficiency) ∧
    (recognition c = .tier2 → c.compliesUnionRules && c.centralBankConfirmation) ∧
    (recognition c = .tier1 → c.systemicallyImportant = false) := by
  rcases c with ⟨a, b, c, d, s, u, cb, si⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases s <;> cases u <;> cases cb <;>
    cases si <;> simp [recognition]

/-- Art. 25(4): completeness assessed within 30 working days of receipt (day number). -/
def completenessDeadline (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 30

/-- Art. 25(2a), third subparagraph: Tier 1 information within 30 working days of completeness. -/
def tierInformationDeadline (hol : List Date) (complete : Date) : Nat :=
  addWorkingDays hol complete.toDays 30

/-- Art. 25(4), third subparagraph: decision within 180 working days of completeness. -/
def recognitionDecisionDeadline (hol : List Date) (complete : Date) : Nat :=
  addWorkingDays hol complete.toDays 180

/-- Art. 25(2a) and (4): the tier is known before the recognition decision is due. -/
theorem tier_before_decision (hol : List Date) (c : Date) :
    tierInformationDeadline hol c ≤ recognitionDecisionDeadline hol c :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays_mono hol _ (by decide)

/-- Art. 25(2c), fourth subparagraph, point (b): maximum adaptation period in months, two
    years, extendable once by six months. -/
def maxAdaptationMonths (extended : Bool) : Nat := if extended then 30 else 24

/-- Art. 25(5)(b): next review of a recognition at the latest five years later. -/
def nextReview (recognised : Date) : Date := recognised.addMonths 60

/-! ### Art. 86 of 32012R0648: committee procedure -/

/-- Art. 86(1) of 32012R0648: the Commission is assisted by the European Securities Committee established by Commission Decision 2001/528/EC ( 35 ), a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art86Committee : String := "the European Securities Committee established by Commission Decision 2001/528/EC ( 35 )"

/-- Art. 86(2) of 32012R0648: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art86ExaminationProcedure : Bool := true

/-- Art. 86(2) of 32012R0648: no provision that a missing opinion bars adoption. -/
def art86NoOpinionBars : Bool := false

end EuLaw.Finance.EMIR

import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Financial Conglomerates Directive 2002/87/EC (FICOD, partial)

Directive 2002/87/EC of the European Parliament and of the Council of 16 December 2002 on the
supplementary supervision of credit institutions, insurance undertakings and investment firms in a
financial conglomerate, OJ L 35, 11.2.2003, p. 1, ELI http://data.europa.eu/eli/dir/2002/87/oj.

## Version used

Consolidated version 02002L0087-20240109 (CELLAR), which incorporates Directive 2005/1/EC,
Directive 2008/25/EC, Directive 2010/78/EU (ESAs, Joint Committee), Directive 2011/89/EU (the
FICOD I review: Art. 3(3) second subparagraph and 3(3a) waivers, Art. 3(6) phase-out figures,
asset management companies and AIFMs in Art. 3(2), Method 3 of Annex I), Directive 2013/36/EU,
Directive (EU) 2019/2034 and Directive (EU) 2023/2864 (ESAP).

Later amending act recorded by CELLAR: Directive (EU) 2025/2 (Solvency II review, OJ L, 2025/2,
8.1.2025). Its Art. 3, read in this run in the Official Journal text on CELLAR, only adds a
paragraph 3 to Art. 31 of this Directive: by 31 December 2027 the Commission reports to the
European Parliament and the Council on the functioning of this Directive and of Directive
2009/138/EC. That date is modelled; the content of the report is not. No pending proposal is
modelled.

## Checked figures and rules

* Art. 2(14): a financial conglomerate is a group with a regulated entity at its head or among
  its subsidiaries, with at least one entity in the insurance sector and one in the banking or
  investment services sector, where both sectors are significant under Art. 3(2) or (3); without
  a regulated entity at the head, the activities must also occur mainly in the financial sector
  (Art. 3(1)); with one, the head must be parent of, hold a participation in or be linked with a
  financial sector entity. Art. 2(15): mixed financial holding company.
* Art. 3(1): the balance sheet total of the financial sector entities must exceed 40 % of the
  balance sheet total of the group.
* Art. 3(2): for each financial sector, the average of its share of the balance sheet total and
  its share of the solvency requirements of the financial sector entities must exceed 10 %;
  banking and investment services count together; the smallest sector has the smallest average,
  the most important the highest; asset management companies and AIFMs that do not belong
  exclusively to one sector are added to the smallest sector.
* Art. 3(3): significance is also presumed if the balance sheet total of the smallest sector
  exceeds EUR 6 billion; second subparagraph: below the 10 % threshold, the authorities may by
  common agreement decide not to regard the group as a conglomerate. Art. 3(3a): same waiver if
  the 10 % threshold is reached but the smallest sector does not exceed EUR 6 billion.
* Art. 3(6): for conglomerates already subject to supplementary supervision, ratios falling below
  40 % and 10 % are replaced by 35 % and 8 %, and EUR 6 billion by EUR 5 billion, for the
  following three years; the coordinator may, with the agreement of the other authorities, end
  the lower figures earlier.
* Art. 3(7): participations count for the proportional share held; consolidated accounts are used
  where available.
* Art. 4(2): the coordinator informs the parent at the head or, absent a parent, the regulated
  entity with the largest balance sheet total in the most important sector.
* Art. 5(2) to (4): entities subject to supplementary supervision at conglomerate level, under
  Art. 18, or by common agreement.
* Art. 6(2): own funds always at least equal to the capital adequacy requirements of Annex I,
  calculated at least once a year; Art. 6(4): Method 2 uses the proportion of subscribed capital
  held; Art. 6(5): exclusions (legal impediment, negligible interest, inappropriate or
  misleading), with the collective negligibility proviso and consultation except in urgency.
* Annex I: Method 1 (accounting consolidation), Method 2 (deduction and aggregation, including
  the book value of participations), Method 3 (combination, inserted by Directive 2011/89/EU); "the
  difference shall not be negative"; Section I.1: the total solvency deficit of a subsidiary is
  taken into account unless the coordinator permits a proportional basis.
* Art. 7(2), 8(2): significant risk concentrations and intra-group transactions reported at least
  annually; Art. 8(2): absent thresholds under Annex II, an intra-group transaction is presumed
  significant if its amount exceeds at least 5 % of the capital adequacy requirements at
  conglomerate level. Arts. 7(4), 8(4): under a mixed financial holding company, the sectoral rules
  of the most important sector apply to that sector, including the holding company.
* Art. 10(2): the coordinator criteria, in order: (a) the authority of the regulated entity at
  the head; (b)(i) under a mixed financial holding company, the authority of its regulated
  subsidiary; (ii) the authority of the regulated entity authorised in the Member State of the
  holding company's head office (the most important sector if several sectors there; several
  holding companies: largest balance sheet in the same sector, otherwise most important sector);
  (iii) otherwise the largest balance sheet in the most important sector; (iv) no parent or any
  other case: the same. Art. 10(3): waiver by common agreement.
* Art. 18(1) to (3): equivalence verified by the authority which would be coordinator under
  Art. 10(2); absent equivalence, Art. 5(2) supervision by analogy, or other methods agreed by the
  coordinator (for example an EU mixed financial holding company). Art. 19: Art. 39(1) and (2) of
  Directive 2006/48/EC, Art. 10a of Directive 98/78/EC and Art. 264 of Directive 2009/138/EC apply
  mutatis mutandis to agreements with third countries.
* Art. 31(3) (added by Directive (EU) 2025/2 Art. 3): Commission report by 31 December 2027.
* Art. 32: transposition before 11 August 2004, first applied to the financial year beginning on
  1 January 2005 or during 2005. Art. 33: entry into force on the day of publication
  (OJ L 35 of 11 February 2003). Cases C-156/06 Commission v Sweden and C-218/06 Commission v
  Luxembourg (operative parts read in this run): both Member States failed to adopt the
  transposing measures within the prescribed period.

## Assumptions

* Amounts are in euro cents, ratios and thresholds in basis points; ratios are compared by cross
  multiplication, so no rounding occurs.
* "Exceed" in Art. 3(1), (2) and (3) is strict: exactly 40 %, 10 % or EUR 6 billion does not
  qualify (theorems `exactly_40_not_mainly_financial`, `exactly_10_not_significant`,
  `exactly_6bn_not_significant`).
* Art. 3(2): the smallest sector, to which unallocated asset management companies and AIFMs are
  added, is determined before adding them; the smallest and most important sectors are then
  recomputed with them. A tie in the averages makes the insurance sector the smallest.
* Art. 3(3) second subparagraph and 3(3a): the "threshold referred to in paragraph 2" and the
  EUR 6 billion figure are those applicable in the regime of Art. 3(6) (8 % and EUR 5 billion
  during the phase-out).
* Art. 3(6): the three years run from the date the ratio or amount fell below its threshold
  (36 calendar months, `Date.addMonths`); each of the three indicators has its own window; the
  fall dates are inputs.
* Art. 3(4) and (5) (exclusion of entities and participations, alternative parameters) are not
  computed: the figures entered are those after any such decision.
* Art. 8(2): "exceeds at least 5 %" is read as "is at least 5 %"; a coordinator threshold under
  Annex II is an amount reached or exceeded.
* Arts. 6(2), 7(2), 8(2): "at least once a year" and "at least annually" mean within 12 months
  of the previous calculation or report.
* Art. 10(2)(b)(i) applies where the mixed financial holding company has a single regulated
  subsidiary in the Union, (ii) and (iii) where it has at least two. Where several candidate
  entities remain (several in the most important sector, or several of the same sector in the
  head-office Member State), the one with the largest balance sheet total is chosen, and on a
  tie the first in the list.
* Annex I Method 2: own funds, solvency requirements and the book value of participations of an
  entity all count for the proportional share held (Art. 6(4)); the share is at most 100 %.

Not modelled: the information exchange and cooperation of Arts. 9a to 17 (except the enforcement
trigger), the qualitative internal control requirements of Art. 9, the delegated and technical
standards of Arts. 21 to 21c, the amendments to sectoral directives (Arts. 23 to 29), Arts. 30 to
30b on asset management companies and AIFMs beyond Art. 3(2).
-/

namespace EuLaw.Finance.Conglomerates

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Units and thresholds -/

/-- Amounts in euro cents (helper for Art. 3(3) and 3(6)). -/
def eur (n : Nat) : Nat := n * 100

/-- Art. 3(3) first subparagraph: EUR 6 billion. -/
def sizeThreshold : Nat := eur 6000000000

/-- Art. 3(6) second subparagraph: EUR 5 billion during the phase-out. -/
def sizeThresholdLowered : Nat := eur 5000000000

/-- Art. 3(1) and 3(6): the "mainly financial" threshold, 40 % or 35 % during the phase-out. -/
def mainlyFinancialBp (lowered : Bool) : Nat := if lowered then 3500 else 4000

/-- Art. 3(2) and 3(6): the significance threshold, 10 % or 8 % during the phase-out. -/
def significanceBp (lowered : Bool) : Nat := if lowered then 800 else 1000

/-- Art. 3(3) and 3(6): the size threshold, EUR 6 billion or EUR 5 billion during the phase-out. -/
def sizeBound (lowered : Bool) : Nat := if lowered then sizeThresholdLowered else sizeThreshold

/-- Art. 3(6): which indicators benefit from the lower figures. -/
structure Regime where
  /-- Art. 3(6) first subparagraph: 35 % instead of 40 %. -/
  mainlyFinancialLowered : Bool
  /-- Art. 3(6) first subparagraph: 8 % instead of 10 %. -/
  significanceLowered : Bool
  /-- Art. 3(6) second subparagraph: EUR 5 billion instead of EUR 6 billion. -/
  sizeLowered : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1) to (3): the ordinary thresholds. -/
def Regime.normal : Regime := ⟨false, false, false⟩

/-- Art. 3(1) and 3(6): threshold of the 40 % test in the regime. -/
def Regime.mfBp (r : Regime) : Nat := mainlyFinancialBp r.mainlyFinancialLowered

/-- Art. 3(2) and 3(6): threshold of the 10 % test in the regime. -/
def Regime.sigBp (r : Regime) : Nat := significanceBp r.significanceLowered

/-- Art. 3(3) and 3(6): size threshold in the regime. -/
def Regime.size (r : Regime) : Nat := sizeBound r.sizeLowered

/-- Art. 3(6): the lower figures never exceed the ordinary ones (40 %). -/
theorem Regime.mfBp_le (r : Regime) : r.mfBp ≤ Regime.normal.mfBp := by
  simp only [Regime.mfBp, Regime.normal, mainlyFinancialBp]
  split <;> decide

/-- Art. 3(6): the lower figures never exceed the ordinary ones (10 %). -/
theorem Regime.sigBp_le (r : Regime) : r.sigBp ≤ Regime.normal.sigBp := by
  simp only [Regime.sigBp, Regime.normal, significanceBp]
  split <;> decide

/-- Art. 3(6): the lower figures never exceed the ordinary ones (EUR 6 billion). -/
theorem Regime.size_le (r : Regime) : r.size ≤ Regime.normal.size := by
  simp only [Regime.size, Regime.normal, sizeBound]
  split <;> decide

/-! ## Art. 3(6): the three-year phase-out -/

/-- Art. 3(6): end (exclusive) of the three years following the fall below a threshold. -/
def windowEnd (fall : Date) : Date := fall.addMonths 36

/-- Art. 3(6): whether date `d` lies in the three years following the fall date, if any. -/
def inWindow (fall : Option Date) (d : Date) : Bool :=
  match fall with
  | none => false
  | some f => decide (f ≤ d) && decide (d < windowEnd f)

/-- Art. 3(6): the situation of a group with respect to the phase-out. -/
structure Transition where
  /-- Art. 3(6): the group is a conglomerate already subject to supplementary supervision. -/
  alreadySupervised : Bool
  /-- Art. 3(6) first subparagraph: date the Art. 3(1) ratio fell below 40 %, if it did. -/
  mainlyFinancialFell : Option Date
  /-- Art. 3(6) first subparagraph: date the Art. 3(2) ratio fell below 10 %, if it did. -/
  significanceFell : Option Date
  /-- Art. 3(6) second subparagraph: date the smallest sector fell below EUR 6 billion. -/
  sizeFell : Option Date
  /-- Art. 3(6) third subparagraph: the coordinator decided that the lower figures cease. -/
  ceased : Bool

/-- Art. 3(6): the regime applicable on date `d`. -/
def Transition.regime (t : Transition) (d : Date) : Regime :=
  let on := t.alreadySupervised && !t.ceased
  ⟨on && inWindow t.mainlyFinancialFell d, on && inWindow t.significanceFell d,
   on && inWindow t.sizeFell d⟩

/-- Art. 3(6): a group not already supervised as a conglomerate never gets the lower figures. -/
theorem regime_not_supervised (t : Transition) (d : Date) (h : t.alreadySupervised = false) :
    t.regime d = Regime.normal := by
  simp [Transition.regime, h, Regime.normal]

/-- Art. 3(6) third subparagraph: once the coordinator ends the lower figures, they cease. -/
theorem regime_ceased (t : Transition) (d : Date) (h : t.ceased = true) :
    t.regime d = Regime.normal := by
  simp [Transition.regime, h, Regime.normal]

/-- Art. 3(6): from the end of the three years the ordinary figures apply again. -/
theorem inWindow_after (f d : Date) (h : windowEnd f ≤ d) : inWindow (some f) d = false := by
  simp only [inWindow, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  intro h'
  exact absurd (Nat.lt_of_lt_of_le h' h) (Nat.lt_irrefl _)

/-! ## Groups and the financial sectors (Arts. 2(8), 2(14), 3) -/

/-- Art. 3(2) second subparagraph: banking and investment services count as one sector. -/
inductive Sector where
  /-- Art. 2(8)(a) and (c): banking and investment services sectors, taken together. -/
  | bankingInvestment
  /-- Art. 2(8)(b): insurance sector. -/
  | insurance
  deriving DecidableEq, Repr

/-- Art. 3(2) and 3(7): balance sheet total and solvency requirements of a sector, in cents. -/
structure SectorFigures where
  /-- Art. 3(7): aggregated or consolidated balance sheet total. -/
  balanceSheet : Nat
  /-- Art. 3(7) second subparagraph: solvency requirements under the sectoral rules. -/
  solvency : Nat
  deriving DecidableEq, Repr

/-- Art. 3(2): adding the figures of two sets of entities. -/
def SectorFigures.add (a b : SectorFigures) : SectorFigures :=
  ⟨a.balanceSheet + b.balanceSheet, a.solvency + b.solvency⟩

/-- Art. 3(7): balance sheet total of a participation counted for the proportional share held. -/
def proportionalShare (amount shareBp : Nat) : Nat := amount * shareBp / 10000

/-- Art. 3(2): twice the average of the two ratios of sector `x` within the financial sector
`tot`, multiplied by `tot.balanceSheet * tot.solvency` (cross multiplication, no rounding). -/
def score (x tot : SectorFigures) : Nat :=
  x.balanceSheet * tot.solvency + x.solvency * tot.balanceSheet

/-- Art. 3(2): the average of the two ratios of sector `x` exceeds `bp` basis points. -/
def averageExceeds (x tot : SectorFigures) (bp : Nat) : Bool :=
  decide (2 * bp * (tot.balanceSheet * tot.solvency) < 10000 * score x tot)

/-- Art. 3(2): with two sectors the two averages add up to 100 % (cross-multiplied form). -/
theorem score_sum (a b : SectorFigures) :
    score a (a.add b) + score b (a.add b) =
      2 * ((a.add b).balanceSheet * (a.add b).solvency) := by
  cases a with
  | mk x u =>
    cases b with
    | mk y v =>
      simp only [score, SectorFigures.add, Nat.add_mul, Nat.mul_add]
      have h1 := Nat.mul_comm u x
      have h2 := Nat.mul_comm v x
      have h3 := Nat.mul_comm u y
      have h4 := Nat.mul_comm v y
      omega

/-- Art. 3(2): a higher threshold is harder to exceed. -/
theorem averageExceeds_anti (x tot : SectorFigures) {a b : Nat} (h : a ≤ b)
    (hb : averageExceeds x tot b = true) : averageExceeds x tot a = true := by
  simp only [averageExceeds, decide_eq_true_eq] at *
  have := Nat.mul_le_mul (Nat.mul_le_mul (Nat.le_refl 2) h)
    (Nat.le_refl (tot.balanceSheet * tot.solvency))
  omega

/-- Art. 2(14) and Art. 3: the data of a group needed to identify a financial conglomerate. -/
structure Group where
  /-- Art. 2(14)(a): a regulated entity is at the head of the group. -/
  regulatedAtHead : Bool
  /-- Art. 2(14) chapeau: at least one subsidiary is a regulated entity. -/
  regulatedSubsidiary : Bool
  /-- Art. 2(14)(a)(i): the regulated head is parent of, holds a participation in or is linked
  with a financial sector entity. -/
  headLinked : Bool
  /-- Art. 2(14)(a)(ii), (b)(ii): at least one entity is in the insurance sector. -/
  hasInsuranceEntity : Bool
  /-- Art. 2(14)(a)(ii), (b)(ii): at least one entity is in the banking or investment sector. -/
  hasBankingOrInvestmentEntity : Bool
  /-- Art. 3(1): balance sheet total of the group as a whole. -/
  totalBalanceSheet : Nat
  /-- Art. 2(8)(a): banking sector, with the asset managers and AIFMs belonging to it. -/
  banking : SectorFigures
  /-- Art. 2(8)(c): investment services sector. -/
  investment : SectorFigures
  /-- Art. 2(8)(b): insurance sector, with the asset managers and AIFMs belonging to it. -/
  insurance : SectorFigures
  /-- Art. 3(2) third and fourth subparagraphs: asset management companies and AIFMs that do not
  belong exclusively to one sector. -/
  unallocated : SectorFigures

/-- Art. 3(2) second subparagraph: banking and investment services counted together. -/
def Group.bankInvRaw (g : Group) : SectorFigures := g.banking.add g.investment

/-- Art. 3(2): the smallest sector before the unallocated asset managers are added. -/
def Group.rawSmallest (g : Group) : Sector :=
  let tot := g.bankInvRaw.add g.insurance
  if score g.insurance tot ≤ score g.bankInvRaw tot then .insurance else .bankingInvestment

/-- Art. 3(2): banking and investment sector, with the unallocated asset managers if smallest. -/
def Group.bankInv (g : Group) : SectorFigures :=
  match g.rawSmallest with
  | .bankingInvestment => g.bankInvRaw.add g.unallocated
  | .insurance => g.bankInvRaw

/-- Art. 3(2): insurance sector, with the unallocated asset managers if smallest. -/
def Group.ins (g : Group) : SectorFigures :=
  match g.rawSmallest with
  | .insurance => g.insurance.add g.unallocated
  | .bankingInvestment => g.insurance

/-- Art. 3(1) and 3(2): all the financial sector entities of the group. -/
def Group.financial (g : Group) : SectorFigures := g.bankInv.add g.ins

/-- Art. 3(2): the figures of one sector. -/
def Group.sector (g : Group) : Sector → SectorFigures
  | .bankingInvestment => g.bankInv
  | .insurance => g.ins

/-- Art. 3(2) second subparagraph: the smallest financial sector (smallest average). -/
def Group.smallest (g : Group) : Sector :=
  if score g.ins g.financial ≤ score g.bankInv g.financial then .insurance
  else .bankingInvestment

/-- Art. 3(2) second subparagraph: the most important financial sector (highest average). -/
def Group.mostImportant (g : Group) : Sector :=
  match g.smallest with
  | .insurance => .bankingInvestment
  | .bankingInvestment => .insurance

/-- Art. 3(1) on raw figures: financial balance sheet total above `bp` of the group's total. -/
def mainlyFinancialRatio (fin total bp : Nat) : Bool := decide (bp * total < 10000 * fin)

/-- Art. 3(1): the activities of the group occur mainly in the financial sector. -/
def Group.mainlyFinancial (g : Group) (bp : Nat) : Bool :=
  mainlyFinancialRatio g.financial.balanceSheet g.totalBalanceSheet bp

/-- Art. 3(2): each financial sector exceeds the significance threshold. -/
def Group.ratiosSignificant (g : Group) (bp : Nat) : Bool :=
  averageExceeds g.bankInv g.financial bp && averageExceeds g.ins g.financial bp

/-- Art. 3(3): the balance sheet total of the smallest financial sector. -/
def Group.smallestBalanceSheet (g : Group) : Nat := (g.sector g.smallest).balanceSheet

/-- Art. 3(3): the smallest sector exceeds the size threshold. -/
def Group.sizeSignificant (g : Group) (amount : Nat) : Bool :=
  decide (amount < g.smallestBalanceSheet)

/-- Art. 2(14)(a)(iii), (b)(iii): cross-sectoral activities are significant under Art. 3(2) or
Art. 3(3). -/
def Group.significant (g : Group) (r : Regime) : Bool :=
  g.ratiosSignificant r.sigBp || g.sizeSignificant r.size

/-- Art. 2(14)(a)(i) with a regulated head, Art. 2(14)(b)(i) and Art. 3(1) without. -/
def Group.headCondition (g : Group) (r : Regime) : Bool :=
  if g.regulatedAtHead then g.headLinked else g.mainlyFinancial r.mfBp

/-- Art. 2(14) chapeau and points (ii): a regulated entity in the group, and both sectors
present. -/
def Group.structural (g : Group) : Bool :=
  (g.regulatedAtHead || g.regulatedSubsidiary) && g.hasInsuranceEntity &&
    g.hasBankingOrInvestmentEntity

/-- Art. 2(14): the group meets the definition of a financial conglomerate. -/
def Group.isConglomerate (g : Group) (r : Regime) : Bool :=
  g.structural && g.significant r && g.headCondition r

/-- Art. 3(3) second subparagraph and Art. 3(3a): the authorities may decide by common agreement
not to regard the group as a conglomerate (one of the two criteria is not met). -/
def Group.waiverAvailable (g : Group) (r : Regime) : Bool :=
  g.isConglomerate r && !(g.ratiosSignificant r.sigBp && g.sizeSignificant r.size)

/-- Arts. 3(3), 3(3a) and 4(1): identification, taking a waiver decision into account. -/
def Group.identified (g : Group) (r : Regime) (waived : Bool) : Bool :=
  g.isConglomerate r && !(waived && g.waiverAvailable r)

/-- Art. 2(15): a mixed financial holding company is an unregulated parent heading a
conglomerate with at least one regulated subsidiary established in the Union. -/
def isMixedFinancialHoldingCompany (parentRegulated unionRegulatedSubsidiary
    conglomerate : Bool) : Bool :=
  !parentRegulated && unionRegulatedSubsidiary && conglomerate

/-! ## Monotonicity of the classification -/

/-- Art. 3(1): more financial balance sheet, same total, keeps the group mainly financial. -/
theorem mainlyFinancialRatio_mono_fin {fin fin' total bp : Nat} (h : fin ≤ fin')
    (hf : mainlyFinancialRatio fin total bp = true) : mainlyFinancialRatio fin' total bp = true := by
  simp only [mainlyFinancialRatio, decide_eq_true_eq] at *
  omega

/-- Art. 3(1): a larger non-financial business can only end the "mainly financial" status. -/
theorem mainlyFinancialRatio_anti_total {fin total total' bp : Nat} (h : total' ≤ total)
    (hf : mainlyFinancialRatio fin total bp = true) :
    mainlyFinancialRatio fin total' bp = true := by
  simp only [mainlyFinancialRatio, decide_eq_true_eq] at *
  have := Nat.mul_le_mul (Nat.le_refl bp) h
  omega

/-- Art. 3(1): acquiring a further financial entity (added to both totals) keeps the group mainly
financial. -/
theorem mainlyFinancialRatio_acquisition {fin total bp : Nat} (k : Nat) (hbp : bp ≤ 10000)
    (hf : mainlyFinancialRatio fin total bp = true) :
    mainlyFinancialRatio (fin + k) (total + k) bp = true := by
  simp only [mainlyFinancialRatio, decide_eq_true_eq] at *
  rw [Nat.mul_add, Nat.mul_add]
  have := Nat.mul_le_mul hbp (Nat.le_refl k)
  omega

/-- Art. 3(1): a higher threshold is harder to exceed. -/
theorem mainlyFinancial_anti (g : Group) {a b : Nat} (h : a ≤ b)
    (hb : g.mainlyFinancial b = true) : g.mainlyFinancial a = true := by
  simp only [Group.mainlyFinancial, mainlyFinancialRatio, decide_eq_true_eq] at *
  have := Nat.mul_le_mul h (Nat.le_refl g.totalBalanceSheet)
  omega

/-- Art. 3(2): a higher threshold is harder to exceed, for both sectors. -/
theorem ratiosSignificant_anti (g : Group) {a b : Nat} (h : a ≤ b)
    (hb : g.ratiosSignificant b = true) : g.ratiosSignificant a = true := by
  simp only [Group.ratiosSignificant, Bool.and_eq_true] at *
  exact ⟨averageExceeds_anti _ _ h hb.1, averageExceeds_anti _ _ h hb.2⟩

/-- Art. 3(3): a higher size threshold is harder to exceed. -/
theorem sizeSignificant_anti (g : Group) {a b : Nat} (h : a ≤ b)
    (hb : g.sizeSignificant b = true) : g.sizeSignificant a = true := by
  simp only [Group.sizeSignificant, decide_eq_true_eq] at *
  omega

/-- Art. 3(6): significance under the ordinary figures implies it under any phase-out regime. -/
theorem significant_of_normal (g : Group) (r : Regime)
    (h : g.significant Regime.normal = true) : g.significant r = true := by
  simp only [Group.significant, Bool.or_eq_true] at *
  rcases h with h | h
  · exact Or.inl (ratiosSignificant_anti g (Regime.sigBp_le r) h)
  · exact Or.inr (sizeSignificant_anti g (Regime.size_le r) h)

/-- Art. 3(6): the head condition under the ordinary figures implies it under any regime. -/
theorem headCondition_of_normal (g : Group) (r : Regime)
    (h : g.headCondition Regime.normal = true) : g.headCondition r = true := by
  unfold Group.headCondition at *
  by_cases hh : g.regulatedAtHead = true
  · simp only [hh, ite_true] at *
    exact h
  · simp only [hh] at *
    exact mainlyFinancial_anti g (Regime.mfBp_le r) h

/-- Art. 3(6): the lower phase-out figures can only keep a group in the regime, never take one
out. -/
theorem isConglomerate_of_normal (g : Group) (r : Regime)
    (h : g.isConglomerate Regime.normal = true) : g.isConglomerate r = true := by
  simp only [Group.isConglomerate, Bool.and_eq_true] at *
  exact ⟨⟨h.1.1, significant_of_normal g r h.1.2⟩, headCondition_of_normal g r h.2⟩

/-- Art. 3(3) second subparagraph and 3(3a): when both the 10 % and the EUR 6 billion criteria
are met, no waiver is available. -/
theorem no_waiver_when_both (g : Group) (r : Regime) (h1 : g.ratiosSignificant r.sigBp = true)
    (h2 : g.sizeSignificant r.size = true) : g.waiverAvailable r = false := by
  simp [Group.waiverAvailable, h1, h2]

/-- Arts. 3(3), 3(3a): without a waiver decision, identification is the definition of
Art. 2(14). -/
theorem identified_no_waiver (g : Group) (r : Regime) :
    g.identified r false = g.isConglomerate r := by
  simp [Group.identified]

/-- Art. 2(14)(a): with a regulated entity at the head, the 40 % test of Art. 3(1) plays no
role. -/
theorem headCondition_regulated (g : Group) (r : Regime) (h : g.regulatedAtHead = true) :
    g.headCondition r = g.headLinked := by
  simp [Group.headCondition, h]

/-! ## Counterexamples at the exact thresholds -/

/-- Art. 3(1): exactly 40 % is not "mainly" financial (the ratio must exceed 40 %). -/
theorem exactly_40_not_mainly_financial : mainlyFinancialRatio 40 100 4000 = false := by decide

/-- Art. 3(1): just above 40 % suffices. -/
theorem above_40_mainly_financial : mainlyFinancialRatio 401 1000 4000 = true := by decide

/-- Art. 3(6): during the phase-out exactly 35 % still fails. -/
theorem exactly_35_not_mainly_financial : mainlyFinancialRatio 35 100 3500 = false := by decide

/-- Art. 3(2): an average of exactly 10 % is not significant. -/
theorem exactly_10_not_significant : averageExceeds ⟨10, 10⟩ ⟨100, 100⟩ 1000 = false := by decide

/-- Art. 3(2): 10 % of the balance sheet and 12 % of the requirements average 11 %. -/
theorem above_10_significant : averageExceeds ⟨10, 12⟩ ⟨100, 100⟩ 1000 = true := by decide

/-- Art. 3(2) and 3(6): 9 % is not significant normally but is during the phase-out. -/
theorem nine_percent_phase_out :
    averageExceeds ⟨9, 9⟩ ⟨100, 100⟩ 1000 = false ∧ averageExceeds ⟨9, 9⟩ ⟨100, 100⟩ 800 = true :=
  by decide

/-- Art. 3(3): exactly EUR 6 billion does not exceed EUR 6 billion. -/
theorem exactly_6bn_not_significant : decide (sizeThreshold < eur 6000000000) = false := by decide

/-- Example group for the counterexamples: a bank with EUR 40 billion of balance sheet and an
insurer with EUR 5 billion (Art. 3(2): averages about 84 % and 16 %). -/
def bancassurer : Group where
  regulatedAtHead := true
  regulatedSubsidiary := true
  headLinked := true
  hasInsuranceEntity := true
  hasBankingOrInvestmentEntity := true
  totalBalanceSheet := eur 45000000000
  banking := ⟨eur 40000000000, eur 2000000000⟩
  investment := ⟨0, 0⟩
  insurance := ⟨eur 5000000000, eur 500000000⟩
  unallocated := ⟨0, 0⟩

/-- The same group after the bank grew to EUR 100 billion (Art. 3(2): the insurer's average
falls to about 7 %). -/
def bancassurerGrown : Group :=
  { bancassurer with
    totalBalanceSheet := eur 105000000000
    banking := ⟨eur 100000000000, eur 5000000000⟩ }

/-- Non-vacuity of Art. 2(14): the example group is a financial conglomerate. -/
theorem exists_conglomerate : ∃ g : Group, g.isConglomerate Regime.normal = true :=
  ⟨bancassurer, by decide⟩

/-- Art. 3(2): the classification is not monotone in the size of the activities. Growth of the
larger sector alone ends it, because the smaller sector's share falls below 10 % while its
EUR 5 billion stays below the EUR 6 billion of Art. 3(3). -/
theorem growth_can_end_classification :
    bancassurer.isConglomerate Regime.normal = true ∧
      bancassurerGrown.isConglomerate Regime.normal = false := by decide

/-- Art. 3(6): for the grown group, if it was already supervised, the 8 % figure does not save
it either (about 7 %), whereas the EUR 5 billion figure is not exceeded by exactly
EUR 5 billion. -/
theorem grown_fails_even_lowered :
    bancassurerGrown.isConglomerate ⟨true, true, true⟩ = false := by decide

/-- Art. 3(3a): the example group meets the 10 % test but not EUR 6 billion, so the authorities
may waive. -/
theorem bancassurer_waivable : bancassurer.waiverAvailable Regime.normal = true := by decide

/-! ## Art. 10: the coordinator -/

/-- Art. 10(2): a regulated entity of the conglomerate authorised in the Union. -/
structure RegEntity where
  /-- Identifier of the entity. -/
  id : Nat
  /-- Competent authority which authorised it. -/
  authority : Nat
  /-- Member State of authorisation. -/
  state : Nat
  /-- Art. 3(2): its financial sector. -/
  sector : Sector
  /-- Art. 10(2)(b)(ii) to (iv): its balance sheet total, in cents. -/
  balanceSheet : Nat
  deriving DecidableEq, Repr

/-- Helper for Art. 10(2): keep the larger of `e` and the current best (first on a tie). -/
def better (e : RegEntity) : Option RegEntity → RegEntity
  | none => e
  | some b => if b.balanceSheet ≤ e.balanceSheet then e else b

/-- Art. 10(2)(b)(ii) to (iv): the regulated entity with the largest balance sheet total. -/
def largest : List RegEntity → Option RegEntity
  | [] => none
  | e :: es => some (better e (largest es))

/-- Helper for Art. 10(2): `largest` fails only on an empty list. -/
theorem largest_eq_none {l : List RegEntity} (h : largest l = none) : l = [] := by
  cases l with
  | nil => rfl
  | cons e es => simp [largest] at h

/-- Helper for Art. 10(2): the entity chosen is one of the candidates. -/
theorem largest_mem : ∀ {l : List RegEntity} {b : RegEntity}, largest l = some b → b ∈ l
  | [], _, h => by simp [largest] at h
  | e :: es, b, h => by
    simp only [largest, Option.some.injEq] at h
    subst h
    cases hl : largest es with
    | none => simp [better]
    | some c =>
      have := largest_mem hl
      by_cases hc : c.balanceSheet ≤ e.balanceSheet
      · simp [better, hc]
      · simp [better, hc, this]

/-- Art. 10(2)(b)(iii) and (iv): the entity chosen has the largest balance sheet total. -/
theorem largest_max : ∀ {l : List RegEntity} {b : RegEntity}, largest l = some b →
    ∀ x ∈ l, x.balanceSheet ≤ b.balanceSheet
  | [], _, h, _, _ => by simp [largest] at h
  | e :: es, b, h, x, hx => by
    simp only [largest, Option.some.injEq] at h
    subst h
    rcases List.mem_cons.mp hx with rfl | hx'
    · cases hl : largest es with
      | none => simp [better]
      | some c =>
        by_cases hc : c.balanceSheet ≤ x.balanceSheet
        · simp [better, hc]
        · simp only [better, hc, ite_false]
          omega
    · cases hl : largest es with
      | none => simp [largest_eq_none hl] at hx'
      | some c =>
        have := largest_max hl x hx'
        by_cases hc : c.balanceSheet ≤ e.balanceSheet
        · simp only [better, hc, ite_true]
          omega
        · simp only [better, hc, ite_false]
          exact this

/-- Art. 10(2)(b)(ii) to (iv): the candidates in the most important sector, or all of them if
none is in that sector. -/
def pool (imp : Sector) (l : List RegEntity) : List RegEntity :=
  match l.filter (fun e => e.sector == imp) with
  | [] => l
  | x :: xs => x :: xs

/-- Art. 10(2)(b)(ii) to (iv): the entity with the largest balance sheet total in the most
important sector. -/
def pick (imp : Sector) (l : List RegEntity) : Option RegEntity := largest (pool imp l)

/-- Helper for Art. 10(2): if some candidate is in the most important sector, the pool is
those candidates. -/
theorem pool_eq_filter {imp : Sector} {l : List RegEntity} (h : ∃ e ∈ l, e.sector = imp) :
    pool imp l = l.filter (fun e => e.sector == imp) := by
  obtain ⟨e, he, hs⟩ := h
  have hmem : e ∈ l.filter (fun e => e.sector == imp) := by simp [he, hs]
  unfold pool
  split
  · next hf => rw [hf] at hmem; simp at hmem
  · next x xs hf => exact hf.symm

/-- Art. 10(2)(b)(iii) and (iv): the coordinator's entity is in the most important sector when
the group has a regulated entity there. -/
theorem pick_sector {imp : Sector} {l : List RegEntity} (h : ∃ e ∈ l, e.sector = imp)
    {b : RegEntity} (hb : pick imp l = some b) : b.sector = imp := by
  have hm := largest_mem hb
  rw [pool_eq_filter h] at hm
  simp at hm
  exact hm.2

/-- Art. 10(2): who is at the top of the conglomerate. -/
inductive Head where
  /-- Art. 10(2)(a): a regulated entity. -/
  | regulated (e : RegEntity)
  /-- Art. 10(2)(b)(i) to (iii): one mixed financial holding company, head office in the given
  Member State. -/
  | mfhc (headOffice : Nat)
  /-- Art. 10(2)(b)(ii) third subparagraph: several mixed financial holding companies with head
  offices in different Member States. -/
  | severalMfhc (headOffices : List Nat)
  /-- Art. 10(2)(b)(iv): no parent undertaking at the top, or any other case. -/
  | noParent

/-- Art. 10(2): the regulated entity whose authority becomes coordinator; `entities` are the
regulated entities in the Union (for a holding company, those it has as parent). -/
def appointedEntity (h : Head) (entities : List RegEntity) (imp : Sector) : Option RegEntity :=
  match h with
  | .regulated e => some e
  | .mfhc s =>
    match entities with
    | [e] => some e
    | _ =>
      match entities.filter (fun e => e.state == s) with
      | [] => pick imp entities
      | x :: xs => pick imp (x :: xs)
  | .severalMfhc ss => pick imp (entities.filter (fun e => ss.contains e.state))
  | .noParent => pick imp entities

/-- Art. 10(2) and (3): the coordinator, unless the authorities agreed on another one. -/
def coordinator (h : Head) (entities : List RegEntity) (imp : Sector) (waiver : Option Nat) :
    Option Nat :=
  match waiver with
  | some a => some a
  | none => (appointedEntity h entities imp).map (·.authority)

/-- Art. 10(2)(a): a conglomerate headed by a regulated entity is coordinated by the authority
which authorised it. -/
theorem coordinator_regulated (e : RegEntity) (l : List RegEntity) (imp : Sector) :
    coordinator (.regulated e) l imp none = some e.authority := rfl

/-- Art. 10(2)(b)(i): a single regulated subsidiary of the holding company gives the
coordinator. -/
theorem coordinator_single (s : Nat) (e : RegEntity) (imp : Sector) :
    coordinator (.mfhc s) [e] imp none = some e.authority := rfl

/-- Art. 10(3): the criteria may be waived by common agreement. -/
theorem coordinator_waiver (h : Head) (l : List RegEntity) (imp : Sector) (a : Nat) :
    coordinator h l imp (some a) = some a := rfl

/-- Art. 10(2)(b)(iv): without a parent, the coordinator's entity has the largest balance sheet
in the most important sector. -/
theorem coordinator_noParent_largest {l : List RegEntity} {imp : Sector}
    (h : ∃ e ∈ l, e.sector = imp) {b : RegEntity} (hb : appointedEntity .noParent l imp = some b) :
    b.sector = imp ∧ ∀ x ∈ l, x.sector = imp → x.balanceSheet ≤ b.balanceSheet := by
  refine ⟨pick_sector h hb, fun x hx hxs => ?_⟩
  have hp : pick imp l = some b := hb
  unfold pick at hp
  rw [pool_eq_filter h] at hp
  exact largest_max hp x (by simp [hx, hxs])

/-- Art. 4(2): the coordinator informs the parent at the head of the group or, absent a parent,
the regulated entity with the largest balance sheet total in the most important sector. -/
def informedEntity (parent : Option Nat) (entities : List RegEntity) (imp : Sector) :
    Option Nat :=
  match parent with
  | some p => some p
  | none => (pick imp entities).map (·.id)

/-! ## Art. 5: scope of supplementary supervision -/

/-- Art. 5: the position of a regulated entity. -/
structure Position where
  /-- Art. 5(2)(a): at the head of a financial conglomerate. -/
  atHead : Bool
  /-- Art. 5(2)(b): parent is a mixed financial holding company with head office in the Union. -/
  parentMfhcUnion : Bool
  /-- Art. 5(2)(c): linked with another financial sector entity (Art. 12(1) of 83/349/EEC). -/
  linked : Bool
  /-- Art. 5(3): parent is a regulated entity or holding company with head office in a third
  country. -/
  parentThirdCountry : Bool

/-- Art. 5: the kind of supplementary supervision. -/
inductive Supervision where
  /-- Art. 5(2): at the level of the conglomerate under Arts. 6 to 17. -/
  | conglomerateLevel
  /-- Art. 5(3): to the extent prescribed in Art. 18. -/
  | thirdCountry
  /-- Art. 5(4): only if the authorities so determine by common agreement. -/
  | byCommonAgreement
  deriving DecidableEq, Repr

/-- Art. 5(2) to (4): which supplementary supervision applies to a regulated entity. -/
def scope (p : Position) : Supervision :=
  if p.atHead || p.parentMfhcUnion || p.linked then .conglomerateLevel
  else if p.parentThirdCountry then .thirdCountry
  else .byCommonAgreement

/-- Art. 5(3): Art. 18 applies only to entities not already covered by Art. 5(2). -/
theorem scope_thirdCountry (p : Position) (h : scope p = .thirdCountry) :
    p.atHead = false ∧ p.parentMfhcUnion = false ∧ p.linked = false := by
  unfold scope at h
  cases ha : p.atHead <;> cases hb : p.parentMfhcUnion <;> cases hc : p.linked <;>
    cases hd : p.parentThirdCountry <;> simp_all

/-! ## Art. 6 and Annex I: capital adequacy -/

/-- Annex I, Section II: the calculation methods. -/
inductive Method where
  /-- Method 1: accounting consolidation. -/
  | accountingConsolidation
  /-- Method 2: deduction and aggregation. -/
  | deductionAggregation
  /-- Method 3 (Directive 2011/89/EU): a combination of methods 1 and 2. -/
  | combination
  deriving DecidableEq, Repr

/-- Annex I, third paragraph: a Member State may impose one method only if the conglomerate is
headed by a regulated entity it authorised or, for other conglomerates, if all the relevant
authorities are in that Member State. -/
def mayImposeMethod (headedByRegulatedAuthorisedHere allAuthoritiesHere : Bool) : Bool :=
  headedByRegulatedAuthorisedHere || allAuthoritiesHere

/-- Annex I, Method 1: consolidated own funds and the solvency requirements of each sector
(including notional requirements of non-regulated entities). -/
structure Consolidated where
  /-- Method 1 (i): own funds on the consolidated position, in cents. -/
  ownFunds : Nat
  /-- Method 1 (ii): solvency requirement of each financial sector, in cents. -/
  sectorRequirements : List Nat

/-- Annex I, Method 1 (ii): sum of the sectoral solvency requirements. -/
def Consolidated.requirement (c : Consolidated) : Nat := c.sectorRequirements.foldr (· + ·) 0

/-- Art. 6(2) and Annex I, Method 1: the difference "shall not be negative". -/
def Consolidated.complies (c : Consolidated) : Bool := decide (c.requirement ≤ c.ownFunds)

/-- Annex I, Method 1: the surplus or (negative) deficit, in cents. -/
def Consolidated.surplus (c : Consolidated) : Int := (c.ownFunds : Int) - c.requirement

/-- Art. 6(2): more consolidated own funds keep a compliant conglomerate compliant. -/
theorem Consolidated.complies_mono (c : Consolidated) {x : Nat} (hx : c.ownFunds ≤ x)
    (h : c.complies = true) : ({ c with ownFunds := x } : Consolidated).complies = true := by
  unfold Consolidated.complies at *
  exact decide_eq_true (Nat.le_trans (of_decide_eq_true h) hx)

/-- Annex I, Method 2: one entity of the conglomerate. -/
structure Member where
  /-- Method 2 (i): own funds of the entity, in cents. -/
  ownFunds : Nat
  /-- Method 2 (ii): solvency (or notional) requirement of the entity, in cents. -/
  requirement : Nat
  /-- Method 2 (ii) second indent: book value of its participations in other group entities. -/
  bookValueParticipations : Nat
  /-- Art. 6(4) second subparagraph: proportion of its capital held, in basis points. -/
  shareBp : Nat
  /-- Annex I, Section I.1: the entity is a subsidiary undertaking. -/
  isSubsidiary : Bool

/-- Annex I, Method 2 (i), scaled by 10 000: own funds for the proportional share. -/
def Member.positive (m : Member) : Nat := m.shareBp * m.ownFunds

/-- Annex I, Method 2 (ii), scaled by 10 000: requirements and book value of participations for
the proportional share; Section I.1: the total deficit of a subsidiary counts unless the
coordinator allows the proportional basis. -/
def Member.negative (m : Member) (proportionalDeficit : Bool) : Nat :=
  m.shareBp * (m.requirement + m.bookValueParticipations) +
    (if m.isSubsidiary && !proportionalDeficit then
      (10000 - m.shareBp) * (m.requirement - m.ownFunds) else 0)

/-- Annex I, Method 2: sum over the entities. -/
def sumBy (f : Member → Nat) (ms : List Member) : Nat := (ms.map f).foldr (· + ·) 0

/-- Art. 6(2) and Annex I, Method 2: the difference "shall not be negative". -/
def method2Complies (ms : List Member) (proportionalDeficit : Bool) : Bool :=
  decide (sumBy (·.negative proportionalDeficit) ms ≤ sumBy Member.positive ms)

/-- Annex I, Method 2: the shortfall in cents (rounded up), zero if compliant. -/
def method2Shortfall (ms : List Member) (proportionalDeficit : Bool) : Nat :=
  (sumBy (·.negative proportionalDeficit) ms - sumBy Member.positive ms + 9999) / 10000

/-- Annex I, Method 2: more own funds in an entity never increase its weighted
requirements (the deficit term shrinks). -/
theorem Member.negative_antitone (m : Member) (p : Bool) {x : Nat} (hx : m.ownFunds ≤ x) :
    ({ m with ownFunds := x } : Member).negative p ≤ m.negative p := by
  cases m with
  | mk of req bv sh sub =>
    simp only [Member.negative] at *
    have h1 : (10000 - sh) * (req - x) ≤ (10000 - sh) * (req - of) :=
      Nat.mul_le_mul (Nat.le_refl _) (by omega)
    split <;> omega

/-- Annex I, Section I.1: the full deficit of a subsidiary weighs at least as much as the
proportional one. -/
theorem Member.full_deficit_ge (m : Member) : m.negative true ≤ m.negative false := by
  simp only [Member.negative]
  split <;> split <;> simp_all

/-- Art. 6(5): grounds on which the coordinator may leave an entity out of the calculation. -/
inductive ExclusionGround where
  /-- Art. 6(5)(a): third country with legal impediments to the transfer of information. -/
  | legalImpediment
  /-- Art. 6(5)(b): negligible interest. -/
  | negligible
  /-- Art. 6(5)(c): inclusion inappropriate or misleading. -/
  | inappropriate
  deriving DecidableEq, Repr

/-- Art. 6(5) second subparagraph: entities excluded as negligible must be included when
collectively of non-negligible interest. -/
def exclusionValid (g : ExclusionGround) (collectivelyNegligible : Bool) : Bool :=
  match g with
  | .negligible => collectivelyNegligible
  | _ => true

/-- Art. 6(5) third subparagraph: exclusion under (c) requires prior consultation of the other
relevant authorities, except in cases of urgency. -/
def consultationRequired (g : ExclusionGround) (urgent : Bool) : Bool :=
  g == .inappropriate && !urgent

/-- Arts. 6(2), 7(2), 8(2): the next calculation or report is due within 12 months. -/
def nextDue (last : Date) : Date := last.addMonths 12

/-- Arts. 6(2), 7(2), 8(2): whether a calculation or report made on `next` is in time. -/
def onTime (last next : Date) : Bool := decide (next ≤ nextDue last)

/-! ## Arts. 7 and 8: risk concentration and intra-group transactions -/

/-- Art. 8(2) and Annex II: whether an intra-group transaction is significant; the coordinator's
threshold if defined, otherwise the presumption of 5 % of the capital adequacy requirements. -/
def igtSignificant (coordinatorThreshold : Option Nat) (amount capitalRequirement : Nat) : Bool :=
  match coordinatorThreshold with
  | some t => decide (t ≤ amount)
  | none => decide (5 * capitalRequirement ≤ 100 * amount)

/-- Art. 8(2): a larger transaction is significant whenever a smaller one is. -/
theorem igtSignificant_mono (t : Option Nat) (c : Nat) {a b : Nat} (h : a ≤ b)
    (ha : igtSignificant t a c = true) : igtSignificant t b c = true := by
  cases t with
  | none =>
    simp only [igtSignificant, decide_eq_true_eq] at *
    omega
  | some u =>
    simp only [igtSignificant, decide_eq_true_eq] at *
    omega

/-- Art. 8(2): exactly 5 % is significant under the reading "at least 5 %"; 4.99 % is not. -/
theorem igt_exactly_5 : igtSignificant none 5 100 = true ∧ igtSignificant none 499 10000 = false :=
  by decide

/-- Arts. 7(4) and 8(4): under a mixed financial holding company, the sectoral rules on risk
concentration and intra-group transactions of the most important sector apply to that sector as
a whole, including the holding company. -/
def sectoralRulesExtended (headedByMfhc : Bool) (imp : Sector) : Option Sector :=
  if headedByMfhc then some imp else none

/-- Art. 16: enforcement measures are required when Arts. 6 to 9 are not complied with, or when
solvency is nevertheless jeopardised or intra-group transactions or risk concentrations threaten
the financial position. -/
def enforcementRequired (compliesArts6to9 solvencyJeopardised threat : Bool) : Bool :=
  !compliesArts6to9 || solvencyJeopardised || threat

/-! ## Arts. 18 and 19: third countries -/

/-- Art. 18: the treatment of regulated entities with a parent in a third country. -/
inductive ThirdCountryRegime where
  /-- Art. 18(1): equivalent third-country supervision is relied on. -/
  | equivalent
  /-- Art. 18(2) first sentence: Art. 5(2) supervision applied by analogy. -/
  | byAnalogy
  /-- Art. 18(2) second sentence and 18(3): other methods agreed by the coordinator, such as an
  EU mixed financial holding company. -/
  | otherMethods
  deriving DecidableEq, Repr

/-- Art. 18(1) to (3): the outcome of the equivalence verification. -/
def art18 (equivalentSupervision otherMethodsAgreed : Bool) : ThirdCountryRegime :=
  if equivalentSupervision then .equivalent
  else if otherMethodsAgreed then .otherMethods
  else .byAnalogy

/-- Art. 18(1): the verification is made by the authority which would be coordinator under the
criteria of Art. 10(2) (no Art. 10(3) waiver). -/
def art18Verifier (h : Head) (entities : List RegEntity) (imp : Sector) : Option Nat :=
  coordinator h entities imp none

/-- Art. 18(2): without equivalent supervision, supplementary supervision always applies in one
form or another. -/
theorem art18_not_equivalent (o : Bool) : art18 false o ≠ .equivalent := by
  cases o <;> decide

/-- Art. 19: the sectoral provisions applied mutatis mutandis to agreements with third
countries. -/
def art19Provisions : List String :=
  ["Art. 39(1) and (2) of Directive 2006/48/EC", "Art. 10a of Directive 98/78/EC",
   "Art. 264 of Directive 2009/138/EC"]

/-! ## Dates (Arts. 31 to 33) -/

/-- Art. 33: publication in OJ L 35 of 11 February 2003. -/
def publication : Date := ⟨2003, 2, 11⟩

/-- Art. 33: entry into force on the day of publication. -/
def entryIntoForceDate : Date := entryIntoForce publication (some .dayOfPublication)

/-- Art. 33: the Directive entered into force on 11 February 2003. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2003, 2, 11⟩ := rfl

/-- Art. 32: transposition "before 11 August 2004". -/
def transpositionLimit : Date := ⟨2004, 8, 11⟩

/-- Art. 32: transposing measures adopted on `d` are in time. Cases C-156/06 (Sweden) and
C-218/06 (Luxembourg): failure to adopt them within the period is a failure to fulfil
obligations. -/
def transposedInTime (d : Date) : Bool := decide (d < transpositionLimit)

/-- Art. 32: measures adopted on 11 August 2004 are already late. -/
theorem transposed_late_11_august : transposedInTime ⟨2004, 8, 11⟩ = false := by decide

/-- Art. 32 second subparagraph: first application to the financial year beginning on
1 January 2005 or during 2005. -/
def firstFinancialYear : Nat := 2005

/-- Art. 31(3), added by Directive (EU) 2025/2 Art. 3: Commission report by 31 December 2027. -/
def reviewReportDeadline : Date := ⟨2027, 12, 31⟩

/-- Art. 34 of 32002L0087: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art34Addressees : List String := ["Member States"]

end EuLaw.Finance.Conglomerates

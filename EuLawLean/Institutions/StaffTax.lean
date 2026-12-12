import EuLawLean.Institutions.OfficialJournal

/-!
# The tax for the benefit of the Communities: Regulation (EEC, Euratom, ECSC) No 260/68

Council Regulation (EEC, Euratom, ECSC) No 260/68 of 29 February 1968 laying down the conditions
and procedure for applying the tax for the benefit of the European Communities (OJ L 56,
4.3.1968, p. 8), ELI <http://data.europa.eu/eli/reg/1968/260/oj>, CELEX 31968R0260.

Version used: the consolidated text `01968R0260-20021003` (the latest consolidation on CELLAR,
including Regulation (EC, Euratom) No 1750/2002). CELLAR records four later amending acts, all
remuneration-adjustment Regulations: 1558/2007, 420/2008, 1296/2009 and 1239/2010. Regulation
(EU) No 1239/2010, Art. 14, was read on CELLAR in this run: "with effect from 1 July 2010, the
amounts referred to in Article 4 of [...] Regulation No 260/68 shall be subject to a coefficient
of 5,516766". Regulations 1558/2007, 420/2008 and 1296/2009 were not read; on the reading of
1239/2010 the adjustment acts do not replace the scale but multiply the amounts of Art. 4 by a
coefficient. The module models that coefficient as a parameter (`art4Coefficient2010` is the
2010 value). CELLAR lists no amending act after 1239/2010; any coefficient applying after
1 July 2010 is left as the parameter. Cases computed with the coefficient 1000000 (the bare
2002 amounts) are illustrative, not real payslips.

The scale of Art. 4 in force is expressed in euro amounts (multiplied by the coefficient), not
as percentages of the basic salary of a reference grade. There is no Article 5a: Art. 5 is the
corrective factor (weighting) rule, and withholding at source and rounding are in Art. 8.

## Checked figures and rules

* Art. 1: the tax on salaries, wages and emoluments paid by the Communities to officials and
  other servants, referred to in the first paragraph of Art. 13 of the Protocol on the Privileges
  and Immunities, is determined and collected under this Regulation. The exemption from national
  taxes in that Protocol is a cross-reference only and is not modelled.
* Art. 2: persons liable: persons under the Staff Regulations or the Conditions of Employment of
  Other Servants, including recipients of compensation on removal from post in the interests of
  the service, but excluding local staff; recipients of the termination compensation of Art. 5 of
  Regulation No 259/68 and of the termination allowances of the special Regulations listed
  (2530/72, 1543/73, 2150/82, 1679/85, 3518/85, 2274/87, 1857/89, 2688/95, 2689/95, 1746/2002,
  1747/2002, 1748/2002); recipients of unemployment benefit under Art. 28a CEOS.
* Art. 3(1): the tax is payable each month. Art. 3(2): compensation for expenses incurred in
  the performance of duties is excluded. Art. 3(3): family allowances (household, dependent
  child, education, birth), social assistance, occupational disease or accident allowances and
  the part of any payment representing family allowances are deducted. Art. 3(4): abatement of
  10 % for occupational and personal expenses from the amount so obtained, and an additional
  abatement of twice the dependent child allowance per dependent child (or person treated as
  such under Art. 2(4) of Annex VII to the Staff Regulations). Art. 3(5): pension and social
  security contributions are deducted.
* Art. 4: nothing is due on the first EUR 19,91; then 8 %, 10 %, 12,5 %, 15 %, 17,5 %, 20 %,
  22,5 %, 25 %, 27,5 %, 30 %, 32,5 %, 35 %, 40 % in brackets ending at EUR 351,46, 484,09,
  554,79, 629,97, 700,67, 769,21, 839,94, 908,48, 979,18, 1 047,72, 1 118,45, 1 186,99 and
  1 257,69, and 45 % above EUR 1 257,70.
* Art. 5: under a corrective factor, every element (except pension and social security
  deductions) and the abatements of Art. 3(4) are obtained by applying the factor to the
  amounts before the factor; the income amounts of Art. 4 are subject to the factor.
* Art. 6(1)(a): overtime, arduous work, exceptional services, patented inventions and the sums
  under Arts. 56a, 56b and 70a of the Staff Regulations are taxed at the rate applied, in the
  preceding month, to the highest taxable amount of the remuneration. Art. 6(1)(b): payments on
  termination of service are taxed, after the abatements of Art. 3(4), at two thirds of the
  ratio between the tax and the basic taxable amount at the last salary payment. Art. 6(2): the
  tax may not reduce pay below the minimum subsistence rate (Art. 6 of Annex VIII to the Staff
  Regulations).
* Art. 7: a payment for less than a month is taxed at the rate applicable to the corresponding
  monthly payment; a payment for several months is taxed as if spread evenly over them; late
  corrective payments are taxed as if made at the proper time.
* Art. 8: deduction at source, rounded down to one hundredth of a euro.
* Art. 9: the proceeds are budget revenue. Art. 10: uniform application, implementing
  provisions by the Council (institutional, not modelled).
* Arts. 11, 12, 12a, 12b and 12c: extension to members of the Commission, the Judges, Advocates
  General, Registrar and Assistant Rapporteurs of the Court of Justice, members of the Audit
  Board, and the members, staff and pensioners of the EIB, the EMI, the EIF and the ECB.
* Art. 13: the payments of Art. 13 of Regulation No 32 (EEC), 12 (EAEC) are exempt. Art. 14
  repeals that Regulation. Art. 15: entry into force on the day following publication
  (OJ L 56, 4.3.1968), so on 5 March 1968.

## Assumptions

* Amounts are in euro cents, rates in basis points, the corrective factor in basis points
  (10000 = no factor) and the Art. 4 coefficient in millionths (1000000 = none).
* Bracket edges: "8 % to amounts between EUR 19,91 and 351,46" and "10 % to amounts between
  EUR 351,47 and ..." are read as a marginal scale: the cent taking the amount from x to x + 1
  cents is taxed at the rate of the last bracket whose threshold is at most x, with thresholds
  at the upper end of the previous bracket (1991, 35146, 48409, ... cents).
* The coefficient and the corrective factor scale the thresholds, rounded down to the cent; the
  coefficient is applied first.
* Art. 3 order: the 10 % abatement is taken from the amount after paragraphs 2 and 3, as the
  text says ("the amount obtained by applying the preceding provisions"); the Art. 3(5)
  contributions are deducted afterwards, and are not subject to the corrective factor (Art. 5).
  Deductions are truncated at zero: an excess of abatements gives a nil tax, never a refund.
* Art. 6(1)(a): the rate applied to the highest taxable amount is the marginal rate on the last
  cent of the preceding month's taxable amount.
* Art. 6(1)(b): the "basic taxable amount as defined in Article 3" is the amount after
  Art. 3(2), (3) and (5) and the corrective factor, before the abatements of Art. 3(4)
  (`basicTaxable`); `lastTax` and `lastBasic` are inputs taken from the last salary payment.
* Art. 6(1)(b): only the 10 % abatement of Art. 3(4) is applied to the termination payment (the
  child abatement is already used in the monthly salary); the result is rounded down.
* Art. 7: the partial-month rate is the average rate (tax divided by taxable amount) of the
  corresponding monthly payment.
-/

namespace EuLaw.Institutions.StaffTax

open EuLaw.Time

/-! ## Persons liable (Arts. 2, 11, 12 to 12c) -/

/-- Categories of recipients relevant to Art. 2 (staff, termination compensation and allowances,
unemployment benefit), Art. 11 (Members of the Commission, Court of Justice, Audit Board) and
Arts. 12, 12a, 12b and 12c (EIB, EMI, EIF, ECB). -/
inductive Category where
  /-- Art. 2, first indent: official under the Staff Regulations. -/
  | official
  /-- Art. 2, first indent: other servant under the Conditions of Employment. -/
  | otherServant
  /-- Art. 2, first indent: local staff, excluded. -/
  | localStaff
  /-- Art. 2, first indent: compensation on removal from post in the interests of the service. -/
  | removalFromPost
  /-- Art. 2, second indent: compensation on termination of service, Art. 5 of Reg 259/68. -/
  | terminationCompensation
  /-- Art. 2, further indents: termination allowances under the special Regulations listed. -/
  | terminationAllowance
  /-- Art. 2: unemployment benefit under Art. 28a CEOS. -/
  | unemploymentBenefit
  /-- Art. 11: Members of the Commission. -/
  | commissionMember
  /-- Art. 11: Judges, Advocates General, Registrar and Assistant Rapporteurs. -/
  | courtOfJustice
  /-- Art. 11: members of the Audit Board. -/
  | auditBoard
  /-- Art. 12: members of the organs, staff and pensioners of the EIB in the Council's categories. -/
  | eib
  /-- Art. 12a: President, Council members, staff and pensioners of the EMI. -/
  | emi
  /-- Art. 12b: members of the organs, staff and pensioners of the EIF. -/
  | eif
  /-- Art. 12c: Governing and General Council members, staff and pensioners of the ECB. -/
  | ecb
  deriving DecidableEq, Repr

/-- Art. 2 and Arts. 11 to 12c: every listed category is liable except local staff. -/
def liable : Category → Bool
  | .localStaff => false
  | _ => true

/-- Art. 2: local staff are the only category of the model not liable to the tax. -/
theorem liable_iff (c : Category) : liable c = false ↔ c = .localStaff := by
  cases c <;> simp [liable]

/-- Art. 13: a payment is taxed unless it is one of the compensations and payments of Art. 13
of Regulation No 32 (EEC), 12 (EAEC), which are exempt. -/
def taxedPayment (c : Category) (underReg32Art13 : Bool) : Bool :=
  liable c && !underReg32Art13

/-! ## Taxable amount (Arts. 3 and 5) -/

/-- Art. 3: the monthly payment of a person liable, in cents, before any corrective factor.
`childAllowance` is the dependent child allowance per child (Art. 3(4)); `socialSecurity` the
pension and social security deductions of Art. 3(5), which Art. 5 leaves outside the factor. -/
structure Remuneration where
  /-- Art. 3(1): salaries, wages and emoluments paid. -/
  emoluments : Nat
  /-- Art. 3(2): compensation for expenses incurred in the performance of duties. -/
  expenseCompensation : Nat
  /-- Art. 3(3)(a) and (d): family allowances. -/
  familyAllowances : Nat
  /-- Art. 3(3)(b) and (c): social assistance and occupational disease or accident allowances. -/
  socialBenefits : Nat
  /-- Art. 3(5): pension and social security deductions. -/
  socialSecurity : Nat
  /-- Art. 3(4): dependent children and persons treated as such. -/
  dependentChildren : Nat
  /-- Art. 3(4): amount of the allowance for one dependent child. -/
  childAllowance : Nat
  deriving Repr

/-- Art. 5: applying a corrective factor in basis points (10000 = no factor), rounded down. -/
def applyCf (cf a : Nat) : Nat := a * cf / 10000

/-- Helper for Art. 5: applying the corrective factor is monotone. -/
theorem applyCf_mono (cf : Nat) {a b : Nat} (h : a ≤ b) : applyCf cf a ≤ applyCf cf b :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 3(2) and (3): the amount after excluding expenses and deducting family allowances and
social benefits. -/
def afterPara3 (r : Remuneration) : Nat :=
  r.emoluments - r.expenseCompensation - r.familyAllowances - r.socialBenefits

/-- Art. 3(4): the abatements, 10 % of the amount after Art. 3(2) and (3) plus twice the
dependent child allowance per dependent child, before any corrective factor. -/
def abatementBase (r : Remuneration) : Nat :=
  afterPara3 r / 10 + 2 * r.childAllowance * r.dependentChildren

/-- Art. 3 with Art. 5: the basic taxable amount (after Art. 3(2), (3) and (5), before the
abatements of Art. 3(4)), used by Art. 6(1)(b). -/
def basicTaxable (cf : Nat) (r : Remuneration) : Nat :=
  applyCf cf (afterPara3 r) - r.socialSecurity

/-- Arts. 3 and 5: the taxable amount, the corrective factor `cf` applying to the elements and
the abatements but not to the social security deductions. -/
def taxable (cf : Nat) (r : Remuneration) : Nat :=
  applyCf cf (afterPara3 r) - applyCf cf (abatementBase r) - r.socialSecurity

/-- Art. 3(4): the abatements never increase the taxable amount. -/
theorem taxable_le_basic (cf : Nat) (r : Remuneration) : taxable cf r ≤ basicTaxable cf r := by
  unfold taxable basicTaxable; omega

/-- Art. 3(4): an extra dependent child never increases the taxable amount. -/
theorem taxable_children_anti (cf : Nat) (r : Remuneration) {n m : Nat} (h : n ≤ m) :
    taxable cf { r with dependentChildren := m } ≤ taxable cf { r with dependentChildren := n } := by
  have h1 : abatementBase { r with dependentChildren := n }
      ≤ abatementBase { r with dependentChildren := m } := by
    simp only [abatementBase, afterPara3]
    exact Nat.add_le_add_left (Nat.mul_le_mul_left _ h) _
  have h2 := applyCf_mono cf h1
  simp only [taxable, afterPara3] at h2 ⊢
  omega

/-! ## The progressive scale (Art. 4) -/

/-- Art. 4: a bracket of the scale: amounts above `threshold` cents are taxed at `rate` basis
points, up to the next threshold. -/
structure Bracket where
  /-- Art. 4: lower edge of the bracket, in cents (upper end of the previous bracket). -/
  threshold : Nat
  /-- Art. 4: rate in basis points. -/
  rate : Nat
  deriving DecidableEq, Repr

/-- Art. 4, consolidated text `01968R0260-20021003`: the scale, before the coefficient of the
adjustment Regulations and before any corrective factor. -/
def scale : List Bracket :=
  [⟨1991, 800⟩, ⟨35146, 1000⟩, ⟨48409, 1250⟩, ⟨55479, 1500⟩, ⟨62997, 1750⟩, ⟨70067, 2000⟩,
   ⟨76921, 2250⟩, ⟨83994, 2500⟩, ⟨90848, 2750⟩, ⟨97918, 3000⟩, ⟨104772, 3250⟩,
   ⟨111845, 3500⟩, ⟨118699, 4000⟩, ⟨125769, 4500⟩]

/-- Art. 4 with Art. 14 of Regulation (EU) No 1239/2010: the coefficient applying to the amounts
of Art. 4 from 1 July 2010, in millionths (5,516766). -/
def art4Coefficient2010 : Nat := 5516766

/-- Art. 4: the rates of a scale are non-decreasing from `prev` on. -/
def ratesNondecreasing : Nat → List Bracket → Bool
  | _, [] => true
  | prev, b :: bs => prev ≤ b.rate && ratesNondecreasing b.rate bs

/-- Art. 4: the thresholds of a scale are strictly increasing from `prev` on. -/
def thresholdsIncreasing : Nat → List Bracket → Bool
  | _, [] => true
  | prev, b :: bs => prev < b.threshold && thresholdsIncreasing b.threshold bs

/-- Art. 4: the scale is progressive and its brackets are in order. -/
theorem scale_wellFormed :
    ratesNondecreasing 0 scale = true ∧ thresholdsIncreasing 0 scale = true := by decide

/-- Art. 4: the scale written as rate increments: each bracket adds `rate - prev` to the
marginal rate from its threshold on. -/
def increments : Nat → List Bracket → List Bracket
  | _, [] => []
  | prev, b :: bs => ⟨b.threshold, b.rate - prev⟩ :: increments b.rate bs

/-- Art. 4: tax before rounding, in cents times basis points, of a list of increments. -/
def rawOf : List Bracket → Nat → Nat
  | [], _ => 0
  | b :: bs, x => b.rate * (x - b.threshold) + rawOf bs x

/-- Art. 4: sum of the rates of a list of increments (the top marginal rate). -/
def rateSum : List Bracket → Nat
  | [] => 0
  | b :: bs => b.rate + rateSum bs

/-- Art. 4: marginal rate on the cent taking the amount from `x` to `x + 1`. -/
def stepRate : List Bracket → Nat → Nat
  | [], _ => 0
  | b :: bs, x => (if b.threshold ≤ x then b.rate else 0) + stepRate bs x

/-- Art. 4: tax before rounding of a scale on a taxable amount `x` in cents. -/
def rawTax (s : List Bracket) (x : Nat) : Nat := rawOf (increments 0 s) x

/-- Art. 4: the top rate of a scale. -/
def topRate (s : List Bracket) : Nat := rateSum (increments 0 s)

/-- Art. 4: the marginal rate of a scale on the last cent of `x`. -/
def marginalRate (s : List Bracket) (x : Nat) : Nat :=
  if x = 0 then 0 else stepRate (increments 0 s) (x - 1)

/-- Art. 4, read bracket by bracket as in the text: each rate times the part of `x` within its
bracket. Used to check `rawTax` against the text. -/
def textRaw : List Bracket → Nat → Nat
  | [], _ => 0
  | [b], x => b.rate * (x - b.threshold)
  | b :: c :: bs, x => b.rate * (min x c.threshold - b.threshold) + textRaw (c :: bs) x

/-- Art. 4: the rate of the bracket containing the cent from `x` to `x + 1`, read from the text. -/
def textRate (s : List Bracket) (x : Nat) : Nat :=
  (s.filter (fun b => b.threshold ≤ x)).foldl (fun _ b => b.rate) 0

/-- Arts. 4 and 5: the scale with each threshold transformed by `f`. -/
def scaleBy (f : Nat → Nat) : List Bracket → List Bracket
  | [] => []
  | b :: bs => ⟨f b.threshold, b.rate⟩ :: scaleBy f bs

/-- Art. 4 (coefficient of the adjustment Regulations, in millionths) and Art. 5 (corrective
factor, in basis points): the scale applying to a person. -/
def adjustedScale (coef cf : Nat) (s : List Bracket) : List Bracket :=
  scaleBy (fun t => applyCf cf (t * coef / 1000000)) s

/-- Art. 8: the tax, rounded down to the cent. -/
def taxOn (s : List Bracket) (x : Nat) : Nat := rawTax s x / 10000

/-- Arts. 3, 4, 5 and 8: the monthly tax withheld at source. -/
def monthlyTax (s : List Bracket) (coef cf : Nat) (r : Remuneration) : Nat :=
  taxOn (adjustedScale coef cf s) (taxable cf r)

/-! ## Properties of the scale -/

/-- Helper for Art. 4: nothing is due on a nil amount. -/
theorem rawOf_zero (l : List Bracket) : rawOf l 0 = 0 := by
  induction l with
  | nil => rfl
  | cons b bs ih => simp [rawOf, ih]

/-- Art. 4: the tax before rounding is monotone in the taxable amount. -/
theorem rawOf_mono (l : List Bracket) {x y : Nat} (h : x ≤ y) : rawOf l x ≤ rawOf l y := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons b bs ih => exact Nat.add_le_add (Nat.mul_le_mul_left _ (Nat.sub_le_sub_right h _)) ih

/-- Art. 4: an increase `d` of the taxable amount raises the tax by at most the top rate
times `d`. -/
theorem rawOf_add_le (l : List Bracket) (x d : Nat) :
    rawOf l (x + d) ≤ rawOf l x + rateSum l * d := by
  induction l with
  | nil => simp [rawOf, rateSum]
  | cons b bs ih =>
    have h1 : x + d - b.threshold ≤ (x - b.threshold) + d := by omega
    have h2 : b.rate * (x + d - b.threshold) ≤ b.rate * (x - b.threshold) + b.rate * d := by
      rw [← Nat.mul_add]; exact Nat.mul_le_mul_left _ h1
    simp only [rawOf, rateSum, Nat.add_mul]
    omega

/-- Art. 4: the tax before rounding never exceeds the top rate times the taxable amount. -/
theorem rawOf_le (l : List Bracket) (x : Nat) : rawOf l x ≤ rateSum l * x := by
  have h := rawOf_add_le l 0 x
  rw [Nat.zero_add, rawOf_zero, Nat.zero_add] at h
  exact h

/-- Art. 4: one more cent of taxable amount costs exactly the marginal rate. -/
theorem rawOf_succ (l : List Bracket) (x : Nat) : rawOf l (x + 1) = rawOf l x + stepRate l x := by
  induction l with
  | nil => rfl
  | cons b bs ih =>
    simp only [rawOf, stepRate, ih]
    by_cases h : b.threshold ≤ x
    · have e : x + 1 - b.threshold = (x - b.threshold) + 1 := by omega
      rw [e, Nat.mul_add, Nat.mul_one]; simp only [h, ↓reduceIte]; omega
    · have e1 : x + 1 - b.threshold = 0 := by omega
      have e2 : x - b.threshold = 0 := by omega
      rw [e1, e2]; simp [h]

/-- Art. 4: the marginal rate never exceeds the top rate. -/
theorem stepRate_le_rateSum (l : List Bracket) (x : Nat) : stepRate l x ≤ rateSum l := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons b bs ih => simp only [stepRate, rateSum]; split <;> omega

/-- Helper for Arts. 4 and 5: scaling thresholds commutes with taking increments. -/
theorem increments_scaleBy (f : Nat → Nat) (p : Nat) (s : List Bracket) :
    increments p (scaleBy f s) = scaleBy f (increments p s) := by
  induction s generalizing p with
  | nil => rfl
  | cons b bs ih => simp [increments, scaleBy, ih]

/-- Helper for Arts. 4 and 5: scaling thresholds keeps the rates. -/
theorem rateSum_scaleBy (f : Nat → Nat) (l : List Bracket) : rateSum (scaleBy f l) = rateSum l := by
  induction l with
  | nil => rfl
  | cons b bs ih => simp [scaleBy, rateSum, ih]

/-- Arts. 4 and 5: neither the coefficient nor the corrective factor changes the top rate. -/
theorem topRate_adjusted (coef cf : Nat) (s : List Bracket) :
    topRate (adjustedScale coef cf s) = topRate s := by
  simp only [topRate, adjustedScale, increments_scaleBy, rateSum_scaleBy]

/-- Art. 4: the top rate of the scale is 45 %. -/
theorem topRate_scale : topRate scale = 4500 := by decide

/-- Art. 4: the tax is monotone in the taxable amount, for any scale. -/
theorem taxOn_mono (s : List Bracket) {x y : Nat} (h : x ≤ y) : taxOn s x ≤ taxOn s y :=
  Nat.div_le_div_right (rawOf_mono _ h)

/-- Art. 4: the marginal rate of the adjusted scale never exceeds 45 %, whatever the
coefficient and the corrective factor. -/
theorem marginalRate_le_45 (coef cf x : Nat) :
    marginalRate (adjustedScale coef cf scale) x ≤ 4500 := by
  unfold marginalRate
  split
  · exact Nat.zero_le _
  · have h := stepRate_le_rateSum (increments 0 (adjustedScale coef cf scale)) (x - 1)
    have e : rateSum (increments 0 (adjustedScale coef cf scale)) = 4500 := by
      rw [← topRate_scale, ← topRate_adjusted coef cf scale]; rfl
    omega

/-- Art. 4: an increase `d` of the taxable amount raises the tax before rounding by at most
45 % of `d`, whatever the coefficient and the corrective factor. -/
theorem rawTax_add_le_45 (coef cf x d : Nat) :
    rawTax (adjustedScale coef cf scale) (x + d)
      ≤ rawTax (adjustedScale coef cf scale) x + 4500 * d := by
  have h := rawOf_add_le (increments 0 (adjustedScale coef cf scale)) x d
  have e : rateSum (increments 0 (adjustedScale coef cf scale)) = 4500 := by
    rw [← topRate_scale, ← topRate_adjusted coef cf scale]; rfl
  rw [e] at h
  exact h

/-- Arts. 4 and 8: the tax never exceeds the top rate of the taxable amount. -/
theorem taxOn_le_top (s : List Bracket) (x : Nat) : 10000 * taxOn s x ≤ topRate s * x := by
  have h : rawTax s x ≤ topRate s * x := rawOf_le _ x
  have h2 : rawTax s x / 10000 * 10000 ≤ rawTax s x := Nat.div_mul_le_self _ _
  unfold taxOn; omega

/-- Arts. 4 and 8: with a top rate of at most 100 %, a raise of `d` cents raises the tax by at
most `d` cents. -/
theorem taxOn_add_le (s : List Bracket) (h : topRate s ≤ 10000) (x d : Nat) :
    taxOn s (x + d) ≤ taxOn s x + d := by
  have h1 : rawTax s (x + d) ≤ rawTax s x + topRate s * d := rawOf_add_le _ x d
  have h2 : topRate s * d ≤ 10000 * d := Nat.mul_le_mul_right d h
  unfold taxOn; omega

/-- Arts. 4 and 8: net pay after tax is monotone in the taxable amount (no raise is eaten by
the tax), for the adjusted scale. -/
theorem net_mono (coef cf x d : Nat) :
    x - taxOn (adjustedScale coef cf scale) x
      ≤ (x + d) - taxOn (adjustedScale coef cf scale) (x + d) := by
  have ht : topRate (adjustedScale coef cf scale) = 4500 := by
    rw [topRate_adjusted]; exact topRate_scale
  have h1 := taxOn_add_le (adjustedScale coef cf scale) (by omega) x d
  have h2 := taxOn_le_top (adjustedScale coef cf scale) x
  rw [ht] at h2
  have h3 : 4500 * x ≤ 10000 * x := Nat.mul_le_mul_right x (by decide)
  omega

/-! ## Abatements and the monthly tax (Arts. 3 to 5 and 8) -/

/-- Art. 3(4): the abatements never increase the tax. -/
theorem monthlyTax_le_without_abatements (s : List Bracket) (coef cf : Nat) (r : Remuneration) :
    monthlyTax s coef cf r ≤ taxOn (adjustedScale coef cf s) (basicTaxable cf r) :=
  taxOn_mono _ (taxable_le_basic cf r)

/-- Art. 3(4): an extra dependent child never increases the tax. -/
theorem monthlyTax_children_anti (s : List Bracket) (coef cf : Nat) (r : Remuneration)
    {n m : Nat} (h : n ≤ m) :
    monthlyTax s coef cf { r with dependentChildren := m }
      ≤ monthlyTax s coef cf { r with dependentChildren := n } :=
  taxOn_mono _ (taxable_children_anti cf r h)

/-- Art. 3(4): abatements exceeding the amount give a nil tax, not a refund. -/
theorem monthlyTax_zero_of_abatements (s : List Bracket) (coef cf : Nat) (r : Remuneration)
    (h : applyCf cf (afterPara3 r) ≤ applyCf cf (abatementBase r)) :
    monthlyTax s coef cf r = 0 := by
  have e : taxable cf r = 0 := by unfold taxable; omega
  unfold monthlyTax taxOn rawTax
  rw [e, rawOf_zero]

/-- Arts. 3 to 5: the monthly tax never exceeds 45 % of the taxable amount. -/
theorem monthlyTax_le_45 (coef cf : Nat) (r : Remuneration) :
    10000 * monthlyTax scale coef cf r ≤ 4500 * taxable cf r := by
  have h := taxOn_le_top (adjustedScale coef cf scale) (taxable cf r)
  rw [topRate_adjusted, topRate_scale] at h
  exact h

/-! ## Special cases (Arts. 6 and 7) -/

/-- Art. 6(1)(a): overtime and the other listed sums are taxed at the marginal rate applied in
the preceding month to the highest taxable amount `prevTaxable`. -/
def specialRateTax (s : List Bracket) (prevTaxable amount : Nat) : Nat :=
  amount * marginalRate s prevTaxable / 10000

/-- Art. 6(1)(a): the special-rate tax never exceeds 45 % of the sum, for the adjusted scale. -/
theorem specialRateTax_le_45 (coef cf prev amount : Nat) :
    10000 * specialRateTax (adjustedScale coef cf scale) prev amount ≤ 4500 * amount := by
  have h := marginalRate_le_45 coef cf prev
  have h1 : amount * marginalRate (adjustedScale coef cf scale) prev ≤ amount * 4500 :=
    Nat.mul_le_mul_left _ h
  have h2 := Nat.div_mul_le_self (amount * marginalRate (adjustedScale coef cf scale) prev) 10000
  unfold specialRateTax; rw [Nat.mul_comm 4500 amount]; omega

/-- Art. 6(1)(b): a termination payment is taxed, after the 10 % abatement of Art. 3(4), at two
thirds of the ratio between the tax `lastTax` and the basic taxable amount `lastBasic` at the
last salary payment. -/
def terminationTax (lastTax lastBasic payment : Nat) : Nat :=
  if lastBasic = 0 then 0 else (payment - payment / 10) * (2 * lastTax) / (3 * lastBasic)

/-- Art. 6(2): the tax is reduced so that pay does not fall below the minimum subsistence
rate `minSub`. -/
def capAtSubsistence (pay tax minSub : Nat) : Nat :=
  if tax ≤ pay - minSub then tax else pay - minSub

/-- Art. 6(2): pay at or above the minimum subsistence rate stays there after tax. -/
theorem subsistence_floor (pay tax minSub : Nat) (h : minSub ≤ pay) :
    minSub ≤ pay - capAtSubsistence pay tax minSub := by
  unfold capAtSubsistence; split <;> omega

/-- Art. 6(2): the floor never raises the tax. -/
theorem capAtSubsistence_le (pay tax minSub : Nat) : capAtSubsistence pay tax minSub ≤ tax := by
  unfold capAtSubsistence; split <;> omega

/-- Art. 7, first paragraph: a payment `paid` for less than a month is taxed at the average
rate applicable to the corresponding monthly taxable amount `monthly`. -/
def partialMonthTax (s : List Bracket) (monthly paid : Nat) : Nat :=
  if monthly = 0 then 0 else paid * taxOn s monthly / monthly

/-- Art. 7, second paragraph: a taxable payment covering `months` months is taxed as if spread
evenly over them, on top of the taxable amount `base` of each month. -/
def spreadTax (s : List Bracket) (base payment months : Nat) : Nat :=
  if months = 0 then 0 else months * (taxOn s (base + payment / months) - taxOn s base)

/-- Art. 7: the tax if the payment were wrongly taxed as income of a single month. -/
def lumpTax (s : List Bracket) (base payment : Nat) : Nat :=
  taxOn s (base + payment) - taxOn s base

/-- Art. 7, third paragraph: a corrective payment is taxed as if it had been made at the proper
time, on top of the taxable amount `then` of that month and with the scale `sThen` of that
month. -/
def correctiveTax (sThen : List Bracket) (thenTaxable correction : Nat) : Nat :=
  taxOn sThen (thenTaxable + correction) - taxOn sThen thenTaxable

/-- Art. 7 (counterexample to additivity): the tax is not additive, so spreading matters: two
months of arrears of EUR 200 on a taxable amount of EUR 350 cost more if taxed in one month. -/
theorem lump_exceeds_spread : spreadTax scale 35000 40000 2 < lumpTax scale 35000 40000 := by
  decide

/-! ## Entry into force (Art. 15) -/

/-- Art. 15: publication in OJ L 56 of 4 March 1968. -/
def published : Date := ⟨1968, 3, 4⟩

/-- Art. 15: entry into force on the day following publication. -/
def inForce : Date := OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 15: the Regulation entered into force on 5 March 1968. -/
theorem inForce_eq : inForce = ⟨1968, 3, 5⟩ := by decide

/-! ## Non-vacuity -/

/-- Arts. 2 to 4: an official with one child and EUR 5 000 of emoluments, without coefficient
or corrective factor. -/
def sampleOfficial : Remuneration :=
  { emoluments := 500000, expenseCompensation := 0, familyAllowances := 25000,
    socialBenefits := 0, socialSecurity := 50000, dependentChildren := 1,
    childAllowance := 25000 }

/-- Arts. 2 to 4 (non-vacuity): the official is liable and pays a positive tax, below 45 % of
the taxable amount. -/
theorem sample_taxed :
    liable .official = true ∧ 0 < monthlyTax scale 1000000 10000 sampleOfficial ∧
      10000 * monthlyTax scale 1000000 10000 sampleOfficial
        < 4500 * taxable 10000 sampleOfficial := by
  decide

/-! ### Art. 14 of 31968R0260: repeal -/

/-- Art. 14 of 31968R0260: Regulation No 32 (EEC), 12 (EAEC) is repealed. -/
def art14Repealed : String := "Regulation No 32 (EEC), 12 (EAEC)"

end EuLaw.Institutions.StaffTax

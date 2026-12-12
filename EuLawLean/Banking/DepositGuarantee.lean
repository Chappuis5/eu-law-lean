import EuLawLean.Institutions.AccessToDocuments

/-!
# Deposit guarantee schemes: Directive 2014/49/EU (DGSD)

Directive 2014/49/EU of the European Parliament and of the Council of 16 April 2014 on deposit
guarantee schemes (recast), OJ L 173, 12.6.2014, p. 149, corrected by OJ L 212, 18.7.2014, p. 47;
ELI <http://data.europa.eu/eli/dir/2014/49/oj>. Text used: consolidated version
02014L0049-20140702 retrieved from CELLAR on 11 December 2026 (the original text with the
corrigendum).

## Legal status on 11 December 2026

The only amending act recorded by CELLAR is Directive (EU) 2026/804 of 30 March 2026 (the
deposit-insurance part of the CMDI reform), read on CELLAR on 11 December 2026. It is in force
(twentieth day after publication) but its Art. 3(1) requires Member States to apply the national
measures only from 11 May 2028 (and the provisions on Art. 11(3) and Arts. 11a to 11c from
11 May 2029). On 11 December 2026 the unamended text applies. A date switch (`Regime`, from
11 May 2028, assuming timely transposition) models only the amendments read for this module:

* Art. 5(1): point (c) also covers terrorist financing; (d) financial institutions only "on their
  own behalf and for their own account"; (e) (investment firms) deleted; (j) only central or state
  governments (ESA 2010 points 2.114 and 2.115) are excluded, so other public authorities become
  eligible and Art. 5(2)(b) disappears; new (l) deposits meeting BRRD Art. 45b(1a)(a) to (d).
* Art. 6(2): temporary high balances protected to not less than EUR 500 000 for six months; real
  estate deposits to a maximum of EUR 2 500 000; new Art. 6(2a): supplementary to Art. 6(1).
* Art. 8: paragraphs (2) and (4) deleted; new Art. 8(3): a longer period of at most 20 working
  days from receipt of the complete documentation for the excess of temporary high balances and
  for client-money deposits (Art. 7(3)).
Everything else in Directive 2026/804 is not modelled: among others the new exception in
Art. 5(1)(f) (unidentified holders), the deletions in Art. 8(5) and the new Art. 8(5a), Art. 7a,
Art. 8b, the use of funds (Arts. 11 to 11e), the information sheet and cooperation.

## Checked figures and rules

* Art. 2(1)(3): a credit balance is not a deposit where it is proven only by a financial
  instrument, its principal is not repayable at par, or it is repayable at par only under a
  particular guarantee.
* Art. 3(2): the relevant administrative authority makes the determination of unavailability at
  the latest five working days after first becoming satisfied that the institution failed to repay.
* Art. 4(5): exclusion of a member after not less than one month's notice.
* Art. 5(1)(a) to (k): the exclusions; Art. 5(2): optional inclusion of SME personal and
  occupational pension schemes and of local authorities with an annual budget up to EUR 500 000;
  Art. 5(3): optional exclusion of deposits that may be released only to pay off a loan on
  private immovable property.
* Art. 6(1): coverage level EUR 100 000 for the aggregate deposits of each depositor.
* Art. 6(2): real estate transactions relating to private residential property, social purposes
  linked to life events, insurance benefits and compensation: protected above EUR 100 000 for at
  least three and at most twelve months after crediting.
* Art. 6(5): rounding of a converted coverage level by at most EUR 5 000.
* Art. 7(1): the limit applies to the aggregate deposits with the same credit institution;
  Art. 7(2): joint accounts split equally absent special provisions; Art. 7(4): reference date is
  the determination or ruling, liabilities not set off; Art. 7(5): Member State option to set off
  liabilities fallen due on or before that date; Art. 7(7): accrued interest is reimbursed
  within the limit.
* Art. 8(1): repayable amount available within seven working days of the determination; Art. 8(2):
  optional transitional maxima of 20 working days until 31 December 2018, 15 from 1 January 2019
  until 31 December 2020, 10 from 1 January 2021 until 31 December 2023 (spent); Art. 8(3): at
  most three months for Art. 7(3) deposits; Art. 8(4): during the transition, access to an
  appropriate amount within five working days of a request; Art. 8(9): no repayment for an
  account without transaction for 24 months worth less than the administrative cost.
* Art. 10(2): target level 0.8 % of covered deposits by 3 July 2024, extendable by at most four
  years if cumulative disbursements exceed 0.8 %; replenishment within six years if the available
  financial means fall below two thirds of the target level. Art. 10(3): payment commitments at
  most 30 % of the available financial means. Art. 10(6): reduced target, at least 0.5 %, with
  Commission approval and conditions (a) and (b). Art. 10(8): extraordinary contributions at most
  0.5 % of covered deposits per calendar year, more only in exceptional circumstances with the
  consent of the competent authority.
* Art. 11(5): replenishment after alternative measures when the means fall below two thirds of
  the target level and depositors must be reimbursed, or below 25 %.
* Art. 12(1)(f), (2)(a): loans between DGSs at most 0.5 % of the borrower's covered deposits,
  repaid within five years.
* Art. 13(1): contributions based on covered deposits and the degree of risk.
* Art. 14(2): depositors at branches in a host Member State are repaid by the host DGS on behalf
  of the home DGS, which funds the payout; Art. 14(3): transfer of the contributions of the last
  12 months, except extraordinary ones and except after exclusion under Art. 4(5); pro rata for a
  partial transfer; Art. 14(4): six months' notice of a transfer.
* Art. 16(6): merger notice at least one month before legal effect, then three months to
  withdraw the excess above the coverage level without penalty; Art. 16(7): information within one
  month of a withdrawal or exclusion from a DGS; Art. 16(5): no reference to unlimited coverage.
* Annex I: coverage EUR 100 000 per depositor per credit institution, repayment period seven
  working days, example 90 000 + 20 000 repaid 100 000.
* Art. 19(4): Member States with a coverage level between EUR 100 000 and EUR 300 000 on
  1 January 2008 could reapply it until 31 December 2018 (spent).

## Units and assumptions

Amounts are in euro cents. Rates are in basis points; thresholds are compared by
cross-multiplication, never by rounded division.

Assumptions:
* The coverage level is per depositor and per credit institution (Art. 7(1)); a payout is computed
  for one depositor and one institution.
* Art. 6(2) fixes no amount for temporary high balances under the original text ("protected above
  EUR 100 000"): the national ceilings and the duration (3 to 12 months) are parameters. The
  depositor always receives the Art. 6(1) coverage of the aggregate (temporary high balances
  included), plus the protected temporary high balances up to the national ceilings, within the
  aggregate (the supplementary character is explicit only after Directive 2026/804,
  Art. 6(2a)).
* A temporary high balance is protected on the reference date if that date is on or after the
  crediting date and on or before the same date `n` months later (Reg 1182/71 Art. 3(2)(c)).
* Joint accounts: the equal split is rounded down to the cent; a share fixed by special provisions
  is an input and includes interest.
* Set-off (Art. 7(5)) is deducted from the aggregate eligible deposits before the cap.
* Art. 8(1) and Art. 3(2): working days are counted from the day after the event; holidays are a
  national parameter. The transitional period of Art. 8(2) is keyed on the determination date.
* After Directive 2026/804, investment firms fall under point (d) as financial institutions
  (CRR Art. 4(1)(26)); the exception for non-profit institutions controlled by central or state
  governments in point (j) is not modelled.
* Art. 13: the Directive sets no formula (EBA guidelines specify methods); the risk weight is an
  input.
-/

namespace EuLaw.Banking.DepositGuarantee

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays addWorkingDays_mono
  addWorkingDays_mono_start addWorkingDays_isWorking addWorkingDays_add)

/-! ## Dates and regime -/

/-- Directive 2026/804, Art. 3(1): national measures apply from 11 May 2028. -/
def cmdiApplication : Date := ⟨2028, 5, 11⟩

/-- Versions of the Directive: the original text (applicable on 11 December 2026) and the text as
    amended by Directive 2026/804 (Art. 3(1) of that Directive). -/
inductive Regime where
  /-- Directive 2014/49/EU as adopted. -/
  | original
  /-- As amended by Directive (EU) 2026/804, from 11 May 2028. -/
  | cmdi
  deriving DecidableEq, Repr

/-- Directive 2026/804, Art. 3(1): the regime applicable on a date, assuming timely
    transposition. -/
def regimeOn (d : Date) : Regime := if cmdiApplication ≤ d then .cmdi else .original

/-- Art. 6(1): the coverage level, EUR 100 000, in cents. -/
def coverageLevel : Nat := 10000000

/-- Directive 2026/804, Art. 1, point (5) (new Art. 6(2)): floor for temporary high balances,
    EUR 500 000, in cents. -/
def cmdiThbFloor : Nat := 50000000

/-- Directive 2026/804, Art. 1, point (5) (new Art. 6(2), second subparagraph): maximum for real
    estate deposits, EUR 2 500 000, in cents. -/
def cmdiRealEstateMax : Nat := 250000000

/-! ## National options -/

/-- National choices left open by Arts. 5(2), 5(3), 6(2), 7(5) and 8(2). -/
structure Options where
  /-- Art. 5(2)(a): include deposits of SME personal and occupational pension schemes. -/
  includeSmePensions : Bool := false
  /-- Art. 5(2)(b): include local authorities with an annual budget up to EUR 500 000. -/
  includeSmallLocalAuthorities : Bool := false
  /-- Art. 5(3): exclude deposits that may be released only to pay off a property loan. -/
  excludeMortgageLinked : Bool := false
  /-- Art. 7(5): set off liabilities fallen due on or before the reference date. -/
  setOff : Bool := false
  /-- Art. 6(2): months of protection of temporary high balances. -/
  thbMonths : Nat := 3
  /-- Art. 6(2)(a): national ceiling for real estate temporary high balances, in cents. -/
  thbCeilingRealEstate : Nat := 0
  /-- Art. 6(2)(b), (c): national ceiling for other temporary high balances, in cents. -/
  thbCeilingOther : Nat := 0
  /-- Art. 8(2): use the transitional repayment periods. -/
  transitionalRepayment : Bool := false

/-- Arts. 6(2) and 8(2): national options compatible with the regime. Original text: protection
    above EUR 100 000 (a positive ceiling) for 3 to 12 months. Directive 2026/804: six months, at
    least EUR 500 000, real estate at most EUR 2 500 000, no transitional periods. -/
def Options.Valid (r : Regime) (o : Options) : Prop :=
  match r with
  | .original => 3 ≤ o.thbMonths ∧ o.thbMonths ≤ 12 ∧ 0 < o.thbCeilingRealEstate ∧
      0 < o.thbCeilingOther
  | .cmdi => o.thbMonths = 6 ∧ cmdiThbFloor ≤ o.thbCeilingRealEstate ∧
      o.thbCeilingRealEstate ≤ cmdiRealEstateMax ∧ cmdiThbFloor ≤ o.thbCeilingOther ∧
      o.transitionalRepayment = false

instance (r : Regime) (o : Options) : Decidable (o.Valid r) := by
  cases r <;> unfold Options.Valid <;> infer_instance

/-! ## Eligibility, Art. 2(1)(3) and Art. 5 -/

/-- Art. 5(1) and (2): categories of holder relevant to the exclusions. -/
inductive Holder where
  /-- A natural person. -/
  | naturalPerson
  /-- A non-financial undertaking. -/
  | undertaking
  /-- Art. 5(1)(a): a credit institution. -/
  | creditInstitution
  /-- Art. 5(1)(d): a financial institution (CRR Art. 4(1)(26)). -/
  | financialInstitution
  /-- Art. 5(1)(e): an investment firm. -/
  | investmentFirm
  /-- Art. 5(1)(g): an insurance or reinsurance undertaking. -/
  | insurer
  /-- Art. 5(1)(h): a collective investment undertaking. -/
  | collectiveInvestment
  /-- Art. 5(1)(i): a pension or retirement fund. -/
  | pensionFund
  /-- Art. 5(2)(a): a personal or occupational pension scheme of an SME. -/
  | smePensionScheme
  /-- Art. 5(1)(j): a central or state government. -/
  | centralOrStateGovernment
  /-- Arts. 5(1)(j), 5(2)(b): a local authority with its annual budget in cents. -/
  | localAuthority (annualBudget : Nat)
  /-- Art. 5(1)(j): another public authority. -/
  | otherPublicAuthority
  deriving DecidableEq, Repr

/-- Arts. 2(1)(3) and 5: the facts about a deposit that decide its eligibility. -/
structure DepositAttrs where
  /-- The holder (Art. 5(1)). -/
  holder : Holder := .naturalPerson
  /-- Art. 5(1)(a), (d): held on the institution's own behalf and for its own account. -/
  onOwnAccount : Bool := true
  /-- Art. 2(1)(3)(a): existence provable only by a financial instrument. -/
  financialInstrument : Bool := false
  /-- Art. 2(1)(3)(b): principal not repayable at par. -/
  notAtPar : Bool := false
  /-- Art. 2(1)(3)(c): repayable at par only under a particular guarantee. -/
  atParOnlyUnderGuarantee : Bool := false
  /-- Art. 5(1)(b): own funds. -/
  ownFunds : Bool := false
  /-- Art. 5(1)(c): criminal conviction for money laundering. -/
  mlConviction : Bool := false
  /-- Art. 5(1)(f): holder never identified. -/
  neverIdentified : Bool := false
  /-- Art. 5(1)(k): debt securities, own acceptances, promissory notes. -/
  debtSecurity : Bool := false
  /-- Art. 5(3): releasable only to pay off a loan on private immovable property. -/
  mortgageLinked : Bool := false
  /-- Art. 5(1)(l) as added by Directive 2026/804: meets BRRD Art. 45b(1a)(a) to (d). -/
  mrelEligible : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1)(3): the credit balance is a deposit. -/
def DepositAttrs.isDeposit (a : DepositAttrs) : Bool :=
  !a.financialInstrument && !a.notAtPar && !a.atParOnlyUnderGuarantee

/-- Art. 5(1)(a), (d), (e), (g) to (j) and 5(2): the holder's category excludes the deposit. -/
def holderExcluded (r : Regime) (o : Options) (a : DepositAttrs) : Bool :=
  match a.holder with
  | .naturalPerson | .undertaking => false
  | .creditInstitution => a.onOwnAccount
  | .financialInstitution | .investmentFirm =>
      match r with
      | .original => true
      | .cmdi => a.onOwnAccount
  | .insurer | .collectiveInvestment | .pensionFund | .centralOrStateGovernment => true
  | .smePensionScheme => !o.includeSmePensions
  | .localAuthority b =>
      match r with
      | .original => !(o.includeSmallLocalAuthorities && decide (b ≤ 50000000))
      | .cmdi => false
  | .otherPublicAuthority => r == .original

/-- Art. 2(1)(4) and Art. 5: an eligible deposit is a deposit not excluded under Art. 5. -/
def eligible (r : Regime) (o : Options) (a : DepositAttrs) : Bool :=
  a.isDeposit && !holderExcluded r o a && !a.ownFunds && !a.mlConviction && !a.neverIdentified &&
    !a.debtSecurity && !(o.excludeMortgageLinked && a.mortgageLinked) &&
    !(r == .cmdi && a.mrelEligible)

/-- Art. 5(1)(b): own funds are never eligible. -/
theorem ownFunds_not_eligible (r : Regime) (o : Options) (a : DepositAttrs) (h : a.ownFunds = true) :
    eligible r o a = false := by
  simp [eligible, h]

/-- Art. 2(1)(3)(b): a balance not repayable at par is not a deposit, hence not eligible. -/
theorem notAtPar_not_eligible (r : Regime) (o : Options) (a : DepositAttrs)
    (h : a.notAtPar = true) : eligible r o a = false := by
  simp [eligible, DepositAttrs.isDeposit, h]

/-- Art. 5(1)(g) to (i): insurers, funds and pension funds are excluded in both regimes. -/
theorem insurer_excluded (r : Regime) (o : Options) (a : DepositAttrs)
    (h : a.holder = .insurer) : eligible r o a = false := by
  simp [eligible, holderExcluded, h]

/-- Art. 5(2)(b): a local authority with a budget above EUR 500 000 is excluded under the
    original text whatever the national option. -/
theorem large_local_authority_excluded (o : Options) (a : DepositAttrs) (b : Nat)
    (hb : 50000000 < b) (h : a.holder = .localAuthority b) : eligible .original o a = false := by
  have : decide (b ≤ 50000000) = false := by simp; omega
  simp [eligible, holderExcluded, h, this]

/-! ## Repayable amount, Arts. 6 and 7 -/

/-- Art. 6(2)(a) to (c): categories of temporary high balances. -/
inductive ThbCategory where
  /-- Art. 6(2)(a): real estate transactions relating to private residential property. -/
  | realEstate
  /-- Art. 6(2)(b): social purposes linked to life events. -/
  | lifeEvent
  /-- Art. 6(2)(c): insurance benefits, compensation for criminal injuries or wrongful
      conviction. -/
  | insuranceOrCompensation
  deriving DecidableEq, Repr

/-- Art. 6(2): the part of a deposit that is a temporary high balance. -/
structure ThbPart where
  /-- The category under Art. 6(2). -/
  category : ThbCategory
  /-- The amount, in cents. -/
  amount : Nat
  /-- The date it was credited or became legally transferable. -/
  credited : Date
  deriving DecidableEq, Repr

/-- Art. 7: the depositor's position in one account with the credit institution. -/
structure Holding where
  /-- Credit balance of the account, in cents. -/
  balance : Nat
  /-- Art. 7(7): interest accrued but not yet credited at the reference date. -/
  interest : Nat := 0
  /-- Art. 7(2): number of holders (1 for a sole account). -/
  holders : Nat := 1
  /-- Art. 7(2): the depositor's share fixed by special provisions, if any. -/
  specialShare : Option Nat := none
  /-- Facts relevant under Arts. 2(1)(3) and 5. -/
  attrs : DepositAttrs := {}
  /-- Art. 6(2): temporary high balance included in the account, if any. -/
  thb : Option ThbPart := none
  deriving DecidableEq, Repr

/-- Art. 7(2) and (7): the depositor's share of an account, interest included; equal split
    (rounded down) absent special provisions. -/
def Holding.share (h : Holding) : Nat :=
  match h.specialShare with
  | some s => s
  | none => (h.balance + h.interest) / h.holders

/-- Art. 6(2): the reference date falls in the protection period of a temporary high balance. -/
def thbInWindow (o : Options) (credited ref : Date) : Bool :=
  decide (credited ≤ ref) && decide (ref ≤ credited.addMonths o.thbMonths)

/-- Art. 6(2): the temporary high balance of an eligible holding protected on the reference date
    (at most the depositor's share). -/
def Holding.thbProtected (r : Regime) (o : Options) (ref : Date) (h : Holding) : Nat :=
  if eligible r o h.attrs then
    match h.thb with
    | none => 0
    | some t => if thbInWindow o t.credited ref then min t.amount h.share else 0
  else 0

/-- Art. 6(2)(a) versus (b), (c): the holding's protected temporary high balance of one kind. -/
def Holding.thbOf (r : Regime) (o : Options) (ref : Date) (realEstate : Bool) (h : Holding) :
    Nat :=
  match h.thb with
  | some t => if (t.category == .realEstate) == realEstate then h.thbProtected r o ref else 0
  | none => 0

/-- Arts. 6(1), 7(1): the depositor's eligible share of a holding other than protected temporary
    high balances. -/
def Holding.ordinary (r : Regime) (o : Options) (ref : Date) (h : Holding) : Nat :=
  if eligible r o h.attrs then h.share - h.thbProtected r o ref else 0

/-- Art. 7(1): aggregate of the ordinary eligible deposits over all accounts with the same
    institution. -/
def ordinaryTotal (r : Regime) (o : Options) (ref : Date) : List Holding → Nat
  | [] => 0
  | h :: t => h.ordinary r o ref + ordinaryTotal r o ref t

/-- Art. 6(2): aggregate protected temporary high balances of one kind. -/
def thbTotal (r : Regime) (o : Options) (ref : Date) (realEstate : Bool) : List Holding → Nat
  | [] => 0
  | h :: t => h.thbOf r o ref realEstate + thbTotal r o ref realEstate t

/-- Art. 7(5): a liability of the depositor to the credit institution. -/
structure Liability where
  /-- Amount, in cents. -/
  amount : Nat
  /-- Date on which it falls due. -/
  due : Date
  deriving DecidableEq, Repr

/-- Art. 7(4), (5): liabilities fallen due on or before the reference date, set off only where the
    Member State so decided. -/
def setOffAmount (o : Options) (ref : Date) (ls : List Liability) : Nat :=
  if o.setOff then ((ls.filter (fun l => decide (l.due ≤ ref))).map (·.amount)).foldr (· + ·) 0
  else 0

/-- Arts. 6 and 7: the aggregate eligible deposits of the depositor, less set-off. -/
def aggregate (r : Regime) (o : Options) (ref : Date) (hs : List Holding) (ls : List Liability) :
    Nat :=
  ordinaryTotal r o ref hs + thbTotal r o ref true hs + thbTotal r o ref false hs -
    setOffAmount o ref ls

/-- Art. 6(2): the extra protection of temporary high balances, up to the national ceilings. -/
def thbExtra (r : Regime) (o : Options) (ref : Date) (hs : List Holding) : Nat :=
  min (thbTotal r o ref true hs) o.thbCeilingRealEstate +
    min (thbTotal r o ref false hs) o.thbCeilingOther

/-- Arts. 6 and 7: the repayable amount for one depositor at one credit institution: the
    aggregate capped at EUR 100 000, plus the protected temporary high balances up to the
    national ceilings, never more than the aggregate. -/
def payout (r : Regime) (o : Options) (ref : Date) (hs : List Holding) (ls : List Liability) :
    Nat :=
  min (aggregate r o ref hs ls) coverageLevel +
    min (thbExtra r o ref hs) (aggregate r o ref hs ls - min (aggregate r o ref hs ls) coverageLevel)

/-- Art. 7(4): without the Art. 7(5) option, liabilities are not set off. -/
theorem setOff_zero_default (o : Options) (ref : Date) (ls : List Liability)
    (h : o.setOff = false) : setOffAmount o ref ls = 0 := by
  simp [setOffAmount, h]

/-- Art. 6(2): a list without temporary high balances has none protected. -/
def noThb (hs : List Holding) : Bool := hs.all (fun h => h.thb.isNone)

/-- Helper for Art. 6(2): without temporary high balances the totals are zero. -/
theorem thbTotal_noThb (r : Regime) (o : Options) (ref : Date) (re : Bool) :
    ∀ hs : List Holding, noThb hs = true → thbTotal r o ref re hs = 0
  | [], _ => rfl
  | h :: t, hn => by
    simp only [noThb, List.all_cons, Bool.and_eq_true] at hn
    obtain ⟨h1, h2⟩ := hn
    have ih := thbTotal_noThb r o ref re t h2
    cases hth : h.thb with
    | none => simp [thbTotal, Holding.thbOf, hth, ih]
    | some t' => simp [hth] at h1

/-- Arts. 6(1) and 7(1): absent a temporary high balance, the payout never exceeds EUR 100 000 per
    depositor and institution, whatever the number of accounts, interest, set-off or options. -/
theorem payout_le_coverage (r : Regime) (o : Options) (ref : Date) (hs : List Holding)
    (ls : List Liability) (h : noThb hs = true) : payout r o ref hs ls ≤ coverageLevel := by
  unfold payout thbExtra
  rw [thbTotal_noThb r o ref true hs h, thbTotal_noThb r o ref false hs h]
  omega

/-- Art. 6(1): the depositor always receives the aggregate up to EUR 100 000, temporary high
    balances included (Directive 2026/804, Art. 6(2a): the extra protection is supplementary). -/
theorem min_coverage_le_payout (r : Regime) (o : Options) (ref : Date) (hs : List Holding)
    (ls : List Liability) :
    min (aggregate r o ref hs ls) coverageLevel ≤ payout r o ref hs ls := by
  unfold payout
  omega

/-- Art. 7: the DGS never repays more than the depositor's eligible deposits. -/
theorem payout_le_aggregate (r : Regime) (o : Options) (ref : Date) (hs : List Holding)
    (ls : List Liability) : payout r o ref hs ls ≤ aggregate r o ref hs ls := by
  unfold payout
  omega

/-- Arts. 6(1), 6(2): in all cases the payout is at most EUR 100 000 plus the national
    ceilings for temporary high balances. -/
theorem payout_le_ceilings (r : Regime) (o : Options) (ref : Date) (hs : List Holding)
    (ls : List Liability) :
    payout r o ref hs ls ≤ coverageLevel + o.thbCeilingRealEstate + o.thbCeilingOther := by
  unfold payout thbExtra
  omega

/-- Directive 2026/804, new Art. 6(2): from 11 May 2028, with valid options, the payout never
    exceeds EUR 100 000 plus EUR 2 500 000 plus the national ceiling for other balances. -/
theorem payout_le_cmdi (o : Options) (ref : Date) (hs : List Holding) (ls : List Liability)
    (hv : o.Valid .cmdi) :
    payout .cmdi o ref hs ls ≤ coverageLevel + cmdiRealEstateMax + o.thbCeilingOther := by
  have := payout_le_ceilings .cmdi o ref hs ls
  obtain ⟨_, _, h3, _⟩ := hv
  omega

/-- Art. 7(1): aggregation is additive over accounts. -/
theorem ordinaryTotal_append (r : Regime) (o : Options) (ref : Date) (a b : List Holding) :
    ordinaryTotal r o ref (a ++ b) = ordinaryTotal r o ref a + ordinaryTotal r o ref b := by
  induction a with
  | nil => simp [ordinaryTotal]
  | cons h t ih => simp [ordinaryTotal, ih]; omega

/-- Art. 7(1): the payout depends only on the aggregates, not on how deposits are spread over
    accounts. -/
theorem payout_eq_of_aggregates (r : Regime) (o : Options) (ref : Date) (a b : List Holding)
    (ls : List Liability) (h1 : ordinaryTotal r o ref a = ordinaryTotal r o ref b)
    (h2 : thbTotal r o ref true a = thbTotal r o ref true b)
    (h3 : thbTotal r o ref false a = thbTotal r o ref false b) :
    payout r o ref a ls = payout r o ref b ls := by
  simp only [payout, aggregate, thbExtra, h1, h2, h3]

/-- Art. 7(1): opening a further account never reduces the payout. -/
theorem payout_le_cons (r : Regime) (o : Options) (ref : Date) (h : Holding) (hs : List Holding)
    (ls : List Liability) : payout r o ref hs ls ≤ payout r o ref (h :: hs) ls := by
  simp only [payout, aggregate, thbExtra, ordinaryTotal, thbTotal]
  omega

/-- Art. 7(5): set-off never increases the payout. -/
theorem payout_setOff_le (r : Regime) (o : Options) (ref : Date) (hs : List Holding)
    (ls : List Liability) : payout r o ref hs ls ≤ payout r { o with setOff := false } ref hs ls := by
  have e1 : ∀ x, ordinaryTotal r o ref x = ordinaryTotal r { o with setOff := false } ref x := by
    intro x; induction x with
    | nil => rfl
    | cons h t ih => simp only [ordinaryTotal, ih]; rfl
  have e2 : ∀ re x, thbTotal r o ref re x = thbTotal r { o with setOff := false } ref re x := by
    intro re x; induction x with
    | nil => rfl
    | cons h t ih => simp only [thbTotal, ih]; rfl
  have e3 : setOffAmount { o with setOff := false } ref ls = 0 := rfl
  simp only [payout, aggregate, thbExtra, ← e1, ← e2, e3]
  omega

/-! ## Conversion, Art. 6(5), and the spent transitional coverage, Art. 19(4) -/

/-- Art. 6(5): a converted coverage level may be rounded by at most EUR 5 000 (in cents, euro
    equivalent). -/
def roundingAllowed (exact rounded : Nat) : Bool :=
  decide (rounded ≤ exact + 500000) && decide (exact ≤ rounded + 500000)

/-- Art. 19(4) (spent): until 31 December 2018 a Member State that had between EUR 100 000 and
    EUR 300 000 on 1 January 2008 could reapply that level. -/
def coverageOn (d : Date) (level2008 : Option Nat) : Nat :=
  match level2008 with
  | some l =>
      if d ≤ ⟨2018, 12, 31⟩ && coverageLevel ≤ l && l ≤ 30000000 then l else coverageLevel
  | none => coverageLevel

/-- Art. 19(4): from 1 January 2019 the coverage level is EUR 100 000 everywhere. -/
theorem coverageOn_after_2018 (d : Date) (l : Option Nat) (h : (⟨2018, 12, 31⟩ : Date) < d) :
    coverageOn d l = coverageLevel := by
  have hn : ¬ d ≤ ⟨2018, 12, 31⟩ := fun hc => by
    have h1 : d.toDays ≤ Date.toDays ⟨2018, 12, 31⟩ := hc
    have h2 : Date.toDays ⟨2018, 12, 31⟩ < d.toDays := h
    omega
  cases l with
  | none => rfl
  | some l => simp [coverageOn, hn]

/-! ## Repayment, Arts. 3(2) and 8 -/

/-- Art. 3(2): the determination is made at the latest five working days after the authority
    first became satisfied that the institution failed to repay (day number). -/
def determinationDeadline (hol : List Date) (satisfied : Date) : Nat :=
  addWorkingDays hol satisfied.toDays 5

/-- Art. 8(2): the end of the last transitional period, 31 December 2023. -/
def transitionEnd : Date := ⟨2023, 12, 31⟩

/-- Art. 8(2)(a) to (c): the maximum transitional repayment period by determination date
    (20, 15, 10 working days), seven afterwards. -/
def transitionalMax (det : Date) : Nat :=
  if det ≤ ⟨2018, 12, 31⟩ then 20
  else if det ≤ ⟨2020, 12, 31⟩ then 15
  else if det ≤ transitionEnd then 10
  else 7

/-- Art. 8(1), (2): the repayment period in working days. -/
def repaymentPeriod (r : Regime) (o : Options) (det : Date) : Nat :=
  match r with
  | .original => if o.transitionalRepayment then transitionalMax det else 7
  | .cmdi => 7

/-- Art. 8(1): the last day (day number) for making the repayable amount available. -/
def repaymentDeadline (hol : List Date) (r : Regime) (o : Options) (det : Date) : Nat :=
  addWorkingDays hol det.toDays (repaymentPeriod r o det)

/-- Art. 8(1), (2): the period is never shorter than seven working days, never longer than 20. -/
theorem repaymentPeriod_bounds (r : Regime) (o : Options) (det : Date) :
    7 ≤ repaymentPeriod r o det ∧ repaymentPeriod r o det ≤ 20 := by
  cases r <;> simp only [repaymentPeriod, transitionalMax] <;> (repeat' split) <;> omega

/-- Art. 8(2): the transitional periods are spent: for a determination after 31 December 2023 the
    period is seven working days. -/
theorem repaymentPeriod_after_transition (r : Regime) (o : Options) (det : Date)
    (h : transitionEnd < det) : repaymentPeriod r o det = 7 := by
  have h0 : transitionEnd.toDays < det.toDays := h
  have a : ¬ det ≤ ⟨2018, 12, 31⟩ := fun hc => by
    have : det.toDays ≤ Date.toDays ⟨2018, 12, 31⟩ := hc
    have : Date.toDays ⟨2018, 12, 31⟩ ≤ transitionEnd.toDays := by decide
    omega
  have b : ¬ det ≤ ⟨2020, 12, 31⟩ := fun hc => by
    have : det.toDays ≤ Date.toDays ⟨2020, 12, 31⟩ := hc
    have : Date.toDays ⟨2020, 12, 31⟩ ≤ transitionEnd.toDays := by decide
    omega
  have c : ¬ det ≤ transitionEnd := fun hc => by
    have : det.toDays ≤ transitionEnd.toDays := hc
    omega
  cases r with
  | cmdi => rfl
  | original =>
    simp only [repaymentPeriod, transitionalMax, a, b, c, ↓reduceIte]
    split <;> rfl

/-- Art. 8(1): the deadline is at least seven calendar days after the determination. -/
theorem det_add_seven_le_deadline (hol : List Date) (r : Regime) (o : Options) (det : Date) :
    det.toDays + 7 ≤ repaymentDeadline hol r o det := by
  have h1 := le_addWorkingDays hol det.toDays (repaymentPeriod r o det)
  have h2 := (repaymentPeriod_bounds r o det).1
  unfold repaymentDeadline
  omega

/-- Art. 8(1): the deadline falls on a working day. -/
theorem repaymentDeadline_isWorking (hol : List Date) (r : Regime) (o : Options) (det : Date) :
    isWorkingDay hol (repaymentDeadline hol r o det) = true := by
  have h := (repaymentPeriod_bounds r o det).1
  unfold repaymentDeadline
  obtain ⟨k, hk⟩ : ∃ k, repaymentPeriod r o det = k + 1 := ⟨repaymentPeriod r o det - 1, by omega⟩
  rw [hk]
  exact addWorkingDays_isWorking hol _ k

/-- Art. 8(1), (2): the deadline never ends later than 20 working days after the determination. -/
theorem repaymentDeadline_le_twenty (hol : List Date) (r : Regime) (o : Options) (det : Date) :
    repaymentDeadline hol r o det ≤ addWorkingDays hol det.toDays 20 :=
  addWorkingDays_mono hol _ (repaymentPeriod_bounds r o det).2

/-- Arts. 3(2) and 8(1): once the authority is satisfied, depositors are repaid within twelve
    working days (five for the determination, seven for the repayment). -/
theorem repaid_within_twelve (hol : List Date) (r : Regime) (o : Options) (satisfied det : Date)
    (hdet : det.toDays ≤ determinationDeadline hol satisfied) (hp : repaymentPeriod r o det = 7) :
    repaymentDeadline hol r o det ≤ addWorkingDays hol satisfied.toDays 12 := by
  unfold repaymentDeadline
  rw [hp, show 12 = 5 + 7 from rfl, addWorkingDays_add]
  exact addWorkingDays_mono_start hol hdet 7

/-- Art. 8(3) (original text): deposits of Art. 7(3) may be repaid within three months of the
    determination. -/
def clientMoneyDeadline (det : Date) : Date := det.addMonths 3

/-- Art. 8(3) as replaced by Directive 2026/804: at most 20 working days from receipt of the
    complete information or documentation. -/
def cmdiLongerDeadline (hol : List Date) (completeInfo : Date) : Nat :=
  addWorkingDays hol completeInfo.toDays 20

/-- Art. 8(4) (spent): during the transition, access to an appropriate amount within five
    working days of a request. -/
def costOfLivingDeadline (hol : List Date) (request : Date) : Nat :=
  addWorkingDays hol request.toDays 5

/-- Art. 8(9): no repayment of a deposit without transaction for 24 months whose value is lower
    than the administrative cost of repaying it. -/
def repaymentDue (dormant24Months : Bool) (value adminCost : Nat) : Bool :=
  !(dormant24Months && decide (value < adminCost))

/-- Art. 8(5): grounds on which repayment may be deferred. -/
inductive DeferralGround where
  /-- Art. 8(5)(a): uncertain entitlement or legal dispute. -/
  | uncertainEntitlement
  /-- Art. 8(5)(b): restrictive measures. -/
  | restrictiveMeasures
  /-- Art. 8(5)(c): no transaction within 24 months. -/
  | dormant
  /-- Art. 8(5)(d): part of a temporary high balance. -/
  | temporaryHighBalance
  /-- Art. 8(5)(e): paid out by the host DGS under Art. 14(2). -/
  | hostPayout
  deriving DecidableEq, Repr

/-! ## Financing, Arts. 10 to 13 -/

/-- Art. 10(2): the target level, 0.8 % (80 basis points) of covered deposits. -/
def targetBp : Nat := 80

/-- Art. 10(6): the floor of a reduced target level, 0.5 %. -/
def reducedFloorBp : Nat := 50

/-- Art. 10(6): a request for a reduced target level. -/
structure ReducedTarget where
  /-- The proposed level, in basis points. -/
  bp : Nat
  /-- Approval of the Commission. -/
  commissionApproved : Bool
  /-- Art. 10(6)(a): use of the means other than under Art. 11(2) and (6) is unlikely. -/
  unlikelyUse : Bool
  /-- Art. 10(6)(b): highly concentrated banking sector likely subject to resolution. -/
  concentrated : Bool
  deriving DecidableEq, Repr

/-- Art. 10(6): the reduced target level is lawful. -/
def ReducedTarget.allowed (t : ReducedTarget) : Bool :=
  t.commissionApproved && t.unlikelyUse && t.concentrated && decide (reducedFloorBp ≤ t.bp) &&
    decide (t.bp ≤ targetBp)

/-- Art. 10(2), (6): the applicable target level in basis points. -/
def applicableTargetBp : Option ReducedTarget → Nat
  | some t => if t.allowed then t.bp else targetBp
  | none => targetBp

/-- Art. 10(6): the applicable target level is between 0.5 % and 0.8 %. -/
theorem applicableTarget_bounds (t : Option ReducedTarget) :
    reducedFloorBp ≤ applicableTargetBp t ∧ applicableTargetBp t ≤ targetBp := by
  cases t with
  | none => decide
  | some t =>
    simp only [applicableTargetBp]
    split
    · rename_i h
      simp [ReducedTarget.allowed] at h
      omega
    · decide

/-- Art. 10(2): the available financial means reach `bp` basis points of covered deposits
    (cross-multiplied, no rounding). -/
def targetReached (afm covered bp : Nat) : Bool := decide (bp * covered ≤ afm * 10000)

/-- Art. 10(2): more means never lose the target. -/
theorem targetReached_mono {a b : Nat} (covered bp : Nat) (h : a ≤ b)
    (ha : targetReached a covered bp = true) : targetReached b covered bp = true := by
  simp only [targetReached, decide_eq_true_eq] at ha ⊢
  exact Nat.le_trans ha (Nat.mul_le_mul_right 10000 h)

/-- Art. 10(2), (6): whatever reduced target is authorised, a DGS holding 0.8 % reaches it, and
    one holding less than 0.5 % reaches none. -/
theorem target_floor (afm covered : Nat) (t : Option ReducedTarget) :
    (targetReached afm covered targetBp = true → targetReached afm covered (applicableTargetBp t)
      = true) ∧
    (afm * 10000 < reducedFloorBp * covered →
      targetReached afm covered (applicableTargetBp t) = false) := by
  have hb := applicableTarget_bounds t
  refine ⟨fun h => ?_, fun h => ?_⟩
  · simp only [targetReached, decide_eq_true_eq] at h ⊢
    have := Nat.mul_le_mul_right covered hb.2
    omega
  · simp only [targetReached, decide_eq_false_iff_not, Nat.not_le]
    have := Nat.mul_le_mul_right covered hb.1
    omega

/-- Art. 10(2), fifth subparagraph: the extension of the initial period is available if cumulative
    disbursements exceed 0.8 % of covered deposits. -/
def extensionAvailable (disbursed covered : Nat) : Bool := decide (targetBp * covered < disbursed * 10000)

/-- Art. 10(2): the date by which the target level must be reached: 3 July 2024, extended by at
    most four years. -/
def targetDeadline (disbursed covered extensionYears : Nat) : Date :=
  ⟨2024 + (if extensionAvailable disbursed covered then min extensionYears 4 else 0), 7, 3⟩

/-- Art. 10(2): the target level is due by 3 July 2028 at the latest. -/
theorem targetDeadline_le (d c e : Nat) : targetDeadline d c e ≤ ⟨2028, 7, 3⟩ := by
  unfold targetDeadline
  generalize hk : (if extensionAvailable d c = true then min e 4 else 0) = k
  have h4 : k ≤ 4 := by rw [← hk]; split <;> omega
  have : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 := by omega
  rcases this with rfl | rfl | rfl | rfl | rfl <;> decide

/-- Art. 10(2), third subparagraph: after first reaching the target, means below two thirds of it
    require contributions restoring it within six years. -/
def belowTwoThirds (afm covered bp : Nat) : Bool := decide (3 * afm * 10000 < 2 * bp * covered)

/-- Art. 10(2), third subparagraph: shortfall to the target level, in cents (rounded up). -/
def shortfall (afm covered bp : Nat) : Nat := (bp * covered + 9999) / 10000 - afm

/-- Art. 10(2), third subparagraph (assumption: equal yearly instalments): the minimum regular
    yearly contribution restoring the target within six years. -/
def sixYearContribution (afm covered bp : Nat) : Nat := (shortfall afm covered bp + 5) / 6

/-- Art. 10(2): six such contributions cover the shortfall. -/
theorem sixYearContribution_enough (afm covered bp : Nat) :
    shortfall afm covered bp ≤ 6 * sixYearContribution afm covered bp := by
  unfold sixYearContribution
  omega

/-- Art. 10(3): payment commitments are at most 30 % of the available financial means. -/
def paymentCommitmentsOk (commitments afm : Nat) : Bool := decide (commitments * 100 ≤ 30 * afm)

/-- Art. 10(8): extraordinary contributions at most 0.5 % of covered deposits per calendar year,
    unless exceptional circumstances and consent of the competent authority. -/
def extraordinaryOk (amount covered : Nat) (exceptionalWithConsent : Bool) : Bool :=
  exceptionalWithConsent || decide (amount * 10000 ≤ 50 * covered)

/-- Art. 11(5): after alternative measures, members must replenish the DGS. -/
def mustReplenish (afm covered bp : Nat) (reimbursementNeeded : Bool) : Bool :=
  (reimbursementNeeded && belowTwoThirds afm covered bp) || decide (afm * 10000 * 4 < bp * covered)

/-- Art. 12(1)(f), (2)(a): a loan between DGSs is at most 0.5 % of the borrower's covered
    deposits and is repaid within five years (in months). -/
def loanAllowed (amount borrowerCovered termMonths : Nat) : Bool :=
  decide (amount * 10000 ≤ 50 * borrowerCovered) && decide (termMonths ≤ 60)

/-- Art. 13(1) (assumption: proportional): a member's contribution based on its covered deposits
    and its risk weight in percent from the approved method (Art. 13(2)), at the scheme's base
    rate in basis points. -/
def contribution (covered baseBp riskWeightPct : Nat) : Nat :=
  covered * baseBp * riskWeightPct / 1000000

/-- Art. 13(1): a riskier member never pays less. -/
theorem contribution_mono_risk (covered baseBp : Nat) {a b : Nat} (h : a ≤ b) :
    contribution covered baseBp a ≤ contribution covered baseBp b :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-! ## Cooperation, Arts. 4(5) and 14 -/

/-- Art. 14(2): who repays depositors and who funds the payout. -/
inductive Payer where
  /-- The home DGS pays directly. -/
  | home
  /-- The host DGS pays on behalf of, and with funds from, the home DGS. -/
  | hostOnBehalfOfHome
  deriving DecidableEq, Repr

/-- Art. 14(1), (2): depositors at a branch in another Member State are repaid by the host DGS
    on behalf of the home DGS. -/
def payer (branchInHostMemberState : Bool) : Payer :=
  if branchInHostMemberState then .hostOnBehalfOfHome else .home

/-- Art. 14(3), first subparagraph: contributions transferred to the new DGS: those of the last
    12 months, minus extraordinary ones, nothing after an exclusion under Art. 4(5). -/
def transferredContributions (last12Months extraordinary : Nat) (excludedArt4_5 : Bool) : Nat :=
  if excludedArt4_5 then 0 else last12Months - extraordinary

/-- Art. 14(3), second subparagraph: partial transfer, in proportion to covered deposits
    transferred (rounded down). -/
def partialTransfer (last12Months extraordinary coveredTransferred coveredTotal : Nat) : Nat :=
  (last12Months - extraordinary) * coveredTransferred / coveredTotal

/-- Art. 14(3): a partial transfer never exceeds a full one. -/
theorem partialTransfer_le (c e t tot : Nat) (h : t ≤ tot) :
    partialTransfer c e t tot ≤ transferredContributions c e false := by
  simp only [partialTransfer, transferredContributions, Bool.false_eq_true, ite_false]
  exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm tot]; exact Nat.mul_le_mul_left _ h)

/-- Art. 14(4): six months' notice of a transfer to another DGS. -/
def transferNoticeOk (notice transfer : Date) : Bool := decide (notice.addMonths 6 ≤ transfer)

/-- Art. 4(5): not less than one month's notice of an exclusion from the DGS. -/
def exclusionNoticeOk (notice exclusion : Date) : Bool := decide (notice.addMonths 1 ≤ exclusion)

/-- Art. 4(5): deposits made before expiry of the notice (at least one month) remain fully
    covered. -/
def coveredAfterExclusion (noticeExpiry deposited : Date) : Bool := decide (deposited < noticeExpiry)

/-! ## Depositor information, Art. 16 and Annex I -/

/-- Art. 16(6): merger notice at least one month before legal effect, unless the competent
    authority allows a shorter deadline. -/
def mergerNoticeOk (notice effect : Date) (shorterAllowed : Bool) : Bool :=
  shorterAllowed || decide (notice.addMonths 1 ≤ effect)

/-- Art. 16(6): eligible deposits withdrawable without penalty: the part above the coverage
    level. -/
def penaltyFreeWithdrawal (eligibleWithInterest : Nat) : Nat := eligibleWithInterest - coverageLevel

/-- Art. 16(6): the withdrawal window ends three months after the notification. -/
def withdrawalWindowEnd (notification : Date) : Date := notification.addMonths 3

/-- Art. 16(7): depositors are told within one month of a withdrawal or exclusion from a DGS. -/
def leavingInformationDeadline (event : Date) : Date := event.addMonths 1

/-- Art. 16(1) to (3), (5): information duties of a credit institution. -/
structure InformationPractice where
  /-- Art. 16(2): Annex I sheet given before the contract, receipt acknowledged. -/
  precontractualSheetAcknowledged : Bool
  /-- Art. 16(3): eligibility confirmed on statements with a reference to the sheet. -/
  statementConfirmation : Bool
  /-- Art. 16(3): the sheet provided at least annually. -/
  annualSheet : Bool
  /-- Art. 16(5): advertising refers to unlimited coverage. -/
  advertisesUnlimitedCoverage : Bool
  deriving DecidableEq, Repr

/-- Art. 16(1) to (3), (5): the information practice complies. -/
def InformationPractice.compliant (p : InformationPractice) : Bool :=
  p.precontractualSheetAcknowledged && p.statementConfirmation && p.annualSheet &&
    !p.advertisesUnlimitedCoverage

/-- Annex I: the figures of the depositor information sheet. -/
structure InfoSheet where
  /-- Coverage per depositor per credit institution, in cents. -/
  coverage : Nat
  /-- Repayment period in working days. -/
  repaymentWorkingDays : Nat
  deriving DecidableEq, Repr

/-- Annex I: EUR 100 000 per depositor per credit institution, seven working days (from
    31 December 2023). -/
def annexISheet : InfoSheet := ⟨coverageLevel, 7⟩

/-- Annex I and Art. 8(1): the sheet's figures match Arts. 6(1) and 8(1) after the transition. -/
theorem annexI_consistent (o : Options) (det : Date) (h : transitionEnd < det) :
    annexISheet.coverage = coverageLevel ∧
      annexISheet.repaymentWorkingDays = repaymentPeriod .original o det := by
  rw [repaymentPeriod_after_transition .original o det h]
  exact ⟨rfl, rfl⟩

/-- Art. 23 of 32014L0049: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art23Addressees : List String := ["Member States"]

end EuLaw.Banking.DepositGuarantee

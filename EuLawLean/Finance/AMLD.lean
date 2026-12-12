import EuLawLean.Time.Calendar

/-!
# Directive (EU) 2015/849 (fourth Anti-Money Laundering Directive, AMLD4), as amended

Source: OJ L 141, 5.6.2015, p. 73,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32015L0849>. Text checked against
the latest consolidated version 02015L0849-20241230 (CELLAR, retrieved 10 December 2026), which
incorporates:

* M1 Directive (EU) 2018/843 (AMLD5), transposition by 10 January 2020;
* M2 Directive (EU) 2019/2177 (ESA review: EBA takes over the guidelines from 1 January 2020);
* M3 Regulation (EU) 2023/1113 (transfer of funds recast): crypto-asset service providers become
  financial institutions (Art. 3(2)(g)), Art. 2(1)(3)(g) and (h) (virtual currency exchange and
  custodian wallet providers) deleted, new Arts. 19a, 19b, 24a, applicable from 30 December 2024
  (Art. 67(3));
* M4 Directive (EU) 2024/1640 (AMLD6), Art. 74: Art. 30(5) and Art. 31(4) rewritten to give access
  to beneficial ownership information to persons with a legitimate interest (transposition by
  10 July 2025, AMLD6 Art. 78(1)), following the judgment of the Court of Justice of
  22 November 2022, WM and Sovim, C-37/20 and C-601/20, EU:C:2022:912, which declared invalid the
  AMLD5 rule giving access to "any member of the general public".

## Status on 10 December 2026: in force, repeal scheduled

* AMLD6 (Directive (EU) 2024/1640) Art. 77: "Directive (EU) 2015/849 is repealed with effect from
  10 July 2027". References are read as references to AMLD6 and to Regulation (EU) 2024/1624
  (AMLR) under the correlation tables. All of AMLD4 is repealed on that single date; no article is
  repealed earlier (the earlier change is the AMLD6 Art. 74 amendment, not a repeal).
* AMLD6 Art. 78(1): transposition by 10 July 2027; Art. 74 by 10 July 2025; Arts. 11, 12, 13 and 15
  (beneficial ownership registers) by 10 July 2026; Art. 18 (single access point for real estate
  information) by 10 July 2029. AMLD6 and AMLR entered into force on 9 July 2024 (twentieth day
  after publication on 19 June 2024).
* AMLR Art. 90: applies from 10 July 2027, except for football agents and professional football
  clubs (Art. 3(3)(n) and (o)), to which it applies from 10 July 2029. Those entities are not
  obliged entities under AMLD4 Art. 2(1), so there is a Union-level gap for them from 10 July 2027
  to 9 July 2029 (`football_gap`), unless a Member State extended the national regime under
  AMLD4 Art. 4.

## Modelled provisions

* Art. 2(1): obliged entities, with the EUR 10 000 thresholds (goods traders paid in cash, art
  traders, free ports, monthly rent for letting agents) and the AMLD5 and crypto versions by date;
  Art. 2(2): no exemption for casinos; Art. 2(3) to (6): occasional financial activity exemption
  (at most EUR 1 000 per transaction, at most 5 % of turnover, never money remittance).
* Art. 3(6): beneficial owner of a corporate entity (25 % plus one share, ownership interest of
  more than 25 %, aggregated indirect holdings, national lower threshold, senior managing official
  fallback) and of a trust (all listed roles).
* Art. 3(9) to (11), Arts. 20 to 23: politically exposed persons, family members and close
  associates; at least 12 months after leaving office.
* Art. 11: when customer due diligence (CDD) is required: business relationship, occasional
  transaction of EUR 15 000 or more, transfer of funds exceeding EUR 1 000, cash goods trade of
  EUR 10 000 or more, gambling EUR 2 000 or more, linked operations aggregated, suspicion
  regardless of any threshold, doubts on identification data.
* Art. 12: electronic money derogation (EUR 150 stored and monthly, EUR 50 cash redemption and
  remote payment), Art. 12(3) third-country anonymous prepaid cards from 10 July 2020.
* Art. 14: timing of verification and the consequences of failing CDD.
* Arts. 18 to 24 and 26(2): enhanced due diligence triggers, the six measures for high-risk third
  countries (Art. 18a(1)), shell banks, reliance on third parties.
* Art. 9 and Art. 64(5): adoption of the high-risk third country list and the objection period.
* Art. 30(5) and (9) as amended by AMLD6 Art. 74: who may access the beneficial ownership
  register, and which data a person with a legitimate interest sees at least.
* Art. 30(10), Art. 40, Art. 60(3): retention periods (5 years, extendable by at most 5 more;
  register data 5 to 10 years after striking off; publication of sanctions 5 years).
* Arts. 58 and 59: scope of the minimum sanctioning regime and the minimum maxima of pecuniary
  sanctions.
* Art. 67 and AMLD6/AMLR dates; comparison with the AMLR CDD thresholds (AMLR Art. 19: EUR 10 000
  for occasional transactions, transfers of funds of at least EUR 1 000) and the AMLR Art. 80 cash
  payment limit of EUR 10 000.

Amounts are natural numbers of euros. Percentages are computed with exact natural number
arithmetic, rounding down (10 % of turnover is `turnover / 10`).

Assumptions:
* Art. 59(2)(e) "at least twice the amount of the benefit ... or at least EUR 1 000 000" and
  Art. 59(3)(a) "at least EUR 5 000 000 or 10 % of the total annual turnover" are read as
  "whichever is higher" (the national maximum must reach both), and Art. 59(3) as cumulative with
  Art. 59(2)(e) ("can also be applied").
* The list of high-risk third countries (Delegated Regulation (EU) 2016/1675, as last amended by
  Delegated Regulations (EU) 2025/1184, 2026/46 adding Russia and 2026/83) changes several times a
  year with the FATF lists; it is an input here, not a fixed list.
* Linked operations are given as the list of their amounts; whether operations "appear to be
  linked" is a question of fact taken as given.
* Ownership is given as the number of shares, votes or units of ownership interest held out of the
  total.

Not modelled: national risk assessments (Arts. 6 to 8), FIUs and cooperation (Arts. 32 to 57b),
data protection (Arts. 41 to 43), suspicious transaction reporting procedure (Arts. 33 to 39), the
Annexes I to III risk factors, the content of the central bank account mechanisms (Art. 32a).
-/

namespace EuLaw.Finance.AMLD

open EuLaw.Time

/-! ## Dates and status -/

/-- Art. 68: entry into force on the twentieth day after publication (OJ L 141, 5.6.2015). -/
def entryIntoForce : Date := ⟨2015, 6, 25⟩
/-- Art. 67(1) (original): transposition by 26 June 2017. -/
def transpositionDeadline : Date := ⟨2017, 6, 26⟩
/-- Directive (EU) 2018/843 (AMLD5) Art. 4(1): transposition by 10 January 2020. -/
def amld5Date : Date := ⟨2020, 1, 10⟩
/-- Art. 67(1) as amended: central registers of Art. 30 (corporate entities) by 10 January 2020. -/
def corporateRegisterDeadline : Date := ⟨2020, 1, 10⟩
/-- Art. 67(1) as amended: central registers of Art. 31 (trusts) by 10 March 2020. -/
def trustRegisterDeadline : Date := ⟨2020, 3, 10⟩
/-- Art. 67(1) as amended: Art. 12(3) (third-country anonymous prepaid cards) applies as of
    10 July 2020. -/
def prepaidCardDate : Date := ⟨2020, 7, 10⟩
/-- Art. 67(1) as amended: centralised automated mechanisms (Art. 32a) by 10 September 2020. -/
def bankAccountMechanismDeadline : Date := ⟨2020, 9, 10⟩
/-- Art. 67(1) as amended: interconnection of the registers by 10 March 2021. -/
def interconnectionDeadline : Date := ⟨2021, 3, 10⟩
/-- Art. 67(3) (inserted by Regulation (EU) 2023/1113): crypto-asset rules apply from
    30 December 2024. -/
def cryptoDate : Date := ⟨2024, 12, 30⟩
/-- AMLD6 Art. 77: repeal of Directive (EU) 2015/849 with effect from 10 July 2027. -/
def repealDate : Date := ⟨2027, 7, 10⟩
/-- AMLR Art. 90: general date of application, 10 July 2027. -/
def amlrApplication : Date := ⟨2027, 7, 10⟩
/-- AMLR Art. 90: application to football agents and professional football clubs, 10 July 2029. -/
def amlrFootballApplication : Date := ⟨2029, 7, 10⟩

/-- The Directive is in force on day `d`: from its entry into force until the day before the
    repeal. -/
def inForce (d : Date) : Bool := decide (entryIntoForce ≤ d) && decide (d < repealDate)

/-- On 10 December 2026, the Directive is in force. -/
theorem inForce_10_december_2026 : inForce ⟨2026, 12, 10⟩ = true := by decide

/-- 9 July 2027 is the last day of AMLD4. -/
theorem inForce_last_day : inForce ⟨2027, 7, 9⟩ = true ∧ inForce ⟨2027, 7, 10⟩ = false := by
  decide

/-- From the repeal date, the Directive is no longer in force. -/
theorem not_inForce_of_repeal {d : Date} (h : repealDate ≤ d) : inForce d = false := by
  have : ¬ d < repealDate := Nat.not_lt.mpr h
  simp [inForce, this]

/-- The repeal and the general application of the AMLR coincide: no gap for ordinary obliged
    entities. -/
theorem repeal_eq_amlrApplication : repealDate = amlrApplication := rfl

/-- AMLD6 Art. 78(1): transposition deadline of an AMLD6 article. -/
def amld6Transposition (article : Nat) : Date :=
  if article = 74 then ⟨2025, 7, 10⟩
  else if article = 11 ∨ article = 12 ∨ article = 13 ∨ article = 15 then ⟨2026, 7, 10⟩
  else if article = 18 then ⟨2029, 7, 10⟩
  else ⟨2027, 7, 10⟩

/-- The beneficial ownership register articles of AMLD6 had to be transposed while AMLD4 is still
    in force. -/
theorem amld6_registers_before_repeal (a : Nat) (h : a = 11 ∨ a = 12 ∨ a = 13 ∨ a = 15) :
    amld6Transposition a < repealDate := by
  rcases h with h | h | h | h <;> subst h <;> decide

/-- The Union AML regime applicable to an entity on day `d`. -/
inductive Regime where
  /-- Before 25 June 2015: Directive 2005/60/EC (not modelled). -/
  | predecessor
  /-- Directive (EU) 2015/849 as amended. -/
  | amld4
  /-- Regulation (EU) 2024/1624 and Directive (EU) 2024/1640. -/
  | amlr
  /-- No Union AML regime for this kind of entity. -/
  | noneApplicable
  deriving DecidableEq, Repr

/-- Regime applicable on day `d`. `footballEntity` marks football agents and professional
    football clubs (AMLR Art. 3(3)(n), (o)), which are not obliged entities under AMLD4. -/
def regime (d : Date) (footballEntity : Bool) : Regime :=
  if d < entryIntoForce then .predecessor
  else if d < repealDate then (if footballEntity then .noneApplicable else .amld4)
  else if footballEntity && decide (d < amlrFootballApplication) then .noneApplicable
  else .amlr

/-- Football agents and clubs: no Union AML regime from 10 July 2027 to 9 July 2029, because
    AMLD4 is repealed and AMLR Art. 90 postpones its application to them. -/
theorem football_gap : regime ⟨2028, 1, 1⟩ true = .noneApplicable ∧
    regime ⟨2028, 1, 1⟩ false = .amlr ∧ regime ⟨2029, 7, 10⟩ true = .amlr := by decide

/-! ## Art. 2: obliged entities -/

/-- Activities relevant to Art. 2(1). -/
inductive Activity where
  /-- Art. 2(1)(1). -/
  | creditInstitution
  /-- Art. 2(1)(2), Art. 3(2)(a) to (f). -/
  | financialInstitution
  /-- Art. 3(2)(g), from 30 December 2024. -/
  | cryptoAssetServiceProvider
  /-- Former Art. 2(1)(3)(g) and (h) (AMLD5): virtual currency exchange and custodian wallet
      providers, from 10 January 2020 until 29 December 2024 (deleted by Regulation 2023/1113,
      now covered as crypto-asset service providers). -/
  | virtualCurrencyProvider
  /-- Art. 2(1)(3)(a): auditors, external accountants, tax advisors (and, since AMLD5, persons
      providing material aid or advice on tax matters). -/
  | auditorAccountantTaxAdvisor
  /-- Art. 2(1)(3)(b): notaries and independent legal professionals; `listedTransaction` is
      whether they take part in a transaction listed in points (i) to (v). -/
  | legalProfessional (listedTransaction : Bool)
  /-- Art. 2(1)(3)(c): trust or company service providers. -/
  | trustOrCompanyServiceProvider
  /-- Art. 2(1)(3)(d): estate agents for sales. -/
  | estateAgentSale
  /-- Art. 2(1)(3)(d) (AMLD5): estate agents as letting intermediaries, monthly rent. -/
  | estateAgentLetting (monthlyRent : Nat)
  /-- Art. 2(1)(3)(e): persons trading in goods, cash paid or received (linked operations
      aggregated). -/
  | goodsTrader (cash : Nat)
  /-- Art. 2(1)(3)(f): providers of gambling services. -/
  | gambling
  /-- Art. 2(1)(3)(i) (AMLD5): trade in works of art, value of the (linked) transactions. -/
  | artTrader (value : Nat)
  /-- Art. 2(1)(3)(j) (AMLD5): works of art stored or traded in free ports. -/
  | freePortArt (value : Nat)
  /-- Football agents and clubs (obliged only under AMLR from 10 July 2029). -/
  | football
  /-- Any other activity (subject to a national extension under Art. 4). -/
  | other
  deriving DecidableEq, Repr

/-- The EUR 10 000 threshold of Art. 2(1)(3)(d), (e), (i), (j). -/
def tenThousand : Nat := 10000

/-- Art. 2(1): is a person carrying on activity `a` an obliged entity on day `d`
    (AMLD5 additions from 10 January 2020, crypto changes from 30 December 2024)? -/
def isObliged (d : Date) : Activity → Bool
  | .creditInstitution | .financialInstitution | .auditorAccountantTaxAdvisor
  | .trustOrCompanyServiceProvider | .estateAgentSale | .gambling => true
  | .cryptoAssetServiceProvider => decide (cryptoDate ≤ d)
  | .virtualCurrencyProvider => decide (amld5Date ≤ d) && decide (d < cryptoDate)
  | .legalProfessional t => t
  | .estateAgentLetting r => decide (amld5Date ≤ d) && decide (tenThousand ≤ r)
  | .goodsTrader c => decide (tenThousand ≤ c)
  | .artTrader v | .freePortArt v => decide (amld5Date ≤ d) && decide (tenThousand ≤ v)
  | .football | .other => false

/-- A goods trader paid EUR 9 999 in cash is outside the Directive; at EUR 10 000 it is inside. -/
theorem goodsTrader_threshold (d : Date) :
    isObliged d (.goodsTrader 9999) = false ∧ isObliged d (.goodsTrader 10000) = true := by
  simp [isObliged, tenThousand]

/-- Obligation of goods traders is monotone in the cash amount. -/
theorem goodsTrader_mono (d : Date) {a b : Nat} (h : a ≤ b)
    (ha : isObliged d (.goodsTrader a) = true) : isObliged d (.goodsTrader b) = true := by
  simp only [isObliged, decide_eq_true_eq] at ha ⊢; omega

/-- Lawyers and notaries are obliged entities only when they take part in a listed
    transaction. -/
theorem legalProfessional_iff (d : Date) (t : Bool) :
    isObliged d (.legalProfessional t) = t := rfl

/-- Art. 2(2): a Member State may exempt gambling providers on proven low risk, but never
    casinos. -/
def gamblingExemptionPossible (isCasino provenLowRisk : Bool) : Bool := !isCasino && provenLowRisk

/-- Casinos can never be exempted. -/
theorem casino_never_exempt (r : Bool) : gamblingExemptionPossible true r = false := rfl

/-- Art. 2(3) to (6): an activity carried on on an occasional or very limited basis. -/
structure AncillaryActivity where
  /-- Turnover of the financial activity. -/
  financialTurnover : Nat
  /-- Total turnover of the person. -/
  totalTurnover : Nat
  /-- National turnover threshold for the financial activity (Art. 2(4)). -/
  nationalTurnoverCap : Nat
  /-- National maximum per customer and per (linked) transaction (Art. 2(5)). -/
  maxPerTransaction : Nat
  /-- Art. 2(3)(d): ancillary and directly related to the main activity. -/
  ancillaryAndRelated : Bool
  /-- Art. 2(3)(e): the main activity is one in points (a) to (d) or (f) of Art. 2(1)(3). -/
  mainActivityObliged : Bool
  /-- Art. 2(3)(f): offered only to customers of the main activity. -/
  onlyOwnCustomers : Bool
  /-- Art. 2(3), last subparagraph: money remittance. -/
  moneyRemittance : Bool
  deriving DecidableEq, Repr

/-- Art. 2(3) to (6): the Member State may exclude the person from the scope. -/
def ancillaryExemptionPermitted (a : AncillaryActivity) : Bool :=
  !a.moneyRemittance && decide (a.financialTurnover ≤ a.nationalTurnoverCap) &&
  decide (a.maxPerTransaction ≤ 1000) &&
  decide (100 * a.financialTurnover ≤ 5 * a.totalTurnover) &&
  a.ancillaryAndRelated && !a.mainActivityObliged && a.onlyOwnCustomers

/-- Money remitters can never benefit from the Art. 2(3) exemption. -/
theorem moneyRemittance_never_exempt (a : AncillaryActivity) (h : a.moneyRemittance = true) :
    ancillaryExemptionPermitted a = false := by
  simp [ancillaryExemptionPermitted, h]

/-- An exempted financial activity is at most 5 % of turnover, hence never the main activity
    (Art. 2(3)(c) and (6)) when the person has some turnover. -/
theorem ancillary_minor (a : AncillaryActivity) (h : ancillaryExemptionPermitted a = true)
    (hp : 0 < a.totalTurnover) : a.financialTurnover < a.totalTurnover := by
  simp [ancillaryExemptionPermitted] at h; omega

/-- The national per-transaction maximum never exceeds EUR 1 000 in an exemption. -/
theorem ancillary_cap (a : AncillaryActivity) (h : ancillaryExemptionPermitted a = true) :
    a.maxPerTransaction ≤ 1000 := by
  simp [ancillaryExemptionPermitted] at h; omega

/-! ## Art. 11: when customer due diligence is required -/

/-- An occasional transaction, given with the amounts of the operations that appear to be
    linked. -/
inductive Occasional where
  /-- Art. 11(b)(i): any occasional transaction. -/
  | general (linked : List Nat)
  /-- Art. 11(b)(ii): a transfer of funds within Regulation (EU) 2015/847 (now 2023/1113). -/
  | transferOfFunds (amount : Nat)
  /-- Art. 11(c): occasional cash transaction of a person trading in goods. -/
  | goodsCash (linked : List Nat)
  /-- Art. 11(d): gambling (collection of winnings, wagering of a stake, or both). -/
  | gambling (linked : List Nat)
  deriving DecidableEq, Repr

/-- Art. 11(b)(i): EUR 15 000 or more. -/
def occasionalThreshold : Nat := 15000
/-- Art. 11(b)(ii): transfers of funds exceeding EUR 1 000. -/
def transferThreshold : Nat := 1000
/-- Art. 11(c): EUR 10 000 or more in cash. -/
def goodsCashThreshold : Nat := 10000
/-- Art. 11(d): EUR 2 000 or more. -/
def gamblingThreshold : Nat := 2000

/-- Does the occasional transaction reach its Art. 11 threshold? -/
def occasionalTriggers : Occasional → Bool
  | .general l => decide (occasionalThreshold ≤ l.sum)
  | .transferOfFunds a => decide (transferThreshold < a)
  | .goodsCash l => decide (goodsCashThreshold ≤ l.sum)
  | .gambling l => decide (gamblingThreshold ≤ l.sum)

/-- The circumstances of Art. 11. -/
structure Situation where
  /-- Art. 11(a): establishing a business relationship. -/
  newRelationship : Bool := false
  /-- Art. 11(b) to (d): the occasional transaction, if any. -/
  occasional : Option Occasional := none
  /-- Art. 11(e): suspicion of money laundering or terrorist financing. -/
  suspicion : Bool := false
  /-- Art. 11(f): doubts about previously obtained identification data. -/
  doubtsOnIdentification : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11: customer due diligence measures are required. -/
def cddRequired (s : Situation) : Bool :=
  s.newRelationship || s.suspicion || s.doubtsOnIdentification ||
  (match s.occasional with
   | some o => occasionalTriggers o
   | none => false)

/-- Art. 11(e): suspicion triggers CDD "regardless of any derogation, exemption or threshold". -/
theorem cdd_of_suspicion (s : Situation) (h : s.suspicion = true) : cddRequired s = true := by
  simp [cddRequired, h]

/-- Art. 11(a): every new business relationship triggers CDD, whatever the amount. -/
theorem cdd_of_relationship (s : Situation) (h : s.newRelationship = true) :
    cddRequired s = true := by
  simp [cddRequired, h]

/-- Splitting a transaction into linked operations does not avoid CDD: the threshold is applied
    to the aggregate. -/
theorem linked_split (a b : Nat) :
    occasionalTriggers (.general [a, b]) = occasionalTriggers (.general [a + b]) := by
  simp only [occasionalTriggers, List.sum_cons, List.sum_nil, Nat.add_zero]; rfl

/-- Adding further linked operations never removes the obligation. -/
theorem general_mono (l l' : List Nat) (h : occasionalTriggers (.general l) = true) :
    occasionalTriggers (.general (l ++ l')) = true := by
  simp only [occasionalTriggers, List.sum_append, decide_eq_true_eq] at h ⊢; omega

/-- Thresholds at the boundary: EUR 15 000 triggers, EUR 14 999 does not; a transfer of exactly
    EUR 1 000 does not trigger, EUR 1 001 does ("exceeding"). -/
theorem thresholds_boundary :
    occasionalTriggers (.general [15000]) = true ∧
    occasionalTriggers (.general [14999]) = false ∧
    occasionalTriggers (.transferOfFunds 1000) = false ∧
    occasionalTriggers (.transferOfFunds 1001) = true ∧
    occasionalTriggers (.goodsCash [10000]) = true ∧
    occasionalTriggers (.gambling [1999]) = false := by decide

/-- The specific thresholds are lower than the general one: a cash goods trade or a gambling
    transaction that triggers the general threshold also triggers its own. -/
theorem specific_thresholds_lower (l : List Nat)
    (h : occasionalTriggers (.general l) = true) :
    occasionalTriggers (.goodsCash l) = true ∧ occasionalTriggers (.gambling l) = true := by
  simp only [occasionalTriggers, decide_eq_true_eq] at h ⊢
  simp only [occasionalThreshold, goodsCashThreshold, gamblingThreshold] at h ⊢
  omega

/-! ## AMLR comparison (from 10 July 2027) -/

/-- AMLR Art. 19(1)(b), (2), (3)(a) and (5): CDD thresholds under Regulation (EU) 2024/1624:
    occasional transactions of at least EUR 10 000; transfers of funds by credit and financial
    institutions of at least EUR 1 000; gambling at least EUR 2 000. (Cash goods traders are
    instead limited by the Art. 80 cash ceiling; the general threshold is used for them here.) -/
def amlrTriggers : Occasional → Bool
  | .general l | .goodsCash l => decide (10000 ≤ l.sum)
  | .transferOfFunds a => decide (1000 ≤ a)
  | .gambling l => decide (2000 ≤ l.sum)

/-- Every AMLD4 trigger is also an AMLR trigger: the Regulation is at least as strict. -/
theorem amld4_trigger_imp_amlr (o : Occasional) (h : occasionalTriggers o = true) :
    amlrTriggers o = true := by
  cases o <;> simp only [occasionalTriggers, amlrTriggers, decide_eq_true_eq] at h ⊢ <;>
    (try simp only [occasionalThreshold, transferThreshold, goodsCashThreshold,
      gamblingThreshold] at h) <;> omega

/-- The converse fails: EUR 12 000 occasional transactions and EUR 1 000 transfers are caught only
    by the AMLR. -/
theorem amlr_stricter :
    amlrTriggers (.general [12000]) = true ∧ occasionalTriggers (.general [12000]) = false ∧
    amlrTriggers (.transferOfFunds 1000) = true ∧
    occasionalTriggers (.transferOfFunds 1000) = false := by decide

/-- AMLR Art. 80(1) to (3): cash payments for goods or services are allowed only up to
    EUR 10 000, or up to a lower national limit. -/
def amlrCashPaymentAllowed (amount : Nat) (nationalLimit : Option Nat) : Bool :=
  decide (amount ≤ min 10000 (nationalLimit.getD 10000))

/-- A national limit can only lower the Union cash ceiling. -/
theorem amlrCash_le_union (a : Nat) (n : Option Nat) (h : amlrCashPaymentAllowed a n = true) :
    a ≤ 10000 := by
  simp [amlrCashPaymentAllowed] at h; omega

/-! ## Art. 12: electronic money -/

/-- An electronic money product. -/
structure EMoneyProduct where
  /-- Whether the instrument is reloadable. -/
  reloadable : Bool
  /-- Maximum monthly payment transactions (for a reloadable instrument). -/
  monthlyLimit : Nat
  /-- Usable only in the Member State concerned. -/
  domesticOnly : Bool
  /-- Maximum amount stored electronically. -/
  maxStored : Nat
  /-- Art. 12(1)(c): used exclusively to purchase goods or services. -/
  goodsAndServicesOnly : Bool
  /-- Art. 12(1)(d): can be funded with anonymous electronic money. -/
  fundableAnonymously : Bool
  /-- Art. 12(1)(e): sufficient monitoring by the issuer. -/
  issuerMonitors : Bool
  deriving DecidableEq, Repr

/-- A use of the product. -/
inductive EMoneyUse where
  /-- A purchase in person. -/
  | purchase (amount : Nat)
  /-- Redemption in cash or cash withdrawal. -/
  | cashRedemption (amount : Nat)
  /-- A remote payment transaction (Directive (EU) 2015/2366 Art. 4(6)). -/
  | remotePayment (amount : Nat)
  deriving DecidableEq, Repr

/-- Art. 12(1) as amended by AMLD5: the risk-mitigating conditions (EUR 150). -/
def eMoneyConditions (p : EMoneyProduct) : Bool :=
  (!p.reloadable || (decide (p.monthlyLimit ≤ 150) && p.domesticOnly)) &&
  decide (p.maxStored ≤ 150) && p.goodsAndServicesOnly && !p.fundableAnonymously &&
  p.issuerMonitors

/-- Art. 12(1) and (2): obliged entities may skip certain CDD measures (Art. 13(1)(a) to (c) and
    Art. 14) for this use, where the Member State uses the derogation; cash redemption and remote
    payments above EUR 50 are excluded; Art. 11(e) suspicion overrides any derogation. -/
def eMoneyDerogation (memberStateUses : Bool) (p : EMoneyProduct) (u : EMoneyUse)
    (suspicion : Bool) : Bool :=
  memberStateUses && eMoneyConditions p && !suspicion &&
  (match u with
   | .purchase _ => true
   | .cashRedemption a | .remotePayment a => decide (a ≤ 50))

/-- A product storing more than EUR 150 never benefits from the derogation. -/
theorem eMoney_stored_cap (m : Bool) (p : EMoneyProduct) (u : EMoneyUse) (s : Bool)
    (h : 150 < p.maxStored) : eMoneyDerogation m p u s = false := by
  have : ¬ p.maxStored ≤ 150 := by omega
  simp [eMoneyDerogation, eMoneyConditions, this]

/-- Cash redemption above EUR 50 is never covered (Art. 12(2)). -/
theorem eMoney_cash_redemption (m : Bool) (p : EMoneyProduct) (a : Nat) (s : Bool)
    (h : 50 < a) : eMoneyDerogation m p (.cashRedemption a) s = false := by
  have : ¬ a ≤ 50 := by omega
  simp [eMoneyDerogation, this]

/-- Suspicion excludes the derogation (Art. 11(e)). -/
theorem eMoney_suspicion (m : Bool) (p : EMoneyProduct) (u : EMoneyUse) :
    eMoneyDerogation m p u true = false := by
  simp [eMoneyDerogation]

/-- Art. 12(3) (applicable from 10 July 2020): an acquirer may accept a payment with an anonymous
    prepaid card issued in a third country only if the card meets equivalent requirements and the
    Member State has not refused such payments. -/
def acceptThirdCountryPrepaid (d : Date) (equivalent memberStateRefuses : Bool) : Bool :=
  !memberStateRefuses && (decide (d < prepaidCardDate) || equivalent)

/-- From 10 July 2020, non-equivalent anonymous third-country prepaid cards are refused. -/
theorem thirdCountryPrepaid_refused {d : Date} (h : prepaidCardDate ≤ d) (r : Bool) :
    acceptThirdCountryPrepaid d false r = false := by
  have : ¬ d < prepaidCardDate := Nat.not_lt.mpr h
  simp [acceptThirdCountryPrepaid, this]

/-! ## Art. 3(6): beneficial ownership -/

/-- Art. 3(6)(a)(i): a shareholding of 25 % plus one share or an ownership interest of more than
    25 % is an indication of ownership; `held` out of `total` units. -/
def indicatesOwnership (held total : Nat) : Bool := decide (total < 4 * held)

/-- A Member State may decide that a lower percentage `pct` (at most 25) is an indication. -/
def indicatesOwnershipNational (pct held total : Nat) : Bool := decide (pct * total < 100 * held)

/-- With the Union percentage, the national test is the Union test. -/
theorem national_25 (h t : Nat) :
    indicatesOwnershipNational 25 h t = indicatesOwnership h t := by
  simp [indicatesOwnershipNational, indicatesOwnership]; omega

/-- A lower national percentage only widens the set of beneficial owners. -/
theorem lower_threshold_widens {p q h t : Nat} (hpq : p ≤ q)
    (hq : indicatesOwnershipNational q h t = true) : indicatesOwnershipNational p h t = true := by
  simp [indicatesOwnershipNational] at *
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right t hpq) hq

/-- "25 % plus one share": with `4 k` shares, the indication requires at least `k + 1` shares;
    exactly 25 % is not enough. -/
theorem plus_one_share (k held : Nat) :
    indicatesOwnership held (4 * k) = true ↔ k + 1 ≤ held := by
  simp [indicatesOwnership]; omega

/-- At most three natural persons can each hold more than 25 % of the same entity. -/
theorem at_most_three_owners (a b c d t : Nat) (hs : a + b + c + d ≤ t)
    (ha : indicatesOwnership a t = true) (hb : indicatesOwnership b t = true)
    (hc : indicatesOwnership c t = true) : indicatesOwnership d t = false := by
  simp [indicatesOwnership] at *; omega

/-- A holding of a natural person, directly or through a corporate entity under its control. -/
structure Holding where
  /-- The natural person (identifier). -/
  person : Nat
  /-- Units held, directly or by the controlled corporate entity. -/
  units : Nat
  deriving DecidableEq, Repr

/-- Aggregated direct and indirect holding of a person (Art. 3(6)(a)(i): indirect ownership through
    one or several corporate entities under the control of the same natural person). -/
def holdingOf (hs : List Holding) (p : Nat) : Nat :=
  ((hs.filter (fun h => h.person == p)).map Holding.units).sum

/-- Result of the identification of beneficial owners of a corporate entity. -/
inductive BOResult where
  /-- The natural persons identified under Art. 3(6)(a)(i). -/
  | owners (persons : List Nat)
  /-- Art. 3(6)(a)(ii): no one identified, or doubts: the senior managing official(s); records of
      the steps taken must be kept. -/
  | seniorManagingOfficials
  deriving DecidableEq, Repr

/-- Art. 3(6)(a): owners by ownership, plus persons controlling through other means; if none
    (or doubt), the senior managing officials. A listed company subject to equivalent disclosure
    is outside point (i). -/
def identifyBO (hs : List Holding) (total : Nat) (persons controlOtherMeans : List Nat)
    (listedCompany doubt : Bool) : BOResult :=
  if listedCompany then .owners []
  else
    let l := persons.filter (fun p => indicatesOwnership (holdingOf hs p) total) ++
      controlOtherMeans
    if l.isEmpty || doubt then .seniorManagingOfficials else .owners l

/-- Art. 3(6)(b) (AMLD5): for trusts, all of the settlor(s), trustee(s), protector(s),
    beneficiaries (or class of beneficiaries) and any other person with ultimate control are
    beneficial owners, without any percentage. -/
inductive TrustRole where
  | settlor | trustee | protector | beneficiary | otherUltimateControl | other
  deriving DecidableEq, Repr

/-- Art. 3(6)(b): beneficial owner of a trust. -/
def trustBO : TrustRole → Bool
  | .other => false
  | _ => true

/-! ## Politically exposed persons (Art. 3(9) to (11), Arts. 20 to 23) -/

/-- Art. 3(9): public functions. -/
inductive PublicFunction where
  | headOfStateOrGovernment | minister | deputyOrAssistantMinister | parliamentMember
  | partyGoverningBody | highCourtJudge | courtOfAuditorsOrCentralBankBoard
  | ambassadorOrChargeDAffaires | highRankingOfficer | stateOwnedEnterpriseBody
  | internationalOrganisationDirector
  /-- Middle-ranking or more junior officials are never covered. -/
  | middleRankingOfficial
  | other
  deriving DecidableEq, Repr

/-- Art. 3(9): prominent public functions. -/
def isProminent : PublicFunction → Bool
  | .middleRankingOfficial | .other => false
  | _ => true

/-- Relation of a person to a politically exposed person. -/
inductive Relation where
  | self | spouseOrEquivalent | child | spouseOfChild | parent
  /-- Not a family member under Art. 3(10). -/
  | sibling
  /-- Art. 3(11). -/
  | closeAssociate
  | none
  deriving DecidableEq, Repr

/-- Arts. 20 and 23: the PEP measures apply to the PEP, family members (Art. 3(10)) and persons
    known to be close associates (Art. 3(11)). -/
def pepMeasuresApply : Relation → Bool
  | .sibling | .none => false
  | _ => true

/-- Siblings are not family members under the Directive (a Member State may go further,
    Art. 5). -/
theorem sibling_not_covered : pepMeasuresApply .sibling = false := rfl

/-- Art. 22: the minimum period after leaving a prominent public function: 12 months. -/
def pepMinimumEnd (leftOffice : Date) : Date := leftOffice.addMonths 12

/-- Art. 22: on `today`, risk-sensitive measures still apply to a former PEP: during at least
    12 months, and afterwards until the person poses no further PEP-specific risk. -/
def formerPepMeasures (leftOffice today : Date) (stillRisk : Bool) : Bool :=
  decide (today < pepMinimumEnd leftOffice) || stillRisk

/-- Within the 12 months, the measures apply whatever the risk assessment. -/
theorem formerPep_within (l t : Date) (h : t < pepMinimumEnd l) (r : Bool) :
    formerPepMeasures l t r = true := by
  simp [formerPepMeasures, h]

/-! ## Enhanced due diligence (Arts. 18 to 24, 26(2)) -/

/-- Risk context of a business relationship or transaction. -/
structure RiskContext where
  /-- Art. 18a: involves a high-risk third country identified under Art. 9(2). -/
  highRiskThirdCountry : Bool := false
  /-- Art. 18(1), second subparagraph: the only link is that the customer is a branch or
      majority-owned subsidiary of an EU obliged entity in that country, fully complying with
      group-wide policies. -/
  compliantGroupEntity : Bool := false
  /-- Art. 19: cross-border correspondent relationship with a third-country respondent. -/
  thirdCountryCorrespondent : Bool := false
  /-- Art. 19b: crypto correspondent relationship with a respondent outside the Union. -/
  cryptoCorrespondent : Bool := false
  /-- Arts. 20 to 23: the customer or beneficial owner is a PEP, family member or close
      associate. -/
  pep : Bool := false
  /-- Art. 18(2): complex, unusually large, unusual pattern, no apparent purpose. -/
  unusualTransaction : Bool := false
  /-- Art. 18(1): other higher-risk cases identified by the Member State or the entity. -/
  otherHigherRisk : Bool := false
  deriving DecidableEq, Repr

/-- Art. 18(1): enhanced customer due diligence is required. -/
def eddRequired (r : RiskContext) : Bool :=
  (r.highRiskThirdCountry && !r.compliantGroupEntity) || r.thirdCountryCorrespondent ||
  r.cryptoCorrespondent || r.pep || r.unusualTransaction || r.otherHigherRisk

/-- PEP status alone triggers enhanced due diligence. -/
theorem edd_of_pep (r : RiskContext) (h : r.pep = true) : eddRequired r = true := by
  simp [eddRequired, h]

/-- A compliant group branch in a high-risk third country does not trigger enhanced due diligence
    automatically (risk-based approach). -/
theorem compliant_branch_not_automatic :
    eddRequired { highRiskThirdCountry := true, compliantGroupEntity := true } = false := rfl

/-- Art. 18a(1): the six mandatory measures for high-risk third countries. -/
inductive HRTCMeasure where
  | additionalCustomerInfo | additionalPurposeInfo | sourceOfFundsAndWealth
  | reasonsForTransactions | seniorManagementApproval | enhancedMonitoring
  deriving DecidableEq, Repr

/-- Art. 18a(1)(a) to (f). -/
def hrtcMeasures : List HRTCMeasure :=
  [.additionalCustomerInfo, .additionalPurposeInfo, .sourceOfFundsAndWealth,
   .reasonsForTransactions, .seniorManagementApproval, .enhancedMonitoring]

/-- There are six mandatory measures and senior management approval is one of them. -/
theorem hrtcMeasures_six :
    hrtcMeasures.length = 6 ∧ HRTCMeasure.seniorManagementApproval ∈ hrtcMeasures := by decide

/-- Art. 24: no correspondent relationship with a shell bank, nor with an institution known to
    allow its accounts to be used by a shell bank. -/
def correspondentAllowed (respondentIsShellBank allowsShellBanks : Bool) : Bool :=
  !respondentIsShellBank && !allowsShellBanks

/-- Art. 26(2): reliance on a third party established in a high-risk third country is
    prohibited, except (if the Member State so decides) for compliant EU group branches and
    majority-owned subsidiaries. -/
def relianceAllowed (thirdPartyInHRTC compliantGroupEntity memberStateExempts : Bool) : Bool :=
  !thirdPartyInHRTC || (compliantGroupEntity && memberStateExempts)

/-- Art. 9(3): delegated acts identifying high-risk third countries are adopted within one month
    after the identification of the strategic deficiencies. -/
def hrtcAdoptionDeadline (identified : Date) : Date := identified.addMonths 1

/-- Art. 64(5): entry into force only if no objection within one month of notification, extended
    by one month at the initiative of the Parliament or the Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 2 else 1)

/-! ## Art. 14: timing of verification and failure of CDD -/

/-- When verification of identity takes place. -/
inductive VerificationTiming where
  /-- Art. 14(1): before the relationship or transaction. -/
  | before
  /-- Art. 14(2): during establishment, completed as soon as practicable. -/
  | duringEstablishment
  /-- Art. 14(3): account opened, no transactions until CDD complete. -/
  | accountWithoutTransactions
  deriving DecidableEq, Repr

/-- Art. 14(1) to (3): is the timing permitted? -/
def timingAllowed (memberStateAllows lowRisk safeguards : Bool) : VerificationTiming → Bool
  | .before => true
  | .duringEstablishment => memberStateAllows && lowRisk
  | .accountWithoutTransactions => memberStateAllows && safeguards

/-- Art. 14(4): what the entity must do if it cannot complete CDD measures (a) to (c). -/
structure FailureConsequence where
  /-- Not carry out the transaction nor establish the relationship. -/
  refuse : Bool
  /-- Terminate an existing relationship. -/
  terminate : Bool
  /-- Consider a suspicious transaction report to the FIU. -/
  considerSTR : Bool
  deriving DecidableEq, Repr

/-- Art. 14(4), second subparagraph: not applied to lawyers, notaries, auditors, accountants and
    tax advisors strictly when ascertaining the legal position of a client or defending or
    representing it in judicial proceedings. -/
def onCddFailure (legalPositionOrDefence : Bool) : FailureConsequence :=
  if legalPositionOrDefence then ⟨false, false, false⟩ else ⟨true, true, true⟩

/-! ## Beneficial ownership register access (Art. 30(5), (9), as amended by AMLD6 Art. 74) -/

/-- Who asks for access. -/
inductive Requester where
  /-- Art. 30(5)(a): competent authorities and FIUs, without restriction. -/
  | authorityOrFIU
  /-- Art. 30(5)(b): obliged entities within CDD. -/
  | obligedEntity (inCdd : Bool) (creditOrFinancial : Bool)
  /-- Art. 30(5)(c): a person or organisation demonstrating a legitimate interest. -/
  | legitimateInterest
  /-- Any member of the general public (AMLD5 wording, invalid: WM and Sovim). -/
  | generalPublic
  deriving DecidableEq, Repr

/-- Art. 30(5) and (9): access to the register, given whether a case-by-case exemption under
    Art. 30(9) has been granted for this beneficial owner. Exemptions never apply to authorities,
    nor to credit and financial institutions. -/
def mayAccess (exemption : Bool) : Requester → Bool
  | .authorityOrFIU => true
  | .obligedEntity inCdd cf => inCdd && (!exemption || cf)
  | .legitimateInterest => !exemption
  | .generalPublic => false

/-- WM and Sovim (C-37/20 and C-601/20): no access for the general public without a legitimate
    interest; AMLD6 Art. 74 rewrote Art. 30(5) accordingly. -/
theorem generalPublic_denied (e : Bool) : mayAccess e .generalPublic = false := rfl

/-- Competent authorities and FIUs always have access, even when an exemption is granted. -/
theorem authority_always (e : Bool) : mayAccess e .authorityOrFIU = true := rfl

/-- Data items of the beneficial ownership register. -/
inductive BOData where
  | name | monthAndYearOfBirth | countryOfResidence | nationality | natureAndExtentOfInterest
  | fullDateOfBirth | contactDetails
  deriving DecidableEq, Repr

/-- Art. 30(5), second subparagraph (AMLD6 wording): data that persons with a legitimate interest
    must at least be able to see. The full date of birth and contact details are additional
    information that national law may (Art. 30(5), third subparagraph) open. -/
def minimumLegitimateInterestData : BOData → Bool
  | .fullDateOfBirth | .contactDetails => false
  | _ => true

/-! ## Retention periods -/

/-- Art. 40(1): further retention allowed by national law, capped at five additional years. -/
def retentionYears (furtherYears : Nat) : Nat := 5 + min furtherYears 5

/-- The total retention period lies between 5 and 10 years. -/
theorem retentionYears_bounds (n : Nat) : 5 ≤ retentionYears n ∧ retentionYears n ≤ 10 := by
  simp [retentionYears]; omega

/-- Art. 40(1)(a), (b): end of the retention period, counted from the end of the business
    relationship or the date of the occasional transaction. -/
def retentionEnd (start : Date) (furtherYears : Nat) : Date :=
  start.addMonths (12 * retentionYears furtherYears)

/-- Art. 40(2) (spent): data relating to proceedings pending on 25 June 2015 could be kept until
    25 June 2020, or 25 June 2025 with a further national period. The parallel AMLR
    Art. 77(4) rule runs for 5 years from 10 July 2027. -/
def pendingProceedingsEnd (furtherPeriod : Bool) : Date :=
  if furtherPeriod then ⟨2025, 6, 25⟩ else ⟨2020, 6, 25⟩

/-- Art. 30(10) and Art. 31(9): beneficial ownership information remains available for at least
    five and at most ten years after striking off (national choice `years`). -/
def registerRetentionValid (years : Nat) : Bool := decide (5 ≤ years) && decide (years ≤ 10)

/-- Art. 60(3): publication of sanctions remains on the website for five years. -/
def publicationEnd (published : Date) : Date := published.addMonths 60

/-! ## Sanctions (Arts. 58 and 59) -/

/-- A breach of a national provision transposing the Directive. -/
structure Breach where
  /-- The article of the Directive whose requirement is breached (18a counted as 18). -/
  article : Nat
  serious : Bool
  repeated : Bool
  systematic : Bool
  deriving DecidableEq, Repr

/-- Art. 59(1)(a) to (d): the requirements covered (CDD Arts. 10 to 24, reporting Arts. 33 to 35,
    record-keeping Art. 40, internal controls Arts. 45 and 46). -/
def coveredArticle (a : Nat) : Bool :=
  (decide (10 ≤ a) && decide (a ≤ 24)) || a == 33 || a == 34 || a == 35 || a == 40 ||
  a == 45 || a == 46

/-- Art. 59(1): the minimum regime applies at least to serious, repeated or systematic breaches of
    the covered requirements. -/
def art59Applies (b : Breach) : Bool :=
  coveredArticle b.article && (b.serious || b.repeated || b.systematic)

/-- The offender. -/
inductive Offender where
  /-- Art. 59(3)(a): a credit or financial institution that is a legal person, with its total
      annual turnover (consolidated for a group). -/
  | creditOrFinancialLegal (turnover : Nat)
  /-- Art. 59(3)(b): a natural person in a credit or financial institution. -/
  | creditOrFinancialNatural
  /-- Art. 59(2)(e): any other obliged entity or person. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 59(2)(e) and (3): the national maximum pecuniary sanction must be at least this amount.
    `benefit` is the benefit derived from the breach, where it can be determined. -/
def minimumMaximum (o : Offender) (benefit : Option Nat) : Nat :=
  let base := max (2 * benefit.getD 0) 1000000
  match o with
  | .creditOrFinancialLegal t => max base (max 5000000 (t / 10))
  | .creditOrFinancialNatural => max base 5000000
  | .other => base

/-- Art. 59(4): a national maximum complies when it reaches the minimum maximum (Member States may
    go higher). -/
def nationalMaxCompliant (nationalMax : Nat) (o : Offender) (benefit : Option Nat) : Bool :=
  decide (minimumMaximum o benefit ≤ nationalMax)

/-- The floor is always at least EUR 1 000 000 and twice the benefit. -/
theorem minimumMaximum_ge_base (o : Offender) (b : Nat) :
    1000000 ≤ minimumMaximum o (some b) ∧ 2 * b ≤ minimumMaximum o (some b) := by
  cases o <;> simp [minimumMaximum] <;> omega

/-- Credit and financial institutions face a floor of at least EUR 5 000 000. -/
theorem minimumMaximum_financial (t : Nat) (b : Option Nat) :
    5000000 ≤ minimumMaximum (.creditOrFinancialLegal t) b ∧
    t / 10 ≤ minimumMaximum (.creditOrFinancialLegal t) b := by
  simp [minimumMaximum]; omega

/-- The floor grows with the benefit. -/
theorem minimumMaximum_mono_benefit (o : Offender) {a b : Nat} (h : a ≤ b) :
    minimumMaximum o (some a) ≤ minimumMaximum o (some b) := by
  cases o <;> simp [minimumMaximum] <;> omega

/-- The floor grows with the turnover. -/
theorem minimumMaximum_mono_turnover (b : Option Nat) {s t : Nat} (h : s ≤ t) :
    minimumMaximum (.creditOrFinancialLegal s) b ≤ minimumMaximum (.creditOrFinancialLegal t) b := by
  have : s / 10 ≤ t / 10 := Nat.div_le_div_right h
  simp [minimumMaximum]; omega

/-- A breach of Art. 40 (record-keeping) that is merely occasional and minor is outside the
    minimum regime, though Art. 58(1) still requires effective sanctions. -/
theorem minor_breach_outside :
    art59Applies ⟨40, false, false, false⟩ = false ∧ art59Applies ⟨40, true, false, false⟩ = true ∧
    art59Applies ⟨30, true, true, true⟩ = false := by decide

/-! ### Art. 64a of 32015L0849: committee procedure -/

/-- Art. 64a(1) of 32015L0849: the Commission is assisted by the Committee on the Prevention of Money Laundering and Terrorist Financing (the ‘Committee’) as referred to in Article 23 of Regulation (EU) 2015/847 of the European Parliament and of the Council ( 29 ), a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art64aCommittee : String := "the Committee on the Prevention of Money Laundering and Terrorist Financing (the ‘Committee’) as referred to in Article 23 of Regulation (EU) 2015/847 of the European Parliament and of the Council ( 29 )"

/-- Art. 64a(2) of 32015L0849: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art64aExaminationProcedure : Bool := true

/-- Art. 64a(2) of 32015L0849: no provision that a missing opinion bars adoption. -/
def art64aNoOpinionBars : Bool := false

end EuLaw.Finance.AMLD

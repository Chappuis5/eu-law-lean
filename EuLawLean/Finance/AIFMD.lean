import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Finance.UCITS
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Alternative Investment Fund Managers Directive 2011/61/EU (AIFMD, partial)

Directive 2011/61/EU of the European Parliament and of the Council of 8 June 2011 on Alternative
Investment Fund Managers and amending Directives 2003/41/EC and 2009/65/EC and Regulations (EC)
No 1060/2009 and (EU) No 1095/2010, OJ L 174, 1.7.2011, p. 1,
ELI http://data.europa.eu/eli/dir/2011/61/oj.

## Version used

Consolidated version 02011L0061-20260416 (CELLAR), which incorporates Directive 2013/14/EU,
Directive 2014/65/EU, Directive (EU) 2016/2341, Regulation (EU) 2017/2402, Directive (EU)
2019/1160, Directive (EU) 2019/2034, Directive (EU) 2022/2556, Directive (EU) 2023/2864 and
Directive (EU) 2024/927 ("AIFMD II": delegation, liquidity management tools, depositary
services, loan origination by AIFs). No amending act later than the consolidated version is
recorded by CELLAR.

Directive (EU) 2024/927 (OJ L, 2024/927, 26.3.2024), read on CELLAR (32024L0927) in this run:
* Art. 4: entry into force on the twentieth day following publication, 15 April 2024 (checked
  below with `OfficialJournal.entryIntoForce`); this is the cut-off date of Art. 61(6).
* Art. 3(1): transposition by 16 April 2026; Member States apply the measures from 16 April 2026,
  except the measures transposing Art. 1(12) of 2024/927 (the amendments to Art. 24 AIFMD,
  supervisory reporting) and Art. 2(7) as regards Art. 20a UCITS, applied from 16 April 2027.
* Art. 1(24) of 2024/927: deletes Art. 61(5) and adds Art. 61(6), the transition for
  loan-originating AIFs constituted before 15 April 2024 (until 16 April 2029, or indefinitely if
  they raise no additional capital after 15 April 2024; opt-in possible) and for loans originated
  before 15 April 2024. Recital 63 explains it.
Every modelled provision inserted by 2024/927 (Arts. 15(3)(d), 15(4a) to (4i), 16(2a), 16(2b),
20(6a), 21(5a)) applies from 16 April 2026 (`amendApplies`); Art. 24 reporting, which applies from
16 April 2027 (`reportingApplies`), is not otherwise modelled. The pre-amendment wording is not
reconstructed.

## Checked figures and rules

* Art. 2(3): entities excluded from the Directive (holding companies, IORPs, supranational
  institutions, national central banks, governments and social security funds, employee schemes,
  securitisation special purpose entities).
* Art. 3(1): AIFMs managing only AIFs whose investors are the AIFM or its group (none an AIF).
* Art. 3(2): sub-threshold AIFMs, assets under management including leverage not above
  EUR 100 million, or not above EUR 500 million where all AIFs are unleveraged with no redemption
  rights for 5 years from initial investment; Art. 3(3): registration, and application for
  authorisation within 30 calendar days once the conditions are no longer met; Art. 3(4): opt-in
  makes the Directive applicable in its entirety.
* Art. 8(1)(c): conduct of the business decided by at least two natural persons of good repute,
  employed or committed full-time and domiciled in the Union; Art. 8(5): decision within 3 months
  of a complete application, prolongable by up to 3 months; management may start not earlier than
  1 month after missing information has been submitted.
* Art. 9(1) and (2): initial capital EUR 300 000 (internally managed AIF) or EUR 125 000
  (external AIFM); Art. 9(3): additional own funds of 0,02 % of portfolios above EUR 250 million,
  initial capital plus additional amount capped at EUR 10 million; Art. 9(4): portfolios include
  AIFs whose functions are delegated out, exclude portfolios managed under delegation; Art. 9(5):
  floor of Art. 13 of Regulation (EU) 2019/2033; Art. 9(6): guarantee for up to 50 % of the
  additional amount; Art. 9(7): professional liability by additional own funds or indemnity
  insurance; Art. 9(10): only paragraphs 7 and 8 for UCITS management companies.
* Art. 4(1)(at): loan-originating AIF, strategy mainly to originate loans or originated loans of
  at least 50 % of net asset value; Art. 4(1)(as): shareholder loans.
* Art. 15(3)(d) third subparagraph: shareholder loans up to 150 % of the capital of the AIF are
  outside the credit-granting process requirements.
* Art. 15(4a): 20 % of the capital of the AIF per single borrower that is a financial undertaking,
  an AIF or a UCITS; Art. 15(4c): the limit applies from a date no later than 24 months after the
  first subscription, ceases on liquidation, is suspended on a capital change for at most
  12 months; Art. 15(4d): extension of at most 12 additional months.
* Art. 15(4b): leverage of a loan-originating AIF at most 175 % (open-ended) or 300 %
  (closed-ended), exposure under the commitment method over net asset value, borrowing fully
  covered by capital commitments excluded; not applicable to an AIF originating only shareholder
  loans up to 150 % of its capital.
* Art. 15(4e): loans prohibited to the AIFM and its staff, the depositary and its delegates, the
  AIFM's delegates and their staff, and group entities (except financial undertakings financing
  only outside borrowers).
* Art. 15(4h): no originate-to-distribute strategy; Art. 15(4i): retention of 5 % of the notional
  value of each loan transferred, until maturity for loans of up to eight years and consumer
  loans, at least eight years for other loans; four derogations.
* Art. 16(2a): a loan-originating AIF is closed-ended unless the AIFM demonstrates compatible
  liquidity management; Art. 16(2b): an open-ended AIF selects at least two liquidity management
  tools from Annex V points 2 to 8, not only points 5 and 6, one enough for a money market fund
  (same rule as UCITS Art. 18a(2), reused).
* Art. 20(1), (2), (3), (4) and (6a): delegation conditions, no portfolio or risk management
  delegated to the depositary, letter-box limit, sub-delegation with prior consent and
  notification, distributors acting on their own behalf not a delegation.
* Art. 21(3) to (6): eligible depositaries, an AIFM not its own depositary, prime broker
  separation, location, cross-border depositary for an EU AIF where the national depositary market
  holds at most EUR 50 billion (Art. 21(5a)), third-country depositary conditions and replacement
  within two years (Art. 21(6)); Art. 21(12): liability for loss of instruments in custody.
* Art. 25(4): leverage measures notified at least 10 working days before they take effect.
* Art. 26: control means more than 50 % of voting rights; SMEs and real estate SPVs excluded.
* Art. 27(1): notification when voting rights reach, exceed or fall below 10, 20, 30, 50 and
  75 %; Art. 27(5): within 10 working days.
* Art. 30: for 24 months after acquiring control, no distributions, capital reductions, share
  redemptions or acquisitions of own shares under the conditions of Art. 30(2); Art. 30(3)(b):
  loss-offsetting reductions with a non-distributable reserve of at most 10 % of reduced capital.
* Art. 31(3): marketing in the home Member State decided within 20 working days; Art. 32(3):
  passport notification file transmitted within 20 working days; Art. 32(7): planned changes
  notified at least 1 month before, objection within 15 working days.
* Art. 61(6): loan-originating AIFs constituted before 15 April 2024 deemed to comply with
  Art. 15(4a) to (4d) and Art. 16(2a) until 16 April 2029 (no increase above the limits), without
  end date if they raise no additional capital after 15 April 2024, unless the AIFM opts in;
  loans originated before 15 April 2024 are relieved from Art. 15(3)(d) and (4e) to (4i).

## Not modelled

Arts. 1, 4 (except the definitions above), 5 to 7, 10 to 14, 17 to 19, 22, 23, 24 (only its
application date), 28, 29, 31(1),
(2) and (4), 33 to 60, 61(1) to (4), 63 to 71, the annexes (remuneration, reporting, third-country
regime, supervision, ESMA powers). Qualitative duties of Arts. 8, 20 and 21 are Boolean inputs.

## Assumptions

* Amounts in euro cents, percentages in basis points; the additional own funds of Art. 9(3) are
  rounded up to the cent, as in `UCITS.additionalOwnFunds`, which is reused.
* Art. 3(2): `aum` is the total of all AIFs managed directly or through linked companies, computed
  under the delegated acts of Art. 3(6); occasional crossings are not modelled.
* Art. 9(3) cap: the EUR 10 million cap binds the initial capital plus the additional amount,
  for internally managed AIFs as well as for external AIFMs; it does not bind the Art. 9(5) floor
  or the professional liability own funds of Art. 9(7)(a).
* Art. 8(5): "not earlier than 1 month after" read with Reg 1182/71: management may start on the
  day after the day bearing the same date one month later.
* Art. 27(1): a notification is due whenever the holding changes position (below, at, above)
  relative to one of the thresholds; going from exactly 10 % to 12 % "exceeds" 10 %, and from
  12 % to exactly 10 % "reaches" it.
* Art. 26(3) is "without prejudice to" Art. 26(2): the SME and real estate SPV exclusions also
  switch off Art. 27(1) for non-controlling participations.
* Art. 30(1): the 24 months run under Reg 1182/71 to the end of the day bearing the same date,
  without the working-day roll (a prohibition period, not a time limit for an act).
* Art. 61(6): "until 16 April 2029" includes that day; the limits bind from 17 April 2029.
* Art. 15(4i): the eight years of point (b) run from origination.
* `LoanFund.compliant` is meant for loan-originating AIFs (Art. 4(1)(at), `loanOriginating`);
  the Art. 61(6) second subparagraph standstill is the separate check `legacyChangeOk`.
* Art. 21(6): the two years for replacing a depositary run from the listing of the third country.
-/

namespace EuLaw.Finance.AIFMD

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Units and dates -/

/-- Helper for Arts. 3 and 9: euro amount in cents (same as `UCITS.eur`). -/
abbrev eur (n : Nat) : Nat := UCITS.eur n

/-- Directive (EU) 2024/927 Art. 3(1) second subparagraph: day from which the Member States apply
    the measures transposing it, 16 April 2026 (same day as in the UCITS module). -/
def amend2024_927Applies : Date := ⟨2026, 4, 16⟩

/-- Directive (EU) 2024/927 Art. 3(1) second subparagraph: the measures transposing its
    Art. 1(12) (Art. 24 AIFMD, reporting) apply from 16 April 2027. -/
def reportingAmendApplies : Date := ⟨2027, 4, 16⟩

/-- Provisions inserted by Directive (EU) 2024/927 (Arts. 15(3)(d), 15(4a) to (4i), 16(2a),
    16(2b), 20(6a), 21(5a)) apply on day `d` (its Art. 3(1)). -/
def amendApplies (d : Date) : Bool := decide (amend2024_927Applies ≤ d)

/-- Art. 24 as amended by Directive (EU) 2024/927 Art. 1(12) applies on day `d` (its Art. 3(1));
    the reporting content itself is not modelled. -/
def reportingApplies (d : Date) : Bool := decide (reportingAmendApplies ≤ d)

/-- Directive (EU) 2024/927 Art. 3(1): the AIFMD and UCITS modules use the same application
    date. -/
theorem amend_date_eq_ucits : amend2024_927Applies = UCITS.amend2024_927Applies := rfl

/-- Directive (EU) 2024/927 Art. 3(1): on 11 December 2026 the 2024/927 rules apply, the Art. 24
    reporting amendments not yet. -/
theorem dates_on_11_december_2026 :
    amendApplies ⟨2026, 12, 11⟩ = true ∧ reportingApplies ⟨2026, 12, 11⟩ = false := by decide

/-- Directive (EU) 2024/927 Art. 4: published in the Official Journal on 26 March 2024. -/
def amend2024_927Published : Date := ⟨2024, 3, 26⟩

/-- Art. 61(6): cut-off date for legacy loan-originating AIFs, 15 April 2024. -/
def legacyCutoff : Date := ⟨2024, 4, 15⟩

/-- Directive (EU) 2024/927 Art. 4: entry into force on the twentieth day following publication,
    which is the Art. 61(6) cut-off of 15 April 2024. -/
theorem legacyCutoff_is_entryIntoForce :
    Institutions.OfficialJournal.entryIntoForce amend2024_927Published none = legacyCutoff := by
  decide

/-- Art. 61(6) first subparagraph: end of the grandfathering period, 16 April 2029. -/
def grandfatherEnd : Date := ⟨2029, 4, 16⟩

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 2(3): entities to which the Directive does not apply, and ordinary managers. -/
inductive Entity where
  | holdingCompany
  | iorp
  | supranational
  | nationalCentralBank
  | governmentOrSocialSecurity
  | employeeScheme
  | securitisationSpe
  | manager
  deriving DecidableEq, Repr

/-- Art. 2(3): the entity is outside the Directive. -/
def Entity.excluded : Entity → Bool
  | .manager => false
  | _ => true

/-- Art. 3(2)(a): threshold of EUR 100 million, assets acquired through leverage included. -/
def leveragedThreshold : Nat := eur 100000000

/-- Art. 3(2)(b): threshold of EUR 500 million for unleveraged AIFs without redemption rights for
    5 years. -/
def unleveragedThreshold : Nat := eur 500000000

/-- Art. 3(2): the AIFM is sub-threshold. `aum` is the total of the AIFs managed, including
    leverage; `unleveragedLocked` says that all the AIFs are unleveraged and have no redemption
    rights during 5 years from initial investment. -/
def subThreshold (aum : Nat) (unleveragedLocked : Bool) : Bool :=
  decide (aum ≤ leveragedThreshold) || (unleveragedLocked && decide (aum ≤ unleveragedThreshold))

/-- Arts. 2 to 3(4): the regime of a manager. -/
inductive Regime where
  | outOfScope
  | intragroupExempt
  | registrationOnly
  | fullAuthorisation
  deriving DecidableEq, Repr

/-- Arts. 2(3), 3(1), 3(2) and 3(4): the regime of an entity; `intragroup` is the Art. 3(1)
    condition, `optIn` the Art. 3(4) choice. -/
def regime (e : Entity) (intragroup : Bool) (aum : Nat) (unleveragedLocked optIn : Bool) :
    Regime :=
  if e.excluded then .outOfScope
  else if intragroup then .intragroupExempt
  else if subThreshold aum unleveragedLocked && !optIn then .registrationOnly
  else .fullAuthorisation

/-- Art. 3(2): the sub-threshold exemption is monotone, a smaller AIFM is also sub-threshold. -/
theorem subThreshold_mono {p q : Nat} (h : p ≤ q) (u : Bool) (hq : subThreshold q u = true) :
    subThreshold p u = true := by
  unfold subThreshold at *
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at *
  rcases hq with h1 | ⟨h2, h3⟩
  · exact Or.inl (Nat.le_trans h h1)
  · exact Or.inr ⟨h2, Nat.le_trans h h3⟩

/-- Art. 3(2)(b): the unleveraged, locked-in condition only widens the exemption. -/
theorem subThreshold_locked {a : Nat} (h : subThreshold a false = true) :
    subThreshold a true = true := by
  unfold subThreshold at *
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, Bool.false_eq_true,
    false_and, or_false] at *
  exact Or.inl h

/-- Art. 3(2): counterexample, EUR 400 million of unleveraged AIFs with redemption rights is not
    sub-threshold, although it is below EUR 500 million. -/
theorem redemption_rights_count : subThreshold (eur 400000000) false = false := by decide

/-- Art. 3(4): a sub-threshold AIFM that opts in is fully subject to the Directive. -/
theorem optIn_full (aum : Nat) (u : Bool) :
    regime .manager false aum u true = .fullAuthorisation := by
  unfold regime
  simp [Entity.excluded]

/-- Art. 3(3) third subparagraph: last day to apply for authorisation, 30 calendar days after the
    conditions of Art. 3(2) cease to be met (Reg 1182/71). -/
def applyForAuthorisationBy (hol : List Date) (ceased : Date) : Nat :=
  periodEnd hol ceased (.days 30)

/-! ## Authorisation (Art. 8) -/

/-- Art. 8(5) first subparagraph: last day to inform the applicant, 3 months after the complete
    application, prolonged by `ext` months (at most 3). -/
def decisionDeadline (hol : List Date) (complete : Date) (ext : Nat) : Nat :=
  periodEnd hol complete (.months (3 + min ext 3))

/-- Art. 8(5): the decision deadline falls on a working day. -/
theorem decisionDeadline_isWorking (hol : List Date) (c : Date) (e : Nat) :
    isWorkingDay hol (decisionDeadline hol c e) = true :=
  periodEnd_isWorking hol c _

/-- Art. 8(5): without prolongation the deadline is no earlier than three calendar months. -/
theorem decisionDeadline_after (hol : List Date) (c : Date) :
    (c.addMonths 3).toDays ≤ decisionDeadline hol c 0 :=
  lastDay_le_periodEnd hol c (.months 3)

/-- Art. 8(5): the prolongation is capped at three additional months. -/
theorem decisionDeadline_cap (hol : List Date) (c : Date) {e : Nat} (h : 3 ≤ e) :
    decisionDeadline hol c e = decisionDeadline hol c 3 := by
  unfold decisionDeadline
  have : min e 3 = 3 := by omega
  rw [this]
  rfl

/-- Art. 8(5) third subparagraph: the AIFM may start managing AIFs on day `d`, given the day the
    authorisation was granted and the day missing information was submitted, if any. -/
def mayStartManaging (granted : Date) (missingInfo : Option Date) (d : Date) : Bool :=
  decide (granted ≤ d) &&
    match missingInfo with
    | none => true
    | some m => decide ((m.addMonths 1).toDays < d.toDays)

/-- Art. 8(1): conditions for authorisation, qualitative ones as Boolean inputs. -/
structure Application where
  /-- Art. 8(1)(a): able to meet the conditions of the Directive. -/
  meetsConditions : Bool
  /-- Art. 8(1)(b): sufficient initial capital and own funds (Art. 9). -/
  capitalOk : Bool
  /-- Art. 8(1)(c): number of natural persons of good repute and experience, full-time and
      domiciled in the Union, who decide the conduct of the business. -/
  qualifiedPersons : Nat
  /-- Art. 8(1)(d): qualifying shareholders suitable. -/
  shareholdersSuitable : Bool
  /-- Art. 8(1)(e): head office and registered office in the same Member State. -/
  sameMemberState : Bool
  /-- Art. 8(3): supervision prevented by close links or third-country law. -/
  supervisionPrevented : Bool
  deriving Repr

/-- Art. 8(1) and (3): authorisation may be granted. -/
def Application.authorisable (a : Application) : Bool :=
  a.meetsConditions && a.capitalOk && decide (2 ≤ a.qualifiedPersons) && a.shareholdersSuitable &&
    a.sameMemberState && !a.supervisionPrevented

/-- Art. 8(1)(c): a single conducting person is never enough. -/
theorem single_person_refused (a : Application) (h : a.qualifiedPersons < 2) :
    a.authorisable = false := by
  unfold Application.authorisable
  have : decide (2 ≤ a.qualifiedPersons) = false := decide_eq_false (by omega)
  simp [this]

/-! ## Initial capital and own funds (Art. 9) -/

/-- Art. 9(1) and (2): initial capital, EUR 300 000 for an internally managed AIF, EUR 125 000
    for an external AIFM. -/
def initialCapital (internal : Bool) : Nat := if internal then eur 300000 else eur 125000

/-- Art. 9(3): cap on initial capital plus additional amount, EUR 10 million. -/
def capitalCap : Nat := eur 10000000

/-- Art. 9(4): portfolios managed by the AIFM, for the calculation of Art. 9(3). -/
structure Portfolios where
  /-- AIFs managed by the AIFM and not delegated. -/
  managed : Nat
  /-- AIFs managed by the AIFM whose functions it has delegated under Art. 20 (counted). -/
  delegatedOut : Nat
  /-- AIF portfolios the AIFM manages under delegation from another manager (not counted). -/
  underDelegation : Nat
  deriving Repr

/-- Art. 9(4): value of the portfolios deemed to be those of the AIFM. -/
def Portfolios.value (p : Portfolios) : Nat := p.managed + p.delegatedOut

/-- Art. 9(4): portfolios managed under delegation do not count. -/
theorem value_ignores_underDelegation (p : Portfolios) (x : Nat) :
    ({ p with underDelegation := x } : Portfolios).value = p.value := rfl

/-- Art. 9(3): initial capital plus additional own funds (0,02 % above EUR 250 million, reused
    from `UCITS.additionalOwnFunds`), capped at EUR 10 million. -/
def capitalRequirement (internal : Bool) (portfolio : Nat) : Nat :=
  min capitalCap (initialCapital internal + UCITS.additionalOwnFunds portfolio)

/-- Art. 9(5): own funds never below the amount under Art. 13 of Regulation (EU) 2019/2033
    (`ifrFloor`, an input), plus Art. 9(7)(a) additional own funds for professional liability
    (`plOwnFunds`, zero when insurance is used). -/
def ownFundsRequirement (internal : Bool) (portfolio ifrFloor plOwnFunds : Nat) : Nat :=
  max (capitalRequirement internal portfolio) ifrFloor + plOwnFunds

/-- Art. 9(6): part of the additional amount that a guarantee `g` may replace, at most 50 %. -/
def guaranteeRelief (internal : Bool) (portfolio g : Nat) : Nat :=
  min g ((capitalRequirement internal portfolio - initialCapital internal) / 2)

/-- Art. 9(7): professional liability risks covered by additional own funds or by professional
    indemnity insurance. -/
def professionalLiabilityCovered (additionalOwnFunds insurance : Bool) : Bool :=
  additionalOwnFunds || insurance

/-- Art. 9(10): paragraphs 1 to 6 do not apply to an AIFM that is also a UCITS management
    company (only 7 and 8 do). -/
def capitalRulesApply (ucitsManCo : Bool) : Bool := !ucitsManCo

/-- Art. 9(3): the capital requirement (initial capital plus additional amount) never exceeds
    EUR 10 million. -/
theorem capitalRequirement_le_cap (i : Bool) (p : Nat) : capitalRequirement i p ≤ capitalCap :=
  Nat.min_le_left _ _

/-- Art. 9(3): the capital requirement is monotone in the value of the portfolios. -/
theorem capitalRequirement_mono (i : Bool) {p q : Nat} (h : p ≤ q) :
    capitalRequirement i p ≤ capitalRequirement i q := by
  have := UCITS.additionalOwnFunds_mono h
  unfold capitalRequirement
  omega

/-- Art. 9(1) and (2): an internally managed AIF never needs less than an external AIFM. -/
theorem external_le_internal (p : Nat) : capitalRequirement false p ≤ capitalRequirement true p := by
  show min capitalCap (eur 125000 + _) ≤ min capitalCap (eur 300000 + _)
  unfold eur UCITS.eur
  omega

/-- Art. 9(2) and (3): an external AIFM reaches the cap at EUR 49 625 million of portfolios. -/
theorem external_cap_point : capitalRequirement false (eur 49625000000) = capitalCap := by decide

/-- Art. 9(1) and (3): an internally managed AIF reaches the cap at EUR 48 750 million. -/
theorem internal_cap_point : capitalRequirement true (eur 48750000000) = capitalCap := by decide

/-- Art. 9(3) and (4): up to EUR 250 million only the initial capital is due. -/
theorem capitalRequirement_of_le (i : Bool) {p : Nat} (h : p ≤ UCITS.portfolioThreshold) :
    capitalRequirement i p = initialCapital i := by
  unfold capitalRequirement UCITS.additionalOwnFunds
  have : p - UCITS.portfolioThreshold = 0 := by omega
  rw [this]
  cases i <;> decide

/-- Art. 9(5) and (7): counterexample, the own funds actually required can exceed the
    EUR 10 million cap, which binds only the Art. 9(3) total. -/
theorem ownFunds_beyond_cap :
    capitalCap < ownFundsRequirement false (eur 100000000000) (eur 11000000) (eur 500000) := by
  decide

/-- Art. 9(6): the guarantee covers at most half of the additional amount. -/
theorem guaranteeRelief_le_half (i : Bool) (p g : Nat) :
    2 * guaranteeRelief i p g ≤ capitalRequirement i p - initialCapital i := by
  unfold guaranteeRelief
  omega

/-! ## Loan origination (Arts. 4(1)(as) and (at), 15, 16(2a), 61(6)) -/

/-- Art. 4(1)(at): an AIF is loan-originating if its strategy is mainly to originate loans or its
    originated loans have a notional value of at least 50 % of its net asset value. -/
def loanOriginating (mainlyOriginates : Bool) (originated nav : Nat) : Bool :=
  mainlyOriginates || decide (5000 * nav ≤ originated * 10000)

/-- Art. 15(3)(d) third subparagraph and Art. 15(4b) fifth subparagraph: shareholder loans of at
    most 150 % of the capital of the AIF. -/
def shareholderLoansWithin (loans capital : Nat) : Bool := UCITS.withinBp loans 15000 capital

/-- Art. 15(4b): leverage limit of a loan-originating AIF, 175 % open-ended, 300 % closed-ended,
    in basis points. -/
def leverageLimitBp (openEnded : Bool) : Nat := if openEnded then 17500 else 30000

/-- Art. 15(4b) second and third subparagraphs: exposure under the commitment method minus
    borrowing fully covered by capital commitments, at most the limit times net asset value. -/
def leverageWithinLimit (openEnded : Bool) (exposure covered nav : Nat) : Bool :=
  UCITS.withinBp (exposure - covered) (leverageLimitBp openEnded) nav

/-- Art. 15(4b): the open-ended limit is the stricter one. -/
theorem leverageLimit_open_le_closed : leverageLimitBp true ≤ leverageLimitBp false := by decide

/-- Art. 15(4b): an open-ended AIF within its limit would also be within the closed-ended one. -/
theorem leverage_open_imp_closed {e c n : Nat} (h : leverageWithinLimit true e c n = true) :
    leverageWithinLimit false e c n = true := by
  have h' : (e - c) * 10000 ≤ 17500 * n := by
    simpa [leverageWithinLimit, UCITS.withinBp, leverageLimitBp] using h
  simp [leverageWithinLimit, UCITS.withinBp, leverageLimitBp]
  omega

/-- Art. 15(4b): lower exposure keeps the AIF within its limit. -/
theorem leverage_mono {o : Bool} {e e' c n : Nat} (he : e' ≤ e)
    (h : leverageWithinLimit o e c n = true) : leverageWithinLimit o e' c n = true := by
  unfold leverageWithinLimit UCITS.withinBp at *
  generalize leverageLimitBp o = L at *
  have h' : (e - c) * 10000 ≤ L * n := of_decide_eq_true h
  have : (e' - c) * 10000 ≤ (e - c) * 10000 := Nat.mul_le_mul_right _ (by omega)
  exact decide_eq_true (Nat.le_trans this h')

/-- Art. 15(4b): counterexample, a leverage of 250 % is too much for an open-ended
    loan-originating AIF but allowed for a closed-ended one. -/
theorem leverage_250 :
    leverageWithinLimit true 250 0 100 = false ∧ leverageWithinLimit false 250 0 100 = true := by
  decide

/-- Art. 15(4a): kinds of borrower. -/
inductive BorrowerKind where
  /-- Art. 15(4a)(a): financial undertaking of Art. 13(25) of Directive 2009/138/EC. -/
  | financialUndertaking
  /-- Art. 15(4a)(b). -/
  | aif
  /-- Art. 15(4a)(c). -/
  | ucits
  /-- Any other borrower. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 15(4a): the 20 % single-borrower limit applies to this kind of borrower. -/
def BorrowerKind.capped : BorrowerKind → Bool
  | .other => false
  | _ => true

/-- Art. 15(4a): loans to a single borrower of kind `k` within 20 % of the capital of the AIF. -/
def singleBorrowerOk (k : BorrowerKind) (loans capital : Nat) : Bool :=
  !k.capped || UCITS.withinBp loans 2000 capital

/-- Art. 15(4a): counterexample, 25 % of capital lent to a bank breaches the limit, 25 % lent to
    an industrial company does not. -/
theorem single_borrower_25 :
    singleBorrowerOk .financialUndertaking 25 100 = false ∧ singleBorrowerOk .other 25 100 = true :=
  by decide

/-- Art. 15(4c)(a) and (4d): the date from which the 20 % limit applies is valid if it is no later
    than 24 months after the first subscription, plus an approved extension of at most 12 months. -/
def limitDateValid (firstSubscription stated : Date) (extension : Nat) : Bool :=
  decide (extension ≤ 12) &&
    decide (stated.toDays ≤ Period.lastDay firstSubscription (.months (24 + extension)))

/-- Art. 15(4c) second subparagraph: a suspension on a capital change lasts at most 12 months. -/
def suspensionValid (start finish : Date) : Bool :=
  decide (finish.toDays ≤ Period.lastDay start (.months 12))

/-- Art. 15(4c): the 20 % limit is active on day `d`: after the stated date, not in liquidation,
    not suspended. -/
def concentrationActive (d stated : Date) (liquidating suspended : Bool) : Bool :=
  decide (stated ≤ d) && !liquidating && !suspended

/-- Art. 16(2a): a loan-originating AIF is closed-ended unless the AIFM demonstrates that its
    liquidity risk management is compatible with an open-ended structure. -/
def structureOk (openEnded liquidityDemonstrated : Bool) : Bool :=
  !openEnded || liquidityDemonstrated

/-- Art. 16(2b): selection of liquidity management tools by an open-ended AIF on day `d`, same
    rule and same date switch as UCITS Art. 18a(2) (Annex V points 2 to 8, not only 5 and 6, one
    for a money market fund). -/
def lmtSelectionOk (d : Date) (mmf : Bool) (sel : List Nat) : Bool :=
  UCITS.selectionCompliant d mmf sel

/-- Art. 61(6) first, third and fourth subparagraphs: Art. 15(4a) to (4d) and Art. 16(2a) bind a
    loan-originating AIF on day `d`, given when it was constituted, whether it raised additional
    capital after 15 April 2024 and whether the AIFM opted in. -/
def fundLimitsApply (constituted d : Date) (raisedAfter optedIn : Bool) : Bool :=
  amendApplies d &&
    (if constituted < legacyCutoff then optedIn || (raisedAfter && decide (grandfatherEnd < d))
     else true)

/-- Art. 61(6) third subparagraph: a legacy AIF raising no new capital is never bound (unless
    the AIFM opts in). -/
theorem legacy_closed_never_bound {c d : Date} (hc : c < legacyCutoff) :
    fundLimitsApply c d false false = false := by
  unfold fundLimitsApply
  simp [hc]

/-- Art. 61(6) second subparagraph: until 16 April 2029 a legacy AIF above a limit may not
    increase its value; below the limit it may not go above it (values in basis points). -/
def legacyChangeOk (before after limit : Nat) : Bool :=
  if limit < before then decide (after ≤ before) else decide (after ≤ limit)

/-- Art. 61(6) second subparagraph: a permitted change never ends above both the limit and the
    starting value. -/
theorem legacyChange_bound {b a l : Nat} (h : legacyChangeOk b a l = true) : a ≤ max b l := by
  unfold legacyChangeOk at h
  split at h <;> simp at h <;> omega

/-- Arts. 15(4a) to (4d) and 16(2a): a loan-originating AIF. -/
structure LoanFund where
  /-- Open-ended (Art. 16(2a)). -/
  openEnded : Bool
  /-- Art. 16(2a) second subparagraph: compatibility of liquidity management demonstrated. -/
  liquidityDemonstrated : Bool
  /-- Art. 4(1)(aq): capital of the AIF. -/
  capital : Nat
  /-- Net asset value. -/
  nav : Nat
  /-- Exposure under the commitment method. -/
  exposure : Nat
  /-- Borrowing fully covered by capital commitments (Art. 15(4b) third subparagraph). -/
  coveredBorrowing : Nat
  /-- Lending consists solely of shareholder loans (Art. 15(4b) fifth subparagraph). -/
  solelyShareholderLoans : Bool
  /-- Notional value of shareholder loans. -/
  shareholderLoans : Nat
  /-- Loans per borrower: kind and notional value (Art. 15(4a)). -/
  borrowers : List (BorrowerKind × Nat)
  /-- Date of constitution (Art. 61(6)). -/
  constituted : Date
  /-- Additional capital raised after 15 April 2024 (Art. 61(6) third subparagraph). -/
  raisedAfter : Bool
  /-- AIFM opted in under Art. 61(6) fourth subparagraph. -/
  optedIn : Bool
  /-- Date from which the 20 % limit applies (Art. 15(4c)(a)). -/
  concentrationFrom : Date
  /-- In liquidation (Art. 15(4c)(b)). -/
  liquidating : Bool
  /-- Limit suspended on a capital change (Art. 15(4c)(c)). -/
  suspended : Bool
  deriving Repr

/-- Art. 15(4b): leverage of the fund within the limit, or the shareholder loan exemption. -/
def LoanFund.leverageOk (f : LoanFund) : Bool :=
  (f.solelyShareholderLoans && shareholderLoansWithin f.shareholderLoans f.capital) ||
    leverageWithinLimit f.openEnded f.exposure f.coveredBorrowing f.nav

/-- Arts. 15(4a) and (4c): single-borrower limit, once active. -/
def LoanFund.concentrationOk (d : Date) (f : LoanFund) : Bool :=
  !concentrationActive d f.concentrationFrom f.liquidating f.suspended ||
    f.borrowers.all (fun b => singleBorrowerOk b.1 b.2 f.capital)

/-- Arts. 15(4a) to (4d), 16(2a) and 61(6): the fund complies on day `d`. -/
def LoanFund.compliant (d : Date) (f : LoanFund) : Bool :=
  !fundLimitsApply f.constituted d f.raisedAfter f.optedIn ||
    (structureOk f.openEnded f.liquidityDemonstrated && f.leverageOk && f.concentrationOk d)

/-- Arts. 15 and 16(2a): a closed-ended private credit fund constituted in 2026, leverage 150 %,
    15 % to a bank and 30 % to an industrial company. -/
def exampleFund : LoanFund :=
  { openEnded := false, liquidityDemonstrated := false, capital := 1000, nav := 1000,
    exposure := 1500, coveredBorrowing := 0, solelyShareholderLoans := false,
    shareholderLoans := 0, borrowers := [(.financialUndertaking, 150), (.other, 300)],
    constituted := ⟨2026, 5, 4⟩, raisedAfter := true, optedIn := false,
    concentrationFrom := ⟨2027, 5, 4⟩, liquidating := false, suspended := false }

/-- Arts. 15(4a) to (4d) and 16(2a): non-vacuity witness, a fund bound by the limits and
    compliant with them. -/
theorem loanFund_witness :
    fundLimitsApply exampleFund.constituted ⟨2027, 6, 1⟩ true false = true ∧
      exampleFund.compliant ⟨2027, 6, 1⟩ = true := by
  decide

/-- Art. 61(6): a direct lending fund constituted on 1 June 2023 that raised new capital in 2025,
    with 25 % of its capital lent to a bank and its ramp-up over. -/
def legacyFund : LoanFund :=
  { exampleFund with
    constituted := ⟨2023, 6, 1⟩
    concentrationFrom := ⟨2024, 1, 1⟩
    borrowers := [(BorrowerKind.financialUndertaking, 250)] }

/-- Art. 61(6) first subparagraph (Directive (EU) 2024/927 Art. 1(24)): counterexample to "the
    20 % limit binds every loan-originating AIF from 16 April 2026". The legacy fund is deemed to
    comply on 11 December 2026 and on 16 April 2029, but not on 17 April 2029, and the same
    portfolio in a fund constituted after 15 April 2024 breaches Art. 15(4a) already in 2026. -/
theorem legacy_transition :
    legacyFund.compliant ⟨2026, 12, 11⟩ = true ∧ legacyFund.compliant ⟨2029, 4, 16⟩ = true ∧
      legacyFund.compliant ⟨2029, 4, 17⟩ = false ∧
      ({ legacyFund with constituted := ⟨2024, 4, 15⟩ } : LoanFund).compliant ⟨2026, 12, 11⟩ =
        false := by
  decide

/-- Art. 61(6) third subparagraph: without new capital after 15 April 2024 the legacy fund stays
    deemed compliant after 2029. -/
theorem legacy_no_new_capital :
    ({ legacyFund with raisedAfter := false } : LoanFund).compliant ⟨2035, 1, 1⟩ = true := by
  decide

/-- Art. 15(4e): borrowers to which an AIF may not grant loans. -/
inductive ProhibitedBorrower where
  /-- Art. 15(4e)(a). -/
  | aifmOrStaff
  /-- Art. 15(4e)(b). -/
  | depositaryOrDelegate
  /-- Art. 15(4e)(c). -/
  | aifmDelegateOrStaff
  /-- Art. 15(4e)(d): group entity; `financesOnlyOutsiders` is the exception. -/
  | groupEntity (financialUndertaking financesOnlyOutsiders : Bool)
  /-- Unrelated borrower. -/
  | unrelated
  deriving DecidableEq, Repr

/-- Art. 15(4e): a loan to this borrower is allowed. -/
def ProhibitedBorrower.allowed : ProhibitedBorrower → Bool
  | .unrelated => true
  | .groupEntity fu outs => fu && outs
  | _ => false

/-- Art. 15(4i): the retained part is at least 5 % of the notional value of the loan. -/
def retentionOk (retained notional : Nat) : Bool := decide (500 * notional ≤ retained * 10000)

/-- Art. 15(4i) first subparagraph: last day of the retention period (as a day number), until
    maturity for loans of up to eight years or consumer loans, eight years from origination
    otherwise (Assumptions). -/
def retentionUntil (origination maturity : Date) (consumer : Bool) : Nat :=
  if consumer || decide (maturity.toDays ≤ Period.lastDay origination (.years 8)) then
    maturity.toDays
  else Period.lastDay origination (.years 8)

/-- Art. 15(4i) second subparagraph: grounds on which a retained part may be sold. -/
inductive RetentionDerogation where
  /-- Point (a): liquidation of the AIF. -/
  | liquidation
  /-- Point (b): restrictive measures under Art. 215 TFEU or product requirements. -/
  | sanctionsOrProduct
  /-- Point (c): implementation of the investment strategy. -/
  | strategy
  /-- Point (d): deterioration of the risk, the purchaser being informed. -/
  | deterioration (purchaserInformed : Bool)
  deriving DecidableEq, Repr

/-- Art. 15(4i) second subparagraph: the derogation is available. -/
def RetentionDerogation.available : RetentionDerogation → Bool
  | .deterioration informed => informed
  | _ => true

/-- Arts. 15(3)(d), (4e) to (4i) and 61(6) fifth subparagraph: the per-loan rules bind a loan
    originated on `origination`, on day `d`. -/
def loanRulesApply (origination d : Date) : Bool :=
  amendApplies d && !decide (origination < legacyCutoff)

/-- Art. 15(4i): the retention period never runs beyond the maturity of the loan (it is capped
    at eight years for non-consumer loans). -/
theorem retentionUntil_le_maturity (o m : Date) (c : Bool) :
    retentionUntil o m c ≤ m.toDays := by
  unfold retentionUntil
  split
  · exact Nat.le_refl _
  · rename_i h
    simp only [Bool.or_eq_true, decide_eq_true_eq, not_or] at h
    omega

/-! ## Delegation (Art. 20) -/

/-- Art. 20(1), (2), (3) and (4): a delegation arrangement, qualitative conditions as inputs. -/
structure Delegation where
  /-- Art. 20(1) first subparagraph: notified before it becomes effective. -/
  notified : Bool
  /-- Art. 20(1)(a). -/
  objectiveReasons : Bool
  /-- Art. 20(1)(b). -/
  sufficientResources : Bool
  /-- Portfolio or risk management is delegated. -/
  portfolioOrRisk : Bool
  /-- Art. 20(1)(c): delegate authorised or registered for asset management and supervised. -/
  authorisedAssetManager : Bool
  /-- Art. 20(1)(c): prior approval of the competent authority otherwise. -/
  priorApproval : Bool
  /-- Art. 20(1)(d): third-country delegate. -/
  thirdCountry : Bool
  /-- Art. 20(1)(d): supervisory cooperation ensured. -/
  cooperation : Bool
  /-- Art. 20(1)(e) and (f): effective supervision and monitoring by the AIFM. -/
  effectiveSupervision : Bool
  /-- Art. 20(2)(a): the delegate is the depositary or its delegate. -/
  depositary : Bool
  /-- Art. 20(2)(b): conflicting interests not functionally separated and disclosed. -/
  unmanagedConflict : Bool
  /-- Art. 20(3): the AIFM would become a letter-box entity. -/
  letterBox : Bool
  /-- Art. 20(6a): marketing by distributors acting on their own behalf. -/
  distributorOwnBehalf : Bool
  deriving Repr

/-- Art. 20(6a): the arrangement is a delegation subject to Art. 20(1) to (6). -/
def Delegation.isDelegation (d : Date) (x : Delegation) : Bool :=
  !(amendApplies d && x.distributorOwnBehalf)

/-- Art. 20(1) to (3): the delegation is permitted. -/
def Delegation.permitted (x : Delegation) : Bool :=
  x.notified && x.objectiveReasons && x.sufficientResources &&
    (!x.portfolioOrRisk ||
      ((x.authorisedAssetManager || x.priorApproval) && (!x.thirdCountry || x.cooperation) &&
        !x.depositary && !x.unmanagedConflict)) &&
    x.effectiveSupervision && !x.letterBox

/-- Art. 20(2)(a): portfolio or risk management is never delegated to the depositary. -/
theorem no_pm_to_depositary (x : Delegation) (h1 : x.portfolioOrRisk = true)
    (h2 : x.depositary = true) : x.permitted = false := by
  unfold Delegation.permitted
  simp [h1, h2]

/-- Art. 20(3): a letter-box structure is never permitted. -/
theorem letterBox_refused (x : Delegation) (h : x.letterBox = true) : x.permitted = false := by
  unfold Delegation.permitted
  simp [h]

/-- Art. 20(4): sub-delegation requires prior consent, prior notification and the conditions of
    paragraph 1 for the sub-delegate (`x`). -/
def subDelegationPermitted (consent notified : Bool) (x : Delegation) : Bool :=
  consent && notified && x.permitted

/-! ## Depositary (Art. 21) -/

/-- Art. 21(3) and (4): kinds of depositary. -/
inductive DepositaryKind where
  /-- Art. 21(3)(a). -/
  | creditInstitution
  /-- Art. 21(3)(b). -/
  | investmentFirm
  /-- Art. 21(3)(c): institution eligible under Art. 23(3) of Directive 2009/65/EC. -/
  | otherEligible
  /-- Art. 21(3) third subparagraph: professional entity. -/
  | professionalEntity
  /-- Art. 21(4)(a): the AIFM itself. -/
  | aifm
  deriving DecidableEq, Repr

/-- Art. 21(3) and (4)(a): the kind is eligible; a professional entity only for AIFs without
    redemption rights for 5 years investing mainly in non-custody assets or for control, where the
    Member State allows it. -/
def DepositaryKind.eligible (k : DepositaryKind) (lockedNonCustody memberStateAllows : Bool) :
    Bool :=
  match k with
  | .creditInstitution | .investmentFirm | .otherEligible => true
  | .professionalEntity => lockedNonCustody && memberStateAllows
  | .aifm => false

/-- Art. 21(4)(b): a prime broker that is counterparty may be depositary only with functional
    separation and disclosed conflicts. -/
def primeBrokerOk (counterparty separated : Bool) : Bool := !counterparty || separated

/-- Art. 21(5a)(b): national depositary market threshold, EUR 50 billion. -/
def depositaryMarketCap : Nat := eur 50000000000

/-- Art. 21(5)(a) and (5a): location of the depositary of an EU AIF on day `d`. -/
def euAifLocationOk (d : Date) (sameMemberState : Bool) (k : DepositaryKind)
    (memberStatePermits reasonedRequest caseByCase : Bool) (nationalMarket : Nat) : Bool :=
  sameMemberState ||
    (amendApplies d && k == .creditInstitution && memberStatePermits && reasonedRequest &&
      caseByCase && decide (nationalMarket ≤ depositaryMarketCap))

/-- Art. 21(6): conditions for a third-country depositary of a non-EU AIF. -/
structure ThirdCountryDepositary where
  /-- Art. 21(6)(a): cooperation arrangements. -/
  cooperation : Bool
  /-- Art. 21(6)(b): equivalent prudential regulation and supervision. -/
  equivalentPrudential : Bool
  /-- Art. 21(6)(c): third country identified as high-risk under Directive (EU) 2015/849, at
      the time of appointment. -/
  highRiskAtAppointment : Bool
  /-- Art. 21(6)(d): OECD-standard tax agreement signed. -/
  taxAgreement : Bool
  /-- Art. 21(6)(d): third country on the EU list of non-cooperative jurisdictions, at the time
      of appointment. -/
  nonCooperativeAtAppointment : Bool
  /-- Art. 21(6)(e): contractual liability and agreement to comply with Art. 21(11). -/
  contractualLiability : Bool
  deriving Repr

/-- Art. 21(6) first subparagraph: the third-country depositary may be appointed. -/
def ThirdCountryDepositary.ok (t : ThirdCountryDepositary) : Bool :=
  t.cooperation && t.equivalentPrudential && !t.highRiskAtAppointment && t.taxAgreement &&
    !t.nonCooperativeAtAppointment && t.contractualLiability

/-- Art. 21(6) second subparagraph: last day to appoint a new depositary when the third country
    is listed after the appointment, two years after the listing (Assumptions). -/
def replacementDeadline (listed : Date) : Nat := Period.lastDay listed (.years 2)

/-- Art. 21(12): the depositary is liable for the loss of a financial instrument in custody
    unless it proves an external event beyond its reasonable control, or (Art. 21(13) and (14)) a
    valid contractual discharge. -/
def liableForLoss (externalEvent validDischarge : Bool) : Bool :=
  !externalEvent && !validDischarge

/-- Art. 21(4)(a): an AIFM never acts as depositary. -/
theorem aifm_not_depositary (a b : Bool) : DepositaryKind.aifm.eligible a b = false := rfl

/-! ## Leverage measures (Art. 25) -/

/-- Art. 25(4): the notification of a leverage measure is made at least 10 working days before it
    takes effect, unless exceptional circumstances. -/
def leverageMeasureNoticeOk (hol : List Date) (notice effect : Date) (exceptional : Bool) : Bool :=
  exceptional ||
    decide (Institutions.AccessToDocuments.addWorkingDays hol notice.toDays 10 ≤ effect.toDays)

/-! ## Control of non-listed companies (Arts. 26, 27 and 30) -/

/-- Art. 26(5): control of a non-listed company, more than 50 % of the voting rights (basis
    points). -/
def control (votingBp : Nat) : Bool := decide (5000 < votingBp)

/-- Art. 26(1) and (2): Arts. 27 to 30 apply to the acquisition of control of a non-listed
    company that is neither an SME nor a real estate special purpose vehicle. -/
def controlSectionApplies (votingBp : Nat) (sme realEstateSpv : Bool) : Bool :=
  control votingBp && !sme && !realEstateSpv

/-- Art. 26(4): for issuers, control follows Art. 5(3) of Directive 2004/25/EC, the national
    takeover threshold (`thresholdBp`, an input); Arts. 28(1) to (3) and 30 then apply. -/
def issuerControl (votingBp thresholdBp : Nat) : Bool := decide (thresholdBp ≤ votingBp)

/-- Art. 27(1): notification thresholds, 10, 20, 30, 50 and 75 % (basis points). -/
def thresholdsBp : List Nat := [1000, 2000, 3000, 5000, 7500]

/-- Helper for Art. 27(1): position of a holding relative to threshold `t`: below (0), at (1),
    above (2). -/
def position (v t : Nat) : Nat := if v < t then 0 else if v = t then 1 else 2

/-- Art. 27(1): moving from `before` to `after` reaches, exceeds or falls below threshold `t`
    (Assumptions). -/
def crosses (before after t : Nat) : Bool := decide (position before t ≠ position after t)

/-- Art. 27(1) and 26(2), (3): a notification of voting rights is due. -/
def mustNotify (before after : Nat) (sme realEstateSpv : Bool) : Bool :=
  !sme && !realEstateSpv && thresholdsBp.any (crosses before after)

/-- Art. 27(1): crossing is symmetric, acquiring and disposing are treated alike. -/
theorem crosses_symm (b a t : Nat) : crosses b a t = crosses a b t := by
  unfold crosses
  exact decide_eq_decide.mpr ⟨fun h e => h e.symm, fun h e => h e.symm⟩

/-- Art. 27(1): notification duties are the same upwards and downwards. -/
theorem mustNotify_symm (b a : Nat) (s r : Bool) : mustNotify b a s r = mustNotify a b s r := by
  unfold mustNotify
  have : crosses b a = crosses a b := funext (crosses_symm b a)
  rw [this]

/-- Art. 27(1): no change of holding, no notification. -/
theorem mustNotify_self (a : Nat) (s r : Bool) : mustNotify a a s r = false := by
  unfold mustNotify
  have : thresholdsBp.any (crosses a a) = false := by
    rw [List.any_eq_false]
    intro t _
    simp [crosses]
  simp [this]

/-- Helper for Art. 27(1): above the threshold. -/
theorem position_above {v t : Nat} (h : t < v) : position v t = 2 := by
  have h1 : ¬ v < t := by omega
  have h2 : ¬ v = t := by omega
  simp [position, h1, h2]

/-- Helper for Art. 27(1): at or below the threshold. -/
theorem position_le {v t : Nat} (h : v ≤ t) : position v t ≠ 2 := by
  unfold position
  by_cases h1 : v < t
  · simp [h1]
  · have h2 : v = t := by omega
    simp [h2]

/-- Arts. 26(5) and 27(1): acquiring control of a company in scope always triggers the 50 %
    notification. -/
theorem control_notified {b a : Nat} (hb : control b = false) (ha : control a = true) :
    mustNotify b a false false = true := by
  unfold control at hb ha
  have hb' : b ≤ 5000 := by simpa using hb
  have ha' : 5000 < a := by simpa using ha
  unfold mustNotify
  simp only [Bool.not_false, Bool.true_and]
  exact List.any_eq_true.mpr ⟨5000, by decide,
    decide_eq_true (fun e => position_le hb' (e.trans (position_above ha')))⟩

/-- Art. 27(1) and 26(2): counterexample, an SME is outside the section whatever the holding. -/
theorem sme_no_notification (b a : Nat) (r : Bool) : mustNotify b a true r = false := by
  simp [mustNotify]

/-- Art. 27(5): last day for the notification, 10 working days after the threshold is crossed or
    control acquired. -/
def notificationDeadline (hol : List Date) (event : Date) : Nat :=
  Institutions.AccessToDocuments.addWorkingDays hol event.toDays 10

/-- Art. 27(5): the notification deadline is a working day. -/
theorem notificationDeadline_isWorking (hol : List Date) (e : Date) :
    isWorkingDay hol (notificationDeadline hol e) = true :=
  Institutions.AccessToDocuments.addWorkingDays_isWorking hol _ 9

/-- Art. 27(5): at least ten calendar days are available. -/
theorem notificationDeadline_after (hol : List Date) (e : Date) :
    e.toDays + 10 ≤ notificationDeadline hol e :=
  Institutions.AccessToDocuments.le_addWorkingDays hol _ 10

/-- Art. 30(1): day `d` is within the 24 months following the acquisition of control
    (Reg 1182/71, Assumptions). -/
def strippingWindow (acquired d : Date) : Bool :=
  decide (acquired ≤ d) && decide (d.toDays ≤ Period.lastDay acquired (.months 24))

/-- Art. 30(2): accounts of the controlled company relevant to distributions. -/
structure Accounts where
  /-- Net assets in the last annual accounts. -/
  netAssets : Nat
  /-- Subscribed capital. -/
  subscribedCapital : Nat
  /-- Uncalled subscribed capital not shown in the balance sheet (deducted). -/
  uncalledNotShown : Nat
  /-- Reserves that may not be distributed under the law or the statutes. -/
  undistributableReserves : Nat
  /-- Profits of the last financial year. -/
  profits : Nat
  /-- Profits brought forward. -/
  profitsBroughtForward : Nat
  /-- Reserves available for distribution. -/
  availableReserves : Nat
  /-- Losses brought forward. -/
  lossesBroughtForward : Nat
  /-- Sums placed to reserve under the law or the statutes. -/
  placedToReserve : Nat
  deriving Repr

/-- Art. 30(2)(a): subscribed capital (less uncalled capital not shown) plus undistributable
    reserves. -/
def Accounts.floor (c : Accounts) : Nat :=
  c.subscribedCapital - c.uncalledNotShown + c.undistributableReserves

/-- Art. 30(2)(b): amount available for distribution. -/
def Accounts.distributable (c : Accounts) : Nat :=
  c.profits + c.profitsBroughtForward + c.availableReserves - c.lossesBroughtForward -
    c.placedToReserve

/-- Art. 30(2)(a) and (b): a distribution of `amount` is caught. -/
def Accounts.caught (c : Accounts) (amount : Nat) : Bool :=
  decide (c.netAssets < c.floor + amount) || decide (c.distributable < amount)

/-- Art. 30(2)(c): an acquisition of own shares of `amount` is caught if it brings net assets
    below the floor of point (a). -/
def Accounts.ownSharesCaught (c : Accounts) (amount : Nat) : Bool :=
  decide (c.netAssets < c.floor + amount)

/-- Art. 30(1): the AIFM may facilitate, support or vote for the operation on day `d`. -/
def mayFacilitate (acquired d : Date) (c : Accounts) (amount : Nat) : Bool :=
  !(strippingWindow acquired d && c.caught amount)

/-- Art. 30(3)(b): a capital reduction to offset losses or fund a non-distributable reserve is
    not caught if the reserve is at most 10 % of the reduced subscribed capital. -/
def lossOffsetExempt (reserveAfter reducedCapital : Nat) : Bool :=
  decide (reserveAfter * 10 ≤ reducedCapital)

/-- Art. 30(1): outside the 24-month window every operation may be facilitated. -/
theorem mayFacilitate_outside {a d : Date} (h : strippingWindow a d = false) (c : Accounts)
    (x : Nat) : mayFacilitate a d c x = true := by
  simp [mayFacilitate, h]

/-- Art. 30(2): a distribution within profits that keeps net assets above the floor is not
    caught. -/
theorem small_distribution_ok (c : Accounts) (x : Nat) (h1 : c.floor + x ≤ c.netAssets)
    (h2 : x ≤ c.distributable) : c.caught x = false := by
  unfold Accounts.caught
  have e1 : decide (c.netAssets < c.floor + x) = false := decide_eq_false (by omega)
  have e2 : decide (c.distributable < x) = false := decide_eq_false (by omega)
  rw [e1, e2]; rfl

/-! ## Marketing (Arts. 31 and 32) -/

/-- Art. 31(3): last day for the home authority to decide on marketing in the home Member State,
    20 working days after the complete notification file. -/
def homeMarketingDeadline (hol : List Date) (receipt : Date) : Nat :=
  Institutions.AccessToDocuments.addWorkingDays hol receipt.toDays 20

/-- Art. 32(3): last day for the home authority to transmit the complete notification file to
    the host Member States, 20 working days after receipt. -/
def passportTransmissionDeadline (hol : List Date) (receipt : Date) : Nat :=
  Institutions.AccessToDocuments.addWorkingDays hol receipt.toDays 20

/-- Art. 32(7) second subparagraph: last day to tell the AIFM not to implement a planned change,
    15 working days after receipt of all the information. -/
def changeObjectionDeadline (hol : List Date) (receipt : Date) : Nat :=
  Institutions.AccessToDocuments.addWorkingDays hol receipt.toDays 15

/-- Art. 32(7) first subparagraph: a planned change is notified at least 1 month before it is
    implemented (same rule as UCITS Art. 93(8), reused). -/
def changeNoticeTimely (notice implementation : Date) : Bool :=
  UCITS.changeNoticeTimely notice implementation

/-- Art. 32(3): the transmission deadline is a working day. -/
theorem passportTransmission_isWorking (hol : List Date) (r : Date) :
    isWorkingDay hol (passportTransmissionDeadline hol r) = true :=
  Institutions.AccessToDocuments.addWorkingDays_isWorking hol _ 19

/-- Art. 32(3): at least twenty calendar days are available. -/
theorem passportTransmission_after (hol : List Date) (r : Date) :
    r.toDays + 20 ≤ passportTransmissionDeadline hol r :=
  Institutions.AccessToDocuments.le_addWorkingDays hol _ 20

/-- Art. 32(3) and (7): for the same receipt day the 15-working-day objection period ends no later
    than the 20-working-day transmission period. -/
theorem objection_le_transmission (hol : List Date) (r : Date) :
    changeObjectionDeadline hol r ≤ passportTransmissionDeadline hol r :=
  Institutions.AccessToDocuments.addWorkingDays_mono hol _ (by decide)

/-- Art. 71 of 32011L0061: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art71Addressees : List String := ["Member States"]

end EuLaw.Finance.AIFMD

import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Transparency Directive 2004/109/EC (partial)

Directive 2004/109/EC of the European Parliament and of the Council of 15 December 2004 on the
harmonisation of transparency requirements in relation to information about issuers whose
securities are admitted to trading on a regulated market, OJ L 390, 31.12.2004, p. 38,
ELI http://data.europa.eu/eli/dir/2004/109/oj.

## Version used

Consolidated version 02004L0109-20240109 (CELLAR), which incorporates Directive 2008/22/EC,
Directive 2010/73/EU, Directive 2010/78/EU (ESMA), Directive 2013/50/EU (the 2013 reform: ten
years of availability, Arts. 13 and 13a on financial instruments, the sanctions of Arts. 28a to
28d, the home Member State rules of Art. 2(1)(i)), Regulation (EU) 2021/337 (single electronic
reporting format, Art. 4(7) second subparagraph), Directive (EU) 2022/2464 (CSRD: Art. 2(1)(r),
sustainability statements and assurance in Art. 4) and Directive (EU) 2023/2864 (ESAP, Art. 21a).
CELLAR records no amending act later than 2023/2864. The Listing Act package (Regulation (EU)
2024/2809, Directive (EU) 2024/2811) amends the Prospectus Regulation, MAR, MiFID II and repeals
Directive 2001/34/EC, but does not amend this Directive. The text as consolidated on 9 January
2024 is therefore the text applicable on 11 December 2026.

## Checked figures and rules

* Art. 2(1)(i)(i): issuers of shares, or of debt securities with a denomination per unit below
  EUR 1 000: home Member State is the Member State of the registered office (Union issuer) or the
  one chosen among the Member States of admission (third-country issuer); the latter choice stays
  valid unless a new choice is made under point (iii).
* Art. 2(1)(i)(ii): other issuers choose among the Member State of the registered office and the
  Member States of admission; the choice stays valid for at least three years, unless the
  securities are no longer admitted anywhere in the Union or the issuer falls under (i) or (iii).
* Art. 2(1)(i), third subparagraph: without disclosure of the choice within three months of
  first admission, every Member State of admission is a home Member State until a single choice
  is made and disclosed; fourth subparagraph: for issuers already admitted, the three months start
  on 27 November 2015.
* Art. 4(1): annual financial report at the latest four months after the end of the financial
  year, available for at least 10 years; Art. 4(2) and (4): content, audit report and (CSRD)
  sustainability assurance report; Art. 4(7): single electronic reporting format for financial
  years beginning on or after 1 January 2020 (2021 where the Member State delayed it).
* Art. 5(1): half-yearly financial report at the latest three months after the end of the first
  six months, available for at least 10 years.
* Art. 8(1): Arts. 4 and 5 do not apply to States, regional and local authorities, public
  international bodies, the ECB, the EFSF and similar mechanisms, national central banks, nor to
  issuers exclusively of debt securities with a denomination of at least EUR 100 000; Art. 8(4):
  EUR 50 000 for debt admitted before 31 December 2010 while outstanding; Art. 8(2): Member State
  option for credit institutions below EUR 100 000 000 of continuous debt; Art. 8(3): option for
  existing issuers of State-guaranteed debt.
* Art. 9(1): thresholds 5, 10, 15, 20, 25, 30, 50 and 75 % of voting rights, reached, exceeded
  or fallen below; voting rights counted on all voting shares even if suspended; Art. 9(2):
  passive crossings; Art. 9(3): one-third instead of 30 % and two-thirds instead of 75 %;
  Art. 9(4) to (6a): clearing and settlement, custodians, market makers (5 % only), trading book
  up to 5 %, stabilisation.
* Art. 10(a) to (h): voting rights attributed to a person.
* Art. 12(2): notification to the issuer within four trading days; Art. 12(6): the issuer makes
  it public within three trading days of receipt.
* Art. 13(1), (1a), (1b): financial instruments, full notional for physical settlement,
  delta-adjusted for cash settlement only, long positions only, no netting.
* Art. 13a(1): aggregation of shares and financial instruments against the Art. 9(1)
  thresholds; breakdown of the notification.
* Art. 14(1): own shares, 5 % and 10 %, four trading days.
* Art. 15: total voting rights at the end of each month in which it changed.
* Art. 28a: breaches; Art. 28b(1)(c): legal entities up to EUR 10 000 000 or 5 % of total
  annual turnover, natural persons up to EUR 2 000 000, or twice the profits gained or losses
  avoided, whichever is higher; Art. 28b(2): suspension of voting rights for holdings breaches.
* Art. 31(1): transposition by 20 January 2007; Art. 34: entry into force on the twentieth day
  following publication (OJ of 31 December 2004).

## Assumptions

* Trading days (Art. 12(2), (6), Art. 14(1)) are approximated by working days: Monday to Friday
  minus a supplied list of holidays (`addWorkingDays`); the calendar of trading days of the
  Member State concerned is passed as `hol`. Counting starts the day after the triggering day.
* Art. 28b(1)(c)(i): "whichever is higher" is read as the maximum of EUR 10 000 000, 5 % of the
  turnover and twice the profit gained or loss avoided (where determinable).
* Art. 4(6) and Art. 5(6) still mention a "five-year period": a remnant of the original text; the
  operative period is the 10 years of Arts. 4(1) and 5(1) as amended by Directive 2013/50/EU.
* Art. 9(5): the market maker exemption removes only the 5 % threshold.
* Art. 9(6): trading book voting rights are excluded only while they do not exceed 5 % and are
  not exercised; above 5 % all of them count.
* Lower or additional national thresholds (Art. 3(1a)(i)) are not modelled.
* Qualitative content requirements (Art. 4(2), Art. 12(1)) are Boolean inputs.

Not modelled: Arts. 16 to 27b (information to holders, dissemination, third-country
equivalence, competent authorities), Arts. 28c, 28d, 29, 30, the ESAP filing of Art. 21a.
-/

namespace EuLaw.Finance.Transparency

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments

/-- Amount in euro, expressed in cents (Art. 28b, Art. 8, Art. 2(1)(i)). -/
def eur (n : Nat) : Nat := n * 100

/-! ## Dates (Arts. 31 and 34) -/

/-- Publication in the Official Journal, OJ L 390, 31.12.2004 (Art. 34). -/
def published : Date := ⟨2004, 12, 31⟩

/-- Entry into force on the twentieth day following publication (Art. 34). -/
def entryIntoForce : Date := ⟨2005, 1, 20⟩

/-- Art. 34: twentieth day following publication, computed with the Official Journal helper. -/
theorem entryIntoForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = entryIntoForce := by
  decide

/-- Transposition deadline (Art. 31(1)). -/
def transpositionDeadline : Date := ⟨2007, 1, 20⟩

/-! ## Home Member State (Art. 2(1)(i)) -/

/-- A Member State, identified by a number (Art. 2(1)(i)). -/
abbrev MemberState := Nat

/-- Denomination limit of point (i) of Art. 2(1)(i): EUR 1 000, in cents. -/
def smallDenominationLimit : Nat := eur 1000

/-- An issuer for the purposes of Art. 2(1)(i). -/
structure Issuer where
  /-- The issuer has shares admitted to trading. -/
  shares : Bool
  /-- Smallest denomination per unit of its debt securities, EUR cents (equivalent at issue). -/
  minDenomination : Nat
  /-- Member State of the registered office, `none` for an issuer incorporated in a third
      country. -/
  registeredOffice : Option MemberState
  /-- Member States where its securities are admitted to trading on a regulated market. -/
  admittedIn : List MemberState
  deriving DecidableEq, Repr

/-- Art. 2(1)(i)(i): issuer of shares, or of debt securities with a denomination per unit below
    EUR 1 000. -/
def Issuer.pointI (i : Issuer) : Bool :=
  i.shares || decide (i.minDenomination < smallDenominationLimit)

/-- Art. 2(1)(i)(i) and (ii): the Member States among which the home Member State lies. A Union
    issuer under point (i) has no choice; a third-country issuer under point (i) chooses among the
    Member States of admission; any other issuer (point (ii)) chooses among the Member State of
    the registered office and those of admission. -/
def Issuer.eligibleHomes (i : Issuer) : List MemberState :=
  if i.pointI then
    match i.registeredOffice with
    | some m => [m]
    | none => i.admittedIn
  else i.registeredOffice.toList ++ i.admittedIn

/-- Art. 2(1)(i): a choice of home Member State is valid if it lies among the eligible ones. -/
def Issuer.validChoice (i : Issuer) (m : MemberState) : Bool := i.eligibleHomes.contains m

/-- Art. 2(1)(i)(i) first indent: a Union issuer of shares has its registered office as its only
    possible home Member State. -/
theorem union_share_issuer_home (i : Issuer) (m : MemberState) (hs : i.shares = true)
    (hr : i.registeredOffice = some m) : i.eligibleHomes = [m] := by
  simp [Issuer.eligibleHomes, Issuer.pointI, hs, hr]

/-- End of the minimum three-year validity of a choice under Art. 2(1)(i)(ii). -/
def choiceLockEnd (chosen : Date) : Date := chosen.addMonths 36

/-- Art. 2(1)(i)(ii): a point (ii) issuer may change its choice after three years, or earlier if
    its securities are no longer admitted to trading on any regulated market in the Union or it
    becomes covered by point (i) or (iii). -/
def mayChangeChoiceII (chosen today : Date) (delistedEverywhere becameIorIII : Bool) : Bool :=
  delistedEverywhere || becameIorIII || decide (choiceLockEnd chosen ≤ today)

/-- Art. 2(1)(i)(i) second indent: a third-country issuer's choice stays valid unless it makes a
    new choice under point (iii), which requires that its securities are no longer admitted in the
    home Member State and are admitted in another one. -/
def mayChangeChoiceThirdCountry (delistedInHome admittedElsewhere : Bool) : Bool :=
  delistedInHome && admittedElsewhere

/-- Art. 2(1)(i)(ii): before three years have elapsed, and without a listed event, the choice
    cannot be changed. -/
theorem choiceII_locked (chosen today : Date) (h : today < choiceLockEnd chosen) :
    mayChangeChoiceII chosen today false false = false := by
  have : ¬ (choiceLockEnd chosen ≤ today) := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [mayChangeChoiceII, this]

/-- Art. 2(1)(i), fourth subparagraph: start of the three-month period for issuers already
    admitted to trading: 27 November 2015. -/
def disclosureTransitionStart : Date := ⟨2015, 11, 27⟩

/-- Art. 2(1)(i), third and fourth subparagraphs: last day to disclose the choice of home Member
    State, three months after first admission (or after 27 November 2015 for issuers admitted
    earlier). -/
def disclosureDeadline (firstAdmission : Date) : Date :=
  (if firstAdmission.toDays < disclosureTransitionStart.toDays then disclosureTransitionStart
   else firstAdmission).addMonths 3

/-- Art. 2(1)(i), third subparagraph: home Member State(s) of a third-country (point (i)) or
    point (ii) issuer on day `asOf`, given its disclosed choice (Member State, date of disclosure).
    Once a valid choice is disclosed it alone counts; without disclosure, after the three-month
    period every Member State of admission is a home Member State; `[]` means that the period is
    still running. A Union point (i) issuer always has its registered office. -/
def homeStates (i : Issuer) (choice : Option (MemberState × Date)) (firstAdmission asOf : Date) :
    List MemberState :=
  match i.pointI, i.registeredOffice with
  | true, some m => [m]
  | _, _ =>
    match choice with
    | some (m, d) =>
      if i.validChoice m && decide (d ≤ asOf) then [m]
      else if disclosureDeadline firstAdmission < asOf then i.admittedIn else []
    | none => if disclosureDeadline firstAdmission < asOf then i.admittedIn else []

/-! ## Periodic information (Arts. 4, 5 and 8) -/

/-- Art. 4(1): latest day to make the annual financial report public, four months after the end
    of the financial year. -/
def annualReportDeadline (fyEnd : Date) : Date := fyEnd.addMonths 4

/-- Art. 5(1): latest day to make the half-yearly report public, three months after the end of
    the first six months of the financial year. -/
def halfYearlyReportDeadline (h1End : Date) : Date := h1End.addMonths 3

/-- Arts. 4(1) and 5(1): the report remains publicly available for at least 10 years. -/
def availableUntil (publication : Date) : Date := publication.addMonths 120

/-- Art. 4(1): the deadline never precedes the end of the financial year. -/
theorem fyEnd_le_annualDeadline {d : Date} (hd : d.Valid) : d ≤ annualReportDeadline d :=
  Date.toDays_le_addMonths hd 4

/-- Art. 4(1): a later financial year end never gives an earlier deadline. -/
theorem annualDeadline_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    annualReportDeadline a ≤ annualReportDeadline b :=
  Date.addMonths_mono ha hb h 4

/-- Art. 5(1): the half-yearly deadline never precedes the end of the half-year. -/
theorem h1End_le_halfYearlyDeadline {d : Date} (hd : d.Valid) : d ≤ halfYearlyReportDeadline d :=
  Date.toDays_le_addMonths hd 3

/-- Art. 8(1)(a): kind of issuer. -/
inductive IssuerType where
  /-- A State. -/
  | state
  /-- A regional or local authority of a State. -/
  | regionalOrLocal
  /-- A public international body of which at least one Member State is a member. -/
  | publicInternational
  /-- The European Central Bank. -/
  | ecb
  /-- The EFSF or another euro area financial stability mechanism. -/
  | stabilityMechanism
  /-- A national central bank of a Member State. -/
  | nationalCentralBank
  /-- Any other issuer. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8(1)(a): public issuers exempt from Arts. 4 and 5, whether or not they issue shares. -/
def IssuerType.publicExempt : IssuerType → Bool
  | .other => false
  | _ => true

/-- Wholesale debt threshold of Art. 8(1)(b): EUR 100 000, in cents. -/
def wholesaleDenomination : Nat := eur 100000

/-- Grandfathered wholesale threshold of Art. 8(4): EUR 50 000, in cents. -/
def legacyWholesaleDenomination : Nat := eur 50000

/-- Art. 8(2) ceiling of debt securities of a credit institution: EUR 100 000 000, in cents. -/
def creditInstitutionDebtCeiling : Nat := eur 100000000

/-- Facts relevant to the Art. 8 exemptions. -/
structure PeriodicProfile where
  /-- Kind of issuer (Art. 8(1)(a)). -/
  type : IssuerType
  /-- Issuer exclusively of debt securities admitted to trading (Art. 8(1)(b), (4)). -/
  onlyDebt : Bool
  /-- Smallest denomination per unit, EUR cents (equivalent at issue). -/
  minDenomination : Nat
  /-- All its debt securities were admitted before 31 December 2010 and are outstanding
      (Art. 8(4)). -/
  admittedBefore2011 : Bool
  /-- Credit institution whose shares are not admitted, issuing debt only in a continuous or
      repeated manner, without a prospectus under Directive 2003/71/EC (Art. 8(2)). -/
  creditInstitutionContinuousDebt : Bool
  /-- Total nominal amount of those debt securities, EUR cents (Art. 8(2)). -/
  totalNominal : Nat
  /-- Issuer existing when Directive 2003/71/EC entered into force issuing only debt guaranteed
      by the home Member State or its authorities (Art. 8(3)). -/
  existingGuaranteedDebt : Bool
  deriving DecidableEq, Repr

/-- Member State options of Art. 8(2) and (3). -/
structure Art8Options where
  /-- Art. 8(2) option taken. -/
  creditInstitutions : Bool
  /-- Art. 8(3) option taken. -/
  guaranteedDebt : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1) and (4): Arts. 4 and 5 do not apply. -/
def PeriodicProfile.exemptFromArts4And5 (p : PeriodicProfile) : Bool :=
  p.type.publicExempt
  || (p.onlyDebt && decide (wholesaleDenomination ≤ p.minDenomination))
  || (p.onlyDebt && p.admittedBefore2011 && decide (legacyWholesaleDenomination ≤ p.minDenomination))

/-- Art. 4(1) and Art. 8: an annual financial report is required. -/
def PeriodicProfile.annualRequired (p : PeriodicProfile) : Bool := !p.exemptFromArts4And5

/-- Art. 5(1) and Art. 8(1) to (4): a half-yearly financial report is required. -/
def PeriodicProfile.halfYearlyRequired (p : PeriodicProfile) (o : Art8Options) : Bool :=
  p.annualRequired
  && !(o.creditInstitutions && p.creditInstitutionContinuousDebt
        && decide (p.totalNominal < creditInstitutionDebtCeiling))
  && !(o.guaranteedDebt && p.existingGuaranteedDebt)

/-- Art. 8: every issuer owing a half-yearly report also owes an annual report. -/
theorem halfYearly_implies_annual (p : PeriodicProfile) (o : Art8Options)
    (h : p.halfYearlyRequired o = true) : p.annualRequired = true := by
  simp only [PeriodicProfile.halfYearlyRequired, Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 8(1)(b): an issuer exclusively of debt with a denomination of at least EUR 100 000 owes
    neither report. -/
theorem wholesale_debt_exempt (p : PeriodicProfile) (hd : p.onlyDebt = true)
    (hm : wholesaleDenomination ≤ p.minDenomination) : p.annualRequired = false := by
  simp [PeriodicProfile.annualRequired, PeriodicProfile.exemptFromArts4And5, hd, hm]

/-- Art. 4(2), (4) and (5): content of the annual financial report (Boolean inputs). -/
structure AnnualReport where
  /-- Audited financial statements (Art. 4(2)(a), (3)). -/
  auditedStatements : Bool
  /-- Management report (Art. 4(2)(b), (5)), including sustainability reporting where due. -/
  managementReport : Bool
  /-- Responsibility statements of the persons responsible (Art. 4(2)(c)). -/
  responsibilityStatement : Bool
  /-- Audit report disclosed in full (Art. 4(4), third subparagraph). -/
  auditReportDisclosed : Bool
  /-- Assurance report on sustainability reporting disclosed in full (Art. 4(4), fifth
      subparagraph, added by Directive (EU) 2022/2464). -/
  sustainabilityAssuranceDisclosed : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2) and (4): the annual financial report is complete; the sustainability assurance
    report is needed only where the issuer must report on sustainability. -/
def AnnualReport.complete (r : AnnualReport) (sustainabilityReporting : Bool) : Bool :=
  r.auditedStatements && r.managementReport && r.responsibilityStatement && r.auditReportDisclosed
  && (!sustainabilityReporting || r.sustainabilityAssuranceDisclosed)

/-- Art. 4(7): the single electronic reporting format (ESEF) is required for the financial year
    starting on `fyStart`: from 1 January 2020, or 1 January 2021 where the Member State notified
    the delay. -/
def esefRequired (fyStart : Date) (memberStateDelay : Bool) : Bool :=
  decide ((⟨if memberStateDelay then 2021 else 2020, 1, 1⟩ : Date) ≤ fyStart)

/-! ## Major holdings: thresholds (Art. 9) -/

/-- A threshold as a fraction `num / den` of the voting rights (Art. 9(1), (3)). -/
structure Threshold where
  /-- Numerator. -/
  num : Nat
  /-- Denominator. -/
  den : Nat
  deriving DecidableEq, Repr

/-- A threshold of `n` % (Art. 9(1)). -/
def pct (n : Nat) : Threshold := ⟨n, 100⟩

/-- Art. 9(3)(a): one-third. -/
def oneThird : Threshold := ⟨1, 3⟩

/-- Art. 9(3)(b): two-thirds. -/
def twoThirds : Threshold := ⟨2, 3⟩

/-- Member State options of Art. 9(3). -/
structure ThresholdOptions where
  /-- One-third applied instead of 30 % (Art. 9(3)(a)). -/
  oneThirdFor30 : Bool
  /-- Two-thirds applied instead of 75 % (Art. 9(3)(b)). -/
  twoThirdsFor75 : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1): the default thresholds, no option taken. -/
def noOptions : ThresholdOptions := ⟨false, false⟩

/-- Art. 9(1) and (3): the notification thresholds of the home Member State. -/
def thresholds (o : ThresholdOptions) : List Threshold :=
  [pct 5, pct 10, pct 15, pct 20, pct 25, if o.oneThirdFor30 then oneThird else pct 30,
   pct 50, if o.twoThirdsFor75 then twoThirds else pct 75]

/-- Helper for Art. 9(1): strict order of fractions (denominators positive). -/
def Threshold.lt (a b : Threshold) : Bool := a.num * b.den < b.num * a.den

/-- Helper for Art. 9(1): a list of thresholds is strictly increasing. -/
def strictlyIncreasing : List Threshold → Bool
  | a :: b :: rest => a.lt b && strictlyIncreasing (b :: rest)
  | _ => true

/-- Art. 9(1) and (3): whatever options the Member State takes, the thresholds are strictly
    increasing and there are eight of them. -/
theorem thresholds_ordered (o : ThresholdOptions) :
    strictlyIncreasing (thresholds o) = true ∧ (thresholds o).length = 8 := by
  cases o with
  | mk a b => cases a <;> cases b <;> decide

/-- A holding: voting rights held out of the total voting rights of the issuer (Art. 9(1), second
    subparagraph: all voting shares count, even if the exercise is suspended). -/
structure Position where
  /-- Voting rights attributed to the person. -/
  votes : Nat
  /-- Total voting rights of the issuer (Art. 15). -/
  total : Nat
  deriving DecidableEq, Repr

/-- Art. 9(1): the proportion reaches or exceeds the threshold. -/
def Threshold.reachedBy (t : Threshold) (p : Position) : Bool := t.num * p.total ≤ p.votes * t.den

/-- Art. 9(1), (2): the threshold is crossed in either direction between two positions (reached
    or exceeded, or fallen below). -/
def crossed (t : Threshold) (before after : Position) : Bool :=
  t.reachedBy before != t.reachedBy after

/-- Art. 9(1), (2): a notification is due if some threshold is crossed. -/
def mustNotify (ths : List Threshold) (before after : Position) : Bool :=
  ths.any (fun t => crossed t before after)

/-- Art. 9(1): reaching or exceeding a threshold triggers a notification. -/
theorem acquisition_triggers (ths : List Threshold) (t : Threshold) (ht : t ∈ ths)
    (before after : Position) (h1 : t.reachedBy before = false) (h2 : t.reachedBy after = true) :
    mustNotify ths before after = true :=
  List.any_eq_true.mpr ⟨t, ht, by simp [crossed, h1, h2]⟩

/-- Art. 9(1): falling below a threshold triggers a notification. -/
theorem disposal_triggers (ths : List Threshold) (t : Threshold) (ht : t ∈ ths)
    (before after : Position) (h1 : t.reachedBy before = true) (h2 : t.reachedBy after = false) :
    mustNotify ths before after = true :=
  List.any_eq_true.mpr ⟨t, ht, by simp [crossed, h1, h2]⟩

/-- Art. 9(1): the duty is symmetric, an acquisition and the reverse disposal trigger alike. -/
theorem mustNotify_symm (ths : List Threshold) (a b : Position) :
    mustNotify ths a b = mustNotify ths b a := by
  unfold mustNotify crossed
  induction ths with
  | nil => rfl
  | cons t ts ih =>
    rw [List.any_cons, List.any_cons, ih]
    cases t.reachedBy a <;> cases t.reachedBy b <;> rfl

/-- Art. 9(1): no change in position, no notification. -/
theorem no_change_no_notification (ths : List Threshold) (p : Position) :
    mustNotify ths p p = false := by
  unfold mustNotify crossed
  induction ths with
  | nil => rfl
  | cons t ts ih => rw [List.any_cons, ih]; cases t.reachedBy p <;> rfl

/-- Counterexample to "a large change must be notified" (Art. 9(1)): going from 6 % to 9.9 %
    crosses nothing, while going from 9.9 % to 10 % must be notified. -/
theorem size_of_change_irrelevant :
    mustNotify (thresholds noOptions) ⟨600, 10000⟩ ⟨990, 10000⟩ = false ∧
    mustNotify (thresholds noOptions) ⟨990, 10000⟩ ⟨1000, 10000⟩ = true := by
  decide

/-- Art. 9(2): a passive crossing. With unchanged holdings of 1 000 voting rights, a capital
    increase from 10 000 to 12 500 voting rights brings the holder below 10 %. -/
theorem passive_crossing :
    mustNotify (thresholds noOptions) ⟨1000, 10000⟩ ⟨1000, 12500⟩ = true := by
  decide

/-- Art. 9(3): the national option matters. Going from 31 % to 34 % is notified under one-third
    but not under the default 30 % threshold. -/
theorem oneThird_option_matters :
    mustNotify (thresholds noOptions) ⟨31, 100⟩ ⟨34, 100⟩ = false ∧
    mustNotify (thresholds ⟨true, false⟩) ⟨31, 100⟩ ⟨34, 100⟩ = true := by
  decide

/-! ## Votes counted (Arts. 9(4) to (6a) and 10) -/

/-- Art. 10(a) to (h): grounds on which voting rights are attributed to a person. -/
inductive Art10Ground where
  /-- (a) Agreement on a lasting common policy (acting in concert). -/
  | concert
  /-- (b) Temporary transfer of voting rights for consideration. -/
  | temporaryTransfer
  /-- (c) Shares lodged as collateral, where the collateral taker controls the voting rights and
      declares its intention to exercise them. -/
  | collateral
  /-- (d) Life interest. -/
  | lifeInterest
  /-- (e) Held by a controlled undertaking. -/
  | controlledUndertaking
  /-- (f) Shares deposited, exercisable at discretion. -/
  | deposit
  /-- (g) Held by a third party in its own name on behalf of the person. -/
  | nominee
  /-- (h) Discretionary proxy. -/
  | proxy
  deriving DecidableEq, Repr

/-- Holdings of one person in one issuer (Arts. 9 and 10). -/
structure Holdings where
  /-- Shares held as shareholder (Art. 2(1)(e)), voting rights. -/
  direct : Nat
  /-- Voting rights attributed under Art. 10, by ground. -/
  attributed : List (Art10Ground × Nat)
  /-- Voting rights in shares acquired for clearing and settlement within the short settlement
      cycle, or held as custodian on instructions only (Art. 9(4)). -/
  clearingOrCustody : Nat
  /-- Voting rights in the trading book of a credit institution or investment firm
      (Art. 9(6)). -/
  tradingBook : Nat
  /-- Trading book voting rights exercised or used to intervene in management (Art. 9(6)(b)). -/
  tradingBookUsed : Bool
  /-- Voting rights in shares acquired for stabilisation and not exercised (Art. 9(6a)). -/
  stabilisation : Nat
  deriving DecidableEq, Repr

/-- Art. 10: sum of the voting rights attributed on the listed grounds. -/
def attributedVotes (l : List (Art10Ground × Nat)) : Nat := l.foldr (fun g acc => g.2 + acc) 0

/-- Art. 9(6): trading book voting rights are disregarded if they do not exceed 5 % and are not
    used. -/
def tradingBookExempt (h : Holdings) (total : Nat) : Bool :=
  decide (h.tradingBook * 100 ≤ 5 * total) && !h.tradingBookUsed

/-- Arts. 9 and 10: voting rights counted for the notification; clearing, custody (Art. 9(4))
    and stabilisation (Art. 9(6a)) shares are left out, and the trading book under Art. 9(6). -/
def countedVotes (h : Holdings) (total : Nat) : Nat :=
  h.direct + attributedVotes h.attributed + (if tradingBookExempt h total then 0 else h.tradingBook)

/-- Arts. 9(4) and 9(6a): clearing, custody and stabilisation shares never change the count. -/
theorem clearing_irrelevant (h : Holdings) (total n s : Nat) :
    countedVotes { h with clearingOrCustody := n, stabilisation := s } total = countedVotes h total :=
  rfl

/-- Art. 9(6): crossing 5 % in the trading book brings the whole trading book into the count. -/
theorem tradingBook_above_five (h : Holdings) (total : Nat) (hx : 5 * total < h.tradingBook * 100) :
    countedVotes h total = h.direct + attributedVotes h.attributed + h.tradingBook := by
  have : tradingBookExempt h total = false := by
    simp [tradingBookExempt]; omega
  simp [countedVotes, this]

/-- Art. 9(5): thresholds applying to a qualifying market maker (authorised under MiFID, not
    intervening in management): all but 5 %. -/
def thresholdsFor (ths : List Threshold) (marketMaker : Bool) : List Threshold :=
  if marketMaker then ths.filter (fun t => t != pct 5) else ths

/-- Art. 9(5): a market maker crossing 10 % must still notify. -/
theorem marketMaker_ten_percent :
    mustNotify (thresholdsFor (thresholds noOptions) true) ⟨900, 10000⟩ ⟨1100, 10000⟩ = true ∧
    mustNotify (thresholdsFor (thresholds noOptions) true) ⟨400, 10000⟩ ⟨600, 10000⟩ = false := by
  decide

/-! ## Financial instruments and aggregation (Arts. 13 and 13a) -/

/-- Art. 13(1): settlement of a financial instrument. -/
inductive Settlement where
  /-- Physical settlement possible (Art. 13(1)(a), or (b) with physical settlement). -/
  | physical
  /-- Exclusively cash settlement (Art. 13(1)(b), (1a)). -/
  | cashOnly
  deriving DecidableEq, Repr

/-- Art. 13(1b): a financial instrument referenced to voting shares of the issuer. -/
structure Instrument where
  /-- Notional amount of underlying shares (voting rights). -/
  notional : Nat
  /-- Settlement type. -/
  settlement : Settlement
  /-- Delta of the instrument, in basis points (0 to 10 000), used for cash settlement. -/
  deltaBp : Nat
  /-- Long position (Art. 13(1a): only long positions count). -/
  long : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1a): voting rights relating to an instrument: full notional, delta-adjusted where the
    instrument provides exclusively for cash settlement; short positions count for nothing. -/
def Instrument.votes (i : Instrument) : Nat :=
  if i.long then
    match i.settlement with
    | .physical => i.notional
    | .cashOnly => i.notional * i.deltaBp / 10000
  else 0

/-- Art. 13(1a): all instruments relating to the same issuer are aggregated. -/
def instrumentVotes (l : List Instrument) : Nat := l.foldr (fun i acc => i.votes + acc) 0

/-- Art. 13(1a): short positions are not netted against long positions. -/
theorem short_not_netted (i : Instrument) (l : List Instrument) (h : i.long = false) :
    instrumentVotes (i :: l) = instrumentVotes l := by
  simp [instrumentVotes, Instrument.votes, h]

/-- Art. 13(1a): a cash-settled instrument never counts for more than its notional. -/
theorem cash_le_notional (i : Instrument) (hd : i.deltaBp ≤ 10000) : i.votes ≤ i.notional := by
  unfold Instrument.votes
  split
  · split
    · exact Nat.le_refl _
    · apply Nat.div_le_of_le_mul
      rw [Nat.mul_comm 10000]
      exact Nat.mul_le_mul_left _ hd
  · exact Nat.zero_le _

/-- A person's situation for Arts. 9, 10, 13 and 13a. -/
structure Snapshot where
  /-- Voting rights under Arts. 9 and 10. -/
  shares : Nat
  /-- Voting rights relating to financial instruments under Art. 13. -/
  instruments : Nat
  /-- Total voting rights of the issuer. -/
  total : Nat
  deriving DecidableEq, Repr

/-- Art. 13a(1): the notification categories. -/
inductive Category where
  /-- Voting rights attached to shares (Arts. 9 and 10). -/
  | shares
  /-- Financial instruments (Art. 13). -/
  | instruments
  /-- Aggregate of both (Art. 13a). -/
  | aggregate
  deriving DecidableEq, Repr

/-- Arts. 9, 13 and 13a(1): the categories in which a threshold is crossed. -/
def notifications (ths : List Threshold) (b a : Snapshot) : List Category :=
  (if mustNotify ths ⟨b.shares, b.total⟩ ⟨a.shares, a.total⟩ then [.shares] else []) ++
  (if mustNotify ths ⟨b.instruments, b.total⟩ ⟨a.instruments, a.total⟩ then [.instruments]
   else []) ++
  (if mustNotify ths ⟨b.shares + b.instruments, b.total⟩ ⟨a.shares + a.instruments, a.total⟩
   then [.aggregate] else [])

/-- Art. 13a(1): aggregation bites on its own. Shares stay at 4 % and instruments go from 0 to
    2 %: neither category crosses 5 %, the aggregate does. -/
theorem aggregation_alone :
    notifications (thresholds noOptions) ⟨400, 0, 10000⟩ ⟨400, 200, 10000⟩ = [.aggregate] := by
  decide

/-- Art. 13a(1): converting instruments into shares (physical settlement at 6 %) is a crossing
    for shares and for instruments, but not for the aggregate. -/
theorem exercise_of_option :
    notifications (thresholds noOptions) ⟨0, 600, 10000⟩ ⟨600, 0, 10000⟩
      = [.shares, .instruments] := by
  decide

/-! ## Deadlines (Arts. 12(2), 12(6) and 14) -/

/-- Art. 12(2): latest day (day number) for the holder to notify the issuer, four trading days
    after the day on which it learned, or should have learned, of the acquisition or disposal, or
    was informed of the Art. 9(2) event. `hol` lists the non-trading weekdays. -/
def holderDeadline (hol : List Date) (learnt : Date) : Nat := addWorkingDays hol learnt.toDays 4

/-- Art. 12(6): latest day (day number) for the issuer to make the notification public, three
    trading days after receipt on day number `received`. -/
def issuerDeadline (hol : List Date) (received : Nat) : Nat := addWorkingDays hol received 3

/-- Art. 14(1): latest day for the issuer to disclose its own shares crossing 5 % or 10 %, four
    trading days after the acquisition or disposal. -/
def ownSharesDeadline (hol : List Date) (transaction : Date) : Nat :=
  addWorkingDays hol transaction.toDays 4

/-- Art. 14(1): own-share thresholds, 5 % and 10 % of the voting rights. -/
def ownShareThresholds : List Threshold := [pct 5, pct 10]

/-- Art. 12(6): the issuer's deadline falls after the receipt of the notification. -/
theorem issuer_after_receipt (hol : List Date) (r : Nat) : r < issuerDeadline hol r := by
  have := le_addWorkingDays hol r 3
  unfold issuerDeadline; omega

/-- Arts. 12(2) and (6): a notification received on the holder's last day gives the issuer seven
    trading days from the triggering knowledge. -/
theorem issuer_latest (hol : List Date) (l : Date) :
    issuerDeadline hol (holderDeadline hol l) = addWorkingDays hol l.toDays 7 :=
  (addWorkingDays_add hol l.toDays 4 3).symm

/-- Arts. 12(2) and (6): deadlines are ordered, the issuer's latest deadline falls after the
    holder's. -/
theorem holder_before_issuer (hol : List Date) (l : Date) :
    holderDeadline hol l < issuerDeadline hol (holderDeadline hol l) :=
  issuer_after_receipt hol _

/-- Art. 12(6): a later receipt never gives an earlier issuer deadline. -/
theorem issuerDeadline_mono (hol : List Date) {a b : Nat} (h : a ≤ b) :
    issuerDeadline hol a ≤ issuerDeadline hol b :=
  addWorkingDays_mono_start hol h 3

/-- Counterexample to "the issuer's deadline always follows the holder's" (Art. 12(2), (6)): a
    holder notifying on the day it learns of the crossing triggers an issuer deadline one trading
    day before its own last day. -/
theorem prompt_notification_issuer_first (hol : List Date) (l : Date) :
    issuerDeadline hol l.toDays < holderDeadline hol l := by
  unfold issuerDeadline holderDeadline
  rw [show (4 : Nat) = 3 + 1 from rfl, addWorkingDays_add]
  have := le_addWorkingDays hol (addWorkingDays hol l.toDays 3) 1
  omega

/-- Art. 15: the issuer discloses the total voting rights at the end of the calendar month in
    which they changed: the last day of that month. -/
def totalVotingRightsDate (change : Date) : Date :=
  ⟨change.year, change.month, daysInMonth change.year change.month⟩

/-! ## Breaches and sanctions (Arts. 28a and 28b) -/

/-- Art. 28a: the breaches to which Art. 28b applies at least. -/
inductive Breach where
  /-- (a) Issuer failing to publish within the time limit under Arts. 4, 5, 6, 14 and 16. -/
  | periodicOrIssuer
  /-- (b) Person failing to notify a major holding under Arts. 9, 10, 12, 13 and 13a. -/
  | majorHolding
  deriving DecidableEq, Repr

/-- Art. 28b(2): suspension of voting rights must be possible for breaches of Art. 28a(b). -/
def Breach.votingSuspensionAvailable : Breach → Bool
  | .majorHolding => true
  | .periodicOrIssuer => false

/-- Art. 28b(1)(c)(i): fixed maximum for legal entities, EUR 10 000 000 in cents. -/
def legalFixedMax : Nat := eur 10000000

/-- Art. 28b(1)(c)(ii): fixed maximum for natural persons, EUR 2 000 000 in cents. -/
def naturalFixedMax : Nat := eur 2000000

/-- Art. 28b(1)(c)(i): maximum administrative pecuniary sanction for a legal entity: the highest of
    EUR 10 000 000, 5 % of total annual turnover (consolidated for a group) and twice the profits
    gained or losses avoided, where determinable. Amounts in cents. -/
def legalMax (turnover : Nat) (profit : Option Nat) : Nat :=
  max (max legalFixedMax (turnover * 5 / 100)) (2 * profit.getD 0)

/-- Art. 28b(1)(c)(ii): maximum for a natural person: the higher of EUR 2 000 000 and twice the
    profits gained or losses avoided, where determinable. -/
def naturalMax (profit : Option Nat) : Nat := max naturalFixedMax (2 * profit.getD 0)

/-- Art. 28b(1)(c)(i): the maximum is never below EUR 10 000 000 nor below 5 % of turnover. -/
theorem legalMax_bounds (t : Nat) (p : Option Nat) :
    legalFixedMax ≤ legalMax t p ∧ t * 5 / 100 ≤ legalMax t p := by
  unfold legalMax
  exact ⟨Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_left _ _),
    Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_left _ _)⟩

/-- Art. 28b(1)(c)(i): a larger turnover never lowers the maximum. -/
theorem legalMax_mono_turnover (p : Option Nat) {a b : Nat} (h : a ≤ b) :
    legalMax a p ≤ legalMax b p := by
  have : a * 5 / 100 ≤ b * 5 / 100 := Nat.div_le_div_right (Nat.mul_le_mul_right 5 h)
  unfold legalMax
  refine Nat.max_le.mpr ⟨Nat.le_trans (Nat.max_le.mpr ⟨Nat.le_max_left _ _, ?_⟩)
    (Nat.le_max_left _ _), Nat.le_max_right _ _⟩
  exact Nat.le_trans this (Nat.le_max_right _ _)

/-- Art. 28b(1)(c): for the same profit, a legal entity always faces at least the maximum of a
    natural person. -/
theorem natural_le_legal (t : Nat) (p : Option Nat) : naturalMax p ≤ legalMax t p := by
  unfold naturalMax legalMax
  have h : naturalFixedMax ≤ legalFixedMax := by decide
  exact Nat.max_le.mpr ⟨Nat.le_trans h (Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_left _ _)),
    Nat.le_max_right _ _⟩

/-- Non-vacuity witness (Art. 28b(1)(c)(i)): for a group with EUR 1 billion of turnover, 5 %
    (EUR 50 million) exceeds the fixed EUR 10 million. -/
theorem large_group_turnover_based :
    legalMax (eur 1000000000) none = eur 50000000 := by
  decide

/-- Art. 35 of 32004L0109: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art35Addressees : List String := ["Member States"]

end EuLaw.Finance.Transparency

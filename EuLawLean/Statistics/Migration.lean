import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 862/2007: statistics on migration and international protection

Source: consolidated version 02007R0862-20210701 (1 July 2021), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02007R0862-20210701>), which is the version in
force on 10 December 2026. Amended by:

* M1, Regulation (EU) 2020/851 (OJ L 198, 22.6.2020, p. 1): new monthly, quarterly and annual
  schedule for Arts. 4 to 7 from reference periods in 2021, new data sets (withdrawn, first-time,
  accelerated, subsequent applications, reception conditions, Dublin re-examination requests,
  changes of status permits, long-term permits acquired), breakdowns by unaccompanied minors,
  quality (Art. 9(1a) to (5)), pilot studies (Art. 9a), financing (Art. 9b), implementing acts
  on disaggregations (Art. 10), derogations (Art. 11a); Art. 8 deleted.
* M2, Regulation (EU) 2025/2458 on European statistics on population and housing (OJ L,
  2025/2458, 12.12.2025), Art. 19: deletes Art. 1(a), (b), the definitions of Art. 2(1)(a) to
  (c), (f), (g) and Art. 3 (migration flows, migrant stocks, acquisition of citizenship), renames
  the act "European statistics on asylum and administrative and judicial procedures related to
  immigration legislation", inserts Arts. 9c (access to administrative data, eu-LISA CRRS) and
  10a (lists of countries from reference year 2028). Regulation 2025/2458 entered into force on
  1 January 2026 but applies from 1 January 2028 (its Art. 21), hence the CELLAR consolidation
  02007R0862-20280101. On 10 December 2026 Art. 3 still applies.

The act is in force (CELLAR `resource_legal_in-force` true, no end of validity). The Pact on
Migration and Asylum does not amend it, but replaces the acts it refers to: Regulation (EU)
No 604/2013 (and Regulation 343/2003 cited in Art. 4(4)) by Regulation (EU) 2024/1351 (AMMR),
repealed with effect from 1 July 2026, whose Art. 80 expressly keeps the Art. 4(4) statistics;
Directive 2013/32/EU (Arts. 27, 28, 31(8), 40 cited in Art. 4(1)) by Regulation (EU) 2024/1348
(APR), applicable from 12 June 2026; Directive 2011/95/EU (Art. 2 definitions) by Regulation
(EU) 2024/1347, applicable from 1 July 2026; Directive 2013/33/EU (Art. 4(1)(g)) by Directive
(EU) 2024/1346. References are construed through the correlation tables; the data sets below
are unchanged.

## What is modelled

* The 41 data sets of Arts. 3 to 7 (`DataSet`), grouped by provision (`Provision`), with their
  periodicity, transmission deadline in months after the end of the reference period, first
  reference period, and required breakdowns, as fixed by the text.
* Reference periods (calendar month, quarter, year) as month indices, transmission due dates,
  and two readings of "within N months of the end of the reference period": the end of the Nth
  following month (Eurostat practice, `dueDate`) and Regulation 1182/71 (`dueDate1182`).
* Art. 2(1)(b), (c): immigration and emigration (12-month usual residence test), mirror rule.
* Art. 4(1) consistency: first-time and subsequent applicants are sub-populations of applicants.
* Art. 7(3): Dublin transfers are not returns.
* Art. 10: latest adoption date of implementing acts on disaggregations.
* Art. 11a: derogations (3 years, then at most 2 more) and request deadlines.
* Arts. 9a(7) and 12: reporting cycles.
* The deletion of Art. 3 from 1 January 2028 and its hand-over to Regulation 2025/2458, with the
  two possible readings for reference year 2027 (no saving clause covers Art. 3).

Not modelled: data sources and quality reports (Art. 9(1) to (4)), the content of pilot studies
(Art. 9a(3)), financing amounts (Art. 9b, no figure in the act), the implementing regulations
specifying cross-classifications (Art. 10), committee procedure (Art. 11).

Months are represented by a month index `y * 12 + (m - 1)`, so that deadline arithmetic is
linear and the theorems are proved by `omega`.
-/

namespace EuLaw.Statistics.Migration

open EuLaw.Time

/-! ## Calendar months -/

/-- Month index of month `m` (1 to 12) of year `y`. -/
def monthIndex (y m : Nat) : Nat := y * 12 + (m - 1)

/-- The last day of the month with index `i`. -/
def endOfMonth (i : Nat) : Date := ⟨i / 12, i % 12 + 1, daysInMonth (i / 12) (i % 12 + 1)⟩

/-- The first day of the month with index `i`. -/
def startOfMonth (i : Nat) : Date := ⟨i / 12, i % 12 + 1, 1⟩

/-- The same day `n` months earlier; if that month is too short, its last day (used for
    "N months before" in Arts. 10 and 11a(3)). -/
def subMonths (d : Date) (n : Nat) : Date :=
  let i := d.year * 12 + (d.month - 1) - n
  ⟨i / 12, i % 12 + 1, min d.day (daysInMonth (i / 12) (i % 12 + 1))⟩

/-! ## Data sets -/

/-- Periodicity of a data set: reference periods of one calendar month, three calendar months
    or one calendar year. -/
inductive Periodicity where
  | monthly | quarterly | annual
  deriving DecidableEq, Repr

/-- Length of a reference period in months. -/
def Periodicity.months : Periodicity → Nat
  | .monthly => 1
  | .quarterly => 3
  | .annual => 12

/-- The provisions laying down the data collections. -/
inductive Provision where
  /-- Art. 3: migration flows, usually resident population, acquisition of citizenship. -/
  | art3
  /-- Art. 4(1): applications for international protection. -/
  | art4_1
  /-- Art. 4(2): first instance decisions. -/
  | art4_2
  /-- Art. 4(3): final decisions, unaccompanied minors, resettlement. -/
  | art4_3
  /-- Art. 4(4): Dublin procedure (now Regulation 2024/1351). -/
  | art4_4
  /-- Art. 5: prevention of illegal entry and stay. -/
  | art5
  /-- Art. 6: residence permits and long-term residents. -/
  | art6
  /-- Art. 7: returns. -/
  | art7
  deriving DecidableEq, Repr

/-- The data sets of Arts. 3 to 7, one per point of each paragraph. -/
inductive DataSet where
  -- Art. 3(1)
  /-- Art. 3(1)(a): immigrants. -/
  | immigrants
  /-- Art. 3(1)(b): emigrants. -/
  | emigrants
  /-- Art. 3(1)(c): usually resident population at the end of the reference period. -/
  | usualResidents
  /-- Art. 3(1)(d): persons having acquired the citizenship of the Member State. -/
  | acquisitionsOfCitizenship
  -- Art. 4(1)
  /-- Art. 4(1)(a): applicants for international protection (including family members). -/
  | applicants
  /-- Art. 4(1)(b): persons subject of applications under consideration at the end of the period. -/
  | pendingApplications
  /-- Art. 4(1)(c): withdrawn applications (explicit, implicit). -/
  | withdrawnApplications
  /-- Art. 4(1)(d): first-time applicants. -/
  | firstTimeApplicants
  /-- Art. 4(1)(e): applicants processed under the accelerated procedure. -/
  | acceleratedProcedure
  /-- Art. 4(1)(f): subsequent applicants. -/
  | subsequentApplicants
  /-- Art. 4(1)(g): applicants benefiting from material reception conditions at the end of the
      period. -/
  | receptionConditions
  -- Art. 4(2)
  /-- Art. 4(2)(a): first instance rejections. -/
  | firstInstanceRejections
  /-- Art. 4(2)(b): first instance decisions on refugee status. -/
  | firstInstanceRefugeeStatus
  /-- Art. 4(2)(c): first instance decisions on subsidiary protection. -/
  | firstInstanceSubsidiaryProtection
  /-- Art. 4(2)(d): first instance decisions on temporary protection. -/
  | firstInstanceTemporaryProtection
  /-- Art. 4(2)(e): first instance humanitarian authorisations to stay. -/
  | firstInstanceHumanitarian
  -- Art. 4(3)
  /-- Art. 4(3)(a): applicants considered to be unaccompanied minors. -/
  | unaccompaniedMinorApplicants
  /-- Art. 4(3)(b): final rejections. -/
  | finalRejections
  /-- Art. 4(3)(c): final decisions on refugee status. -/
  | finalRefugeeStatus
  /-- Art. 4(3)(d): final decisions on subsidiary protection. -/
  | finalSubsidiaryProtection
  /-- Art. 4(3)(e): final decisions on temporary protection. -/
  | finalTemporaryProtection
  /-- Art. 4(3)(f): final humanitarian authorisations to stay. -/
  | finalHumanitarian
  /-- Art. 4(3)(g): persons resettled. -/
  | resettlement
  -- Art. 4(4)
  /-- Art. 4(4)(a): take back and take charge requests. -/
  | dublinRequests
  /-- Art. 4(4)(b): provisions on which the requests are based. -/
  | dublinRequestProvisions
  /-- Art. 4(4)(c): decisions on the requests. -/
  | dublinDecisions
  /-- Art. 4(4)(d): transfers. -/
  | dublinTransfers
  /-- Art. 4(4)(e): requests for information. -/
  | dublinInformationRequests
  /-- Art. 4(4)(f): re-examination requests. -/
  | dublinReexaminationRequests
  /-- Art. 4(4)(g): provisions on which the re-examination requests are based. -/
  | dublinReexaminationProvisions
  /-- Art. 4(4)(h): decisions on re-examination requests. -/
  | dublinReexaminationDecisions
  /-- Art. 4(4)(i): transfers following re-examination. -/
  | dublinReexaminationTransfers
  -- Art. 5(1)
  /-- Art. 5(1)(a): third-country nationals refused entry at the external border. -/
  | refusedEntry
  /-- Art. 5(1)(b): third-country nationals found to be illegally present. -/
  | illegallyPresent
  -- Art. 6(1)
  /-- Art. 6(1)(a)(i): first permits. -/
  | firstPermits
  /-- Art. 6(1)(a)(ii): permits on a change of immigration status or reason for stay. -/
  | changeOfStatusPermits
  /-- Art. 6(1)(a)(iii): valid permits at the end of the period. -/
  | validPermits
  /-- Art. 6(1)(b): long-term residents at the end of the period. -/
  | longTermResidents
  /-- Art. 6(1)(c): third-country nationals having acquired a long-term residence permit. -/
  | longTermPermitsAcquired
  -- Art. 7(1)
  /-- Art. 7(1)(a): third-country nationals ordered to leave. -/
  | orderedToLeave
  /-- Art. 7(1)(b): third-country nationals who have in fact left (returned). -/
  | returned
  deriving DecidableEq, Repr

namespace DataSet

/-- All data sets. -/
def all : List DataSet :=
  [immigrants, emigrants, usualResidents, acquisitionsOfCitizenship,
   applicants, pendingApplications, withdrawnApplications, firstTimeApplicants,
   acceleratedProcedure, subsequentApplicants, receptionConditions,
   firstInstanceRejections, firstInstanceRefugeeStatus, firstInstanceSubsidiaryProtection,
   firstInstanceTemporaryProtection, firstInstanceHumanitarian,
   unaccompaniedMinorApplicants, finalRejections, finalRefugeeStatus, finalSubsidiaryProtection,
   finalTemporaryProtection, finalHumanitarian, resettlement,
   dublinRequests, dublinRequestProvisions, dublinDecisions, dublinTransfers,
   dublinInformationRequests, dublinReexaminationRequests, dublinReexaminationProvisions,
   dublinReexaminationDecisions, dublinReexaminationTransfers,
   refusedEntry, illegallyPresent,
   firstPermits, changeOfStatusPermits, validPermits, longTermResidents, longTermPermitsAcquired,
   orderedToLeave, returned]

/-- The provision laying down a data set. -/
def provision : DataSet → Provision
  | immigrants | emigrants | usualResidents | acquisitionsOfCitizenship => .art3
  | applicants | pendingApplications | withdrawnApplications | firstTimeApplicants
  | acceleratedProcedure | subsequentApplicants | receptionConditions => .art4_1
  | firstInstanceRejections | firstInstanceRefugeeStatus | firstInstanceSubsidiaryProtection
  | firstInstanceTemporaryProtection | firstInstanceHumanitarian => .art4_2
  | unaccompaniedMinorApplicants | finalRejections | finalRefugeeStatus
  | finalSubsidiaryProtection | finalTemporaryProtection | finalHumanitarian
  | resettlement => .art4_3
  | dublinRequests | dublinRequestProvisions | dublinDecisions | dublinTransfers
  | dublinInformationRequests | dublinReexaminationRequests | dublinReexaminationProvisions
  | dublinReexaminationDecisions | dublinReexaminationTransfers => .art4_4
  | refusedEntry | illegallyPresent => .art5
  | firstPermits | changeOfStatusPermits | validPermits | longTermResidents
  | longTermPermitsAcquired => .art6
  | orderedToLeave | returned => .art7

/-- Periodicity: Art. 4(1), second subparagraph (points (a) to (f): one calendar month),
    third subparagraph (point (g): one year); Art. 4(2) and Art. 7(2): three calendar months;
    Arts. 3(2), 4(3), 4(4), 5(2) and 6(3): one calendar year. -/
def periodicity (d : DataSet) : Periodicity :=
  match d.provision, d with
  | .art4_1, receptionConditions => .annual
  | .art4_1, _ => .monthly
  | .art4_2, _ => .quarterly
  | .art7, _ => .quarterly
  | _, _ => .annual

/-- Transmission deadline in months after the end of the reference period: 12 (Art. 3(2)),
    2 (Art. 4(1) points (a) to (f), Art. 4(2), Art. 7(2)), 6 (Art. 4(1)(g), Art. 6(3)),
    3 (Arts. 4(3), 4(4), 5(2)). -/
def deadlineMonths (d : DataSet) : Nat :=
  match d.provision, d with
  | .art3, _ => 12
  | .art4_1, receptionConditions => 6
  | .art4_1, _ => 2
  | .art4_2, _ => 2
  | .art4_3, _ => 3
  | .art4_4, _ => 3
  | .art5, _ => 3
  | .art6, _ => 6
  | .art7, _ => 2

end DataSet

/-! ## Reference periods -/

/-- A reference period: a calendar month, a calendar quarter (1 to 4) or a calendar year. -/
inductive RefPeriod where
  | month (y m : Nat)
  | quarter (y q : Nat)
  | year (y : Nat)
  deriving DecidableEq, Repr

namespace RefPeriod

/-- A well-formed reference period. -/
def Valid : RefPeriod → Prop
  | month y m => 1 ≤ y ∧ 1 ≤ m ∧ m ≤ 12
  | quarter y q => 1 ≤ y ∧ 1 ≤ q ∧ q ≤ 4
  | year y => 1 ≤ y

instance (p : RefPeriod) : Decidable p.Valid := by
  cases p <;> unfold Valid <;> infer_instance

/-- The periodicity of a reference period. -/
def periodicity : RefPeriod → Periodicity
  | month .. => .monthly
  | quarter .. => .quarterly
  | year _ => .annual

/-- Month index of the first month of the period. -/
def firstMonth : RefPeriod → Nat
  | month y m => monthIndex y m
  | quarter y q => y * 12 + 3 * (q - 1)
  | year y => y * 12

/-- Month index of the last month of the period. -/
def lastMonth : RefPeriod → Nat
  | month y m => monthIndex y m
  | quarter y q => y * 12 + 3 * (q - 1) + 2
  | year y => y * 12 + 11

/-- The first day of the period. -/
def firstDay (p : RefPeriod) : Date := startOfMonth p.firstMonth

/-- The last day of the period (the "end of the reference period"). -/
def lastDay (p : RefPeriod) : Date := endOfMonth p.lastMonth

/-- The quarter containing a month. -/
def quarterOf (y m : Nat) : RefPeriod := quarter y ((m - 1) / 3 + 1)

end RefPeriod

/-- A period spans as many months as its periodicity says. -/
theorem RefPeriod.length (p : RefPeriod) :
    p.lastMonth + 1 = p.firstMonth + p.periodicity.months := by
  cases p <;> simp [RefPeriod.lastMonth, RefPeriod.firstMonth, RefPeriod.periodicity,
    Periodicity.months] <;> omega

/-! ## Obligations and due dates -/

namespace DataSet

/-- The first reference period: 2008 for Arts. 3 and 5; January 2021 for Art. 4(1) points (a)
    to (f); January to March 2021 for Arts. 4(2) and 7; 2021 for Art. 4(1)(g), 4(3), 4(4) and 6
    (all as set by Regulation 2020/851). -/
def firstReference (d : DataSet) : RefPeriod :=
  match d.provision, d.periodicity with
  | .art3, _ | .art5, _ => .year 2008
  | _, .monthly => .month 2021 1
  | _, .quarterly => .quarter 2021 1
  | _, .annual => .year 2021

/-- A Member State must transmit data set `d` for period `p`: the period has the periodicity of
    the data set and does not precede the first reference period. (The deletion of Art. 3 from
    2028 is treated separately, see `art3Owed`.) -/
def required (d : DataSet) (p : RefPeriod) : Bool :=
  p.periodicity == d.periodicity && decide (d.firstReference.firstMonth ≤ p.firstMonth)

/-- Month index of the month at whose end the data are due. -/
def dueMonth (d : DataSet) (p : RefPeriod) : Nat := p.lastMonth + d.deadlineMonths

/-- Due date, reading "within N months of the end of the reference period" as the end of the
    Nth month following the period (the reading used in Eurostat transmission calendars; an
    assumption of this model). -/
def dueDate (d : DataSet) (p : RefPeriod) : Date := endOfMonth (d.dueMonth p)

/-- Due date under Regulation 1182/71 (Art. 3(2)(c), (4), (5)): the period runs from the last
    day of the reference period and ends on the same date N months later (or the last day of a
    shorter month), extended to the next working day. `hol` are the public holidays. -/
def dueDate1182 (hol : List Date) (d : DataSet) (p : RefPeriod) : Date :=
  Reg1182_71.periodEndDate hol p.lastDay (.months d.deadlineMonths)

/-- Transmission on date `sent` is on time. -/
def onTime (d : DataSet) (p : RefPeriod) (sent : Date) : Bool := decide (sent ≤ d.dueDate p)

end DataSet

/-! ## Breakdowns -/

/-- Breakdowns (disaggregations) required by the text. -/
inductive Breakdown where
  | age | sex | citizenship
  /-- Unaccompanied minors (Art. 2(1)(o)). -/
  | unaccompaniedMinor
  /-- Accompanied and unaccompanied minors (Art. 4(4), last subparagraph). -/
  | accompaniedOrUnaccompaniedMinor
  | countryOfBirth | previousResidence | nextResidence
  | formerCitizenship | formerlyStateless
  /-- Explicit or implicit withdrawal (Art. 4(1)(c)). -/
  | withdrawalType
  /-- Country of residence (Art. 4(3), resettlement). -/
  | countryOfResidence
  /-- Type of asylum decision (Art. 4(3), resettlement). -/
  | asylumDecisionType
  /-- Grounds of refusal and type of border, as in Art. 14(5) of the Schengen Borders Code. -/
  | refusalGround | borderType
  | apprehensionGround | apprehensionPlace
  | permitReason | permitValidity | longTermStatusType
  | returnType | assistanceReceived | countryOfDestination
  deriving DecidableEq, Repr

namespace DataSet

/-- The breakdowns required for each data set. Cross-classification (which breakdowns are
    crossed) is set by the implementing acts under Art. 10, except in Art. 3(1) where the text
    says "by age and sex" for immigrants and residents. Art. 5(1)(a) refers to Art. 14(5) of
    Regulation 2016/399 (nationality, grounds for refusal, type of border). -/
def breakdowns : DataSet → List Breakdown
  | immigrants => [.citizenship, .countryOfBirth, .previousResidence, .age, .sex]
  | emigrants => [.citizenship, .age, .sex, .nextResidence]
  | usualResidents => [.citizenship, .countryOfBirth, .age, .sex]
  | acquisitionsOfCitizenship => [.age, .sex, .formerCitizenship, .formerlyStateless]
  | withdrawnApplications => [.age, .sex, .citizenship, .unaccompaniedMinor, .withdrawalType]
  | receptionConditions => []
  | applicants | pendingApplications | firstTimeApplicants | acceleratedProcedure
  | subsequentApplicants => [.age, .sex, .citizenship, .unaccompaniedMinor]
  | firstInstanceRejections | firstInstanceRefugeeStatus | firstInstanceSubsidiaryProtection
  | firstInstanceTemporaryProtection | firstInstanceHumanitarian =>
      [.age, .sex, .citizenship, .unaccompaniedMinor]
  | unaccompaniedMinorApplicants => [.age, .sex, .citizenship]
  | resettlement =>
      [.age, .sex, .citizenship, .unaccompaniedMinor, .countryOfResidence, .asylumDecisionType]
  | finalRejections | finalRefugeeStatus | finalSubsidiaryProtection | finalTemporaryProtection
  | finalHumanitarian => [.age, .sex, .citizenship, .unaccompaniedMinor]
  | dublinRequests | dublinRequestProvisions | dublinDecisions | dublinTransfers
  | dublinInformationRequests | dublinReexaminationRequests | dublinReexaminationProvisions
  | dublinReexaminationDecisions | dublinReexaminationTransfers =>
      [.sex, .accompaniedOrUnaccompaniedMinor]
  | refusedEntry => [.citizenship, .refusalGround, .borderType]
  | illegallyPresent => [.age, .sex, .citizenship, .apprehensionGround, .apprehensionPlace]
  | firstPermits | changeOfStatusPermits | validPermits =>
      [.citizenship, .permitReason, .permitValidity, .age, .sex]
  | longTermResidents => [.citizenship, .longTermStatusType, .age, .sex]
  | longTermPermitsAcquired => [.age, .sex]
  | orderedToLeave => [.citizenship, .age, .sex, .unaccompaniedMinor]
  | returned =>
      [.citizenship, .returnType, .assistanceReceived, .countryOfDestination, .age, .sex,
       .unaccompaniedMinor]

/-- Requires breakdown `b`. -/
def hasBreakdown (d : DataSet) (b : Breakdown) : Bool := d.breakdowns.contains b

end DataSet

/-! ## Theorems on data sets and deadlines -/

open DataSet

/-- The enumeration is complete. -/
theorem DataSet.mem_all (d : DataSet) : d ∈ DataSet.all := by cases d <;> decide

/-- Arts. 3 to 7 lay down 41 data sets. -/
theorem DataSet.all_length : DataSet.all.length = 41 := rfl

/-- Six monthly data sets (Art. 4(1)(a) to (f)), seven quarterly (Art. 4(2), five; Art. 7,
    two), the other 28 annual. -/
theorem periodicity_counts :
    (DataSet.all.filter (·.periodicity == .monthly)).length = 6 ∧
    (DataSet.all.filter (·.periodicity == .quarterly)).length = 7 ∧
    (DataSet.all.filter (·.periodicity == .annual)).length = 28 := by decide

/-- Every deadline is between 2 and 12 months. -/
theorem deadlineMonths_bounds (d : DataSet) : 2 ≤ d.deadlineMonths ∧ d.deadlineMonths ≤ 12 := by
  cases d <;> decide

/-- Every monthly and quarterly data set is due within two months. -/
theorem subAnnual_deadline (d : DataSet) (h : d.periodicity ≠ .annual) :
    d.deadlineMonths = 2 := by
  cases d <;> simp_all [DataSet.periodicity, DataSet.deadlineMonths, DataSet.provision]

/-- Only Art. 3 data have the 12-month deadline; all asylum and immigration-procedure data are
    due within six months at most. -/
theorem deadline_le_six_of_not_art3 (d : DataSet) (h : d.provision ≠ .art3) :
    d.deadlineMonths ≤ 6 := by
  cases d <;> simp_all [DataSet.deadlineMonths, DataSet.provision]

/-- Annual data always have at least three months, more than any monthly or quarterly data
    set (`subAnnual_deadline`). -/
theorem annual_deadline_ge_three (d : DataSet) (h : d.periodicity = .annual) :
    3 ≤ d.deadlineMonths := by
  cases d <;> simp_all [DataSet.periodicity, DataSet.deadlineMonths, DataSet.provision]

/-- Data are always due after the end of the reference period. -/
theorem dueMonth_after (d : DataSet) (p : RefPeriod) : p.lastMonth < d.dueMonth p := by
  have := (deadlineMonths_bounds d).1
  unfold DataSet.dueMonth; omega

/-- A later reference period is never due earlier. -/
theorem dueMonth_mono (d : DataSet) {p q : RefPeriod} (h : p.lastMonth ≤ q.lastMonth) :
    d.dueMonth p ≤ d.dueMonth q := by
  unfold DataSet.dueMonth; omega

/-- Consistent periods: monthly application data (Art. 4(1)) for any month of a quarter are
    due no later than the quarterly first instance decision data (Art. 4(2)) for that quarter,
    and likewise for any monthly and quarterly data sets. -/
theorem monthly_due_le_quarterly_due {dm dq : DataSet} (hm : dm.periodicity = .monthly)
    (hq : dq.periodicity = .quarterly) (y m : Nat) :
    dm.dueMonth (.month y m) ≤ dq.dueMonth (RefPeriod.quarterOf y m) := by
  have e1 := subAnnual_deadline dm (by rw [hm]; decide)
  have e2 := subAnnual_deadline dq (by rw [hq]; decide)
  simp only [DataSet.dueMonth, RefPeriod.lastMonth, RefPeriod.quarterOf, monthIndex, e1, e2]
  omega

/-- The monthly data are required for every month from January 2021. -/
theorem required_monthly (d : DataSet) (hm : d.periodicity = .monthly) (h : d.provision ≠ .art3)
    {y : Nat} (m : Nat) (hy : 2021 ≤ y) :
    d.required (.month y m) = true := by
  cases d <;> simp_all [DataSet.required, DataSet.firstReference, DataSet.periodicity,
    DataSet.provision, RefPeriod.periodicity, RefPeriod.firstMonth, monthIndex] <;> omega

/-- A period of the wrong periodicity is never required (e.g. no annual Art. 4(2) data). -/
theorem not_required_of_periodicity (d : DataSet) (p : RefPeriod)
    (h : p.periodicity ≠ d.periodicity) : d.required p = false := by
  simp [DataSet.required, h]

/-! ## Theorems on breakdowns -/

/-- All Art. 4(1) to 4(3) person data, except reception conditions, are broken down by age, sex
    and citizenship. -/
theorem protection_age_sex_citizenship (d : DataSet)
    (hp : d.provision = .art4_1 ∨ d.provision = .art4_2 ∨ d.provision = .art4_3)
    (hr : d ≠ .receptionConditions) :
    d.hasBreakdown .age ∧ d.hasBreakdown .sex ∧ d.hasBreakdown .citizenship := by
  cases d <;> simp_all [DataSet.provision] <;> decide

/-- Counterexample: Dublin statistics (Art. 4(4)) are not broken down by citizenship or age
    (only by sex and minors); a breakdown by age and citizenship is a pilot study topic
    (Art. 9a(3)(e)). -/
theorem dublin_no_citizenship (d : DataSet) (h : d.provision = .art4_4) :
    d.hasBreakdown .citizenship = false ∧ d.hasBreakdown .age = false := by
  cases d <;> simp_all [DataSet.provision] <;> decide

/-- Counterexample: Art. 4(3)(a) (applicants considered unaccompanied minors) is the only
    Art. 4(3) data set without the unaccompanied minor breakdown, "with the exception of
    point (a)". -/
theorem art4_3_uam_exception (d : DataSet) (h : d.provision = .art4_3) :
    d.hasBreakdown .unaccompaniedMinor = false ↔ d = .unaccompaniedMinorApplicants := by
  cases d <;> simp_all [DataSet.provision] <;> decide

/-- Every quarterly data set (Arts. 4(2) and 7) is broken down by unaccompanied minors. -/
theorem quarterly_uam (d : DataSet) (h : d.periodicity = .quarterly) :
    d.hasBreakdown .unaccompaniedMinor = true := by
  cases d <;> simp_all [DataSet.periodicity, DataSet.provision] <;> decide

/-! ## Art. 2(1)(b), (c): immigration and emigration -/

/-- A change of usual residence: previous and new country of usual residence, and the actual or
    expected duration of the new residence in months. -/
structure Move where
  origin : String
  destination : String
  months : Nat
  deriving DecidableEq, Repr

/-- Art. 2(1)(b): immigration to Member State `ms`. -/
def isImmigrationTo (ms : String) (mv : Move) : Bool :=
  mv.destination == ms && mv.origin != ms && decide (12 ≤ mv.months)

/-- Art. 2(1)(c): emigration from Member State `ms`. -/
def isEmigrationFrom (ms : String) (mv : Move) : Bool :=
  mv.origin == ms && mv.destination != ms && decide (12 ≤ mv.months)

/-- Mirror statistics: a move between two Member States of at least 12 months is an emigration
    from the one exactly when it is an immigration to the other. -/
theorem emigration_iff_immigration (mv : Move) :
    isEmigrationFrom mv.origin mv = isImmigrationTo mv.destination mv := by
  simp only [isEmigrationFrom, isImmigrationTo, beq_self_eq_true, Bool.true_and]
  cases h : (mv.destination != mv.origin) <;> cases h' : (mv.origin != mv.destination) <;>
    simp_all [bne_iff_ne, ne_comm]

/-- A stay of less than 12 months is neither immigration nor emigration. -/
theorem short_stay_not_migration (ms : String) (mv : Move) (h : mv.months < 12) :
    isImmigrationTo ms mv = false ∧ isEmigrationFrom ms mv = false := by
  simp [isImmigrationTo, isEmigrationFrom, Nat.not_le.mpr h]

/-! ## Art. 4(1): consistency of the monthly asylum data -/

/-- One person counted in Art. 4(1)(a) for a month, with the flags for points (d), (e), (f).
    A subsequent application (Art. 40 of Directive 2013/32, now Art. 55 of Regulation
    2024/1348) follows a final decision on a previous one, so it is never a first application. -/
structure Applicant where
  firstTime : Bool
  accelerated : Bool
  subsequent : Bool
  deriving DecidableEq, Repr

/-- A consistent record: not both first-time and subsequent. -/
def Applicant.Consistent (a : Applicant) : Prop := ¬(a.firstTime = true ∧ a.subsequent = true)

/-- Validation rule: first-time plus subsequent applicants never exceed all applicants. -/
theorem firstTime_add_subsequent_le (l : List Applicant) (h : ∀ a ∈ l, a.Consistent) :
    l.countP (·.firstTime) + l.countP (·.subsequent) ≤ l.length := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    clear ih h
    rcases a with ⟨f, acc, sb⟩
    unfold Applicant.Consistent at ha
    cases f <;> cases sb <;> simp at ha ⊢ <;> omega

/-- Applicants under the accelerated procedure are a subset of applicants. -/
theorem accelerated_le (l : List Applicant) : l.countP (·.accelerated) ≤ l.length :=
  List.countP_le_length

/-! ## Art. 7(3): returns and Dublin transfers -/

/-- How a third-country national leaves the territory. -/
inductive Departure where
  /-- Return to a third country after a decision under Art. 7(1)(a). -/
  | returnAfterOrder (assisted : Bool) (enforced : Bool)
  /-- Transfer to another Member State under the Dublin mechanism. -/
  | dublinTransfer
  deriving DecidableEq, Repr

/-- The data set in which a departure is counted. -/
def Departure.countedIn : Departure → DataSet
  | .returnAfterOrder .. => .returned
  | .dublinTransfer => .dublinTransfers

/-- Art. 7(3): a Dublin transfer is never counted as a return. -/
theorem dublin_not_return (d : Departure) (h : d = .dublinTransfer) :
    d.countedIn ≠ .returned := by subst h; decide

/-! ## Art. 10: implementing acts on disaggregations -/

/-- Month index of the month at whose end an implementing act specifying disaggregations must
    at the latest be adopted: 18 months before the end of the reference period for annual data,
    6 months for data on a shorter period. -/
def implementingActLatestMonth (p : RefPeriod) : Nat :=
  p.lastMonth - (if p.periodicity = .annual then 18 else 6)

/-- The latest adoption date, as a date. -/
def implementingActLatest (p : RefPeriod) : Date := endOfMonth (implementingActLatestMonth p)

/-- Art. 10 ensures that disaggregations are known before the reference period starts: the
    latest adoption month precedes the first month of the period. -/
theorem implementingAct_before_period (p : RefPeriod) (hp : p.Valid) :
    implementingActLatestMonth p < p.firstMonth := by
  cases p <;> simp_all [implementingActLatestMonth, RefPeriod.Valid, RefPeriod.lastMonth,
    RefPeriod.firstMonth, RefPeriod.periodicity, monthIndex] <;> omega

/-- For annual data at least six whole months separate the latest adoption from the start of
    the reference year. -/
theorem implementingAct_annual_margin (y : Nat) (hy : 2 ≤ y) :
    implementingActLatestMonth (.year y) + 7 = (RefPeriod.year y).firstMonth := by
  simp [implementingActLatestMonth, RefPeriod.lastMonth, RefPeriod.firstMonth,
    RefPeriod.periodicity]; omega

/-! ## Art. 11a: derogations -/

/-- A derogation: initial period (Art. 11a(1)) and a further period (Art. 11a(2), 0 if none),
    in months. -/
structure Derogation where
  initialMonths : Nat
  furtherMonths : Nat
  deriving DecidableEq, Repr

/-- Art. 11a(1), (2): at most three years, then at most two further years. -/
def Derogation.Valid (d : Derogation) : Prop := d.initialMonths ≤ 36 ∧ d.furtherMonths ≤ 24

instance (d : Derogation) : Decidable d.Valid := inferInstanceAs (Decidable (_ ∧ _))

/-- A Member State can be relieved for at most five years in total. -/
theorem Derogation.total_le (d : Derogation) (h : d.Valid) :
    d.initialMonths + d.furtherMonths ≤ 60 := by
  unfold Derogation.Valid at h; omega

/-- Art. 11a(3): request deadline for a first derogation from an implementing act entering into
    force on `entry`: within three months (Reg 1182/71 Art. 3(2)(c), before any working-day
    extension). For derogations from Regulation 2020/851 itself, the date was 13 October 2020. -/
def firstRequestDeadline (entry : Date) : Date := entry.addMonths 3

/-- The fixed deadline for requests concerning Regulation 2020/851 itself. -/
def requestDeadline2020 : Date := ⟨2020, 10, 13⟩

/-- Art. 11a(3): request for a further derogation, six months before the end of the current
    one. -/
def furtherRequestDeadline (derogationEnd : Date) : Date := subMonths derogationEnd 6

/-! ## Arts. 9a(7) and 12: reports -/

/-- Art. 12: the Commission's k-th report (k = 0: 20 August 2012, then every three years). -/
def report (k : Nat) : Date := ⟨2012 + 3 * k, 8, 20⟩

/-- Art. 9a(7): the k-th progress report on pilot studies (13 July 2022, then every two
    years). -/
def pilotReport (k : Nat) : Date := ⟨2022 + 2 * k, 7, 13⟩

/-- The Art. 12 report years are 2012 + 3k: 2027 is a report year, 2026 is not. -/
theorem report_years : (report 5).year = 2027 ∧ ∀ k, (report k).year ≠ 2026 := by
  refine ⟨rfl, fun k h => ?_⟩
  simp [report] at h; omega

/-! ## Deletion of Art. 3 from 1 January 2028 (Regulation 2025/2458) -/

/-- Month index of January 2028, from which Art. 3 is deleted (Regulation 2025/2458,
    Arts. 19 and 21). -/
def art3DeletionMonth : Nat := monthIndex 2028 1

/-- Two readings of the deletion for reference periods straddling it. Regulation 2025/2458
    has no saving clause for Art. 3 (its Art. 20 saves only obligations under the repealed
    Regulations 763/2008 and 1260/2013 for reference periods before 2028).

    * `deadline`: an obligation is owed only if its transmission deadline falls before the
      deletion.
    * `period`: an obligation is owed if its reference period ended before the deletion
      (the obligation arises at the end of the period). -/
inductive Art3Reading where
  | deadline | period
  deriving DecidableEq, Repr

/-- Art. 3 data for reference year `y` are owed under reading `r` (from 2008). -/
def art3Owed (r : Art3Reading) (y : Nat) : Bool :=
  decide (2008 ≤ y) &&
  match r with
  | .deadline => decide (DataSet.immigrants.dueMonth (.year y) < art3DeletionMonth)
  | .period => decide ((RefPeriod.year y).lastMonth < art3DeletionMonth)

/-- Under the deadline reading, Art. 3 is owed up to reference year 2026 (due end 2027). -/
theorem art3Owed_deadline (y : Nat) : art3Owed .deadline y = true ↔ 2008 ≤ y ∧ y ≤ 2026 := by
  simp [art3Owed, DataSet.dueMonth, DataSet.deadlineMonths, DataSet.provision,
    RefPeriod.lastMonth, art3DeletionMonth, monthIndex]; omega

/-- Under the period reading, Art. 3 is owed up to reference year 2027. -/
theorem art3Owed_period (y : Nat) : art3Owed .period y = true ↔ 2008 ≤ y ∧ y ≤ 2027 := by
  simp [art3Owed, RefPeriod.lastMonth, art3DeletionMonth, monthIndex]; omega

/-- The readings differ only for reference year 2027. -/
theorem art3_readings_differ (y : Nat) :
    art3Owed .deadline y ≠ art3Owed .period y ↔ y = 2027 := by
  have h1 := art3Owed_deadline y
  have h2 := art3Owed_period y
  constructor
  · intro h
    by_cases hy : y = 2027
    · exact hy
    · exfalso; apply h
      cases hd : art3Owed .deadline y <;> cases hp : art3Owed .period y
      all_goals simp only [hd, hp] at h1 h2 ⊢
      all_goals first | rfl | (simp at h1 h2; omega)
  · rintro rfl; decide

/-- First reference year from which Regulation 2025/2458 covers the content of an Art. 3 data
    set (its Art. 6(5)): population stocks from the reference date 31 December 2027, all other
    statistics (immigrants, emigrants, acquisitions of citizenship) from 2028. -/
def reg2458FirstYear : DataSet → Option Nat
  | .usualResidents => some 2027
  | .immigrants | .emigrants | .acquisitionsOfCitizenship => some 2028
  | _ => none

/-- Covered by Regulation 2025/2458 for reference year `y`. -/
def coveredBy2458 (d : DataSet) (y : Nat) : Bool :=
  match reg2458FirstYear d with
  | some f => decide (f ≤ y)
  | none => false

/-- Gap: under the deadline reading, flows and acquisitions of citizenship for 2027 are owed
    neither under Art. 3 nor under Regulation 2025/2458. -/
theorem gap_2027_deadline_reading (d : DataSet)
    (h : d = .immigrants ∨ d = .emigrants ∨ d = .acquisitionsOfCitizenship) :
    art3Owed .deadline 2027 = false ∧ coveredBy2458 d 2027 = false := by
  rcases h with rfl | rfl | rfl <;> decide

/-- Overlap: under the period reading, the resident population at 31 December 2027 is owed
    under both Art. 3(1)(c) and Regulation 2025/2458. -/
theorem overlap_2027_period_reading :
    art3Owed .period 2027 = true ∧ coveredBy2458 .usualResidents 2027 = true := by decide

/-- Continuity of migrant stocks under either reading: every reference year from 2008 is covered
    by Art. 3 or by Regulation 2025/2458 (as its Art. 18(3) requires for derogations). -/
theorem usualResidents_continuous (r : Art3Reading) (y : Nat) (hy : 2008 ≤ y) :
    art3Owed r y = true ∨ coveredBy2458 .usualResidents y = true := by
  cases r
  · by_cases h : y ≤ 2026
    · exact Or.inl ((art3Owed_deadline y).mpr ⟨hy, h⟩)
    · right; simp [coveredBy2458, reg2458FirstYear]; omega
  · by_cases h : y ≤ 2027
    · exact Or.inl ((art3Owed_period y).mpr ⟨hy, h⟩)
    · right; simp [coveredBy2458, reg2458FirstYear]; omega

/-- National transmission deadlines under the Annex of Regulation 2025/2458 for the Art. 3
    successors, in months after the reference period: immigrants and emigrants T+6 months
    (national level; NUTS 3: T+12), acquisitions of citizenship T+9 months. -/
def reg2458DeadlineMonths : DataSet → Option Nat
  | .immigrants | .emigrants => some 6
  | .acquisitionsOfCitizenship => some 9
  | _ => none

/-- The successor regime shortens the 12-month Art. 3(2) deadline for flows and acquisitions. -/
theorem successor_faster (d : DataSet) (n : Nat) (h : reg2458DeadlineMonths d = some n) :
    n < d.deadlineMonths := by
  cases d <;> simp_all [reg2458DeadlineMonths, DataSet.deadlineMonths, DataSet.provision] <;>
    omega

/-! ### Art. 11 of 32007R0862: committee procedure -/

/-- Art. 11(1) of 32007R0862: the Commission is assisted by the European Statistical System Committee established by Regulation (EC) No 223/2009, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art11Committee : String := "the European Statistical System Committee established by Regulation (EC) No 223/2009"

/-- Art. 11(2) of 32007R0862: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art11ExaminationProcedure : Bool := true

/-- Art. 11(2) of 32007R0862: no provision that a missing opinion bars adoption. -/
def art11NoOpinionBars : Bool := false

/-! ### Art. 13 of 32007R0862: repeal -/

/-- Art. 13 of 32007R0862: Regulation (EEC) No 311/76 is repealed. -/
def art13Repealed : String := "Regulation (EEC) No 311/76"

/-! ### Art. 14 of 32007R0862: entry into force -/

/-- Art. 14 of 32007R0862: publication in the Official Journal on 31 July 2007. -/
def art14Publication : EuLaw.Time.Date := ⟨2007, 7, 31⟩

/-- Art. 14 of 32007R0862: entry into force on the twentieth day following its publication, that is 20 August 2007. -/
def art14EntryIntoForce : EuLaw.Time.Date := ⟨2007, 8, 20⟩

end EuLaw.Statistics.Migration

import EuLawLean.Time.Calendar

/-!
# Statutory audit: Directive 2006/43/EC and Regulation (EU) No 537/2014

Sources, text retrieved from CELLAR on 10 December 2026:
* Directive 2006/43/EC on statutory audits of annual accounts and consolidated accounts,
  OJ L 157, 9.6.2006, p. 87, consolidated version 02006L0043-20260318, as amended by
  Directives 2008/30/EC, 2013/34/EU, 2014/56/EU, (EU) 2022/2464 (CSRD: assurance of
  sustainability reporting), (EU) 2023/2864 (ESAP) and (EU) 2026/470 (Omnibus I, of
  24 February 2026: limited assurance standards by 1 July 2027 only, Art. 26a(3); key
  sustainability partner, Art. 24b(1); transitional third-country regime, Art. 45(5b); audit
  firm ownership, Art. 3(4)),
  <https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:02006L0043-20260318>.
* Regulation (EU) No 537/2014 on specific requirements regarding statutory audit of
  public-interest entities, OJ L 158, 27.5.2014, p. 77, consolidated version
  02014R0537-20240109, as amended by Directive (EU) 2022/2464 and Regulation (EU) 2023/2869
  (ESAP), <https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:02014R0537-20240109>.
  No later amendment; the Commission announced a possible proposal on audit supervision for the
  second half of 2026, not adopted (not modelled).

Both acts are in force. The Regulation entered into force on 16 June 2014 (20th day after
publication on 27 May 2014) and applies from 17 June 2016, Art. 16(6) from 17 June 2017
(Art. 44).

## Directive 2006/43/EC (modelled)

* Art. 2(13): public-interest entities (listed issuers, credit institutions, insurers, entities
  designated by Member States).
* Art. 3(4): audit firm approval: approved persons hold a majority of voting rights and form a
  majority, up to a maximum of 75 %, of the administrative or management body; with at most two
  members, one of them.
* Arts. 10 to 12: three years' practical training, two thirds with an approved auditor, eight
  months on sustainability assurance for the sustainability approval; long practical experience
  (15 years, or 7 years with training); credit for theoretical instruction (at least one year,
  reducing professional activity by at most four years).
* Art. 14a: auditors approved before 1 January 2024 and persons completing the process by
  1 January 2026 are exempt from the sustainability-specific requirements.
* Art. 22(6): three months to terminate interests after a merger or acquisition.
* Art. 22a: cooling-off before joining the audited entity: one year, two years for PIEs, one
  year for other approved employees and partners.
* Art. 24b(5) and (5a): audit file and assurance file closure no later than 60 days after the
  signature of the report.
* Art. 25c: non-audit services prohibited to a PIE's sustainability assurance provider: points
  (b), (c) and (e) to (k) of Art. 5(1) of the Regulation (so not tax services nor payroll).
* Art. 29(1)(h), (2)(b): quality assurance reviews at least every six years; reviewers' three
  year cooling-off. Art. 2(15): non-practitioner (three years).
* Art. 30a(1)(c), (ca), (e): temporary prohibitions of up to three years; Art. 30c(3):
  publication at least five years.
* Art. 37(3): holders of more than 5 % may table a resolution for a third-party sustainability
  report; Art. 38(3): holders of 5 % or more may seek dismissal of a PIE's auditor in court.
* Art. 39: audit committee composition, exemptions (Art. 39(2), (3)(d) EUR 100 000 000, (5)).
* Art. 45(5b): transitional regime for third-country sustainability assurance, financial years
  starting from 1 January 2025 to 31 December 2030.
* Art. 48a(5): objection period four months, extendable by two.
* Art. 26a(3): limited assurance standards by 1 July 2027.

## Regulation (EU) No 537/2014 (modelled)

* Art. 4(1): no contingent fees (court or authority-set fees are not contingent).
* Art. 4(2): non-audit services cap: where non-audit services (other than prohibited ones) are
  provided for three or more consecutive financial years, their fees are limited to 70 % of the
  average of the audit fees paid in the last three consecutive financial years; sustainability
  assurance and services required by Union or national law are excluded; a competent authority
  may exempt for at most two financial years.
* Art. 4(3): fee dependence: more than 15 % of the auditor's total fees in each of the last three
  years: disclosure to and discussion with the audit committee, which considers an engagement
  quality control review; if it continues, the committee decides whether the auditor may
  continue for an additional period not exceeding two years.
* Art. 5(1): the list of prohibited non-audit services, and the cooling-in year for point (e);
  Art. 5(3): Member State option for points (a)(i), (a)(iv) to (vii) and (f) if immaterial,
  documented and independent; Art. 5(4): approval of the audit committee, not needed for
  sustainability assurance; Art. 5(5): network services to third-country subsidiaries, points
  (b), (c), (e) incapable of mitigation.
* Art. 13(1): transparency report within four months after the end of the financial year,
  available for at least five years; Art. 15: record keeping five years.
* Art. 16(2), (3), (4): at least two choices and a selection procedure unless a renewal; the
  15 % market share protection; exemption for SMEs and companies with reduced market
  capitalisation (Directive 2003/71/EC Art. 2(1)(f), (t)).
* Art. 17: initial engagement at least one year; maximum 10 years (Member States may reduce);
  extension to 20 years after a public tender or 24 years with a joint audit (Member State
  option, Art. 17(4), approval by the general meeting, Art. 17(5)); exceptional two-year
  extension by the competent authority (Art. 17(6)); four-year cooling-off (Art. 17(3)); key
  audit partners: seven years, three-year cooling-off (Art. 17(7)); duration counted from the
  first financial year of the engagement letter, the firm including acquired and merged firms
  (Art. 17(8)).
* Art. 21: three years for members of the competent authority; Art. 26(2): inspections every
  three years for auditors of PIEs other than small and medium-sized undertakings, otherwise six;
  Art. 26(8): 12 months for quality control recommendations; Art. 27: market report every three
  years; Art. 30(5): CEAOB chair, two-thirds majority, four-year term, four-year cooling-off;
  Art. 39(5): objection period two months, extendable by two.
* Art. 41: transitional rules for long engagements (20 or more years at 16 June 2014: none from
  17 June 2020; 11 to 19 years: none from 17 June 2023).

## Arithmetic and assumptions

* Amounts are natural numbers (euros or cents). Percentage tests are exact cross
  multiplications, no rounding: "no more than 70 % of the average of three years" is
  `nas * 300 ≤ 70 * (f1 + f2 + f3)`; the cap as an amount is rounded down, which is equivalent
  (`withinCap_iff`).
* Art. 4(2): following the Commission's Q&A on the audit reform (2014, updated 2016), the cap
  first bites in the fourth consecutive year: non-audit services in the year under review and in
  each of the three preceding years, and the base is the audit fees of those three preceding
  years. Whether non-audit services were "provided" for the trigger counts all non-audit
  services, including the excluded ones; the exclusion concerns only the amounts capped.
* Art. 4(3): the stage of fee dependence is computed from the number of consecutive most recent
  years with dependence; the "additional period" is read as at most two further years after the
  three-year trigger, so the auditor cannot carry on beyond five consecutive dependent years.
* Art. 17: an engagement is measured in consecutive financial years; the auditor may audit a
  financial year if it is within the maximum duration; Member State options are inputs.
* Art. 17(7): key audit partner participation counted in financial years; "not later than seven
  years" is read as at most seven financial years.
* Art. 22a and Art. 17(3), (7): cooling-off counted in full years.
* Whether an entity is a PIE, independent, competent, etc. is an input.

Not modelled: the content of audit reports (Directive Art. 28, Regulation Arts. 10 and 11),
reporting to supervisors (Art. 12), oversight and cooperation (Directive Chapter VIII,
Regulation Title IV beyond the numbers above), third-country equivalence, registration.
-/

namespace EuLaw.Company.Audit

open EuLaw.Time

/-! ## Directive Art. 2(13): public-interest entities -/

/-- Kinds of entity relevant to Art. 2(13). -/
inductive EntityKind where
  /-- An entity governed by the law of a Member State whose transferable securities are
      admitted to trading on an EU regulated market (point (a)). -/
  | listed
  /-- A credit institution, other than those excluded by Art. 2 CRD (point (b)). -/
  | creditInstitution
  /-- An insurance undertaking (point (c)). -/
  | insurer
  /-- Any other entity. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(13): an entity is a PIE if it falls under points (a) to (c), or the Member State
    designates it (point (d)). -/
def isPIE (k : EntityKind) (designated : Bool) : Bool :=
  match k with
  | .listed | .creditInstitution | .insurer => true
  | .other => designated

/-- Art. 2(13): listed entities, banks and insurers are PIEs regardless of designation. -/
theorem isPIE_of_not_other (k : EntityKind) (d : Bool) (h : k ≠ .other) : isPIE k d = true := by
  cases k <;> simp_all [isPIE]

/-! ## Directive Art. 3(4): approval of audit firms -/

/-- The composition of a candidate audit firm. -/
structure FirmComposition where
  /-- Voting rights held by approved audit firms or qualified natural persons (per mille). -/
  qualifiedVotesPermille : Nat
  /-- Number of members of the administrative or management body. -/
  boardSize : Nat
  /-- Members of that body who are approved audit firms or qualified persons. -/
  qualifiedBoard : Nat
  deriving DecidableEq, Repr

/-- Art. 3(4)(c): the board share that a Member State requires, in percent: a majority, which the
    Member State may raise up to a maximum of 75 %. `required` is the national percentage
    (above 50); it is clamped to 75. -/
def boardRequirement (required : Nat) : Nat := min (max required 50) 75

/-- Art. 3(4)(b), (c): the ownership and board conditions. With no more than two members, one
    qualified member suffices; otherwise a strict majority, or more than the national share. -/
def firmApprovable (c : FirmComposition) (required : Nat) : Bool :=
  decide (c.qualifiedVotesPermille > 500) &&
  (if c.boardSize ≤ 2 then decide (1 ≤ c.qualifiedBoard)
   else decide (c.qualifiedBoard * 2 > c.boardSize) &&
        decide (c.qualifiedBoard * 100 ≥ boardRequirement required * c.boardSize))

/-- Art. 3(4)(c): the national board requirement never exceeds 75 %. -/
theorem boardRequirement_le (r : Nat) : boardRequirement r ≤ 75 := by
  unfold boardRequirement; omega

/-- Art. 3(4)(b): without a majority of voting rights, a firm cannot be approved. -/
theorem not_approvable_without_majority (c : FirmComposition) (r : Nat)
    (h : c.qualifiedVotesPermille ≤ 500) : firmApprovable c r = false := by
  simp [firmApprovable]; omega

/-- Art. 3(4)(c): a firm whose board is entirely qualified satisfies any national requirement
    (given a majority of votes), because the requirement is capped at 75 %. -/
theorem approvable_of_full_board (c : FirmComposition) (r : Nat)
    (hv : c.qualifiedVotesPermille > 500) (hb : c.qualifiedBoard = c.boardSize)
    (hpos : 1 ≤ c.boardSize) : firmApprovable c r = true := by
  have := boardRequirement_le r
  simp only [firmApprovable, hb]
  split <;> simp
  · omega
  · refine ⟨hv, by omega, ?_⟩
    rw [Nat.mul_comm]; exact Nat.mul_le_mul_left _ (by omega)

/-! ## Directive Arts. 10 to 12 and 14a: qualification -/

/-- Practical training record, in months. -/
structure Training where
  /-- Total practical training. -/
  total : Nat
  /-- Part with a statutory auditor or audit firm approved in any Member State. -/
  withApproved : Nat
  /-- Part on sustainability assurance or other sustainability-related services. -/
  sustainability : Nat
  deriving DecidableEq, Repr

/-- Art. 10(1) first subparagraph: at least three years, two thirds with an approved auditor. -/
def trainingOk (t : Training) : Bool :=
  decide (36 ≤ t.total) && decide (t.withApproved * 3 ≥ t.total * 2)

/-- Art. 10(1) second subparagraph: at least eight months on sustainability, for the additional
    approval to carry out the assurance of sustainability reporting. -/
def sustainabilityTrainingOk (t : Training) : Bool :=
  trainingOk t && decide (8 ≤ t.sustainability)

/-- Art. 10(1): the minimum training requires at least 24 months with an approved auditor. -/
theorem trainingOk_withApproved (t : Training) (h : trainingOk t = true) :
    24 ≤ t.withApproved := by
  simp [trainingOk] at h; omega

/-- Art. 11: approval by long practical experience: 15 years of professional activity and the
    examination, or 7 years with the practical training and the examination. Years of activity
    may be reduced by credited theoretical instruction (Art. 12(2)). -/
def longExperienceOk (yearsActivity : Nat) (withTraining passedExam : Bool) : Bool :=
  passedExam && (decide (15 ≤ yearsActivity) || (withTraining && decide (7 ≤ yearsActivity)))

/-- Art. 12(2): theoretical instruction counted towards Art. 11 activity: it must last at least
    one year, and reduces the period by at most four years. Months in, years credited out. -/
def instructionCredit (instructionMonths : Nat) : Nat :=
  if instructionMonths < 12 then 0 else min (instructionMonths / 12) 4

/-- Art. 12(2): the credit never exceeds four years. -/
theorem instructionCredit_le (m : Nat) : instructionCredit m ≤ 4 := by
  unfold instructionCredit; split <;> omega

/-- Art. 11 read with Art. 12(2): the effective years of activity. -/
def effectiveActivity (years instructionMonths : Nat) : Nat :=
  years + instructionCredit instructionMonths

/-- Art. 11 and 12(2): without training, at least 11 real years of activity are always needed. -/
theorem longExperience_needs_eleven (y m : Nat) (h : longExperienceOk (effectiveActivity y m)
    false true = true) : 11 ≤ y := by
  have := instructionCredit_le m
  simp [longExperienceOk, effectiveActivity] at h
  have := of_decide_eq_true h
  omega

/-- Art. 14a: whether the sustainability-specific requirements (Arts. 7(2), 8(3), 10(1) second
    subparagraph, 14(2) fourth subparagraph) apply to a person. `approvedBefore2024`: approved or
    recognised before 1 January 2024; `inProcess2024`: undergoing the approval process on
    1 January 2024; `completion`: date the process was completed. -/
def sustainabilityRequirementsApply (approvedBefore2024 inProcess2024 : Bool)
    (completion : Date) : Bool :=
  !(approvedBefore2024 || (inProcess2024 && decide (completion ≤ ⟨2026, 1, 1⟩)))

/-! ## Directive Arts. 22(6) and 22a: independence time limits -/

/-- Art. 22(6): the latest date to terminate compromising interests after the effective date of
    a merger or acquisition: three months. -/
def mergerTerminationDeadline (effective : Date) : Date := effective.addMonths 3

/-- The role a person had in the audit. -/
inductive AuditRole where
  /-- Statutory auditor, or key audit partner on behalf of an audit firm (Art. 22a(1)). -/
  | keyPartner
  /-- Other employee or partner personally approved as statutory auditor (Art. 22a(2)). -/
  | otherApproved
  deriving DecidableEq, Repr

/-- Art. 22a: the cooling-off period in years before taking up a key management position, audit
    committee membership or a non-executive or supervisory board seat in the audited entity. -/
def coolingOffYears (r : AuditRole) (pie : Bool) : Nat :=
  match r with
  | .keyPartner => if pie then 2 else 1
  | .otherApproved => 1

/-- Art. 22a: the person may take up the position once the full cooling-off has elapsed. -/
def mayJoinAuditedEntity (r : AuditRole) (pie : Bool) (yearsSinceCeased : Nat) : Bool :=
  decide (coolingOffYears r pie ≤ yearsSinceCeased)

/-- Art. 22a: the PIE rule for key partners is the strictest: whoever may join under it may join
    in any other case. -/
theorem mayJoin_of_pie_partner (r : AuditRole) (pie : Bool) (y : Nat)
    (h : mayJoinAuditedEntity .keyPartner true y = true) : mayJoinAuditedEntity r pie y = true := by
  have h2 : 2 ≤ y := by simpa [mayJoinAuditedEntity, coolingOffYears] using h
  cases r <;> cases pie <;> simp [mayJoinAuditedEntity, coolingOffYears] <;>
    first | omega | (apply decide_eq_true; omega)

/-- Art. 24b(5) and (5a): audit or assurance file closure, no later than 60 days after
    signature of the report. -/
def fileClosureDeadline (signature : Date) : Date := signature.addDays 60

/-! ## Regulation Art. 4(1), (2): contingent fees and the non-audit services cap -/

/-- Art. 4(1): a fee basis. -/
inductive FeeBasis where
  /-- Fixed or time-based. -/
  | ordinary
  /-- Calculated on a predetermined basis relating to the outcome of a transaction or the
      result of the work performed. -/
  | outcomeBased
  /-- Established by a court or a competent authority. -/
  | setByAuthority
  deriving DecidableEq, Repr

/-- Art. 4(1): statutory audit fees for a PIE must not be contingent; fees set by a court or
    competent authority are not contingent. -/
def feeAllowed : FeeBasis → Bool
  | .outcomeBased => false
  | _ => true

/-- The fees paid by the audited entity, its parent and controlled undertakings in a financial
    year (Art. 4(2)). -/
structure YearFees where
  /-- Statutory audit fees (entity, parent, controlled undertakings, consolidated accounts). -/
  audit : Nat
  /-- Fees for non-audit services other than prohibited ones, subject to the cap. -/
  cappedNas : Nat
  /-- Fees for sustainability assurance and for non-audit services required by Union or
      national law (Art. 4(2) second subparagraph): excluded from the cap. -/
  excludedNas : Nat
  deriving DecidableEq, Repr

/-- Whether any non-audit services were provided in a year. -/
def YearFees.anyNas (y : YearFees) : Bool := decide (0 < y.cappedNas + y.excludedNas)

/-- Art. 4(2): the cap applies to the current year if non-audit services are provided in it and
    in each of the three preceding years (`prev`, most recent first). -/
def capApplies (current : YearFees) (prev : List YearFees) : Bool :=
  current.anyNas && decide (3 ≤ prev.length) && (prev.take 3).all YearFees.anyNas

/-- Art. 4(2): the sum of audit fees of the three preceding years. -/
def auditBase (prev : List YearFees) : Nat := ((prev.take 3).map YearFees.audit).foldr (· + ·) 0

/-- Art. 4(2): the cap amount, 70 % of the three-year average, rounded down. -/
def capAmount (prev : List YearFees) : Nat := 70 * auditBase prev / 300

/-- Art. 4(2): exact test: the capped fees do not exceed 70 % of the average. -/
def withinCap (current : YearFees) (prev : List YearFees) : Bool :=
  decide (current.cappedNas * 300 ≤ 70 * auditBase prev)

/-- Art. 4(2): compliance in a year, taking into account a competent authority exemption under
    the third subparagraph (`exempt`). -/
def nasCapCompliant (current : YearFees) (prev : List YearFees) (exempt : Bool) : Bool :=
  !capApplies current prev || exempt || withinCap current prev

/-- Art. 4(2) third subparagraph: an exemption may cover at most two financial years. -/
def exemptionPeriodValid (years : Nat) : Bool := decide (years ≤ 2)

/-- Art. 4(2): the exact test and the rounded-down cap amount agree. -/
theorem withinCap_iff (c : YearFees) (p : List YearFees) :
    withinCap c p = true ↔ c.cappedNas ≤ capAmount p := by
  simp only [withinCap, capAmount, decide_eq_true_eq]
  rw [Nat.le_div_iff_mul_le (by decide)]

/-- Art. 4(2) second subparagraph: excluded services (sustainability assurance, services required
    by law) never affect compliance with the cap. -/
theorem excluded_irrelevant (c : YearFees) (p : List YearFees) (e : Nat) :
    withinCap { c with excludedNas := e } p = withinCap c p := rfl

/-- Art. 4(2): if non-audit services were not provided in each of the three preceding years,
    there is no cap (first three years of a relationship). -/
theorem no_cap_first_years (c : YearFees) (p : List YearFees) (h : p.length < 3) :
    nasCapCompliant c p false = true := by
  simp [nasCapCompliant, capApplies]; omega

/-- Art. 4(2): the cap is monotone in past audit fees: more audit fees allow more non-audit fees. -/
theorem withinCap_mono (c : YearFees) (p q : List YearFees) (h : auditBase p ≤ auditBase q)
    (hw : withinCap c p = true) : withinCap c q = true := by
  simp only [withinCap, decide_eq_true_eq] at *; omega

/-! ## Regulation Art. 4(3): fee dependence -/

/-- Art. 4(3): fees from the PIE exceed 15 % of the auditor's total fees in a year. -/
def dependentYear (fromPie total : Nat) : Bool := decide (fromPie * 100 > 15 * total)

/-- Number of consecutive dependent years, most recent first. -/
def dependentRun : List Bool → Nat
  | [] => 0
  | true :: rest => dependentRun rest + 1
  | false :: _ => 0

/-- Art. 4(3): consequences of fee dependence. -/
inductive DependenceStage where
  /-- Fewer than three consecutive dependent years: no specific duty. -/
  | none
  /-- Three years: disclose to the audit committee, discuss threats and safeguards; the
      committee considers an engagement quality control review. -/
  | disclose
  /-- Continued dependence: the audit committee decides on objective grounds whether the auditor
      may continue for an additional period (fourth and fifth year). -/
  | committeeDecision
  /-- Beyond the additional period of at most two years: the auditor may not continue. -/
  | mustStop
  deriving DecidableEq, Repr

/-- Art. 4(3): the stage given the dependence history (most recent first). -/
def dependenceStage (h : List Bool) : DependenceStage :=
  let k := dependentRun h
  if k < 3 then .none else if k = 3 then .disclose else if k ≤ 5 then .committeeDecision
  else .mustStop

/-- Art. 4(3): a single year below 15 % resets the count. -/
theorem stage_reset (h : List Bool) : dependenceStage (false :: h) = .none := by
  simp [dependenceStage, dependentRun]

/-- Art. 4(3): six consecutive dependent years always end the engagement. -/
theorem stage_six (h : List Bool) :
    dependenceStage (true :: true :: true :: true :: true :: true :: h) = .mustStop := by
  simp [dependenceStage, dependentRun]

/-! ## Regulation Art. 5: prohibited non-audit services -/

/-- Art. 5(1) second subparagraph: the prohibited non-audit services. -/
inductive Service where
  /-- (a)(i) preparation of tax forms. -/
  | taxForms
  /-- (a)(ii) payroll tax. -/
  | payrollTax
  /-- (a)(iii) customs duties. -/
  | customs
  /-- (a)(iv) identification of public subsidies and tax incentives, unless required by law. -/
  | subsidies
  /-- (a)(v) support regarding tax inspections, unless required by law. -/
  | taxInspections
  /-- (a)(vi) calculation of direct, indirect and deferred tax. -/
  | taxCalculation
  /-- (a)(vii) tax advice. -/
  | taxAdvice
  /-- (b) any part in management or decision-making. -/
  | management
  /-- (c) bookkeeping, accounting records, financial statements, sustainability reporting. -/
  | bookkeeping
  /-- (d) payroll services. -/
  | payroll
  /-- (e) designing and implementing internal control, risk management or financial IT. -/
  | internalControlDesign
  /-- (f) valuation services. -/
  | valuation
  /-- (g) legal services: general counsel, negotiation, advocacy in litigation. -/
  | legal
  /-- (h) internal audit function. -/
  | internalAudit
  /-- (i) financing, capital structure and investment strategy (other than assurance such as
      comfort letters). -/
  | financing
  /-- (j) promoting, dealing in or underwriting shares of the audited entity. -/
  | shares
  /-- (k) human resources (key management recruitment, organisation design, cost control). -/
  | humanResources
  /-- Any other non-audit service (for example assurance not listed, comfort letters). -/
  | other
  /-- Assurance of sustainability reporting. -/
  | sustainabilityAssurance
  deriving DecidableEq, Repr

/-- Art. 5(1): the service is on the prohibited list. -/
def Service.prohibited : Service → Bool
  | .other | .sustainabilityAssurance => false
  | _ => true

/-- Art. 5(1) tax services (point (a)). -/
def Service.isTax : Service → Bool
  | .taxForms | .payrollTax | .customs | .subsidies | .taxInspections | .taxCalculation
  | .taxAdvice => true
  | _ => false

/-- Art. 5(3): services a Member State may allow: (a)(i), (a)(iv) to (vii) and (f). -/
def Service.derogable : Service → Bool
  | .taxForms | .subsidies | .taxInspections | .taxCalculation | .taxAdvice | .valuation => true
  | _ => false

/-- Art. 5(3) conditions. -/
structure DerogationConditions where
  /-- (a) no direct or immaterial effect on the audited financial statements. -/
  immaterial : Bool
  /-- (b) the estimation documented in the additional report to the audit committee. -/
  documented : Bool
  /-- (c) the independence principles of the Directive are complied with. -/
  independent : Bool
  deriving DecidableEq, Repr

/-- When the service is provided relative to the audit (Art. 5(1) first subparagraph). -/
inductive Period where
  /-- (a) from the beginning of the audited period to the issue of the audit report. -/
  | auditPeriod
  /-- (b) the financial year immediately preceding that period. -/
  | precedingYear
  /-- Earlier, or after the report. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 5(1), (3), (4): whether the statutory auditor of a PIE (or a network member) may
    provide the service to the entity, its parent or EU controlled undertakings.
    `msDerogation`: the Member State made use of Art. 5(3); `msExtra`: the Member State
    prohibits the service under Art. 5(2); `committeeApproval`: the audit committee approved it
    under Art. 5(4). -/
def mayProvide (s : Service) (p : Period) (msDerogation : Bool) (c : DerogationConditions)
    (msExtra committeeApproval : Bool) : Bool :=
  let banned :=
    match p with
    | .auditPeriod =>
        msExtra ||
        (s.prohibited && !(msDerogation && s.derogable && c.immaterial && c.documented &&
          c.independent))
    | .precedingYear => s == .internalControlDesign
    | .outside => false
  !banned && (p != .auditPeriod || s == .sustainabilityAssurance || committeeApproval)

/-- Art. 5(1)(b): in the year preceding the audited period, only point (e) services are
    banned. -/
theorem preceding_year_only_e (s : Service) (d : Bool) (c : DerogationConditions) (x a : Bool) :
    mayProvide s .precedingYear d c x a = !(s == .internalControlDesign) := by
  simp [mayProvide]

/-- Art. 5(3): bookkeeping (point (c)) can never be allowed during the audit period, whatever
    the Member State option. -/
theorem bookkeeping_never (d : Bool) (c : DerogationConditions) (x a : Bool) :
    mayProvide .bookkeeping .auditPeriod d c x a = false := by
  simp [mayProvide, Service.prohibited, Service.derogable]

/-- Art. 5(4) second subparagraph: sustainability assurance needs no audit committee approval. -/
theorem sustainability_no_approval (d : Bool) (c : DerogationConditions) :
    mayProvide .sustainabilityAssurance .auditPeriod d c false false = true := by
  simp [mayProvide, Service.prohibited]

/-- Art. 5(5)(a): for network services to a third-country subsidiary, points (b), (c) and (e)
    are deemed to affect independence and cannot be mitigated. -/
def Service.unmitigable : Service → Bool
  | .management | .bookkeeping | .internalControlDesign => true
  | _ => false

/-- Art. 5(5): the auditor may continue after a network member provided a prohibited service to
    a third-country controlled undertaking only if the service can be mitigated, safeguards are
    applied, and the auditor justifies that judgement is unaffected. -/
def mayContinueAfterThirdCountry (s : Service) (safeguards justified : Bool) : Bool :=
  !s.prohibited || (!s.unmitigable && safeguards && justified)

/-- Directive Art. 25c(1): services prohibited to the provider of sustainability assurance of a
    PIE: points (b), (c) and (e) to (k). -/
def Service.prohibitedForSustainabilityAssurer (s : Service) : Bool :=
  s.prohibited && !s.isTax && s != .payroll

/-- Directive Art. 25c: every service prohibited to the sustainability assurer is prohibited to
    the statutory auditor. -/
theorem sustainability_list_sub (s : Service) (h : s.prohibitedForSustainabilityAssurer = true) :
    s.prohibited = true := by
  cases s <;> simp_all [Service.prohibitedForSustainabilityAssurer]

/-- Directive Art. 25c: the sustainability assurer may provide tax advice; the statutory auditor
    may not (absent an Art. 5(3) derogation): the lists differ. -/
theorem tax_advice_lists_differ :
    Service.taxAdvice.prohibitedForSustainabilityAssurer = false ∧
    Service.taxAdvice.prohibited = true := by decide

/-! ## Regulation Art. 16: selection procedure -/

/-- Directive 2003/71/EC Art. 2(1)(f): SME, at least two of: fewer than 250 employees, balance
    sheet not exceeding EUR 43 000 000, net turnover not exceeding EUR 50 000 000. -/
def prospectusSme (employees balanceSheet turnover : Nat) : Bool :=
  let a := decide (employees < 250)
  let b := decide (balanceSheet ≤ 43000000)
  let c := decide (turnover ≤ 50000000)
  (a && b) || (a && c) || (b && c)

/-- Directive 2003/71/EC Art. 2(1)(t): company with reduced market capitalisation: average
    market capitalisation below EUR 100 000 000 on end-year quotes of the three previous
    calendar years. -/
def reducedMarketCap (cap1 cap2 cap3 : Nat) : Bool := decide (cap1 + cap2 + cap3 < 300000000)

/-- Regulation Art. 16(4) and Directive Art. 39(2): the small-PIE relief (point (f) or (t)). -/
def smallPie (employees balanceSheet turnover cap1 cap2 cap3 : Nat) : Bool :=
  prospectusSme employees balanceSheet turnover || reducedMarketCap cap1 cap2 cap3

/-- Art. 16(2), (3), (4): the selection procedure and two choices are required unless it is a
    renewal under Art. 17(1), (2), or the entity is a small PIE (selection procedure only), or
    the Directive Art. 37(2) alternative system applies (Art. 16(1)). -/
structure Appointment where
  /-- A renewal under Art. 17(1) and (2). -/
  renewal : Bool
  /-- The entity meets Directive 2003/71/EC points (f) or (t). -/
  small : Bool
  /-- An alternative appointment system under Directive Art. 37(2). -/
  alternative : Bool
  /-- Choices in the audit committee's recommendation. -/
  choices : Nat
  /-- A selection procedure was organised. -/
  tender : Bool
  /-- The tender excluded firms with less than 15 % of national PIE audit fees. -/
  excludesSmallFirms : Bool
  deriving DecidableEq, Repr

/-- Art. 16(2), (3): the appointment procedure complies. -/
def appointmentOk (a : Appointment) : Bool :=
  a.alternative || a.renewal ||
  (decide (2 ≤ a.choices) && (a.small || (a.tender && !a.excludesSmallFirms)))

/-- Art. 16(3)(a): a firm "received less than 15 %" of the total PIE audit fees in the Member
    State in the previous calendar year: such firms may not be excluded. -/
def protectedSmallFirm (firmFees marketFees : Nat) : Bool := decide (firmFees * 100 < 15 * marketFees)

/-! ## Regulation Art. 17: duration of the engagement -/

/-- Art. 17(4): the extension route chosen. -/
inductive Extension where
  /-- No extension. -/
  | none
  /-- Art. 17(4)(a): public tender, up to 20 years. -/
  | tender
  /-- Art. 17(4)(b): joint audit, up to 24 years. -/
  | jointAudit
  deriving DecidableEq, Repr

/-- The Member State options under Art. 17(2) and (4), and the entity's choices. -/
structure DurationRules where
  /-- Art. 17(2)(b): national maximum (at most 10; 10 if not reduced). -/
  nationalMax : Nat
  /-- Art. 17(4): the Member State allows extensions. -/
  extensionsAllowed : Bool
  /-- The route used, with general meeting approval under Art. 17(5). -/
  route : Extension
  /-- Art. 17(6): competent authority's exceptional extension, at most two years. -/
  exceptional : Nat
  deriving DecidableEq, Repr

/-- Art. 17(1), (2)(b): the base maximum duration. -/
def DurationRules.base (r : DurationRules) : Nat := min r.nationalMax 10

/-- Art. 17(4): maximum after extension. -/
def DurationRules.extended (r : DurationRules) : Nat :=
  if r.extensionsAllowed then
    match r.route with
    | .none => r.base
    | .tender => max r.base 20
    | .jointAudit => max r.base 24
  else r.base

/-- Art. 17(6): the exceptional additional engagement is possible only where the conditions of
    Art. 17(4)(a) or (b) are met, and lasts at most two years. -/
def DurationRules.maxTenure (r : DurationRules) : Nat :=
  r.extended + (if r.route != .none then min r.exceptional 2 else 0)

/-- Art. 17: the auditor may audit its `n`-th consecutive financial year of the engagement
    (counted from the first year of the engagement letter, Art. 17(8)). -/
def mayAuditYear (r : DurationRules) (n : Nat) : Bool := decide (1 ≤ n ∧ n ≤ r.maxTenure)

/-- Art. 17: the absolute ceiling is 26 years (24 with a joint audit, plus two exceptional). -/
theorem maxTenure_le (r : DurationRules) : r.maxTenure ≤ 26 := by
  obtain ⟨m, e, route, x⟩ := r
  unfold DurationRules.maxTenure DurationRules.extended DurationRules.base
  cases e <;> cases route <;> simp <;> omega

/-- Art. 17(1): without extension, at most 10 years. -/
theorem maxTenure_no_route (r : DurationRules) (h : r.route = .none) : r.maxTenure ≤ 10 := by
  unfold DurationRules.maxTenure DurationRules.extended DurationRules.base
  simp [h]; omega

/-- Art. 17(4)(a): the tender route yields at most 22 years (20 plus the Art. 17(6) two). -/
theorem maxTenure_tender (r : DurationRules) (h : r.route = .tender) : r.maxTenure ≤ 22 := by
  unfold DurationRules.maxTenure DurationRules.extended DurationRules.base
  simp [h]; split <;> omega

/-- Art. 17(3): after the maximum duration, the auditor and its EU network may not audit the
    entity within the following four years: allowed again only after four full years. -/
def mayReturn (yearsSinceEnd : Nat) : Bool := decide (4 ≤ yearsSinceEnd)

/-- Art. 17(7): key audit partners: national maximum (at most 7). A partner may participate in a
    year if they have participated in fewer than the maximum consecutive years before, or after
    a three-year interruption. -/
def partnerMayParticipate (nationalMax yearsServed yearsSinceCessation : Nat)
    (returning : Bool) : Bool :=
  if returning then decide (3 ≤ yearsSinceCessation)
  else decide (yearsServed < min nationalMax 7)

/-- Art. 17(7): no partner serves an eighth consecutive year. -/
theorem partner_eighth_year (m c : Nat) : partnerMayParticipate m 7 c false = false := by
  simp [partnerMayParticipate]; omega

/-- Art. 41(1), (2): engagements at 16 June 2014 (entry into force) of a given length. The date
    from which the entity may no longer enter into or renew the engagement, if any. -/
def transitionalCutoff (yearsAt2014 : Nat) : Option Date :=
  if 20 ≤ yearsAt2014 then some ⟨2020, 6, 17⟩
  else if 11 ≤ yearsAt2014 then some ⟨2023, 6, 17⟩
  else none

/-- Art. 41(1), (2): at 10 December 2026 both transitional cut-offs have passed. -/
theorem transitional_spent (y : Nat) (d : Date) (h : transitionalCutoff y = some d) :
    d ≤ (⟨2026, 12, 10⟩ : Date) := by
  unfold transitionalCutoff at h
  split at h
  · cases h; decide
  · split at h
    · cases h; decide
    · cases h

/-- Art. 44: entry into force, 20th day after publication on 27 May 2014. -/
def regulationInForce : Date := (⟨2014, 5, 27⟩ : Date).addDays 20

/-- Art. 44: application date. -/
def regulationApplies : Date := ⟨2016, 6, 17⟩

/-! ## Reporting, retention and oversight periods -/

/-- Regulation Art. 13(1): transparency report at the latest four months after the end of the
    financial year. -/
def transparencyDeadline (yearEnd : Date) : Date := yearEnd.addMonths 4

/-- Regulation Art. 13(1): the report must remain on the website at least five years. -/
def transparencyAvailableUntil (published : Date) : Date := published.addMonths 60

/-- Regulation Art. 15: records kept for at least five years after their creation. -/
def retentionUntil (created : Date) : Date := created.addMonths 60

/-- Regulation Art. 26(2) and Directive Art. 29(1)(h): maximum interval between inspections or
    quality assurance reviews, in years. Auditors of PIEs other than small and medium-sized
    undertakings: three years; others: six years. -/
def inspectionInterval (auditsLargePie : Bool) : Nat := if auditsLargePie then 3 else 6

/-- Regulation Art. 26(2): an inspection is due if the interval has elapsed. -/
def inspectionDue (auditsLargePie : Bool) (yearsSinceLast : Nat) : Bool :=
  decide (inspectionInterval auditsLargePie ≤ yearsSinceLast)

/-- Regulation Art. 26(8): recommendations on the internal quality control system must be
    implemented within the period set, at most 12 months. -/
def recommendationPeriodValid (months : Nat) : Bool := decide (months ≤ 12)

/-- Regulation Art. 21, 26(5)(b), Directive Arts. 2(15), 29(2)(b): three-year cooling-off for
    inspectors, reviewers, non-practitioners and members of competent authorities. -/
def oversightCoolingOk (yearsSinceAssociation : Nat) : Bool := decide (3 ≤ yearsSinceAssociation)

/-- Directive Art. 30a(1)(c), (ca), (e): a temporary prohibition lasts at most three years. -/
def banDurationValid (years : Nat) : Bool := decide (years ≤ 3)

/-- Directive Art. 30c(3): publication of sanctions remains online at least five years after all
    rights of appeal are exhausted or expired. -/
def publicationMinimumUntil (finalDate : Date) : Date := finalDate.addMonths 60

/-- Regulation Art. 30(5): CEAOB chair: elected by a two-thirds majority; four-year term; no
    consecutive terms, re-election after a four-year cooling-off. -/
def ceaobChairElected (votesFor members : Nat) : Bool := decide (votesFor * 3 ≥ members * 2)

/-- Regulation Art. 30(5): eligibility of a former chair after `yearsSinceTerm`. -/
def ceaobChairEligible (formerChair : Bool) (yearsSinceTerm : Nat) : Bool :=
  !formerChair || decide (4 ≤ yearsSinceTerm)

/-! ## Directive Arts. 37 to 39: shareholders and the audit committee -/

/-- Directive Art. 37(3) second subparagraph: holders of "more than 5 %" of voting rights or
    capital of a large undertaking may table a resolution for a third-party report on the
    sustainability reporting (shares in basis points). -/
def mayRequestThirdPartyReport (votesBp capitalBp : Nat) : Bool :=
  decide (votesBp > 500) || decide (capitalBp > 500)

/-- Directive Art. 38(3)(a): holders of "5 % or more" may bring a claim for dismissal of a PIE
    auditor on proper grounds. -/
def mayClaimDismissal (votesBp capitalBp : Nat) : Bool :=
  decide (votesBp ≥ 500) || decide (capitalBp ≥ 500)

/-- Directive Arts. 37(3) and 38(3): exactly 5 % suffices for a dismissal claim but not for a
    third-party report resolution. -/
theorem five_percent_asymmetry :
    mayClaimDismissal 500 0 = true ∧ mayRequestThirdPartyReport 500 0 = false := by decide

/-- Directive Art. 38(1): divergence of opinions on accounting treatments, audit or assurance
    procedures is not a proper ground for dismissal. -/
inductive DismissalGround where
  | divergenceOfOpinion
  | other (proper : Bool)
  deriving DecidableEq, Repr

/-- Directive Art. 38(1): whether a ground permits dismissal. -/
def DismissalGround.permits : DismissalGround → Bool
  | .divergenceOfOpinion => false
  | .other p => p

/-- An audit committee (Art. 39(1)). -/
structure Committee where
  /-- Number of members. -/
  members : Nat
  /-- Members independent of the audited entity. -/
  independent : Nat
  /-- Members with competence in accounting and/or auditing. -/
  competent : Nat
  /-- The chair is independent. -/
  chairIndependent : Bool
  /-- All members are members of the administrative or supervisory body (Art. 39(5)). -/
  allBoardMembers : Bool
  deriving DecidableEq, Repr

/-- Art. 39(1) and (5): composition: at least one competent member; a majority of independent
    members and an independent chair, unless the Member State uses the Art. 39(5) exemption and
    all members sit on the administrative or supervisory body. -/
def committeeOk (c : Committee) (msExemption : Bool) : Bool :=
  decide (1 ≤ c.competent) &&
  ((msExemption && c.allBoardMembers) ||
    (decide (c.independent * 2 > c.members) && c.chairIndependent))

/-- Art. 39(1): a committee half of whose members are independent does not satisfy the
    majority rule. -/
theorem half_independent_not_enough (n : Nat) (b : Bool) :
    committeeOk ⟨2 * n, n, 1, true, false⟩ b = false := by
  simp [committeeOk]; omega

/-- Art. 39(3)(d): a non-listed credit institution which has issued only debt securities, with a
    total nominal amount below EUR 100 000 000 and no prospectus, may be exempted. -/
def creditInstitutionExempt (sharesListed onlyDebt : Bool) (nominal : Nat) (prospectus : Bool) :
    Bool :=
  !sharesListed && onlyDebt && decide (nominal < 100000000) && !prospectus

/-! ## Dates of the sustainability amendments -/

/-- Directive Art. 26a(3) as amended by 2026/470: deadline for limited assurance standards. -/
def limitedAssuranceStandardsDeadline : Date := ⟨2027, 7, 1⟩

/-- Directive Art. 45(5b): the transitional third-country regime applies to assurance reports
    for financial years starting from 1 January 2025 to 31 December 2030. -/
def thirdCountryTransitional (fyStart : Date) : Bool :=
  decide ((⟨2025, 1, 1⟩ : Date) ≤ fyStart) && decide (fyStart ≤ (⟨2030, 12, 31⟩ : Date))

/-- Directive Art. 48a(5): objection period for delegated acts, in months: four, extended by two
    on initiative. Regulation Art. 39(5): two, extended by two. -/
def objectionPeriod (directive extended : Bool) : Nat :=
  (if directive then 4 else 2) + (if extended then 2 else 0)

/-! ### Art. 43 of 32014R0537: repeal -/

/-- Art. 43 of 32014R0537: Commission Decision 2005/909/EC is repealed. -/
def art43Repealed : String := "Commission Decision 2005/909/EC"

end EuLaw.Company.Audit

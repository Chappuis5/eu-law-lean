import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Company.Accounting

/-!
# Directive (EU) 2024/1760 on corporate sustainability due diligence (CSDDD)

Directive (EU) 2024/1760 of the European Parliament and of the Council of 13 June 2024 on
corporate sustainability due diligence and amending Directive (EU) 2019/1937 and Regulation (EU)
2023/2859, OJ L, 2024/1760, 5.7.2024, ELI <http://data.europa.eu/eli/dir/2024/1760/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024L1760>.

## Version used

Consolidated version 02024L1760-20260318, retrieved from CELLAR on 11 December 2026. It includes
the two amending acts recorded by CELLAR and the corrigendum of 10 November 2025:

* Directive (EU) 2025/794 ("stop-the-clock", M1). Its postponement of transposition and of the
  phased application in Art. 37 has itself been overtaken: no M1 marker is left in the
  consolidated text, every provision it touched having been replaced again by M2.
* Directive (EU) 2026/470 (Omnibus I, M2), OJ L, 2026/470, 26.2.2026. It raised the scope
  thresholds of Art. 2 to more than 5 000 employees and more than EUR 1 500 million of turnover,
  limited the in-depth assessment and information requests (Art. 8(2), (2a)), deleted Art. 22
  (transition plan for climate change mitigation), Art. 29(1) (the harmonised liability rule),
  Art. 29(3)(d) and (7), Art. 13(3)(c) and (e) and Art. 36(1), replaced the penalty floor of
  Art. 27(4) with a 3 % maximum, and replaced the phased application of Art. 37 with a single
  date (transposition by 26 July 2028, application from 26 July 2029, Art. 16 for financial
  years starting on or after 1 January 2030).

No amending act later than that version is recorded. Pending proposals were not checked against
their text; none is modelled. CELLAR links no judgment of the Court of Justice to the Directive;
no case law is cited.

## Checked figures and rules

* Art. 2(1): EU companies: (a) more than 5 000 employees on average and more than
  EUR 1 500 000 000 net worldwide turnover in the last financial year; (b) ultimate parent of a
  group reaching those thresholds; (c) franchising or licensing in the Union with royalties of
  more than EUR 75 000 000 and net worldwide turnover of more than EUR 275 000 000, own or group.
* Art. 2(2): third-country companies: the same amounts as net turnover generated in the Union
  and royalties in the Union in the financial year preceding the last financial year; no
  employee test.
* Art. 2(3): exemption of a pure holding ultimate parent on application, with a designated EU
  subsidiary (Boolean conditions). Art. 2(4): employees counted on a full-time equivalent
  basis, agency and non-standard workers included. Art. 2(5): entry after two consecutive
  financial years, exit after two consecutive years below (reusing the two-year rule of
  `EuLaw.Company.Accounting`). Art. 2(6), (7): competent Member State. Art. 2(8): AIFs and
  UCITS excluded. Art. 3(1)(a): the three kinds of "company".
* Art. 4: maximum harmonisation of Arts. 6, 8, 9, 10(1) to (5), 11(1) to (6) and 14 to 16.
* Art. 5(1): the eight due diligence actions; Art. 5(4): retention for at least 5 years,
  extended until proceedings conclude.
* Art. 6(2): the five conditions for fulfilment at group level (Boolean).
* Art. 7(2), (3): the three elements of the policy, review at least every 24 months.
* Art. 8(2a)(a): information requests to business partners, with the extra condition for
  partners with fewer than 5 000 employees.
* Art. 9: prioritisation by severity and likelihood (dominance reading, see Assumptions).
* Arts. 10(6) and 11(7): the last-resort ladder (refrain, suspend where the governing law so
  entitles, enhanced action plan), the "manifestly more severe" exception and the shield for
  continued engagement; the national option to suspend. Arts. 10(5), 11(6): the company bears the
  cost of verification towards SMEs.
* Art. 12: remediation mandatory where the company caused or jointly caused the impact,
  voluntary where only a business partner did.
* Art. 13(3): the three consultation stages left after M2; Art. 13(6): initiatives never
  suffice for the company's own employees.
* Art. 14(2): who may complain; civil society organisations only on environmental impacts
  unless they represent affected persons. Art. 14(3): a well-founded complaint counts as
  identified.
* Art. 15: monitoring at least every 5 years.
* Art. 16: annual statement within 12 months of the balance sheet date (the same rule as
  Art. 30(1) of Directive 2013/34, theorem `statementDeadline_eq_accounting`), exemption of
  sustainability reporters, authorised-representative information for third-country companies,
  delegated acts by 31 March 2029.
* Art. 17: ESAP from 1 January 2031, collection body by 31 December 2030.
* Arts. 18, 19(3), 24(7), 36(2): Commission and Member State deadlines.
* Art. 23: authorised representative of a third-country company.
* Art. 24(2), (3): competent supervisory authority and its reference date.
* Art. 27: the eight factors, minimum penalties (pecuniary penalty, public statement on
  non-payment), maximum limit of 3 % of net worldwide turnover in the financial year preceding
  the decision, consolidated for ultimate parents under Art. 2(1)(b), (c) and 2(2)(b), (c);
  publication for at least five years.
* Art. 28(4): reply to a request for assistance within 1 month, extendable by at most two.
* Art. 29: full compensation without overcompensation (Art. 29(2)); limitation period of at least
  five years and not shorter than the national general regime, not running before the
  infringement has ceased and the claimant knows (Art. 29(3)(a)); joint and several liability
  (Art. 29(5)).
* Art. 34(2), (6): delegation from 25 July 2024, objection period of two months plus two.
* Art. 37: transposition by 26 July 2028, application from 26 July 2029, Art. 16 for financial
  years starting on or after 1 January 2030.
* Art. 38: entry into force on the twentieth day after publication on 5 July 2024, so
  25 July 2024 (computed with `OfficialJournal.entryIntoForce`).

Not modelled: the Annex (lists of rights and environmental instruments), the content of the
definitions of Art. 3 other than "company", the details of Art. 5(2), (3), the measures listed
in Arts. 10(2) and 11(3) (Boolean at most), Arts. 18 to 21 beyond their dates, Art. 25 and 26
(powers and substantiated concerns), Art. 28 beyond Art. 28(4), Arts. 30 to 33 and 35.

## Assumptions

* Amounts are in euro cents; the "average" employee number is an input in whole full-time
  equivalents (Art. 2(4)).
* Art. 2(1)(c) and 2(2)(c): the royalty and turnover conditions are both read on the company's
  own figures or both on its group's consolidated figures, not mixed.
* Art. 2(1) and (2): when several points are met, the first in the order (a), (b), (c) is
  reported. Art. 27(4): the consolidated basis applies to a company qualifying under point (b)
  or (c) that is an ultimate parent company; under point (a) its own turnover counts.
* Art. 2(7) and 24(3): "has branches located in different Member States" is read on the set of
  Member States; ties in Union turnover are resolved in favour of the first State listed.
* Art. 9: an order of treatment is lawful when no impact is addressed before one that is at least
  as severe and at least as likely and strictly more so in one respect. Severity and likelihood
  are ordinal scores supplied by the user.
* Art. 29(3)(a): the minimum limitation period is expressed in whole years and counted with
  `Date.addMonths`.
-/

namespace EuLaw.Company.DueDiligence

open EuLaw.Time

/-! ## Art. 2: scope -/

/-- Art. 2(1)(a), 2(2)(a): EUR 1 500 000 000, in cents. -/
def turnoverThreshold : Nat := 150000000000

/-- Art. 2(1)(a): more than 5 000 employees on average. -/
def employeeThreshold : Nat := 5000

/-- Art. 2(1)(c), 2(2)(c): royalties of more than EUR 75 000 000, in cents. -/
def royaltyThreshold : Nat := 7500000000

/-- Art. 2(1)(c), 2(2)(c): net turnover of more than EUR 275 000 000, in cents. -/
def franchiseTurnoverThreshold : Nat := 27500000000

/-- Art. 2(4): workforce in the financial year, in full-time equivalents. -/
structure Workforce where
  /-- Full-time employees (average). -/
  fullTime : Nat
  /-- Part-time employees, on a full-time equivalent basis (Art. 2(4) first sentence). -/
  partTimeFTE : Nat
  /-- Temporary agency workers and workers in non-standard forms of employment meeting the CJEU
      worker criteria, counted as if employed directly (Art. 2(4) second sentence). -/
  agencyAndNonStandard : Nat
  deriving Repr

/-- Art. 2(4): number of employees for Art. 2(1). -/
def Workforce.count (w : Workforce) : Nat := w.fullTime + w.partTimeFTE + w.agencyAndNonStandard

/-- Art. 2(1): figures of an EU company (or of its group, consolidated) for the last financial
year for which (consolidated) annual financial statements have been or should have been
adopted. Amounts in cents. -/
structure EUFigures where
  /-- Average number of employees (Art. 2(4)). -/
  employees : Nat
  /-- Net worldwide turnover (Art. 3(1)(m)). -/
  turnover : Nat
  /-- Royalties from qualifying franchising or licensing agreements in the Union with
      independent third parties (common identity, business concept, uniform methods). -/
  royalties : Nat
  deriving Repr

/-- Art. 2(1)(a) thresholds, on given figures. -/
def EUFigures.meetsSize (f : EUFigures) : Bool :=
  decide (employeeThreshold < f.employees) && decide (turnoverThreshold < f.turnover)

/-- Art. 2(1)(c) thresholds, on given figures. -/
def EUFigures.meetsFranchise (f : EUFigures) : Bool :=
  decide (royaltyThreshold < f.royalties) && decide (franchiseTurnoverThreshold < f.turnover)

/-- Art. 2(1) and (2): the point under which a company is in scope. -/
inductive Point where
  /-- Point (a): the company's own figures. -/
  | a
  /-- Point (b): ultimate parent of a group reaching the point (a) thresholds. -/
  | b
  /-- Point (c): franchising or licensing. -/
  | c
  deriving DecidableEq, Repr

/-- Art. 2(1): an EU company with its own figures and, if it is an ultimate parent company
(Art. 3(1)(r)), its group's consolidated figures. -/
structure EUCompany where
  /-- Own figures. -/
  own : EUFigures
  /-- Consolidated figures of the group of which it is the ultimate parent, if any. -/
  group : Option EUFigures
  deriving Repr

/-- Art. 2(1): the point met by an EU company, if any. -/
def euPoint (c : EUCompany) : Option Point :=
  if c.own.meetsSize then some .a
  else if (c.group.map EUFigures.meetsSize).getD false then some .b
  else if c.own.meetsFranchise || (c.group.map EUFigures.meetsFranchise).getD false then some .c
  else none

/-- Art. 2(2): figures of a third-country company (or its group) for the financial year
preceding the last financial year. Amounts in cents. -/
structure TCFigures where
  /-- Net turnover generated in the Union. -/
  unionTurnover : Nat
  /-- Royalties from qualifying franchising or licensing agreements, in the Union. -/
  unionRoyalties : Nat
  deriving Repr

/-- Art. 2(2)(a) threshold. -/
def TCFigures.meetsSize (f : TCFigures) : Bool := decide (turnoverThreshold < f.unionTurnover)

/-- Art. 2(2)(c) thresholds. -/
def TCFigures.meetsFranchise (f : TCFigures) : Bool :=
  decide (royaltyThreshold < f.unionRoyalties) &&
    decide (franchiseTurnoverThreshold < f.unionTurnover)

/-- Art. 2(2): a third-country company with its own and, if ultimate parent, group figures. -/
structure TCCompany where
  /-- Own figures. -/
  own : TCFigures
  /-- Consolidated group figures, if the company is an ultimate parent company. -/
  group : Option TCFigures
  deriving Repr

/-- Art. 2(2): the point met by a third-country company, if any. -/
def tcPoint (c : TCCompany) : Option Point :=
  if c.own.meetsSize then some .a
  else if (c.group.map TCFigures.meetsSize).getD false then some .b
  else if c.own.meetsFranchise || (c.group.map TCFigures.meetsFranchise).getD false then some .c
  else none

/-- Art. 2(5): yearly flag encoded for the two-year rule of `Accounting` (threshold 1). -/
def encodeMet (b : Bool) : Nat := if b then 2 else 0

/-- Art. 2(5): status after a chronological list of financial years, each flagged when the
conditions of Art. 2(1) or (2) were met. Entry after two consecutive years met, exit after two
consecutive years not met, otherwise unchanged; reuses `Accounting.twoYearStatus`. -/
def inScopeHistory (years : List Bool) : Bool :=
  Accounting.twoYearStatus 1 (years.map encodeMet)

/-- Art. 2(5) first sentence: two consecutive years meeting the conditions bring the company in
scope, whatever came before. -/
theorem inScope_enter (l : List Bool) : inScopeHistory (l ++ [true, true]) = true := by
  cases l with
  | nil => decide
  | cons x xs =>
    simp only [inScopeHistory, List.cons_append, List.map_cons, List.map_append,
      Accounting.twoYearStatus]
    exact Accounting.twoYear_enter 1 (xs.map encodeMet) 2 2 (by decide) (by decide) false _

/-- Art. 2(5) second sentence: two consecutive years below take it out of scope. -/
theorem inScope_exit (l : List Bool) : inScopeHistory (l ++ [false, false]) = false := by
  cases l with
  | nil => decide
  | cons x xs =>
    simp only [inScopeHistory, List.cons_append, List.map_cons, List.map_append,
      Accounting.twoYearStatus]
    exact Accounting.twoYear_exit 1 (xs.map encodeMet) 0 0 (by decide) (by decide) false _

/-- Art. 2(5): a single year above the thresholds is not enough (counterexample). -/
theorem single_year_not_enough : inScopeHistory [false, true] = false := by decide

/-- Art. 3(1)(a): kinds of legal person that are a "company". -/
inductive Form where
  /-- Art. 3(1)(a)(i): a form listed in Annex I or II to Directive 2013/34. -/
  | annexForm
  /-- Art. 3(1)(a)(ii): a comparable third-country form. -/
  | comparableThirdCountry
  /-- Art. 3(1)(a)(iii): a regulated financial undertaking, whatever its form. -/
  | regulatedFinancial
  /-- Any other legal person. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1)(a): whether a legal person is a "company". -/
def Form.isCompany : Form → Bool
  | .other => false
  | _ => true

/-- Art. 2(3): conditions for the holding exemption of an ultimate parent company. -/
structure HoldingExemption where
  /-- Main activity: holding shares in operational subsidiaries. -/
  mainActivityHolding : Bool
  /-- No management, operational or financial decisions affecting the group. -/
  noManagementDecisions : Bool
  /-- An EU subsidiary is designated to fulfil Arts. 6 to 16 on its behalf. -/
  designatedEUSubsidiary : Bool
  /-- The designated subsidiary has the necessary means and legal authority. -/
  subsidiaryEmpowered : Bool
  /-- Application made to and granted by the competent supervisory authority. -/
  granted : Bool
  deriving Repr

/-- Art. 2(3): exemption from carrying out the obligations. The ultimate parent remains jointly
liable with the designated subsidiary (third subparagraph). -/
def HoldingExemption.exempt (h : HoldingExemption) : Bool :=
  h.mainActivityHolding && h.noManagementDecisions && h.designatedEUSubsidiary &&
    h.subsidiaryEmpowered && h.granted

/-- Art. 2(1), (5), (8) and 3(1)(a): an EU legal person is in scope for the current year. The
history lists, per financial year, whether a point of Art. 2(1) was met. -/
def inScopeEU (form : Form) (aifOrUcits : Bool) (history : List EUCompany) : Bool :=
  form.isCompany && !aifOrUcits && inScopeHistory (history.map fun c => (euPoint c).isSome)

/-- Art. 2(2), (5), (8) and 3(1)(a): the same for a third-country legal person. -/
def inScopeTC (form : Form) (aifOrUcits : Bool) (history : List TCCompany) : Bool :=
  form.isCompany && !aifOrUcits && inScopeHistory (history.map fun c => (tcPoint c).isSome)

/-- Art. 2(8): AIFs and UCITS are never in scope. -/
theorem fund_excluded (f : Form) (h : List EUCompany) : inScopeEU f true h = false := by
  simp [inScopeEU]

/-- Art. 2(1)(a): the size test is monotone in employees and turnover. -/
theorem meetsSize_mono (f g : EUFigures) (he : f.employees ≤ g.employees)
    (ht : f.turnover ≤ g.turnover) (h : f.meetsSize = true) : g.meetsSize = true := by
  simp only [EUFigures.meetsSize, Bool.and_eq_true] at h ⊢
  have h1 := of_decide_eq_true h.1
  have h2 := of_decide_eq_true h.2
  exact ⟨decide_eq_true (Nat.lt_of_lt_of_le h1 he), decide_eq_true (Nat.lt_of_lt_of_le h2 ht)⟩

/-- Art. 2(1)(a) and Art. 16(2): every company meeting the CSDDD size test also exceeds the
CSRD thresholds of Arts. 19a(1) and 29a(1) of Directive 2013/34 as amended by Directive
2026/470 (`Accounting.exceedsCSRD`, in whole euros), so if it is subject to those Articles it
is exempt from the Art. 16(1) statement. -/
theorem meetsSize_exceedsCSRD (f : EUFigures) (h : f.meetsSize = true) :
    Accounting.exceedsCSRD (f.turnover / 100) f.employees = true := by
  simp only [EUFigures.meetsSize, Bool.and_eq_true] at h
  have h1 := of_decide_eq_true h.1
  have h2 := of_decide_eq_true h.2
  unfold employeeThreshold at h1
  unfold turnoverThreshold at h2
  unfold Accounting.exceedsCSRD
  simp only [Bool.and_eq_true]
  exact ⟨decide_eq_true (by omega), decide_eq_true (by omega)⟩

/-- Helper for Art. 2(7) and 24(3): the State with the highest amount, the first on ties. -/
def highest : List (String × Nat) → Option (String × Nat)
  | [] => none
  | x :: rest =>
    match highest rest with
    | none => some x
    | some y => if x.2 < y.2 then some y else some x

/-- Art. 2(6): the Member State competent for an EU company is that of its registered office. -/
def competentStateEU (registeredOffice : String) : String := registeredOffice

/-- Art. 2(7), and Art. 24(3) with the figures of its reference year: the Member State competent
for a third-country company: that of its branch if all its branches are in one State; otherwise
that in which it generated the highest net turnover in the Union. -/
def competentStateTC (branchStates : List String) (unionTurnoverByState : List (String × Nat)) :
    Option String :=
  match branchStates.eraseDups with
  | [s] => some s
  | _ => (highest unionTurnoverByState).map Prod.fst

/-! ## Art. 4: level of harmonisation -/

/-- Art. 4: a provision of the Directive (`para = 0` for the whole Article). -/
structure Provision where
  /-- Article number. -/
  art : Nat
  /-- Paragraph number, 0 for the whole Article. -/
  para : Nat
  deriving DecidableEq, Repr

/-- Art. 4(1): provisions from which national law may not diverge. -/
def maximumHarmonised (p : Provision) : Bool :=
  [6, 8, 9, 14, 15, 16].contains p.art ||
    (p.art == 10 && 1 ≤ p.para && p.para ≤ 5) || (p.art == 11 && 1 ≤ p.para && p.para ≤ 6)

/-- Art. 4(2): more stringent or more specific national provisions are allowed elsewhere. -/
def moreStringentAllowed (p : Provision) : Bool := !maximumHarmonised p

/-! ## Arts. 5 to 7: due diligence, group level, policy -/

/-- Art. 5(1): the eight due diligence actions. -/
inductive Action where
  /-- Art. 5(1)(a), Art. 7. -/
  | integrate
  /-- Art. 5(1)(b), Arts. 8 and 9. -/
  | identify
  /-- Art. 5(1)(c), Arts. 10 and 11. -/
  | preventAndEnd
  /-- Art. 5(1)(d), Art. 12. -/
  | remediate
  /-- Art. 5(1)(e), Art. 13. -/
  | engage
  /-- Art. 5(1)(f), Art. 14. -/
  | complaints
  /-- Art. 5(1)(g), Art. 15. -/
  | monitor
  /-- Art. 5(1)(h), Art. 16. -/
  | communicate
  deriving DecidableEq, Repr

/-- Art. 5(1): the Article implementing each action (the first one where two are named). -/
def Action.article : Action → Nat
  | .integrate => 7
  | .identify => 8
  | .preventAndEnd => 10
  | .remediate => 12
  | .engage => 13
  | .complaints => 14
  | .monitor => 15
  | .communicate => 16

/-- Art. 5(1): all actions. -/
def allActions : List Action :=
  [.integrate, .identify, .preventAndEnd, .remediate, .engage, .complaints, .monitor,
    .communicate]

/-- Art. 5(1): due diligence is complete when every action is carried out (Boolean inputs). -/
def dueDiligenceComplete (done : List Action) : Bool := allActions.all done.contains

/-- Art. 5(4): end of the retention period of documentation produced or obtained on a date:
5 years, extended until the conclusion of proceedings still ongoing at expiry. -/
def retentionEnd (produced : Date) (proceedingsConclude : Option Date) : Date :=
  let base := produced.addMonths 60
  match proceedingsConclude with
  | some c => if base < c then c else base
  | none => base

/-- Art. 5(4): retention never ends before 5 years. -/
theorem retention_at_least_five_years (d : Date) (p : Option Date) :
    d.addMonths 60 ≤ retentionEnd d p := by
  unfold retentionEnd
  cases p with
  | none => exact Nat.le_refl _
  | some c =>
    simp only
    split
    · next h => exact Nat.le_of_lt h
    · exact Nat.le_refl _

/-- Art. 6(2): conditions for a parent company to fulfil Arts. 7 to 16 for a subsidiary. -/
structure GroupConditions where
  /-- Art. 6(2)(a): mutual information and cooperation. -/
  cooperate : Bool
  /-- Art. 6(2)(b): the subsidiary abides by the adapted group policy. -/
  abidesByPolicy : Bool
  /-- Art. 6(2)(c): integration into its own policies, describing the split. -/
  integrates : Bool
  /-- Art. 6(2)(d): it continues to take measures under Arts. 10 to 13 where necessary. -/
  continuesMeasures : Bool
  /-- Art. 6(2)(e): contractual assurances and suspension where relevant. -/
  assurances : Bool
  deriving Repr

/-- Art. 6(1), (2): fulfilment at group level is allowed when both are in scope, the conditions
are met and compliance is effective. -/
def groupFulfilmentAllowed (parentInScope subsidiaryInScope effective : Bool)
    (c : GroupConditions) : Bool :=
  parentInScope && subsidiaryInScope && effective && c.cooperate && c.abidesByPolicy &&
    c.integrates && c.continuesMeasures && c.assurances

/-- Art. 7(2): the three required elements of the due diligence policy, plus prior consultation
of employees and their representatives. -/
def policyComplete (approach codeOfConduct processes consultedEmployees : Bool) : Bool :=
  approach && codeOfConduct && processes && consultedEmployees

/-- Art. 7(3): latest date of the next review of the policy, at least every 24 months. -/
def nextPolicyReview (lastReview : Date) : Date := lastReview.addMonths 24

/-- Art. 15: latest date of the next periodic assessment, at least every 5 years. -/
def nextMonitoring (lastAssessment : Date) : Date := lastAssessment.addMonths 60

/-! ## Arts. 8 and 9: identification and prioritisation -/

/-- Art. 8(2a)(a): business partners with fewer than 5 000 employees get extra protection. -/
def smallPartnerThreshold : Nat := 5000

/-- Art. 8(2a)(a): a company may request information from a business partner only where it is
necessary and, if the partner has fewer than 5 000 employees, only where it cannot reasonably
be obtained by other means. -/
def mayRequestInformation (necessary : Bool) (partnerEmployees : Nat)
    (obtainableOtherwise : Bool) : Bool :=
  necessary && (decide (smallPartnerThreshold ≤ partnerEmployees) || !obtainableOtherwise)

/-- Art. 8(2a)(a): no request without necessity. -/
theorem no_request_unless_necessary (e : Nat) (o : Bool) :
    mayRequestInformation false e o = false := by
  simp [mayRequestInformation]

/-- Art. 8(2a)(a): what may be asked of a small partner may be asked of a larger one. -/
theorem mayRequest_mono (n o : Bool) {e₁ e₂ : Nat} (h : e₁ ≤ e₂)
    (hr : mayRequestInformation n e₁ o = true) : mayRequestInformation n e₂ o = true := by
  unfold mayRequestInformation smallPartnerThreshold at *
  cases n <;> cases o <;> simp at hr ⊢
  · exact Nat.le_trans hr h

/-- Art. 9(2): an identified adverse impact with ordinal severity and likelihood. -/
structure Impact where
  /-- Identifier. -/
  name : String
  /-- Severity (Art. 3(1)(v)), ordinal. -/
  severity : Nat
  /-- Likelihood, ordinal. -/
  likelihood : Nat
  deriving Repr

/-- Art. 9(2): `a` is more significant than `b` in both respects and strictly in one. -/
def dominates (a b : Impact) : Bool :=
  decide (b.severity ≤ a.severity) && decide (b.likelihood ≤ a.likelihood) &&
    (decide (b.severity < a.severity) || decide (b.likelihood < a.likelihood))

/-- Art. 9(1) to (3): an order of treatment respects prioritisation when no impact comes before
one that dominates it. -/
def respectsPriority : List Impact → Bool
  | [] => true
  | x :: rest => rest.all (fun y => !dominates y x) && respectsPriority rest

/-- Art. 9: no impact dominates itself. -/
theorem dominates_irrefl (a : Impact) : dominates a a = false := by
  simp [dominates]

/-! ## Arts. 10 to 12: prevention, bringing to an end, remediation -/

/-- Arts. 10(6) fourth subparagraph and 11(7) fourth subparagraph: whether the law governing the
contract entitles the company to suspend. Member States provide that option in contracts
governed by their law, except contracts the parties are obliged by law to enter into. -/
def suspensionEntitled (governedByMemberStateLaw contractRequiredByLaw otherLawAllows : Bool) :
    Bool :=
  (governedByMemberStateLaw && !contractRequiredByLaw) || otherLawAllows

/-- Arts. 10(6) and 11(7): facts relevant to the last resort. -/
structure LastResortFacts where
  /-- The impact could be prevented or mitigated (Art. 10) or brought to an end or minimised
      (Art. 11) by the measures of the earlier paragraphs. -/
  addressedEarlier : Bool
  /-- The governing law entitles the company to suspend (`suspensionEntitled`). -/
  entitledToSuspend : Bool
  /-- The adverse impacts of suspension are manifestly more severe (third subparagraph). -/
  suspensionManifestlyWorse : Bool
  /-- There is a reasonable expectation that an enhanced action plan will succeed. -/
  enhancedPlanCanSucceed : Bool
  deriving Repr

/-- Arts. 10(6) and 11(7): what the company must do as a last resort. -/
structure LastResort where
  /-- Point (a): refrain from new or extended relationships. -/
  refrainFromNew : Bool
  /-- Point (b): suspend the relationship for the activities concerned. -/
  suspend : Bool
  /-- Point (c): adopt and implement an enhanced prevention or corrective action plan. -/
  enhancedPlan : Bool
  /-- Third subparagraph: be ready to report the reasons for not suspending. -/
  justifyNonSuspension : Bool
  deriving DecidableEq, Repr

/-- Arts. 10(6) and 11(7): the last-resort response. -/
def lastResort (f : LastResortFacts) : LastResort :=
  if f.addressedEarlier then ⟨false, false, false, false⟩
  else
    { refrainFromNew := true
      suspend := f.entitledToSuspend && !f.suspensionManifestlyWorse
      enhancedPlan := f.enhancedPlanCanSucceed
      justifyNonSuspension := f.entitledToSuspend && f.suspensionManifestlyWorse }

/-- Arts. 10(6) and 11(7) third subparagraph: no suspension when it would be manifestly worse. -/
theorem no_suspension_if_worse (f : LastResortFacts) (h : f.suspensionManifestlyWorse = true) :
    (lastResort f).suspend = false := by
  unfold lastResort; split <;> simp [h]

/-- Arts. 10(6) and 11(7): the last resort always includes refraining from new relationships. -/
theorem lastResort_refrains (f : LastResortFacts) (h : f.addressedEarlier = false) :
    (lastResort f).refrainFromNew = true := by
  simp [lastResort, h]

/-- Arts. 10(6) and 11(7) second subparagraph: while an enhanced plan can reasonably succeed,
continuing to engage does not by itself expose the company to penalties or liability. -/
def continuedEngagementShielded (f : LastResortFacts) : Bool :=
  !f.addressedEarlier && f.enhancedPlanCanSucceed

/-- Arts. 10(5) and 11(6) second subparagraph: the company bears the cost of verification
carried out in relation to an SME (no rule for other partners). -/
def companyBearsVerificationCost (partnerIsSME : Bool) : Bool := partnerIsSME

/-- Arts. 10(1)(a), 11(1)(a), 12: who caused the actual adverse impact. -/
inductive Causation where
  /-- Caused only by the company. -/
  | companyOnly
  /-- Caused jointly by the company and a subsidiary or business partner. -/
  | jointly
  /-- Caused only by a business partner. -/
  | partnerOnly
  deriving DecidableEq, Repr

/-- Art. 12(1): remediation is mandatory where the company caused or jointly caused the impact;
under Art. 12(2) it is voluntary where only a business partner did. -/
def remediationRequired : Causation → Bool
  | .partnerOnly => false
  | _ => true

/-! ## Arts. 13 and 14: stakeholders and complaints -/

/-- Art. 13(3): stages of mandatory consultation (points (c) and (e) deleted by M2). -/
inductive Stage where
  /-- Art. 13(3)(a): gathering information to identify, assess and prioritise. -/
  | identification
  /-- Art. 13(3)(b): developing (enhanced) prevention and corrective action plans. -/
  | actionPlans
  /-- Art. 13(3)(d): adopting remediation measures. -/
  | remediation
  deriving DecidableEq, Repr

/-- Art. 13(3): the stages. -/
def consultationStages : List Stage := [.identification, .actionPlans, .remediation]

/-- Art. 13(6): industry or multi-stakeholder initiatives can fulfil the consultation duty,
except towards the company's own employees and their representatives. -/
def initiativeSuffices (meetsRequirements ownEmployees : Bool) : Bool :=
  meetsRequirements && !ownEmployees

/-- Art. 14(2), Art. 3(1)(b), (c): kind of adverse impact. -/
inductive ImpactKind where
  /-- Adverse human rights impact. -/
  | humanRights
  /-- Adverse environmental impact. -/
  | environmental
  deriving DecidableEq, Repr

/-- Art. 14(2): who submits a complaint. -/
inductive Complainant where
  /-- Point (a): a person affected or with reasonable grounds to believe they might be. -/
  | affected
  /-- Point (a): a legitimate representative of such persons (including civil society
      organisations and human rights defenders acting for them). -/
  | representative
  /-- Point (b): a trade union or workers' representative; `inChain` when representing persons
      working in the chain of activities concerned. -/
  | workers (inChain : Bool)
  /-- Point (c): a civil society organisation acting on its own; `experienced` when active and
      experienced in related areas. -/
  | civilSociety (experienced : Bool)
  deriving DecidableEq, Repr

/-- Art. 14(2): standing to complain. -/
def mayComplain : Complainant → ImpactKind → Bool
  | .affected, _ => true
  | .representative, _ => true
  | .workers inChain, _ => inChain
  | .civilSociety exp, k => exp && k == .environmental

/-- Art. 14(2)(c): a civil society organisation acting on its own cannot complain about a human
rights impact. -/
theorem civilSociety_not_humanRights (e : Bool) :
    mayComplain (.civilSociety e) .humanRights = false := by
  cases e <;> rfl

/-- Art. 14(3) second subparagraph: a well-founded complaint makes the impact identified under
Art. 8. -/
def deemedIdentified (identifiedOtherwise wellFoundedComplaint : Bool) : Bool :=
  identifiedOtherwise || wellFoundedComplaint

/-! ## Arts. 16 and 17: communicating -/

/-- Art. 16(1)(b): the annual statement is due no later than 12 months after the balance sheet
date. -/
def statementDeadline (balanceSheetDate : Date) : Date := balanceSheetDate.addMonths 12

/-- Art. 16(1)(b): the same period as for annual financial statements under Art. 30(1) of
Directive 2013/34. -/
theorem statementDeadline_eq_accounting (d : Date) :
    statementDeadline d = Accounting.publicationDeadline d := rfl

/-- Art. 37(1) second subparagraph: Art. 16 applies for financial years starting on or after
1 January 2030. -/
def art16FirstFinancialYear : Date := ⟨2030, 1, 1⟩

/-- Art. 16(1), (2) and Art. 37(1): an in-scope company must publish an annual statement for a
financial year unless it is subject to sustainability reporting under Art. 19a, 29a or 40a of
Directive 2013/34 (including the exemptions of Arts. 19a(9) and 29a(8)). -/
def statementRequired (inScope : Bool) (fyStart : Date) (sustainabilityReporter : Bool) : Bool :=
  inScope && decide (art16FirstFinancialYear ≤ fyStart) && !sustainabilityReporter

/-- Art. 16(1) third subparagraph: a third-country company's statement also includes the
Art. 23(2) information on its authorised representative. -/
def statementIncludesRepresentative (thirdCountry : Bool) : Bool := thirdCountry

/-- Art. 16(3): delegated acts on the content of the statement by 31 March 2029. -/
def reportingDelegatedActsDeadline : Date := ⟨2029, 3, 31⟩

/-- Art. 17(1): submission to the ESAP collection body from 1 January 2031. -/
def esapStart : Date := ⟨2031, 1, 1⟩

/-- Art. 17(3): Member States designate a collection body by 31 December 2030. -/
def collectionBodyDeadline : Date := ⟨2030, 12, 31⟩

/-- Art. 17(1): a statement made public on a date must also go to the ESAP collection body. -/
def esapRequired (published : Date) : Bool := decide (esapStart ≤ published)

/-! ## Arts. 18, 19, 23, 24: support, representative, authorities -/

/-- Art. 18: guidance on voluntary model contractual clauses by 26 July 2027. -/
def modelClausesDeadline : Date := ⟨2027, 7, 26⟩

/-- Art. 19(3): guidelines under Art. 19(2)(a), (d), (e) by 26 July 2027, (f), (g) by 26 July
2028 (point (b) deleted by M2; point (c) has no date). -/
def guidelinesDeadline : Char → Option Date
  | 'a' | 'd' | 'e' => some ⟨2027, 7, 26⟩
  | 'f' | 'g' => some ⟨2028, 7, 26⟩
  | _ => none

/-- Art. 23(1): a third-country company in scope operating in a Member State must designate an
authorised representative there. -/
def representativeRequired (thirdCountryInScope operatesInMemberState : Bool) : Bool :=
  thirdCountryInScope && operatesInMemberState

/-- Art. 24(7): Member States notify their supervisory authorities by 26 July 2028. -/
def authoritiesNotificationDeadline : Date := ⟨2028, 7, 26⟩

/-! ## Art. 37 and 38: dates -/

/-- Art. 38: published in the Official Journal on 5 July 2024. -/
def publication : Date := ⟨2024, 7, 5⟩

/-- Art. 38: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 38 (and Art. 34(2): the delegation runs from 25 July 2024): 25 July 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 7, 25⟩ := by decide

/-- Art. 37(1) first subparagraph: transposition by 26 July 2028. -/
def transpositionDeadline : Date := ⟨2028, 7, 26⟩

/-- Art. 37(1) second subparagraph: national measures apply from 26 July 2029, to every company
in scope (M2 removed the phasing by size). -/
def applicationDate : Date := ⟨2029, 7, 26⟩

/-- Art. 37(1): whether the national measures (other than Art. 16) apply on a date. -/
def measuresApply (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Art. 24(3): the reference date for the competent authority of a third-country company: the
later of the Art. 37 date and the date it first fulfils Art. 2(2). The turnover used is that of
the financial year preceding the last financial year before that date. -/
def authorityReferenceDate (firstFulfils : Date) : Date :=
  if applicationDate ≤ firstFulfils then firstFulfils else applicationDate

/-- Art. 36(2): the Commission's n-th report (n = 0 for the first), by 26 July 2031 and every
five years thereafter. -/
def reviewReport (n : Nat) : Date := ⟨2031 + 5 * n, 7, 26⟩

/-- Art. 34(6): end of the objection period for a delegated act notified on a date (two months,
extended by two at the initiative of Parliament or Council). -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Arts. 37, 38, 17: the dates are in order. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < applicationDate ∧
      applicationDate < art16FirstFinancialYear ∧ art16FirstFinancialYear < esapStart := by
  decide

/-- Art. 24(7): the notification deadline is the transposition deadline. -/
theorem authorities_by_transposition : authoritiesNotificationDeadline = transpositionDeadline :=
  rfl

/-! ## Art. 27: penalties -/

/-- Art. 27(2): the factors taken into account. -/
inductive PenaltyFactor where
  /-- Point (a): nature, gravity, duration, severity of impacts. -/
  | gravity
  /-- Point (b): investments and targeted support under Arts. 10 and 11. -/
  | investments
  /-- Point (c): collaboration with other entities. -/
  | collaboration
  /-- Point (d): prioritisation under Art. 9. -/
  | prioritisation
  /-- Point (e): previous infringements found by a final decision. -/
  | previousInfringements
  /-- Point (f): remedial action. -/
  | remedialAction
  /-- Point (g): financial benefits gained or losses avoided. -/
  | benefits
  /-- Point (h): other aggravating or mitigating factors. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 27(2): all factors. -/
def penaltyFactors : List PenaltyFactor :=
  [.gravity, .investments, .collaboration, .prioritisation, .previousInfringements,
    .remedialAction, .benefits, .other]

/-- Art. 27(4): the maximum limit, 3 % (in basis points). -/
def penaltyCapBp : Nat := 300

/-- Art. 27(4): maximum pecuniary penalty on the net worldwide turnover (cents) of the financial
year preceding the decision. -/
def penaltyCap (turnoverPrevFY : Nat) : Nat := turnoverPrevFY * penaltyCapBp / 10000

/-- Art. 27(4): the consolidated turnover at the level of the ultimate parent is the basis for
ultimate parent companies within Art. 2(1)(b), (c) and 2(2)(b), (c). -/
def consolidatedBasis (p : Point) (isUltimateParent : Bool) : Bool :=
  isUltimateParent && (p == .b || p == .c)

/-- Art. 27(4): the turnover on which the cap is computed. -/
def penaltyBasis (p : Point) (isUltimateParent : Bool) (own consolidated : Nat) : Nat :=
  if consolidatedBasis p isUltimateParent then consolidated else own

/-- Art. 27(4): a pecuniary penalty within the maximum limit. -/
def penaltyWithinCap (fine basis : Nat) : Bool := decide (fine ≤ penaltyCap basis)

/-- Art. 27(4): the cap is monotone in turnover. -/
theorem penaltyCap_mono {a b : Nat} (h : a ≤ b) : penaltyCap a ≤ penaltyCap b := by
  unfold penaltyCap penaltyCapBp
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 27(4) as amended by Directive 2026/470: the cap is below the 5 % that the original text
set as the minimum of the maximum (here for turnover of at least EUR 100). -/
theorem penaltyCap_lt_five_percent (t : Nat) (h : 10000 ≤ t) : penaltyCap t < t * 500 / 10000 := by
  unfold penaltyCap penaltyCapBp
  omega

/-- Art. 27(3)(b): a public statement is required when a pecuniary penalty is not paid within
the applicable time limit. -/
def publicStatementRequired (unpaidAfterLimit : Bool) : Bool := unpaidAfterLimit

/-- Art. 27(5): a penalty decision stays public at least until five years after publication. -/
def decisionPublicUntil (published : Date) : Date := published.addMonths 60

/-! ## Art. 28: European Network of Supervisory Authorities -/

/-- Art. 28(4): reply to a request for assistance no later than 1 month after receipt, extended
by at most two months on justification (end moved by Reg. 1182/71). -/
def assistanceDeadline (hol : List Date) (received : Date) (extendedMonths : Nat) : Date :=
  Reg1182_71.periodEndDate hol received (.months (1 + min extendedMonths 2))

/-! ## Art. 29: civil liability -/

/-- Art. 29(2): an award is full compensation and no more. -/
def compensationLawful (award damage : Nat) : Bool := award == damage

/-- Art. 29(3)(a) second subparagraph: at least five years. -/
def minimumLimitationYears : Nat := 5

/-- Art. 29(3)(a): a national limitation period (years) is lawful when at least five years and not
shorter than the national general civil liability period. -/
def limitationLawful (years nationalGeneralYears : Nat) : Bool :=
  decide (minimumLimitationYears ≤ years) && decide (nationalGeneralYears ≤ years)

/-- Art. 29(3)(a) third subparagraph: the period does not begin before the infringement has
ceased and the claimant knows (or can reasonably be expected to know) the facts. -/
def earliestLimitationStart (ceased knowledge : Date) : Date :=
  if ceased ≤ knowledge then knowledge else ceased

/-- Art. 29(3)(a): the earliest date on which a claim may be time-barred. -/
def earliestBar (ceased knowledge : Date) (nationalGeneralYears : Nat) : Date :=
  (earliestLimitationStart ceased knowledge).addMonths
    (12 * max minimumLimitationYears nationalGeneralYears)

/-- Art. 29(3)(a): the period never starts before the infringement ceased. -/
theorem ceased_le_start (c k : Date) : c ≤ earliestLimitationStart c k := by
  unfold earliestLimitationStart
  split
  · next h => exact h
  · exact Nat.le_refl _

/-- Art. 29(3)(a): the period never starts before the claimant's knowledge. -/
theorem knowledge_le_start (c k : Date) : k ≤ earliestLimitationStart c k := by
  unfold earliestLimitationStart
  split
  · exact Nat.le_refl _
  · next h =>
    have h' : ¬ c.toDays ≤ k.toDays := h
    show k.toDays ≤ c.toDays
    omega

/-- Art. 29(3)(a): a lawful period is at least five years. -/
theorem limitationLawful_five (y n : Nat) (h : limitationLawful y n = true) : 5 ≤ y := by
  simp only [limitationLawful, minimumLimitationYears, Bool.and_eq_true] at h
  exact of_decide_eq_true h.1

/-- Art. 29(5) second subparagraph: joint and several liability where the damage was caused
jointly with a subsidiary or business partner. -/
def jointAndSeveral (c : Causation) : Bool := c == .jointly

/-- Art. 39 of 32024L1760: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art39Addressees : List String := ["Member States"]

/-! ### Art. 35 of 32024L1760: committee procedure -/

/-- Art. 35(1) of 32024L1760: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art35Committee : String := "a committee"

/-- Art. 35(2) of 32024L1760: where reference is made to that paragraph, Art. 4 of Regulation (EU)
    No 182/2011 applies, that is the advisory procedure. -/
def art35ExaminationProcedure : Bool := false

end EuLaw.Company.DueDiligence

import EuLawLean.Time.Reg1182_71

/-!
# FASTER Directive (EU) 2025/50 and the Fiscalis programme, Regulation (EU) 2021/847

Sources:
* Council Directive (EU) 2025/50 of 10 December 2024 on faster and safer relief of excess
  withholding taxes, OJ L, 2025/50, 10.1.2025,
  <http://publications.europa.eu/resource/celex/32025L0050>, text retrieved from CELLAR on
  10 December 2026.
* Regulation (EU) 2021/847 of the European Parliament and of the Council of 20 May 2021
  establishing the 'Fiscalis' programme for cooperation in the field of taxation and repealing
  Regulation (EU) No 1286/2013, OJ L 188, 28.5.2021, p. 1,
  <http://publications.europa.eu/resource/celex/32021R0847>, retrieved from CELLAR on the same day.

## Legal status on 10 December 2026

* Directive 2025/50: in force since 30 January 2025 (twentieth day after publication on
  10 January 2025, Art. 26; CELLAR agrees). Only consolidated version 02025L0050-20250110 (the
  original text): never amended. Transposition by 31 December 2028, application from
  1 January 2030 (Art. 25(1)). Nothing is yet applicable to taxpayers; the Union-level steps
  have started: the ESMA methodology was adopted as Commission Delegated Regulation (EU)
  2026/110 of 16 January 2026 (Art. 20(2)), and ESMA published its first market capitalisation
  figures and ratios (reference years 2024 and 2025) on 10 July 2026 (ESMA12-2121844265-6026).
* Pending, not modelled: proposal COM(2026) 560 of 24 June 2026 (direct taxation
  simplification) would amend Art. 11(2)(d) so that exemptions under the Interest and Royalties
  Directive 2003/49/EC and the Parent-Subsidiary Directive 2011/96/EU can no longer be excluded
  from relief at source or quick refund, and would delete Art. 11(7)(b).
* Regulation 2021/847: in force (entry into force on publication, 28 May 2021; applies from
  1 January 2021, Art. 22); never amended (CELLAR has no consolidated version). Programme period
  1 January 2021 to 31 December 2027. Pending, not modelled: proposal COM(2025) 590 for a Single
  Market and Customs Programme 2028-2034 that would repeal it.

## Corrections to the task brief (FASTER)

The figures given in the brief are those of the Commission proposal COM(2023) 324, not of the
adopted Directive:
* eTRC: issued within 14 calendar days of the request (Art. 4(2)), longer if the Member State
  informs the requester of the delay and its reasons (Art. 4(4)); not "1 working day".
* Reporting by certified financial intermediaries: "within the second month following the
  month of the payment date" (Art. 10(1)); not "within 25 days".
* Quick refund: requested within the same period (Art. 14(1)) and processed within 60 calendar
  days after the end of that period, with late interest from the 61st day (Art. 14(2), 16); not
  "50 days".
* Small markets: Chapter III is mandatory for a Member State without a comprehensive
  relief-at-source system, or with a market capitalisation ratio of at least 1,5 % in each of
  four consecutive years (Art. 2(2)); a Member State with a comprehensive system and a ratio
  below 1,5 % in at least one of those years may opt out (Art. 2(3)), and must apply Chapter III
  within five years once four consecutive ESMA publications show 1,5 % or more (Art. 2(4)).

## Arithmetic and assumptions

* Ratios are in hundredths of a percent (1,5 % = 150), rounded down from the ESMA figure; since
  150 is a whole number of hundredths, rounding down does not change whether the threshold is
  reached.
* Calendar periods of the Directive (14 days, 60 days, three months, ten years) are computed as
  plain calendar arithmetic. They are periods of national law transposing a Council Directive,
  so the Reg. 1182/71 Art. 3(4) weekend extension is not applied (national rules on time limits
  govern). Union deadlines (evaluations, delegation) use Reg. 1182/71 Art. 3(2)(c) as in the
  other programme modules.
* Art. 11(2)(a) "within a period of five days before the ex-dividend date" is read as: acquired
  on a day `t` with `ex - 5 ≤ t < ex` (day numbers).
* Art. 11(2)(f) "exceeds a gross amount of at least 100 000 EUR" is read as: the Member State
  sets a threshold of at least EUR 100 000 and may exclude payments above it.
* Late payment interest (Art. 16) is at the national rate, a parameter in basis points per year,
  computed per day as `amount * bp * days / (10000 * 365)`, rounded down.
-/

namespace EuLaw.Tax.Faster

open EuLaw.Time

/-! ## Dates (Arts. 20, 22, 25, 26) -/

/-- Publication in the Official Journal (OJ L, 2025/50). -/
def publication : Date := ⟨2025, 1, 10⟩

/-- Art. 26: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 25(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2028, 12, 31⟩

/-- Art. 25(1): date of application of the national measures. -/
def applicationDate : Date := ⟨2030, 1, 1⟩

/-- Art. 25(3): Member States meeting Art. 2(3) that do not opt in notify the Commission by this
    date. -/
def optOutNotificationDeadline : Date := ⟨2028, 12, 31⟩

/-- Art. 2(2)(b), 2(3): reference date for the four latest ESMA publications. -/
def ratioReferenceDate : Date := ⟨2028, 12, 31⟩

/-- Art. 20(1): ESMA's draft regulatory technical standards were due by this date. -/
def esmaRtsDeadline : Date := ⟨2025, 10, 31⟩

/-- The `n`-th working day (from 1) on or after day `start`. -/
def nthWorkingDay (hol : List Date) (start : Nat) : Nat → Nat
  | 0 => start
  | 1 => Reg1182_71.nextWorkingDay hol start
  | n + 2 => Reg1182_71.nextWorkingDay hol (nthWorkingDay hol start (n + 1) + 1)

/-- Art. 20(1): ESMA publishes yearly from 2026, within 120 working days of the beginning of the
    year (ESMA holidays `hol`; day number of the last allowed day). -/
def esmaPublicationDeadline (hol : List Date) (year : Nat) : Nat :=
  nthWorkingDay hol (Date.mk year 1 1).toDays 120

/-- Art. 22(1): first evaluation (reporting mechanisms and the Art. 2(3) option). -/
def firstEvaluation : Date := ⟨2032, 12, 31⟩

/-- Art. 22(2): general review by 31 December 2034 and every five years after: the `k`-th
    review (from 0). -/
def reviewDeadline (k : Nat) : Date := ⟨2034 + 5 * k, 12, 31⟩

/-- Whether national measures apply on a day (Art. 25(1)). -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-- On 10 December 2026 the Directive is in force but not yet applicable. -/
theorem not_applicable_2026 :
    applies ⟨2026, 12, 10⟩ = false ∧ entryIntoForce = ⟨2025, 1, 30⟩ := by decide

/-- Art. 25: transposition (31 December 2028) precedes application (1 January 2030) by one
    year and one day; the opt-out notification is due on the transposition date. -/
theorem transposition_before_application :
    transpositionDeadline.toDays + 366 = applicationDate.toDays ∧
      optOutNotificationDeadline = transpositionDeadline := by decide

/-! ## Scope of Chapter III (Art. 2) -/

/-- Art. 2(2)(b): threshold of the market capitalisation ratio, in hundredths of a percent. -/
def ratioThreshold : Nat := 150

/-- A Member State as seen by Art. 2. -/
structure MemberState where
  /-- Relief of excess withholding tax on dividends of publicly traded shares of residents. -/
  providesDividendRelief : Bool
  /-- Art. 3(1)(31): a comprehensive relief-at-source system for such dividends. -/
  comprehensiveRAS : Bool
  /-- The ratios in the four latest ESMA publications available on 31 December 2028, in
      hundredths of a percent. -/
  ratios : List Nat
  deriving Repr

/-- Art. 2(2)(b): at least 1,5 % in each of the four years. -/
def allAtThreshold (rs : List Nat) : Bool := rs.length == 4 && rs.all (· ≥ ratioThreshold)

/-- How Chapter III applies to a Member State. -/
inductive Chapter3 where
  /-- Art. 2(2): mandatory. -/
  | mandatory
  /-- Art. 2(3): the Member State may opt in (irrevocably, Art. 2(6)). -/
  | optional
  /-- No dividend relief to provide: Chapter III does not apply (except Art. 2(5) for bonds). -/
  | notApplicable
  deriving DecidableEq, Repr

/-- Art. 2(2) and 2(3): classification. -/
def chapter3 (m : MemberState) : Chapter3 :=
  if !m.providesDividendRelief then .notApplicable
  else if !m.comprehensiveRAS || allAtThreshold m.ratios then .mandatory
  else .optional

/-- Art. 2(2)(a): without a comprehensive relief-at-source system Chapter III is mandatory,
    whatever the size of the market. -/
theorem no_comprehensive_mandatory (m : MemberState) (h1 : m.providesDividendRelief = true)
    (h2 : m.comprehensiveRAS = false) : chapter3 m = .mandatory := by
  simp [chapter3, h1, h2]

/-- Art. 2(3): the option exists only for a comprehensive system and a ratio below 1,5 % in at
    least one of the four years. -/
theorem optional_iff (m : MemberState) :
    chapter3 m = .optional ↔
      m.providesDividendRelief = true ∧ m.comprehensiveRAS = true ∧
        allAtThreshold m.ratios = false := by
  unfold chapter3
  cases m.providesDividendRelief <;> cases m.comprehensiveRAS <;>
    cases allAtThreshold m.ratios <;> simp

/-- Art. 2(2)(b): a large market (four years at or above 1,5 %) never gets the option, even
    with a comprehensive relief-at-source system. -/
theorem large_market_mandatory (m : MemberState) (h1 : m.providesDividendRelief = true)
    (h2 : allAtThreshold m.ratios = true) : chapter3 m = .mandatory := by
  simp [chapter3, h1, h2]

/-- Art. 2(4): the first year index `i` (0-based in a yearly series of ratios) ending a run of
    four consecutive years at or above 1,5 %, if any. -/
def firstTrigger (rs : List Nat) : Option Nat :=
  (List.range rs.length).find? (fun i =>
    3 ≤ i && (List.range 4).all (fun j => rs.getD (i - j) 0 ≥ ratioThreshold))

/-- Art. 2(4): Chapter III must be applied within five years from the fourth consecutive ESMA
    publication showing 1,5 % or more (Reg. 1182/71 Art. 3(2)(c), no extension). -/
def lateApplicationDeadline (fourthPublication : Date) : Date :=
  Date.ofDays ((Reg1182_71.Period.years 5).lastDay fourthPublication)

/-- Art. 2(6): the status of Chapter III in a Member State over time. -/
structure Status where
  applies : Bool
  deriving DecidableEq, Repr

/-- Art. 2(6): one yearly step: once Chapter III applies (by obligation or option), it keeps
    applying whatever happens to the triggering conditions. -/
def step (s : Status) (triggered optIn : Bool) : Status :=
  ⟨s.applies || triggered || optIn⟩

/-- Art. 2(6): applicability is irrevocable. -/
theorem step_irrevocable (s : Status) (t o : Bool) (h : s.applies = true) :
    (step s t o).applies = true := by
  simp [step, h]

/-- Art. 2(6), iterated over any sequence of years. -/
theorem irrevocable_forever (s : Status) (h : s.applies = true) :
    ∀ (ys : List (Bool × Bool)), (ys.foldl (fun s y => step s y.1 y.2) s).applies = true := by
  intro ys
  induction ys generalizing s with
  | nil => simpa using h
  | cons y ys ih => exact ih _ (step_irrevocable s y.1 y.2 h)

/-- Art. 2(5) and 10(5): a Member State applying Chapter III only to bonds (opt-in) need not
    require heading E of Annex II (anti-abuse information on shares). -/
def headingERequired (bondsOnlyOptIn : Bool) : Bool := !bondsOnlyOptIn

/-! ## Digital tax residence certificate (Art. 4, Annex I) -/

/-- Art. 4(2): the eTRC is due within 14 calendar days of the request. -/
def etrcDays : Nat := 14

/-- Art. 4(2): the last day for issuing the eTRC. -/
def etrcDeadline (request : Date) : Date := request.addDays etrcDays

/-- Art. 4(2) and 4(4): issuance is timely if within 14 days, or later where the Member State
    informed the requester of the additional time needed and of the reasons. -/
def etrcTimely (request issued : Date) (delayExplained : Bool) : Bool :=
  decide (issued ≤ etrcDeadline request) || delayExplained

/-- Art. 4(4): without an explanation, a late eTRC is not timely. -/
theorem etrc_late (r i : Date) (h : etrcDeadline r < i) : etrcTimely r i false = false := by
  have : ¬ i ≤ etrcDeadline r := fun h' => absurd h (Nat.not_lt.mpr h')
  simp [etrcTimely, this]

/-- Kinds of taxpayer. -/
inductive Taxpayer where
  | natural
  | entity
  deriving DecidableEq, Repr

/-- Art. 4(2)(a) to (h): items of the eTRC. -/
inductive Item where
  | name | dateOfBirth | tin | euidOrLei | address | dateOfIssuance | periodCovered
  | issuingAuthority | treaties | additionalInfo
  deriving DecidableEq, Repr

/-- Art. 4(2): mandatory items (the EUID or LEI "where available", treaties "where applicable"
    and additional information for non-EU use are optional). -/
def requiredItems : Taxpayer → List Item
  | .natural => [.name, .dateOfBirth, .tin, .address, .dateOfIssuance, .periodCovered,
      .issuingAuthority]
  | .entity => [.name, .tin, .address, .dateOfIssuance, .periodCovered, .issuingAuthority]

/-- Art. 4(2): an eTRC contains all mandatory items. -/
def etrcComplete (t : Taxpayer) (items : List Item) : Bool :=
  (requiredItems t).all (items.contains ·)

/-- A fiscal year, as applicable in the issuing Member State. -/
structure Year where
  start : Date
  stop : Date
  deriving Repr

/-- Art. 4(3)(a): the period covered does not exceed the calendar or fiscal year for which the
    eTRC is issued. -/
def periodOk (y : Year) (from_ to : Date) : Bool :=
  decide (y.start ≤ from_) && decide (from_ ≤ to) && decide (to ≤ y.stop)

/-- Art. 4(3)(b), 4(5): a valid eTRC proves residence on a day of its period, unless the issuing
    Member State has invalidated it for that day. -/
def provesResidence (y : Year) (from_ to day : Date) (invalidated : Bool) : Bool :=
  periodOk y from_ to && decide (from_ ≤ day) && decide (day ≤ to) && !invalidated

/-- Annex I point 1: the technical requirements (electronic seal, human and machine readable,
    printable, open text box). -/
structure Technical where
  electronicSeal : Bool
  machineReadable : Bool
  printable : Bool
  openTextBox : Bool
  deriving Repr

def Technical.ok (t : Technical) : Bool :=
  t.electronicSeal && t.machineReadable && t.printable && t.openTextBox

/-! ## Financial intermediaries and the national register (Arts. 3(1)(4), 5, 7 to 9) -/

/-- Art. 3(1)(4): kinds of financial intermediary. -/
inductive FIKind where
  | csd
  | creditInstitution
  | investmentFirm
  | branch
  | thirdCountry
  deriving DecidableEq, Repr

/-- A financial intermediary. -/
structure FI where
  kind : FIKind
  /-- Art. 3(1)(15): a large institution under CRR Art. 4(1)(146). -/
  large : Bool
  /-- Handles payments of dividends (or, where relevant, interest) on securities of residents. -/
  handlesPayments : Bool
  /-- Is the withholding tax agent for those payments. -/
  withholdingAgent : Bool
  /-- Art. 8(1)(a): resident in a Member State or in a third country not on the EU list of
      non-cooperative jurisdictions (Annex I) nor on the AML high-risk list (Table I). -/
  acceptableResidence : Bool
  /-- Art. 8(1)(b): authorisation to perform custodial activities (or CSD activities). -/
  authorised : Bool
  /-- Art. 8(1)(c): declaration of compliance with AMLD 2015/849 or comparable rules. -/
  amlDeclaration : Bool
  deriving Repr

/-- Art. 7(1): large institutions handling payments, and CSDs that are withholding tax agents,
    must register. -/
def mustRegister (f : FI) : Bool :=
  (f.large && f.handlesPayments) || (f.kind == .csd && f.withholdingAgent)

/-- Art. 8(1)(b): the authorisation is required for credit institutions, investment firms and
    CSDs. -/
def needsAuthorisation : FIKind → Bool
  | .csd | .creditInstitution | .investmentFirm => true
  | _ => false

/-- Art. 8(1): the requirements for registration. -/
def meetsRequirements (f : FI) : Bool :=
  f.acceptableResidence && (!needsAuthorisation f.kind || f.authorised) && f.amlDeclaration

/-- Art. 8(1): a request must be approved within three months of submission. -/
def approvalDeadline (submitted : Date) : Date := submitted.addMonths 3

/-- Art. 8(4) and 9(2)(b), (3)(b): an offence counts only if it came to the attention of the
    Member State not more than 10 years before the request, removal or prohibition. -/
def offenceCounts (known decision : Date) : Bool :=
  decide (known ≤ decision) && decide (decision ≤ known.addMonths 120)

/-- Art. 8(4): grounds on which a Member State may reject a request. -/
def mayReject (offenceKnown : List Date) (inquiryOpen : Bool) (request : Date) : Bool :=
  offenceKnown.any (offenceCounts · request) || inquiryOpen

/-- Art. 8(1) and 8(4): outcome of a registration request. -/
inductive Decision where
  | approve
  | mayReject
  | reject
  deriving DecidableEq, Repr

def decide8 (f : FI) (offenceKnown : List Date) (inquiryOpen : Bool) (request : Date) :
    Decision :=
  if !meetsRequirements f then .reject
  else if mayReject offenceKnown inquiryOpen request then .mayReject
  else .approve

/-- Art. 8(1): an intermediary meeting the requirements, without a counting offence or an open
    inquiry, must be approved. -/
theorem must_approve (f : FI) (h : meetsRequirements f = true) (r : Date) :
    decide8 f [] false r = .approve := by
  simp [decide8, h, mayReject]

/-- Art. 8(4): an offence that came to the Member State's attention more than ten years before
    the request does not count. -/
theorem old_offence_ignored (k r : Date) (h : k.addMonths 120 < r) :
    offenceCounts k r = false := by
  have : ¬ r ≤ k.addMonths 120 := fun h' => absurd h (Nat.not_lt.mpr h')
  simp [offenceCounts, this]

/-- Basis of registration. -/
inductive Basis where
  /-- Art. 7(1): mandatory registration. -/
  | mandatory
  /-- Art. 7(2): voluntary registration. -/
  | voluntary
  deriving DecidableEq, Repr

/-- Art. 9: consequence of events for a registered intermediary. -/
inductive Measure where
  | none
  /-- Art. 9(1): removal is required. -/
  | mustRemove
  /-- Art. 9(2): removal is allowed. -/
  | mayRemove
  /-- Art. 9(3): prohibition to request relief is allowed (mandatory registrants). -/
  | mayProhibit
  deriving DecidableEq, Repr

/-- Art. 9(1) to 9(3). -/
def measure (b : Basis) (requestsRemoval stillMeets breach : Bool) : Measure :=
  match b with
  | .voluntary =>
    if requestsRemoval || !stillMeets then .mustRemove
    else if breach then .mayRemove else .none
  | .mandatory => if breach then .mayProhibit else .none

/-- Art. 9: an intermediary that must register (Art. 7(1)) is never removed from the register;
    the sanction is the prohibition to request relief. -/
theorem mandatory_never_removed (r s b : Bool) :
    measure .mandatory r s b ≠ .mustRemove ∧ measure .mandatory r s b ≠ .mayRemove := by
  cases b <;> simp [measure]

/-- Art. 9(1)(a): a voluntary registrant leaves the register on request. -/
theorem voluntary_exit (s b : Bool) : measure .voluntary true s b = .mustRemove := by
  simp [measure]

/-- Art. 5(6): the register is updated at least once a month: the gap between two updates is
    at most 31 days. -/
def updatesOk : List Date → Bool
  | a :: b :: rest => decide (b.toDays ≤ a.toDays + 31) && updatesOk (b :: rest)
  | _ => true

/-! ## Reporting (Art. 10, Annex II) -/

/-- Art. 10(1), 14(1): the last day of the second month following the month of the payment
    date. -/
def endOfSecondMonth (payment : Date) : Date :=
  let e := payment.addMonths 2
  ⟨e.year, e.month, daysInMonth e.year e.month⟩

/-- Art. 10(1): reporting deadline. -/
def reportingDeadline (payment : Date) : Date := endOfSecondMonth payment

/-- The deadline is an existing date. -/
theorem endOfSecondMonth_valid {d : Date} (hd : d.Valid) : (endOfSecondMonth d).Valid := by
  obtain ⟨h1, h2, h3, _, _⟩ := Date.addMonths_valid hd 2
  exact ⟨h1, h2, h3, daysInMonth_pos _ _ h2 h3, Nat.le_refl _⟩

/-- Art. 10(1): the reporting deadline never precedes the payment date. -/
theorem payment_le_reportingDeadline {d : Date} (hd : d.Valid) : d ≤ reportingDeadline d := by
  have he := Date.addMonths_valid hd 2
  have hk := Date.key_le_addMonths hd 2
  apply Date.toDays_le_of_key_le hd (endOfSecondMonth_valid hd)
  obtain ⟨_, _, _, _, h5⟩ := he
  simp only [endOfSecondMonth, Date.key] at *
  omega

/-- Art. 10(1): two payments in the same month have the same reporting deadline. -/
theorem same_month_same_deadline (a b : Date) (hy : a.year = b.year) (hm : a.month = b.month) :
    reportingDeadline a = reportingDeadline b := by
  simp [reportingDeadline, endOfSecondMonth, Date.addMonths, hy, hm]

/-- Annex II: headings of information. -/
inductive Heading where
  | A | B | C | D | E | F | G
  deriving DecidableEq, Repr

/-- Art. 10(1), 10(2), 10(5): headings to report. A to E are required (E not for a bonds-only
    opt-in, Art. 10(5)); F and, where applicable, G may be required by the Member State. -/
def headings (bondsOnlyOptIn requireF requireG : Bool) : List Heading :=
  [.A, .B, .C, .D] ++ (if headingERequired bondsOnlyOptIn then [.E] else []) ++
    (if requireF then [.F] else []) ++ (if requireG then [.G] else [])

/-- Annex II heading F: transactions from one year before the record date up to and including
    45 days after it. -/
def headingFWindow (record trade : Date) : Bool :=
  decide (record.toDays ≤ (trade.addMonths 12).toDays) &&
    decide (trade.toDays ≤ record.toDays + 45)

/-- Art. 10(7): supporting documentation is kept for 10 years after reporting. -/
def retentionEnd (reported : Date) : Date := reported.addMonths 120

/-! ## Systems of relief (Arts. 11 to 17) -/

/-- Art. 11(2)(f): minimum threshold a Member State may use, in euros. -/
def minExclusionThreshold : Nat := 100000

/-- Art. 11(3): kinds of registered owner relevant for the large-payment exclusion. -/
inductive Owner where
  /-- Art. 11(3)(a): statutory pension scheme or IORP. -/
  | pension
  /-- Art. 11(3)(b): UCITS, EU AIF or EU AIFM. -/
  | fund
  | other
  deriving DecidableEq, Repr

/-- A request for relief on one dividend or interest payment. -/
structure Request where
  owner : Owner
  /-- Gross amount per registered owner and payment date, in euros (aggregated where the
      payment was split or a vehicle was set up to stay below the threshold, Art. 11(4)). -/
  gross : Nat
  /-- Day numbers of acquisition and of the ex-dividend date (dividends only). -/
  acquired : Nat
  exDividend : Nat
  isDividend : Bool
  /-- Art. 11(2)(b): open financial arrangement at the ex-dividend date. -/
  openArrangement : Bool
  /-- Art. 11(2)(c): a non-certified intermediary in the chain not covered under Art. 5(5). -/
  uncoveredChain : Bool
  /-- Art. 11(2)(d): an exemption is claimed. -/
  exemption : Bool
  /-- Art. 11(2)(e): a reduced rate not deriving from a treaty is claimed. -/
  domesticReducedRate : Bool
  /-- Art. 11(1)(a): authorisation by the registered owner. -/
  authorised : Bool
  /-- Art. 11(1)(b), 12, 15: eligibility verified by the certified intermediary. -/
  verified : Bool
  deriving Repr

/-- Art. 11(2)(a): acquired within the five days before the ex-dividend date. -/
def shortHolding (r : Request) : Bool :=
  r.isDividend && decide (r.exDividend ≤ r.acquired + 5) && decide (r.acquired < r.exDividend)

/-- Art. 11(2)(f) and 11(3): large payment exclusion, with the Member State's threshold. -/
def largePayment (threshold : Nat) (r : Request) : Bool :=
  r.isDividend && decide (threshold < r.gross) && r.owner == .other

/-- Art. 11(2): the grounds on which a Member State may exclude a request from relief at source
    and quick refund. -/
def excludable (threshold : Nat) (r : Request) : Bool :=
  shortHolding r || (r.isDividend && r.openArrangement) || r.uncoveredChain || r.exemption ||
    r.domesticReducedRate || largePayment threshold r

/-- A Member State's configuration under Chapter III. -/
structure Config where
  /-- Art. 13: relief at source available. -/
  ras : Bool
  /-- Art. 14: quick refund available. -/
  quick : Bool
  /-- Art. 11(2)(f): threshold (at least EUR 100 000). -/
  threshold : Nat
  /-- Whether the Member State uses the exclusion grounds of Art. 11(2). -/
  usesExclusions : Bool
  deriving Repr

/-- A configuration is lawful if it offers at least one fast-track system and respects the
    minimum threshold. -/
def Config.valid (c : Config) : Bool :=
  (c.ras || c.quick) && decide (minExclusionThreshold ≤ c.threshold)

/-- Procedures. -/
inductive Route where
  | reliefAtSource
  | quickRefund
  /-- Art. 17: the standard refund system. -/
  | standardRefund
  deriving DecidableEq, Repr

/-- Arts. 11, 13, 14, 17: the procedure that applies to a request. -/
def route (c : Config) (r : Request) : Route :=
  if !(r.authorised && r.verified) || (c.usesExclusions && excludable c.threshold r) then
    .standardRefund
  else if c.ras then .reliefAtSource
  else if c.quick then .quickRefund
  else .standardRefund

/-- Art. 11(1): an authorised and verified request that is not excluded gets a fast-track
    procedure in a valid configuration. -/
theorem fast_track (c : Config) (hc : c.valid = true) (r : Request) (ha : r.authorised = true)
    (hv : r.verified = true) (hx : excludable c.threshold r = false) :
    route c r ≠ .standardRefund := by
  simp only [Config.valid, Bool.and_eq_true, Bool.or_eq_true] at hc
  rcases hc with ⟨h | h, _⟩ <;> cases hr : c.ras <;> simp_all [route]

/-- Art. 11(2)(f): a dividend of at most EUR 100 000 is never excluded as a large payment. -/
theorem small_payment_not_large (c : Config) (hc : c.valid = true) (r : Request)
    (h : r.gross ≤ minExclusionThreshold) : largePayment c.threshold r = false := by
  simp only [Config.valid, Bool.and_eq_true, decide_eq_true_eq] at hc
  have : ¬ c.threshold < r.gross := by omega
  simp [largePayment, this]

/-- Art. 11(3): pension schemes and EU funds are never excluded as large payments. -/
theorem pension_fund_not_large (t : Nat) (r : Request) (h : r.owner ≠ .other) :
    largePayment t r = false := by
  cases ho : r.owner <;> simp_all [largePayment]

/-- Art. 17: every request has a procedure; excluded requests go to the standard refund. -/
theorem excluded_standard (c : Config) (r : Request) (hu : c.usesExclusions = true)
    (hx : excludable c.threshold r = true) : route c r = .standardRefund := by
  simp [route, hu, hx]

/-- Art. 14(2): processing period after the end of the request period, in calendar days. -/
def processingDays : Nat := 60

/-- Art. 14(1), 14(2): the last day for the Member State to process a quick refund. -/
def refundDeadline (payment : Date) : Date := (endOfSecondMonth payment).addDays processingDays

/-- Art. 14(1): a quick refund request is in time if made by the end of the second month
    following the month of the payment date. -/
def quickRequestInTime (payment request : Date) : Bool := decide (request ≤ endOfSecondMonth payment)

/-- Art. 14(2): days of delay giving rise to interest. -/
def delayDays (payment refunded : Date) : Nat := refunded.toDays - (refundDeadline payment).toDays

/-- Art. 16: interest at the national annual rate `bp` (basis points), per day of delay,
    rounded down. -/
def lateInterest (amount bp : Nat) (payment refunded : Date) : Nat :=
  amount * bp * delayDays payment refunded / (10000 * 365)

/-- Art. 14(2): no interest for a refund made within the 60 days. -/
theorem no_interest_on_time (a bp : Nat) (p r : Date) (h : r ≤ refundDeadline p) :
    lateInterest a bp p r = 0 := by
  have : r.toDays - (refundDeadline p).toDays = 0 := Nat.sub_eq_zero_of_le h
  simp [lateInterest, delayDays, this]

/-- Art. 14(2): the later the refund, the more interest. -/
theorem interest_mono (a bp : Nat) (p : Date) {r s : Date} (h : r ≤ s) :
    lateInterest a bp p r ≤ lateInterest a bp p s := by
  unfold lateInterest delayDays
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  exact Nat.sub_le_sub_right h _

/-- Art. 14(4): grounds for rejecting a quick refund request. -/
inductive Rejection where
  /-- (a) requirements of Art. 14(1), (3), 11 or 12 not met. -/
  | requirements
  /-- (b) Annex II information incomplete at the end of the request period. -/
  | incompleteChain
  /-- (c) verification or audit on risk assessment. -/
  | audit
  deriving DecidableEq, Repr

/-- Art. 14(5): interest remains due if the refund is ultimately granted and the rejection was
    only on ground (c). -/
def interestPreserved (grounds : List Rejection) (granted : Bool) : Bool :=
  granted && grounds.all (· == .audit)

/-- Art. 14(6): after a rejection on ground (a) or (b), the standard refund remains open. -/
def standardRefundOpen (grounds : List Rejection) : Bool :=
  grounds.any (fun g => g == .requirements || g == .incompleteChain)

theorem audit_keeps_interest : interestPreserved [.audit] true = true := by decide
theorem requirements_lose_interest : interestPreserved [.requirements, .audit] true = false := by
  decide

/-- Art. 12(1): the registered owner's declaration. -/
structure Declaration where
  entitlement : Bool
  /-- (b) only if required by the source Member State. -/
  beneficialOwner : Bool
  arrangementsDisclosed : Bool
  undertakesToInform : Bool
  deriving Repr

def Declaration.ok (d : Declaration) (boRequired : Bool) : Bool :=
  d.entitlement && (!boRequired || d.beneficialOwner) && d.arrangementsDisclosed &&
    d.undertakesToInform

/-- Art. 12(3): an annual declaration and verification may be reused within a year unless the
    intermediary knows or ought to know of a change. -/
def mayReuse (declared now : Date) (changeKnown : Bool) : Bool :=
  !changeKnown && decide (now ≤ declared.addMonths 12)

end EuLaw.Tax.Faster

/-! # Fiscalis programme, Regulation (EU) 2021/847

Provisions modelled: Art. 1 (period), Art. 2(1) (taxes covered), Art. 3 (objectives), Art. 4
(envelope EUR 269 000 000, current prices; no split by line in the Regulation), Art. 5
(association of third countries), Art. 6 (direct management, forms of funding), Art. 7 (eligible
actions, third-country extensions, IT cost split), Art. 8 (external experts), Art. 9 (combined
funding, grants without call to tax authorities, retroactive eligibility), Art. 10 (co-financing
up to 100 %, derogating from Art. 190 of the Financial Regulation), Art. 12(4), (5) (MASP-T
reporting dates), Art. 15 (evaluations), Art. 17 (delegation until 31 December 2028, objection
period), Arts. 20 to 22 (repeal, transition, application).

The rate applied in grants is set by the multiannual work programme (Art. 10(2)): a parameter
here, bounded by 100 %. -/

namespace EuLaw.Tax.Fiscalis

open EuLaw.Time

/-- Art. 1: programme period. -/
def periodStart : Date := ⟨2021, 1, 1⟩
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 22: entry into force on publication (OJ L 188, 28.5.2021), application from
    1 January 2021. -/
def entryIntoForce : Date := ⟨2021, 5, 28⟩
def applicationDate : Date := ⟨2021, 1, 1⟩

def inPeriod (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ periodEnd)

/-- Art. 4(1): financial envelope, in euros, current prices. -/
def envelope : Nat := 269000000

/-- Art. 2(1): taxes covered. -/
inductive Tax where
  | vat
  | alcoholExcise
  | tobaccoExcise
  | energy
  /-- Art. 2(1)(e): other taxes under Directive 2010/24 Art. 2(1)(a), if relevant for the
      internal market and administrative cooperation. -/
  | otherRecoveryTax (relevant : Bool)
  /-- Customs duties are outside (Customs programme, Regulation 2021/444). -/
  | customs
  deriving DecidableEq, Repr

def covered : Tax → Bool
  | .vat | .alcoholExcise | .tobaccoExcise | .energy => true
  | .otherRecoveryTax r => r
  | .customs => false

/-- Art. 3(2): specific objectives. -/
inductive Objective where
  | taxPolicy
  | cooperation
  | capacityBuilding
  deriving DecidableEq, Repr

/-- Art. 7(2): categories of eligible action. -/
inductive Action where
  | meetings
  | projectCollaboration
  | itCapacity
  | humanCompetency
  | support
  deriving DecidableEq, Repr

/-- Art. 7(1): only actions pursuing an Art. 3 objective are eligible. -/
def actionEligible (pursued : List Objective) : Bool := !pursued.isEmpty

/-- Art. 7(4) and 11: for a European electronic system, only the Commission's costs (common
    components, coordination) are eligible; Member States bear national components. -/
inductive Component where
  | common
  | national
  deriving DecidableEq, Repr

def itCostEligible : Component → Bool
  | .common => true
  | .national => false

/-- Art. 7(3): adaptations or extensions for non-associated third countries or international
    organisations are eligible if of interest to the Union or the Member States. -/
def extensionEligible (unionInterest : Bool) : Bool := unionInterest

/-- Art. 10(1): maximum rate, in percent of eligible costs. -/
def maxRate : Nat := 100

/-- Art. 10: the grant at the work programme rate (percent), rounded down. -/
def grant (eligibleCosts rate : Nat) : Nat := eligibleCosts * min rate maxRate / 100

/-- Art. 10(1): the grant never exceeds the eligible costs, whatever rate is written. -/
theorem grant_le_costs (c r : Nat) : grant c r ≤ c := by
  unfold grant maxRate
  have : c * min r 100 ≤ c * 100 := Nat.mul_le_mul_left c (Nat.min_le_right _ _)
  have h2 : c * min r 100 / 100 ≤ c * 100 / 100 := Nat.div_le_div_right this
  simpa using h2

/-- Art. 10(1): full funding is possible: at 100 % the grant equals the eligible costs. -/
theorem full_funding (c : Nat) : grant c 100 = c := by
  simp [grant, maxRate]

/-- Art. 9(2): combined funding from several Union programmes: no cost covered twice and the
    total not above the eligible costs. -/
def combinedOk (eligibleCosts : Nat) (contributions : List (Nat × List Nat)) : Bool :=
  let costs := contributions.flatMap (·.2)
  costs.eraseDups.length == costs.length &&
    (contributions.map (·.1)).sum ≤ eligibleCosts

/-- Art. 5: kinds of third country. -/
inductive CountryKind where
  | memberState
  /-- (a) acceding, candidate, potential candidate. -/
  | candidate
  /-- (b) European Neighbourhood Policy. -/
  | neighbourhood
  /-- (c) other third countries. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5: a country and its arrangements. -/
structure Country where
  kind : CountryKind
  /-- (a), (b): framework agreement or Association Council decision with specific conditions. -/
  arrangement : Bool
  /-- (b): sufficient approximation of legislation and administrative methods. -/
  approximation : Bool
  /-- (c)(i) to (iv): fair balance, conditions, no decision power, financial interests. -/
  agreementConditions : List Bool
  deriving Repr

/-- Art. 5: associated third country. -/
def associated (c : Country) : Bool :=
  match c.kind with
  | .memberState => false
  | .candidate => c.arrangement
  | .neighbourhood => c.arrangement && c.approximation
  | .other => c.agreementConditions.length == 4 && c.agreementConditions.all id

/-- Art. 5(b): a neighbourhood country without sufficient approximation is not associated. -/
theorem neighbourhood_needs_approximation (c : Country) (hk : c.kind = .neighbourhood)
    (ha : c.approximation = false) : associated c = false := by
  simp [associated, hk, ha]

/-- Art. 9(3): a grant may be awarded without a call for proposals to the tax authorities of
    Member States and of associated third countries. -/
def withoutCall (c : Country) (taxAuthority : Bool) : Bool :=
  taxAuthority && (c.kind == .memberState || associated c)

/-- Art. 8: external experts (including from non-associated countries) are reimbursed under
    Art. 238 of the Financial Regulation when beneficial to an action; they are selected by the
    Commission after assessing impartiality and conflicts of interest. -/
def expertReimbursable (beneficial impartial noConflict : Bool) : Bool :=
  beneficial && impartial && noConflict

/-- Art. 9(4): costs eligible from 1 January 2021 even if incurred before the application, in
    duly justified cases in the financing decision. -/
def costEligibleInTime (incurred application : Date) (justified : Bool) : Bool :=
  decide (application ≤ incurred) || (justified && decide (periodStart ≤ incurred))

/-- Art. 12(4): Member States' MASP-T progress report for year `y` is due by 31 March of
    `y + 1`; Art. 12(5): the Commission's consolidated report by 31 October of `y + 1`. -/
def masptMemberStateDue (y : Nat) : Date := ⟨y + 1, 3, 31⟩
def masptCommissionDue (y : Nat) : Date := ⟨y + 1, 10, 31⟩

/-- Art. 12(4), (5): the consolidated report comes after the national reports. -/
theorem maspt_order (y : Nat) : masptMemberStateDue y ≤ masptCommissionDue y := by
  show Date.toDays _ ≤ Date.toDays _
  simp only [masptMemberStateDue, masptCommissionDue, Date.toDays]
  have := daysBeforeMonth_lt_mono (y + 1) (a := 3) (b := 10) (by decide)
  omega

/-- Art. 15(2): interim evaluation within four years of the start of implementation. -/
def interimDeadline : Date := Date.ofDays ((Reg1182_71.Period.years 4).lastDay periodStart)

/-- Art. 15(3): final evaluation within four years of the end of the period. -/
def finalDeadline : Date := Date.ofDays ((Reg1182_71.Period.years 4).lastDay periodEnd)

/-- Art. 17(2): the delegation (to amend Annex II indicators) runs until 31 December 2028, one
    year beyond the programme period. -/
def delegationEnd : Date := ⟨2028, 12, 31⟩

def mayAdoptDelegated (d : Date) : Bool := decide (d ≤ delegationEnd)

/-- Art. 17(6): objection period of two months, four if extended (Reg. 1182/71). -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  Reg1182_71.periodEnd hol notified (.months (if extended then 4 else 2))

/-- Art. 21: actions under Regulation 1286/2013 (Fiscalis 2020) continue under it until closure;
    new actions fall under 2021/847. -/
inductive Basis where
  | fiscalis2020
  | fiscalis2021
  deriving DecidableEq, Repr

def basisFor (initiated : Date) : Basis :=
  if initiated < applicationDate then .fiscalis2020 else .fiscalis2021

/-- Art. 21(3): appropriations beyond 2027 only for actions not completed by 31 December 2027. -/
def appropriationAfter2027Ok (completed : Option Date) : Bool :=
  match completed with
  | none => true
  | some d => decide (periodEnd < d)

/-- Art. 27 of 32025L0050: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art27Addressees : List String := ["Member States"]

/-! ### Art. 21 of 32025L0050: committee procedure -/

/-- Art. 21(1) of 32025L0050: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art21Committee : String := "a committee"

/-- Art. 21(2) of 32025L0050: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art21ExaminationProcedure : Bool := true

/-- Art. 21(2) of 32025L0050: no provision that a missing opinion bars adoption. -/
def art21NoOpinionBars : Bool := false

end EuLaw.Tax.Fiscalis

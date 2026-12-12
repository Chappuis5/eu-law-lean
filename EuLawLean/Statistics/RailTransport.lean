import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Statistics.EuropeanStatistics
import EuLawLean.Time.Reg1182_71

/-!
# Rail transport statistics under Regulation (EU) 2018/643 (recast)

<https://eur-lex.europa.eu/eli/reg/2018/643/oj>, OJ L 112, 2 May 2018, pp. 1-18.
CELLAR lists the original text (32018R0643, Arts. 1 to 13) in force on 12 December 2026.
No later consolidation, amending act or pending amendment was found. COM(2026) 242 final,
section 3, reports no exercise of the Art. 3(2) delegation up to 21 May 2026.

The reporting unit is one undertaking's annual activity of one kind in one Member State.
Apply Art. 4(2)(a) and (b) separately. This follows the separate tests in Annex VIII,
tables VIII.1 and VIII.2. The national reading of "total volume" follows Art. 2 and
Art. 3(1), points 16 and 18. For operations in several Member States, the national authorities
must require the undertaking to supply separate data for each country. The country split,
the factual assessments of "mainly" and totals after removing duplicate journeys and loads
where possible are inputs. Separate metro, tram and light rail passenger rows are excluded
even for a mixed undertaking.
Volumes use exact whole units. No rounding of fractional observations is prescribed here.

The model computes the required returns and their deadlines. It does not reconstruct raw
journeys, assign commodities to classes, encode every table breakdown or implement the
technical procedures for transmission, dissemination, quality reports and comitology.
-/

namespace EuLaw.Statistics.RailTransport

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## National scope and measurement -/

/-- Art. 1 and Art. 4(1)(a)-(b) distinguish two kinds of rail transport. -/
inductive Traffic where
  | freight | passengers
  deriving DecidableEq, Repr

/-- Art. 3(1), points 5 to 10. Separate excluded passenger services even on mixed networks. -/
inductive Service where
  | rail (traffic : Traffic)
  | metro | tram | lightRail
  deriving DecidableEq, Repr

/-- Art. 2, second paragraph, points (a) and (b). A State can exercise either option. -/
structure ReportingState where
  country : MemberState
  excludeIndustrial : Bool := false
  excludeTourist : Bool := false

/-- Art. 3(1), points 15 to 20, and Annex VIII. The columns are tonnes, tonne-km and
freight train-km, or passenger journeys, passenger-km and passenger train-km respectively.
All distances count only the part travelled in the reporting country. -/
structure Volumes where
  quantity : Nat
  transportKm : Nat
  trainKm : Nat
  deriving DecidableEq, Repr

/-- Art. 3(1), point 17. Include packaging and the applicable tare of combined transport
equipment in the weight. All three inputs are in tonnes. -/
def freightWeight (goods packaging tare : Nat) : Nat := goods + packaging + tare

/-- Art. 3(1), points 19 and 20. A light engine alone is excluded. For a train, prefer
actual national distance and use the standard network distance only if it is unavailable. -/
def trainDistance (lightEngine : Bool) (actual : Option Nat) (standard : Nat) : Nat :=
  if lightEngine then 0 else actual.getD standard

/-- Art. 2 and Art. 4(2). Provide one row per undertaking, country and service for a given
year. The two eligibility flags concern the undertaking as a whole. Industrial operations
include similar installations and ports. Tourist services must be local and mainly for tourists.
The detail election matters only below the threshold for that activity. -/
structure Activity where
  country : MemberState
  service : Service
  volumes : Volumes
  mainlyIndustrial : Bool := false
  mainlyLocalTourist : Bool := false
  electDetail : Bool := false

/-- Art. 2 and Art. 3(1), points 5 to 7. Both public and private undertakings are covered.
Each reporting State selects only its national figures, including on cross-border services. -/
def included (s : ReportingState) (t : Traffic) (a : Activity) : Bool :=
  decide (a.country = s.country) && decide (a.service = .rail t) &&
    !(s.excludeIndustrial && a.mainlyIndustrial) && !(s.excludeTourist && a.mainlyLocalTourist)

/-- Art. 2, first paragraph. One national row cannot be counted by two different States. -/
theorem unique_country {s s' : ReportingState} {t : Traffic} {a : Activity}
    (h : included s t a) (h' : included s' t a) : s.country = s'.country := by
  simp only [included, Bool.and_eq_true, decide_eq_true_eq] at h h'
  exact h.1.1.1.symm.trans h'.1.1.1

/-! ## Reporting thresholds and national totals -/

/-- Art. 4(2)(a)-(b). Meeting either freight threshold suffices. Passenger numbers and
train-km never trigger detailed reporting by themselves. -/
def detailRequired (t : Traffic) (v : Volumes) : Bool :=
  match t with
  | .freight => decide (500_000 ≤ v.quantity ∨ 200_000_000 ≤ v.transportKm)
  | .passengers => decide (100_000_000 ≤ v.transportKm)

/-- Art. 4(2). Higher volumes cannot release an undertaking from detailed reporting. -/
theorem detail_mono {t : Traffic} {v w : Volumes} (hq : v.quantity ≤ w.quantity)
    (hk : v.transportKm ≤ w.transportKm) (h : detailRequired t v) :
    detailRequired t w := by
  cases t <;> simp only [detailRequired, decide_eq_true_eq] at * <;> omega

/-- Art. 4(2)-(3). The State reports an included activity either in detail (I or II)
or as part of the corresponding total (VIII.1 or VIII.2). -/
inductive ReturnKind where
  | detailed | aggregate
  deriving DecidableEq, Repr

/-- Art. 4(2)-(3) and Annex VIII. Classify the required return given the State's election.
Failure to file mandatory detail cannot turn the activity into an aggregate observation. -/
def annualReturn (s : ReportingState) (t : Traffic) (a : Activity) : Option ReturnKind :=
  if included s t a then
    if detailRequired t a.volumes || a.electDetail then some .detailed else some .aggregate
  else none

/-- Art. 4(2)(a) and (3), Annex VIII.1. Both inequalities must be strict. -/
theorem aggregate_freight_iff (s : ReportingState) (a : Activity) :
    annualReturn s .freight a = some .aggregate ↔
      included s .freight a = true ∧ a.volumes.quantity < 500_000 ∧
      a.volumes.transportKm < 200_000_000 ∧ a.electDetail = false := by
  simp [annualReturn, detailRequired, not_or, and_assoc]

/-- Art. 4(2)(b) and (3), Annex VIII.2. Electing detail removes a small passenger service
from the aggregate, regardless of the passenger count. -/
theorem aggregate_passengers_iff (s : ReportingState) (a : Activity) :
    annualReturn s .passengers a = some .aggregate ↔
      included s .passengers a = true ∧ a.volumes.transportKm < 100_000_000 ∧
      a.electDetail = false := by
  simp [annualReturn, detailRequired]

/-- Art. 4(3), Annex VIII. Add the three columns of a single table. -/
def Volumes.plus (v w : Volumes) : Volumes :=
  ⟨v.quantity + w.quantity, v.transportKm + w.transportKm, v.trainKm + w.trainKm⟩

/-- Art. 4(2)-(3). Sum a selected population of national observations for one year.
Selecting the aggregate return gives all three columns of the appropriate Annex VIII table. -/
def totals (select : Activity → Bool) : List Activity → Volumes
  | [] => ⟨0, 0, 0⟩
  | a :: as => if select a then a.volumes.plus (totals select as) else totals select as

/-- Art. 4(2)-(3). For every country and activity, detail plus Annex VIII recovers the
national figures exactly in all three units, even with voluntary detailed reporting. -/
theorem national_partition (s : ReportingState) (t : Traffic) (rows : List Activity) :
    (totals (fun a => decide (annualReturn s t a = some .detailed)) rows).plus
      (totals (fun a => decide (annualReturn s t a = some .aggregate)) rows) =
    totals (included s t) rows := by
  induction rows with
  | nil => rfl
  | cons a rest ih =>
    rw [totals, totals, totals, ← ih]
    cases hi : included s t a <;> cases hd : detailRequired t a.volumes || a.electDetail <;>
      simp [annualReturn, hi, hd, Volumes.plus, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]

/-- Art. 4(1)(c)-(d), Annex III note 2 and Annex IV note 4. Read the reference to Annexes
I and II by activity, including voluntary detail. Annex V has no such restriction. -/
def quarterlyAndRegional (s : ReportingState) (t : Traffic) (a : Activity) : Bool :=
  decide (annualReturn s t a = some .detailed)

/-- Art. 4(1)(e), Annex V, tables V1 and V2. Segment counts cover freight and passenger
trains even if the annual transport volumes go to Annex VIII. -/
theorem aggregate_still_in_scope {s : ReportingState} {t : Traffic} {a : Activity}
    (h : annualReturn s t a = some .aggregate) :
    included s t a = true ∧ quarterlyAndRegional s t a = false := by
  refine ⟨?_, by simp [quarterlyAndRegional, h]⟩
  unfold annualReturn at h
  split at h
  · assumption
  · contradiction

/-- Art. 4(3), Annex VIII. The reporting State totals only the rows left outside the
corresponding detailed return. The input contains a single reference year's observations. -/
def aggregateTotals (s : ReportingState) (t : Traffic) (rows : List Activity) : Volumes :=
  totals (fun a => decide (annualReturn s t a = some .aggregate)) rows

/-- Art. 4(4), Annexes VI and VII. Validate the NST 2007 division number (01 to 20)
and require an additional category from the Annex VII list for dangerous goods.
Commodity identification and the assessment of danger are inputs. -/
def classificationValid (nst : Nat) (dangerous : Bool) (category : Option String) : Bool :=
  decide (1 ≤ nst ∧ nst ≤ 20) &&
    if dangerous then
      match category with
      | none => false
      | some code => ["1", "2", "3", "4.1", "4.2", "4.3", "5.1", "5.2", "6.1", "6.2",
                      "7", "8", "9"].contains code
    else category.isNone

/-- Art. 4(4). The extra category can never replace an NST division. -/
theorem nst_required {n : Nat} {d : Bool} {c : Option String}
    (h : classificationValid n d c) : 1 ≤ n ∧ n ≤ 20 := by
  exact of_decide_eq_true (Bool.and_eq_true_iff.mp h).1

/-! ## Reference periods and transmission to Eurostat -/

/-- Art. 4(1)(c), Annex III. Each calendar quarter is a separate reference period. -/
inductive Quarter where
  | q1 | q2 | q3 | q4
  deriving DecidableEq, Repr

/-- Art. 4(1)(a)-(e) and (3), Annexes I to V and VIII. Group tables with the same
    schedule within each series, keeping optional tables separate. -/
inductive Table where
  | i1to3 | i4 | i5 | i6to9 | ii
  | iii (traffic : Traffic) (quarter : Quarter)
  | iv (traffic : Traffic)
  | v (traffic : Traffic)
  | v3
  | viii (traffic : Traffic)
  deriving DecidableEq, Repr

/-- Art. 4(1)(a),(e), Annexes I and V. Within an applicable series the breakdown
    by consignment and counts of other trains are optional. -/
def Table.optional : Table → Bool
  | .i5 | .v3 => true
  | _ => false

/-- Art. 4(1),(3), Annexes I to V and VIII. First reference years include those
    inherited from the predecessor legislation. Annex III starts in Q1 of 2004. -/
def Table.firstYear : Table → Nat
  | .i1to3 => 2003
  | .i4 | .i5 | .i6to9 | .iii _ _ => 2004
  | .iv _ | .v _ | .v3 => 2005
  | .ii => 2016
  | .viii _ => 2017

/-- Art. 4(1),(3), Annexes I to V and VIII. Each Annex III quarter recurs every
    year. Annexes IV and V cover one reference year in five, starting in 2005. -/
def Table.scheduled (t : Table) (year : Nat) : Bool :=
  decide (t.firstYear ≤ year) &&
    match t with
    | .iv _ | .v _ | .v3 => (year - 2005) % 5 == 0
    | _ => true

/-- Art. 4(1),(3), Annexes I to V and VIII. Last date of the quarter or year. -/
def Table.referenceEnd (t : Table) (year : Nat) : Date :=
  match t with
  | .iii _ .q1 => ⟨year, 3, 31⟩
  | .iii _ .q2 => ⟨year, 6, 30⟩
  | .iii _ .q3 => ⟨year, 9, 30⟩
  | _ => ⟨year, 12, 31⟩

/-- Art. 6(1), Annexes I to V and VIII. Months from the end of the reference period. -/
def Table.months : Table → Nat
  | .i1to3 | .i4 | .i5 | .i6to9 | .viii .freight => 5
  | .ii | .viii .passengers => 8
  | .iii _ _ => 3
  | .iv _ => 12
  | .v _ | .v3 => 18

/-- Art. 6(1), Annexes I to V and VIII. For a table being reported, compute its
    deadline only in a scheduled year. Apply Regulation 1182/71 Art. 3(2)(c),(4),(5)
    from the last day of the reference period. In particular Q3 runs from 30 September
    to 30 December before adjustment, even though December has 31 days. -/
def Table.deadline (t : Table) (year : Nat) (hol : List Date) : Option Date :=
  if t.scheduled year then
    some (Reg1182_71.periodEndDate hol (t.referenceEnd year) (.months t.months))
  else none

/-- Art. 4(1)(d),(e), Annexes IV and V. Regional and network returns coincide
    exactly in the years 2005 + 5k. -/
theorem fiveYearCycle (f : Traffic) (year : Nat) :
    ((Table.iv f).scheduled year = true ∧ (Table.v f).scheduled year = true) ↔
      ∃ k : Nat, year = 2005 + 5 * k := by
  change ((decide (2005 ≤ year) && ((year - 2005) % 5 == 0)) = true ∧
    (decide (2005 ≤ year) && ((year - 2005) % 5 == 0)) = true) ↔ _
  simp only [and_self, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  constructor
  · intro h
    exact ⟨(year - 2005) / 5, by omega⟩
  · rintro ⟨k, hk⟩
    omega

/-- Art. 6(1), Annexes I, II and VIII. Once VIII applies, aggregation gives no
    extra time for either activity, even with national holidays. -/
theorem aggregateDeadline (f : Traffic) (year : Nat) (h : 2017 ≤ year) (hol : List Date) :
    (Table.viii f).deadline year hol =
      (match f with | .freight => Table.i1to3 | .passengers => Table.ii).deadline year hol := by
  have hg : 2003 ≤ year := by omega
  have hp : 2016 ≤ year := by omega
  cases f <;> simp [Table.deadline, Table.scheduled, Table.firstYear, Table.referenceEnd,
    Table.months, h, hg, hp]

/-- Art. 6(1), Annexes I to V and VIII. Every effective deadline is a working day
    under Regulation 1182/71 Art. 3(4). -/
theorem deadlineWorking (t : Table) (year : Nat) (hol : List Date) (d : Date)
    (h : t.deadline year hol = some d) : Reg1182_71.isWorkingDay hol d.toDays = true := by
  unfold Table.deadline at h
  split at h
  · rw [← Option.some.inj h, Reg1182_71.periodEndDate, Date.toDays_ofDays]
    exact Reg1182_71.periodEnd_isWorking _ _ _
  · contradiction

/-- Art. 4(1)-(3), Annexes I to V and VIII. Select the population contributing to a
mandatory table in a given year. This is coverage, not the table's measurement unit.
In particular Annex V counts trains per network segment, independently of annual detail.
Table V3 concerns other trains, outside the two kinds of transport modelled here. -/
def Table.requiredFor (table : Table) (year : Nat) (s : ReportingState) (a : Activity) : Bool :=
  table.scheduled year && !table.optional &&
    match table with
    | .i1to3 | .i4 | .i5 | .i6to9 => decide (annualReturn s .freight a = some .detailed)
    | .ii => decide (annualReturn s .passengers a = some .detailed)
    | .iii t _ | .iv t => quarterlyAndRegional s t a
    | .v t => included s t a
    | .v3 => false
    | .viii t => decide (annualReturn s t a = some .aggregate)

/-- Art. 4(1)(d)-(e) and (3), Annex IV note 4 and Annex V. In a five-year reference
year an Annex VIII row counts towards network flows but not the regional breakdown. -/
theorem network_without_regional {s : ReportingState} {t : Traffic} {a : Activity}
    {y : Nat} (hy : (Table.v t).scheduled y) (h : annualReturn s t a = some .aggregate) :
    (Table.v t).requiredFor y s a = true ∧ (Table.iv t).requiredFor y s a = false := by
  obtain ⟨inc, noDetail⟩ := aggregate_still_in_scope h
  simp [Table.requiredFor, Table.optional, hy, inc, noDetail]

/-- Art. 6(1) and Annexes I to V and VIII. For a table to be reported, check receipt
by Eurostat on or before its deadline. A year outside the schedule has no such deadline. -/
def Table.onTime (table : Table) (year : Nat) (hol : List Date) (received : Date) : Bool :=
  match table.deadline year hol with
  | none => false
  | some due => decide (received.Valid ∧ received ≤ due)

/-! ## Collection, quality and reporting -/

/-- Art. 5(2)(a)-(e). Administrative data include regulators' data and, if available,
the rail consignment note. Any combination of the five sources may be used. -/
inductive Source where
  | compulsorySurvey | administrative | estimation | professionalBody | adHocStudy
  deriving DecidableEq, Repr

/-- Art. 5(1). The State designates a public or private organisation to participate. -/
inductive Collector where
  | publicBody | privateBody
  deriving DecidableEq, Repr

/-- Art. 5(1)-(3) and Art. 8(2)-(4). The authorities coordinate sources, take quality
measures and supply methods on Eurostat's request. The assessment uses every criterion
in Art. 12(1) of Regulation 223/2009, with accessibility and clarity listed separately. -/
structure Collection where
  designated : Option Collector
  sources : List Source
  coordinated : Bool
  qualityMeasures : Bool
  methodsRequested : Bool
  methodsSupplied : Bool
  criteriaApplied : List EuropeanStatistics.QualityCriterion

/-- Art. 5(1)-(3) and Art. 8(2)-(4). Check the arrangements and the coverage of quality
criteria. No particular data source is mandatory. -/
def Collection.compliant (c : Collection) : Bool :=
  c.designated.isSome && !c.sources.isEmpty && c.coordinated && c.qualityMeasures &&
    (!c.methodsRequested || c.methodsSupplied) &&
    EuropeanStatistics.QualityCriterion.all.all (fun k => c.criteriaApplied.contains k)

/-- Art. 9, first paragraph. Following consultation of the European Statistical System
Committee the Commission reports to Parliament and the Council by this fixed date.
The initial report has index zero. -/
def implementationReportDue (index : Nat) : Date := ⟨2020 + 4 * index, 12, 31⟩

/-- Art. 9, second and third paragraphs. In addition to implementation and future trends,
use Member State input on quality, methods, improvements and user needs, compare benefits
with costs and assess input quality, collection methods and output quality. -/
structure ImplementationReport where
  committeeConsulted : Bool
  sentToParliament : Bool
  sentToCouncil : Bool
  submitted : Date
  implementationAndOutlook : Bool
  consideredStateInput : Bool
  benefitsAgainstCosts : Bool
  assessedDataMethodsAndStatistics : Bool

/-- Art. 9. The deadline is inclusive and the assessments are cumulative. -/
def ImplementationReport.compliant (r : ImplementationReport) (index : Nat) : Bool :=
  decide r.submitted.Valid && r.committeeConsulted && r.sentToParliament && r.sentToCouncil &&
    decide (r.submitted ≤ implementationReportDue index) && r.implementationAndOutlook &&
    r.consideredStateInput && r.benefitsAgainstCosts && r.assessedDataMethodsAndStatistics

/-! ## Delegated powers and the recast -/

/-- Art. 3(2). Only six existing technical definitions may be amended by delegation.
The power also permits new technical definitions where necessary for harmonisation. -/
def amendableDefinition (point : Nat) : Bool := [8, 9, 10, 21, 22, 23].contains point

/-- Art. 3(2) and Art. 4(2). Neither the distance units nor the weight definition underlying
the thresholds can be changed through the delegated power over existing definitions. -/
theorem threshold_units_protected :
    [16, 17, 18].all (fun n => !amendableDefinition n) = true := by decide

/-- Art. 10(2). Nominal end of the initial five-year delegation and each tacit renewal
absent opposition or revocation. Use the anniversary of 13 December 2016. -/
def delegationEnd (index : Nat) : Date := ⟨2021 + 5 * index, 12, 13⟩

/-- Art. 10(2). The Commission's report is due nine months before the end.
The backwards calculation uses the corresponding day without a working-day extension. -/
def delegationReportDue (index : Nat) : Date := ⟨(delegationEnd index).year, 3, 13⟩

/-- Art. 10(2). Parliament or Council may oppose renewal at least three months in advance. -/
def oppositionDue (index : Nat) : Date := ⟨(delegationEnd index).year, 9, 13⟩

/-- Art. 10(6). Either institution can extend the two-month objection period by two
months. Both can also signal early non-objection. This computes the full period only. -/
def objectionDeadline (notification : Date) (extended : Bool) (hol : List Date) : Date :=
  Reg1182_71.periodEndDate hol notification (.months (if extended then 4 else 2))

/-- Art. 13. Publication in OJ L 112 on 2 May 2018 starts the twenty-day count. -/
def entryDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2018, 5, 2⟩ (some .twentiethDay)

/-- Art. 12 and Art. 13. From entry into force the recast repeals Regulation 91/2003
and redirects references to it through Annex X. -/
def oldReferenceRedirected (onDate : Date) : Bool := decide (entryDate ≤ onDate)

/-! ### Art. 11 of 32018R0643: committee procedure -/

/-- Art. 11(1) of 32018R0643: the Commission is assisted by the European Statistical System Committee established by Regulation (EC) No 223/2009, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art11Committee : String := "the European Statistical System Committee established by Regulation (EC) No 223/2009"

/-- Art. 11(2) of 32018R0643: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art11ExaminationProcedure : Bool := true

/-- Art. 11(2) of 32018R0643: no provision that a missing opinion bars adoption. -/
def art11NoOpinionBars : Bool := false

end EuLaw.Statistics.RailTransport

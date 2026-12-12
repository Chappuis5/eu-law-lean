import EuLawLean.Statistics.Education
import EuLawLean.Institutions.OfficialJournal

/-!
# Individual data from samples of persons and households (IESS)

Regulation (EU) 2019/1700, OJ L 261 I, 14.10.2019, p. 1, CELEX 32019R1700.
https://eur-lex.europa.eu/eli/reg/2019/1700/oj/eng
In force on 12 December 2026. The correction behind 02019R1700-20191014 concerns
the German text (32019R1700R(01)). The English article list uses the original act.

A domain can contain several groups of variables with different frequencies. A
quarterly labour survey, its annual variables and the monthly unemployment aggregate
do not share a transmission deadline. The model keeps the collection cycle separate
from the delivery, including the two stages of exceptional income reporting.

* The default population is that of Art. 5. The ages in Annex II are denominators
  for precision tests, not general eligibility limits. The detailed questionnaire,
  national implementation and technical rules beyond the selected Art. 7 filters are inputs.
* For Art. 4, see Delegated Regulations 2020/256 (as amended through 2025/368)
  and 2025/1999, Annex I, for 2021-28 and 2029-36 respectively:
  https://eur-lex.europa.eu/eli/reg_del/2020/256/2024-12-31/eng and
  https://eur-lex.europa.eu/eli/reg_del/2025/1999/oj/eng.
* Results are the EU baseline. Art. 19 allows individual decisions, e.g.
  https://eur-lex.europa.eu/eli/dec_impl/2020/2050/oj/eng, Annex (longer
  transmission periods for some surveys and temporary sampling exceptions).
  No automatic extension is inferred from eligibility for a derogation.
* The companion `Statistics/Education` models 452/2008, including the old AES.
  Here the education domain is the new survey, not the annual UOE returns.
  For the separate NACE revision timetable see `Statistics/NACE`.
-/

namespace EuLaw.Statistics.HouseholdStatistics

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Scope and the change of regime -/

/-- Art. 1(1)-(2). A population or housing census under 763/2008 is excluded. -/
def inScope (individualData fromPersonOrHouseholdSample census : Bool) : Bool :=
  individualData && fromPersonOrHouseholdSample && !census

/-- Art. 3(1)(a)-(g), in statutory order. -/
inductive Domain where
  | labour | livingConditions | health | education | ict | timeUse | consumption
  deriving DecidableEq, Repr

/-- Art. 3(3)-(4), Annex I. Topic headings, not the detailed questionnaire. -/
inductive Topic where
  | technical | persons | health | labourMarket | attainment
  | jobHistory | workingConditions | participation | incomeConsumptionWealth
  | livingConditions | qualityOfLife | informationSociety | timeAllocation
  deriving DecidableEq, Repr

/-- Art. 3(3)-(4), Annex I. The five common headings are supplemented by
    domain-specific rows. Every domain also has at least one income item. -/
def topics (d : Domain) : List Topic :=
  [.technical, .persons, .health, .labourMarket, .attainment, .incomeConsumptionWealth] ++
    match d with
    | .labour => [.jobHistory, .workingConditions, .participation]
    | .livingConditions =>
        [.jobHistory, .workingConditions, .participation, .livingConditions, .qualityOfLife]
    | .health => []
    | .education => [.jobHistory, .participation]
    | .ict => [.informationSociety]
    | .timeUse => [.participation, .livingConditions, .workingConditions, .timeAllocation]
    | .consumption => [.livingConditions, .participation]

/-- Art. 3(4)(h), Annex I. Optional time allocation is confined to the time
    use domain, even though hours of work are also covered elsewhere. -/
theorem time_allocation_iff (d : Domain) :
    Topic.timeAllocation ∈ topics d ↔ d = .timeUse := by
  cases d <;> decide

/-- Art. 25, first paragraph. The twentieth day after publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce ⟨2019, 10, 14⟩ (some .twentiethDay)

/-- Art. 25, second and third paragraphs, qualifying Art. 11(4). -/
def appliesFrom : Domain → Date
  | .timeUse | .consumption => ⟨2025, 1, 1⟩
  | _ => Education.iessApplication

/-- Art. 3(2) and Art. 25. This determines whether the rules govern a scheduled
    collection. Time use is optional, but once chosen its standards are binding. -/
def governed (d : Domain) (onDate : Date) (timeUseChosen : Bool) : Bool :=
  decide (appliesFrom d ≤ onDate) && (d != .timeUse || timeUseChosen)

/-- Art. 21(1) and Art. 25. Whenever the IESS education regime applies, the
    former adult learning domain has left 452/2008. Its education systems remain. -/
theorem education_handover (t : Date) (h : appliesFrom .education ≤ t) :
    Education.Domain.adultLearning ∉ Education.domainsOn t ∧
    Education.Domain.educationSystems ∈ Education.domainsOn t :=
  ⟨Education.adultLearning_removed t h, Education.educationSystems_always t⟩

/-- Art. 20 to Art. 22. The ICT enterprise module is outside IESS.
    Regulation 808/2004 was itself repealed from 1 January 2021 by Art. 25(1)
    of 2019/2152 (https://eur-lex.europa.eu/eli/reg/2019/2152/oj/eng).
    The health statistics left in Annex I to 1338/2008 include other self-report
    surveys and administrative data, not this household collection. -/
inductive RelatedCollection where
  | householdICT | enterpriseICT | adultLearning | educationSystems
  | householdHealth | otherHealthSurvey | administrativeHealth
  deriving DecidableEq, Repr

/-- Art. 20, Art. 21(1) and Art. 22. Routing of collections after the switch,
    as distinct from the ability to use administrative sources under Art. 9. -/
def iessDomain : RelatedCollection → Option Domain
  | .householdICT => some .ict
  | .adultLearning => some .education
  | .householdHealth => some .health
  | _ => none

/-- Art. 23 and Art. 24(1). The first group is 808/2004, 452/2008 and 1338/2008.
    The second consists of 577/98 (labour) and 1177/2003 (income). -/
inductive LegacyAct where
  | ict808 | education452 | health1338 | labour577 | income1177
  deriving DecidableEq, Repr

/-- Art. 24(1). Date of repeal of 577/98 and 1177/2003. -/
def repealDate : Date := ⟨2020, 12, 31⟩

/-- Art. 23, second paragraph, and Art. 24(1). For a nonempty reference period,
    any part before the cut-off preserves the data, metadata and quality-report
    obligations, even if the transmission itself falls later. -/
def oldTransmissionSurvives (act : LegacyAct) (refStart : Date) : Bool :=
  match act with
  | .labour577 | .income1177 => decide (refStart < repealDate)
  | _ => Education.obligationContinues refStart

/-- Art. 23, first paragraph. Earlier implementing measures continue until
    expiry, replacement or repeal. This saving is separate from Art. 24. -/
def measureSaved (act : LegacyAct) (adopted : Date) (expired replaced repealed : Bool) : Bool :=
  match act with
  | .labour577 | .income1177 => false
  | _ => decide (adopted < Education.iessApplication) && !(expired || replaced || repealed)

/-- Art. 24(2). The reference substitution is specific to the two repealed acts. -/
def referenceRedirected (act : LegacyAct) (t : Date) : Bool :=
  (act == .labour577 || act == .income1177) && decide (repealDate ≤ t)

/-- Art. 23 and Art. 24(1). A reference period starting on the repeal date
    distinguishes the two savings. -/
theorem distinct_cutoffs :
    oldTransmissionSurvives .education452 repealDate = true ∧
    oldTransmissionSurvives .labour577 repealDate = false := by decide

/-! ## Persons, observation units and sampling frames -/

/-- Art. 2(11). Months refer to the normal place of daily rest, ignoring the
    temporary absences listed there. Unknown facts permit the legal/registered
    residence fallback. An established failure of both tests does not. -/
inductive ResidenceEvidence where
  | established (continuousMonths : Nat) (arrivedInLastYear : Bool) (intendedMonths : Nat)
  | undetermined (legalOrRegisteredHere : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(11)(a)-(b). Use the permitted fallback if the facts cannot be established. -/
def resident : ResidenceEvidence → Bool
  | .established months recent intended => months ≥ 12 || (recent && intended ≥ 12)
  | .undetermined registered => registered

/-- Art. 2(15) and Art. 5(1). Living alone or together and providing for the
    essentials of living are captured by the private household classification. -/
def inPopulation (e : ResidenceEvidence) (privateHousehold : Bool) : Bool :=
  resident e && privateHousehold

/-- Art. 5(2)-(3). Extension is an aim, conditional on identifying both the
    non-private units and the usual residents concerned in the transmitted data. -/
inductive Observation where
  | privateHousehold | privateMember (e : ResidenceEvidence)
  | extension (unitIdentifiable residentsIdentifiable : Bool)
  deriving DecidableEq, Repr

/-- Art. 5(2)-(3). A household here is a private household in the Member State. -/
def admissibleUnit : Observation → Bool
  | .privateHousehold => true
  | .privateMember e => inPopulation e true
  | .extension u r => u && r

/-- Art. 3(6). Subpopulation breakdowns are required even if no inequality
    indicator is relevant. Quality reasons excuse only the NUTS 2 output. -/
def breakdownsOK (subgroups relevant inequalities nuts2 qualityJustification : Bool) : Bool :=
  subgroups && (!relevant || inequalities) && (nuts2 || qualityJustification)

/-- Art. 5, Art. 7(2)(c), Implementing Regulation 2019/2181 Art. 3(6).
    https://eur-lex.europa.eu/eli/reg_impl/2019/2181/oj/eng
    The labour force exception takes precedence over both inclusion routes. -/
def conscriptIncluded (d : Domain) (serviceMonths : Nat)
    (significantTimeAtHome dependent : Bool) : Bool :=
  d != .labour && (serviceMonths < 12 || (significantTimeAtHome && dependent))

/-- Art. 5, Art. 7(2)(c), 2019/2181 Art. 3(7). Given co-resident usual
    residents, rent and other housing costs alone do not turn flatmates into
    one household. Incidental shared costs do not change that exception. -/
def sameHousehold (sharedIncome sharedExpenses flatmatesSharingHousingOnly : Bool) : Bool :=
  sharedIncome || (sharedExpenses && !flatmatesSharingHousingOnly)

/-- Art. 5, Art. 7(1)(c). Survey-specific filters for private household members.
    Labour force has an all-ages target, then variable-specific requirements.
    SILC and consumption cover all members. The 2026 ICT test concerns mandatory
    individual variables, not the voluntary extension beyond the age band.
    Time use retains the Art. 5 baseline here, without an assumed age cut-off.
    Sources (Art. 4 of each implementing regulation):
    https://eur-lex.europa.eu/eli/reg_impl/2019/2240/oj/eng (labour),
    https://eur-lex.europa.eu/eli/reg_impl/2019/2242/oj/eng (SILC),
    https://eur-lex.europa.eu/eli/reg_impl/2023/2529/oj/eng (health),
    https://eur-lex.europa.eu/eli/reg_impl/2021/861/oj/eng (AES),
    https://eur-lex.europa.eu/eli/reg_impl/2025/1322/oj/eng (ICT in 2026),
    https://eur-lex.europa.eu/eli/reg_impl/2022/2094/oj/eng (consumption). -/
def personAgeBand (d : Domain) (age : Nat) : Bool :=
  match d with
  | .health => 15 ≤ age
  | .education => 18 ≤ age && age ≤ 69
  | .ict => 16 ≤ age && age ≤ 74
  | _ => true

/-- Art. 7(1)(c), 2025/1322 Art. 4(2)-(4). The household variables need
    just one resident aged 16 to 74, even if other members are older. -/
def ictHousehold2026 (residentAges : List Nat) : Bool :=
  residentAges.any (personAgeBand .ict)

/-- Art. 7(1)(c), 2021/861 Art. 4(2). On the household sampling route,
    interviewing more than two randomly selected AES respondents needs reasons. -/
def aesHouseholdOK (ages : List Nat) (randomlySelected justified : Bool) : Bool :=
  !ages.isEmpty && ages.all (personAgeBand .education) && randomlySelected &&
    (ages.length ≤ 2 || justified)

/-- Art. 7(1)(c), 2019/2240 Art. 4(3)(a)-(h). These bands select required
    information from the labour sample, independently of Annex II precision. -/
inductive LabourVariables where
  | technicalOrHousehold | participationInEducation | otherQuarterlyAnnualBiennial
  | migrationOrAccidents | pensions | youth | reconciliation | workOrganisation
  deriving DecidableEq, Repr

/-- Art. 7(1)(c), 2019/2240 Art. 4(3) and Art. 5(2). Ages are completed
    years at the end of the reference week. All stated bounds are inclusive. -/
def labourInformation (age : Nat) (employed : Bool) : LabourVariables → Bool
  | .technicalOrHousehold => true
  | .participationInEducation | .migrationOrAccidents => 15 ≤ age && age ≤ 74
  | .otherQuarterlyAnnualBiennial => 15 ≤ age && age ≤ 89
  | .pensions => 50 ≤ age && age ≤ 74
  | .youth => 15 ≤ age && age ≤ 34
  | .reconciliation => 18 ≤ age && age ≤ 74
  | .workOrganisation => employed && 15 ≤ age && age ≤ 74

/-- Art. 7(1)(c), 2019/2240 Art. 4(3)(b)-(c). Every age eligible for the
    education participation topic also falls in the ordinary 15-89 range. -/
theorem participation_within_regular {age : Nat} {employed : Bool}
    (h : labourInformation age employed .participationInEducation = true) :
    labourInformation age employed .otherQuarterlyAnnualBiennial = true := by
  simp [labourInformation] at *
  omega

/-- Art. 22(3), amending 1338/2008 Annex I(d). This limit on average
    interview length applies to the residual health survey modules there,
    not to IESS. Health examination surveys there are optional. -/
def residualHealthInterviewOK (households totalMinutes : Nat) : Bool :=
  0 < households && totalMinutes ≤ 20 * households

/-- Art. 9(1)-(2). A combination must pass the tests for every source used.
    Small area estimation is an alternative method subject to Annex II. -/
def sourcesOK (direct other quality comparable compliant smallArea precise reported : Bool) : Bool :=
  (direct || other) && quality && reported && (!other || (comparable && compliant)) &&
    (!smallArea || (other && precise))

/-- Art. 12(1). The duty to include linking information is conditional on
    necessity, proportionality, specific legal permission and safeguards. -/
def linkageRequired (necessary proportionate specificPermission safeguards : Bool) : Bool :=
  necessary && proportionate && specificPermission && safeguards

/-- Art. 12(1)-(2). The national route includes random selection with known
    probability. For the fallback, identified units can also be dwellings or addresses.
    Coverage means aiming at exhaustive coverage within the accepted error. -/
inductive Sampling where
  | national (representative randomKnown coverage updated designInfo linkRequired linkInfo : Bool)
  | alternative (unitsIdentified probabilityAvailable updated : Bool)
  | otherScheme (exceptional qualityJustified : Bool)
  deriving DecidableEq, Repr

/-- Art. 12(1)-(2). Read the last sentence of paragraph 2 in the context of
    unavailability of the paragraph 1 frame. Quota sampling is an example. -/
def samplingOK (d : Domain) (nationalFrameAvailable : Bool) : Sampling → Bool
  | .national rep random coverage updated design link info =>
      nationalFrameAvailable && rep && random && coverage && updated && design && (!link || info)
  | .alternative units prob updated => !nationalFrameAvailable && units && prob && updated
  | .otherScheme exceptional quality =>
      !nationalFrameAvailable && exceptional && quality && (d == .timeUse || d == .consumption)

/-- Art. 12(2). Quality grounds never open the quota route for any of the
    other five domains, even if no national frame exists. -/
theorem other_scheme_limited (d : Domain) (frame ex qual : Bool)
    (h : samplingOK d frame (.otherScheme ex qual) = true) :
    d = .timeUse ∨ d = .consumption := by
  cases d <;> simp_all [samplingOK]

/-! ## Art. 3(5), Annex III: sample characteristics by domain -/

/-- Art. 3(5), Annex III.1(b). Percentages compare counts before attrition.
    The denominator is the relevant sample size for that pair of quarters. -/
def overlap (shared total percent : Nat) : Bool :=
  0 < total && shared ≤ total && percent * total ≤ 100 * shared

/-- Art. 3(5), Annex III.1(a)-(b). The regional allocation must follow the
    number of reference weeks per month. Full-sample reporting is subject to
    any subsampling specified under Art. 7(1)(e). -/
structure LabourDesign where
  uniformWeeks : Bool
  proportionalMonthsByRegion : Bool
  infraAnnualRotation : Bool
  sameQuarterShared : Nat
  sameQuarterBase : Nat
  consecutiveShared : Nat
  consecutiveBase : Nat
  fullSample : Bool
  subsamplingUnderArt7 : Bool
  deriving Repr

/-- Art. 3(5), Annex III.1. The comparisons are year on year and quarter on
    quarter respectively. A design must meet both, without rounding up its share. -/
def labourSampleOK (s : LabourDesign) : Bool :=
  s.uniformWeeks && s.proportionalMonthsByRegion && s.infraAnnualRotation &&
  overlap s.sameQuarterShared s.sameQuarterBase 20 &&
  overlap s.consecutiveShared s.consecutiveBase 50 &&
  (s.fullSample || s.subsamplingUnderArt7)

/-- Art. 3(5), Annex III.1(b). More shared units cannot spoil a valid overlap
    provided they remain within the sample. -/
theorem overlap_mono {a b n p : Nat} (h : overlap a n p = true)
    (hab : a ≤ b) (hb : b ≤ n) : overlap b n p = true := by
  simp only [overlap, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Art. 3(5), Annex III.2. Ignore attrition. A size change relaxes equal
    allocation across rotation years, not the four-year or six-year minimum. -/
def rotationOK (years : Nat) (sixPossible resizing equallyDistributed : Bool) : Bool :=
  (if sixPossible then 6 else 4) ≤ years && (resizing || equallyDistributed)

/-- Art. 3(5), Annex III.2. Even a changing sample cannot rotate in three years. -/
theorem rotation_minimum {n : Nat} {possible resizing equal : Bool}
    (h : rotationOK n possible resizing equal = true) : 4 ≤ n := by
  cases possible <;> simp [rotationOK] at h <;> omega

/-- Art. 3(5), Annex III.3-4. The duration is the span of consecutive months
    over which reporting periods are distributed, not a calendar year label. -/
def reportingPeriodsOK (d : Domain) (consecutiveMonths : Nat)
    (includesNonWorkingDays randomlyAssigned : Bool) : Bool :=
  match d with
  | .timeUse => consecutiveMonths == 12 && includesNonWorkingDays && randomlyAssigned
  | .consumption => consecutiveMonths == 12
  | _ => true

/-! ## Art. 3(5), Annex II: precision without floating point -/

/-- Art. 3(5), Annex II.4 and II.6. For labour, use persons aged 15-74.
    The two poverty indicators and consumption use numbers of private households.
    Health and paid work use persons aged 15+, formal education 18-24,
    non-formal education 25-69 and online orders 16-74, in private households.
    The regional tests refer to the corresponding NUTS 2 population. -/
inductive Indicator where
  | unemployment | employment | regionalUnemployment
  | povertyOrExclusion | persistentPoverty | regionalPovertyOrExclusion
  | severeLimitation | formalEducation | nonFormalEducation | onlineOrders
  | paidWorkOverTenPercent | housingOverHalf
  deriving DecidableEq, Repr

/-- Art. 3(5), Annex II.2-6. N is in millions rounded to three decimal places,
    so the input k is the already rounded count in thousands. The first form
    represents a * sqrt(k / 1000) + plus - minus. The second is the piecewise
    regional unemployment function, constant from 300 thousand onwards. -/
inductive PrecisionRule where
  | root (a plus minus : Nat)
  | regionalLabour
  deriving DecidableEq, Repr

/-- Art. 3(5), Annex II.4, table, and point 6. -/
def precisionRule : Indicator → PrecisionRule
  | .unemployment | .employment => .root 7800 0 4500
  | .regionalUnemployment => .regionalLabour
  | .povertyOrExclusion => .root 900 2600 0
  | .persistentPoverty => .root 350 1000 0
  | .regionalPovertyOrExclusion => .root 600 0 0
  | .severeLimitation => .root 1200 2800 0
  | .formalEducation => .root 200 1500 0
  | .nonFormalEducation => .root 400 2000 0
  | .onlineOrders => .root 400 1300 0
  | .paidWorkOverTenPercent => .root 900 3500 0
  | .housingOverHalf => .root 600 1600 0

/-- Art. 3(5), Annex II.2 and II.5. Zero is neither a negative value exempt
    under point 5 nor a usable denominator for point 2. -/
inductive PrecisionResult where
  | exempt | undefined | met | missed
  deriving DecidableEq, Repr

/-- Art. 3(5), Annex II.2-6. Input estimate p/scale and standard error s/scale
    use the same units. For positive f, compare s² f with p(scale-p).
    Move the signed constant to the right, check the sign *before* squaring,
    then clear the factor 1000. Regional unemployment uses 1300 min(k,300)/300.
    This checks the formula, before any regional relief under point 7. -/
def precision (i : Indicator) (k p s scale : Nat) : PrecisionResult :=
  if scale = 0 ∨ scale < p then .undefined else
  let v := p * (scale - p)
  let e := s * s
  match precisionRule i with
  | .regionalLabour =>
      if k = 0 then .undefined
      else if e * 1300 * min k 300 ≤ 300 * v then .met else .missed
  | .root a plus minus =>
      let radical := a ^ 2 * k
      let intercept := (minus - plus) ^ 2 * 1000
      if plus ≤ minus ∧ radical < intercept then .exempt
      else if plus ≤ minus ∧ radical = intercept then .undefined
      else if plus * e ≤ v + minus * e ∧
          radical * e ^ 2 ≤ 1000 * (v + minus * e - plus * e) ^ 2 then .met
      else .missed

/-- Art. 3(5), Annex II.4-5. The exemption ends between 332 and 333
    thousand residents aged 15-74. This threshold is independent of the
    particular unemployment estimate and its estimated standard error. -/
theorem unemployment_exemption (k p s scale : Nat) (hs : 0 < scale) (hp : p ≤ scale) :
    precision .unemployment k p s scale = .exempt ↔ k ≤ 332 := by
  have valid : ¬ (scale = 0 ∨ scale < p) := by omega
  have threshold : 7800 ^ 2 * k < (4500 - 0) ^ 2 * 1000 ↔ k ≤ 332 := by
    change 60840000 * k < 20250000000 ↔ k ≤ 332
    omega
  simp only [precision, valid, ↓reduceIte, precisionRule, threshold]
  split
  · simp_all
  · split <;> simp_all <;> split <;> simp_all

/-- Art. 3(5), Annex II.6. Above 300 thousand the regional test has no
    residual population dependence for a given estimate and standard error. -/
theorem regional_plateau {k : Nat} (hk : 300 ≤ k) (p s scale : Nat) :
    precision .regionalUnemployment k p s scale =
      precision .regionalUnemployment 300 p s scale := by
  have hn : k ≠ 0 := by omega
  simp [precision, precisionRule, hn, Nat.min_eq_right hk]

/-- Art. 3(5), Annex II.7. These thresholds count *inhabitants*, not the
    households used as N. An exempt NUTS 1 region has no unmet requirement. -/
def regionalPovertyRequired (nuts2Residents nuts1Residents : Nat) (nuts1Meets : Bool) : Bool :=
  !(nuts2Residents < 500000 && (nuts1Residents < 100000 || nuts1Meets))

/-- Art. 3(5), Annex II.8. Number of successive observation years used for one
    precision assessment. Relevant alternative methods are also available for
    these same two domains. Pooling does not change Annex IV periodicity. -/
def poolingOK (d : Domain) (years : Nat) : Bool :=
  years == 1 || ((d == .timeUse || d == .consumption) && 2 ≤ years && years ≤ 3)

/-! ## Art. 4 and Art. 10: rolling plans and Annex IV periodicities -/

/-- Art. 4(2)(d), Annex IV.1. Non-quarterly groups in Annex I.B of both plans.
    The suffixes are the official group codes, e.g. LF8YB is pensions. -/
inductive LabourGroup where
  | yearly | lf2ya | lf2yb | lf8ya | lf8yb | lf8yc | lf8yd | lf8ye | lf8yf | adHoc
  deriving DecidableEq, Repr

/-- Art. 4(2)(d), Annex IV.2. Annex I.B of both plans. ILC3YA, B and C
    are children, health and labour market/housing respectively. -/
inductive LivingGroup where
  | yearly | ilc3ya | ilc3yb | ilc3yc | ilc6ya | ilc6yb | ilc6yc | ilc6yd | adHoc
  deriving DecidableEq, Repr

/-- Art. 10, Annex IV.1-7. The monthly unemployment aggregate is a separate
    Art. 11(3) transmission, not a monthly round of the labour force survey. -/
inductive Series where
  | quarterly | labour (g : LabourGroup) | living (g : LivingGroup)
  | health | education | ict | timeUse | consumption
  deriving DecidableEq, Repr

/-- Art. 3(1), Annex IV.1-7. -/
def Series.domain : Series → Domain
  | .quarterly | .labour _ => .labour
  | .living _ => .livingConditions
  | .health => .health
  | .education => .education
  | .ict => .ict
  | .timeUse => .timeUse
  | .consumption => .consumption

/-- Art. 10, Annex IV.1-7. Nominal interval in months for the *same* group.
    Concurrent groups are not interchangeable. -/
def Series.months : Series → Nat
  | .quarterly => 3
  | .labour .yearly | .living .yearly | .ict => 12
  | .labour .lf2ya | .labour .lf2yb | .living .adHoc => 24
  | .labour .adHoc => 48
  | .labour _ => 96
  | .living .ilc3ya | .living .ilc3yb | .living .ilc3yc => 36
  | .living _ | .health | .education => 72
  | .timeUse => 120
  | .consumption => 60

/-- Art. 4(2), Annex I.A-B of 2020/256 and 2025/1999. Year labels denote
    the start of the wave. For consumption use the nominal 2025 anchor, before
    the one-off postponement. For time use 2032 is the first planned wave. -/
def Series.anchor : Series → Nat
  | .quarterly | .labour .yearly | .labour .lf2ya | .labour .lf8ya
  | .living .yearly | .living .ilc3ya | .living .adHoc | .ict => 2021
  | .labour .lf2yb | .labour .adHoc | .living .ilc3yb | .living .ilc6ya | .education => 2022
  | .labour .lf8yb | .living .ilc3yc | .living .ilc6yb => 2023
  | .labour .lf8yc | .living .ilc6yc => 2024
  | .labour .lf8yd | .health | .consumption => 2025
  | .living .ilc6yd => 2026
  | .labour .lf8ye => 2027
  | .labour .lf8yf => 2028
  | .timeUse => 2032

/-- Art. 4(2)(a)-(d), Annex IV.8. A year is outside these two eight-year
    plans if the result is none. For a quarterly series this tests the year,
    not the number of returns within it. Annex I.A note 3 of 2020/256 shifts
    the first consumption wave to 2026 without resetting the five-year cycle. -/
def planned (s : Series) (y : Nat) : Option Bool :=
  if y < 2021 ∨ 2036 < y then none
  else if s = .consumption ∧ y < 2030 then some (y == 2026)
  else some (s.anchor ≤ y && ((y - s.anchor) * 12) % s.months == 0)

/-- Art. 4(2), Annex IV.8. The plan may avoid a collection overload by moving
    health, education, time use or consumption by at most one year either way. -/
def planShiftOK (d : Domain) (nominal actual : Nat) (avoidOverload : Bool) : Bool :=
  actual == nominal ||
    (avoidOverload && [Domain.health, .education, .timeUse, .consumption].contains d &&
      actual ≤ nominal + 1 && nominal ≤ actual + 1)

/-- Art. 4(2), 2020/256 Annex I.A notes 3-4. National leeway on the first
    consumption wave. If observations are pooled, the last year must be 2026. -/
def firstConsumptionOK (lastObservation years : Nat) : Bool :=
  poolingOK .consumption years &&
    (if years = 1 then 2025 ≤ lastObservation && lastObservation ≤ 2027
     else lastObservation == 2026)

/-- Art. 4(2), 2020/256 Annex I.A notes 1-2 and 2025/1999 Annex I.A note 1.
    The Adult Education Survey window runs from July through the next March. -/
def educationWindow (y : Nat) (start finish : Date) : Bool :=
  planned .education y == some true && decide (start.Valid ∧ finish.Valid ∧
    (⟨y, 7, 1⟩ : Date) ≤ start ∧ start ≤ finish ∧ finish ≤ ⟨y + 1, 3, 31⟩)

/-- Art. 4(3). Minimum lead time for a planning adaptation, in months. -/
def adaptationMonths (s : Series) : Nat := if s.months ≤ 12 then 24 else 36

/-- Art. 7(4) and Art. 8(3). Technical specifications and transmission formats
    have a different lead time, shortened only for ICT. -/
def technicalMonths (d : Domain) : Nat := if d = .ict then 6 else 12

/-- Art. 4(3), Art. 7(4) and Art. 8(3). Dates are respectively entry into force
    of the adaptation and adoption of the two implementing acts. Compare calendar
    months to the start, without moving that fixed start to a working day. -/
def timelyActs (s : Series) (adaptation specifications formats start : Date) : Bool :=
  decide (adaptation.addMonths (adaptationMonths s) ≤ start ∧
    specifications.addMonths (technicalMonths s.domain) ≤ start ∧
    formats.addMonths (technicalMonths s.domain) ≤ start)

/-- Art. 4(3), Annex IV.1-2. An ad hoc group is on the long lead time in
    both domains even though the same surveys also have annual variables. -/
theorem adHoc_lead :
    adaptationMonths (.labour .adHoc) = 36 ∧ adaptationMonths (.living .adHoc) = 36 ∧
    adaptationMonths (.labour .yearly) = 24 ∧ adaptationMonths (.living .yearly) = 24 := by
  decide

/-- Art. 3(7)(b)-(c) and Art. 6(4). The change window is four years for these
    two domains and the interval between consecutive collections elsewhere. -/
def fourYearWindow (d : Domain) : Bool := d == .labour || d == .livingConditions

/-- Art. 3(7)(b)-(c), final sentence. Only the 5 percent ceiling admits the
    exceptional-circumstances qualification. Round the topic count upwards. -/
def topicChangeOK (d : Domain) (total changed : Nat) (exceptionJustified : Bool) : Bool :=
  changed ≤ total && (if fourYearWindow d then exceptionJustified || changed ≤ (total + 19) / 20
                     else changed ≤ (total + 9) / 10)

/-- Art. 6(2)-(4). The baseline is the mandatory count on 3 November 2019,
    or the first delegated act for consumption. For changes to the current
    variables, only ICT may exceed 10 percent, in line with pre-2021 measures
    under Art. 8(2) of 808/2004. The overall 5 percent limit always remains. -/
def variableChangeOK (d : Domain) (baseline current proposed changed : Nat)
    (legacyICTMeasure : Bool) : Bool :=
  100 * proposed ≤ 105 * baseline && changed ≤ current &&
    (10 * changed ≤ current || (d == .ict && legacyICTMeasure))

/-- Art. 6(4), last sentence. The ICT exception cannot lift the total cap. -/
theorem variable_ceiling {d : Domain} {b c p n : Nat} {legacy : Bool}
    (h : variableChangeOK d b c p n legacy = true) : 100 * p ≤ 105 * b := by
  simp only [variableChangeOK, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1

/-! ## Art. 11: the return determines both the frequency and the deadline -/

/-- Art. 7(1)(d), Implementing Regulation 2019/2240 Art. 5(3).
    https://eur-lex.europa.eu/eli/reg_impl/2019/2240/oj/eng -/
inductive Quarter where
  | q1 | q2 | q3 | q4
  deriving DecidableEq, Repr

/-- Art. 7(1)(d), 2019/2240 Art. 5(1),(3)(a)-(b). The week ends on
    Sunday and follows its Thursday. Subtract the days since the final
    Thursday of the calendar quarter and advance three days to Sunday. -/
def thursdayRuleEnd (y : Nat) (q : Quarter) : Date :=
  let m := match q with | .q1 => 3 | .q2 => 6 | .q3 => 9 | .q4 => 12
  let n := (Date.mk y m (daysInMonth y m)).toDays
  Date.ofDays (n + 3 - (n + 4) % 7)

/-- Art. 7(1)(d), 2019/2240 Art. 5(3)(b),(f) and (4). If the Thursday
    rule gives Q1 only twelve weeks, form four consecutive thirteen-week
    blocks. In particular 2021 starts on Monday 4 January and its first
    quarter ends on Sunday 4 April. Q4 can end in the following year. -/
def quarterEnd (y : Nat) (q : Quarter) : Date :=
  let prior := thursdayRuleEnd (y - 1) .q4
  if (thursdayRuleEnd y .q1).toDays = prior.toDays + 84 then
    prior.addDays (match q with | .q1 => 91 | .q2 => 182 | .q3 => 273 | .q4 => 364)
  else thursdayRuleEnd y q

/-- Art. 7(3), Annex V.1(2), Implementing Regulation 2019/2241 Art. 3(1).
    https://eur-lex.europa.eu/eli/reg_impl/2019/2241/oj/eng
    Option 1 is the ILO series. Options 2 and 3 supply inputs or estimates. -/
inductive MonthlyMethod where
  | statistics | inputs | estimates
  deriving DecidableEq, Repr

/-- Art. 11(1), Annex V.2(a). The exceptional procedure concerns income
    variables only and requires both stages. -/
inductive IncomeStage where
  | finalData | provisional | revised
  deriving DecidableEq, Repr

/-- Art. 11(1)-(4), Annex V.1-7. The year supplied separately is the survey
    year, reference year or year the rotation ends, as appropriate. For education
    it is the start year of the wave. Labour reference quarters are computed
    under Art. 7(1)(d). A monthly filing is labelled by calendar month. -/
inductive Return where
  | quarter (q : Quarter)
  | labour (g : LabourGroup)
  | workIncome
  | unemployment (month : Nat) (method : MonthlyMethod)
  | living (g : LivingGroup)
  | income (stage : IncomeStage)
  | panel
  | health (collectionEnd : Date)
  | education (collectionEnd : Date)
  | ict
  | timeUse (fieldworkEnd : Date)
  | consumption
  deriving DecidableEq, Repr

/-- Art. 10 and Art. 11(3), Annexes IV-V. Income from work is LFY in the
    labour survey, ILCY in the living conditions survey (Annex II of both plans).
    An ending panel is reported in the annual collection independently of how
    many years it spans. No monthly sample series is created. -/
def Return.series : Return → Option Series
  | .quarter _ => some .quarterly
  | .labour g => some (.labour g)
  | .workIncome => some (.labour .yearly)
  | .unemployment .. => none
  | .living g => some (.living g)
  | .income _ | .panel => some (.living .yearly)
  | .health _ => some .health
  | .education _ => some .education
  | .ict => some .ict
  | .timeUse _ => some .timeUse
  | .consumption => some .consumption

/-- Art. 11(2)-(3), Art. 2(1)-(2). Pre-checking includes common validation
    rules where available. Secure channels are mandatory for the microdata. -/
def payloadOK (r : Return) (aggregate checked directIdentifiers secure : Bool) : Bool :=
  checked && !directIdentifiers && (aggregate == r.series.isNone) && (aggregate || secure)

/-- Art. 11(2)-(3). Only the monthly unemployment submission is aggregate. -/
theorem aggregate_only_unemployment {r : Return} {checked ids secure : Bool}
    (h : payloadOK r true checked ids secure = true) :
    ∃ month method, r = .unemployment month method := by
  cases r <;> simp_all [payloadOK, Return.series]

/-- Art. 11(1), Annex V.1(1). The express weekend rule for these deadlines
    moves Saturday and Sunday to Monday, independently of public holidays.
    With an empty holiday list the next working day implements exactly this. -/
def followingMondayIfWeekend (t : Date) : Date :=
  Date.ofDays (nextWorkingDay [] t.toDays)

/-- Art. 11(1),(4), Annex V.1(1)(a)-(b). The change is by implementation
    year, not by the date of receipt. This is the general rule from 2021. -/
def quarterWeeks (year : Nat) : Nat := if year < 2024 then 10 else 8

/-- Art. 11(1), Annex V.1(1). The nominal endpoint is the last day of the
    stated number of weeks. The express Monday rule governs the adjustment. -/
def quarterDue (weeks : Nat) (refEnd : Date) : Date :=
  Date.ofDays (nextWorkingDay [] (Period.lastDay refEnd (.weeks weeks)))

/-- Art. 11(1), Annex V.1(1). Even after weekend adjustment, switching
    from ten weeks to eight cannot make the deadline later for a given end. -/
theorem shorter_quarter (t : Date) : quarterDue 8 t ≤ quarterDue 10 t := by
  change (quarterDue 8 t).toDays ≤ (quarterDue 10 t).toDays
  simp only [quarterDue, Date.toDays_ofDays, Period.lastDay]
  apply nextWorkingDay_mono
  omega

/-- Art. 11(1), Annex V.1(1). Other regular labour variables move to
    15 March. Ad hoc variables keep 31 March, including after the switch. -/
def labourDue (y : Nat) (g : LabourGroup) : Date :=
  followingMondayIfWeekend ⟨y + 1, 3, if y < 2024 ∨ g = .adHoc then 31 else 15⟩

/-- Art. 11(1), Annex V.1(2). Under 2019/2241 Art. 4(1)-(2), the ILO
    option takes 27 days, inputs and estimates 25, all after the calendar
    month. The implementing act specifies Monday for weekends and fixes
    November separately at 31 December. Read the latter as a fixed date. -/
def unemploymentDue (y m : Nat) (method : MonthlyMethod) : Date :=
  if m = 11 then ⟨y, 12, 31⟩ else
  let t := Date.mk y m (daysInMonth y m)
  let days := if method = .statistics then 27 else 25
  Date.ofDays (nextWorkingDay [] (Period.lastDay t (.days days)))

/-- Art. 11(1), Annex V.1(2), 2019/2241 Art. 4. The ILO option cannot
    shorten the allowed time. The effective dates can coincide. -/
theorem ilo_not_earlier (y m : Nat) :
    unemploymentDue y m .inputs ≤ unemploymentDue y m .statistics := by
  by_cases h : m = 11
  · subst m
    change (Date.mk y 12 31).toDays ≤ (Date.mk y 12 31).toDays
    exact Nat.le_refl _
  change (unemploymentDue y m .inputs).toDays ≤ (unemploymentDue y m .statistics).toDays
  simp [unemploymentDue, h, Period.lastDay]
  apply nextWorkingDay_mono
  omega

/-- Art. 11(1), Annex V. Baseline for a return known to be due. Fixed dates
    (including 28 February even in a leap year) are literal, except for the
    express Monday rules in point 1(1) and 2019/2241 Art. 4(2).
    Other periods use Art. 3 of 1182/71
    with the applicable holidays. The separate fifteen-month option for
    labour income follows the Monday clause, so uses the ordinary period rule.
    For consumption count from 31 December of the reference year. -/
def baseline (hol : List Date) (y : Nat) : Return → Date
  | .quarter q => quarterDue (quarterWeeks y) (quarterEnd y q)
  | .labour g => labourDue y g
  | .workIncome => periodEndDate hol (quarterEnd y .q4) (.months 15)
  | .unemployment m method => unemploymentDue y m method
  | .living _ | .income .finalData | .income .provisional => ⟨y, 12, 31⟩
  | .income .revised => ⟨y + 1, 2, 28⟩
  | .panel => ⟨y + 1, 10, 31⟩
  | .health t => periodEndDate hol t (.months 9)
  | .education t => periodEndDate hol t (.months 6)
  | .ict => ⟨y, 10, 5⟩
  | .timeUse t => periodEndDate hol t (.months 15)
  | .consumption => periodEndDate hol ⟨y, 12, 31⟩ (.months 15)

/-- Art. 11(1), Annex V.2(a). In the exceptional procedure the year-end
    obligation remains. A revised return is additional, never a substitute. -/
def incomeStages (exceptional : Bool) : List IncomeStage :=
  if exceptional then [.provisional, .revised] else [.finalData]

/-- Art. 11(1),(4) and Art. 25. Circumstances additional to the rolling
    plan. Set the panel flag only if observations cover a rotation ending in N.
    The consumption year is the final observation year of the wave. -/
structure Circumstances where
  timeUseChosen : Bool := false
  exceptionalIncome : Bool := false
  rotationEnds : Bool := false
  consumptionYears : Nat := 1
  /-- 2019/2241 Art. 4(2) and Art. 5. First separate monthly delivery in
      2021, at latest May. Back series in the first file are not separate filings. -/
  firstMonthlyReturn : Nat := 5
  deriving Repr

/-- Art. 4, Art. 10 and Art. 11. Restrict a baseline calculation to the two
    published plans and to applicable waves. The caller supplies the actual
    national endpoints for the indicated wave. For AES check the cross-year
    window. Assume the health collection ends in the survey year and allow
    time-use fieldwork to run into the following year. For consumption allow
    the first-wave deviation and pooling.
    Outside 2021-36 consult the next plan, rather than extrapolating. -/
def scheduled (c : Circumstances) (y : Nat) (r : Return) : Bool :=
  match r with
  | .unemployment m _ => 2021 ≤ y && y ≤ 2036 && 1 ≤ m && m ≤ 12 &&
      (y != 2021 || (1 ≤ c.firstMonthlyReturn && c.firstMonthlyReturn ≤ 5 &&
        c.firstMonthlyReturn ≤ m))
  | .education t => educationWindow y ⟨y, 7, 1⟩ t
  | .health t => planned .health y == some true && decide t.Valid && t.year == y
  | .timeUse t => c.timeUseChosen && planned .timeUse y == some true &&
      decide t.Valid && (t.year == y || t.year == y + 1)
  | .consumption =>
      if y < 2030 then firstConsumptionOK y c.consumptionYears
      else planned .consumption y == some true && poolingOK .consumption c.consumptionYears
  | .income stage => 2021 ≤ y && y ≤ 2036 && (incomeStages c.exceptionalIncome).contains stage
  | .panel => 2021 ≤ y && y ≤ 2036 && c.rotationEnds
  | _ => (r.series.bind fun s => planned s y) == some true

/-- Art. 11(1), Art. 25. No date from these plans means no calculated
    deadline, not an exemption under any future plan. -/
def deadline (hol : List Date) (c : Circumstances) (y : Nat) (r : Return) : Option Date :=
  if scheduled c y r then some (baseline hol y r) else none

/-- Art. 11(4), Art. 25. No return, including the monthly aggregate and
    the special consumption wave, generates an IESS deadline before 2021. -/
theorem no_early_deadline (hol : List Date) (c : Circumstances) {y : Nat}
    (hy : y < 2021) (r : Return) : deadline hol c y r = none := by
  have off (s : Series) : planned s y = none := by simp [planned, hy]
  have h1 : ¬ 2021 ≤ y := by omega
  have h2 : y < 2030 := by omega
  have h3 : ¬ 2025 ≤ y := by omega
  have h4 : y ≠ 2026 := by omega
  cases r <;> simp [deadline, scheduled, Return.series, educationWindow, firstConsumptionOK,
    off, h1, h2, h3, h4]

/-- Art. 3(2). No transmission obligation for a time use survey not chosen,
    even if a year features in an adopted plan. -/
theorem timeUse_opt_out (hol : List Date) (c : Circumstances) (y : Nat) (t : Date)
    (h : c.timeUseChosen = false) : deadline hol c y (.timeUse t) = none := by
  simp [deadline, scheduled, h]

/-- Art. 11(5). Ordinary outer limit for Eurostat publication, in months,
    absent due justification. The monthly series is infra-annual. -/
def publicationMonths (r : Return) : Nat :=
  match r.series with
  | none => 6
  | some s => if s.months ≤ 12 then 6 else 12

/-- Art. 4(3) and Art. 11(5). For every collected group, the short
    publication deadline corresponds exactly to the shorter planning lead.
    Both depend on collection frequency, not the lag allowed for transmission. -/
theorem frequency_consistency {r : Return} {s : Series} (h : r.series = some s) :
    publicationMonths r = 6 ↔ adaptationMonths s = 24 := by
  simp only [publicationMonths, h, adaptationMonths]
  split <;> decide

/-- Art. 11(5) and Art. 13(4)-(5). Both clocks start at the applicable
    transmission deadline, even when actual submission was earlier. The
    quality report addresses sources, methods, technical specifications,
    frames and missed sub-populations. The publication limit assumes no
    duly justified departure from the ordinary rule. -/
structure Timetable where
  transmission : Date
  qualityReport : Date
  publication : Date
  deriving DecidableEq, Repr

/-- Art. 11(5), Art. 13(5). `due` may incorporate a national derogation. -/
def timetable (hol : List Date) (r : Return) (due : Date) : Timetable :=
  ⟨due, periodEndDate hol due (.months 3),
    periodEndDate hol due (.months (publicationMonths r))⟩

/-! ## Art. 19: limits on relief and specific departures from Annex V -/

/-- Art. 19(1)-(4). The two routes have different conditions and durations. -/
inductive Relief where
  | derogation | alternativeMethod
  deriving DecidableEq, Repr

/-- Art. 19(1)-(4). Maximum years of an initial or subsequent grant.
    A further period requires fresh sufficient evidence at expiry. -/
def maxYears (subsequent : Bool) : Relief → Nat
  | .derogation => if subsequent then 2 else 3
  | .alternativeMethod => if subsequent then 3 else 5

/-- Art. 19(1)-(5). Necessary conditions for consideration by the Commission.
    `aggregatesProtected` includes comparability, timeliness and reliability.
    The second route requires the sole possible method to be described in
    detail and its comparable results demonstrated. No grant follows by right. -/
structure Request where
  route : Relief
  years : Nat
  justified : Bool
  sameGroundsAsOtherRoute : Bool
  majorAdaptations : Bool
  aggregatesProtected : Bool
  onlyMethod : Bool
  methodDetailedAndComparable : Bool
  evidenceAtExpiry : Bool
  deriving Repr

/-- Art. 19(5). Use the trigger relevant to the request. -/
inductive Trigger where
  | original | newAct (entry : Date) | renewal (expiry : Date)
  deriving DecidableEq, Repr

/-- Art. 19(5). Treat six months before expiry as a minimum lead time.
    The three-month period is calculated from entry into force. -/
def requestTimely (hol : List Date) (submitted : Date) : Trigger → Bool
  | .original => decide (submitted ≤ ⟨2020, 2, 4⟩)
  | .newAct t => decide (t ≤ submitted ∧ submitted ≤ periodEndDate hol t (.months 3))
  | .renewal t => decide (submitted.addMonths 6 ≤ t)

/-- Art. 19(1)-(6). These are screens before an implementing decision under
    the examination procedure, not a way to self-authorise a departure. -/
def requestOK (hol : List Date) (submitted : Date) (trigger : Trigger) (q : Request) : Bool :=
  let subsequent := match trigger with | .renewal _ => true | _ => false
  requestTimely hol submitted trigger && q.justified && !q.sameGroundsAsOtherRoute &&
    0 < q.years && q.years ≤ maxYears subsequent q.route &&
    (!subsequent || q.evidenceAtExpiry) &&
    match q.route with
    | .derogation => q.majorAdaptations && q.aggregatesProtected
    | .alternativeMethod => q.onlyMethod && q.methodDetailedAndComparable

/-- Art. 19(1)-(4). The renewal maximum is strictly shorter under either route. -/
theorem shorter_renewal (r : Relief) : maxYears true r < maxYears false r := by
  cases r <;> decide

open EuLaw.Institutions (MemberState)

/-- Art. 19, Decision 2020/2050 Art. 1 and Annex, income and living conditions,
    Annex V rows. For ordinary year-N returns (not rotation observations),
    the derogations expressed as end of February include leap day. France and
    Luxembourg have income-only provisions handled separately below. -/
def livingOverride (ms : MemberState) (y : Nat) : Option Date :=
  if y < 2021 ∨ 2023 < y then none else
  let feb := Date.mk (y + 1) 2 (daysInMonth (y + 1) 2)
  let mar := Date.mk (y + 1) 3 31
  let apr := Date.mk (y + 1) 4 30
  let jun := Date.mk (y + 1) 6 15
  match ms with
  | .germany | .romania => some feb
  | .ireland => if y = 2021 then some mar else none
  | .greece | .lithuania => some (if y = 2021 then apr else if y = 2022 then mar else feb)
  | .spain | .croatia | .poland => if y = 2023 then none else some (if y = 2021 then jun else mar)
  | .italy => some (if y = 2021 then jun else if y = 2022 then apr else mar)
  | .cyprus => some jun
  | .malta => some apr
  | .slovenia => if y = 2021 then some jun else none
  | _ => none

/-- Art. 19, Decision 2020/2050 Art. 1 and Annex. Annex V exceptions for
    ordinary year-N data, income stages and labour returns. Romania's health
    and time-use derogations are tied to first implementation, not a fixed year.
    For Romania's SILC return the February date concerns final variables only.
    Use the ordinary year-N route for final variables and the named stage for
    a specific exceptional income return. A missing override leaves Annex V intact. -/
def override2050 (hol : List Date) (ms : MemberState) (firstImplementation : Bool)
    (y : Nat) (r : Return) : Option Date :=
  match r with
  | .quarter q =>
      if y = 2021 ∧ (ms = .greece ∨ ms = .italy) then some (quarterDue 12 (quarterEnd y q))
      else none
  | .workIncome =>
      if ms = .italy ∧ 2021 ≤ y ∧ y ≤ 2023 then
        some (periodEndDate hol (quarterEnd y .q4) (.months 18))
      else none
  | .living _ => livingOverride ms y
  | .income stage =>
      if y < 2021 ∨ 2023 < y then none else
      match ms, stage with
      | .france, .finalData => some ⟨y + 1, 3, 31⟩
      | .luxembourg, .provisional => some ⟨y + 1, 4, 30⟩
      | .luxembourg, .revised => some ⟨y + 1, 5, 31⟩
      | .romania, .provisional => none
      | _, .finalData => livingOverride ms y
      | .romania, .revised => livingOverride ms y
      | _, _ => none
  | .health t =>
      if ms = .romania ∧ firstImplementation then some (periodEndDate hol t (.months 12))
      else none
  | .timeUse t =>
      if ms = .romania ∧ firstImplementation then some (periodEndDate hol t (.months 20))
      else none
  | _ => none

/-- Art. 13(5), Art. 19, Decision 2020/2050 Annex. Lithuania's additional
    quality-report dates concern the respective annual SILC collections. -/
def qualityOverride (ms : MemberState) (y : Nat) (r : Return) : Option Date :=
  if ms ≠ .lithuania then none else
  match r with
  | .living _ | .income _ =>
      match y with
      | 2021 => some ⟨2022, 9, 30⟩
      | 2022 => some ⟨2023, 7, 31⟩
      | 2023 => some ⟨2024, 5, 31⟩
      | _ => none
  | _ => none

/-- Art. 19, Decision 2020/2050 Annex. Luxembourg must report in two
    stages for income in 2021-23, regardless of the general exception flag. -/
def nationalCircumstances (ms : MemberState) (y : Nat) (c : Circumstances) : Circumstances :=
  if ms = .luxembourg ∧ 2021 ≤ y ∧ y ≤ 2023 then { c with exceptionalIncome := true }
  else c

/-- Art. 11, Art. 13(5) and Art. 19. Apply Decision 2020/2050 only to a
    scheduled return. Other individual decisions are outside this function.
    Eurostat's ordinary clock is shown relative to this return. -/
def nationalTimetable (hol : List Date) (ms : MemberState) (firstImplementation : Bool)
    (c : Circumstances) (y : Nat) (r : Return) : Option Timetable := do
  let base ← deadline hol (nationalCircumstances ms y c) y r
  let due := (override2050 hol ms firstImplementation y r).getD base
  let times := timetable hol r due
  return { times with qualityReport := (qualityOverride ms y r).getD times.qualityReport }

/-- Art. 19 and Art. 3(2). A grant of extra time does not create a duty
    to collect time use, including on first implementation in Romania. -/
theorem no_extra_obligation (hol : List Date) (ms : MemberState) (first : Bool)
    (c : Circumstances) (y : Nat) (t : Date) (h : c.timeUseChosen = false) :
    nationalTimetable hol ms first c y (.timeUse t) = none := by
  unfold nationalTimetable nationalCircumstances
  split <;> simp [deadline, scheduled, h]

/-- Art. 3(5), Annex III.2 and Decision 2020/2050, Annex, Germany. Two and
    three years respectively replace the normal rotation in the first two waves.
    Equal allocation outside a size change remains applicable. -/
def nationalRotationOK (ms : MemberState) (y years : Nat)
    (sixPossible resizing equal : Bool) : Bool :=
  if ms = .germany ∧ (y = 2021 ∨ y = 2022) then
    years == y - 2019 && (resizing || equal)
  else rotationOK years sixPossible resizing equal

/-- Art. 5 and Decision 2020/2050, Annex, labour force. This particular
    territorial exclusion expires after the 2023 wave. -/
def mayotteExcluded (d : Domain) (year : Nat) : Bool :=
  d == .labour && 2021 ≤ year && year ≤ 2023

/-! ### Art. 18 of 32019R1700: committee procedure -/

/-- Art. 18(1) of 32019R1700: the Commission is assisted by the ESSC, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art18Committee : String := "the ESSC"

/-- Art. 18(2) of 32019R1700: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art18ExaminationProcedure : Bool := true

/-- Art. 18(2) of 32019R1700: no provision that a missing opinion bars adoption. -/
def art18NoOpinionBars : Bool := false

end EuLaw.Statistics.HouseholdStatistics

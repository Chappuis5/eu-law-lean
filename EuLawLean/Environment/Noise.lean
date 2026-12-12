import EuLawLean.Time.Reg1182_71

/-!
# Directive 2002/49/EC (Environmental Noise Directive): noise indicators, scope thresholds,
  strategic noise maps, action plans, public information and reporting

Source: consolidated version 02002L0049-20210729 (CELLAR,
<http://publications.europa.eu/resource/celex/02002L0049-20210729>), ELI
<http://data.europa.eu/eli/dir/2002/49/oj>, OJ L 189, 18.7.2002, p. 12. The consolidation includes
every amending act recorded by CELLAR: Regulation (EC) No 1137/2008 (M1, committee procedure),
Commission Directive (EU) 2015/996 (M2, Annex II common assessment methods, corrigendum C1),
Regulation (EU) 2019/1010 (M3, Arts. 3(w), 8(5), 9, 10 and Annex VI on reporting), Regulation (EU)
2019/1243 (M4, delegated acts, Arts. 6, 12 and 12a), Commission Directive (EU) 2020/367 (M5,
Annex III) and Commission Delegated Directive (EU) 2021/1226 (M6, Annex II). No amending act
dated after the consolidation is recorded. Pending proposals were not checked against their text;
none is modelled.

Checked figures and rules:
* Art. 2: the Directive covers environmental noise to which humans are exposed; Art. 2(2)
  excludes noise caused by the exposed person, domestic activities, neighbours, work places,
  noise inside means of transport and military activities in military areas.
* Art. 3(a): environmental noise is unwanted or harmful outdoor sound created by human
  activities. Art. 3(k): an agglomeration has a population in excess of 100 000 persons and a
  density the Member State considers urbanised. Art. 3(n): a major road has more than three
  million vehicle passages a year; Art. 3(o): a major railway more than 30 000 train passages per
  year; Art. 3(p): a major airport more than 50 000 movements per year (a take-off or a landing),
  excluding those purely for training purposes on light aircraft. All are designated (or
  delimited) by the Member State, and all thresholds are strict ("more than", "in excess of").
* Art. 5(1): Lden and Lnight for strategic noise mapping; national indicators may be used until
  common methods are obligatory, with data not more than three years old. Art. 5(2) and (3):
  supplementary indicators for special cases, other indicators for acoustical planning and noise
  zoning. Art. 5(4): limit values communicated by 18 July 2005.
* Annex I(1): the day is 12 hours, the evening four and the night eight; a Member State may
  shorten the evening by one or two hours and lengthen the day and/or night accordingly; default
  periods 07.00 to 19.00, 19.00 to 23.00 and 23.00 to 07.00. Assessment points for computation for
  strategic mapping at 4,0 plus or minus 0,2 m (3,8 to 4,2 m); measurement heights and other
  purposes never below 1,5 m. Incident sound: as a general rule a 3 dB correction in case of
  measurement. Annex I(2): Lnight over the eight-hour night. Annex I(3): supplementary
  indicators, for example a source operating less than 20 % of the time, or less than one noise
  event an hour.
* Art. 6(2) and (3) and Art. 12: delegated acts may amend point 3 of Annex I and Annexes II and III.
* Art. 7(1): by 30 June 2007, maps of the preceding calendar year for agglomerations with more
  than 250 000 inhabitants, major roads with more than six million vehicle passages a year, major
  railways with more than 60 000 train passages a year and major airports; the list of these sent
  to the Commission by 30 June 2005 and thereafter every five years. Art. 7(2): by 30 June 2012
  and thereafter every five years, maps for all agglomerations and all major roads and major
  railways; their list by 31 December 2008. Art. 7(5): maps reviewed at least every five years
  after their preparation.
* Art. 8(1): action plans by 18 July 2008 for places near the roads, railways and airports of the
  first stage and agglomerations with more than 250 000 inhabitants. Art. 8(2): by 18 July 2013
  for agglomerations, major roads and major railways. Art. 8(5): review when a major development
  occurs and at least every five years after approval; reviews due in 2023 postponed to no later
  than 18 July 2024. Art. 8(7): public consultation and participation.
* Art. 9: maps and action plans made available to the public, clear, comprehensible and
  accessible, with a summary.
* Art. 10(2): map information and action plan summaries (Annex VI) sent to the Commission within
  six months of the dates of Arts. 7 and 8, electronically to the data repository. Art. 10(4):
  Commission summary report every five years, the first by 18 July 2009.
* Annex VI: Lden bands 55-59, 60-64, 65-69, 70-74, > 75; Lnight bands 50-54, 55-59, 60-64, 65-69,
  > 70 (45-49 optional before the date of Art. 11(1), 18 July 2009); people counted in hundreds
  rounded to the nearest hundred (5 150 to 5 249 is 5 200; less than 50 is 0); a quiet facade is
  more than 20 dB lower in Lden than the most exposed facade; contours 60, 65, 70 and 75 dB for
  agglomerations; areas above 55, 65 and 75 dB and contours 55 and 65 dB for major
  infrastructure; action plan summaries of at most ten pages. Annex IV(8): separate maps for
  road, rail, aircraft and industrial noise in agglomerations. Annex V(1): the twelve minimum
  elements of an action plan.
* Art. 11(1) and (5): Commission implementation report by 18 July 2009, reviewed every five years.
* Art. 12a(2): delegation for five years from 26 July 2019, tacitly extended for identical
  periods; Commission report nine months, opposition three months, before the end of each
  period. Art. 12a(6): objection period of two months, extendable by two months.
* Art. 1(2): Commission proposals by 18 July 2006; Art. 4(2): competent authorities made known by
  18 July 2005; Art. 10(1): Commission report by 18 January 2004; Art. 14(1): transposition by
  18 July 2004; Art. 15: entry into force on publication, 18 July 2002.

Differences from the figures given with the task:
* The thresholds 100 000 inhabitants, three million vehicle passages and 30 000 train passages
  are the Art. 3 definitions and the scope of the second stage (Art. 7(2), from 30 June 2012).
  The first stage (Art. 7(1), 30 June 2007, and Art. 8(1)) used 250 000 inhabitants, six million
  vehicle passages and 60 000 train passages. Art. 7(2) and Art. 8(2) do not mention major
  airports: their maps and plans stem from Arts. 7(1) and 8(1) and continue through the reviews
  of Arts. 7(5) and 8(5).
* Action plans are not due "within one year after the maps": Art. 8 sets fixed dates,
  18 July 2008 and 18 July 2013, which fall 384 and 383 days after the mapping deadlines, and
  then a review at least every five years after the approval of each plan (Art. 8(5)), with the
  reviews due in 2023 postponed to 18 July 2024.
* The Lden formula of Annex I(1) is an image in the CELLAR text: the consolidated text has no
  formula, and the original HTML of 32002L0049 (read on CELLAR in this run) shows only the
  placeholder of a picture file (L_2002189EN.001802.TIF). The penalties added to the evening and
  night levels were therefore not read. They are parameters (`LdenWeights`); the theorems that
  need particular values take them as hypotheses, and the values 5 dB and 10 dB given with the
  task are used only as illustrative values (`LdenWeights.illustrative`) in tests. The period
  lengths (12, 4 and 8 hours) are in the text.

Case law (operative parts read on CELLAR in this run):
* C-683/20 Commission v Slovakia, 13 January 2022: failing to draw up action plans for major
  roads and major railways and to communicate their summaries breaches Art. 8(2) and Art. 10(2)
  read with Annex VI.
* C-78/06 Commission v Luxembourg, C-94/06 Commission v Austria and C-138/06 Commission v United
  Kingdom (2006): failure to transpose within the period of Art. 14(1).
  C-602/21 and C-687/20 are linked to the Directive by CELLAR but were not read; they are not
  relied on.

Assumptions:
* Levels are whole dB. The energy 10^(L/10) is `energy L`, scaled by 10^6: exact for multiples of
  10 dB (adding 10 dB is an exact factor 10, `energy_add_ten`), and otherwise from a table of
  10^(r/10) rounded to seven significant digits. Lden is decided without logarithms: Lden >= t if
  and only if the energy sum, each period weighted by its length in hours and the evening and
  night levels raised by their penalties, is at least 24 times the energy of t (`ldenAtLeast`).
  This energy-average structure, the penalties and their whole-dB values are part of the formula
  image and are assumed, not read. The rounding (relative error below 10^-6, about 0,000 005 dB)
  can only change a result at an exact tie that is not of the form Lday = Levening + evening
  penalty = Lnight + night penalty.
* When a Member State shortens the evening, the formula weights follow the chosen period lengths
  (`Periods`).
* The Annex VI Lden band "> 75" is read as 75 dB and above, and "> 70" for Lnight as 70 dB and
  above, so that the whole-dB bands are contiguous.
* Five years after a date is the same day 60 months later (`Date.addMonths`, last day of a short
  month). The six-month period of Art. 10(2) and the objection period of Art. 12a(6) follow
  Regulation 1182/71 (a period ending on a Saturday, Sunday or public holiday ends on the next
  working day); the fixed dates of Arts. 7 and 8 are taken as written.
* A review "due to take place in 2023" (Art. 8(5)) is one whose five-year date falls in 2023.
* Designation (Art. 3(k), (n) to (p)), the urbanised density of Art. 3(k), the qualitative duties
  of Arts. 8(7) and 9 and the content of Annex V are Boolean inputs.

Not modelled: the objectives of Art. 1, the assessment methods of Art. 6(1) and Annex II, the
dose-effect relations of Annex III, cross-border cooperation (Arts. 7(4) and 8(6)), the
committee procedure (Art. 13), the addressees (Art. 16) and the content of Art. 11(2) to (4) and
(6).
-/

namespace EuLaw.Environment.Noise

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Dates of the Directive -/

/-- Art. 15: entry into force on the day of publication (OJ L 189, 18.7.2002, p. 12). -/
def entryIntoForce : Date := ⟨2002, 7, 18⟩

/-- Art. 14(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2004, 7, 18⟩

/-- Art. 10(1): Commission report reviewing Community measures on noise sources. -/
def sourceMeasuresReport : Date := ⟨2004, 1, 18⟩

/-- Art. 1(2): Commission legislative proposals on the major noise sources. -/
def sourceProposals : Date := ⟨2006, 7, 18⟩

/-- Art. 4(2): competent authorities made known to the Commission and the public. -/
def competentAuthoritiesInfo : Date := ⟨2005, 7, 18⟩

/-- Art. 5(4): limit values in force or in preparation communicated to the Commission. -/
def limitValuesInfo : Date := ⟨2005, 7, 18⟩

/-! ## Scope (Art. 2) and environmental noise (Art. 3(a)) -/

/-- Art. 2 and Art. 3(a): sources of sound. The last six are excluded by Art. 2(2); `natural`
    sound is not created by human activities (Art. 3(a)). -/
inductive Source where
  | roadTraffic
  | railTraffic
  | airTraffic
  | industrialSite
  | otherHumanActivity
  | natural
  | exposedPersonHimself
  | domesticActivities
  | neighbours
  | workplace
  | insideTransport
  | militaryInMilitaryArea
  deriving DecidableEq, Repr

/-- Art. 2(2): sources to which the Directive does not apply. -/
def Source.excluded : Source → Bool
  | .exposedPersonHimself | .domesticActivities | .neighbours | .workplace | .insideTransport
  | .militaryInMilitaryArea => true
  | _ => false

/-- Art. 3(a): sound created by human activities. -/
def Source.human : Source → Bool
  | .natural => false
  | _ => true

/-- Art. 3(a): a sound to which humans are exposed. -/
structure Sound where
  source : Source
  outdoor : Bool
  unwantedOrHarmful : Bool
  deriving DecidableEq, Repr

/-- Art. 3(a) and Art. 2: environmental noise within the scope of the Directive. -/
def Sound.covered (s : Sound) : Bool :=
  s.outdoor && s.unwantedOrHarmful && s.source.human && !s.source.excluded

/-! ## Noise indicators (Art. 5 and Annex I) -/

/-- Helper for Annex I(1): 10^(r/10) for r = 0 to 9, scaled by 10^6 and rounded. -/
def tbl : Nat → Nat
  | 0 => 1000000
  | 1 => 1258925
  | 2 => 1584893
  | 3 => 1995262
  | 4 => 2511886
  | 5 => 3162278
  | 6 => 3981072
  | 7 => 5011872
  | 8 => 6309573
  | _ => 7943282

/-- Annex I(1): relative sound energy 10^(L/10) of a level of `l` whole dB, scaled by 10^6. -/
def energy (l : Nat) : Nat := tbl (l % 10) * 10 ^ (l / 10)

/-- Annex I(1): lengths in hours of the day, evening and night periods. -/
structure Periods where
  day : Nat
  evening : Nat
  night : Nat
  deriving DecidableEq, Repr

/-- Annex I(1): the default periods: day 12 hours, evening four hours, night eight hours. -/
def Periods.standard : Periods := ⟨12, 4, 8⟩

/-- Annex I(1): a Member State may shorten the evening by one or two hours and lengthen the day
    and/or the night accordingly. -/
def Periods.allowed (p : Periods) : Bool :=
  p.day + p.evening + p.night == 24 && 2 ≤ p.evening && p.evening ≤ 4 && 12 ≤ p.day &&
    8 ≤ p.night

/-- Annex I(1): the three periods of the day. -/
inductive TimeOfDay where
  | day
  | evening
  | night
  deriving DecidableEq, Repr

/-- Annex I(1): the period an hour (0 to 23, local time) belongs to, for the periods `p` and the
    start of the day chosen by the Member State (default 7, i.e. 07.00). -/
def timeOfDay (p : Periods) (dayStart hour : Nat) : TimeOfDay :=
  let k := (hour + 24 - dayStart % 24) % 24
  if k < p.day then .day else if k < p.day + p.evening then .evening else .night

/-- Annex I(1): the penalties in whole dB added to the evening and night levels in the Lden
    formula. The formula is an image in the CELLAR text and these values were not read: they
    are parameters. -/
structure LdenWeights where
  evening : Nat
  night : Nat
  deriving DecidableEq, Repr

/-- Annex I(1): illustrative penalties of 5 dB (evening) and 10 dB (night), the figures given
    with the task; not read in the text of the Directive (the formula is an image). -/
def LdenWeights.illustrative : LdenWeights := ⟨5, 10⟩

/-- Annex I(1): 24 times the energy mean of the Lden formula, for periods `p`, penalties `w` and
    Lday, Levening and Lnight in whole dB. -/
def ldenSum (p : Periods) (w : LdenWeights) (ld le ln : Nat) : Nat :=
  p.day * energy ld + p.evening * energy (le + w.evening) + p.night * energy (ln + w.night)

/-- Annex I(1): Lden is at least `t` dB, decided without logarithms. -/
def ldenAtLeast (p : Periods) (w : LdenWeights) (ld le ln t : Nat) : Bool :=
  decide (24 * energy t ≤ ldenSum p w ld le ln)

/-- Annex I(1): Lden rounded down to a whole dB (up to 200 dB). -/
def lden (p : Periods) (w : LdenWeights) (ld le ln : Nat) : Nat :=
  ((List.range 200).filter (fun k => ldenAtLeast p w ld le ln (k + 1))).length

/-- Annex I(1): purposes for which an assessment height is chosen. -/
inductive HeightPurpose where
  | strategicComputation
  | strategicMeasurement
  | otherPurposes
  deriving DecidableEq, Repr

/-- Annex I(1): permitted assessment height in centimetres: 380 to 420 for computation for
    strategic noise mapping, never below 150 otherwise. -/
def heightAllowed : HeightPurpose → Nat → Bool
  | .strategicComputation, h => 380 ≤ h && h ≤ 420
  | .strategicMeasurement, h => 150 ≤ h
  | .otherPurposes, h => 150 ≤ h

/-- Annex I(1): incident sound only; as a general rule a measured level in front of a facade is
    corrected by 3 dB. -/
def incidentLevel (measuredAtFacade : Nat) : Nat := measuredAtFacade - 3

/-- Annex I(3), first example: a source operating less than 20 % of the time of a period. -/
def operatesSmallProportion (sourceHours periodHours : Nat) : Bool :=
  5 * sourceHours < periodHours

/-- Annex I(3), second example: less than one noise event an hour on average. -/
def fewEvents (events hours : Nat) : Bool := events < hours

/-- Art. 5(1) to (3): uses of noise indicators. -/
inductive IndicatorUse where
  | strategicMapping
  | specialCase
  | acousticalPlanning
  | noiseZoning
  deriving DecidableEq, Repr

/-- Art. 5(1) to (3): whether indicators other than Lden and Lnight may be used. Art. 5(2) allows
    only supplementary indicators for special cases; Art. 5(3) other indicators for acoustical
    planning and noise zoning. -/
def otherIndicatorsAllowed : IndicatorUse → Bool
  | .strategicMapping => false
  | .specialCase => true
  | .acousticalPlanning => true
  | .noiseZoning => true

/-- Art. 5(1), second subparagraph: national indicators and data collected on `collected` may be
    used for a map made on `used` while common assessment methods are not obligatory, if the
    data are not more than three years old. -/
def nationalDataUsable (commonMethodsObligatory : Bool) (collected used : Date) : Bool :=
  !commonMethodsObligatory && decide (used ≤ collected.addMonths 36)

/-! ## Major infrastructure and the stages of mapping and planning (Arts. 3, 7 and 8) -/

/-- Art. 3(k), (n), (o) and (p): kinds of mapped area or infrastructure. -/
inductive Kind where
  | agglomeration
  | road
  | railway
  | airport
  deriving DecidableEq, Repr

/-- Art. 3(k), (n), (o) and (p): a candidate. `size` counts inhabitants, vehicle passages a
    year, train passages a year, or movements a year without training on light aircraft.
    `designated` means delimited or designated by the Member State (for an agglomeration, also
    of urbanised density; for a road, a regional, national or international road; for an
    airport, a civil airport). -/
structure Candidate where
  kind : Kind
  size : Nat
  designated : Bool
  deriving DecidableEq, Repr

/-- Art. 3(k), (n), (o) and (p): the size that must be exceeded. -/
def majorThreshold : Kind → Nat
  | .agglomeration => 100000
  | .road => 3000000
  | .railway => 30000
  | .airport => 50000

/-- Art. 3(k), (n), (o) and (p): an agglomeration, major road, major railway or major airport. -/
def Candidate.isMajor (c : Candidate) : Bool :=
  c.designated && decide (c.size > majorThreshold c.kind)

/-- Art. 3(p): movements counted for an airport: take-offs and landings, without those purely for
    training purposes on light aircraft. -/
def airportMovements (takeOffs landings lightTraining : Nat) : Nat :=
  takeOffs + landings - lightTraining

/-- Arts. 7(1) and 8(1): size that must be exceeded in the first stage (all major airports). -/
def firstStageThreshold : Kind → Nat
  | .agglomeration => 250000
  | .road => 6000000
  | .railway => 60000
  | .airport => 50000

/-- Art. 7(1) and (2): a strategic noise map is required in mapping round `k` (0: 30 June 2007
    under Art. 7(1); 1, 2, ...: 30 June 2012 and every five years under Art. 7(2), which lists
    agglomerations, major roads and major railways but not major airports). -/
def mapRequired (k : Nat) (c : Candidate) : Bool :=
  c.isMajor && (if k = 0 then decide (c.size > firstStageThreshold c.kind) else c.kind != .airport)

/-- Art. 8(1) and (2): an action plan is required in round `k` (0: 18 July 2008, Art. 8(1);
    1: 18 July 2013, Art. 8(2), for agglomerations, major roads and major railways). -/
def planRequired (k : Nat) (c : Candidate) : Bool :=
  c.isMajor && (if k = 0 then decide (c.size > firstStageThreshold c.kind) else c.kind != .airport)

/-! ## Timetable of strategic noise maps (Art. 7) -/

/-- Art. 7(1) and (2): deadline of mapping round `k`: 30 June 2007, 30 June 2012 and every five
    years thereafter. -/
def mapDeadline (k : Nat) : Date := ⟨2007 + 5 * k, 6, 30⟩

/-- Art. 7(1) and (2): the maps of round `k` show the situation in the preceding calendar year. -/
def mapReferenceYear (k : Nat) : Nat := (mapDeadline k).year - 1

/-- Art. 7(1), second subparagraph: list of first-stage infrastructure sent to the Commission by
    30 June 2005 and every five years thereafter. -/
def firstStageListDeadline (k : Nat) : Date := ⟨2005 + 5 * k, 6, 30⟩

/-- Art. 7(2), second subparagraph: list of all agglomerations, major roads and major railways. -/
def fullListDeadline : Date := ⟨2008, 12, 31⟩

/-- Art. 7(5): a map is reviewed, and revised if necessary, at least every five years after the
    date of its preparation. -/
def mapReviewDue (prepared : Date) : Date := prepared.addMonths 60

/-- Annex IV(8): sources for which agglomerations need separate strategic noise maps. -/
def agglomerationMapSources : List Source :=
  [.roadTraffic, .railTraffic, .airTraffic, .industrialSite]

/-- Annex IV(8): the separate maps made for an agglomeration cover every required source. -/
def agglomerationMapsComplete (made : List Source) : Bool :=
  agglomerationMapSources.all (fun s => made.contains s)

/-! ## Action plans (Art. 8 and Annex V) -/

/-- Art. 8(1) and (2): action plan deadline of round `k`: 18 July 2008 and 18 July 2013. Later
    rounds follow the reviews of Art. 8(5). C-683/20 (operative point 1): failing to draw up the
    Art. 8(2) plans for major roads and railways is a breach of that provision. -/
def planDeadline : Nat → Option Date
  | 0 => some ⟨2008, 7, 18⟩
  | 1 => some ⟨2013, 7, 18⟩
  | _ => none

/-- Art. 8(5), second subparagraph: the postponed date of reviews due in 2023. -/
def postponedReview : Date := ⟨2024, 7, 18⟩

/-- Art. 8(5): latest review date of an action plan approved on `approved`: five years later, or
    18 July 2024 if that falls in 2023. -/
def planReviewDue (approved : Date) : Date :=
  if (approved.addMonths 60).year = 2023 then postponedReview else approved.addMonths 60

/-- Art. 8(5): a review is required by `asOf` if a major development affecting the noise situation
    has occurred or the five-year date has been reached. -/
def planReviewRequired (majorDevelopment : Bool) (approved asOf : Date) : Bool :=
  majorDevelopment || decide (planReviewDue approved ≤ asOf)

/-- Art. 8(7): public participation in the preparation and review of action plans. -/
structure Participation where
  consulted : Bool
  earlyAndEffective : Bool
  resultsTakenIntoAccount : Bool
  informedOfDecisions : Bool
  reasonableTimeFrames : Bool
  deriving DecidableEq, Repr

/-- Art. 8(7), first subparagraph: every element is present. -/
def Participation.compliant (p : Participation) : Bool :=
  p.consulted && p.earlyAndEffective && p.resultsTakenIntoAccount && p.informedOfDecisions &&
    p.reasonableTimeFrames

/-- Annex V(1): the minimum elements of an action plan. -/
inductive PlanElement where
  | description
  | responsibleAuthority
  | legalContext
  | limitValues
  | mappingSummary
  | exposureEvaluation
  | consultationRecord
  | existingMeasures
  | fiveYearActions
  | longTermStrategy
  | financialInformation
  | evaluationProvisions
  deriving DecidableEq, Repr

/-- Annex V(1): the twelve elements. -/
def PlanElement.all : List PlanElement :=
  [.description, .responsibleAuthority, .legalContext, .limitValues, .mappingSummary,
   .exposureEvaluation, .consultationRecord, .existingMeasures, .fiveYearActions,
   .longTermStrategy, .financialInformation, .evaluationProvisions]

/-- Annex V(1) and Art. 8(4): an action plan meets the minimum requirements; financial
    information is needed only if available. -/
def meetsAnnexV (financialAvailable : Bool) (els : List PlanElement) : Bool :=
  PlanElement.all.all (fun e => els.contains e || (e == .financialInformation && !financialAvailable))

/-! ## Information to the public (Art. 9) -/

/-- Art. 9(1) and (2): information to the public on maps and action plans. -/
structure PublicInformation where
  mapsAvailable : Bool
  plansAvailable : Bool
  clear : Bool
  comprehensible : Bool
  accessible : Bool
  summary : Bool
  deriving DecidableEq, Repr

/-- Art. 9: all requirements are met. -/
def PublicInformation.compliant (i : PublicInformation) : Bool :=
  i.mapsAvailable && i.plansAvailable && i.clear && i.comprehensible && i.accessible && i.summary

/-! ## Reporting (Art. 10 and Annex VI) -/

/-- Art. 10(2): information is due within six months of a date of Art. 7 or 8 (Regulation
    1182/71, with the public holidays `hol`). -/
def reportDeadline (hol : List Date) (d : Date) : Date := periodEndDate hol d (.months 6)

/-- Art. 10(2): deadline for the information from the maps of round `k`. -/
def mapReportDeadline (hol : List Date) (k : Nat) : Date := reportDeadline hol (mapDeadline k)

/-- Art. 10(2): the information is reported only by electronic means to the data repository; an
    update describes the differences and the reasons. -/
def reportValid (electronicToRepository isUpdate describesDifferencesAndReasons : Bool) : Bool :=
  electronicToRepository && (!isUpdate || describesDifferencesAndReasons)

/-- Annex VI(1.5) and (2.5): Lden band, 0 below 55 dB, 1 for 55-59, 2 for 60-64, 3 for 65-69,
    4 for 70-74 and 5 for 75 dB and above. -/
def ldenBand (l : Nat) : Nat :=
  if l < 55 then 0 else if 75 ≤ l then 5 else (l - 55) / 5 + 1

/-- Annex VI(1.6) and (2.6): Lnight band, 0 below 45 dB, 1 for the optional 45-49, 2 for 50-54,
    3 for 55-59, 4 for 60-64, 5 for 65-69 and 6 for 70 dB and above. -/
def lnightBand (l : Nat) : Nat :=
  if l < 45 then 0 else if 70 ≤ l then 6 else (l - 45) / 5 + 1

/-- Annex VI(1.6) and (2.6): the 45-49 dB Lnight band may be assessed before the date of
    Art. 11(1), 18 July 2009. -/
def lnight45Optional (asOf : Date) : Bool := decide (asOf < ⟨2009, 7, 18⟩)

/-- Annex VI(1.5): people counted in hundreds, rounded to the nearest hundred. -/
def roundHundreds (people : Nat) : Nat := (people + 50) / 100

/-- Annex VI(1.5): a quiet facade has an Lden more than 20 dB lower than the most exposed facade. -/
def quietFacade (facade mostExposed : Nat) : Bool := decide (facade + 20 < mostExposed)

/-- Annex VI(1.7): minimum contours of graphical maps of agglomerations. -/
def agglomerationContours : List Nat := [60, 65, 70, 75]

/-- Annex VI(2.7): Lden values above which exposed areas, dwellings and people are given for
    major infrastructure. -/
def areaThresholds : List Nat := [55, 65, 75]

/-- Annex VI(2.7): contours shown on maps of major infrastructure. -/
def infrastructureContours : List Nat := [55, 65]

/-- Annex VI(1.8) and (2.8): the action plan summary does not exceed ten pages. -/
def summaryLengthOk (pages : Nat) : Bool := pages ≤ 10

/-- Annex VI(2.5) and (2.6): people living in agglomerations are not counted for major
    infrastructure; under (2.7) they are. -/
def countedForInfrastructure (insideAgglomeration : Bool) (areaFigure : Bool) : Bool :=
  areaFigure || !insideAgglomeration

/-! ## Commission reports and delegated acts (Arts. 10(4), 11, 12 and 12a) -/

/-- Art. 10(4): Commission summary report of map and action plan data number `k`, the first by
    18 July 2009, then every five years. -/
def summaryReportDue (k : Nat) : Date := ⟨2009 + 5 * k, 7, 18⟩

/-- Art. 11(1) and (5): Commission implementation report by 18 July 2009, reviewed every five
    years (or more often). -/
def implementationReportDue (k : Nat) : Date := ⟨2009 + 5 * k, 7, 18⟩

/-- Art. 6(2) and (3) and Art. 12: parts of the Annexes. -/
inductive AnnexPart where
  | annexI_1
  | annexI_2
  | annexI_3
  | annexII
  | annexIII
  | annexIV
  | annexV
  | annexVI
  deriving DecidableEq, Repr

/-- Art. 6(2) and (3) and Art. 12: parts the Commission may amend by delegated act. -/
def amendableByDelegatedAct : AnnexPart → Bool
  | .annexI_3 | .annexII | .annexIII => true
  | _ => false

/-- Art. 12a(2): start of the delegation of power. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 12a(2): end of delegation period `k` (five years, tacitly extended). -/
def delegationPeriodEnd (k : Nat) : Date := ⟨2024 + 5 * k, 7, 26⟩

/-- Art. 12a(2): Commission report on the delegation, nine months before the end of period `k`. -/
def delegationReportDue (k : Nat) : Date := ⟨2023 + 5 * k, 10, 26⟩

/-- Art. 12a(2): last day for opposing the extension, three months before the end of period `k`. -/
def oppositionDeadline (k : Nat) : Date := ⟨2024 + 5 * k, 4, 26⟩

/-- Art. 12a(6): end of the objection period, two months after notification, four if extended. -/
def objectionPeriodEnd (hol : List Date) (notified : Date) (extended : Bool) : Date :=
  periodEndDate hol notified (.months (if extended then 4 else 2))

/-! ## Theorems -/

/-- Helper for Annex I(1): the table shifted by `s` dB, as a multiple of the same power of ten. -/
def tblShift (r s : Nat) : Nat := if r + s < 10 then tbl (r + s) else 10 * tbl (r + s - 10)

/-- Helper for Annex I(1): `energy (n + s)` through the shifted table. -/
theorem energy_shift (n s : Nat) (hs : s ≤ 10) :
    energy (n + s) = tblShift (n % 10) s * 10 ^ (n / 10) := by
  unfold energy tblShift
  by_cases h : n % 10 + s < 10
  · simp only [h, ↓reduceIte]
    have h1 : (n + s) % 10 = n % 10 + s := by omega
    have h2 : (n + s) / 10 = n / 10 := by omega
    rw [h1, h2]
  · simp only [h, ↓reduceIte]
    have h1 : (n + s) % 10 = n % 10 + s - 10 := by omega
    have h2 : (n + s) / 10 = n / 10 + 1 := by omega
    rw [h1, h2, Nat.pow_succ]
    generalize tbl (n % 10 + s - 10) = a
    generalize 10 ^ (n / 10) = b
    rw [Nat.mul_comm b 10, ← Nat.mul_assoc, Nat.mul_comm a 10]

/-- Helper for Annex I(1): a ratio check on the table lifts to all levels. -/
theorem energy_scale {c d s : Nat} (hs : s ≤ 10)
    (h : ∀ r, r < 10 → c * tbl r ≤ d * tblShift r s) (n : Nat) :
    c * energy n ≤ d * energy (n + s) := by
  rw [energy_shift n s hs]
  unfold energy
  rw [← Nat.mul_assoc, ← Nat.mul_assoc]
  exact Nat.mul_le_mul_right _ (h (n % 10) (Nat.mod_lt _ (by decide)))

/-- Annex I(1): adding 10 dB multiplies the energy exactly by ten. -/
theorem energy_add_ten (n : Nat) : energy (n + 10) = 10 * energy n := by
  rw [energy_shift n 10 (by decide)]
  unfold energy tblShift
  have hc : ¬ (n % 10 + 10 < 10) := by omega
  simp only [hc, ↓reduceIte]
  have : n % 10 + 10 - 10 = n % 10 := by omega
  rw [this, Nat.mul_assoc]

/-- Annex I(1): a louder level never has less energy (one step). -/
theorem energy_le_succ (n : Nat) : energy n ≤ energy (n + 1) := by
  have h := energy_scale (c := 1) (d := 1) (s := 1) (by decide) (by decide) n
  simpa using h

/-- Annex I(1): energy is monotone in the level. -/
theorem energy_mono {a b : Nat} (h : a ≤ b) : energy a ≤ energy b := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ ih => exact Nat.le_trans ih (energy_le_succ _)

/-- Annex I(1): a higher Lday never lowers Lden, whatever the penalties. -/
theorem ldenAtLeast_mono_day (p : Periods) (w : LdenWeights) {ld ld' : Nat} (h : ld ≤ ld')
    (le ln t : Nat) (H : ldenAtLeast p w ld le ln t = true) :
    ldenAtLeast p w ld' le ln t = true := by
  simp only [ldenAtLeast, decide_eq_true_eq] at *
  unfold ldenSum at *
  have := Nat.mul_le_mul_left p.day (energy_mono h)
  omega

/-- Annex I(1): a higher Levening never lowers Lden, whatever the penalties. -/
theorem ldenAtLeast_mono_evening (p : Periods) (w : LdenWeights) {le le' : Nat} (h : le ≤ le')
    (ld ln t : Nat) (H : ldenAtLeast p w ld le ln t = true) :
    ldenAtLeast p w ld le' ln t = true := by
  simp only [ldenAtLeast, decide_eq_true_eq] at *
  unfold ldenSum at *
  have := Nat.mul_le_mul_left p.evening (energy_mono (Nat.add_le_add_right h w.evening))
  omega

/-- Annex I(1): a higher Lnight never lowers Lden, whatever the penalties. -/
theorem ldenAtLeast_mono_night (p : Periods) (w : LdenWeights) {ln ln' : Nat} (h : ln ≤ ln')
    (ld le t : Nat) (H : ldenAtLeast p w ld le ln t = true) :
    ldenAtLeast p w ld le ln' t = true := by
  simp only [ldenAtLeast, decide_eq_true_eq] at *
  unfold ldenSum at *
  have := Nat.mul_le_mul_left p.night (energy_mono (Nat.add_le_add_right h w.night))
  omega

/-- Annex I(1): a higher evening or night penalty never lowers Lden. -/
theorem ldenAtLeast_mono_weights (p : Periods) {w w' : LdenWeights} (he : w.evening ≤ w'.evening)
    (hn : w.night ≤ w'.night) (ld le ln t : Nat) (H : ldenAtLeast p w ld le ln t = true) :
    ldenAtLeast p w' ld le ln t = true := by
  simp only [ldenAtLeast, decide_eq_true_eq] at *
  unfold ldenSum at *
  have h1 := Nat.mul_le_mul_left p.evening (energy_mono (Nat.add_le_add_left he le))
  have h2 := Nat.mul_le_mul_left p.night (energy_mono (Nat.add_le_add_left hn ln))
  omega

/-- Annex I(1): if Lden reaches `t`, it reaches every lower value. -/
theorem ldenAtLeast_antitone (p : Periods) (w : LdenWeights) (ld le ln : Nat) {t t' : Nat}
    (h : t' ≤ t) (H : ldenAtLeast p w ld le ln t = true) : ldenAtLeast p w ld le ln t' = true := by
  simp only [ldenAtLeast, decide_eq_true_eq] at *
  have := energy_mono h
  omega

/-- Annex I(1): when Lday = Levening + evening penalty = Lnight + night penalty = L, Lden is at
    least L, for any penalties and any periods adding up to 24 hours. -/
theorem lden_weighted_equal (p : Periods) (hp : p.day + p.evening + p.night = 24)
    (w : LdenWeights) (l le ln : Nat) (he : le + w.evening = l) (hn : ln + w.night = l) :
    ldenAtLeast p w l le ln l = true := by
  simp only [ldenAtLeast, decide_eq_true_eq]
  unfold ldenSum
  rw [he, hn, ← Nat.add_mul, ← Nat.add_mul, hp]
  exact Nat.le_refl _

/-- Annex I(1): with the default periods and a night penalty of 10 dB (a hypothesis: the value
    was not read), Lden is at least 5 dB above Lnight (10 dB minus 10 lg 3, about 4,8 dB). -/
theorem lden_ge_night_plus_five (w : LdenWeights) (hn : w.night = 10) (ld le ln : Nat) :
    ldenAtLeast .standard w ld le ln (ln + 5) = true := by
  have h := energy_scale (c := 3) (d := 1) (s := 5) (by decide) (by decide) (ln + 5)
  have e : ln + 5 + 5 = ln + 10 := by omega
  rw [e] at h
  simp only [ldenAtLeast, decide_eq_true_eq]
  simp only [ldenSum, Periods.standard, hn]
  omega

/-- Annex I(1): with the default periods, Lden is never more than 4 dB below Lday, whatever the
    penalties. -/
theorem lden_ge_day_minus_four (w : LdenWeights) (t le ln : Nat) :
    ldenAtLeast .standard w (t + 4) le ln t = true := by
  have h := energy_scale (c := 2) (d := 1) (s := 4) (by decide) (by decide) t
  simp only [ldenAtLeast, decide_eq_true_eq]
  simp only [ldenSum, Periods.standard]
  omega

/-- Annex I(1): with the default periods and an evening penalty of 5 dB (a hypothesis: the value
    was not read), Lden is never more than 3 dB below Levening. -/
theorem lden_ge_evening_minus_three (w : LdenWeights) (he : w.evening = 5) (t ld ln : Nat) :
    ldenAtLeast .standard w ld (t + 3) ln t = true := by
  have h := energy_scale (c := 6) (d := 1) (s := 8) (by decide) (by decide) t
  have e : t + 3 + 5 = t + 8 := by omega
  simp only [ldenAtLeast, decide_eq_true_eq]
  simp only [ldenSum, Periods.standard, he]
  rw [e]
  omega

/-- Annex I(1), counterexample: with penalties of 5 and 10 dB (hypotheses), Lden can be lower
    than Lday minus 3 dB (daytime noise only: Lday 60 dB gives Lden of about 57,0 dB). -/
theorem lden_day_only_below (w : LdenWeights) (he : w.evening = 5) (hn : w.night = 10) :
    ldenAtLeast .standard w 60 0 0 57 = false := by
  obtain ⟨e, n⟩ := w
  simp only at he hn
  subst he hn
  decide

/-- Annex VI: the Lden band never falls when the level rises. -/
theorem ldenBand_mono {a b : Nat} (h : a ≤ b) : ldenBand a ≤ ldenBand b := by
  unfold ldenBand
  repeat' split
  all_goals omega

/-- Annex VI: the Lnight band never falls when the level rises. -/
theorem lnightBand_mono {a b : Nat} (h : a ≤ b) : lnightBand a ≤ lnightBand b := by
  unfold lnightBand
  repeat' split
  all_goals omega

/-- Annex VI(1.5): rounding to hundreds is monotone. -/
theorem roundHundreds_mono {a b : Nat} (h : a ≤ b) : roundHundreds a ≤ roundHundreds b := by
  unfold roundHundreds
  omega

/-- Arts. 3, 7(1) and 8(1): the first-stage thresholds are at least the Art. 3 thresholds. -/
theorem major_le_firstStage (k : Kind) : majorThreshold k ≤ firstStageThreshold k := by
  cases k <;> decide

/-- Art. 3(k), (n), (o) and (p): a larger agglomeration or busier infrastructure stays major. -/
theorem isMajor_mono (c : Candidate) (n : Nat) (h : c.isMajor = true) (hn : c.size ≤ n) :
    ({ c with size := n } : Candidate).isMajor = true := by
  simp only [Candidate.isMajor, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, by omega⟩

/-- Art. 7(1) and (2): a larger agglomeration or busier infrastructure never falls out of the
    mapping duty. -/
theorem mapRequired_mono (k : Nat) (c : Candidate) (n : Nat) (h : mapRequired k c = true)
    (hn : c.size ≤ n) : mapRequired k { c with size := n } = true := by
  simp only [mapRequired, Bool.and_eq_true] at h ⊢
  refine ⟨isMajor_mono c n h.1 hn, ?_⟩
  have h2 := h.2
  by_cases hk : k = 0
  · simp only [hk, ↓reduceIte, decide_eq_true_eq] at h2 ⊢
    omega
  · simp only [hk, ↓reduceIte] at h2 ⊢
    exact h2

/-- Art. 8(1) and (2): a larger agglomeration or busier infrastructure never falls out of the
    action plan duty. -/
theorem planRequired_mono (k : Nat) (c : Candidate) (n : Nat) (h : planRequired k c = true)
    (hn : c.size ≤ n) : planRequired k { c with size := n } = true :=
  mapRequired_mono k c n h hn

/-- Arts. 7 and 8: the action plan scope of each round is the mapping scope of that round. -/
theorem planRequired_eq_mapRequired (k : Nat) (c : Candidate) :
    planRequired k c = mapRequired k c := rfl

/-- Art. 7(1) and (2): an agglomeration, road or railway mapped in the first stage is mapped in
    every later round. -/
theorem firstStage_mapped_later (c : Candidate) (k : Nat) (hk : 1 ≤ k)
    (h : mapRequired 0 c = true) (ha : c.kind ≠ .airport) : mapRequired k c = true := by
  simp only [mapRequired, Bool.and_eq_true] at h ⊢
  refine ⟨h.1, ?_⟩
  have : k ≠ 0 := by omega
  simp [this, ha]

/-- Art. 7(2): major airports are not listed for the rounds from 30 June 2012. -/
theorem airport_not_in_art7_2 (c : Candidate) (k : Nat) (hk : 1 ≤ k) (ha : c.kind = .airport) :
    mapRequired k c = false := by
  have : k ≠ 0 := by omega
  simp [mapRequired, this, ha]

/-- Art. 3(k), counterexample to a non-strict reading: exactly 100 000 inhabitants is not enough. -/
theorem agglomeration_exactly_100000 :
    (⟨.agglomeration, 100000, true⟩ : Candidate).isMajor = false := by decide

/-- Art. 7(2), non-vacuity: a delimited agglomeration of 150 000 inhabitants is mapped from 2012
    but not in 2007. -/
theorem agglomeration_150000 :
    mapRequired 1 ⟨.agglomeration, 150000, true⟩ = true ∧
      mapRequired 0 ⟨.agglomeration, 150000, true⟩ = false := by decide

/-- Helper for Art. 7: 30 June is a valid date. -/
theorem june30_valid (y : Nat) (hy : 1 ≤ y) : (⟨y, 6, 30⟩ : Date).Valid := by
  refine ⟨hy, ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth]

/-- Art. 7(2): each mapping round is later than the previous one. -/
theorem mapDeadline_lt_succ (k : Nat) : mapDeadline k < mapDeadline (k + 1) := by
  show (mapDeadline k).toDays < (mapDeadline (k + 1)).toDays
  apply Date.toDays_lt_of_key_lt (june30_valid _ (by omega)) (june30_valid _ (by omega))
  simp only [Date.key]
  omega

/-- Arts. 7 and 8: in both stages the action plans are due after the maps. -/
theorem plans_after_maps :
    mapDeadline 0 < ⟨2008, 7, 18⟩ ∧ mapDeadline 1 < ⟨2013, 7, 18⟩ := by decide

/-- Art. 8(5): the 2023 postponement never brings a review forward. -/
theorem planReviewDue_ge (a : Date) (ha : a.Valid) : a.addMonths 60 ≤ planReviewDue a := by
  unfold planReviewDue
  split
  · rename_i hy
    have hv := Date.addMonths_valid ha 60
    have hp : postponedReview.Valid := by decide
    have hlt := Date.toDays_lt_of_key_lt hv hp (by
      obtain ⟨_, _, h3, _, h5⟩ := hv
      have := daysInMonth_le (a.addMonths 60).year (a.addMonths 60).month
      simp only [Date.key, postponedReview]
      omega)
    exact Nat.le_of_lt hlt
  · exact Nat.le_refl _

/-- Art. 8(5), counterexample to monotonicity: a plan approved on 31 December 2018 may wait
    until 18 July 2024, while one approved on 2 January 2019 is due on 2 January 2024. -/
theorem planReviewDue_not_mono :
    ¬ (planReviewDue ⟨2018, 12, 31⟩ ≤ planReviewDue ⟨2019, 1, 2⟩) := by decide

/-- Art. 10(2): reporting is never due before the date it is counted from. -/
theorem reportDeadline_after (hol : List Date) (d : Date) (hd : d.Valid) :
    d ≤ reportDeadline hol d := by
  have h1 := lastDay_le_periodEnd hol d (.months 6)
  have h2 := Date.toDays_le_addMonths hd 6
  show d.toDays ≤ (Date.ofDays (periodEnd hol d (.months 6))).toDays
  rw [(Date.ofDays_spec _).2]
  simp only [Period.lastDay] at h1
  omega

/-- Art. 16 of 32002L0049: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art16Addressees : List String := ["Member States"]

end EuLaw.Environment.Noise

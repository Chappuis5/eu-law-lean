import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71

/-!
# Air emissions from medium combustion plants under Directive (EU) 2015/2193

[Directive 2015/2193, OJ L 313 of 28 November 2015](https://eur-lex.europa.eu/eli/dir/2015/2193/oj/eng).
The official English text is the original CELEX 32015L2193. CELLAR records corrigenda in
Finnish, Lithuanian, Swedish and Portuguese. As of 12 December 2026 the Directive has not been amended. [COM(2025) 986, procedure 2025/0394(COD)](https://oeil.europarl.europa.eu/oeil/en/procedure-file?reference=2025%2F0394%28COD%29)
remains a proposal. None of its prospective changes to the Annex are applied here.

Read the non-road machinery reference with [Regulation 2016/1628, Art. 64](https://eur-lex.europa.eu/eli/reg/2016/1628/oj/eng),
the electricity-system references with [Directive 2019/944, Art. 72 and Annex IV](https://eur-lex.europa.eu/eli/dir/2019/944/oj/eng),
and, from 12 December 2026, the ambient-air references with [Directive 2024/2881, Art. 31 and Annex XII](https://eur-lex.europa.eu/eli/dir/2024/2881/oj/eng).
The assessment presupposes applicable national implementing legislation. Operator records,
competent-authority findings and any stricter
permit or ambient-air requirements are case inputs. Concentrations are in mg/Nm³ after
correction for water vapour, at 273.15 K and 101.3 kPa, with the Annex II reference oxygen.
The model does not convert raw stack measurements to those conditions.
-/

namespace EuLaw.Environment.MediumCombustion

open EuLaw.Time

/-- Art. 18: twentieth day after the Official Journal publication of 28 November 2015. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2015, 11, 28⟩ (some .twentiethDay)

/-- Art. 17(1): deadline for national transposition. -/
def transposition : Date := ⟨2017, 12, 19⟩

/-- Arts. 2-4: thermal input in MW, date actually placed in operation and any permit granted
under national law. The date of the grant, not the application date, governs Art. 3(6). -/
structure Installation where
  ratedMW : Rat
  commissioning : Date
  nationalPermit : Option Date := none
  deriving Repr

/-- Art. 3(6)-(7): operation strictly before 20 December 2018 suffices. On that date itself
only a permit strictly before 19 December 2017 keeps the plant in the existing class. -/
def Installation.existing (i : Installation) : Bool :=
  decide (i.commissioning < (⟨2018, 12, 20⟩ : Date)) ||
    (decide (i.commissioning ≤ (⟨2018, 12, 20⟩ : Date)) && i.nationalPermit.any fun d => decide (d < transposition))

/-- Art. 2(3)(a)-(p) and (4): case classifications for the proposed plant, including the
separate input-dependent on-farm exception. The process categories below denote only their
specified statutory uses. Offshore concerns gas turbines and gas/diesel engines. Gas cleaning
must be non-independent; refinery fuels must be used for energy within an oil/gas refinery.
Research/development/testing is subject to any applicable national conditions. -/
inductive Use where
  | ordinary | iedChapterIIIorIV | coveredNonRoadMachinery | onFarmOnlyUnprocessedPoultryManure
  | directTreatmentOfObjects | directWorkplaceGasHeating | nonIndependentPostCombustion
  | vehicleShipAircraftPropulsion | specifiedOffshoreTurbineOrEngine | catalystRegeneration
  | hydrogenSulphideToSulphur | chemicalIndustryReactor | cokeBatteryFurnace | cowper | crematorium
  | refineryFuelForEnergyWithinRefinery | pulpRecoveryBoiler | qualifyingResearchDevelopmentOrTesting
  deriving DecidableEq, Repr

/-- Art. 2(3)-(4): the poultry-manure exception includes exactly 5 MW and requires exclusive
use of unprocessed poultry manure on the farm. -/
def Use.withinScope (u : Use) (ratedMW : Rat) : Bool :=
  match u with
  | .ordinary => true
  | .onFarmOnlyUnprocessedPoultryManure => decide (5 < ratedMW)
  | _ => false

/-- Art. 4: an actual common stack and an authority's technical/economic determination that
waste gases could use one are alternative grounds. -/
inductive Stack where
  | common | feasibleInAuthorityJudgment | neither
  deriving DecidableEq, Repr

/-- Arts. 2 and 4: one plant or a proposed aggregate. Supply distinct, otherwise eligible new
constituents of the proposed combination, including any sub-1 MW apparatus to be disregarded.
An ineligible proposed group leaves individual plant assessments available. `Use` is assessed
for the resulting unit, including whether the combination is covered by Chapter III of the IED. -/
inductive Plant where
  | individual (installation : Installation)
  | combination (constituents : List Installation) (stack : Stack)
  deriving Repr

/-- Arts. 2-4: characteristics of the plant actually operating at the assessment date. -/
structure Profile where
  ratedMW : Rat
  existing : Bool
  deriving Repr

/-- Arts. 2-4, recital 14: the single-plant ceiling is strict. An eligible stack combination
of two or more new medium plants may reach or exceed 50 MW. Sub-1 MW units never count.
An individual unit rated at least 50 MW cannot be made a medium unit through aggregation.
Only units already put into operation are considered at the assessment date. -/
def Plant.profile (p : Plant) (use : Use) (asOf : Date) : Option Profile := do
  match p with
  | .individual i =>
    guard (i.commissioning ≤ asOf && 1 ≤ i.ratedMW && i.ratedMW < 50 && use.withinScope i.ratedMW)
    return ⟨i.ratedMW, i.existing⟩
  | .combination members stack =>
    let participating := members.filter fun i => decide (i.commissioning ≤ asOf ∧ 1 ≤ i.ratedMW)
    guard (stack != .neither && 2 ≤ participating.length && participating.all (fun i => !i.existing && i.ratedMW < 50))
    let total := (participating.map Installation.ratedMW).sum
    guard (use.withinScope total)
    return ⟨total, false⟩

/-- Art. 5(1)-(2),(7): when a plant operating under the national implementation must hold
a permit or be registered. A new plant must be authorised from the start. Compliance under
IED Chapter II fulfils the Art. 5 requirements. A pending application alone is insufficient. -/
def Profile.authorisationDue (p : Profile) (asOf : Date) : Bool :=
  !p.existing || decide ((if 5 < p.ratedMW then (⟨2024, 1, 1⟩ : Date) else ⟨2029, 1, 1⟩) ≤ asOf)

/-- Art. 5(1)-(2),(7)-(8): a combined permit/registration counts if it contains the
information required; `permittedOrRegistered` records actual authorisation. -/
def Profile.permitDutyMet (p : Profile) (asOf : Date) (permittedOrRegistered iedChapterIICompliant : Bool) : Bool :=
  !p.authorisationDue asOf || permittedOrRegistered || iedChapterIICompliant

/-- Art. 5(4): register or *start* the permitting procedure within one month after the
required information is provided. The authority must inform the operator of that step. -/
def registerOrStartBy (holidays : List Date) (completeInformation : Date) : Date :=
  Reg1182_71.periodEndDate holidays completeInformation (.months 1)

/-- Art. 6(1),(4): specified outer regions have national limits. SIS/MIS status of other
plants is assessed under Art. 3(13)-(14), independently of physical island location. -/
inductive Location where
  | ordinary | smallOrMicroIsolatedSystem | canariesFrenchOverseasDepartmentsAzoresMadeira
  deriving DecidableEq, Repr

/-- Art. 6(2),(4),(7): beginning of the Annex II obligation for an otherwise covered plant.
Existing SIS/MIS plants have the 2030 start even above 5 MW. -/
def Profile.annexStart (p : Profile) (location : Location) : Date :=
  if !p.existing then ⟨2018, 12, 20⟩
  else if location == .smallOrMicroIsolatedSystem || p.ratedMW ≤ 5 then ⟨2030, 1, 1⟩
  else ⟨2025, 1, 1⟩

/-- Art. 1 and Annex II: CO is monitored, but has no concentration limit under this Annex. -/
inductive Pollutant where
  | so2 | nox | dust | co
  deriving DecidableEq, Repr

/-- Art. 3(15),(18)-(21) and Annex II: specialised fuels represent only the named Annex
categories. Coke-oven and blast-furnace gases below must be low-calorific gases in the iron
and steel industry. Heavy fuel oil is a liquid other than gas oil; the nitrogen percentage
is used only by the pre-2025 SIS/MIS note. -/
inductive Fuel where
  | woodyBiomass | straw | otherSolidBiomass | otherSolid | gasOil
  | otherLiquid | heavyFuelOil (nitrogenPercent : Rat) | naturalGas | biogas
  | lowCalorificCokeOvenGas | lowCalorificBlastFurnaceGas | otherGas
  deriving DecidableEq, Repr

private def Fuel.solid : Fuel → Bool
  | .woodyBiomass | .straw | .otherSolidBiomass | .otherSolid => true
  | _ => false

private def Fuel.liquid : Fuel → Bool
  | .gasOil | .otherLiquid | .heavyFuelOil _ => true
  | _ => false

/-- Art. 3(11): a dual-fuel engine operates in a defined gas or liquid mode. -/
inductive DualMode where
  | gas | liquid
  deriving DecidableEq, Repr

/-- Art. 3(8)-(12), Annex II: operating mode matters for dual-fuel engines. Supply load as
percent of rated load and diesel construction date and speed in rpm where the Annex uses them.
Gas engines are defined by their Otto cycle and spark ignition, diesel engines by the Diesel
cycle and compression ignition. Neither definition is limited to one fuel type. A mixed pilot-fuel
situation spanning the two mode-specific columns requires individual determination. -/
inductive Machine where
  | other | gasEngine | diesel (constructionStarted : Date) (rpm : Nat)
  | dualFuel (mode : DualMode) | gasTurbine (loadPercent : Rat)
  deriving Repr

/-- Art. 6 and Annex II: distinguish a numeric Union limit from a national limit or ceiling,
a table dash, an inapplicable table, and a case requiring further resolution. A national
ceiling is the maximum the authority may set, not the installation's actual permit limit. -/
inductive Limit where
  | outsidePlantScope | beforeEntryIntoForce | beforeAnnexStart | noAnnexValue | nationalLimit | nationalCeiling (mgPerNm3 : Rat)
  | needsIndividualDetermination | concentration (mgPerNm3 : Rat)
  deriving DecidableEq, Repr

private def strict2025 (d : Date) : Bool := decide (d < (⟨2025, 1, 1⟩ : Date))
private def strict2030 (d : Date) : Bool := decide (d < (⟨2030, 1, 1⟩ : Date))

/-- Art. 6(2),(7), Annex II Part 1 Tables 1-2, Part 2 Table 1: non-engine/turbine SO2
cells, including woody biomass, straw, heavy fuel oil and named low-calorific gas footnotes. -/
private def ordinarySO2 (p : Profile) (loc : Location) (d : Date) (exclusivelyWoody : Bool) : Fuel → Limit
  | .woodyBiomass => if exclusivelyWoody then .noAnnexValue else .concentration 200
  | .straw => .concentration (if p.existing then 300 else 200)
  | .otherSolidBiomass => .concentration 200
  | .otherSolid => .concentration (if p.existing && p.ratedMW ≤ 20 then 1100 else 400)
  | .gasOil | .naturalGas => .noAnnexValue
  | .heavyFuelOil _ =>
    if p.existing && 5 < p.ratedMW && p.ratedMW ≤ 20 && strict2030 d then .concentration 850
    else if !p.existing && loc == .smallOrMicroIsolatedSystem && strict2025 d then .concentration 1700
    else .concentration 350
  | .otherLiquid => .concentration (if !p.existing && loc == .smallOrMicroIsolatedSystem && strict2025 d then 1700 else 350)
  | .lowCalorificCokeOvenGas => .concentration 400
  | .lowCalorificBlastFurnaceGas => .concentration 200
  | .biogas => .concentration (if p.existing then (if p.ratedMW ≤ 5 then 200 else 170) else 100)
  | .otherGas => .concentration (if p.existing && p.ratedMW ≤ 5 then 200 else 35)

/-- Art. 6, Annex II Part 1 Tables 1-2, Part 2 Table 1: non-engine/turbine NOx limits. -/
private def ordinaryNOx (p : Profile) (loc : Location) (d : Date) (fuel : Fuel) : Limit :=
  if p.existing then
    .concentration (match fuel with
      | .gasOil => 200 | .naturalGas => if p.ratedMW ≤ 5 then 250 else 200
      | .biogas | .lowCalorificCokeOvenGas | .lowCalorificBlastFurnaceGas | .otherGas => 250
      | _ => 650)
  else match fuel with
    | .gasOil | .biogas | .lowCalorificCokeOvenGas | .lowCalorificBlastFurnaceGas | .otherGas => .concentration 200
    | .naturalGas => .concentration 100
    | .heavyFuelOil nitrogen =>
      if loc == .smallOrMicroIsolatedSystem && strict2025 d && 0.2 ≤ nitrogen && nitrogen ≤ 0.3 then .concentration 450
      else if loc == .smallOrMicroIsolatedSystem && strict2025 d && nitrogen < 0.2 then .concentration 360
      else .concentration 300
    | _ => .concentration (if fuel.solid && p.ratedMW ≤ 5 then 500 else 300)

/-- Art. 6, Annex II Part 1 Tables 1-2, Part 2 Table 1: non-engine/turbine dust limits. -/
private def ordinaryDust (p : Profile) (fuel : Fuel) : Limit :=
  if fuel.solid then .concentration (if p.existing then (if p.ratedMW ≤ 20 then 50 else 30)
    else if p.ratedMW ≤ 5 then 50 else if p.ratedMW ≤ 20 then 30 else 20)
  else if fuel.liquid && fuel != .gasOil then .concentration (if p.existing then (if p.ratedMW ≤ 5 then 50 else 30)
    else if p.ratedMW ≤ 5 then 50 else 20)
  else .noAnnexValue

/-- Art. 6, Annex II Part 1 Table 3 and Part 2 Table 2: engine/turbine SO2 cells. -/
private def rotatingSO2 (p : Profile) (loc : Location) (d : Date) (machine : Machine) : Fuel → Limit
  | .naturalGas | .gasOil => .noAnnexValue
  | .biogas => .concentration (if p.existing then 60 else 40)
  | .lowCalorificCokeOvenGas => .concentration (if p.existing then 130 else 15)
  | .lowCalorificBlastFurnaceGas => .concentration (if p.existing then 65 else 15)
  | .otherGas => .concentration 15
  | .otherLiquid | .heavyFuelOil _ =>
    let earlyDiesel : Bool := match machine with
      | .diesel .. => !p.existing && loc == .smallOrMicroIsolatedSystem && strict2025 d
      | _ => false
    .concentration (if earlyDiesel then 590 else 120)
  | _ => .needsIndividualDetermination

/-- Art. 6, Annex II Part 1 Table 3 and Part 2 Table 2: NOx cells for engines/turbines.
For existing engines, the specific pre-18 May 2006 diesel and dual-fuel liquid-mode rows are
read as exceptions to the ordinary capacity bands. For the pre-2025 SIS/MIS diesel exception,
engines above 1,200 rpm use the speed-specific value. Fuel denotes the actual operating mode.
For new engines, the optional 500-1,500 hour NOx footnote needs a separate authority decision. -/
private def rotatingNOx (p : Profile) (loc : Location) (d : Date) (machine : Machine) (fuel : Fuel) : Limit :=
  let earlyIsland := !p.existing && loc == .smallOrMicroIsolatedSystem && strict2025 d
  let ordinaryLiquidEngineNOx := Limit.concentration (if p.ratedMW ≤ 5 then 250
    else if p.ratedMW ≤ 20 && fuel != .gasOil then 225 else 190)
  let newEngineBaseNOx := Limit.concentration (if fuel == .naturalGas then 95 else 190)
  match machine with
  | .gasTurbine load =>
    if load ≤ 70 then .noAnnexValue
    else if p.existing then .concentration (if fuel == .naturalGas then 150 else 200)
    else if earlyIsland && fuel.liquid && fuel != .gasOil then .concentration 550
    else .concentration (if fuel == .naturalGas then 50 else 75)
  | .dualFuel mode =>
    if p.existing || earlyIsland then .concentration (if mode == .liquid then 1850 else 380)
    else .concentration (if mode == .liquid then 225 else 190)
  | .diesel .. | .gasEngine =>
    if p.existing then
      if !fuel.liquid then .concentration 190
      else if let .diesel construction _ := machine then
        if construction < (⟨2006, 5, 18⟩ : Date) then .concentration 1850 else ordinaryLiquidEngineNOx
      else ordinaryLiquidEngineNOx
    else if let .diesel _ rpm := machine then
      if earlyIsland then .concentration (if rpm > 1200 then 750 else if p.ratedMW ≤ 20 then 1300 else 1850)
      else if fuel.liquid && fuel != .gasOil && p.ratedMW ≤ 20 && rpm ≤ 1200 then .concentration 225
      else newEngineBaseNOx
    else newEngineBaseNOx
  | .other => .needsIndividualDetermination

/-- Art. 6, Annex II Part 1 Table 3 and Part 2 Table 2: engine/turbine dust limits. -/
private def rotatingDust (p : Profile) (loc : Location) (d : Date) (machine : Machine) (fuel : Fuel) : Limit :=
  if !fuel.liquid || fuel == .gasOil then .noAnnexValue
  else if p.existing then .concentration (if p.ratedMW ≤ 20 then 20 else 10)
  else match machine with
    | .diesel .. =>
      if loc == .smallOrMicroIsolatedSystem && strict2025 d then .concentration 75
      else .concentration (if p.ratedMW ≤ 5 then 20 else 10)
    | _ => .concentration (if p.ratedMW ≤ 5 then 20 else 10)

/-- Annex II opening paragraph: reference oxygen in percent. Return none for solid fuels
in engines/turbines, which have no listed fuel column. -/
def referenceOxygen (machine : Machine) (fuel : Fuel) : Option Nat :=
  match machine with
  | .other => some (if fuel.solid then 6 else 3)
  | _ => if fuel.solid then none else some 15

/-- Arts. 6(3),(8): in the existing-plant regime only, two specified emergency uses can
support the national extension to 1,000 average hours. A backup generator as such is not enough. -/
inductive ShortHoursBasis where
  | ordinary | connectedIslandMainSupplyInterrupted | heatInExceptionallyColdWeather
  deriving DecidableEq, Repr

/-- Art. 6(3),(8): lawful maximum where the national exemption was granted. Operation
excludes start-up and shut-down under Art. 3(22). Supply the substantiated annual average
for the prescribed five years (existing) or three years (new), under national arrangements
for incomplete histories. The extension to 1,000 must itself have been granted. -/
def Profile.shortHoursCap (p : Profile) (exceptionalExtensionGranted : Bool) (basis : ShortHoursBasis) : Nat :=
  if p.existing && exceptionalExtensionGranted && basis != .ordinary then 1000 else 500

/-- Arts. 3(22), 6(3),(8): calculate the rolling average from a complete annual history.
`none` leaves incomplete histories to the applicable monitoring/permit arrangements. -/
def Profile.completeHoursAverage (p : Profile) (annualHours : List Rat) : Option Rat := do
  let count := if p.existing then 5 else 3
  guard (annualHours.length == count && annualHours.all (fun h => decide (0 ≤ h)))
  return annualHours.sum / (count : Rat)

/-- Art. 6(3),(5),(6),(8),(11),(12) and Annex II Part 2 Table 2: the governing derogation
actually granted, if any, for the case. National authorisation is never inferred merely from
eligibility. For overlapping concessions the user supplies the basis of the applicable decision.
For district heat use the documented rolling five-year share of useful heat delivered as steam
or hot water to a public district-heating network. The biomass finding includes a conforming
zone and main solid-biomass fuel. Both Art. 6(5) grants presuppose the authority ensures no
significant pollution and a high level of protection of the environment as a whole. -/
inductive Derogation where
  | none
  | shortHours (rollingAverage : Rat) (exceptionalExtensionGranted : Bool) (basis : ShortHoursBasis)
  | districtHeating (fiveYearQualifyingShare : Rat)
  | qualifyingBiomassDust
  | qualifyingNationalGasCompressorNOx
  | temporaryLowSulphurShortage (eligibleAndGrantEffectiveToday : Bool) (grantedCalendarMonths : Rat)
  | temporaryGasInterruption (eligibleAndGrantEffectiveToday : Bool) (grantedDays : Nat)
      (longerPeriodDemonstrablyJustified : Bool)
  | newEngineIntermediateHoursNOx (operatingHours : Rat) (primaryNOxMeasures : Bool)
  deriving Repr

/-- Art. 6(3),(5),(6),(8),(11),(12): overrides of the Annex II limit in the stated cases.
The shortage option is only for a serious interruption to normal low-sulphur supply. The
gas option requires exclusive normal gas use, sudden interruption, exceptional replacement
and resulting need for secondary abatement; ten days is the normal maximum, a longer period
requires justification demonstrated to the authority. Those findings and live grant dates
are inputs. For the special 500-1,500-hour new-engine NOx footnote, primary measures and the
specified footnote limits also apply; this model refers that granted decision for assessment. -/
private def derogatedLimit (p : Profile) (d : Date) (machine : Machine) (pollutant : Pollutant)
    (anySolidFuel : Bool) (grant : Derogation) : Option Limit :=
  match grant with
  | .none => none
  | .shortHours hours extended basis =>
    if 0 ≤ hours && hours ≤ (p.shortHoursCap extended basis : Rat) then
      some (if pollutant == .dust && anySolidFuel then .concentration (if p.existing then 200 else 100)
        else .noAnnexValue)
    else none
  | .districtHeating share =>
    if p.existing && 5 < p.ratedMW && strict2030 d && 0.5 ≤ share && share ≤ 1 then
      some (match pollutant with | .so2 => .nationalCeiling 1100 | .dust => .nationalCeiling 150 | _ => .nationalLimit)
    else none
  | .qualifyingBiomassDust =>
    if strict2030 d && pollutant == .dust then some (.nationalCeiling 150) else none
  | .qualifyingNationalGasCompressorNOx =>
    if p.existing && 5 < p.ratedMW && strict2030 d && pollutant == .nox then
      match machine with | .other => none | _ => some .noAnnexValue
    else none
  | .temporaryLowSulphurShortage effective months =>
    if effective && 0 < months && months ≤ 6 && pollutant == .so2 then some .noAnnexValue else none
  | .temporaryGasInterruption effective days justified =>
    if effective && 0 < days && (days ≤ 10 || justified) then some .noAnnexValue else none
  | .newEngineIntermediateHoursNOx hours primary =>
    if !p.existing && pollutant == .nox && primary && 500 ≤ hours && hours ≤ 1500 then
      match machine with | .gasEngine | .diesel .. | .dualFuel _ => some .needsIndividualDetermination | _ => none
    else none

/-- Art. 3(9)-(12), Annex II engine/turbine tables: the ordinary engine definitions describe
the ignition and cycle. Only the dual-fuel mode restricts the liquid/gaseous table columns. -/
private def Machine.hasFuelColumn (machine : Machine) (fuel : Fuel) : Bool :=
  match machine with
  | .other => true
  | .dualFuel .liquid => fuel.liquid
  | .dualFuel .gas => !fuel.solid && !fuel.liquid
  | _ => !fuel.solid

/-- Art. 6 and Annex II: ordinary table cell for one fuel in the indicated machine and mode. -/
private def tableCell (p : Profile) (loc : Location) (d : Date) (machine : Machine)
    (pollutant : Pollutant) (exclusivelyWoody : Bool) (fuel : Fuel) : Limit :=
  match machine with
  | .other => match pollutant with
    | .so2 => ordinarySO2 p loc d exclusivelyWoody fuel | .nox => ordinaryNOx p loc d fuel
    | .dust => ordinaryDust p fuel | .co => .noAnnexValue
  | _ => match pollutant with
    | .so2 => rotatingSO2 p loc d machine fuel | .nox => rotatingNOx p loc d machine fuel
    | .dust => rotatingDust p loc d machine fuel | .co => .noAnnexValue

/-- Art. 6(13): thermal-input-weighted limit when fuels are used simultaneously. All active
fuels are taken into account. A dash for every fuel leaves no Annex value. Where some cells
are blank and some numeric, Art. 6(13) supplies no express numeric contribution for the dash;
the function leaves its treatment to the applicable permit/national interpretation rather than
silently dropping the fuel from the denominator. The single-fuel case uses the same path. -/
private def weightedCells (inputs : List (Limit × Rat)) : Limit :=
  if inputs.all (fun i => i.1 == .noAnnexValue) then .noAnnexValue else Id.run do
    let mut total : Rat := 0
    let mut weighted : Rat := 0
    for (cell, heat) in inputs do
      match cell with
      | .concentration value => total := total + heat; weighted := weighted + heat * value
      | _ => return .needsIndividualDetermination
    return .concentration (weighted / total)

/-- Art. 6 and Annex II: plant-level assessment for a single fuel or a simultaneous mix.
`feeds` gives the thermal inputs delivered by the fuels, on a common basis. Fractions stay
exact. `exclusivelyWoody` is a finding about the plant's exclusive fuel use, not merely its
fuel during a single test. National limits in the four outer-region categories and any stricter
permit conditions remain with the competent authority. `noAnnexValue` never waives CO monitoring. -/
def Plant.emissionLimit (plant : Plant) (use : Use) (loc : Location) (asOf : Date) (machine : Machine)
    (pollutant : Pollutant) (feeds : List (Fuel × Rat)) (exclusivelyWoody : Bool := false)
    (grant : Derogation := .none) : Limit := Id.run do
  if asOf < entryIntoForce then return .beforeEntryIntoForce
  let some profile := plant.profile use asOf | return .outsidePlantScope
  if pollutant == .co then return .noAnnexValue
  if loc == .canariesFrenchOverseasDepartmentsAzoresMadeira then return .nationalLimit
  if asOf < profile.annexStart loc then return .beforeAnnexStart
  if feeds.any (fun (f, _) => match f with
      | .heavyFuelOil n => decide (n < 0 ∨ 100 < n) | _ => false) then return .needsIndividualDetermination
  let active := feeds.filter (fun i => decide (0 < i.2))
  if active.isEmpty || feeds.any (fun i => decide (i.2 < 0)) then return .needsIndividualDetermination
  if !active.all (fun i => machine.hasFuelColumn i.1) then return .needsIndividualDetermination
  let anySolid := active.any fun i => i.1.solid
  if let some result := derogatedLimit profile asOf machine pollutant anySolid grant then return result
  let onlyWood := exclusivelyWoody && active.all (fun i => i.1 == .woodyBiomass)
  return weightedCells (active.map (fun (f, q) => (tableCell profile loc asOf machine pollutant onlyWood f, q)))

/-- Art. 6(11)-(12): the Member State must inform the Commission within one month after a
low-sulphur shortage or gas-supply derogation is granted. -/
def supplyDerogationNotificationBy (holidays : List Date) (grantDate : Date) : Date :=
  Reg1182_71.periodEndDate holidays grantDate (.months 1)

/-- Art. 7(1) and Annex III Part 1 points 1-2: default calendar frequency, or the optional
hours-based schedule for plants subject to an Art. 6(3) or (8) exemption. Both limits in the
hours route apply: measure at the hour limit or once in five years, whichever comes first. -/
inductive MonitoringInterval where
  | calendarYears (maxYears : Nat)
  | operatingHoursAndCalendar (maxHours maxYears : Nat)
  deriving DecidableEq, Repr

/-- Art. 7(1), Annex III Part 1: the optional hours route requires an effective short-hours
exemption and national use of the alternative. Otherwise the calendar route applies. -/
def Profile.monitoringInterval (p : Profile) (grant : Derogation) (hourScheduleApplied : Bool) : MonitoringInterval :=
  let smaller := decide (p.ratedMW ≤ 20)
  let regular := MonitoringInterval.calendarYears (if smaller then 3 else 1)
  match grant with
  | .shortHours hours extended basis =>
    let cap := p.shortHoursCap extended basis
    if hourScheduleApplied && 0 ≤ hours && hours ≤ (cap : Rat) then
      .operatingHoursAndCalendar (if smaller then 3 * cap else cap) 5
    else regular
  | _ => regular

/-- Art. 7(1), Annex III Part 1 point 3: CO measurements are required for every in-scope
plant; for SO2, NOx and dust use the existence of the applicable directive limit for that
plant. A transient load, a table dash or a national ceiling alone does not establish this fact. -/
def requiredMeasurement (pollutant : Pollutant) (directiveLaysDownLimitForPlant : Bool) : Bool :=
  pollutant == .co || directiveLaysDownLimitForPlant

/-- Art. 7(1), Annex III Part 1 point 4: four months after the later of actual authorisation
(grant of permit/registration) and start of operation, using the competent authority's holidays. -/
def firstMeasurementsBy (holidays : List Date) (authorised operation : Date) : Date :=
  Reg1182_71.periodEndDate holidays (if authorised ≤ operation then operation else authorised) (.months 4)

/-- Art. 7(2), Annex III Part 1 point 7: measure at stable, representative even load outside
start-up/shut-down. For multiple fuels choose a fuel or fuel mix likely to maximise emissions. -/
def periodicConditions (stableRepresentativeEvenLoad startingOrStopping multipleFuels worstLikelyFuelOrMix : Bool) : Bool :=
  stableRepresentativeEvenLoad && !startingOrStopping && (!multipleFuels || worstLikelyFuelOrMix)

/-- Arts. 7(3), 8(1), Annex III Part 2 point 1: every valid result in the assessed periodic
series must be at or below the applicable limit. No evidence is not a pass. Inputs are
normalised, admissible results; continuous monitoring uses the IED method instead. -/
def periodicResultsMeetLimit (limit : Rat) (validMeasurements : List Rat) : Option Bool := do
  guard (!validMeasurements.isEmpty && 0 ≤ limit && validMeasurements.all (fun n => decide (0 ≤ n)))
  return validMeasurements.all (fun n => decide (n ≤ limit))

/-- Art. 7(1), Annex III Part 1 point 5: only SO2 can use this alternative determination,
and the procedure must have been verified and approved by the competent authority. -/
def alternativeDeterminationAvailable (pollutant : Pollutant) (verified approved : Bool) : Bool :=
  pollutant == .so2 && verified && approved

/-- Art. 7(1), Annex III Part 1 point 6: when an automated measuring system is used for
continuous monitoring, check it against parallel reference measurements at least once each
year and inform the competent authority of the results. Supply checks for the year assessed. -/
def automatedSystemControlMet (continuous parallelReferenceCheckThisYear authorityInformed : Bool) : Bool :=
  !continuous || (parallelReferenceCheckThisYear && authorityInformed)

/-- Art. 7(3), Annex III Part 2 point 3: exclude start-up, shut-down, and measurements from
periods of a granted Art. 6(11) or (12) derogation when calculating average emission values. -/
def includeInAverages (startingOrStopping duringSupplyDerogation : Bool) : Bool :=
  !startingOrStopping && !duringSupplyDerogation

/-- Arts. 7-8, Annex III Part 2 point 2, by reference to [Directive 2010/75/EU, Annex V,
Part 4 point 1 and Part 3 points 9-10](https://eur-lex.europa.eu/eli/dir/2010/75/2024-08-04/eng).
Inputs are validated results from eligible operating hours in one calendar year. Use the actual
hourly values, so the 95% test has no rounding error. The special daily ceiling is for the
specified coal-boiler case. The boolean denotes the complete finding under point 1(c).
Measurement validation, including deduction of the appropriate confidence interval, occurs
before this test and is not repeated here. An empty series has no assessment. -/
def continuousResultsMeetLimit (limit : Rat) (qualifiesCoalBoilerDailyException : Bool)
    (monthly daily hourly : List Rat) : Option Bool := do
  guard (0 ≤ limit && !monthly.isEmpty && !daily.isEmpty && !hourly.isEmpty)
  let dailyFactor : Rat := if qualifiesCoalBoilerDailyException then 1.5 else 1.1
  let withinDouble := hourly.countP (fun n => decide (n ≤ 2 * limit))
  return monthly.all (fun n => decide (n ≤ limit)) && daily.all (fun n => decide (n ≤ dailyFactor * limit)) &&
    decide (95 * hourly.length ≤ 100 * withinDouble)

/-- Arts. 7(7) and 8(3): the authority requires prompt restoration; significant local air
quality degradation due to the noncompliance also requires suspension until compliance is restored. -/
inductive ComplianceAction where
  | ordinaryOperation | restoreWithoutUndueDelay | suspendUntilRestored
  deriving DecidableEq, Repr

/-- Art. 8(3): duty of the Member State and competent authority after a breach. -/
def complianceAction (noncompliance significantResultingLocalDegradation : Bool) : ComplianceAction :=
  if !noncompliance then .ordinaryOperation
  else if significantResultingLocalDegradation then .suspendUntilRestored else .restoreWithoutUndueDelay

/-- Art. 9: planned changes affecting applicable emission limits trigger notice by the
operator without undue delay and an appropriate update to the permit/registration. -/
def changeNoticeAndUpdate (planned affectsApplicableLimits : Bool) : Bool := planned && affectsApplicableLimits

/-- Arts. 2(1)-(2): a single 50 MW plant is not a medium plant, independently of its use;
only a qualifying combination can cross this ceiling under this Directive. -/
theorem single_at_or_above_ceiling (i : Installation) (u : Use) (d : Date) (h : 50 ≤ i.ratedMW) :
    (Plant.individual i).profile u d = none := by
  simp [Plant.profile, guard, Rat.not_lt.mpr h]

/-- Art. 3(6): commissioning on the boundary day distinguishes a grant the day before the
permit cut-off from a grant on the cut-off itself. -/
theorem commissioning_boundary (mw : Rat) :
    (Installation.mk mw ⟨2018, 12, 20⟩ (some ⟨2017, 12, 18⟩)).existing = true ∧
    (Installation.mk mw ⟨2018, 12, 20⟩ (some ⟨2017, 12, 19⟩)).existing = false := by
  change (Installation.mk 1 ⟨2018, 12, 20⟩ (some ⟨2017, 12, 18⟩)).existing = true ∧
    (Installation.mk 1 ⟨2018, 12, 20⟩ (some ⟨2017, 12, 19⟩)).existing = false
  clear mw
  decide +kernel

/-- Art. 6(3),(8): no new plant can use the 1,000-hour exception reserved to existing ones. -/
theorem new_short_hours_cap (mw : Rat) (grant : Bool) (basis : ShortHoursBasis) :
    (Profile.mk mw false).shortHoursCap grant basis = 500 := by simp [Profile.shortHoursCap]

/-- Art. 7(1), Annex III Part 1 point 3: even absent an ELV for CO, its monitoring remains mandatory. -/
theorem co_still_monitored (hasLimit : Bool) : requiredMeasurement .co hasLimit = true := by
  simp [requiredMeasurement]

/-- Art. 19 of 32015L2193: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art19Addressees : List String := ["Member States"]

end EuLaw.Environment.MediumCombustion

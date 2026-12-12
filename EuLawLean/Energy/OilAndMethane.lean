import EuLawLean.Time.Calendar

/-!
# Oil stocks (2009/119/EC), petrol vapour recovery Stage I (94/63/EC) and Stage II
# (2009/126/EC), methane emissions in the energy sector (Regulation (EU) 2024/1787)

Law as it stands on 10 December 2026, checked against CELLAR:

* Council Directive 2009/119/EC of 14 September 2009 imposing an obligation on Member States to
  maintain minimum stocks of crude oil and/or petroleum products (OJ L 265, 9.10.2009, p. 9),
  consolidated version 02009L0119-20200101: amended by Commission Implementing Directive (EU)
  2018/1581 (OJ L 263, 22.10.2018, p. 57; new Annex I and Annex III point (a), reference year
  rule of Art. 3(3), product categories by reference to Regulation (EC) No 1099/2008) and by
  Regulation (EU) 2018/1999 (Governance; Art. 6(2) summary register date moved to 15 March).
  In force. Pending: proposal COM(2026) 1160 of 2 December 2026 (procedure 2026/0373(COD)) for
  a Regulation on the security of supply of liquid fuels repealing 2009/119; it would restrict
  emergency stocks to crude oil, gasoline, kerosene-type jet fuel, gas oil/diesel and fuel oil,
  with at least one third as products. Described only, not modelled.
* Directive 94/63/EC of 20 December 1994 on the control of VOC emissions resulting from the
  storage of petrol and its distribution from terminals to service stations ("Stage I")
  (OJ L 365, 31.12.1994, p. 24), consolidated version 01994L0063-20190726 (amended by
  Regulations 1882/2003, 1137/2008 and 2019/1243 (delegated acts) and Decision (EU) 2018/853
  (information duties)). In force; the phase-in timetable of Arts. 3 to 6 ended on
  31 December 2004 and the UK derogation of Annex II is spent, the technical requirements remain.
* Directive 2009/126/EC of 21 October 2009 on Stage II petrol vapour recovery during refuelling
  of motor vehicles at service stations (OJ L 285, 31.10.2009, p. 36), consolidated version
  02009L0126-20190726 (amended by Commission Directive 2014/99/EU, EN 16321-1 and -2:2013, and
  Regulation (EU) 2019/1243). In force; the 31 December 2018 retrofit date of Art. 3(3) has passed.
* Regulation (EU) 2024/1787 of 13 June 2024 on the reduction of methane emissions in the energy
  sector (OJ L, 2024/1787, 15.7.2024), never amended (only consolidated version
  02024R1787-20240715). In force from 4 August 2024 (Art. 38: 20th day after publication).
  Pending: proposal COM(2026) 569 of October 2026 (2026/0325(COD)) postponing the importer and
  intensity obligations. A provisional agreement was reached on 19 November 2026, endorsed by
  Coreper on 20 November and adopted by Parliament at first reading on 26 November 2026
  (Council document ST 16550/26); on 10 December 2026 it awaited Council approval and
  publication, so the original dates below still apply. The agreed dates are given in
  `Methane.agreedPostponement` for comparison only.

Units: quantities of oil in tonnes, crude oil equivalents (COE) in kilograms so that the factors
1,065 and 1,2 and the 4 % and 10 % reductions are exact; percentages in per mille or basis points
where stated; concentrations in g/Nm3 or ppm; throughputs in tonnes or m3 per year.
-/

namespace EuLaw.Energy.OilAndMethane

open EuLaw.Time

/-! ## Part 1: Directive 2009/119/EC, emergency oil stocks -/

namespace OilStocks

/-- Choice of naphtha deduction in Annex I point (1) (as replaced by 2018/1581): a flat 4 %,
the national average naphtha yield (in per mille), or the net actual naphtha consumption
(in tonnes). (The 10 % figure of Annex III is a different, general reduction of stock levels.) -/
inductive NaphthaDeduction where
  | flatFourPercent
  | averageYield (perMille : Nat)
  | actualConsumption (tonnes : Nat)
  deriving DecidableEq, Repr

/-- Annual net import data for the reference year (Annex I). `crudeFeedstock` is the net import
of crude oil, NGL, refinery feedstocks and other hydrocarbons, adjusted for stock changes;
`otherProducts` the net import of all other petroleum products except naphtha, adjusted for
stock changes. International marine bunkers are excluded upstream. -/
structure ImportData where
  crudeFeedstock : Nat
  otherProducts : Nat
  deriving Repr

/-- Annex I: crude oil equivalent of net imports, in kg: crude part after the naphtha deduction,
plus other products multiplied by 1,065. -/
def importsCOE (d : ImportData) (n : NaphthaDeduction) : Nat :=
  let crude := match n with
    | .flatFourPercent => d.crudeFeedstock * 960
    | .averageYield y => d.crudeFeedstock * (1000 - y)
    | .actualConsumption t => d.crudeFeedstock * 1000 - t * 1000
  crude + d.otherProducts * 1065

/-- Annex II: crude oil equivalent of inland consumption, in kg: observed gross inland
deliveries (tonnes, bunkers excluded) of motor gasoline, aviation gasoline, gasoline-type jet
fuel, kerosene-type jet fuel, other kerosene, gas/diesel oil and fuel oil, multiplied by 1,2. -/
def consumptionCOE (deliveries : Nat) : Nat := deliveries * 1200

/-- Art. 3(2) and (3) (as amended by 2018/1581), applied to stock levels by Art. 4(2): the
reference year for a given date. From
1 January to 30 June the data of the last year but one are used, otherwise the previous year. -/
def referenceYear (d : Date) : Nat :=
  if d.month ≤ 6 then d.year - 2 else d.year - 1

/-- Ceiling division, used where the Directive sets a floor ("at the very least"). -/
def ceilDiv (a b : Nat) : Nat := (a + b - 1) / b

/-- Art. 3(1): the stockholding obligation in kg COE: 90 days of average daily net imports or
61 days of average daily inland consumption, whichever is greater. `days` is the number of days
of the reference year (365 or 366). Rounded up. -/
def obligation (imports consumption days : Nat) : Nat :=
  ceilDiv (max (90 * imports) (61 * consumption)) days

/-- Which basis governs the obligation (Annex IV requires the summary to say why). -/
inductive Basis where
  | netImports
  | consumption
  deriving DecidableEq, Repr

/-- The governing basis: net imports when 90 days of imports are at least 61 days of
consumption. -/
def basis (imports consumption : Nat) : Basis :=
  if 61 * consumption ≤ 90 * imports then .netImports else .consumption

/-- Annex III: where a quantity is held. -/
inductive Location where
  | refineryTank | bulkTerminal | pipelineTankage | barge | intercoastalTanker
  | tankerInPort | inlandShipBunker | tankBottom | workingStock | largeConsumer
  | pipeline | railTankCar | seagoingBunker | serviceStation | otherConsumer
  | tankerAtSea | military | notYetProduced
  deriving DecidableEq, Repr

/-- Annex III: quantities that may be counted in emergency stocks. -/
def countable : Location → Bool
  | .refineryTank | .bulkTerminal | .pipelineTankage | .barge | .intercoastalTanker
  | .tankerInPort | .inlandShipBunker | .tankBottom | .workingStock | .largeConsumer => true
  | _ => false

/-- Annex III: when specific stocks are calculated separately, only refinery tanks, pipeline
tankage and bulk terminals count. -/
def countableSpecific : Location → Bool
  | .refineryTank | .bulkTerminal | .pipelineTankage => true
  | _ => false

/-- Annex III: the two methods for products other than crude oil. Method (a): all products,
factor 1,065. Method (b): the seven main fuels only, factor 1,2. The method is fixed for the
whole calendar year. -/
inductive Method where
  | allProducts
  | mainFuels
  deriving DecidableEq, Repr

/-- Factor of a method, in thousandths. -/
def Method.factor : Method → Nat
  | .allProducts => 1065
  | .mainFuels => 1200

/-- Stocks held, in tonnes, already restricted to countable locations; naphtha and bunker stocks
are excluded. `allProducts` and `mainFuels` are the totals relevant to methods (a) and (b). -/
structure Holdings where
  crude : Nat
  allProducts : Nat
  mainFuels : Nat
  deriving Repr

/-- Gross COE of the holdings in kg before the 10 % reduction: crude reduced by 4 % (average
naphtha yield), products multiplied by the method factor. -/
def grossCOE (h : Holdings) (m : Method) : Nat :=
  h.crude * 960 + (match m with
    | .allProducts => h.allProducts
    | .mainFuels => h.mainFuels) * m.factor

/-- Art. 4(1) and Annex III: emergency stock level in kg COE, after the 10 % reduction (rounded
down). -/
def emergencyLevel (h : Holdings) (m : Method) : Nat := grossCOE h m * 9 / 10

/-- Annex III last paragraph: no 10 % reduction when specific stocks are considered separately. -/
def specificLevel (h : Holdings) (m : Method) : Nat := grossCOE h m

/-- Days of cover: level divided by the average daily base (rounded down). -/
def daysOfCover (level base days : Nat) : Nat :=
  if base = 0 then 0 else level * days / base

/-- Art. 3(1) compliance: the level reaches the obligation. -/
def compliant (level imports consumption days : Nat) : Bool :=
  obligation imports consumption days ≤ level

/-! ### Specific stocks (Art. 9) -/

/-- The fourteen categories of Art. 9(2). -/
inductive Category where
  | ethane | lpg | motorGasoline | aviationGasoline | gasolineJetFuel | keroseneJetFuel
  | otherKerosene | gasDieselOil | fuelOil | whiteSpirit | lubricants | bitumen
  | paraffinWaxes | petroleumCoke
  deriving DecidableEq, Repr

/-- Art. 9(3): the categories chosen must account for at least 75 % of inland consumption
(both in COE). -/
def categoriesCoverEnough (chosenConsumption inlandConsumption : Nat) : Bool :=
  4 * chosenConsumption ≥ 3 * inlandConsumption

/-- Art. 9(4): a commitment notified for at least one year (in months). -/
def validCommitmentLength (months : Nat) : Bool := 12 ≤ months

/-- Art. 9(5): a Member State that has not committed to at least 30 days of specific stocks for
the whole calendar year must hold at least one third of its obligation as products of the
Art. 9(2) categories meeting Art. 9(3). -/
def productShareOk (specificDaysAllYear productStocks obligationAmount : Nat) : Bool :=
  30 ≤ specificDaysAllYear || 3 * productStocks ≥ obligationAmount

/-! ### Delegations (Arts. 7 and 8) -/

/-- Art. 8(2): the minimum share (per cent) of its obligation an economic operator must be able
to delegate: 10 %, raised to 30 % by 31 December 2017. -/
def minDelegableShare (d : Date) : Nat :=
  if d < (⟨2017, 12, 31⟩ : Date) then 10 else 30

/-- Art. 8(2): a national restriction is lawful if a CSE guarantees delegation of at least the
minimum share. -/
def restrictionLawful (d : Date) (guaranteedPercent : Nat) : Bool :=
  minDelegableShare d ≤ guaranteedPercent

/-- Art. 8(4): when an operator was informed `informedDaysBefore` days before the obligation
period, a delegation made `delegatedDaysBefore` days before the period is in time: by 170 days
before when the operator was informed at least 200 days before, otherwise at any time. -/
def delegationInTime (informedDaysBefore delegatedDaysBefore : Nat) : Bool :=
  informedDaysBefore < 200 || 170 ≤ delegatedDaysBefore

/-- Art. 7(1): at most one CSE per Member State. -/
def csesLawful (count : Nat) : Bool := count ≤ 1

/-- Art. 7(4)(b): CSE service conditions published at least 7 months in advance. -/
def cseConditionsInTime (published periodStart : Date) : Bool :=
  published.addMonths 7 ≤ periodStart

/-! ### Reporting time limits -/

/-- Last day of a month. -/
def monthEnd (y m : Nat) : Date := ⟨y, m, daysInMonth y m⟩

/-- Art. 12(1) and Annex IV: monthly summary of Art. 3 stocks due within 55 days of the end of the
month. -/
def annexIVDeadline (y m : Nat) : Date := (monthEnd y m).addDays 55

/-- Art. 13(3): summaries of specific stocks during the following calendar month (last day). -/
def specificStocksDeadline (y m : Nat) : Date :=
  if m = 12 then monthEnd (y + 1) 1 else monthEnd y (m + 1)

/-- Art. 6(2) (as amended by 2018/1999): summary copy of the register by 15 March. -/
def registerSummaryDeadline (y : Nat) : Date := ⟨y, 3, 15⟩

/-- Art. 9(5) second subparagraph: the availability report of a Member State with fewer than
30 days of specific stocks, by the end of the first month of the year concerned. -/
def availabilityReportDeadline (y : Nat) : Date := ⟨y, 1, 31⟩

/-- Art. 6(3) and 10(1): full copy of a register within 15 days of a request; requests up to
5 years after the data date; for Art. 6 not for data before 1 January 2013. -/
def registerRequestValid (dataDate requestDate : Date) : Bool :=
  (⟨2013, 1, 1⟩ : Date) ≤ dataDate && requestDate ≤ dataDate.addMonths 60

/-- Art. 20(4): a Coordination Group consultation requested by a Member State is held within
4 days unless the Member State agrees otherwise. -/
def consultationInTime (request held : Date) (agreedLonger : Bool) : Bool :=
  agreedLonger || held ≤ request.addDays 4

/-! ### Theorems -/

/-- Art. 3(1): the obligation covers at least 90 days of net imports. -/
theorem obligation_ge_imports (i c days : Nat) (h : 0 < days) :
    90 * i ≤ obligation i c days * days := by
  unfold obligation ceilDiv
  have h1 : 90 * i ≤ max (90 * i) (61 * c) := Nat.le_max_left _ _
  have h2 := Nat.div_add_mod (max (90 * i) (61 * c) + days - 1) days
  have h3 := Nat.mod_lt (max (90 * i) (61 * c) + days - 1) h
  have h4 : (max (90 * i) (61 * c) + days - 1) / days * days
      = days * ((max (90 * i) (61 * c) + days - 1) / days) := Nat.mul_comm _ _
  omega

/-- Art. 3(1): the obligation covers at least 61 days of inland consumption. -/
theorem obligation_ge_consumption (i c days : Nat) (h : 0 < days) :
    61 * c ≤ obligation i c days * days := by
  unfold obligation ceilDiv
  have h1 : 61 * c ≤ max (90 * i) (61 * c) := Nat.le_max_right _ _
  have h2 := Nat.div_add_mod (max (90 * i) (61 * c) + days - 1) days
  have h3 := Nat.mod_lt (max (90 * i) (61 * c) + days - 1) h
  have h4 : (max (90 * i) (61 * c) + days - 1) / days * days
      = days * ((max (90 * i) (61 * c) + days - 1) / days) := Nat.mul_comm _ _
  omega

/-- More net imports never lower the obligation. -/
theorem obligation_mono_imports {i₁ i₂ : Nat} (c days : Nat) (h : i₁ ≤ i₂) :
    obligation i₁ c days ≤ obligation i₂ c days := by
  unfold obligation ceilDiv
  apply Nat.div_le_div_right
  have : max (90 * i₁) (61 * c) ≤ max (90 * i₂) (61 * c) := by
    simp only [Nat.max_def]; split <;> split <;> omega
  omega

/-- More consumption never lowers the obligation. -/
theorem obligation_mono_consumption (i : Nat) {c₁ c₂ : Nat} (days : Nat) (h : c₁ ≤ c₂) :
    obligation i c₁ days ≤ obligation i c₂ days := by
  unfold obligation ceilDiv
  apply Nat.div_le_div_right
  have : max (90 * i) (61 * c₁) ≤ max (90 * i) (61 * c₂) := by
    simp only [Nat.max_def]; split <;> split <;> omega
  omega

/-- Art. 3(3): in the first half-year the reference year lags two years, otherwise one. -/
theorem referenceYear_lag (d : Date) (hy : 2 ≤ d.year) :
    (d.month ≤ 6 → referenceYear d + 2 = d.year) ∧
    (6 < d.month → referenceYear d + 1 = d.year) := by
  unfold referenceYear
  constructor
  · intro h; simp [h]; omega
  · intro h; simp [show ¬ d.month ≤ 6 by omega]; omega

/-- Annex III: the 10 % reduction never raises the level: emergency level is at most the
gross COE, which is also the specific-stock level. -/
theorem emergency_le_specific (h : Holdings) (m : Method) :
    emergencyLevel h m ≤ specificLevel h m := by
  unfold emergencyLevel specificLevel; omega

/-- Annex III: the emergency level is 90 % of the gross figure, up to rounding. -/
theorem emergency_ge_ninety (h : Holdings) (m : Method) :
    9 * grossCOE h m ≤ 10 * emergencyLevel h m + 9 := by
  unfold emergencyLevel; omega

/-- Annex III: a location countable for specific stocks is countable for emergency stocks. -/
theorem countableSpecific_countable (l : Location) (h : countableSpecific l = true) :
    countable l = true := by
  cases l <;> simp_all [countableSpecific, countable]

/-- Annex III: stocks at service stations, at sea or military stocks never count. -/
theorem never_counted :
    countable .serviceStation = false ∧ countable .tankerAtSea = false ∧
    countable .military = false ∧ countable .pipeline = false := by decide

/-- Annex I: the flat 4 % naphtha deduction equals an average yield of 40 per mille. -/
theorem flat_eq_yield40 (d : ImportData) :
    importsCOE d .flatFourPercent = importsCOE d (.averageYield 40) := rfl

/-- Annex I: one tonne of products counts 1,065 tonnes of crude, one tonne of crude after the
flat deduction 0,96 tonnes, so imports of products weigh more than the same tonnage of crude. -/
theorem products_weigh_more (t : Nat) :
    importsCOE ⟨t, 0⟩ .flatFourPercent ≤ importsCOE ⟨0, t⟩ .flatFourPercent := by
  simp only [importsCOE]; omega

/-- Art. 8(2): from 31 December 2017 a restriction must leave at least 30 % delegable. -/
theorem thirty_percent_from_2018 (d : Date) (h : (⟨2017, 12, 31⟩ : Date) ≤ d) :
    minDelegableShare d = 30 := by
  unfold minDelegableShare
  have : ¬ d < (⟨2017, 12, 31⟩ : Date) := fun hlt => absurd h (Nat.not_le.mpr hlt)
  simp [this]

/-- Art. 8(4): an operator informed late may always delegate. -/
theorem late_information_frees_delegation (i x : Nat) (h : i < 200) :
    delegationInTime i x = true := by
  unfold delegationInTime; simp [h]

/-- Art. 9(5): a full-year commitment of 30 days of specific stocks dispenses with the
one-third product rule. -/
theorem thirty_days_dispense (s p o : Nat) (h : 30 ≤ s) : productShareOk s p o = true := by
  unfold productShareOk; simp [h]

end OilStocks

/-! ## Part 2: Directive 94/63/EC (Stage I) -/

namespace StageI

/-- "The date referred to in Article 10": 31 December 1995. -/
def baseDate : Date := ⟨1995, 12, 31⟩

/-- The date `k` years after the Art. 10 date. -/
def yearsAfter (k : Nat) : Date := ⟨1995 + k, 12, 31⟩

/-- Art. 3(2): date from which Annex I applies to storage installations at a terminal with the
given throughput (tonnes per year); `isNew` for installations not in operation or licensed
before 31 December 1995 (Art. 2(g) and (h)). -/
def storageApplies (isNew : Bool) (throughput : Nat) : Date :=
  if isNew then baseDate
  else if 50000 < throughput then yearsAfter 3
  else if 25000 < throughput then yearsAfter 6
  else yearsAfter 9

/-- Mode of loading at a terminal. -/
inductive Loading where
  | roadOrRail
  | vessel
  deriving DecidableEq, Repr

/-- Art. 4(4): terminals outside Arts. 4(1) and 4(3): existing terminals under 10 000 t/year,
new terminals under 5 000 t/year on small remote islands. -/
def loadingDerogation (isNew smallRemoteIsland : Bool) (throughput : Nat) : Bool :=
  (!isNew && throughput < 10000) || (isNew && smallRemoteIsland && throughput < 5000)

/-- Art. 4(2): date from which Annex II applies to a terminal, `none` when derogated. Spain may
add one year to point (b) (Art. 4(5)). Existing vessel-loading terminals at or under
150 000 t/year are outside the timetable: points (c) and (d) cover road and rail only. -/
def loadingApplies (isNew smallRemoteIsland spain : Bool) (mode : Loading) (throughput : Nat) :
    Option Date :=
  if loadingDerogation isNew smallRemoteIsland throughput then none
  else if isNew then some baseDate
  else if 150000 < throughput then some (yearsAfter (if spain then 4 else 3))
  else match mode with
    | .vessel => none
    | .roadOrRail => some (if 25000 < throughput then yearsAfter 6 else yearsAfter 9)

/-- Art. 6(2) to (6): date from which Annex III applies to a service station, `none` when
outside the Directive (under 100 m3/year, Art. 6(3)) or derogated under Art. 6(4) (under
500 m3/year in an area where emissions are unlikely to matter). Spain and Portugal may add one
year to point (b); the Netherlands may shift the timetable by up to two years within the
nine-year limit (modelled by `nlShift`, capped). -/
def stationApplies (isNew underLiving lowImpactArea spainPortugal : Bool) (nlShift : Nat)
    (throughput : Nat) : Option Date :=
  if throughput < 100 then none
  else if throughput < 500 && lowImpactArea then none
  else if isNew then some baseDate
  else
    let k := if 1000 < throughput || underLiving then (if spainPortugal then 4 else 3)
      else if 500 < throughput then 6 else 9
    some (yearsAfter (min 9 (k + min 2 nlShift)))

/-- Target reference values in hundred-thousandths (0,01 % = 10, 0,005 % = 5) of throughput,
w/w: storage at terminals (Art. 3(1)), loading at terminals (Art. 4(1)), service stations
(Art. 6(1)). These are guidelines, not limit values (Art. 2(l)). -/
def targetStorage : Nat := 10
def targetLoading : Nat := 5
def targetStation : Nat := 10

/-- Annex II point 2: one-hour mean concentration limit at the vapour recovery unit, g/Nm3. -/
def vruLimit : Nat := 35

/-- Annex II point 2: measurement campaign acceptable: at least 7 hours, at least 4 readings an
hour when discontinuous, error at most 10 %, detection limit at most 3 g/Nm3. -/
def measurementValid (hours : Nat) (continuous : Bool) (readingsPerHour errorPercent
    detectionLimit : Nat) : Bool :=
  7 ≤ hours && (continuous || 4 ≤ readingsPerHour) && errorPercent ≤ 10 && detectionLimit ≤ 3

/-- Annex II point 2: the exhaust meets the limit. -/
def vruCompliant (hourlyMean : Nat) : Bool := hourlyMean ≤ vruLimit

/-- Annex II point 1: intermediate storage of vapours may replace immediate recovery at
terminals under 25 000 t/year. -/
def intermediateStorageAllowed (throughput : Nat) : Bool := throughput < 25000

/-- Annex I: tank paint reflectance at least 70 % (not needed when linked to a compliant VRU). -/
def paintOk (reflectancePercent : Nat) (linkedToVRU : Bool) : Bool :=
  linkedToVRU || 70 ≤ reflectancePercent

/-- Annex I points 2 and 4: seal containment, 95 % for external floating roofs (primary and
secondary seal), 90 % for internal floating roofs of existing fixed-roof tanks. -/
inductive Tank where
  | externalFloating
  | internalFloatingExisting
  deriving DecidableEq, Repr

def sealOk : Tank → Nat → Bool
  | .externalFloating, p => 95 ≤ p
  | .internalFloatingExisting, p => 90 ≤ p

/-- Annex IV: loading rate per arm in l/min: normal 2 300, maximum 2 500; counterpressure at
most 55 mbar. -/
def loadingConditionsOk (litresPerMinute counterpressureMbar : Nat) : Bool :=
  litresPerMinute ≤ 2500 && counterpressureMbar ≤ 55

/-- Any date of the timetable, at most nine years after the Art. 10 date, is on or before
31 December 2004. -/
theorem yearsAfter_le_nine : ∀ k, k < 10 → yearsAfter k ≤ yearsAfter 9 := by decide

/-- All existing storage installations were covered by 31 December 2004. -/
theorem storage_by_2004 (n : Bool) (t : Nat) : storageApplies n t ≤ yearsAfter 9 := by
  unfold storageApplies
  split
  · exact yearsAfter_le_nine 0 (by omega)
  · split
    · exact yearsAfter_le_nine 3 (by omega)
    · split
      · exact yearsAfter_le_nine 6 (by omega)
      · exact yearsAfter_le_nine 9 (by omega)

/-- Every timetable date for service stations falls on or before 31 December 2004, even with
the Spanish, Portuguese or Dutch derogations. -/
theorem station_by_2004 (n u l s : Bool) (nl t : Nat) (d : Date)
    (h : stationApplies n u l s nl t = some d) : d ≤ yearsAfter 9 := by
  unfold stationApplies at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · simp at h; subst h; exact yearsAfter_le_nine 0 (by omega)
      · simp only [Option.some.injEq] at h; subst h
        exact yearsAfter_le_nine _ (by omega)

/-- Art. 6(3): stations under 100 m3/year are always outside the Directive. -/
theorem small_station_outside (n u l s : Bool) (nl t : Nat) (h : t < 100) :
    stationApplies n u l s nl t = none := by
  unfold stationApplies; simp [h]

/-- Art. 4(4): an existing terminal under 10 000 t/year is never subject to Annex II. -/
theorem small_terminal_outside (isl sp : Bool) (m : Loading) (t : Nat) (h : t < 10000) :
    loadingApplies false isl sp m t = none := by
  unfold loadingApplies loadingDerogation; simp [h]

end StageI

/-! ## Part 3: Directive 2009/126/EC (Stage II) -/

namespace StageII

/-- A service station (Art. 2(3) to (5), (9)). `permitDate` is the date the station was built
or its individual planning permission, construction or operating licence was granted;
throughput in m3 per year. -/
structure Station where
  permitDate : Date
  throughput : Nat
  underLivingOrWork : Bool
  majorRefurbishment : Option Date
  newVehicleDeliveryOnly : Bool
  deriving Repr

/-- Art. 2(5): new if built or permitted on or after 1 January 2012. -/
def Station.isNew (s : Station) : Bool := (⟨2012, 1, 1⟩ : Date) ≤ s.permitDate

/-- Art. 3(1)(a) and (b), 3(2)(a) and (b): the size test for new and refurbished stations:
over 500 m3/year, or over 100 m3/year under permanent living quarters or working areas. -/
def sizeTest (throughput : Nat) (underLiving : Bool) : Bool :=
  500 < throughput || (100 < throughput && underLiving)

/-- The earlier of two optional dates. -/
def earliest : Option Date → Option Date → Option Date
  | some r, some b => some (if r ≤ b then r else b)
  | some r, none => some r
  | none, b => b

theorem earliest_some_right (a : Option Date) (b : Date) :
    ∃ d, earliest a (some b) = some d ∧ d ≤ b := by
  cases a with
  | none => exact ⟨b, rfl, Nat.le_refl _⟩
  | some r =>
    refine ⟨if r ≤ b then r else b, rfl, ?_⟩
    by_cases h : r ≤ b
    · rw [ite_eq_left h]; exact h
    · rw [ite_eq_right h]; exact Nat.le_refl _

/-- Art. 3: the date from which a Stage II system is mandatory, if any. New stations from their
start; existing stations at a major refurbishment; existing stations over 3 000 m3/year by
31 December 2018 at the latest. Art. 3(4): stations used exclusively for the construction and
delivery of new vehicles are excluded. -/
def mandatoryFrom (s : Station) : Option Date :=
  if s.newVehicleDeliveryOnly then none
  else if s.isNew then (if sizeTest s.throughput s.underLivingOrWork then some s.permitDate
    else none)
  else
    let refurb := match s.majorRefurbishment with
      | some r => if sizeTest s.throughput s.underLivingOrWork then some r else none
      | none => none
    let big : Option Date := if 3000 < s.throughput then some ⟨2018, 12, 31⟩ else none
    earliest refurb big

/-- Art. 4(1) (as replaced by 2014/99): capture efficiency at least 85 % (EN 16321-1:2013). -/
def efficiencyOk (percent : Nat) : Bool := 85 ≤ percent

/-- Art. 4(2): when vapour goes to a storage tank, vapour/petrol ratio between 0,95 and 1,05
(in hundredths). -/
def ratioOk (toStorageTank : Bool) (ratioHundredths : Nat) : Bool :=
  !toStorageTank || (95 ≤ ratioHundredths && ratioHundredths ≤ 105)

/-- Art. 5(1) and (2): maximum interval between efficiency tests in months: 12, or 36 with an
automatic monitoring system. -/
def testIntervalMonths (automaticMonitoring : Bool) : Nat :=
  if automaticMonitoring then 36 else 12

/-- Art. 5(2): the automatic monitoring system stops the faulty dispenser when a fault is not
rectified within seven days. -/
def mustStopDispenser (daysSinceFault : Nat) (rectified : Bool) : Bool :=
  !rectified && 7 < daysSinceFault

/-- Art. 3(3): every existing station over 3 000 m3/year (not a delivery station) needed
Stage II by 31 December 2018. -/
theorem big_existing_by_2018 (s : Station) (hn : s.isNew = false)
    (hd : s.newVehicleDeliveryOnly = false) (ht : 3000 < s.throughput) :
    ∃ d, mandatoryFrom s = some d ∧ d ≤ (⟨2018, 12, 31⟩ : Date) := by
  unfold mandatoryFrom
  simp only [hd, hn, ht, ite_true, Bool.false_eq_true, ite_false]
  exact earliest_some_right _ _

/-- Art. 3(1): a new station between 100 and 500 m3/year needs Stage II only under living
quarters or working areas. -/
theorem new_medium_station (s : Station) (hn : s.isNew = true)
    (hd : s.newVehicleDeliveryOnly = false) (h1 : 100 < s.throughput)
    (h2 : s.throughput ≤ 500) :
    (mandatoryFrom s).isSome = s.underLivingOrWork := by
  unfold mandatoryFrom sizeTest
  have : ¬ 500 < s.throughput := by omega
  cases s.underLivingOrWork <;> simp [hd, hn, h1, this]

/-- The size test is monotone in throughput. -/
theorem sizeTest_mono {a b : Nat} (u : Bool) (h : a ≤ b) (ha : sizeTest a u = true) :
    sizeTest b u = true := by
  unfold sizeTest at *
  cases u <;> simp at * <;> omega

/-- Stations below 100 m3/year never need Stage II, consistently with the exemption of
Art. 6(3) of 94/63. -/
theorem tiny_station_never (s : Station) (h : s.throughput ≤ 100) (h3 : ¬ 3000 < s.throughput) :
    mandatoryFrom s = none := by
  have h5 : ¬ 500 < s.throughput := by omega
  have h1 : ¬ 100 < s.throughput := by omega
  unfold mandatoryFrom sizeTest
  cases s.newVehicleDeliveryOnly <;> cases s.isNew <;> cases s.majorRefurbishment <;>
    simp [h5, h1, h3, earliest]

end StageII

/-! ## Part 4: Regulation (EU) 2024/1787, methane emissions -/

namespace Methane

/-- Art. 38: entry into force on 4 August 2024 (20th day after publication on 15 July 2024). -/
def entryIntoForce : Date := (⟨2024, 7, 15⟩ : Date).addDays 20

/-! ### Leak detection and repair (Art. 14, Annex I) -/

/-- The type of LDAR survey: type 1 (less sensitive) or type 2 (more sensitive). -/
inductive Survey where
  | type1
  | type2
  deriving DecidableEq, Repr

/-- Component setting relevant to the repair thresholds of Art. 14(8). -/
inductive Setting where
  | aboveground
  | offshoreAboveSea
  | undergroundSecondStep
  | offshoreBelowSea
  deriving DecidableEq, Repr

/-- Art. 14(8): repair thresholds as (ppm by volume, grams of methane per hour). -/
def threshold : Survey → Setting → Nat × Nat
  | .type1, _ => (7000, 17)
  | .type2, .aboveground => (500, 1)
  | .type2, .offshoreAboveSea => (500, 1)
  | .type2, .undergroundSecondStep => (1000, 5)
  | .type2, .offshoreBelowSea => (7000, 17)

/-- Art. 14(8): a component must be repaired or replaced when emitting at or above the
concentration or the mass-flow threshold. -/
def mustRepair (s : Survey) (st : Setting) (ppm gph : Nat) : Bool :=
  (threshold s st).1 ≤ ppm || (threshold s st).2 ≤ gph

/-- A type 2 survey is at least as strict as type 1: a leak caught by type 1 is caught by type 2
in every setting. -/
theorem type2_stricter (st : Setting) (ppm gph : Nat) (h : mustRepair .type1 st ppm gph = true) :
    mustRepair .type2 st ppm gph = true := by
  cases st <;> simp only [mustRepair, threshold, Bool.or_eq_true] at h ⊢ <;>
    rcases h with h | h <;> have h' := of_decide_eq_true h <;>
    first
    | exact Or.inl (decide_eq_true (by omega))
    | exact Or.inr (decide_eq_true (by omega))

/-- Art. 14(9): repair deadlines in days after detection: first attempt within 5 days,
completion within 30, notification of a delay with schedules within 12. -/
def firstAttemptDays : Nat := 5
def completionDays : Nat := 30
def delayNotificationDays : Nat := 12

/-- Art. 14(9) and (10): latest completion of a repair detected on `detection`. With a
justified delay needing a shutdown, by the next scheduled shutdown or within a year, whichever
is sooner (the leak being minimised within 24 hours). -/
def repairDeadline (detection : Date) (shutdownNeeded : Bool) (nextShutdown : Date) : Date :=
  if shutdownNeeded then
    (if nextShutdown ≤ detection.addMonths 12 then nextShutdown else detection.addMonths 12)
  else detection.addDays completionDays

/-- Art. 14(12): re-survey after repair within 45 days; leaks below threshold re-checked within
3 months. -/
def resurveyAfterRepair (repair : Date) : Date := repair.addDays 45
def recheckBelowThreshold (detection : Date) : Date := detection.addMonths 3

/-- Art. 14(13): leak records kept at least 10 years. -/
def recordYears : Nat := 10

/-- Component types of Annex I Part 1. -/
inductive Component where
  | compressorStation | undergroundStorage | lngFacility | regulatingMetering | valveStation
  deriving DecidableEq, Repr

/-- Annex I Part 1 point 1: maximum interval in months between surveys of aboveground and
underground components outside networks. -/
def frequencyPoint1 : Survey → Component → Nat
  | .type1, .valveStation => 9
  | .type1, _ => 4
  | .type2, .valveStation => 18
  | .type2, _ => 8

/-- Pipe materials of Annex I Part 1. -/
inductive Material where
  | bitumenSheet | greyCastIron | asbestos | ductileCastIron | nonProtectedSteel | copper
  | polyethylene | pvc | protectedSteel | unknown
  deriving DecidableEq, Repr

/-- Annex I Part 1 point 1, materials table (months). An unknown material takes the highest
frequency, i.e. the shortest interval. -/
def materialFrequencyPoint1 : Survey → Material → Nat
  | .type1, .bitumenSheet | .type1, .greyCastIron | .type1, .unknown => 3
  | .type1, .asbestos | .type1, .ductileCastIron => 6
  | .type1, .nonProtectedSteel | .type1, .copper => 9
  | .type1, _ => 15
  | .type2, .bitumenSheet | .type2, .greyCastIron | .type2, .unknown => 6
  | .type2, .asbestos | .type2, .ductileCastIron => 12
  | .type2, .protectedSteel => 30
  | .type2, _ => 18

/-- Offshore settings of Annex I Part 1 point 3. -/
inductive Offshore where
  | aboveSea | belowSea | belowSeabed
  deriving DecidableEq, Repr

/-- Annex I Part 1 point 3 (months); `none` where no type 2 survey is prescribed. -/
def offshoreFrequency : Survey → Offshore → Option Nat
  | .type1, .aboveSea => some 12
  | .type1, .belowSea => some 24
  | .type1, .belowSeabed => some 36
  | .type2, .aboveSea => some 24
  | .type2, _ => none

/-- Annex I Part 1 point 4: all other components, type 1 every 6 months, type 2 every 12. -/
def otherFrequency : Survey → Nat
  | .type1 => 6
  | .type2 => 12

/-- Type 1 surveys are always at least as frequent as type 2 (point 1 tables). -/
theorem type1_more_frequent (c : Component) (m : Material) :
    frequencyPoint1 .type1 c ≤ frequencyPoint1 .type2 c ∧
    materialFrequencyPoint1 .type1 m ≤ materialFrequencyPoint1 .type2 m := by
  cases c <;> cases m <;> decide

/-- Unknown material gets the shortest interval of its table. -/
theorem unknown_shortest (s : Survey) (m : Material) :
    materialFrequencyPoint1 s .unknown ≤ materialFrequencyPoint1 s m := by
  cases s <;> cases m <;> decide

/-- Art. 14(5): reduced-frequency derogation. Leaking share in basis points of components
(1 % = 100), leak emissions in millionths of throughput (0,08 % of gas volume = 800,
0,015 % of oil mass = 150). -/
def derogationEligible (leakingBp : Nat) (isGas : Bool) (emissionsPpm : Nat) : Bool :=
  leakingBp < 100 && (if isGas then emissionsPpm < 800 else emissionsPpm < 150)

/-- Art. 14(5)(a) to (d): the derogation frequencies in months, at processing locations (type 1
every 12, type 2 for 25 % of components every 12 and all within 48) and production locations
(type 1 every 36, type 2 every 60). Returns (type 1, type 2 for all components). -/
def derogationFrequency (processing : Bool) : Nat × Nat :=
  if processing then (12, 48) else (36, 60)

/-- Art. 14(1) and (2): first LDAR programme and survey. Existing sites: programme by
5 May 2025, first type 2 survey by 5 August 2025. New sites: within 6 and 9 months of start. -/
def ldarProgrammeDeadline (existing : Bool) (start : Date) : Date :=
  if existing then ⟨2025, 5, 5⟩ else start.addMonths 6

def firstType2Deadline (existing : Bool) (start : Date) : Date :=
  if existing then ⟨2025, 8, 5⟩ else start.addMonths 9

/-- Art. 14(17): offshore components deeper than 700 m may be exempted. -/
def deepOffshoreExemptable (depthMetres : Nat) : Bool := 700 < depthMetres

/-! ### Venting and flaring (Arts. 15 to 17) -/

/-- Situations of Art. 15(3) second subparagraph, points (a) to (k), deemed unavoidable and
strictly necessary. -/
inductive Unavoidable where
  | designedToVent | liquidUnloading | tankGauging | liquidTransfer | repairMaintenance
  | bradenheadTest | packerLeakageTest | productionTest (hours : Nat)
  | offSpecGas (samplesPerWeek : Nat) | commissioning | pigging
  deriving DecidableEq, Repr

/-- Whether a claimed Art. 15(3) situation meets its own conditions: production tests under
24 hours; off-spec gas sampled twice a week. -/
def Unavoidable.ok : Unavoidable → Bool
  | .productionTest h => h < 24
  | .offSpecGas n => 2 ≤ n
  | _ => true

/-- The facts of a venting or flaring event. -/
structure Event where
  flaring : Bool
  routine : Bool
  emergencyOrMalfunction : Bool
  unavoidable : Option Unavoidable
  flaringFeasible : Bool
  /-- re-injection, on-site use, storage or dispatch feasible (for non-economic reasons) -/
  alternativeFeasible : Bool
  deriving Repr

/-- Art. 15: is the event lawful? Routine flaring is always prohibited (15(1)); otherwise it needs
an emergency or malfunction (15(2)) or an Art. 15(3) situation; venting only where flaring is
not feasible (15(4)); flaring only where re-injection, use, storage or dispatch is not feasible
(15(6)). -/
def lawful (e : Event) : Bool :=
  let justified := e.emergencyOrMalfunction || (match e.unavoidable with
    | some u => u.ok
    | none => false)
  if e.flaring then !e.routine && justified && !e.alternativeFeasible
  else justified && !e.flaringFeasible

/-- Art. 15(1): routine flaring is never lawful. -/
theorem routine_flaring_unlawful (e : Event) (hf : e.flaring = true) (hr : e.routine = true) :
    lawful e = false := by
  unfold lawful; simp [hf, hr]

/-- Art. 15(4): venting where flaring was feasible is never lawful, even in an emergency. -/
theorem venting_needs_infeasible_flaring (e : Event) (hv : e.flaring = false)
    (hf : e.flaringFeasible = true) : lawful e = false := by
  unfold lawful; simp [hv, hf]

/-- Art. 15(8): compliance by 5 February 2026 for existing sites, within 12 months of start for
new sites. -/
def ventFlareDeadline (existing : Bool) (start : Date) : Date :=
  if existing then ⟨2026, 2, 5⟩ else start.addMonths 12

/-- Art. 16(1): an event must be notified individually when caused by an emergency or
malfunction or lasting 8 hours or more within 24 hours; within 48 hours. Controlled flaring
during shutdowns goes to the annual report instead. -/
def mustNotify (emergencyOrMalfunction : Bool) (hoursIn24 : Nat) (shutdownFlaring : Bool) : Bool :=
  !shutdownFlaring && (emergencyOrMalfunction || 8 ≤ hoursIn24)

def notificationHours : Nat := 48

/-- Art. 2(35)(e): four or more failures of the same equipment within 30 days are not an
emergency. -/
def repeatedFailure (failuresIn30Days : Nat) : Bool := 4 ≤ failuresIn30Days

/-- Art. 17: flare stacks need a destruction and removal efficiency by design of at least 99 %
(from 5 February 2026 for all), inspection every 15 days and remedy of irregularities within
6 hours. -/
def flareOk (drePercent : Nat) (autoIgniterOrPilot : Bool) : Bool :=
  99 ≤ drePercent && autoIgniterOrPilot

def flareInspectionDays : Nat := 15
def irregularityHours : Nat := 6

/-- Art. 2(62): a super-emitting event is above 100 kg of methane per hour. -/
def superEmitting (kgPerHour : Nat) : Bool := 100 < kgPerHour

/-! ### Inactive wells (Art. 18) -/

/-- Art. 18(2): minimum inventory coverage (per cent) on a date for Member States with 40 000 or
more wells: 20 % by 5 August 2025, 40 % by 5 August 2026, 15 points more every 12 months,
all wells by 5 August 2030. -/
def wellInventoryMinimum (d : Date) : Nat :=
  if d < (⟨2025, 8, 5⟩ : Date) then 0
  else if d < (⟨2026, 8, 5⟩ : Date) then 20
  else if d < (⟨2027, 8, 5⟩ : Date) then 40
  else if d < (⟨2028, 8, 5⟩ : Date) then 55
  else if d < (⟨2029, 8, 5⟩ : Date) then 70
  else if d < (⟨2030, 8, 5⟩ : Date) then 85
  else 100

/-- The 15-point steps from 40 % in 2026 reach exactly 100 % in 2030: the two rules of
Art. 18(2)(c) and (d) are consistent. -/
theorem well_steps_consistent : 40 + 4 * 15 = 100 := rfl

/-- Art. 18(4): reporting on a well stops after 5 years without emissions (onshore temporarily
plugged) or 3 years (offshore inactive or temporarily plugged). -/
def wellReportingEnds (offshore : Bool) (yearsWithoutEmissions : Nat) : Bool :=
  (if offshore then 3 else 5) ≤ yearsWithoutEmissions

/-! ### Coal (Arts. 20 to 26) -/

/-- Art. 2(57): a coking coal mine produces at least 50 % coking coal averaged over the last
three available years (tonnes per year). -/
def cokingCoalMine (coking total : Nat × Nat × Nat) : Bool :=
  let c := coking.1 + coking.2.1 + coking.2.2
  let t := total.1 + total.2.1 + total.2.2
  2 * c ≥ t

/-- Art. 22(2): venting through ventilation shafts is prohibited, except in an emergency, from
1 January 2027 above 5 t methane per kt of coal mined and from 1 January 2031 above 3 t/kt.
Coking coal mines are outside (a delegated act is due by 5 August 2027). Intensity in kg of
methane per kt of coal. -/
def shaftVentingProhibited (d : Date) (coking emergency : Bool) (kgPerKt : Nat) : Bool :=
  !coking && !emergency &&
    (((⟨2031, 1, 1⟩ : Date) ≤ d && 3000 < kgPerKt) ||
     ((⟨2027, 1, 1⟩ : Date) ≤ d && 5000 < kgPerKt))

/-- The prohibition only tightens over time. -/
theorem shaftVenting_mono {d₁ d₂ : Date} (h : d₁ ≤ d₂) (c e : Bool) (k : Nat)
    (hp : shaftVentingProhibited d₁ c e k = true) : shaftVentingProhibited d₂ c e k = true := by
  unfold shaftVentingProhibited at *
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at *
  obtain ⟨⟨h1, h2⟩, h3⟩ := hp
  refine ⟨⟨h1, h2⟩, ?_⟩
  rcases h3 with ⟨ha, hb⟩ | ⟨ha, hb⟩
  · exact Or.inl ⟨Nat.le_trans ha h, hb⟩
  · exact Or.inr ⟨Nat.le_trans ha h, hb⟩

/-- Between 3 and 5 t/kt, venting is still lawful in 2030 but prohibited from 2031. -/
theorem four_tonnes_example :
    shaftVentingProhibited ⟨2030, 6, 1⟩ false false 4000 = false ∧
    shaftVentingProhibited ⟨2031, 6, 1⟩ false false 4000 = true := by decide

/-- Art. 22(1): from 1 January 2025 venting from drainage systems and flaring below 99 % DRE are
prohibited, save emergency, malfunction or unavoidable maintenance (venting then only if
flaring is not feasible). -/
def drainageLawful (d : Date) (flaring : Bool) (drePercent : Nat)
    (exception flaringFeasible : Bool) : Bool :=
  d < (⟨2025, 1, 1⟩ : Date) ||
    (if flaring then 99 ≤ drePercent || exception else exception && !flaringFeasible)

/-- Art. 20(1): measurement tolerance for ventilation shafts: 0,5 kt or 5 % of the reported
amount, whichever is lower (in tonnes). -/
def shaftTolerance (reportedTonnes : Nat) : Nat := min 500 (reportedTonnes * 5 / 100)

/-- Art. 20(4) and 25(2): continuous measurement equipment must run more than 90 % of the
period (excluding recalibration and repair downtime). -/
def uptimeOk (operatingHours periodHours : Nat) : Bool := 9 * periodHours < 10 * operatingHours

/-- Art. 25(2): measurement equipment on closed or abandoned mine elements emitting above
0,5 t methane per year (in kg). -/
def needsMeasurement (kgPerYear : Nat) : Bool := 500 < kgPerYear

/-- Art. 25(3): monitoring of an element ends after observed emissions below 1 t per year for
6 consecutive years (flooded mine) or 12 (non-flooded). `history` lists yearly emissions in
kg, most recent first. -/
def monitoringEnds (flooded : Bool) (history : List Nat) : Bool :=
  let n := if flooded then 6 else 12
  n ≤ history.length && (history.take n).all (· < 1000)

/-- Art. 24: Section III covers closed and abandoned underground mines where production ceased
after 3 August 1954. -/
def closedMineCovered (ceased : Date) : Bool := (⟨1954, 8, 3⟩ : Date) < ceased

/-- Art. 26(2): venting and flaring from closed and abandoned mine equipment prohibited from
1 January 2030 unless utilisation or reduction is not feasible or unsafe. -/
def closedMineVentingProhibited (d : Date) (infeasibleOrUnsafe : Bool) : Bool :=
  (⟨2030, 1, 1⟩ : Date) ≤ d && !infeasibleOrUnsafe

/-! ### Importers (Arts. 27 to 29) -/

/-- Dates of the import chapter, original text and pending postponement. -/
structure ImportSchedule where
  /-- Art. 28(1): from this date imports under post-4 August 2024 contracts must be
  MRV-equivalent (original text); under the agreement, the first annual demonstration date. -/
  mrvEquivalence : Date
  /-- Art. 29(1): first methane intensity report. -/
  intensityReport : Date
  /-- Art. 29(2): first demonstration that intensity is below the maximum values. -/
  intensityLimit : Date
  /-- Art. 12(3)(a): first source- and site-level verified report, operated assets. -/
  operatedSiteLevel : Date
  /-- Art. 12(3)(b): same, non-operated assets. -/
  nonOperatedSiteLevel : Date
  deriving Repr

/-- The text in force on 10 December 2026. -/
def inForce : ImportSchedule :=
  { mrvEquivalence := ⟨2027, 1, 1⟩, intensityReport := ⟨2028, 8, 5⟩,
    intensityLimit := ⟨2030, 8, 5⟩, operatedSiteLevel := ⟨2027, 2, 5⟩,
    nonOperatedSiteLevel := ⟨2028, 8, 5⟩ }

/-- The provisional agreement of 19 November 2026 (EP first-reading position of 26 November
2026, ST 16550/26), not yet in force: first MRV equivalence report by 31 May 2030, intensity
report by 5 August 2030, intensity limit by 5 August 2031, site-level reports by 5 February 2029
and 5 August 2030. -/
def agreedPostponement : ImportSchedule :=
  { mrvEquivalence := ⟨2030, 5, 31⟩, intensityReport := ⟨2030, 8, 5⟩,
    intensityLimit := ⟨2031, 8, 5⟩, operatedSiteLevel := ⟨2029, 2, 5⟩,
    nonOperatedSiteLevel := ⟨2030, 8, 5⟩ }

/-- The agreement only postpones: every date is later than in the text in force. -/
theorem postponement_only_delays :
    inForce.mrvEquivalence < agreedPostponement.mrvEquivalence ∧
    inForce.intensityReport < agreedPostponement.intensityReport ∧
    inForce.intensityLimit < agreedPostponement.intensityLimit ∧
    inForce.operatedSiteLevel < agreedPostponement.operatedSiteLevel ∧
    inForce.nonOperatedSiteLevel < agreedPostponement.nonOperatedSiteLevel := by decide

/-- Art. 27(1): importers' Annex IX information by 5 May 2025, then by 31 May every year. -/
def annexIXDeadline (y : Nat) : Date := if y = 2025 then ⟨2025, 5, 5⟩ else ⟨y, 5, 31⟩

/-- Art. 28(1) and (2): the regime of a supply contract. Contracts concluded or renewed on or
after 4 August 2024 must cover only MRV-equivalent supplies from the schedule date; older
contracts require reasonable efforts only. Equivalence established for the third country
(Art. 28(7)) exempts the importer from reporting. -/
inductive ContractRegime where
  | notYetApplicable
  | strictEquivalence
  | reasonableEfforts
  | exemptEquivalentCountry
  deriving DecidableEq, Repr

def contractRegime (sch : ImportSchedule) (today concluded : Date) (countryEquivalent : Bool) :
    ContractRegime :=
  if countryEquivalent then .exemptEquivalentCountry
  else if today < sch.mrvEquivalence then .notYetApplicable
  else if (⟨2024, 8, 4⟩ : Date) ≤ concluded then .strictEquivalence
  else .reasonableEfforts

/-- Art. 28(5)(a): producer-level equivalence: independent verification and, for oil and gas,
OGMP 2.0 level 5 (or Art. 12-equivalent) reporting. -/
def producerEquivalent (independentVerification : Bool) (ogmpLevel : Nat) : Bool :=
  independentVerification && 5 ≤ ogmpLevel

/-- Art. 29(2): the intensity limit applies to contracts concluded or renewed after
5 August 2030. -/
def intensityLimitApplies (sch : ImportSchedule) (today concluded : Date) : Bool :=
  sch.intensityLimit ≤ today && (⟨2030, 8, 5⟩ : Date) < concluded

/-- On 10 December 2026 no importer is yet bound by strict MRV equivalence, whatever the
contract date. -/
theorem no_strict_equivalence_in_2026 (c : Date) (e : Bool) :
    contractRegime inForce ⟨2026, 12, 10⟩ c e ≠ .strictEquivalence := by
  have h : (⟨2026, 12, 10⟩ : Date) < inForce.mrvEquivalence := by decide
  unfold contractRegime
  cases e <;> simp [h]

/-- Contracts concluded before the entry into force are never under strict equivalence. -/
theorem old_contracts_efforts_only (sch : ImportSchedule) (t c : Date) (e : Bool)
    (hc : c < (⟨2024, 8, 4⟩ : Date)) : contractRegime sch t c e ≠ .strictEquivalence := by
  unfold contractRegime
  have : ¬ (⟨2024, 8, 4⟩ : Date) ≤ c := fun h => absurd hc (Nat.not_lt.mpr h)
  split <;> (try split) <;> (try split) <;> simp_all

/-! ### Enforcement (Arts. 6, 7, 33) -/

/-- Art. 33(2): administrative fines capped at 20 % of annual turnover (legal persons) or
income (natural persons) of the preceding year. -/
def fineWithinCap (fine turnover : Nat) : Bool := 5 * fine ≤ turnover

/-- Art. 6(3): first routine inspection by 5 May 2026; then at most 3 years between
inspections, 10 months after a serious breach. -/
def nextInspectionDeadline (last : Date) (seriousBreach : Bool) : Date :=
  if seriousBreach then last.addMonths 10 else last.addMonths 36

/-- Art. 6(5): inspection report public within 2 months; Art. 7(3): reasons for not opening an
investigation within 2 months of a complaint; Art. 6(4)(a): substantiated complaints
investigated within 10 months. -/
def reportPublicBy (inspection : Date) : Date := inspection.addMonths 2
def complaintRejectionBy (receipt : Date) : Date := receipt.addMonths 2
def complaintInspectionBy (aware : Date) : Date := aware.addMonths 10

end Methane

/-- Art. 27 of 32009L0119: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art27Addressees : List String := ["Member States"]

/-! ### Art. 11 of 32009L0126: entry into force -/

/-- Art. 11 of 32009L0126: publication in the Official Journal on 31 October 2009. -/
def art11Publication : EuLaw.Time.Date := ⟨2009, 10, 31⟩

/-- Art. 11 of 32009L0126: entry into force on the day of its publication, that is 31 October 2009. -/
def art11EntryIntoForce : EuLaw.Time.Date := ⟨2009, 10, 31⟩

/-- Art. 12 of 32009L0126: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art12Addressees : List String := ["Member States"]

/-! ### Art. 24 of 32009L0119: repeal -/

/-- Art. 24 of 32009L0119: Directive 73/238/EEC, Directive 2006/67/EC and Decision 68/416/EEC are repealed with effect from 31 December 2012; references to the repealed act are read as references to this act. -/
def art24Repealed : String := "Directive 73/238/EEC, Directive 2006/67/EC and Decision 68/416/EEC"

/-- Art. 24 of 32009L0119: the repeal takes effect on 31 December 2012. -/
def art24RepealEffective : EuLaw.Time.Date := ⟨2012, 12, 31⟩

/-! ### Art. 26 of 32009L0119: entry into force -/

/-- Art. 26 of 32009L0119: publication in the Official Journal on 9 October 2009. -/
def art26Publication : EuLaw.Time.Date := ⟨2009, 10, 9⟩

/-- Art. 26 of 32009L0119: entry into force on the twentieth day following its publication, that is 29 October 2009. -/
def art26EntryIntoForce : EuLaw.Time.Date := ⟨2009, 10, 29⟩

end EuLaw.Energy.OilAndMethane

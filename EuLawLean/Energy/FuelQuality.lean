import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.Population2026

/-!
# Directive 98/70/EC: quality of petrol and diesel fuels

Directive 98/70/EC of the European Parliament and of the Council of 13 October 1998 relating to
the quality of petrol and diesel fuels and amending Council Directive 93/12/EEC (OJ L 350,
28.12.1998, p. 58), ELI `http://data.europa.eu/eli/dir/1998/70/oj`. Version used: consolidated
text 01998L0070-20231120 (CELLAR), which includes Directive 2000/71/EC, Directive 2003/17/EC,
Regulation (EC) No 1882/2003, Directive 2009/30/EC, Commission Directives 2011/63/EU and
2014/77/EU, Directive (EU) 2015/1513, Regulation (EU) 2018/1999 and Directive (EU) 2023/2413
(RED III). CELLAR records no amending act after 2023/2413. Pending proposals were not checked
against their text; none is modelled.

## Corrections to the brief

* Art. 7a (greenhouse gas intensity reduction of 6 % by 2020 against the 2010 baseline) is no
  longer in the text: Directive 2023/2413 deleted Arts. 7a to 7e and the related Annexes (the
  consolidation shows the deletion mark after Art. 7). It is not modelled. Arts. 2(12), 10a and
  11(2) still refer to the deleted Arts. 7a, 7b, 7c and 7d.
* Annex II now sets a FAME maximum of 10,0 % v/v (B10, as amended by 2023/2413); Art. 4(1),
  second subparagraph, separately obliges suppliers to market diesel with a FAME content of up
  to 7 % (B7).
* Art. 4(1), third subparagraph, and Art. 3(3) require consumer information on the biofuel
  content; the only prescribed label text is the metallic additives label of Art. 8a(4) to (6).
* The outermost-region clauses (Arts. 3(2), second subparagraph, and 4(3)) now allow petrol,
  diesel and gas oils "with a maximum sulphur content of 10 mg/kg", the same as the general
  limits, so they no longer relax anything. The exceptional-events derogation is Art. 7 (higher
  limit values for up to six months); Art. 3(4) is the summer vapour pressure derogation.

## Checked figures and rules

* Art. 2(4): outermost regions are the French overseas departments, the Azores, Madeira and the
  Canary Islands. Art. 2(5): Member States with low ambient summer temperatures are Denmark,
  Estonia, Finland, Ireland, Latvia, Lithuania, Sweden (and the United Kingdom, no longer a
  Member State).
* Art. 3(1): leaded petrol banned no later than 1 January 2000; Art. 3(6): small quantities
  with at most 0,15 g/l lead, at most 0,03 % of total sales, for old vehicles through special
  interest groups.
* Art. 3(3): protection grade petrol with at most 2,7 % oxygen and 5 % ethanol "until 2013",
  longer if the Member State considers it necessary.
* Art. 3(4), (5): 70 kPa summer maximum for low-temperature Member States; otherwise 60 kPa
  plus the Annex III waiver for petrol containing bioethanol; the derogation may be applied if
  the Commission has not objected within six months of receiving all relevant information.
* Annex I: RON 95 (regular grade 91), MON 85 (regular grade 81), summer vapour pressure 60,0
  kPa, evaporated at 100 °C at least 46,0 %, at 150 °C at least 75,0 %, olefins 18,0 %,
  aromatics 35,0 %, benzene 1,0 %, oxygen 3,7 % m/m, methanol 3,0 %, ethanol 10,0 %,
  iso-propyl alcohol 12,0 %, tert-butyl alcohol 15,0 %, iso-butyl alcohol 15,0 %, ethers (C5+)
  22,0 %, other oxygenates 15,0 %, sulphur 10,0 mg/kg, lead 0,005 g/l. Summer period: begins no
  later than 1 May and ends no earlier than 30 September (1 June and 31 August in Member States
  with low ambient summer temperatures).
* Annex II: cetane number at least 51,0, density at 15 °C at most 845,0 kg/m3, 95 % recovered
  at most at 360,0 °C, polycyclic aromatic hydrocarbons 8,0 % m/m, sulphur 10,0 mg/kg, FAME
  10,0 % v/v.
* Annex III: waiver 0; 3,7; 6,0; 7,2; 7,8; 8,0; 8,0; 7,9; 7,9; 7,8; 7,8 kPa for 0 to 10 %
  bioethanol, linear interpolation in between.
* Art. 4(2): gas oils for non-road mobile machinery, tractors and recreational craft at most
  10 mg/kg sulphur; other liquid fuels in inland waterway vessels and recreational craft not
  above that content.
* Art. 5: no prohibition of compliant fuels. Art. 6: stricter specifications in specific areas
  after a Commission decision; comments within two months, decision within three months after
  the comments.
* Art. 7: higher limit values for a period not exceeding six months; referral to the Council
  within one month of notification; Council decision within one month of referral.
* Art. 8(3): annual report by 31 August on the preceding calendar year. Art. 8a: MMT at most
  6 mg manganese per litre from 1 January 2011 and 2 mg from 1 January 2014; label
  "Contains metallic additives". Art. 9: Commission report by 31 December 2012 and every three
  years thereafter.
* Art. 10a: delegation for five years from 5 October 2015; objection period of two months,
  extendable by two months.
* Arts. 12, 13, 15: repeal from 1 January 2000; transposition by 1 July 1999, application from
  1 January 2000; entry into force on publication (28 December 1998).

## Case law (operative parts read on CELLAR)

* C-26/11 Belgische Petroleum Unie (31 January 2013): Arts. 3 to 5 do not preclude a national
  obligation to blend biofuels in a yearly percentage that complies with the maximum limits of
  the Directive.
* C-251/14 Balázs (15 October 2015): Arts. 4(1) and 5 do not preclude additional national
  quality requirements, such as a flash point, that are not technical specifications relating
  to health and the environment.

## Assumptions

* Units: octane and cetane numbers, percentages, densities and temperatures in tenths; sulphur
  in 0,1 mg/kg; lead and manganese in mg/l; vapour pressure in 0,01 kPa (so that the Annex III
  interpolation is exact); bioethanol content in 0,1 % v/v.
* "Oxygen content 3,7" and "Methanol 3,0", "Ethanol 10,0", printed in Annex I without a dash in
  the minimum column, are maxima.
* Outside the summer period Annex I sets no vapour pressure limit.
* The Annex III waiver for 10 % or more bioethanol is the 10 % value (7,8 kPa); such petrol
  above 10 % fails the ethanol limit anyway.
* A vapour pressure derogation "in effect" (Annex I, note 5) is an input: Commission
  non-objection under Art. 3(5) is not re-checked in the limits.
* "Until 2013" in Art. 3(3) is read as up to and including the year 2013.
* C-26/11 is read as: a biofuel quota is allowed if its percentages are within the Directive's
  limits; the model does not decide quotas exceeding those limits beyond returning `false`.
* Art. 4(2) imposes no limit on other liquid fuels used in non-road mobile machinery and
  tractors (only inland waterway vessels and recreational craft are named).
* Art. 4(4) refers to a "65 % at 250 °C" distillation point that is no longer in Annex II; it
  is not modelled. Arts. 8(1), (2), (4), 9a, 10(2), 11 and the reporting content are not
  modelled beyond the dates.
-/

namespace EuLaw.Energy.FuelQuality

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-! ## Key dates -/

/-- Art. 15: publication in the Official Journal (OJ L 350, 28.12.1998). -/
def publication : Date := ⟨1998, 12, 28⟩
/-- Art. 15: the Directive entered into force on the day of its publication. -/
def entryIntoForce : Date := publication
/-- Art. 13(1): transposition deadline, 1 July 1999. -/
def transpositionDeadline : Date := ⟨1999, 7, 1⟩
/-- Art. 13(1), second subparagraph: national measures apply from 1 January 2000. -/
def applicationDate : Date := ⟨2000, 1, 1⟩
/-- Art. 3(1): leaded petrol prohibited no later than 1 January 2000; Art. 12: Directives
    85/210/EEC, 85/536/EEC and 87/441/EEC repealed from the same date. -/
def leadedBanDate : Date := ⟨2000, 1, 1⟩

/-- Art. 13(1): transposition precedes application. -/
theorem transposition_before_application :
    transpositionDeadline.toDays < applicationDate.toDays := by decide

/-! ## Definitions (Art. 2) -/

/-- Art. 2(1): CN codes of petrol. -/
def petrolCN : List String := ["2710 11 41", "2710 11 45", "2710 11 49", "2710 11 51", "2710 11 59"]
/-- Art. 2(2): CN code of diesel fuels. -/
def dieselCN : List String := ["2710 19 41"]
/-- Art. 2(3): CN codes of gas oils for non-road mobile machinery, tractors and recreational
    craft. -/
def gasOilCN : List String := ["2710 19 41", "2710 19 45"]

/-- Art. 2(5): Member States with low ambient summer temperatures (the list also names the
    United Kingdom, no longer a Member State). -/
def lowSummerTemperature : MemberState → Bool
  | .denmark | .estonia | .finland | .ireland | .latvia | .lithuania | .sweden => true
  | _ => false

/-- Art. 2(4): outermost regions within the meaning of the Directive. -/
inductive OutermostRegion where
  | frenchOverseasDepartments
  | azores
  | madeira
  | canaryIslands
  deriving DecidableEq, Repr

/-- Art. 2(4): the Member State of each outermost region. -/
def OutermostRegion.memberState : OutermostRegion → MemberState
  | .frenchOverseasDepartments => .france
  | .azores | .madeira => .portugal
  | .canaryIslands => .spain

/-! ## Annex III: vapour pressure waiver for petrol containing bioethanol -/

/-- Annex III: waiver in 0,1 kPa for 0, 1, ..., 10 % v/v bioethanol. -/
def waiverTable : List Nat := [0, 37, 60, 72, 78, 80, 80, 79, 79, 78, 78]

/-- Annex III: tabulated waiver (0,1 kPa) at an integer percentage; 7,8 kPa beyond the table. -/
def waiverAt (i : Nat) : Nat := waiverTable.getD i 78

/-- Annex III: waiver in 0,01 kPa for a bioethanol content `e` in 0,1 % v/v, by straight line
    interpolation between the tabulated percentages (exact in these units). From 10 % the
    10 % value applies (see Assumptions). -/
def vapourWaiver (e : Nat) : Nat :=
  if 100 ≤ e then 780
  else
    let lo := waiverAt (e / 10)
    let hi := waiverAt (e / 10 + 1)
    if lo ≤ hi then lo * 10 + (hi - lo) * (e % 10) else lo * 10 - (lo - hi) * (e % 10)

/-- Helper for Annex III: the waiver never exceeds 8,0 kPa below 10 % bioethanol. -/
theorem vapourWaiver_le_aux : ∀ e, e < 100 → vapourWaiver e ≤ 800 := by decide

/-- Annex III: the waiver is at most 8,0 kPa for any bioethanol content. -/
theorem vapourWaiver_le (e : Nat) : vapourWaiver e ≤ 800 := by
  by_cases h : 100 ≤ e
  · simp [vapourWaiver, h]
  · exact vapourWaiver_le_aux e (by omega)

/-- Annex III, counterexample: the waiver is not monotone in the bioethanol content; it peaks
    at 5 to 6 % and falls to 7,8 kPa at 10 %. -/
theorem vapourWaiver_not_monotone : vapourWaiver 100 < vapourWaiver 50 := by decide

/-- Annex III, interpolation: 1,5 % bioethanol gets (3,7 + 6,0) / 2 = 4,85 kPa. -/
theorem vapourWaiver_interpolates : vapourWaiver 15 = 485 := by decide

/-! ## Petrol (Art. 3 and Annex I) -/

/-- Annex I: a petrol sample. Units: octane numbers and percentages in tenths, vapour pressure
    in 0,01 kPa, sulphur in 0,1 mg/kg, lead in mg/l. -/
structure Petrol where
  ron : Nat
  mon : Nat
  vapourPressure : Nat
  evap100 : Nat
  evap150 : Nat
  olefins : Nat
  aromatics : Nat
  benzene : Nat
  oxygen : Nat
  methanol : Nat
  ethanol : Nat
  isoPropyl : Nat
  tertButyl : Nat
  isoButyl : Nat
  ethers : Nat
  otherOxygenates : Nat
  sulphur : Nat
  lead : Nat
  deriving DecidableEq, Repr

/-- Annex I: the limit values applicable to petrol (minima for octane numbers and
    evaporation, maxima otherwise; `maxVapour = none` outside the summer period). -/
structure PetrolLimits where
  minRon : Nat
  minMon : Nat
  maxVapour : Option Nat
  minEvap100 : Nat
  minEvap150 : Nat
  maxOlefins : Nat
  maxAromatics : Nat
  maxBenzene : Nat
  maxOxygen : Nat
  maxMethanol : Nat
  maxEthanol : Nat
  maxIsoPropyl : Nat
  maxTertButyl : Nat
  maxIsoButyl : Nat
  maxEthers : Nat
  maxOtherOxygenates : Nat
  maxSulphur : Nat
  maxLead : Nat
  deriving DecidableEq, Repr

/-- Annex I: the limits for premium grade petrol in the summer period without derogation. -/
def annexI : PetrolLimits :=
  { minRon := 950, minMon := 850, maxVapour := some 6000, minEvap100 := 460, minEvap150 := 750,
    maxOlefins := 180, maxAromatics := 350, maxBenzene := 10, maxOxygen := 37,
    maxMethanol := 30, maxEthanol := 100, maxIsoPropyl := 120, maxTertButyl := 150,
    maxIsoButyl := 150, maxEthers := 220, maxOtherOxygenates := 150, maxSulphur := 100,
    maxLead := 5 }

/-- Annex I: a vapour pressure `v` respects an optional maximum (`none`: no summer limit). -/
def vapourWithin : Option Nat → Nat → Bool
  | none, _ => true
  | some m, v => decide (v ≤ m)

/-- Helper for Annex I and Art. 3(4): limit `b` is at least as permissive as limit `a`. -/
def VapourLooser : Option Nat → Option Nat → Prop
  | _, none => True
  | none, some _ => False
  | some a, some b => a ≤ b

/-- Helper for Annex I: a looser vapour limit accepts every pressure the stricter one does. -/
theorem vapourWithin_mono_limit {a b : Option Nat} (h : VapourLooser a b) {v : Nat}
    (hv : vapourWithin a v = true) : vapourWithin b v = true := by
  cases a <;> cases b <;> simp_all [vapourWithin, VapourLooser] <;> omega

/-- Helper for Annex I: a lower vapour pressure stays within the limit. -/
theorem vapourWithin_mono_value (l : Option Nat) {v w : Nat} (h : w ≤ v)
    (hv : vapourWithin l v = true) : vapourWithin l w = true := by
  cases l <;> simp_all [vapourWithin] <;> omega

/-- Annex I: every parameter other than vapour pressure is within its limit. -/
def numericOk (L : PetrolLimits) (p : Petrol) : Bool :=
  decide (L.minRon ≤ p.ron ∧ L.minMon ≤ p.mon ∧ L.minEvap100 ≤ p.evap100 ∧
    L.minEvap150 ≤ p.evap150 ∧ p.olefins ≤ L.maxOlefins ∧ p.aromatics ≤ L.maxAromatics ∧
    p.benzene ≤ L.maxBenzene ∧ p.oxygen ≤ L.maxOxygen ∧ p.methanol ≤ L.maxMethanol ∧
    p.ethanol ≤ L.maxEthanol ∧ p.isoPropyl ≤ L.maxIsoPropyl ∧ p.tertButyl ≤ L.maxTertButyl ∧
    p.isoButyl ≤ L.maxIsoButyl ∧ p.ethers ≤ L.maxEthers ∧
    p.otherOxygenates ≤ L.maxOtherOxygenates ∧ p.sulphur ≤ L.maxSulphur ∧ p.lead ≤ L.maxLead)

/-- Art. 3(2) and Annex I: a petrol sample meets a set of limits. -/
def meetsLimits (L : PetrolLimits) (p : Petrol) : Bool :=
  vapourWithin L.maxVapour p.vapourPressure && numericOk L p

/-- Annex I: sample `q` is at least as good as `p` on every parameter (higher or equal where
    Annex I sets a minimum, lower or equal where it sets a maximum). -/
def Petrol.AtLeastAsGood (p q : Petrol) : Prop :=
  p.ron ≤ q.ron ∧ p.mon ≤ q.mon ∧ q.vapourPressure ≤ p.vapourPressure ∧
    p.evap100 ≤ q.evap100 ∧ p.evap150 ≤ q.evap150 ∧ q.olefins ≤ p.olefins ∧
    q.aromatics ≤ p.aromatics ∧ q.benzene ≤ p.benzene ∧ q.oxygen ≤ p.oxygen ∧
    q.methanol ≤ p.methanol ∧ q.ethanol ≤ p.ethanol ∧ q.isoPropyl ≤ p.isoPropyl ∧
    q.tertButyl ≤ p.tertButyl ∧ q.isoButyl ≤ p.isoButyl ∧ q.ethers ≤ p.ethers ∧
    q.otherOxygenates ≤ p.otherOxygenates ∧ q.sulphur ≤ p.sulphur ∧ q.lead ≤ p.lead

/-- Annex I: limits `L'` are at least as permissive as `L` on every parameter. -/
def PetrolLimits.Looser (L L' : PetrolLimits) : Prop :=
  VapourLooser L.maxVapour L'.maxVapour ∧
  (L'.minRon ≤ L.minRon ∧ L'.minMon ≤ L.minMon ∧ L'.minEvap100 ≤ L.minEvap100 ∧
    L'.minEvap150 ≤ L.minEvap150 ∧ L.maxOlefins ≤ L'.maxOlefins ∧
    L.maxAromatics ≤ L'.maxAromatics ∧ L.maxBenzene ≤ L'.maxBenzene ∧
    L.maxOxygen ≤ L'.maxOxygen ∧ L.maxMethanol ≤ L'.maxMethanol ∧
    L.maxEthanol ≤ L'.maxEthanol ∧ L.maxIsoPropyl ≤ L'.maxIsoPropyl ∧
    L.maxTertButyl ≤ L'.maxTertButyl ∧ L.maxIsoButyl ≤ L'.maxIsoButyl ∧
    L.maxEthers ≤ L'.maxEthers ∧ L.maxOtherOxygenates ≤ L'.maxOtherOxygenates ∧
    L.maxSulphur ≤ L'.maxSulphur ∧ L.maxLead ≤ L'.maxLead)

/-- Annex I, monotonicity in the fuel: a sample at least as good as a compliant one complies. -/
theorem meetsLimits_mono_sample {L : PetrolLimits} {p q : Petrol} (h : p.AtLeastAsGood q)
    (hp : meetsLimits L p = true) : meetsLimits L q = true := by
  unfold Petrol.AtLeastAsGood at h
  simp only [meetsLimits, Bool.and_eq_true, numericOk, decide_eq_true_eq] at hp ⊢
  exact ⟨vapourWithin_mono_value _ h.2.2.1 hp.1, by omega⟩

/-- Annex I, monotonicity in the limits: relaxing the limits keeps a sample compliant. -/
theorem meetsLimits_mono_limits {L L' : PetrolLimits} {p : Petrol} (h : L.Looser L')
    (hp : meetsLimits L p = true) : meetsLimits L' p = true := by
  unfold PetrolLimits.Looser at h
  simp only [meetsLimits, Bool.and_eq_true, numericOk, decide_eq_true_eq] at hp ⊢
  exact ⟨vapourWithin_mono_limit h.1 hp.1, by omega⟩

/-- Art. 3(4) and Annex I, note 5: the vapour pressure derogation in effect, if any. The two
    derogations of Art. 3(4) are mutually exclusive (second subparagraph). -/
inductive VapourDerogation where
  | none
  | lowTemperature
  | ethanolWaiver
  deriving DecidableEq, Repr

/-- Art. 3 and Annex I: the circumstances that fix the applicable petrol limits. -/
structure PetrolContext where
  /-- Member State where the petrol is placed on the market. -/
  state : MemberState
  /-- Annex I, note 3: regular grade permitted by the Member State and the petrol sold as such. -/
  regularGrade : Bool
  /-- Annex I, note 4: the day falls in the Member State's summer period. -/
  summer : Bool
  /-- Art. 3(4), (5): derogation in effect. -/
  derogation : VapourDerogation
  /-- Art. 3(4), second subparagraph: the ethanol used is a biofuel. -/
  ethanolIsBiofuel : Bool
  deriving DecidableEq, Repr

/-- Art. 3(4) and Annex I, note 5: the summer maximum vapour pressure in 0,01 kPa for petrol
    with bioethanol content `e` (0,1 % v/v): 60 kPa; 70 kPa under the low-temperature
    derogation; 60 kPa plus the Annex III waiver under the ethanol derogation. -/
def maxSummerVapour (ctx : PetrolContext) (e : Nat) : Nat :=
  match ctx.derogation with
  | .none => 6000
  | .lowTemperature => if lowSummerTemperature ctx.state then 7000 else 6000
  | .ethanolWaiver => if ctx.ethanolIsBiofuel then 6000 + vapourWaiver e else 6000

/-- Art. 3(4): the derogations only relax the 60 kPa limit. -/
theorem sixty_le_maxSummerVapour (ctx : PetrolContext) (e : Nat) :
    6000 ≤ maxSummerVapour ctx e := by
  unfold maxSummerVapour
  split
  · exact Nat.le_refl _
  · split <;> omega
  · split <;> omega

/-- Art. 3(4): the summer maximum never exceeds 70 kPa (the Annex III waiver is at most
    8,0 kPa). -/
theorem maxSummerVapour_le (ctx : PetrolContext) (e : Nat) : maxSummerVapour ctx e ≤ 7000 := by
  have := vapourWaiver_le e
  unfold maxSummerVapour
  split
  · omega
  · split <;> omega
  · split <;> omega

/-- Art. 3(4), first subparagraph: the 70 kPa derogation is only for Member States with low
    ambient summer temperatures. -/
theorem lowTemperature_only_listed (ctx : PetrolContext) (e : Nat)
    (hd : ctx.derogation = .lowTemperature) (hs : lowSummerTemperature ctx.state = false) :
    maxSummerVapour ctx e = 6000 := by
  simp [maxSummerVapour, hd, hs]

/-- Art. 3(2), Art. 3(4) and Annex I: the limits applicable in a given context to petrol with
    bioethanol content `e`. -/
def petrolLimits (ctx : PetrolContext) (e : Nat) : PetrolLimits :=
  { annexI with
    minRon := if ctx.regularGrade then 910 else 950
    minMon := if ctx.regularGrade then 810 else 850
    maxVapour := if ctx.summer then some (maxSummerVapour ctx e) else none }

/-- Art. 3(2): petrol may be placed on the market only if it complies with Annex I. -/
def petrolCompliant (ctx : PetrolContext) (p : Petrol) : Bool :=
  meetsLimits (petrolLimits ctx p.ethanol) p

/-- Art. 3(2), (4) and Annex I, notes 3 to 5: every context is at least as permissive as the
    premium summer limits without derogation. -/
theorem annexI_looser (ctx : PetrolContext) (e : Nat) : annexI.Looser (petrolLimits ctx e) := by
  refine ⟨?_, ?_⟩
  · simp only [petrolLimits, annexI]
    split
    · exact sixty_le_maxSummerVapour ctx e
    · trivial
  · by_cases hr : ctx.regularGrade = true <;> simp [petrolLimits, annexI, hr]

/-- Art. 3(2): petrol meeting the premium summer limits complies in every context. -/
theorem compliant_of_annexI (ctx : PetrolContext) (p : Petrol)
    (h : meetsLimits annexI p = true) : petrolCompliant ctx p = true :=
  meetsLimits_mono_limits (annexI_looser ctx p.ethanol) h

/-- Art. 3(2), monotonicity: with the same bioethanol content, a better sample complies. -/
theorem petrolCompliant_mono {ctx : PetrolContext} {p q : Petrol} (h : p.AtLeastAsGood q)
    (he : q.ethanol = p.ethanol) (hp : petrolCompliant ctx p = true) :
    petrolCompliant ctx q = true := by
  unfold petrolCompliant at *
  rw [he]
  exact meetsLimits_mono_sample h hp

/-- Art. 3(2), outside the ethanol derogation: compliance is monotone in the sample, whatever
    its bioethanol content. -/
theorem petrolCompliant_mono_noWaiver {ctx : PetrolContext} (hd : ctx.derogation ≠ .ethanolWaiver)
    {p q : Petrol} (h : p.AtLeastAsGood q) (hp : petrolCompliant ctx p = true) :
    petrolCompliant ctx q = true := by
  have hl : petrolLimits ctx q.ethanol = petrolLimits ctx p.ethanol := by
    cases hc : ctx.derogation with
    | ethanolWaiver => exact absurd hc hd
    | none => simp [petrolLimits, maxSummerVapour, hc]
    | lowTemperature => simp [petrolLimits, maxSummerVapour, hc]
  unfold petrolCompliant at *
  rw [hl]
  exact meetsLimits_mono_sample h hp

/-- Art. 3(2), (4), and Annex III: a realistic E5 summer sample used in the counterexample. -/
def e5Sample : Petrol :=
  { ron := 952, mon := 852, vapourPressure := 6700, evap100 := 500, evap150 := 820,
    olefins := 120, aromatics := 300, benzene := 8, oxygen := 18, methanol := 0, ethanol := 50,
    isoPropyl := 0, tertButyl := 0, isoButyl := 0, ethers := 0, otherOxygenates := 0,
    sulphur := 80, lead := 0 }

/-- Art. 3(4), second subparagraph: a Member State applying the ethanol derogation in summer. -/
def waiverContext : PetrolContext :=
  { state := .france, regularGrade := false, summer := true, derogation := .ethanolWaiver,
    ethanolIsBiofuel := true }

/-- Art. 3(4) and Annex III, counterexample: under the ethanol derogation compliance is not
    monotone. Lowering the bioethanol content from 5 % to 1 % (a sample at least as good on
    every parameter) lowers the waiver from 8,0 to 3,7 kPa, so 67 kPa no longer complies. -/
theorem ethanolWaiver_not_monotone :
    e5Sample.AtLeastAsGood { e5Sample with ethanol := 10 } ∧
    petrolCompliant waiverContext e5Sample = true ∧
    petrolCompliant waiverContext { e5Sample with ethanol := 10 } = false := by
  refine ⟨?_, by decide, by decide⟩
  unfold Petrol.AtLeastAsGood
  decide

/-- Art. 3(2), second subparagraph, and Art. 4(3): the sulphur maximum the outermost-region
    clauses allow, in 0,1 mg/kg. -/
def outermostSulphurMax : Nat := 100

/-- Arts. 3(2) and 4(3): the outermost-region clauses no longer relax the general limits
    (Annexes I and II already set 10 mg/kg). -/
theorem outermost_no_relaxation :
    outermostSulphurMax = annexI.maxSulphur ∧ outermostSulphurMax = 100 := ⟨rfl, rfl⟩

/-! ### Protection grade and leaded petrol -/

/-- Art. 3(3): the protection grade (at most 2,7 % m/m oxygen and 5 % v/v ethanol). -/
def protectionGrade (p : Petrol) : Bool := p.oxygen ≤ 27 && p.ethanol ≤ 50

/-- Art. 3(3): suppliers must market the protection grade until 2013, and later if the Member
    State considers it necessary. -/
def protectionGradeRequired (year : Nat) (extended : Bool) : Bool := year ≤ 2013 || extended

/-- Art. 3(3): the protection grade is within the Annex I oxygen and ethanol limits. -/
theorem protectionGrade_within_annexI (p : Petrol) (h : protectionGrade p = true) :
    p.oxygen ≤ annexI.maxOxygen ∧ p.ethanol ≤ annexI.maxEthanol := by
  simp only [protectionGrade, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [annexI]
  omega

/-- Art. 3(3): after 2013 the obligation exists only if the Member State extends it. -/
theorem protectionGrade_after_2013 (y : Nat) (hy : 2013 < y) (ext : Bool) :
    protectionGradeRequired y ext = ext := by
  simp [protectionGradeRequired]
  omega

/-- Art. 3(1), (6): leaded petrol (more than 0,005 g/l lead) may be marketed after the ban only
    in small quantities with at most 0,15 g/l lead and at most 0,03 % of total sales, for old
    vehicles of a characteristic nature through special interest groups. Lead in mg/l. -/
def leadedPermitted (leadMgPerL leadedSales totalSales : Nat) (oldVehicles specialGroups : Bool) :
    Bool :=
  leadMgPerL ≤ 150 && leadedSales * 10000 ≤ 3 * totalSales && oldVehicles && specialGroups

/-- Art. 3(6): the permitted share of leaded petrol is monotone: lower sales stay permitted. -/
theorem leadedPermitted_mono {l s s' t : Nat} {o g : Bool} (hs : s' ≤ s)
    (h : leadedPermitted l s t o g = true) : leadedPermitted l s' t o g = true := by
  simp only [leadedPermitted, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨⟨⟨h.1.1.1, Nat.le_trans (Nat.mul_le_mul_right _ hs) h.1.1.2⟩, h.1.2⟩, h.2⟩

/-! ### Summer period (Annex I, note 4) -/

/-- Annex I, note 4: the summer period chosen by a Member State for a year. -/
structure SummerPeriod where
  start : Date
  finish : Date
  deriving DecidableEq, Repr

/-- Annex I, note 4: latest permitted start of the summer period (1 May; 1 June in Member
    States with low ambient summer temperatures). -/
def latestStart (low : Bool) (y : Nat) : Date := if low then ⟨y, 6, 1⟩ else ⟨y, 5, 1⟩

/-- Annex I, note 4: earliest permitted end of the summer period (30 September; 31 August in
    Member States with low ambient summer temperatures). -/
def earliestEnd (low : Bool) (y : Nat) : Date := if low then ⟨y, 8, 31⟩ else ⟨y, 9, 30⟩

/-- Annex I, note 4: a summer period is valid if it starts no later and ends no earlier than
    the dates of the note. -/
def SummerPeriod.valid (s : SummerPeriod) (low : Bool) (y : Nat) : Bool :=
  s.start.toDays ≤ (latestStart low y).toDays && (earliestEnd low y).toDays ≤ s.finish.toDays

/-- Annex I, note 4: a day falls within the summer period. -/
def SummerPeriod.contains (s : SummerPeriod) (d : Date) : Bool :=
  s.start.toDays ≤ d.toDays && d.toDays ≤ s.finish.toDays

/-- Annex I, note 4: every valid summer period covers the core period between the latest start
    and the earliest end, so the 60 kPa limit always applies then. -/
theorem core_in_summer {s : SummerPeriod} {low : Bool} {y : Nat} {d : Date}
    (hs : s.valid low y = true) (h1 : (latestStart low y).toDays ≤ d.toDays)
    (h2 : d.toDays ≤ (earliestEnd low y).toDays) : s.contains d = true := by
  simp only [SummerPeriod.valid, SummerPeriod.contains, Bool.and_eq_true,
    decide_eq_true_eq] at hs ⊢
  omega

/-- Art. 3(4), (5): the first day on which a notified derogation may be applied if the
    Commission has raised no objection within six months of receiving all relevant
    information (period computed under Regulation 1182/71). -/
def derogationApplicableFrom (hol : List Date) (receipt : Date) : Date :=
  Date.ofDays (periodEnd hol receipt (.months 6) + 1)

/-! ## Diesel and gas oils (Art. 4 and Annex II) -/

/-- Annex II: a diesel sample. Units: cetane, density (kg/m3), temperature (°C) and
    percentages in tenths; sulphur in 0,1 mg/kg. -/
structure Diesel where
  cetane : Nat
  density : Nat
  t95 : Nat
  pah : Nat
  sulphur : Nat
  fame : Nat
  deriving DecidableEq, Repr

/-- Annex II: the limit values applicable to diesel. -/
structure DieselLimits where
  minCetane : Nat
  maxDensity : Nat
  maxT95 : Nat
  maxPah : Nat
  maxSulphur : Nat
  maxFame : Nat
  deriving DecidableEq, Repr

/-- Annex II (as amended by Directive 2023/2413): cetane 51,0, density 845,0 kg/m3, 95 %
    recovered at 360,0 °C, PAH 8,0 % m/m, sulphur 10,0 mg/kg, FAME 10,0 % v/v. -/
def annexII : DieselLimits :=
  { minCetane := 510, maxDensity := 8450, maxT95 := 3600, maxPah := 80, maxSulphur := 100,
    maxFame := 100 }

/-- Art. 4(1) and Annex II: a diesel sample meets a set of limits. -/
def dieselMeets (L : DieselLimits) (d : Diesel) : Bool :=
  decide (L.minCetane ≤ d.cetane ∧ d.density ≤ L.maxDensity ∧ d.t95 ≤ L.maxT95 ∧
    d.pah ≤ L.maxPah ∧ d.sulphur ≤ L.maxSulphur ∧ d.fame ≤ L.maxFame)

/-- Annex II: sample `e` is at least as good as `d` on every parameter. -/
def Diesel.AtLeastAsGood (d e : Diesel) : Prop :=
  d.cetane ≤ e.cetane ∧ e.density ≤ d.density ∧ e.t95 ≤ d.t95 ∧ e.pah ≤ d.pah ∧
    e.sulphur ≤ d.sulphur ∧ e.fame ≤ d.fame

/-- Annex II and Art. 7: limits `L'` are at least as permissive as `L`. -/
def DieselLimits.Looser (L L' : DieselLimits) : Prop :=
  L'.minCetane ≤ L.minCetane ∧ L.maxDensity ≤ L'.maxDensity ∧ L.maxT95 ≤ L'.maxT95 ∧
    L.maxPah ≤ L'.maxPah ∧ L.maxSulphur ≤ L'.maxSulphur ∧ L.maxFame ≤ L'.maxFame

/-- Helper for Art. 7: looseness of diesel limits is decidable. -/
instance (L L' : DieselLimits) : Decidable (L.Looser L') := by
  unfold DieselLimits.Looser; infer_instance

/-- Art. 4(1), monotonicity in the fuel: a sample at least as good as a compliant one
    complies. -/
theorem dieselMeets_mono_sample {L : DieselLimits} {d e : Diesel} (h : d.AtLeastAsGood e)
    (hd : dieselMeets L d = true) : dieselMeets L e = true := by
  unfold Diesel.AtLeastAsGood at h
  simp only [dieselMeets, decide_eq_true_eq] at hd ⊢
  omega

/-- Annex II, monotonicity in the limits: relaxing the limits keeps a sample compliant. -/
theorem dieselMeets_mono_limits {L L' : DieselLimits} {d : Diesel} (h : L.Looser L')
    (hd : dieselMeets L d = true) : dieselMeets L' d = true := by
  unfold DieselLimits.Looser at h
  simp only [dieselMeets, decide_eq_true_eq] at hd ⊢
  omega

/-- Art. 4(1), second subparagraph: diesel with a FAME content of up to 7 % (B7), which
    suppliers must place on the market. -/
def isB7 (d : Diesel) : Bool := d.fame ≤ 70

/-- Art. 4(1): B7 is within the Annex II FAME limit. -/
theorem b7_within_annexII (d : Diesel) (h : isB7 d = true) : d.fame ≤ annexII.maxFame := by
  simp only [isB7, decide_eq_true_eq] at h
  simp only [annexII]
  omega

/-- Art. 4(1) and Annex II: a realistic B10 diesel. -/
def b10Sample : Diesel :=
  { cetane := 530, density := 8350, t95 := 3500, pah := 40, sulphur := 70, fame := 100 }

/-- Art. 4(1), counterexample: B10 meets Annex II but does not satisfy the B7 supply
    obligation, so the obligation is not met by B10 alone. -/
theorem b10_meets_but_not_b7 : dieselMeets annexII b10Sample = true ∧ isB7 b10Sample = false :=
  by decide

/-- Art. 4(2): users of gas oils and of other liquid fuels covered by the sulphur rule. -/
inductive NonRoadUse where
  | nonRoadMachinery
  | tractor
  | inlandWaterwayVessel
  | recreationalCraft
  deriving DecidableEq, Repr

/-- Art. 4(2), first sentence: maximum sulphur content of gas oils for non-road use
    (10 mg/kg, in 0,1 mg/kg). -/
def gasOilMaxSulphur : Nat := 100

/-- Art. 4(2), first sentence: a gas oil for non-road use complies. -/
def gasOilCompliant (sulphur : Nat) : Bool := sulphur ≤ gasOilMaxSulphur

/-- Art. 4(2), second sentence: liquid fuels other than those gas oils may be used in inland
    waterway vessels and recreational craft only within the gas oil maximum; no limit is set
    there for other uses (see Assumptions). -/
def otherLiquidFuelAllowed : NonRoadUse → Nat → Bool
  | .inlandWaterwayVessel, s | .recreationalCraft, s => s ≤ gasOilMaxSulphur
  | _, _ => true

/-- Art. 4(2): for vessels and craft, other liquid fuels face exactly the gas oil limit. -/
theorem otherLiquidFuel_same_limit (s : Nat) :
    otherLiquidFuelAllowed .inlandWaterwayVessel s = gasOilCompliant s ∧
    otherLiquidFuelAllowed .recreationalCraft s = gasOilCompliant s := ⟨rfl, rfl⟩

/-! ## Exceptional events (Art. 7) -/

/-- Art. 7: a Commission authorisation of higher limit values in a Member State. -/
structure Art7Authorisation where
  /-- First day of application. -/
  start : Date
  /-- Duration in months. -/
  months : Nat
  /-- The authorised limit values for diesel. -/
  limits : DieselLimits
  deriving DecidableEq, Repr

/-- Art. 7, first paragraph: the authorisation is for higher limit values and for a period not
    exceeding six months. -/
def Art7Authorisation.lawful (a : Art7Authorisation) : Bool :=
  a.months ≤ 6 && decide (annexII.Looser a.limits)

/-- Art. 7: the authorisation applies on day `d`. -/
def Art7Authorisation.applies (a : Art7Authorisation) (d : Date) : Bool :=
  a.start.toDays ≤ d.toDays && d.toDays < (a.start.addMonths a.months).toDays

/-- Arts. 4(1) and 7: the diesel limits applicable on day `d`, given an optional lawful
    authorisation. -/
def effectiveDieselLimits (auth : Option Art7Authorisation) (d : Date) : DieselLimits :=
  match auth with
  | some a => if a.lawful && a.applies d then a.limits else annexII
  | none => annexII

/-- Art. 7: an authorisation only relaxes the limits, so diesel meeting Annex II complies on
    every day. -/
theorem compliant_under_art7 (auth : Option Art7Authorisation) (day : Date) (d : Diesel)
    (h : dieselMeets annexII d = true) : dieselMeets (effectiveDieselLimits auth day) d = true := by
  unfold effectiveDieselLimits
  split
  · rename_i a
    by_cases hc : (a.lawful && a.applies day) = true
    · simp only [hc, ↓reduceIte]
      simp only [Art7Authorisation.lawful, Bool.and_eq_true, decide_eq_true_eq] at hc
      exact dieselMeets_mono_limits hc.1.2 h
    · simp only [Bool.not_eq_true] at hc
      simp only [hc]; exact h
  · exact h

/-- Art. 7: an authorisation for more than six months is not lawful. -/
theorem art7_six_months (a : Art7Authorisation) (h : 6 < a.months) : a.lawful = false := by
  simp [Art7Authorisation.lawful]
  omega

/-- Art. 7, third paragraph: last day for a Member State to refer the decision to the Council
    (one month from notification). -/
def councilReferralDeadline (hol : List Date) (notified : Date) : Date :=
  periodEndDate hol notified (.months 1)

/-- Art. 7, fourth paragraph: last day for the Council to take a different decision (one month
    from referral). -/
def councilDecisionDeadline (hol : List Date) (referred : Date) : Date :=
  periodEndDate hol referred (.months 1)

/-- Helper for Arts. 3(5), 6 and 7: a period of months ends no earlier than its event. -/
theorem le_periodEnd_months (hol : List Date) {d : Date} (hd : d.Valid) (n : Nat) :
    d.toDays ≤ periodEnd hol d (.months n) :=
  Nat.le_trans (Date.toDays_le_addMonths hd n) (lastDay_le_periodEnd hol d (.months n))

/-- Art. 7: the referral deadline does not precede notification. -/
theorem referral_after_notification (hol : List Date) {n : Date} (hn : n.Valid) :
    n.toDays ≤ (councilReferralDeadline hol n).toDays := by
  simp only [councilReferralDeadline, periodEndDate, Date.toDays_ofDays]
  exact le_periodEnd_months hol hn 1

/-- Art. 7: a referral made on the last day leaves the Council a deadline after the referral
    deadline (deadlines in order). -/
theorem council_after_referral (hol : List Date) (n : Date) :
    (councilReferralDeadline hol n).toDays ≤
      (councilDecisionDeadline hol (councilReferralDeadline hol n)).toDays := by
  simp only [councilDecisionDeadline]
  exact referral_after_notification hol (Date.ofDays_valid _)

/-! ## Free circulation and stricter specifications (Arts. 5 and 6) -/

/-- Arts. 5 and 6: kinds of national measures on fuels. -/
inductive NationalMeasure where
  /-- Art. 5: prohibiting or restricting fuels that comply with the Directive. -/
  | banCompliantFuel
  /-- Art. 6(1): stricter environmental specifications in a specific area; the flag records a
      favourable Commission decision under Art. 6(6). -/
  | stricterSpecInArea (approved : Bool)
  /-- C-251/14: an additional quality requirement that is not a health or environmental
      specification (e.g. flash point). -/
  | nonEnvironmentalRequirement
  /-- C-26/11: an annual biofuel blending obligation; the flag records that its percentages
      comply with the Directive's maximum limits. -/
  | biofuelQuota (withinLimits : Bool)
  deriving DecidableEq, Repr

/-- Arts. 5 and 6, read with C-26/11 and C-251/14: the measure is compatible with the
    Directive. -/
def measurePermitted : NationalMeasure → Bool
  | .banCompliantFuel => false
  | .stricterSpecInArea approved => approved
  | .nonEnvironmentalRequirement => true
  | .biofuelQuota withinLimits => withinLimits

/-- Art. 5: a Member State may never ban compliant fuels outright. -/
theorem art5_no_ban : measurePermitted .banCompliantFuel = false := rfl

/-- Art. 6(1): the grounds for stricter specifications in a specific area (an agglomeration
    or a sensitive area, with serious and recurrent atmospheric or ground water pollution). -/
def art6Grounds (specificArea seriousRecurrentPollution : Bool) : Bool :=
  specificArea && seriousRecurrentPollution

/-- Art. 6(5): end of the two-month period for Member States' comments, from the Commission's
    provision of information. -/
def art6CommentsEnd (hol : List Date) (provided : Date) : Date :=
  periodEndDate hol provided (.months 2)

/-- Art. 6(6): the Commission decides within three months after the date on which the Member
    States submitted their comments. -/
def art6DecisionDeadline (hol : List Date) (commentsSubmitted : Date) : Date :=
  periodEndDate hol commentsSubmitted (.months 3)

/-- Art. 6(5), (6): with comments on the last day, the decision deadline follows the comment
    deadline. -/
theorem art6_order (hol : List Date) (provided : Date) :
    (art6CommentsEnd hol provided).toDays ≤
      (art6DecisionDeadline hol (art6CommentsEnd hol provided)).toDays := by
  simp only [art6DecisionDeadline, periodEndDate, Date.toDays_ofDays]
  exact le_periodEnd_months hol (Date.ofDays_valid _) 3

/-! ## Monitoring, metallic additives, reports (Arts. 8 to 10a) -/

/-- Art. 8(3): the annual fuel quality report on calendar year `y` is due by 31 August of the
    following year. -/
def qualityReportDeadline (y : Nat) : Date := ⟨y + 1, 8, 31⟩

/-- Art. 8a(2): MMT limit applies from 1 January 2011. -/
def mmtStart : Date := ⟨2011, 1, 1⟩
/-- Art. 8a(2): stricter MMT limit applies from 1 January 2014. -/
def mmtStricter : Date := ⟨2014, 1, 1⟩

/-- Helper for Art. 8a(2): the two dates are in order. -/
theorem mmt_dates : mmtStart.toDays < mmtStricter.toDays := by decide

/-- Art. 8a(2): MMT content (mg manganese per litre) allowed on day `d`: no limit before 2011,
    6 mg/l from 1 January 2011, 2 mg/l from 1 January 2014. -/
def mmtOk (d : Date) (mn : Nat) : Bool :=
  if d.toDays < mmtStart.toDays then true
  else if d.toDays < mmtStricter.toDays then mn ≤ 6 else mn ≤ 2

/-- Art. 8a(2): the MMT limit only tightens over time; what is allowed later was allowed
    earlier. -/
theorem mmtOk_antitone {d d' : Date} (h : d.toDays ≤ d'.toDays) {mn : Nat}
    (hm : mmtOk d' mn = true) : mmtOk d mn = true := by
  have hs := mmt_dates
  unfold mmtOk at *
  by_cases h1 : d.toDays < mmtStart.toDays
  · simp [h1]
  · have h3 : ¬ d'.toDays < mmtStart.toDays := by omega
    by_cases h2 : d.toDays < mmtStricter.toDays <;>
      by_cases h4 : d'.toDays < mmtStricter.toDays <;>
      simp only [h1, h2, h3, h4, ↓reduceIte, decide_eq_true_eq] at hm ⊢ <;> omega

/-- Art. 8a(4), (5): the label text required where fuel with metallic additives is made
    available to consumers. -/
def metallicLabel (hasMetallicAdditives : Bool) : Option String :=
  if hasMetallicAdditives then some "Contains metallic additives" else none

/-- Art. 9: the `k`-th Commission report (k = 0 is the first, by 31 December 2012; then every
    three years). -/
def commissionReport (k : Nat) : Date := ⟨2012 + 3 * k, 12, 31⟩

/-- Art. 10a(2): start of the delegation (5 October 2015). -/
def delegationStart : Date := ⟨2015, 10, 5⟩

/-- Art. 10a(2): the delegation runs for five years from 5 October 2015 (no tacit extension is
    in the text). -/
def delegationEnd : Date := delegationStart.addMonths 60

/-- Art. 10a(2): the delegation period ended on 5 October 2020. -/
theorem delegationEnd_eq : delegationEnd = ⟨2020, 10, 5⟩ := by decide

/-- Art. 10a(5): end of the objection period to a delegated act (two months from notification,
    extended by two months at the initiative of Parliament or Council). -/
def objectionPeriodEnd (hol : List Date) (notified : Date) (extended : Bool) : Date :=
  periodEndDate hol notified (.months (if extended then 4 else 2))

/-- Art. 10(2): an adaptation of analytical methods or waivers may not change the limit values;
    as a check, the adapted Annex I limits must equal the original ones. -/
def adaptationLawful (before after : PetrolLimits) : Bool := before == after

/-- Art. 16 of 31998L0070: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art16Addressees : List String := ["Member States"]

end EuLaw.Energy.FuelQuality

import EuLawLean.Time.Calendar
import EuLawLean.Environment.Waste

/-!
# Council Directive 1999/31/EC on the landfill of waste (Landfill Directive)

Source: <https://eur-lex.europa.eu/eli/dir/1999/31/oj>, consolidated text 01999L0031-20240804
(CELLAR, <http://publications.europa.eu/resource/celex/01999L0031-20240804>), which includes
Regulations (EC) No 1882/2003 and 1137/2008, Council Directive 2011/97/EU (metallic mercury),
Directive (EU) 2018/850 (<https://eur-lex.europa.eu/eli/dir/2018/850/oj>; circular economy
package, transposition by 5 July 2020 under Art. 2(1) of that Directive) and Directive (EU)
2024/1785 (<https://eur-lex.europa.eu/eli/dir/2024/1785/oj>), which deleted Art. 1(2). CELLAR
lists no other act amending 31999L0031 on 11 December 2026 (query of
`resource_legal_amends_resource_legal`: 1882/2003, 1137/2008, 2011/97, 2018/850, 2024/1785).
The proposals CELLAR links as proposing to amend it (COM(2001) 789, COM(2007) 741, COM(2011)
299, COM(2014) 397, COM(2015) 594, COM(2022) 156) were adopted or withdrawn; none is pending.

The Directive was published in OJ L 182 of 16 July 1999 and entered into force on that day
(Art. 19). The "date laid down in Article 18(1)" is two years later, 16 July 2001; the original
deadlines of Arts. 5(1), 5(2), 5(3)(d) and 14 run from that date.

Modelled:
* the definitions of landfill (Art. 2(g)) and isolated settlement (Art. 2(r), including the
  outermost regions variant); the scope, the exclusions and the optional exemptions for small
  island and isolated settlement sites (Art. 3);
* the three classes of landfill (Art. 4) and the waste each class may receive (Art. 6);
* the biodegradable municipal waste targets of 75 %, 50 % and 35 % of 1995 levels with the
  four-year derogation (Art. 5(2)), the national strategy deadline (Art. 5(1));
* the waste not accepted (Art. 5(3)(a) to (f)), the 2030 endeavour for recyclable waste
  (Art. 5(3a)), the dilution ban (Art. 5(4));
* the 2035 municipal waste target of 10 % (Art. 5(5)), its postponement by up to five years
  (Art. 5(6) and Annex IV) with the 25 % floor (Art. 5(8)), the plan revision time limits
  (Art. 5(7)) and the review (Art. 5(9)); the calculation rules (Art. 5a) and the early warning
  report date (Art. 5b);
* permit conditions as inputs (Art. 8), the cost rule with at least 30 years of after-care
  (Art. 10), waste acceptance procedures (Art. 11), closure and after-care (Art. 13), existing
  landfills (Art. 14), the reporting deadline (Art. 15(1)), transposition and entry into force
  (Arts. 18 and 19).

Not modelled: the optional exemption of underground storage (Art. 3(5)), the permit
application and content (Arts. 7 and 9), monitoring in the operational
phase (Art. 12), the Commission's implementing powers and committee (Arts. 5a(4), 5c, 15(4) and
(5), 15a to 17), and the technical Annexes I to III (location, liners, acceptance testing,
metallic mercury, monitoring).

Art. 13 sets no fixed after-care period: the operator is responsible "for as long as may be
required by the competent authority" (Art. 13(c)). The 30-year figure is in Art. 10 only, as the
minimum period of after-care whose estimated costs the disposal price must cover.

Assumptions:
* Rates are in basis points (10000 = 100 %), weights in kilograms, amounts in euro cents.
* Calendar comparisons use `Date.key` (year, month, day lexicographically), which is the
  chronological order on valid dates (`Date.toDays_lt_of_key_lt`).
* Art. 5(2): the derogation may be used for each of points (a), (b) and (c) separately, each by
  at most four years; Art. 5(2), last subparagraph, then holds by construction
  (`bmwDeadline_c_at_most_four_years_late`).
* Art. 5(3)(b) and (c) refer to Annex III of Directive 91/689/EEC; by Art. 41 of Directive
  2008/98/EC those references are read as references to Annex III of that Directive, so H1
  (explosive), H2 (oxidising), H3 (highly flammable or flammable), H8 (corrosive) and H9
  (infectious) are the properties HP 1, HP 2, HP 3, HP 8 and HP 9 of `Waste.HP`. The properties
  recorded for a load are those it shows in the conditions of landfill.
* Art. 5(3)(c) is read as two limbs: infectious clinical waste from medical or veterinary
  establishments, or waste in category 14 of Annex I.A to Directive 91/689/EEC (an input).
* Art. 5(3)(f) applies from 5 July 2020, the transposition deadline of Directive (EU) 2018/850.
* Art. 5(5), (6) and (8): targets are measured per calendar year (Art. 5a(1)(a)); "by 2035" is
  the calendar year 2035, and the notification "at the latest 24 months before the deadline" is
  due by 31 December 2033 (deadline read as 31 December 2035). The strict reading (1 January
  2035, notification by 1 January 2033) is `postponementNotificationDeadlineStrict`.
* Art. 5(7) and Art. 11(1)(b): months are counted with `Date.addMonths` (end-of-month dates are
  clipped).
* Art. 6(b) is read as "a landfill for hazardous waste receives only hazardous waste that meets
  the Annex II criteria" (the reading confirmed by Annex II, point 4). Under the other reading,
  Art. 6(b) would only restrict where hazardous waste may go.
* Art. 15(1): "within 18 months of the end of the reporting year" is 30 June of the second
  following year.
-/

namespace EuLaw.Environment.Landfill

open EuLaw.Time

/-! ## Dates (Arts. 18 and 19) -/

/-- Art. 19: entry into force on the day of publication, OJ L 182 of 16 July 1999. -/
def entryIntoForce : Date := ⟨1999, 7, 16⟩

/-- Art. 18(1): transposition not later than two years after entry into force; the "date laid
    down in Article 18(1)". -/
def transpositionDate : Date := ⟨2001, 7, 16⟩

/-- Art. 18(1): the transposition date is two years after entry into force. -/
theorem transpositionDate_eq : transpositionDate = entryIntoForce.addMonths 24 := by decide

/-- Art. 18(1) and Art. 2(1) of Directive (EU) 2018/850: date from which the 2018 amendments
    (among them Art. 5(3)(f)) had to be applied. -/
def amendment2018Transposition : Date := ⟨2020, 7, 5⟩

/-! ## Definitions and scope (Arts. 2 and 3) -/

/-- Art. 2(g): purpose of a storage of waste, for the exclusions from the definition of
    landfill. -/
inductive StoragePurpose where
  /-- No storage: deposit of waste onto or into land. -/
  | none
  /-- Art. 2(g), second exclusion: storage prior to recovery or treatment. -/
  | priorToRecoveryOrTreatment
  /-- Art. 2(g), third exclusion: storage prior to disposal. -/
  | priorToDisposal
  deriving DecidableEq, Repr

/-- Art. 2(g): facts about a site. -/
structure Site where
  /-- Art. 2(g): waste disposal site for the deposit of waste onto or into land, including
      internal disposal sites and permanent sites used for temporary storage. -/
  depositOntoOrIntoLand : Bool
  /-- Art. 2(g), first exclusion: waste is unloaded to prepare its further transport for
      recovery, treatment or disposal elsewhere. -/
  transferFacility : Bool := false
  /-- Art. 2(g): purpose of the storage, if the site stores waste. -/
  storage : StoragePurpose := .none
  /-- Art. 2(g): duration of the storage, in months. -/
  storageMonths : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 2(g): the site is a landfill. Storage before recovery or treatment for less than three
    years (the general rule) and storage before disposal for less than one year are excluded. -/
def Site.isLandfill (s : Site) : Bool :=
  s.depositOntoOrIntoLand && !s.transferFacility &&
    match s.storage with
    | .none => true
    | .priorToRecoveryOrTreatment => 36 ≤ s.storageMonths
    | .priorToDisposal => 12 ≤ s.storageMonths

/-- Art. 3(2) and (3): activities excluded from the scope. -/
inductive Activity where
  /-- Art. 3(2), first indent: spreading of sludges on the soil for fertilisation or
      improvement. -/
  | sludgeSpreading
  /-- Art. 3(2), second indent: use of suitable inert waste in redevelopment, restoration,
      filling-in or construction in landfills. -/
  | inertWasteForConstruction
  /-- Art. 3(2), third indent: deposit of non-hazardous dredging sludges alongside small
      waterways or of non-hazardous sludges in surface water. -/
  | dredgingSludgeDeposit
  /-- Art. 3(3): management of waste from land-based extractive industries; the flag records
      that it falls within the scope of other Union legislative acts. -/
  | extractiveWaste (coveredByOtherUnionAct : Bool)
  /-- Any other deposit of waste. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(2) and (3): the activity is excluded from the scope. -/
def Activity.excluded : Activity → Bool
  | .sludgeSpreading => true
  | .inertWasteForConstruction => true
  | .dredgingSludgeDeposit => true
  | .extractiveWaste covered => covered
  | .other => false

/-- Art. 3(1) to (3): the Directive applies to any landfill as defined in Art. 2(g), except the
    excluded activities. -/
def inScope (s : Site) (a : Activity) : Bool := s.isLandfill && !a.excluded

/-- Art. 3(1): a site that is not a landfill is outside the scope whatever the activity. -/
theorem notLandfill_outOfScope (s : Site) (a : Activity) (h : s.isLandfill = false) :
    inScope s a = false := by
  simp [inScope, h]

/-- Art. 2(r): facts about a settlement. -/
structure Settlement where
  /-- Inhabitants per municipality or settlement. -/
  inhabitants : Nat
  /-- Area, in square kilometres (density = inhabitants / area). -/
  areaKm2 : Nat
  /-- Distance to the nearest urban agglomeration with at least 250 inhabitants per km². -/
  distanceKm : Nat
  /-- Art. 2(r), first definition: difficult road access to those agglomerations due to harsh
      meteorological conditions during a significant part of the year. -/
  difficultRoadAccess : Bool := false
  /-- Art. 2(r), second definition: no access by road. -/
  noRoadAccess : Bool := false
  /-- Art. 2(r), second definition: waste production in tonnes per year. -/
  wasteTonnesPerYear : Nat := 0
  /-- Art. 2(r), second definition: located in an outermost region (Art. 349 TFEU). -/
  outermostRegion : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(r), first definition: at most 500 inhabitants, at most five per km², and at least
    50 km from the nearest agglomeration or difficult road access. -/
def Settlement.isolatedGeneral (s : Settlement) : Bool :=
  s.inhabitants ≤ 500 && s.inhabitants ≤ 5 * s.areaKm2 &&
    (50 ≤ s.distanceKm || s.difficultRoadAccess)

/-- Art. 2(r), second definition (outermost regions): at most five inhabitants per km² and
    either at most 2 000 inhabitants or fewer than 5 000 with waste of at most 3 000 tonnes a
    year; at least 100 km from the nearest agglomeration and no access by road. -/
def Settlement.isolatedOutermost (s : Settlement) : Bool :=
  s.inhabitants ≤ 5 * s.areaKm2 &&
    (s.inhabitants ≤ 2000 || (s.inhabitants < 5000 && s.wasteTonnesPerYear ≤ 3000)) &&
    100 ≤ s.distanceKm && s.noRoadAccess

/-- Art. 2(r): isolated settlement; in an outermost region the Member State may decide to apply
    the second definition (`outermostOption`). -/
def Settlement.isolated (outermostOption : Bool) (s : Settlement) : Bool :=
  if s.outermostRegion && outermostOption then s.isolatedOutermost else s.isolatedGeneral

/-! ## Classes of landfill (Art. 4) -/

/-- Art. 4: each landfill is classified in one of three classes. -/
inductive LandfillClass where
  /-- Art. 4, first indent: landfill for hazardous waste. -/
  | hazardous
  /-- Art. 4, second indent: landfill for non-hazardous waste. -/
  | nonHazardous
  /-- Art. 4, third indent: landfill for inert waste. -/
  | inert
  deriving DecidableEq, Repr

/-- Art. 3(4): facts on a small site for the optional exemption. -/
structure SmallSite where
  /-- Art. 4: class of the landfill. -/
  cls : LandfillClass
  /-- Art. 3(4)(a): total capacity in tonnes. -/
  totalCapacityT : Nat
  /-- Art. 3(4)(a): annual intake in tonnes. -/
  annualIntakeT : Nat
  /-- Art. 3(4)(a): the site serves an island, is its only landfill, and receives only waste
      generated on that island. -/
  onlyLandfillServingIsland : Bool := false
  /-- Art. 3(4)(b): the site is in an isolated settlement (Art. 2(r)) and receives only waste
      generated by it. -/
  onlyServesIsolatedSettlement : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(4): the Member State may exempt the site from Arts. 6(d), 7(i), 8(a)(iv), 10, 11(1)(a)
    to (c), 12(a) and (c) and parts of the Annexes: non-hazardous or inert landfills of at most
    15 000 tonnes total capacity or 1 000 tonnes annual intake serving an island, or serving an
    isolated settlement. -/
def SmallSite.exemptible (s : SmallSite) : Bool :=
  s.cls != .hazardous &&
    ((s.onlyLandfillServingIsland && (s.totalCapacityT ≤ 15000 || s.annualIntakeT ≤ 1000)) ||
      s.onlyServesIsolatedSettlement)

/-- Art. 3(4): a landfill for hazardous waste can never be exempted. -/
theorem hazardous_not_exemptible (s : SmallSite) (h : s.cls = .hazardous) :
    s.exemptible = false := by
  simp [SmallSite.exemptible, h]

/-! ## Biodegradable municipal waste (Art. 5(1) and (2)) -/

/-- Art. 5(1): national strategy not later than two years after the date in Art. 18(1). -/
def nationalStrategyDeadline : Date := ⟨2003, 7, 16⟩

/-- Art. 5(2)(a) to (c): the three biodegradable municipal waste targets. -/
inductive BmwTarget where
  /-- Art. 5(2)(a): 75 % after five years. -/
  | a
  /-- Art. 5(2)(b): 50 % after eight years. -/
  | b
  /-- Art. 5(2)(c): 35 % after 15 years. -/
  | c
  deriving DecidableEq, Repr

/-- Art. 5(2)(a) to (c): years after the date in Art. 18(1). -/
def BmwTarget.years : BmwTarget → Nat
  | .a => 5
  | .b => 8
  | .c => 15

/-- Art. 5(2)(a) to (c): maximum biodegradable municipal waste landfilled, as a share of that
    produced in 1995 (or the latest earlier year with Eurostat data), by weight. -/
def BmwTarget.capBp : BmwTarget → Nat
  | .a => 7500
  | .b => 5000
  | .c => 3500

/-- Art. 5(2), second subparagraph: deadline of a target with a postponement of `delay` years
    (counted at most four). The base date is 16 July 2001 (Art. 18(1)). -/
def BmwTarget.deadline (t : BmwTarget) (delay : Nat) : Date :=
  ⟨2001 + t.years + min delay 4, 7, 16⟩

/-- Art. 5(2), second subparagraph: eligibility for the derogation: more than 80 % of collected
    municipal waste landfilled in 1995 (or the latest earlier year with Eurostat data). -/
def bmwDerogationEligible (landfilled1995Bp : Nat) : Bool := 8000 < landfilled1995Bp

/-- Art. 5(2), second subparagraph: postponements of points (a), (b) and (c), in years. -/
structure BmwDerogation where
  /-- Postponement of Art. 5(2)(a). -/
  a : Nat := 0
  /-- Postponement of Art. 5(2)(b). -/
  b : Nat := 0
  /-- Postponement of Art. 5(2)(c). -/
  c : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 5(2), second and third subparagraphs: the postponements are lawful: none, or for an
    eligible Member State at most four years each. -/
def BmwDerogation.valid (eligible : Bool) (p : BmwDerogation) : Bool :=
  (p.a == 0 && p.b == 0 && p.c == 0) || (eligible && p.a ≤ 4 && p.b ≤ 4 && p.c ≤ 4)

/-- Art. 5(2): cap imposed by one target on a date (10000 = no cap yet). -/
def BmwTarget.capOn (t : BmwTarget) (delay : Nat) (d : Date) : Nat :=
  if (t.deadline delay).key ≤ d.key then t.capBp else 10000

/-- Art. 5(2): the binding cap on a date: the lowest of the applicable targets. -/
def bmwCapBp (p : BmwDerogation) (d : Date) : Nat :=
  min (BmwTarget.a.capOn p.a d) (min (BmwTarget.b.capOn p.b d) (BmwTarget.c.capOn p.c d))

/-- Art. 5(2): biodegradable municipal waste landfilled is within the cap, relative to the 1995
    reference amount. -/
def bmwTargetMet (p : BmwDerogation) (d : Date) (landfilledKg reference1995Kg : Nat) : Bool :=
  landfilledKg * 10000 ≤ bmwCapBp p d * reference1995Kg

/-- Art. 5(2)(a) to (c): the targets are strictly ordered, 75 % > 50 % > 35 %. -/
theorem bmwTargets_ordered :
    BmwTarget.c.capBp < BmwTarget.b.capBp ∧ BmwTarget.b.capBp < BmwTarget.a.capBp ∧
      BmwTarget.a.capBp < 10000 := by decide

/-- Art. 5(2)(a) to (c): without derogation the deadlines are 16 July 2006, 2009 and 2016. -/
theorem bmwDeadlines :
    BmwTarget.a.deadline 0 = ⟨2006, 7, 16⟩ ∧ BmwTarget.b.deadline 0 = ⟨2009, 7, 16⟩ ∧
      BmwTarget.c.deadline 0 = ⟨2016, 7, 16⟩ := by decide

/-- Art. 5(2), last subparagraph: the 35 % target is never due later than four years after the
    date in Art. 5(2)(c), i.e. 16 July 2020. -/
theorem bmwDeadline_c_at_most_four_years_late (delay : Nat) :
    (BmwTarget.c.deadline delay).key ≤ (⟨2020, 7, 16⟩ : Date).key := by
  simp only [BmwTarget.deadline, BmwTarget.years, Date.key]
  omega

/-- Helper for Art. 5(2): every cap is at most 100 %. -/
theorem BmwTarget.capBp_le (t : BmwTarget) : t.capBp ≤ 10000 := by cases t <;> decide

/-- Art. 5(2): the cap of one target never rises over time. -/
theorem BmwTarget.capOn_antitone (t : BmwTarget) (delay : Nat) {d d' : Date}
    (h : d.key ≤ d'.key) : t.capOn delay d' ≤ t.capOn delay d := by
  have hc := t.capBp_le
  unfold BmwTarget.capOn
  by_cases h1 : (t.deadline delay).key ≤ d.key
  · have h2 : (t.deadline delay).key ≤ d'.key := Nat.le_trans h1 h
    simp [h1, h2]
  · by_cases h2 : (t.deadline delay).key ≤ d'.key
    · simp [h1, h2, hc]
    · simp [h1, h2]

/-- Art. 5(2): the binding cap never rises over time (the targets are monotone). -/
theorem bmwCapBp_antitone (p : BmwDerogation) {d d' : Date} (h : d.key ≤ d'.key) :
    bmwCapBp p d' ≤ bmwCapBp p d := by
  have ha := BmwTarget.a.capOn_antitone p.a h
  have hb := BmwTarget.b.capOn_antitone p.b h
  have hc := BmwTarget.c.capOn_antitone p.c h
  unfold bmwCapBp
  omega

/-- Art. 5(2): a result that meets the cap on a date also meets it on every earlier date. -/
theorem bmwTargetMet_earlier (p : BmwDerogation) {d d' : Date} {l r : Nat}
    (h : d.key ≤ d'.key) (hm : bmwTargetMet p d' l r = true) : bmwTargetMet p d l r = true := by
  simp only [bmwTargetMet, decide_eq_true_eq] at *
  exact Nat.le_trans hm (Nat.mul_le_mul_right _ (bmwCapBp_antitone p h))

/-- Art. 5(2): once all three deadlines have passed, the cap is 35 %. -/
theorem bmwCap_final (p : BmwDerogation) {d : Date} (h : (⟨2020, 7, 16⟩ : Date).key ≤ d.key) :
    bmwCapBp p d = 3500 := by
  have hd : 20200716 ≤ d.key := h
  have ha : (BmwTarget.a.deadline p.a).key ≤ d.key := by
    show (2001 + 5 + min p.a 4) * 10000 + 7 * 100 + 16 ≤ d.key; omega
  have hb : (BmwTarget.b.deadline p.b).key ≤ d.key := by
    show (2001 + 8 + min p.b 4) * 10000 + 7 * 100 + 16 ≤ d.key; omega
  have hc : (BmwTarget.c.deadline p.c).key ≤ d.key := by
    show (2001 + 15 + min p.c 4) * 10000 + 7 * 100 + 16 ≤ d.key; omega
  simp [bmwCapBp, BmwTarget.capOn, ha, hb, hc, BmwTarget.capBp]

/-! ## Waste not accepted (Art. 5(3), (3a) and (4)) -/

/-- Art. 5(3)(d): used tyres. -/
inductive TyreForm where
  /-- Not a tyre. -/
  | none
  /-- Whole used tyres. -/
  | whole
  /-- Whole used tyres used as engineering material (excluded from the ban). -/
  | wholeEngineering
  /-- Shredded used tyres. -/
  | shredded
  deriving DecidableEq, Repr

/-- Art. 5(3)(d): whole used tyres not accepted from two years after the date in Art. 18(1). -/
def wholeTyreBan : Date := ⟨2003, 7, 16⟩

/-- Art. 5(3)(d): shredded used tyres not accepted from five years after the date in
    Art. 18(1). -/
def shreddedTyreBan : Date := ⟨2006, 7, 16⟩

/-- Arts. 5(3) and 6: facts about a load of waste offered to a landfill. -/
structure WasteLoad where
  /-- Art. 5(3)(a) and Art. 2(q): liquid waste, including waste waters, excluding sludge. -/
  liquid : Bool := false
  /-- Art. 5(3)(b) and (c), Art. 6: hazardous properties (Annex III to Directive 2008/98/EC)
      shown in the conditions of landfill. -/
  properties : List Waste.HP := []
  /-- Art. 5(3)(c): hospital or other clinical waste from medical or veterinary
      establishments. -/
  clinical : Bool := false
  /-- Art. 5(3)(c): waste in category 14 of Annex I.A to Directive 91/689/EEC. -/
  category14 : Bool := false
  /-- Art. 5(3)(d): tyre form. -/
  tyre : TyreForm := .none
  /-- Art. 5(3)(d): bicycle tyres or tyres with an outside diameter above 1 400 mm. -/
  bicycleOrLargeTyre : Bool := false
  /-- Art. 5(3)(e): the waste fulfils the acceptance criteria determined under Annex II. -/
  meetsAnnexII : Bool := true
  /-- Art. 5(3)(f): separately collected for preparing for re-use and recycling (Arts. 11(1)
      and 22 of Directive 2008/98/EC). -/
  separatelyCollected : Bool := false
  /-- Art. 5(3)(f): residue of subsequent treatment of separately collected waste for which
      landfilling delivers the best environmental outcome (Art. 4 of Directive 2008/98/EC). -/
  residueBestOutcome : Bool := false
  /-- Art. 5(4): the waste was diluted or mixed solely to meet the acceptance criteria. -/
  diluted : Bool := false
  /-- Art. 2(e): inert waste. -/
  inert : Bool := false
  /-- Art. 6(c)(i): municipal waste. -/
  municipal : Bool := false
  /-- Art. 6(c)(iii): stable, non-reactive hazardous waste with leaching behaviour equivalent to
      non-hazardous waste. -/
  stableNonReactive : Bool := false
  /-- Art. 6(a): the waste has been subject to treatment. -/
  treated : Bool := false
  /-- Art. 6(a): inert waste for which treatment is not technically feasible, or waste whose
      treatment does not contribute to the objectives of Art. 1. -/
  treatmentExempt : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(3)(b): explosive, corrosive, oxidising, highly flammable or flammable (HP 1, HP 8,
    HP 2, HP 3). -/
def WasteLoad.reactive (w : WasteLoad) : Bool :=
  w.properties.contains .hp1 || w.properties.contains .hp2 || w.properties.contains .hp3 ||
    w.properties.contains .hp8

/-- Art. 5(3)(c): infectious clinical waste (HP 9) or waste in category 14. -/
def WasteLoad.infectiousClinical (w : WasteLoad) : Bool :=
  (w.clinical && w.properties.contains .hp9) || w.category14

/-- Art. 5(3)(d): the tyre ban applies on the date. -/
def WasteLoad.tyreBanned (w : WasteLoad) (d : Date) : Bool :=
  match w.tyre with
  | .whole => !w.bicycleOrLargeTyre && wholeTyreBan.key ≤ d.key
  | .shredded => !w.bicycleOrLargeTyre && shreddedTyreBan.key ≤ d.key
  | .wholeEngineering => false
  | .none => false

/-- Art. 5(3)(f): separately collected waste, unless a treatment residue for which landfilling
    is the best environmental outcome; from 5 July 2020 (assumption). -/
def WasteLoad.separateCollectionBanned (w : WasteLoad) (d : Date) : Bool :=
  w.separatelyCollected && !w.residueBestOutcome && amendment2018Transposition.key ≤ d.key

/-- Art. 5(3)(a) to (f): the load belongs to a category not to be accepted in any landfill. -/
def WasteLoad.banned (w : WasteLoad) (d : Date) : Bool :=
  w.liquid || w.reactive || w.infectiousClinical || w.tyreBanned d || !w.meetsAnnexII ||
    w.separateCollectionBanned d

/-- Art. 6(b) to (d): the class of landfill may receive the waste. -/
def WasteLoad.classAdmits (w : WasteLoad) : LandfillClass → Bool
  | .hazardous => Waste.isHazardous w.properties
  | .nonHazardous => w.municipal || !Waste.isHazardous w.properties || w.stableNonReactive
  | .inert => w.inert

/-- Arts. 5(3), 5(4) and 6: the load may be accepted at a landfill of the class on the date: not
    banned, not diluted, treated (or exempt from treatment) and admitted by the class. -/
def accepted (c : LandfillClass) (w : WasteLoad) (d : Date) : Bool :=
  !w.banned d && !w.diluted && (w.treated || w.treatmentExempt) && w.classAdmits c

/-- Art. 5(3): banned waste is never accepted, at any class of landfill. -/
theorem banned_never_accepted (c : LandfillClass) (w : WasteLoad) (d : Date)
    (h : w.banned d = true) : accepted c w d = false := by
  simp [accepted, h]

/-- Art. 5(3)(a): liquid waste is never accepted. -/
theorem liquid_never_accepted (c : LandfillClass) (w : WasteLoad) (d : Date)
    (h : w.liquid = true) : accepted c w d = false :=
  banned_never_accepted c w d (by simp [WasteLoad.banned, h])

/-- Art. 5(4): diluted waste is never accepted. -/
theorem diluted_never_accepted (c : LandfillClass) (w : WasteLoad) (d : Date)
    (h : w.diluted = true) : accepted c w d = false := by
  simp [accepted, h]

/-- Art. 5(3)(d): from 16 July 2003 a whole used tyre (not a bicycle or large tyre, not used as
    engineering material) is never accepted. -/
theorem wholeTyre_never_accepted (c : LandfillClass) (w : WasteLoad) (d : Date)
    (ht : w.tyre = .whole) (hb : w.bicycleOrLargeTyre = false) (hd : wholeTyreBan.key ≤ d.key) :
    accepted c w d = false :=
  banned_never_accepted c w d (by simp [WasteLoad.banned, WasteLoad.tyreBanned, ht, hb, hd])

/-- Art. 6(d): an inert waste landfill accepts only inert waste. -/
theorem inertLandfill_only_inert (w : WasteLoad) (d : Date) (h : accepted .inert w d = true) :
    w.inert = true := by
  simp [accepted, WasteLoad.classAdmits] at h
  exact h.2

/-- Art. 6(a): untreated waste not exempt from treatment is never accepted. -/
theorem untreated_never_accepted (c : LandfillClass) (w : WasteLoad) (d : Date)
    (ht : w.treated = false) (he : w.treatmentExempt = false) : accepted c w d = false := by
  simp [accepted, ht, he]

/-- Art. 6(c): hazardous waste reaches a non-hazardous landfill only as municipal waste or as
    stable, non-reactive waste. -/
theorem hazardous_in_nonHazardous (w : WasteLoad) (d : Date)
    (hh : Waste.isHazardous w.properties = true) (h : accepted .nonHazardous w d = true) :
    w.municipal = true ∨ w.stableNonReactive = true := by
  simp [accepted, WasteLoad.classAdmits, hh] at h
  rcases h.2 with h1 | h1
  · exact Or.inl h1
  · exact Or.inr h1

/-- Arts. 5 and 6, non-vacuity: treated municipal waste is accepted at a non-hazardous landfill
    in 2026. -/
theorem accepted_witness :
    accepted .nonHazardous { municipal := true, treated := true } ⟨2026, 1, 1⟩ = true := by
  decide

/-- Art. 5(3)(d), counterexample to "used tyres are never accepted": a whole used tyre was still
    acceptable before 16 July 2003, and a bicycle tyre is outside the ban altogether. -/
theorem tyre_ban_counterexample :
    accepted .nonHazardous { tyre := .whole, treated := true } ⟨2003, 7, 15⟩ = true ∧
      accepted .nonHazardous { tyre := .whole, treated := true } ⟨2003, 7, 16⟩ = false ∧
      accepted .nonHazardous { tyre := .shredded, bicycleOrLargeTyre := true, treated := true }
        ⟨2026, 1, 1⟩ = true := by
  decide

/-- Art. 5(3a): from 2030 Member States shall endeavour that waste suitable for recycling or
    other recovery is not accepted, except where landfilling is the best environmental outcome. -/
def recoveryEndeavourApplies (year : Nat) (suitableForRecovery bestOutcome : Bool) : Bool :=
  2030 ≤ year && suitableForRecovery && !bestOutcome

/-- Art. 5(3a), counterexample to "recyclable waste is banned from 2030": the endeavour is not a
    ban under Art. 5(3); recyclable municipal waste that was not separately collected is still
    acceptable in 2030. -/
theorem recoveryEndeavour_not_a_ban :
    recoveryEndeavourApplies 2030 true false = true ∧
      accepted .nonHazardous { municipal := true, treated := true } ⟨2030, 6, 1⟩ = true := by
  decide

/-! ## Municipal waste landfilling target (Art. 5(5) to (9), Art. 5a, Art. 5b) -/

/-- Art. 5(5): reference year of the 10 % target. -/
def municipalTargetYear : Nat := 2035

/-- Art. 5(5), (6) and (8): the maximum share of municipal waste generated that may be
    landfilled in a calendar year, with a postponement of `delay` years (counted at most five):
    10 % from 2035 (or from the postponed year), 25 % from 2035 to the postponed year, no cap
    before 2035 (10000). -/
def municipalCapBp (delay year : Nat) : Nat :=
  if 2035 + min delay 5 ≤ year then 1000
  else if 2035 ≤ year then 2500
  else 10000

/-- Art. 5(6)(a): eligibility for postponement: more than 60 % of municipal waste generated in
    2013 landfilled (Joint Questionnaire of the OECD and Eurostat). -/
def postponementEligible (landfilled2013Bp : Nat) : Bool := 6000 < landfilled2013Bp

/-- Art. 5(6)(b): notification at the latest 24 months before the deadline of Art. 5(5), read as
    31 December 2035. -/
def postponementNotificationDeadline : Date := ⟨2033, 12, 31⟩

/-- Art. 5(6)(b), strict reading: deadline of Art. 5(5) read as 1 January 2035. -/
def postponementNotificationDeadlineStrict : Date := ⟨2033, 1, 1⟩

/-- Art. 5(6) and Annex IV: the postponement is available: eligible, notified in time, with an
    implementation plan containing the Annex IV elements. -/
def postponementAvailable (landfilled2013Bp : Nat) (notified : Date) (annexIVPlan : Bool) : Bool :=
  postponementEligible landfilled2013Bp && notified.key ≤ postponementNotificationDeadline.key &&
    annexIVPlan

/-- Art. 5(6): the postponement in effect: the requested years (at most five) if available,
    otherwise none. -/
def effectiveDelay (requested : Nat) (available : Bool) : Nat :=
  if available then min requested 5 else 0

/-- Art. 5(7): the Commission may request a revision within three months of receipt of the
    plan. -/
def revisionRequestDeadline (planReceived : Date) : Date := planReceived.addMonths 3

/-- Art. 5(7): the revised plan is due within three months of receipt of the request. -/
def revisedPlanDeadline (requestReceived : Date) : Date := requestReceived.addMonths 3

/-- Art. 5(9): review of the 10 % target by 31 December 2024. -/
def reviewDeadline : Date := ⟨2024, 12, 31⟩

/-- Art. 5a(1) and (3): weights relevant to the calculation, in kilograms, for a calendar year
    (Art. 5a(1)(a)). -/
structure MunicipalData where
  /-- Art. 5a(1)(a): municipal waste generated. -/
  generatedKg : Nat
  /-- Art. 5a(1)(a): municipal waste directed to landfilling. -/
  landfilledKg : Nat := 0
  /-- Art. 5a(1)(b): waste from treatment prior to recycling or other recovery (sorting,
      mechanical biological treatment) subsequently landfilled. -/
  preTreatmentResidueKg : Nat := 0
  /-- Art. 5a(1)(c): municipal waste entering incineration disposal operations. -/
  incinerationDisposalKg : Nat := 0
  /-- Art. 5a(1)(c): waste from stabilisation of the biodegradable fraction, subsequently
      landfilled. -/
  stabilisationOutputKg : Nat := 0
  /-- Art. 5a(1)(d): waste from recycling or other recovery, subsequently landfilled (not
      counted). -/
  recoveryResidueKg : Nat := 0
  /-- Art. 5a(3): municipal waste collected in the Member State and shipped to another Member
      State or exported for landfilling. -/
  shippedForLandfillKg : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 5a(1)(a) to (d) and (3): municipal waste reported as landfilled. -/
def MunicipalData.reportedLandfilledKg (m : MunicipalData) : Nat :=
  m.landfilledKg + m.preTreatmentResidueKg + m.incinerationDisposalKg + m.stabilisationOutputKg +
    m.shippedForLandfillKg

/-- Arts. 5(5), 5(8) and 5a: the target for the calendar year is met. -/
def municipalTargetMet (delay year : Nat) (m : MunicipalData) : Bool :=
  m.reportedLandfilledKg * 10000 ≤ municipalCapBp delay year * m.generatedKg

/-- Art. 5(5) and (8): the cap never rises over the years. -/
theorem municipalCapBp_antitone (delay : Nat) {y y' : Nat} (h : y ≤ y') :
    municipalCapBp delay y' ≤ municipalCapBp delay y := by
  unfold municipalCapBp
  split <;> split <;> (try split) <;> (try split) <;> omega

/-- Art. 5(6): whatever the postponement, the 10 % cap applies from 2040 at the latest. -/
theorem municipalCap_2040 (delay : Nat) {year : Nat} (h : 2040 ≤ year) :
    municipalCapBp delay year = 1000 := by
  have : 2035 + min delay 5 ≤ year := by omega
  simp only [municipalCapBp, this, ↓reduceIte]

/-- Art. 5(8): with a postponement the interim cap from 2035 is 25 %; it is never above 25 %. -/
theorem municipalCap_2035_le (delay : Nat) {year : Nat} (h : 2035 ≤ year) :
    municipalCapBp delay year ≤ 2500 := by
  unfold municipalCapBp
  split <;> (try split) <;> omega

/-- Art. 5(5): without postponement the cap is 10 % from 2035. -/
theorem municipalCap_no_delay {year : Nat} (h : 2035 ≤ year) : municipalCapBp 0 year = 1000 := by
  have : 2035 + min 0 5 ≤ year := by omega
  simp only [municipalCapBp, this, ↓reduceIte]

/-- Art. 5(6) and (8): a five-year postponement gives exactly 25 % in 2035 to 2039. -/
theorem municipalCap_postponed {year : Nat} (h1 : 2035 ≤ year) (h2 : year < 2040) :
    municipalCapBp 5 year = 2500 := by
  have : ¬ 2035 + min 5 5 ≤ year := by omega
  simp only [municipalCapBp, this, h1, ↓reduceIte]

/-- Art. 5(6): a postponement never makes the cap stricter. -/
theorem municipalCap_postponement_relief (delay year : Nat) :
    municipalCapBp 0 year ≤ municipalCapBp delay year := by
  unfold municipalCapBp
  split <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- Art. 5(6): a postponement is in effect only for an eligible Member State, and never longer
    than five years. -/
theorem effectiveDelay_le (requested : Nat) (available : Bool) :
    effectiveDelay requested available ≤ 5 := by
  unfold effectiveDelay
  split <;> omega

/-- Art. 5(6)(a): a Member State that landfilled 60 % or less in 2013 cannot postpone. -/
theorem no_postponement_below_60 (l : Nat) (n : Date) (p : Bool) (h : l ≤ 6000) :
    postponementAvailable l n p = false := by
  have : ¬ 6000 < l := by omega
  simp [postponementAvailable, postponementEligible, this]

/-- Art. 5a(1)(d): waste from recycling or other recovery never counts as landfilled. -/
theorem recoveryResidue_not_counted (m : MunicipalData) (x : Nat) :
    ({ m with recoveryResidueKg := x } : MunicipalData).reportedLandfilledKg =
      m.reportedLandfilledKg := rfl

/-- Art. 5a(3): the same data after `x` kilograms landfilled at home are instead shipped to
    another Member State or exported for landfilling. -/
def MunicipalData.shipAbroad (m : MunicipalData) (x : Nat) : MunicipalData :=
  { m with landfilledKg := m.landfilledKg - x, shippedForLandfillKg := m.shippedForLandfillKg + x }

/-- Art. 5a(3): shipping municipal waste abroad for landfilling does not reduce the amount
    reported as landfilled by the Member State of collection. -/
theorem shipping_does_not_help (m : MunicipalData) (x : Nat) (h : x ≤ m.landfilledKg) :
    (m.shipAbroad x).reportedLandfilledKg = m.reportedLandfilledKg := by
  simp only [MunicipalData.shipAbroad, MunicipalData.reportedLandfilledKg]
  omega

/-- Arts. 5(5) and 5a: meeting the target of a year means meeting it for every earlier year
    (with the same data and postponement). -/
theorem municipalTargetMet_earlier (delay : Nat) {y y' : Nat} (m : MunicipalData) (h : y ≤ y')
    (hm : municipalTargetMet delay y' m = true) : municipalTargetMet delay y m = true := by
  simp only [municipalTargetMet, decide_eq_true_eq] at *
  exact Nat.le_trans hm (Nat.mul_le_mul_right _ (municipalCapBp_antitone delay h))

/-- Art. 5(5), non-vacuity of the theorems on `municipalTargetMet`: 8 % landfilled in 2035
    meets the target. -/
theorem municipalTargetMet_witness :
    municipalTargetMet 0 2035 { generatedKg := 1000, landfilledKg := 80 } = true := by decide

/-- Art. 5(8), counterexample to "a postponing Member State has no target in 2035": 30 %
    landfilled in 2035 fails the 25 % floor even with a five-year postponement. -/
theorem postponed_still_bound_2035 :
    municipalTargetMet 5 2035 { generatedKg := 1000, landfilledKg := 300 } = false ∧
      municipalTargetMet 5 2035 { generatedKg := 1000, landfilledKg := 200 } = true ∧
      municipalTargetMet 0 2035 { generatedKg := 1000, landfilledKg := 200 } = false := by decide

/-- Art. 5b(1): the early warning report is due at the latest three years before each deadline
    of Art. 5(5) and (6) (2032 for the 2035 deadline). -/
def earlyWarningYear (deadlineYear : Nat) : Nat := deadlineYear - 3

/-! ## Permit and costs (Arts. 8 and 10) -/

/-- Art. 8(a) and (b): findings of the competent authority before issuing a permit. -/
structure PermitFacts where
  /-- Art. 4: class of the landfill. -/
  cls : LandfillClass
  /-- Art. 8(a)(i): the project complies with all relevant requirements. -/
  compliesWithDirective : Bool
  /-- Art. 8(a)(ii): technically competent site manager; training is provided. -/
  competentManager : Bool
  /-- Art. 8(a)(iii): measures to prevent accidents and limit their consequences. -/
  accidentPrevention : Bool
  /-- Art. 8(a)(iv): financial security or equivalent made or to be made before disposal
      operations start. -/
  financialSecurity : Bool
  /-- Art. 8(a)(iv), last sentence: the Member State has declared the security requirement
      inapplicable to inert waste landfills. -/
  inertSecurityWaiver : Bool := false
  /-- Art. 8(b): the project is in line with the relevant waste management plan. -/
  inLineWithPlan : Bool
  deriving DecidableEq, Repr

/-- Art. 8(a) and (b): the competent authority may issue the permit. -/
def PermitFacts.mayIssue (p : PermitFacts) : Bool :=
  p.compliesWithDirective && p.competentManager && p.accidentPrevention &&
    (p.financialSecurity || (p.cls == .inert && p.inertSecurityWaiver)) && p.inLineWithPlan

/-- Art. 8(a)(iv): a hazardous or non-hazardous landfill is never permitted without financial
    security. -/
theorem no_permit_without_security (p : PermitFacts) (hc : p.cls ≠ .inert)
    (hs : p.financialSecurity = false) : p.mayIssue = false := by
  cases h : p.cls <;> simp_all [PermitFacts.mayIssue]

/-- Art. 8(c): disposal may start only after the competent authority has inspected the site. -/
def mayCommenceDisposal (permitIssued siteInspected : Bool) : Bool :=
  permitIssued && siteInspected

/-- Art. 10: the cost plan underlying the disposal price, in euro cents. -/
structure CostPlan where
  /-- Art. 10: costs of setting up and operating the site. -/
  setupAndOperationCents : Nat
  /-- Art. 10: cost of the financial security of Art. 8(a)(iv) (covered "as far as
      possible"). -/
  financialSecurityCents : Nat := 0
  /-- Art. 10: estimated costs of closure and after-care. -/
  closureAndAftercareCents : Nat
  /-- Art. 10: number of years of after-care costed. -/
  aftercareYearsCosted : Nat
  /-- Art. 10: revenue from the price charged for disposal. -/
  priceRevenueCents : Nat
  deriving DecidableEq, Repr

/-- Art. 10: the price covers set-up, operation, closure and after-care for at least 30 years. -/
def CostPlan.compliant (c : CostPlan) : Bool :=
  30 ≤ c.aftercareYearsCosted &&
    c.setupAndOperationCents + c.closureAndAftercareCents ≤ c.priceRevenueCents

/-- Art. 10: the price also covers the financial security (the "as far as possible" part). -/
def CostPlan.coversSecurity (c : CostPlan) : Bool :=
  c.compliant &&
    c.setupAndOperationCents + c.closureAndAftercareCents + c.financialSecurityCents ≤
      c.priceRevenueCents

/-- Art. 10: a plan costing less than 30 years of after-care is never compliant, whatever the
    price. -/
theorem short_aftercare_never_compliant (c : CostPlan) (h : c.aftercareYearsCosted < 30) :
    c.compliant = false := by
  have : ¬ 30 ≤ c.aftercareYearsCosted := by omega
  simp [CostPlan.compliant, this]

/-! ## Acceptance procedures (Art. 11) -/

/-- Art. 11(1): steps taken before accepting waste at the site. -/
structure Reception where
  /-- Art. 11(1)(a): documentation shows the waste may be accepted under the permit and meets
      Annex II. -/
  documentation : Bool
  /-- Art. 11(1)(b), first indent: the waste documentation is checked. -/
  documentsChecked : Bool
  /-- Art. 11(1)(b), second indent: visual inspection at the entrance and point of deposit. -/
  visualInspection : Bool
  /-- Art. 11(1)(b), third indent: register of quantities, characteristics, origin, date and
      producer (and location of hazardous waste). -/
  registerKept : Bool
  /-- Art. 11(1)(c): written acknowledgement of receipt of each accepted delivery. -/
  acknowledgement : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1)(a) to (c): the reception procedure is complete. -/
def Reception.complete (r : Reception) : Bool :=
  r.documentation && r.documentsChecked && r.visualInspection && r.registerKept &&
    r.acknowledgement

/-- Art. 11(1)(b), second indent: samples are kept at least one month. -/
def samplesKeptLongEnough (taken keptUntil : Date) : Bool :=
  (taken.addMonths 1).key ≤ keptUntil.key

/-- Art. 11(1)(d): the operator must notify the competent authority without delay of waste not
    accepted. -/
def mustNotifyNonAcceptance (accepted : Bool) : Bool := !accepted

/-- Art. 11(2): sites exempted under Art. 3(4) or (5) still need regular visual inspection and a
    register. -/
def exemptSiteControls (visualInspection register : Bool) : Bool := visualInspection && register

/-! ## Closure and after-care (Art. 13) -/

/-- Art. 13(a): grounds to start the closure procedure. -/
inductive ClosureTrigger where
  /-- Art. 13(a)(i): the relevant conditions of the permit are met. -/
  | permitConditionsMet
  /-- Art. 13(a)(ii): authorisation of the competent authority at the operator's request. -/
  | operatorRequestAuthorised
  /-- Art. 13(a)(iii): reasoned decision of the competent authority. -/
  | authorityDecision
  deriving DecidableEq, Repr

/-- Art. 13(a) and (b): facts about the closure of a landfill or part of it. -/
structure Closure where
  /-- Art. 13(a): the ground on which closure started, if any. -/
  trigger : Option ClosureTrigger
  /-- Art. 13(b): final on-site inspection by the competent authority. -/
  finalInspection : Bool
  /-- Art. 13(b): all reports of the operator assessed. -/
  reportsAssessed : Bool
  /-- Art. 13(b): approval of the closure communicated to the operator. -/
  approvalCommunicated : Bool
  deriving DecidableEq, Repr

/-- Art. 13(b): the landfill is definitely closed. -/
def Closure.definitelyClosed (c : Closure) : Bool :=
  c.trigger.isSome && c.finalInspection && c.reportsAssessed && c.approvalCommunicated

/-- Art. 13(c) and (d): after definite closure the operator is responsible for maintenance,
    monitoring and control, and for landfill gas, leachate and groundwater monitoring, for as long
    as the competent authority requires (no fixed period in Art. 13). -/
def Closure.aftercareDuty (c : Closure) (authorityStillRequires : Bool) : Bool :=
  c.definitelyClosed && authorityStillRequires

/-- Art. 13(b): no landfill is definitely closed without the approval of the competent
    authority. -/
theorem closed_needs_approval (c : Closure) (h : c.definitelyClosed = true) :
    c.approvalCommunicated = true := by
  simp [Closure.definitelyClosed] at h
  exact h.2

/-! ## Existing landfills (Art. 14) -/

/-- Art. 14(a): conditioning plan within one year after the date in Art. 18(1). -/
def conditioningPlanDeadline : Date := ⟨2002, 7, 16⟩

/-- Art. 14(b) and (c): existing landfills comply (except Annex I, point 1) within eight years
    after the date in Art. 18(1). -/
def existingComplianceDeadline : Date := ⟨2009, 7, 16⟩

/-- Art. 14(d)(i): Arts. 4, 5 and 11 and Annex II apply to existing hazardous landfills within
    one year after the date in Art. 18(1). -/
def hazardousArts4_5_11Date : Date := ⟨2002, 7, 16⟩

/-- Art. 14(d)(ii): Art. 6 applies to existing hazardous landfills within three years after the
    date in Art. 18(1). -/
def hazardousArt6Date : Date := ⟨2004, 7, 16⟩

/-- Art. 14(b): the definite decision of the competent authority on the conditioning plan. -/
inductive PlanDecision where
  /-- No decision yet. -/
  | pending
  /-- Operations may continue on the basis of the plan. -/
  | approved
  /-- Operations may not continue; the site is to be closed (Arts. 7(g) and 13). -/
  | refused
  deriving DecidableEq, Repr

/-- Art. 14: facts about a landfill already permitted or operating at transposition. -/
structure ExistingLandfill where
  /-- Art. 14(a): conditioning plan presented within the year. -/
  planPresentedOnTime : Bool
  /-- Art. 14(b): decision of the competent authority. -/
  decision : PlanDecision
  /-- Art. 14(c): the landfill complies with the Directive (except Annex I, point 1). -/
  compliant : Bool
  deriving DecidableEq, Repr

/-- Art. 14: the existing landfill may operate on the date. -/
def ExistingLandfill.mayOperate (e : ExistingLandfill) (d : Date) : Bool :=
  if d.key < conditioningPlanDeadline.key then true
  else e.planPresentedOnTime && decide (e.decision ≠ .refused) &&
    (decide (d.key < existingComplianceDeadline.key) ||
      (decide (e.decision = .approved) && e.compliant))

/-- Art. 14(b): a landfill whose plan was refused may not operate after the plan deadline. -/
theorem refused_must_close (e : ExistingLandfill) (d : Date) (hr : e.decision = .refused)
    (hd : conditioningPlanDeadline.key ≤ d.key) : e.mayOperate d = false := by
  have : ¬ d.key < conditioningPlanDeadline.key := by omega
  simp [ExistingLandfill.mayOperate, this, hr]

/-- Art. 14(c): from 16 July 2009 an existing landfill operates only if its plan was approved
    and it complies. -/
theorem existing_after_2009 (e : ExistingLandfill) (d : Date)
    (hd : existingComplianceDeadline.key ≤ d.key) (hm : e.mayOperate d = true) :
    e.decision = .approved ∧ e.compliant = true := by
  have hk : conditioningPlanDeadline.key < existingComplianceDeadline.key := by decide
  have h1 : ¬ d.key < conditioningPlanDeadline.key := by omega
  have h2 : ¬ d.key < existingComplianceDeadline.key := by omega
  simp [ExistingLandfill.mayOperate, h1, h2] at hm
  exact ⟨hm.2.1, hm.2.2⟩

/-- Art. 14, non-vacuity of `existing_after_2009`: an approved, compliant landfill operates in
    2010. -/
theorem existing_witness :
    ExistingLandfill.mayOperate
      { planPresentedOnTime := true, decision := .approved, compliant := true }
      ⟨2010, 1, 1⟩ = true := by decide

/-! ## Reporting (Art. 15) -/

/-- Art. 15(1): data for a calendar year are reported within 18 months of its end. -/
def reportingDeadline (year : Nat) : Date := (⟨year, 12, 31⟩ : Date).addMonths 18

/-- Art. 15(2): data on Art. 5(2) are reported until 1 January 2025. -/
def bmwReportingEnd : Date := ⟨2025, 1, 1⟩

/-- Art. 20 of 31999L0031: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art20Addressees : List String := ["Member States"]

end EuLaw.Environment.Landfill

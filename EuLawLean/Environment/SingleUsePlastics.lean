import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71

/-!
# Directive (EU) 2019/904 on the reduction of the impact of certain plastic products on the
  environment (Single-Use Plastics Directive)

Source: consolidated version 02019L0904-20260812 (CELLAR,
<http://publications.europa.eu/resource/celex/02019L0904-20260812>), ELI
<http://data.europa.eu/eli/dir/2019/904/oj>, OJ L 155, 12.6.2019, p. 1. The only amending act
recorded by CELLAR is Regulation (EU) 2025/40 on packaging and packaging waste (OJ L, 2025/40,
22.1.2025), whose Art. 67 amends the Directive. Art. 67 was read in the original text of
Regulation 2025/40 on CELLAR in this run, together with its Art. 71 (entry into force on the
twentieth day following publication, so 11 February 2025; application from 12 August 2026,
Art. 67(5) from 12 February 2029). The consolidation of 12 August 2026 shows Art. 67(1) and (4)
(Art. 2(2) and (3), Art. 13(3)). It does not yet show the amendments with a later effect, which
are modelled here from the text of Regulation 2025/40:
* Art. 67(2) and (3): Art. 6(5)(a) and (b) and Art. 13(1)(e) are deleted "from 1 January 2030 or
  3 years from the date of entry into force of the implementing act referred to in Article 7(8)
  of Regulation (EU) 2025/40, whichever is the latest" (recital 181 of that Regulation: recycled
  content of plastic bottles from 2030 is governed by that Regulation only).
* Art. 67(5): from 12 February 2029, Part B points (7) to (9) also cover extruded polystyrene
  (XPS), and points (10) shrink wrap used in airports or train stations to protect luggage,
  (11) chips of polystyrene and other plastics used to protect packed goods during transport and
  handling, and (12) multi-pack plastic rings used as grouped packaging are added.

Implementing acts adopted under the Directive and identified on CELLAR (not read in this run,
not modelled): Implementing Regulation (EU) 2020/2151 (marking specifications, Part D),
Implementing Decisions (EU) 2021/958 (fishing gear reporting format), 2021/1752 (separate
collection of beverage bottles), 2021/2267 (tobacco filter reporting format), 2022/162
(consumption reduction, corrected by 2023/2106), 2023/2683 (recycled content), repealed and
replaced by 2026/1425 (recycled content). The Commission guidelines on single-use plastic
products (2021, updated 2026) and on litter clean-up costs were not read either. No judgment of
the Court of Justice is linked to the Directive by CELLAR; none is cited. Pending proposals were
not checked against their text; none is modelled.

Checked figures and rules:
* Art. 2(1): the Directive applies to the single-use plastic products listed in the Annex, to
  products made from oxo-degradable plastic and to fishing gear containing plastic. Art. 2(3)
  (inserted by Regulation 2025/40): where Art. 4 conflicts with Art. 25(1) and (6) of Regulation
  2025/40 for single-use plastic packaging of point (3) of its Annex V, that Regulation prevails.
* Art. 3(2): a single-use plastic product is made wholly or partly from plastic and is not
  conceived, designed or placed on the market for multiple trips or rotations. Art. 3(6):
  placing on the market is the first making available. Art. 3(11): the two kinds of producer.
* Art. 4(1): a measurable quantitative reduction of Part A consumption by 2026 compared to 2022;
  description of the measures by 3 July 2021; Art. 4(2): methodology by 3 January 2021.
* Art. 5 and Annex Part B: prohibition of placing on the market of cotton bud sticks and straws
  (except medical devices within Directives 90/385/EEC or 93/42/EEC), cutlery, plates, beverage
  stirrers, balloon sticks (except balloons for professional uses not distributed to consumers),
  EPS food containers, EPS beverage containers and EPS cups, and of products made from
  oxo-degradable plastic, from 3 July 2021 (Art. 17(1)).
* Art. 6(1) and (2) and Part C: caps and lids made of plastic must remain attached for beverage
  containers of up to three litres, from 3 July 2024 (Art. 17(1)); metal caps with plastic seals
  are not plastic; Part C excludes glass or metal containers with plastic caps and containers for
  liquid food for special medical purposes. Art. 6(3): standardisation request by 3 October 2019;
  Art. 6(4): presumption of conformity from publication of the references of the harmonised
  standards.
* Art. 6(5) and Part F: from 2025, 25 % recycled plastic on average for PET bottles; from 2030,
  30 % on average for all Part F bottles; implementing acts by 1 January 2022.
* Art. 7(1): conspicuous, clearly legible and indelible marking of Part D products from
  3 July 2021 (Art. 17(1)), on waste management options and on plastic content and litter
  impact. Art. 7(2): the specifications (due by 3 July 2020) must place it on the sales and
  grouped packaging for points (1) to (3), not required for packaging below 10 cm2, and on the
  product itself for point (4) (cups).
* Art. 8: EPR schemes for Part E products and fishing gear containing plastic; cost heads of
  Section I (8(2)), Sections II and III (8(3)) and fishing gear (8(9)); costs capped at the
  cost-efficient level and clean-up costs limited to activities by or on behalf of public
  authorities (8(4)); authorised representatives (8(6) and (7)); national minimum collection
  rate for fishing gear in Member States with marine waters (8(8)). Art. 17(1): Art. 8 applies by
  31 December 2024, or by 5 January 2023 for schemes established before 4 July 2018 and for
  Section III of Part E.
* Art. 9(1): separate collection for recycling of Part F bottles: 77 % by 2025 and 90 % by 2029,
  by weight of those placed on the market in a given year. Art. 9(3): methodology by
  3 July 2020.
* Art. 10 and Part G: awareness-raising products and topics (a) to (c).
* Art. 12: tendency to become litter plays a decisive role for food containers; guidelines by
  3 July 2020.
* Art. 13(1): annual reporting within 18 months of the end of the reporting year; first year
  2022, 2023 for points (e) and (f). Art. 13(4): format deadlines.
* Art. 14: notification of penalties by 3 July 2021. Art. 15(1): evaluation by 3 July 2027.
* Art. 17(1): transposition by 3 July 2021 and the application dates above; Art. 17(3):
  transposition by agreements and requirements (a) to (f).
* Art. 18: entry into force on the twentieth day following publication (12 June 2019), so
  2 July 2019.

Differences from the figures given with the task:
* Part B has a ninth item, cups for beverages made of expanded polystyrene, and three
  exceptions (medical-device cotton bud sticks and straws, professional balloon sticks).
* The ban on oxo-degradable plastic covers every product made from it, not only single-use ones.
* The dates 3 July 2021 and 3 July 2024 are in Art. 17(1), not in Arts. 5 and 6(1).
* Regulation 2025/40 deletes Art. 6(5)(a) and (b) from 1 January 2030 or three years after the
  entry into force of its Art. 7(8) implementing act, whichever is later. The Directive's 30 %
  target from 2030 therefore never applies if that act entered into force on or before
  1 January 2027; otherwise it applies until the deletion (while the act has not entered into
  force, the points stay in force). No such act was among the acts CELLAR links to Regulation
  2025/40 when queried in this run (11 December 2026). The Directive's recycled content targets
  are not non-decreasing once the deletion is taken into account: they are monotone in the year
  only as originally scheduled (`petTargetBp_mono`, `allBottlesTargetBp_mono`); with the deletion
  they drop to zero (`petTarget_drops`).
* From 12 February 2029, Part B covers XPS and three further products (Regulation 2025/40,
  Art. 67(5) and Art. 71).

Not modelled: the objectives (Art. 1), coordination with other programmes (Art. 11), the
committee procedure (Art. 16), the addressees (Art. 19), the content of the implementing acts,
the national measures of Art. 4(1) third subparagraph, the roles of 8(5), Art. 13(2) and (3),
Art. 15(2) to (4), and Regulation 2025/40 itself (its Art. 7 recycled content and Art. 25
restrictions).

Assumptions:
* "Plastic" (Art. 3(1)) and "single-use" (Art. 3(2)) are factual inputs (`madeOfPlastic`,
  `reusable`); the Annex categories are inputs (`Category`), with their qualifying criteria as
  further inputs.
* Art. 12: the tendency of a food container to become litter is read as a necessary condition
  (`litterProne`) in addition to the three Annex criteria, since it "shall play a decisive role".
* Art. 5 is applied at the date of placing on the market (first making available, Art. 3(6)):
  further distribution of a product first made available before 3 July 2021 is not caught.
* The Part B additions of Regulation 2025/40, Art. 67(5) are treated as banning placing on the
  market from their application date, 12 February 2029 (its Art. 71), with no transposition lag.
* The year-only targets ("from 2025", "by 2025", "by 2029", "from 2030") apply to the calendar
  year named and all later years. Art. 6(5)(a) is not limited in time by the Directive and runs
  alongside (b) until the deletion.
* The deletion of Art. 6(5) and 13(1)(e) by Regulation 2025/40 takes "3 years from the date of
  entry into force" of its implementing act as the same calendar day three years later; while
  that act has not entered into force (`none`) the points remain in force. A target applies to a
  calendar year only if the point is still in force on 1 January of that year.
* Targets are checked by cross-multiplication in basis points (no division); the separate
  collection target is by weight.
* Art. 6(4): conformity with the published harmonised standard is treated as meeting Art. 6(1)
  (the presumption is not rebutted).
* Art. 13(1): the 18-month reporting period runs from 31 December of the reporting year under
  Regulation 1182/71 (so 30 June two years later, moved to the next working day).
-/

namespace EuLaw.Environment.SingleUsePlastics

open EuLaw.Time

/-! ## Dates (Arts. 17 and 18) -/

/-- Art. 18: publication in OJ L 155, 12.6.2019, p. 1. -/
def published : Date := ⟨2019, 6, 12⟩

/-- Art. 18: entry into force on the twentieth day following publication, computed with the
    Official Journal rules. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 18: the twentieth day following 12 June 2019 is 2 July 2019. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 7, 2⟩ := by decide

/-- Art. 17(1), first subparagraph: transposition by 3 July 2021. -/
def transpositionDeadline : Date := ⟨2021, 7, 3⟩

/-- Art. 17(1), second subparagraph, first indent: Art. 5 applies from 3 July 2021. -/
def art5From : Date := ⟨2021, 7, 3⟩

/-- Art. 17(1), second subparagraph, second indent: Art. 6(1) applies from 3 July 2024. -/
def art6_1From : Date := ⟨2024, 7, 3⟩

/-- Art. 17(1), second subparagraph, third indent: Art. 7(1) applies from 3 July 2021. -/
def art7_1From : Date := ⟨2021, 7, 3⟩

/-- Art. 17(1), second subparagraph, fourth indent: Art. 8 applies by 31 December 2024. -/
def art8General : Date := ⟨2024, 12, 31⟩

/-- Art. 17(1), second subparagraph, fourth indent: by 5 January 2023 for extended producer
    responsibility schemes established before 4 July 2018 and for Section III of Part E. -/
def art8Early : Date := ⟨2023, 1, 5⟩

/-- Art. 17(1), second subparagraph, fourth indent: schemes established before this date follow
    the earlier deadline. -/
def eprCutoff : Date := ⟨2018, 7, 4⟩

/-- Arts. 4(1) second subparagraph and 14: Member States notify the description of their
    consumption reduction measures, and their rules on penalties, by 3 July 2021. -/
def memberStateNotificationDeadline : Date := ⟨2021, 7, 3⟩

/-- Regulation 2025/40, Art. 71: published in OJ L, 2025/40, 22.1.2025 (amending act, Art. 67). -/
def ppwrPublished : Date := ⟨2025, 1, 22⟩

/-- Regulation 2025/40, Art. 71: entry into force on the twentieth day following publication. -/
def ppwrInForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce ppwrPublished none

/-- Regulation 2025/40, Art. 71: it entered into force on 11 February 2025. -/
theorem ppwrInForce_eq : ppwrInForce = ⟨2025, 2, 11⟩ := by decide

/-- Regulation 2025/40, Art. 71, second paragraph: application from 12 August 2026, which brings
    in the new Art. 2(2) and (3) and Art. 13(3) of this Directive (its Art. 67(1) and (4)). -/
def ppwrApplies : Date := ⟨2026, 8, 12⟩

/-- Regulation 2025/40, Art. 71, third paragraph: its Art. 67(5) (amended Part B of the Annex)
    applies from 12 February 2029. -/
def annexBAmendmentFrom : Date := ⟨2029, 2, 12⟩

/-- Helper for Arts. 5, 6(1), 7(1) and 17(1): a rule applying from `start` applies on `d`. -/
def applies (start d : Date) : Bool := decide (start ≤ d)

/-- Helper for Art. 17(1): once a rule applies, it keeps applying. -/
theorem applies_mono {s d₁ d₂ : Date} (h : d₁ ≤ d₂) (h1 : applies s d₁ = true) :
    applies s d₂ = true := by
  unfold applies at *
  have h1' : s.toDays ≤ d₁.toDays := of_decide_eq_true h1
  have h' : d₁.toDays ≤ d₂.toDays := h
  exact decide_eq_true (show s ≤ d₂ from Nat.le_trans h1' h')

/-- Helper for Art. 17(1): a rule does not apply before its start date. -/
theorem applies_false {s d : Date} (h : d < s) : applies s d = false := by
  unfold applies
  have h' : d.toDays < s.toDays := h
  exact decide_eq_false (show ¬ s ≤ d from Nat.not_le_of_lt h')

/-- Helper for Art. 17(1): a rule applies on and after its start date. -/
theorem applies_true {s d : Date} (h : s ≤ d) : applies s d = true := decide_eq_true h

/-- Art. 17(1) and Art. 18: the dates are in order: entry into force, transposition and the
    Art. 5 and 7(1) application, the early and general Art. 8 deadlines, the Art. 6(1)
    application, then the amended Part B. -/
theorem timeline_ordered :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline ≤ art5From ∧
    art5From = art7_1From ∧ art5From < art8Early ∧ art8Early < art6_1From ∧
    art6_1From < art8General ∧ art8General < annexBAmendmentFrom := by
  decide

/-- Arts. 4(2), 6(3), 6(5), 7(2), 9(3), 12, 13(4) and 15(1): tasks of the Commission with a
    fixed deadline. -/
inductive CommissionTask where
  /-- Art. 4(2): methodology for consumption reduction. -/
  | consumptionMethodology
  /-- Art. 6(3): standardisation request for tethered caps. -/
  | capStandardsRequest
  /-- Art. 6(5), second subparagraph: rules for the recycled content targets. -/
  | recycledContentRules
  /-- Art. 7(2): harmonised marking specifications. -/
  | markingSpecifications
  /-- Art. 9(3): methodology for the separate collection targets. -/
  | collectionMethodology
  /-- Art. 12, second paragraph: guidelines on single-use plastic products. -/
  | guidelines
  /-- Art. 13(4), first subparagraph: format for points (a) and (b). -/
  | reportingFormatAB
  /-- Art. 13(4), second subparagraph: format for points (c) and (d). -/
  | reportingFormatCD
  /-- Art. 13(4), third subparagraph: format for points (e) and (f). -/
  | reportingFormatEF
  /-- Art. 15(1): evaluation of the Directive. -/
  | evaluation
  deriving DecidableEq, Repr

/-- Arts. 4(2), 6(3), 6(5), 7(2), 9(3), 12, 13(4) and 15(1): the deadline of each task. -/
def CommissionTask.deadline : CommissionTask → Date
  | .consumptionMethodology => ⟨2021, 1, 3⟩
  | .capStandardsRequest => ⟨2019, 10, 3⟩
  | .recycledContentRules => ⟨2022, 1, 1⟩
  | .markingSpecifications => ⟨2020, 7, 3⟩
  | .collectionMethodology => ⟨2020, 7, 3⟩
  | .guidelines => ⟨2020, 7, 3⟩
  | .reportingFormatAB => ⟨2021, 1, 3⟩
  | .reportingFormatCD => ⟨2020, 7, 3⟩
  | .reportingFormatEF => ⟨2022, 1, 1⟩
  | .evaluation => ⟨2027, 7, 3⟩

/-- Art. 18 with Arts. 6(3), 7(2) and 15(1): every Commission deadline falls after entry into
    force. -/
theorem commission_deadlines_after_entry (t : CommissionTask) :
    entryIntoForce < t.deadline := by
  cases t <;> decide

/-- Arts. 7(2) and 17(1): the marking specifications were due a year before the marking
    obligation applied. -/
theorem marking_specs_before_obligation :
    CommissionTask.markingSpecifications.deadline < art7_1From := by decide

/-! ## Products (Art. 3 and the Annex) -/

/-- Annex, Parts A to G, Art. 3(4) and Art. 5: the product categories named in the Annex, fishing
    gear, and everything else. -/
inductive Category where
  /-- Part B (1). -/
  | cottonBudStick
  /-- Part B (2): forks, knives, spoons, chopsticks. -/
  | cutlery
  /-- Part B (3). -/
  | plate
  /-- Part B (4). -/
  | straw
  /-- Part B (5). -/
  | beverageStirrer
  /-- Part B (6): sticks to be attached to and to support balloons, with their mechanisms. -/
  | balloonStick
  /-- Parts A (2), B (7), E I (1), G (1): receptacles such as boxes used to contain food. -/
  | foodContainer
  /-- Parts C, E I (3), F, G (3): beverage bottles, including caps and lids. -/
  | beverageBottle
  /-- Parts C, E I (3), G (3): other beverage containers, such as composite beverage packaging. -/
  | otherBeverageContainer
  /-- Parts A (1), B (9), D (4), E I (4), G (4): cups for beverages, with covers and lids. -/
  | cup
  /-- Parts E I (2), G (2): packets and wrappers made from flexible material containing food. -/
  | packetOrWrapper
  /-- Parts E I (5), G (8): lightweight plastic carrier bags. -/
  | lightweightCarrierBag
  /-- Parts D (2), E II (1), G (6): pre-wetted personal care and domestic wipes. -/
  | wetWipe
  /-- Parts E II (2), G (7). -/
  | balloon
  /-- Parts D (3), E III, G (5): tobacco products with filters and filters for them. -/
  | tobaccoFilter
  /-- Parts D (1), G (9): sanitary towels (pads), tampons and tampon applicators. -/
  | sanitaryItem
  /-- Part B (10), from 12 February 2029: shrink wrap used in airports or train stations for
      the protection of luggage during transport. -/
  | luggageShrinkWrap
  /-- Part B (11), from 12 February 2029: chips of polystyrene and other plastics used to
      protect packed goods during transport and handling. -/
  | protectiveChips
  /-- Part B (12), from 12 February 2029: multi-pack plastic rings used as grouped packaging. -/
  | multipackRings
  /-- Art. 3(4): fishing gear. -/
  | fishingGear
  /-- Any other product. -/
  | other
  deriving DecidableEq, Repr

/-- Annex Part B (7) to (9), as amended by Regulation 2025/40, Art. 67(5): the kind of
    polystyrene. -/
inductive Polystyrene where
  /-- Expanded polystyrene (EPS). -/
  | expanded
  /-- Extruded polystyrene (XPS). -/
  | extruded
  /-- Not made of polystyrene. -/
  | notPolystyrene
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): the material of the caps and lids. -/
inductive CapMaterial where
  /-- No cap or lid. -/
  | noCap
  /-- Made of plastic. -/
  | plastic
  /-- Metal with a plastic seal: not plastic (Art. 6(2)). -/
  | metalWithPlasticSeal
  /-- Another material without plastic. -/
  | nonPlastic
  deriving DecidableEq, Repr

/-- Art. 3 and the Annex: the facts about a product that the Directive turns on. -/
structure Product where
  /-- The Annex category. -/
  category : Category
  /-- Art. 3(1) and (2): made wholly or partly from plastic. -/
  madeOfPlastic : Bool := true
  /-- Art. 3(2): conceived, designed and placed on the market for multiple trips or rotations. -/
  reusable : Bool := false
  /-- Arts. 3(3) and 5: made from oxo-degradable plastic. -/
  oxoDegradable : Bool := false
  /-- Part B (7) to (9): polystyrene. -/
  polystyrene : Polystyrene := .notPolystyrene
  /-- Part B (1) and (4): within Directive 90/385/EEC or 93/42/EEC (medical devices). -/
  medicalDevice : Bool := false
  /-- Parts B (6), E II (2), G (7): balloons for industrial or other professional uses and
      applications not distributed to consumers. -/
  professionalOnly : Bool := false
  /-- Parts C, E I (3), F, G (3): capacity in millilitres. -/
  capacityMl : Nat := 0
  /-- Arts. 6, 8, 9 and 10, Annex Parts C, E I (3), F, G (3): a glass or metal container. -/
  glassOrMetal : Bool := false
  /-- Parts C and F: intended and used for food for special medical purposes in liquid form
      (Art. 2(g) of Regulation 609/2013). -/
  specialMedicalFood : Bool := false
  /-- Annex food container criterion (a): intended for immediate consumption. -/
  immediateConsumption : Bool := false
  /-- Annex food container criterion (b): typically consumed from the receptacle (for packets,
      from the packet or wrapper). -/
  consumedFromReceptacle : Bool := false
  /-- Annex food container criterion (c): ready to be consumed without further preparation. -/
  readyToEat : Bool := false
  /-- Art. 12: tendency to become litter, due to its volume or size. -/
  litterProne : Bool := false
  /-- Art. 6(1) and (2): caps and lids. -/
  cap : CapMaterial := .noCap
  /-- Art. 6(1): the caps and lids remain attached during the intended use stage. -/
  capsAttached : Bool := false
  /-- Art. 6(5)(a): polyethylene terephthalate is the major component. -/
  pet : Bool := false
  deriving Repr

/-- Art. 3(2): a single-use plastic product. -/
def isSUP (p : Product) : Bool := p.madeOfPlastic && !p.reusable

/-- Annex (Parts A (2), B (7), E I (1), G (1)) and Art. 12: a receptacle qualifies as a food
    container when it meets the three Annex criteria and tends to become litter. -/
def foodContainerCriteria (p : Product) : Bool :=
  p.immediateConsumption && p.consumedFromReceptacle && p.readyToEat && p.litterProne

/-- Arts. 8 and 10, Annex Parts E I (2) and G (2): food in the packet or wrapper is for
    immediate consumption from it without any further preparation. -/
def packetCriteria (p : Product) : Bool :=
  p.immediateConsumption && p.consumedFromReceptacle && p.readyToEat

/-- Arts. 6, 8 and 10, Annex Parts C, E I (3), G (3): beverage bottles and other beverage
    containers. -/
def isBeverageContainer : Category → Bool
  | .beverageBottle | .otherBeverageContainer => true
  | _ => false

/-- Arts. 6(5) and 9, Annex Part F: beverage bottles only. -/
def isBottle : Category → Bool
  | .beverageBottle => true
  | _ => false

/-- Helper for Annex Parts C and F: every bottle is a beverage container. -/
theorem isBeverageContainer_of_isBottle (c : Category) (h : isBottle c = true) :
    isBeverageContainer c = true := by
  cases c <;> first | rfl | exact absurd h (by decide)

/-- Arts. 6, 8, 9 and 10, Annex Parts C, E I (3), F, G (3): a glass or metal container with
    plastic caps and lids (excluded). -/
def plasticCapOnGlassOrMetal (p : Product) : Bool := p.glassOrMetal && p.cap == .plastic

/-- Arts. 8 and 10, Annex Parts E I (3) and G (3): a single-use plastic beverage container up
    to three litres, not glass or metal with plastic caps. -/
def beverageConditions (p : Product) : Bool :=
  isSUP p && decide (p.capacityMl ≤ 3000) && !plasticCapOnGlassOrMetal p

/-- Arts. 6 and 9, Annex Parts C and F: the same, also excluding containers for liquid food for
    special medical purposes. -/
def bottleConditions (p : Product) : Bool := beverageConditions p && !p.specialMedicalFood

/-- Annex Part A (Art. 4): cups for beverages and food containers. -/
def partA (p : Product) : Bool :=
  isSUP p && match p.category with
  | .cup => true
  | .foodContainer => foodContainerCriteria p
  | _ => false

/-- Annex Part B (1) to (9) as adopted: the expanded polystyrene items and the other bans. -/
def partBOriginal (p : Product) : Bool :=
  match p.category with
  | .cottonBudStick => !p.medicalDevice
  | .cutlery | .plate | .beverageStirrer => true
  | .straw => !p.medicalDevice
  | .balloonStick => !p.professionalOnly
  | .foodContainer => p.polystyrene == .expanded && foodContainerCriteria p
  | .beverageBottle | .otherBeverageContainer | .cup => p.polystyrene == .expanded
  | _ => false

/-- Annex Part B as amended by Regulation 2025/40, Art. 67(5): extruded polystyrene in points (7)
    to (9) and the new points (10) to (12). -/
def partBAdded (p : Product) : Bool :=
  match p.category with
  | .foodContainer => p.polystyrene == .extruded && foodContainerCriteria p
  | .beverageBottle | .otherBeverageContainer | .cup => p.polystyrene == .extruded
  | .luggageShrinkWrap | .protectiveChips | .multipackRings => true
  | _ => false

/-- Annex Part B (Art. 5) on date `d`: the additions of Regulation 2025/40 count from
    12 February 2029 (its Art. 71). -/
def inPartB (d : Date) (p : Product) : Bool :=
  isSUP p && (partBOriginal p || (applies annexBAmendmentFrom d && partBAdded p))

/-- Art. 5 and Regulation 2025/40, Art. 71: Part B only grows over time. -/
theorem inPartB_mono {d₁ d₂ : Date} (h : d₁ ≤ d₂) (p : Product)
    (hp : inPartB d₁ p = true) : inPartB d₂ p = true := by
  unfold inPartB at *
  simp only [Bool.and_eq_true, Bool.or_eq_true] at hp ⊢
  obtain ⟨hs, hb | ⟨ha, hm⟩⟩ := hp
  · exact ⟨hs, Or.inl hb⟩
  · exact ⟨hs, Or.inr ⟨applies_mono h ha, hm⟩⟩

/-- Annex Part C (Art. 6(1) to (4)): beverage containers up to three litres. -/
def partC (p : Product) : Bool := isBeverageContainer p.category && bottleConditions p

/-- Annex Part D (Art. 7): the four points. -/
inductive DPoint where
  /-- Point (1): sanitary towels, tampons and applicators. -/
  | hygiene
  /-- Point (2): wet wipes. -/
  | wetWipes
  /-- Point (3): tobacco products with filters and filters. -/
  | tobacco
  /-- Point (4): cups for beverages. -/
  | cups
  deriving DecidableEq, Repr

/-- Annex Part D (Art. 7): the point a product falls under. -/
def partD (p : Product) : Option DPoint :=
  if isSUP p then
    match p.category with
    | .sanitaryItem => some .hygiene
    | .wetWipe => some .wetWipes
    | .tobaccoFilter => some .tobacco
    | .cup => some .cups
    | _ => none
  else none

/-- Annex Part E (Art. 8): the three sections. -/
inductive ESection where
  /-- Section I, Art. 8(2). -/
  | I
  /-- Section II, Art. 8(3). -/
  | II
  /-- Section III, Art. 8(3) with its second subparagraph. -/
  | III
  deriving DecidableEq, Repr

/-- Annex Part E (Art. 8): the section a product falls under. Point I (3) has no exception for
    food for special medical purposes. -/
def partE (p : Product) : Option ESection :=
  if isSUP p then
    match p.category with
    | .foodContainer => if foodContainerCriteria p then some .I else none
    | .packetOrWrapper => if packetCriteria p then some .I else none
    | .beverageBottle | .otherBeverageContainer =>
        if beverageConditions p then some .I else none
    | .cup | .lightweightCarrierBag => some .I
    | .wetWipe => some .II
    | .balloon => if p.professionalOnly then none else some .II
    | .tobaccoFilter => some .III
    | _ => none
  else none

/-- Annex Part F (Arts. 6(5) and 9): beverage bottles up to three litres. -/
def partF (p : Product) : Bool := isBottle p.category && bottleConditions p

/-- Annex Parts C and F: every Part F bottle is also in Part C. -/
theorem partC_of_partF (p : Product) (h : partF p = true) : partC p = true := by
  unfold partF at h
  unfold partC
  rw [Bool.and_eq_true] at h ⊢
  exact ⟨isBeverageContainer_of_isBottle _ h.1, h.2⟩

/-- Annex Part G (Art. 10): the nine points. -/
def partG (p : Product) : Bool :=
  isSUP p && match p.category with
  | .foodContainer => foodContainerCriteria p
  | .packetOrWrapper => packetCriteria p
  | .beverageBottle | .otherBeverageContainer => beverageConditions p
  | .cup | .tobaccoFilter | .wetWipe | .lightweightCarrierBag | .sanitaryItem => true
  | .balloon => !p.professionalOnly
  | _ => false

/-- Art. 2(1) and Art. 8(8): fishing gear containing plastic. -/
def fishingGearWithPlastic (p : Product) : Bool :=
  isFishingGear p.category && p.madeOfPlastic
where
  /-- Helper for Art. 3(4). -/
  isFishingGear : Category → Bool
    | .fishingGear => true
    | _ => false

/-- Art. 2(1): the product is listed in some Part of the Annex on date `d`. -/
def listedInAnnex (d : Date) (p : Product) : Bool :=
  partA p || inPartB d p || partC p || (partD p).isSome || (partE p).isSome || partF p || partG p

/-- Art. 2(1): the scope of the Directive. -/
def inScope (d : Date) (p : Product) : Bool :=
  p.oxoDegradable || fishingGearWithPlastic p || listedInAnnex d p

/-! ## Producers (Art. 3(11)) -/

/-- Art. 3(11): facts about an operator in relation to the market of one Member State. -/
structure Operator where
  /-- Established in the Member State whose market is considered. -/
  establishedInMarketState : Bool
  /-- Professionally manufactures, fills, sells or imports. -/
  professional : Bool
  /-- Art. 3(11)(a): places the products on the market of that Member State. -/
  placesOnMarket : Bool
  /-- Art. 3(11)(b): sells there directly to private households or other users by distance
      contracts. -/
  distanceSalesToUsers : Bool
  /-- Art. 3(11): carries out fishing activities (point 28 of Art. 4 of Regulation 1380/2013). -/
  fishingActivities : Bool
  deriving Repr

/-- Art. 3(11)(a) and (b): the operator is a producer in that Member State. -/
def isProducer (o : Operator) : Bool :=
  o.professional && !o.fishingActivities &&
    ((o.establishedInMarketState && o.placesOnMarket) ||
      (!o.establishedInMarketState && o.distanceSalesToUsers))

/-- Art. 3(11): persons carrying out fishing activities are never producers. -/
theorem fisher_not_producer (o : Operator) (h : o.fishingActivities = true) :
    isProducer o = false := by
  simp [isProducer, h]

/-! ## Consumption reduction (Arts. 2(3) and 4) -/

/-- Art. 4(1), first subparagraph: a measurable quantitative reduction of Part A consumption in
    2026 compared to 2022. -/
def consumptionReduced (placed2022 placed2026 : Nat) : Bool := decide (placed2026 < placed2022)

/-- Art. 2(3): which rule governs the consumption of a Part A product. -/
inductive Art4Governing where
  /-- Art. 4 of this Directive. -/
  | directive
  /-- Art. 25(1) and (6) of Regulation 2025/40. -/
  | packagingRegulation
  deriving DecidableEq, Repr

/-- Art. 2(3), inserted by Regulation 2025/40 and applicable from 12 August 2026: Art. 25(1)
    and (6) of that Regulation prevail over Art. 4 for single-use plastic packaging listed in
    point (3) of its Annex V, where they conflict. -/
def art4Governing (d : Date) (annexVPoint3Packaging conflict : Bool) : Art4Governing :=
  if applies ppwrApplies d && annexVPoint3Packaging && conflict then .packagingRegulation
  else .directive

/-! ## Restrictions on placing on the market (Art. 5) -/

/-- Art. 5 with Art. 17(1): placing the product on the market (first making available,
    Art. 3(6)) on date `d` is prohibited: Part B products and products made from oxo-degradable
    plastic, from 3 July 2021. -/
def placingProhibited (d : Date) (p : Product) : Bool :=
  applies art5From d && (inPartB d p || p.oxoDegradable)

/-- Art. 5: once prohibited, always prohibited (the list only grows). -/
theorem placingProhibited_mono {d₁ d₂ : Date} (h : d₁ ≤ d₂) (p : Product)
    (hp : placingProhibited d₁ p = true) : placingProhibited d₂ p = true := by
  unfold placingProhibited at *
  simp only [Bool.and_eq_true, Bool.or_eq_true] at hp ⊢
  obtain ⟨ha, hb⟩ := hp
  refine ⟨applies_mono h ha, ?_⟩
  rcases hb with hb | hb
  · exact Or.inl (inPartB_mono h p hb)
  · exact Or.inr hb

/-- Art. 17(1): nothing is prohibited under Art. 5 before 3 July 2021. -/
theorem not_prohibited_before {d : Date} (h : d < art5From) (p : Product) :
    placingProhibited d p = false := by
  unfold placingProhibited
  rw [applies_false h]
  rfl

/-- Art. 5: every product made from oxo-degradable plastic is prohibited, single-use or not. -/
theorem oxo_prohibited {d : Date} (h : art5From ≤ d) (p : Product)
    (ho : p.oxoDegradable = true) : placingProhibited d p = true := by
  simp [placingProhibited, applies_true h, ho]

/-- Arts. 3(2) and 5: a re-usable product not made from oxo-degradable plastic is never
    prohibited. -/
theorem reusable_not_prohibited (d : Date) (p : Product) (hr : p.reusable = true)
    (ho : p.oxoDegradable = false) : placingProhibited d p = false := by
  simp [placingProhibited, inPartB, isSUP, hr, ho]

/-- Art. 5 and Annex Part B (4): straws within Directive 90/385/EEC or 93/42/EEC are not
    prohibited (unless oxo-degradable). -/
theorem medical_straw_allowed (d : Date) (p : Product) (hc : p.category = .straw)
    (hm : p.medicalDevice = true) (ho : p.oxoDegradable = false) :
    placingProhibited d p = false := by
  simp [placingProhibited, inPartB, partBOriginal, partBAdded, hc, hm, ho]

/-- Art. 5 and Annex Part B (1): cotton bud sticks within Directive 90/385/EEC or 93/42/EEC are
    not prohibited (unless oxo-degradable). -/
theorem medical_cotton_bud_allowed (d : Date) (p : Product) (hc : p.category = .cottonBudStick)
    (hm : p.medicalDevice = true) (ho : p.oxoDegradable = false) :
    placingProhibited d p = false := by
  simp [placingProhibited, inPartB, partBOriginal, partBAdded, hc, hm, ho]

/-- Helper for Art. 2(1): a Part B product is within the scope. -/
theorem listedInAnnex_of_partB {d : Date} {p : Product} (h : inPartB d p = true) :
    listedInAnnex d p = true := by
  simp [listedInAnnex, h]

/-- Arts. 2(1) and 5: a prohibited product is within the scope of the Directive. -/
theorem inScope_of_prohibited {d : Date} {p : Product} (h : placingProhibited d p = true) :
    inScope d p = true := by
  unfold placingProhibited at h
  simp only [Bool.and_eq_true, Bool.or_eq_true] at h
  rcases h.2 with hb | ho
  · simp [inScope, listedInAnnex_of_partB hb]
  · simp [inScope, ho]

/-! ## Tethered caps (Art. 6(1) to (4)) -/

/-- Art. 6(2): only caps and lids made of plastic count; metal caps with plastic seals do not. -/
def capIsPlastic : CapMaterial → Bool
  | .plastic => true
  | _ => false

/-- Art. 6(1) with Art. 17(1): from 3 July 2024 a Part C product with plastic caps or lids may be
    placed on the market only if they remain attached. -/
def tetheringRequired (d : Date) (p : Product) : Bool :=
  applies art6_1From d && partC p && capIsPlastic p.cap

/-- Art. 6(4): presumption of conformity for products conforming to the harmonised standards,
    from the publication of their references in the Official Journal. -/
def presumedConforming (referencesPublished : Option Date) (conformsToStandard : Bool)
    (d : Date) : Bool :=
  conformsToStandard && match referencesPublished with
    | some s => applies s d
    | none => false

/-- Art. 6(1) and (4): the cap requirement is met (or does not apply). -/
def capRequirementMet (d : Date) (p : Product) (presumed : Bool) : Bool :=
  !tetheringRequired d p || p.capsAttached || presumed

/-- Arts. 5 and 6(1): the product may be placed on the market on date `d`. -/
def mayPlaceOnMarket (d : Date) (p : Product) (presumed : Bool) : Bool :=
  !placingProhibited d p && capRequirementMet d p presumed

/-- Art. 17(1): Art. 6(1) does not apply before 3 July 2024. -/
theorem tethering_not_before {d : Date} (h : d < art6_1From) (p : Product) :
    tetheringRequired d p = false := by
  unfold tetheringRequired
  rw [applies_false h]
  rfl

/-- Art. 6(2): a metal cap with a plastic seal never needs to be tethered. -/
theorem metal_cap_exempt (d : Date) (p : Product) (h : p.cap = .metalWithPlasticSeal) :
    tetheringRequired d p = false := by
  simp [tetheringRequired, capIsPlastic, h]

/-- Annex Part C (b): containers for liquid food for special medical purposes are exempt. -/
theorem medical_food_exempt (d : Date) (p : Product) (h : p.specialMedicalFood = true) :
    tetheringRequired d p = false := by
  simp [tetheringRequired, partC, bottleConditions, h]

/-- Annex Part C: containers above three litres are exempt. -/
theorem large_container_exempt (d : Date) (p : Product) (h : 3000 < p.capacityMl) :
    tetheringRequired d p = false := by
  have h' : decide (p.capacityMl ≤ 3000) = false := decide_eq_false (Nat.not_le_of_lt h)
  simp [tetheringRequired, partC, bottleConditions, beverageConditions, h']

/-! ## Recycled content (Art. 6(5)) -/

/-- Art. 6(5)(a): from 2025, PET bottles contain at least 25 % recycled plastic on average
    (basis points), as originally scheduled. -/
def petTargetBp (year : Nat) : Nat := if 2025 ≤ year then 2500 else 0

/-- Art. 6(5)(b): from 2030, Part F bottles contain at least 30 % recycled plastic on average
    (basis points), as originally scheduled. -/
def allBottlesTargetBp (year : Nat) : Nat := if 2030 ≤ year then 3000 else 0

/-- Art. 6(5)(a): the PET target is non-decreasing in the year. -/
theorem petTargetBp_mono {a b : Nat} (h : a ≤ b) : petTargetBp a ≤ petTargetBp b := by
  unfold petTargetBp
  split <;> split <;> omega

/-- Art. 6(5)(b): the all-bottles target is non-decreasing in the year. -/
theorem allBottlesTargetBp_mono {a b : Nat} (h : a ≤ b) :
    allBottlesTargetBp a ≤ allBottlesTargetBp b := by
  unfold allBottlesTargetBp
  split <;> split <;> omega

/-- Art. 6(5): the 30 % target exceeds the 25 % one. -/
theorem all_bottles_target_higher : petTargetBp 2030 < allBottlesTargetBp 2030 := by decide

/-- Helper for Regulation 2025/40, Art. 67(2): the later of two dates. -/
def laterOf (a b : Date) : Date := if a ≤ b then b else a

/-- Regulation 2025/40, Art. 67(2) and (3): Art. 6(5)(a) and (b) and Art. 13(1)(e) are deleted
    from 1 January 2030 or three years from the entry into force `ia` of the implementing act
    referred to in Art. 7(8) of that Regulation, whichever is the latest. -/
def deletionDate (ia : Date) : Date := laterOf ⟨2030, 1, 1⟩ (ia.addMonths 36)

/-- Regulation 2025/40, Art. 67(2) and (3): the points are still in force for calendar year
    `year` (in force on 1 January of it). Without the implementing act they remain in force. -/
def recycledContentInForce (ia : Option Date) (year : Nat) : Bool :=
  match ia with
  | none => true
  | some e => decide ((⟨year, 1, 1⟩ : Date) < deletionDate e)

/-- Art. 6(5)(a) as amended by Regulation 2025/40, Art. 67(2): the PET target in force. -/
def petTargetInForce (ia : Option Date) (year : Nat) : Nat :=
  if recycledContentInForce ia year then petTargetBp year else 0

/-- Art. 6(5)(b) as amended by Regulation 2025/40, Art. 67(2): the all-bottles target in
    force. -/
def allBottlesTargetInForce (ia : Option Date) (year : Nat) : Nat :=
  if recycledContentInForce ia year then allBottlesTargetBp year else 0

/-- Art. 6(5) and Regulation 2025/40, Art. 67(2): the targets in force never exceed the
    original schedule. -/
theorem targetsInForce_le (ia : Option Date) (year : Nat) :
    petTargetInForce ia year ≤ petTargetBp year ∧
    allBottlesTargetInForce ia year ≤ allBottlesTargetBp year := by
  unfold petTargetInForce allBottlesTargetInForce
  constructor <;> split <;> omega

/-- Regulation 2025/40, Art. 67(2): counterexample to monotonicity once the deletion counts.
    With the implementing act in force on 1 June 2026, the deletion takes effect on
    1 January 2030: the 25 % target applies in 2029 but not in 2030, and the 30 % target never
    applies under this Directive. -/
theorem petTarget_drops :
    petTargetInForce (some ⟨2026, 6, 1⟩) 2029 = 2500 ∧
    petTargetInForce (some ⟨2026, 6, 1⟩) 2030 = 0 ∧
    allBottlesTargetInForce (some ⟨2026, 6, 1⟩) 2030 = 0 := by
  decide

/-- Regulation 2025/40, Art. 67(2): non-vacuity of the 30 % target. With the implementing act
    in force on 1 March 2028, the deletion takes effect on 1 March 2031 and the 30 % target
    applies to 2030 and 2031. -/
theorem allBottlesTarget_late_act :
    allBottlesTargetInForce (some ⟨2028, 3, 1⟩) 2030 = 3000 ∧
    allBottlesTargetInForce (some ⟨2028, 3, 1⟩) 2031 = 3000 ∧
    allBottlesTargetInForce (some ⟨2028, 3, 1⟩) 2032 = 0 := by
  decide

/-- Arts. 6(5) and 9(1): an average or rate of `part` out of `total` reaches `targetBp` basis
    points, by cross-multiplication. -/
def meetsTargetBp (targetBp part total : Nat) : Bool := decide (targetBp * total ≤ part * 10000)

/-- Helper for Arts. 6(5) and 9(1): meeting a target implies meeting any lower one. -/
theorem meetsTargetBp_antitone {t₁ t₂ part total : Nat} (h : t₁ ≤ t₂)
    (hm : meetsTargetBp t₂ part total = true) : meetsTargetBp t₁ part total = true := by
  unfold meetsTargetBp at *
  have hm' : t₂ * total ≤ part * 10000 := of_decide_eq_true hm
  exact decide_eq_true (Nat.le_trans (Nat.mul_le_mul h (Nat.le_refl total)) hm')

/-- Helper for Arts. 6(5) and 9(1): more recycled content or collection never hurts. -/
theorem meetsTargetBp_mono {t part₁ part₂ total : Nat} (h : part₁ ≤ part₂)
    (hm : meetsTargetBp t part₁ total = true) : meetsTargetBp t part₂ total = true := by
  unfold meetsTargetBp at *
  have hm' : t * total ≤ part₁ * 10000 := of_decide_eq_true hm
  exact decide_eq_true (Nat.le_trans hm' (Nat.mul_le_mul h (Nat.le_refl 10000)))

/-- Art. 6(5): the recycled content targets for `year` are met, given the recycled and total
    mass of PET bottles and of all Part F bottles placed on the market. -/
def recycledContentMet (ia : Option Date) (year petRecycled petTotal allRecycled allTotal : Nat) :
    Bool :=
  meetsTargetBp (petTargetInForce ia year) petRecycled petTotal &&
    meetsTargetBp (allBottlesTargetInForce ia year) allRecycled allTotal

/-! ## Marking (Art. 7) -/

/-- Art. 7(1) with Art. 17(1): Part D products placed on the market from 3 July 2021 must bear the
    marking. -/
def markingRequired (d : Date) (p : Product) : Bool :=
  applies art7_1From d && (partD p).isSome

/-- Art. 7(2)(a) and (b): where the specifications place the marking. -/
inductive MarkingPlacement where
  /-- On the sales and grouped packaging (each sales unit when grouped at the point of
      purchase). -/
  | salesAndGroupedPackaging
  /-- On the product itself. -/
  | product
  /-- Not required (packaging below 10 cm2). -/
  | notRequired
  deriving DecidableEq, Repr

/-- Art. 7(2)(a) and (b): points (1) to (3) on packaging, unless its surface is below 10 cm2
    (1000 mm2); point (4), cups, on the product. -/
def markingPlacement (pt : DPoint) (packagingAreaMm2 : Nat) : MarkingPlacement :=
  match pt with
  | .cups => .product
  | _ => if packagingAreaMm2 < 1000 then .notRequired else .salesAndGroupedPackaging

/-- Art. 7(2)(b): cups are always marked on the product, whatever the packaging. -/
theorem cups_marked_on_product (a : Nat) : markingPlacement .cups a = .product := rfl

/-- Art. 7(1): the content and quality of a marking. -/
structure Marking where
  /-- Art. 7(1)(a): waste management options or disposal means to avoid. -/
  wasteManagement : Bool
  /-- Art. 7(1)(b): presence of plastics and the negative impact of littering. -/
  plasticAndLitterImpact : Bool
  /-- Art. 7(1): conspicuous. -/
  conspicuous : Bool
  /-- Art. 7(1): clearly legible. -/
  legible : Bool
  /-- Art. 7(1): indelible. -/
  indelible : Bool
  deriving Repr

/-- Art. 7(1): the marking is compliant. -/
def Marking.compliant (m : Marking) : Bool :=
  m.wasteManagement && m.plasticAndLitterImpact && m.conspicuous && m.legible && m.indelible

/-! ## Extended producer responsibility (Arts. 8 and 17(1) and (3)) -/

/-- Art. 8(2), (3) and (9): the cost heads producers cover. -/
inductive Cost where
  /-- Art. 8(2): costs under the EPR provisions of Directives 2008/98/EC and 94/62/EC. -/
  | eprBase
  /-- Arts. 8(2)(a), 8(3)(a), 8(9): awareness raising measures of Art. 10. -/
  | awareness
  /-- Arts. 8(2)(b) and 8(3) second subparagraph: collection in public collection systems,
      transport and treatment. -/
  | publicCollection
  /-- Arts. 8(2)(c) and 8(3)(b): cleaning up litter, transport and treatment. -/
  | cleanup
  /-- Art. 8(3)(c): data gathering and reporting (Art. 8a(1)(c) of Directive 2008/98/EC). -/
  | dataReporting
  /-- Art. 8(9): separate collection of waste fishing gear delivered to port reception
      facilities or equivalent systems, transport and treatment. -/
  | portCollection
  deriving DecidableEq, Repr

/-- Art. 8(2) and (3): the costs producers of each Part E section cover (at least). -/
def eprCosts : ESection → List Cost
  | .I => [.eprBase, .awareness, .publicCollection, .cleanup]
  | .II => [.awareness, .cleanup, .dataReporting]
  | .III => [.awareness, .cleanup, .dataReporting, .publicCollection]

/-- Art. 8(9): the costs producers of fishing gear containing plastic cover. -/
def fishingGearCosts : List Cost := [.portCollection, .awareness]

/-- Art. 8(3): Section III producers cover every Section II cost. -/
theorem sectionII_sub_sectionIII (c : Cost) (h : c ∈ eprCosts .II) : c ∈ eprCosts .III := by
  revert h
  cases c <;> decide

/-- Art. 8(2) and (3): Art. 8(2) does not list the data gathering head of Art. 8(3)(c)
    separately (it may be part of the costs under Directives 2008/98/EC and 94/62/EC, `eprBase`,
    which are not modelled). -/
theorem dataReporting_not_sectionI : Cost.dataReporting ∉ eprCosts .I := by decide

/-- Art. 8(2) and (3): litter clean-up is covered in every section, but not for fishing gear
    (Art. 8(9)). -/
theorem cleanup_every_section (s : ESection) :
    Cost.cleanup ∈ eprCosts s ∧ Cost.cleanup ∉ fishingGearCosts := by
  cases s <;> decide

/-- Art. 8(4): the cost charged to producers is capped at the cost-efficient level, and clean-up
    costs only count for activities undertaken by public authorities or on their behalf. -/
def coverableCost (c : Cost) (claimed costEfficient : Nat) (byOrForPublicAuthority : Bool) :
    Nat :=
  match c with
  | .cleanup => if byOrForPublicAuthority then min claimed costEfficient else 0
  | _ => min claimed costEfficient

/-- Art. 8(4): the covered cost never exceeds the cost-efficient level. -/
theorem coverableCost_le (c : Cost) (claimed eff : Nat) (b : Bool) :
    coverableCost c claimed eff b ≤ eff := by
  cases c <;> simp only [coverableCost] <;> (try split) <;> omega

/-- Art. 8(1) and (8): an EPR scheme is required for the product. -/
def eprRequired (p : Product) : Bool := (partE p).isSome || fishingGearWithPlastic p

/-- Art. 8(7): a producer selling Part E products or fishing gear containing plastic in another
    Member State where it is not established appoints an authorised representative there. -/
def representativeRequired {MS : Type} [DecidableEq MS] (establishedIn sellsIn : MS)
    (sellsCoveredProducts : Bool) : Bool :=
  sellsCoveredProducts && decide (establishedIn ≠ sellsIn)

/-- Art. 8(8), second subparagraph: Member States with marine waters set a national minimum
    annual collection rate of waste fishing gear containing plastic for recycling. -/
def mustSetGearCollectionRate (hasMarineWaters : Bool) : Bool := hasMarineWaters

/-- Art. 17(1), fourth indent: a scheme established before 4 July 2018. -/
def preexistingScheme : Option Date → Bool
  | some e => decide (e < eprCutoff)
  | none => false

/-- Art. 17(1), fourth indent: the date by which Art. 8 applies, for a scheme established on
    `established` (if any) and a product in Section III of Part E or not. -/
def eprDeadline (established : Option Date) (sectionIII : Bool) : Date :=
  if preexistingScheme established || sectionIII then art8Early else art8General

/-- Art. 17(1), fourth indent: the deadline is never later than 31 December 2024. -/
theorem eprDeadline_le (e : Option Date) (s : Bool) : eprDeadline e s ≤ art8General := by
  unfold eprDeadline
  split
  · exact (by decide : art8Early ≤ art8General)
  · exact (by decide : art8General ≤ art8General)

/-- Art. 17(3): provisions that may be transposed by agreements. -/
inductive AgreementProvision where
  /-- Art. 4(1). -/
  | art4_1
  /-- Art. 8(1). -/
  | art8_1
  /-- Art. 8(8). -/
  | art8_8
  deriving DecidableEq, Repr

/-- Art. 17(3), first subparagraph: transposition by agreement is possible if the targets of
    Arts. 4 and 8 are achieved, except for Section III of Part E. -/
def agreementAllowed (_prov : AgreementProvision) (targetsAchieved sectionIII : Bool) : Bool :=
  targetsAchieved && !sectionIII

/-- Art. 17(3)(a) to (f): requirements an agreement meets. -/
structure Agreement where
  /-- (a) enforceable. -/
  enforceable : Bool
  /-- (b) objectives with corresponding deadlines. -/
  objectivesWithDeadlines : Bool
  /-- (c) published and transmitted to the Commission. -/
  published : Bool
  /-- (d) results monitored, reported and made available. -/
  monitored : Bool
  /-- (e) competent authorities examine progress. -/
  progressExamined : Bool
  /-- (f) legislative fallback in case of non-compliance. -/
  fallback : Bool
  deriving Repr

/-- Art. 17(3)(a) to (f): the agreement meets all the requirements. -/
def Agreement.valid (a : Agreement) : Bool :=
  a.enforceable && a.objectivesWithDeadlines && a.published && a.monitored &&
    a.progressExamined && a.fallback

/-! ## Separate collection (Art. 9) -/

/-- Art. 9(1)(a) and (b): separate collection of Part F bottles, 77 % by 2025 and 90 % by 2029
    (basis points, by weight). -/
def collectionTargetBp (year : Nat) : Nat :=
  if 2029 ≤ year then 9000 else if 2025 ≤ year then 7700 else 0

/-- Art. 9(1): the separate collection target is non-decreasing in the year. -/
theorem collectionTargetBp_mono {a b : Nat} (h : a ≤ b) :
    collectionTargetBp a ≤ collectionTargetBp b := by
  unfold collectionTargetBp
  (repeat' split) <;> omega

/-- Art. 9(1): the targets never exceed 100 %. -/
theorem collectionTargetBp_le (year : Nat) : collectionTargetBp year ≤ 10000 := by
  unfold collectionTargetBp
  (repeat' split) <;> omega

/-- Art. 9(1): the collection target for `year` is met, given the separately collected and the
    placed on the market weights (the latter may be deemed equal to the waste generated, second
    subparagraph). -/
def collectionMet (year collected placed : Nat) : Bool :=
  meetsTargetBp (collectionTargetBp year) collected placed

/-- Art. 9(1): a performance meeting a later year's target also meets an earlier year's. -/
theorem collectionMet_earlier {y₁ y₂ c p : Nat} (h : y₁ ≤ y₂)
    (hm : collectionMet y₂ c p = true) : collectionMet y₁ c p = true :=
  meetsTargetBp_antitone (collectionTargetBp_mono h) hm

/-! ## Awareness raising (Art. 10) -/

/-- Art. 10(a) to (c): the topics of the information. -/
inductive AwarenessTopic where
  /-- (a) re-usable alternatives, re-use systems and waste management options. -/
  | alternatives
  /-- (b) impact of littering on the environment, in particular the marine environment. -/
  | litterImpact
  /-- (c) impact of inappropriate disposal on the sewer network (single-use products only). -/
  | sewerImpact
  deriving DecidableEq, Repr

/-- Art. 10: topics required for Part G products and for fishing gear containing plastic. -/
def awarenessTopics (p : Product) : List AwarenessTopic :=
  if partG p then [.alternatives, .litterImpact, .sewerImpact]
  else if fishingGearWithPlastic p then [.alternatives, .litterImpact]
  else []

/-! ## Reporting (Art. 13) -/

/-- Art. 13(1)(a) to (f): the reported items. -/
inductive ReportItem where
  /-- (a) Part A products placed on the market. -/
  | a
  /-- (b) consumption reduction measures. -/
  | b
  /-- (c) Part F products separately collected. -/
  | c
  /-- (d) fishing gear placed on the market and collected. -/
  | d
  /-- (e) recycled content in Part F bottles. -/
  | e
  /-- (f) post-consumption waste of Section III of Part E. -/
  | f
  deriving DecidableEq, Repr

/-- Art. 13(1), third subparagraph: first reporting year, 2022, or 2023 for points (e) and (f). -/
def firstReportingYear : ReportItem → Nat
  | .e | .f => 2023
  | _ => 2022

/-- Art. 13(1) with Regulation 2025/40, Art. 67(3): the item is to be reported for `year`
    (point (e) only while it is in force). -/
def reportDue (ia : Option Date) (item : ReportItem) (year : Nat) : Bool :=
  decide (firstReportingYear item ≤ year) &&
    (item != .e || recycledContentInForce ia year)

/-- Art. 13(1), second subparagraph: report within 18 months of the end of the reporting year,
    counted under Regulation 1182/71. -/
def reportingDeadline (hol : List Date) (year : Nat) : Date :=
  Reg1182_71.periodEndDate hol ⟨year, 12, 31⟩ (.months 18)

/-- Art. 19 of 32019L0904: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art19Addressees : List String := ["Member States"]

/-! ### Art. 16 of 32019L0904: committee procedure -/

/-- Art. 16(1) of 32019L0904: the Commission is assisted by the Committee established by Article 39 of Directive 2008/98/EC, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art16Committee : String := "the Committee established by Article 39 of Directive 2008/98/EC"

/-- Art. 16(2) of 32019L0904: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art16ExaminationProcedure : Bool := true

/-- Art. 16(2) of 32019L0904: where the committee delivers no opinion, the Commission does not adopt the draft (third subparagraph of Art. 5(4) of Regulation 182/2011). -/
def art16NoOpinionBars : Bool := true

end EuLaw.Environment.SingleUsePlastics

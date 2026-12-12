import EuLawLean.Time.Calendar

/-!
# Directive 2008/98/EC on waste (Waste Framework Directive)

Source: <https://eur-lex.europa.eu/eli/dir/2008/98/oj>, consolidated text 02008L0098-20251016
(CELLAR, <http://publications.europa.eu/resource/celex/02008L0098-20251016>), which includes the
amendments by Directive (EU) 2018/851 (<https://eur-lex.europa.eu/eli/dir/2018/851/oj>),
Regulation (EU) 2023/1542 (batteries, Art. 8a(7)) and the targeted revision Directive (EU)
2025/1892 (<https://eur-lex.europa.eu/eli/dir/2025/1892/oj>) on textiles and food waste. CELLAR
lists no amending act after 2025/1892 on 11 December 2026 (query of all CELLAR links to
32008L0098 dated from 16 October 2025, and of 2025 and 2026 act titles naming 2008/98 or
authorised representatives); the corrigendum of 20 July 2026 concerns the Danish version only.
Pending proposals linked by CELLAR as proposing to amend the Directive, not modelled:
COM(2025) 983 (suspension of the rules on authorised representatives for EPR), COM(2025) 986
(simplification, amending Directive 2008/98/EC among others) and COM(2026) 590 (public
procurement).

Directive (EU) 2025/1892 entered into force on 16 October 2025 (Art. 3 of that Directive) and is
to be transposed by 17 June 2027 (Art. 2(1) of that Directive). Its textile rules (Arts. 22a to
22d) bite through national law: EPR schemes for textiles by 17 April 2028 (Art. 22a(14)),
micro-enterprises from 17 April 2029 (Art. 41, last paragraph); the food waste targets of
Art. 9a(4) run to 31 December 2030.

Modelled:
* scope and exclusions (Art. 2), the definition of waste (Art. 3(1)), hazardous waste through the
  Annex III properties (Art. 3(2) and (2a)) with the concentration rules of HP 4, 7, 8, 10, 11 and
  14, and reclassification under Art. 7(3) and (4);
* the waste hierarchy (Art. 4) with departures justified by life-cycle thinking;
* by-products (Art. 5) and end-of-waste status (Art. 6), with the levels of criteria of
  Art. 6(2) to (4) and C-60/18 Tallinna Vesi;
* extended producer responsibility (Arts. 8 and 8a) at the level of the minimum requirements and
  the cost-sharing floors of Art. 8a(4); the textile scheme (Arts. 3(4b), 22a, 22b, 22d and 41);
* prevention (Arts. 9 and 29) and the food waste targets (Art. 9a(4));
* the recycling targets of Art. 11(2) to (5) and the calculation rules of Art. 11a;
* separate collection (Arts. 10(3), 11(1), 20(1) and 22(1));
* costs and polluter pays (Art. 14), the hazardous waste mixing ban (Arts. 18 and 20(2)),
  permits, exemptions and registration (Arts. 23 to 26), record keeping (Art. 35(2)), reporting
  deadlines (Art. 37(1)), and the final provisions (Arts. 40 to 42).

Not modelled: waste oils (Art. 21), most of the producer responsibility organisation rules for
textiles (Art. 22c), waste management plans and programmes beyond Art. 29(1) (Arts. 28 to 33),
inspections and penalties (Arts. 34 and 36), committee and delegation (Arts. 38 to 39).

Case law (read on CELLAR in this run):
* C-129/96 Inter-Environnement Wallonie, operative part, point 1 (on Directive 75/442 as amended
  by 91/156, same definition of waste as Art. 3(1)): a substance is not excluded from the
  definition of waste merely because it forms an integral part of an industrial production
  process.
* C-9/00 Palin Granit, para. 36 and operative part, point 1 (on Directive 75/442): reuse must be
  a certainty, not a mere possibility; leftover stone stored for an indefinite time to await
  possible use is waste. Art. 5(1)(a) now codifies that condition.
* C-60/18 Tallinna Vesi, operative part: where no criteria exist at Union or national level,
  Art. 6(4) does not allow the waste holder to demand recognition of end-of-waste status. The
  judgment interprets Art. 6(4) in its original 2008 wording (para. 8 of the judgment), before
  Directive (EU) 2018/851; the current Art. 6(4) expressly lets the Member State decide case by
  case, and applying the holding to it (no recognition without criteria or a decision) is an
  assumption of this model.

Assumptions:
* Qualifications (discarding, certainty of use, market demand, life-cycle justification,
  technical feasibility, compliance with Art. 13) are inputs established by the competent
  authority or court.
* Rates and concentrations are in basis points (10000 = 100 %), weights in kilograms, amounts in
  euro cents.
* "By 2025" in Art. 11(2) has no day: the deadline for the notification of Art. 11(3)(b) is
  counted from 31 December of the target year (`MunicipalTarget.deadline`), because targets are
  measured per calendar year (Art. 11a(1)(a)). The stricter reading from 1 January is
  `MunicipalTarget.deadlineStrict`; the tests show a notification that is timely only under the
  first reading.
* The Art. 9a(4)(b) per capita baseline is the total food waste of 2021 to 2023 divided by the
  total population of those years (annual average amount over annual average population).
* Art. 41, last paragraph ("annual turnover and annual balance sheet does not exceed EUR 2
  million") is read as requiring both figures to be at most EUR 2 million.
* Art. 22a(11): the cost coverage starts on the transposition date, and at the latest on
  17 April 2028.
* Annex III cut-off values: a substance at or above the cut-off is considered (the text says
  "above the cut-off value" for HP 4 and "for consideration" elsewhere); `sumAbove` uses `≤`.
* Art. 11(3)(b): the 24 months are counted forward from the notification with
  `Date.addMonths` (end-of-month dates are clipped).
-/

namespace EuLaw.Environment.Waste

open EuLaw.Time

/-! ## Scope (Art. 2) -/

/-- Art. 2(1) to (3): categories of material relevant to the exclusions from scope. -/
inductive Material where
  /-- Art. 2(1)(a): gaseous effluents emitted into the atmosphere, and carbon dioxide captured,
      transported and geologically stored under Directive 2009/31/EC. -/
  | gaseousEffluentOrStoredCO2
  /-- Art. 2(1)(b): land in situ, unexcavated contaminated soil, buildings connected with land. -/
  | landInSitu
  /-- Art. 2(1)(c): uncontaminated excavated soil certain to be used for construction in its
      natural state on the site of excavation. -/
  | uncontaminatedSoilReusedOnSite
  /-- Art. 2(1)(d): radioactive waste. -/
  | radioactiveWaste
  /-- Art. 2(1)(e): decommissioned explosives. -/
  | decommissionedExplosives
  /-- Art. 2(1)(f): faecal matter not covered by Art. 2(2)(b), straw and other natural
      non-hazardous agricultural or forestry material used in harmless processes. -/
  | naturalAgriculturalOrForestryMaterial
  /-- Art. 2(2)(a): waste waters. -/
  | wasteWaters
  /-- Art. 2(2)(b): animal by-products; the flag records destination to incineration,
      landfilling or use in a biogas or composting plant, which keeps them in scope. -/
  | animalByProducts (destinedForIncinerationLandfillBiogasOrComposting : Bool)
  /-- Art. 2(2)(c): carcasses of animals not slaughtered, disposed of under the animal
      by-products rules. -/
  | animalCarcasses
  /-- Art. 2(2)(d): extractive waste covered by Directive 2006/21/EC. -/
  | extractiveWaste
  /-- Art. 2(2)(e): feed materials not consisting of or containing animal by-products. -/
  | feedMaterials
  /-- Art. 2(3): sediments relocated inside surface waters for water management, floods,
      droughts or land reclamation. -/
  | relocatedSediments
  /-- Any other substance or object. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2: facts for the scope test. -/
structure ScopeFacts where
  /-- The category of the material. -/
  material : Material
  /-- Art. 2(2), chapeau: the material is covered by other Union legislation. -/
  coveredByOtherUnionLaw : Bool := false
  /-- Art. 2(3): it is proved that the sediments are non-hazardous. -/
  provedNonHazardous : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1) to (3): the material is excluded from the scope of the Directive. Art. 2(1) is
    unconditional; Art. 2(2) applies only to the extent that other Union law covers the material;
    Art. 2(3) requires proof that the sediments are non-hazardous. -/
def ScopeFacts.excluded (s : ScopeFacts) : Bool :=
  match s.material with
  | .gaseousEffluentOrStoredCO2 | .landInSitu | .uncontaminatedSoilReusedOnSite
  | .radioactiveWaste | .decommissionedExplosives | .naturalAgriculturalOrForestryMaterial => true
  | .animalByProducts destined => s.coveredByOtherUnionLaw && !destined
  | .wasteWaters | .animalCarcasses | .extractiveWaste | .feedMaterials =>
    s.coveredByOtherUnionLaw
  | .relocatedSediments => s.provedNonHazardous
  | .other => false

/-- Art. 2(2): waste waters not covered by other Union legislation remain within scope. -/
theorem wasteWaters_in_scope_without_other_law :
    ({ material := .wasteWaters, coveredByOtherUnionLaw := false } : ScopeFacts).excluded
      = false := rfl

/-- Art. 2(2)(b): animal by-products destined for incineration, landfilling, biogas or
    composting stay within scope even when other legislation covers them. -/
theorem animalByProducts_for_incineration_in_scope (c p : Bool) :
    ({ material := .animalByProducts true, coveredByOtherUnionLaw := c, provedNonHazardous := p }
      : ScopeFacts).excluded = false := by
  simp [ScopeFacts.excluded]

/-! ## Definition of waste (Art. 3(1)) -/

/-- Art. 3(1): the three alternative limbs of the definition of waste ("discards or intends or
    is required to discard"), plus the indicator of C-9/00 Palin Granit. -/
structure HolderConduct where
  /-- Art. 3(1): the holder discards the substance or object. -/
  discards : Bool := false
  /-- Art. 3(1): the holder intends to discard it. -/
  intendsToDiscard : Bool := false
  /-- Art. 3(1): the holder is required to discard it. -/
  requiredToDiscard : Bool := false
  /-- C-9/00 Palin Granit, operative part, point 1 (Directive 75/442): storage for an indefinite
      length of time to await possible use shows that the holder discards or intends to
      discard. -/
  storedIndefinitelyAwaitingPossibleUse : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1): any one limb suffices. -/
def HolderConduct.meetsDefinition (h : HolderConduct) : Bool :=
  h.discards || h.intendsToDiscard || h.requiredToDiscard ||
    h.storedIndefinitelyAwaitingPossibleUse

/-! ## By-products (Art. 5) -/

/-- Art. 5(1): facts for the by-product test. -/
structure ByProductFacts where
  /-- Art. 5(1), chapeau: results from a production process whose primary aim is not the
      production of that substance or object. -/
  productionResidue : Bool
  /-- Art. 5(1)(a): further use is certain. -/
  furtherUseCertain : Bool
  /-- Art. 5(1)(b): usable directly without further processing other than normal industrial
      practice. -/
  usableWithoutFurtherProcessing : Bool
  /-- Art. 5(1)(c): produced as an integral part of a production process. -/
  integralPartOfProduction : Bool
  /-- Art. 5(1)(d): further use is lawful (product, environmental and health requirements, no
      overall adverse impacts). -/
  furtherUseLawful : Bool
  /-- C-9/00 Palin Granit, paras. 36 and 38: indefinite storage awaiting a possible use means
      that reuse is not certain. -/
  storedIndefinitelyAwaitingPossibleUse : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(1)(a) read with C-9/00 Palin Granit, para. 36: certainty of further use. -/
def ByProductFacts.useCertain (b : ByProductFacts) : Bool :=
  b.furtherUseCertain && !b.storedIndefinitelyAwaitingPossibleUse

/-- Art. 5(1): a by-product requires the chapeau and all four cumulative conditions. -/
def ByProductFacts.isByProduct (b : ByProductFacts) : Bool :=
  b.productionResidue && b.useCertain && b.usableWithoutFurtherProcessing &&
    b.integralPartOfProduction && b.furtherUseLawful

/-- Art. 5(1): a by-product meets the chapeau and each of points (a) to (d). -/
theorem byProduct_requires_all (b : ByProductFacts) (h : b.isByProduct = true) :
    b.productionResidue = true ∧ b.furtherUseCertain = true ∧
      b.usableWithoutFurtherProcessing = true ∧ b.integralPartOfProduction = true ∧
      b.furtherUseLawful = true := by
  simp [ByProductFacts.isByProduct, ByProductFacts.useCertain] at h
  exact ⟨h.1.1.1.1, h.1.1.1.2.1, h.1.1.2, h.1.2, h.2⟩

/-- Art. 5(1): the chapeau and the four conditions together suffice. -/
theorem byProduct_of_all (b : ByProductFacts) (h0 : b.productionResidue = true)
    (ha : b.furtherUseCertain = true) (hs : b.storedIndefinitelyAwaitingPossibleUse = false)
    (hb : b.usableWithoutFurtherProcessing = true) (hc : b.integralPartOfProduction = true)
    (hd : b.furtherUseLawful = true) : b.isByProduct = true := by
  simp [ByProductFacts.isByProduct, ByProductFacts.useCertain, h0, ha, hs, hb, hc, hd]

/-- Art. 5(1), non-vacuity of `byProduct_requires_all`: a residue meeting all conditions. -/
theorem byProduct_witness : ∃ b : ByProductFacts, b.isByProduct = true :=
  ⟨{ productionResidue := true, furtherUseCertain := true,
     usableWithoutFurtherProcessing := true, integralPartOfProduction := true,
     furtherUseLawful := true }, rfl⟩

/-- C-129/96 Inter-Environnement Wallonie, operative part, point 1 (Directive 75/442), now
    Art. 5(1)(c): being an integral part of a production process is not sufficient on its own. -/
theorem integralPart_not_sufficient :
    ∃ b : ByProductFacts, b.integralPartOfProduction = true ∧ b.isByProduct = false :=
  ⟨{ productionResidue := true, furtherUseCertain := false,
     usableWithoutFurtherProcessing := true, integralPartOfProduction := true,
     furtherUseLawful := true }, rfl, rfl⟩

/-- C-9/00 Palin Granit, para. 38, now Art. 5(1)(a): leftover stone stored indefinitely for a
    possible use is not a by-product, whatever the other conditions. -/
theorem palinGranit (b : ByProductFacts) (h : b.storedIndefinitelyAwaitingPossibleUse = true) :
    b.isByProduct = false := by
  simp [ByProductFacts.isByProduct, ByProductFacts.useCertain, h]

/-! ## End-of-waste status (Art. 6) -/

/-- Art. 6(2) to (4): the level at which end-of-waste criteria apply to the waste type. -/
inductive CriteriaLevel where
  /-- Art. 6(2): Union implementing act. -/
  | union
  /-- Art. 6(3): national detailed criteria. -/
  | national
  /-- Art. 6(4): case-by-case decision or verification by the Member State. -/
  | caseByCase
  /-- No criteria at either level and no case-by-case decision. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 6(3) and (4): national criteria apply only where Union criteria are not set, and a
    case-by-case decision only where neither exists. -/
def CriteriaLevel.applicable (unionCriteria nationalCriteria caseByCaseDecision : Bool) :
    CriteriaLevel :=
  if unionCriteria then .union
  else if nationalCriteria then .national
  else if caseByCaseDecision then .caseByCase
  else .none

/-- Art. 6(1): facts for the end-of-waste test. -/
structure EndOfWasteFacts where
  /-- Art. 6(1), chapeau: the waste has undergone a recycling or other recovery operation. -/
  underwentRecovery : Bool
  /-- Art. 6(1)(a): to be used for specific purposes. -/
  specificPurpose : Bool
  /-- Art. 6(1)(b): a market or demand exists. -/
  marketOrDemand : Bool
  /-- Art. 6(1)(c): technical requirements, legislation and product standards are met. -/
  technicalAndProductRequirements : Bool
  /-- Art. 6(1)(d): no overall adverse environmental or human health impacts. -/
  noOverallAdverseImpact : Bool
  /-- Art. 6(2) to (4): the applicable level of criteria. -/
  criteria : CriteriaLevel
  /-- Art. 6(2) to (4): the detailed criteria of that level are met (for a case-by-case
      decision: the Member State has so decided). -/
  criteriaSatisfied : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): the chapeau and the four cumulative conditions. -/
def EndOfWasteFacts.conditionsMet (e : EndOfWasteFacts) : Bool :=
  e.underwentRecovery && e.specificPurpose && e.marketOrDemand &&
    e.technicalAndProductRequirements && e.noOverallAdverseImpact

/-- Art. 6(1) to (4) and C-60/18 Tallinna Vesi: end-of-waste status is recognised when the
    conditions are met and criteria exist at some level and are met; the holder cannot obtain
    recognition where there are no criteria and no case-by-case decision. -/
def EndOfWasteFacts.recognised (e : EndOfWasteFacts) : Bool :=
  e.conditionsMet && e.criteria != .none && e.criteriaSatisfied

/-- Art. 6(1): recognised end-of-waste status requires the chapeau and all four conditions. -/
theorem endOfWaste_requires_all (e : EndOfWasteFacts) (h : e.recognised = true) :
    e.underwentRecovery = true ∧ e.specificPurpose = true ∧ e.marketOrDemand = true ∧
      e.technicalAndProductRequirements = true ∧ e.noOverallAdverseImpact = true := by
  simp [EndOfWasteFacts.recognised, EndOfWasteFacts.conditionsMet] at h
  exact ⟨h.1.1.1.1.1.1, h.1.1.1.1.1.2, h.1.1.1.1.2, h.1.1.1.2, h.1.1.2⟩

/-- C-60/18 Tallinna Vesi, operative part (on the original 2008 wording of Art. 6(4), applied
    to the current text as an assumption): without Union or national criteria and without a
    case-by-case decision, the four conditions of Art. 6(1) do not by themselves give the
    holder end-of-waste status. -/
theorem tallinnaVesi (e : EndOfWasteFacts) (h : e.criteria = .none) : e.recognised = false := by
  simp [EndOfWasteFacts.recognised, h]

/-- Art. 6(1) and (3), non-vacuity of `endOfWaste_requires_all`: recovered waste meeting
    national criteria. -/
theorem endOfWaste_witness : ∃ e : EndOfWasteFacts, e.recognised = true :=
  ⟨{ underwentRecovery := true, specificPurpose := true, marketOrDemand := true,
     technicalAndProductRequirements := true, noOverallAdverseImpact := true,
     criteria := .national, criteriaSatisfied := true }, rfl⟩

/-- Art. 6(1) and C-60/18: the converse of `endOfWaste_requires_all` fails. -/
theorem conditions_not_sufficient :
    ∃ e : EndOfWasteFacts, e.conditionsMet = true ∧ e.recognised = false :=
  ⟨{ underwentRecovery := true, specificPurpose := true, marketOrDemand := true,
     technicalAndProductRequirements := true, noOverallAdverseImpact := true,
     criteria := .none, criteriaSatisfied := true }, rfl, rfl⟩

/-- Art. 3(1), Art. 5(1) and Art. 6(1): a substance or object, with the optional by-product and
    end-of-waste assessments. -/
structure Item where
  /-- Art. 3(1): the holder's conduct. -/
  conduct : HolderConduct := {}
  /-- Art. 5: by-product assessment, if the item is a production residue. -/
  byProduct : Option ByProductFacts := none
  /-- Art. 6: end-of-waste assessment, if the item has undergone recovery. -/
  endOfWaste : Option EndOfWasteFacts := none
  deriving DecidableEq, Repr

/-- Art. 5(1) and C-9/00 Palin Granit, para. 36: the item is a by-product; indefinite storage
    awaiting possible use, recorded on the holder's conduct, also defeats certainty of use. -/
def Item.byProductRecognised (i : Item) : Bool :=
  match i.byProduct with
  | none => false
  | some b => b.isByProduct && !i.conduct.storedIndefinitelyAwaitingPossibleUse

/-- Art. 6(1): the item has ceased to be waste. -/
def Item.endOfWasteRecognised (i : Item) : Bool :=
  match i.endOfWaste with
  | none => false
  | some e => e.recognised

/-- Arts. 3(1), 5(1) and 6(1): the item is waste when the definition is met and it is neither a
    by-product nor has it ceased to be waste. -/
def Item.isWaste (i : Item) : Bool :=
  i.conduct.meetsDefinition && !i.byProductRecognised && !i.endOfWasteRecognised

/-- Art. 3(1), Art. 5(1)(a) and C-9/00 Palin Granit, operative part, point 1: an item stored
    indefinitely to await possible use is waste unless it has ceased to be waste, whatever its
    by-product assessment. -/
theorem Item.palinGranit (i : Item) (hs : i.conduct.storedIndefinitelyAwaitingPossibleUse = true)
    (he : i.endOfWaste = none) : i.isWaste = true := by
  cases hb : i.byProduct <;>
    simp [Item.isWaste, Item.byProductRecognised, Item.endOfWasteRecognised,
      HolderConduct.meetsDefinition, hs, he, hb]

/-- Art. 6(1): an item that has ceased to be waste is not waste. -/
theorem endOfWaste_not_waste (i : Item) (e : EndOfWasteFacts) (he : i.endOfWaste = some e)
    (hr : e.recognised = true) : i.isWaste = false := by
  simp [Item.isWaste, Item.endOfWasteRecognised, he, hr]

/-! ## Hazardous waste (Art. 3(2), Annex III, Art. 7) -/

/-- Annex III: the hazardous properties HP 1 to HP 15. -/
inductive HP where
  /-- Annex III, HP 1 explosive. -/
  | hp1
  /-- Annex III, HP 2 oxidising. -/
  | hp2
  /-- Annex III, HP 3 flammable. -/
  | hp3
  /-- Annex III, HP 4 irritant (skin irritation and eye damage). -/
  | hp4
  /-- Annex III, HP 5 specific target organ toxicity or aspiration toxicity. -/
  | hp5
  /-- Annex III, HP 6 acute toxicity. -/
  | hp6
  /-- Annex III, HP 7 carcinogenic. -/
  | hp7
  /-- Annex III, HP 8 corrosive. -/
  | hp8
  /-- Annex III, HP 9 infectious. -/
  | hp9
  /-- Annex III, HP 10 toxic for reproduction. -/
  | hp10
  /-- Annex III, HP 11 mutagenic. -/
  | hp11
  /-- Annex III, HP 12 release of an acute toxic gas. -/
  | hp12
  /-- Annex III, HP 13 sensitising. -/
  | hp13
  /-- Annex III, HP 14 ecotoxic. -/
  | hp14
  /-- Annex III, HP 15 capable of exhibiting a property not directly displayed. -/
  | hp15
  deriving DecidableEq, Repr

/-- Art. 3(2) and (2a): hazardous waste displays one or more Annex III properties; other waste
    is non-hazardous. -/
def isHazardous (props : List HP) : Bool := !props.isEmpty

/-- Annex III, Tables 6 to 8: CMR categories (1A, 1B, 2). -/
inductive CMRCategory where
  /-- Category 1A. -/
  | cat1A
  /-- Category 1B. -/
  | cat1B
  /-- Category 2. -/
  | cat2
  deriving DecidableEq, Repr

/-- Annex III, HP 7 (Table 6) and HP 11 (Table 8): 0.1 % for categories 1A and 1B (H350,
    H340), 1.0 % for category 2 (H351, H341). -/
def carcMutaLimitBp : CMRCategory → Nat
  | .cat1A | .cat1B => 10
  | .cat2 => 100

/-- Annex III, HP 10 (Table 7): 0.3 % for Repr. 1A and 1B (H360), 3.0 % for Repr. 2 (H361). -/
def reprLimitBp : CMRCategory → Nat
  | .cat1A | .cat1B => 30
  | .cat2 => 300

/-- Helper for Annex III: sum of the concentrations at or above a cut-off value. -/
def sumAbove (cutoff : Nat) (xs : List Nat) : Nat :=
  (xs.filter (fun x => cutoff ≤ x)).foldl (· + ·) 0

/-- Annex III: constituent concentrations (in basis points) by hazard classification. -/
structure Constituents where
  /-- Annex III, HP 7: carcinogenic substances (category, concentration). -/
  carcinogenic : List (CMRCategory × Nat) := []
  /-- Annex III, HP 10: substances toxic for reproduction. -/
  reprotoxic : List (CMRCategory × Nat) := []
  /-- Annex III, HP 11: mutagenic substances. -/
  mutagenic : List (CMRCategory × Nat) := []
  /-- Annex III, HP 4 and HP 8: Skin Corr. 1A (H314). -/
  skinCorr1A : List Nat := []
  /-- Annex III, HP 8: Skin Corr. 1B or 1C (H314). -/
  skinCorr1BC : List Nat := []
  /-- Annex III, HP 4: Eye Dam. 1 (H318). -/
  eyeDam1 : List Nat := []
  /-- Annex III, HP 4: Skin Irrit. 2 (H315) and Eye Irrit. 2 (H319). -/
  irritant : List Nat := []
  /-- Annex III, HP 14: ozone depleting (H420). -/
  h420 : List Nat := []
  /-- Annex III, HP 14: aquatic acute (H400). -/
  h400 : List Nat := []
  /-- Annex III, HP 14: aquatic chronic 1 (H410). -/
  h410 : List Nat := []
  /-- Annex III, HP 14: aquatic chronic 2 (H411). -/
  h411 : List Nat := []
  /-- Annex III, HP 14: aquatic chronic 3 (H412). -/
  h412 : List Nat := []
  /-- Annex III, HP 14: aquatic chronic 4 (H413). -/
  h413 : List Nat := []
  /-- Annex III: properties established by test methods or other rules outside this model
      (HP 1 to 3, 5, 6, 9, 12, 13 and 15). -/
  otherProperties : List HP := []
  deriving Repr

/-- Annex III, HP 7: an individual carcinogenic substance at or above its limit. -/
def Constituents.hp7 (c : Constituents) : Bool :=
  c.carcinogenic.any (fun p => carcMutaLimitBp p.1 ≤ p.2)

/-- Annex III, HP 10: an individual reprotoxic substance at or above its limit. -/
def Constituents.hp10 (c : Constituents) : Bool :=
  c.reprotoxic.any (fun p => reprLimitBp p.1 ≤ p.2)

/-- Annex III, HP 11: an individual mutagenic substance at or above its limit. -/
def Constituents.hp11 (c : Constituents) : Bool :=
  c.mutagenic.any (fun p => carcMutaLimitBp p.1 ≤ p.2)

/-- Annex III, HP 8: Skin Corr. 1A, 1B or 1C substances (cut-off 1.0 %) summing to 5 % or
    more. -/
def Constituents.hp8 (c : Constituents) : Bool :=
  500 ≤ sumAbove 100 (c.skinCorr1A ++ c.skinCorr1BC)

/-- Annex III, HP 4 (cut-off 1 %): Skin Corr. 1A summing to 1 %, H318 summing to 10 %, or H315
    and H319 summing to 20 %; HP 4 does not apply if the waste is classified as HP 8. -/
def Constituents.hp4 (c : Constituents) : Bool :=
  !c.hp8 && (100 ≤ sumAbove 100 c.skinCorr1A || 1000 ≤ sumAbove 100 c.eyeDam1 ||
    2000 ≤ sumAbove 100 c.irritant)

/-- Annex III, HP 14: H420 at 0.1 %; H400 summing to 25 % (cut-off 0.1 %); the weighted sum
    100 H410 + 10 H411 + H412 at 25 %; or the plain sum of H410 to H413 at 25 % (cut-offs 0.1 %
    for H410 and 1 % for the others). -/
def Constituents.hp14 (c : Constituents) : Bool :=
  c.h420.any (fun x => 10 ≤ x) ||
    2500 ≤ sumAbove 10 c.h400 ||
    2500 ≤ 100 * sumAbove 10 c.h410 + 10 * sumAbove 100 c.h411 + sumAbove 100 c.h412 ||
    2500 ≤ sumAbove 10 c.h410 + sumAbove 100 c.h411 + sumAbove 100 c.h412 +
      sumAbove 100 c.h413

/-- Annex III: the properties displayed by the waste. -/
def Constituents.properties (c : Constituents) : List HP :=
  (if c.hp4 then [HP.hp4] else []) ++ (if c.hp7 then [HP.hp7] else []) ++
    (if c.hp8 then [HP.hp8] else []) ++ (if c.hp10 then [HP.hp10] else []) ++
    (if c.hp11 then [HP.hp11] else []) ++ (if c.hp14 then [HP.hp14] else []) ++
    c.otherProperties

/-- Annex III, note to HP 4: HP 4 and HP 8 are never both assigned. -/
theorem hp4_hp8_exclusive (c : Constituents) : ¬ (c.hp4 = true ∧ c.hp8 = true) := by
  intro ⟨h4, h8⟩
  simp [Constituents.hp4, h8] at h4

/-- Art. 7(1) to (4): classification of a waste on the list of waste. -/
structure ListedWaste where
  /-- Art. 7(1): the list of waste marks the entry as hazardous. -/
  listedAsHazardous : Bool
  /-- Art. 7(2) and (3): Annex III properties the waste displays. -/
  properties : List HP
  /-- Art. 7(4): the properties were lost by diluting or mixing to lower concentrations. -/
  propertiesLostByDilution : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(2): a Member State may treat as hazardous waste not so listed that displays an
    Annex III property. -/
def ListedWaste.mayBeTreatedAsHazardous (w : ListedWaste) : Bool :=
  w.listedAsHazardous || isHazardous w.properties

/-- Art. 7(3) and (4) and Art. 7(6): listed hazardous waste may be treated as non-hazardous only
    on evidence that it displays no Annex III property, not achieved by dilution or mixing. -/
def ListedWaste.mayBeTreatedAsNonHazardous (w : ListedWaste) : Bool :=
  !w.listedAsHazardous || (!isHazardous w.properties && !w.propertiesLostByDilution)

/-- Art. 7(4): dilution never reclassifies listed hazardous waste. -/
theorem dilution_no_reclassification (w : ListedWaste) (hl : w.listedAsHazardous = true)
    (hd : w.propertiesLostByDilution = true) : w.mayBeTreatedAsNonHazardous = false := by
  simp [ListedWaste.mayBeTreatedAsNonHazardous, hl, hd]

/-! ## Waste hierarchy (Art. 4) -/

/-- Art. 4(1): the five steps of the waste hierarchy. -/
inductive Tier where
  /-- Art. 4(1)(a). -/
  | prevention
  /-- Art. 4(1)(b). -/
  | preparingForReuse
  /-- Art. 4(1)(c). -/
  | recycling
  /-- Art. 4(1)(d): other recovery, e.g. energy recovery. -/
  | otherRecovery
  /-- Art. 4(1)(e). -/
  | disposal
  deriving DecidableEq, Repr

/-- Art. 4(1): the priority order (0 is the highest priority). -/
def Tier.rank : Tier → Nat
  | .prevention => 0
  | .preparingForReuse => 1
  | .recycling => 2
  | .otherRecovery => 3
  | .disposal => 4

/-- Art. 4(2): the option chosen for a waste stream. -/
structure HierarchyChoice where
  /-- The option chosen. -/
  chosen : Tier
  /-- The highest-priority option available for the stream (input). -/
  bestAvailable : Tier
  /-- Art. 4(2): departure justified by life-cycle thinking on the overall impacts. -/
  lifeCycleJustified : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(2): the choice departs from the hierarchy. -/
def HierarchyChoice.departs (c : HierarchyChoice) : Bool :=
  c.bestAvailable.rank < c.chosen.rank

/-- Art. 4(1) and (2): the hierarchy is followed, or the departure is justified by life-cycle
    thinking. -/
def HierarchyChoice.lawful (c : HierarchyChoice) : Bool :=
  !c.departs || c.lifeCycleJustified

/-- Art. 4(2): a lawful departure from the hierarchy is a justified one. -/
theorem departure_needs_justification (c : HierarchyChoice) (hd : c.departs = true)
    (hl : c.lawful = true) : c.lifeCycleJustified = true := by
  simpa [HierarchyChoice.lawful, hd] using hl

/-- Art. 4(2): counterexample to "the highest available step is always required": energy
    recovery chosen over available recycling is lawful when life-cycle thinking justifies it. -/
theorem justified_departure_lawful :
    ∃ c : HierarchyChoice, c.departs = true ∧ c.lawful = true :=
  ⟨{ chosen := .otherRecovery, bestAvailable := .recycling, lifeCycleJustified := true },
    rfl, rfl⟩

/-! ## Extended producer responsibility (Arts. 8 and 8a) -/

/-- Art. 8(1), third and fourth subparagraphs: how the general minimum requirements of
    Art. 8a apply. -/
inductive Art8aApplication where
  /-- Art. 8(1), third subparagraph: the Member State establishes an EPR scheme. -/
  | mandatory
  /-- Art. 8(1), fourth subparagraph: producers assume responsibility of their own accord and
      the Member State decides that some or all requirements apply. -/
  | asDecidedByMemberState
  /-- No EPR scheme and no voluntary producer responsibility. -/
  | notApplicable
  deriving DecidableEq, Repr

/-- Art. 8(1), third and fourth subparagraphs: Art. 8a applies in full to EPR schemes
    established by the Member State, and as the Member State decides to producers acting of
    their own accord. -/
def art8aApplication (schemeEstablished voluntaryProducerResponsibility : Bool) :
    Art8aApplication :=
  if schemeEstablished then .mandatory
  else if voluntaryProducerResponsibility then .asDecidedByMemberState
  else .notApplicable

/-- Art. 8a(1)(a) to (d): Member State duties when an EPR scheme is established. -/
structure SchemeSetup where
  /-- Art. 8a(1)(a): roles and responsibilities clearly defined. -/
  rolesDefined : Bool
  /-- Art. 8a(1)(b): waste management targets set in line with the hierarchy. -/
  targetsSet : Bool
  /-- Art. 8a(1)(c): reporting system in place. -/
  reportingSystem : Bool
  /-- Art. 8a(1)(d): equal treatment of producers regardless of origin or size. -/
  equalTreatment : Bool
  deriving DecidableEq, Repr

/-- Art. 8a(1): all four requirements. -/
def SchemeSetup.compliant (s : SchemeSetup) : Bool :=
  s.rolesDefined && s.targetsSet && s.reportingSystem && s.equalTreatment

/-- Art. 8a(3)(a) to (e): requirements on each producer or producer responsibility
    organisation. -/
structure ProducerSide where
  /-- Art. 8a(3)(a): coverage not limited to the most profitable areas. -/
  coverageNotCherryPicked : Bool
  /-- Art. 8a(3)(b): collection systems appropriately available. -/
  collectionAvailable : Bool
  /-- Art. 8a(3)(c): financial (or financial and organisational) means. -/
  financialMeans : Bool
  /-- Art. 8a(3)(d): self-control mechanism, with independent audits where relevant. -/
  selfControl : Bool
  /-- Art. 8a(3)(e): public information on target attainment (and ownership, fees and
      selection of operators for collective schemes). -/
  publicInformation : Bool
  deriving DecidableEq, Repr

/-- Art. 8a(3): all five requirements. -/
def ProducerSide.compliant (p : ProducerSide) : Bool :=
  p.coverageNotCherryPicked && p.collectionAvailable && p.financialMeans && p.selfControl &&
    p.publicInformation

/-- Art. 8a(4)(a), last sentence: the legal basis of an EPR scheme. -/
inductive EPRBasis where
  /-- End-of-life vehicles, Directive 2000/53/EC. -/
  | endOfLifeVehicles
  /-- Batteries, Directive 2006/66/EC. -/
  | batteries
  /-- Waste electrical and electronic equipment, Directive 2012/19/EU. -/
  | weee
  /-- Textiles, Art. 22a. -/
  | textiles
  /-- Any other scheme. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8a(4)(a), last sentence: the full cost coverage rule does not apply to schemes under
    Directives 2000/53/EC, 2006/66/EC or 2012/19/EU. -/
def EPRBasis.fullCostCoverageApplies : EPRBasis → Bool
  | .endOfLifeVehicles | .batteries | .weee => false
  | _ => true

/-- Art. 8a(4), second subparagraph: whether the scheme's targets come from Union law or solely
    from national law. -/
inductive TargetSource where
  /-- Points (i): targets established under Union legislative acts. -/
  | unionLaw
  /-- Points (ii) and (iii): targets solely in Member State legislation. -/
  | nationalOnly
  deriving DecidableEq, Repr

/-- Art. 8a(4)(ii) and (iii) and Art. 8a(7): the cut-off date of 4 July 2018. -/
def eprCutoff : Date := ⟨2018, 7, 4⟩

/-- Art. 8a(4), second subparagraph, points (i) to (iii): minimum share of the necessary costs
    borne by producers under the derogation: 80 %, or 50 % for schemes established before
    4 July 2018 for targets solely in national law. -/
def minimumProducerShareBp (src : TargetSource) (established : Date) : Nat :=
  match src with
  | .unionLaw => 8000
  | .nationalOnly => if established < eprCutoff then 5000 else 8000

/-- Art. 8a(4): a departure from full cost coverage. -/
structure CostDerogation where
  /-- Art. 8a(4)(i) to (iii): source of the targets. -/
  source : TargetSource
  /-- Art. 8a(4)(ii) and (iii): date the scheme was established. -/
  established : Date
  /-- Share of the necessary costs borne by producers. -/
  producerShareBp : Nat
  /-- Art. 8a(4), second subparagraph: the remaining costs are borne by original waste
      producers or distributors. -/
  remainderByWasteProducersOrDistributors : Bool
  /-- Art. 8a(4), last sentence: for schemes established before 4 July 2018, the share borne by
      producers before the derogation was used. -/
  previousShareBp : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 8a(4), second and third subparagraphs: the derogation respects the floor, places the
    remainder on original waste producers or distributors, and does not lower the producers'
    share under schemes established before 4 July 2018. -/
def CostDerogation.compliant (c : CostDerogation) : Bool :=
  decide (minimumProducerShareBp c.source c.established ≤ c.producerShareBp) &&
    c.remainderByWasteProducersOrDistributors &&
    (!decide (c.established < eprCutoff) || decide (c.previousShareBp ≤ c.producerShareBp))

/-- Art. 8a(4)(i) to (iii): producers never bear less than half of the necessary costs. -/
theorem minimumProducerShare_ge_half (src : TargetSource) (d : Date) :
    5000 ≤ minimumProducerShareBp src d := by
  cases src <;> simp only [minimumProducerShareBp] <;> (try split) <;> decide

/-- Art. 8a(4)(i): the 50 % floor is never available for Union-law targets. -/
theorem union_targets_floor (d : Date) : minimumProducerShareBp .unionLaw d = 8000 := rfl

/-- Art. 8a(7): schemes established before 4 July 2018 comply by 5 January 2023, battery
    schemes by 18 August 2025 (as amended by Regulation (EU) 2023/1542). -/
def existingSchemeDeadline (basis : EPRBasis) : Date :=
  if basis = .batteries then ⟨2025, 8, 18⟩ else ⟨2023, 1, 5⟩

/-! ## Textiles EPR (Arts. 3(4b), 22a, 22b, 22d and 41, inserted by Directive (EU) 2025/1892) -/

/-- Art. 3(4b)(a) to (d): the limbs of the definition of producer of textile, textile-related or
    footwear products listed in Annex IVc. -/
inductive TextileProducerLimb where
  /-- Art. 3(4b)(a): established manufacturer under its own name or trademark. -/
  | ownBrandManufacturer
  /-- Art. 3(4b)(b): established reseller under its own name of products made by others. -/
  | ownBrandReseller
  /-- Art. 3(4b)(c): established first supplier of products from another Member State or a
      third country. -/
  | firstSupplier
  /-- Art. 3(4b)(d): distance seller established in another Member State or a third country. -/
  | distanceSeller
  deriving DecidableEq, Repr

/-- Art. 3(4b): an operator supplying textile products in a Member State. -/
structure TextileOperator where
  /-- Art. 3(4b)(a) to (d): the limb met, if any. -/
  limb : Option TextileProducerLimb
  /-- Art. 3(4b), last subparagraph: supplies only used products fit for re-use or products
      derived from used or waste products. -/
  onlyUsedOrDerivedProducts : Bool := false
  /-- Art. 3(4b), last subparagraph: self-employed tailor producing customised products. -/
  selfEmployedTailor : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(4b): the operator is a producer for the textile EPR scheme. -/
def TextileOperator.isProducer (o : TextileOperator) : Bool :=
  o.limb.isSome && !o.onlyUsedOrDerivedProducts && !o.selfEmployedTailor

/-- Art. 22a(3): a distance seller established in another Member State must appoint an
    authorised representative (for a third-country seller the Member State may require it). -/
def TextileOperator.mustAppointRepresentative (o : TextileOperator)
    (establishedInOtherMemberState : Bool) : Bool :=
  o.isProducer && o.limb == some .distanceSeller && establishedInOtherMemberState

/-- Art. 22a(14): textile EPR schemes established by 17 April 2028. -/
def textileSchemeDeadline : Date := ⟨2028, 4, 17⟩

/-- Art. 41, last paragraph: Arts. 22a to 22d apply to micro-enterprises from 17 April 2029. -/
def microEnterpriseStart : Date := ⟨2029, 4, 17⟩

/-- Art. 41, last paragraph: fewer than 10 persons and annual turnover and balance sheet each at
    most EUR 2 million (amounts in cents). -/
def isMicroEnterprise (employees turnoverCents balanceSheetCents : Nat) : Bool :=
  employees < 10 && turnoverCents ≤ 200000000 && balanceSheetCents ≤ 200000000

/-- Art. 41, last paragraph: whether Arts. 22a to 22d apply to the enterprise on a date: not
    before their insertion by Directive (EU) 2025/1892 on 16 October 2025, and for
    micro-enterprises not before 17 April 2029 (for other enterprises, subject to transposition
    by 17 June 2027 and the scheme deadline of Art. 22a(14)). -/
def textileRulesApply (micro : Bool) (d : Date) : Bool :=
  decide ((⟨2025, 10, 16⟩ : Date) ≤ d) && (!micro || decide (microEnterpriseStart ≤ d))

/-- Helper for Art. 22a(11): the earlier of two dates. -/
def earlier (a b : Date) : Date := if a ≤ b then a else b

/-- Art. 22a(10) and (11): first date of making available from which producers cover the
    collection costs: 16 October 2025 where a textile scheme already existed on that date,
    otherwise the national transposition date, at the latest 17 April 2028. -/
def costCoverageStart (schemeExistedOn16Oct2025 : Bool) (transposition : Date) : Date :=
  if schemeExistedOn16Oct2025 then ⟨2025, 10, 16⟩ else earlier transposition textileSchemeDeadline

/-- Art. 22b(6)(b): registration granted within 12 weeks of a complete application. -/
def registrationDeadline (complete : Date) : Date := complete.addDays (12 * 7)

/-- Art. 22d(2) and (3): separately collected used textiles are waste upon collection unless
    handed over directly by the end user and directly assessed as fit for re-use at the
    collection point by a re-use operator or social economy entity. -/
def textileWasteUponCollection (directlyAssessedFitForReuse : Bool) : Bool :=
  !directlyAssessedFitForReuse

/-- Art. 22d(6): compositional surveys of mixed municipal waste by 1 January 2026 and every five
    years thereafter; the `k`-th survey deadline. -/
def compositionalSurveyDeadline (k : Nat) : Date := ⟨2026 + 5 * k, 1, 1⟩

/-! ## Prevention (Arts. 9, 9a and 29) -/

/-- Art. 9(1): the minimum prevention measures (points (g) and (h) were deleted by Directive
    (EU) 2025/1892; food waste moved to Art. 9a). -/
inductive PreventionMeasure where
  /-- Art. 9(1)(a): sustainable production and consumption. -/
  | a
  /-- Art. 9(1)(b): durable, reparable, re-usable products. -/
  | b
  /-- Art. 9(1)(c): products containing critical raw materials. -/
  | c
  /-- Art. 9(1)(d): re-use and repair systems. -/
  | d
  /-- Art. 9(1)(e): spare parts, manuals and repair information. -/
  | e
  /-- Art. 9(1)(f): waste in industrial production, extraction, manufacturing, construction. -/
  | f
  /-- Art. 9(1)(i): hazardous substances, SCIP information to ECHA from 5 January 2021. -/
  | i
  /-- Art. 9(1)(j): waste not suitable for preparing for re-use or recycling. -/
  | j
  /-- Art. 9(1)(k): main sources of littering. -/
  | k
  /-- Art. 9(1)(l): marine litter. -/
  | l
  /-- Art. 9(1)(m): information campaigns. -/
  | m
  deriving DecidableEq, Repr

/-- Art. 9(1): all minimum measures. -/
def PreventionMeasure.all : List PreventionMeasure := [.a, .b, .c, .d, .e, .f, .i, .j, .k, .l, .m]

/-- Art. 29(1): a waste prevention programme sets out at least the measures of Art. 9(1). -/
def programmeComplete (measures : List PreventionMeasure) : Bool :=
  PreventionMeasure.all.all (fun x => measures.contains x)

/-- Art. 9a(4): deadline of the food waste reduction targets. -/
def foodTargetDeadline : Date := ⟨2030, 12, 31⟩

/-- Art. 9a(4)(a): food waste in processing and manufacturing reduced by 10 % against the
    annual average of 2021 to 2023 (tonnes). -/
def processingFoodTargetMet (w2021 w2022 w2023 current : Nat) : Bool :=
  current * 3 * 10000 ≤ (w2021 + w2022 + w2023) * 9000

/-- Art. 9a(4)(b): food waste per capita in retail, food services and households reduced by
    30 % against 2021 to 2023 (see the assumption on the per capita baseline). -/
def perCapitaFoodTargetMet (w2021 w2022 w2023 p2021 p2022 p2023 current population : Nat) :
    Bool :=
  current * (p2021 + p2022 + p2023) * 10000 ≤ (w2021 + w2022 + w2023) * population * 7000

/-- Art. 9a(4)(a): the target is monotone, a lower amount also meets it. -/
theorem processingFoodTarget_mono {a b c x y : Nat} (hxy : x ≤ y)
    (h : processingFoodTargetMet a b c y = true) : processingFoodTargetMet a b c x = true := by
  simp only [processingFoodTargetMet, decide_eq_true_eq] at h ⊢
  exact Nat.le_trans (Nat.mul_le_mul_right 10000 (Nat.mul_le_mul_right 3 hxy)) h

/-- Art. 9a(5): notification of an earlier reference year by 17 April 2027. -/
def earlierReferenceYearNotification : Date := ⟨2027, 4, 17⟩

/-! ## Recycling targets (Art. 11(2) to (5)) -/

/-- Art. 11(2)(c) to (e): the municipal waste targets. -/
inductive MunicipalTarget where
  /-- Art. 11(2)(c): 55 % by 2025. -/
  | c
  /-- Art. 11(2)(d): 60 % by 2030. -/
  | d
  /-- Art. 11(2)(e): 65 % by 2035. -/
  | e
  deriving DecidableEq, Repr

/-- Art. 11(2)(c) to (e): target year. -/
def MunicipalTarget.year : MunicipalTarget → Nat
  | .c => 2025
  | .d => 2030
  | .e => 2035

/-- Art. 11(2)(c) to (e): preparing for re-use and recycling, by weight. -/
def MunicipalTarget.rateBp : MunicipalTarget → Nat
  | .c => 5500
  | .d => 6000
  | .e => 6500

/-- Art. 11(5)(a) to (c): interim minimum when the deadline is postponed. -/
def MunicipalTarget.interimBp : MunicipalTarget → Nat
  | .c => 5000
  | .d => 5500
  | .e => 6000

/-- Art. 11(2) and (5): the interim minimum is five points below the target. -/
theorem MunicipalTarget.interim_lt (t : MunicipalTarget) : t.interimBp + 500 = t.rateBp := by
  cases t <;> rfl

/-- Art. 11(2) and (3): the rate required by one target in a calendar year, with a postponement
    of `delay` years (0 = none). -/
def MunicipalTarget.required (t : MunicipalTarget) (delay year : Nat) : Nat :=
  if delay = 0 then (if t.year ≤ year then t.rateBp else 0)
  else if t.year + delay ≤ year then t.rateBp
  else if t.year ≤ year then t.interimBp
  else 0

/-- Art. 11(3): postponements of points (c), (d) and (e), in years. -/
structure Postponement where
  /-- Postponement of Art. 11(2)(c). -/
  c : Nat := 0
  /-- Postponement of Art. 11(2)(d). -/
  d : Nat := 0
  /-- Postponement of Art. 11(2)(e). -/
  e : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 11(3): each deadline may be postponed by up to five years. -/
def Postponement.valid (p : Postponement) : Bool := p.c ≤ 5 && p.d ≤ 5 && p.e ≤ 5

/-- Art. 11(2) to (5): the municipal rate required in a calendar year: the highest of the
    applicable targets and interim minima (a postponement counts for at most five years). -/
def requiredRateBp (p : Postponement) (year : Nat) : Nat :=
  max (MunicipalTarget.c.required (min p.c 5) year)
    (max (MunicipalTarget.d.required (min p.d 5) year)
      (MunicipalTarget.e.required (min p.e 5) year))

/-- Art. 11(2)(c) to (e) and Art. 11a: the municipal waste prepared for re-use or recycled
    reaches the required share of the municipal waste generated. -/
def municipalTargetMet (p : Postponement) (year countedKg generatedKg : Nat) : Bool :=
  requiredRateBp p year * generatedKg ≤ countedKg * 10000

/-- Art. 11(2) and (5): the requirement of one target never falls over time. -/
theorem MunicipalTarget.required_mono (t : MunicipalTarget) (delay : Nat) {y y' : Nat}
    (h : y ≤ y') : t.required delay y ≤ t.required delay y' := by
  have hi := t.interim_lt
  unfold MunicipalTarget.required
  by_cases h0 : delay = 0
  · simp only [h0, ite_true]
    by_cases h1 : t.year ≤ y
    · simp [h1, Nat.le_trans h1 h]
    · simp [h1]
  · simp only [h0, ite_false]
    by_cases h2 : t.year + delay ≤ y
    · simp [h2, Nat.le_trans h2 h]
    · by_cases h3 : t.year + delay ≤ y'
      · simp only [h2, h3, ite_true, ite_false]
        split <;> omega
      · simp only [h2, h3, ite_false]
        by_cases h4 : t.year ≤ y
        · simp [h4, Nat.le_trans h4 h]
        · simp only [h4, ite_false]
          exact Nat.zero_le _

/-- Art. 11(2) to (5): the required municipal rate is non-decreasing over the years. This
    compares one rate against the thresholds of two years, not performance in different
    years. -/
theorem requiredRateBp_mono (p : Postponement) {y y' : Nat} (h : y ≤ y') :
    requiredRateBp p y ≤ requiredRateBp p y' := by
  have hc := MunicipalTarget.c.required_mono (min p.c 5) h
  have hd := MunicipalTarget.d.required_mono (min p.d 5) h
  have he := MunicipalTarget.e.required_mono (min p.e 5) h
  unfold requiredRateBp
  exact Nat.max_le.mpr ⟨Nat.le_trans hc (Nat.le_max_left _ _),
    Nat.le_trans (Nat.max_le.mpr ⟨Nat.le_trans hd (Nat.le_max_left _ _),
      Nat.le_trans he (Nat.le_max_right _ _)⟩) (Nat.le_max_right _ _)⟩

/-- Art. 11(2): a rate that meets the target of a year also meets the (lower or equal) target
    of every earlier year. -/
theorem municipalTargetMet_earlier (p : Postponement) {y y' counted generated : Nat}
    (h : y' ≤ y) (hm : municipalTargetMet p y counted generated = true) :
    municipalTargetMet p y' counted generated = true := by
  simp only [municipalTargetMet, decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_right _ (requiredRateBp_mono p h)) hm

/-- Art. 11(3) and (5): a postponement never raises the requirement of a target. -/
theorem MunicipalTarget.postponement_relief (t : MunicipalTarget) (delay year : Nat) :
    t.required delay year ≤ t.required 0 year := by
  have hi := t.interim_lt
  unfold MunicipalTarget.required
  simp only [ite_true]
  by_cases h0 : delay = 0
  · simp [h0]
  · simp only [h0, ite_false]
    split
    · have : t.year ≤ year := by omega
      simp [this]
    · split <;> (try split) <;> omega

/-- Art. 11(2)(d), non-vacuity of `municipalTargetMet_earlier`: 62 % in 2030 meets the 2030
    target. -/
theorem municipalTargetMet_witness : municipalTargetMet {} 2030 620 1000 = true := by decide

/-- Art. 11(3)(a): eligibility for postponement on 2013 performance (OECD and Eurostat joint
    questionnaire): less than 20 % prepared for re-use and recycled, or more than 60 %
    landfilled. -/
def postponementEligible (recycled2013Bp landfilled2013Bp : Nat) : Bool :=
  recycled2013Bp < 2000 || 6000 < landfilled2013Bp

/-- Art. 11(3)(b) under the assumption of the module docstring: the deadline is 31 December of
    the target year. -/
def MunicipalTarget.deadline (t : MunicipalTarget) : Date := ⟨t.year, 12, 31⟩

/-- Art. 11(3)(b), stricter reading: the deadline is 1 January of the target year. -/
def MunicipalTarget.deadlineStrict (t : MunicipalTarget) : Date := ⟨t.year, 1, 1⟩

/-- Art. 11(3)(b): notification at the latest 24 months before the deadline. -/
def notificationTimely (deadline notified : Date) : Bool :=
  decide (notified.addMonths 24 ≤ deadline)

/-- Art. 11(3): a Member State may postpone a deadline by up to five years if eligible, if it
    notified in time, and if it submitted an implementation plan under Annex IVb. -/
def mayPostpone (t : MunicipalTarget) (recycled2013Bp landfilled2013Bp : Nat) (notified : Date)
    (planSubmitted : Bool) (years : Nat) : Bool :=
  postponementEligible recycled2013Bp landfilled2013Bp && notificationTimely t.deadline notified &&
    planSubmitted && decide (years ≤ 5)

/-- Art. 11(4): Commission request to revise the plan within three months of receipt. -/
def planRevisionRequestDeadline (received : Date) : Date := received.addMonths 3

/-- Art. 11(2)(a): 50 % of household paper, metal, plastic and glass from 2020. -/
def householdMaterialsTargetMet (year countedKg generatedKg : Nat) : Bool :=
  year < 2020 || 5000 * generatedKg ≤ countedKg * 10000

/-- Art. 11(2)(b): 70 % of non-hazardous construction and demolition waste (excluding list code
    17 05 04) prepared for re-use, recycled or otherwise materially recovered, including
    backfilling, from 2020. -/
def constructionTargetMet (year recoveredKg generatedKg : Nat) : Bool :=
  year < 2020 || 7000 * generatedKg ≤ recoveredKg * 10000

/-! ## Calculation rules (Art. 11a) -/

/-- Art. 11a: the operation a quantity of municipal waste underwent. -/
inductive LotKind where
  /-- Art. 11a(1)(b): prepared for re-use. -/
  | preparedForReuse
  /-- Art. 11a(1)(c) and (2), first subparagraph: measured when entering recycling. -/
  | enteringRecycling
  /-- Art. 11a(2), second subparagraph: measured at the output of sorting, provided it is
      subsequently recycled and losses before recycling are deducted. -/
  | sortingOutput (subsequentlyRecycled lossesDeducted : Bool)
  /-- Art. 11a(4): aerobic or anaerobic treatment of municipal bio-waste, with output of
      similar recycled content used as a recycled product (and benefits where used on land). -/
  | bioWasteTreatment (separatelyCollectedOrAtSource qualifyingOutput : Bool)
  /-- Art. 11a(5): end-of-waste material after a preparatory operation; the flag is true when
      destined for reprocessing, false for fuels, incineration, backfilling or landfill. -/
  | endOfWasteMaterial (destinedForReprocessing : Bool)
  /-- Art. 11a(6): metals separated after incineration, meeting the quality criteria. -/
  | incinerationMetals (meetsQualityCriteria : Bool)
  /-- Art. 3(17): energy recovery is not recycling. -/
  | energyRecovery
  /-- Art. 3(17): backfilling is not recycling. -/
  | backfilling
  deriving DecidableEq, Repr

/-- Art. 11a(1) to (6): the operation counts as prepared for re-use or recycled in the data of a
    calendar year. -/
def LotKind.counts (year : Nat) : LotKind → Bool
  | .preparedForReuse | .enteringRecycling => true
  | .sortingOutput r l => r && l
  | .bioWasteTreatment sep out => out && (year < 2027 || sep)
  | .endOfWasteMaterial reprocessing => reprocessing
  | .incinerationMetals q => q
  | .energyRecovery | .backfilling => false

/-- Art. 11a: a quantity of municipal waste. -/
structure Lot where
  /-- The operation. -/
  kind : LotKind
  /-- Weight in kilograms. -/
  weightKg : Nat
  /-- Art. 11a(7): collected in the reporting Member State. -/
  collectedHere : Bool := true
  /-- Art. 11a(8): exported from the Union. -/
  exportedOutsideUnion : Bool := false
  /-- Art. 11a(8): Art. 11a(3) met, shipment compliant with Regulation 1013/2006 and treatment
      broadly equivalent to Union law. -/
  exportConditionsMet : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11a(1) to (8): the lot counts towards the targets of the reporting Member State. -/
def Lot.counts (year : Nat) (l : Lot) : Bool :=
  l.kind.counts year && l.collectedHere && (!l.exportedOutsideUnion || l.exportConditionsMet)

/-- Art. 11a(1)(a): weight prepared for re-use or recycled in a calendar year. -/
def countedKg (year : Nat) (lots : List Lot) : Nat :=
  ((lots.filter (Lot.counts year)).map Lot.weightKg).foldl (· + ·) 0

/-- Art. 3(17) and Art. 11a: energy recovery never counts as recycling. -/
theorem energyRecovery_never_counts (year : Nat) (l : Lot) (h : l.kind = .energyRecovery) :
    l.counts year = false := by
  simp [Lot.counts, h, LotKind.counts]

/-- Art. 11a(7): waste collected in another Member State never counts. -/
theorem collected_elsewhere_never_counts (year : Nat) (l : Lot) (h : l.collectedHere = false) :
    l.counts year = false := by
  simp [Lot.counts, h]

/-- Art. 11a(4), second subparagraph: counterexample to time invariance, mixed-collected
    bio-waste counts in 2026 but not from 2027. -/
theorem bioWaste_2027_change :
    (LotKind.bioWasteTreatment false true).counts 2026 = true ∧
      (LotKind.bioWasteTreatment false true).counts 2027 = false := ⟨rfl, rfl⟩

/-! ## Separate collection (Arts. 10(3), 11(1), 20(1) and 22(1)) -/

/-- Arts. 11(1), 20(1) and 22(1): waste streams subject to separate collection. -/
inductive Stream where
  /-- Art. 11(1), third subparagraph. -/
  | paper
  /-- Art. 11(1), third subparagraph. -/
  | metal
  /-- Art. 11(1), third subparagraph. -/
  | plastic
  /-- Art. 11(1), third subparagraph. -/
  | glass
  /-- Art. 11(1), third subparagraph: by 1 January 2025. -/
  | textiles
  /-- Art. 20(1): hazardous waste fractions produced by households, by 1 January 2025. -/
  | householdHazardous
  /-- Art. 22(1): bio-waste, by 31 December 2023. -/
  | bioWaste
  deriving DecidableEq, Repr

/-- Arts. 11(1), 20(1) and 22(1): date from which separate collection is due (`none`: no date
    in the current text, the duty applies). -/
def Stream.dueFrom : Stream → Option Date
  | .textiles | .householdHazardous => some ⟨2025, 1, 1⟩
  | .bioWaste => some ⟨2023, 12, 31⟩
  | _ => none

/-- Arts. 11(1) and 22(1): the duty is "subject to Article 10(2) and (3)"; Art. 20(1) is not. -/
def Stream.derogable : Stream → Bool
  | .householdHazardous => false
  | _ => true

/-- Art. 10(3)(a) to (d): grounds for derogating from separate collection; one suffices. -/
structure Art10Derogation where
  /-- Art. 10(3)(a): collecting together does not affect recovery potential or output quality. -/
  sameQualityTogether : Bool := false
  /-- Art. 10(3)(b): separate collection does not deliver the best environmental outcome. -/
  notBestEnvironmentalOutcome : Bool := false
  /-- Art. 10(3)(c): not technically feasible. -/
  notTechnicallyFeasible : Bool := false
  /-- Art. 10(3)(d): disproportionate economic costs. -/
  disproportionateCosts : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(3): at least one ground is met. -/
def Art10Derogation.granted (g : Art10Derogation) : Bool :=
  g.sameQualityTogether || g.notBestEnvironmentalOutcome || g.notTechnicallyFeasible ||
    g.disproportionateCosts

/-- Arts. 10(3), 11(1), 20(1) and 22(1): separate collection of the stream is required on the
    date. -/
def separateCollectionRequired (s : Stream) (d : Date) (g : Art10Derogation) : Bool :=
  (match s.dueFrom with
   | none => true
   | some due => decide (due ≤ d)) &&
    !(s.derogable && g.granted)

/-- Art. 22(1): bio-waste duty met by separation and recycling at source or separate collection
    without mixing. -/
def bioWasteCompliant (d : Date) (g : Art10Derogation) (atSource separatelyCollected : Bool) :
    Bool :=
  !separateCollectionRequired .bioWaste d g || atSource || separatelyCollected

/-- Art. 20(1): no Art. 10(3) derogation for household hazardous fractions. -/
theorem householdHazardous_no_derogation (d : Date) (g : Art10Derogation)
    (h : ⟨2025, 1, 1⟩ ≤ d) : separateCollectionRequired .householdHazardous d g = true := by
  simp [separateCollectionRequired, Stream.dueFrom, Stream.derogable, h]

/-! ## Costs (Art. 14) -/

/-- Art. 14: persons who may bear the costs of waste management. -/
inductive CostBearer where
  /-- Art. 14(1): the original waste producer. -/
  | originalProducer
  /-- Art. 14(1): the current waste holder. -/
  | currentHolder
  /-- Art. 14(1): a previous waste holder. -/
  | previousHolder
  /-- Art. 14(2): the producer of the product from which the waste came. -/
  | productProducer
  /-- Art. 14(2): distributors of the product, sharing the costs. -/
  | distributor
  deriving DecidableEq, Repr

/-- Art. 14(1) and (2): the polluter-pays bearers, extended to product producers and
    distributors only where the Member State so decides (or under Arts. 8 and 8a). -/
def CostBearer.mayBear (msExtendsToProducts : Bool) : CostBearer → Bool
  | .originalProducer | .currentHolder | .previousHolder => true
  | .productProducer | .distributor => msExtendsToProducts

/-- Art. 14(1): absent a Member State decision, product producers bear no waste management
    costs under Art. 14. -/
theorem polluterPays_default (b : CostBearer) (h : b.mayBear false = true) :
    b = .originalProducer ∨ b = .currentHolder ∨ b = .previousHolder := by
  cases b <;> simp_all [CostBearer.mayBear]

/-! ## Hazardous waste mixing ban (Arts. 18 and 20(2)) -/

/-- Art. 18: a mixing operation involving hazardous waste. -/
structure MixingOperation where
  /-- Art. 20(2): Art. 18 does not apply to mixed waste produced by households. -/
  householdMixedWaste : Bool := false
  /-- Art. 18(2): the Member State allows the derogation. -/
  memberStateAllows : Bool
  /-- Art. 18(2)(a): the operator holds a permit under Art. 23. -/
  permitArt23 : Bool
  /-- Art. 18(2)(b): Art. 13 complied with. -/
  art13Complied : Bool
  /-- Art. 18(2)(b): the adverse impact is not increased. -/
  noIncreasedImpact : Bool
  /-- Art. 18(2)(c): conforms to best available techniques. -/
  conformsBAT : Bool
  deriving DecidableEq, Repr

/-- Art. 18(1) and (2), Art. 20(2): the mixing is lawful. -/
def MixingOperation.lawful (m : MixingOperation) : Bool :=
  m.householdMixedWaste ||
    (m.memberStateAllows && m.permitArt23 && m.art13Complied && m.noIncreasedImpact &&
      m.conformsBAT)

/-- Art. 18(2)(a): outside mixed household waste, hazardous waste is mixed lawfully only by a
    permitted establishment, and only if the other two conditions hold. -/
theorem mixing_requires_permit (m : MixingOperation) (hh : m.householdMixedWaste = false)
    (h : m.lawful = true) :
    m.permitArt23 = true ∧ m.art13Complied = true ∧ m.noIncreasedImpact = true ∧
      m.conformsBAT = true := by
  simp [MixingOperation.lawful, hh] at h
  exact ⟨h.1.1.1.2, h.1.1.2, h.1.2, h.2⟩

/-- Art. 18(2), non-vacuity of `mixing_requires_permit`: permitted blending under BAT. -/
theorem mixing_witness :
    ∃ m : MixingOperation, m.householdMixedWaste = false ∧ m.lawful = true :=
  ⟨{ memberStateAllows := true, permitArt23 := true, art13Complied := true,
     noIncreasedImpact := true, conformsBAT := true }, rfl, rfl⟩

/-- Art. 20(2): carve-out, mixed household waste is outside the ban even without a permit. -/
theorem household_mixing_outside_ban :
    ∃ m : MixingOperation, m.permitArt23 = false ∧ m.lawful = true :=
  ⟨{ householdMixedWaste := true, memberStateAllows := false, permitArt23 := false,
     art13Complied := false, noIncreasedImpact := false, conformsBAT := false }, rfl, rfl⟩

/-- Art. 18(3): consequence of unlawful mixing. -/
inductive MixingRemedy where
  /-- Art. 18(3), first subparagraph: separation. -/
  | separation
  /-- Art. 18(3), second subparagraph: treatment in a facility permitted for the mixture. -/
  | treatmentInPermittedFacility
  deriving DecidableEq, Repr

/-- Art. 18(3): separation where technically feasible and necessary for Art. 13, otherwise
    treatment in a permitted facility. -/
def mixingRemedy (feasible necessary : Bool) : MixingRemedy :=
  if feasible && necessary then .separation else .treatmentInPermittedFacility

/-! ## Permits, exemptions and registration (Arts. 23 to 26) -/

/-- Art. 23(1)(a) to (f): minimum content of a permit. -/
structure PermitContent where
  /-- Art. 23(1)(a): types and quantities of waste. -/
  typesAndQuantities : Bool
  /-- Art. 23(1)(b): technical requirements per operation. -/
  technicalRequirements : Bool
  /-- Art. 23(1)(c): safety and precautionary measures. -/
  safetyMeasures : Bool
  /-- Art. 23(1)(d): method per operation. -/
  method : Bool
  /-- Art. 23(1)(e): monitoring and control. -/
  monitoring : Bool
  /-- Art. 23(1)(f): closure and after-care. -/
  closureAftercare : Bool
  deriving DecidableEq, Repr

/-- Art. 23(1): all six items. -/
def PermitContent.complete (p : PermitContent) : Bool :=
  p.typesAndQuantities && p.technicalRequirements && p.safetyMeasures && p.method &&
    p.monitoring && p.closureAftercare

/-- Art. 23(1), (3) and (4): a permit may be issued only with the minimum content, an acceptable
    method (Art. 13), and for incineration or co-incineration with energy recovery a condition of
    high energy efficiency. -/
def mayIssuePermit (content : PermitContent) (methodAcceptable energyRecoveryIncineration
    highEfficiencyCondition : Bool) : Bool :=
  content.complete && methodAcceptable && (!energyRecoveryIncineration || highEfficiencyCondition)

/-- Art. 24: disposal or recovery. -/
inductive TreatmentKind where
  /-- Disposal (Art. 3(19), Annex I). -/
  | disposal
  /-- Recovery (Art. 3(15), Annex II). -/
  | recovery
  deriving DecidableEq, Repr

/-- Arts. 23 to 26: an establishment or undertaking carrying out waste treatment. -/
structure TreatmentActivity where
  /-- Art. 24: disposal or recovery. -/
  kind : TreatmentKind
  /-- Art. 24(a): its own waste, at the place of production. -/
  ownWasteAtPlaceOfProduction : Bool := false
  /-- Art. 24(a) and Art. 25(2): the waste is hazardous. -/
  hazardous : Bool := false
  /-- Art. 24: the Member State has chosen to exempt the activity. -/
  memberStateExempts : Bool := false
  /-- Art. 25(1): general rules laid down for the activity. -/
  generalRules : Bool := false
  /-- Art. 25(2): specific conditions for hazardous waste. -/
  hazardousConditions : Bool := false
  deriving DecidableEq, Repr

/-- Art. 24(a) and (b): only disposal of own non-hazardous waste at the place of production, or
    recovery, may be exempted. -/
def TreatmentActivity.exemptible (a : TreatmentActivity) : Bool :=
  match a.kind with
  | .disposal => a.ownWasteAtPlaceOfProduction && !a.hazardous
  | .recovery => true

/-- Arts. 24 and 25: the activity is exempt from the permit requirement. -/
def TreatmentActivity.exempt (a : TreatmentActivity) : Bool :=
  a.memberStateExempts && a.exemptible && a.generalRules && (!a.hazardous || a.hazardousConditions)

/-- Art. 23(1): a permit is required unless the activity is exempt. -/
def TreatmentActivity.permitRequired (a : TreatmentActivity) : Bool := !a.exempt

/-- Art. 26(c): exempt establishments are registered by the competent authority. -/
def TreatmentActivity.registrationRequired (a : TreatmentActivity) : Bool := a.exempt

/-- Arts. 23(1) and 24(a): disposal of hazardous waste always requires a permit. -/
theorem hazardous_disposal_needs_permit (a : TreatmentActivity) (hk : a.kind = .disposal)
    (hh : a.hazardous = true) : a.permitRequired = true := by
  simp [TreatmentActivity.permitRequired, TreatmentActivity.exempt,
    TreatmentActivity.exemptible, hk, hh]

/-- Arts. 23(1) and 26: every treatment activity is either permitted or registered. -/
theorem permit_or_registration (a : TreatmentActivity) :
    a.permitRequired = true ∨ a.registrationRequired = true := by
  cases h : a.exempt <;> simp [TreatmentActivity.permitRequired,
    TreatmentActivity.registrationRequired, h]

/-! ## Records and reporting (Arts. 35 and 37) -/

/-- Art. 35(2): hazardous waste records kept for at least three years, or 12 months for
    transporters. -/
def recordRetentionMonths (transporter : Bool) : Nat := if transporter then 12 else 36

/-- Art. 35(2): earliest date on which a hazardous waste record may be discarded. -/
def recordsKeptUntil (recorded : Date) (transporter : Bool) : Date :=
  recorded.addMonths (recordRetentionMonths transporter)

/-- Art. 37(1), (3) and (4): data reported within 18 months of the end of the reporting year. -/
def reportingDeadline (year : Nat) : Date := (⟨year, 12, 31⟩ : Date).addMonths 18

/-! ## Final provisions (Arts. 40 to 42) -/

/-- Art. 42: publication in OJ L 312 of 22 November 2008. -/
def publication : Date := ⟨2008, 11, 22⟩

/-- Art. 42: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 40(1): transposition by 12 December 2010. -/
def transpositionDeadline : Date := ⟨2010, 12, 12⟩

/-- Art. 41: Directives 75/439/EEC, 91/689/EEC and 2006/12/EC repealed with effect from
    12 December 2010. -/
def repealDate : Date := ⟨2010, 12, 12⟩

/-- Directive (EU) 2025/1892, Art. 3: published on 26 September 2025, in force on the twentieth
    day following. -/
def revision2025EntryIntoForce : Date := (⟨2025, 9, 26⟩ : Date).addDays 20

/-- Directive (EU) 2025/1892, Art. 2(1): transposition by 17 June 2027. -/
def revision2025Transposition : Date := ⟨2027, 6, 17⟩

/-! ### Art. 39 of 32008L0098: committee procedure -/

/-- Art. 39(1) of 32008L0098: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art39Committee : String := "a committee"

/-- Art. 39(2) of 32008L0098: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art39ExaminationProcedure : Bool := true

/-- Art. 39(2) of 32008L0098: where the committee delivers no opinion, the Commission does not adopt the draft (third subparagraph of Art. 5(4) of Regulation 182/2011). -/
def art39NoOpinionBars : Bool := true

end EuLaw.Environment.Waste

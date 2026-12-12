import EuLawLean.Time.Calendar

/-!
# Food Supplements Directive 2002/46/EC

Directive 2002/46/EC of the European Parliament and of the Council of 10 June 2002 on the
approximation of the laws of the Member States relating to food supplements (OJ L 183,
12.7.2002, p. 51), ELI <http://data.europa.eu/eli/dir/2002/46/oj>.

Source: consolidated version 02002L0046-20251126 (26 November 2025), retrieved from CELLAR.
Amending acts included there: Commission Directive 2006/37/EC and Commission Regulations
1170/2009 (new Annexes I and II), 1161/2011, 119/2014, 2015/414, 2017/1203, 2021/418 (copper
moved, nicotinamide riboside chloride), 2024/248, 2024/1821, 2025/352 (calcidiol monohydrate),
2025/2224 and 2025/2225 (both of 5 November 2025, consolidated in the version used); Regulation
1137/2008 (regulatory procedure with scrutiny in Arts. 4, 5, 12 and 13). CELLAR records no
amending act after 2025/2225.

Checked figures and rules:
* Art. 1: the Directive covers food supplements marketed as foodstuffs, delivered to the
  ultimate consumer only pre-packaged (Art. 1(1)); medicinal products under Directive
  2001/83/EC are excluded (Art. 1(2)).
* Art. 2(a): food supplements are foodstuffs meant to supplement the normal diet, concentrated
  sources of nutrients or other substances with a nutritional or physiological effect, marketed
  in dose form (capsules, pastilles, tablets, pills, sachets of powder, ampoules of liquids,
  drop dispensing bottles and similar measured small unit quantities). Art. 2(b): nutrients are
  vitamins and minerals.
* Art. 4(1) and Annexes I and II: only the 13 vitamins and 17 minerals of Annex I, in the
  forms of Annex II, may be used; Annex II Part A (vitamin forms, per vitamin) and Part B
  (mineral substances) are transcribed in full from the version used.
* Art. 4(6): derogation until 31 December 2009 for a substance used in a food supplement
  marketed on the date of entry into force (12 July 2002, Art. 16: day of publication), with a
  dossier submitted by the Member State not later than 12 July 2005 and no unfavourable EFSA
  opinion.
* Art. 5: maximum amounts per daily portion (Art. 5(1), (2)) and minimum amounts (Art. 5(3)),
  to be adopted by the Commission (Art. 5(4)): modelled as a parameter `Limits`.
* Art. 6(1): the name of sale is 'food supplement'; Art. 6(2): no property of preventing,
  treating or curing a human disease; Art. 6(3)(a) to (e): the five particulars.
* Art. 7: no mention that a balanced and varied diet cannot provide appropriate quantities of
  nutrients.
* Art. 8(1), (2): the amounts in numerical form, per recommended daily portion, in the units of
  Annex I; Art. 8(3): vitamins and minerals also as a percentage of the reference values. The
  Annex to Directive 90/496/EEC is repealed; under Art. 53(2) of Regulation (EU) No 1169/2011
  the reference is read as one to Annex XIII Part A point 1 of that Regulation, whose nutrient
  reference values are transcribed here (checked against the 1169/2011 text).
* Art. 9(1): declared values are average values of the manufacturer's analysis; Art. 9(2):
  the percentage may also be given in graphical form.
* Art. 10: a Member State MAY require notification of the placing on the market, with a model
  of the label.
* Art. 15: transposition by 31 July 2003; trade in compliant products permitted from
  1 August 2003, trade in non-compliant products prohibited from 1 August 2005.

Units: amounts in hundredths of the Annex I unit (1,1 mg = 110); percentages rounded down.

Assumptions:
* As of the version used, no Commission measure setting maximum or minimum amounts under
  Art. 5(4) has been adopted; limits are a parameter (in practice national limits apply under
  Art. 11(2)). `noLimits` is the default.
* Whether a substance is in a listed form is matched on the Annex II wording; whether the
  substance supplies the vitamin or mineral it is declared for, and whether the footnote
  specifications of Annex II (novel food listing, yeast composition) are met, are inputs.
* Annex I units 'μg RE', 'mg α-TE' and 'mg NE' are read as the same scale as the 'μg' and 'mg'
  of Annex XIII Part A.
* The name 'food supplement' in another official language counts (Boolean input); qualitative
  duties of Art. 6(3) (what the statements say) are Boolean inputs.
* Art. 9(1): the ingredient amount is the manufacturer's average value; the declaration must
  equal it. Tolerances in official checks are left to implementing rules.
* Substances other than vitamins and minerals (Art. 4(8)) are not restricted by Art. 4(1).
* Art. 4(7) (existing national bans) and Art. 12 (safeguard) only restrict trade further; they
  are not modelled.

Not modelled: purity criteria (Art. 4(2) to (4)), committee procedure (Arts. 13, 14), free
movement and safeguard clauses (Arts. 11, 12). No CJEU case is cited: none was read on CELLAR
in this run.
-/

namespace EuLaw.Food.FoodSupplements

open EuLaw.Time

/-! ## Art. 1 and Art. 2: scope and definition -/

/-- Art. 2(a): the dose forms listed, plus the bulk forms that are not dose forms. -/
inductive DoseForm where
  | capsule | pastille | tablet | pill
  | sachetOfPowder | ampouleOfLiquid | dropDispensingBottle
  /-- Other similar forms of liquids and powders taken in measured small unit quantities. -/
  | otherMeasuredUnit
  /-- Not a dose form (for example bulk powder or a ready-to-drink beverage). -/
  | notDoseForm
  deriving DecidableEq, Repr

/-- Art. 2(a): whether the form is a dose form. -/
def DoseForm.isDoseForm : DoseForm → Bool
  | .notDoseForm => false
  | _ => true

/-- Art. 2(a) and Annex I point 1: the 13 vitamins. -/
inductive Vitamin where
  | a | d | e | k | b1 | b2 | niacin | pantothenicAcid | b6 | folicAcid | b12 | biotin | c
  deriving DecidableEq, Repr

/-- Art. 2(b) and Annex I point 2: the 17 minerals. -/
inductive Mineral where
  | calcium | magnesium | iron | copper | iodine | zinc | manganese | sodium | potassium
  | selenium | chromium | molybdenum | fluoride | chloride | phosphorus | boron | silicon
  deriving DecidableEq, Repr

/-- Art. 2(b): a nutrient listed in Annex I. -/
inductive Nutrient where
  | vitamin (v : Vitamin)
  | mineral (m : Mineral)
  deriving DecidableEq, Repr

/-- Annex I: all vitamins. -/
def allVitamins : List Vitamin :=
  [.a, .d, .e, .k, .b1, .b2, .niacin, .pantothenicAcid, .b6, .folicAcid, .b12, .biotin, .c]

/-- Annex I: all minerals. -/
def allMinerals : List Mineral :=
  [.calcium, .magnesium, .iron, .copper, .iodine, .zinc, .manganese, .sodium, .potassium,
   .selenium, .chromium, .molybdenum, .fluoride, .chloride, .phosphorus, .boron, .silicon]

/-- Annex I and Art. 8(1): the unit in which each vitamin is declared. -/
def Vitamin.unit : Vitamin → String
  | .a => "μg RE" | .d => "μg" | .e => "mg α-TE" | .k => "μg" | .b1 => "mg" | .b2 => "mg"
  | .niacin => "mg NE" | .pantothenicAcid => "mg" | .b6 => "mg" | .folicAcid => "μg"
  | .b12 => "μg" | .biotin => "μg" | .c => "mg"

/-- Annex I and Art. 8(1): the unit in which each mineral is declared. -/
def Mineral.unit : Mineral → String
  | .iodine | .selenium | .chromium | .molybdenum => "μg"
  | _ => "mg"

/-! ## Annex II: permitted forms -/

/-- Annex II Part A: the permitted forms of each vitamin (version 02002L0046-20251126). -/
def annexIIA : Vitamin → List String
  | .a => ["retinol", "retinyl acetate", "retinyl palmitate", "beta-carotene"]
  | .d => ["cholecalciferol", "ergocalciferol", "calcidiol monohydrate"]
  | .e => ["D-alpha-tocopherol", "DL-alpha-tocopherol", "D-alpha-tocopheryl acetate",
      "DL-alpha-tocopheryl acetate", "D-alpha-tocopheryl acid succinate", "mixed tocopherols",
      "tocotrienol tocopherol"]
  | .k => ["phylloquinone (phytomenadione)", "menaquinone"]
  | .b1 => ["thiamin hydrochloride", "thiamin mononitrate", "thiamine monophosphate chloride",
      "thiamine pyrophosphate chloride"]
  | .b2 => ["riboflavin", "riboflavin 5′-phosphate, sodium"]
  | .niacin => ["nicotinic acid", "nicotinamide", "inositol hexanicotinate (inositol hexaniacinate)",
      "nicotinamide riboside chloride"]
  | .pantothenicAcid => ["D-pantothenate, calcium", "D-pantothenate, sodium", "dexpanthenol",
      "pantethine"]
  | .b6 => ["pyridoxine hydrochloride", "pyridoxine 5′-phosphate", "pyridoxal 5′-phosphate"]
  | .folicAcid => ["pteroylmonoglutamic acid", "calcium-L-methylfolate",
      "(6S)-5-methyltetrahydrofolic acid, glucosamine salt",
      "monosodium salt of L-5-methyltetrahydrofolic acid"]
  | .b12 => ["cyanocobalamin", "hydroxocobalamin", "5′-deoxyadenosylcobalamin", "methylcobalamin"]
  | .biotin => ["D-biotin"]
  | .c => ["L-ascorbic acid", "sodium-L-ascorbate", "calcium-L-ascorbate", "potassium-L-ascorbate",
      "L-ascorbyl 6-palmitate", "magnesium L-ascorbate", "zinc L-ascorbate"]

/-- Annex II Part B: the permitted mineral substances (version 02002L0046-20251126). -/
def annexIIB : List String :=
  [ -- calcium
    "calcium acetate", "calcium L-ascorbate", "calcium bisglycinate", "calcium carbonate",
    "calcium chloride", "calcium citrate malate", "calcium salts of citric acid",
    "calcium gluconate", "calcium glycerophosphate", "calcium lactate", "calcium pyruvate",
    "calcium salts of orthophosphoric acid", "calcium succinate", "calcium hydroxide",
    "calcium L-lysinate", "calcium malate", "calcium oxide", "calcium L-pidolate",
    "calcium L-threonate", "calcium sulphate", "calcium phosphoryl oligosaccharides",
    -- magnesium
    "magnesium acetate", "magnesium L-ascorbate", "magnesium bisglycinate", "magnesium carbonate",
    "magnesium chloride", "magnesium citrate malate", "magnesium salts of citric acid",
    "magnesium gluconate", "magnesium glycerophosphate",
    "magnesium salts of orthophosphoric acid", "magnesium lactate", "magnesium L-lysinate",
    "magnesium hydroxide", "magnesium malate", "magnesium oxide", "magnesium L-pidolate",
    "magnesium potassium citrate", "magnesium pyruvate", "magnesium succinate",
    "magnesium sulphate", "magnesium taurate", "magnesium acetyl taurate",
    "magnesium L-threonate",
    -- iron
    "ferrous carbonate", "ferrous citrate", "ferric ammonium citrate", "ferrous gluconate",
    "ferrous fumarate", "ferric sodium diphosphate", "ferrous lactate", "ferrous sulphate",
    "ferric diphosphate (ferric pyrophosphate)", "ferric saccharate",
    "elemental iron (carbonyl + electrolytic + hydrogen reduced)", "ferrous bisglycinate",
    "ferrous L-pidolate", "ferrous phosphate", "ferrous ammonium phosphate",
    "ferric sodium EDTA", "iron hydroxide adipate tartrate (nano)", "iron milk caseinate",
    "iron (II) taurate",
    -- copper
    "cupric carbonate", "cupric citrate", "cupric gluconate", "cupric sulphate",
    "copper L-aspartate", "copper bisglycinate", "copper lysine complex", "copper (II) oxide",
    -- iodine
    "sodium iodide", "sodium iodate", "potassium iodide", "potassium iodate",
    -- zinc
    "zinc acetate", "zinc L-ascorbate", "zinc L-aspartate", "zinc bisglycinate", "zinc chloride",
    "zinc citrate", "zinc gluconate", "zinc lactate", "zinc L-lysinate", "zinc malate",
    "zinc mono-L-methionine sulphate", "zinc oxide", "zinc carbonate", "zinc L-pidolate",
    "zinc picolinate", "zinc sulphate",
    -- manganese
    "manganese ascorbate", "manganese L-aspartate", "manganese bisglycinate",
    "manganese carbonate", "manganese chloride", "manganese citrate", "manganese gluconate",
    "manganese glycerophosphate", "manganese pidolate", "manganese sulphate",
    -- sodium
    "sodium bicarbonate", "sodium carbonate", "sodium chloride", "sodium citrate",
    "sodium gluconate", "sodium lactate", "sodium hydroxide",
    "sodium salts of orthophosphoric acid",
    "sodium sulphate",
    -- potassium
    "potassium sulphate", "potassium bicarbonate", "potassium carbonate", "potassium chloride",
    "potassium citrate", "potassium gluconate", "potassium glycerophosphate",
    "potassium lactate", "potassium hydroxide", "potassium L-pidolate", "potassium malate",
    "potassium salts of orthophosphoric acid",
    -- selenium
    "L-selenomethionine", "selenium enriched yeast", "selenious acid", "sodium selenate",
    "sodium hydrogen selenite", "sodium selenite",
    -- chromium
    "chromium (III) chloride", "chromium enriched yeast", "chromium (III) lactate trihydrate",
    "chromium nitrate", "chromium picolinate", "chromium (III) sulphate",
    -- molybdenum
    "ammonium molybdate (molybdenum (VI))", "potassium molybdate (molybdenum (VI))",
    "sodium molybdate (molybdenum (VI))",
    -- fluoride
    "calcium fluoride", "potassium fluoride", "sodium fluoride", "sodium monofluorophosphate",
    -- boron
    "boric acid", "sodium borate",
    -- silicon
    "choline-stabilised orthosilicic acid", "silicon dioxide", "silicic acid",
    "organic silicon (monomethylsilanetriol)" ]

/-! ## Ingredients and the Art. 4(6) derogation -/

/-- Art. 4(1), (8): what an ingredient is, for the positive lists. -/
inductive Source where
  /-- A vitamin of Annex I in the stated form. -/
  | vitamin (v : Vitamin) (form : String)
  /-- A mineral of Annex I supplied by the stated substance. -/
  | mineral (m : Mineral) (form : String)
  /-- A vitamin or mineral not listed in Annex I (for example vanadium or nickel). -/
  | unlistedNutrient (name : String)
  /-- Another substance with a nutritional or physiological effect (Art. 4(8): not covered by
  the positive lists, for example a plant extract). -/
  | otherSubstance (name : String)
  deriving DecidableEq, Repr

/-- Art. 8(1): the key under which an amount is declared. -/
inductive Key where
  | nutrient (n : Nutrient)
  | named (name : String)
  deriving DecidableEq, Repr

/-- Art. 2(b): the Annex I nutrient an ingredient supplies, if any. -/
def Source.nutrient : Source → Option Nutrient
  | .vitamin v _ => some (.vitamin v)
  | .mineral m _ => some (.mineral m)
  | _ => none

/-- Art. 8(1): the declaration key of an ingredient. -/
def Source.key : Source → Key
  | .vitamin v _ => .nutrient (.vitamin v)
  | .mineral m _ => .nutrient (.mineral m)
  | .unlistedNutrient s => .named s
  | .otherSubstance s => .named s

/-- Art. 4(6) conditions for one substance in one Member State. -/
structure Derogation where
  /-- The Member State allows the substance in its territory (Art. 4(6), opening words). -/
  memberStateAllows : Bool
  /-- Art. 4(6)(a): used in a food supplement marketed in the Community on 12 July 2002. -/
  marketedOnEntryIntoForce : Bool
  /-- Art. 4(6)(b): date on which the Member State submitted the supporting dossier. -/
  dossierSubmitted : Option Date
  /-- Art. 4(6)(b): EFSA has given an unfavourable opinion. -/
  efsaUnfavourable : Bool
  deriving Repr

/-- An ingredient: its source, its amount per recommended daily portion (hundredths of the
Annex I unit, Art. 8(1), (2)) and any Art. 4(6) derogation relied on. -/
structure Ingredient where
  /-- What the ingredient is. -/
  source : Source
  /-- Amount per daily portion, in hundredths of the Annex I unit. -/
  amount : Nat
  /-- Art. 4(6) derogation relied on, if any. -/
  derogation : Option Derogation := none
  deriving Repr

/-- Art. 16: entry into force on the day of publication, OJ L 183 of 12 July 2002. -/
def entryIntoForce : Date := ⟨2002, 7, 12⟩

/-- Art. 4(6)(b): dossier to be submitted not later than 12 July 2005. -/
def dossierDeadline : Date := ⟨2005, 7, 12⟩

/-- Art. 4(6): the derogation runs until 31 December 2009. -/
def derogationEnd : Date := ⟨2009, 12, 31⟩

/-- Art. 4(6): whether the derogation covers the substance on date `d`. -/
def derogationApplies (d : Date) : Option Derogation → Bool
  | none => false
  | some g =>
    decide (d ≤ derogationEnd) && g.memberStateAllows && g.marketedOnEntryIntoForce &&
      (match g.dossierSubmitted with
       | some s => decide (s ≤ dossierDeadline)
       | none => false) &&
      !g.efsaUnfavourable

/-- Art. 4(1), (6), (8): whether an ingredient may be used on date `d`. -/
def art4Ok (d : Date) (i : Ingredient) : Bool :=
  match i.source with
  | .vitamin v f => (annexIIA v).contains f || derogationApplies d i.derogation
  | .mineral _ f => annexIIB.contains f || derogationApplies d i.derogation
  | .unlistedNutrient _ => derogationApplies d i.derogation
  | .otherSubstance _ => true

/-- Art. 4(6): after 31 December 2009 the derogation never applies. -/
theorem derogationApplies_expired {d : Date} (h : derogationEnd < d) (g : Option Derogation) :
    derogationApplies d g = false := by
  have h' : ¬ (d ≤ derogationEnd) := fun h2 => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h2)
  cases g with
  | none => rfl
  | some g => simp [derogationApplies, h']

/-- Art. 4(6): the derogation can only be lost with time (antitone in the date). -/
theorem derogationApplies_antitone {d₁ d₂ : Date} (h : d₁ ≤ d₂) (g : Option Derogation)
    (h2 : derogationApplies d₂ g = true) : derogationApplies d₁ g = true := by
  cases g with
  | none => simp [derogationApplies] at h2
  | some g =>
    simp only [derogationApplies, Bool.and_eq_true, decide_eq_true_eq] at h2 ⊢
    obtain ⟨⟨⟨⟨hd, h1⟩, h3⟩, h4⟩, h5⟩ := h2
    exact ⟨⟨⟨⟨Nat.le_trans h hd, h1⟩, h3⟩, h4⟩, h5⟩

/-! ## Art. 5: maximum and minimum amounts -/

/-- Art. 5(1) to (4): maximum and minimum amounts per daily portion, in hundredths of the
Annex I unit, once set (a parameter: see the Assumptions). -/
structure Limits where
  /-- Art. 5(1), (2): maximum amount, if set. -/
  max : Nutrient → Option Nat
  /-- Art. 5(3): minimum (significant) amount, if set. -/
  min : Nutrient → Option Nat

/-- Art. 5(4): no measure adopted, so no harmonised limit. -/
def noLimits : Limits := ⟨fun _ => none, fun _ => none⟩

/-- Art. 5: whether an ingredient respects the limits set for its nutrient. -/
def amountOk (lim : Limits) (i : Ingredient) : Bool :=
  match i.source.nutrient with
  | none => true
  | some n =>
    (match lim.max n with | some mx => decide (i.amount ≤ mx) | none => true) &&
    (match lim.min n with | some mn => decide (mn ≤ i.amount) | none => true)

/-- Art. 5(4): without adopted limits every amount passes. -/
theorem amountOk_noLimits (i : Ingredient) : amountOk noLimits i = true := by
  unfold amountOk
  cases i.source.nutrient <;> rfl

/-! ## Art. 8(3): reference values -/

/-- Art. 8(3), read with Art. 53(2) of Regulation 1169/2011: the nutrient reference values of
Annex XIII Part A point 1 of that Regulation, in hundredths of the unit. Sodium, boron and
silicon have none. -/
def nrv : Nutrient → Option Nat
  | .vitamin .a => some 80000 | .vitamin .d => some 500 | .vitamin .e => some 1200
  | .vitamin .k => some 7500 | .vitamin .c => some 8000 | .vitamin .b1 => some 110
  | .vitamin .b2 => some 140 | .vitamin .niacin => some 1600 | .vitamin .b6 => some 140
  | .vitamin .folicAcid => some 20000 | .vitamin .b12 => some 250
  | .vitamin .biotin => some 5000 | .vitamin .pantothenicAcid => some 600
  | .mineral .potassium => some 200000 | .mineral .chloride => some 80000
  | .mineral .calcium => some 80000 | .mineral .phosphorus => some 70000
  | .mineral .magnesium => some 37500 | .mineral .iron => some 1400
  | .mineral .zinc => some 1000 | .mineral .copper => some 100
  | .mineral .manganese => some 200 | .mineral .fluoride => some 350
  | .mineral .selenium => some 5500 | .mineral .chromium => some 4000
  | .mineral .molybdenum => some 5000 | .mineral .iodine => some 15000
  | .mineral .sodium => none | .mineral .boron => none | .mineral .silicon => none

/-- Art. 8(3): the amount as a percentage of the reference value, rounded down. -/
def percentRV (n : Nutrient) (amount : Nat) : Option Nat :=
  (nrv n).map (fun r => amount * 100 / r)

/-- Helper for Art. 8(3): the percentage grows with the amount. -/
theorem percent_mono {a b : Nat} (h : a ≤ b) (r : Nat) : a * 100 / r ≤ b * 100 / r :=
  Nat.div_le_div_right (Nat.mul_le_mul_right 100 h)

/-! ## Arts. 6 to 9: labelling -/

/-- Art. 6(2) and Art. 7: claims made in labelling, presentation or advertising. -/
inductive Claim where
  /-- Art. 6(2): preventing a human disease. -/
  | prevents
  /-- Art. 6(2): treating a human disease. -/
  | treats
  /-- Art. 6(2): curing a human disease. -/
  | cures
  /-- Art. 6(2): a reference to such properties. -/
  | refersToDiseaseProperty
  /-- Art. 7: a balanced and varied diet cannot provide appropriate quantities of nutrients. -/
  | dietCannotProvide
  /-- A nutrition or health claim, governed by Regulation 1924/2006, not by this Directive. -/
  | nutritionOrHealthClaim
  deriving DecidableEq, Repr

/-- Art. 6(2): whether a claim attributes or refers to a disease property. -/
def Claim.diseaseProperty : Claim → Bool
  | .prevents | .treats | .cures | .refersToDiseaseProperty => true
  | _ => false

/-- Art. 6(1) and (3): the mandatory particulars. -/
inductive Particular where
  /-- Art. 6(1): the name 'food supplement'. -/
  | name
  /-- Art. 6(3)(a): categories of nutrients or substances, or their nature. -/
  | categories
  /-- Art. 6(3)(b): the portion recommended for daily consumption. -/
  | dailyPortion
  /-- Art. 6(3)(c): a warning not to exceed the stated recommended daily dose. -/
  | doNotExceed
  /-- Art. 6(3)(d): not a substitute for a varied diet. -/
  | notSubstitute
  /-- Art. 6(3)(e): store out of the reach of young children. -/
  | outOfReach
  deriving DecidableEq, Repr

/-- Art. 6(1), (3): the list of mandatory particulars. -/
def mandatoryParticulars : List Particular :=
  [.name, .categories, .dailyPortion, .doNotExceed, .notSubstitute, .outOfReach]

/-- Art. 6(1), (3): the list is complete. -/
theorem mandatoryParticulars_complete (p : Particular) : p ∈ mandatoryParticulars := by
  cases p <;> decide

/-- Art. 8(1), (2) and (3): a numerical declaration of an amount. -/
structure Declaration where
  /-- The nutrient or substance declared. -/
  key : Key
  /-- Amount in hundredths of the Annex I unit (Art. 8(1)). -/
  amount : Nat
  /-- Art. 8(2): the amount is per recommended daily portion. -/
  perDailyPortion : Bool
  /-- Art. 8(3): percentage of the reference value (in figures or in graphical form,
  Art. 9(2)). -/
  percent : Option Nat
  deriving Repr

/-- Arts. 6 to 8: the labelling of a food supplement. -/
structure Label where
  /-- Art. 6(1): sold under the name 'food supplement'. -/
  nameFoodSupplement : Bool
  /-- Art. 6(3)(a). -/
  categories : Bool
  /-- Art. 6(3)(b): the recommended daily portion (number of units), if stated. -/
  dailyPortion : Option Nat
  /-- Art. 6(3)(c). -/
  doNotExceedWarning : Bool
  /-- Art. 6(3)(d). -/
  notSubstituteStatement : Bool
  /-- Art. 6(3)(e). -/
  outOfReachStatement : Bool
  /-- Art. 6(2) and Art. 7: claims made. -/
  claims : List Claim := []
  /-- Art. 8: the numerical declarations. -/
  declarations : List Declaration := []
  deriving Repr

/-- Art. 6(1), (3): whether the label bears a particular. -/
def Label.bears (l : Label) : Particular → Bool
  | .name => l.nameFoodSupplement
  | .categories => l.categories
  | .dailyPortion => l.dailyPortion.isSome
  | .doNotExceed => l.doNotExceedWarning
  | .notSubstitute => l.notSubstituteStatement
  | .outOfReach => l.outOfReachStatement

/-- Art. 6(1), (3): all mandatory particulars are borne. -/
def particularsOk (l : Label) : Bool := mandatoryParticulars.all l.bears

/-- Art. 6(1), (3): the labelling is complete exactly when every particular is borne. -/
theorem particularsOk_iff (l : Label) : particularsOk l = true ↔ ∀ p, l.bears p = true := by
  unfold particularsOk
  rw [List.all_eq_true]
  exact ⟨fun h p => h p (mandatoryParticulars_complete p), fun h p _ => h p⟩

/-- Art. 6(2): no claim of preventing, treating or curing a human disease. -/
def art6_2Ok (l : Label) : Bool := !l.claims.any Claim.diseaseProperty

/-- Art. 7: no mention that a varied diet cannot provide appropriate quantities. -/
def art7Ok (l : Label) : Bool := !l.claims.contains .dietCannotProvide

/-- Art. 6(2): any disease claim breaches Art. 6(2). -/
theorem disease_claim_breaches (l : Label) (c : Claim) (hc : c.diseaseProperty = true)
    (h : c ∈ l.claims) : art6_2Ok l = false := by
  have : l.claims.any Claim.diseaseProperty = true := List.any_eq_true.mpr ⟨c, h, hc⟩
  simp [art6_2Ok, this]

/-- Arts. 8 and 9(1): whether a declaration correctly declares an ingredient: same key, the
manufacturer's average amount per daily portion, and for vitamins and minerals the percentage
of the reference value (none where Annex XIII has no value). -/
def declares (i : Ingredient) (dl : Declaration) : Bool :=
  dl.key == i.source.key && dl.perDailyPortion && dl.amount == i.amount &&
    (match i.source.nutrient with
     | some n => dl.percent == percentRV n i.amount
     | none => true)

/-! ## The product and compliance -/

/-- Arts. 1 and 2: a product and its labelling. -/
structure Supplement where
  /-- Art. 1(1), Art. 2(a): marketed as a foodstuff. -/
  foodstuff : Bool := true
  /-- Art. 2(a): purpose of supplementing the normal diet. -/
  supplementsDiet : Bool := true
  /-- Art. 2(a): concentrated source of nutrients or other substances. -/
  concentrated : Bool := true
  /-- Art. 2(a): the form in which it is marketed. -/
  form : DoseForm
  /-- Art. 1(2): a medicinal product under Directive 2001/83/EC. -/
  medicinalProduct : Bool := false
  /-- Art. 1(1): delivered to the ultimate consumer pre-packaged. -/
  prepacked : Bool := true
  /-- The ingredients and their amounts per daily portion. -/
  ingredients : List Ingredient
  /-- The labelling. -/
  label : Label
  deriving Repr

/-- Art. 2(a): the definition of food supplement. -/
def Supplement.isFoodSupplement (s : Supplement) : Bool :=
  s.foodstuff && s.supplementsDiet && s.concentrated && s.form.isDoseForm

/-- Art. 1: within the scope of the Directive (a food supplement, not a medicinal product). -/
def Supplement.inScope (s : Supplement) : Bool := s.isFoodSupplement && !s.medicinalProduct

/-- Art. 1(2): a medicinal product is never within the scope. -/
theorem medicinal_out_of_scope (s : Supplement) (h : s.medicinalProduct = true) :
    s.inScope = false := by
  simp [Supplement.inScope, h]

/-- Art. 8: every ingredient is declared. -/
def declarationsOk (s : Supplement) : Bool :=
  s.ingredients.all (fun i => s.label.declarations.any (declares i))

/-- Arts. 1, 3 to 8: a food supplement in scope may be marketed on date `d` under limits
`lim` (Art. 3). -/
def compliant (d : Date) (lim : Limits) (s : Supplement) : Bool :=
  s.inScope && s.prepacked && s.ingredients.all (art4Ok d) && s.ingredients.all (amountOk lim) &&
    particularsOk s.label && art6_2Ok s.label && art7Ok s.label && declarationsOk s

/-- Helper for Art. 4(1): one failing ingredient makes the whole list fail. -/
theorem all_false_of_mem {l : List Ingredient} {f : Ingredient → Bool} {i : Ingredient}
    (hi : i ∈ l) (hf : f i = false) : l.all f = false := by
  cases h : l.all f with
  | false => rfl
  | true =>
    rw [List.all_eq_true] at h
    have := h i hi
    rw [hf] at this
    exact absurd this (by decide)

/-- Art. 4(1), (6): after 31 December 2009, a supplement containing a vitamin or mineral not
listed in Annex I is never compliant. -/
theorem unlisted_never_compliant {d : Date} (h : derogationEnd < d) (lim : Limits)
    (s : Supplement) (i : Ingredient) (hi : i ∈ s.ingredients) (name : String)
    (hs : i.source = .unlistedNutrient name) : compliant d lim s = false := by
  have hf : art4Ok d i = false := by
    simp [art4Ok, hs, derogationApplies_expired h]
  simp [compliant, all_false_of_mem hi hf]

/-- Art. 4(1), (6): after 31 December 2009, a vitamin in a form not listed in Annex II Part A
is never compliant either. -/
theorem unlisted_form_never_compliant {d : Date} (h : derogationEnd < d) (lim : Limits)
    (s : Supplement) (i : Ingredient) (hi : i ∈ s.ingredients) (v : Vitamin) (f : String)
    (hs : i.source = .vitamin v f) (hf : (annexIIA v).contains f = false) :
    compliant d lim s = false := by
  have h' : art4Ok d i = false := by
    simp only [art4Ok, hs, hf, derogationApplies_expired h, Bool.or_false]
  simp [compliant, all_false_of_mem hi h']

/-- Art. 6(1), (3): a compliant supplement bears every mandatory particular. -/
theorem compliant_bears_all {d : Date} {lim : Limits} {s : Supplement}
    (h : compliant d lim s = true) (p : Particular) : s.label.bears p = true := by
  simp only [compliant, Bool.and_eq_true] at h
  exact (particularsOk_iff s.label).mp h.1.1.1.2 p

/-- Art. 6(2): a supplement whose labelling makes a disease claim is never compliant. -/
theorem disease_claim_never_compliant (d : Date) (lim : Limits) (s : Supplement) (c : Claim)
    (hc : c.diseaseProperty = true) (h : c ∈ s.label.claims) : compliant d lim s = false := by
  simp [compliant, disease_claim_breaches s.label c hc h]

/-! ## Art. 10: notification -/

/-- Art. 10: placing on the market is allowed where the Member State does not require
notification, or where the label model was notified. -/
def notificationOk (requiredByMemberState notified : Bool) : Bool :=
  !requiredByMemberState || notified

/-- Art. 10: notification is optional for Member States; without a national requirement it
never blocks placing on the market. -/
theorem notification_optional (notified : Bool) : notificationOk false notified = true := rfl

/-! ## Art. 15: application dates -/

/-- Art. 15, first paragraph: transposition deadline, 31 July 2003. -/
def transpositionDeadline : Date := ⟨2003, 7, 31⟩

/-- Art. 15(a): trade in compliant products permitted from 1 August 2003 at the latest. -/
def permitTradeFrom : Date := ⟨2003, 8, 1⟩

/-- Art. 15(b): trade in non-compliant products prohibited from 1 August 2005 at the latest. -/
def prohibitTradeFrom : Date := ⟨2005, 8, 1⟩

/-- Arts. 4(6), 15 and 16: the dates are in order: entry into force, transposition, permitted
trade, dossier deadline, prohibition, end of the derogation. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < permitTradeFrom ∧
    permitTradeFrom < dossierDeadline ∧ dossierDeadline < prohibitTradeFrom ∧
    prohibitTradeFrom < derogationEnd := by
  decide

/-! ## Witnesses -/

/-- A multivitamin label: vitamin C as L-ascorbic acid, 80 mg (100 % of the reference
value), with all particulars (non-vacuity witness for Arts. 4 to 8). -/
def vitaminC : Supplement where
  form := .tablet
  ingredients := [⟨.vitamin .c "L-ascorbic acid", 8000, none⟩]
  label :=
    { nameFoodSupplement := true, categories := true, dailyPortion := some 1,
      doNotExceedWarning := true, notSubstituteStatement := true, outOfReachStatement := true,
      declarations := [⟨.nutrient (.vitamin .c), 8000, true, some 100⟩] }

/-- Non-vacuity: a compliant food supplement exists (Arts. 1 to 8). -/
theorem vitaminC_compliant : compliant ⟨2026, 12, 11⟩ noLimits vitaminC = true := by decide

/-- A supplement with a plant extract outside the positive lists (Art. 4(8)). -/
def herbal : Supplement where
  form := .capsule
  ingredients := [⟨.otherSubstance "ginkgo extract", 12000, none⟩]
  label :=
    { nameFoodSupplement := true, categories := true, dailyPortion := some 2,
      doNotExceedWarning := true, notSubstituteStatement := true, outOfReachStatement := true,
      declarations := [⟨.named "ginkgo extract", 12000, true, none⟩] }

/-- Counterexample to "only listed substances may be used": Art. 4(1) restricts vitamins and
minerals only, so a supplement made of another substance can comply with the Directive. -/
theorem other_substance_not_restricted : compliant ⟨2026, 12, 11⟩ noLimits herbal = true := by
  decide

/-- An unlisted mineral used under the Art. 4(6) derogation in 2008. -/
def vanadium : Supplement where
  form := .tablet
  ingredients := [⟨.unlistedNutrient "vanadium", 1000,
    some ⟨true, true, some ⟨2005, 7, 1⟩, false⟩⟩]
  label :=
    { nameFoodSupplement := true, categories := true, dailyPortion := some 1,
      doNotExceedWarning := true, notSubstituteStatement := true, outOfReachStatement := true,
      declarations := [⟨.named "vanadium", 1000, true, none⟩] }

/-- Counterexample to "an unlisted mineral is never compliant": before 31 December 2009 the
Art. 4(6) derogation can cover it; from 1 January 2010 it cannot. -/
theorem derogation_counterexample :
    compliant ⟨2008, 6, 1⟩ noLimits vanadium = true ∧
    compliant ⟨2010, 1, 1⟩ noLimits vanadium = false := by
  decide

/-- Art. 17 of 32002L0046: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art17Addressees : List String := ["Member States"]

end EuLaw.Food.FoodSupplements

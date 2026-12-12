import EuLawLean.Time.Calendar
import EuLawLean.Agriculture.VarietiesCatalogue
import EuLawLean.Agriculture.VegetableSeed

/-!
# Marketing of cereal seed, Directive 66/402/EEC

Council Directive 66/402/EEC of 14 June 1966 on the marketing of cereal seed (OJ 125, 11.7.1966,
p. 2309), ELI <http://data.europa.eu/eli/dir/1966/402/oj>, consolidated version
01966L0402-20220901,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:01966L0402-20220901>, retrieved from
CELLAR in December 2026. CELLAR records 51 amending acts and accession acts, the last being
Implementing Directive (EU) 2021/2171 (seed lot and sample weights, Annex III, marked M46 in the
consolidated text); all of them are dated before the consolidated version and are included in
it. CELLAR records no amending act after 1 September 2022.
Pending proposals were not checked against their text; none is modelled.

The Directive has the same structure as the Vegetable Seed Directive 2002/55/EC: the definition
of marketing (Art. 1a) is worded as Art. 2(1)(a) of that Directive, so `VegetableSeed.Supply` and
`VegetableSeed.isMarketing` are reused. Variety acceptance and the sell-off period after expiry
come from the common catalogue Directive 2002/53/EC (`VarietiesCatalogue`). Percentages are in
basis points (98 % = 9 800), lot weights in kilograms, sample weights in grams, distances in
metres.

## Checked figures and rules
* Art. 1 and Art. 18: production with a view to marketing and marketing of cereal seed; seed
  shown to be intended for export to third countries is outside the Directive.
* Art. 1a: marketing is sale, holding with a view to sale, offer for sale and any disposal,
  supply or transfer aimed at commercial exploitation to third parties; supply to official
  testing bodies, to processing or packaging providers without title, and to providers producing
  industrial raw materials without title to seed or harvest is not marketing.
* Art. 2(1)(A): the species list (three Avena species, barley, rice, canary grass, rye, sorghum,
  Sudan grass, triticale, wheat, durum wheat, spelt wheat, maize other than popcorn and sweet
  corn) and the Sorghum bicolor x drummondii hybrids. Art. 2(1)(B): open-pollinated varieties,
  inbred lines, simple, double, triple-cross, top cross and intervarietal hybrids of maize and
  Sorghum spp.
* Art. 2(1)(C): basic seed of oats, barley, rice, canary grass, rye, triticale, wheat, durum
  wheat and spelt wheat, other than hybrids. Art. 2(1)(Ca): basic seed of hybrids of oats,
  barley, rice, rye, wheat, durum wheat, spelt wheat and self-pollinating triticale.
  Art. 2(1)(D): basic seed of open-pollinated varieties, inbred lines and simple hybrids of maize
  and Sorghum spp. Art. 2(1)(E): certified seed of canary grass other than hybrids, rye, sorghum,
  Sudan grass, maize, and hybrids of oats, barley, rice, wheat, durum wheat, spelt wheat and
  self-pollinating triticale. Art. 2(1)(F) and (G): certified seed of the first and of the second
  generation of oats, barley, rice, triticale, wheat, durum wheat and spelt wheat, other than
  hybrids; the second generation may come from basic seed or from first-generation seed.
* Art. 2(3)(A)(c), (B)(e) and Art. 7(1a)(e): at least 5 % of crops checked by official
  inspectors, of lots check-tested and of lots check-sampled.
* Art. 3(1): only officially certified basic seed, certified seed, certified seed first
  generation or second generation may be placed on the market. Art. 3a: bred seed of generations
  prior to basic seed, and seed as grown marketed for processing with identity ensured.
  Art. 14a: conditions and label (white with a diagonal violet line) for pre-basic seed.
* Art. 4(1)(a): basic seed not meeting the Annex II germination, with a germination guaranteed
  by the supplier on a special label. Art. 4(1)(b): maize basic or certified seed certified on a
  provisional analysis, up to the first buyer. Neither applies to seed imported from third
  countries.
* Art. 4a(1): small quantities for scientific purposes or selection work; appropriate quantities
  for test or trial purposes of varieties under application for entry in the catalogue; for GM
  material, only if all appropriate measures against adverse effects were taken.
* Art. 5a: Member States may restrict certification of oats, barley, rice and wheat to certified
  seed of the first generation.
* Art. 10(1): official labels white for basic seed, blue for certified seed and first
  generation, red for second generation; the official document is of the same colour. Art. 13(3):
  green label for mixtures. Art. 17(2): label of the corresponding category, brown for varieties
  in no catalogue. Annex V(B): grey label for seed not finally certified. Annex IV(B): at least
  110 mm x 67 mm.
* Art. 10(1)(a): statement on the label where Art. 4(1) germination is not met. Art. 11a: GM
  varieties indicated. Art. 12: chemical treatment noted. Art. 17(2): category satisfying less
  stringent requirements. Annex II(2)(B)(d): "Minimum germination capacity 75 %" for naked barley.
* Art. 13(1) and (2): mixtures of varieties of one species effective against harmful organisms,
  and mixtures of species, if the components complied before mixing. Art. 13a: experiments of
  at most seven years.
* Art. 15(1) and (3): certification of seed produced directly from basic seed or certified seed
  of the first generation certified in a Member State or an equivalent third country, or from a
  cross of such basic seed, after field inspection (Annex I, or the equivalence decision for
  third countries) and official examination (Annex II); basic seed from pre-basic seed
  certified in a Member State, if the Member State so authorises.
* Art. 17(1): temporary supply difficulties decision.
* Art. 19(2): seven particulars for marketed quantities above two kilograms of seed imported from
  third countries.
* Art. 23: transposition by 1 July 1968 (Art. 14(1)) and 1 July 1969 (other provisions).
  Art. 23a(a): release possible for canary grass, sorghum and Sudan grass.
* Annex I(2), (4)(a), (5)(a), (5a)(a), (5b)(a): isolation distances (canary grass and rye other
  than hybrids 300 / 250 m; Sorghum spp. 400 / 200 m, 800 / 400 m for S. bicolor and its hybrids
  where S. halepense or Sudan grass pollen is a particular issue; self-pollinating triticale
  50 / 20 m; maize 200 m; rye hybrids 1 000 m with male sterility, 600 m without, 500 m for
  certified seed; certified seed of hybrids other than by CMS 25 m; CMS barley 100 / 50 m; CMS
  wheat, spelt and durum 300 / 25 m); distances may be disregarded with sufficient protection.
  Annex I(7)(B): one field inspection, or for maize and Sorghum spp. one for open-pollinated
  varieties and three for inbred lines or hybrids.
* Annex II(1): minimum varietal purity 99.9 / 99.7 / 99.0 % (oats, barley, rice, wheat, durum,
  spelt), 99.7 / 99.0 / 98.0 % (self-pollinating triticale), 90 % for certified seed of hybrids,
  85 % for CMS hybrids of barley, wheat, spelt and durum.
* Annex II(2)(A): minimum germination and analytical purity and maximum numbers of seeds of other
  plant species for every row; notes (a) to (d) of Annex II(2)(B).
* Annex II(4): fungus bodies, 1 for basic seed, 3 for certified seed, 4 for certified seed of rye
  hybrids (five tolerated if a second sample has at most four).
* Annex III: maximum lot weights and minimum sample weights; lots may exceed the maximum by 5 %.

## Assumptions
* "Oats" in Art. 2(1)(C), (Ca), (F), (G) and Art. 5a covers the three Avena species of
  Art. 2(1)(A); "wheat" in Art. 5a is Triticum aestivum subsp. aestivum only, since Art. 2(1)(A)
  names durum wheat and spelt wheat separately.
* "Triticale" is read as self-pollinating triticale: the conditions for cross-pollinating
  varieties have not been set under Art. 21b.
* A hybrid of oats, barley, rice, rye, wheat, durum, spelt or triticale is any `simpleHybrid` or
  `otherHybrid`; inbred lines are a maize and sorghum notion (Art. 2(1)(B)) and have no category
  for the other species. Inbred lines of maize and sorghum are marketed as basic seed only
  (Art. 2(1)(D)(2)), since certified seed is for purposes other than seed production
  (Art. 2(1)(E)(b)).
* Pre-basic seed (Art. 3a, Art. 14a) is available wherever basic seed is, and is tested against
  the basic seed rows of Annex II.
* Art. 5a restricts the certified categories only: basic seed may still be certified.
* Annex II(2)(A) table: hybrid certified seed of rice uses the first generation row. The column
  of every figure was checked against the HTML table of the consolidated version on CELLAR,
  empty cells included: the rice figures after column 4 are in column 5 (red seeds of Oryza
  sativa) and column 10 (Panicum spp.); the 5 of canary grass certified seed is in column 6; the
  single 0 of the Sorghum spp. and maize rows is in column 4 (no seed of other plant species in
  the Annex III sample).
* Note (b) tolerates one seed above the column 6 maximum, and note (c) one seed of column 8,
  where a second sample is free of those seeds; the tolerated seed is also disregarded in the
  column 4 total (note (a)).
* The marketing decision treats seed of a variety in no catalogue as marketable only under
  Art. 4a or Art. 17(1); the acceptance itself and the sell-off period come from Directive
  2002/53/EC.

CJEU: C-58/10 Monsanto (8 September 2011), read on CELLAR: paragraph 39 holds that seeds of maize
varieties fall within Directive 2002/53 through Art. 1(1) of that Directive and Art. 2(1)(A) of
this one; the ruling itself concerns emergency measures under Regulation 1829/2003 and is not
modelled.

Not modelled: the conditions for licensing inspectors, laboratories and samplers beyond the 5 %
shares (Arts. 2(3), 7(1a)), Annex I crop standards other than isolation distances and the number
of inspections, Annex II(3) pests, moisture content (Art. 3(2)), stricter national requirements
(Art. 5), confidentiality (Art. 6), sealing and resealing (Art. 9), bulk sales (Art. 10a),
supplier's labels and Avena fatua certificates (Arts. 11, 14(1a)), Art. 14(1), third-country
equivalence decisions (Art. 16), post-control trials (Art. 20), committee and specific
conditions (Arts. 21 to 22a), spent derogations (Art. 2(1e), 2(2)(c), (d), Art. 10(3)) and the
label particulars of Annexes IV(A) and V(A), (C).
-/

namespace EuLaw.Agriculture.CerealSeed

open EuLaw.Time

/-! ## Scope and marketing (Arts. 1, 1a and 18) -/

/-- Art. 1a: a supply of seed to a third party. Art. 1a is worded as Art. 2(1)(a) of Directive
    2002/55/EC, so the same structure is reused; its export flag is Art. 18 here. -/
abbrev Supply := VegetableSeed.Supply

/-- Art. 1a: the supply is marketing (commercial exploitation, none of the excluded supplies). -/
def isMarketing (s : Supply) : Bool := VegetableSeed.isMarketing s

/-- Arts. 1 and 18: the Directive applies to the supply (marketing, not for export). -/
def inScope (s : Supply) : Bool := VegetableSeed.marketingInScope s

/-- Art. 18: seed shown to be intended for export to third countries is outside the Directive. -/
theorem export_outOfScope (s : Supply) (h : s.exportToThirdCountry = true) : inScope s = false :=
  VegetableSeed.export_outOfScope s h

/-- Art. 1a, second subparagraph: supply to official testing bodies is not marketing. -/
theorem testing_not_marketing (s : Supply) (h : s.toOfficialTesting = true) :
    isMarketing s = false :=
  VegetableSeed.testing_not_marketing s h

/-! ## Species and types of variety (Art. 2(1)(A) and (B)) -/

/-- Art. 2(1)(A): the cereal species. C-58/10, paragraph 39: maize seed is within Directive
    2002/53 through this definition. -/
inductive Species where
  /-- Avena nuda, small naked oat. -/
  | avenaNuda
  /-- Avena sativa (including A. byzantina), oats and red oat. -/
  | avenaSativa
  /-- Avena strigosa, black oat. -/
  | avenaStrigosa
  /-- Hordeum vulgare, barley. -/
  | hordeumVulgare
  /-- Oryza sativa, rice. -/
  | oryzaSativa
  /-- Phalaris canariensis, canary grass. -/
  | phalarisCanariensis
  /-- Secale cereale, rye. -/
  | secaleCereale
  /-- Sorghum bicolor subsp. bicolor, sorghum. -/
  | sorghumBicolor
  /-- Sorghum bicolor subsp. drummondii, Sudan grass. -/
  | sorghumSudanense
  /-- Hybrids of S. bicolor subsp. bicolor and subsp. drummondii. -/
  | sorghumHybrid
  /-- xTriticosecale, triticale. -/
  | triticosecale
  /-- Triticum aestivum subsp. aestivum, wheat. -/
  | triticumAestivum
  /-- Triticum turgidum subsp. durum, durum wheat. -/
  | triticumDurum
  /-- Triticum aestivum subsp. spelta, spelt wheat. -/
  | triticumSpelta
  /-- Zea mays (partim), maize other than popcorn and sweet corn. -/
  | zeaMays
  deriving DecidableEq, Repr

/-- Art. 2(1)(A): all the species, in the order of the Directive. -/
def allSpecies : List Species :=
  [.avenaNuda, .avenaSativa, .avenaStrigosa, .hordeumVulgare, .oryzaSativa, .phalarisCanariensis,
   .secaleCereale, .sorghumBicolor, .sorghumSudanense, .sorghumHybrid, .triticosecale,
   .triticumAestivum, .triticumDurum, .triticumSpelta, .zeaMays]

/-- Art. 2(1)(A): the list is complete (15 entries, the Sorghum hybrids included). -/
theorem mem_allSpecies (s : Species) : s ∈ allSpecies := by
  cases s <;> decide

/-- Art. 2(1)(D): maize and Sorghum spp. -/
def Species.maizeOrSorghum : Species → Bool
  | .zeaMays | .sorghumBicolor | .sorghumSudanense | .sorghumHybrid => true
  | _ => false

/-- Art. 2(1)(F) and (G): the species with generations of certified seed (oats, barley, rice,
    triticale, wheat, durum wheat, spelt wheat). -/
def Species.generational : Species → Bool
  | .avenaNuda | .avenaSativa | .avenaStrigosa | .hordeumVulgare | .oryzaSativa | .triticosecale
  | .triticumAestivum | .triticumDurum | .triticumSpelta => true
  | _ => false

/-- Art. 2(1)(Ca) and (E): species other than maize and sorghum whose hybrids are in scope (the
    generational species and rye; not canary grass, Art. 2(1b)). -/
def Species.hybridsInScope (s : Species) : Bool := s.generational || s == .secaleCereale

/-- Art. 2(1)(B): the type of variety. For species other than maize and sorghum only
    `nonHybrid` and the two hybrid constructors are meaningful. -/
inductive VarietyType where
  /-- Art. 2(1)(B)(a): open-pollinated variety (maize, sorghum), or a variety other than a
      hybrid. -/
  | nonHybrid
  /-- Art. 2(1)(B)(b): inbred line. -/
  | inbredLine
  /-- Art. 2(1)(B)(c): simple hybrid. -/
  | simpleHybrid
  /-- Art. 2(1)(B)(d) to (g): double, triple-cross, top cross or intervarietal hybrid. -/
  | otherHybrid
  deriving DecidableEq, Repr

/-- Art. 2(1)(B)(c) to (g): the variety is a hybrid. -/
def VarietyType.isHybrid : VarietyType → Bool
  | .simpleHybrid | .otherHybrid => true
  | _ => false

/-! ## Categories (Art. 2(1)(C) to (G), Arts. 3, 3a, 5a and 14a) -/

/-- Art. 3(1), Art. 3a and Art. 14a: categories of seed. -/
inductive Category where
  /-- Art. 3a, first indent, and Art. 14a: bred seed of generations prior to basic seed. -/
  | preBasic
  /-- Art. 2(1)(C), (Ca), (D): basic seed. -/
  | basic
  /-- Art. 2(1)(E): certified seed. -/
  | certified
  /-- Art. 2(1)(F): certified seed of the first generation. -/
  | certified1
  /-- Art. 2(1)(G): certified seed of the second generation. -/
  | certified2
  deriving DecidableEq, Repr

/-- Art. 2(1)(C), (Ca) and (D): basic seed exists for the species and type of variety. -/
def basicAvailable (s : Species) (v : VarietyType) : Bool :=
  if s.maizeOrSorghum then v != .otherHybrid
  else
    match v with
    | .nonHybrid => true
    | .inbredLine => false
    | .simpleHybrid | .otherHybrid => s.hybridsInScope

/-- Art. 2(1)(E): the category "certified seed" exists for the species and type of variety. -/
def certifiedAvailable (s : Species) (v : VarietyType) : Bool :=
  if s.maizeOrSorghum then v != .inbredLine
  else
    match v with
    | .nonHybrid => s == .phalarisCanariensis || s == .secaleCereale
    | .inbredLine => false
    | .simpleHybrid | .otherHybrid => s.hybridsInScope

/-- Art. 2(1)(F) and (G): the generations of certified seed exist for the species and type. -/
def generationalAvailable (s : Species) (v : VarietyType) : Bool :=
  s.generational && v == .nonHybrid

/-- Arts. 2(1), 3(1) and 3a: the categories in which seed of a species and type of variety may
    be certified and marketed. -/
def available (s : Species) (v : VarietyType) : Category → Bool
  | .preBasic => basicAvailable s v
  | .basic => basicAvailable s v
  | .certified => certifiedAvailable s v
  | .certified1 => generationalAvailable s v
  | .certified2 => generationalAvailable s v

/-- Art. 5a: species for which certification may be restricted to the first generation. -/
def art5aSpecies : Species → Bool
  | .avenaNuda | .avenaSativa | .avenaStrigosa | .hordeumVulgare | .oryzaSativa
  | .triticumAestivum => true
  | _ => false

/-- Art. 5a: the category is certifiable in a Member State, which may have restricted
    certification of oats, barley, rice and wheat to the first generation. -/
def certifiable (s : Species) (v : VarietyType) (restrict5a : Bool) (c : Category) : Bool :=
  available s v c && !(restrict5a && art5aSpecies s && c == .certified2)

/-- Art. 2(1)(E) to (G): "certified seed" and the generations never coexist for one species and
    type of variety. -/
theorem certified_excludes_generations (s : Species) (v : VarietyType)
    (h : certifiedAvailable s v = true) : generationalAvailable s v = false := by
  cases s <;> cases v <;> simp_all [certifiedAvailable, generationalAvailable,
    Species.maizeOrSorghum, Species.generational, Species.hybridsInScope]

/-- Art. 2(1)(C) to (G): every variety other than a hybrid can be certified in some category
    of certified seed. -/
theorem nonHybrid_has_certified (s : Species) :
    (certifiedAvailable s .nonHybrid || generationalAvailable s .nonHybrid) = true := by
  cases s <;> decide

/-- Art. 2(1)(C) to (G): basic seed exists for every variety other than a hybrid. -/
theorem nonHybrid_has_basic (s : Species) : basicAvailable s .nonHybrid = true := by
  cases s <;> decide

/-- Art. 2(1)(F) and (G): rye has no generations of certified seed. -/
theorem rye_no_generations (v : VarietyType) : generationalAvailable .secaleCereale v = false := by
  cases v <;> decide

/-- Art. 2(1)(D)(3): basic seed of maize exists for simple hybrids, not for double hybrids. -/
theorem maize_double_hybrid_no_basic :
    basicAvailable .zeaMays .simpleHybrid = true ∧ basicAvailable .zeaMays .otherHybrid = false :=
  by decide

/-- Art. 2(1b): hybrids of canary grass have no category at all. -/
theorem canary_hybrid_none (c : Category) : available .phalarisCanariensis .simpleHybrid c = false :=
  by cases c <;> decide

/-- Art. 5a: the restriction removes only the second generation. -/
theorem art5a_keeps_first (s : Species) (v : VarietyType) (c : Category) (hc : c ≠ .certified2) :
    certifiable s v true c = available s v c := by
  cases c <;> simp_all [certifiable]

/-- Art. 5a: wheat C2 can be excluded; durum wheat C2 cannot (Art. 5a names wheat only). -/
theorem art5a_wheat_not_durum :
    certifiable .triticumAestivum .nonHybrid true .certified2 = false ∧
      certifiable .triticumDurum .nonHybrid true .certified2 = true := by decide

/-! ## Variety acceptance (Art. 4a(1)(b), Art. 17, Directive 2002/53/EC) -/

/-- Art. 17(1), read with Directive 2002/53/EC, Art. 15(2) (reused from `VarietiesCatalogue`):
    the variety still counts as in a catalogue on day `d` (before expiry, or within a granted
    sell-off period, unless revoked). -/
def varietyListedOn (exp : Date) (revoked : Bool) (granted : Option Date) (d : Date) : Bool :=
  VarietiesCatalogue.marketingAllowed exp revoked granted d

/-- Helper for Art. 17(1): a variety accepted on `acc` is listed on that day, its acceptance
    running to the end of the tenth calendar year (Directive 2002/53/EC, Art. 12(1)). -/
theorem listed_on_acceptance (acc : Date) (h : acc.Valid) :
    varietyListedOn (VarietiesCatalogue.expiry acc) false none acc = true := by
  have h1 : acc.toDays ≤ (VarietiesCatalogue.expiry acc).toDays :=
    Nat.le_of_lt (VarietiesCatalogue.accepted_lt_expiry h)
  unfold varietyListedOn VarietiesCatalogue.marketingAllowed
  simp [h1]

/-! ## Marketing permission (Arts. 3, 3a, 4a, 14a and 17) -/

/-- Arts. 3 to 4a, 14a and 17: a proposed marketing of cereal seed. -/
structure MarketingCase where
  /-- Arts. 1, 1a and 18: the supply. -/
  supply : Supply
  /-- Art. 2(1)(A): the species. -/
  species : Species
  /-- Art. 2(1)(B): the type of variety. -/
  variety : VarietyType
  /-- Art. 3(1) and Art. 14a(a): the category in which the seed was officially certified or
      inspected, if any. -/
  category : Option Category
  /-- Art. 14a(b) and (c): pre-basic seed packed and labelled as required. -/
  preBasicPackedLabelled : Bool
  /-- Art. 3a, second indent: seed as grown, marketed for processing. -/
  asGrownForProcessing : Bool
  /-- Art. 3a, second indent: the identity of the seed is ensured. -/
  identityEnsured : Bool
  /-- Art. 17(1) and Directive 2002/53/EC: the variety is in the common catalogue or a national
      catalogue (see `varietyListedOn`). -/
  varietyListed : Bool
  /-- Art. 4a(1)(a): authorisation for small quantities for scientific purposes or selection
      work. -/
  art4aScientific : Bool
  /-- Art. 4a(1)(b): authorisation for test or trial purposes. -/
  art4aTrial : Bool
  /-- Art. 4a(1)(b): an application for entry in the catalogue was submitted. -/
  catalogueApplication : Bool
  /-- Art. 4a(1), second subparagraph: genetically modified material. -/
  gm : Bool
  /-- Art. 4a(1), second subparagraph: all appropriate measures to avoid adverse effects. -/
  gmMeasures : Bool
  /-- Art. 17(1): a temporary supply difficulties decision covers the seed. -/
  art17Decision : Bool
  deriving DecidableEq, Repr

/-- Arts. 3 to 4a and 17: the legal basis of a permitted marketing. -/
inductive Ground where
  /-- Art. 3(1): officially certified seed. -/
  | art3Certified
  /-- Art. 3a, first indent, with Art. 14a: pre-basic seed. -/
  | art3aPreBasic
  /-- Art. 3a, second indent: seed as grown for processing. -/
  | art3aProcessing
  /-- Art. 4a(1)(a): scientific purposes or selection work. -/
  | art4aScientific
  /-- Art. 4a(1)(b): test or trial purposes. -/
  | art4aTrial
  /-- Art. 17(1): temporary supply difficulties. -/
  | art17Supply
  deriving DecidableEq, Repr

/-- Arts. 2, 3, 3a and 14a: reason for a prohibition. -/
inductive Refusal where
  /-- Art. 3(1): not officially certified. -/
  | notCertified
  /-- Art. 2(1)(C) to (G): the category does not exist for the species and type. -/
  | categoryNotAvailable
  /-- Art. 17(1): variety in no catalogue. -/
  | varietyNotListed
  /-- Art. 14a(b), (c): pre-basic seed not packed and labelled. -/
  | preBasicConditions
  /-- Art. 3a, second indent: identity not ensured. -/
  | identityNotEnsured
  deriving DecidableEq, Repr

/-- Arts. 1 and 3: result of the decision procedure. -/
inductive Verdict where
  /-- Arts. 1, 1a and 18: outside the Directive. -/
  | outOfScope
  /-- Marketing permitted on the ground given. -/
  | permitted (g : Ground)
  /-- Marketing prohibited for the reason given. -/
  | prohibited (r : Refusal)
  deriving DecidableEq, Repr

/-- Art. 4a(1), second subparagraph: the GM condition for an Art. 4a authorisation. -/
def MarketingCase.gmOk (c : MarketingCase) : Bool := !c.gm || c.gmMeasures

/-- Arts. 1, 1a, 3, 3a, 4a, 14a, 17 and 18: may the seed be placed on the market? -/
def verdict (c : MarketingCase) : Verdict :=
  if !inScope c.supply then .outOfScope
  else if c.art17Decision then .permitted .art17Supply
  else if c.art4aScientific && c.gmOk then .permitted .art4aScientific
  else if c.art4aTrial && c.catalogueApplication && c.gmOk then .permitted .art4aTrial
  else if c.asGrownForProcessing then
    if c.identityEnsured then .permitted .art3aProcessing else .prohibited .identityNotEnsured
  else
    match c.category with
    | none => .prohibited .notCertified
    | some k =>
      if !available c.species c.variety k then .prohibited .categoryNotAvailable
      else if !c.varietyListed then .prohibited .varietyNotListed
      else if k == .preBasic then
        if c.preBasicPackedLabelled then .permitted .art3aPreBasic
        else .prohibited .preBasicConditions
      else .permitted .art3Certified

/-- Arts. 1 and 18: a supply outside the Directive gets no verdict on the merits. -/
theorem verdict_outOfScope (c : MarketingCase) (h : inScope c.supply = false) :
    verdict c = .outOfScope := by
  simp [verdict, h]

/-- Art. 3(1): absent a derogation, uncertified seed may not be marketed. -/
theorem uncertified_prohibited (c : MarketingCase) (hs : inScope c.supply = true)
    (h17 : c.art17Decision = false) (ha : c.art4aScientific = false) (ht : c.art4aTrial = false)
    (hp : c.asGrownForProcessing = false) (hk : c.category = none) :
    verdict c = .prohibited .notCertified := by
  simp [verdict, hs, h17, ha, ht, hp, hk]

/-- Art. 2(1)(C) to (G): certification in a category that does not exist for the species does
    not allow marketing, absent a derogation. -/
theorem unavailable_prohibited (c : MarketingCase) (k : Category) (hs : inScope c.supply = true)
    (h17 : c.art17Decision = false) (ha : c.art4aScientific = false) (ht : c.art4aTrial = false)
    (hp : c.asGrownForProcessing = false) (hk : c.category = some k)
    (hav : available c.species c.variety k = false) :
    verdict c = .prohibited .categoryNotAvailable := by
  simp [verdict, hs, h17, ha, ht, hp, hk, hav]

/-- Art. 3a, second indent: seed as grown for processing needs no certification. -/
theorem processing_without_certification (c : MarketingCase) (hs : inScope c.supply = true)
    (h17 : c.art17Decision = false) (ha : c.art4aScientific = false) (ht : c.art4aTrial = false)
    (hp : c.asGrownForProcessing = true) (hi : c.identityEnsured = true) :
    verdict c = .permitted .art3aProcessing := by
  simp [verdict, hs, h17, ha, ht, hp, hi]

/-! ## Annex II(2): germination, analytical purity, other seeds -/

/-- Annex II(2)(A): a row of the table. Germination in basis points of pure seed, purity in
    basis points by weight, maxima in numbers of seeds in the Annex III column 4 sample;
    `none` where the cell is empty. -/
structure Row where
  /-- Column 2: minimum germination. -/
  minGermination : Nat
  /-- Column 3: minimum analytical purity. -/
  minPurity : Nat
  /-- Column 4: other plant species in total (note (a)). -/
  maxOtherSpecies : Option Nat
  /-- Column 5: red seeds of Oryza sativa. -/
  maxRedRice : Option Nat
  /-- Column 6: other cereal species. -/
  maxOtherCereals : Option Nat
  /-- Column 7: plant species other than cereals. -/
  maxNonCereals : Option Nat
  /-- Column 8: Avena fatua, Avena sterilis, Lolium temulentum (note (c) where 0). -/
  maxWildOats : Option Nat
  /-- Column 9: Raphanus raphanistrum, Agrostemma githago. -/
  maxRaphanus : Option Nat
  /-- Column 10: Panicum spp. -/
  maxPanicum : Option Nat
  /-- Note (b) attached to column 6. -/
  noteB : Bool
  deriving DecidableEq, Repr

/-- Annex II(2)(A): basic seed row of oats, barley, wheat, durum and spelt (germination `g`). -/
def oatsBasic (g : Nat) : Row :=
  ⟨g, 9900, some 4, none, some 1, some 3, some 0, some 1, none, true⟩

/-- Annex II(2)(A): first and second generation row of oats, barley, wheat, durum and spelt. -/
def oatsCertified (g : Nat) : Row :=
  ⟨g, 9800, some 10, none, some 7, some 7, some 0, some 3, none, false⟩

/-- Annex II(2)(A): rice, basic seed. -/
def riceBasic : Row := ⟨8000, 9800, some 4, some 1, none, none, none, none, some 1, false⟩
/-- Annex II(2)(A): rice, certified seed of the first generation. -/
def riceC1 : Row := ⟨8000, 9800, some 10, some 3, none, none, none, none, some 3, false⟩
/-- Annex II(2)(A): rice, certified seed of the second generation. -/
def riceC2 : Row := ⟨8000, 9800, some 15, some 5, none, none, none, none, some 3, false⟩

/-- Annex II(2)(A): rye and triticale, basic seed (germination `g`). -/
def ryeBasic (g : Nat) : Row := ⟨g, 9800, some 4, none, some 1, some 3, some 0, some 1, none, true⟩
/-- Annex II(2)(A): rye certified seed, and triticale first and second generation. -/
def ryeCertified (g : Nat) : Row :=
  ⟨g, 9800, some 10, none, some 7, some 7, some 0, some 3, none, false⟩

/-- Annex II(2)(A): canary grass, basic seed. -/
def canaryBasic : Row := ⟨7500, 9800, some 4, none, some 1, none, some 0, none, none, true⟩
/-- Annex II(2)(A): canary grass, certified seed. -/
def canaryCertified : Row := ⟨7500, 9800, some 10, none, some 5, none, some 0, none, none, false⟩

/-- Annex II(2)(A): Sorghum spp.; column 4 is 0, the other columns are empty. -/
def sorghumRow : Row := ⟨8000, 9800, some 0, none, none, none, none, none, none, false⟩
/-- Annex II(2)(A): maize; column 4 is 0, the other columns are empty. -/
def maizeRow : Row := ⟨9000, 9800, some 0, none, none, none, none, none, none, false⟩

/-- Annex II(2)(A) with note (d): the row for a species and category; `nakedBarley` lowers the
    certified seed germination of naked barley to 75 %. -/
def annexIIRow (s : Species) (c : Category) (nakedBarley : Bool) : Row :=
  let basicLike := c == .preBasic || c == .basic
  match s with
  | .avenaSativa | .avenaStrigosa | .triticumAestivum | .triticumDurum | .triticumSpelta =>
    if basicLike then oatsBasic 8500 else oatsCertified 8500
  | .hordeumVulgare =>
    if basicLike then oatsBasic 8500 else oatsCertified (if nakedBarley then 7500 else 8500)
  | .avenaNuda => if basicLike then oatsBasic 7500 else oatsCertified 7500
  | .oryzaSativa => if basicLike then riceBasic else if c == .certified2 then riceC2 else riceC1
  | .secaleCereale => if basicLike then ryeBasic 8500 else ryeCertified 8500
  | .triticosecale => if basicLike then ryeBasic 8000 else ryeCertified 8000
  | .phalarisCanariensis => if basicLike then canaryBasic else canaryCertified
  | .sorghumBicolor | .sorghumSudanense | .sorghumHybrid => sorghumRow
  | .zeaMays => maizeRow

/-- Helper for Annex II: a maximum `a` is at least as strict as `b` (`none` is no limit). -/
def optLe : Option Nat → Option Nat → Bool
  | some a, some b => a ≤ b
  | _, none => true
  | none, some _ => false

/-- Annex II(2)(A): row `r` is at least as strict as row `q` in every column. -/
def Row.atLeastAsStrict (r q : Row) : Bool :=
  q.minGermination ≤ r.minGermination && q.minPurity ≤ r.minPurity &&
    optLe r.maxOtherSpecies q.maxOtherSpecies && optLe r.maxRedRice q.maxRedRice &&
    optLe r.maxOtherCereals q.maxOtherCereals && optLe r.maxNonCereals q.maxNonCereals &&
    optLe r.maxWildOats q.maxWildOats && optLe r.maxRaphanus q.maxRaphanus &&
    optLe r.maxPanicum q.maxPanicum

/-- Annex II(2)(A): basic seed requirements are at least as strict as those of every category
    of the same species. -/
theorem basic_atLeastAsStrict (s : Species) (c : Category) (n : Bool) :
    (annexIIRow s .basic n).atLeastAsStrict (annexIIRow s c n) = true := by
  cases s <;> cases c <;> cases n <;> decide

/-- Annex II(2)(A): the first generation is at least as strict as the second. -/
theorem c1_atLeastAsStrict_c2 (s : Species) (n : Bool) :
    (annexIIRow s .certified1 n).atLeastAsStrict (annexIIRow s .certified2 n) = true := by
  cases s <;> cases n <;> decide

/-- Annex II(2)(A): without note (d), the minimum germination does not depend on the category;
    the categories differ in purity and other seeds only. -/
theorem germination_category_independent (s : Species) (c : Category) :
    (annexIIRow s c false).minGermination = (annexIIRow s .basic false).minGermination := by
  cases s <;> cases c <;> decide

/-- Annex II(2)(B)(d): counterexample to category independence for naked barley. -/
theorem nakedBarley_lower :
    (annexIIRow .hordeumVulgare .certified1 true).minGermination = 7500 ∧
      (annexIIRow .hordeumVulgare .basic true).minGermination = 8500 := by decide

/-- Annex II(2)(A): basic seed of oats, barley, wheat, durum and spelt needs 99 % purity, one
    point more than certified seed; for the other species purity is the same in all categories. -/
theorem purity_gap :
    (annexIIRow .triticumAestivum .basic false).minPurity = 9900 ∧
      (annexIIRow .triticumAestivum .certified2 false).minPurity = 9800 ∧
      (annexIIRow .secaleCereale .basic false).minPurity =
        (annexIIRow .secaleCereale .certified false).minPurity := by decide

/-- Annex II(2)(A): an analysis of a seed lot. -/
structure LotAnalysis where
  /-- Germination, basis points of pure seed. -/
  germination : Nat
  /-- Analytical purity, basis points by weight. -/
  purity : Nat
  /-- Column 4: seeds of other plant species in total. -/
  otherSpecies : Nat
  /-- Column 5: red seeds of Oryza sativa. -/
  redRice : Nat
  /-- Column 6: seeds of other cereal species. -/
  otherCereals : Nat
  /-- Column 7: seeds of plant species other than cereals. -/
  nonCereals : Nat
  /-- Column 8: Avena fatua, Avena sterilis, Lolium temulentum. -/
  wildOats : Nat
  /-- Column 9: Raphanus raphanistrum, Agrostemma githago. -/
  raphanus : Nat
  /-- Column 10: Panicum spp. -/
  panicum : Nat
  /-- Note (b): seeds of other cereals in a second sample of the same weight, if drawn. -/
  secondOtherCereals : Option Nat
  /-- Note (c): seeds of column 8 species in a second sample of the same weight, if drawn. -/
  secondWildOats : Option Nat
  deriving DecidableEq, Repr

/-- Helper for Annex II(2)(A): a count within a maximum (`none` is no limit). -/
def withinMax : Option Nat → Nat → Bool
  | none, _ => true
  | some k, n => n ≤ k

/-- Annex II(2)(B)(b): one other-cereal seed above the maximum is disregarded if a second sample
    is free of other cereals. -/
def toleranceB (r : Row) (l : LotAnalysis) : Nat :=
  match r.maxOtherCereals with
  | some k => if r.noteB && l.otherCereals == k + 1 && l.secondOtherCereals == some 0 then 1 else 0
  | none => 0

/-- Annex II(2)(B)(c): one seed of Avena fatua, Avena sterilis or Lolium temulentum is
    disregarded if a second sample is free of them. -/
def toleranceC (r : Row) (l : LotAnalysis) : Nat :=
  match r.maxWildOats with
  | some 0 => if l.wildOats == 1 && l.secondWildOats == some 0 then 1 else 0
  | _ => 0

/-- Annex II(2)(A), columns 3 to 10, with notes (a) to (c). -/
def analyticalOk (r : Row) (l : LotAnalysis) : Bool :=
  r.minPurity ≤ l.purity &&
    withinMax r.maxOtherSpecies (l.otherSpecies - toleranceB r l - toleranceC r l) &&
    withinMax r.maxRedRice l.redRice &&
    withinMax r.maxOtherCereals (l.otherCereals - toleranceB r l) &&
    withinMax r.maxNonCereals l.nonCereals &&
    withinMax r.maxWildOats (l.wildOats - toleranceC r l) &&
    withinMax r.maxRaphanus l.raphanus &&
    withinMax r.maxPanicum l.panicum

/-- Art. 4(1): the derogations from the Annex II germination requirement. -/
inductive GerminationDerogation where
  /-- No derogation. -/
  | none
  /-- Art. 4(1)(a): basic seed, germination guaranteed by the supplier on a special label. -/
  | art4_1a
  /-- Art. 4(1)(b): maize, provisional analysis, up to the first buyer. -/
  | art4_1b
  deriving DecidableEq, Repr

/-- Art. 4(1): the germination requirement is waived for the species and category; never for
    seed imported from third countries (last subparagraph). -/
def germinationWaived (d : GerminationDerogation) (s : Species) (c : Category)
    (importedFromThirdCountry : Bool) : Bool :=
  !importedFromThirdCountry &&
    match d with
    | .none => false
    | .art4_1a => c == .basic
    | .art4_1b => s == .zeaMays && (c == .basic || c == .certified)

/-- Annex II(2)(A) with Art. 4(1): the lot meets the germination and analytical conditions. -/
def annexIIOk (s : Species) (c : Category) (nakedBarley : Bool) (d : GerminationDerogation)
    (imported : Bool) (l : LotAnalysis) : Bool :=
  let r := annexIIRow s c nakedBarley
  (germinationWaived d s c imported || r.minGermination ≤ l.germination) && analyticalOk r l

/-- Art. 4(1): the derogations concern germination only; purity and other seeds still apply. -/
theorem derogation_keeps_analytical (s : Species) (c : Category) (n : Bool)
    (d : GerminationDerogation) (i : Bool) (l : LotAnalysis) (h : annexIIOk s c n d i l = true) :
    analyticalOk (annexIIRow s c n) l = true := by
  simp only [annexIIOk, Bool.and_eq_true] at h
  exact h.2

/-- Art. 4(1)(a): the derogation does not cover certified seed. -/
theorem art4_1a_basic_only (s : Species) (c : Category) (i : Bool) (hc : c ≠ .basic) :
    germinationWaived .art4_1a s c i = false := by
  cases c <;> simp_all [germinationWaived]

/-- Annex II(2)(A): a higher germination never makes a compliant lot non-compliant. -/
theorem annexIIOk_germination_mono (s : Species) (c : Category) (n : Bool)
    (d : GerminationDerogation) (i : Bool) (l : LotAnalysis) (g : Nat) (hg : l.germination ≤ g)
    (h : annexIIOk s c n d i l = true) : annexIIOk s c n d i { l with germination := g } = true := by
  simp only [annexIIOk, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨h1, h2⟩ := h
  refine ⟨?_, h2⟩
  rcases h1 with h1 | h1
  · exact Or.inl h1
  · exact Or.inr (Nat.le_trans h1 hg)

/-! ## Annex II(1) and (4): varietal purity and fungus bodies -/

/-- Helper for Annexes I and II: `a ≤ b` where both values are set. -/
def distLe : Option Nat → Option Nat → Bool
  | some a, some b => a ≤ b
  | _, _ => true

/-- Annex II(1)(A) to (C): minimum varietal purity in basis points, where the Annex sets one.
    `cms`: hybrid produced by cytoplasmic male sterility. -/
def minVarietalPurity (s : Species) (v : VarietyType) (cms : Bool) (c : Category) : Option Nat :=
  if v.isHybrid then
    if s.generational && (c == .certified) then
      match s with
      | .hordeumVulgare | .triticumAestivum | .triticumSpelta | .triticumDurum =>
        some (if cms then 8500 else 9000)
      | _ => some 9000
    else none
  else if v == .nonHybrid && s.generational then
    let t := s == .triticosecale
    match c with
    | .basic => some (if t then 9970 else 9990)
    | .certified1 => some (if t then 9900 else 9970)
    | .certified2 => some (if t then 9800 else 9900)
    | _ => none
  else none

/-- Annex II(1)(A) and (B): varietal purity falls from basic seed to the first and the second
    generation, and is set for every generational species. -/
theorem varietalPurity_order (s : Species) :
    (distLe (minVarietalPurity s .nonHybrid false .certified1)
        (minVarietalPurity s .nonHybrid false .basic) &&
      distLe (minVarietalPurity s .nonHybrid false .certified2)
        (minVarietalPurity s .nonHybrid false .certified1) &&
      (minVarietalPurity s .nonHybrid false .basic).isSome == s.generational) = true := by
  cases s <;> decide

/-- Annex II(4): maximum number of fungus bodies (sclerotia, ergots) in the Annex III column 3
    sample. -/
def maxFungusBodies (ryeHybrid basicLike : Bool) : Nat :=
  if basicLike then 1 else if ryeHybrid then 4 else 3

/-- Annex II(4) and its note: five fungus bodies in certified seed of rye hybrids conform where
    a second sample has at most four. -/
def fungusOk (ryeHybrid basicLike : Bool) (n : Nat) (second : Option Nat) : Bool :=
  n ≤ maxFungusBodies ryeHybrid basicLike ||
    (ryeHybrid && !basicLike && n == 5 &&
      match second with
      | some m => m ≤ 4
      | none => false)

/-- Annex II(4): the basic seed limit is the strictest. -/
theorem fungus_basic_strictest (r b : Bool) : maxFungusBodies r true ≤ maxFungusBodies r b := by
  cases r <;> cases b <;> decide

/-! ## Annex I: isolation distances and field inspections -/

/-- Annex I(2), (4)(a), (5)(a), (5a)(a), (5b)(a): minimum distance in metres from neighbouring
    sources of pollen, for a crop producing basic seed (`basic`) or certified seed; `none` where
    no distance is set. `halepenseArea`: an area where S. halepense or Sudan grass pollen is a
    particular cross-pollination issue (note (1)). -/
def isolationDistance (s : Species) (v : VarietyType) (cms halepenseArea basic : Bool) :
    Option Nat :=
  match s, v.isHybrid with
  | .phalarisCanariensis, false => some (if basic then 300 else 250)
  | .secaleCereale, false => some (if basic then 300 else 250)
  | .secaleCereale, true => some (if basic then (if cms then 1000 else 600) else 500)
  | .sorghumBicolor, _ =>
    some (if halepenseArea then (if basic then 800 else 400) else (if basic then 400 else 200))
  | .sorghumHybrid, _ =>
    some (if halepenseArea then (if basic then 800 else 400) else (if basic then 400 else 200))
  | .sorghumSudanense, _ => some (if basic then 400 else 200)
  | .triticosecale, false => some (if basic then 50 else 20)
  | .zeaMays, _ => some 200
  | .hordeumVulgare, true =>
    if cms then some (if basic then 100 else 50) else if basic then none else some 25
  | .triticumAestivum, true | .triticumDurum, true | .triticumSpelta, true =>
    if cms then some (if basic then 300 else 25) else if basic then none else some 25
  | .avenaNuda, true | .avenaSativa, true | .avenaStrigosa, true | .oryzaSativa, true
  | .triticosecale, true => if basic then none else some 25
  | _, _ => none

/-- Annex I(2): the distance may be disregarded with sufficient protection from undesirable
    foreign pollination. -/
def isolationOk (required : Option Nat) (distance : Nat) (protection : Bool) : Bool :=
  protection ||
    match required with
    | none => true
    | some k => k ≤ distance

/-- Annex I: where both are set, the certified seed distance never exceeds the basic seed
    distance. -/
theorem isolation_certified_le (s : Species) (v : VarietyType) (cms area : Bool) :
    distLe (isolationDistance s v cms area false) (isolationDistance s v cms area true) = true := by
  cases s <;> cases v <;> cases cms <;> cases area <;> decide

/-- Annex I(5)(a): counterexample to a general "basic is stricter" rule: hybrids of oats other
    than by CMS have a 25 m distance for certified seed and none for basic seed. -/
theorem isolation_hybrid_certified_only :
    isolationDistance .avenaSativa .simpleHybrid false false true = none ∧
      isolationDistance .avenaSativa .simpleHybrid false false false = some 25 := by decide

/-- Annex I(7)(B): minimum number of field inspections. -/
def minFieldInspections (s : Species) (v : VarietyType) : Nat :=
  if s.maizeOrSorghum then (if v == .nonHybrid then 1 else 3) else 1

/-! ## Annex III: lot and sample weights -/

/-- Annex III: maximum lot weight (kg), minimum sample weight (g) and weight of the sample for
    counts (g). -/
structure LotWeights where
  /-- Column 2, in kilograms. -/
  maxLotKg : Nat
  /-- Column 3, in grams. -/
  minSampleG : Nat
  /-- Column 4, in grams. -/
  countSampleG : Nat
  deriving DecidableEq, Repr

/-- Annex III, as replaced by Implementing Directive 2021/2171; `inbredBasic`: maize basic seed
    of inbred lines. -/
def annexIII (s : Species) (inbredBasic : Bool) : LotWeights :=
  match s with
  | .phalarisCanariensis => ⟨10000, 400, 200⟩
  | .oryzaSativa => ⟨30000, 500, 500⟩
  | .sorghumBicolor => ⟨30000, 900, 900⟩
  | .sorghumSudanense => ⟨10000, 250, 250⟩
  | .sorghumHybrid => ⟨30000, 300, 300⟩
  | .zeaMays => if inbredBasic then ⟨40000, 250, 250⟩ else ⟨40000, 1000, 1000⟩
  | _ => ⟨30000, 1000, 500⟩

/-- Annex III, last sentence: the maximum lot weight may be exceeded by at most 5 %. -/
def lotWeightOk (s : Species) (inbredBasic : Bool) (kg : Nat) : Bool :=
  100 * kg ≤ 105 * (annexIII s inbredBasic).maxLotKg

/-- Annex III: the count sample never exceeds the submitted sample. -/
theorem countSample_le (s : Species) (b : Bool) :
    (annexIII s b).countSampleG ≤ (annexIII s b).minSampleG := by
  cases s <;> cases b <;> decide

/-! ## Labels (Arts. 10, 13(3), 14a, 17(2), Annexes IV and V) -/

/-- Arts. 10, 13(3), 14a, 17(2) and Annex V(B): colours of official labels. -/
inductive Colour where
  | white
  | blue
  | red
  | green
  | brown
  /-- Art. 14a: white with a diagonal violet line. -/
  | whiteVioletLine
  | grey
  deriving DecidableEq, Repr

/-- Arts. 10, 13(3), 14a, 17(2) and Annex V: the kind of seed the label is for. -/
inductive LabelKind where
  /-- Art. 10(1)(a) and Art. 14a(c): seed of a category. -/
  | category (c : Category)
  /-- Art. 13(3): mixture. -/
  | mixture
  /-- Art. 17(2): variety included in no catalogue. -/
  | unlistedVariety
  /-- Art. 15(2) and Annex V: seed not finally certified. -/
  | notFinallyCertified
  deriving DecidableEq, Repr

/-- Arts. 10(1)(a), 13(3), 14a, 17(2) and Annex V(B): the colour of the official label. -/
def labelColour : LabelKind → Colour
  | .category .preBasic => .whiteVioletLine
  | .category .basic => .white
  | .category .certified => .blue
  | .category .certified1 => .blue
  | .category .certified2 => .red
  | .mixture => .green
  | .unlistedVariety => .brown
  | .notFinallyCertified => .grey

/-- Art. 10(1)(b): the official document is of the same colour as the label. -/
def documentColour (k : LabelKind) : Colour := labelColour k

/-- Art. 17(2): seed of a listed variety in a less stringent category carries the label of that
    category; seed of an unlisted variety carries a brown label. -/
def art17LabelColour (listed : Bool) (c : Category) : Colour :=
  if listed then labelColour (.category c) else labelColour .unlistedVariety

/-- Art. 10(1)(a): blue is used exactly for certified seed and the first generation. -/
theorem blue_iff (c : Category) :
    labelColour (.category c) = .blue ↔ c = .certified ∨ c = .certified1 := by
  cases c <;> simp [labelColour]

/-- Art. 10(1)(a): only basic seed has a plain white label. -/
theorem white_only_basic (c : Category) (h : labelColour (.category c) = .white) : c = .basic := by
  cases c <;> simp_all [labelColour]

/-- Annex IV(B): minimum label dimensions 110 mm x 67 mm. -/
def labelDimensionsOk (widthMm heightMm : Nat) : Bool := 110 ≤ widthMm && 67 ≤ heightMm

/-- Arts. 10(1)(a), 11a, 12, 17(2) and Annex II(2)(B)(d): statements required on the label. -/
inductive Statement where
  /-- Art. 10(1)(a): the seed does not satisfy the Annex II germination (Art. 4(1)). -/
  | germinationNotMet
  /-- Art. 11a: the variety has been genetically modified. -/
  | geneticallyModified
  /-- Art. 12: chemical treatment. -/
  | chemicalTreatment
  /-- Art. 17(2): category satisfying less stringent requirements. -/
  | lessStringent
  /-- Annex II(2)(B)(d): "Minimum germination capacity 75 %". -/
  | minGermination75
  deriving DecidableEq, Repr

/-- Arts. 10(1)(a), 11a, 12, 17(2), Annex II(2)(B)(d): facts that trigger label statements. -/
structure LabelFacts where
  /-- Art. 4(1): seed marketed under a germination derogation without meeting Annex II. -/
  germinationDerogationUsed : Bool
  /-- Art. 11a: genetically modified variety. -/
  gm : Bool
  /-- Art. 12: chemically treated seed. -/
  treated : Bool
  /-- Art. 17(1): marketed under a supply difficulties decision. -/
  art17 : Bool
  /-- Annex II(2)(B)(d): certified seed of naked barley using the 75 % germination. -/
  nakedBarley75 : Bool
  deriving DecidableEq, Repr

/-- Arts. 10(1)(a), 11a, 12, 17(2), Annex II(2)(B)(d): the statements required. -/
def requiredStatements (f : LabelFacts) : List Statement :=
  (if f.germinationDerogationUsed then [.germinationNotMet] else []) ++
    (if f.gm then [.geneticallyModified] else []) ++
    (if f.treated then [.chemicalTreatment] else []) ++
    (if f.art17 then [.lessStringent] else []) ++
    (if f.nakedBarley75 then [.minGermination75] else [])

/-- Art. 11a: a GM variety is always indicated. -/
theorem gm_indicated (f : LabelFacts) (h : f.gm = true) :
    Statement.geneticallyModified ∈ requiredStatements f := by
  simp [requiredStatements, h]

/-! ## Other rules (Arts. 2(3), 7(1a), 13, 13a, 15, 19, 23, 23a) -/

/-- Art. 2(3)(A)(c), Art. 2(3)(B)(e) and Art. 7(1a)(e): the official check proportion is at
    least 5 %. -/
def officialShareOk (checked total : Nat) : Bool := total ≤ 20 * checked

/-- Art. 2(3)(A)(c): checking more never breaks the 5 % share. -/
theorem officialShareOk_mono {a b t : Nat} (h : a ≤ b) (ha : officialShareOk a t = true) :
    officialShareOk b t = true := by
  simp only [officialShareOk, decide_eq_true_eq] at *
  omega

/-- Art. 13(1) and (2): a mixture may be marketed: components compliant before mixing, and for
    a mixture of varieties of one species, particular effectiveness against harmful organisms. -/
def mixtureMarketable (oneSpecies effectiveAgainstHarmfulOrganisms : Bool)
    (componentsCompliant : List Bool) : Bool :=
  componentsCompliant.all id && (!oneSpecies || effectiveAgainstHarmfulOrganisms)

/-- Art. 13a: a temporary experiment lasts at most seven years. -/
def experimentDurationOk (years : Nat) : Bool := years ≤ 7

/-- Art. 15: where the parent seed was officially certified. -/
inductive ParentOrigin where
  /-- In one or more Member States. -/
  | memberState
  /-- In a third country granted equivalence under Art. 16(1)(b). -/
  | equivalentThirdCountry
  /-- Elsewhere. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 15(1) and (3): seed harvested in another Member State or a third country. -/
structure Art15Case where
  /-- Art. 15(3): harvested in a third country (else in another Member State). -/
  harvestedInThirdCountry : Bool
  /-- Category of the seed it was produced from directly. -/
  parent : Category
  /-- Where the parent seed was certified. -/
  parentOrigin : ParentOrigin
  /-- Art. 15(1) and (3)(a)(ii): a cross of basic seed certified in a Member State with basic
      seed certified in an equivalent third country. -/
  crossMSWithThirdCountryBasic : Bool
  /-- Art. 15(1): field inspection meets Annex I; Art. 15(3)(b): meets the equivalence decision
      under Art. 16(1)(a). -/
  fieldInspectionOk : Bool
  /-- Art. 15(1) and (3)(c): official examination shows Annex II is met. -/
  annexIIMet : Bool
  deriving DecidableEq, Repr

/-- Art. 15(1) and (3): the seed shall, on request, be officially certified as certified seed. -/
def art15Certifiable (c : Art15Case) : Bool :=
  let parentOk :=
    ((c.parent == .basic || c.parent == .certified1) && c.parentOrigin != .other) ||
      c.crossMSWithThirdCountryBasic
  parentOk && c.fieldInspectionOk && c.annexIIMet

/-- Art. 15(1), second subparagraph: seed harvested in another Member State and produced from
    pre-basic seed certified in a Member State may be certified as basic seed, if the Member State
    so authorises. -/
def art15BasicPossible (c : Art15Case) (authorised : Bool) : Bool :=
  authorised && !c.harvestedInThirdCountry && c.parent == .preBasic &&
    c.parentOrigin == .memberState && c.fieldInspectionOk && c.annexIIMet

/-- Art. 15: seed from the second generation cannot be certified again. -/
theorem art15_not_from_c2 (c : Art15Case) (hp : c.parent = .certified2)
    (hx : c.crossMSWithThirdCountryBasic = false) : art15Certifiable c = false := by
  simp [art15Certifiable, hp, hx]

/-- Art. 19(2): the particulars required when more than two kilograms of seed imported from
    third countries are marketed. -/
def importParticulars : List String :=
  ["species", "variety", "category", "country of production and official inspection authority",
   "country of dispatch", "importer", "quantity of seed"]

/-- Art. 19(2): the particulars are required above 2 000 g of seed imported from third
    countries. -/
def importParticularsRequired (importedFromThirdCountry : Bool) (grams : Nat) : Bool :=
  importedFromThirdCountry && 2000 < grams

/-- Art. 19(2): seven particulars, (a) to (g). -/
theorem importParticulars_length : importParticulars.length = 7 := by decide

/-- Art. 23, first paragraph: transposition deadline for Art. 14(1). -/
def art14Deadline : Date := ⟨1968, 7, 1⟩

/-- Art. 23, first paragraph: transposition deadline for the other provisions and Annexes. -/
def generalDeadline : Date := ⟨1969, 7, 1⟩

/-- Art. 23a(a): species for which a Member State may be released from the Directive. -/
def art23aSpecies : Species → Bool
  | .phalarisCanariensis | .sorghumBicolor | .sorghumSudanense => true
  | _ => false

/-- Art. 23a: release possible for the listed species, or for species not normally reproduced or
    marketed in the Member State; Art. 14(1) always continues to apply. -/
def releasable (s : Species) (notNormallyReproduced : Bool) : Bool :=
  art23aSpecies s || notNormallyReproduced

/-! ## Non-vacuity -/

/-- Art. 3(1): a domestic sale of certified first-generation wheat seed of a listed variety. -/
def witnessCase : MarketingCase :=
  { supply := ⟨true, false, false, false, false⟩, species := .triticumAestivum,
    variety := .nonHybrid, category := some .certified1, preBasicPackedLabelled := false,
    asGrownForProcessing := false, identityEnsured := false, varietyListed := true,
    art4aScientific := false, art4aTrial := false, catalogueApplication := false, gm := false,
    gmMeasures := false, art17Decision := false }

/-- Art. 3(1): the decision procedure can permit marketing (non-vacuity). -/
theorem witness_permitted : verdict witnessCase = .permitted .art3Certified := by decide

/-- Art. 24 of 31966L0402: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art24Addressees : List String := ["Member States"]

end EuLaw.Agriculture.CerealSeed

import EuLawLean.Agriculture.VegetableSeed
import EuLawLean.Agriculture.CerealSeed

/-!
# Marketing of fodder plant seed, Directive 66/401/EEC

Council Directive 66/401/EEC of 14 June 1966 on the marketing of fodder plant seed (OJ P 125,
11.7.1966, p. 2298), ELI <http://data.europa.eu/eli/dir/1966/401/oj>, consolidated version
01966L0401-20220901,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:01966L0401-20220901>, retrieved from
CELLAR in December 2026. CELLAR records 45 amending acts, accession acts and adaptations, from
Directive 69/63/EEC to Implementing Directive (EU) 2021/971 (Annex I, marked M42); all of them are dated
before the consolidated version and are included in it (the Annex II table as replaced by M38,
Implementing Directive (EU) 2016/2109; the consolidated text also lists M39, Implementing
Directive (EU) 2018/1028, which amends 2016/2109). CELLAR records no amending act after
1 September 2022. Pending proposals were not checked against their text; none is modelled.

The definition of marketing (Art. 1a) is worded as Art. 2(1)(a) of the Vegetable Seed Directive
2002/55/EC, so `VegetableSeed.Supply` is reused, as in `CerealSeed`; the label colours reuse
`CerealSeed.Colour`. Percentages are in basis points (97 % = 9 700), weights in grams,
numbers of seeds are counts in the Annex III column 4 sample.

## Checked figures and rules
* Art. 1 and Art. 18: production with a view to marketing and marketing of fodder plant seed;
  seed shown to be intended for export to third countries is outside the Directive.
* Art. 1a: marketing is sale, holding with a view to sale, offer for sale and any disposal,
  supply or transfer aimed at commercial exploitation to third parties; supply to official
  testing bodies, to processing or packaging providers without title, and to providers producing
  industrial raw materials without title to seed or harvest is not marketing.
* Art. 2(1)(A): the list of grasses, legumes and other species (a representative subset of 33
  species is modelled, see `Species`).
* Art. 2(1)(B): basic seed of bred varieties (produced under the breeder's responsibility for
  maintenance) or of local varieties (produced under official control in a demarcated region of
  origin), intended for certified seed, meeting Annexes I and II, found so by official
  examination. Art. 2(1)(C): certified seed of all species other than Lupinus spp., Pisum
  sativum, Vicia spp. and Medicago sativa, produced directly from basic seed (or, at the
  breeder's request, from officially examined seed of an earlier generation), intended for
  purposes other than seed production. Art. 2(1)(Ca), (Cb): certified seed of the first and of
  the second generation of Lupinus spp., Pisum sativum, Vicia spp. and Medicago sativa; the first
  generation may be intended for the second; the second may come from basic seed or the first
  generation. Art. 2(1)(D): commercial seed, identifiable as belonging to a species and meeting
  Annex II for commercial seed.
* Art. 2(1)(F) and (G): small EC packages of mixtures not intended for the production of fodder
  plants up to 2 kg, and of basic, certified or commercial seed or other mixtures up to 10 kg.
* Art. 2(3)(A)(c), (B)(e) and Art. 7(1a)(e): at least 5 % of crops checked by official
  inspectors, of lots check-tested and of lots check-sampled.
* Art. 3(1): seed of the listed species (swede, fodder kale, cocksfoot, tall, meadow and red
  fescue, Festulolium, fodder galega, Italian, perennial and hybrid ryegrass, timothy, lucerne,
  sand lucerne, field pea, fodder radish, white and red clover) only as officially certified
  basic or certified seed meeting Annex II. Art. 3(2): other species also as commercial seed.
  Art. 3a: bred seed of generations prior to basic seed, and seed as grown marketed for
  processing with identity ensured. Art. 14a: conditions and label (white with a diagonal violet
  line, description "pre-basic seed") for pre-basic seed.
* Art. 4(a): basic seed not meeting the Annex II germination, and certified seed of Trifolium
  pratense intended for further production of certified seed, with a germination guaranteed by
  the supplier on a special label. Art. 4(b): basic, certified or commercial seed certified on a
  provisional analytical report, up to the first buyer, with the first recipient named. Neither
  applies to seed imported from third countries.
* Art. 4a(1): small quantities for scientific purposes or selection work; appropriate quantities
  for test or trial purposes of varieties under application for entry in the catalogue; for GM
  material, only if all appropriate measures against adverse effects were taken.
* Art. 5a: Member States may restrict certification of Lupinus spp., Pisum sativum, Vicia spp.
  and Medicago sativa to certified seed of the first generation.
* Art. 8(1), 9(1), 10(1): basic seed always, certified and commercial seed except in small EC
  packages, carry an official label. Art. 10(1)(a): white for basic seed, blue for certified seed
  of the first generation after basic seed, red for later generations, brown for commercial
  seed; Art. 10(1)(b): the official document is of the same colour. Art. 13(2): green label for
  mixtures. Art. 17(2): label of the corresponding category, commercial seed label for
  varieties in no catalogue. Annex V(B): grey label for seed not finally certified.
  Annex IV(A)(II): at least 110 mm x 67 mm.
* Art. 10a(1)(b): officially assigned serial number on small EC packages; Art. 13(2): not for
  small EC A packages of mixtures (Annex IV(B)(c)(3) to (7)).
* Art. 9(2): resealing stated on the label. Art. 10(1)(a): germination not met under Art. 4(a)
  stated. Art. 11a: GM varieties indicated. Art. 12: chemical treatment noted. Art. 17(2):
  category satisfying less stringent requirements. Annex IV(A)(I)(a)(10): number of generations
  for certified seed of the second and later generations; (a)(11): "Not intended for the
  production of fodder plants" for grass varieties not tested for value for cultivation and use;
  (b)(2): "Commercial seed (not certified as to variety)".
* Art. 13(1): mixtures not intended for use as fodder plants, intended for use as fodder plants
  (only species listed in Directives 66/401, 66/402, 69/208 or 70/458, without the varieties of
  Art. 4(2)(a) of Directive 70/457), or for the preservation of the natural environment (Art.
  22a(b)); in the first two cases components complied before mixing. Art. 13a: experiments of at
  most seven years.
* Art. 17(1): temporary supply difficulties decision.
* Art. 19(2): seven particulars for marketed quantities above two kilograms of seed imported from
  third countries.
* Annex II(I)(1) and (II)(1): minimum varietal purity 98 % (swede and fodder kale), 99 % and
  98 % (field pea and field bean, first and second generation); 99.7 % for basic seed of field
  pea, swede, fodder kale and field bean.
* Annex II(I)(2)(A): all columns 2 to 15 for every modelled species (2 germination, 3 hard
  seed, 4 analytical purity, 5 total and 6 single species of other plant species, 7 Elymus
  repens, 8 Alopecurus myosuroides, 9 Melilotus spp., 10 Raphanus raphanistrum, 11 Sinapis
  arvensis, all by weight; 12 Avena fatua and A. sterilis, 13 Cuscuta spp., 14 Rumex spp., by
  number; 15 lupins); notes (a) to (e), (k), (m), (o), (p).
  Annex II(I)(3): Clavibacter michiganensis ssp. insidiosus and Ditylenchus dipsaci 0 % for
  Medicago sativa.
* Annex II(II)(2)(A): all columns 2 to 8 for every modelled species: total of other plant
  species 0.3 % by weight; by number, 20 seeds of a single species, Rumex spp., Elymus repens,
  Alopecurus myosuroides and Melilotus spp.; notes (a), (b), (e) to (h), (j), (k).
* Annex II(III): commercial seed: columns 5 and 6 increased by 1 %; 10 % of other Poa species in
  Poa annua, 3 % in other Poa spp.; note (d) not for Lotus corniculatus; Lupinus spp. purity 97 %
  and other colour 4 % (bitter) or 2 %; 6 % tolerance in Vicia spp.; Vicia sativa and V. villosa
  purity 97 %; Lathyrus cicera purity 90 % with 5 % of similar cultivated species tolerated.

## Assumptions
* The consolidated text names both Art. 2(1)(F) and (G) "Small EC packages". Art. 10b and
  Annex IV(B) ("Small EC B package" for certified and commercial seed, "A" or "B" for mixtures)
  show that (F) defines small EC A packages and (G) small EC B packages. Art. 13(2) ("small EC
  packages shall be considered small EC packages") is read as treating A packages as B packages,
  except for the serial number (Annex IV(B)(c)(3) to (7)).
* Art. 3(1) reads "Festuca rubra L. × Festulolium"; this is read as two entries, red fescue and
  xFestulolium. Trifolium pratense is listed "as from 1 July 1971", a date long past.
* Art. 3a derogates expressly from Art. 3(1) only; it is applied to the Art. 3(2) species too,
  since those species are subject to a looser rule.
* Art. 2(1)(G) names basic seed among the contents of small EC B packages, but Arts. 9(1) and
  10(1) exempt only certified and commercial seed in small EC packages from the official label
  and seal, so basic seed always carries the official label.
* Art. 10(1)(a) "red for certified seed of subsequent generations": certified seed of species
  outside Art. 2(1)(Ca) and (Cb) is one generation after basic seed and gets a blue label;
  certified seed of the second generation gets a red label.
* Annex II(I)(2)(A): the hard seed column (3) is read with note (b) as the cap up to which hard
  seed counts as germinated, not as a separate maximum. The weight tolerances of notes (c), (d),
  (e) and of Annex II(III)(2), (3), (7), (9) ("shall not be regarded as an impurity") are applied
  to columns 5 and 6, where the notes are attached in the modelled rows; the analysis input
  `toleratedSpecies` is the weight of the seeds the applicable tolerance covers, and
  `singleSpecies` the largest weight of a single other species outside them; the excess of the
  tolerated seeds over the tolerance is also checked against column 6.
  Annex II(III)(1) "increased by 1 %" is read as one percentage point.
* Annex II(II): Section I applies to basic seed subject to Section II, so the germination, purity,
  Raphanus raphanistrum, Sinapis arvensis, Avena and Cuscuta columns of Section I apply to basic
  seed; the Section II columns replace columns 5 to 9 and 14 of Section I. Note (a) of Section
  II (80 seeds of Poa spp. disregarded) is applied to the column 3 count of Poa seeds, and note
  (b) replaces that count for Poa spp. by the limit of one seed of another Poa species in 500;
  seeds of Poa spp. are counted together for column 3. An empty cell, or a dash, sets no limit. For the modelled species the weight tolerances (c), (d), (e) are either absent or
  disapplied by notes (f), (g), (h), and the one-seed Cuscuta tolerance (k) or (m) is disapplied
  by note (j) where it is attached. Pre-basic seed is tested against the basic seed standards
  (Art. 14a(a)).
* Art. 4, second subparagraph ("These provisions shall not apply to seed imported from third
  countries") follows point (b) but is read as covering both derogations, (a) and (b).
* Notes (p) and Section II (k) limit bitter seeds; the first sentence of Annex II(I)(2) speaks of
  bitter seed in sweet varieties, so the limit is not applied to bitter lupins.
* The requirement that the variety be in a catalogue (other than for commercial seed, which is
  not certified as to variety) is an input; it follows from Art. 17(1) and the common catalogue
  Directive 2002/53/EC.

## Source of the Annex II tables
The flat text of CELLAR drops the empty cells of the Annex II tables, so every cell of the tables
of Section I(2)(A) and Section II(2)(A) was read in the XHTML of the consolidated version
01966L0401-20220901 on CELLAR, empty cells included; every cell of the modelled rows could be
read.

CJEU: CELLAR links no judgment to this Directive; none is cited.

Not modelled: the species outside the representative subset, Annex I (crop standards), Annex
II(I)(2)(B) notes (f) to (i), (l), (n) and Annex II(II)(2)(B) notes (c), (d), (i) (none changes a
limit of the modelled rows except (f) and (i), attached to unmodelled species), the varietal purity
of Poa pratensis, Trifolium subterraneum and Medicago spp., Annex III (lot and sample weights),
Annex IV particulars other than the statements listed, Annex V(A), (C), the licensing of
inspectors, laboratories and samplers beyond the 5 % shares (Arts. 2(3), 7), confidentiality
(Art. 6), stricter national requirements (Art. 5), sealing systems (Art. 9), bulk sales
(Art. 10d), supplier labels and Avena fatua certificates (Arts. 11, 14(1a)), Arts. 14(1), 15 and
16 (third countries and equivalence), post-control trials (Art. 20), committee and specific
conditions (Arts. 21 to 22a), spent derogations and transposition (Arts. 2(2), 3(1a), 16(2) to
(4), 23) and Art. 23a.
-/

namespace EuLaw.Agriculture.FodderSeed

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

/-! ## Species (Art. 2(1)(A)) -/

/-- Art. 2(1)(A): a representative subset of the fodder plant species (grasses, legumes and
    other species). -/
inductive Species where
  /-- Agrostis capillaris L., brown top. -/
  | agrostisCapillaris
  /-- Dactylis glomerata L., cocksfoot. -/
  | dactylisGlomerata
  /-- Festuca arundinacea Schreber, tall fescue. -/
  | festucaArundinacea
  /-- Festuca pratensis Huds., meadow fescue. -/
  | festucaPratensis
  /-- Festuca rubra L., red fescue. -/
  | festucaRubra
  /-- xFestulolium Asch. & Graebn. -/
  | festulolium
  /-- Lolium multiflorum Lam., Italian ryegrass. -/
  | loliumMultiflorum
  /-- Lolium perenne L., perennial ryegrass. -/
  | loliumPerenne
  /-- Lolium x hybridum Hausskn, hybrid ryegrass. -/
  | loliumHybridum
  /-- Phleum pratense L., timothy. -/
  | phleumPratense
  /-- Poa annua L., annual meadowgrass. -/
  | poaAnnua
  /-- Poa pratensis L., smooth-stalk meadowgrass. -/
  | poaPratensis
  /-- Galega orientalis Lam., fodder galega. -/
  | galegaOrientalis
  /-- Lathyrus cicera L., chickling vetch. -/
  | lathyrusCicera
  /-- Lotus corniculatus L., birdsfoot trefoil. -/
  | lotusCorniculatus
  /-- Lupinus albus L., white lupin. -/
  | lupinusAlbus
  /-- Lupinus angustifolius L., narrow-leaved lupin. -/
  | lupinusAngustifolius
  /-- Lupinus luteus L., yellow lupin. -/
  | lupinusLuteus
  /-- Medicago lupulina L., trefoil. -/
  | medicagoLupulina
  /-- Medicago sativa L., lucerne. -/
  | medicagoSativa
  /-- Medicago x varia T. Martyn, sand lucerne. -/
  | medicagoVaria
  /-- Onobrychis viciifolia Scop., sainfoin. -/
  | onobrychisViciifolia
  /-- Pisum sativum L. (partim), field pea. -/
  | pisumSativum
  /-- Trifolium pratense L., red clover. -/
  | trifoliumPratense
  /-- Trifolium repens L., white clover. -/
  | trifoliumRepens
  /-- Trifolium subterraneum L., subterranean clover. -/
  | trifoliumSubterraneum
  /-- Vicia faba L., field bean. -/
  | viciaFaba
  /-- Vicia sativa L., common vetch. -/
  | viciaSativa
  /-- Vicia villosa Roth, hairy vetch. -/
  | viciaVillosa
  /-- Brassica napus L. var. napobrassica, swede. -/
  | brassicaNapobrassica
  /-- Brassica oleracea L. convar. acephala, fodder kale. -/
  | brassicaAcephala
  /-- Plantago lanceolata L., ribwort plantain. -/
  | plantagoLanceolata
  /-- Raphanus sativus L. var. oleiformis Pers., fodder radish. -/
  | raphanusOleiformis
  deriving DecidableEq, Repr

/-- Art. 2(1)(A): the modelled species, each once. -/
def allSpecies : List Species :=
  [.agrostisCapillaris, .dactylisGlomerata, .festucaArundinacea, .festucaPratensis, .festucaRubra,
   .festulolium, .loliumMultiflorum, .loliumPerenne, .loliumHybridum, .phleumPratense, .poaAnnua,
   .poaPratensis, .galegaOrientalis, .lathyrusCicera, .lotusCorniculatus, .lupinusAlbus,
   .lupinusAngustifolius, .lupinusLuteus, .medicagoLupulina, .medicagoSativa, .medicagoVaria,
   .onobrychisViciifolia, .pisumSativum, .trifoliumPratense, .trifoliumRepens,
   .trifoliumSubterraneum, .viciaFaba, .viciaSativa, .viciaVillosa, .brassicaNapobrassica,
   .brassicaAcephala, .plantagoLanceolata, .raphanusOleiformis]

/-- Art. 2(1)(A): `allSpecies` lists every modelled species. -/
theorem mem_allSpecies (s : Species) : s ∈ allSpecies := by
  cases s <;> decide

/-- Art. 2(1)(A)(a) to (c): grasses, legumes, other species. -/
inductive Family where
  /-- Art. 2(1)(A)(a): Poaceae (Gramineae). -/
  | grass
  /-- Art. 2(1)(A)(b): Fabaceae (Leguminosae). -/
  | legume
  /-- Art. 2(1)(A)(c): other species. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(A): the family of a species. -/
def Species.family : Species → Family
  | .agrostisCapillaris | .dactylisGlomerata | .festucaArundinacea | .festucaPratensis
  | .festucaRubra | .festulolium | .loliumMultiflorum | .loliumPerenne | .loliumHybridum
  | .phleumPratense | .poaAnnua | .poaPratensis => .grass
  | .brassicaNapobrassica | .brassicaAcephala | .plantagoLanceolata | .raphanusOleiformis => .other
  | _ => .legume

/-- Art. 2(1)(A)(b): Lupinus spp. -/
def Species.isLupinus : Species → Bool
  | .lupinusAlbus | .lupinusAngustifolius | .lupinusLuteus => true
  | _ => false

/-- Art. 2(1)(A)(b): Vicia spp. -/
def Species.isVicia : Species → Bool
  | .viciaFaba | .viciaSativa | .viciaVillosa => true
  | _ => false

/-- Art. 2(1)(C), (Ca), (Cb) and Art. 5a: Lupinus spp., Pisum sativum, Vicia spp. and Medicago
    sativa have two generations of certified seed. -/
def Species.generational (s : Species) : Bool :=
  s.isLupinus || s.isVicia || s == .pisumSativum || s == .medicagoSativa

/-- Art. 3(1): species whose seed may be marketed only as certified basic or certified seed
    (Festuca rubra and xFestulolium read as two entries; Trifolium pratense from 1 July 1971). -/
def Species.art3Listed : Species → Bool
  | .brassicaNapobrassica | .brassicaAcephala | .dactylisGlomerata | .festucaArundinacea
  | .festucaPratensis | .festucaRubra | .festulolium | .galegaOrientalis | .loliumMultiflorum
  | .loliumPerenne | .loliumHybridum | .phleumPratense | .medicagoSativa | .medicagoVaria
  | .pisumSativum | .raphanusOleiformis | .trifoliumRepens | .trifoliumPratense => true
  | _ => false

/-- Art. 2(1)(Ca): Medicago x varia is not Medicago sativa and has a single certified
    generation. -/
theorem varia_not_generational : Species.medicagoVaria.generational = false := by decide

/-- Arts. 3(1) and 2(1)(Ca): every generational species except Lupinus and Vicia is in the
    Art. 3(1) list; lupins and vetches may be commercial seed. -/
theorem generational_listed_or_lupin_vicia (s : Species) (h : s.generational = true) :
    s.art3Listed = true ∨ s.isLupinus = true ∨ s.isVicia = true := by
  cases s <;> simp_all [Species.generational, Species.art3Listed, Species.isLupinus,
    Species.isVicia]

/-! ## Categories (Art. 2(1)(B) to (D), Arts. 3a, 5a, 14a) -/

/-- Art. 2(1)(B) to (D), Art. 3a and Art. 14a: categories of fodder plant seed. -/
inductive Category where
  /-- Art. 3a, first indent, and Art. 14a: bred seed of generations prior to basic seed. -/
  | preBasic
  /-- Art. 2(1)(B): basic seed. -/
  | basic
  /-- Art. 2(1)(C): certified seed (species other than those of Art. 2(1)(Ca)). -/
  | certified
  /-- Art. 2(1)(Ca): certified seed, first generation. -/
  | certified1
  /-- Art. 2(1)(Cb): certified seed, second generation. -/
  | certified2
  /-- Art. 2(1)(D): commercial seed. -/
  | commercial
  deriving DecidableEq, Repr

/-- Art. 2(1)(C), (Ca), (Cb): the category is certified seed of some generation. -/
def Category.isCertified : Category → Bool
  | .certified | .certified1 | .certified2 => true
  | _ => false

/-- Art. 2(1)(B) to (D) and Art. 5a: the category exists for the species; `restrict5a` is a
    Member State's choice under Art. 5a to certify only the first generation. -/
def available (s : Species) (restrict5a : Bool) : Category → Bool
  | .preBasic => true
  | .basic => true
  | .certified => !s.generational
  | .certified1 => s.generational
  | .certified2 => s.generational && !restrict5a
  | .commercial => true

/-- Art. 2(1)(C) and (Ca): a species has either single certified seed or a first generation. -/
theorem certified_xor_first (s : Species) (r : Bool) :
    available s r .certified = !available s r .certified1 := by
  simp [available]

/-- Art. 5a: the restriction removes only the second generation. -/
theorem art5a_keeps_others (s : Species) (c : Category) (hc : c ≠ .certified2) :
    available s true c = available s false c := by
  cases c <;> simp_all [available]

/-- Art. 5a: under the restriction no species has a second generation. -/
theorem art5a_no_second (s : Species) : available s true .certified2 = false := by
  simp [available]

/-- Art. 2(1)(Ca), (Cb): what the seed is intended for. -/
inductive Use where
  /-- Art. 2(1)(B)(1)(b), (2)(b): production of certified seed. -/
  | certifiedSeedProduction
  /-- Art. 2(1)(Ca)(b): production of certified seed of the second generation. -/
  | secondGenerationProduction
  /-- Other production of seed of fodder plants. -/
  | otherSeedProduction
  /-- Art. 2(1)(C)(b), (Ca)(b), (Cb)(b): purposes other than seed production. -/
  | notForSeed
  deriving DecidableEq, Repr

/-- Art. 2(1)(C)(a), (Ca)(a), (Cb)(a): the seed the lot was produced from. -/
inductive Parent where
  /-- Seed of a generation prior to basic seed. -/
  | preBasic
  /-- Basic seed. -/
  | basic
  /-- Certified seed of the first generation. -/
  | certified1
  /-- Any other seed. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(B) to (D): facts on which a category depends. -/
structure SeedFacts where
  /-- Art. 2(1)(B)(1)(a): produced under the breeder's responsibility for maintenance. -/
  breederMaintenance : Bool
  /-- Art. 2(1)(B)(2)(a): local variety produced under official control in a demarcated region
      of origin from officially accepted material. -/
  localVarietyControl : Bool
  /-- Art. 2(1)(C)(a), (Ca)(a), (Cb)(a): parent seed. -/
  parent : Parent
  /-- Art. 2(1)(C)(a): the breeder requested the use of seed of an earlier generation. -/
  breederRequest : Bool
  /-- Art. 2(1)(C)(a): that earlier generation was found by official examination to satisfy
      Annexes I and II for basic seed. -/
  parentExamined : Bool
  /-- Art. 2(1)(B)(1)(b), (C)(b), (Ca)(b), (Cb)(b): intended use. -/
  use : Use
  /-- Art. 2(1)(D)(a): identifiable as belonging to the species. -/
  identifiable : Bool
  /-- Art. 2(1)(B)(1)(c), (C)(c), (D)(b): meets Annexes I and II (Annex II only for commercial
      seed) for the category, subject to Art. 4. -/
  meetsAnnexes : Bool
  /-- Art. 2(1)(B)(1)(d), (C)(d), (D)(c): found so by official examination or by examination
      under official supervision. -/
  examined : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(C)(a), (Ca)(a): produced directly from basic seed or, at the breeder's request,
    from officially examined seed of an earlier generation. -/
def SeedFacts.fromBasicOrEarlier (f : SeedFacts) : Bool :=
  f.parent == .basic || (f.parent == .preBasic && f.breederRequest && f.parentExamined)

/-- Art. 2(1)(B) to (D), Art. 14a(a): the seed qualifies for the category. -/
def qualifies (s : Species) (f : SeedFacts) : Category → Bool
  | .preBasic => f.breederMaintenance && f.examined
  | .basic => (f.breederMaintenance || f.localVarietyControl) &&
      f.use == .certifiedSeedProduction && f.meetsAnnexes && f.examined
  | .certified => !s.generational && f.fromBasicOrEarlier && f.use == .notForSeed &&
      f.meetsAnnexes && f.examined
  | .certified1 => s.generational && f.fromBasicOrEarlier &&
      (f.use == .secondGenerationProduction || f.use == .notForSeed) && f.meetsAnnexes && f.examined
  | .certified2 => s.generational && (f.fromBasicOrEarlier || f.parent == .certified1) &&
      f.use == .notForSeed && f.meetsAnnexes && f.examined
  | .commercial => f.identifiable && f.meetsAnnexes && f.examined

/-- Art. 2(1)(C)(b): certified seed of a single-generation species is never intended for seed
    production. -/
theorem certified_not_for_seed (s : Species) (f : SeedFacts) (h : qualifies s f .certified = true) :
    f.use = .notForSeed := by
  cases hu : f.use <;> simp_all [qualifies]

/-- Art. 2(1)(Cb)(a): second-generation seed may come from first-generation seed; first
    generation seed may not. -/
theorem second_from_first (s : Species) (f : SeedFacts) (hp : f.parent = .certified1) :
    qualifies s f .certified1 = false := by
  simp [qualifies, SeedFacts.fromBasicOrEarlier, hp]

/-! ## Marketing permission (Arts. 3, 3a, 4a, 14a and 17) -/

/-- Arts. 3 to 4a, 14a and 17: a proposed marketing of fodder plant seed. -/
structure MarketingCase where
  /-- Arts. 1, 1a and 18: the supply. -/
  supply : Supply
  /-- Art. 2(1)(A): the species. -/
  species : Species
  /-- Art. 3(1), (2) and Art. 14a(a): the category in which the seed was officially certified,
      examined or inspected, if any. -/
  category : Option Category
  /-- Art. 5a: the Member State restricts certification to the first generation. -/
  restrict5a : Bool
  /-- Art. 3(1), (2): the seed satisfies Annex II (see `meetsAnnexII`). -/
  satisfiesAnnexII : Bool
  /-- Art. 14a(b) and (c): pre-basic seed packed and labelled as required. -/
  preBasicPackedLabelled : Bool
  /-- Art. 3a, second indent: seed as grown, marketed for processing. -/
  asGrownForProcessing : Bool
  /-- Art. 3a, second indent: the identity of the seed is ensured. -/
  identityEnsured : Bool
  /-- Art. 17(1) and Directive 2002/53/EC: the variety is in the common catalogue or a national
      catalogue. -/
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
  /-- Art. 3(1) or (2): officially certified basic or certified seed. -/
  | art3Certified
  /-- Art. 3(2): commercial seed of a species outside Art. 3(1). -/
  | art3Commercial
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
  /-- Art. 3(1), (2): neither certified nor commercial seed. -/
  | notCertified
  /-- Art. 2(1)(C) to (Cb), Art. 5a: the category does not exist for the species. -/
  | categoryNotAvailable
  /-- Art. 3(1): commercial seed of a listed species. -/
  | commercialNotAllowed
  /-- Art. 17(1): variety in no catalogue. -/
  | varietyNotListed
  /-- Art. 3(1), (2): Annex II not satisfied. -/
  | annexII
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

/-- Arts. 2(1)(C) to (D), 3, 3a, 5a and 14a: the verdict for seed certified, examined or
    inspected in category `k`. -/
def categoryVerdict (c : MarketingCase) (k : Category) : Verdict :=
  if !available c.species c.restrict5a k then .prohibited .categoryNotAvailable
  else if k == .commercial && c.species.art3Listed then .prohibited .commercialNotAllowed
  else if k != .commercial && !c.varietyListed then .prohibited .varietyNotListed
  else if !c.satisfiesAnnexII then .prohibited .annexII
  else if k == .preBasic then
    if c.preBasicPackedLabelled then .permitted .art3aPreBasic
    else .prohibited .preBasicConditions
  else if k == .commercial then .permitted .art3Commercial
  else .permitted .art3Certified

/-- Arts. 1, 1a, 3, 3a, 4a, 5a, 14a, 17 and 18: may the seed be placed on the market? -/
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
    | some k => categoryVerdict c k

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

/-- Art. 3: absent a derogation, certified seed is judged on its category. -/
theorem verdict_category (c : MarketingCase) (k : Category) (hs : inScope c.supply = true)
    (h17 : c.art17Decision = false) (ha : c.art4aScientific = false) (ht : c.art4aTrial = false)
    (hp : c.asGrownForProcessing = false) (hk : c.category = some k) :
    verdict c = categoryVerdict c k := by
  simp [verdict, hs, h17, ha, ht, hp, hk]

/-- Art. 3(1): commercial seed of a listed species may not be marketed. -/
theorem art3_1_no_commercial (c : MarketingCase) (hl : c.species.art3Listed = true) :
    categoryVerdict c .commercial = .prohibited .commercialNotAllowed := by
  simp [categoryVerdict, hl, available]

/-- Art. 3(1), (2): seed failing Annex II may not be marketed in an available category. -/
theorem annexII_required (c : MarketingCase) (k : Category)
    (hav : available c.species c.restrict5a k = true)
    (hc : (k == .commercial && c.species.art3Listed) = false)
    (hv : (k != .commercial && !c.varietyListed) = false) (hA : c.satisfiesAnnexII = false) :
    categoryVerdict c k = .prohibited .annexII := by
  simp only [categoryVerdict, hav, hc, hv, hA]
  rfl

/-- Arts. 2(1)(C) to (D), 3 and 14a: every marketing permitted on a category is of seed meeting
    Annex II in a category available for the species. -/
theorem categoryVerdict_permitted (c : MarketingCase) (k : Category) (g : Ground)
    (h : categoryVerdict c k = .permitted g) :
    available c.species c.restrict5a k = true ∧ c.satisfiesAnnexII = true := by
  unfold categoryVerdict at h
  cases hav : available c.species c.restrict5a k <;> cases hA : c.satisfiesAnnexII <;>
    simp only [hav, hA, Bool.not_false, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at h <;>
    (try (repeat' split at h) <;> (try cases h)) <;> simp

/-- Art. 3a, second indent: seed as grown for processing needs no certification. -/
theorem processing_without_certification (c : MarketingCase) (hs : inScope c.supply = true)
    (h17 : c.art17Decision = false) (ha : c.art4aScientific = false) (ht : c.art4aTrial = false)
    (hp : c.asGrownForProcessing = true) (hi : c.identityEnsured = true) :
    verdict c = .permitted .art3aProcessing := by
  simp [verdict, hs, h17, ha, ht, hp, hi]

/-! ## Annex II: germination, analytical purity, other seeds -/

/-- Annex II(I)(2)(A): a row of the table for certified seed, in basis points; the columns
    whose figures are fixed in the flat text (see the Doubts section). -/
structure Row where
  /-- Column 2: minimum germination (% of pure seed). -/
  minGermination : Nat
  /-- Column 3: maximum content of hard seed (% of pure seed), read with note (b). -/
  maxHardSeed : Option Nat
  /-- Column 4: minimum analytical purity (% by weight). -/
  minPurity : Nat
  /-- Column 5: maximum content of seeds of other plant species, total (% by weight). -/
  maxOtherSpecies : Nat
  /-- Column 12: Avena fatua and Avena sterilis, by number (0 in every modelled row). -/
  maxAvena : Nat
  /-- Column 13: Cuscuta spp., by number (0 in every modelled row). -/
  maxCuscuta : Nat
  /-- Column 13, notes (k) or (m): one seed tolerated if a second sample is free of it. -/
  cuscutaTolerance : Bool
  /-- Column 14: Rumex spp. other than R. acetosella and R. maritimus, by number. -/
  maxRumex : Option Nat
  /-- Note (a): fresh and healthy seeds not germinating after pre-treatment count as
      germinated. -/
  noteA : Bool
  /-- Note (b): hard seed counts as germinated up to the column 3 maximum. -/
  noteB : Bool
  deriving DecidableEq, Repr

/-- Annex II(I)(2)(A): the row of each modelled species, transcribed from the table. -/
def row : Species → Row
  | .agrostisCapillaris => ⟨7500, none, 9000, 200, 0, 0, true, some 2, true, false⟩
  | .dactylisGlomerata => ⟨8000, none, 9000, 150, 0, 0, true, some 5, true, false⟩
  | .festucaArundinacea => ⟨8000, none, 9500, 150, 0, 0, true, some 5, true, false⟩
  | .festucaPratensis => ⟨8000, none, 9500, 150, 0, 0, true, some 5, true, false⟩
  | .festucaRubra => ⟨7500, none, 9000, 150, 0, 0, true, some 5, true, false⟩
  | .festulolium => ⟨7500, none, 9600, 150, 0, 0, true, some 5, true, false⟩
  | .loliumMultiflorum => ⟨7500, none, 9600, 150, 0, 0, true, some 5, true, false⟩
  | .loliumPerenne => ⟨8000, none, 9600, 150, 0, 0, true, some 5, true, false⟩
  | .loliumHybridum => ⟨7500, none, 9600, 150, 0, 0, true, some 5, true, false⟩
  | .phleumPratense => ⟨8000, none, 9600, 150, 0, 0, true, some 5, true, false⟩
  | .poaAnnua => ⟨7500, none, 8500, 200, 0, 0, true, some 5, true, false⟩
  | .poaPratensis => ⟨7500, none, 8500, 200, 0, 0, true, some 2, true, false⟩
  | .galegaOrientalis => ⟨6000, some 4000, 9700, 200, 0, 0, true, some 10, true, true⟩
  | .lathyrusCicera => ⟨8000, none, 9500, 100, 0, 0, true, some 20, false, false⟩
  | .lotusCorniculatus => ⟨7500, some 4000, 9500, 180, 0, 0, true, some 10, true, true⟩
  | .lupinusAlbus => ⟨8000, some 2000, 9800, 50, 0, 0, false, some 5, true, true⟩
  | .lupinusAngustifolius => ⟨7500, some 2000, 9800, 50, 0, 0, false, some 5, true, true⟩
  | .lupinusLuteus => ⟨8000, some 2000, 9800, 50, 0, 0, false, some 5, true, true⟩
  | .medicagoLupulina => ⟨8000, some 2000, 9700, 150, 0, 0, true, some 10, true, true⟩
  | .medicagoSativa => ⟨8000, some 4000, 9700, 150, 0, 0, true, some 10, true, true⟩
  | .medicagoVaria => ⟨8000, some 4000, 9700, 150, 0, 0, true, some 10, true, true⟩
  | .onobrychisViciifolia => ⟨7500, some 2000, 9500, 250, 0, 0, false, some 5, true, true⟩
  | .pisumSativum => ⟨8000, none, 9800, 50, 0, 0, false, some 5, true, false⟩
  | .trifoliumPratense => ⟨8000, some 2000, 9700, 150, 0, 0, true, some 10, true, true⟩
  | .trifoliumRepens => ⟨8000, some 4000, 9700, 150, 0, 0, true, some 10, true, true⟩
  | .trifoliumSubterraneum => ⟨8000, some 4000, 9700, 50, 0, 0, true, some 10, false, true⟩
  | .viciaFaba => ⟨8000, some 500, 9800, 50, 0, 0, false, some 5, true, true⟩
  | .viciaSativa => ⟨8500, some 2000, 9800, 100, 0, 0, false, some 5, true, true⟩
  | .viciaVillosa => ⟨8500, some 2000, 9800, 100, 0, 0, false, some 5, true, true⟩
  | .brassicaNapobrassica => ⟨8000, none, 9800, 100, 0, 0, true, some 5, true, false⟩
  | .brassicaAcephala => ⟨7500, none, 9800, 100, 0, 0, true, some 10, true, false⟩
  | .plantagoLanceolata => ⟨7500, none, 8500, 150, 0, 0, true, some 10, false, false⟩
  | .raphanusOleiformis => ⟨8000, none, 9700, 100, 0, 0, false, some 5, true, false⟩

/-- Annex II(I)(2)(A) columns 6 to 11: maxima by weight in basis points; `none` where the cell
    is empty (no limit). -/
structure WeedRow where
  /-- Column 6: a single other species (notes (c), (d), (e) where attached). -/
  single : Option Nat
  /-- Column 7: Elymus repens. -/
  elymus : Option Nat
  /-- Column 8: Alopecurus myosuroides. -/
  alopecurus : Option Nat
  /-- Column 9: Melilotus spp. -/
  melilotus : Option Nat
  /-- Column 10: Raphanus raphanistrum. -/
  raphanus : Option Nat
  /-- Column 11: Sinapis arvensis. -/
  sinapis : Option Nat
  deriving DecidableEq, Repr

/-- Annex II(I)(2)(A) columns 6 to 11 of each modelled species, read cell by cell in the XHTML
    table. -/
def weedRow : Species → WeedRow
  | .agrostisCapillaris => ⟨some 100, some 30, some 30, none, none, none⟩
  | .dactylisGlomerata => ⟨some 100, some 30, some 30, none, none, none⟩
  | .festucaArundinacea => ⟨some 100, some 50, some 30, none, none, none⟩
  | .festucaPratensis => ⟨some 100, some 50, some 30, none, none, none⟩
  | .festucaRubra => ⟨some 100, some 50, some 30, none, none, none⟩
  | .festulolium => ⟨some 100, some 50, some 30, none, none, none⟩
  | .loliumMultiflorum => ⟨some 100, some 50, some 30, none, none, none⟩
  | .loliumPerenne => ⟨some 100, some 50, some 30, none, none, none⟩
  | .loliumHybridum => ⟨some 100, some 50, some 30, none, none, none⟩
  | .phleumPratense => ⟨some 100, some 30, some 30, none, none, none⟩
  | .poaAnnua => ⟨some 100, some 30, some 30, none, none, none⟩
  | .poaPratensis => ⟨some 100, some 30, some 30, none, none, none⟩
  | .galegaOrientalis => ⟨some 150, none, none, some 30, none, none⟩
  | .lathyrusCicera => ⟨some 50, none, none, some 30, none, none⟩
  | .lotusCorniculatus => ⟨some 100, none, none, some 30, none, none⟩
  | .lupinusAlbus => ⟨some 30, none, none, some 30, none, none⟩
  | .lupinusAngustifolius => ⟨some 30, none, none, some 30, none, none⟩
  | .lupinusLuteus => ⟨some 30, none, none, some 30, none, none⟩
  | .medicagoLupulina => ⟨some 100, none, none, some 30, none, none⟩
  | .medicagoSativa => ⟨some 100, none, none, some 30, none, none⟩
  | .medicagoVaria => ⟨some 100, none, none, some 30, none, none⟩
  | .onobrychisViciifolia => ⟨some 100, none, none, some 30, none, none⟩
  | .pisumSativum => ⟨some 30, none, none, some 30, none, none⟩
  | .trifoliumPratense => ⟨some 100, none, none, some 30, none, none⟩
  | .trifoliumRepens => ⟨some 100, none, none, some 30, none, none⟩
  | .trifoliumSubterraneum => ⟨none, none, none, none, none, none⟩
  | .viciaFaba => ⟨some 30, none, none, some 30, none, none⟩
  | .viciaSativa => ⟨some 50, none, none, some 30, none, none⟩
  | .viciaVillosa => ⟨some 50, none, none, some 30, none, none⟩
  | .brassicaNapobrassica => ⟨some 50, none, none, none, some 30, some 30⟩
  | .brassicaAcephala => ⟨some 50, none, none, none, some 30, some 30⟩
  | .plantagoLanceolata => ⟨none, none, none, none, none, none⟩
  | .raphanusOleiformis => ⟨some 50, none, none, none, some 30, some 30⟩

/-- Annex II(II)(2)(B) notes (a) and (b): the special rule for seeds of Poa spp. in column 3. -/
inductive PoaNote where
  /-- No note: seeds of Poa spp. count like any other species. -/
  | none
  /-- Note (a): a maximum total of 80 seeds of Poa spp. is not regarded as an impurity. -/
  | a80
  /-- Note (b): column 3 does not apply to Poa spp.; at most one seed of another Poa species in
      a sample of 500 seeds. -/
  | poa
  deriving DecidableEq, Repr

/-- Annex II(II)(2)(A): a row of the basic seed table (numbers of seeds in the Annex III
    column 4 sample; `none` for an empty cell or a dash). Column 2 (0.3 %) is in
    `maxOtherSpecies`. -/
structure BasicRow where
  /-- Column 3: a single species (20 in every modelled row). -/
  single : Nat
  /-- Notes (a), (b) on column 3. -/
  poaNote : PoaNote
  /-- Column 4: Rumex spp. other than R. acetosella and R. maritimus. -/
  rumex : Option Nat
  /-- Column 5: Elymus repens. -/
  elymus : Option Nat
  /-- Column 6: Alopecurus myosuroides. -/
  alopecurus : Option Nat
  /-- Column 7: Melilotus spp. -/
  melilotus : Option Nat
  /-- Note (e) on column 7: one seed tolerated if a second sample of twice the weight is free. -/
  melilotusTolerance : Bool
  deriving DecidableEq, Repr

/-- Annex II(II)(2)(A): the basic seed row of each modelled species, read cell by cell in the
    XHTML table. -/
def basicRow : Species → BasicRow
  | .agrostisCapillaris => ⟨20, .none, some 1, some 1, some 1, none, false⟩
  | .dactylisGlomerata => ⟨20, .a80, some 2, some 5, some 5, none, false⟩
  | .festucaArundinacea => ⟨20, .a80, some 2, some 5, some 5, none, false⟩
  | .festucaPratensis => ⟨20, .a80, some 2, some 5, some 5, none, false⟩
  | .festucaRubra => ⟨20, .a80, some 2, some 5, some 5, none, false⟩
  | .festulolium => ⟨20, .a80, some 2, some 5, some 5, none, false⟩
  | .loliumMultiflorum => ⟨20, .a80, some 2, some 5, some 5, none, false⟩
  | .loliumPerenne => ⟨20, .a80, some 2, some 5, some 5, none, false⟩
  | .loliumHybridum => ⟨20, .a80, some 2, some 5, some 5, none, false⟩
  | .phleumPratense => ⟨20, .none, some 2, some 1, some 1, none, false⟩
  | .poaAnnua => ⟨20, .poa, some 1, some 1, some 1, none, false⟩
  | .poaPratensis => ⟨20, .poa, some 1, some 1, some 1, none, false⟩
  | .galegaOrientalis => ⟨20, .none, some 2, none, none, some 0, true⟩
  | .lathyrusCicera => ⟨20, .none, some 5, none, none, some 0, false⟩
  | .lotusCorniculatus => ⟨20, .none, some 3, none, none, some 0, true⟩
  | .lupinusAlbus => ⟨20, .none, some 2, none, none, some 0, false⟩
  | .lupinusAngustifolius => ⟨20, .none, some 2, none, none, some 0, false⟩
  | .lupinusLuteus => ⟨20, .none, some 2, none, none, some 0, false⟩
  | .medicagoLupulina => ⟨20, .none, some 5, none, none, some 0, true⟩
  | .medicagoSativa => ⟨20, .none, some 3, none, none, some 0, true⟩
  | .medicagoVaria => ⟨20, .none, some 3, none, none, some 0, true⟩
  | .onobrychisViciifolia => ⟨20, .none, some 2, none, none, some 0, false⟩
  | .pisumSativum => ⟨20, .none, some 2, none, none, some 0, false⟩
  | .trifoliumPratense => ⟨20, .none, some 5, none, none, some 0, true⟩
  | .trifoliumRepens => ⟨20, .none, some 5, none, none, some 0, true⟩
  | .trifoliumSubterraneum => ⟨20, .none, some 5, none, none, none, false⟩
  | .viciaFaba => ⟨20, .none, some 2, none, none, some 0, false⟩
  | .viciaSativa => ⟨20, .none, some 2, none, none, some 0, false⟩
  | .viciaVillosa => ⟨20, .none, some 2, none, none, some 0, false⟩
  | .brassicaNapobrassica => ⟨20, .none, some 2, none, none, none, false⟩
  | .brassicaAcephala => ⟨20, .none, some 3, none, none, none, false⟩
  | .plantagoLanceolata => ⟨20, .none, some 3, none, none, none, false⟩
  | .raphanusOleiformis => ⟨20, .none, some 2, none, none, none, false⟩

/-- Annex II(I), (II), (III): the set of standards a category is tested against. Pre-basic seed
    is tested as basic seed (Art. 14a(a)). -/
inductive Standard where
  /-- Annex II(II): basic seed. -/
  | basic
  /-- Annex II(I): certified seed. -/
  | certified
  /-- Annex II(III): commercial seed. -/
  | commercial
  deriving DecidableEq, Repr

/-- Annex II and Art. 14a(a): the standard for a category. -/
def Category.standard : Category → Standard
  | .preBasic | .basic => .basic
  | .certified | .certified1 | .certified2 => .certified
  | .commercial => .commercial

/-- Annex II(I)(2)(A) and II(III)(6)(a), (8), (9): minimum analytical purity. -/
def minPurity (s : Species) : Standard → Nat
  | .commercial =>
    if s.isLupinus then 9700
    else if s == .viciaSativa || s == .viciaVillosa then 9700
    else if s == .lathyrusCicera then 9000
    else (row s).minPurity
  | _ => (row s).minPurity

/-- Annex II(I)(2)(A) column 5, II(II)(2)(A) column 2 (0.3 %) and II(III)(1) (plus 1 %): the
    maximum total of seeds of other plant species by weight. -/
def maxOtherSpecies (s : Species) : Standard → Nat
  | .basic => 30
  | .certified => (row s).maxOtherSpecies
  | .commercial => (row s).maxOtherSpecies + 100

/-- Annex II(I)(2)(B) notes (c), (d), (e), II(II)(2)(B) notes (f), (g), (h) and II(III)(2),
    (3), (5), (7), (9): the weight of seeds of covered species not regarded as an impurity. -/
def tolerance (s : Species) : Standard → Nat
  | .basic => 0
  | .certified =>
    if s == .poaAnnua || s == .poaPratensis then 80
    else if s == .lotusCorniculatus then 100
    else if s.isLupinus || s == .viciaSativa || s == .viciaVillosa then 50
    else 0
  | .commercial =>
    if s == .poaAnnua then 1000
    else if s == .poaPratensis then 300
    else if s.isLupinus then 50
    else if s.isVicia then 600
    else if s == .lathyrusCicera then 500
    else 0

/-- Annex II(II)(2)(B) note (j): the one-seed Cuscuta tolerance of notes (k) and (m) is not
    applicable to basic seed of these species. -/
def basicNoteJ (s : Species) : Bool :=
  s.family == .grass || s == .galegaOrientalis || s == .lotusCorniculatus ||
    s == .medicagoLupulina || s == .medicagoSativa || s == .medicagoVaria ||
    s == .trifoliumPratense || s == .trifoliumRepens || s == .trifoliumSubterraneum ||
    s == .brassicaNapobrassica || s == .brassicaAcephala

/-- Annex II(I)(2)(B) notes (k), (m) and II(II)(2)(B) note (j): the one-seed Cuscuta tolerance
    applies. -/
def cuscutaTolerance (s : Species) : Standard → Bool
  | .basic => (row s).cuscutaTolerance && !basicNoteJ s
  | _ => (row s).cuscutaTolerance

/-- Annex II(I)(1) and II(II)(1): minimum varietal purity, where the Annex sets one. -/
def minVarietalPurity (s : Species) : Category → Option Nat
  | .preBasic | .basic =>
    if s == .pisumSativum || s == .brassicaNapobrassica || s == .brassicaAcephala ||
      s == .viciaFaba then some 9970 else none
  | .certified =>
    if s == .brassicaNapobrassica || s == .brassicaAcephala then some 9800 else none
  | .certified1 => if s == .pisumSativum || s == .viciaFaba then some 9900 else none
  | .certified2 => if s == .pisumSativum || s == .viciaFaba then some 9800 else none
  | .commercial => none

/-- Annex II: the results of the analysis of a lot. Percentages in basis points; numbers of
    seeds are counts in the Annex III column 4 sample. -/
structure Analysis where
  /-- Annex II(I)(2)(A) column 2: normally germinated seeds (% of pure seed). -/
  germinated : Nat := 0
  /-- Note (a): fresh and healthy seeds not germinating after pre-treatment. -/
  freshUngerminated : Nat := 0
  /-- Note (b): hard seed (% of pure seed). -/
  hardSeed : Nat := 0
  /-- Column 4: analytical purity (% by weight). -/
  purity : Nat := 0
  /-- Column 5: seeds of other plant species (% by weight). -/
  otherSpecies : Nat := 0
  /-- Notes (c), (d), (e) and II(III): seeds of the species the applicable tolerance covers,
      included in `otherSpecies` (% by weight). -/
  toleratedSpecies : Nat := 0
  /-- Column 12: seeds of Avena fatua and Avena sterilis. -/
  avena : Nat := 0
  /-- Column 13: seeds of Cuscuta spp. -/
  cuscuta : Nat := 0
  /-- Notes (k), (m): a second sample was free of Cuscuta spp. -/
  cuscutaRetestClean : Bool := false
  /-- Column 14: seeds of Rumex spp. other than R. acetosella and R. maritimus. -/
  rumex : Nat := 0
  /-- Annex II(I)(1), II(II)(1): varietal purity. -/
  varietalPurity : Nat := 0
  /-- Note (o): the lupin is a bitter lupin. -/
  bitterLupin : Bool := false
  /-- Note (o): seeds of Lupinus spp. of another colour (% by number). -/
  otherColour : Nat := 0
  /-- Note (p): bitter seeds (% by number). -/
  bitterSeeds : Nat := 0
  /-- Annex II(I)(3): Clavibacter michiganensis ssp. insidiosus found. -/
  clavibacter : Bool := false
  /-- Annex II(I)(3): Ditylenchus dipsaci found. -/
  ditylenchus : Bool := false
  /-- Column 6: largest share of a single other species outside the tolerated seeds (% by
      weight). -/
  singleSpecies : Nat := 0
  /-- Column 7: seeds of Elymus repens (% by weight). -/
  elymus : Nat := 0
  /-- Column 8: seeds of Alopecurus myosuroides (% by weight). -/
  alopecurus : Nat := 0
  /-- Column 9: seeds of Melilotus spp. (% by weight). -/
  melilotus : Nat := 0
  /-- Column 10: seeds of Raphanus raphanistrum (% by weight). -/
  raphanus : Nat := 0
  /-- Column 11: seeds of Sinapis arvensis (% by weight). -/
  sinapis : Nat := 0
  /-- Section II column 3: largest number of seeds of a single other species other than Poa
      spp. -/
  singleCount : Nat := 0
  /-- Section II column 3 and note (a): number of seeds of Poa spp. (the species examined
      excluded). -/
  poaSeeds : Nat := 0
  /-- Section II note (b): seeds of Poa spp. other than the species examined per 500 seeds. -/
  otherPoaPer500 : Nat := 0
  /-- Section II column 5: number of seeds of Elymus repens. -/
  elymusCount : Nat := 0
  /-- Section II column 6: number of seeds of Alopecurus myosuroides. -/
  alopecurusCount : Nat := 0
  /-- Section II column 7: number of seeds of Melilotus spp. -/
  melilotusCount : Nat := 0
  /-- Section II note (e): a second sample of twice the weight was free of Melilotus spp. -/
  melilotusRetestClean : Bool := false
  deriving DecidableEq, Repr

/-- Annex II(I)(2)(A) column 2 with notes (a) and (b): the germination counted. -/
def effectiveGermination (r : Row) (a : Analysis) : Nat :=
  a.germinated + (if r.noteA then a.freshUngerminated else 0) +
    (if r.noteB then min a.hardSeed (r.maxHardSeed.getD 0) else 0)

/-- Annex II(I)(2)(A) column 2: the germination standard is met. -/
def germinationOk (s : Species) (a : Analysis) : Bool :=
  (row s).minGermination ≤ effectiveGermination (row s) a

/-- Annex II(I)(2)(A) column 4: the purity standard is met. -/
def purityOk (s : Species) (std : Standard) (purity : Nat) : Bool := minPurity s std ≤ purity

/-- Annex II column 5 (Section I) or column 2 (Section II), with the tolerances. -/
def otherSpeciesOk (s : Species) (std : Standard) (other tolerated : Nat) : Bool :=
  other - min tolerated (tolerance s std) ≤ maxOtherSpecies s std

/-- Annex II(I)(2)(A) columns 12 and 13 with notes (k), (m) and II(II) note (j). -/
def weedSeedsOk (s : Species) (std : Standard) (a : Analysis) : Bool :=
  a.avena ≤ (row s).maxAvena &&
    a.cuscuta ≤ (row s).maxCuscuta +
      (if cuscutaTolerance s std && a.cuscutaRetestClean then 1 else 0)

/-- Annex II: `x` is within the maximum of a cell; an empty cell (`none`) sets no limit. -/
def withinCell (x : Nat) : Option Nat → Bool
  | some m => x ≤ m
  | none => true

/-- Annex II(I)(2)(A) column 14 for certified and commercial seed; Annex II(II)(2)(A) column 4
    for basic seed. -/
def rumexOk (s : Species) (std : Standard) (a : Analysis) : Bool :=
  match std with
  | .basic => withinCell a.rumex (basicRow s).rumex
  | _ => withinCell a.rumex (row s).maxRumex

/-- Annex II(I)(2)(A) columns 6 to 9 with notes (c), (d), (e) and Annex II(III)(1) (column 6
    plus 1 % for commercial seed), for certified and commercial seed. -/
def sectionIWeightsOk (s : Species) (std : Standard) (a : Analysis) : Bool :=
  let w := weedRow s
  let single := if std == .commercial then w.single.map (· + 100) else w.single
  withinCell a.singleSpecies single &&
    withinCell (a.toleratedSpecies - min a.toleratedSpecies (tolerance s std)) single &&
    withinCell a.elymus w.elymus && withinCell a.alopecurus w.alopecurus &&
    withinCell a.melilotus w.melilotus

/-- Annex II(I)(2)(A) columns 10 and 11, for every category. -/
def brassicaWeedsOk (s : Species) (a : Analysis) : Bool :=
  withinCell a.raphanus (weedRow s).raphanus && withinCell a.sinapis (weedRow s).sinapis

/-- Annex II(II)(2)(A) column 3 with notes (a) and (b). -/
def basicSingleOk (s : Species) (a : Analysis) : Bool :=
  let b := basicRow s
  a.singleCount ≤ b.single &&
    match b.poaNote with
    | .none => a.poaSeeds ≤ b.single
    | .a80 => a.poaSeeds - min a.poaSeeds 80 ≤ b.single
    | .poa => a.otherPoaPer500 ≤ 1

/-- Annex II(II)(2)(A) columns 3, 5, 6 and 7 with notes (a), (b) and (e) (column 4 is in
    `rumexOk`). -/
def basicCountsOk (s : Species) (a : Analysis) : Bool :=
  let b := basicRow s
  basicSingleOk s a && withinCell a.elymusCount b.elymus &&
    withinCell a.alopecurusCount b.alopecurus &&
    withinCell a.melilotusCount
      (b.melilotus.map (· + if b.melilotusTolerance && a.melilotusRetestClean then 1 else 0))

/-- Annex II(I) columns 6 to 9 for certified and commercial seed, Annex II(II) columns 3 and 5 to
    7 for basic seed; columns 10 and 11 for all. -/
def otherSeedsOk (s : Species) (std : Standard) (a : Analysis) : Bool :=
  brassicaWeedsOk s a &&
    match std with
    | .basic => basicCountsOk s a
    | _ => sectionIWeightsOk s std a

/-- Annex II(I)(2)(B) notes (o), (p), II(II)(2)(B) note (k) and II(III)(6)(b): lupin colour and
    bitter seeds (the bitter seed limit is for sweet varieties, Annex II(I)(2), first
    sentence). -/
def lupinOk (s : Species) (std : Standard) (a : Analysis) : Bool :=
  if s.isLupinus then
    let colourMax := match std with
      | .commercial => if a.bitterLupin then 400 else 200
      | _ => if a.bitterLupin then 200 else 100
    let bitterMax := if std == .basic then 100 else 250
    a.otherColour ≤ colourMax && (a.bitterLupin || a.bitterSeeds ≤ bitterMax)
  else true

/-- Annex II(I)(3): Medicago sativa free of the two RNQPs (0 % for every category). -/
def rnqpOk (s : Species) (a : Analysis) : Bool :=
  s != .medicagoSativa || (!a.clavibacter && !a.ditylenchus)

/-- Annex II(I)(1), II(II)(1): the varietal purity standard is met. -/
def varietalPurityOk (s : Species) (c : Category) (a : Analysis) : Bool :=
  match minVarietalPurity s c with
  | some m => m ≤ a.varietalPurity
  | none => true

/-- Annex II, with the germination waived where an Art. 4 derogation applies (`germDerogation`,
    see `germinationDerogationOk`). -/
def meetsAnnexII (s : Species) (c : Category) (a : Analysis) (germDerogation : Bool) : Bool :=
  (germDerogation || germinationOk s a) && purityOk s c.standard a.purity &&
    otherSpeciesOk s c.standard a.otherSpecies a.toleratedSpecies &&
    weedSeedsOk s c.standard a && rumexOk s c.standard a && otherSeedsOk s c.standard a &&
    lupinOk s c.standard a &&
    rnqpOk s a && varietalPurityOk s c a

/-- Annex II(I)(2)(B) note (b): hard seed counts at most up to the column 3 maximum. -/
theorem effectiveGermination_le (r : Row) (a : Analysis) :
    effectiveGermination r a ≤ a.germinated + a.freshUngerminated + r.maxHardSeed.getD 0 := by
  have h1 := Nat.min_le_right a.hardSeed (r.maxHardSeed.getD 0)
  unfold effectiveGermination
  by_cases ha : r.noteA = true <;> by_cases hb : r.noteB = true <;> simp [ha, hb] <;> omega

/-- Annex II(I)(2)(B) note (b): more hard seed never lowers the germination counted. -/
theorem effectiveGermination_mono_hard (r : Row) (g f h₁ h₂ : Nat) (a : Analysis)
    (hg : a.germinated = g) (hf : a.freshUngerminated = f) (hh : a.hardSeed = h₁)
    (b : Analysis) (hg' : b.germinated = g) (hf' : b.freshUngerminated = f)
    (hh' : b.hardSeed = h₂) (hle : h₁ ≤ h₂) :
    effectiveGermination r a ≤ effectiveGermination r b := by
  have : min h₁ (r.maxHardSeed.getD 0) ≤ min h₂ (r.maxHardSeed.getD 0) := by
    simp only [Nat.min_def]; split <;> split <;> omega
  unfold effectiveGermination
  rw [hg, hf, hh, hg', hf', hh']
  by_cases hb : r.noteB = true <;> simp [hb] <;> omega

/-- Annex II(I)(2)(A) column 4: purity above the standard still meets it. -/
theorem purityOk_mono (s : Species) (std : Standard) {p q : Nat} (hpq : p ≤ q)
    (h : purityOk s std p = true) : purityOk s std q = true := by
  simp [purityOk] at *
  omega

/-- Annex II column 5: fewer seeds of other species still meet the standard. -/
theorem otherSpeciesOk_anti (s : Species) (std : Standard) {o o' : Nat} (t : Nat) (h' : o' ≤ o)
    (h : otherSpeciesOk s std o t = true) : otherSpeciesOk s std o' t = true := by
  simp [otherSpeciesOk] at *
  omega

/-- Annex II(II)(2)(A) column 2: basic seed is never allowed more seeds of other species than
    certified seed. -/
theorem basic_stricter_other (s : Species) :
    maxOtherSpecies s .basic ≤ maxOtherSpecies s .certified := by
  cases s <;> decide

/-- Annex II(III)(1): commercial seed is allowed one percentage point more than certified seed. -/
theorem commercial_looser_other (s : Species) :
    maxOtherSpecies s .commercial = maxOtherSpecies s .certified + 100 := by
  rfl

/-- Annex II(III)(6), (8), (9): commercial seed never needs a higher purity than certified
    seed. -/
theorem commercial_purity_le (s : Species) : minPurity s .commercial ≤ minPurity s .certified := by
  cases s <;> decide

/-- Annex II(II)(2)(B) note (j): basic seed never enjoys a Cuscuta tolerance certified seed does
    not. -/
theorem basic_cuscuta_stricter (s : Species) (h : cuscutaTolerance s .basic = true) :
    cuscutaTolerance s .certified = true := by
  simp [cuscutaTolerance] at *
  exact h.1

/-- Annex II(II)(1): basic seed needs at least the varietal purity of certified seed. -/
theorem basic_varietal_ge (s : Species) (c : Category) (hc : c.isCertified = true) (m : Nat)
    (h : minVarietalPurity s c = some m) : ∃ b, minVarietalPurity s .basic = some b ∧ m ≤ b := by
  cases c <;> cases s <;> simp_all [minVarietalPurity, Category.isCertified] <;> omega

/-- Annex II(I)(2)(A): every modelled row asks at least 60 % germination and 85 % purity. -/
theorem row_bounds (s : Species) :
    6000 ≤ (row s).minGermination ∧ 8500 ≤ (row s).minPurity := by
  cases s <;> decide

/-- Annex II(II)(2)(A) column 4: every modelled species has a Rumex limit for basic seed, never
    above the certified seed limit of Annex II(I)(2)(A) column 14. -/
theorem basic_rumex_stricter (s : Species) :
    (basicRow s).rumex.isSome = true ∧
      (basicRow s).rumex.getD 0 ≤ (row s).maxRumex.getD 0 := by
  cases s <;> decide

/-- Annex II(III)(1): column 6 is one percentage point higher for commercial seed. -/
theorem commercial_single_plus_one (s : Species) (m : Nat) (h : (weedRow s).single = some m)
    (x : Nat) (hx : x ≤ m + 100) : withinCell x ((weedRow s).single.map (· + 100)) = true := by
  simp [withinCell, h]
  omega

/-- Annex II: an empty cell sets no limit. -/
theorem withinCell_none (x : Nat) : withinCell x none = true := rfl

/-! ## Germination derogations (Art. 4) -/

/-- Art. 4: the derogation on germination relied on, if any. -/
inductive GermDerogation where
  /-- No derogation. -/
  | none
  /-- Art. 4(a): seed not meeting the germination, with a guaranteed germination. -/
  | art4a
  /-- Art. 4(b): certification on a provisional analytical report. -/
  | art4b
  deriving DecidableEq, Repr

/-- Art. 4: facts on which the germination derogations depend. -/
structure DerogationFacts where
  /-- Art. 4(a): certified seed of Trifolium pratense intended for further production of
      certified seed. -/
  furtherCertifiedProduction : Bool
  /-- Art. 4(a), (b): the supplier guarantees the germination on a special label with his name
      and address and the lot reference number. -/
  supplierGuaranteeLabel : Bool
  /-- Art. 4(b): a provisional analytical report was presented. -/
  provisionalReport : Bool
  /-- Art. 4(b): the name and address of the first recipient were given. -/
  firstRecipientNamed : Bool
  /-- Art. 4(b): marketing beyond the first buyer by way of trade. -/
  beyondFirstBuyer : Bool
  /-- Art. 4, second subparagraph: seed imported from third countries. -/
  importedFromThirdCountry : Bool
  deriving DecidableEq, Repr

/-- Art. 4(a), (b): the germination derogation is available. -/
def germinationDerogationOk (s : Species) (c : Category) (f : DerogationFacts) :
    GermDerogation → Bool
  | .none => false
  | .art4a => !f.importedFromThirdCountry && f.supplierGuaranteeLabel &&
      (c == .basic || (c == .certified && s == .trifoliumPratense && f.furtherCertifiedProduction))
  | .art4b => !f.importedFromThirdCountry && f.supplierGuaranteeLabel && f.provisionalReport &&
      f.firstRecipientNamed && !f.beyondFirstBuyer &&
      (c == .basic || c.isCertified || c == .commercial)

/-- Art. 4(a): the derogation is not available for certified seed other than red clover. -/
theorem art4a_only_red_clover (s : Species) (f : DerogationFacts) (hs : s ≠ .trifoliumPratense) :
    germinationDerogationOk s .certified f .art4a = false := by
  simp [germinationDerogationOk, hs]

/-- Art. 4, second subparagraph: neither derogation applies to imported seed. -/
theorem derogation_not_imported (s : Species) (c : Category) (f : DerogationFacts)
    (d : GermDerogation) (h : f.importedFromThirdCountry = true) :
    germinationDerogationOk s c f d = false := by
  cases d <;> simp [germinationDerogationOk, h]

/-- Art. 4(b): marketing on a provisional report stops at the first buyer. -/
theorem art4b_first_buyer (s : Species) (c : Category) (f : DerogationFacts)
    (h : f.beyondFirstBuyer = true) : germinationDerogationOk s c f .art4b = false := by
  simp [germinationDerogationOk, h]

/-! ## Labels and packages (Arts. 2(1)(F), (G), 8 to 10a, 11a, 12, 13(2), 14a, 17(2),
Annexes IV and V) -/

/-- Arts. 10, 13(2), 14a, 17(2) and Annex V(B): colours of official labels, as in
    `CerealSeed`. -/
abbrev Colour := CerealSeed.Colour

/-- Arts. 10, 13(2), 14a, 17(2) and Annex V: the kind of seed the label is for. -/
inductive LabelKind where
  /-- Art. 10(1)(a) and Art. 14a(c): seed of a category. -/
  | category (c : Category)
  /-- Art. 13(2): mixture. -/
  | mixture
  /-- Art. 15(2) and Annex V: seed not finally certified. -/
  | notFinallyCertified
  deriving DecidableEq, Repr

/-- Arts. 10(1)(a), 13(2), 14a(c) and Annex V(B): the colour of the official label. -/
def labelColour : LabelKind → Colour
  | .category .preBasic => .whiteVioletLine
  | .category .basic => .white
  | .category .certified => .blue
  | .category .certified1 => .blue
  | .category .certified2 => .red
  | .category .commercial => .brown
  | .mixture => .green
  | .notFinallyCertified => .grey

/-- Art. 10(1)(b): the official document is of the same colour as the label. -/
def documentColour (k : LabelKind) : Colour := labelColour k

/-- Art. 17(2): seed of a listed variety in a less stringent category carries the label of that
    category; seed of an unlisted variety carries the commercial seed label. -/
def art17LabelColour (listed : Bool) (c : Category) : Colour :=
  if listed then labelColour (.category c) else labelColour (.category .commercial)

/-- Art. 10(1)(a): blue is used exactly for certified seed one generation after basic seed. -/
theorem blue_iff (c : Category) :
    labelColour (.category c) = .blue ↔ c = .certified ∨ c = .certified1 := by
  cases c <;> simp [labelColour]

/-- Art. 10(1)(a): white is used only for basic seed. -/
theorem white_only_basic (c : Category) (h : labelColour (.category c) = .white) : c = .basic := by
  cases c <;> simp_all [labelColour]

/-- Art. 13(2): the green label of mixtures is used by no category. -/
theorem green_only_mixtures (c : Category) : labelColour (.category c) ≠ .green := by
  cases c <;> simp [labelColour]

/-- Art. 17(2): seed of an unlisted variety is labelled brown, as commercial seed. -/
theorem art17_unlisted_brown (c : Category) : art17LabelColour false c = .brown := rfl

/-- Arts. 2(1)(F), (G): the two kinds of small EC package (A: mixtures not for fodder
    production up to 2 kg; B: seed or other mixtures up to 10 kg). -/
inductive SmallPackage where
  /-- Art. 2(1)(F): small EC A package. -/
  | a
  /-- Art. 2(1)(G): small EC B package. -/
  | b
  deriving DecidableEq, Repr

/-- Arts. 2(1)(F), (G) and 13: contents of a package. -/
inductive Contents where
  /-- Seed of one category. -/
  | seed (c : Category)
  /-- Art. 13: a mixture; the flag says it is not intended for the production of fodder plants. -/
  | mixture (notForFodderProduction : Bool)
  deriving DecidableEq, Repr

/-- Arts. 2(1)(F), (G): the small EC package class, by net weight in grams excluding additives. -/
def smallPackage : Contents → Nat → Option SmallPackage
  | .mixture true, g => if g ≤ 2000 then some .a else if g ≤ 10000 then some .b else none
  | .mixture false, g => if g ≤ 10000 then some .b else none
  | .seed c, g =>
    if (c == .basic || c.isCertified || c == .commercial) && g ≤ 10000 then some .b else none

/-- Arts. 2(1)(F), (G): no package above 10 kg is a small EC package. -/
theorem small_le_ten (k : Contents) (g : Nat) (h : 10000 < g) : smallPackage k g = none := by
  have h1 : ¬ g ≤ 2000 := by omega
  have h2 : ¬ g ≤ 10000 := by omega
  cases k with
  | mixture n => cases n <;> simp [smallPackage, h1, h2]
  | seed c => simp [smallPackage, h2]

/-- Arts. 8(1), 9(1), 10(1), 13(2), 14a(c): the package must bear an official label. -/
def officialLabelRequired (k : Contents) (g : Nat) : Bool :=
  match k with
  | .seed .preBasic => true
  | .seed .basic => true
  | _ => (smallPackage k g).isNone

/-- Art. 10(1): basic seed always bears the official label. -/
theorem basic_always_official (g : Nat) : officialLabelRequired (.seed .basic) g = true := rfl

/-- Art. 10a(1)(b) and Art. 13(2), second subparagraph: the officially assigned serial number
    (on the official label or on the small package); not on small EC A packages of mixtures. -/
def serialNumberRequired (k : Contents) (g : Nat) : Bool :=
  smallPackage k g != some .a

/-- Annex IV(A)(II): the official label measures at least 110 mm x 67 mm. -/
def labelDimensionsOk (widthMm heightMm : Nat) : Bool := 110 ≤ widthMm && 67 ≤ heightMm

/-- Arts. 9(2), 10(1)(a), 11a, 12, 14a(c), 17(2) and Annex IV(A)(I): statements required on the
    label. -/
inductive Statement where
  /-- Art. 9(2): resealing, its date and the authority. -/
  | resealed
  /-- Art. 10(1)(a): germination not met under Art. 4(a). -/
  | germinationNotMet
  /-- Art. 11a: the variety has been genetically modified. -/
  | geneticallyModified
  /-- Art. 12: chemical treatment. -/
  | chemicalTreatment
  /-- Art. 14a(c): "pre-basic seed" and the number of generations before certified seed. -/
  | preBasicSeed
  /-- Art. 17(2): category satisfying less stringent requirements. -/
  | lessStringent
  /-- Annex IV(A)(I)(a)(10): number of generations after basic seed. -/
  | generationsAfterBasic
  /-- Annex IV(A)(I)(a)(11): "Not intended for the production of fodder plants". -/
  | notForFodderProduction
  /-- Annex IV(A)(I)(b)(2): "Commercial seed (not certified as to variety)". -/
  | commercialNotVariety
  deriving DecidableEq, Repr

/-- Arts. 9(2), 10(1)(a), 11a, 12, 17(2) and Annex IV(A)(I): facts relevant to the label. -/
structure LabelFacts where
  /-- The category. -/
  category : Category
  /-- Art. 9(2): the package was resealed. -/
  resealed : Bool
  /-- Art. 4(a): germination not met. -/
  art4aGermination : Bool
  /-- Art. 11a: genetically modified variety. -/
  gm : Bool
  /-- Art. 12: chemical treatment. -/
  chemicallyTreated : Bool
  /-- Art. 17(1): marketed under a supply difficulties decision. -/
  art17 : Bool
  /-- Annex IV(A)(I)(a)(11): grass variety not tested for value for cultivation and use. -/
  grassNotTested : Bool
  deriving DecidableEq, Repr

/-- Arts. 9(2), 10(1)(a), 11a, 12, 14a(c), 17(2) and Annex IV(A)(I): the statements required. -/
def requiredStatements (f : LabelFacts) : List Statement :=
  (if f.resealed then [.resealed] else []) ++
  (if f.art4aGermination then [.germinationNotMet] else []) ++
  (if f.gm then [.geneticallyModified] else []) ++
  (if f.chemicallyTreated then [.chemicalTreatment] else []) ++
  (if f.category == .preBasic then [.preBasicSeed] else []) ++
  (if f.art17 then [.lessStringent] else []) ++
  (if f.category == .certified2 then [.generationsAfterBasic] else []) ++
  (if f.grassNotTested && (f.category == .basic || f.category.isCertified) then
    [.notForFodderProduction] else []) ++
  (if f.category == .commercial then [.commercialNotVariety] else [])

/-- Art. 11a: a GM variety is always indicated. -/
theorem gm_indicated (f : LabelFacts) (h : f.gm = true) :
    Statement.geneticallyModified ∈ requiredStatements f := by
  simp [requiredStatements, h]

/-- Annex IV(A)(I)(a)(10): the number of generations is required for the second generation. -/
theorem second_generation_counted (f : LabelFacts) (h : f.category = .certified2) :
    Statement.generationsAfterBasic ∈ requiredStatements f := by
  simp [requiredStatements, h]

/-! ## Mixtures (Art. 13(1)) -/

/-- Art. 13(1): what a mixture is intended for. -/
inductive MixtureUse where
  /-- First indent: not intended for use as fodder plants. -/
  | notFodder
  /-- Second indent: intended for use as fodder plants. -/
  | fodder
  /-- Third indent: preservation of the natural environment (Art. 22a(b)). -/
  | conservation
  deriving DecidableEq, Repr

/-- Art. 13(1): a component of a mixture. -/
structure Component where
  /-- Second indent: a species listed in Directives 66/401, 66/402, 69/208 or 70/458. -/
  listedSpecies : Bool
  /-- Second indent: a variety of Art. 4(2)(a) of Directive 70/457 (grass not for fodder). -/
  excludedVariety : Bool
  /-- Second subparagraph: the component complied with its marketing rules before mixing. -/
  compliedBeforeMixing : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1): the mixture may be placed on the market; `conditionsMet` stands for the
    conditions set under Art. 21 for the third indent. -/
def mixtureAllowed (u : MixtureUse) (cs : List Component) (conditionsMet : Bool) : Bool :=
  match u with
  | .notFodder => cs.all (fun c => !c.listedSpecies || c.compliedBeforeMixing)
  | .fodder => cs.all (fun c => c.listedSpecies && !c.excludedVariety && c.compliedBeforeMixing)
  | .conservation => conditionsMet

/-- Art. 13(1), second indent: a fodder mixture may not contain an unlisted species. -/
theorem fodder_requires_listed (cs : List Component) (b : Bool) (c : Component) (hc : c ∈ cs)
    (h : c.listedSpecies = false) : mixtureAllowed .fodder cs b = false := by
  simp only [mixtureAllowed]
  apply Bool.eq_false_iff.mpr
  intro hall
  have := List.all_eq_true.mp hall c hc
  simp [h] at this

/-- Art. 13(1), first indent: a mixture not for fodder may contain non-fodder seeds. -/
theorem notFodder_allows_unlisted (c : Component) (h : c.listedSpecies = false) (b : Bool) :
    mixtureAllowed .notFodder [c] b = true := by
  simp [mixtureAllowed, h]

/-- Art. 13(1), second subparagraph: compliance before mixing is required only for the first
    and second indents. -/
theorem conservation_no_premix (cs : List Component) :
    mixtureAllowed .conservation cs true = true := rfl

/-! ## Controls (Arts. 2(3), 7(1a), 13a, 19(2)) -/

/-- Art. 2(3)(A)(c), (B)(e) and Art. 7(1a)(e): the officially checked share is at least 5 %. -/
def shareOk (checked total : Nat) : Bool := total * 5 ≤ checked * 100

/-- Art. 13a: a temporary experiment lasts at most seven years. -/
def experimentOk (years : Nat) : Bool := years ≤ 7

/-- Art. 19(2)(a) to (g): particulars to be supplied for imported seed. -/
inductive Particular where
  /-- (a) species. -/
  | species
  /-- (b) variety. -/
  | variety
  /-- (c) category. -/
  | category
  /-- (d) country of production and official inspection authority. -/
  | production
  /-- (e) country of dispatch. -/
  | dispatch
  /-- (f) importer. -/
  | importer
  /-- (g) quantity of seed. -/
  | quantity
  deriving DecidableEq, Repr

/-- Art. 19(2): particulars required when more than two kilograms of seed imported from third
    countries are marketed (quantity in grams). -/
def importParticulars (grams : Nat) : List Particular :=
  if 2000 < grams then [.species, .variety, .category, .production, .dispatch, .importer, .quantity]
  else []

/-- Art. 19(2): no particulars up to two kilograms; all seven above. -/
theorem importParticulars_threshold (g : Nat) :
    (g ≤ 2000 → importParticulars g = []) ∧ (2000 < g → (importParticulars g).length = 7) := by
  constructor
  · intro h; simp [importParticulars]; omega
  · intro h; simp [importParticulars, h]

/-- Art. 24 of 31966L0401: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art24Addressees : List String := ["Member States"]

end EuLaw.Agriculture.FodderSeed

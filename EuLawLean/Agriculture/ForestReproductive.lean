import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Marketing of forest reproductive material, Directive 1999/105/EC

Council Directive 1999/105/EC of 22 December 1999 on the marketing of forest reproductive material
(OJ L 11, 15.1.2000, p. 17), ELI <http://data.europa.eu/eli/dir/1999/105/oj>, version used: the
text as published, CELEX 31999L0105,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31999L0105>, retrieved from CELLAR in
December 2026. CELLAR records no consolidated version and a single amending instrument, the 2005
Act of Accession of Bulgaria and Romania (12005SPN04/A, Annex IV to the Protocol), which adapts
no article modelled here as far as the act list shows; its text was not read in this run. No CJEU
judgment is linked to the act by CELLAR. Pending proposals were not checked against their text;
none is modelled.

Percentages are in basis points (99 % = 9 900), lengths in centimetres, ages in years.

## Checked figures and rules
* Art. 1: production with a view to marketing and marketing within the Community.
* Art. 2(b): reproductive material is seed units, parts of plants or planting stock.
* Art. 2(c): six types of basic material: seed source, stand, seed orchard, parents of family,
  clone, clonal mixture.
* Art. 2(d), (e): autochthonous, indigenous, origin (which may be unknown).
* Art. 2(l): four categories: "source-identified" (seed source or stand in a single region of
  provenance, Annex II), "selected" (stand in a single region of provenance, phenotypically
  selected at population level, Annex III), "qualified" (seed orchards, parents of families,
  clones, clonal mixtures, components selected at individual level, Annex IV), "tested" (stands,
  seed orchards, parents of families, clones, clonal mixtures, superiority demonstrated, Annex V).
* Art. 3(2): species not covered may be regulated nationally. Art. 3(3): planting stock and parts
  of plants shown to be for purposes other than forestry are outside the measures. Art. 3(4):
  material shown to be for export or re-export to third countries is outside the measures.
* Art. 4(1): only approved basic material may be used. Art. 4(2): approval by the official
  bodies against Annexes II to V and by reference to a unit of approval with a unique register
  reference. Art. 4(3)(a): withdrawal when requirements are no longer met; Art. 4(3)(b):
  re-inspection for the selected, qualified and tested categories. Art. 4(4): conservation
  derogation once specific conditions are established. Art. 4(5): provisional approval for the
  tested category for a maximum of ten years.
* Art. 5(1): genetically modified basic material only if safe for human health and the
  environment; Art. 5(2)(b): until the Regulation referred to there, inclusion in the national
  register only after authorisation under Directive 90/220/EEC.
* Art. 6(1)(a) to (d): Annex I species in all four categories; artificial hybrids not as
  source-identified; vegetatively reproduced material not as source-identified, and as selected
  only if mass propagated from seeds; genetically modified material only as tested. Art. 6(2):
  the Annex VI table. Art. 6(3): Annex VII. Art. 6(4): suppliers officially registered.
  Art. 6(5): authorised appropriate quantities for tests, science, selection or genetic
  conservation, and seed units clearly not for forestry. Art. 6(7): authorised marketing of
  material not meeting all category requirements.
* Annex VI: the table is not rendered in the CELLAR text used (">TABLE>"); the module encodes
  the pairs that Art. 2(l)(i) to (iv) allow, see the assumptions.
* Art. 8 and Art. 17(4): a Member State restricting approval for source-identified material may
  prohibit its marketing to the end user.
* Art. 9(1): regions of provenance for the source-identified and selected categories.
* Art. 10(1): national register with the unique register reference of each unit of approval.
  Art. 10(2): national list with details (a) to (j); summarisation by region of provenance
  permitted for source-identified and selected; location (f)(i) to (iv) by category; (j) whether
  genetically modified, for the tested category.
* Art. 11: Community list (not modelled beyond a docstring reference).
* Art. 12(1): after harvesting, a master certificate with the unique register reference for all
  material from approved basic material; Art. 12(2): a new master certificate after subsequent
  vegetative propagation; Art. 12(3): after mixing under Art. 13(3)(a), (b), (c) or (e), a new
  master certificate or another document identifying the mixture.
* Art. 13(1): separation by unit of approval; lot identity (a) to (k). Art. 13(2): subsequent
  vegetative propagation of a single unit for selected, qualified and tested. Art. 13(3)(a):
  mixing within a single region of provenance, within the source-identified or the selected
  category; (b): seed source with stand gives "derived from a seed source"; (c): non-autochthonous
  with unknown origin gives "of unknown origin"; (d): the region code may replace the register
  reference; (e), (f): one unit of approval from different years of ripening, years recorded.
* Art. 14(1)(a) to (e): supplier's label or document: master certificate numbers, supplier,
  quantity, "provisionally approved" for tested material approved under Art. 4(5), whether
  vegetatively propagated. Art. 14(2): for seeds, purity, germination (or viability), weight of
  1 000 pure seeds, germinable seeds per kilogram. Art. 14(3): marketing to the first buyer before
  the germination result. Art. 14(4): small quantities exempt from (2)(b) and (d). Art. 14(5):
  Populus parts of plants with the EC classification number. Art. 14(6): if coloured, yellow
  (source-identified), green (selected), pink (qualified), blue (tested). Art. 14(7): genetically
  modified basic material indicated.
* Art. 15: seed units only in sealed packages.
* Art. 16(3): suppliers keep records of consignments (Boolean input for imports only).
* Art. 17(1): no other marketing restrictions; Art. 17(2): Commission-authorised prohibition to
  the end user (Boolean input).
* Art. 18(1): Commission authorisation, at the request of at least one affected Member State, for
  temporary difficulties in general supply that cannot be overcome within the Community, for a
  period set by the Commission, of material satisfying less stringent requirements; the
  supplier's label must say so.
* Art. 19(1), (2): Council equivalence decision for third-country material, by species, type of
  basic material, category and region of provenance; Art. 19(3): until then, Member States may be
  authorised, with a master certificate or official certificate of the country of origin and the
  third-country supplier's consignment records.
* Art. 21: temporary experiments of at most seven years.
* Art. 27(1), (2): transitional use, for the tested category, of tests not meeting Annex V, for
  at most ten years from 1 January 2003, if begun before 1 January 2003 and showing superiority;
  Art. 27(4): later use if authorised.
* Art. 28(1): application from 1 January 2003; Art. 28(3): stocks accumulated before 1 January
  2003 may be marketed until exhaustion. Art. 29: Directives 66/404/EEC and 71/161/EEC repealed
  from 1 January 2003. Art. 30: entry into force on the date of publication, 15 January 2000.
* Annex I: 47 entries; a representative subset is modelled.
* Annex VII Part A: species purity of fruit and seed lots at least 99 %, or stated for closely
  related species (not artificial hybrids). Part C(1)(a), (b): Populus stem cuttings: wood at most
  two years old, at least two well formed buds, minimum length 20 cm. Part C(2)(a): Populus sets:
  wood at most three years old, at least five well formed buds. Part E: planting stock for end
  users in Mediterranean regions: at least 95 % of each lot of fair marketable quality.
* Annex V(4): claims of superiority on early assessment re-examined at most every ten years.

## Assumptions
* Annex VI is encoded from Art. 2(l): seed source: source-identified; stand: source-identified,
  selected, tested; seed orchard, parents of family, clone, clonal mixture: qualified, tested.
* Larix x eurolepis and the Populus hybrids are the "artificial hybrids listed in Annex I" for
  Art. 6(1)(b); every other modelled entry is a species.
* Art. 6(1)(c) "vegetatively reproduced" is read as a property of the material marketed, given as
  a Boolean input.
* The marketing rules of Art. 6 are applied only to Annex I entries; other species fall under
  Art. 3(2) (national measures) and are reported as outside the Directive.
* The ten-year periods of Art. 4(5) and Annex V(4) are computed with Reg. 1182/71
  (`Period.years`), without the Art. 3(4) extension to a working day; the period of Art. 27 runs
  from 1 January 2003 inclusive, so its last day is 31 December 2012.
* Art. 4(4) is read as replacing only the requirements of the Annexes (official approval and the
  register reference still apply).
* Art. 13(3)(d) ("may") is applied: a lot mixed from different units carries the region code.
  Mixing autochthonous with non-autochthonous or unknown material is not regulated by
  Art. 13(3)(c); the module treats the origin of such a mixture as undetermined and refuses it.
* Art. 14(2) applies to seed units; the three purity fractions of Art. 14(2)(a) sum to 100 %.
* Art. 14(1)(d) and 14(7) are statements required when applicable; the module checks only that
  they are present when required.
* Art. 18 relaxes the requirements of the category annexes and Annex VII; the Commission
  decision itself is a Boolean input.

Not modelled: the information content of the master certificate (Annex VIII, rendered only as
images), the Populus diameter and Mediterranean size tables (Annex VII Parts C and E, not
rendered), the Community list (Art. 11), administrative cooperation and checks (Art. 16), plant
health (Art. 22) and the committee procedures (Arts. 23 to 26).
-/

namespace EuLaw.Agriculture.ForestReproductive

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal

/-! ## Dates (Arts. 27 to 30) -/

/-- Art. 30: published in OJ L 11 of 15 January 2000. -/
def published : Date := ⟨2000, 1, 15⟩

/-- Art. 30: entry into force on the date of publication. -/
def inForce : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 30: the Directive entered into force on 15 January 2000. -/
theorem inForce_eq : inForce = ⟨2000, 1, 15⟩ := rfl

/-- Art. 28(1) and Art. 29: application and repeal of Directives 66/404/EEC and 71/161/EEC from
    1 January 2003. -/
def applicationDate : Date := ⟨2003, 1, 1⟩

/-- Art. 28(3): stocks accumulated before 1 January 2003 may be marketed until exhaustion. -/
def oldStockMarketable (accumulated : Date) : Bool := decide (accumulated < applicationDate)

/-- Art. 27(1), (2): last day of the transitional period of ten years from 1 January 2003. -/
def transitionalLastDay : Date := ⟨2012, 12, 31⟩

/-- Art. 27: the transitional period lasts exactly ten years from 1 January 2003. -/
theorem transitional_ten_years :
    transitionalLastDay.toDays + 1 = (applicationDate.addMonths 120).toDays := by decide

/-- Art. 27(1), (2), (4): tests not meeting Annex V may support approval of basic material for the
    tested category if begun before 1 January 2003, showing superiority, and used for an approval
    within the transitional period, or later if authorised under Art. 27(4). -/
def art27TestsUsable (testsBegan approval : Date) (superior authorisedLater : Bool) : Bool :=
  superior && decide (testsBegan < applicationDate) &&
    (decide (approval ≤ transitionalLastDay) || authorisedLater)

/-- Art. 27: an approval after the transitional period needs an Art. 27(4) authorisation. -/
theorem art27_after_period (b a : Date) (s : Bool) (h : transitionalLastDay < a) :
    art27TestsUsable b a s false = false := by
  have h' : ¬ a ≤ transitionalLastDay := by
    intro h2
    exact absurd (Nat.lt_of_lt_of_le h h2) (Nat.lt_irrefl _)
  simp [art27TestsUsable, h']

/-- Art. 21: a temporary experiment may not exceed seven years. -/
def experimentDurationOk (start finish : Date) : Bool :=
  decide (finish.toDays ≤ (Period.years 7).lastDay start)

/-! ## Annex I (Arts. 2(a), 3) -/

/-- Annex I: a representative subset of the 47 entries of the list of tree species and artificial
    hybrids, and `notListed` for any other tree species (Art. 3(2)). -/
inductive Species where
  | abiesAlba
  | castaneaSativa
  | fagusSylvatica
  | fraxinusExcelsior
  | larixDecidua
  | larixEurolepis
  | larixKaempferi
  | piceaAbies
  | piceaSitchensis
  | pinusNigra
  | pinusPinaster
  | pinusPinea
  | pinusSylvestris
  | populusSpecies
  | populusHybrid
  | prunusAvium
  | pseudotsugaMenziesii
  | quercusPetraea
  | quercusRobur
  | quercusSuber
  | robiniaPseudoacacia
  | notListed
  deriving DecidableEq, Repr

/-- Annex I: number of entries in the list as adopted. -/
def annexIEntries : Nat := 47

/-- Annex I and Art. 13(1)(b): botanical names as written in Annex I. -/
def Species.botanicalName : Species → String
  | .abiesAlba => "Abies alba Mill."
  | .castaneaSativa => "Castanea sativa Mill."
  | .fagusSylvatica => "Fagus sylvatica L."
  | .fraxinusExcelsior => "Fraxinus excelsior L."
  | .larixDecidua => "Larix decidua Mill."
  | .larixEurolepis => "Larix x eurolepis Henry"
  | .larixKaempferi => "Larix kaempferi Carr."
  | .piceaAbies => "Picea abies Karst."
  | .piceaSitchensis => "Picea sitchensis Carr."
  | .pinusNigra => "Pinus nigra Arnold"
  | .pinusPinaster => "Pinus pinaster Ait."
  | .pinusPinea => "Pinus pinea L."
  | .pinusSylvestris => "Pinus sylvestris L."
  | .populusSpecies => "Populus spp."
  | .populusHybrid => "Populus spp. and artificial hybrids between those species"
  | .prunusAvium => "Prunus avium L."
  | .pseudotsugaMenziesii => "Pseudotsuga menziesii Franco"
  | .quercusPetraea => "Quercus petraea Liebl."
  | .quercusRobur => "Quercus robur L."
  | .quercusSuber => "Quercus suber L."
  | .robiniaPseudoacacia => "Robinia pseudoacacia L."
  | .notListed => "not listed in Annex I"

/-- Annex I: whether the entry is listed. -/
def Species.listed (s : Species) : Bool := s != .notListed

/-- Annex I and Art. 6(1)(b): the artificial hybrids listed (assumption: Larix x eurolepis and the
    Populus hybrids). -/
def Species.artificialHybrid : Species → Bool
  | .larixEurolepis | .populusHybrid => true
  | _ => false

/-- Art. 14(5) and Annex VII Part C: Populus entries. -/
def Species.isPopulus : Species → Bool
  | .populusSpecies | .populusHybrid => true
  | _ => false

/-! ## Categories and types of basic material (Art. 2(c), (l), Annex VI) -/

/-- Art. 2(l): the four categories of forest reproductive material. -/
inductive Category where
  | sourceIdentified
  | selected
  | qualified
  | tested
  deriving DecidableEq, Repr

/-- Art. 2(l): the Annex laying down the minimum requirements for each category. -/
def Category.annex : Category → Nat
  | .sourceIdentified => 2
  | .selected => 3
  | .qualified => 4
  | .tested => 5

/-- Art. 2(l): the name of the category as used on labels. -/
def Category.name : Category → String
  | .sourceIdentified => "source-identified"
  | .selected => "selected"
  | .qualified => "qualified"
  | .tested => "tested"

/-- Art. 2(c): the six types of basic material. -/
inductive BasicType where
  | seedSource
  | stand
  | seedOrchard
  | parentsOfFamily
  | clone
  | clonalMixture
  deriving DecidableEq, Repr

/-- Art. 6(2) and Annex VI (as derived from Art. 2(l)): the categories under which material from
    each type of basic material may be marketed. -/
def annexVI : BasicType → Category → Bool
  | .seedSource, c => c == .sourceIdentified
  | .stand, c => c != .qualified
  | .seedOrchard, c | .parentsOfFamily, c | .clone, c | .clonalMixture, c =>
      c == .qualified || c == .tested

/-- Art. 2(l)(i) and Annex VI: a seed source yields only source-identified material. -/
theorem seedSource_only_sourceIdentified (c : Category) :
    annexVI .seedSource c = true ↔ c = .sourceIdentified := by
  cases c <;> decide

/-- Art. 2(l)(ii) and Annex VI: selected material comes only from stands. -/
theorem selected_only_stand (b : BasicType) (h : annexVI b .selected = true) : b = .stand := by
  revert h; cases b <;> decide

/-- Art. 2(l)(i) and Annex VI: source-identified material comes from seed sources or stands. -/
theorem sourceIdentified_iff (b : BasicType) :
    annexVI b .sourceIdentified = true ↔ b = .seedSource ∨ b = .stand := by
  cases b <;> decide

/-- Art. 2(l)(iv) and Annex VI: every type except a seed source may yield tested material. -/
theorem tested_iff (b : BasicType) : annexVI b .tested = true ↔ b ≠ .seedSource := by
  cases b <;> decide

/-- Art. 2(l)(iii) and Annex VI: a stand never yields qualified material. -/
theorem stand_not_qualified : annexVI .stand .qualified = false := rfl

/-- Annex VI: material from every type of basic material can be marketed under some category. -/
theorem every_type_marketable (b : BasicType) : ∃ c, annexVI b c = true := by
  cases b
  · exact ⟨.sourceIdentified, rfl⟩
  · exact ⟨.sourceIdentified, rfl⟩
  all_goals exact ⟨.tested, rfl⟩

/-- Art. 4(3)(b): basic material for the selected, qualified and tested categories is
    re-inspected at regular intervals. -/
def needsReinspection (c : Category) : Bool := c != .sourceIdentified

/-- Art. 9(1): regions of provenance are demarcated for the source-identified and selected
    categories. -/
def needsRegionOfProvenance (c : Category) : Bool :=
  c == .sourceIdentified || c == .selected

/-! ## Approval of basic material (Arts. 4, 5) -/

/-- Art. 4(2)(a), (4), (5): the basis on which basic material is approved. -/
inductive Basis where
  /-- Art. 4(2)(a): meets Annexes II, III, IV or V as appropriate. -/
  | annex
  /-- Art. 4(5): provisional approval for the tested category, from the given date. -/
  | provisional (since : Date)
  /-- Art. 4(4): conservation of genetic resources, once specific conditions are established. -/
  | conservation (conditionsEstablished : Bool)
  /-- No basis. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 4(5): day number of the last day of a provisional approval (ten years, Reg. 1182/71). -/
def provisionalLastDay (since : Date) : Nat := (Period.years 10).lastDay since

/-- Art. 4(5): the last day of provisional approval is the same date ten years later. -/
theorem provisionalLastDay_eq (since : Date) :
    provisionalLastDay since = (since.addMonths 120).toDays := rfl

/-- Art. 4(2)(a), (4), (5): whether the basis supports approval for category `c` on `now`. -/
def Basis.valid (c : Category) (now : Date) : Basis → Bool
  | .annex => true
  | .provisional d => c == .tested && decide (d ≤ now) && decide (now.toDays ≤ provisionalLastDay d)
  | .conservation e => e
  | .none => false

/-- Art. 4(5): provisional approval is only for the tested category. -/
theorem provisional_only_tested {c : Category} {now d : Date}
    (h : (Basis.provisional d).valid c now = true) : c = .tested := by
  simp [Basis.valid] at h
  exact h.1.1

/-- Art. 4(5): provisional approval lapses after ten years. -/
theorem provisional_lapses (c : Category) (now d : Date) (h : provisionalLastDay d < now.toDays) :
    (Basis.provisional d).valid c now = false := by
  have h' : ¬ now.toDays ≤ provisionalLastDay d := Nat.not_le.mpr h
  simp [Basis.valid, h']

/-- Art. 4(2)(a) and 4(5): approval on the Annex basis does not lapse with time. -/
theorem annex_basis_valid (c : Category) (now : Date) : Basis.annex.valid c now = true := rfl

/-- Art. 4 and 5: the approval of a unit of basic material. -/
structure Approval where
  /-- Art. 2(c): type of basic material. -/
  basicType : BasicType
  /-- Art. 4(2)(a): category for which it is approved. -/
  category : Category
  /-- Art. 4(2)(a): approved by an official body. -/
  byOfficialBody : Bool
  /-- Art. 4(2)(b), 10(1): unique register reference of the unit of approval. -/
  registerRef : Option Nat
  /-- Art. 4(2)(a), (4), (5): basis of approval. -/
  basis : Basis
  /-- Art. 4(3)(a): the requirements are still met (otherwise approval is withdrawn). -/
  stillMet : Bool
  /-- Art. 5(1): the basic material is a genetically modified organism. -/
  gm : Bool
  /-- Art. 5(1): safe for human health and the environment. -/
  gmSafe : Bool
  /-- Art. 5(2)(b): authorised under Directive 90/220/EEC (or the Regulation referred to). -/
  gmAuthorised : Bool
  deriving Repr

/-- Art. 4(1) to (5) and Art. 5: whether the basic material is approved on `now`. -/
def Approval.approved (a : Approval) (now : Date) : Bool :=
  a.byOfficialBody && a.registerRef.isSome && annexVI a.basicType a.category && a.stillMet &&
    a.basis.valid a.category now && (!a.gm || (a.gmSafe && a.gmAuthorised))

/-- Art. 4(3)(a): basic material no longer meeting the requirements is not approved. -/
theorem withdrawn_not_approved (a : Approval) (now : Date) (h : a.stillMet = false) :
    a.approved now = false := by
  simp [Approval.approved, h]

/-- Art. 4(2)(b): no approval without a unique register reference. -/
theorem no_ref_not_approved (a : Approval) (now : Date) (h : a.registerRef = none) :
    a.approved now = false := by
  simp [Approval.approved, h]

/-- Art. 5(1), (2)(b): genetically modified basic material is approved only if safe and
    authorised. -/
theorem gm_approved {a : Approval} {now : Date} (h : a.approved now = true) (hg : a.gm = true) :
    a.gmSafe = true ∧ a.gmAuthorised = true := by
  simp [Approval.approved, hg] at h
  exact ⟨h.2.1, h.2.2⟩

/-- Art. 4(2)(a) and Annex VI: an approval is always for a category the type of basic material
    allows. -/
theorem approved_annexVI {a : Approval} {now : Date} (h : a.approved now = true) :
    annexVI a.basicType a.category = true := by
  simp [Approval.approved] at h
  exact h.1.1.1.2

/-- Annex V(4): day number by which a claim of superiority based on an early assessment must be
    re-examined (at most ten years). -/
def reexaminationDue (assessed : Date) : Nat := (Period.years 10).lastDay assessed

/-! ## National register and national list (Art. 10) -/

/-- Art. 2(d), (e), 10(2)(i), 13(1)(h): the origin statement. -/
inductive Origin where
  | autochthonous
  | nonAutochthonous
  | unknown
  deriving DecidableEq, Repr

/-- Art. 10(2)(e), 13(1)(f): register reference of a unit of approval, or the identity code of a
    region of provenance. -/
inductive Ref where
  | unit (n : Nat)
  | region (code : Nat)
  deriving DecidableEq, Repr

/-- Art. 10(2)(e), 13(3)(d): whether the reference is a region code. -/
def Ref.isRegion : Ref → Bool
  | .region _ => true
  | .unit _ => false

/-- Art. 10(2)(f): the location particulars given. -/
inductive Location where
  /-- Region of provenance and latitudinal and longitudinal range. -/
  | regionAndRange
  /-- Region of provenance and a position by latitude and longitude. -/
  | regionAndPosition
  /-- Exact geographical positions where the basic material is maintained. -/
  | exactPositions
  deriving DecidableEq, Repr

/-- Art. 10(2)(f)(i) to (iv): the location particulars allowed for each category. -/
def locationOk : Category → Location → Bool
  | .sourceIdentified, l => l == .regionAndRange
  | .selected, l => l == .regionAndPosition || l == .regionAndRange
  | .qualified, l | .tested, l => l == .exactPositions

/-- Art. 10(2): an entry of the national list. -/
structure ListEntry where
  /-- (a) botanical name. -/
  species : Species
  /-- (b) category. -/
  category : Category
  /-- (d) type of basic material. -/
  basicType : BasicType
  /-- (e) register reference or region code. -/
  ref : Ref
  /-- (f) location particulars. -/
  location : Location
  /-- (h) area in hectares, for seed sources, stands and seed orchards. -/
  areaHa : Option Nat
  /-- (i) origin. -/
  origin : Origin
  /-- (j) whether genetically modified (tested category). -/
  gmStated : Option Bool
  deriving Repr

/-- Art. 10(2)(h): the area is given for seed sources, stands and seed orchards. -/
def BasicType.hasArea : BasicType → Bool
  | .seedSource | .stand | .seedOrchard => true
  | _ => false

/-- Art. 10(2): whether a national list entry gives the required particulars. -/
def ListEntry.ok (e : ListEntry) : Bool :=
  e.species.listed && annexVI e.basicType e.category && locationOk e.category e.location &&
    (!e.ref.isRegion || needsRegionOfProvenance e.category) &&
    (e.basicType.hasArea == e.areaHa.isSome) &&
    ((e.category == .tested) == e.gmStated.isSome)

/-- Art. 10(2): summarisation by region of provenance is permitted only for the source-identified
    and selected categories. -/
theorem region_summary_only_lower {e : ListEntry} (h : e.ok = true) (hr : e.ref.isRegion = true) :
    e.category = .sourceIdentified ∨ e.category = .selected := by
  simp [ListEntry.ok, hr, needsRegionOfProvenance] at h
  exact h.1.1.2

/-- Art. 10(2)(f)(iii), (iv): qualified and tested units give exact positions. -/
theorem qualified_exact {e : ListEntry} (h : e.ok = true) (hc : e.category = .qualified) :
    e.location = .exactPositions := by
  simp [ListEntry.ok, hc, locationOk] at h
  exact h.1.1.1.2

/-! ## Lot identity, mixing and the master certificate (Arts. 12, 13) -/

/-- Art. 13(1): the identity of a lot of reproductive material. -/
structure LotId where
  /-- (a) master certificate number. -/
  certificate : Nat
  /-- (b) botanical name. -/
  species : Species
  /-- (c) category. -/
  category : Category
  /-- (e) type of basic material. -/
  basicType : BasicType
  /-- (f) register reference or region code. -/
  ref : Ref
  /-- (g) region of provenance (source-identified and selected). -/
  region : Option Nat
  /-- (h) origin. -/
  origin : Origin
  /-- (i) years of ripening, for seed units (Art. 13(3)(f) for several years). -/
  years : List Nat
  /-- Art. 13(2), 14(1)(e): vegetatively propagated. -/
  vegetative : Bool
  /-- (k) genetically modified. -/
  gm : Bool
  deriving Repr

/-- Art. 13(1)(f), (g) and Art. 9: the identity is consistent with Annex VI, the region of
    provenance is given where required and a region code replaces the reference only for the
    source-identified and selected categories. -/
def LotId.wellFormed (l : LotId) : Bool :=
  annexVI l.basicType l.category && (!needsRegionOfProvenance l.category || l.region.isSome) &&
    (!l.ref.isRegion || needsRegionOfProvenance l.category)

/-- Art. 13(3)(e): both lots come from the same unit of approval. -/
def sameUnit (a b : LotId) : Bool :=
  match a.ref, b.ref with
  | .unit m, .unit n => m == n
  | _, _ => false

/-- Art. 13(3)(a): mixing within a single region of provenance, within the source-identified or
    within the selected category. -/
def mixWithinRegion (a b : LotId) : Bool :=
  a.species == b.species && a.category == b.category && needsRegionOfProvenance a.category &&
    a.region.isSome && a.region == b.region

/-- Art. 13(3)(e): mixing of material from a single unit of approval from different years. -/
def mixSameUnit (a b : LotId) : Bool :=
  sameUnit a b && a.species == b.species && a.category == b.category &&
    a.basicType == b.basicType

/-- Art. 13(3)(c): origin of a mixture; non-autochthonous with unknown gives unknown. Other
    mixtures of different origins are not provided for (assumption: `none`). -/
def mixOrigin : Origin → Origin → Option Origin
  | .autochthonous, .autochthonous => some .autochthonous
  | .nonAutochthonous, .nonAutochthonous => some .nonAutochthonous
  | .unknown, .unknown => some .unknown
  | .nonAutochthonous, .unknown => some .unknown
  | .unknown, .nonAutochthonous => some .unknown
  | _, _ => none

/-- Art. 13(3)(c): the origin of a mixture does not depend on the order of the lots. -/
theorem mixOrigin_comm (o p : Origin) : mixOrigin o p = mixOrigin p o := by
  cases o <;> cases p <;> rfl

/-- Art. 13(3)(c), counterexample: autochthonous with non-autochthonous material has no origin
    rule. -/
theorem mixOrigin_auto_non : mixOrigin .autochthonous .nonAutochthonous = none := rfl

/-- Art. 13(3)(b): mixing a seed source and a stand gives material derived from a seed source. -/
def mixBasicType (a b : LotId) : BasicType :=
  if a.basicType == b.basicType then a.basicType else .seedSource

/-- Art. 13(3) and 12(3): the mixed lot, with new certificate `cert`, or `none` if the mixing is
    not provided for. -/
def mix (a b : LotId) (cert : Nat) : Option LotId :=
  if mixWithinRegion a b || mixSameUnit a b then
    match mixOrigin a.origin b.origin with
    | some o =>
      some { a with
        certificate := cert
        basicType := mixBasicType a b
        ref := if sameUnit a b then a.ref else .region (a.region.getD 0)
        origin := o
        years := a.years ++ b.years
        vegetative := a.vegetative || b.vegetative
        gm := a.gm || b.gm }
    | none => none
  else none

/-- Art. 13(3): a mixture keeps the category of its components. -/
theorem mix_category {a b c : LotId} {n : Nat} (h : mix a b n = some c) :
    c.category = a.category := by
  unfold mix at h
  split at h
  · split at h
    · simp only [Option.some.injEq] at h
      subst h
      rfl
    · simp at h
  · simp at h

/-- Art. 13(3)(a), (e): qualified and tested material is mixed only within a single unit of
    approval. -/
theorem mix_qualified_same_unit {a b c : LotId} {n : Nat} (h : mix a b n = some c)
    (hc : needsRegionOfProvenance a.category = false) : sameUnit a b = true := by
  unfold mix at h
  split at h
  · rename_i hm
    simp [mixWithinRegion, hc, mixSameUnit] at hm
    exact hm.1.1.1
  · simp at h

/-- Art. 13(3)(b): within the source-identified category, a seed source mixed with a stand gives
    material derived from a seed source. -/
theorem mix_seedSource_stand (a b : LotId) (ha : a.basicType = .seedSource)
    (hb : b.basicType = .stand) : mixBasicType a b = .seedSource := by
  simp [mixBasicType, ha, hb]

/-- Art. 12: the event that calls for a certificate. -/
inductive CertEvent where
  /-- Art. 12(1): after harvesting. -/
  | harvest
  /-- Art. 12(2): subsequent vegetative propagation under Art. 13(2). -/
  | vegetativePropagation
  /-- Art. 12(3): mixing under Art. 13(3)(a), (b), (c) or (e). -/
  | mixing
  deriving DecidableEq, Repr

/-- Art. 12: the kind of document issued. -/
inductive CertDocument where
  | masterCertificate
  | otherDocument
  deriving DecidableEq, Repr

/-- Art. 12(1) to (3): whether a document is acceptable for an event. -/
def acceptableDocument : CertEvent → CertDocument → Bool
  | .harvest, d => d == .masterCertificate
  | .vegetativePropagation, d => d == .masterCertificate
  | .mixing, _ => true

/-- Art. 13(2): subsequent vegetative propagation of a single unit is possible for the selected,
    qualified and tested categories. -/
def vegetativePropagationAllowed (c : Category) : Bool := c != .sourceIdentified

/-! ## Labels (Arts. 14, 15) -/

/-- Art. 14(6): label colours. -/
inductive Colour where
  | yellow
  | green
  | pink
  | blue
  deriving DecidableEq, Repr

/-- Art. 14(6): colour of a coloured label or document by category. -/
def labelColour : Category → Colour
  | .sourceIdentified => .yellow
  | .selected => .green
  | .qualified => .pink
  | .tested => .blue

/-- Art. 14(6): different categories have different colours. -/
theorem labelColour_injective {c d : Category} (h : labelColour c = labelColour d) : c = d := by
  revert h; cases c <;> cases d <;> decide

/-- Art. 14(2): seed information. -/
structure SeedInfo where
  /-- (a) pure seed, by weight, basis points. -/
  pureBp : Nat
  /-- (a) other seed, by weight, basis points. -/
  otherSeedBp : Nat
  /-- (a) inert matter, by weight, basis points. -/
  inertBp : Nat
  /-- (b) germination (or viability) of the pure seed, basis points. -/
  germinationBp : Option Nat
  /-- (c) weight of 1 000 pure seeds, in milligrams. -/
  thousandSeedMg : Nat
  /-- (d) germinable (or viable) seeds per kilogram. -/
  perKg : Option Nat
  deriving Repr

/-- Art. 14(1): the supplier's label or document. -/
structure SupplierLabel where
  /-- Art. 13(1): lot identity. -/
  lot : LotId
  /-- (a) master certificate numbers or other document. -/
  certificates : List Nat
  /-- (b) name of supplier. -/
  supplier : String
  /-- (c) quantity supplied. -/
  quantity : Nat
  /-- (d) the words "provisionally approved". -/
  provisionallyApproved : Bool
  /-- Art. 14(2): seed information. -/
  seed : Option SeedInfo
  /-- Art. 14(5): EC classification number (Populus parts of plants). -/
  populusClassNo : Option String
  /-- Art. 14(7): genetically modified basic material indicated. -/
  gmIndicated : Bool
  /-- Art. 18(1): statement that the material satisfies less stringent requirements. -/
  lessStringent : Bool
  /-- Art. 14(6): colour, if a coloured label is used. -/
  colour : Option Colour
  deriving Repr

/-- Art. 2(b): forms of reproductive material. -/
inductive Form where
  | seedUnit
  | partsOfPlants
  | plantingStock
  deriving DecidableEq, Repr

/-- Art. 14: facts that decide what the label must contain. -/
structure LabelContext where
  /-- Art. 2(b): form of the material. -/
  form : Form
  /-- Art. 14(1)(d): basic material approved under Art. 4(5). -/
  provisionalBasis : Bool
  /-- Art. 18(1): marketed under a supply-difficulty authorisation. -/
  art18 : Bool
  /-- Art. 14(4): small quantity of seed. -/
  smallQuantity : Bool
  /-- Art. 14(3): germination examination pending, marketing authorised to the first buyer. -/
  germinationPendingToFirstBuyer : Bool
  deriving Repr

/-- Art. 14(2)(b), (d), (3), (4): germination figures may be missing only for small quantities or
    for marketing to the first buyer while the examination is pending. -/
def seedInfoOk (ctx : LabelContext) (s : SeedInfo) : Bool :=
  s.pureBp + s.otherSeedBp + s.inertBp == 10000 && s.thousandSeedMg > 0 &&
    ((s.germinationBp.isSome && s.perKg.isSome) || ctx.smallQuantity ||
      ctx.germinationPendingToFirstBuyer)

/-- Art. 14 and 18(1): whether the supplier's label or document is complete. -/
def labelOk (ctx : LabelContext) (l : SupplierLabel) : Bool :=
  !l.certificates.isEmpty && l.supplier != "" && l.quantity > 0 &&
    (!(ctx.provisionalBasis && l.lot.category == .tested) || l.provisionallyApproved) &&
    (!l.lot.gm || l.gmIndicated) &&
    (!ctx.art18 || l.lessStringent) &&
    (!(ctx.form == .partsOfPlants && l.lot.species.isPopulus) || l.populusClassNo.isSome) &&
    (match l.colour with
      | some c => c == labelColour l.lot.category
      | none => true) &&
    (ctx.form != .seedUnit ||
      match l.seed with
      | some s => seedInfoOk ctx s
      | none => false)

/-- Art. 14(6): a coloured label of the wrong colour is not compliant. -/
theorem wrong_colour {ctx : LabelContext} {l : SupplierLabel} {c : Colour}
    (hc : l.colour = some c) (hw : c ≠ labelColour l.lot.category) : labelOk ctx l = false := by
  simp [labelOk, hc, hw]

/-- Art. 14(7): material from genetically modified basic material must say so. -/
theorem gm_must_be_indicated {ctx : LabelContext} {l : SupplierLabel}
    (hg : l.lot.gm = true) (hi : l.gmIndicated = false) : labelOk ctx l = false := by
  simp [labelOk, hg, hi]

/-- Art. 14(2): seed units need the seed information. -/
theorem seed_needs_info {ctx : LabelContext} {l : SupplierLabel}
    (hf : ctx.form = .seedUnit) (hs : l.seed = none) : labelOk ctx l = false := by
  simp [labelOk, hf, hs]

/-- Art. 15: seed units are marketed only in sealed packages. -/
def packagingOk (f : Form) (sealed : Bool) : Bool := f != .seedUnit || sealed

/-! ## Annex VII -/

/-- Annex VII Part A: species purity of a fruit or seed lot, at least 99 %, or stated for closely
    related species other than artificial hybrids. -/
def speciesPurityOk (s : Species) (purityBp : Nat) (closelyRelated stated : Bool) : Bool :=
  purityBp ≥ 9900 || (closelyRelated && !s.artificialHybrid && stated)

/-- Annex VII Part A: species purity is monotone. -/
theorem speciesPurity_mono {s : Species} {p q : Nat} {cr st : Bool} (hpq : p ≤ q)
    (h : speciesPurityOk s p cr st = true) : speciesPurityOk s q cr st = true := by
  unfold speciesPurityOk at *
  by_cases hp : p ≥ 9900
  · have : q ≥ 9900 := Nat.le_trans hp hpq
    simp [this]
  · simp [hp] at h
    simp [h]

/-- Annex VII Part A(2), counterexample: an artificial hybrid below 99 % cannot rely on a
    statement. -/
theorem hybrid_purity_strict : speciesPurityOk .larixEurolepis 9800 true true = false := rfl

/-- Annex VII Part C(1): a Populus stem cutting. -/
structure StemCutting where
  /-- (a)(i) age of the wood, years. -/
  woodAge : Nat
  /-- (a)(ii) well formed buds. -/
  buds : Nat
  /-- (b) length, centimetres. -/
  lengthCm : Nat
  /-- (a)(iii), (iv) necroses, harmful organisms, desiccation, overheating, mould or decay. -/
  defects : Bool
  deriving Repr

/-- Annex VII Part C(1)(a), (b): fair marketable quality of a stem cutting (the diameter table is
    not modelled). -/
def StemCutting.ok (s : StemCutting) : Bool :=
  s.woodAge ≤ 2 && s.buds ≥ 2 && s.lengthCm ≥ 20 && !s.defects

/-- Annex VII Part C(2): a Populus set. -/
structure PopulusSet where
  /-- (a) age of the wood, years. -/
  woodAge : Nat
  /-- (a) well formed buds. -/
  buds : Nat
  /-- (a) necroses, damage, desiccation, injuries, multiple stems, excessive curvature. -/
  defects : Bool
  deriving Repr

/-- Annex VII Part C(2)(a): fair marketable quality of a set (size classes not modelled). -/
def PopulusSet.ok (s : PopulusSet) : Bool := s.woodAge ≤ 3 && s.buds ≥ 5 && !s.defects

/-- Annex VII Part C: a set may have older wood than a stem cutting, but needs more buds. -/
theorem set_vs_cutting : (StemCutting.ok ⟨3, 5, 30, false⟩) = false ∧
    (PopulusSet.ok ⟨3, 5, false⟩) = true ∧ (PopulusSet.ok ⟨2, 4, false⟩) = false :=
  ⟨rfl, rfl, rfl⟩

/-- Annex VII Part E: at least 95 % of each lot of planting stock for end users in Mediterranean
    regions is of fair marketable quality. -/
def mediterraneanLotOk (fair total : Nat) : Bool := fair * 100 ≥ total * 95

/-- Annex VII Part E: more plants of fair marketable quality never hurt. -/
theorem mediterranean_mono {f g t : Nat} (h : f ≤ g) (hf : mediterraneanLotOk f t = true) :
    mediterraneanLotOk g t = true := by
  unfold mediterraneanLotOk at *
  simp only [decide_eq_true_eq] at *
  omega

/-! ## Marketing (Arts. 3, 6, 8, 15, 17) -/

/-- Art. 6(1)(a) to (d): whether category `c` may be marketed for the species, given whether the
    material is vegetatively reproduced, mass propagated from seeds and genetically modified. -/
def categoryPermitted (s : Species) (vegetative massFromSeed gm : Bool) (c : Category) : Bool :=
  (!s.artificialHybrid || c != .sourceIdentified) &&
    (!vegetative || (c != .sourceIdentified && (c != .selected || massFromSeed))) &&
    (!gm || c == .tested)

/-- Art. 6(1)(d): genetically modified material only as tested. -/
theorem gm_only_tested {s : Species} {v m : Bool} {c : Category}
    (h : categoryPermitted s v m true c = true) : c = .tested := by
  simp [categoryPermitted] at h
  exact h.2

/-- Art. 6(1): the tested category is always permitted. -/
theorem tested_permitted (s : Species) (v m g : Bool) : categoryPermitted s v m g .tested = true := by
  cases v <;> cases g <;> simp [categoryPermitted]

/-- Art. 6(1)(b): artificial hybrids are never source-identified. -/
theorem hybrid_not_sourceIdentified {s : Species} (h : s.artificialHybrid = true) (v m g : Bool) :
    categoryPermitted s v m g .sourceIdentified = false := by
  simp [categoryPermitted, h]

/-- Art. 6(1)(c): vegetatively reproduced selected material needs mass propagation from seeds. -/
theorem vegetative_selected (s : Species) (g : Bool) :
    categoryPermitted s true false g .selected = false := by
  simp [categoryPermitted]

/-- Art. 6(1)(d): genetic modification only narrows the permitted categories. -/
theorem categoryPermitted_gm_le {s : Species} {v m : Bool} {c : Category}
    (h : categoryPermitted s v m true c = true) : categoryPermitted s v m false c = true := by
  simp [categoryPermitted] at *
  exact h.1

/-- Art. 3(3), (4), 6(5): the purpose for which the material is shown to be intended. -/
inductive Purpose where
  | forestry
  /-- Art. 3(3) (planting stock, parts of plants) and 6(5)(b) (seed units). -/
  | nonForestry
  /-- Art. 3(4): export or re-export to third countries. -/
  | export
  /-- Art. 6(5)(a): tests, scientific purposes, selection work or genetic conservation. -/
  | testsOrConservation
  deriving DecidableEq, Repr

/-- Art. 3 and Art. 6: a consignment offered for marketing. -/
structure Consignment where
  /-- Art. 13(1): lot identity. -/
  lot : LotId
  /-- Art. 2(b): form. -/
  form : Form
  /-- Art. 3(3), (4), 6(5): purpose. -/
  purpose : Purpose
  /-- Art. 4(1): derived from approved basic material. -/
  approvedBasic : Bool
  /-- Art. 6(1): meets the category annex (II to V). -/
  meetsCategoryAnnex : Bool
  /-- Art. 6(1)(c): mass propagated from seeds. -/
  massFromSeed : Bool
  /-- Art. 6(4): supplier officially registered. -/
  supplierRegistered : Bool
  /-- Art. 6(3): Annex VII met. -/
  annexVIIOk : Bool
  /-- Art. 15: sealed package. -/
  sealed : Bool
  /-- Art. 14: label complete (see `labelOk`). -/
  labelComplete : Bool
  /-- Art. 6(5): Member State authorisation for appropriate quantities. -/
  art65Authorised : Bool
  /-- Art. 6(7): authorisation for material not meeting all category requirements. -/
  art67Authorised : Bool
  /-- Art. 18(1): supply-difficulty authorisation in force (see `art18Active`). -/
  art18 : Bool
  /-- Art. 8, 17(2), (4): marketing to the end user prohibited by the Member State. -/
  endUserProhibited : Bool
  deriving Repr

/-- Art. 3(2), (3), (4): whether the Directive's marketing rules apply. -/
def inScope (x : Consignment) : Bool :=
  x.lot.species.listed && x.purpose != .export &&
    !(x.purpose == .nonForestry && x.form != .seedUnit)

/-- Art. 3 to 18: reasons for refusing marketing. -/
inductive Refusal where
  | notAuthorised
  | supplierNotRegistered
  | basicMaterialNotApproved
  | notInAnnexVI
  | categoryNotPermitted
  | categoryRequirements
  | annexVII
  | notSealed
  | label
  | prohibited
  deriving DecidableEq, Repr

/-- Art. 4 to 17: the first reason why forestry material may not be marketed, if any. -/
def forestryRefusal (x : Consignment) : Option Refusal :=
  if x.supplierRegistered = false then some .supplierNotRegistered
  else if x.approvedBasic = false then some .basicMaterialNotApproved
  else if annexVI x.lot.basicType x.lot.category = false then some .notInAnnexVI
  else if categoryPermitted x.lot.species x.lot.vegetative x.massFromSeed x.lot.gm x.lot.category
      = false then some .categoryNotPermitted
  else if (x.meetsCategoryAnnex || x.art67Authorised || x.art18) = false then
    some .categoryRequirements
  else if (x.annexVIIOk || x.art18) = false then some .annexVII
  else if packagingOk x.form x.sealed = false then some .notSealed
  else if x.labelComplete = false then some .label
  else if x.endUserProhibited then some .prohibited
  else none

/-- Arts. 3, 6 and 17: outcome of a marketing check. -/
inductive Verdict where
  /-- Art. 3: the Directive's measures do not apply. -/
  | outOfScope
  | permitted
  | refused (r : Refusal)
  deriving DecidableEq, Repr

/-- Arts. 3 to 18: whether the consignment may be marketed. -/
def verdict (x : Consignment) : Verdict :=
  if inScope x = false then .outOfScope
  else match x.purpose with
    | .forestry =>
      match forestryRefusal x with
      | none => .permitted
      | some r => .refused r
    | _ => if x.art65Authorised then .permitted else .refused .notAuthorised

/-- Art. 3(4): material for export to third countries is outside the Directive. -/
theorem export_outOfScope (x : Consignment) (h : x.purpose = .export) :
    verdict x = .outOfScope := by
  simp [verdict, inScope, h]

/-- Helper for Art. 6: what a forestry consignment without refusal satisfies. -/
theorem forestryRefusal_none {x : Consignment} (h : forestryRefusal x = none) :
    x.supplierRegistered = true ∧ x.approvedBasic = true ∧
      annexVI x.lot.basicType x.lot.category = true ∧
      categoryPermitted x.lot.species x.lot.vegetative x.massFromSeed x.lot.gm x.lot.category
        = true := by
  unfold forestryRefusal at h
  repeat' split at h
  all_goals simp_all

/-- Art. 6(1)(d): permitted forestry material that is genetically modified is tested. -/
theorem permitted_gm_tested {x : Consignment} (hv : verdict x = .permitted)
    (hp : x.purpose = .forestry) (hg : x.lot.gm = true) : x.lot.category = .tested := by
  unfold verdict at hv
  rw [hp] at hv
  split at hv
  · simp at hv
  · simp only at hv
    split at hv
    · rename_i hr
      have := (forestryRefusal_none hr).2.2.2
      rw [hg] at this
      exact gm_only_tested this
    · simp at hv

/-- Art. 6(4): an unregistered supplier may not market forestry material. -/
theorem unregistered_refused (x : Consignment) (hs : inScope x = true)
    (hp : x.purpose = .forestry) (hr : x.supplierRegistered = false) :
    verdict x = .refused .supplierNotRegistered := by
  simp [verdict, hs, hp, forestryRefusal, hr]

/-- Art. 8 and 17(4): a Member State restricting the approval of source-identified basic material
    may prohibit marketing such material to the end user. -/
def mayProhibitEndUser (restrictsArt8 : Bool) (c : Category) : Bool :=
  restrictsArt8 && c == .sourceIdentified

/-! ## Supply difficulties (Art. 18) and imports (Art. 19) -/

/-- Art. 18(1): a Commission authorisation for temporary supply difficulties. -/
structure SupplyDerogation where
  /-- Affected Member States that requested it. -/
  requestingAffected : Nat
  /-- Temporary difficulties in the general supply to the end user. -/
  temporary : Bool
  /-- The difficulties can be overcome within the Community. -/
  overcomableInCommunity : Bool
  /-- Authorised by the Commission (Art. 26(2) procedure). -/
  commissionAuthorised : Bool
  /-- First day of the period set by the Commission. -/
  periodFrom : Date
  /-- Last day of the period set by the Commission. -/
  periodUntil : Date
  deriving Repr

/-- Art. 18(1): whether material satisfying less stringent requirements may be approved for
    marketing on `now`. -/
def art18Active (d : SupplyDerogation) (now : Date) : Bool :=
  d.requestingAffected ≥ 1 && d.temporary && !d.overcomableInCommunity &&
    d.commissionAuthorised && decide (d.periodFrom ≤ now) && decide (now ≤ d.periodUntil)

/-- Art. 18(1): without a request from an affected Member State there is no derogation. -/
theorem art18_needs_request (d : SupplyDerogation) (now : Date) (h : d.requestingAffected = 0) :
    art18Active d now = false := by
  simp [art18Active, h]

/-- Art. 18(1): the derogation applies only within the period set by the Commission. -/
theorem art18_within_period {d : SupplyDerogation} {now : Date} (h : art18Active d now = true) :
    d.periodFrom ≤ now ∧ now ≤ d.periodUntil := by
  simp [art18Active] at h
  exact ⟨h.1.2, h.2⟩

/-- Art. 19: a consignment of third-country material. -/
structure ImportCase where
  /-- Art. 19(1): the Council has decided on equivalence for that country. -/
  councilDecided : Bool
  /-- Art. 19(2): species, type of basic material, category and region covered by the decision. -/
  coveredByCouncil : Bool
  /-- Art. 19(3): the importing Member State is authorised. -/
  memberStateAuthorised : Bool
  /-- Art. 19(3): master certificate or official certificate of the country of origin. -/
  certificate : Bool
  /-- Art. 19(3): records of the consignments from the supplier in the third country. -/
  supplierRecords : Bool
  deriving Repr

/-- Art. 19(1) to (3): whether third-country material may be marketed in the Community. -/
def importAllowed (i : ImportCase) : Bool :=
  if i.councilDecided then i.coveredByCouncil
  else i.memberStateAuthorised && i.certificate && i.supplierRecords

/-- Art. 19(3): before a Council decision, imports need a certificate of the country of origin. -/
theorem interim_needs_certificate {i : ImportCase} (hc : i.councilDecided = false)
    (h : importAllowed i = true) : i.certificate = true := by
  simp [importAllowed, hc] at h
  exact h.1.2

/-- Art. 19(1), (2): after a Council decision, a Member State authorisation does not replace the
    coverage of the decision. -/
theorem council_decision_governs (i : ImportCase) (hc : i.councilDecided = true)
    (hn : i.coveredByCouncil = false) : importAllowed i = false := by
  simp [importAllowed, hc, hn]

/-- Art. 31 of 31999L0105: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art31Addressees : List String := ["Member States"]

end EuLaw.Agriculture.ForestReproductive

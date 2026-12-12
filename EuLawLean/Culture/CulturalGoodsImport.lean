import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Customs.Nomenclature

/-!
# Regulation (EU) 2019/880: introduction and import of cultural goods

Source: Regulation (EU) 2019/880 of the European Parliament and of the Council of 17 April 2019
on the introduction and the import of cultural goods, OJ L 151, 7.6.2019, p. 1,
ELI <http://data.europa.eu/eli/reg/2019/880/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32019R0880>).

## Version used

The original text (CELEX 32019R0880). CELLAR records no amending act and no corrigendum, so the
original text is the text in force on 11 December 2026 (16 articles and one Annex). CELLAR links
no judgment of the Court of Justice to the Regulation; none is cited. Pending proposals were not
checked against their text; none is modelled.

The Regulation complements Directive 2014/60/EU (`Culture/ReturnOfObjects.lean`, return of
objects removed from a Member State) and Regulation (EC) No 116/2009 (export): under Art. 1(2)
it does not apply to goods created or discovered in the customs territory of the Union. The
customs procedures are those of the Union Customs Code, Regulation (EU) No 952/2013; the CN
headings of the Annex are read with `Customs/Nomenclature.lean`.

## Checked figures and rules

* Art. 1(2): goods created or discovered in the customs territory of the Union are outside the
  Regulation.
* Art. 2(2) and (3): "introduction" is any entry into the customs territory under customs
  supervision; "import" is release for free circulation or placing under storage (customs
  warehousing, free zones), specific use (temporary admission, end-use) or inward processing.
  Transit is introduction but not import (recitals 25 and 37).
* Art. 3(1): introduction of Part A goods removed from the country where they were created or
  discovered in breach of its laws is prohibited, from 28 December 2020 (Art. 16(2)(a)).
* Art. 3(2): import of Part B and Part C goods needs an import licence (Art. 4) or an importer
  statement (Art. 5).
* Art. 3(4): Art. 3(2) does not apply to (a) returned goods, (b) safekeeping by a public
  authority, (c) temporary admission for education, science, conservation, restoration,
  exhibition, digitisation, performing arts, academic research or museum cooperation.
* Art. 3(5): temporary admission for presentation at a commercial art fair: no licence, an
  importer statement instead; a later placement under another import procedure needs a licence.
* Art. 3(8) and the Annex: supplementary unit "number of items (p/st)".
* Annex Part A: twelve categories (a) to (l); (e) antiquities and (l) furniture "more than one
  hundred years old".
* Annex Part B: categories (c) archaeological finds and (d) dismembered monuments, ex 9705 and
  ex 9706, **more than 250 years old**, whatever the value.
* Annex Part C: categories (a), (b), (e), (f), (g)(i) to (iv), (h), (i), more than 200 years
  old, customs value **EUR 18 000 or more per item**, with the CN headings of each row.
* Art. 4(1): the licence is issued by the Member State where the goods are first placed under
  an import procedure; Art. 4(2): valid throughout the Union; Art. 4(3): not evidence of licit
  provenance or ownership.
* Art. 4(4) and Art. 5(2) second subparagraph: evidence of lawful export from the country of
  creation or discovery, or, by derogation, from the last country where the goods were located
  for more than five years for purposes other than temporary use, transit, re-export or
  transhipment, where the country of origin cannot be reliably determined or the goods left it
  before 24 April 1972.
* Art. 4(5): export certificates or licences where the country had them at the time.
* Art. 4(6): request for missing information within 21 days of receipt; Art. 4(7): decision
  within 90 days of receipt of the complete application, four mandatory rejection grounds.
* Art. 4(8) to (10): reasons and appeal information, disclosure of a previous rejection,
  notification of a rejection to the other Member States.
* Art. 5(1) and (2): importer statement through the electronic system: signed declaration and
  standardised document.
* Art. 6: Member States may restrict the competent customs offices.
* Art. 8(2): implementing acts by 28 June 2021; Art. 9: the system operational at the latest
  four years after the entry into force of the first of them.
* Art. 10(4): personal data kept 20 years from the date obtained, then erased.
* Art. 11: penalties notified by 28 December 2020 (Art. 3(1)) and by 28 June 2025 (others).
* Art. 14(1): six months to answer a questionnaire; Art. 14(2): report within three years of
  application in its entirety, then every five years; Art. 14(3): progress reports from
  28 June 2020 every 12 months until the system is established.
* Art. 15: in force on the twentieth day following publication (7 June 2019), 27 June 2019.
* Art. 16: applies from entry into force; Art. 3(1) from 28 December 2020; Art. 3(2) to (5),
  (7) and (8), Art. 4(1) to (10), Art. 5(1) and (2) and Art. 8(1) from the date the electronic
  system becomes operational, at the latest from 28 June 2025.

## Not modelled

Art. 1(1) (purpose), Art. 2(4) and (5) (holder of the goods, competent authorities), Art. 3(3)
(presentation under Art. 163 UCC and in free zones), Art. 3(7) (without prejudice to Art. 215
TFEU measures), Art. 8(1) second subparagraph (fallback means), Art. 11 first paragraph (content
of penalties), Arts. 3(6), 4(11), 4(12), 5(3), 8(2)(a) and (b) (implementing acts and publication
of authorities), Art. 7 (administrative cooperation), Art. 10(1) to (3) (controllers, purpose limitation, access),
Art. 12 (training for third countries), Art. 13 (committee procedure). The content of the
implementing acts (Implementing Regulation adopted under Art. 8(2)) was not read; the date on
which the system became operational, published in the C series under Art. 16(2)(b), was not read
either and is a parameter.

## Assumptions

* Age is given as completed years at the date of the customs declaration (the Annex sets no
  reference date). "More than 250 years" and "more than 200 years" are strict; "EUR 18 000 or
  more" is inclusive. Amounts are in cents (1 800 000).
* An item can match several Annex categories (the Annex gives no tie-break); the strictest
  document applies: a licence if any category falls in Part B, otherwise a statement if any
  category falls in Part C.
* The Part A categories are qualitative ("rare", "of special interest"): the classification of
  an item is an input. "Old musical instruments" has no numerical threshold.
* A commercial art fair is not an "exhibition" within Art. 3(4)(c): otherwise Art. 3(5) would
  have no field of application.
* Art. 3(5) concerns goods that would otherwise need a licence or a statement; temporary
  admission for an art fair of goods outside Parts B and C needs no document.
* The CN headings of the Annex are "ex" headings: a matching heading is necessary, not
  sufficient, so they are a consistency check, not a classification rule.
* Art. 4(7) lists when the authority shall reject; the Regulation states no other ground, so a
  complete application with none of the four grounds is modelled as issued. Nothing is deemed
  issued if the 90 days pass without a decision (the text sets no consequence).
* The 21 and 90 days of Art. 4(6) and (7) and the six months of Art. 14(1) are counted with
  Regulation 1182/71 (Arts. 3(4) and 3(5) included), holidays of the Member State as a parameter.
  The Art. 9, 10(4) and 14(2) periods are counted as the same date years later (or the last day
  of the month), without extension.
* Recital 29: where several countries meet the five-year condition, the relevant "last country"
  is the last of them before introduction; the provenance input describes that country.
* "More than five years" in the last country: the stay must end strictly after the same date
  five years after it began.
* Art. 14(3): a progress report falls due on a given date only if the system was not yet
  established on that date.
-/

namespace EuLaw.Culture.CulturalGoodsImport

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 8, 11, 15 and 16) -/

/-- Art. 15: publication in the Official Journal, OJ L 151, 7.6.2019. -/
def publication : Date := ⟨2019, 6, 7⟩

/-- Art. 15: entry into force on the twentieth day following publication. Art. 16(1): the
    Regulation applies from that date, save for Art. 16(2). -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 16(2)(a): Art. 3(1) applies from 28 December 2020. -/
def prohibitionFrom : Date := ⟨2020, 12, 28⟩

/-- Art. 16(2)(b): the latest date from which Art. 3(2) to (5), (7) and (8), Art. 4(1) to (10),
    Art. 5(1) and (2) and Art. 8(1) apply. -/
def latestImportRulesDate : Date := ⟨2025, 6, 28⟩

/-- Art. 16(2)(b): the import rules apply from the date the electronic system of Art. 8 becomes
    operational (`some d`, as published in the C series) or at the latest from 28 June 2025. -/
def importRulesFrom : Option Date → Date
  | none => latestImportRulesDate
  | some d => if d ≤ latestImportRulesDate then d else latestImportRulesDate

/-- Art. 16(2)(b): whether the import rules apply on `d`. -/
def importRulesApply (operational : Option Date) (d : Date) : Bool :=
  decide (importRulesFrom operational ≤ d)

/-- Art. 8(2), second subparagraph: the implementing acts on the electronic system are due by
    28 June 2021. -/
def implementingActsDue : Date := ⟨2021, 6, 28⟩

/-- Art. 9: the electronic system is operational at the latest four years after the entry into
    force of the first implementing act of Art. 8(2) (a parameter). -/
def systemDeadline (firstImplementingActInForce : Date) : Date :=
  firstImplementingActInForce.addMonths 48

/-- Art. 11, second paragraph: penalties for introduction in breach of Art. 3(1) are notified by
    28 December 2020. -/
def penaltiesArt3_1Due : Date := ⟨2020, 12, 28⟩

/-- Art. 11, third paragraph: penalties for other infringements (false statements, false
    information) are notified by 28 June 2025. -/
def penaltiesOtherDue : Date := ⟨2025, 6, 28⟩

/-- Art. 16(2)(b): the import rules never start later than 28 June 2025. -/
theorem importRulesFrom_le (op : Option Date) : importRulesFrom op ≤ latestImportRulesDate := by
  cases op with
  | none => exact Nat.le_refl _
  | some d =>
    simp only [importRulesFrom]
    split
    · assumption
    · exact Nat.le_refl _

/-- Art. 16(2)(b): from 28 June 2025 the import rules apply whatever the state of the system. -/
theorem importRulesApply_from_latest (op : Option Date) {d : Date}
    (h : latestImportRulesDate ≤ d) : importRulesApply op d = true := by
  have h1 : (importRulesFrom op).toDays ≤ latestImportRulesDate.toDays := importRulesFrom_le op
  have h2 : latestImportRulesDate.toDays ≤ d.toDays := h
  exact decide_eq_true (show (importRulesFrom op).toDays ≤ d.toDays by omega)

/-- Art. 16(2)(b): an earlier operational date brings the import rules forward. -/
theorem importRulesFrom_operational {d : Date} (h : d ≤ latestImportRulesDate) :
    importRulesFrom (some d) = d := by
  simp only [importRulesFrom]
  split
  · rfl
  · contradiction

/-! ## The Annex -/

/-- Annex Part A: the categories of cultural goods, (a) to (l), with the four kinds of point (g)
    and the two kinds of point (l). -/
inductive Category where
  /-- (a) rare collections and specimens of fauna, flora, minerals and anatomy; palaeontology. -/
  | naturalHistory
  /-- (b) property relating to history. -/
  | history
  /-- (c) products of archaeological excavations or discoveries, on land or underwater. -/
  | archaeological
  /-- (d) elements of dismembered artistic or historical monuments or archaeological sites
      (including liturgical icons and statues, footnote 1). -/
  | dismembered
  /-- (e) antiquities, such as inscriptions, coins and engraved seals. -/
  | antiquities
  /-- (f) objects of ethnological interest. -/
  | ethnological
  /-- (g)(i) pictures, paintings and drawings produced entirely by hand. -/
  | pictures
  /-- (g)(ii) original works of statuary art and sculpture. -/
  | sculpture
  /-- (g)(iii) original engravings, prints and lithographs. -/
  | engravings
  /-- (g)(iv) original artistic assemblages and montages. -/
  | assemblages
  /-- (h) rare manuscripts and incunabula. -/
  | manuscripts
  /-- (i) old books, documents and publications of special interest. -/
  | oldBooks
  /-- (j) postage, revenue and similar stamps. -/
  | stamps
  /-- (k) archives, including sound, photographic and cinematographic archives. -/
  | archives
  /-- (l) articles of furniture. -/
  | furniture
  /-- (l) old musical instruments. -/
  | musicalInstruments
  deriving DecidableEq, Repr

/-- Annex Part A: whether an item of category `c` aged `age` years falls in Part A. Only (e)
    antiquities and (l) furniture carry an age threshold ("more than one hundred years old"). -/
def Category.inPartA (c : Category) (age : Nat) : Bool :=
  match c with
  | .antiquities => decide (100 < age)
  | .furniture => decide (100 < age)
  | _ => true

/-- Annex Part B: the categories covered by Art. 4 (licence), (c) and (d). -/
def Category.inPartB : Category → Bool
  | .archaeological | .dismembered => true
  | _ => false

/-- Annex Part C: the categories covered by Art. 5 (statement), (a), (b), (e), (f), (g)(i) to
    (iv), (h) and (i). -/
def Category.inPartC : Category → Bool
  | .naturalHistory | .history | .antiquities | .ethnological | .pictures | .sculpture
  | .engravings | .assemblages | .manuscripts | .oldBooks => true
  | _ => false

/-- Annex Part B: "More than 250 years old". -/
def partBMinAge : Nat := 250

/-- Annex Part C: "More than 200 years old". -/
def partCMinAge : Nat := 200

/-- Annex Part C: "EUR 18 000 or more per item" (customs value), in cents. -/
def partCMinValue : Nat := 1800000

/-- Annex Parts B and C, CN column: the (ex) CN headings of each category. Empty for the
    categories in Part A only. -/
def Category.headings : Category → List Nat
  | .naturalHistory | .history | .ethnological => [9705]
  | .archaeological | .dismembered | .oldBooks => [9705, 9706]
  | .antiquities => [9706]
  | .pictures | .assemblages => [9701]
  | .sculpture => [9703]
  | .engravings => [9702]
  | .manuscripts => [9702, 9706]
  | .stamps | .archives | .furniture | .musicalInstruments => []

/-- Annex Parts B and C: the declared eight-digit CN code is under one of the (ex) headings of
    the category (a necessary condition, since the headings are "ex" headings). -/
def Category.headingFits (c : Category) (cnCode : Nat) : Bool :=
  c.headings.contains (EuLaw.Customs.Nomenclature.heading cnCode)

/-- Annex Parts B and C and Art. 3(8): the supplementary unit, number of items. -/
def supplementaryUnit : String := "p/st"

/-- An item presented to customs: its Annex categories, age in completed years, customs value
    per item in cents and whether it was created or discovered in the Union (Art. 1(2)). -/
structure Item where
  /-- Annex Part A categories the item belongs to. -/
  categories : List Category
  /-- Age in completed years at the date of the declaration. -/
  ageYears : Nat
  /-- Customs value per item, in cents. -/
  customsValue : Nat
  /-- Art. 1(2): created or discovered in the customs territory of the Union. -/
  createdOrDiscoveredInUnion : Bool := false
  deriving Repr

/-- Art. 1(2): the Regulation does not apply to goods created or discovered in the Union. -/
def Item.inScope (i : Item) : Bool := !i.createdOrDiscoveredInUnion

/-- Art. 2(1) and Annex Part A: the item is a cultural good within Part A. -/
def Item.partA (i : Item) : Bool :=
  i.inScope && i.categories.any (fun c => c.inPartA i.ageYears)

/-- Annex Part B: a Part B category and more than 250 years old, whatever the value. -/
def Item.partB (i : Item) : Bool :=
  i.inScope && decide (partBMinAge < i.ageYears) && i.categories.any Category.inPartB

/-- Annex Part C: a Part C category, more than 200 years old and EUR 18 000 or more. -/
def Item.partC (i : Item) : Bool :=
  i.inScope && decide (partCMinAge < i.ageYears) && decide (partCMinValue ≤ i.customsValue) &&
    i.categories.any Category.inPartC

/-! ## Customs procedures (Art. 2) -/

/-- Art. 2(2) and (3): the customs situations of goods entering the customs territory. -/
inductive Procedure where
  /-- Art. 2(3)(a): release for free circulation (Art. 201 UCC). -/
  | freeCirculation
  /-- Art. 2(3)(b)(i): customs warehousing. -/
  | customsWarehousing
  /-- Art. 2(3)(b)(i): free zone. -/
  | freeZone
  /-- Art. 2(3)(b)(ii): temporary admission (Art. 250 UCC). -/
  | temporaryAdmission
  /-- Art. 2(3)(b)(ii): end-use. -/
  | endUse
  /-- Art. 2(3)(b)(iii): inward processing. -/
  | inwardProcessing
  /-- Transit: introduction (Art. 2(2)) but not import (Art. 2(3)). -/
  | transit
  /-- Temporary storage: introduction but not import. -/
  | temporaryStorage
  deriving DecidableEq, Repr

/-- Art. 2(3): the procedures that are an "import of cultural goods". -/
def Procedure.isImport : Procedure → Bool
  | .transit | .temporaryStorage => false
  | _ => true

/-- Art. 3(4)(c) and 3(5): temporary admission within the meaning of Art. 250 UCC. -/
def Procedure.isTemporaryAdmission : Procedure → Bool
  | .temporaryAdmission => true
  | _ => false

/-- Art. 3(4)(c) and 3(5): purposes of a temporary admission. -/
inductive Purpose where
  | education | science | conservation | restoration | exhibition | digitisation
  | performingArts | academicResearch | museumCooperation
  /-- Art. 3(5): presentation at a commercial art fair. -/
  | commercialArtFair
  | other
  deriving DecidableEq, Repr

/-- Art. 3(4)(c): the purposes exempting a temporary admission from Art. 3(2). -/
def Purpose.exempting : Purpose → Bool
  | .commercialArtFair | .other => false
  | _ => true

/-- Art. 3(5): the commercial art fair purpose. -/
def Purpose.isArtFair : Purpose → Bool
  | .commercialArtFair => true
  | _ => false

/-- Art. 2(2): an entry (introduction) of an item into the customs territory of the Union on a
    date. -/
structure Entry where
  /-- The item. -/
  item : Item
  /-- The customs procedure or situation. -/
  procedure : Procedure
  /-- The purpose, relevant for temporary admission. -/
  purpose : Purpose := .other
  /-- Art. 3(4)(a): returned goods (Art. 203 UCC). -/
  returnedGoods : Bool := false
  /-- Art. 3(4)(b): import for safekeeping by or under a public authority, to be returned. -/
  safekeeping : Bool := false
  /-- Date of the customs declaration. -/
  date : Date
  deriving Repr

/-- Art. 3(4): the cases in which Art. 3(2) does not apply. -/
def Entry.exempt (e : Entry) : Bool :=
  e.returnedGoods || e.safekeeping || (e.procedure.isTemporaryAdmission && e.purpose.exempting)

/-- Art. 3(5): temporary admission for presentation at a commercial art fair. -/
def Entry.artFair (e : Entry) : Bool :=
  e.procedure.isTemporaryAdmission && e.purpose.isArtFair

/-! ## Art. 3(1): the prohibition of introduction -/

/-- Art. 3(1) with Art. 16(2)(a): introduction of Part A goods removed from the country where
    they were created or discovered in breach of its laws is prohibited from 28 December 2020,
    whatever the customs procedure (transit included) and whatever the value. -/
def Entry.prohibited (e : Entry) (removedInBreach : Bool) : Bool :=
  e.item.partA && removedInBreach && decide (prohibitionFrom ≤ e.date)

/-- Art. 3(1): the prohibition does not depend on the customs procedure (introduction, Art. 2(2),
    covers transit and the Art. 3(4) cases). -/
theorem prohibited_any_procedure (e : Entry) (p : Procedure) (r : Bool) :
    ({ e with procedure := p } : Entry).prohibited r = e.prohibited r := rfl

/-- Art. 3(1): the prohibition does not depend on the customs value. -/
theorem prohibited_any_value (e : Entry) (v : Nat) (r : Bool) :
    ({ e with item := { e.item with customsValue := v } } : Entry).prohibited r =
      e.prohibited r := rfl

/-- Art. 3(1): goods lawfully removed from their country of origin are never prohibited. -/
theorem not_prohibited_lawful (e : Entry) : e.prohibited false = false := by
  simp [Entry.prohibited]

/-- Art. 1(2): goods created or discovered in the Union are never prohibited. -/
theorem not_prohibited_union (e : Entry) (r : Bool) (h : e.item.createdOrDiscoveredInUnion = true) :
    e.prohibited r = false := by
  simp [Entry.prohibited, Item.partA, Item.inScope, h]

/-! ## Art. 3(2) to (5): the document required -/

/-- Art. 3(2): the document to be provided on import. -/
inductive Requirement where
  | noDocument
  /-- Art. 5. -/
  | importerStatement
  /-- Art. 4. -/
  | importLicence
  deriving DecidableEq, Repr

/-- Helper for Art. 3(2): the strictness of a requirement. -/
def Requirement.rank : Requirement → Nat
  | .noDocument => 0
  | .importerStatement => 1
  | .importLicence => 2

/-- Arts. 3(2), 3(5), 4(1) and 5(1): the document for goods in Part B (`partB`), Part C
    (`partC`), at a commercial art fair or not (`artFair`); the strictest applies. -/
def docRequired (partB partC artFair : Bool) : Requirement :=
  if partB then (if artFair then .importerStatement else .importLicence)
  else if partC then .importerStatement
  else .noDocument

/-- Arts. 3(2), 3(4), 3(5), 4(1), 5(1) and 16(2)(b): the document required for an entry, given
    the date the electronic system became operational. Only imports (Art. 2(3)) need one. -/
def requirement (operational : Option Date) (e : Entry) : Requirement :=
  if e.procedure.isImport && importRulesApply operational e.date && !e.exempt then
    docRequired e.item.partB e.item.partC e.artFair
  else .noDocument

/-- Art. 2(3) and recitals 25 and 37: goods in transit need neither a licence nor a statement. -/
theorem transit_noDocument (op : Option Date) (e : Entry) (h : e.procedure = .transit) :
    requirement op e = .noDocument := by
  simp [requirement, h, Procedure.isImport]

/-- Art. 3(4): the exempt cases need no document. -/
theorem exempt_noDocument (op : Option Date) (e : Entry) (h : e.exempt = true) :
    requirement op e = .noDocument := by
  simp [requirement, h]

/-- Art. 16(2)(b): before the import rules apply, no document is required. -/
theorem before_application_noDocument (op : Option Date) (e : Entry)
    (h : importRulesApply op e.date = false) : requirement op e = .noDocument := by
  simp [requirement, h]

/-- Annex: no category is in both Part B and Part C. -/
theorem partB_partC_disjoint (c : Category) (h : c.inPartB = true) : c.inPartC = false := by
  cases c <;> simp_all [Category.inPartB, Category.inPartC]

/-- Helper for Art. 4(1): `docRequired` gives a licence only for Part B goods. -/
theorem docRequired_licence (b c f : Bool) (h : docRequired b c f = .importLicence) : b = true := by
  revert h
  cases b <;> cases c <;> cases f <;> decide

/-- Art. 4(1): a licence is required only for Part B goods, hence more than 250 years old. -/
theorem licence_only_partB (op : Option Date) (e : Entry)
    (h : requirement op e = .importLicence) : e.item.partB = true := by
  unfold requirement at h
  split at h
  · exact docRequired_licence _ _ _ h
  · contradiction

/-- Annex Part B: a Part B item is more than 250 years old. -/
theorem partB_age (i : Item) (h : i.partB = true) : partBMinAge < i.ageYears := by
  simp only [Item.partB, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Annex Part C: a Part C item is worth EUR 18 000 or more. -/
theorem partC_value (i : Item) (h : i.partC = true) : partCMinValue ≤ i.customsValue := by
  simp only [Item.partC, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Annex Part C: a higher customs value keeps an item in Part C. -/
theorem partC_mono_value (i : Item) {w : Nat} (hw : i.customsValue ≤ w) (h : i.partC = true) :
    ({ i with customsValue := w } : Item).partC = true := by
  simp only [Item.partC, Item.inScope, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨⟨⟨h.1.1.1, h.1.1.2⟩, Nat.le_trans h.1.2 hw⟩, h.2⟩

/-- Annex Part B: an older item stays in Part B. -/
theorem partB_mono_age (i : Item) {a : Nat} (ha : i.ageYears ≤ a) (h : i.partB = true) :
    ({ i with ageYears := a } : Item).partB = true := by
  simp only [Item.partB, Item.inScope, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨⟨h.1.1, Nat.lt_of_lt_of_le h.1.2 ha⟩, h.2⟩

/-- Annex Part C: an older item stays in Part C. -/
theorem partC_mono_age (i : Item) {a : Nat} (ha : i.ageYears ≤ a) (h : i.partC = true) :
    ({ i with ageYears := a } : Item).partC = true := by
  simp only [Item.partC, Item.inScope, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨⟨⟨h.1.1.1, Nat.lt_of_lt_of_le h.1.1.2 ha⟩, h.1.2⟩, h.2⟩

/-- Helper for Art. 3(2): adding Part C status never lowers the requirement. -/
theorem docRequired_mono_partC (b f : Bool) :
    (docRequired b false f).rank ≤ (docRequired b true f).rank := by
  cases b <;> cases f <;> decide

/-- Helper for Art. 3(2): adding Part B status never lowers the requirement. -/
theorem docRequired_mono_partB (c f : Bool) :
    (docRequired false c f).rank ≤ (docRequired true c f).rank := by
  cases c <;> cases f <;> decide

/-- Arts. 3(2) and 5(1) with Annex Part C: a higher customs value never lowers the document
    required. -/
theorem requirement_mono_value (op : Option Date) (e : Entry) {w : Nat}
    (hw : e.item.customsValue ≤ w) :
    (requirement op e).rank ≤
      (requirement op { e with item := { e.item with customsValue := w } }).rank := by
  show (if e.procedure.isImport && importRulesApply op e.date && !e.exempt then
      docRequired e.item.partB e.item.partC e.artFair else .noDocument).rank ≤
    (if e.procedure.isImport && importRulesApply op e.date && !e.exempt then
      docRequired e.item.partB ({ e.item with customsValue := w } : Item).partC e.artFair
      else .noDocument).rank
  split
  · cases h1 : e.item.partC
    · cases ({ e.item with customsValue := w } : Item).partC
      · exact Nat.le_refl _
      · exact docRequired_mono_partC _ _
    · rw [partC_mono_value e.item hw h1]
      exact Nat.le_refl _
  · exact Nat.le_refl _

/-- Art. 3(5), first subparagraph: Part B goods under temporary admission for a commercial art
    fair need an importer statement, not a licence. -/
theorem artFair_statement (op : Option Date) (e : Entry) (hB : e.item.partB = true)
    (hI : importRulesApply op e.date = true) (hr : e.returnedGoods = false)
    (hs : e.safekeeping = false) (hp : e.procedure = .temporaryAdmission)
    (hu : e.purpose = .commercialArtFair) : requirement op e = .importerStatement := by
  simp [requirement, Entry.exempt, Entry.artFair, docRequired, Procedure.isImport,
    Procedure.isTemporaryAdmission, Purpose.exempting, Purpose.isArtFair, hB, hI, hr, hs, hp, hu]

/-- Art. 3(5), second subparagraph: the same Part B goods, once released for free circulation,
    need an import licence. -/
theorem artFair_then_licence (op : Option Date) (e : Entry) (hB : e.item.partB = true)
    (hI : importRulesApply op e.date = true) (hr : e.returnedGoods = false)
    (hs : e.safekeeping = false) :
    requirement op { e with procedure := .freeCirculation } = .importLicence := by
  simp [requirement, Entry.exempt, Entry.artFair, docRequired, Procedure.isImport,
    Procedure.isTemporaryAdmission, hB, hI, hr, hs]

/-- Annex, counterexample to "older and more valuable means more scrutiny across categories":
    an archaeological find aged 250 years or less (for instance 230) is outside Part B (more than
    250 years) and its category is not in Part C, so it needs no document whatever its value,
    while a painting of 201 years worth EUR 18 000 needs a statement (Art. 3(1) still applies to
    the find). -/
theorem archaeological_gap (i : Item) (hc : i.categories = [.archaeological])
    (ha : i.ageYears ≤ 250) : i.partB = false ∧ i.partC = false := by
  have h : decide (partBMinAge < i.ageYears) = false :=
    decide_eq_false (by unfold partBMinAge; omega)
  simp [Item.partB, Item.partC, hc, h, Category.inPartC]

/-- Annex Part A (j), counterexample: stamps fall in Part A (Art. 3(1)) but in neither Part B
    nor Part C, so they never need a licence or a statement. -/
theorem stamps_never_document (i : Item) (h : i.categories = [.stamps]) :
    i.partB = false ∧ i.partC = false := by
  simp [Item.partB, Item.partC, h, Category.inPartB, Category.inPartC]

/-- Arts. 3(1), 3(4)(c) and 2(2), non-vacuity witness: an excavated amphora admitted temporarily
    for an exhibition needs no document, yet its introduction is prohibited if it was removed in
    breach of the law of its country of origin. -/
theorem exempt_but_prohibited : ∃ e : Entry,
    requirement none e = .noDocument ∧ e.prohibited true = true :=
  ⟨{ item := { categories := [.archaeological], ageYears := 2000, customsValue := 500000 },
     procedure := .temporaryAdmission, purpose := .exhibition, date := ⟨2026, 3, 2⟩ },
   by decide⟩

/-- Arts. 15 and 16: the dates of entry into force and application are in order. -/
theorem dates_in_order :
    entryIntoForce < prohibitionFrom ∧ prohibitionFrom < latestImportRulesDate := by
  decide

/-! ## Art. 4: import licence -/

/-- Art. 4(1): the competent Member State is the one where the goods are first placed under an
    import procedure (Art. 2(3)); `placements` lists the successive placements in order. -/
def competentState {α : Type} (placements : List (α × Procedure)) : Option α :=
  (placements.find? (fun p => p.2.isImport)).map Prod.fst

/-- Art. 4(2): an import licence is valid throughout the Union. -/
def licenceValidThroughoutUnion : Bool := true

/-- Art. 4(3): an import licence is not evidence of licit provenance or ownership. -/
def licenceProvesProvenance : Bool := false

/-- Arts. 4(4)(b) and 5(2)(b): 24 April 1972 (entry into force of the 1970 Unesco Convention,
    recital 29). -/
def unescoCutoff : Date := ⟨1972, 4, 24⟩

/-- Arts. 4(4) and 5(2): the provenance facts relevant to the derogation. -/
structure Provenance where
  /-- Whether the country of creation or discovery can be reliably determined. -/
  originDeterminable : Bool
  /-- When the goods were taken out of the country of creation or discovery. -/
  leftOrigin : Date
  /-- Start of the stay in the last country where the goods were located (recital 29: the last
      country meeting the five-year condition; later short stays elsewhere do not displace it). -/
  lastStayFrom : Date
  /-- End of that stay (export from that country). -/
  lastStayUntil : Date
  /-- The stay was for purposes other than temporary use, transit, re-export or transhipment. -/
  lastStayOrdinary : Bool
  deriving Repr

/-- Arts. 4(4) and 5(2): the goods were located in the last country for more than five years. -/
def Provenance.longStay (p : Provenance) : Bool :=
  decide ((p.lastStayFrom.addMonths 60).toDays < p.lastStayUntil.toDays)

/-- Arts. 4(4), second subparagraph, and 5(2), second subparagraph: the last-country derogation
    is available where (a) the origin cannot be reliably determined or (b) the goods left it
    before 24 April 1972, and the stay in the last country lasted more than five years for an
    ordinary purpose. -/
def Provenance.derogation (p : Provenance) : Bool :=
  (!p.originDeterminable || decide (p.leftOrigin < unescoCutoff)) && p.longStay &&
    p.lastStayOrdinary

/-- Arts. 4(4) and 5(2): the country whose export laws are evidenced. -/
inductive Route where
  /-- The country where the goods were created or discovered. -/
  | origin
  /-- The last country where they were located (derogation). -/
  | lastCountry
  deriving DecidableEq, Repr

/-- Art. 4(4) and (5): the evidence accompanying a licence application. -/
structure Evidence where
  /-- Whose laws the evidence concerns. -/
  route : Route
  /-- Exported in accordance with those laws, or absence of such laws at the time. -/
  lawfulExport : Bool
  /-- Art. 4(5): that country had established export certificates or licences at the time. -/
  countryHadCertificates : Bool
  /-- Art. 4(5): the export certificate or licence is provided. -/
  certificateProvided : Bool
  deriving Repr

/-- Art. 4(4) and (5): the evidence is sufficient. -/
def Evidence.sufficient (p : Provenance) (ev : Evidence) : Bool :=
  ev.lawfulExport && (!ev.countryHadCertificates || ev.certificateProvided) &&
    (match ev.route with
      | .origin => true
      | .lastCountry => p.derogation)

/-- Art. 4(4), second subparagraph: evidence from the last country works only under the
    derogation. -/
theorem lastCountry_needs_derogation (p : Provenance) (ev : Evidence)
    (hr : ev.route = .lastCountry) (h : ev.sufficient p = true) : p.derogation = true := by
  simp only [Evidence.sufficient, hr, Bool.and_eq_true] at h
  exact h.2

/-- Art. 4(4)(b), counterexample: goods of known origin that left it on or after 24 April 1972
    cannot rely on the last country, however long they stayed there. -/
theorem no_derogation_after_1972 (p : Provenance) (hd : p.originDeterminable = true)
    (hl : unescoCutoff ≤ p.leftOrigin) : p.derogation = false := by
  have h' : ¬ p.leftOrigin.toDays < unescoCutoff.toDays := by
    have : unescoCutoff.toDays ≤ p.leftOrigin.toDays := hl
    omega
  have h2 : decide (p.leftOrigin < unescoCutoff) = false := decide_eq_false h'
  simp [Provenance.derogation, hd, h2]

/-- Art. 4(5): where the country had export certificates, evidence without one is insufficient. -/
theorem certificate_required (p : Provenance) (ev : Evidence)
    (h1 : ev.countryHadCertificates = true) (h2 : ev.certificateProvided = false) :
    ev.sufficient p = false := by
  simp [Evidence.sufficient, h1, h2]

/-- Art. 4(4), (7) and (9): a licence application. -/
structure Application where
  /-- Art. 4(4): provenance facts. -/
  provenance : Provenance
  /-- Art. 4(4) and (5): the evidence provided. -/
  evidence : Evidence
  /-- Art. 4(7)(a): information or reasonable grounds that the goods were removed in breach. -/
  removalInBreachSuspected : Bool := false
  /-- Art. 4(7)(c): information or reasonable grounds that the holder did not acquire lawfully. -/
  unlawfulAcquisitionSuspected : Bool := false
  /-- Art. 4(7)(d): pending claims for return by the authorities of the country of origin. -/
  pendingReturnClaim : Bool := false
  /-- Art. 4(9): a previous application for the goods was rejected. -/
  previouslyRejected : Bool := false
  /-- Art. 4(9): the applicant informed the authority of that rejection. -/
  previousRejectionDisclosed : Bool := false
  deriving Repr

/-- Art. 4(7), second subparagraph: the four mandatory grounds of rejection. -/
def Application.mustReject (a : Application) : Bool :=
  a.removalInBreachSuspected || !a.evidence.sufficient a.provenance ||
    a.unlawfulAcquisitionSuspected || a.pendingReturnClaim

/-- Art. 4(7): the decision on a complete application. -/
inductive Decision where
  | issue
  | reject
  deriving DecidableEq, Repr

/-- Art. 4(7): the authority rejects on any of the four grounds and otherwise issues the licence
    (assumption: the grounds are the only ones). -/
def Application.decision (a : Application) : Decision :=
  if a.mustReject then .reject else .issue

/-- Art. 4(9): the applicant discloses any previous rejection. -/
def Application.disclosureOk (a : Application) : Bool :=
  !a.previouslyRejected || a.previousRejectionDisclosed

/-- Art. 4(7): an issued licence means none of the four grounds is present. -/
theorem issue_no_ground (a : Application) (h : a.decision = .issue) :
    a.removalInBreachSuspected = false ∧ a.evidence.sufficient a.provenance = true ∧
      a.unlawfulAcquisitionSuspected = false ∧ a.pendingReturnClaim = false := by
  unfold Application.decision at h
  cases hm : a.mustReject
  · simp only [Application.mustReject, Bool.or_eq_false_iff, Bool.not_eq_false'] at hm
    exact ⟨hm.1.1.1, hm.1.1.2, hm.1.2, hm.2⟩
  · simp [hm] at h

/-- Art. 4(7)(d): a pending claim for return always leads to rejection. -/
theorem pendingClaim_reject (a : Application) (h : a.pendingReturnClaim = true) :
    a.decision = .reject := by
  simp [Application.decision, Application.mustReject, h]

/-- Art. 4(8): what accompanies a rejection, communicated without delay. -/
inductive RejectionContent where
  | decision
  | statementOfReasons
  | appealInformation
  deriving DecidableEq, Repr

/-- Art. 4(8): the content communicated to the applicant on rejection. -/
def rejectionContent : List RejectionContent := [.decision, .statementOfReasons, .appealInformation]

/-- Art. 4(10): a rejection and its grounds are communicated to the other Member States and the
    Commission through the electronic system; `notified` lists who was informed. -/
def rejectionNotifiedOk (notified : List String) (others : List String) : Bool :=
  others.all (fun m => notified.contains m) && notified.contains "Commission"

/-- Art. 4(6): the authority requests missing information within 21 days of receipt (day
    number, Reg. 1182/71). -/
def completenessDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 21)

/-- Art. 4(7): the decision is due within 90 days of receipt of the complete application (day
    number, Reg. 1182/71). -/
def decisionDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.days 90)

/-- Art. 4(6) and (7): the completeness request falls due no later than the decision, when the
    application is completed on or after its receipt. -/
theorem completeness_before_decision (hol : List Date) {receipt complete : Date}
    (h : receipt ≤ complete) : completenessDeadline hol receipt ≤ decisionDeadline hol complete := by
  have h1 := periodEnd_days_mono h hol 21
  have h2 : periodEnd hol complete (.days 21) ≤ periodEnd hol complete (.days 90) := by
    unfold periodEnd
    simp only [Period.twoDaysOrMore, Period.lastDay]
    have h3 := nextWorkingDay_mono hol (show complete.toDays + 21 ≤ complete.toDays + 90 by omega)
    simp only [show (21 ≥ 2) = True by decide, show (90 ≥ 2) = True by decide, ite_true,
      decide_true]
    exact Nat.max_le.mpr ⟨Nat.le_trans h3 (Nat.le_max_left _ _), Nat.le_max_right _ _⟩
  exact Nat.le_trans h1 h2

/-- Art. 4(7): the decision deadline is at least 90 days after the complete application. -/
theorem decisionDeadline_ge (hol : List Date) (complete : Date) :
    complete.toDays + 90 ≤ decisionDeadline hol complete :=
  days_le_periodEnd hol complete 90

/-! ## Art. 5: importer statement -/

/-- Art. 5(1) and (2): an importer statement submitted through the electronic system. -/
structure Statement where
  /-- Art. 5(2)(a): signed by the holder of the goods. -/
  signedByHolder : Bool
  /-- Art. 5(2)(a): the country whose export laws the declaration refers to. -/
  route : Route
  /-- Art. 5(2)(a): declares export in accordance with those laws. -/
  declaresLawfulExport : Bool
  /-- Art. 5(2)(b): a standardised document identifying the goods. -/
  standardisedDocument : Bool
  /-- Art. 5(1): submitted via the electronic system of Art. 8. -/
  viaElectronicSystem : Bool
  deriving Repr

/-- Art. 5(1) and (2): the statement is complete; the last-country declaration needs the same
    derogation as for a licence. -/
def Statement.valid (p : Provenance) (s : Statement) : Bool :=
  s.signedByHolder && s.declaresLawfulExport && s.standardisedDocument && s.viaElectronicSystem &&
    (match s.route with
      | .origin => true
      | .lastCountry => p.derogation)

/-- Art. 5(2), second subparagraph: a last-country declaration needs the derogation. -/
theorem statement_lastCountry_needs_derogation (p : Provenance) (s : Statement)
    (hr : s.route = .lastCountry) (h : s.valid p = true) : p.derogation = true := by
  simp only [Statement.valid, hr, Bool.and_eq_true] at h
  exact h.2

/-! ## Arts. 6, 10 and 14 -/

/-- Art. 6: if a Member State restricts the competent customs offices (`some offices`), only
    those offices may handle the import of cultural goods. -/
def officeCompetent {α : Type} [BEq α] (restricted : Option (List α)) (office : α) : Bool :=
  match restricted with
  | none => true
  | some offices => offices.contains office

/-- Art. 10(4): personal data are erased 20 years after the date they were obtained. -/
def erasureDate (obtained : Date) : Date := obtained.addMonths 240

/-- Art. 14(1): Member States answer a questionnaire within six months of receipt (day number,
    Reg. 1182/71). -/
def questionnaireDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 6)

/-- Art. 14(2): the `k`-th implementation report (from 0) is due three years after the date the
    Regulation applies in its entirety (Art. 16(2)(b)), then every five years. -/
def implementationReportDue (operational : Option Date) (k : Nat) : Date :=
  (importRulesFrom operational).addMonths (36 + 60 * k)

/-- Art. 14(3): the `k`-th progress report (from 0) is due on 28 June 2020 plus `k` years. -/
def progressReportDue (k : Nat) : Date := ⟨2020 + k, 6, 28⟩

/-- Art. 14(3): a progress report is due only while the electronic system is not established
    (`established` is the date it was established, if any). -/
def progressReportRequired (established : Option Date) (k : Nat) : Bool :=
  match established with
  | none => true
  | some d => decide (progressReportDue k < d)

/-- Art. 10(4): the retention period ends after the data were obtained. -/
theorem erasure_after (obtained : Date) (h : obtained.Valid) :
    obtained.toDays ≤ (erasureDate obtained).toDays :=
  Date.toDays_le_addMonths h 240

/-! ### Art. 13 of 32019R0880: committee procedure -/

/-- Art. 13(1) of 32019R0880: the Commission is assisted by the committee established by Article 8 of Council Regulation (EC) No 116/2009, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art13Committee : String := "the committee established by Article 8 of Council Regulation (EC) No 116/2009"

/-- Art. 13(2) of 32019R0880: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art13ExaminationProcedure : Bool := true

/-- Art. 13(2) of 32019R0880: no provision that a missing opinion bars adoption. -/
def art13NoOpinionBars : Bool := false

end EuLaw.Culture.CulturalGoodsImport

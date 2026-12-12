import EuLawLean.Health.DrugPrecursors
import EuLawLean.Institutions.AccessToDocuments

/-!
# Drug precursors: Regulation (EC) No 111/2005 (trade with third countries)

Council Regulation (EC) No 111/2005 of 22 December 2004 laying down rules for the monitoring of
trade between the Union and third countries in drug precursors (OJ L 22, 26.1.2005, p. 1),
ELI http://data.europa.eu/eli/reg/2005/111/oj.

Version used: consolidated text 02005R0111-20260918. Its header lists Regulation (EU)
No 1259/2013 (M1; the text tags Art. 2(a), Arts. 6 and 7, the Category 4 entries and the
delegated and implementing act provisions as M1) and the Commission Delegated Regulations
2016/1443 (M2), 2018/729 (M3), 2020/1737 (M4, with corrigendum C1 of 5.8.2021), 2022/1518 (M5),
2023/196 (M6), 2024/1331 (M7), 2025/1475 (M8) and 2026/314 (M9), which amend the Annex together
with Annex I to Regulation (EC) No 273/2004. CELLAR records no amending act after 2026/314; its
new Category 1 entries (tagged M9) apply from 18 September 2026, the date of the consolidated
version and the date read for Annex I to Regulation 273/2004 in `DrugPrecursors`.

Categories 1 to 3 of the Annex list the same substances as Annex I to Regulation 273/2004
(41, 6 and 6 entries, without the split of Category 2 into 2A and 2B). They are reused from
`EuLaw.Health.DrugPrecursors`, with its forms (salts, stereoisomers, esters), its listing dates
for the 2026/314 entries and its `Product` type; only Category 4 is new here. The licence and
registration duties reuse `DrugPrecursors.Requirement`, the retention period
`DrugPrecursors.retainUntil`, the fee rule `DrugPrecursors.feeLawful` and the objection period
`DrugPrecursors.objectionPeriodEnd`. Working days are counted with
`EuLaw.Institutions.AccessToDocuments.addWorkingDays` (Reg 1182/71 working days, with the
holidays of the authority concerned as input). The customs notions (customs declaration,
suspensive procedure, free zones of control type I and II, free warehouse, external Union
transit) are inputs: `EuLaw.Customs.UCC` has no customs procedure type to reuse, and the text
still uses the terms of Regulation (EEC) No 2913/92.

## Checked figures and rules
* Art. 2(a): a scheduled substance is listed in the Annex, including mixtures and natural
  products, excluding compounded mixtures, medicinal products and veterinary medicinal products,
  "except medicinal products and veterinary medicinal products listed in the Annex"
  (Category 4). Art. 2(c) to (f): import, export, intermediary activities, operator.
* Art. 3: documentation of imports, exports and intermediary activities, except Category 4,
  with (a) the Annex name followed by "DRUG PRECURSORS", (b) quantity and weight, (c) names and
  addresses of exporter, importer, ultimate consignee and intermediary.
* Art. 4: documentation kept for three years from the end of the calendar year of the
  operation; image or data media allowed if matching, available, readable without delay and
  analysable by automated means.
* Art. 5: labels with the Annex name on any packaging, except Category 4.
* Art. 6(1): licence for operators established in the Union, other than customs agents and
  transporters acting solely in that capacity, for import, export or intermediary activities
  in Category 1. Art. 6(2): suspension or revocation.
* Art. 7(1): registration for Category 2 (import, export, intermediary) and for the export of
  Category 3; same exclusions. Art. 7(2): suspension or revocation.
* Art. 8(1): licit purposes demonstrated on request for unloading or transhipment, temporary
  storage, free zone of control type I or free warehouse, external Union transit.
* Art. 9(1): immediate notification of suspicious circumstances.
* Art. 11(1): pre-export notification for all exports of Categories 1 and 4, and of
  Categories 2 and 3 to the countries of destination listed by delegated act; the country of
  destination has 15 working days to reply, after which the export may be authorised absent
  adverse advice. Art. 11(2): the Art. 13(1) information is supplied.
* Art. 12(1): export authorisation for exports requiring a customs declaration, including
  departures after storage in a free zone of control type I or free warehouse for at least
  10 days; not for re-exports within 10 days of placing under a suspensive procedure or in a
  free zone of control type II; Category 3 only where a pre-export notification is required.
  Art. 12(2): issued in the Member State where the exporter is established.
* Art. 13(1): contents (a) to (f) of the application; for Category 4 only (a) to (e).
  Art. 13(2): decision within 15 working days from the date the file is considered complete,
  extended in the Art. 17 cases where further enquiries are needed.
* Art. 14(1): itinerary and means of transport, if not in the application, supplied at exit.
* Art. 15: refusal grounds (a) to (d). Art. 16: suspension or revocation.
* Art. 17: export subject to an import authorisation of the third country under an agreement.
* Art. 18: validity of the export authorisation at most six months from issue, extendable in
  exceptional circumstances.
* Art. 20: import authorisation for Category 1, granted only to an operator established in the
  Union; not required for unloading or transhipment, temporary storage, free zone of control
  type I or free warehouse, external Union transit.
* Art. 21(1): contents (a) to (e) of the application, (d) only if available. Art. 21(2):
  decision within 15 working days from the date the file is considered complete.
* Art. 23: refusal grounds (a) to (c). Art. 24: suspension or revocation. Art. 25: validity at
  most six months from issue.
* Art. 26(1) and (3a): prohibition of entry or departure on reasonable grounds (scheduled) or
  sufficient evidence (non-scheduled). Art. 26(5): fees not exceeding the approximate cost.
* Art. 30b(2): delegation for five years from 30 December 2013, report nine months before its
  end, tacit extension for identical periods unless opposed three months before the end of each
  period. Art. 30b(5): objection period of two months, extendable by two months.
* Art. 32(4): report by 31 December 2019.
* Art. 34: Regulation (EEC) No 3677/90 repealed with effect from 18 August 2005.
* Art. 35: entry into force on the 20th day after publication (26.1.2005, hence
  15 February 2005); application from 18 August 2005, Arts. 6(1), 7(2), 8(2), 9(2), 11(1) and
  (3), 12(1), 19, 28 and 30 from entry into force; measures under them in force at the earliest
  on 18 August 2005.
* Annex, Category 4: medicinal products and veterinary medicinal products containing ephedrine
  or its salts (CN 3003 41 00, 3004 41 00) or pseudoephedrine or its salts (CN 3003 42 00,
  3004 42 00).

## Case law (operative parts read on CELLAR in this run)
* C-369/13 Gielen and Others (12 February 2015): Art. 2(a) of this Regulation does not cover a
  substance not listed in the Annex, even if easily converted into a listed one
  (`unlisted_not_scheduled`).
* Joined Cases C-627/13 and C-2/14 Miguel M. and Others (5 February 2015): a medicinal product is
  not a scheduled substance as such, even if it contains an Annex substance that can easily be
  extracted. The judgment interprets the text before Regulation 1259/2013, which added the
  exception for the medicinal products listed in Category 4; the ruling still holds for every
  other medicinal product (`medicinal_outside_cat4_not_scheduled`).
* C-19/10 Commission v Italy (29 July 2010) concerns only the duty to lay down penalties
  (Art. 31), which is not modelled.

## Assumptions
* The module models the consolidated version 02005R0111-20260918; the text before Regulation
  1259/2013 (no Category 4, no registration duty under Art. 7) is not modelled.
* Art. 2(a): Category 4 products are scheduled whether or not ephedrine or pseudoephedrine can be
  easily extracted: the exception restores "medicinal products ... listed in the Annex", and
  Category 4 would be nearly empty if the compounded-mixture exclusion applied to it. Category 4
  covers ephedrine, pseudoephedrine and their salts, not other stereoisomers. Whether a product
  is a medicinal product, and whether a mixture is easily extractable, are inputs.
* Arts. 6(1) and 7(1): "unless otherwise provided" and the cases where no licence or
  registration is required (delegated acts, not read) are one Boolean input.
* The Annex has no quantity thresholds: unlike Annex II to Regulation 273/2004, no Category 2
  or 3 quantity exempts an operator; any exemption comes from the delegated acts under
  Art. 7(1), not modelled.
* Art. 11(1): the lists of countries of destination for Categories 2 and 3 are delegated acts,
  not read; whether the destination is listed for the category is an input. The 15 working
  days run from the day the notification is sent, with the holidays given as input; "at the
  end of which" is read as: authorisation possible from the day after the last working day.
  Whether an earlier express reply allows earlier authorisation is not stated; not modelled.
  Simplified procedures (Arts. 11(3) and 19) are not modelled.
* Art. 12(1): "at least 10 days" of storage is counted in calendar days from placing to exit;
  "within 10 days from the date of their placing" is read as at most 10 calendar days after
  the placing date. The second subparagraph prevails over the first.
* Art. 13(1)(f): the licence or registration number is required for Categories 1 to 3 as
  stated, even for an operator exempted by delegated act.
* Arts. 13(2) and 21(2): the 15 working days run from the day the file is considered complete;
  the extension of Art. 13(2), second subparagraph, has no figure, so no deadline is computed.
* Arts. 18 and 25: "shall not exceed six months from the date of issue" is counted with
  `Date.addMonths`; an extension in exceptional circumstances is an input.
* Art. 26(1) and (3a): reasonable grounds and sufficient evidence are inputs.
* Art. 30b(2): the report is due only for the first five-year period, as written.

Pending proposals were not checked against their text; none is modelled.
Not modelled: Arts. 1, 10, 19, 22, 27, 28, 30, 30a, 31, 32a and 33; Art. 2(b), (g) to (k);
Art. 6(3); Art. 9(2); Art. 11(3); Art. 14(2); Art. 26(2), (3), (3b) and (4); Art. 32(1) to (3);
the delegated and implementing acts adopted under the Regulation.
-/

namespace EuLaw.Health.DrugPrecursorsTrade

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (isWorkingDay)
open EuLaw.Institutions.OfficialJournal (entryIntoForce)
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays
  addWorkingDays_mono_start addWorkingDays_isWorking)

/-! ## Arts. 34 and 35: dates -/

/-- Art. 35: publication in the Official Journal (OJ L 22, 26.1.2005, p. 1). -/
def published : Date := ⟨2005, 1, 26⟩

/-- Art. 35, first paragraph: entry into force on the 20th day following publication. -/
def inForceDate : Date := ⟨2005, 2, 15⟩

/-- Art. 35, first paragraph: the 20th day after 26 January 2005 is 15 February 2005 (rule
    reused from the Official Journal module). -/
theorem inForceDate_eq : entryIntoForce published none = inForceDate := by decide

/-- Art. 35, second paragraph: the Regulation applies from 18 August 2005. -/
def appliesFrom : Date := ⟨2005, 8, 18⟩

/-- Art. 35, second paragraph: the provisions applying from entry into force, to permit the
    adoption of measures. -/
def earlyProvisions : List String :=
  ["6(1)", "7(2)", "8(2)", "9(2)", "11(1)", "11(3)", "12(1)", "19", "28", "30"]

/-- Art. 35, second paragraph: whether a provision (written as in `earlyProvisions`, e.g.
    "12(1)") applies on date `d`. -/
def provisionAppliesOn (provision : String) (d : Date) : Bool :=
  if earlyProvisions.contains provision then decide (inForceDate ≤ d) else decide (appliesFrom ≤ d)

/-- Art. 35, second paragraph: a measure adopted under an early provision enters into force on
    its stated date, but at the earliest on 18 August 2005. -/
def measureEntryIntoForce (stated : Date) : Date :=
  if appliesFrom ≤ stated then stated else appliesFrom

/-- Art. 35, second paragraph: no measure enters into force before 18 August 2005. -/
theorem measure_not_before_application (stated : Date) :
    appliesFrom ≤ measureEntryIntoForce stated := by
  unfold measureEntryIntoForce
  split
  · assumption
  · exact Nat.le_refl _

/-- Art. 35: the early provisions applied before the rest of the Regulation. -/
theorem early_before_application : inForceDate < appliesFrom := by decide

/-- Art. 34: Regulation (EEC) No 3677/90 is repealed with effect from 18 August 2005, the date
    of application of this Regulation. -/
def repeal3677_90 : Date := ⟨2005, 8, 18⟩

/-- Arts. 34 and 35: the repeal coincides with the date of application. -/
theorem repeal_on_application : repeal3677_90 = appliesFrom := rfl

/-! ## Annex: categories -/

/-- Annex: the four categories of scheduled substances. Category 2 is not split (subcategories
    2A and 2B exist only in Regulation 273/2004); Category 4 lists medicinal products. -/
inductive TradeCategory where
  | cat1
  | cat2
  | cat3
  | cat4
  deriving DecidableEq, Repr

/-- Annex: strictness rank, 0 for Category 1 to 3 for Category 4 (Arts. 6, 7, 11 and 12). -/
def TradeCategory.rank : TradeCategory → Nat
  | .cat1 => 0
  | .cat2 => 1
  | .cat3 => 2
  | .cat4 => 3

/-- Annex: Category 3. -/
def TradeCategory.isCat3 : TradeCategory → Bool
  | .cat3 => true
  | _ => false

/-- Annex: Category 4. -/
def TradeCategory.isCat4 : TradeCategory → Bool
  | .cat4 => true
  | _ => false

/-- Annex: the category, in this Regulation, of an entry of Annex I to Regulation 273/2004;
    subcategories 2A and 2B both fall in Category 2. -/
def ofCategory : DrugPrecursors.Category → TradeCategory
  | .cat1 => .cat1
  | .cat2A => .cat2
  | .cat2B => .cat2
  | .cat3 => .cat3

/-- Annex, Categories 1 to 3: the same entries as Annex I to Regulation 273/2004 (reused). -/
def annexCategories1to3 : List DrugPrecursors.Entry := DrugPrecursors.annexI

/-- Annex: 41 entries in Category 1, 6 in Category 2 and 6 in Category 3. -/
theorem annex_counts :
    (annexCategories1to3.filter (fun e => ofCategory e.category == .cat1)).length = 41 ∧
    (annexCategories1to3.filter (fun e => ofCategory e.category == .cat2)).length = 6 ∧
    (annexCategories1to3.filter (fun e => ofCategory e.category == .cat3)).length = 6 := by
  decide

/-- Annex, Category 4: the active substance of an entry. -/
inductive Cat4Substance where
  | ephedrine
  | pseudoephedrine
  deriving DecidableEq, Repr

/-- Annex, Category 4: the Category 1 entry of the active substance. -/
def Cat4Substance.entry : Cat4Substance → DrugPrecursors.Entry
  | .ephedrine => DrugPrecursors.ephedrine
  | .pseudoephedrine => DrugPrecursors.pseudoephedrine

/-- Annex, Category 4: an entry, with its active substance and its CN codes. -/
structure Cat4Entry where
  name : String
  substance : Cat4Substance
  cn : List String
  deriving Repr

/-- Annex, Category 4: the two entries (medicinal and veterinary medicinal products containing
    ephedrine or pseudoephedrine, or their salts). -/
def annexCategory4 : List Cat4Entry :=
  [ ⟨"Medicinal products and veterinary medicinal products containing ephedrine or its salts",
      .ephedrine, ["3003 41 00", "3004 41 00"]⟩,
    ⟨"Medicinal products and veterinary medicinal products containing pseudo-ephedrine or its salts",
      .pseudoephedrine, ["3003 42 00", "3004 42 00"]⟩ ]

/-- Annex, Category 4: two entries with two CN codes each, one per active substance. -/
theorem annexCategory4_shape :
    annexCategory4.length = 2 ∧ annexCategory4.all (fun e => e.cn.length == 2) = true ∧
    annexCategory4.map (·.substance) = [.ephedrine, .pseudoephedrine] := by
  decide

/-- Annex, Category 4: a content item is ephedrine or pseudoephedrine, or one of their salts. -/
def isCat4Active (x : DrugPrecursors.Entry × DrugPrecursors.Form) : Bool :=
  (x.1.cn == DrugPrecursors.ephedrine.cn || x.1.cn == DrugPrecursors.pseudoephedrine.cn) &&
    (match x.2 with
     | .base => true
     | .salt _ => true
     | _ => false)

/-! ## Art. 2(a): scheduled substances -/

/-- Art. 2(a) and the Annex: the category of a product on date `d`, if it is a scheduled
    substance. A (veterinary) medicinal product is scheduled only in Category 4, if it contains
    ephedrine, pseudoephedrine or their salts; any other product is classified as under
    Regulation 273/2004 (`DrugPrecursors.Product.categoryOn`), with Category 2 merged. -/
def tradeCategoryOn (p : DrugPrecursors.Product) (d : Date) : Option TradeCategory :=
  if p.medicinal then
    if p.contents.any isCat4Active then some .cat4 else none
  else (p.categoryOn d).map ofCategory

/-- Art. 2(a): a medicinal product is scheduled in Category 4 or not at all. -/
theorem medicinal_only_cat4 (p : DrugPrecursors.Product) (h : p.medicinal = true) (d : Date) :
    tradeCategoryOn p d = none ∨ tradeCategoryOn p d = some .cat4 := by
  unfold tradeCategoryOn
  simp only [h, ite_true]
  split
  · exact Or.inr rfl
  · exact Or.inl rfl

/-- Art. 2(a): a product that is not a medicinal product is classified as under Regulation
    273/2004. -/
theorem non_medicinal_as_273 (p : DrugPrecursors.Product) (h : p.medicinal = false) (d : Date) :
    tradeCategoryOn p d = (p.categoryOn d).map ofCategory := by
  simp [tradeCategoryOn, h]

/-- Art. 2(a) as interpreted in C-369/13: a product containing no Annex substance is not a
    scheduled substance. -/
theorem unlisted_not_scheduled (p : DrugPrecursors.Product) (h : p.contents = []) (d : Date) :
    tradeCategoryOn p d = none := by
  unfold tradeCategoryOn
  cases hm : p.medicinal
  · simp [DrugPrecursors.Product.categoryOn, DrugPrecursors.unlisted_not_scheduled p h d]
  · simp [h]

/-- Art. 2(a) as interpreted in C-627/13 and C-2/14: a medicinal product containing no
    ephedrine, pseudoephedrine or their salts is not a scheduled substance, whatever it contains
    and however extractable. -/
theorem medicinal_outside_cat4_not_scheduled (p : DrugPrecursors.Product)
    (h : p.medicinal = true) (hc : p.contents.any isCat4Active = false) (d : Date) :
    tradeCategoryOn p d = none := by
  simp [tradeCategoryOn, h, hc]

/-- Annex, Category 4: pseudoephedrine hydrochloride tablets (a medicinal product). -/
def coldTablets : DrugPrecursors.Product :=
  { contents := [(DrugPrecursors.pseudoephedrine, .salt false)], mixture := true,
    easilyExtractable := false, medicinal := true }

/-- Art. 2(a) and Category 4: the same medicinal product is scheduled in Category 4 for trade with
    third countries, but is not a scheduled substance under Regulation 273/2004. -/
theorem cat4_contrast_273 :
    tradeCategoryOn coldTablets ⟨2026, 12, 11⟩ = some .cat4 ∧
      coldTablets.scheduledOn ⟨2026, 12, 11⟩ = false := by
  decide

/-! ## Arts. 3 to 5: documentation and labelling -/

/-- Arts. 3 and 5: documentation and labelling apply to Categories 1 to 3, not to Category 4. -/
def documentationAndLabelling (c : TradeCategory) : Bool := !c.isCat4

/-- Art. 3, second subparagraph: the contents of the customs and commercial documents. -/
structure TradeDocument where
  /-- Point (a): the Annex name of the substance (and of the mixture or natural product). -/
  annexName : Bool
  /-- Point (a): followed by the term "DRUG PRECURSORS". -/
  drugPrecursorsTerm : Bool
  /-- Point (b): quantity and weight (and percentage in a mixture, if available). -/
  quantityAndWeight : Bool
  /-- Point (c): names and addresses of exporter, importer, ultimate consignee, intermediary. -/
  parties : Bool
  deriving DecidableEq, Repr

/-- Art. 3: the documentation of an import, export or intermediary activity is compliant. -/
def documentationCompliant (c : TradeCategory) (x : TradeDocument) : Bool :=
  !documentationAndLabelling c ||
    (x.annexName && x.drugPrecursorsTerm && x.quantityAndWeight && x.parties)

/-- Art. 4: the documentation is kept until 31 December of the third year after the year of the
    operation (same rule as Art. 5(5) of Regulation 273/2004, reused). -/
def keepUntil (operation : Date) : Date := DrugPrecursors.retainUntil operation

/-- Art. 4: the retention period covers at least three full years after the operation. -/
theorem keepUntil_three_years {op : Date} (h : op.Valid) : op.addMonths 36 ≤ keepUntil op :=
  DrugPrecursors.retention_covers_three_years h

/-- Art. 4: an image or data medium is acceptable if it matches the documentation, is available
    at all times, can be made readable without delay and analysed by automated means (same four
    conditions as Art. 5(6) of Regulation 273/2004). -/
def mediumAcceptable (matching available readable analysable : Bool) : Bool :=
  DrugPrecursors.reproductionAcceptable matching available readable analysable

/-- Art. 5: labels with the Annex name are affixed on any packaging, except for Category 4. -/
def labellingCompliant (c : TradeCategory) (affixed showsAnnexName : Bool) : Bool :=
  !documentationAndLabelling c || (affixed && showsAnnexName)

/-- Art. 5: Category 3 packaging must be labelled for trade with third countries, whereas
    Art. 7 of Regulation 273/2004 requires labels only for Categories 1 and 2. -/
theorem cat3_labelling_stricter_than_273 :
    labellingCompliant .cat3 false false = false ∧
      DrugPrecursors.labellingCompliant .cat3 false false = true := by
  decide

/-! ## Arts. 6 and 7: licence and registration -/

/-- Art. 1 and Art. 2(c) to (e): the regulated activities. -/
inductive Activity where
  | importing
  | exporting
  | intermediary
  deriving DecidableEq, Repr

/-- Arts. 6(1) and 7(1): the operator, for the licence and registration duties. -/
structure Operator where
  /-- Established in the Union. -/
  establishedInUnion : Bool
  /-- Customs agent or transporter acting solely in that capacity. -/
  agentOrTransporterOnly : Bool
  /-- "Unless otherwise provided": a case where the delegated acts require no licence or
      registration. -/
  delegatedExemption : Bool
  deriving DecidableEq, Repr

/-- Arts. 6(1) and 7(1): the operator falls within the licence and registration duties. -/
def Operator.covered (op : Operator) : Bool :=
  op.establishedInUnion && !op.agentOrTransporterOnly && !op.delegatedExemption

/-- Arts. 6(1) and 7(1): the requirement by category and activity, for a covered operator:
    licence for Category 1, registration for Category 2 and for the export of Category 3,
    nothing otherwise (Category 4 and Category 3 imports and intermediary activities). -/
def baseRequirement : TradeCategory → Activity → DrugPrecursors.Requirement
  | .cat1, _ => .licence
  | .cat2, _ => .registration
  | .cat3, .exporting => .registration
  | .cat3, _ => .none
  | .cat4, _ => .none

/-- Arts. 6(1) and 7(1): what an operator needs before acting on a scheduled substance. -/
def requirement (c : TradeCategory) (a : Activity) (op : Operator) :
    DrugPrecursors.Requirement :=
  if op.covered then baseRequirement c a else .none

/-- Helper for Arts. 6(1) and 7(1): a stricter category never needs less. -/
theorem baseRequirement_antitone (c₁ c₂ : TradeCategory) (h : c₁.rank ≤ c₂.rank)
    (a : Activity) : (baseRequirement c₂ a).rank ≤ (baseRequirement c₁ a).rank := by
  revert h
  cases c₁ <;> cases c₂ <;> cases a <;> decide

/-- Arts. 6(1) and 7(1): a stricter category never needs less, for any activity and operator. -/
theorem requirement_antitone (c₁ c₂ : TradeCategory) (h : c₁.rank ≤ c₂.rank) (a : Activity)
    (op : Operator) : (requirement c₂ a op).rank ≤ (requirement c₁ a op).rank := by
  by_cases hc : op.covered = true
  · simp only [requirement, hc, ite_true]
    exact baseRequirement_antitone c₁ c₂ h a
  · simp [requirement, hc, DrugPrecursors.Requirement.rank]

/-- Art. 6(1): a covered operator needs a licence for any activity in Category 1. -/
theorem cat1_licence (a : Activity) (op : Operator) (h : op.covered = true) :
    requirement .cat1 a op = .licence := by
  simp [requirement, h, baseRequirement]

/-- Arts. 6 and 7: Category 4 needs neither licence nor registration. -/
theorem cat4_no_licence (a : Activity) (op : Operator) : requirement .cat4 a op = .none := by
  cases a <;> simp [requirement, baseRequirement]

/-- Art. 7(1): Category 3 needs a registration only for exports. -/
theorem cat3_only_export (op : Operator) :
    requirement .cat3 .importing op = .none ∧ requirement .cat3 .intermediary op = .none := by
  constructor <;> simp [requirement, baseRequirement]

/-- Arts. 6(1) and 7(1): customs agents and transporters acting solely in that capacity need
    nothing. -/
theorem agent_free (c : TradeCategory) (a : Activity) (op : Operator)
    (h : op.agentOrTransporterOnly = true) : requirement c a op = .none := by
  simp [requirement, Operator.covered, h]

/-! ## Art. 8: licit purposes; Art. 20: import authorisation -/

/-- Arts. 8(1) and 20: the situation of scheduled substances entering the customs territory. -/
inductive EntrySituation where
  | releaseForFreeCirculation
  | otherCustomsProcedure
  | unloadingOrTranshipment
  | temporaryStorage
  | freeZoneTypeIOrFreeWarehouse
  | externalTransit
  deriving DecidableEq, Repr

/-- Arts. 8(1) and 20, second paragraph: the substances are only passing through (unloading or
    transhipment, temporary storage, free zone of control type I or free warehouse, external
    Union transit). -/
def EntrySituation.passing : EntrySituation → Bool
  | .unloadingOrTranshipment => true
  | .temporaryStorage => true
  | .freeZoneTypeIOrFreeWarehouse => true
  | .externalTransit => true
  | _ => false

/-- Art. 8(1): the operator must demonstrate the licit purposes on request. -/
def licitPurposeOnRequest (s : EntrySituation) : Bool := s.passing

/-- Art. 20: an import authorisation is required for Category 1, except when only passing
    through. -/
def importAuthRequired (c : TradeCategory) (s : EntrySituation) : Bool :=
  (c == .cat1) && !s.passing

/-- Art. 20, first paragraph: an import authorisation may only be granted to an operator
    established in the Union. -/
def mayGrantImportAuth (establishedInUnion : Bool) : Bool := establishedInUnion

/-- Arts. 8(1) and 20: for Category 1, the licit-purpose check applies exactly where the import
    authorisation is lifted. -/
theorem import_auth_or_licit_purpose (s : EntrySituation) :
    importAuthRequired .cat1 s = !licitPurposeOnRequest s := by
  cases s <;> rfl

/-- Art. 20: only Category 1 needs an import authorisation. -/
theorem import_auth_only_cat1 (c : TradeCategory) (s : EntrySituation)
    (h : importAuthRequired c s = true) : c = .cat1 := by
  cases c <;> simp_all [importAuthRequired]

/-! ## Art. 11: pre-export notification -/

/-- Art. 11(1): a pre-export notification is required for every export of Categories 1 and 4,
    and for Categories 2 and 3 when the destination is on the list for that category. -/
def penRequired (c : TradeCategory) (destinationListed : Bool) : Bool :=
  match c with
  | .cat1 => true
  | .cat4 => true
  | .cat2 => destinationListed
  | .cat3 => destinationListed

/-- Art. 11(1): the last of the 15 working days allowed to the country of destination, counted
    from the day the notification is sent (day number). -/
def penReplyEnd (hol : List Date) (sent : Date) : Nat := addWorkingDays hol sent.toDays 15

/-- Art. 11(1): the export may be authorised on date `d` after the reply period, if no adverse
    advice was received. -/
def mayAuthoriseAfterPen (hol : List Date) (sent d : Date) (adverseAdvice : Bool) : Bool :=
  !adverseAdvice && decide (penReplyEnd hol sent < d.toDays)

/-- Art. 11(1): the reply period lasts at least 15 calendar days. -/
theorem penReplyEnd_ge (hol : List Date) (sent : Date) :
    sent.toDays + 15 ≤ penReplyEnd hol sent :=
  le_addWorkingDays hol _ 15

/-- Art. 11(1): the reply period ends on a working day. -/
theorem penReplyEnd_isWorking (hol : List Date) (sent : Date) :
    isWorkingDay hol (penReplyEnd hol sent) = true :=
  addWorkingDays_isWorking hol _ 14

/-- Art. 11(1): a later notification never ends the reply period earlier. -/
theorem penReplyEnd_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    penReplyEnd hol a ≤ penReplyEnd hol b :=
  addWorkingDays_mono_start hol h 15

/-- Art. 11(1): no authorisation within 15 calendar days of the notification. -/
theorem no_authorisation_before_period (hol : List Date) (sent d : Date) (adv : Bool)
    (h : mayAuthoriseAfterPen hol sent d adv = true) : sent.toDays + 15 < d.toDays := by
  simp only [mayAuthoriseAfterPen, Bool.and_eq_true, decide_eq_true_eq] at h
  have := penReplyEnd_ge hol sent
  omega

/-- Art. 11(1): adverse advice from the country of destination blocks authorisation. -/
theorem adverse_blocks (hol : List Date) (sent d : Date) :
    mayAuthoriseAfterPen hol sent d true = false := by
  simp [mayAuthoriseAfterPen]

/-! ## Art. 12: export authorisation -/

/-- Art. 12(1): where the substances were stored before export. -/
inductive Storage where
  | none
  /-- Free zone of control type I or free warehouse, placed on the given date. -/
  | freeZoneTypeI (placed : Date)
  /-- Suspensive procedure or free zone of control type II, placed on the given date. -/
  | suspensive (placed : Date)
  deriving DecidableEq, Repr

/-- Art. 12(1): an export of scheduled substances. -/
structure Export where
  category : TradeCategory
  /-- Art. 11(1): the destination is on the delegated list for Category 2 or 3. -/
  destinationListed : Bool
  /-- The export requires a customs declaration. -/
  customsDeclaration : Bool
  storage : Storage
  exitOn : Date
  deriving DecidableEq, Repr

/-- Art. 12(1), first subparagraph: the export requires a customs declaration, or the substances
    leave after at least 10 days in a free zone of control type I or free warehouse. -/
def Export.withinScope (e : Export) : Bool :=
  e.customsDeclaration ||
    (match e.storage with
     | .freeZoneTypeI p => decide (p.toDays + 10 ≤ e.exitOn.toDays)
     | _ => false)

/-- Art. 12(1), second subparagraph: re-export within 10 days of placing under a suspensive
    procedure or in a free zone of control type II. -/
def Export.quickReexport (e : Export) : Bool :=
  match e.storage with
  | .suspensive p => decide (e.exitOn.toDays ≤ p.toDays + 10)
  | _ => false

/-- Art. 12(1): an export authorisation is required: within scope, not a quick re-export, and,
    for Category 3, only where a pre-export notification is required. -/
def exportAuthRequired (e : Export) : Bool :=
  e.withinScope && !e.quickReexport &&
    (!e.category.isCat3 || penRequired e.category e.destinationListed)

/-- Arts. 11(1) and 12(1): an export within scope that needs a pre-export notification also
    needs an export authorisation. -/
theorem pen_implies_auth (e : Export) (hs : e.withinScope = true)
    (hq : e.quickReexport = false) (hp : penRequired e.category e.destinationListed = true) :
    exportAuthRequired e = true := by
  simp [exportAuthRequired, hs, hq, hp]

/-- Art. 12(1), third subparagraph: a Category 3 export to a destination not listed needs no
    export authorisation. -/
theorem cat3_unlisted_free (e : Export) (hc : e.category = .cat3)
    (hd : e.destinationListed = false) : exportAuthRequired e = false := by
  simp [exportAuthRequired, penRequired, TradeCategory.isCat3, hc, hd]

/-- Art. 12(1): for Categories 1, 2 and 4 the authorisation depends only on scope and the
    re-export exception, not on the destination. -/
theorem auth_not_cat3 (e : Export) (hc : e.category.isCat3 = false) :
    exportAuthRequired e = (e.withinScope && !e.quickReexport) := by
  simp [exportAuthRequired, hc]

/-- Art. 12(1), second subparagraph: a quick re-export never needs an export authorisation. -/
theorem quick_reexport_free (e : Export) (h : e.quickReexport = true) :
    exportAuthRequired e = false := by
  simp [exportAuthRequired, h]

/-- Art. 12(2): the export authorisation is issued in the Member State where the exporter is
    established (Member States as codes). -/
def issuingState (exporterEstablishedIn : String) : String := exporterEstablishedIn

/-! ## Art. 13: application and decision -/

/-- Art. 13(1): the contents of the application for an export authorisation. -/
structure ExportApplication where
  /-- Point (a): exporter, importer, other operators, ultimate consignee. -/
  parties : Bool
  /-- Point (b): the Annex name, or for a mixture its name, CN code and the substance. -/
  substance : Bool
  /-- Point (c): quantity and weight. -/
  quantity : Bool
  /-- Point (d): transport arrangements. -/
  transport : Bool
  /-- Point (e): copy of the third-country import authorisation (Art. 17 cases). -/
  importAuthorisationCopy : Bool
  /-- Point (f): number of the licence or registration. -/
  licenceNumber : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1): the application is complete; point (e) only in the Art. 17 cases, point (f) not
    for Category 4 (second subparagraph). -/
def ExportApplication.complete (x : ExportApplication) (c : TradeCategory) (art17 : Bool) :
    Bool :=
  x.parties && x.substance && x.quantity && x.transport &&
    (!art17 || x.importAuthorisationCopy) && (c.isCat4 || x.licenceNumber)

/-- Art. 13(2): the decision deadline (day number), 15 working days from the date the file is
    considered complete; none when the Art. 17 enquiries extend the period. -/
def exportDecisionDeadline (hol : List Date) (fileComplete : Date) (furtherEnquiries : Bool) :
    Option Nat :=
  if furtherEnquiries then none else some (addWorkingDays hol fileComplete.toDays 15)

/-- Art. 21(2): the decision deadline for an import authorisation (day number), 15 working days
    from the date the file is considered complete. -/
def importDecisionDeadline (hol : List Date) (fileComplete : Date) : Nat :=
  addWorkingDays hol fileComplete.toDays 15

/-- Arts. 13(2) and 21(2): without further enquiries, the export and import deadlines coincide. -/
theorem decision_deadlines_agree (hol : List Date) (c : Date) :
    exportDecisionDeadline hol c false = some (importDecisionDeadline hol c) := rfl

/-- Art. 21(2): the decision deadline is at least 15 calendar days after completion and is a
    working day. -/
theorem importDecisionDeadline_bounds (hol : List Date) (c : Date) :
    c.toDays + 15 ≤ importDecisionDeadline hol c ∧
      isWorkingDay hol (importDecisionDeadline hol c) = true :=
  ⟨le_addWorkingDays hol _ 15, addWorkingDays_isWorking hol _ 14⟩

/-! ## Art. 14: itinerary -/

/-- Art. 14(1): if the itinerary and means of transport are not in the application, the
    authorisation is annotated and the operator supplies them at the point of exit before
    departure. -/
def mustSupplyAtExit (itineraryProvided : Bool) : Bool := !itineraryProvided

/-! ## Arts. 15, 16, 23 and 24: refusal, suspension, revocation -/

/-- Arts. 15 and 23: the facts relevant to refusal. -/
structure RefusalFacts where
  /-- Arts. 15(a) and 23(a): the details are incomplete. -/
  incomplete : Bool
  /-- Arts. 15(b) and 23(b): reasonable grounds to suspect false or incorrect details. -/
  suspectedFalse : Bool
  /-- Art. 15(c): in the Art. 17 cases, the import is established as not authorised. -/
  importNotAuthorised : Bool
  /-- Arts. 15(d) and 23(c): reasonable grounds to suspect illicit manufacture. -/
  suspectedIllicit : Bool
  deriving DecidableEq, Repr

/-- Art. 15: the export authorisation is refused. -/
def exportRefused (art17 : Bool) (f : RefusalFacts) : Bool :=
  f.incomplete || f.suspectedFalse || (art17 && f.importNotAuthorised) || f.suspectedIllicit

/-- Art. 23: the import authorisation is refused. -/
def importRefused (f : RefusalFacts) : Bool :=
  f.incomplete || f.suspectedFalse || f.suspectedIllicit

/-- Arts. 15 and 23: every import refusal ground is also an export refusal ground. -/
theorem import_refusal_implies_export (art17 : Bool) (f : RefusalFacts)
    (h : importRefused f = true) : exportRefused art17 f = true := by
  simp only [importRefused, exportRefused, Bool.or_eq_true] at h ⊢
  rcases h with (h | h) | h
  · exact Or.inl (Or.inl (Or.inl h))
  · exact Or.inl (Or.inl (Or.inr h))
  · exact Or.inr h

/-- Art. 15(c): the missing third-country import authorisation is a ground only in the Art. 17
    cases (counterexample to symmetry). -/
theorem art15c_only_art17 :
    exportRefused false ⟨false, false, true, false⟩ = false ∧
      exportRefused true ⟨false, false, true, false⟩ = true := by
  decide

/-- Arts. 16 and 24: the authorisation may be suspended or revoked on reasonable grounds for
    suspecting illicit manufacture. -/
def maySuspendOrRevoke (suspectedIllicit : Bool) : Bool := suspectedIllicit

/-! ## Arts. 18 and 25: validity -/

/-- Arts. 18 and 25: the validity period is lawful: at most six months from issue, unless
    extended in exceptional circumstances. -/
def validityLawful (issued validUntil : Date) (exceptionalExtension : Bool) : Bool :=
  exceptionalExtension || decide (validUntil ≤ issued.addMonths 6)

/-- Art. 18: the goods left the customs territory (Art. 25: entered it) within the validity. -/
def usedInTime (validUntil event : Date) : Bool := decide (event ≤ validUntil)

/-- Arts. 18 and 25: six months exactly is lawful. -/
theorem six_months_lawful (issued : Date) :
    validityLawful issued (issued.addMonths 6) false = true := by
  simp only [validityLawful, Bool.false_or, decide_eq_true_eq]
  exact Nat.le_refl _

/-- Arts. 18 and 25: without extension, a lawful validity ends at most six months after issue. -/
theorem validity_bound (issued v : Date) (h : validityLawful issued v false = true) :
    v ≤ issued.addMonths 6 := by
  simpa [validityLawful] using h

/-! ## Art. 21: import application -/

/-- Art. 21(1): the contents of the application for an import authorisation. -/
structure ImportApplication where
  /-- Point (a): importer, third-country exporter, other operators, ultimate consignee. -/
  parties : Bool
  /-- Point (b): the Annex name, or for a mixture its name, CN code and the substance. -/
  substance : Bool
  /-- Point (c): quantity and weight. -/
  quantity : Bool
  /-- Point (e): number of the licence or registration. -/
  licenceNumber : Bool
  deriving DecidableEq, Repr

/-- Art. 21(1): the application is complete; the transport details of point (d) are required
    only "if available" and are not tested. -/
def ImportApplication.complete (x : ImportApplication) : Bool :=
  x.parties && x.substance && x.quantity && x.licenceNumber

/-! ## Art. 26: powers of the competent authorities -/

/-- Art. 26(1) and (3a): entry into or departure from the customs territory is prohibited:
    scheduled substances on reasonable grounds for suspecting illicit manufacture, non-scheduled
    substances on sufficient evidence. -/
def entryOrDepartureProhibited (scheduled reasonableGrounds sufficientEvidence : Bool) : Bool :=
  if scheduled then reasonableGrounds else sufficientEvidence

/-- Art. 26(5): fees do not exceed the approximate cost of processing (rule of Art. 3(6c) of
    Regulation 273/2004, reused). -/
def feeLawful (fee cost : Nat) : Bool := DrugPrecursors.feeLawful fee cost

/-- Art. 9(1): operators notify immediately any circumstances suggesting diversion (same rule as
    Art. 8(1) of Regulation 273/2004, reused). -/
def mustNotify (scheduled suspicious : Bool) : Bool := DrugPrecursors.mustNotify scheduled suspicious

/-! ## Arts. 30b and 32: delegation and reports -/

/-- Art. 30b(2): the delegation runs from 30 December 2013. -/
def delegationStart : Date := ⟨2013, 12, 30⟩

/-- Art. 30b(2): end of the `n`-th five-year period (0 for the first), tacitly extended. -/
def delegationPeriodEnd (n : Nat) : Date := delegationStart.addMonths (60 * (n + 1))

/-- Art. 30b(2): the Commission report, nine months before the end of the first period. -/
def delegationReportDue : Date := delegationStart.addMonths 51

/-- Art. 30b(2): Parliament or Council may oppose the extension until three months before the
    end of the `n`-th period. -/
def oppositionDeadline (n : Nat) : Date := delegationStart.addMonths (60 * (n + 1) - 3)

/-- Art. 30b(2): the first period ends on 30 December 2018, the report was due on 30 March 2018
    and the opposition deadline was 30 September 2018; the second period ends on
    30 December 2023, the third on 30 December 2028. -/
theorem delegation_dates :
    delegationPeriodEnd 0 = ⟨2018, 12, 30⟩ ∧ delegationReportDue = ⟨2018, 3, 30⟩ ∧
      oppositionDeadline 0 = ⟨2018, 9, 30⟩ ∧ delegationPeriodEnd 1 = ⟨2023, 12, 30⟩ ∧
      delegationPeriodEnd 2 = ⟨2028, 12, 30⟩ ∧
      delegationReportDue < oppositionDeadline 0 ∧ oppositionDeadline 0 < delegationPeriodEnd 0 := by
  decide

/-- Art. 30b(5): end of the objection period (two months, extendable by two), as in Art. 15a(5)
    of Regulation 273/2004 (reused). -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  DrugPrecursors.objectionPeriodEnd notified extended

/-- Art. 32(4): the Commission report on implementation was due by 31 December 2019. -/
def implementationReportDue : Date := ⟨2019, 12, 31⟩

/-! ## Non-vacuity -/

/-- Arts. 6, 11 and 12: a declared export of ephedrine to any destination needs a licence, a
    pre-export notification and an export authorisation. -/
theorem ephedrine_export_witness :
    requirement (ofCategory DrugPrecursors.ephedrine.category) .exporting ⟨true, false, false⟩ =
        .licence ∧
      penRequired .cat1 false = true ∧
      exportAuthRequired ⟨.cat1, false, true, .none, ⟨2026, 12, 11⟩⟩ = true := by
  decide

/-- Arts. 7, 11 and 12: a Category 2 export to an unlisted destination needs a registration and an
    export authorisation but no pre-export notification (counterexample to "authorisation only
    with notification"). -/
theorem cat2_auth_without_pen :
    requirement .cat2 .exporting ⟨true, false, false⟩ = .registration ∧
      penRequired .cat2 false = false ∧
      exportAuthRequired ⟨.cat2, false, true, .none, ⟨2026, 12, 11⟩⟩ = true := by
  decide

/-- Arts. 6, 7, 11 and 12: Category 4 needs a pre-export notification and an export
    authorisation but neither licence nor registration (counterexample to "authorisation
    implies registration"). -/
theorem cat4_auth_without_licence :
    requirement .cat4 .exporting ⟨true, false, false⟩ = .none ∧
      penRequired .cat4 false = true ∧
      exportAuthRequired ⟨.cat4, false, true, .none, ⟨2026, 12, 11⟩⟩ = true := by
  decide

/-! ### Art. 30 of 32005R0111: committee procedure -/

/-- Art. 30(1) of 32005R0111: the Commission is assisted by the Drug Precursors Committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art30Committee : String := "the Drug Precursors Committee"

/-- Art. 30(2) of 32005R0111: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art30ExaminationProcedure : Bool := true

/-- Art. 30(2) of 32005R0111: no provision that a missing opinion bars adoption. -/
def art30NoOpinionBars : Bool := false

end EuLaw.Health.DrugPrecursorsTrade

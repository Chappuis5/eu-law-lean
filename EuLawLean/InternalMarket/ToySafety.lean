import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Chemicals.CLP

/-!
# Directive 2009/48/EC: safety of toys

Directive 2009/48/EC of the European Parliament and of the Council of 18 June 2009 on the safety
of toys, OJ L 170, 30.6.2009, p. 1, ELI <http://data.europa.eu/eli/dir/2009/48/oj>, CELEX
32009L0048.

Version used: the consolidated text 02009L0048-20260829, retrieved from CELLAR on 11 December
2026. It includes the corrigendum C1 (OJ L 355, 31.12.2013) and the amending acts M1 to M18:
Commission Directive 2012/7/EU (M1, cadmium), Commission Regulation (EU) No 681/2013 (M2,
barium), Commission Directives 2014/79/EU (M3) and 2014/81/EU (M4), both amending Appendix C,
2014/84/EU (M5, Appendix A: nickel), (EU) 2015/2115 (M6, formamide), 2015/2116 (M7,
benzisothiazolinone), 2015/2117 (M8, CMI and MI), Council Directive (EU) 2017/738 (M9, lead),
Commission Directives (EU) 2017/774 (M10, phenol), 2017/898 (M11, bisphenol A), 2018/725 (M12,
chromium VI), 2019/1922 (M13, aluminium), 2019/1929 (M14, formaldehyde), 2020/2088 (M15,
fragrances to be labelled), 2020/2089 (M16, prohibited fragrances), 2021/903 (M17, aniline)
and 2026/192 (M18, Appendix A: cobalt). CELLAR records no amending act after M18.

## Replacement by Regulation (EU) 2025/2509

CELLAR records Regulation (EU) 2025/2509 of the European Parliament and of the Council of
26 November 2025 on the safety of toys and repealing Directive 2009/48/EC (OJ L, 2025/2509,
12.12.2025, CELEX 32025R2509) as repealing the Directive. Read in this run:

* Art. 56: the Directive is repealed with effect from 1 August 2030;
* Art. 59: entry into force on the twentieth day following publication; application from
  1 August 2030, Arts. 28 to 44 and 49 to 55 of the Regulation from 1 January 2026;
* Art. 57(1): Member States shall not impede the making available of toys placed on the market
  in conformity with the Directive before 1 August 2030 (no end date is set);
* Art. 57(2): Chapter VIII of the Regulation applies mutatis mutandis instead of Arts. 42, 43
  and 45 of the Directive to those toys;
* Art. 57(3): EC-type examination certificates issued under Art. 20 of the Directive remain
  valid until 1 February 2031, unless they expire before that date.

CELLAR records two corrigenda to the Regulation (32025R2509R(01) of 9 February 2026 and
32025R2509R(02) of 11 August 2026); neither has an English language version (the first exists
only in German, the second in Bulgarian, Danish, Croatian, Polish, Slovak, Spanish and
Swedish), so they do not change the English text read here. Only this switch is modelled; the
substantive rules of the Regulation are not.

Pending proposals were not checked against their text; none is modelled.

## Modelled

* Scope (Art. 2) with the Annex I list of products that are not toys and its quantitative
  criteria; the five toys excluded by Art. 2(2).
* Economic operators: Arts. 3(3) to (7) roles, manufacturers (Art. 4(3), (5), (6), (8)),
  authorised representatives (Art. 5), importers (Art. 6(2), (3), (4), (7), (8)), distributors
  (Art. 7(2), (4)), importers and distributors treated as manufacturers (Art. 8), identification
  of economic operators (Art. 9); the ten-year retention periods.
* Essential safety requirements (Art. 10) and the quantified parts of Annex II: small parts for
  toys for children under 36 months or intended to be put in the mouth (Part I, point 4(d)),
  CMR substances (Part III, points 3 to 7) with the CLP generic concentration limits reused from
  `EuLaw.Chemicals.CLP`, nitrosamines (point 8), allergenic fragrances (points 11 and 12),
  migration limits of elements for the three categories of toy material (point 13), the 24 V
  limit (Part IV, point 1), cleanability (Part V, point 2) and the specific limit values of
  Appendix C.
* Warnings (Art. 11, Annex V Parts A and B).
* Presumption of conformity (Art. 13), CE marking (Arts. 16 and 17), the choice of conformity
  assessment procedure (Art. 19), the five-yearly review and the withdrawal of EC-type
  examination certificates (Art. 20(4), Art. 41(2), (3)), technical documentation (Art. 21(3),
  (4), Annex IV).
* Safeguard procedure (Arts. 42(4), (7), (8), 43, 44) and formal non-compliance (Art. 45).
* Dates: entry into force (Art. 56), transposition and application (Art. 54), transitional
  periods (Art. 53), repeal of Directive 88/378/EEC (Art. 55), replacement by Regulation
  2025/2509.

Not modelled: definitions not used below (Art. 3), the qualitative content of Arts. 4(1), (2),
(4), (7), (9), 6(1), (5), (6), (9), 7(1), (3), (5), 10 and 18 (Boolean inputs at most), the
declaration of conformity (Art. 15, Annex III), formal objections to standards (Art. 14),
notified bodies (Arts. 22 to 38, not read in this run), market surveillance generally
(Arts. 39, 40), committee and delegated powers (Arts. 46, 47), reporting, confidentiality,
reasons and penalties (Arts. 48 to 51), Art. 52, the qualitative particular safety requirements
of Annex II Parts I, II, IV to VI and the CMR classification of individual substances.

The judgments CELLAR links to the Directive are not relied on: C-588/21 concerns access to
harmonised standards under Regulation 1049/2001, and C-360/14 was not read in this run.

## Checked figures and rules

* Art. 2(1): products for play by children under 14; Annex I: collectors' products labelled
  for 14 years and above, skates and skateboards for children over 20 kg, bicycles with a
  maximum saddle height over 435 mm, puzzles over 500 pieces, bows over 120 cm, compressed gas
  guns except water guns, functional educational products over 24 V sold only for teaching.
* Art. 2(2): playground equipment and automatic playing machines for public use, toy vehicles
  with combustion engines, toy steam engines, slings and catapults.
* Art. 4(3), Art. 5(3)(a), Art. 6(8): technical documentation and declaration of conformity
  kept 10 years after placing on the market; Art. 9: 10 years after placing (manufacturer) or
  after supply (other operators).
* Art. 5(2): the obligations of Art. 4(1) and drawing up the technical documentation cannot be
  delegated.
* Art. 8: importer or distributor marketing under its own name or modifying a toy becomes the
  manufacturer.
* Art. 19(2), (3): Module A only where published harmonised standards covering all relevant
  requirements exist, are applied in full and none is restricted, and the manufacturer does not
  ask for third-party verification; otherwise Module B with Module C.
* Art. 20(4): certificate reviewed when the process, raw materials or components change and in
  any case every five years; withdrawn if the toy fails to comply; no new certificate after
  refusal or withdrawal.
* Art. 21(3): deadline of 30 days for the technical documentation, shorter only for serious
  and immediate risk.
* Art. 42(7): a provisional measure is deemed justified if no objection is raised within three
  months of receipt of the information.
* Annex II Part III, point 3: CMR 1A, 1B and 2 under Regulation 1272/2008 prohibited; points 4
  and 5: allowed at or below the classification concentration, if inaccessible, or if listed in
  Appendix A; point 6: nickel in stainless steel; point 7: materials complying with Appendix C.
* Point 8: nitrosamines prohibited at a migration of 0,05 mg/kg or more, nitrosable substances
  at 1 mg/kg or more, in toys for under 36 months or to be placed in the mouth.
* Point 11: 58 prohibited fragrances (55 plus M16 atranol, chloroatranol, methyl heptine
  carbonate), traces up to 100 mg/kg; 71 fragrances to be labelled above 100 mg/kg (entry 10
  deleted by M16, 12 to 72 added by M15); point 12: entries 41 to 55 and 1 to 11 allowed in
  olfactory board games, cosmetic kits and gustative games.
* Point 13: 19 elements, three categories (dry, brittle, powder-like or pliable; liquid or
  sticky; scraped-off), as amended by M1, M2, M9, M12, M13.
* Part IV, point 1: 24 V; Appendix C as amended by M4, M6 to M8, M10, M11, M14, M17.
* Annex V Part B, points 1 to 10.
* Arts. 53 to 56: entry into force 20 July 2009, transposition 20 January 2011, application
  20 July 2011, Part III transition until 20 July 2013, Directive 88/378/EEC repealed on
  20 July 2011 (Art. 2(1) and Annex II Part II Section 3 on 20 July 2013); Annex II Part III
  point 7: food contact fallback until 20 July 2017.

## Differences from the figures in the request

* The Directive sets no general table that has a stricter under-36-month counterpart. The
  limits specific to toys for children under 36 months or intended to be placed in the mouth
  are Appendix C and point 8; point 13 applies to all toys, by material category. The proof of
  "never looser" therefore compares the Appendix C content limits with the CLP concentration
  limits that apply to all toys under points 4(a) and 5(a), and shows that every requirement
  for a toy for under 36 months implies the general one.

## Assumptions

* Annex I is a list of examples ("in particular"); only the listed products are recognised as
  non-toys. The 20 kg criterion of point 3 is read as qualifying roller skates, inline skates and
  skateboards; other sports equipment is excluded without a mass criterion.
* Appendix C binds toys for under 36 months and toys to be placed in the mouth through Art. 10
  and Art. 46(2) and its title; Part III does not say so in terms.
* Point 7 is read per substance and as written, without restriction to such toys: a substance
  for which Appendix C sets a limit and which meets it escapes points 3 to 5.
* Points 4(a) and 5(a) allow concentrations equal to the classification limit ("equal to or
  smaller"), even though CLP classifies a mixture at that limit. A specific concentration limit
  replaces the generic one when the substance has one.
* Point 12 is not available for games intended for children under 36 months.
* Periods of years and months are counted with `Date.addMonths`; a period "of 10 years after"
  covers the anniversary date. "Before 1 August 2030" is strict; certificates remain valid on
  days strictly before 1 February 2031.
* Art. 42(7): the three months are counted with Regulation 1182/71 from the day of receipt.
  Art. 43(1): the Commission's view that a measure is contrary to Union law opens the Union
  procedure whatever the date, since that limb is not tied to the three months.
* Art. 53(1) is read as protecting toys placed before 20 July 2011 under Directive 88/378/EEC;
  their position after 1 August 2030 is not modelled.
-/

namespace EuLaw.InternalMarket.ToySafety

open EuLaw.Time
open EuLaw.Chemicals.CLP (CmrKind CmrCat gcl)

/-! ## Dates (Arts. 53 to 56) and Regulation 2025/2509 -/

/-- Art. 56: publication in OJ L 170 of 30 June 2009. -/
def published : Date := ⟨2009, 6, 30⟩

/-- Art. 56: entry into force on the 20th day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 56: the Directive entered into force on 20 July 2009. -/
theorem inForce_eq : inForce = ⟨2009, 7, 20⟩ := by decide

/-- Art. 54: transposition deadline. -/
def transposition : Date := ⟨2011, 1, 20⟩

/-- Art. 54: national measures apply from 20 July 2011. -/
def application : Date := ⟨2011, 7, 20⟩

/-- Art. 53(2), Art. 55: end of the transition for the chemical requirements of Annex II
    Part III. -/
def chemicalTransitionEnd : Date := ⟨2013, 7, 20⟩

/-- Annex II Part III, point 7: last day of the food contact fallback. -/
def foodContactFallbackEnd : Date := ⟨2017, 7, 20⟩

/-- Regulation 2025/2509 (repealing act), Art. 59: published on 12 December 2025. -/
def regPublished : Date := ⟨2025, 12, 12⟩

/-- Regulation 2025/2509, Art. 59 first paragraph: entry into force on the twentieth day
    following publication. -/
def regInForce : Date := Institutions.OfficialJournal.entryIntoForce regPublished none

/-- Regulation 2025/2509, Art. 59: in force on 1 January 2026, the date from which its Arts. 28
    to 44 and 49 to 55 apply. -/
theorem regInForce_eq : regInForce = ⟨2026, 1, 1⟩ := by decide

/-- Regulation 2025/2509, Arts. 56 and 59: repeal of the Directive and application of the
    Regulation from 1 August 2030. -/
def repealDate : Date := ⟨2030, 8, 1⟩

/-- Regulation 2025/2509, Art. 57(3): last validity of certificates issued under Art. 20. -/
def certificateCap : Date := ⟨2031, 2, 1⟩

/-- Arts. 53 to 56 and the repealing Regulation: the key dates are in chronological order. -/
theorem dates_ordered :
    published < inForce ∧ inForce < transposition ∧ transposition < application ∧
      application < chemicalTransitionEnd ∧ chemicalTransitionEnd < foodContactFallbackEnd ∧
      foodContactFallbackEnd < regInForce ∧ regInForce < repealDate ∧
      repealDate < certificateCap := by
  decide

/-- Arts. 53 and 54, Regulation 2025/2509 Art. 57: the rules a toy may follow, by date of
    placing on the market. -/
inductive Regime where
  /-- Art. 53(1): Directive 88/378/EEC, toys placed before 20 July 2011. -/
  | dir88_378
  /-- Art. 53(2): this Directive except Annex II Part III, with Section 3 of Part II of Annex II
      to Directive 88/378/EEC instead. -/
  | dir2009_48OldChemistry
  /-- This Directive in full (Art. 54). -/
  | dir2009_48
  /-- Regulation 2025/2509 (Art. 59). -/
  | reg2025_2509
  deriving DecidableEq, Repr

/-- Arts. 53 and 54, Regulation 2025/2509 Arts. 56, 57(1) and 59: regimes under which a toy
    placed on the market on `placed` may lawfully be made available, at any later time. -/
def acceptedRegimes (placed : Date) : List Regime :=
  if placed < application then [.dir88_378]
  else if placed < chemicalTransitionEnd then [.dir2009_48, .dir2009_48OldChemistry]
  else if placed < repealDate then [.dir2009_48]
  else [.reg2025_2509]

/-- Regulation 2025/2509 Art. 57(1): a toy placed in conformity with the Directive before
    1 August 2030 stays lawful; there is no sell-off date, since `acceptedRegimes` depends only
    on the date of placing. -/
theorem art57_no_selloff (placed : Date) (h1 : application ≤ placed) (h2 : placed < repealDate) :
    Regime.dir2009_48 ∈ acceptedRegimes placed := by
  have h1' : application.toDays ≤ placed.toDays := h1
  unfold acceptedRegimes
  split
  · rename_i hl
    have : placed.toDays < application.toDays := hl
    omega
  · split
    · simp
    · simp

/-- Regulation 2025/2509 Arts. 56 and 59: from 1 August 2030 only the Regulation applies to
    toys placed on the market. -/
theorem after_repeal (placed : Date) (h : repealDate ≤ placed) :
    acceptedRegimes placed = [.reg2025_2509] := by
  have h' : repealDate.toDays ≤ placed.toDays := h
  have e1 : application.toDays ≤ repealDate.toDays := by decide
  have e2 : chemicalTransitionEnd.toDays ≤ repealDate.toDays := by decide
  unfold acceptedRegimes
  split
  · rename_i hl
    have : placed.toDays < application.toDays := hl
    omega
  · split
    · rename_i _ hl
      have : placed.toDays < chemicalTransitionEnd.toDays := hl
      omega
    · split
      · rename_i _ _ hl
        have : placed.toDays < repealDate.toDays := hl
        omega
      · rfl

/-- Regulation 2025/2509 Art. 57(2): the safeguard rules that apply to a toy placed under the
    Directive, by the date of the procedure step. -/
inductive SafeguardRules where
  /-- Arts. 42, 43 and 45 of the Directive. -/
  | directive
  /-- Chapter VIII of Regulation 2025/2509, mutatis mutandis. -/
  | regulationChapterVIII
  deriving DecidableEq, Repr

/-- Regulation 2025/2509 Art. 57(2): from 1 August 2030, Chapter VIII replaces Arts. 42, 43 and
    45, including for procedures already initiated. -/
def safeguardRules (today : Date) : SafeguardRules :=
  if today < repealDate then .directive else .regulationChapterVIII

/-! ## Scope (Art. 2, Annex I) -/

/-- Annex I: products that, in particular, are not toys, with the parameters of their
    criteria. -/
inductive AnnexIProduct where
  /-- Annex I point 1. -/
  | decorativeForFestivities
  /-- Annex I point 2: collectors' products; excluded only with the 14+ indication. -/
  | collectorsProduct (labelled14Plus : Bool)
  /-- Annex I point 3: sports equipment. -/
  | sportsEquipment
  /-- Annex I point 3: roller skates, inline skates and skateboards, by the body mass of the
      children they are intended for (kg). -/
  | skatesOrSkateboard (bodyMassKg : Nat)
  /-- Annex I point 4: bicycles, by maximum saddle height (mm). -/
  | bicycle (saddleHeightMm : Nat)
  /-- Annex I point 5. -/
  | scooterForSportOrPublicRoads
  /-- Annex I point 6. -/
  | electricVehicleForPublicRoads
  /-- Annex I point 7. -/
  | deepWaterEquipmentOrSwimmingAid
  /-- Annex I point 8: puzzles, by number of pieces. -/
  | puzzle (pieces : Nat)
  /-- Annex I point 9: compressed gas guns and pistols. -/
  | compressedGasGun (waterGun : Bool)
  /-- Annex I point 9: bows for archery, by length (cm). -/
  | bow (lengthCm : Nat)
  /-- Annex I point 10: fireworks. -/
  | fireworks
  /-- Annex I point 10: percussion caps. -/
  | percussionCaps (designedForToys : Bool)
  /-- Annex I point 11. -/
  | sharpPointedMissiles
  /-- Annex I point 12: functional educational products, by nominal voltage (V). -/
  | functionalEducational (voltage : Nat) (soldOnlyForTeaching : Bool)
  /-- Annex I point 13. -/
  | schoolEducational
  /-- Annex I point 14: electronic equipment and peripherals. -/
  | electronicEquipment (designedForChildrenWithPlayValue : Bool)
  /-- Annex I point 15. -/
  | interactiveSoftware
  /-- Annex I point 16. -/
  | babySoother
  /-- Annex I point 17. -/
  | childAppealingLuminaire
  /-- Annex I point 18. -/
  | toyTransformer
  /-- Annex I point 19. -/
  | fashionAccessoryNotForPlay
  deriving DecidableEq, Repr

/-- Annex I: whether the product is excluded from the notion of toy. -/
def AnnexIProduct.excluded : AnnexIProduct → Bool
  | .collectorsProduct l => l
  | .skatesOrSkateboard m => decide (20 < m)
  | .bicycle h => decide (435 < h)
  | .puzzle n => decide (500 < n)
  | .compressedGasGun w => !w
  | .bow l => decide (120 < l)
  | .percussionCaps d => !d
  | .functionalEducational v t => decide (24 < v) && t
  | .electronicEquipment d => !d
  | _ => true

/-- Art. 2(2): toys to which the Directive does not apply. -/
inductive ExcludedToy where
  /-- Art. 2(2)(a). -/
  | publicPlaygroundEquipment
  /-- Art. 2(2)(b). -/
  | publicAutomaticPlayingMachine
  /-- Art. 2(2)(c). -/
  | combustionEngineVehicle
  /-- Art. 2(2)(d). -/
  | steamEngine
  /-- Art. 2(2)(e). -/
  | slingOrCatapult
  deriving DecidableEq, Repr

/-- Art. 2: facts on a product. -/
structure Product where
  /-- Art. 2(1): designed or intended, whether or not exclusively, for play by children under
      14 years of age. -/
  forPlayUnder14 : Bool := true
  /-- Annex I entry the product falls under, if any. -/
  annexI : Option AnnexIProduct := none
  /-- Art. 2(2) category, if any. -/
  excludedToy : Option ExcludedToy := none
  deriving DecidableEq, Repr

/-- Art. 2: result of the scope test. -/
inductive Scope where
  /-- Art. 2(1): not a toy. -/
  | notAToy
  /-- Art. 2(2): a toy outside the Directive. -/
  | excludedToy
  /-- Art. 2(1): a toy covered by the Directive. -/
  | covered
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2), Annex I. -/
def scope (p : Product) : Scope :=
  if !p.forPlayUnder14 then .notAToy
  else match p.annexI with
    | some a => if a.excluded then .notAToy
      else if p.excludedToy.isSome then .excludedToy else .covered
    | none => if p.excludedToy.isSome then .excludedToy else .covered

/-- Annex I point 4: the bicycle threshold is monotone in the saddle height. -/
theorem bicycle_mono {a b : Nat} (hab : a ≤ b) (h : (AnnexIProduct.bicycle a).excluded = true) :
    (AnnexIProduct.bicycle b).excluded = true := by
  simp only [AnnexIProduct.excluded, decide_eq_true_eq] at h ⊢
  omega

/-- Annex I point 8: a puzzle of exactly 500 pieces is still a toy, one of 501 is not. -/
theorem puzzle_boundary :
    scope { annexI := some (.puzzle 500) } = .covered ∧
      scope { annexI := some (.puzzle 501) } = .notAToy := by
  decide

/-- Art. 2(1): a product not intended for children under 14 is never in scope. -/
theorem not_for_children (p : Product) (h : p.forPlayUnder14 = false) :
    scope p = .notAToy := by
  simp [scope, h]

/-! ## Economic operators (Arts. 3 to 9) -/

/-- Art. 3(3) to (7): economic operators. -/
inductive Operator where
  /-- Art. 3(3). -/
  | manufacturer
  /-- Art. 3(4). -/
  | authorisedRepresentative
  /-- Art. 3(5). -/
  | importer
  /-- Art. 3(6). -/
  | distributor
  deriving DecidableEq, Repr

/-- Art. 8: an importer or distributor placing a toy under its own name or trademark, or
    modifying it so that compliance may be affected, is treated as the manufacturer. -/
def effectiveRole (op : Operator) (ownNameOrMark modifiesAffectingCompliance : Bool) : Operator :=
  match op with
  | .importer | .distributor =>
    if ownNameOrMark || modifiesAffectingCompliance then .manufacturer else op
  | _ => op

/-- Art. 8: only importers and distributors can be requalified. -/
theorem effectiveRole_rep (a b : Bool) :
    effectiveRole .authorisedRepresentative a b = .authorisedRepresentative := rfl

/-- Arts. 4(3), 5(3)(a), 6(8): documents kept for market surveillance. -/
inductive Document where
  /-- Art. 21, Annex IV. -/
  | technicalDocumentation
  /-- Art. 15, Annex III. -/
  | declarationOfConformity
  deriving DecidableEq, Repr

/-- Art. 4(3) (manufacturer), Art. 5(3)(a) (authorised representative), Art. 6(8) (importer:
    a copy of the declaration; it only ensures that the technical documentation can be made
    available). Distributors keep neither. -/
def keeps : Operator → List Document
  | .manufacturer => [.technicalDocumentation, .declarationOfConformity]
  | .authorisedRepresentative => [.declarationOfConformity, .technicalDocumentation]
  | .importer => [.declarationOfConformity]
  | .distributor => []

/-- Arts. 4(3), 5(3)(a), 6(8): end of the ten-year retention period after placing on the
    market. -/
def retentionEnd (placed : Date) : Date := placed.addMonths 120

/-- Arts. 4(3), 5(3)(a), 6(8): whether `op` must hold `doc` on `today`. -/
def mustKeep (op : Operator) (doc : Document) (placed today : Date) : Bool :=
  decide (doc ∈ keeps op) && decide (today ≤ retentionEnd placed)

/-- Art. 4(3): the retention period never ends before the toy was placed on the market. -/
theorem placed_le_retentionEnd {placed : Date} (h : placed.Valid) :
    placed ≤ retentionEnd placed :=
  Date.toDays_le_addMonths h 120

/-- Art. 9 second paragraph: end of the period during which suppliers and customers must be
    identified: 10 years after placing (manufacturer) or after being supplied (others). -/
def identificationEnd (op : Operator) (placed supplied : Date) : Date :=
  match op with
  | .manufacturer => placed.addMonths 120
  | _ => supplied.addMonths 120

/-- Art. 4 and Art. 5(2), (3): tasks of the manufacturer. -/
inductive ManufacturerTask where
  /-- Art. 4(1): design and manufacture in accordance with Art. 10 and Annex II. -/
  | designAndManufacture
  /-- Art. 4(2): draw up the technical documentation. -/
  | drawUpTechnicalDocumentation
  /-- Art. 5(3)(a): keep the documents at the disposal of authorities. -/
  | keepDocuments
  /-- Art. 5(3)(b): provide information on reasoned request. -/
  | provideInformation
  /-- Art. 5(3)(c): cooperate on risk elimination. -/
  | cooperate
  /-- Art. 4(8): corrective measures. -/
  | correctiveMeasures
  deriving DecidableEq, Repr

/-- Art. 5(2): tasks that may be entrusted to an authorised representative. -/
def delegable : ManufacturerTask → Bool
  | .designAndManufacture | .drawUpTechnicalDocumentation => false
  | _ => true

/-- Art. 5(3): tasks the mandate must at least allow. -/
def mandateMinimum : List ManufacturerTask := [.keepDocuments, .provideInformation, .cooperate]

/-- Art. 5(2) and (3) are consistent: every mandatory task of the mandate is delegable. -/
theorem mandateMinimum_delegable : mandateMinimum.all delegable = true := by decide

/-- Art. 6(2), (3), (4): what the importer verifies or does before placing a toy. -/
structure ImporterChecks where
  /-- Art. 6(2) first subparagraph: conformity assessment carried out by the manufacturer. -/
  conformityAssessmentDone : Bool := true
  /-- Art. 6(2) second subparagraph: technical documentation drawn up. -/
  technicalDocumentationDrawnUp : Bool := true
  /-- Art. 6(2): CE marking. -/
  ceMarking : Bool := true
  /-- Art. 6(2): required documents accompany the toy. -/
  requiredDocuments : Bool := true
  /-- Art. 6(2), Art. 4(5): type, batch, serial or model number. -/
  identificationNumber : Bool := true
  /-- Art. 6(2), Art. 4(6): manufacturer's name and contact address. -/
  manufacturerContact : Bool := true
  /-- Art. 6(3): the importer's own name and address. -/
  importerContact : Bool := true
  /-- Art. 6(4): instructions and safety information in the required language. -/
  instructionsInLanguage : Bool := true
  /-- Art. 6(2) third subparagraph: reason to believe the toy does not conform. -/
  reasonToBelieveNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(2) to (4): the importer may place the toy on the market. -/
def ImporterChecks.mayPlace (c : ImporterChecks) : Bool :=
  c.conformityAssessmentDone && c.technicalDocumentationDrawnUp && c.ceMarking &&
    c.requiredDocuments && c.identificationNumber && c.manufacturerContact &&
    c.importerContact && c.instructionsInLanguage && !c.reasonToBelieveNonConforming

/-- Art. 7(2): what the distributor verifies before making a toy available. -/
structure DistributorChecks where
  /-- Art. 7(2): CE marking. -/
  ceMarking : Bool := true
  /-- Art. 7(2): required documents. -/
  requiredDocuments : Bool := true
  /-- Art. 7(2): instructions and safety information in a language understood in the Member
      State concerned. -/
  instructionsInLanguage : Bool := true
  /-- Art. 7(2), Art. 4(5). -/
  identificationNumber : Bool := true
  /-- Art. 7(2), Art. 4(6). -/
  manufacturerContact : Bool := true
  /-- Art. 7(2), Art. 6(3): `none` where no importer is involved. -/
  importerContact : Option Bool := none
  /-- Art. 7(2) second subparagraph. -/
  reasonToBelieveNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(2): the distributor may make the toy available. -/
def DistributorChecks.mayMakeAvailable (c : DistributorChecks) : Bool :=
  c.ceMarking && c.requiredDocuments && c.instructionsInLanguage && c.identificationNumber &&
    c.manufacturerContact && c.importerContact.getD true && !c.reasonToBelieveNonConforming

/-- Art. 7(2): a toy without CE marking can never be made available by a distributor. -/
theorem distributor_needs_ce (c : DistributorChecks) (h : c.ceMarking = false) :
    c.mayMakeAvailable = false := by
  simp [DistributorChecks.mayMakeAvailable, h]

/-- Arts. 4(8), 6(7), 7(4): actions owed after placing on the market. -/
inductive Action where
  /-- Arts. 4(8), 6(7): take the corrective measures (conformity, withdrawal, recall). -/
  | takeCorrectiveMeasures
  /-- Art. 7(4): make sure the corrective measures are taken. -/
  | ensureCorrectiveMeasures
  /-- Arts. 4(8), 6(7), 7(4): inform the competent authorities immediately. -/
  | informAuthorities
  deriving DecidableEq, Repr

/-- Arts. 4(8), 6(7), 7(4): actions owed by an operator who considers or has reason to believe
    that a toy it placed or made available is not in conformity. -/
def requiredActions (op : Operator) (reasonToBelieve presentsRisk : Bool) : List Action :=
  if !reasonToBelieve then []
  else
    let corrective : List Action := match op with
      | .manufacturer | .importer => [.takeCorrectiveMeasures]
      | .distributor => [.ensureCorrectiveMeasures]
      | .authorisedRepresentative => []
    if presentsRisk && op != .authorisedRepresentative then corrective ++ [.informAuthorities]
    else corrective

/-! ## Essential safety requirements (Art. 10) and Annex II -/

/-- Annex II Part III, point 13: elements with migration limits. -/
inductive Element where
  | aluminium | antimony | arsenic | barium | boron | cadmium | chromiumIII | chromiumVI
  | cobalt | copper | lead | manganese | mercury | nickel | selenium | strontium | tin
  | organicTin | zinc
  deriving DecidableEq, Repr

/-- Annex II Part III, point 13: all 19 elements. -/
def allElements : List Element :=
  [.aluminium, .antimony, .arsenic, .barium, .boron, .cadmium, .chromiumIII, .chromiumVI, .cobalt,
    .copper, .lead, .manganese, .mercury, .nickel, .selenium, .strontium, .tin, .organicTin,
    .zinc]

/-- Annex II Part III, point 13: the three categories of toy material. -/
inductive MaterialCategory where
  /-- Dry, brittle, powder-like or pliable toy material. -/
  | dry
  /-- Liquid or sticky toy material. -/
  | liquid
  /-- Scraped-off toy material. -/
  | scrapedOff
  deriving DecidableEq, Repr

/-- Annex II Part III, point 13: migration limits in µg/kg (the table gives mg/kg). -/
def migrationLimit : Element → MaterialCategory → Nat
  | .aluminium, .dry => 2250000 | .aluminium, .liquid => 560000
  | .aluminium, .scrapedOff => 28130000
  | .antimony, .dry => 45000 | .antimony, .liquid => 11300 | .antimony, .scrapedOff => 560000
  | .arsenic, .dry => 3800 | .arsenic, .liquid => 900 | .arsenic, .scrapedOff => 47000
  | .barium, .dry => 1500000 | .barium, .liquid => 375000 | .barium, .scrapedOff => 18750000
  | .boron, .dry => 1200000 | .boron, .liquid => 300000 | .boron, .scrapedOff => 15000000
  | .cadmium, .dry => 1300 | .cadmium, .liquid => 300 | .cadmium, .scrapedOff => 17000
  | .chromiumIII, .dry => 37500 | .chromiumIII, .liquid => 9400
  | .chromiumIII, .scrapedOff => 460000
  | .chromiumVI, .dry => 20 | .chromiumVI, .liquid => 5 | .chromiumVI, .scrapedOff => 53
  | .cobalt, .dry => 10500 | .cobalt, .liquid => 2600 | .cobalt, .scrapedOff => 130000
  | .copper, .dry => 622500 | .copper, .liquid => 156000 | .copper, .scrapedOff => 7700000
  | .lead, .dry => 2000 | .lead, .liquid => 500 | .lead, .scrapedOff => 23000
  | .manganese, .dry => 1200000 | .manganese, .liquid => 300000
  | .manganese, .scrapedOff => 15000000
  | .mercury, .dry => 7500 | .mercury, .liquid => 1900 | .mercury, .scrapedOff => 94000
  | .nickel, .dry => 75000 | .nickel, .liquid => 18800 | .nickel, .scrapedOff => 930000
  | .selenium, .dry => 37500 | .selenium, .liquid => 9400 | .selenium, .scrapedOff => 460000
  | .strontium, .dry => 4500000 | .strontium, .liquid => 1125000
  | .strontium, .scrapedOff => 56000000
  | .tin, .dry => 15000000 | .tin, .liquid => 3750000 | .tin, .scrapedOff => 180000000
  | .organicTin, .dry => 900 | .organicTin, .liquid => 200 | .organicTin, .scrapedOff => 12000
  | .zinc, .dry => 3750000 | .zinc, .liquid => 938000 | .zinc, .scrapedOff => 46000000

/-- Annex II Part III, point 13: for every element, liquid or sticky material has the lowest
    limit and scraped-off material the highest. -/
theorem migration_order (e : Element) :
    migrationLimit e .liquid ≤ migrationLimit e .dry ∧
      migrationLimit e .dry ≤ migrationLimit e .scrapedOff := by
  cases e <;> decide

/-- Annex II Part III, point 13: the liquid limit is not exactly a quarter of the dry limit
    (aluminium: 560 mg/kg against 2 250 / 4 = 562,5 mg/kg); the categories are not derived by a
    fixed ratio. -/
theorem migration_not_quarter :
    4 * migrationLimit .aluminium .liquid ≠ migrationLimit .aluminium .dry := by decide

/-- Annex II Part III, point 13: the measured migration (µg/kg) does not exceed the limits;
    the last paragraph disapplies them where accessibility, function, volume or mass clearly
    exclude any hazard from sucking, licking, swallowing or prolonged skin contact. -/
def migrationOk (cat : MaterialCategory) (hazardExcluded : Bool)
    (measured : List (Element × Nat)) : Bool :=
  hazardExcluded || measured.all (fun m => decide (m.2 ≤ migrationLimit m.1 cat))

/-- Annex II Part III, points 4(a) and 5(a), Appendix B Section 2: the concentration limit, in
    µg/kg, for the classification of mixtures under Regulation 1272/2008: the specific
    concentration limit if any, otherwise the generic limit (`gcl` is in units of 0,001 %,
    that is 10 mg/kg). -/
def cmrLimitUgKg (k : CmrKind) (c : CmrCat) (scl : Option Nat) : Nat :=
  scl.getD (gcl (.cmr k c) * 10000)

/-- Annex II Part III, points 4(a) and 5(a): the generic limits are at least 0,1 %
    (1 000 000 µg/kg) for every CMR class and category. -/
theorem generic_cmr_ge (k : CmrKind) (c : CmrCat) : 1000000 ≤ cmrLimitUgKg k c none := by
  cases k <;> cases c <;> decide

/-- Annex II, Appendix C: substances with specific limit values for toys for children under
    36 months or to be placed in the mouth. -/
inductive AppCSubstance where
  | tcep | tcpp | tdcp | bisphenolA | formamide | benzisothiazolinone | cmiMiMixture
  | chloromethylisothiazolinone | methylisothiazolinone | phenol | formaldehyde | aniline
  deriving DecidableEq, Repr

/-- Annex II, Appendix C: toy materials named by the entries. -/
inductive AppCMaterial where
  | any | aqueous | polymeric | foam | resinBondedWood | textile | leather | paper | waterBased
  | fingerPaint | fingerPaintAfterCleavage | asPreservative
  deriving DecidableEq, Repr

/-- Annex II, Appendix C: kind of limit, with the unit of the table. -/
inductive LimitUnit where
  /-- Content limit, mg/kg. -/
  | contentMgKg
  /-- Migration limit, mg/l. -/
  | migrationMgL
  /-- Emission limit, µg/m3. -/
  | emissionUgM3
  /-- Emission limit, ml/m3. -/
  | emissionMlM3
  deriving DecidableEq, Repr

/-- Annex II, Appendix C: one entry; `value` is in thousandths of the unit (µg/kg for content
    limits). -/
structure AppCEntry where
  substance : AppCSubstance
  material : AppCMaterial
  unit : LimitUnit
  value : Nat
  deriving DecidableEq, Repr

/-- Annex II, Appendix C as amended by M4, M6, M7, M8, M10, M11, M14 and M17. -/
def appendixC : List AppCEntry :=
  [ ⟨.tcep, .any, .contentMgKg, 5000⟩, ⟨.tcpp, .any, .contentMgKg, 5000⟩,
    ⟨.tdcp, .any, .contentMgKg, 5000⟩, ⟨.bisphenolA, .any, .migrationMgL, 40⟩,
    ⟨.formamide, .foam, .emissionUgM3, 20000⟩,
    ⟨.benzisothiazolinone, .aqueous, .contentMgKg, 5000⟩,
    ⟨.cmiMiMixture, .aqueous, .contentMgKg, 1000⟩,
    ⟨.chloromethylisothiazolinone, .aqueous, .contentMgKg, 750⟩,
    ⟨.methylisothiazolinone, .aqueous, .contentMgKg, 250⟩,
    ⟨.phenol, .polymeric, .migrationMgL, 5000⟩,
    ⟨.phenol, .asPreservative, .contentMgKg, 10000⟩,
    ⟨.formaldehyde, .polymeric, .migrationMgL, 1500⟩,
    ⟨.formaldehyde, .resinBondedWood, .emissionMlM3, 100⟩,
    ⟨.formaldehyde, .textile, .contentMgKg, 30000⟩,
    ⟨.formaldehyde, .leather, .contentMgKg, 30000⟩,
    ⟨.formaldehyde, .paper, .contentMgKg, 30000⟩,
    ⟨.formaldehyde, .waterBased, .contentMgKg, 10000⟩,
    ⟨.aniline, .textile, .contentMgKg, 30000⟩, ⟨.aniline, .leather, .contentMgKg, 30000⟩,
    ⟨.aniline, .fingerPaint, .contentMgKg, 10000⟩,
    ⟨.aniline, .fingerPaintAfterCleavage, .contentMgKg, 30000⟩ ]

/-- Annex II, Appendix C: the limit for a substance, material and unit, if any. For aniline in
    finger paints `fingerPaint` is the 10 mg/kg free-aniline limit and `fingerPaintAfterCleavage`
    the 30 mg/kg limit after reductive
    cleavage is not listed separately. -/
def appendixCLimit (s : AppCSubstance) (m : AppCMaterial) (u : LimitUnit) : Option Nat :=
  (appendixC.find? (fun e => e.substance == s && e.material == m && e.unit == u)).map (·.value)

/-- Appendix C, Annex II Part III points 4(a) and 5(a): every specific content limit for toys
    for children under 36 months (at most 30 mg/kg) is below the generic CMR classification
    limit for any class and category (at least 0,1 %), so it is never looser. -/
theorem appendixC_content_le_generic (k : CmrKind) (c : CmrCat) :
    appendixC.all (fun e => e.unit != .contentMgKg || decide (e.value ≤ cmrLimitUgKg k c none))
      = true := by
  cases k <;> cases c <;> decide

/-- Annex II Part III, points 3 to 7: one substance in a toy material. -/
structure Constituent where
  /-- Classification as CMR under Regulation 1272/2008, if any. -/
  cmr : Option (CmrKind × CmrCat) := none
  /-- Content in the toy, component or micro-structurally distinct part, µg/kg. -/
  contentUgKg : Nat := 0
  /-- Specific concentration limit of the substance, µg/kg, if any. -/
  sclUgKg : Option Nat := none
  /-- Points 4(b), 5(b): inaccessible to children in any form, including inhalation. -/
  inaccessible : Bool := false
  /-- Points 4(c), 5(c): the use is listed in Appendix A. -/
  appendixAUse : Bool := false
  /-- Point 6: nickel in stainless steel. -/
  nickelInStainlessSteel : Bool := false
  /-- Appendix C limit for this substance and material, thousandths of the unit, if any. -/
  appendixCLimit : Option Nat := none
  /-- Value measured in the unit of the Appendix C limit, thousandths. -/
  appendixCMeasured : Nat := 0
  deriving DecidableEq, Repr

/-- Annex II Part III, points 3 to 6: the CMR prohibition and its derogations. -/
def Constituent.cmrOk (c : Constituent) : Bool :=
  match c.cmr with
  | none => true
  | some (k, cat) =>
    c.nickelInStainlessSteel || decide (c.contentUgKg ≤ cmrLimitUgKg k cat c.sclUgKg) ||
      c.inaccessible || c.appendixAUse

/-- Annex II Part III, point 7: the material complies with an Appendix C limit. -/
def Constituent.meetsAppendixC (c : Constituent) : Bool :=
  match c.appendixCLimit with
  | some l => decide (c.appendixCMeasured ≤ l)
  | none => false

/-- Appendix C (Art. 46(2)): in toys for children under 36 months or to be placed in the
    mouth, any applicable Appendix C limit must be respected. -/
def Constituent.appendixCRespected (c : Constituent) : Bool :=
  match c.appendixCLimit with
  | some l => decide (c.appendixCMeasured ≤ l)
  | none => true

/-- Annex II Part III, points 3 to 7 and Appendix C: `strict` is true for toys intended for
    children under 36 months or to be placed in the mouth. -/
def constituentOk (strict : Bool) (c : Constituent) : Bool :=
  (c.meetsAppendixC || c.cmrOk) && (!strict || c.appendixCRespected)

/-- Annex II Part III, point 8: nitrosamines (limit 0,05 mg/kg) and nitrosable substances
    (1 mg/kg), migration in µg/kg, only for the strict category. -/
def nitrosaminesOk (strict : Bool) (nitrosaminesUgKg nitrosableUgKg : Nat) : Bool :=
  !strict || (decide (nitrosaminesUgKg < 50) && decide (nitrosableUgKg < 1000))

/-- Annex II Part III, point 11: the two lists of allergenic fragrances, by entry number. -/
inductive Fragrance where
  /-- First list: prohibited (entries 1 to 58). -/
  | prohibited (n : Nat)
  /-- Third paragraph list: to be named on the toy if added above 100 mg/kg (entries 1 to 72,
      entry 10 deleted). -/
  | toBeLabelled (n : Nat)
  deriving DecidableEq, Repr

/-- Annex II Part III, point 11: the entry exists in the list as amended by M15 and M16. -/
def Fragrance.valid : Fragrance → Bool
  | .prohibited n => decide (1 ≤ n ∧ n ≤ 58)
  | .toBeLabelled n => decide (1 ≤ n ∧ n ≤ 72 ∧ n ≠ 10)

/-- Annex II Part III, point 12: entries 41 to 55 of the first list and 1 to 11 of the second
    may be used in olfactory board games, cosmetic kits and gustative games. -/
def Fragrance.point12 : Fragrance → Bool
  | .prohibited n => decide (41 ≤ n ∧ n ≤ 55)
  | .toBeLabelled n => decide (1 ≤ n ∧ n ≤ 11)

/-- Annex II Part III, point 11: a fragrance present in a toy. -/
structure FragrancePresence where
  fragrance : Fragrance
  /-- Content, µg/kg. -/
  contentUgKg : Nat
  /-- Point 11 second paragraph: technically unavoidable under good manufacturing practice. -/
  technicallyUnavoidable : Bool := false
  /-- Point 11 third paragraph: named on the toy, label, packaging or leaflet. -/
  named : Bool := false
  deriving DecidableEq, Repr

/-- Annex II Part III, point 12: an olfactory board game, cosmetic kit or gustative game. -/
structure Point12Game where
  /-- Point 12(i): fragrances labelled on the packaging and the Annex V Part B point 10
      warning. -/
  labelledWithWarning : Bool := true
  /-- Point 12(ii): products made by the child comply with the cosmetics rules. -/
  cosmeticsComply : Bool := true
  /-- Point 12(iii): fragrances comply with food law. -/
  foodLawComply : Bool := true
  deriving DecidableEq, Repr

/-- Annex II Part III, point 11: rule for a fragrance outside point 12. -/
def FragrancePresence.point11Ok (f : FragrancePresence) : Bool :=
  match f.fragrance with
  | .prohibited _ => f.technicallyUnavoidable && decide (f.contentUgKg ≤ 100000)
  | .toBeLabelled _ => decide (f.contentUgKg ≤ 100000) || f.named

/-- Annex II Part III, points 11 and 12; point 12 is not available for toys for children under
    36 months. -/
def fragranceOk (under36 : Bool) (game : Option Point12Game) (f : FragrancePresence) : Bool :=
  f.fragrance.valid &&
    (f.point11Ok ||
      (match game with
        | some g => !under36 && f.fragrance.point12 && g.labelledWithWarning &&
            g.cosmeticsComply && g.foodLawComply
        | none => false))

/-- Art. 10 and Annex II: the facts about a toy that the quantified requirements depend on. -/
structure Toy where
  /-- Art. 10(2), Annex II: intended for use by children under 36 months (Art. 3(29)). -/
  under36 : Bool := false
  /-- Annex II Part I point 4(d), Part III point 8, Appendix C: intended to be placed or put in
      the mouth. -/
  forMouth : Bool := false
  /-- Annex II Part III, points 3 to 7. -/
  constituents : List Constituent := []
  /-- Annex II Part III, point 8, µg/kg. -/
  nitrosaminesUgKg : Nat := 0
  /-- Annex II Part III, point 8, µg/kg. -/
  nitrosableUgKg : Nat := 0
  /-- Annex II Part III, point 13. -/
  material : MaterialCategory := .dry
  /-- Annex II Part III, point 13 last paragraph. -/
  migrationHazardExcluded : Bool := false
  /-- Annex II Part III, point 13: measured migration, µg/kg. -/
  migration : List (Element × Nat) := []
  /-- Annex II Part III, point 11. -/
  fragrances : List FragrancePresence := []
  /-- Annex II Part III, point 12. -/
  game : Option Point12Game := none
  /-- Annex II Part I, point 4(d): the toy or a component or detachable part can be swallowed
      or inhaled. -/
  swallowableParts : Bool := false
  /-- Annex II Part V, point 2: the toy can be cleaned (textile toys: washed). -/
  cleanable : Bool := true
  /-- Annex II Part IV, point 1: nominal and accessible voltage, V DC or equivalent. -/
  voltage : Nat := 0
  deriving DecidableEq, Repr

/-- Annex II Part I point 4(d), Part III point 8, Appendix C: the stricter category. -/
def Toy.strict (t : Toy) : Bool := t.under36 || t.forMouth

/-- Art. 10(1) and Annex II: the quantified particular safety requirements, with `strict` for
    toys for children under 36 months or to be placed in the mouth and `under36` for toys for
    children under 36 months. -/
def Toy.compliesWith (strict under36 : Bool) (t : Toy) : Bool :=
  t.constituents.all (constituentOk strict) &&
    nitrosaminesOk strict t.nitrosaminesUgKg t.nitrosableUgKg &&
    migrationOk t.material t.migrationHazardExcluded t.migration &&
    t.fragrances.all (fragranceOk under36 t.game) &&
    (!strict || !t.swallowableParts) &&
    (!under36 || t.cleanable) &&
    decide (t.voltage ≤ 24)

/-- Art. 10(1) and Annex II: the toy meets the quantified particular safety requirements. -/
def Toy.complies (t : Toy) : Bool := t.compliesWith t.strict t.under36

/-- Helper for Annex II: a Boolean requirement that only adds conditions in the strict case. -/
theorem relax {f : Bool → Bool} (h : f true = true → f false = true) (b : Bool)
    (hb : f b = true) : f false = true := by
  cases b
  · exact hb
  · exact h hb

/-- Annex II Part III, point 7 and Appendix C: a constituent acceptable in a toy for children
    under 36 months is acceptable in any toy. -/
theorem constituentOk_relax (c : Constituent) (h : constituentOk true c = true) :
    constituentOk false c = true := by
  simp only [constituentOk, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, rfl⟩

/-- Annex II Part III, points 11 and 12: a fragrance acceptable for a toy for children under
    36 months is acceptable in any toy. -/
theorem fragranceOk_relax (g : Option Point12Game) (f : FragrancePresence)
    (h : fragranceOk true g f = true) : fragranceOk false g f = true := by
  cases g <;> simp_all [fragranceOk]

/-- Annex II, Appendix C: the requirements for toys intended for children under 36 months or to
    be placed in the mouth are never looser than the general ones. Every toy that complies as
    such a toy also complies as a toy for older children. -/
theorem strict_never_looser (t : Toy) (h : t.complies = true) :
    { t with under36 := false, forMouth := false }.complies = true := by
  show Toy.compliesWith false false t = true
  unfold Toy.complies Toy.compliesWith at h
  unfold Toy.compliesWith
  simp only [Bool.and_eq_true] at h ⊢
  obtain ⟨⟨⟨⟨⟨⟨h1, _⟩, h3⟩, h4⟩, _⟩, _⟩, h7⟩ := h
  refine ⟨⟨⟨⟨⟨⟨?_, rfl⟩, h3⟩, ?_⟩, rfl⟩, rfl⟩, h7⟩
  · rw [List.all_eq_true] at h1 ⊢
    intro c hc
    exact relax (f := fun b => constituentOk b c) (constituentOk_relax c) _ (h1 c hc)
  · rw [List.all_eq_true] at h4 ⊢
    intro f hf
    exact relax (f := fun b => fragranceOk b t.game f) (fragranceOk_relax t.game f) _ (h4 f hf)

/-- Annex II Part III, point 8: non-vacuity of `strict_never_looser`: a toy for children
    under 36 months that complies exists. -/
theorem strict_witness : ({ under36 := true, forMouth := true } : Toy).complies = true := by
  decide

/-- Annex II Part III, point 8: the converse of `strict_never_looser` fails: a teether releasing
    0,06 mg/kg nitrosamines complies as a general toy but not as a toy to be placed in the
    mouth. -/
theorem strict_converse_fails :
    ({ forMouth := true, nitrosaminesUgKg := 60 } : Toy).complies = false ∧
      ({ nitrosaminesUgKg := 60 } : Toy).complies = true := by
  decide

/-! ## Warnings (Art. 11, Annex V) -/

/-- Annex V Part B: categories of toys with specific warnings. -/
inductive WarningCategory where
  /-- Point 1. -/
  | notForUnder36
  /-- Point 2. -/
  | activityToy
  /-- Point 3. -/
  | functionalToy
  /-- Point 4. -/
  | chemicalToy (minAge : Nat)
  /-- Point 5. -/
  | skatesScootersBicycles
  /-- Point 6. -/
  | aquaticToy
  /-- Point 7. -/
  | toyInFood
  /-- Point 8. -/
  | protectiveMaskImitation
  /-- Point 9. -/
  | cradleToy
  /-- Point 10. -/
  | fragrancePackaging
  deriving DecidableEq, Repr

/-- Annex V Part B: the wording of the warning. -/
def WarningCategory.text : WarningCategory → String
  | .notForUnder36 => "Not suitable for children under 36 months"
  | .activityToy => "Only for domestic use"
  | .functionalToy => "To be used under the direct supervision of an adult"
  | .chemicalToy a => s!"Not suitable for children under {a} years. For use under adult supervision"
  | .skatesScootersBicycles => "Protective equipment should be worn. Not to be used in traffic"
  | .aquaticToy =>
    "Only to be used in water in which the child is within its depth and under adult supervision"
  | .toyInFood => "Toy inside. Adult supervision recommended"
  | .protectiveMaskImitation => "This toy does not provide protection"
  | .cradleToy => "To prevent possible injury by entanglement, remove this toy when the child " ++
      "starts trying to get up on its hands and knees in a crawling position"
  | .fragrancePackaging => "Contains fragrances that may cause allergies"

/-- Art. 11(1) second subparagraph: the warnings of points 2 to 10 must be used as worded;
    point 1 admits equivalent wording or the graphic symbol. -/
def WarningCategory.asWorded : WarningCategory → Bool
  | .notForUnder36 => false
  | _ => true

/-- Annex V Part B point 1: the warning is needed for toys which might be dangerous for children
    under 36 months, unless manifestly unsuitable for them. -/
def under36WarningRequired (mightBeDangerous manifestlyUnsuitable : Bool) : Bool :=
  mightBeDangerous && !manifestlyUnsuitable

/-- Art. 11(1) third subparagraph: a toy shall not bear a specific warning that conflicts with
    its intended use; the under-36 warning conflicts with a toy intended for such children. -/
def warningAllowed (intendedUnder36 : Bool) : WarningCategory → Bool
  | .notForUnder36 => !intendedUnder36
  | _ => true

/-- Art. 11(1) third subparagraph: a toy intended for children under 36 months never bears the
    "not suitable for children under 36 months" warning. -/
theorem under36_toy_no_under36_warning : warningAllowed true .notForUnder36 = false := rfl

/-- Art. 11(2) second subparagraph: the warnings are preceded by "Warning" or "Warnings". -/
def warningHeading (n : Nat) : String := if n ≤ 1 then "Warning" else "Warnings"

/-- Annex V Part A: user limitations include at least the minimum or maximum age. -/
structure UserLimitations where
  /-- Minimum or maximum age (at least one is required). -/
  minAge : Option Nat := none
  maxAge : Option Nat := none
  /-- Where appropriate: abilities, weight, adult supervision. -/
  abilities : Bool := false
  minWeightKg : Option Nat := none
  maxWeightKg : Option Nat := none
  adultSupervision : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(1), Annex V Part A: the user limitations state an age. -/
def UserLimitations.valid (u : UserLimitations) : Bool := u.minAge.isSome || u.maxAge.isSome

/-! ## Presumption, CE marking and conformity assessment (Arts. 13 to 21) -/

/-- Art. 13: conformity with published harmonised standards gives a presumption of conformity
    with the requirements those standards cover. -/
def presumedConforming (compliesWithStandard referencePublished : Bool) : Bool :=
  compliesWithStandard && referencePublished

/-- Art. 17(1): where the CE marking is affixed. -/
inductive CEPlacement where
  | toy | affixedLabel | packaging | labelOrLeaflet | counterDisplay
  deriving DecidableEq, Repr

/-- Art. 17(1): facts relevant to the place of the CE marking. -/
structure CEContext where
  /-- Small toys and toys consisting of small parts. -/
  smallToy : Bool := false
  /-- Sold in counter displays, affixing otherwise not technically possible, and the display
      was originally the packaging. -/
  counterDisplayCase : Bool := false
  /-- The toy has packaging and the marking on the toy is not visible from outside it. -/
  hiddenByPackaging : Bool := false
  deriving DecidableEq, Repr

/-- Art. 17(1) first subparagraph: places allowed for the CE marking. -/
def placementAllowed (ctx : CEContext) : CEPlacement → Bool
  | .toy | .affixedLabel | .packaging => true
  | .labelOrLeaflet => ctx.smallToy
  | .counterDisplay => ctx.counterDisplayCase

/-- Art. 17: the CE marking is properly affixed: an allowed place, on the packaging as well if
    otherwise hidden (second subparagraph), and before placing on the market (Art. 17(2)). -/
def ceMarkingOk (ctx : CEContext) (places : List CEPlacement) (affixedBeforePlacing : Bool) :
    Bool :=
  !places.isEmpty && places.all (placementAllowed ctx) &&
    (!ctx.hiddenByPackaging || places.contains .packaging) && affixedBeforePlacing

/-- Art. 16(4): a toy without CE marking or otherwise non-compliant may be shown at trade fairs
    only with a sign stating that it does not comply and will not be made available before
    being brought into conformity. -/
def mayBeShownAtFair (compliantWithCE signDisplayed : Bool) : Bool :=
  compliantWithCE || signDisplayed

/-- Art. 19(2), (3): facts on the harmonised standards for a toy. -/
structure StandardsSituation where
  /-- Art. 19(3)(a): published harmonised standards cover all relevant safety requirements. -/
  standardsExist : Bool := true
  /-- Art. 19(3)(b): the manufacturer applied them in full. -/
  appliedInFull : Bool := true
  /-- Art. 19(3)(c): one of them was published with a restriction. -/
  restricted : Bool := false
  /-- Art. 19(3)(d): the manufacturer considers third-party verification necessary. -/
  thirdPartyWanted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 19: conformity assessment procedures of Decision 768/2008/EC, Annex II. -/
inductive Procedure where
  /-- Art. 19(2): internal production control (Module A). -/
  | moduleA
  /-- Art. 19(3), Art. 20: EC-type examination (Module B) with conformity to type (Module C). -/
  | moduleBC
  deriving DecidableEq, Repr

/-- Art. 19(2) and (3). -/
def procedure (s : StandardsSituation) : Procedure :=
  if s.standardsExist && s.appliedInFull && !s.restricted && !s.thirdPartyWanted then .moduleA
  else .moduleBC

/-- Art. 19(3)(a): where no harmonised standards exist, EC-type examination is required. -/
theorem no_standard_typeExamination (s : StandardsSituation) (h : s.standardsExist = false) :
    procedure s = .moduleBC := by
  simp [procedure, h]

/-- Art. 19(3)(b): standards applied only in part require EC-type examination. -/
theorem partial_standard_typeExamination (s : StandardsSituation) (h : s.appliedInFull = false) :
    procedure s = .moduleBC := by
  simp [procedure, h]

/-- Annex IV: contents of the technical documentation. -/
inductive TechDocItem where
  /-- Annex IV(a): design and manufacture, components, materials, safety data sheets. -/
  | designDescription
  /-- Annex IV(b): safety assessment under Art. 18. -/
  | safetyAssessment
  /-- Annex IV(c). -/
  | procedureDescription
  /-- Annex IV(d). -/
  | declarationCopy
  /-- Annex IV(e). -/
  | placesOfManufactureAndStorage
  /-- Annex IV(f). -/
  | notifiedBodySubmissions
  /-- Annex IV(g): test reports, for Module A. -/
  | testReportsModuleA
  /-- Annex IV(h): EC-type examination certificate and conformity to type, for Modules B and
      C. -/
  | typeCertificateModuleBC
  deriving DecidableEq, Repr

/-- Annex IV and Art. 21(1): items the technical documentation contains, by procedure. -/
def techDocItems (p : Procedure) (notifiedBodyInvolved : Bool) : List TechDocItem :=
  [.designDescription, .safetyAssessment, .procedureDescription, .declarationCopy,
    .placesOfManufactureAndStorage] ++
  (if notifiedBodyInvolved then [.notifiedBodySubmissions] else []) ++
  (match p with
    | .moduleA => [.testReportsModuleA]
    | .moduleBC => [.typeCertificateModuleBC])

/-- Annex IV(g), (h): exactly one of the two procedure-specific items is required. -/
theorem techDoc_exclusive (p : Procedure) (nb : Bool) :
    (TechDocItem.testReportsModuleA ∈ techDocItems p nb) ≠
      (TechDocItem.typeCertificateModuleBC ∈ techDocItems p nb) := by
  cases p <;> cases nb <;> decide

/-- Art. 21(3) second subparagraph: number of days the authority grants for the technical
    documentation or a translation: 30, shorter only in case of serious and immediate risk. -/
def docRequestDays (seriousImmediateRisk : Bool) (shorter : Nat) : Nat :=
  if seriousImmediateRisk then min shorter 30 else 30

/-- Art. 21(3), with Regulation 1182/71 for the computation of the period. -/
def docRequestDeadline (hol : List Date) (request : Date) (seriousImmediateRisk : Bool)
    (shorter : Nat) : Date :=
  Reg1182_71.periodEndDate hol request (.days (docRequestDays seriousImmediateRisk shorter))

/-- Art. 21(3): the deadline never exceeds 30 days, and is 30 days without serious risk. -/
theorem docRequestDays_le (r : Bool) (s : Nat) :
    docRequestDays r s ≤ 30 ∧ (r = false → docRequestDays r s = 30) := by
  cases r <;> simp [docRequestDays] <;> omega

/-- Art. 20(4) second subparagraph: the latest date of the next review, five years after the
    last issue or review. -/
def nextReviewDue (lastReview : Date) : Date := lastReview.addMonths 60

/-- Art. 20(4) second subparagraph, Art. 41(3): review required on a change to the
    manufacturing process, raw materials or components, and in any case every five years. -/
def reviewRequired (lastReview today : Date) (changed : Bool) : Bool :=
  changed || decide (nextReviewDue lastReview ≤ today)

/-- An EC-type examination certificate (Art. 20). -/
structure Certificate where
  issued : Date
  /-- Expiry set on the certificate, if any. -/
  expiry : Option Date := none
  /-- Art. 20(4) third subparagraph, Art. 41(2): withdrawn. -/
  withdrawn : Bool := false
  deriving DecidableEq, Repr

/-- Art. 20(4), Regulation 2025/2509 Art. 57(3): the certificate is valid on `d`. -/
def Certificate.validOn (c : Certificate) (d : Date) : Bool :=
  !c.withdrawn && decide (c.issued ≤ d) && decide (d < certificateCap) &&
    (match c.expiry with
      | some e => decide (d < e)
      | none => true)

/-- Regulation 2025/2509 Art. 57(3): no certificate under the Directive is valid on or after
    1 February 2031. -/
theorem validOn_before_cap (c : Certificate) (d : Date) (h : c.validOn d = true) :
    d < certificateCap := by
  simp only [Certificate.validOn, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Art. 20(4) fourth subparagraph: a notified body may not grant a certificate for a toy for
    which one was refused or withdrawn. -/
def mayGrantCertificate (previouslyRefusedOrWithdrawn : Bool) : Bool :=
  !previouslyRefusedOrWithdrawn

/-! ## Safeguard procedure (Arts. 42 to 45) -/

/-- Art. 42(7): end of the period for objections, three months after receipt of the
    information under Art. 42(4), counted with Regulation 1182/71. -/
def objectionDeadline (hol : List Date) (received : Date) : Date :=
  Reg1182_71.periodEndDate hol received (.months 3)

/-- Arts. 42(7) and 43: state of a provisional national measure. -/
inductive Outcome where
  /-- Art. 42(7): deemed justified. -/
  | deemedJustified
  /-- Art. 43(1): Commission evaluation pending. -/
  | pending
  /-- Art. 43(1), (2): Commission decision that the measure is justified. -/
  | justified
  /-- Art. 43(2): decision that the measure is unjustified. -/
  | unjustified
  deriving DecidableEq, Repr

/-- Arts. 42(7) and 43(1): `objection` is the date of the first objection, if any;
    `commissionContrary` means the Commission considers the measure contrary to Union law;
    `decision` is the Commission decision (true: justified), if taken. -/
def outcome (hol : List Date) (received : Date) (objection : Option Date)
    (commissionContrary : Bool) (decision : Option Bool) : Outcome :=
  let timely := match objection with
    | some o => decide (o ≤ objectionDeadline hol received)
    | none => false
  if timely || commissionContrary then
    match decision with
    | none => .pending
    | some true => .justified
    | some false => .unjustified
  else .deemedJustified

/-- Art. 42(7): without objection the measure is deemed justified. -/
theorem no_objection_justified (hol : List Date) (r : Date) (d : Option Bool) :
    outcome hol r none false d = .deemedJustified := rfl

/-- Art. 42(7): an objection after the three months does not open the Union procedure. -/
theorem late_objection (hol : List Date) (r o : Date) (h : objectionDeadline hol r < o)
    (d : Option Bool) : outcome hol r (some o) false d = .deemedJustified := by
  have : ¬ o ≤ objectionDeadline hol r := fun h' =>
    absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [outcome, this]

/-- Arts. 42(8) and 43(2): consequences of the outcome. -/
inductive Consequence where
  /-- Arts. 42(8), 43(2) first subparagraph: all Member States withdraw or restrict the toy. -/
  | allMemberStatesRestrict
  /-- Art. 43(2) second subparagraph: the Member State withdraws its measure. -/
  | measureWithdrawn
  /-- Art. 43(3): the matter goes to the standardisation committee. -/
  | standardsCommittee
  /-- Art. 43(1): wait for the Commission. -/
  | awaitDecision
  deriving DecidableEq, Repr

/-- Arts. 42(5)(b), 42(8), 43(2), (3). -/
def consequences (o : Outcome) (dueToStandards : Bool) : List Consequence :=
  match o with
  | .deemedJustified => [.allMemberStatesRestrict]
  | .justified =>
    [.allMemberStatesRestrict] ++ (if dueToStandards then [.standardsCommittee] else [])
  | .unjustified => [.measureWithdrawn]
  | .pending => [.awaitDecision]

/-- Art. 44: a RAPEX notification replaces the separate notification under Art. 42(4) if it
    says the Directive also requires it and encloses the evidence of Art. 42(5). -/
def separateNotificationNeeded (rapexRequired indicatesDirective evidenceEnclosed : Bool) :
    Bool :=
  !(rapexRequired && indicatesDirective && evidenceEnclosed)

/-- Art. 45(1): formal non-compliance findings. -/
inductive FormalDefect where
  /-- Art. 45(1)(a). -/
  | ceAffixedInViolation
  /-- Art. 45(1)(b). -/
  | ceMissing
  /-- Art. 45(1)(c). -/
  | declarationMissing
  /-- Art. 45(1)(d). -/
  | declarationIncorrect
  /-- Art. 45(1)(e). -/
  | technicalDocumentationIncomplete
  deriving DecidableEq, Repr

/-- Art. 45: the measure required. -/
inductive FormalStep where
  /-- Art. 45(1): require the operator to end the non-compliance. -/
  | requireEnd
  /-- Art. 45(2): restrict, prohibit, recall or withdraw. -/
  | restrictOrProhibit
  deriving DecidableEq, Repr

/-- Art. 45(1), (2): first a request, then restrictive measures if the defect persists. -/
def formalStep (_d : FormalDefect) (persists : Bool) : FormalStep :=
  if persists then .restrictOrProhibit else .requireEnd

/-- Art. 57 of 32009L0048: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art57Addressees : List String := ["Member States"]

end EuLaw.InternalMarket.ToySafety

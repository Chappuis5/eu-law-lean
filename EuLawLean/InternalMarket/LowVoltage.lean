import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation

/-!
# Directive 2014/35/EU: electrical equipment designed for use within certain voltage limits

Directive 2014/35/EU of the European Parliament and of the Council of 26 February 2014 on the
harmonisation of the laws of the Member States relating to the making available on the market
of electrical equipment designed for use within certain voltage limits (recast), OJ L 96,
29.3.2014, p. 357, ELI <http://data.europa.eu/eli/dir/2014/35/oj>, CELEX 32014L0035 (the Low
Voltage Directive).

Version used: the consolidated text 02014L0035-20260530, retrieved from CELLAR on 11 December
2026. It includes the only amending act recorded by CELLAR, Directive (EU) 2024/2749 of
9 October 2024 (M1, OJ L, 2024/2749, 8.11.2024), which added the definitions of Art. 2(15)
and (16) and the emergency procedures of Chapter 4a (Arts. 22a to 22c) linked to the Internal
Market Emergency and Resilience Act, Regulation (EU) 2024/2747. The transposition and
application dates of Directive 2024/2749 itself were not read in this run and are not modelled.

Pending proposals were not checked against their text; none is modelled.

## Modelled

* Scope (Art. 1): the voltage bands for alternating and direct current and the exclusions of
  Annex II, with their internal conditions (domestic plugs and sockets, specialised equipment for
  ships, aircraft or railways complying with international safety provisions, custom built
  evaluation kits).
* Safety objectives (Art. 3, Annex I) as a list of ten objectives; free movement (Art. 4) with
  Uniclima (C-653/21); electricity supply bodies (Art. 5).
* Economic operators (Arts. 6 to 11), reusing the roles of Regulation (EC) No 765/2008 from
  `EuLaw.InternalMarket.Accreditation`: retention for 10 years, non-delegable tasks and minimum
  mandate of the authorised representative, the checks of importers and distributors, corrective
  action, requalification as manufacturer, identification of suppliers and customers.
* Presumption of conformity (Arts. 12 to 14) as a strict cascade: harmonised standards, then IEC
  standards published under Art. 13, then national standards of the Member State of manufacture
  with an equivalent safety level; the three-month objection period of Art. 13(3).
* Conformity assessment: Module A, internal production control (Art. 6(2), Annex III), the
  technical documentation of Annex III point 2, the EU declaration of conformity (Art. 15,
  Annex IV), the CE marking (Arts. 16 and 17), reusing `CEAffixing.lawful` (Art. 30 of
  Regulation 765/2008).
* Safeguard procedure (Arts. 19 to 22): national evaluation and measures, the three-month
  deemed-justified rule, the Union safeguard procedure, compliant equipment presenting a risk,
  formal non-compliance.
* Emergency procedures (Arts. 22a and 22b): the three cumulative conditions, the cases for
  alternative standards, the end of the presumption and the protection of equipment already
  placed on the market.
* Committee procedures referred to (Art. 23(2), (3)); dates: transitional provisions (Art. 25),
  transposition (Art. 26), repeal (Art. 27), entry into force and application (Art. 28).

Not modelled: the market surveillance provisions incorporated by reference (Art. 18), the
prioritisation and mutual assistance of Art. 22c, penalties (Art. 24), Art. 29 (addressees), the
qualitative content of the duties of Arts. 3, 6 to 9 (modelled as Boolean inputs), Annexes V and
VI.

## Checked figures and rules

* Art. 1: 50 to 1 000 V alternating current, 75 to 1 500 V direct current; Annex II lists nine
  items, one of which ("radio-electrical interference") is a phenomenon.
* Art. 2(3) to (7): manufacturer, authorised representative, importer, distributor, economic
  operators, as in Art. 2 of Regulation 765/2008; Art. 2(15), (16) refer to Regulation 2024/2747.
* Art. 3, Annex I: three general conditions (point 1(a) to (c)), four protections against hazards
  arising from the equipment (point 2(a) to (d)), three against external influences (point 3(a)
  to (c)).
* Art. 6(3), Art. 7(2)(a), Art. 8(8), Annex III point 4.2: 10 years after placing on the market.
* Art. 7(1): Art. 6(1) and drawing up the technical documentation are excluded from the mandate.
* Art. 8(2): the importer checks conformity assessment, technical documentation, CE marking,
  documents and Art. 6(5), (6); Art. 9(2): the distributor checks CE marking, documents,
  instructions in a language easily understood, Art. 6(5), (6) and Art. 8(3).
* Art. 9(4): distributors "make sure" corrective measures are taken; manufacturers (Art. 6(8))
  and importers (Art. 8(7)) take them.
* Art. 10: own name or trade mark, or modification that may affect compliance.
* Art. 11: 10 years after being supplied and 10 years after supplying.
* Art. 13(1): IEC standards only "where harmonised standards ... have not been drawn up and
  published"; Art. 13(3): objections within three months; Art. 14: national standards only when
  neither harmonised nor international standards are published, and with an equivalent safety
  level.
* Art. 15(3): one declaration for all Union acts requiring one; Annex IV: seven numbered points,
  the number of the declaration optional (footnote 3).
* Art. 17(1): on the equipment or its data plate; otherwise on the packaging and the
  accompanying documents; Art. 17(2): before placing on the market.
* Art. 19(7): no objection within three months of receipt: deemed justified.
* Art. 20(3): Art. 11 of Regulation 1025/2012 only for shortcomings in harmonised standards.
* Art. 22(1)(a) to (g): seven formal findings; Art. 22(2): measures if non-compliance persists.
* Art. 22a(1) to (3): implementing act under Art. 28 of Regulation 2024/2747, designation as
  crisis-relevant goods, emergency mode activated, cumulatively.
* Art. 22b(5): no presumption from the day following expiry or deactivation; Art. 22b(6):
  equipment placed on the market remains deemed conforming unless sufficient reason to believe it
  presents a risk.
* Arts. 25 to 28: transposition by 19 April 2016, application and repeal of Directive 2006/95/EC
  from 20 April 2016, equipment placed under Directive 2006/95/EC before 20 April 2016,
  publication on 29 March 2014 and entry into force on the twentieth day following it
  (18 April 2014).

## Case law

Uniclima (C-653/21, judgment of 23 March 2023), read on CELLAR in this run: the operative part
interprets Directive 2014/68/EU (pressure equipment), and paragraph 19 states that the
interpretation applies mutatis mutandis to the corresponding provisions of Directive 2014/35.
Paragraphs 24, 27 and 28: Member States may not impose, on equipment bearing the CE marking,
requirements additional to the essential safety requirements for the purposes of making it
available on the market, even for specific fire risks in premises open to the public. It is
used for `art4Precludes`. C-513/23, also linked by CELLAR, concerns public procurement and is
not relied on.

## Assumptions

* Art. 1: "between 50 and 1 000 V" is read as inclusive at both ends; voltages are in millivolts.
* Art. 1: equipment with several voltage ratings (for example AC and DC, or a wide-range input)
  is within the voltage condition if at least one rating falls within the band of its kind of
  current. The Commission's guide on the Directive was not read in this run.
* Annex II: "radio-electrical interference" is a phenomenon: it takes that hazard out of the
  Directive but does not exclude any equipment (`Phenomenon`).
* Annex II: "plugs and socket outlets for domestic use" excludes only those for domestic use;
  the ships, aircraft and railways entry needs both specialisation and compliance with the
  international safety provisions; the evaluation kit entry needs custom building, professional
  users and exclusive use at research and development facilities.
* Arts. 12 to 14: the cascade is assessed for the safety objective at issue; the absence of a
  presumption does not mean non-conformity (Annex III point 2(d) allows other solutions).
* Art. 7(1): only Art. 6(1) and drawing up the technical documentation are excluded from the
  mandate, so carrying out the conformity assessment may be mandated; Annex III point 5 allows
  the obligations of point 4 to be fulfilled by the authorised representative.
* Art. 8(2), Art. 9(2): when there is no importer, the Art. 8(3) check of the distributor is
  satisfied.
* Arts. 13(3), 19(7): the three-month periods are counted under Regulation 1182/71 from
  notification and receipt respectively.
* Art. 18 and the third subparagraph of Art. 19(1) refer to Articles 15(3) and 16 to 29 and
  Article 21 of Regulation 765/2008, which Regulation 2019/1020 deleted with effect from
  16 July 2021 (see `EuLaw.InternalMarket.Accreditation`). The replacement references were not
  checked; they are not modelled.
* Art. 20(1) refers to "the procedure set out in Article 19(3) and (4)"; it is read as written:
  the Union procedure is triggered by objections or by the Commission's view that the measure is
  contrary to Union law.
* Art. 22b(6): "placed on the market" is read as placed on or before the last day of the
  emergency mode.
-/

namespace EuLaw.InternalMarket.LowVoltage

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.InternalMarket.Accreditation (Role CEAffixing)

/-! ## Dates (Arts. 25 to 28) -/

/-- Art. 28: publication in OJ L 96 of 29 March 2014. -/
def published : Date := ⟨2014, 3, 29⟩

/-- Art. 28 first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 28: the Directive entered into force on 18 April 2014. -/
theorem inForce_eq : inForce = ⟨2014, 4, 18⟩ := by decide

/-- Art. 26(1) first subparagraph: transposition by 19 April 2016. -/
def transposition : Date := ⟨2016, 4, 19⟩

/-- Art. 26(1) second subparagraph, Art. 28 second paragraph: application from 20 April 2016. -/
def application : Date := ⟨2016, 4, 20⟩

/-- Art. 27: Directive 2006/95/EC is repealed with effect from 20 April 2016. -/
def repealOf2006_95 : Date := ⟨2016, 4, 20⟩

/-- Arts. 26 to 28: publication, entry into force, transposition and application are in order,
    and the repeal coincides with application. -/
theorem dates_ordered :
    published < inForce ∧ inForce < transposition ∧ transposition < application ∧
      repealOf2006_95 = application := by decide

/-- Arts. 25 and 27: the regime under which equipment was placed on the market. -/
inductive Regime where
  /-- Directive 2006/95/EC, repealed by Art. 27. -/
  | dir2006_95
  /-- This Directive. -/
  | dir2014_35
  deriving DecidableEq, Repr

/-- Arts. 26(1), 27: equipment placed on the market before 20 April 2016 was placed under
    Directive 2006/95/EC, from that date under this Directive. -/
def regimeAt (placed : Date) : Regime :=
  if placed < application then .dir2006_95 else .dir2014_35

/-- Art. 25: equipment may be made available if it complies with this Directive, or if it
    complies with Directive 2006/95/EC and was placed on the market before 20 April 2016. No end
    date is set for the latter. -/
def mayBeMadeAvailable (placed : Date) (complies2014 complies2006 : Bool) : Bool :=
  complies2014 || (complies2006 && decide (placed < application))

/-- Art. 25: equipment placed on 20 April 2016 that complies only with Directive 2006/95/EC is
    not protected. -/
theorem art25_cutoff : mayBeMadeAvailable application false true = false := by decide

/-- Art. 25: equipment placed the day before is protected. -/
theorem art25_day_before : mayBeMadeAvailable ⟨2016, 4, 19⟩ false true = true := by decide

/-! ## Scope (Art. 1, Annex II) -/

/-- Art. 1: the kind of current to which a voltage rating refers. -/
inductive Current where
  /-- Alternating current. -/
  | ac
  /-- Direct current. -/
  | dc
  deriving DecidableEq, Repr

/-- Art. 1: lower limit of the band in millivolts (50 V AC, 75 V DC). -/
def lower : Current → Nat
  | .ac => 50000
  | .dc => 75000

/-- Art. 1: upper limit of the band in millivolts (1 000 V AC, 1 500 V DC). -/
def upper : Current → Nat
  | .ac => 1000000
  | .dc => 1500000

/-- Art. 1: a voltage rating of the equipment, in millivolts. -/
structure Rating where
  /-- Art. 1: alternating or direct current. -/
  current : Current
  /-- Art. 1: the rated voltage in millivolts. -/
  millivolts : Nat
  deriving DecidableEq, Repr

/-- Art. 1: a rating given in whole volts. -/
def volts (c : Current) (v : Nat) : Rating := ⟨c, v * 1000⟩

/-- Art. 1: the rating lies within the band of its kind of current (inclusive, see
    Assumptions). -/
def Rating.inBand (r : Rating) : Bool :=
  decide (lower r.current ≤ r.millivolts) && decide (r.millivolts ≤ upper r.current)

/-- Art. 1: characterisation of the band. -/
theorem inBand_iff (r : Rating) :
    r.inBand = true ↔ lower r.current ≤ r.millivolts ∧ r.millivolts ≤ upper r.current := by
  simp [Rating.inBand]

/-- Art. 1: the boundaries for alternating current: 49 V out, 50 V and 1 000 V in, 1 001 V
    out; 49.999 V and 1 000.001 V out. -/
theorem ac_boundaries :
    (volts .ac 49).inBand = false ∧ (volts .ac 50).inBand = true ∧
      (volts .ac 1000).inBand = true ∧ (volts .ac 1001).inBand = false ∧
      (Rating.mk .ac 49999).inBand = false ∧ (Rating.mk .ac 1000001).inBand = false := by
  decide

/-- Art. 1: the boundaries for direct current: 74 V out, 75 V and 1 500 V in, 1 501 V out. -/
theorem dc_boundaries :
    (volts .dc 74).inBand = false ∧ (volts .dc 75).inBand = true ∧
      (volts .dc 1500).inBand = true ∧ (volts .dc 1501).inBand = false ∧
      (Rating.mk .dc 74999).inBand = false ∧ (Rating.mk .dc 1500001).inBand = false := by
  decide

/-- Art. 1: the bands differ: 60 V is within the band for alternating current but not for
    direct current, 1 200 V the reverse. -/
theorem bands_differ :
    (volts .ac 60).inBand = true ∧ (volts .dc 60).inBand = false ∧
      (volts .ac 1200).inBand = false ∧ (volts .dc 1200).inBand = true := by decide

/-- Art. 1: every voltage from 75 V to 1 000 V is within both bands. -/
theorem common_band (v : Nat) (h1 : 75000 ≤ v) (h2 : v ≤ 1000000) :
    (Rating.mk .ac v).inBand = true ∧ (Rating.mk .dc v).inBand = true := by
  refine ⟨(inBand_iff _).2 ⟨?_, ?_⟩, (inBand_iff _).2 ⟨?_, ?_⟩⟩ <;> simp only [lower, upper] <;>
    omega

/-- Annex II: the equipment listed as outside the scope of the Directive. -/
inductive AnnexII where
  /-- Electrical equipment for use in an explosive atmosphere. -/
  | explosiveAtmosphere
  /-- Electrical equipment for radiology and medical purposes. -/
  | radiologyOrMedical
  /-- Electrical parts for goods and passenger lifts. -/
  | liftParts
  /-- Electricity meters. -/
  | electricityMeter
  /-- Plugs and socket outlets; the flag says whether they are for domestic use. -/
  | plugOrSocket (domesticUse : Bool)
  /-- Electric fence controllers. -/
  | fenceController
  /-- Specialised electrical equipment for use on ships, aircraft or railways; the flag says
      whether it complies with the safety provisions drawn up by international bodies in which
      the Member States participate. -/
  | shipAircraftRailway (compliesInternationalProvisions : Bool)
  /-- Evaluation kits: custom built, destined for professionals, to be used solely at research
      and development facilities for such purposes. -/
  | evaluationKit (customBuilt forProfessionals solelyAtRAndD : Bool)
  deriving DecidableEq, Repr

/-- Annex II: whether the entry takes the equipment out of the Directive, with the conditions
    the entry itself sets. -/
def AnnexII.excludes : AnnexII → Bool
  | .plugOrSocket d => d
  | .shipAircraftRailway c => c
  | .evaluationKit a b c => a && b && c
  | _ => true

/-- Annex II: phenomena. Radio-electrical interference is outside the Directive (see
    Assumptions); other hazards are not. -/
inductive Phenomenon where
  /-- Annex II: radio-electrical interference. -/
  | radioInterference
  /-- Any hazard addressed by Annex I. -/
  | other
  deriving DecidableEq, Repr

/-- Annex II: whether a phenomenon is covered by the Directive. -/
def Phenomenon.covered : Phenomenon → Bool
  | .radioInterference => false
  | .other => true

/-- Art. 1: the facts of an item of electrical equipment relevant to scope. -/
structure Equipment where
  /-- Art. 1: the voltage ratings for which the equipment is designed. -/
  ratings : List Rating := [volts .ac 230]
  /-- Annex II: the entries that may describe the equipment. -/
  annexII : List AnnexII := []
  deriving DecidableEq, Repr

/-- Art. 1, Annex II: the equipment is within the scope of the Directive. -/
def inScope (e : Equipment) : Bool :=
  e.ratings.any Rating.inBand && !(e.annexII.any AnnexII.excludes)

/-- Annex II: an applicable exclusion overrides the voltage condition of Art. 1. -/
theorem exclusion_overrides (e : Equipment) (a : AnnexII) (ha : a ∈ e.annexII)
    (hx : a.excludes = true) : inScope e = false := by
  have h : e.annexII.any AnnexII.excludes = true := List.any_eq_true.mpr ⟨a, ha, hx⟩
  simp [inScope, h]

/-- Art. 1: equipment without any rating within the bands is outside, whatever Annex II says. -/
theorem no_rating_outside (e : Equipment) (h : e.ratings.any Rating.inBand = false) :
    inScope e = false := by
  simp [inScope, h]

/-- Art. 1: adding a further rating never takes equipment out of scope (see Assumptions). -/
theorem inScope_extra_rating (e : Equipment) (r : Rating) (h : inScope e = true) :
    inScope { e with ratings := r :: e.ratings } = true := by
  unfold inScope at h ⊢
  cases h1 : e.ratings.any Rating.inBand <;> cases h2 : e.annexII.any AnnexII.excludes <;>
    simp_all

/-- Annex II: domestic plugs are excluded, industrial plugs are not. -/
theorem plugs_domestic_only :
    inScope { annexII := [.plugOrSocket true] } = false ∧
      inScope { annexII := [.plugOrSocket false] } = true := by decide

/-- Annex II: specialised railway equipment is excluded only if it complies with the
    international safety provisions. -/
theorem railway_needs_compliance :
    inScope { ratings := [volts .ac 400], annexII := [.shipAircraftRailway true] } = false ∧
      inScope { ratings := [volts .ac 400], annexII := [.shipAircraftRailway false] } = true := by
  decide

/-- Art. 1: a 230 V kettle is within the Directive (non-vacuity witness). -/
theorem kettle_in_scope : inScope {} = true := by decide

/-! ## Safety objectives (Art. 3, Annex I), free movement (Art. 4), supply bodies (Art. 5) -/

/-- Art. 3 second paragraph, Annex I: the principal elements of the safety objectives. -/
inductive Objective where
  /-- Annex I point 1(a): essential characteristics marked on the equipment or a document. -/
  | characteristicsMarked
  /-- Annex I point 1(b): safe and proper assembly and connection. -/
  | safeAssembly
  /-- Annex I point 1(c): design ensuring protection against the hazards of points 2 and 3. -/
  | protectiveDesign
  /-- Annex I point 2(a): protection against direct or indirect contact. -/
  | contact
  /-- Annex I point 2(b): no dangerous temperatures, arcs or radiation. -/
  | temperatureArcsRadiation
  /-- Annex I point 2(c): non-electrical dangers revealed by experience. -/
  | nonElectrical
  /-- Annex I point 2(d): insulation suitable for foreseeable conditions. -/
  | insulation
  /-- Annex I point 3(a): expected mechanical requirements. -/
  | mechanical
  /-- Annex I point 3(b): resistance to non-mechanical influences. -/
  | nonMechanical
  /-- Annex I point 3(c): foreseeable conditions of overload. -/
  | overload
  deriving DecidableEq, Repr

/-- Annex I: all ten objectives. -/
def allObjectives : List Objective :=
  [.characteristicsMarked, .safeAssembly, .protectiveDesign, .contact, .temperatureArcsRadiation,
    .nonElectrical, .insulation, .mechanical, .nonMechanical, .overload]

/-- Annex I: the list is complete and has ten elements. -/
theorem allObjectives_complete (o : Objective) : o ∈ allObjectives ∧ allObjectives.length = 10 := by
  cases o <;> decide

/-- Art. 3 first paragraph: equipment may be made available only if, built in accordance with
    good engineering practice in safety matters, it does not endanger persons, domestic animals
    or property when properly installed, maintained and used as intended (Boolean inputs). -/
def art3Ok (goodEngineeringPractice endangersWhenProperlyUsed : Bool) : Bool :=
  goodEngineeringPractice && !endangersWhenProperlyUsed

/-- Art. 4, read with Uniclima (C-653/21, paragraphs 19, 24, 27, 28): a national measure. -/
structure NationalMeasure where
  /-- Art. 4: the equipment complies with the Directive (and bears the CE marking). -/
  equipmentComplies : Bool := true
  /-- Art. 4: the measure concerns an aspect covered by the Directive. -/
  aspectCovered : Bool := true
  /-- C-653/21, paragraph 24: the measure imposes requirements additional to the safety
      objectives for making the equipment available on the market. -/
  additionalMarketRequirement : Bool := true
  /-- C-653/21, paragraph 28: the measure is motivated by specific risks, such as fire in
      premises open to the public. -/
  specificLocalRisk : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4 and C-653/21: the measure is precluded. The motivation of the measure plays no
    part. -/
def art4Precludes (m : NationalMeasure) : Bool :=
  m.equipmentComplies && m.aspectCovered && m.additionalMarketRequirement

/-- C-653/21, paragraph 28: a specific local risk does not save an additional requirement. -/
theorem local_risk_irrelevant (m : NationalMeasure) :
    art4Precludes { m with specificLocalRisk := true } = art4Precludes m := rfl

/-- Art. 4: equipment that does not comply is not protected by free movement. -/
theorem art4_noncompliant (m : NationalMeasure) (h : m.equipmentComplies = false) :
    art4Precludes m = false := by
  simp [art4Precludes, h]

/-- Art. 5: electricity supply bodies may not impose, for connection to the grid or supply,
    safety requirements stricter than the safety objectives. -/
def supplyRequirementAllowed (stricterThanObjectives : Bool) : Bool := !stricterThanObjectives

/-! ## Economic operators (Arts. 6 to 11) -/

/-- Art. 10: an importer or distributor that places equipment on the market under its own name
    or trade mark, or modifies it so that compliance may be affected, is a manufacturer. Roles
    are those of Art. 2(3) to (6), shared with Regulation 765/2008. -/
def effectiveRole (r : Role) (ownNameOrMark modifiesAffectingCompliance : Bool) : Role :=
  match r with
  | .importer | .distributor =>
    if ownNameOrMark || modifiesAffectingCompliance then .manufacturer else r
  | _ => r

/-- Art. 10: only importers and distributors are requalified. -/
theorem effectiveRole_rep (a b : Bool) :
    effectiveRole .authorisedRepresentative a b = .authorisedRepresentative := rfl

/-- Art. 10: a distributor that only resells, without own branding or modification, stays a
    distributor. -/
theorem effectiveRole_plain : effectiveRole .distributor false false = .distributor := rfl

/-- Arts. 6(3), 7(2)(a), 8(8): the documents kept for the market surveillance authorities. -/
inductive Document where
  /-- Art. 6(2), Annex III point 2. -/
  | technicalDocumentation
  /-- Art. 15, Annex IV. -/
  | declarationOfConformity
  deriving DecidableEq, Repr

/-- Art. 6(3) (manufacturer), Art. 7(2)(a) (authorised representative), Art. 8(8) (importer:
    a copy of the declaration; it only ensures that the technical documentation can be made
    available). Distributors keep neither. -/
def keeps : Role → List Document
  | .manufacturer => [.technicalDocumentation, .declarationOfConformity]
  | .authorisedRepresentative => [.declarationOfConformity, .technicalDocumentation]
  | .importer => [.declarationOfConformity]
  | _ => []

/-- Arts. 6(3), 7(2)(a), 8(8), Annex III point 4.2: end of the 10-year retention period. -/
def retentionEnd (placed : Date) : Date := placed.addMonths 120

/-- Arts. 6(3), 7(2)(a), 8(8): `r` must hold `doc` on `today`. -/
def mustKeep (r : Role) (doc : Document) (placed today : Date) : Bool :=
  decide (doc ∈ keeps r) && decide (today ≤ retentionEnd placed)

/-- Art. 6(3): the retention period never ends before placing on the market. -/
theorem placed_le_retentionEnd {placed : Date} (h : placed.Valid) :
    placed ≤ retentionEnd placed :=
  Date.toDays_le_addMonths h 120

/-- Art. 8(8): an importer keeps a copy of the declaration but not the technical documentation. -/
theorem importer_keeps :
    Document.declarationOfConformity ∈ keeps .importer ∧
      Document.technicalDocumentation ∉ keeps .importer := by decide

/-- Art. 11 second paragraph: end of the period to identify the supplier (10 years after being
    supplied) or the customer (10 years after supplying). -/
def identificationEnd (event : Date) : Date := event.addMonths 120

/-- Art. 11: the operator must still identify the other operator on `today`. -/
def mustIdentify (event today : Date) : Bool := decide (today ≤ identificationEnd event)

/-- Art. 11: the customer period of an operator ends no earlier than its supplier period, since
    it supplies after being supplied. -/
theorem identification_order {received supplied : Date} (h1 : received.Valid)
    (h2 : supplied.Valid) (h : received ≤ supplied) :
    identificationEnd received ≤ identificationEnd supplied :=
  Date.addMonths_mono h1 h2 h 120

/-- Art. 6: the manufacturer's tasks, for Art. 7 (authorised representatives). -/
inductive ManufacturerTask where
  /-- Art. 6(1): design and manufacture in accordance with the safety objectives. -/
  | designAndManufacture
  /-- Art. 6(2): draw up the technical documentation. -/
  | drawUpTechnicalDocumentation
  /-- Art. 6(2): carry out the conformity assessment or have it carried out. -/
  | conformityAssessment
  /-- Art. 6(2) second subparagraph, Annex III point 4: declaration and CE marking. -/
  | declarationAndCE
  /-- Art. 6(3), Art. 7(2)(a): keep the documents for 10 years. -/
  | keepDocuments
  /-- Art. 6(4): series production remains in conformity. -/
  | seriesConformity
  /-- Art. 6(5), (6): identification and contact details. -/
  | identification
  /-- Art. 6(7): instructions and safety information. -/
  | instructions
  /-- Art. 6(8): corrective measures. -/
  | correctiveMeasures
  /-- Art. 6(9), Art. 7(2)(b): information on request. -/
  | provideInformation
  /-- Art. 6(9), Art. 7(2)(c): cooperation with authorities. -/
  | cooperate
  deriving DecidableEq, Repr

/-- Art. 7(1) second subparagraph: Art. 6(1) and drawing up the technical documentation are not
    part of the mandate; other tasks may be. -/
def delegable : ManufacturerTask → Bool
  | .designAndManufacture | .drawUpTechnicalDocumentation => false
  | _ => true

/-- Art. 7(2): the mandate allows at least these tasks. -/
def mandateMinimum : List ManufacturerTask := [.keepDocuments, .provideInformation, .cooperate]

/-- Art. 7: a mandate is valid if written, covers the minimum and contains no excluded task. -/
def mandateValid (written : Bool) (tasks : List ManufacturerTask) : Bool :=
  written && mandateMinimum.all (· ∈ tasks) && tasks.all delegable

/-- Art. 7(1), (2): the minimum tasks are all delegable, so a valid mandate exists. -/
theorem mandateMinimum_valid : mandateValid true mandateMinimum = true := by decide

/-- Art. 7(1): a mandate to draw up the technical documentation is invalid. -/
theorem mandate_no_techdoc (w : Bool) (ts : List ManufacturerTask) :
    mandateValid w (.drawUpTechnicalDocumentation :: ts) = false := by
  simp [mandateValid, delegable]

/-- Art. 8(2): what the importer checks before placing equipment on the market. -/
structure ImporterChecks where
  /-- Art. 8(2): the manufacturer carried out the conformity assessment procedure. -/
  conformityAssessment : Bool := true
  /-- Art. 8(2): the manufacturer drew up the technical documentation. -/
  technicalDocumentation : Bool := true
  /-- Art. 8(2): the equipment bears the CE marking. -/
  ceMarking : Bool := true
  /-- Art. 8(2): the equipment is accompanied by the required documents. -/
  requiredDocuments : Bool := true
  /-- Art. 8(2), Art. 6(5): type, batch or serial number or other identification. -/
  manufacturerIdentification : Bool := true
  /-- Art. 8(2), Art. 6(6): name and postal address of the manufacturer. -/
  manufacturerContact : Bool := true
  /-- Art. 8(2) second subparagraph: the importer considers or has reason to believe the
      equipment does not conform to the safety objectives. -/
  reasonToBelieveNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(2): the importer may place the equipment on the market. -/
def ImporterChecks.mayPlace (c : ImporterChecks) : Bool :=
  c.conformityAssessment && c.technicalDocumentation && c.ceMarking && c.requiredDocuments &&
    c.manufacturerIdentification && c.manufacturerContact && !c.reasonToBelieveNonConforming

/-- Art. 9(2): what the distributor verifies before making equipment available. -/
structure DistributorChecks where
  /-- Art. 9(2): CE marking. -/
  ceMarking : Bool := true
  /-- Art. 9(2): required documents. -/
  requiredDocuments : Bool := true
  /-- Art. 9(2): instructions and safety information in a language easily understood in the
      Member State where the equipment is made available. -/
  instructionsInLanguage : Bool := true
  /-- Art. 9(2), Art. 6(5): manufacturer's identification element. -/
  manufacturerIdentification : Bool := true
  /-- Art. 9(2), Art. 6(6): manufacturer's contact details. -/
  manufacturerContact : Bool := true
  /-- Art. 9(2), Art. 8(3): importer's contact details (true when there is no importer). -/
  importerContact : Bool := true
  /-- Art. 9(2) second subparagraph: reason to believe in non-conformity. -/
  reasonToBelieveNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(2): the distributor may make the equipment available. -/
def DistributorChecks.mayMakeAvailable (c : DistributorChecks) : Bool :=
  c.ceMarking && c.requiredDocuments && c.instructionsInLanguage && c.manufacturerIdentification
    && c.manufacturerContact && c.importerContact && !c.reasonToBelieveNonConforming

/-- Art. 8(2): an importer may not place equipment whose technical documentation was not drawn
    up. -/
theorem importer_needs_techdoc (c : ImporterChecks) (h : c.technicalDocumentation = false) :
    c.mayPlace = false := by
  simp [ImporterChecks.mayPlace, h]

/-- Art. 9(2): a distributor may not make available equipment without the CE marking. -/
theorem distributor_needs_ce (c : DistributorChecks) (h : c.ceMarking = false) :
    c.mayMakeAvailable = false := by
  simp [DistributorChecks.mayMakeAvailable, h]

/-- Arts. 6(8), 8(2), 8(7), 9(2), 9(4): actions of economic operators. -/
inductive Action where
  /-- Arts. 8(2), 9(2): not place or make available until brought into conformity. -/
  | holdBack
  /-- Arts. 6(8), 8(7): take the corrective measures (conformity, withdrawal or recall). -/
  | takeCorrectiveMeasures
  /-- Art. 9(4): make sure the corrective measures are taken. -/
  | ensureCorrectiveMeasures
  /-- Arts. 8(2), 9(2): inform the manufacturer (and, for a distributor, or the importer). -/
  | informSupplier
  /-- Arts. 6(8), 8(2), 8(7), 9(2), 9(4): inform the market surveillance or competent national
      authorities. -/
  | informAuthorities
  deriving DecidableEq, Repr

/-- Arts. 8(2), 9(2) second subparagraphs: actions before placing or making available, when the
    operator has reason to believe the equipment does not conform. -/
def actionsBefore (r : Role) (presentsRisk : Bool) : List Action :=
  match r with
  | .importer | .distributor =>
    .holdBack :: (if presentsRisk then [.informSupplier, .informAuthorities] else [])
  | _ => []

/-- Arts. 6(8), 8(7), 9(4): actions after placing or making available, when the operator has
    reason to believe the equipment does not conform. -/
def actionsAfter (r : Role) (presentsRisk : Bool) : List Action :=
  let inform := if presentsRisk then [Action.informAuthorities] else []
  match r with
  | .manufacturer | .importer => .takeCorrectiveMeasures :: inform
  | .distributor => .ensureCorrectiveMeasures :: inform
  | _ => []

/-- Art. 9(4): a distributor never takes the corrective measures itself under this rule; it
    makes sure they are taken. -/
theorem distributor_ensures (risk : Bool) :
    Action.takeCorrectiveMeasures ∉ actionsAfter .distributor risk ∧
      Action.ensureCorrectiveMeasures ∈ actionsAfter .distributor risk := by
  cases risk <;> decide

/-! ## Presumption of conformity (Arts. 12 to 14) -/

/-- Arts. 12 to 14: the standards situation for the safety objective at issue. -/
structure StandardsSituation where
  /-- Art. 12: harmonised standards have been drawn up and their references published in the
      Official Journal. -/
  harmonisedPublished : Bool := true
  /-- Art. 12: the equipment conforms to them. -/
  compliesHarmonised : Bool := true
  /-- Art. 13(1), (3): IEC safety provisions published after the procedure of Art. 13(2),
      (3). -/
  internationalPublished : Bool := false
  /-- Art. 13(1): the equipment complies with them. -/
  compliesInternational : Bool := false
  /-- Art. 14: manufactured in accordance with the standards in force in the Member State of
      manufacture. -/
  compliesNational : Bool := false
  /-- Art. 14: it ensures a safety level equivalent to that required in the territory of the
      Member State concerned. -/
  equivalentSafety : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 12 to 14: the basis of a presumption of conformity. -/
inductive Basis where
  /-- Art. 12. -/
  | harmonised
  /-- Art. 13. -/
  | international
  /-- Art. 14. -/
  | national
  deriving DecidableEq, Repr

/-- Arts. 12 to 14: the cascade. Art. 13 applies only where no harmonised standard is published,
    Art. 14 only where neither harmonised nor international standards are published. -/
def presumptionBasis (s : StandardsSituation) : Option Basis :=
  if s.harmonisedPublished then
    if s.compliesHarmonised then some .harmonised else none
  else if s.internationalPublished then
    if s.compliesInternational then some .international else none
  else if s.compliesNational && s.equivalentSafety then some .national else none

/-- Art. 13(1): an international basis requires that no harmonised standard is published. -/
theorem international_needs_no_harmonised (s : StandardsSituation)
    (h : presumptionBasis s = some .international) : s.harmonisedPublished = false := by
  revert h
  obtain ⟨a, b, c, d, e, f⟩ := s
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

/-- Art. 14: a national basis requires that neither harmonised nor international standards are
    published, and an equivalent safety level. -/
theorem national_needs_neither (s : StandardsSituation)
    (h : presumptionBasis s = some .national) :
    s.harmonisedPublished = false ∧ s.internationalPublished = false ∧
      s.equivalentSafety = true := by
  revert h
  obtain ⟨a, b, c, d, e, f⟩ := s
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

/-- Art. 12: equipment conforming to a published harmonised standard is presumed to conform. -/
theorem harmonised_presumed (s : StandardsSituation) (h1 : s.harmonisedPublished = true)
    (h2 : s.compliesHarmonised = true) : presumptionBasis s = some .harmonised := by
  simp [presumptionBasis, h1, h2]

/-- Art. 13(1) counterexample: compliance with a published IEC standard gives no presumption
    once a harmonised standard is published and not followed. -/
theorem harmonised_blocks_international :
    presumptionBasis
      { compliesHarmonised := false, internationalPublished := true, compliesInternational := true }
      = none := by decide

/-- Art. 14 counterexample: national standards of the Member State of manufacture without an
    equivalent safety level give no presumption. -/
theorem national_needs_equivalence :
    presumptionBasis
      { harmonisedPublished := false, compliesHarmonised := false, compliesNational := true }
      = none := by decide

/-- Art. 12: the presumption covers only the objectives covered by the standards (or parts)
    applied. -/
def presumedObjectives (covered : List Objective) : List Objective :=
  allObjectives.filter (· ∈ covered)

/-- Art. 12: all objectives are presumed met only if the standards cover all of them. -/
def fullyPresumed (covered : List Objective) : Bool := allObjectives.all (· ∈ covered)

/-- Art. 12: an objective not covered by the standards applied is not presumed. -/
theorem not_covered_not_presumed (covered : List Objective) (o : Objective) (h : o ∉ covered) :
    o ∉ presumedObjectives covered := by
  simp [presumedObjectives, h]

/-- Art. 13(3): end (day number) of the three-month period for Member States to object to the
    IEC safety provisions notified under Art. 13(2), counted under Regulation 1182/71. -/
def art13ObjectionEnd (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.months 3)

/-- Art. 13(3): the period ends after notification. -/
theorem art13_end_after (hol : List Date) {d : Date} (hd : d.Valid) :
    d.toDays ≤ art13ObjectionEnd hol d := by
  have h1 := lastDay_le_periodEnd hol d (.months 3)
  have h2 := Date.toDays_le_addMonths hd 3
  simp only [Period.lastDay] at h1
  unfold art13ObjectionEnd
  omega

/-- Art. 13(3) second subparagraph: the references of safety provisions to which no objection
    was raised are published for information. -/
def art13Published (objectionRaised : Bool) : Bool := !objectionRaised

/-! ## Conformity assessment (Art. 6(2), Annex III), declaration (Art. 15), CE (Arts. 16, 17) -/

/-- Art. 6(2), Annex III: the conformity assessment procedure. The Directive provides only for
    Module A, internal production control, without a notified body. -/
inductive Procedure where
  /-- Annex III: Module A. -/
  | moduleA
  deriving DecidableEq, Repr

/-- Art. 6(2): the procedure applicable to equipment within scope. -/
def procedure (_e : Equipment) : Procedure := .moduleA

/-- Annex III point 2: the technical documentation. -/
structure TechnicalDocumentation where
  /-- Point 2: an adequate analysis and assessment of the risks. -/
  riskAssessment : Bool := true
  /-- Point 2(a): general description. -/
  generalDescription : Bool := true
  /-- Point 2(b): design and manufacturing drawings and schemes. -/
  drawings : Bool := true
  /-- Point 2(c): explanations of the drawings and of the operation. -/
  explanations : Bool := true
  /-- Point 2(d): the standards of Arts. 12 to 14 applied cover all objectives in full. -/
  standardsInFull : Bool := true
  /-- Point 2(d): standards applied only in part. -/
  standardsInPart : Bool := false
  /-- Point 2(d): the parts applied are specified. -/
  partsSpecified : Bool := false
  /-- Point 2(d): description of the solutions adopted where standards were not applied. -/
  otherSolutionsDescribed : Bool := false
  /-- Point 2(e): results of design calculations and examinations. -/
  calculations : Bool := true
  /-- Point 2(f): test reports. -/
  testReports : Bool := true
  deriving DecidableEq, Repr

/-- Annex III point 2(d): standards listed; parts specified if applied in part; other solutions
    described where standards do not cover everything. -/
def TechnicalDocumentation.pointD (t : TechnicalDocumentation) : Bool :=
  (!t.standardsInPart || t.partsSpecified) && (t.standardsInFull || t.otherSolutionsDescribed)

/-- Annex III point 2: the technical documentation is complete. -/
def TechnicalDocumentation.complete (t : TechnicalDocumentation) : Bool :=
  t.riskAssessment && t.generalDescription && t.drawings && t.explanations && t.pointD &&
    t.calculations && t.testReports

/-- Annex III point 2(d): partly applied standards without description of the other solutions
    make the documentation incomplete. -/
theorem partial_needs_solutions :
    ({ standardsInFull := false, standardsInPart := true, partsSpecified := true } :
      TechnicalDocumentation).complete = false := by decide

/-- Annex III points 2 to 4, Art. 6(2) second subparagraph: the manufacturer may draw up the
    declaration and affix the CE marking only once the documentation is complete, manufacturing
    ensures compliance, and compliance has been demonstrated. -/
def mayDeclareAndMark (t : TechnicalDocumentation) (manufacturingControlled compliant : Bool) :
    Bool :=
  t.complete && manufacturingControlled && compliant

/-- Annex IV: the EU declaration of conformity. -/
structure Declaration where
  /-- Annex IV, footnote 3: the number is optional. -/
  number : Option Nat := none
  /-- Annex IV point 1: product model or product. -/
  productModel : Bool := true
  /-- Annex IV point 2: name and address of the manufacturer or authorised representative. -/
  nameAndAddress : Bool := true
  /-- Annex IV point 3: issued under the sole responsibility of the manufacturer. -/
  soleResponsibility : Bool := true
  /-- Annex IV point 4: object of the declaration allowing traceability. -/
  objectForTraceability : Bool := true
  /-- Annex IV point 5, Art. 15(3): the Union acts listed. -/
  unionActs : List String := ["2014/35/EU"]
  /-- Annex IV point 6: references to the standards or specifications used. -/
  references : Bool := true
  /-- Annex IV: signed, with place and date. -/
  signed : Bool := true
  /-- Art. 15(2): the languages into which it has been translated. -/
  languages : List String := ["en"]
  deriving DecidableEq, Repr

/-- Art. 15(2), (3), Annex IV: the declaration is well formed for the Union acts requiring a
    declaration (`acts`) and the languages required by the Member State (`required`). -/
def Declaration.wellFormed (d : Declaration) (acts required : List String) : Bool :=
  d.productModel && d.nameAndAddress && d.soleResponsibility && d.objectForTraceability &&
    d.references && d.signed && acts.all (· ∈ d.unionActs) && required.all (· ∈ d.languages)

/-- Art. 15(3): a declaration listing only this Directive is not enough for equipment also
    subject to another Union act requiring a declaration (here labelled "other act"). -/
theorem single_declaration :
    ({} : Declaration).wellFormed ["2014/35/EU", "other act"] ["en"] = false ∧
      ({ unionActs := ["2014/35/EU", "other act"] } : Declaration).wellFormed
        ["2014/35/EU", "other act"] ["en"] = true := by decide

/-- Annex IV, footnote 3: the number does not affect validity. -/
theorem number_optional (d : Declaration) (n : Option Nat) (a r : List String) :
    ({ d with number := n }).wellFormed a r = d.wellFormed a r := rfl

/-- Art. 17(1): where the CE marking is placed. -/
inductive CEPlacement where
  /-- On the electrical equipment. -/
  | equipment
  /-- On its data plate. -/
  | dataPlate
  /-- On the packaging. -/
  | packaging
  /-- On the accompanying documents. -/
  | accompanyingDocuments
  deriving DecidableEq, Repr

/-- Arts. 16 and 17: the facts of the CE marking. -/
structure CEFacts where
  /-- Art. 16: the general principles of Art. 30 of Regulation 765/2008. -/
  affixing : CEAffixing := {}
  /-- Art. 17(1): where it is affixed. -/
  places : List CEPlacement := [.dataPlate]
  /-- Art. 17(1): affixing to the equipment or its data plate is possible and warranted. -/
  onProductPossible : Bool := true
  /-- Art. 17(1): visible, legible and indelible. -/
  visibleLegibleIndelible : Bool := true
  /-- Art. 17(2): affixed before placing on the market. -/
  beforePlacing : Bool := true
  deriving DecidableEq, Repr

/-- Art. 17(1): the placement is correct: on the equipment or its data plate, or else on both
    the packaging and the accompanying documents. -/
def placementOk (c : CEFacts) : Bool :=
  if c.onProductPossible then c.places.contains .equipment || c.places.contains .dataPlate
  else c.places.contains .packaging && c.places.contains .accompanyingDocuments

/-- Arts. 16 and 17: the CE marking is correctly affixed. -/
def ceMarkingOk (c : CEFacts) : Bool :=
  c.affixing.lawful && c.visibleLegibleIndelible && c.beforePlacing && placementOk c

/-- Art. 16, Art. 30(1) of Regulation 765/2008: only the manufacturer or its authorised
    representative may affix it. -/
theorem ce_by_manufacturer_or_rep (c : CEFacts) (h : ceMarkingOk c = true) :
    c.affixing.affixedBy.mayAffixCE = true := by
  cases hm : c.affixing.affixedBy.mayAffixCE
  · simp [ceMarkingOk, CEAffixing.lawful, hm] at h
  · rfl

/-- Art. 17(1): where marking the product is impossible, the packaging alone is not enough. -/
theorem packaging_alone_insufficient :
    ceMarkingOk { onProductPossible := false, places := [.packaging] } = false ∧
      ceMarkingOk
        { onProductPossible := false, places := [.packaging, .accompanyingDocuments] }
        = true := by decide

/-! ## Safeguard procedure (Arts. 19 to 22) and committee (Art. 23) -/

/-- Arts. 19 and 21: the facts of a national evaluation. -/
structure Evaluation where
  /-- Art. 19(1): sufficient reason to believe that the equipment presents a risk. -/
  sufficientReason : Bool := true
  /-- Art. 19(1): the equipment does not comply with the Directive. -/
  nonCompliant : Bool := true
  /-- Art. 21(1): the compliant equipment nevertheless presents a risk. -/
  compliantButRisk : Bool := false
  /-- Art. 19(2): non-compliance is not restricted to the national territory. -/
  beyondTerritory : Bool := false
  /-- Art. 19(4): the operator took adequate corrective action within the period. -/
  correctedInTime : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 19 and 21: steps of the national procedure. -/
inductive Step where
  /-- Art. 19(1) first subparagraph: evaluation. -/
  | evaluate
  /-- Art. 19(1) second subparagraph: require corrective action, withdrawal or recall. -/
  | requireCorrection
  /-- Art. 19(2): inform the Commission and the other Member States of the results. -/
  | informResults
  /-- Art. 19(4) first subparagraph: provisional measures. -/
  | provisionalMeasures
  /-- Art. 19(4) second subparagraph: inform the Commission and Member States of them. -/
  | informMeasures
  /-- Art. 21(1): require measures so the compliant equipment no longer presents the risk. -/
  | requireRiskMeasures
  /-- Art. 21(3): immediately inform the Commission and the other Member States. -/
  | informImmediately
  deriving DecidableEq, Repr

/-- Arts. 19(1), (2), (4) and 21(1), (3): the steps the market surveillance authorities take. -/
def nationalSteps (e : Evaluation) : List Step :=
  if !e.sufficientReason then []
  else if e.nonCompliant then
    [.evaluate, .requireCorrection] ++ (if e.beyondTerritory then [.informResults] else []) ++
      (if e.correctedInTime then [] else [.provisionalMeasures, .informMeasures])
  else if e.compliantButRisk then [.evaluate, .requireRiskMeasures, .informImmediately]
  else [.evaluate]

/-- Art. 19(4): provisional measures are taken only if the operator failed to correct in time,
    and only for non-compliant equipment. -/
theorem provisional_only_after_failure (e : Evaluation) (h : Step.provisionalMeasures ∈ nationalSteps e) :
    e.correctedInTime = false ∧ e.nonCompliant = true := by
  revert h
  obtain ⟨a, b, c, d, f⟩ := e
  cases a <;> cases b <;> cases c <;> cases d <;> cases f <;> decide

/-- Art. 19(1): without sufficient reason to believe there is a risk, no step is taken. -/
theorem no_reason_no_steps (e : Evaluation) (h : e.sufficientReason = false) :
    nationalSteps e = [] := by
  simp [nationalSteps, h]

/-- Art. 19(7): end (day number) of the three months from receipt of the information of
    Art. 19(4), counted under Regulation 1182/71. -/
def art19ObjectionEnd (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 3)

/-- Art. 19(7): the provisional measure is deemed justified once the period has run without
    objection from a Member State or the Commission. -/
def deemedJustified (hol : List Date) (received today : Date) (objection : Bool) : Bool :=
  !objection && decide (art19ObjectionEnd hol received < today.toDays)

/-- Art. 19(7): once deemed justified, it stays so later. -/
theorem deemedJustified_mono (hol : List Date) (r : Date) {t u : Date} (h : t ≤ u)
    (o : Bool) (ht : deemedJustified hol r t o = true) : deemedJustified hol r u o = true := by
  have h' : t.toDays ≤ u.toDays := h
  simp only [deemedJustified, Bool.and_eq_true, decide_eq_true_eq] at ht ⊢
  exact ⟨ht.1, by omega⟩

/-- Art. 19(5): the cause of the non-compliance indicated by the authorities. -/
inductive Cause where
  /-- Art. 19(5)(a): failure to meet the safety objectives. -/
  | failsObjectives
  /-- Art. 19(5)(b): shortcomings in the standards of Arts. 12, 13 or 14 conferring a
      presumption. -/
  | standardShortcoming (b : Basis)
  deriving DecidableEq, Repr

/-- Art. 20(1): the Union safeguard procedure starts on objections to the national measure or
    where the Commission considers it contrary to Union legislation. -/
def unionProcedure (objection commissionConsidersContrary : Bool) : Bool :=
  objection || commissionConsidersContrary

/-- Art. 20(2), (3): consequences of the Commission's decision. -/
inductive Outcome where
  /-- Art. 20(2): all Member States withdraw the equipment from their markets. -/
  | allWithdraw
  /-- Art. 20(2), (3): withdrawal and the procedure of Art. 11 of Regulation 1025/2012 on the
      harmonised standard. -/
  | allWithdrawAndStandardObjection
  /-- Art. 20(2): the Member State concerned withdraws its measure. -/
  | measureWithdrawn
  deriving DecidableEq, Repr

/-- Art. 20(2), (3): the outcome. Art. 20(3) applies only to shortcomings in harmonised
    standards, not to the international or national standards of Arts. 13 and 14. -/
def art20Outcome (justified : Bool) (cause : Cause) : Outcome :=
  if !justified then .measureWithdrawn
  else match cause with
    | .standardShortcoming .harmonised => .allWithdrawAndStandardObjection
    | _ => .allWithdraw

/-- Art. 20(3): a shortcoming in a national standard does not trigger the formal objection
    procedure. -/
theorem art20_national_no_objection :
    art20Outcome true (.standardShortcoming .national) = .allWithdraw := rfl

/-- Arts. 21(4), 23(2), (3): the committee procedure for the Commission's implementing acts. -/
inductive CommitteeProcedure where
  /-- Art. 23(2): Art. 5 of Regulation 182/2011 (examination procedure). -/
  | examination
  /-- Art. 23(3): Art. 8 with Art. 5 of Regulation 182/2011 (immediately applicable acts). -/
  | immediatelyApplicable
  deriving DecidableEq, Repr

/-- Art. 21(4): examination procedure, or immediately applicable acts on duly justified
    imperative grounds of urgency. -/
def art21Procedure (urgency : Bool) : CommitteeProcedure :=
  if urgency then .immediatelyApplicable else .examination

/-- Art. 22(1): the formal non-compliance findings. -/
structure FormalFacts where
  /-- Art. 22(1)(b): the CE marking is affixed. -/
  ceAffixed : Bool := true
  /-- Art. 22(1)(a): it is affixed in accordance with Art. 30 of Regulation 765/2008 and
      Art. 17. -/
  ceLawful : Bool := true
  /-- Art. 22(1)(c): the declaration has been drawn up. -/
  declarationDrawnUp : Bool := true
  /-- Art. 22(1)(d): it has been drawn up correctly. -/
  declarationCorrect : Bool := true
  /-- Art. 22(1)(e): the technical documentation is available and complete. -/
  technicalDocumentation : Bool := true
  /-- Art. 22(1)(f): the information of Art. 6(6) or Art. 8(3) is present, true, complete. -/
  contactInformation : Bool := true
  /-- Art. 22(1)(g): other administrative requirements of Arts. 6 and 8 are fulfilled. -/
  otherAdministrative : Bool := true
  deriving DecidableEq, Repr

/-- Art. 22(1)(a) to (g). -/
inductive Finding where
  /-- Point (a). -/
  | ceViolation
  /-- Point (b). -/
  | ceMissing
  /-- Point (c). -/
  | noDeclaration
  /-- Point (d). -/
  | incorrectDeclaration
  /-- Point (e). -/
  | technicalDocumentation
  /-- Point (f). -/
  | contactInformation
  /-- Point (g). -/
  | otherAdministrative
  deriving DecidableEq, Repr

/-- Art. 22(1): the findings made. A missing marking is not also an unlawful one, and a missing
    declaration is not also an incorrect one. -/
def findings (f : FormalFacts) : List Finding :=
  (if f.ceAffixed then (if f.ceLawful then [] else [.ceViolation]) else [.ceMissing]) ++
  (if f.declarationDrawnUp then (if f.declarationCorrect then [] else [.incorrectDeclaration])
    else [.noDeclaration]) ++
  (if f.technicalDocumentation then [] else [.technicalDocumentation]) ++
  (if f.contactInformation then [] else [.contactInformation]) ++
  (if f.otherAdministrative then [] else [.otherAdministrative])

/-- Art. 22: the response of the Member State. -/
inductive Art22Response where
  /-- No formal non-compliance. -/
  | none
  /-- Art. 22(1): require the operator to put an end to the non-compliance. -/
  | requireEnd
  /-- Art. 22(2): restrict, prohibit, recall or withdraw. -/
  | restrict
  deriving DecidableEq, Repr

/-- Art. 22(1), (2): the response, given whether the non-compliance persists after the
    requirement. -/
def art22Response (f : FormalFacts) (persists : Bool) : Art22Response :=
  if (findings f).isEmpty then .none else if persists then .restrict else .requireEnd

/-- Art. 22(1): fully documented and marked equipment gives no finding (non-vacuity). -/
theorem compliant_no_findings : findings {} = [] := rfl

/-- Art. 22(2): restriction requires a finding. -/
theorem restrict_needs_finding (f : FormalFacts) (p : Bool) (h : art22Response f p = .restrict) :
    findings f ≠ [] := by
  intro h0
  simp [art22Response, h0] at h

/-! ## Emergency procedures (Arts. 22a and 22b) -/

/-- Art. 22a(1) to (3): the conditions for applying Arts. 22b and 22c. -/
structure EmergencyConditions where
  /-- Art. 22a(1): implementing act under Art. 28 of Regulation 2024/2747. -/
  art28Act : Bool := true
  /-- Art. 22a(2): designated as crisis-relevant goods under Art. 18(4) of Regulation
      2024/2747. -/
  crisisRelevant : Bool := true
  /-- Art. 22a(3): internal market emergency mode activated under Art. 18 of Regulation
      2024/2747. -/
  modeActive : Bool := true
  deriving DecidableEq, Repr

/-- Art. 22a(1) to (3): the conditions are cumulative. -/
def emergencyApplies (c : EmergencyConditions) : Bool :=
  c.art28Act && c.crisisRelevant && c.modeActive

/-- Art. 22a: each condition is necessary. -/
theorem emergency_cumulative (c : EmergencyConditions) (h : emergencyApplies c = true) :
    c.art28Act = true ∧ c.crisisRelevant = true ∧ c.modeActive = true := by
  simp only [emergencyApplies, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-- Art. 22b(1): the Commission may list standards or set common specifications for
    crisis-relevant equipment where (a) no harmonised reference is published nor expected within
    a reasonable period, or (b) severe disruptions significantly restrict the use of published
    harmonised standards. -/
def art22bAvailable (crisisRelevant noReferenceExpected disruptionRestrictsUse : Bool) : Bool :=
  crisisRelevant && (noReferenceExpected || disruptionRestrictsUse)

/-- Art. 22b(2): the alternative technical solution. -/
inductive Alternative where
  /-- References of European, national or international standards. -/
  | standards
  /-- Common specifications, if there is no such standard. -/
  | commonSpecifications
  deriving DecidableEq, Repr

/-- Art. 22b(2): common specifications only if no relevant standard exists. -/
def art22bAlternative (standardExists : Bool) : Alternative :=
  if standardExists then .standards else .commonSpecifications

/-- Art. 22b(3), (5): presumption from the listed standards or common specifications, available
    until the last day of the emergency mode (`modeEnd`). -/
def emergencyPresumption (conforms : Bool) (modeEnd today : Date) : Bool :=
  conforms && decide (today ≤ modeEnd)

/-- Art. 22b(5): from the day following expiry or deactivation, no presumption. -/
theorem presumption_ends (c : Bool) (m : Date) :
    emergencyPresumption c m (m.addDays 1) = false := by
  have h := (Date.ofDays_spec (m.toDays + 1)).2
  have hn : ¬ (Date.ofDays (m.toDays + 1) ≤ m) := by
    show ¬ ((Date.ofDays (m.toDays + 1)).toDays ≤ m.toDays)
    omega
  unfold emergencyPresumption Date.addDays
  rw [decide_eq_false hn]
  cases c <;> rfl

/-- Art. 22b(6): equipment that conforms to the listed standards or specifications and was
    placed on the market by the end of the emergency mode is deemed to conform afterwards, unless
    there is sufficient reason to believe it presents a risk. -/
def deemedConformingAfter (conforms : Bool) (placed modeEnd : Date) (riskSuspected : Bool) :
    Bool :=
  conforms && decide (placed ≤ modeEnd) && !riskSuspected

/-- Art. 22b(5), (6): after the mode ends, equipment already placed remains deemed conforming
    although new equipment can no longer rely on the presumption. -/
theorem grandfathering :
    emergencyPresumption true ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ = false ∧
      deemedConformingAfter true ⟨2027, 3, 15⟩ ⟨2027, 3, 31⟩ false = true ∧
      deemedConformingAfter true ⟨2027, 3, 15⟩ ⟨2027, 3, 31⟩ true = false := by decide

/-- Art. 29 of 32014L0035: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art29Addressees : List String := ["Member States"]

end EuLaw.InternalMarket.LowVoltage

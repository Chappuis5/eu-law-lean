import EuLawLean.Social.OccupationalSafety
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 89/656/EEC: use of personal protective equipment at work

Source: Council Directive 89/656/EEC of 30 November 1989 on the minimum health and safety
requirements for the use by workers of personal protective equipment at the workplace (third
individual directive within the meaning of Article 16(1) of Directive 89/391/EEC), OJ L 393,
30.12.1989, p. 18, ELI <http://data.europa.eu/eli/dir/1989/656/oj>, CELEX 31989L0656.
Version used: the consolidated text 01989L0656-20191120
(<https://eur-lex.europa.eu/eli/dir/1989/656/2019-11-20/eng>), retrieved from CELLAR on 11
December 2026 (<http://publications.europa.eu/resource/celex/01989L0656-20191120>). It
incorporates Directive 2007/30/EC (M1: text after Art. 10(2) is shown as deleted), Regulation (EU) 2019/1243 (M2: Arts. 9, 9a and 9b, delegated acts) and Commission
Directive (EU) 2019/1832 of 24 October 2019 (M3: Annexes I, II and III replaced, OJ L 279,
31.10.2019, p. 35), and the corrigendum OJ L 59, 6.3.1991, p. 24. CELLAR lists no amending
act after 2019/1832. Pending proposals were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 1(1): third individual directive under Art. 16(1) of Directive 89/391/EEC, minimum
  requirements for PPE used by workers at work. Art. 1(2): Directive 89/391/EEC is fully
  applicable, without prejudice to more stringent or specific provisions of this Directive.
* Art. 2(1): PPE is all equipment designed to be worn or held by the worker to protect him
  against one or more hazards likely to endanger his safety and health at work, and any addition
  or accessory designed to meet this objective. Art. 2(2): excluded are (a) ordinary working
  clothes and uniforms not specifically designed to protect, (b) equipment of emergency and
  rescue services, (c) PPE of the military, the police and other public order agencies,
  (d) PPE for means of road transport, (e) sports equipment, (f) self-defence or deterrent
  equipment, (g) portable devices for detecting and signalling risks and nuisances.
* Art. 3: PPE shall be used when the risks cannot be avoided or sufficiently limited by
  technical means of collective protection or by measures, methods or procedures of work
  organisation.
* Art. 4(1): PPE complies with the relevant Union provisions on design and manufacture, and must
  (a) be appropriate for the risks involved, without itself leading to any increased risk,
  (b) correspond to existing conditions at the workplace, (c) take account of ergonomic
  requirements and the worker's state of health, (d) fit the wearer correctly after any
  necessary adjustment. Art. 4(2): several items worn simultaneously are compatible and remain
  effective. Art. 4(3): conditions of use, in particular the period of wear, are determined by
  the seriousness of the risk, the frequency of exposure, the characteristics of the workstation
  and the performance of the PPE. Art. 4(4): personal use in principle; shared use only where
  circumstances require, with measures against health or hygiene problems. Art. 4(5):
  information on each item available in the undertaking. Art. 4(6): provided free of charge,
  maintained, repaired and replaced by the employer; Member States may ask the worker to
  contribute towards certain PPE whose use is not exclusive to the workplace. Art. 4(7): the
  worker is first informed of the risks the PPE protects against. Art. 4(8): training and, if
  appropriate, demonstrations. Art. 4(9): use only for the purposes specified, except in
  specific and exceptional circumstances, in accordance with understandable instructions.
* Art. 5(1): before choosing PPE, the employer assesses whether it satisfies Art. 4(1) and (2):
  (a) analysis and assessment of risks which cannot be avoided by other means, (b) definition of
  the characteristics needed to be effective against them, taking account of risks the equipment
  itself may create, (c) comparison of the characteristics of the PPE available with them.
  Art. 5(2): the assessment is reviewed when any of its elements changes.
* Art. 6 (in force; footnote to the Commission communication, OJ C 328, 30.12.1989, p. 3):
  Member States establish general rules for the use of PPE, indicating the situations where its
  use is necessary, without prejudice to the priority of collective means of protection; the
  Annexes "constitute a guide". Art. 6(2): technological change; Art. 6(3): consultation of the
  social partners.
* Art. 7: workers or their representatives are informed of all measures, without prejudice to
  Art. 10 of Directive 89/391/EEC. Art. 8: consultation and participation under Art. 11 of
  Directive 89/391/EEC, on the matters covered by this Directive and its Annexes.
* Art. 9: delegated acts for strictly technical amendments to the Annexes; urgency procedure of
  Art. 9b for imminent, direct and serious risks. Art. 9a(2): delegation for five years from
  26 July 2019, tacitly extended for identical periods; report nine months and opposition three
  months before the end of each period. Art. 9a(3): revocation takes effect the day after
  publication or later. Art. 9a(6): entry into force if no objection within two months of
  notification, or earlier if both institutions say they will not object; extendable by two
  months. Art. 9b: urgent delegated acts enter into force without delay and apply until an
  objection, after which the Commission repeals them immediately.
* Art. 10(1): transposition by 31 December 1992.
* Annex II (as replaced by 2019/1832): non-exhaustive list of types of PPE and the risks they
  protect against, by body region, with footnote (2): barrier creams are PPE under this
  Directive as "additional or accessory" equipment but are not PPE under Art. 3(1) of Regulation
  (EU) 2016/425.
* Annex III (as replaced by 2019/1832): non-exhaustive list of activities and sectors which may
  require PPE, by risk (physical, chemical including nanomaterial, biological, other), body part
  and type of PPE; its footnote: the risk assessment determines the need for PPE and its
  characteristics. A representative part of the table is transcribed in `annexIII`.

No judgment of the Court of Justice is relied on.

## Assumptions

* Annex I (risks in relation to body parts) appears in the retrieved consolidated text only as
  its heading and footnote: its table was not in the extracted text and is not transcribed.
* Art. 1(2): the Directive applies to an activity exactly when Directive 89/391/EEC applies to
  it (`OccupationalSafety.Activity.applies`); the PPE exclusions of Art. 2(2) are a separate,
  equipment-based test.
* Art. 3 is written as a duty ("shall be used when"). Its other direction, that PPE is a last
  resort and is not relied on where other means suffice, is read from Art. 1(2) with Art. 6(2)(h)
  of Directive 89/391/EEC (collective before individual protection), Art. 5(1)(a) ("risks which
  cannot be avoided by other means") and Art. 6(1) ("priority to be given to collective means
  of protection"). It is modelled with the 89/391 ladder `OccupationalSafety.choiceCompliant`:
  avoiding the risk is level `eliminate`, technical means of collective protection are level
  `collective`, and measures, methods or procedures of work organisation are placed at level
  `atSource` (89/391 Art. 6(2)(c) and (d)); the ordering between the last two does not matter for
  Art. 3, which only ranks PPE after both.
* Collective measures that limit a risk without limiting it sufficiently do not remove the duty
  of Art. 3: PPE then supplements them.
* Art. 4(1), first subparagraph: the relevant Union provisions on design and manufacture are
  taken to be Regulation (EU) 2016/425 (named in footnote (2) of Annex II); none of its articles
  is modelled. Where they do not apply to an item (barrier creams, by that footnote), the
  requirement is met.
* Arts. 4(1)(a) and 5(1)(b): a risk the item itself creates in the existing conditions (for
  example gloves near machines where they can be caught, Annex III) makes it inappropriate;
  risks are compared as `Hazard` values, and the characteristics an item must have are protection
  against each risk of Art. 5(1)(a).
* Art. 4(7): "first inform" means no later than the day the PPE is first worn.
* Art. 4(6): the Directive sets no ceiling on a worker's contribution; none is modelled.
* Art. 5(2): any difference between the old and the new inputs of the assessment requires a
  review.
* Annex II: for the hearing protectors and the insulating respiratory devices it names no risk;
  the cross-check `annexIII_unmatched` shows the rows concerned.
* Annex III: the flattened text loses row boundaries; rows are transcribed as (risk, body part,
  type of PPE) with the example activities and sectors only where the column is clear. Types
  are mapped to Annex II types; in particular the whole-body "PPE against natural and
  artificial UV" is read as protective clothing.
* Art. 5(1) with Art. 4(2): the employer may choose a kit of several available items that
  together cover the required risks; each item must meet Art. 4(1)(b) to (d) and create no risk.
* Art. 9a(6): the condition "enters into force only if no objection" is modelled by the earliest
  day on which it is met; an earlier declaration of both institutions is assumed to fall after
  notification.
* Art. 9a(2) and (6): periods computed in calendar months (`Date.addMonths`). Art. 9b: an urgent
  act is taken to apply from its adoption until the day an objection is notified.
* Art. 10(1) and Directive 2019/1832: the entry into force of 2019/1832 on 20 November 2019 is
  computed as the twentieth day after publication, matching the date of the consolidated
  version; its own entry-into-force article was not read.
-/

namespace EuLaw.Social.PPEUse

open EuLaw.Time
open EuLaw.Institutions

/-! ## Art. 1: relation to Directive 89/391/EEC -/

/-- Art. 1(2): Directive 89/391/EEC is fully applicable to the scope of this Directive, which
    applies to an activity when the Framework Directive does (see Assumptions). -/
def appliesTo (a : OccupationalSafety.Activity) : Bool := a.applies

/-! ## Art. 2: definition of personal protective equipment -/

/-- Art. 2(2)(b) to (g): equipment excluded from the definition by its use. -/
inductive Exclusion where
  /-- Art. 2(2)(b): equipment used by emergency and rescue services. -/
  | emergencyRescue
  /-- Art. 2(2)(c): PPE worn or used by the military, the police and other public order
      agencies. -/
  | militaryPolice
  /-- Art. 2(2)(d): PPE for means of road transport. -/
  | roadTransport
  /-- Art. 2(2)(e): sports equipment. -/
  | sports
  /-- Art. 2(2)(f): self-defence or deterrent equipment. -/
  | selfDefence
  /-- Art. 2(2)(g): portable devices for detecting and signalling risks and nuisances. -/
  | detectionDevice
  deriving DecidableEq, Repr

/-- Art. 2: the facts about a piece of equipment relevant to the definition. -/
structure Equipment where
  /-- Art. 2(1): designed to be worn or held by the worker. -/
  wornOrHeld : Bool
  /-- Art. 2(1): designed to protect against a hazard to safety and health at work. -/
  designedToProtect : Bool
  /-- Art. 2(1): an addition or accessory designed to meet this objective. -/
  accessory : Bool := false
  /-- Art. 2(2)(a): ordinary working clothes or a uniform. -/
  ordinaryClothing : Bool := false
  /-- Art. 2(2)(b) to (g): an excluded use, if any. -/
  excluded : Option Exclusion := none
  deriving DecidableEq, Repr

/-- Art. 2: whether the equipment is personal protective equipment. -/
def Equipment.isPPE (e : Equipment) : Bool :=
  ((e.wornOrHeld && e.designedToProtect) || e.accessory)
    && !(e.ordinaryClothing && !e.designedToProtect) && e.excluded.isNone

/-- Art. 2(2)(b) to (g): an excluded use takes the equipment out of the definition. -/
theorem excluded_not_ppe (e : Equipment) (x : Exclusion) (h : e.excluded = some x) :
    e.isPPE = false := by
  simp [Equipment.isPPE, h]

/-- Art. 2(2)(a): ordinary working clothes not designed to protect are never PPE. -/
theorem ordinaryClothing_not_ppe (e : Equipment) (h1 : e.ordinaryClothing = true)
    (h2 : e.designedToProtect = false) : e.isPPE = false := by
  simp [Equipment.isPPE, h1, h2]

/-- Art. 2 of Directive 89/391/EEC: police work, public, without inevitable conflict. -/
def policeWork : OccupationalSafety.Activity := { isPublic := true, specific := .police }

/-- Art. 2(2)(c): a protective vest worn by the police. -/
def policeVest : Equipment :=
  { wornOrHeld := true, designedToProtect := true, excluded := some .militaryPolice }

/-- Art. 2(2)(c) with Art. 2 of Directive 89/391/EEC: police work outside any inevitable
    conflict is within the Framework Directive, yet police PPE is outside this definition. -/
theorem police_framework_but_not_ppe :
    appliesTo policeWork = true ∧ policeVest.isPPE = false := by decide

/-- Annex II, footnote (2), with Art. 2(1): a barrier cream, an accessory to other PPE. -/
def barrierCream : Equipment := { wornOrHeld := false, designedToProtect := true, accessory := true }

/-- Annex II, footnote (2): barrier creams are PPE under this Directive as accessories. -/
theorem barrierCream_is_ppe : barrierCream.isPPE = true := by decide

/-! ## Art. 3: PPE as a last resort -/

/-- Art. 3: the facts about one risk at the workplace. -/
structure RiskSituation where
  /-- Art. 3: the risk is present. -/
  riskPresent : Bool := true
  /-- Art. 3: the risk can be avoided. -/
  avoidable : Bool := false
  /-- Art. 3: technical means of collective protection sufficiently limit the risk. -/
  collectiveSufficient : Bool := false
  /-- Art. 3: measures, methods or procedures of work organisation sufficiently limit it. -/
  organisationSufficient : Bool := false
  /-- Art. 3: collective measures are in place (whether or not sufficient). -/
  collectiveApplied : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3: the risk is avoided or sufficiently limited by means other than PPE. -/
def RiskSituation.otherMeansSuffice (r : RiskSituation) : Bool :=
  r.avoidable || r.collectiveSufficient || r.organisationSufficient

/-- Art. 3: PPE shall be used. -/
def ppeMustBeUsed (r : RiskSituation) : Bool := r.riskPresent && !r.otherMeansSuffice

/-- Art. 3 with Art. 6(2) of Directive 89/391/EEC: the control levels feasible for the risk
    (see Assumptions for the mapping); PPE is always available as an individual measure. -/
def toFeasible (r : RiskSituation) : OccupationalSafety.Feasible :=
  ⟨r.avoidable, r.organisationSufficient, r.collectiveSufficient, true⟩

/-- Art. 3 with Art. 1(2) and Art. 6(2) of Directive 89/391/EEC: the employer may rely on PPE
    as the protective measure for the risk. -/
def ppeMayBeReliedOn (r : RiskSituation) : Bool :=
  OccupationalSafety.choiceCompliant (toFeasible r) .individual

/-- Art. 3: PPE may be relied on exactly when the risk cannot be avoided or sufficiently limited
    by other means. -/
theorem ppeMayBeReliedOn_iff (r : RiskSituation) :
    ppeMayBeReliedOn r = true ↔ r.otherMeansSuffice = false := by
  cases r with
  | mk p a c o ap =>
    cases p <;> cases a <;> cases c <;> cases o <;> cases ap <;> decide

/-- Art. 3, last resort, derived from the 89/391 ladder: relying on PPE implies that the risk
    cannot be avoided and that neither collective protection nor work organisation suffices. -/
theorem ppe_last_resort (r : RiskSituation) (h : ppeMayBeReliedOn r = true) :
    r.avoidable = false ∧ r.collectiveSufficient = false ∧ r.organisationSufficient = false := by
  obtain ⟨h1, h2, h3⟩ := OccupationalSafety.individual_only_as_last_resort (toFeasible r) h
  exact ⟨h3, h2, h1⟩

/-- Art. 3: PPE is the preferred measure of the 89/391 ladder exactly when other means do not
    suffice. -/
theorem bestControl_ppe_iff (r : RiskSituation) :
    OccupationalSafety.bestControl (toFeasible r) = some .individual ↔
      r.otherMeansSuffice = false := by
  rw [← OccupationalSafety.choiceCompliant_iff]
  exact ppeMayBeReliedOn_iff r

/-- Art. 3: whenever PPE must be used, relying on it is consistent with the 89/391 ladder. -/
theorem mustBeUsed_mayBeReliedOn (r : RiskSituation) (h : ppeMustBeUsed r = true) :
    ppeMayBeReliedOn r = true := by
  revert h
  cases r with
  | mk p a c o ap =>
    cases p <;> cases a <;> cases c <;> cases o <;> cases ap <;> decide

/-- Art. 3: a sufficient collective measure removes the duty to use PPE. -/
theorem collective_sufficient_no_duty (r : RiskSituation) (h : r.collectiveSufficient = true) :
    ppeMustBeUsed r = false := by
  simp [ppeMustBeUsed, RiskSituation.otherMeansSuffice, h]

/-- Art. 3: sufficient work organisation removes the duty to use PPE. -/
theorem organisation_sufficient_no_duty (r : RiskSituation)
    (h : r.organisationSufficient = true) : ppeMustBeUsed r = false := by
  simp [ppeMustBeUsed, RiskSituation.otherMeansSuffice, h]

/-- Art. 3: collective measures in place that do not sufficiently limit the risk leave the duty
    to use PPE untouched (PPE supplements them). -/
theorem collectiveApplied_irrelevant (r : RiskSituation) (b : Bool) :
    ppeMustBeUsed { r with collectiveApplied := b } = ppeMustBeUsed r := rfl

/-- Art. 3, counterexample to "collective protection in place means no PPE": collective means
    are applied but insufficient, and PPE must be used. -/
theorem ppe_supplements_collective :
    ppeMustBeUsed { collectiveApplied := true } = true := by decide

/-! ## Risks and types of PPE (Annexes II and III) -/

/-- Annex III: the main risk groups. -/
inductive RiskGroup where
  /-- Annex III, I: physical, mechanical. -/
  | mechanical
  /-- Annex III, I: physical, noise. -/
  | noise
  /-- Annex III, I: physical, thermal. -/
  | thermal
  /-- Annex III, I: physical, electrical. -/
  | electrical
  /-- Annex III, I: physical, radiation. -/
  | radiation
  /-- Annex III, II: chemical risks, including nanomaterial. -/
  | chemical
  /-- Annex III, III: biological agents. -/
  | biological
  /-- Annex III, IV: other risks. -/
  | other
  deriving DecidableEq, Repr

/-- Annex III: risks, as listed in the "Risks" column. -/
inductive Hazard where
  /-- Annex III: impact by falling or ejected objects, collision, high-pressure jets. -/
  | impact
  /-- Annex III: falls due to slipping. -/
  | slipping
  /-- Annex III: falls from a height. -/
  | fallFromHeight
  /-- Annex III: vibration. -/
  | vibration
  /-- Annex III: static compression of parts of the body. -/
  | staticCompression
  /-- Annex III: mechanical injuries (abrasion, perforation, cuts, bites, wounds or stabs). -/
  | mechanicalInjury
  /-- Annex III: entanglement and trapping. -/
  | entanglement
  /-- Annex III: noise. -/
  | noise
  /-- Annex III: heat and/or fire. -/
  | heat
  /-- Annex III: cold. -/
  | cold
  /-- Annex III: electric shock (direct or indirect contact). -/
  | electricShock
  /-- Annex III: static electricity. -/
  | staticElectricity
  /-- Annex III: non-ionizing radiation, including sunlight. -/
  | nonIonizing
  /-- Annex III: ionizing radiation. -/
  | ionizing
  /-- Annex III: chemical solid aerosols (dusts, fumes, smokes, fibres, nanomaterial). -/
  | chemSolidAerosol
  /-- Annex III: chemical liquid aerosols (mists and fogs). -/
  | chemLiquidAerosol
  /-- Annex III: chemical liquids (immersion; splashes, sprays and jets). -/
  | chemLiquid
  /-- Annex III: chemical gases and vapours. -/
  | chemGas
  /-- Annex III: biological agents contained in aerosols. -/
  | bioAerosol
  /-- Annex III: biological agents contained in liquids. -/
  | bioLiquid
  /-- Annex III: biological agents contained in materials, persons, animals. -/
  | bioMaterial
  /-- Annex III, IV: non-visibility. -/
  | nonVisibility
  /-- Annex III, IV: oxygen deficiency. -/
  | oxygenDeficiency
  /-- Annex III, IV: drowning. -/
  | drowning
  deriving DecidableEq, Repr

/-- Annex III: the group heading under which each risk is listed. -/
def Hazard.group : Hazard → RiskGroup
  | .impact | .slipping | .fallFromHeight | .vibration | .staticCompression
  | .mechanicalInjury | .entanglement => .mechanical
  | .noise => .noise
  | .heat | .cold => .thermal
  | .electricShock | .staticElectricity => .electrical
  | .nonIonizing | .ionizing => .radiation
  | .chemSolidAerosol | .chemLiquidAerosol | .chemLiquid | .chemGas => .chemical
  | .bioAerosol | .bioLiquid | .bioMaterial => .biological
  | .nonVisibility | .oxygenDeficiency | .drowning => .other

/-- Annex II: the risks named in the list of types of PPE. -/
inductive RiskClass where
  | impact | collision | mechanical | staticCompression | slipping | fallFromHeight
  | vibration | entanglement | thermal | electrical | nonIonizing | ionizing | chemical
  | biological | particles | gases | aerosols | visibility | drowning
  deriving DecidableEq, Repr

/-- Annexes II and III: the Annex II risk classes that describe each Annex III risk (static
    compression and impact are listed under the mechanical heading of Annex III). -/
def Hazard.classes : Hazard → List RiskClass
  | .impact => [.impact, .collision, .mechanical]
  | .slipping => [.slipping]
  | .fallFromHeight => [.fallFromHeight]
  | .vibration => [.vibration]
  | .staticCompression => [.staticCompression, .mechanical]
  | .mechanicalInjury => [.mechanical]
  | .entanglement => [.entanglement]
  | .noise => []
  | .heat | .cold => [.thermal]
  | .electricShock | .staticElectricity => [.electrical]
  | .nonIonizing => [.nonIonizing]
  | .ionizing => [.ionizing]
  | .chemSolidAerosol | .chemLiquidAerosol => [.chemical, .particles, .aerosols]
  | .chemLiquid => [.chemical]
  | .chemGas => [.chemical, .gases]
  | .bioAerosol => [.biological, .particles, .aerosols]
  | .bioLiquid | .bioMaterial => [.biological]
  | .nonVisibility => [.visibility]
  | .oxygenDeficiency => []
  | .drowning => [.drowning]

/-- Annex II: the body regions under which types of PPE are listed. -/
inductive Region where
  | head | hearing | eyeFace | respiratory | handArm | footLeg | skin | body
  deriving DecidableEq, Repr

/-- Annex II: types of personal protective equipment. -/
inductive PPEType where
  /-- Annex II: helmets and/or caps, balaclavas, headgear. -/
  | helmet
  /-- Annex II: hairnets. -/
  | hairnet
  /-- Annex II: earmuffs and earplugs (Annex III: hearing protectors). -/
  | hearingProtector
  /-- Annex II: spectacles, goggles and face shields. -/
  | eyeFace
  /-- Annex II: filtering respiratory devices. -/
  | respFilter
  /-- Annex II: insulating respiratory devices, including with an air supply. -/
  | respInsulating
  /-- Annex II: self-rescue devices. -/
  | selfRescue
  /-- Annex II: diving equipment. -/
  | diving
  /-- Annex II: gloves, including mittens and arm protection. -/
  | gloves
  /-- Annex II: finger stalls. -/
  | fingerStalls
  /-- Annex II: footwear. -/
  | footwear
  /-- Annex II: removable instep protectors. -/
  | instepProtector
  /-- Annex II: kneepads. -/
  | kneepads
  /-- Annex II: gaiters. -/
  | gaiters
  /-- Annex II: barrier creams. -/
  | barrierCream
  /-- Annex II: PPE against falls from a height. -/
  | fallProtection
  /-- Annex II: protective clothing, whole or partial body. -/
  | protectiveClothing
  /-- Annex II: lifejackets and buoyancy aids. -/
  | lifejacket
  /-- Annex II: PPE for signalling the user's presence visually. -/
  | visibility
  deriving DecidableEq, Repr

/-- Annex II: the region heading of each type. -/
def PPEType.region : PPEType → Region
  | .helmet | .hairnet => .head
  | .hearingProtector => .hearing
  | .eyeFace => .eyeFace
  | .respFilter | .respInsulating | .selfRescue | .diving => .respiratory
  | .gloves | .fingerStalls => .handArm
  | .footwear | .instepProtector | .kneepads | .gaiters => .footLeg
  | .barrierCream => .skin
  | .fallProtection | .protectiveClothing | .lifejacket | .visibility => .body

/-- Annex II: the risks each type is listed as protecting against (empty where Annex II names
    none). -/
def PPEType.annexII : PPEType → List RiskClass
  | .helmet => [.impact, .collision, .mechanical, .staticCompression, .thermal, .electrical,
      .chemical, .nonIonizing]
  | .hairnet => [.entanglement]
  | .hearingProtector => []
  | .eyeFace => [.mechanical, .thermal, .nonIonizing, .ionizing, .chemical, .biological,
      .aerosols]
  | .respFilter => [.particles, .gases, .aerosols]
  | .respInsulating | .selfRescue | .diving => []
  | .gloves => [.mechanical, .thermal, .electrical, .chemical, .biological, .ionizing,
      .nonIonizing, .vibration]
  | .fingerStalls => []
  | .footwear => [.mechanical, .slipping, .thermal, .electrical, .chemical, .vibration,
      .biological]
  | .instepProtector | .kneepads => [.mechanical]
  | .gaiters => [.mechanical, .thermal, .chemical, .biological]
  | .barrierCream => [.nonIonizing, .ionizing, .chemical, .biological, .thermal]
  | .fallProtection => [.fallFromHeight]
  | .protectiveClothing => [.mechanical, .thermal, .chemical, .biological, .ionizing,
      .nonIonizing, .electrical, .entanglement]
  | .lifejacket => [.drowning]
  | .visibility => [.visibility]

/-- Annex III: the body part column. -/
inductive BodyPart where
  | cranium | head | faceHead | eyesFace | eyes | ears | respiratorySystem | hands | forearms
  | trunkAbdomenLegs | knee | footLeg | foot | wholeBody
  deriving DecidableEq, Repr

/-- Annex III: one row of the table: risk, body part, type of PPE, examples of activities and
    of industries and sectors. -/
structure AnnexIIIRow where
  /-- Annex III: risk. -/
  hazard : Hazard
  /-- Annex III: body part affected. -/
  body : BodyPart
  /-- Annex III: type of PPE. -/
  ppe : PPEType
  /-- Annex III: examples of activities (only some are transcribed). -/
  activities : List String := []
  /-- Annex III: industries and sectors (only some are transcribed). -/
  sectors : List String := []
  deriving DecidableEq, Repr

/-- Annex III: shorthand for a row. -/
def row (h : Hazard) (b : BodyPart) (p : PPEType) (acts : List String := [])
    (secs : List String := []) : AnnexIIIRow := ⟨h, b, p, acts, secs⟩

/-- Annex III (as replaced by Directive 2019/1832): a representative part of the table. The
    mechanical-injury glove row excludes "machines where there is a danger of the gloves being
    caught". -/
def annexIII : List AnnexIIIRow := [
  row .impact .cranium .helmet ["Demolitions", "Blasting works", "Forest work"]
    ["Building construction", "Shipbuilding", "Mining works"],
  row .impact .eyesFace .eyeFace ["Welding, grinding and separating work", "Manual hammering"],
  row .impact .footLeg .footwear ["Demolitions", "Roof work"],
  row .slipping .foot .footwear ["Works on slippery surfaces"] ["Cleaning", "Fishing industry"],
  row .fallFromHeight .wholeBody .fallProtection ["Work on scaffolding", "Roof work"],
  row .vibration .hands .gloves ["Works with hand-guided tools"],
  row .staticCompression .knee .kneepads
    ["Installation of blocks, tiles and pavers on the floor"],
  row .staticCompression .foot .footwear ["Demolitions", "Load handling"],
  row .mechanicalInjury .eyesFace .eyeFace ["Use of brush cutter or chainsaw"],
  row .mechanicalInjury .hands .gloves ["Changing the knives of cutting machines"],
  row .mechanicalInjury .forearms .gloves ["Boning and cutting"],
  row .mechanicalInjury .trunkAbdomenLegs .protectiveClothing ["Forest works"],
  row .mechanicalInjury .foot .footwear ["Demolition"],
  row .entanglement .wholeBody .protectiveClothing [] ["Machine building", "Agriculture"],
  row .noise .ears .hearingProtector ["Work with pneumatic drills", "Pile-driving work"],
  row .heat .faceHead .helmet ["Work with or in the vicinity of molten substances"],
  row .heat .hands .gloves ["Welding and forging"],
  row .heat .foot .footwear [] ["Iron and Steel Industry"],
  row .heat .wholeBody .protectiveClothing [] ["Iron and Steel Industry"],
  row .cold .hands .gloves ["Work in deep-freeze rooms"],
  row .cold .foot .footwear ["Work with cryogenic liquids"],
  row .cold .wholeBody .protectiveClothing ["Work in the open air in cold weather conditions"],
  row .electricShock .head .helmet ["Work on electrical system"],
  row .electricShock .hands .gloves ["Work on electrical system"],
  row .electricShock .foot .footwear ["Work on electrical system"],
  row .staticElectricity .hands .gloves ["Handling explosives"],
  row .staticElectricity .foot .footwear ["Handling explosives"],
  row .staticElectricity .wholeBody .protectiveClothing ["Handling explosives"],
  row .nonIonizing .head .helmet ["Work in open air"],
  row .nonIonizing .eyes .eyeFace ["Work with laser", "Welding and gas cutting"],
  row .nonIonizing .wholeBody .protectiveClothing ["Electrical welding"],
  row .ionizing .eyes .eyeFace ["Operating in X-ray facilities"],
  row .ionizing .hands .gloves ["Work with radioactive products"],
  row .ionizing .wholeBody .protectiveClothing ["Work with radioactive products"],
  row .chemSolidAerosol .respiratorySystem .respFilter
    ["Work in presence of asbestos", "Use of materials consisting of/containing nanoparticles"],
  row .chemSolidAerosol .hands .gloves ["Work in presence of asbestos"],
  row .chemSolidAerosol .wholeBody .protectiveClothing ["Demolition"],
  row .chemSolidAerosol .eyes .eyeFace ["Woodworking"],
  row .chemLiquidAerosol .respiratorySystem .respFilter ["Surface cleaning"],
  row .chemLiquid .hands .gloves ["Work in hairdressers and beauty salons"],
  row .chemLiquid .foot .footwear ["Work with liquid sprays"],
  row .chemLiquid .wholeBody .protectiveClothing ["Work with liquid sprays"],
  row .chemGas .respiratorySystem .respFilter ["Work inside tanks and digesters"],
  row .chemGas .eyes .eyeFace ["Spray painting"],
  row .bioAerosol .respiratorySystem .respFilter ["Work in presence of biological agent"]
    ["Healthcare", "Wastewater treatment plants"],
  row .bioAerosol .hands .gloves ["Work in presence of biological agent"],
  row .bioLiquid .hands .gloves ["Work in presence of biological agent"],
  row .bioLiquid .footLeg .gaiters ["Work in presence of biological agent"],
  row .bioMaterial .wholeBody .protectiveClothing ["Work in presence of biological agent"],
  row .nonVisibility .wholeBody .visibility ["Work in proximity of movement of vehicles"],
  row .oxygenDeficiency .respiratorySystem .respInsulating ["Work in confined spaces"],
  row .drowning .wholeBody .lifejacket ["Work on or near water"]]

/-- Annex III: the table indicates a type of PPE for a risk. -/
def annexIIIIndicates (h : Hazard) (p : PPEType) : Bool :=
  annexIII.any (fun r => r.hazard == h && r.ppe == p)

/-- Annexes II and III: the type of PPE of a row is listed in Annex II against a class of the
    row's risk. -/
def AnnexIIIRow.matchesAnnexII (r : AnnexIIIRow) : Bool :=
  r.ppe.annexII.any (fun c => r.hazard.classes.contains c)

/-- Annexes II and III, cross-check over the rows transcribed: every row matches Annex II
    except those whose type of PPE Annex II lists without naming a risk. -/
theorem annexIII_unmatched :
    (annexIII.filter (fun r => !r.matchesAnnexII)).map (·.ppe) =
      [.hearingProtector, .respInsulating] := by decide

/-- Annexes II and III: an unmatched row is always one where Annex II names no risk. -/
theorem unmatched_have_no_annexII_risk :
    (annexIII.filter (fun r => !r.matchesAnnexII)).all (fun r => r.ppe.annexII.isEmpty) := by
  decide

/-! ## Arts. 4 and 5: the equipment, its assessment and its provision -/

/-- Art. 4(1) and Art. 5(1)(c): an item of PPE that the employer may choose. -/
structure PPEItem where
  /-- Annex II: the type of PPE. -/
  ppe : PPEType
  /-- Art. 5(1)(c): the risks the item is effective against (its characteristics). -/
  protects : List Hazard
  /-- Arts. 4(1)(a) and 5(1)(b): risks the item itself creates in the existing conditions. -/
  createdRisks : List Hazard := []
  /-- Art. 4(1): the Union product rules on design and manufacture apply to the item. -/
  productRulesApply : Bool := true
  /-- Art. 4(1): the item complies with those rules. -/
  conformsProductRules : Bool := true
  /-- Art. 4(1)(b): it corresponds to existing conditions at the workplace. -/
  fitsConditions : Bool := true
  /-- Art. 4(1)(c): it takes account of ergonomic requirements and the worker's health. -/
  ergonomicAndHealth : Bool := true
  /-- Art. 4(1)(d): it fits the wearer correctly after any necessary adjustment. -/
  fitsWearer : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(1)(a) and Art. 5(1)(b), (c): the item is effective against every required risk and
    does not itself lead to an increased risk. -/
def meetsCharacteristics (required : List Hazard) (i : PPEItem) : Bool :=
  required.all (fun h => i.protects.contains h) && i.createdRisks.isEmpty

/-- Art. 4(1), points (b) to (d) and the first subparagraph, for one item. -/
def PPEItem.basicOk (i : PPEItem) : Bool :=
  (!i.productRulesApply || i.conformsProductRules) && i.fitsConditions && i.ergonomicAndHealth
    && i.fitsWearer

/-- Art. 4(1): an item complies for the risks it is meant to cover. -/
def art4_1 (risks : List Hazard) (i : PPEItem) : Bool := meetsCharacteristics risks i && i.basicOk

/-- Art. 4(1)(a): fewer required risks never make an item inappropriate. -/
theorem meets_antitone {r₁ r₂ : List Hazard} (hsub : ∀ h ∈ r₁, h ∈ r₂) (i : PPEItem)
    (h : meetsCharacteristics r₂ i = true) : meetsCharacteristics r₁ i = true := by
  simp only [meetsCharacteristics, Bool.and_eq_true, List.all_eq_true] at h ⊢
  exact ⟨fun x hx => h.1 x (hsub x hx), h.2⟩

/-- Art. 4(1)(a) and Annex III (glove row): gloves near machines where they can be caught,
    which create a risk of entanglement. -/
def glovesNearMachine : PPEItem :=
  { ppe := .gloves, protects := [.mechanicalInjury], createdRisks := [.entanglement] }

/-- Art. 4(1)(a): equipment that itself leads to an increased risk is not appropriate, even
    though it protects against the risk involved. -/
theorem gloves_caught_not_appropriate :
    glovesNearMachine.protects.contains .mechanicalInjury = true ∧
      art4_1 [.mechanicalInjury] glovesNearMachine = false := by decide

/-- Art. 4(1) and Annex II, footnote (2): a barrier cream, to which Regulation 2016/425 does not
    apply. -/
def barrierCreamItem : PPEItem :=
  { ppe := .barrierCream, protects := [.chemLiquid], productRulesApply := false,
    conformsProductRules := false }

/-- Art. 4(1), first subparagraph: product-rule conformity cannot be required of all PPE; a
    barrier cream complies without it. -/
theorem barrierCream_complies : art4_1 [.chemLiquid] barrierCreamItem = true := by decide

/-! ### Art. 5: assessment before choosing -/

/-- Art. 5(1)(a): one risk analysed and assessed. -/
structure RiskEntry where
  /-- Art. 5(1)(a): the risk. -/
  hazard : Hazard
  /-- Art. 3: the facts on avoiding or limiting it by other means. -/
  situation : RiskSituation
  deriving DecidableEq, Repr

/-- Art. 5(1)(a): the risks which cannot be avoided by other means. -/
def unavoidableRisks (rs : List RiskEntry) : List Hazard :=
  (rs.filter (fun e => ppeMustBeUsed e.situation)).map (·.hazard)

/-- Art. 5(1)(a): every risk retained is one that cannot be avoided by other means. -/
theorem unavoidable_sound (rs : List RiskEntry) (h : Hazard) (hm : h ∈ unavoidableRisks rs) :
    ∃ e ∈ rs, e.hazard = h ∧ ppeMustBeUsed e.situation = true := by
  simp only [unavoidableRisks, List.mem_map, List.mem_filter] at hm
  obtain ⟨e, ⟨he, hp⟩, rfl⟩ := hm
  exact ⟨e, he, rfl, hp⟩

/-- Art. 5(1)(a): a risk sufficiently limited by collective means is not retained. -/
theorem collective_not_retained (h : Hazard) (s : RiskSituation)
    (hs : s.collectiveSufficient = true) : unavoidableRisks [⟨h, s⟩] = [] := by
  simp [unavoidableRisks, collective_sufficient_no_duty s hs]

/-- Art. 5(1)(a), (b), (c): the inputs of the assessment. -/
structure AssessmentInputs where
  /-- Art. 5(1)(a): the risks analysed. -/
  risks : List RiskEntry
  /-- Art. 5(1)(c): the PPE available. -/
  available : List PPEItem
  deriving DecidableEq, Repr

/-- Art. 5(1)(b): the characteristics required: protection against each retained risk. -/
def AssessmentInputs.required (a : AssessmentInputs) : List Hazard := unavoidableRisks a.risks

/-- Art. 5(1)(c): the available items that on their own satisfy Art. 4(1) for all the required
    characteristics. -/
def AssessmentInputs.suitable (a : AssessmentInputs) : List PPEItem :=
  a.available.filter (art4_1 a.required)

/-- Art. 5(1): every item retained on its own satisfies Art. 4(1). -/
theorem suitable_sound (a : AssessmentInputs) (i : PPEItem) (hi : i ∈ a.suitable) :
    i ∈ a.available ∧ art4_1 a.required i = true := by
  simpa [AssessmentInputs.suitable] using hi

/-- Art. 4(2): the risks covered by at least one item. -/
def coveredBy (items : List PPEItem) (h : Hazard) : Bool :=
  items.any (fun i => i.protects.contains h)

/-- Art. 5(1) with Art. 4(1) and (2): a kit of available items, each meeting Art. 4(1)(b) to
    (d) without creating a risk, together effective against every required risk, and
    compatible when there are several. -/
def kitValid (a : AssessmentInputs) (items : List PPEItem) (compatible : Bool) : Bool :=
  items.all (fun i => a.available.contains i && i.basicOk && i.createdRisks.isEmpty)
    && a.required.all (coveredBy items) && (items.length ≤ 1 || compatible)

/-- Art. 5(1): an item suitable on its own is a valid one-item kit. -/
theorem suitable_kit (a : AssessmentInputs) (i : PPEItem) (hi : i ∈ a.suitable) :
    kitValid a [i] true = true := by
  obtain ⟨hav, h4⟩ := suitable_sound a i hi
  simp only [art4_1, meetsCharacteristics, Bool.and_eq_true, List.all_eq_true] at h4
  obtain ⟨⟨hcov, hcr⟩, hb⟩ := h4
  simp at hcov
  simp [kitValid, coveredBy, hav, hcr, hb]
  exact hcov

/-- Art. 5(1): the choice of PPE, with the dates of assessment and choice. -/
structure Choice where
  /-- Art. 5(1): the date of the assessment. -/
  assessedOn : Date
  /-- Art. 5(1): the date of the choice. -/
  chosenOn : Date
  /-- Art. 5(1): the items chosen. -/
  items : List PPEItem
  /-- Art. 4(2): the items are compatible and remain effective together. -/
  compatible : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5(1): the choice follows the assessment and is a valid kit. -/
def choiceValid (a : AssessmentInputs) (c : Choice) : Bool :=
  decide (c.assessedOn ≤ c.chosenOn) && kitValid a c.items c.compatible

/-- Art. 5(1) with Art. 4(2): a valid choice covers every required risk. -/
theorem choiceValid_covers (a : AssessmentInputs) (c : Choice) (h : choiceValid a c = true)
    (x : Hazard) (hx : x ∈ a.required) : coveredBy c.items x = true := by
  simp only [choiceValid, kitValid, Bool.and_eq_true, List.all_eq_true] at h
  exact h.2.1.2 x hx

/-- Art. 5(2): the assessment is reviewed if any of its elements changes. -/
def reviewRequired (old new : AssessmentInputs) : Bool := old != new

/-- Art. 5(2): unchanged elements require no review. -/
theorem no_change_no_review (a : AssessmentInputs) : reviewRequired a a = false := by
  simp [reviewRequired]

/-! ### Art. 4(2) to (9): provision and use -/

/-- Art. 4(3): the factors on which the conditions of use are determined. -/
structure UseConditions where
  /-- Art. 4(3): the seriousness of the risk. -/
  seriousness : Bool := true
  /-- Art. 4(3): the frequency of exposure. -/
  frequency : Bool := true
  /-- Art. 4(3): the characteristics of the workstation. -/
  workstation : Bool := true
  /-- Art. 4(3): the performance of the PPE. -/
  performance : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(3): all four factors were taken into account. -/
def UseConditions.determined (u : UseConditions) : Bool :=
  u.seriousness && u.frequency && u.workstation && u.performance

/-- Art. 4(4): personal use in principle; shared use only where circumstances require it and
    with measures against health or hygiene problems. -/
def sharedUseOk (users : Nat) (circumstancesRequire hygieneMeasures : Bool) : Bool :=
  users ≤ 1 || (circumstancesRequire && hygieneMeasures)

/-- Art. 4(6): free of charge (Art. 6(5) of Directive 89/391/EEC), save that a Member State may
    ask for a contribution towards PPE whose use is not exclusive to the workplace. -/
def costCompliant (memberStateOption notExclusiveToWorkplace : Bool) (contributionCents : Nat) :
    Bool :=
  OccupationalSafety.noCostToWorkers contributionCents
    || (memberStateOption && notExclusiveToWorkplace)

/-- Art. 4(6): without the Member State option, the 89/391 no-cost rule applies unchanged. -/
theorem cost_without_option (b : Bool) (n : Nat) :
    costCompliant false b n = OccupationalSafety.noCostToWorkers n := by
  simp [costCompliant]

/-- Art. 4(6): PPE used only at the workplace is always free. -/
theorem cost_exclusive_use (o : Bool) (n : Nat) :
    costCompliant o false n = OccupationalSafety.noCostToWorkers n := by
  simp [costCompliant]

/-- Art. 4(6) with Art. 1(2): the specific rule departs from Art. 6(5) of Directive 89/391/EEC:
    a contribution of EUR 25 fails the general rule but may be lawful here. -/
theorem contribution_witness :
    OccupationalSafety.noCostToWorkers 2500 = false ∧ costCompliant true true 2500 = true := by
  decide

/-- Art. 4(9): use only for the purposes specified, except in specific and exceptional
    circumstances. -/
def purposeOk (specifiedPurpose exceptional : Bool) : Bool := specifiedPurpose || exceptional

/-- Art. 4: the facts of the provision and use of PPE for a worker. -/
structure Provision where
  /-- Art. 4(1)(a): the risks involved. -/
  risks : List Hazard
  /-- Art. 4(1) and (2): the items worn. -/
  items : List PPEItem
  /-- Art. 4(2): the items are compatible and remain effective together. -/
  compatible : Bool := true
  /-- Art. 4(3): factors of the conditions of use. -/
  conditions : UseConditions := {}
  /-- Art. 4(4): number of persons wearing the items. -/
  users : Nat := 1
  /-- Art. 4(4): circumstances require shared use. -/
  sharingRequired : Bool := false
  /-- Art. 4(4): measures against health or hygiene problems. -/
  hygieneMeasures : Bool := false
  /-- Art. 4(5): information on each item is available in the undertaking. -/
  informationAvailable : Bool := true
  /-- Art. 4(6): worker's contribution, in cents. -/
  contributionCents : Nat := 0
  /-- Art. 4(6): use not exclusive to the workplace. -/
  notExclusiveToWorkplace : Bool := false
  /-- Art. 4(6): good working order and hygiene ensured by maintenance, repair, replacement. -/
  maintained : Bool := true
  /-- Art. 4(7): date the worker was informed of the risks. -/
  informedOn : Date
  /-- Art. 4(7): date the PPE was first worn. -/
  firstWornOn : Date
  /-- Art. 4(8): training arranged (and demonstrations, if appropriate). -/
  trained : Bool := true
  /-- Art. 4(9): used for the purposes specified. -/
  specifiedPurpose : Bool := true
  /-- Art. 4(9): specific and exceptional circumstances. -/
  exceptional : Bool := false
  /-- Art. 4(9): used in accordance with instructions understandable to the workers. -/
  instructionsFollowed : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(1) to (9): the provision complies; `memberStateOption` is the Art. 4(6) choice. -/
def art4Compliant (memberStateOption : Bool) (p : Provision) : Bool :=
  p.items.all (fun i => i.basicOk && i.createdRisks.isEmpty)
    && p.risks.all (coveredBy p.items)
    && (p.items.length ≤ 1 || p.compatible)
    && p.conditions.determined
    && sharedUseOk p.users p.sharingRequired p.hygieneMeasures
    && p.informationAvailable
    && costCompliant memberStateOption p.notExclusiveToWorkplace p.contributionCents
    && p.maintained
    && decide (p.informedOn ≤ p.firstWornOn)
    && p.trained
    && purposeOk p.specifiedPurpose p.exceptional
    && p.instructionsFollowed

/-- Arts. 4(1)(a) and 4(2): a compliant provision covers every risk involved. -/
theorem art4_covers (o : Bool) (p : Provision) (h : art4Compliant o p = true) (x : Hazard)
    (hx : x ∈ p.risks) : coveredBy p.items x = true := by
  simp only [art4Compliant, Bool.and_eq_true, List.all_eq_true] at h
  exact h.1.1.1.1.1.1.1.1.1.1.2 x hx

/-- Art. 4(6): without the Member State option, a compliant provision is free of charge. -/
theorem art4_free (p : Provision) (h : art4Compliant false p = true) :
    p.contributionCents = 0 := by
  simp only [art4Compliant, Bool.and_eq_true] at h
  have hc := h.1.1.1.1.1.2
  simpa [costCompliant, OccupationalSafety.noCostToWorkers] using hc

/-- Art. 4(7): a compliant provision informs the worker no later than first use. -/
theorem art4_informed_first (o : Bool) (p : Provision) (h : art4Compliant o p = true) :
    p.informedOn ≤ p.firstWornOn := by
  simp only [art4Compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1.2

/-- Art. 4(2): a single item complies with the coverage rule exactly when it meets the
    characteristics for all risks. -/
theorem single_item_coverage (risks : List Hazard) (i : PPEItem) :
    (risks.all (coveredBy [i]) && i.createdRisks.isEmpty) = meetsCharacteristics risks i := by
  have hc : coveredBy [i] = fun h => decide (h ∈ i.protects) := by
    funext h
    simp [coveredBy]
  simp [meetsCharacteristics, hc]

/-! ## Art. 6: national rules; the Annexes are a guide -/

/-- Art. 6(1) and the footnote to Annex III: listing in Annex III does not make PPE necessary;
    a helmet is indicated for impact, yet sufficient collective protection removes the duty. -/
theorem annex_guide_only :
    annexIIIIndicates .impact .helmet = true ∧
      ppeMustBeUsed { collectiveSufficient := true } = false := by decide

/-! ## Arts. 7 and 8: information, consultation and participation -/

/-- Arts. 7 and 8: information of workers (Art. 10 of 89/391) and their consultation and
    participation (Art. 11 of 89/391) on the matters of this Directive, Annexes included. -/
structure Participation where
  /-- Art. 7: workers or their representatives are informed of all measures. -/
  informed : Bool
  /-- Art. 8: consultation and participation under Art. 11 of Directive 89/391/EEC. -/
  consulted : Bool
  deriving DecidableEq, Repr

/-- Arts. 7 and 8: both duties are met. -/
def Participation.ok (p : Participation) : Bool := p.informed && p.consulted

/-! ## Arts. 9, 9a, 9b and 10: delegated acts and dates -/

/-- Art. 10(1): date of adoption of the Directive (30 November 1989). -/
def adopted : Date := ⟨1989, 11, 30⟩

/-- Art. 10(1): publication, OJ L 393, 30.12.1989. -/
def published : Date := ⟨1989, 12, 30⟩

/-- Art. 10(1): transposition deadline, 31 December 1992. -/
def transpositionDeadline : Date := ⟨1992, 12, 31⟩

/-- Art. 10(1): the dates are in order. -/
theorem dates_ordered : adopted < published ∧ published < transpositionDeadline := by decide

/-- Art. 9a(2): start of the delegation (Regulation 2019/1243). -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 9a(2): end of the `k`-th five-year period (from 0), tacit extensions assumed. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 9a(2): the Commission's report is due nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 9a(2): last day for the Parliament or Council to oppose the extension. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 9a(2): in the first two periods, report before opposition before the end. -/
theorem delegation_dates_ordered :
    delegationReportDue 0 < oppositionDeadline 0 ∧ oppositionDeadline 0 < delegationPeriodEnd 0
      ∧ delegationReportDue 1 < oppositionDeadline 1
      ∧ oppositionDeadline 1 < delegationPeriodEnd 1 := by decide

/-- Art. 9a(6): end of the objection period, two months extendable by two. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 9a(6): the objection period never ends before notification. -/
theorem notified_le_objectionEnd {d : Date} (hd : d.Valid) (e : Bool) :
    d ≤ objectionPeriodEnd d e :=
  Date.toDays_le_addMonths hd _

/-- Art. 9a(6): a delegated act under the ordinary procedure enters into force only if no
    objection is expressed; the date returned is the earliest day the condition is met (see
    Assumptions): the end of the objection period, or the earlier day both institutions have
    said they will not object. -/
def ordinaryEntry (notified : Date) (extended objected : Bool) (bothNoObjection : Option Date) :
    Option Date :=
  if objected then none
  else match bothNoObjection with
    | some d => if d ≤ objectionPeriodEnd notified extended then some d
                else some (objectionPeriodEnd notified extended)
    | none => some (objectionPeriodEnd notified extended)

/-- Art. 9a(6): absent objection, the ordinary entry is never later than the objection
    period. -/
theorem ordinaryEntry_le (n : Date) (e : Bool) (b : Option Date) (d : Date)
    (h : ordinaryEntry n e false b = some d) : d ≤ objectionPeriodEnd n e := by
  unfold ordinaryEntry at h
  cases b with
  | none =>
    simp at h
    subst h
    exact Nat.le_refl _
  | some x =>
    by_cases hx : x ≤ objectionPeriodEnd n e
    · simp [hx] at h
      subst h
      exact hx
    · simp [hx] at h
      subst h
      exact Nat.le_refl _

/-- Art. 9b(1) and (2): an urgent delegated act applies on day `d` from its adoption until an
    objection is notified. -/
def urgentApplies (adoptedOn : Date) (objectionNotified : Option Date) (d : Date) : Bool :=
  decide (adoptedOn ≤ d) && match objectionNotified with
    | none => true
    | some o => decide (d < o)

/-- Art. 9b(2): once an objection is notified, the urgent act no longer applies. -/
theorem urgent_stops (a o d : Date) (h : o ≤ d) : urgentApplies a (some o) d = false := by
  simp only [urgentApplies, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  intro hlt
  exact absurd (Nat.lt_of_lt_of_le hlt h) (Nat.lt_irrefl _)

/-- Annex II and Annex III: publication of Directive 2019/1832 (M3), which replaced them, OJ L 279,
    31.10.2019. -/
def annexAmendPublished : Date := ⟨2019, 10, 31⟩

/-- Annex II and Annex III, Directive 2019/1832 (M3): the twentieth day after publication is
    20 November 2019, the date of the consolidated version used (see Assumptions). -/
theorem annexAmend_inForce :
    OfficialJournal.entryIntoForce annexAmendPublished none = ⟨2019, 11, 20⟩ := by decide

/-- Art. 11 of 31989L0656: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art11Addressees : List String := ["Member States"]

end EuLaw.Social.PPEUse

import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation

/-!
# Directive 2014/90/EU: marine equipment (the wheel mark)

Source: Directive 2014/90/EU of the European Parliament and of the Council of 23 July 2014 on
marine equipment and repealing Council Directive 96/98/EC, OJ L 257, 28.8.2014, p. 146,
ELI <http://data.europa.eu/eli/dir/2014/90/oj>, CELEX 32014L0090.

Version used: the consolidated text 02014L0090-20260802, retrieved from CELLAR, which includes
Commission Delegated Directive (EU) 2021/1206 (M1, Annex III point 19: EN ISO/IEC 17025:2017),
Regulation (EU) 2024/1689 (Art. 8(5), artificial intelligence safety components) and the
corrigendum OJ L 146, 11.6.2018, p. 8 (C1, Annex III point 1). CELLAR records no amending act
dated after the consolidated version. Pending proposals were not checked against their text;
none is modelled. CELLAR links no judgment of the Court of Justice to the Directive; none is
cited.

The roles of economic operators (Art. 2(14)) and the general principles of the marking
(Art. 9(4), which refers to Art. 30(1) and (3) to (6) of Regulation (EC) No 765/2008) reuse
`InternalMarket.Accreditation`.

## Checked figures and rules

* Art. 1: safety at sea, prevention of marine pollution, free movement of marine equipment.
* Art. 2(2): EU ship flies the flag of a Member State and falls within the international
  conventions; Art. 2(3): Colreg 1972, Marpol 1973, Solas 1974; Art. 2(4): nine sources of
  testing standards; Art. 2(14): economic operators.
* Art. 3(1): equipment for which flag State approval is required by the international
  instruments, wherever the ship is when fitted; Art. 3(2): subject only to this Directive.
* Art. 4(1): equipment placed on board on or after 18 September 2016 (Art. 39(1)) meets the
  requirements applicable when placed on board; Art. 4(2): demonstrated solely by the testing
  standards and the Art. 15 procedures.
* Art. 5(1): certificates issued, endorsed or renewed only if the equipment complies;
  Art. 6: no prohibition and no refusal of certificates for compliant equipment.
* Art. 7: transfer of a non-EU ship to an EU flag: wheel mark or equivalence as of
  18 September 2016, equivalence requirements set by the Member State where the installation
  date is unknown, otherwise replacement; certificate carried with equivalent equipment.
* Art. 8(2), (3): interim harmonised specifications by delegated act, until the IMO adopts
  (or reviews) a standard; Art. 8(5): AI safety components.
* Art. 9: wheel mark only on equipment whose compliance is demonstrated, on no other product,
  Art. 30(1), (3) to (6) of Regulation 765/2008. Art. 10: product or data plate (packaging and
  documents only where not possible or not warranted), visible, legible, indelible, at the end
  of production, followed by the notified body number and the year of affixing. Annex I: at
  least 5 mm, waivable for small devices, proportions respected.
* Art. 11: electronic tag instead of or in addition to the wheel mark for items identified by
  delegated act; supplement within three years and replacement five years after the adoption
  of the technical criteria.
* Art. 12(4), Art. 13(3)(a), Art. 14(4), Annex II: at least 10 years after affixing, never
  less than the expected life. Art. 12(9): inform authorities where there is a risk.
  Art. 13(1), (2): authorised representative for manufacturers outside the Union, mandate
  limits. Art. 14(3): importer or distributor treated as manufacturer.
* Art. 15(2), Annex II: module B with D, E or F; module G for individual or small-quantity
  production; option chosen from the implementing acts. In all four modules the notified body
  number follows the wheel mark (Annex II, II 5.1, III 5.1, IV 6.1, V 5.1).
* Art. 16(4): copy of the declaration on board until the equipment is removed.
* Art. 18(2): notified bodies monitored at least every two years.
* Art. 23(2), (3): no certificate where Art. 12 is not met; corrective measures, then
  restriction, suspension or withdrawal.
* Art. 25(3): checks on board limited to what keeps the equipment fully functional.
* Art. 26: evaluation, corrective action, provisional measures, the three causes of
  Art. 26(5), deemed justified absent objection within four months (Art. 26(7)).
* Art. 27: Union safeguard procedure, consequences of a justified or unjustified measure,
  remedies for shortcomings in testing standards (Art. 27(6)).
* Art. 28: compliant equipment that presents a risk. Art. 29: the six formal non-compliances.
* Arts. 30 to 32: exemptions for technical innovation (Commission review within 12 months),
  for testing (three cumulative conditions) and in exceptional circumstances (port outside
  the Union; unavailability with an interim certificate stating four elements).
* Art. 37: delegation for five years from 17 September 2014, report nine months and
  opposition three months before the end; objection within two months, extendable by two.
  Art. 38(2): no opinion, no adoption.
* Art. 39(1): transposition by and application from 18 September 2016. Art. 40: repeal of
  Directive 96/98/EC from 18 September 2016; national requirements continue until the Art. 35(2)
  implementing acts enter into force. Art. 41: entry into force on the twentieth day after
  publication, 17 September 2014.
* Annex III points 15, 18, 19; Annex IV point 2.5: two weeks (accredited) or two months.

## Assumptions

* Art. 7(1): equipment whose actual condition does not correspond to the safety certificates
  is treated as neither compliant nor equivalent, hence replaced under Art. 7(3).
* Art. 11(5): the wheel mark may, "within three years after" the adoption of the technical
  criteria, be supplemented by an electronic tag. The model permits supplementation from the
  adoption date onward, with no closing date. The literal alternative, a window closing
  36 months after adoption, is not modelled; under it `tagOnly_implies_supplement` would fail.
  Art. 11(6): replacement from 60 months after adoption.
* Art. 7(1): equipment whose actual condition does not correspond to the safety certificates
  is replaced (see above).
* Art. 26(7), Art. 30(5), Art. 37(5) and Annex IV point 2.5: the periods are computed under
  Regulation 1182/71 (`Reg1182_71.periodEnd`, with the Art. 3(4) roll-over to the next working
  day); the legal effect of the expiry starts on the next day. The fixed dates of the
  delegation periods of Art. 37(2) (report, opposition, end) are calendar months without
  roll-over, as they mark the duration of a power rather than a time limit for an act.
* Art. 40(2): an implementing act under Art. 35(2) displaces the national requirements for
  equipment placed on board on or after its entry into force; the dates of particular
  implementing acts are parameters, not data.
* Qualitative findings (risk, equivalence, exceptional circumstances, satisfaction of the
  administration) are Boolean inputs.

Not modelled: the information system and the list of approved equipment (Art. 15(3)),
notification and notified bodies beyond the points above (Arts. 17 to 22, 24, Annex III in
full, Annex V), the Commission database (Art. 35(4)), exchange of experience and coordination
(Arts. 33, 34), the content of Annex II modules beyond the module structure.
-/

namespace EuLaw.Transport.MarineEquipment

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal EuLaw.InternalMarket

/-! ## Dates (Arts. 37, 39, 40, 41) -/

/-- Art. 41: publication in OJ L 257 of 28 August 2014. -/
def published : Date := ⟨2014, 8, 28⟩

/-- Art. 41: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 41: the Directive entered into force on 17 September 2014. -/
theorem inForce_eq : inForce = ⟨2014, 9, 17⟩ := by decide

/-- Art. 39(1): transposition by, and application from, 18 September 2016; the date referred
    to in Art. 4(1) and the reference date of equivalence in Art. 7(1). -/
def applicationDate : Date := ⟨2016, 9, 18⟩

/-- Art. 40(1): Directive 96/98/EC is repealed with effect from 18 September 2016. -/
def repeal96_98 : Date := ⟨2016, 9, 18⟩

/-- Art. 40(1), Art. 39(1): the repeal coincides with the application of this Directive. -/
theorem repeal_eq_application : repeal96_98 = applicationDate := rfl

/-- Art. 41, Art. 39(1): entry into force precedes application. -/
theorem inForce_before_application : inForce < applicationDate := by decide

/-! ## Definitions (Art. 2) -/

/-- Art. 2(3): the IMO conventions whose equipment approval requirements are covered. -/
inductive Convention where
  /-- Art. 2(3): the 1972 Convention on the International Regulations for Preventing
      Collisions at Sea. -/
  | colreg
  /-- Art. 2(3): the 1973 International Convention for the Prevention of Pollution from
      Ships. -/
  | marpol
  /-- Art. 2(3): the 1974 International Convention for the Safety of Life at Sea. -/
  | solas
  deriving DecidableEq, Repr

/-- Art. 2(3): the year of each convention. -/
def Convention.year : Convention → Nat
  | .colreg => 1972
  | .marpol => 1973
  | .solas => 1974

/-- Art. 2(3): the list of international conventions. -/
def internationalConventions : List Convention := [.colreg, .marpol, .solas]

/-- Art. 2(4): the sources of testing standards. -/
inductive StandardSetter where
  /-- Art. 2(4): International Maritime Organization. -/
  | imo
  /-- Art. 2(4): International Organization for Standardization. -/
  | iso
  /-- Art. 2(4): International Electrotechnical Commission. -/
  | iec
  /-- Art. 2(4): European Committee for Standardization. -/
  | cen
  /-- Art. 2(4): European Committee for Electrotechnical Standardization. -/
  | cenelec
  /-- Art. 2(4): International Telecommunication Union. -/
  | itu
  /-- Art. 2(4): European Telecommunications Standards Institute. -/
  | etsi
  /-- Art. 2(4): the Commission, under Art. 8 and Art. 27(6). -/
  | commission
  /-- Art. 2(4): regulatory authorities recognised in mutual recognition agreements. -/
  | mraAuthority
  deriving DecidableEq, Repr

/-- Art. 2(4): the nine sources of testing standards. -/
def standardSetters : List StandardSetter :=
  [.imo, .iso, .iec, .cen, .cenelec, .itu, .etsi, .commission, .mraAuthority]

/-- Art. 2(2): a ship, as relevant to the definition of an EU ship. -/
structure Ship where
  /-- Art. 2(2): the ship flies the flag of a Member State. -/
  flagMemberState : Bool
  /-- Art. 2(2): the ship falls within the scope of the international conventions. -/
  withinConventions : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(2): an EU ship flies the flag of a Member State and falls within the conventions. -/
def Ship.isEU (s : Ship) : Bool := s.flagMemberState && s.withinConventions

/-- Art. 2(14): economic operators are the four roles of Regulation 765/2008 (reused). -/
def isEconomicOperator (r : Accreditation.Role) : Bool := r.isEconomicOperator

/-! ## Scope (Art. 3) -/

/-- Art. 3(1): an item of equipment, described by the conventions whose instruments require
    flag State approval of it. -/
structure Equipment where
  /-- Art. 3(1): the conventions whose instruments require the approval of the flag State
      administration (empty if none). -/
  approvalRequiredBy : List Convention := [.solas]
  /-- Art. 15(2)(b): produced in series or in mass (false: individually or in small
      quantities). -/
  seriesProduction : Bool := true
  /-- Art. 12(4): expected life of the equipment, in months. -/
  expectedLifeMonths : Nat := 120
  deriving DecidableEq, Repr

/-- Art. 3(1): the Directive applies to equipment placed or to be placed on board an EU ship
    for which flag State approval is required, wherever the ship is when fitted. -/
def inScope (s : Ship) (e : Equipment) (_shipInUnion : Bool) : Bool :=
  s.isEU && !e.approvalRequiredBy.isEmpty

/-- Art. 3(1): the location of the ship when the equipment is fitted is irrelevant. -/
theorem scope_location_irrelevant (s : Ship) (e : Equipment) :
    inScope s e true = inScope s e false := rfl

/-- Art. 3(1), Art. 2(2): equipment on a ship flying a third-country flag is outside scope. -/
theorem third_flag_out (s : Ship) (e : Equipment) (b : Bool) (h : s.flagMemberState = false) :
    inScope s e b = false := by
  simp [inScope, Ship.isEU, h]

/-- Art. 3(2): equipment in scope is subject only to this Directive, for the purpose of Art. 1,
    even if other Union acts also cover it. -/
def governingActs (inScope : Bool) (otherUnionActs : List String) : List String :=
  if inScope then ["Directive 2014/90/EU"] else otherUnionActs

/-- Art. 3(2): exclusivity, whatever other Union acts would apply. -/
theorem exclusive_regime (l : List String) : governingActs true l = ["Directive 2014/90/EU"] :=
  rfl

/-! ## Requirements (Arts. 4, 5, 6 and 40(2)) -/

/-- Art. 4(1), Art. 40(2): where the applicable design, construction and performance
    requirements come from. -/
inductive RequirementSource where
  /-- Equipment placed on board before 18 September 2016: Directive 96/98/EC regime. -/
  | directive96_98
  /-- Art. 40(2): national requirements applicable on 18 September 2016 under Directive
      96/98/EC, until the Art. 35(2) implementing acts enter into force. -/
  | nationalTransitional
  /-- Art. 4(1), Art. 35(2): the international instruments as indicated by the implementing
      acts, as applicable when the equipment is placed on board. -/
  | implementingActs
  deriving DecidableEq, Repr

/-- Art. 4(1), Art. 40(2): source of the requirements for equipment placed on board on a date,
    given the entry into force of the relevant Art. 35(2) implementing act, if any. -/
def requirementSource (placedOnBoard : Date) (implementingAct : Option Date) :
    RequirementSource :=
  if placedOnBoard < applicationDate then .directive96_98
  else match implementingAct with
    | some d => if d ≤ placedOnBoard then .implementingActs else .nationalTransitional
    | none => .nationalTransitional

/-- Art. 4(1): from 18 September 2016 the old Directive no longer governs placing on board. -/
theorem no_old_regime_after_application (d : Date) (o : Option Date)
    (h : applicationDate ≤ d) : requirementSource d o ≠ .directive96_98 := by
  have hn : ¬ d < applicationDate := by
    show ¬ d.toDays < applicationDate.toDays
    have : applicationDate.toDays ≤ d.toDays := h
    omega
  unfold requirementSource
  simp only [hn, ↓reduceIte]
  cases o with
  | none => simp
  | some x => by_cases hx : x ≤ d <;> simp [hx]

/-- Art. 4(2): compliance is demonstrated solely with the testing standards and through a
    conformity assessment procedure of Art. 15. -/
def complianceDemonstrated (testingStandardsUsed art15ProcedureCompleted : Bool) : Bool :=
  testingStandardsUsed && art15ProcedureCompleted

/-- Art. 5(1): certificates are issued, endorsed or renewed only if every item of marine
    equipment on board complies. -/
def mayIssueShipCertificate (itemsComply : List Bool) : Bool := itemsComply.all id

/-- Art. 6: measures a Member State might take against marine equipment. -/
inductive FlagMeasure where
  /-- Art. 6: prohibiting placing on the market. -/
  | prohibitMarket
  /-- Art. 6: prohibiting placing on board an EU ship. -/
  | prohibitOnBoard
  /-- Art. 6: refusing to issue the ship certificates. -/
  | refuseCertificate
  /-- Art. 6: refusing to renew the ship certificates. -/
  | refuseRenewal
  deriving DecidableEq, Repr

/-- Art. 6: such a measure is open to a Member State only against non-compliant equipment,
    or, under Art. 28, against compliant equipment that presents a risk (through the safeguard
    procedures of Arts. 26 to 29). -/
def art6Permits (_m : FlagMeasure) (complies presentsRisk : Bool) : Bool :=
  !complies || presentsRisk

/-- Art. 6: no measure may be taken against compliant equipment that presents no risk. -/
theorem compliant_free_movement (m : FlagMeasure) : art6Permits m true false = false := rfl

/-- Art. 28(1) counterexample to an absolute reading of Art. 6: compliant equipment that
    presents a risk may be withdrawn from the market. -/
theorem compliant_risky_restrictable : art6Permits .prohibitMarket true true = true := rfl

/-! ## Transfer of a ship to an EU flag (Art. 7) -/

/-- Art. 7: an item of marine equipment on a non-EU ship transferred to a Member State flag. -/
structure TransferItem where
  /-- Art. 7(1): its actual condition corresponds to the ship's safety certificates. -/
  matchesCertificates : Bool := true
  /-- Art. 7(1), (3): the item complies with this Directive and bears the wheel mark. -/
  wheelMarked : Bool := false
  /-- Art. 7(2): the date of installation on board can be established. -/
  installationDateKnown : Bool := true
  /-- Art. 7(1): equivalent, to the satisfaction of the administration, to equipment certified
      under this Directive as of 18 September 2016. -/
  equivalentAs2016 : Bool := false
  /-- Art. 7(2): satisfies the equivalence requirements set by the Member State where the
      installation date is unknown. -/
  meetsNationalEquivalence : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7: outcome of the inspection during transfer. -/
inductive TransferOutcome where
  /-- Art. 7(1): compliant and wheel-marked; retained. -/
  | retain
  /-- Art. 7(4): equivalent; retained with a certificate carried with the equipment. -/
  | retainWithCertificate
  /-- Art. 7(3): neither; replaced. -/
  | replace
  deriving DecidableEq, Repr

/-- Art. 7(1), (2): the item is equivalent, under the test that fits the installation date. -/
def TransferItem.equivalent (i : TransferItem) : Bool :=
  if i.installationDateKnown then i.equivalentAs2016 else i.meetsNationalEquivalence

/-- Art. 7(1) to (4): outcome of the transfer inspection. -/
def transferOutcome (i : TransferItem) : TransferOutcome :=
  if !i.matchesCertificates then .replace
  else if i.wheelMarked then .retain
  else if i.equivalent then .retainWithCertificate
  else .replace

/-- Art. 7(4): an equivalence certificate is issued exactly for equipment kept as equivalent. -/
def certificateRequired (o : TransferOutcome) : Bool := o == .retainWithCertificate

/-- Art. 7(3): equipment without wheel mark and not equivalent is replaced. -/
theorem transfer_replace (i : TransferItem) (h1 : i.wheelMarked = false)
    (h2 : i.equivalent = false) : transferOutcome i = .replace := by
  unfold transferOutcome
  cases hm : i.matchesCertificates <;> simp [h1, h2]

/-- Art. 7(2): where the installation date is unknown, the 2016 equivalence test is not the
    one applied. -/
theorem unknown_date_national (i : TransferItem) (h : i.installationDateKnown = false) :
    i.equivalent = i.meetsNationalEquivalence := by
  simp [TransferItem.equivalent, h]

/-! ## Interim standards (Art. 8) -/

/-- Art. 8(2), (3): the conditions under which the Commission may adopt interim harmonised
    technical specifications and testing standards by delegated act. -/
structure InterimStandardCase where
  /-- Art. 8(2): no international standard exists for the item (false: Art. 8(3), a serious
      weakness or anomaly in an existing standard). -/
  noInternationalStandard : Bool
  /-- Art. 8(2), (3): exceptional circumstances duly justified by an appropriate analysis. -/
  justifiedByAnalysis : Bool
  /-- Art. 8(2), (3): needed to remove a serious (or identified) unacceptable threat to
      maritime safety, health or the environment. -/
  threat : Bool
  /-- Art. 8(3): the weakness or anomaly was indicated under Art. 35(2) or (3). -/
  weaknessIndicated : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(2), (3): the Commission is empowered to adopt interim specifications. -/
def interimSpecsEmpowered (c : InterimStandardCase) : Bool :=
  c.justifiedByAnalysis && c.threat && (c.noInternationalStandard || c.weaknessIndicated)

/-- Art. 8(2), (3): interim specifications apply until the IMO adopts (or reviews) a
    standard for the item. -/
def interimSpecsApply (imoActed : Bool) : Bool := !imoActed

/-- Art. 8(5): for AI systems that are safety components under Regulation 2024/1689, the
    Commission takes account of Chapter III, Section 2, of that Regulation. -/
def aiRequirementsConsidered (aiSafetyComponent : Bool) : Bool := aiSafetyComponent

/-! ## Conformity assessment (Art. 15, Annex II) -/

/-- Annex II: the conformity assessment modules. -/
inductive Module where
  /-- Annex II, I: EC type-examination. -/
  | B
  /-- Annex II, II: quality assurance of the production process. -/
  | D
  /-- Annex II, III: product quality assurance. -/
  | E
  /-- Annex II, IV: product verification. -/
  | F
  /-- Annex II, V: unit verification. -/
  | G
  deriving DecidableEq, Repr

/-- Art. 15(2): the four procedures. -/
inductive Procedure where
  /-- Art. 15(2)(a): module B then module D. -/
  | BD
  /-- Art. 15(2)(a): module B then module E. -/
  | BE
  /-- Art. 15(2)(a): module B then module F. -/
  | BF
  /-- Art. 15(2)(b): module G. -/
  | G
  deriving DecidableEq, Repr

/-- Art. 15(2): the modules of each procedure, in order. -/
def Procedure.modules : Procedure → List Module
  | .BD => [.B, .D]
  | .BE => [.B, .E]
  | .BF => [.B, .F]
  | .G => [.G]

/-- Art. 15(2): the procedure is among the options provided for the item by implementing acts,
    and module G is used only for equipment produced individually or in small quantities. -/
def procedureAllowed (p : Procedure) (e : Equipment) (options : List Procedure) : Bool :=
  options.contains p && (p != .G || !e.seriesProduction)

/-- Art. 15(2)(b): series-produced equipment cannot use module G. -/
theorem series_not_G (e : Equipment) (o : List Procedure) (h : e.seriesProduction = true) :
    procedureAllowed .G e o = false := by
  simp [procedureAllowed, h]

/-- Art. 15(2)(a): every procedure other than G begins with module B and has exactly one
    production module. -/
theorem B_then_production (p : Procedure) (h : p ≠ .G) :
    p.modules.head? = some .B ∧ p.modules.length = 2 := by
  cases p <;> simp_all [Procedure.modules]

/-- Art. 15(2): every procedure is carried out through a notified body (each module involves
    one: Annex II, I 3, II 3.1, III 3.1, IV 3, V 4). -/
def Module.involvesNotifiedBody : Module → Bool
  | _ => true

/-- Art. 10(3), Annex II, II 5.1, III 5.1, IV 6.1, V 5.1: the notified body is involved in the
    production control phase in every procedure. -/
def Procedure.notifiedBodyInProduction : Procedure → Bool
  | _ => true

/-! ## The wheel mark (Arts. 9, 10, Annex I) -/

/-- Art. 10(1): where the wheel mark is affixed. -/
inductive Placement where
  /-- Art. 10(1): on the product. -/
  | product
  /-- Art. 10(1): on its data plate. -/
  | dataPlate
  /-- Art. 10(1): on the packaging and the accompanying documents. -/
  | packagingAndDocuments
  deriving DecidableEq, Repr

/-- Annex I: minimum vertical dimension in tenths of a mm, 5 mm, waivable for small devices. -/
def annexIMinTenthMm (smallDevice : Bool) : Nat := if smallDevice then 0 else 50

/-- Arts. 9, 10, Annex I: the facts of an affixing of the wheel mark. -/
structure WheelMarkAffixing where
  /-- Art. 9(4): Art. 30(1), (3) to (6) of Regulation 765/2008, read for the wheel mark;
      height and proportions as in Annex I. -/
  principles : Accreditation.CEAffixing := {}
  /-- Art. 9(2): the product is marine equipment. -/
  marineEquipment : Bool := true
  /-- Art. 9(1): compliance was demonstrated by the conformity assessment procedures. -/
  conformityDemonstrated : Bool := true
  /-- Art. 10(1): where the mark is affixed. -/
  placement : Placement := .product
  /-- Art. 10(1): affixing to the product or data plate is possible and warranted. -/
  productOrPlatePossible : Bool := true
  /-- Art. 10(1): visible, legible, indelible and, where relevant, embedded in software. -/
  visibleLegibleIndelible : Bool := true
  /-- Art. 10(2): affixed at the end of the production phase. -/
  endOfProduction : Bool := true
  /-- Art. 10(3): the notified body is involved in the production control phase. -/
  bodyInProduction : Bool := true
  /-- Art. 10(3): identification number of the notified body following the mark. -/
  bodyNumber : Option Nat := some 1
  /-- Art. 10(3): year shown after the mark. -/
  yearShown : Option Nat := some 2026
  /-- Art. 10(3): year in which the mark is affixed. -/
  yearAffixed : Nat := 2026
  /-- Annex I: small device, for which the 5 mm minimum may be waived. -/
  smallDevice : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(4), Annex I: the general principles of Art. 30 of Regulation 765/2008 with the
    Annex I minimum; Art. 30(2) is not referred to and is replaced by Art. 9(1), (2). -/
def WheelMarkAffixing.principlesMet (w : WheelMarkAffixing) : Bool :=
  Accreditation.CEAffixing.lawful
    { w.principles with
      legislationProvidesCE := true, specificMinTenthMm := some (annexIMinTenthMm w.smallDevice) }

/-- Art. 10(1): packaging and documents only where the product or data plate is not possible
    or not warranted. -/
def WheelMarkAffixing.placementOk (w : WheelMarkAffixing) : Bool :=
  match w.placement with
  | .product | .dataPlate => true
  | .packagingAndDocuments => !w.productOrPlatePossible

/-- Art. 10(3): the notified body number follows when the body is involved in production
    control. -/
def WheelMarkAffixing.numberOk (w : WheelMarkAffixing) : Bool :=
  !w.bodyInProduction || w.bodyNumber.isSome

/-- Arts. 9 and 10, Annex I: the wheel mark is lawfully affixed. -/
def WheelMarkAffixing.lawful (w : WheelMarkAffixing) : Bool :=
  w.principlesMet && w.marineEquipment && w.conformityDemonstrated && w.placementOk
    && w.visibleLegibleIndelible && w.endOfProduction && w.numberOk
    && w.yearShown == some w.yearAffixed

/-- Art. 9(2): the wheel mark is lawful only on marine equipment. -/
theorem wheel_only_marine (w : WheelMarkAffixing) (h : w.lawful = true) :
    w.marineEquipment = true := by
  simp only [WheelMarkAffixing.lawful, Bool.and_eq_true] at h
  exact h.1.1.1.1.1.1.2

/-- Art. 10(3): a lawful mark shows the year of affixing. -/
theorem wheel_year (w : WheelMarkAffixing) (h : w.lawful = true) :
    w.yearShown = some w.yearAffixed := by
  simp only [WheelMarkAffixing.lawful, Bool.and_eq_true, beq_iff_eq] at h
  exact h.2

/-- Art. 10(1): a lawful mark on the packaging means the product or plate was not possible. -/
theorem packaging_only_if_impossible (w : WheelMarkAffixing) (h : w.lawful = true)
    (hp : w.placement = .packagingAndDocuments) : w.productOrPlatePossible = false := by
  simp only [WheelMarkAffixing.lawful, Bool.and_eq_true] at h
  have h4 := h.1.1.1.1.2
  simp only [WheelMarkAffixing.placementOk, hp, Bool.not_eq_true'] at h4
  exact h4

/-- Art. 10(3), Annex II: whatever the Art. 15 procedure, a lawful mark carries the notified
    body number. -/
theorem procedure_needs_number (w : WheelMarkAffixing) (p : Procedure)
    (hb : w.bodyInProduction = p.notifiedBodyInProduction) (h : w.lawful = true) :
    w.bodyNumber.isSome = true := by
  have hp : p.notifiedBodyInProduction = true := by cases p <;> rfl
  simp only [WheelMarkAffixing.lawful, Bool.and_eq_true] at h
  have h7 := h.1.2
  simp only [WheelMarkAffixing.numberOk, hb, hp, Bool.not_true, Bool.false_or] at h7
  exact h7

/-- Art. 9(4), Art. 30(1) of Regulation 765/2008 counterexample: an importer may not affix the
    wheel mark. -/
theorem importer_may_not_affix :
    ({ principles := { affixedBy := .importer } } : WheelMarkAffixing).lawful = false := by
  decide

/-- Annex I counterexample: a 3 mm mark is unlawful on ordinary equipment but lawful on a small
    device. -/
theorem small_device_waiver :
    ({ principles := { heightTenthMm := 30 } } : WheelMarkAffixing).lawful = false ∧
    ({ principles := { heightTenthMm := 30 }, smallDevice := true } : WheelMarkAffixing).lawful
      = true := by
  decide

/-- Non-vacuity witness for Arts. 9, 10 and Annex I. -/
theorem wheel_witness : ({} : WheelMarkAffixing).lawful = true := by decide

/-! ## Electronic tag (Art. 11) -/

/-- Art. 11: the marking used. -/
inductive Marking where
  /-- Art. 9: the wheel mark alone. -/
  | wheelMark
  /-- Art. 11(1), (5): the wheel mark supplemented by an electronic tag. -/
  | wheelMarkAndTag
  /-- Art. 11(1), (6): the electronic tag instead of the wheel mark. -/
  | tagOnly
  deriving DecidableEq, Repr

/-- Art. 11(3), (4): the framework for an item: identified by delegated act, and the date of
    adoption of the technical criteria by implementing act, if any. -/
structure ETagFramework where
  /-- Art. 11(3): the item is identified as able to benefit from electronic tagging. -/
  identified : Bool
  /-- Art. 11(4): date of adoption of the technical criteria. -/
  criteriaAdopted : Option Date
  deriving DecidableEq, Repr

/-- Art. 11(1), (5), (6): the marking is allowed on a date. -/
def markingAllowed (f : ETagFramework) (d : Date) : Marking → Bool
  | .wheelMark => true
  | .wheelMarkAndTag =>
    f.identified && (match f.criteriaAdopted with | some a => decide (a ≤ d) | none => false)
  | .tagOnly =>
    f.identified &&
      (match f.criteriaAdopted with | some a => decide (a.addMonths 60 ≤ d) | none => false)

/-- Art. 11(6), (5): replacement by a tag implies that supplementing is also allowed. -/
theorem tagOnly_implies_supplement (f : ETagFramework) (d : Date)
    (hv : ∀ a, f.criteriaAdopted = some a → a.Valid)
    (h : markingAllowed f d .tagOnly = true) : markingAllowed f d .wheelMarkAndTag = true := by
  simp only [markingAllowed, Bool.and_eq_true] at h ⊢
  refine ⟨h.1, ?_⟩
  cases hc : f.criteriaAdopted with
  | none => simp [hc] at h
  | some a =>
    simp only [hc, decide_eq_true_eq] at h ⊢
    have h1 := Date.toDays_le_addMonths (hv a hc) 60
    have h2 : (a.addMonths 60).toDays ≤ d.toDays := h.2
    show a.toDays ≤ d.toDays
    omega

/-- Art. 11(3): items not identified by delegated act keep the wheel mark only. -/
theorem unidentified_wheel_only (f : ETagFramework) (d : Date) (h : f.identified = false)
    (m : Marking) (hm : markingAllowed f d m = true) : m = .wheelMark := by
  cases m <;> simp_all [markingAllowed]

/-! ## Economic operators (Arts. 12 to 14, 16) -/

/-- Art. 12(4), Art. 13(3)(a), Art. 14(4), Annex II: end of the retention period, at least
    10 years (120 months) after the (last) affixing and never shorter than the expected life. -/
def retentionEnd (affixed : Date) (expectedLifeMonths : Nat) : Date :=
  affixed.addMonths (max 120 expectedLifeMonths)

/-- Art. 12(4): for short-lived equipment the period is exactly ten years. -/
theorem retention_ten_years (d : Date) (l : Nat) (h : l ≤ 120) :
    retentionEnd d l = d.addMonths 120 := by
  simp [retentionEnd, Nat.max_eq_left h]

/-- Art. 12(4): for long-lived equipment the period is the expected life. -/
theorem retention_life (d : Date) (l : Nat) (h : 120 ≤ l) :
    retentionEnd d l = d.addMonths l := by
  simp [retentionEnd, Nat.max_eq_right h]

/-- Art. 12(4): the retention period ends no earlier than the affixing. -/
theorem affixed_le_retentionEnd {d : Date} (hd : d.Valid) (l : Nat) : d ≤ retentionEnd d l :=
  Date.toDays_le_addMonths hd _

/-- Art. 12(2), (3), (6) to (8): the manufacturer's documentary obligations. -/
structure ManufacturerFile where
  /-- Art. 12(2): technical documentation drawn up. -/
  technicalDocumentation : Bool := true
  /-- Art. 12(2): applicable conformity assessment procedure carried out. -/
  procedureCarriedOut : Bool := true
  /-- Art. 12(3), Art. 16: EU declaration of conformity drawn up. -/
  declarationDrawnUp : Bool := true
  /-- Art. 12(6): type, batch or serial number or other identification. -/
  identification : Bool := true
  /-- Art. 12(7): name, trade name or mark and a single contact address. -/
  contactDetails : Bool := true
  /-- Art. 12(8): instructions for safe installation and use. -/
  instructions : Bool := true
  deriving DecidableEq, Repr

/-- Art. 12(2), (3), (6) to (8): all documentary obligations are met. -/
def ManufacturerFile.complete (m : ManufacturerFile) : Bool :=
  m.technicalDocumentation && m.procedureCarriedOut && m.declarationDrawnUp && m.identification
    && m.contactDetails && m.instructions

/-- Art. 12(9): the manufacturer must inform the competent authorities immediately when a
    non-conforming product presents a risk (corrective action is due in any case). -/
def mustInformAuthorities (nonConforming presentsRisk : Bool) : Bool :=
  nonConforming && presentsRisk

/-- Art. 13(1): a manufacturer not located in any Member State appoints an authorised
    representative. -/
def mustAppointRepresentative (locatedInMemberState : Bool) : Bool := !locatedInMemberState

/-- Art. 13(2), (3): tasks that may be entrusted to an authorised representative. -/
inductive RepTask where
  /-- Art. 13(3)(a): keep the declaration and technical documentation. -/
  | keepDocuments
  /-- Art. 13(3)(b): provide information on reasoned request. -/
  | provideInformation
  /-- Art. 13(3)(c): cooperate on action to eliminate risks. -/
  | cooperate
  /-- Art. 13(2), Art. 12(1): guaranteeing design and manufacture (not mandatable). -/
  | guaranteeConformity
  /-- Art. 13(2): drawing up the technical documentation (not mandatable). -/
  | drawUpTechnicalDocumentation
  deriving DecidableEq, Repr

/-- Art. 13(2): the tasks that may form part of the mandate. -/
def RepTask.mandatable : RepTask → Bool
  | .guaranteeConformity | .drawUpTechnicalDocumentation => false
  | _ => true

/-- Art. 13(3): the minimum content of the mandate. -/
def minimumMandate : List RepTask := [.keepDocuments, .provideInformation, .cooperate]

/-- Art. 13(2), (3): the minimum mandate contains only mandatable tasks. -/
theorem minimumMandate_mandatable : minimumMandate.all RepTask.mandatable = true := by decide

/-- Art. 14(3): an importer or distributor that places equipment under its own name or
    trademark, or modifies it so that compliance may be affected, is treated as manufacturer. -/
def effectiveRole (r : Accreditation.Role) (ownName modifies : Bool) : Accreditation.Role :=
  match r with
  | .importer | .distributor => if ownName || modifies then .manufacturer else r
  | _ => r

/-- Art. 14(3): an importer selling under its own brand bears the manufacturer's obligations. -/
theorem importer_own_brand : effectiveRole .importer true false = .manufacturer := rfl

/-- Art. 16(4): a copy of the declaration of conformity must be on board from placing on
    board until the equipment is removed. -/
def declarationOnBoardRequired (placedOnBoard : Date) (removed : Option Date) (d : Date) :
    Bool :=
  decide (placedOnBoard ≤ d) &&
    (match removed with | some r => decide (d < r) | none => true)

/-! ## Notified bodies (Arts. 18, 23, Annexes III and IV) -/

/-- Art. 18(2): notified bodies are monitored at least every two years: latest next date. -/
def nextMonitoring (last : Date) : Date := last.addMonths 24

/-- Annex III point 18: standard for conformity assessment bodies. -/
def certificationStandard : String := "EN ISO/IEC 17065:2012"

/-- Annex III point 19 as amended by Delegated Directive 2021/1206: standard for testing
    laboratories. -/
def laboratoryStandard : String := "EN ISO/IEC 17025:2017"

/-- Annex III points 2, 3, 15, 18, 19: selected requirements on conformity assessment bodies. -/
structure Body where
  /-- Annex III point 2: established under national law with legal personality. -/
  legalPersonality : Bool := true
  /-- Annex III point 3: third-party body independent of what it assesses. -/
  independent : Bool := true
  /-- Annex III point 15: liability insurance. -/
  insured : Bool := true
  /-- Annex III point 15: liability assumed by the State or the Member State directly
      responsible. -/
  stateLiability : Bool := false
  /-- Annex III point 18: standard met by the body. -/
  meetsStandard : String := "EN ISO/IEC 17065:2012"
  /-- Annex III point 19: standard met by its testing laboratories. -/
  labStandard : String := "EN ISO/IEC 17025:2017"
  deriving DecidableEq, Repr

/-- Annex III points 2, 3, 15, 18, 19: the selected requirements are met. -/
def Body.meetsAnnexIII (b : Body) : Bool :=
  b.legalPersonality && b.independent && (b.insured || b.stateLiability)
    && b.meetsStandard == certificationStandard && b.labStandard == laboratoryStandard

/-- Annex III point 19 counterexample: laboratories on the 2005 edition of EN ISO/IEC 17025 no
    longer qualify after Delegated Directive 2021/1206. -/
theorem old_lab_standard_fails :
    ({ labStandard := "EN ISO/IEC 17025:2005" } : Body).meetsAnnexIII = false := by decide

/-- Annex IV point 2.5: two weeks with an accreditation certificate, two months without. -/
def objectionPeriod (accredited : Bool) : Period := if accredited then .weeks 2 else .months 2

/-- Annex IV point 2.5: end (day number) of the objection window, under Regulation 1182/71. -/
def objectionWindowEnd (hol : List Date) (notified : Date) (accredited : Bool) : Nat :=
  periodEnd hol notified (objectionPeriod accredited)

/-- Annex IV points 2.5, 2.6: the body may act as a notified body on a date when no objection
    was raised within the window and the window has run. -/
def mayActAsNotifiedBody (hol : List Date) (notified : Date) (accredited objectionRaised : Bool)
    (d : Date) : Bool :=
  !objectionRaised && decide (objectionWindowEnd hol notified accredited < d.toDays)

/-- Annex IV point 2.5: an objection bars the body from acting. -/
theorem objection_bars (hol : List Date) (n d : Date) (a : Bool) :
    mayActAsNotifiedBody hol n a true d = false := by
  simp [mayActAsNotifiedBody]

/-- Annex IV point 2.5: once the body may act, it may act on any later date. -/
theorem mayAct_mono (hol : List Date) (n : Date) (a o : Bool) {d e : Date} (h : d ≤ e)
    (hd : mayActAsNotifiedBody hol n a o d = true) : mayActAsNotifiedBody hol n a o e = true := by
  have h' : d.toDays ≤ e.toDays := h
  simp only [mayActAsNotifiedBody, Bool.and_eq_true, decide_eq_true_eq] at hd ⊢
  exact ⟨hd.1, by omega⟩

/-- Art. 23(3): what a notified body does with a certificate after monitoring. -/
inductive CertificateAction where
  /-- The product still complies, or corrective measures worked. -/
  | keep
  /-- Art. 23(3): require corrective measures without delay (and suspend or withdraw if
      necessary). -/
  | requireCorrection
  /-- Art. 23(3): corrective measures not taken or ineffective. -/
  | restrictSuspendOrWithdraw
  deriving DecidableEq, Repr

/-- Art. 23(3): action given compliance and the effect of corrective measures, if known. -/
def art23Action (stillComplies : Bool) (correctionEffective : Option Bool) : CertificateAction :=
  if stillComplies then .keep
  else match correctionEffective with
    | none => .requireCorrection
    | some true => .keep
    | some false => .restrictSuspendOrWithdraw

/-- Art. 23(2): a notified body does not issue a certificate where the manufacturer has not met
    the obligations of Art. 12. -/
def mayIssueConformityCertificate (art12Met : Bool) : Bool := art12Met

/-! ## Market surveillance and safeguard (Arts. 25 to 29) -/

/-- Art. 25(3): checks of equipment on board are limited to examination that leaves it fully
    functional. -/
def checkAllowed (onBoard keepsFullyFunctional : Bool) : Bool :=
  !onBoard || keepsFullyFunctional

/-- Art. 26(5): the possible causes of non-compliance. -/
inductive Cause where
  /-- Art. 26(5)(a): failure to meet the Art. 4 requirements. -/
  | requirements
  /-- Art. 26(5)(b): testing standards not complied with during the procedure. -/
  | testingNotApplied
  /-- Art. 26(5)(c): shortcomings in the testing standards. -/
  | standardShortcomings
  deriving DecidableEq, Repr

/-- Arts. 26 and 28: the facts of a national risk case. -/
structure RiskCase where
  /-- Art. 26(1): sufficient reason to believe the equipment presents a risk. -/
  sufficientReason : Bool
  /-- Art. 26(1): the evaluation finds the equipment compliant. -/
  compliant : Bool
  /-- Art. 28(1): compliant equipment nevertheless presents a risk. -/
  riskDespiteCompliance : Bool := false
  /-- Art. 26(2): non-compliance not restricted to national territory or national ships. -/
  crossBorder : Bool := false
  /-- Art. 26(4): adequate corrective action taken within the prescribed period. -/
  correctedInTime : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 26 to 28: steps of the procedure. -/
inductive Step where
  /-- Art. 26(1): evaluation against all requirements. -/
  | evaluate
  /-- Art. 26(1), Art. 28(1): require corrective action, withdrawal or recall. -/
  | requireCorrection
  /-- Art. 26(1), third subparagraph: inform the notified body. -/
  | informNotifiedBody
  /-- Art. 26(2): share the evaluation with the Commission and the Member States. -/
  | shareEvaluation
  /-- Art. 26(4): provisional measures to prohibit, restrict, withdraw or recall. -/
  | provisionalMeasures
  /-- Art. 26(4), second subparagraph, Art. 28(3): inform of the measures. -/
  | notifyMeasures
  /-- Art. 28(4): Commission evaluation of the national measures. -/
  | commissionEvaluation
  deriving DecidableEq, Repr

/-- Arts. 26 and 28: the steps a market surveillance authority goes through. -/
def steps (c : RiskCase) : List Step :=
  if !c.sufficientReason then []
  else if c.compliant then
    if c.riskDespiteCompliance then
      [.evaluate, .requireCorrection, .notifyMeasures, .commissionEvaluation]
    else [.evaluate]
  else
    [.evaluate, .requireCorrection, .informNotifiedBody]
      ++ (if c.crossBorder then [.shareEvaluation] else [])
      ++ (if c.correctedInTime then [] else [.provisionalMeasures, .notifyMeasures])

/-- Art. 26(1): no procedure without sufficient reason to believe there is a risk. -/
theorem no_reason_no_steps (c : RiskCase) (h : c.sufficientReason = false) : steps c = [] := by
  simp [steps, h]

/-- Art. 26(4): provisional measures only against non-compliant equipment not corrected in
    time. -/
theorem provisional_only_if_uncorrected (c : RiskCase) (h : Step.provisionalMeasures ∈ steps c) :
    c.compliant = false ∧ c.correctedInTime = false := by
  unfold steps at h
  cases h1 : c.sufficientReason <;> cases h2 : c.compliant <;> cases h3 : c.correctedInTime
    <;> cases h4 : c.riskDespiteCompliance <;> cases h5 : c.crossBorder <;> simp_all

/-- Art. 26(7): end (day number) of the four-month objection period from receipt of the
    information, under Regulation 1182/71. -/
def objectionPeriodEnd (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 4)

/-- Art. 26(7): a provisional measure is deemed justified once the period has run without a
    timely objection by a Member State or the Commission. -/
def deemedJustified (hol : List Date) (receipt : Date) (objection : Option Date) (d : Date) :
    Bool :=
  decide (objectionPeriodEnd hol receipt < d.toDays) &&
    (match objection with
     | some o => decide (objectionPeriodEnd hol receipt < o.toDays)
     | none => true)

/-- Art. 26(7): a timely objection prevents the measure from being deemed justified. -/
theorem timely_objection_blocks (hol : List Date) (r o d : Date)
    (h : o.toDays ≤ objectionPeriodEnd hol r) : deemedJustified hol r (some o) d = false := by
  have : ¬ objectionPeriodEnd hol r < o.toDays := by omega
  simp [deemedJustified, this]

/-- Art. 26(7): the measure is never deemed justified before four calendar months have run. -/
theorem not_justified_early (hol : List Date) (r d : Date) (o : Option Date)
    (h : d.toDays ≤ (r.addMonths 4).toDays) : deemedJustified hol r o d = false := by
  have h1 := lastDay_le_periodEnd hol r (.months 4)
  simp only [Period.lastDay] at h1
  have : ¬ objectionPeriodEnd hol r < d.toDays := by
    unfold objectionPeriodEnd; omega
  simp [deemedJustified, this]

/-- Art. 27(1): the Union safeguard procedure starts on a timely objection or when the
    Commission considers the measure contrary to Union law. -/
def unionProcedure (timelyObjection commissionDoubts : Bool) : Bool :=
  timelyObjection || commissionDoubts

/-- Art. 27(4), (5): consequence of the Commission decision. -/
inductive SafeguardConsequence where
  /-- Art. 27(4): all Member States withdraw the equipment, and recall it where necessary. -/
  | withdrawEverywhere
  /-- Art. 27(5): the Member State withdraws its measure. -/
  | measureWithdrawn
  deriving DecidableEq, Repr

/-- Art. 27(4), (5): consequence of the decision on justification. -/
def consequence (justified : Bool) : SafeguardConsequence :=
  if justified then .withdrawEverywhere else .measureWithdrawn

/-- Art. 27(6): implementing acts confirming, modifying or revoking the national measure, and
    interim requirements by delegated act, are available only for shortcomings in testing
    standards. -/
def standardRemedyAvailable (c : Cause) : Bool := c == .standardShortcomings

/-- Art. 27(7): a shortcoming in a European testing standard is referred to the European
    standardisation body and the committee of Art. 5 of Directive 98/34/EC. -/
def referToStandardisation (c : Cause) (europeanStandard : Bool) : Bool :=
  c == .standardShortcomings && europeanStandard

/-- Art. 29(1): the formal non-compliances. -/
inductive FormalFinding where
  /-- Art. 29(1)(a): wheel mark affixed in violation of Art. 9 or 10. -/
  | markUnlawful
  /-- Art. 29(1)(b): wheel mark not affixed. -/
  | markMissing
  /-- Art. 29(1)(c): declaration of conformity not drawn up. -/
  | declarationMissing
  /-- Art. 29(1)(d): declaration of conformity not drawn up correctly. -/
  | declarationIncorrect
  /-- Art. 29(1)(e): technical documentation unavailable or incomplete. -/
  | documentationIncomplete
  /-- Art. 29(1)(f): declaration of conformity not sent to the ship. -/
  | declarationNotOnShip
  deriving DecidableEq, Repr

/-- Art. 29(1): the documentary facts of an item. -/
structure FormalFacts where
  /-- Art. 29(1)(a), (b): the wheel mark affixing, if any. -/
  mark : Option WheelMarkAffixing := some {}
  /-- Art. 29(1)(c): declaration drawn up. -/
  declaration : Bool := true
  /-- Art. 29(1)(d): declaration correct. -/
  declarationCorrect : Bool := true
  /-- Art. 29(1)(e): technical documentation available and complete. -/
  documentation : Bool := true
  /-- Art. 29(1)(f): declaration sent to the ship. -/
  sentToShip : Bool := true
  deriving DecidableEq, Repr

/-- Art. 29(1): the findings a Member State makes. -/
def findings (f : FormalFacts) : List FormalFinding :=
  (match f.mark with
   | none => [.markMissing]
   | some w => if w.lawful then [] else [.markUnlawful])
  ++ (if f.declaration then (if f.declarationCorrect then [] else [.declarationIncorrect])
      else [.declarationMissing])
  ++ (if f.documentation then [] else [.documentationIncomplete])
  ++ (if f.sentToShip then [] else [.declarationNotOnShip])

/-- Art. 29: the Member State's response. -/
inductive FormalResponse where
  /-- No finding. -/
  | none
  /-- Art. 29(1): require the operator to end the non-compliance. -/
  | requireEnd
  /-- Art. 29(2): restrict or prohibit, recall or withdraw. -/
  | restrictOrProhibit
  deriving DecidableEq, Repr

/-- Art. 29(1), (2): response given the findings and whether the non-compliance persists. -/
def formalResponse (f : FormalFacts) (persists : Bool) : FormalResponse :=
  if (findings f).isEmpty then .none
  else if persists then .restrictOrProhibit else .requireEnd

/-- Art. 29(1)(b): equipment without a wheel mark always triggers Art. 29. -/
theorem missing_mark_triggers (f : FormalFacts) (p : Bool) (h : f.mark = none) :
    formalResponse f p ≠ .none := by
  unfold formalResponse findings
  rw [h]
  cases p <;> simp

/-! ## Exemptions (Arts. 30 to 32) -/

/-- Art. 30(1) to (4): the facts of a technical innovation exemption. -/
structure InnovationExemption where
  /-- Art. 30(1): exceptional circumstances of technical innovation. -/
  innovation : Bool := true
  /-- Art. 30(1): objectives established by trial or otherwise to the administration's
      satisfaction. -/
  objectivesMet : Bool := true
  /-- Art. 30(2): non-discriminatory trial procedures. -/
  nonDiscriminatory : Bool := true
  /-- Art. 30(3): certificate carried at all times with the equipment. -/
  certificate : Bool := true
  deriving DecidableEq, Repr

/-- Art. 30(1) to (3): the flag State may permit the equipment on board. -/
def InnovationExemption.permitted (x : InnovationExemption) : Bool :=
  x.innovation && x.objectivesMet && x.nonDiscriminatory && x.certificate

/-- Art. 30(5): the Commission may require withdrawal of the permission within 12 months of
    receipt of the communication; last day (day number) of that window, under Regulation
    1182/71. -/
def innovationReviewEnd (hol : List Date) (communicated : Date) : Nat :=
  periodEnd hol communicated (.months 12)

/-- Art. 30(5): the Commission may require withdrawal on a date, if the conditions of
    Art. 30(1) are not met. -/
def mayRequireWithdrawal (hol : List Date) (communicated d : Date) (conditionsMet : Bool) :
    Bool :=
  !conditionsMet && decide (d.toDays ≤ innovationReviewEnd hol communicated)

/-- Art. 31(a) to (c): the cumulative conditions of a testing exemption. -/
structure TestingExemption where
  /-- Art. 31(a): certificate carried, with permission and restrictions. -/
  certificate : Bool := true
  /-- Art. 31(b): permission limited to the period needed to complete testing. -/
  limitedPeriod : Bool := true
  /-- Art. 31(c): compliant equipment stays on board in working order and is not replaced. -/
  compliantEquipmentRetained : Bool := true
  deriving DecidableEq, Repr

/-- Art. 31: the testing exemption is available only if all three conditions are met. -/
def TestingExemption.permitted (x : TestingExemption) : Bool :=
  x.certificate && x.limitedPeriod && x.compliantEquipmentRetained

/-- Art. 31(c) counterexample: testing equipment may not replace compliant equipment. -/
theorem testing_cannot_replace :
    ({ compliantEquipmentRetained := false } : TestingExemption).permitted = false := rfl

/-- Art. 32(1) to (3): replacement in a port outside the Union. -/
structure PortReplacement where
  /-- Art. 32(1): exceptional circumstances duly justified to the flag administration. -/
  justified : Bool := true
  /-- Art. 32(1): the port is outside the Union. -/
  portOutsideUnion : Bool := true
  /-- Art. 32(1): wheel-marked equipment not practicable in reasonable time, delay and cost. -/
  wheelMarkedImpracticable : Bool := true
  /-- Art. 32(2): documentation from an IMO Member party to the conventions. -/
  imoDocumentation : Bool := true
  /-- Art. 32(3): flag administration informed at once. -/
  flagInformed : Bool := true
  deriving DecidableEq, Repr

/-- Art. 32(1) to (3): other equipment may be placed on board. -/
def PortReplacement.permitted (x : PortReplacement) : Bool :=
  x.justified && x.portOutsideUnion && x.wheelMarkedImpracticable && x.imoDocumentation
    && x.flagInformed

/-- Art. 32(1) counterexample: the port exception does not apply in a Union port. -/
theorem union_port_no_exception :
    ({ portOutsideUnion := false } : PortReplacement).permitted = false := rfl

/-- Art. 32(7)(a) to (d): the four statements of an interim certificate of approval. -/
structure InterimCertificate where
  /-- Art. 32(7)(a): the wheel-marked equipment to be replaced. -/
  replacedEquipment : Bool := true
  /-- Art. 32(7)(b): the circumstances, in particular the unavailability. -/
  circumstances : Bool := true
  /-- Art. 32(7)(c): the requirements against which the equipment was approved. -/
  requirements : Bool := true
  /-- Art. 32(7)(d): the testing standards applied, if any. -/
  testingStandards : Bool := true
  deriving DecidableEq, Repr

/-- Art. 32(5) to (7): authorisation of other equipment where wheel-marked equipment is
    unavailable on the market. -/
def unavailabilityPermitted (unavailabilityDemonstrated compliesAsMuchAsPossible : Bool)
    (c : InterimCertificate) : Bool :=
  unavailabilityDemonstrated && compliesAsMuchAsPossible && c.replacedEquipment
    && c.circumstances && c.requirements && c.testingStandards

/-- Arts. 9, 30, 31, 32: the legal route by which an item is placed on board an EU ship. -/
inductive Route where
  /-- Art. 9: wheel-marked equipment. -/
  | wheelMark (w : WheelMarkAffixing)
  /-- Art. 30: technical innovation. -/
  | innovation (x : InnovationExemption)
  /-- Art. 31: testing or evaluation. -/
  | testing (x : TestingExemption)
  /-- Art. 32(1) to (4): port outside the Union. -/
  | port (x : PortReplacement)
  /-- Art. 32(5) to (8): unavailability on the market. -/
  | unavailable (demonstrated asMuchAsPossible : Bool) (c : InterimCertificate)

/-- Arts. 9, 30, 31, 32: the route is lawful. -/
def Route.lawful : Route → Bool
  | .wheelMark w => w.lawful
  | .innovation x => x.permitted
  | .testing x => x.permitted
  | .port x => x.permitted
  | .unavailable d a c => unavailabilityPermitted d a c

/-! ## Delegation and committee (Arts. 37, 38) -/

/-- Art. 37(2), (3), (5): the Articles conferring delegated powers. -/
def delegatingArticles : List Nat := [8, 11, 27, 36]

/-- Art. 37(2): start of the delegation, 17 September 2014. -/
def delegationStart : Date := ⟨2014, 9, 17⟩

/-- Art. 37(2): the delegation starts on the date of entry into force (Art. 41). -/
theorem delegation_from_inForce : delegationStart = inForce := by decide

/-- Art. 37(2): end of the k-th five-year period (k = 0 is the first), tacitly extended. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 37(2): the Commission report is due nine months before the end of a period. -/
def reportDue (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 37(2): opposition to extension no later than three months before the end. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 37(2): first period: report by 17 December 2018, opposition by 17 June 2019, end on
    17 September 2019. -/
theorem first_period :
    reportDue 0 = ⟨2018, 12, 17⟩ ∧ oppositionDeadline 0 = ⟨2019, 6, 17⟩ ∧
      delegationPeriodEnd 0 = ⟨2019, 9, 17⟩ := by decide

/-- Art. 37(5): end (day number) of the objection period to a delegated act, two months from
    notification, four if extended, under Regulation 1182/71. -/
def delegatedObjectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  periodEnd hol notified (.months (if extended then 4 else 2))

/-- Art. 38(2): opinion of the committee under Art. 5 of Regulation 182/2011. -/
inductive Opinion where
  /-- Positive opinion. -/
  | positive
  /-- Negative opinion. -/
  | negative
  /-- No opinion delivered. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 38(2): the Commission may adopt the draft implementing act only on a positive
    opinion; with no opinion it shall not adopt it. -/
def mayAdopt : Opinion → Bool
  | .positive => true
  | _ => false

/-- Art. 38(2): no opinion, no adoption. -/
theorem no_opinion_no_adoption : mayAdopt .none = false := rfl

/-- Art. 42 of 32014L0090: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art42Addressees : List String := ["Member States"]

end EuLaw.Transport.MarineEquipment

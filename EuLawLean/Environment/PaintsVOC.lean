import EuLawLean.Time.Calendar

/-!
# VOC limits for paints, varnishes and vehicle refinishing products

Directive 2004/42/EC, English OJ L 143, 30 April 2004. CELLAR consolidation
02004L0042-20210716, checked on 12 December 2026:
<https://eur-lex.europa.eu/eli/dir/2004/42/2021-07-16/eng>.
Regulation 1137/2008, Directive 2008/112/EC, Directive 2010/79/EU, and Regulations
2019/1020 and 2019/1243 are incorporated. The last two changed the supervision and
delegation provisions, not the Annex II limit values. Arts. 6 and 7 are deleted.
The Annex III method versions before and after Directive 2010/79/EU are distinguished:
<https://eur-lex.europa.eu/eli/dir/2010/79/oj/eng>.

This is an assessment of an identified ready-to-use formulation for the EU market, not
an emissions permit for an installation. The tested mixture includes any solvent or
solvent-containing components needed for proper application. Dates are valid civil dates. Technical subcategory,
historical designation, measurement and national licence facts are supplied. Laboratory
protocols, health and safety law, market surveillance and domestic penalties are outside scope.
-/

namespace EuLaw.Environment.PaintsVOC

open EuLaw.Time

/-- Art. 15. The Directive entered into force on the date of publication. -/
def entryIntoForce : Date := ⟨2004, 4, 30⟩

/-- Art. 14(1). Latest transposition date. Notification and the correlation table in
    Art. 14(1)-(2) are separate obligations. -/
def transpositionDeadline : Date := ⟨2005, 10, 30⟩

/-- Art. 5. The Member State must designate the responsible competent authority and inform
    the Commission by 30 April 2005. Notification cannot precede designation. -/
def authorityNotifiedInTime (designated notified : Date) : Bool :=
  decide (designated ≤ notified) && decide (notified ≤ Date.mk 2005 4 30)

/-- Art. 14(1)-(2). The State determines the method of reference to the Directive.
    Notification must be immediate; no uniform number of days is specified. The national
    provisions and a correspondence table must be communicated. -/
structure Transposition where
  effective : Date
  commissionImmediatelyInformed : Bool
  referenceInProvisionsOrAtOfficialPublication : Bool
  nationalTextsCommunicated : Bool
  correspondenceTableCommunicated : Bool

/-- Art. 14. Check timely transposition and the accompanying reference and communications. -/
def Transposition.satisfies (t : Transposition) : Bool :=
  decide (t.effective ≤ transpositionDeadline) && t.commissionImmediatelyInformed &&
    t.referenceInProvisionsOrAtOfficialPublication && t.nationalTextsCommunicated && t.correspondenceTableCommunicated

/-- Art. 3(1), Annex II A. Phase II applies only to architectural paints and varnishes. -/
inductive Phase where
  | one | two
  deriving DecidableEq, Repr

/-- Art. 3(1), Annex II A-B. The limits apply from the first day of the relevant year. -/
def Phase.start : Phase → Date
  | .one => ⟨2007, 1, 1⟩
  | .two => ⟨2010, 1, 1⟩

/-- Art. 2(10)-(11). The distinction depends on the medium used for viscosity adjustment. -/
inductive Base where
  | waterBorne | solventBorne
  deriving DecidableEq, Repr

/-- Art. 1(3), Annex I.1.1(a)-(l), in statutory order. Opaque woodstains described by
    EN 927-1 belong with trim varnishes/woodstains. The trim/cladding definition includes
    plastics even though the short Annex II(d) caption mentions only wood and metal. -/
inductive Paint where
  | matt | glossy | exteriorMineral | trimCladding | trimVarnishWoodstain | minimalBuildWoodstain
  | primer | bindingPrimer | onePackPerformance | twoPackPerformance | multicoloured | decorativeEffect
  deriving DecidableEq, Repr

/-- Art. 1(3), Annex I.1.1(a)-(b). Measured gloss at 60 degrees in thousandths of a gloss unit.
    At exactly 25 use the inclusive matt definition in Annex I, which assigns the categories;
    Annex II's abbreviated matt row caption instead shows a strict inequality. -/
def interiorWall (glossThousandths : Nat) : Paint :=
  if glossThousandths ≤ 25000 then .matt else .glossy

/-- Art. 1(3), Annex I.1.1(e)-(f). For a trim woodstain satisfying (e), displace the ordinary
    category with the more specific (f) only when the EN 927-1:1996 mean thickness, tested
    under ISO 2808:1997 method 5A, is below 5 micrometres. Input in nanometres. -/
def trimWoodstain (qualifyingThicknessNm : Option Nat) : Paint :=
  if qualifyingThicknessNm.any (fun n => n < 5000) then .minimalBuildWoodstain else .trimVarnishWoodstain

/-- Art. 3(1), Annex II A. Each row gives the two phases for water-borne paints, followed by
    the two phases for solvent-borne paints. All limits are g/l of ready-to-use product. -/
structure PaintLimits where
  waterOne : Nat
  waterTwo : Nat
  solventOne : Nat
  solventTwo : Nat
  deriving DecidableEq, Repr

/-- Art. 3(1), Annex II A(a)-(l). All 48 values; the solvent-borne exceptions include
    minimal-build woodstains and binding primers, whose limits remain unchanged in 2010. -/
def Paint.limits : Paint → PaintLimits
  | .matt               => ⟨75, 30, 400, 30⟩
  | .glossy             => ⟨150, 100, 400, 100⟩
  | .exteriorMineral    => ⟨75, 40, 450, 430⟩
  | .trimCladding       => ⟨150, 130, 400, 300⟩
  | .trimVarnishWoodstain => ⟨150, 130, 500, 400⟩
  | .minimalBuildWoodstain => ⟨150, 130, 700, 700⟩
  | .primer             => ⟨50, 30, 450, 350⟩
  | .bindingPrimer      => ⟨50, 30, 750, 750⟩
  | .onePackPerformance => ⟨140, 140, 600, 500⟩
  | .twoPackPerformance => ⟨140, 140, 550, 500⟩
  | .multicoloured      => ⟨150, 100, 400, 100⟩
  | .decorativeEffect   => ⟨300, 200, 500, 200⟩

/-- Art. 3(1), Annex II A. Select the value applicable to this classification and date. -/
def Paint.limit (p : Paint) : Base → Phase → Nat
  | .waterBorne, .one => p.limits.waterOne
  | .waterBorne, .two => p.limits.waterTwo
  | .solventBorne, .one => p.limits.solventOne
  | .solventBorne, .two => p.limits.solventTwo

/-- Art. 1(3), Annex I.2.1 and Annex II B. Both kinds of primer in the 540 g/l row are
    grouped. Base coats and clear coats are included in topcoats subject to the separate
    special-finish classification. Vehicle refinishing aerosol finishes are special finishes. -/
inductive Refinish where
  | preparatory | precleaner | bodyfiller | surfacerOrGeneralPrimer | washPrimer | topcoat | specialFinish
  deriving DecidableEq, Repr

/-- Art. 1(3), Annex I.2.1(c)(iii). The 0.5% by weight test is for the direct-to-bare-metal
    route only. Weldable primers and mordant solutions for galvanised or zinc surfaces are
    alternative routes. Acid content is expressed in basis points of total weight. -/
def isWashPrimer (acidBp : Nat) (directBareMetalForCorrosionAndAdhesion weldable qualifyingMordant : Bool) : Bool :=
  (directBareMetalForCorrosionAndAdhesion && 50 ≤ acidBp) || weldable || qualifyingMordant

/-- Art. 3(1), Annex II B. No second phase for vehicle products. -/
def Refinish.limit : Refinish → Nat
  | .preparatory => 850
  | .precleaner => 200
  | .bodyfiller => 250
  | .surfacerOrGeneralPrimer => 540
  | .washPrimer => 780
  | .topcoat => 420
  | .specialFinish => 840

/-- Art. 1(3), Annex I. Use is the intended coating of buildings, fittings or associated
    structures, or of road vehicles/parts for repair, conservation or decoration outside
    the manufacturing installation. A paint aerosol is excluded only on the building route. -/
inductive Product where
  | building (category : Paint) (base : Base) (architecturalUse aerosol : Bool)
  | vehicle (category : Refinish) (roadVehicleRefinishing outsideManufacturing : Bool)
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1), Annex II A/B. The classified row for a covered product. -/
inductive Row where
  | paint (category : Paint) (base : Base)
  | vehicle (category : Refinish)
  deriving DecidableEq, Repr

/-- Art. 1(3), Annex I. Scope is determined before testing a sample against a table row. -/
def Product.row : Product → Option Row
  | .building p b true false => some (.paint p b)
  | .vehicle r true true => some (.vehicle r)
  | _ => none

/-- Art. 3(1), Annex II A/B. A vehicle remains on phase I after 2010. -/
def Row.phase (r : Row) (date : Date) : Option Phase :=
  if date < Phase.one.start then none else
    match r with
    | .paint .. => some (if date < Phase.two.start then .one else .two)
    | .vehicle _ => some .one

/-- Art. 3(1), Annex II A/B. Maximum in g/l; vehicle limits are phase-invariant. -/
def Row.limit (r : Row) (phase : Phase) : Nat :=
  match r with
  | .paint p b => p.limit b phase
  | .vehicle v => v.limit

/-- Art. 2(4)-(6). For a qualifying organic compound (carbon oxides and inorganic
    carbonates/bicarbonates excluded), compare its initial boiling point in millidegrees
    Celsius measured at 101.3 kPa. Negative boiling points are valid. -/
def isVOC (qualifyingOrganicCompound : Bool) (initialBoilingMilliC : Int) : Bool :=
  qualifyingOrganicCompound && initialBoilingMilliC ≤ 250000

/-- Art. 2(6), Art. 3(1), Annex II A/B. Measured totals for the formulation ready for use
    including required diluents. The excluded VOC mass must chemically react during drying
    and become part of the coating. Masses are mg; volumes are ml, so mg/ml equals g/l.
    A suitably scaled sample represents fractional concentrations without rounding. -/
structure Sample where
  totalMassMg : Nat
  grossVOCMg : Nat
  incorporatedDuringDryingMg : Nat
  volumeMl : Nat
  waterMl : Nat
  reactiveDiluentsPresent : Bool
  deriving Repr

/-- Art. 2(6). Count only VOC mass which is not excluded by chemical incorporation. -/
def Sample.countedMg (s : Sample) : Nat := s.grossVOCMg - s.incorporatedDuringDryingMg

/-- Art. 3(1), Annex II B footnote. Discount water for vehicle categories (b)-(e);
    retain water in both preparatory/cleaning products and in the architectural table. -/
def Sample.referenceMl (s : Sample) : Row → Nat
  | .paint .. | .vehicle .preparatory | .vehicle .precleaner => s.volumeMl
  | .vehicle _ => s.volumeMl - s.waterMl

/-- Art. 2(6), Art. 3(1), Annex II. Guard subtraction and division against inconsistent
    measurements and against zero volume after discounting water. -/
def Sample.usable (s : Sample) (r : Row) : Bool :=
  0 < s.totalMassMg && s.grossVOCMg ≤ s.totalMassMg && s.incorporatedDuringDryingMg ≤ s.grossVOCMg &&
    s.waterMl ≤ s.volumeMl && 0 < s.referenceMl r

/-- Art. 3(1). Cross-multiplication preserves exact equality and fractional exceedances. -/
def Sample.within (s : Sample) (r : Row) (phase : Phase) : Bool :=
  s.usable r && s.countedMg ≤ r.limit phase * s.referenceMl r

/-- Art. 3(1), Annex III and Directive 2010/79/EU Arts. 1-3. Distinct editions matter. -/
inductive Method where
  | iso11890Part2_2002 | iso11890Part2_2006 | iso11890Part1_2007 | astmD2369_2003 | other
  deriving DecidableEq, Repr

/-- Art. 3(1), Annex III. Revised text entered into force 10 Dec 2010, with transposition
    due by 10 June 2012. For a domestic assessment inside that interval, supply whether the
    revised Annex applies there on that date. Timely transposition is assumed thereafter. -/
def revisedMethods (date : Date) (nationalRevisionInEffect : Bool) : Bool :=
  decide ((Date.mk 2012 6 10) ≤ date) ||
    (decide ((Date.mk 2010 12 10) ≤ date) && nationalRevisionInEffect)

/-- Art. 3(1), Annex III. Threshold is by mass of the formulation, independent of the
    water-discounted g/l comparison. With reactive diluents use the specified ASTM edition. -/
def Sample.methodAllowed (s : Sample) (revised : Bool) (m : Method) : Bool :=
  if s.reactiveDiluentsPresent then m == .astmD2369_2003
  else if revised then m == .iso11890Part2_2006 ||
    (m == .iso11890Part1_2007 && 15 * s.totalMassMg ≤ 100 * s.countedMg)
  else m == .iso11890Part2_2002

/-- Art. 4(a). The label indicates the subcategory, not a purported numerical limit alone.
    Annex II B(a) and (c) each contain two different limits under the same subcategory. -/
inductive Subcategory where
  | paint (p : Paint)
  | vehiclePreparation | vehicleBodyfiller | vehiclePrimer | vehicleTopcoat | vehicleSpecial
  deriving DecidableEq, Repr

/-- Art. 4(a), Annex II. Determine the label subcategory from the classified product. -/
def Row.subcategory : Row → Subcategory
  | .paint p _ => .paint p
  | .vehicle .preparatory | .vehicle .precleaner => .vehiclePreparation
  | .vehicle .bodyfiller => .vehicleBodyfiller
  | .vehicle .surfacerOrGeneralPrimer | .vehicle .washPrimer => .vehiclePrimer
  | .vehicle .topcoat => .vehicleTopcoat
  | .vehicle .specialFinish => .vehicleSpecial

/-- Art. 4(a)-(b). Numerical label entries denote g/l. The maximum can have up to three
    decimal places here, encoded as thousandths of g/l for exact comparisons. Read the limit
    for the relevant phase if both are printed; a single unqualified figure can serve both. -/
structure Label where
  subcategory : Subcategory
  limitGL : Phase → Option Nat
  maximumMilliGL : Nat

/-- Art. 4. The maximum printed on the label is the independently established ready-to-use
    product maximum, which need not equal a single batch result. The sample must fit it. -/
def Label.matches (l : Label) (r : Row) (p : Phase) (s : Sample) (productMaximumMilliGL : Nat) : Bool :=
  l.subcategory == r.subcategory && l.limitGL p == some (r.limit p) && l.maximumMilliGL == productMaximumMilliGL &&
    1000 * s.countedMg ≤ l.maximumMilliGL * s.referenceMl r

/-- Art. 2(12). A gift or other free supply to a third party counts, as does import into the
    EU customs territory even without subsequent sale. A sale can also involve importation. -/
structure Transaction where
  sale : Bool
  otherAvailabilityToThirdParty : Bool
  customsImport : Bool

/-- Art. 2(12). Purely internal storage is not a placement on the market. -/
def Transaction.isPlacement (t : Transaction) : Bool := t.sale || t.otherAvailabilityToThirdParty || t.customsImport

/-- Art. 3(2). The exclusive end use must be a covered activity at a registered or authorised
    installation. From 7 Jan 2014 read 1999/13/EC through 2010/75/EU Art. 81 and Annex X,
    including Chapter V's activity/consumption thresholds. Art. 13 of the Paints Directive
    removed ordinary repair-shop refinishing from the 1999 rule; a workshop alone does not
    qualify. National emission controls under Art. 13(2) are separate.
    <https://eur-lex.europa.eu/eli/dir/2010/75/2024-08-04/eng>. -/
structure InstallationUse where
  exclusiveUse : Bool
  activityCoveredAtDate : Bool
  registeredOrAuthorised : Bool

/-- Art. 3(2). This exemption is mandatory for Member States when the product is sold
    with the specified destination. A qualifying installation alone is insufficient. -/
def InstallationUse.exempts (i : InstallationUse) (t : Transaction) : Bool :=
  t.sale && i.exclusiveUse && i.activityCoveredAtDate && i.registeredOrAuthorised

/-- Art. 3(3). Only a building or vintage vehicle designated by the competent authority
    as of particular historical and cultural value qualifies for the heritage licence. -/
inductive ObjectOfWork where
  | designatedBuilding | designatedVintageVehicle | other
  deriving DecidableEq, Repr

/-- Art. 3(3). Record the individual licence actually granted to cover this sale and
    purchase, its strict quantity restriction and the remaining unused volume, in ml. -/
structure HeritageLicence where
  validForThisSaleAndPurchase : Bool
  object : ObjectOfWork
  restorationOrMaintenance : Bool
  strictlyLimited : Bool
  remainingMl : Nat

/-- Art. 3(3). Eligibility to apply is insufficient: this transaction must fit the
    granted licence. At Directive level Art. 3(3) expressly disapplies only the limit
    values. We retain the separate Art. 4 labelling requirement. National licensing
    texts and the terms of a specific administrative decision must be assessed separately. -/
def HeritageLicence.covers (l : HeritageLicence) (t : Transaction) (quantityMl : Nat) : Bool :=
  t.sale && l.validForThisSaleAndPurchase && l.object != .other && l.restorationOrMaintenance &&
    l.strictlyLimited && 0 < quantityMl && quantityMl ≤ l.remainingMl

/-- Art. 3(4). The producer must establish production strictly before the applicable
    phase. Each twelve-month marketing window is the calendar year starting 1 January;
    production exactly on that day does not qualify. -/
def stockWindow (p : Phase) (provedProduction : Option Date) (placed : Date) : Bool :=
  provedProduction.any (fun d => d < p.start) && p.start ≤ placed && placed < p.start.addMonths 12

/-- Arts. 3 and 4. Evidence for one placement, including the actual finished formulation,
    its contemporaneous analytical determination and its independently established product
    maximum for the label. A result concerns the tested ready-to-use formulation. -/
structure File where
  product : Product
  date : Date
  transaction : Transaction
  sample : Sample
  method : Method
  nationalRevisionInEffect : Bool
  label : Option Label
  productMaximumMilliGL : Nat
  provedProduction : Option Date
  installation : Option InstallationUse
  heritage : Option HeritageLicence
  quantityMl : Nat

/-- Arts. 3 and 4. The ordinary route requires a correct label, an authorised determination
    and an actual result at or below the limit for the ready-to-use formulation. -/
def File.ordinary (f : File) (r : Row) (phase : Phase) : Bool :=
  f.sample.within r phase &&
    f.sample.methodAllowed (revisedMethods f.date f.nationalRevisionInEffect) f.method &&
    f.label.any (fun l => l.matches r phase f.sample f.productMaximumMilliGL)

/-- Art. 3(4). The 2010 sell-through allows failure of new requirements; it does not
    revive stock already barred under phase I. An old phase-I label remains acceptable on
    such stock. This reading retains the past requirements whose transition had already
    ended. Commission Decision 2010/693/EU, Annex Table B.2, separately checks both phases
    in 2010. Vehicle refinishing had no new limit date in 2010.
    <https://eur-lex.europa.eu/eli/dec/2010/693/oj/eng>. -/
def File.sellThrough (f : File) (r : Row) (p : Phase) : Bool :=
  stockWindow p f.provedProduction f.date && (p == .one || f.ordinary r .one)

/-- Arts. 1 to 4. A missing or unsuitable analytical determination does not establish an
    exceedance. Heritage authorisation concerns this individual transaction only. -/
inductive Result where
  | outsideProductScope | noPlacement | beforeFirstPhase | industrialExemption
  | ordinaryCompliance | sellThrough | heritageSale | insufficientMeasurement | defectiveLabel | overLimit
  deriving DecidableEq, Repr

/-- Arts. 2(12), 3 and 4. Decide the market-access requirements of this Directive alone.
    Outside the mandatory industrial exemption and historical stock transition, a heritage
    licence can relax only the VOC ceiling. Other consumer/worker protection measures survive
    under Art. 1(4); Art. 8 protects compliant products only on grounds dealt with here. -/
def File.assess (f : File) : Result := Id.run do
  let some r := f.product.row | return .outsideProductScope
  if !f.transaction.isPlacement then return .noPlacement
  let some p := r.phase f.date | return .beforeFirstPhase
  if f.installation.any (fun i => i.exempts f.transaction) then return .industrialExemption
  if f.ordinary r p then return .ordinaryCompliance
  if f.sellThrough r p then return .sellThrough
  if !f.sample.usable r || !f.sample.methodAllowed (revisedMethods f.date f.nationalRevisionInEffect) f.method then
    return .insufficientMeasurement
  if !f.label.any (fun l => l.matches r p f.sample f.productMaximumMilliGL) then return .defectiveLabel
  if f.heritage.any (fun l => l.covers f.transaction f.quantityMl) then return .heritageSale
  return .overLimit

/-- Art. 8 read with Art. 1(4) and Art. 13(2). This rule applies to the grounds for a
    proposed restriction. Consumer and worker protection, occupational safety and national
    control of emissions from the refinishing activity are separate questions. -/
inductive RestrictionGround where
  | harmonisedProductRequirement | consumerOrWorkerProtection | emissionsFromRefinishing | other
  deriving DecidableEq, Repr

/-- Art. 8. An in-scope ready-to-use product satisfying the Directive enjoys free
    circulation on harmonised grounds. Qualifying use or authorisation under a derogation,
    where relied on, must be established for the transaction in the destination State. -/
def restrictionPrecluded (p : Product) (compliesForThisPlacement : Bool) (g : RestrictionGround) : Bool :=
  p.row.isSome && compliesForThisPlacement && g == .harmonisedProductRequirement

/-- Art. 3(1), Annex II A. No architectural limit increases in phase II. -/
theorem later_limit_never_higher (p : Paint) (b : Base) : p.limit b .two ≤ p.limit b .one := by
  cases p <;> cases b <;> decide

/-- Art. 3(1), Annex II A. An architectural sample passing phase II also satisfies the
    earlier numerical requirement, for any allowed water content and ready-to-use volume. -/
theorem later_content_passes_earlier (s : Sample) (p : Paint) (b : Base)
    (h : s.within (.paint p b) .two = true) : s.within (.paint p b) .one = true := by
  simp only [Sample.within, Bool.and_eq_true, Row.limit] at h ⊢
  exact ⟨h.1, decide_eq_true (Nat.le_trans (of_decide_eq_true h.2)
    (Nat.mul_le_mul_right _ (later_limit_never_higher p b)))⟩

/-- Art. 3(1), Annex II B footnote. An accepted vehicle sample also fits the same
    numerical ceiling per litre of total volume. The reverse can fail for (b)-(e). -/
theorem vehicle_within_total_volume (s : Sample) (v : Refinish)
    (h : s.within (.vehicle v) .one = true) : s.countedMg ≤ v.limit * s.volumeMl := by
  have within := of_decide_eq_true (Bool.and_eq_true_iff.mp h).2
  have vol : s.referenceMl (.vehicle v) ≤ s.volumeMl := by
    cases v <;> simp [Sample.referenceMl, Nat.sub_le]
  exact Nat.le_trans within (Nat.mul_le_mul_left _ vol)

/-- Art. 3(3). A heritage sale never exceeds the remaining amount of its individual licence. -/
theorem heritage_respects_quantity (l : HeritageLicence) (t : Transaction) (q : Nat)
    (h : l.covers t q = true) : q ≤ l.remainingMl := by
  simp only [HeritageLicence.covers, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 3(1), Annex III. With reactive diluents, changing the date or mass share cannot
    substitute either ISO edition for the named ASTM method. -/
theorem reactive_requires_astm (s : Sample) (h : s.reactiveDiluentsPresent = true)
    (revised : Bool) (m : Method) : s.methodAllowed revised m = true ↔ m = .astmD2369_2003 := by
  simp [Sample.methodAllowed, h]

/-- Art. 16 of 32004L0042: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art16Addressees : List String := ["Member States"]

end EuLaw.Environment.PaintsVOC

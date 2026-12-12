import EuLawLean.Transport.VehicleEmissions

/-!
# Vehicle air-conditioning emissions (Directive 2006/40/EC)

Source: [OJ L 161, 14 June 2006, pp. 12-18](https://eur-lex.europa.eu/eli/dir/2006/40/oj/eng),
CELEX 32006L0040, original text in force. The model decides the ordinary MAC emissions rules
for new types, new vehicles, retrofits and fills. Compare the Commission's
[implementation timetable](https://single-market-economy.ec.europa.eu/sectors/automotive-industry/environmental-protection/mobile-air-conditioning-systems-macs_en).
Special type-approval derogations, technical safety and national enforcement are outside scope.
Regulation [2018/858, Annex II, Part I, G14](https://eur-lex.europa.eu/eli/reg/2018/858/2026-08-02/eng)
retains this Directive in the present approval framework. Regulation [2024/573](https://eur-lex.europa.eu/eli/reg/2024/573/oj/eng),
in particular Arts. 4(7), 8 and 10, imposes separate technician and recovery requirements.
Its GWP table does not replace the assessment specified by Art. 3(8) here.

Measurements, vehicle type approval, installation history, abnormal loss and necessary repair are
findings supplied by the caller. A negative prohibition result concerns this Directive only.
-/

namespace EuLaw.Transport.MobileAirConditioning

open EuLaw.Time
open EuLaw.InternalMarket.VehicleTypeApproval (Category)

/-- Art. 2 and Annex I, point 5.3.1.4 of Directive 70/220/EEC as amended by 98/69/EC:
    passenger cars and class I light goods vehicles. Reference mass is in kg. -/
def inScope (category : Category) (referenceMassKg : Nat) : Bool :=
  category == .M1 || (category == .N1 && VehicleEmissions.n1Class referenceMassKg == .N1I)

/-- Art. 3(5)-(7): the stated chemical families. HFC and PFC inputs have the elemental
    composition and Kyoto Annex A identity specified there. -/
inductive GasFamily where
  | hfc (carbonAtoms : Nat)
  | pfc (carbonAtoms : Nat)
  | sulphurHexafluoride
  | other
  deriving DecidableEq, Repr

/-- Art. 3(5)-(7): up to six carbon atoms for the organic families. -/
def GasFamily.fluorinated : GasFamily → Bool
  | .hfc n | .pfc n => decide (0 < n ∧ n ≤ 6)
  | .sulphurHexafluoride => true
  | .other => false

/-- Art. 3(5), (8), Annex Part 2 and footnote 12: 100-year GWP from the governing IPCC
    assessment (2001 for F-gases, First Assessment for non-fluorinated gases in a blend).
    The constituent classification excludes substances controlled under Regulation 2037/2000. -/
structure Substance where
  family : GasFamily
  ozoneControlled : Bool
  gwp : Rat
  deriving Repr

/-- Art. 3(5): a controlled ozone-depleting substance cannot itself supply the F-gas condition. -/
def Substance.isFGas (s : Substance) : Bool := s.family.fluorinated && !s.ozoneControlled

/-- Annex Part 2: positive masses of constituents in a common unit. Ratios preserve precision.
    The input is actual composition; checking the permitted ±1% weight tolerance against
    a declared composition is a measurement task preceding this calculation. -/
structure Portion where
  substance : Substance
  mass : Nat
  positive : 0 < mass
  deriving Repr

/-- Art. 3(5), (9): a pure substance or a preparation specified by its constituent masses.
    The exclusion for a material controlled under Regulation 2037/2000 is a legal input. -/
structure Refrigerant where
  first : Portion
  rest : List Portion := []
  ozoneControlled : Bool := false
  deriving Repr

/-- Art. 3(5), (9): for a blend at least one constituent must qualify. -/
def Refrigerant.isFGas (r : Refrigerant) : Bool :=
  !r.ozoneControlled && (r.first :: r.rest).any (·.substance.isFGas)

/-- Annex Part 2: mass-weighted GWP of all constituents, including non-fluorinated ones. -/
def Refrigerant.gwp (r : Refrigerant) : Rat :=
  let parts := r.first :: r.rest
  let weighted := (parts.map fun p => (p.mass : Rat) * p.substance.gwp).sum
  weighted / ((parts.map Portion.mass).sum : Nat)

/-- Arts. 5 and 6: a GWP of exactly 150 is outside the high-GWP restrictions. -/
def Refrigerant.highGwp (r : Refrigerant) : Bool := r.isFGas && decide (150 < r.gwp)

/-- Art. 3(3)-(4): 'passengerCooling' means the main purpose is lowering *both* the air
    temperature and humidity in the passenger compartment. Two evaporators count as dual
    only with one in the engine compartment and another in a different compartment.
    The refrigerant is the one the system was designed to contain. -/
structure System where
  passengerCooling : Bool
  engineCompartmentEvaporator : Bool
  otherCompartmentEvaporator : Bool
  designCharge : Refrigerant
  deriving Repr

/-- Art. 5(2)-(3): maximum normal annual leakage in mg, hence 40 or 60 grams per year. -/
def System.leakageLimitMg (s : System) : Nat :=
  if s.engineCompartmentEvaporator && s.otherCompartmentEvaporator then 60000 else 40000

/-- Arts. 2 and 3(3): a vehicle and the equipment being evaluated. Pure cargo refrigeration
    and vehicles without a passenger air-conditioning system are outside the equipment rules. -/
structure Vehicle where
  category : Category
  referenceMassKg : Nat
  system : System

/-- Arts. 2 and 3(3): joint scope test shared by all decisions. -/
def Vehicle.covered (v : Vehicle) : Bool := inScope v.category v.referenceMassKg && v.system.passengerCooling

/-- Art. 7(1): Commission Regulation [706/2007](https://eur-lex.europa.eu/eli/reg/2007/706/2013-07-01/eng)
    was adopted on 21 June 2007. Art. 5 counts months from adoption. -/
def testAdopted : Date := ⟨2007, 6, 21⟩

/-- Art. 7(1)(a)-(b): the Commission had to adopt administrative type-approval provisions and
    the harmonised leakage test by 4 July 2007. Both were enacted in Regulation 706/2007. -/
def testMeasuresDue : Date := ⟨2007, 7, 4⟩

/-- Art. 5(1): prohibition of a refusal on MAC emission grounds for a compliant high-GWP vehicle. -/
def protectionFrom : Date := testAdopted.addMonths 6

/-- Arts. 4-5: application for a new type (EC or national), or presentation of a new vehicle
    for registration, sale or entry into service. -/
inductive Stage where
  | newType | newVehicle
  deriving DecidableEq, Repr

/-- Art. 5(2)-(3): the test-based dates are later than the statutory alternatives
    1 January 2007 and 1 January 2008 respectively. -/
def Stage.leakageFrom : Stage → Date
  | .newType => testAdopted.addMonths 12
  | .newVehicle => testAdopted.addMonths 24

/-- Art. 5(4)-(5), Art. 6(1)-(2): separate dates for the type and new-vehicle prohibitions. -/
def Stage.phaseoutFrom : Stage → Date
  | .newType => ⟨2011, 1, 1⟩
  | .newVehicle => ⟨2017, 1, 1⟩

/-- Art. 4(3), Art. 5(2)-(5): result under the leakage limits and the design prohibition.
    The threshold has different wording in the Directive and in Annex II §6.1 of 706/2007.
    At equality the Directive's maximum is respected, but the positive system-test criterion
    (measured HFC-134a strictly below the limit) is not established by that figure. -/
inductive DesignResult where
  | outsideScope | noDesignBar | needsTestEvidence | atTestBoundary
  | excessiveLeakage | prohibitedDesign
  deriving DecidableEq, Repr

/-- Art. 4(3), Art. 5(2)-(5): assessed annual leakage from the harmonised test, in mg.
    Missing evidence in the leakage phase cannot produce a positive result. The later
    prohibition applies to the design even if the system is empty or entirely leak-tight. -/
def assessDesign (v : Vehicle) (stage : Stage) (onDate : Date)
    (annualLeakageMg : Option Nat) : DesignResult :=
  if !v.covered then .outsideScope
  else if !v.system.designCharge.highGwp then .noDesignBar
  else if stage.phaseoutFrom ≤ onDate then .prohibitedDesign
  else if onDate < stage.leakageFrom then .noDesignBar
  else match annualLeakageMg with
    | none => .needsTestEvidence
    | some loss =>
      if v.system.leakageLimitMg < loss then .excessiveLeakage
      else if loss == v.system.leakageLimitMg then .atTestBoundary
      else .noDesignBar

/-- Art. 5(2)-(5): on either mandatory ground refuse type approval at the type stage.
    At the new-vehicle stage the certificate ceases to be valid for registration and the
    Member State must refuse registration and prohibit sale and entry into service. -/
def DesignResult.mandatoryRefusal : DesignResult → Bool
  | .excessiveLeakage | .prohibitedDesign => true
  | _ => false

/-- Art. 5(2)-(5): distinct legal consequences of the same mandatory ground. -/
inductive MandatoryAction where
  | refuseTypeApproval
  | invalidateCertificateAndBarNewVehicle
  deriving DecidableEq, Repr

/-- Art. 5(2)-(5): the new-vehicle action invalidates the certificate for registration and
    prohibits both sale and entry into service. A result of none leaves other grounds open. -/
def mandatoryAction (v : Vehicle) (stage : Stage) (onDate : Date)
    (annualLeakageMg : Option Nat) : Option MandatoryAction :=
  if !(assessDesign v stage onDate annualLeakageMg).mandatoryRefusal then none
  else match stage with
    | .newType => some .refuseTypeApproval
    | .newVehicle => some .invalidateCertificateAndBarNewVehicle

/-- Art. 5(1)(a)-(b): protection against refusal solely on MAC emissions grounds.
    Compliance with the Directive is a finding. For example, Art. 6(2) of Regulation 706/2007
    allows relevant component certificates in place of separate whole-vehicle testing.
    A known design prohibition or excess leakage rules out protection at either stage. -/
def protectedAgainstRefusal (v : Vehicle) (stage : Stage) (onDate : Date)
    (annualLeakageMg : Option Nat) (complianceEstablished : Bool) : Bool :=
  decide (protectionFrom ≤ onDate) && v.covered && v.system.designCharge.highGwp &&
    complianceEstablished && !(assessDesign v stage onDate annualLeakageMg).mandatoryRefusal

/-- Art. 4(2): manufacturer information on the refrigerant in an in-scope new vehicle is
    required for whole-vehicle type approval. -/
def refrigerantDisclosureRequired (v : Vehicle) (wholeVehicleApproval : Bool) : Bool :=
  v.covered && wholeVehicleApproval

/-- Art. 5(4) with the framework conformity rules: where the original type was approved
    under the 2011 prohibition for a low-GWP/non-F-gas refrigerant, a vehicle that actually
    uses high-GWP refrigerant departs from its approved type. Restoration is required, as in
    [C-668/16, paragraphs 75-79](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62016CJ0668).
    The vehicle describes the approved design. A later extension of an older type is not a new
    approval. Other departures from the type are outside this particular case. -/
def mustRestoreApprovedRefrigerant (approved : Vehicle) (approvedOn : Date) (actual : Refrigerant) : Bool :=
  approved.covered && decide (Stage.newType.phaseoutFrom ≤ approvedOn) &&
    !approved.system.designCharge.highGwp && actual.highGwp

/-- Art. 5(6): conditions for promotion of installations, including compliance of the measure
    with applicable Union law (in particular State aid and technical notification rules). -/
def mayPromote (efficient innovative furtherReducesClimateImpact otherUnionLawMet : Bool) : Bool :=
  efficient && innovative && furtherReducesClimateImpact && otherUnionLawMet

/-- Art. 6(1)-(2): an original type approval granted on or after 1 January 2011.
    None denotes an individual vehicle without a type approval, not an unknown date. -/
def post2010Type (approvedOn : Option Date) : Bool :=
  approvedOn.any fun d => decide (Stage.newType.phaseoutFrom ≤ d)

/-- Art. 3(10), Art. 6(1): installing a high-GWP design after registration.
    The input records actual ordering even if installation and registration share a date. -/
def retrofitProhibited (v : Vehicle) (approvedOn : Option Date) (installation : Date)
    (afterRegistration : Bool) : Bool :=
  v.covered && v.system.designCharge.highGwp && afterRegistration &&
    (decide (Stage.newVehicle.phaseoutFrom ≤ installation) ||
     (decide (Stage.newType.phaseoutFrom ≤ installation) && post2010Type approvedOn))

/-- Art. 6(2)-(3): the proposed refrigerant can differ from the design charge. Historic
    content of high-GWP gas is a finding about the system being refilled, not its design.
    The reference to gas already contained allows a genuine service refill after gas recovery. -/
structure Filling where
  proposed : Refrigerant
  fittedOn : Date
  refillingSystemContainingHighGwp : Bool
  serviceProvider : Bool
  abnormalLoss : Bool
  necessaryRepairCompleted : Bool

/-- Art. 10(1): Member States apply the national implementation measures from this date. -/
def nationalApplication : Date := ⟨2008, 1, 5⟩

/-- Art. 6(2): the pre-2017 installation exception applies to the second sentence.
    The independent prohibition for types approved from 2011 still applies. Compare the
    contemporary British implementation, regulation 61B(5), (6), (10) of SI 1986/1078. -/
def Filling.gasProhibited (f : Filling) (approvedOn : Option Date) (onDate : Date) : Bool :=
  f.proposed.highGwp && (post2010Type approvedOn ||
    (decide (Stage.newVehicle.phaseoutFrom ≤ onDate) &&
      !(f.refillingSystemContainingHighGwp && decide (f.fittedOn < Stage.newVehicle.phaseoutFrom))))

/-- Art. 6(3): service providers must complete the necessary repair after abnormal loss
    before charging with *any* covered F-gas. The lab limit for normal leakage is independent. -/
def Filling.repairRequired (f : Filling) : Bool :=
  f.proposed.isFGas && f.serviceProvider && f.abnormalLoss && !f.necessaryRepairCompleted

/-- Art. 6(2)-(3) and Art. 10(1): either prohibition prevents the charge. Dates supplied refer
    to an existing installation and a type already approved at the time of the operation. -/
def fillingProhibited (v : Vehicle) (approvedOn : Option Date) (onDate : Date) (f : Filling) : Bool :=
  v.covered && decide (nationalApplication ≤ onDate) &&
    (f.gasProhibited approvedOn onDate || f.repairRequired)

/-- Art. 5(4)-(5): even zero leakage or missing test data cannot exempt a high-GWP design
    once the prohibition applies for the relevant stage. -/
theorem phaseout_independent_of_leakage (v : Vehicle) (s : Stage) (d : Date) (loss : Option Nat)
    (hv : v.covered = true) (hh : v.system.designCharge.highGwp = true)
    (hd : s.phaseoutFrom ≤ d) : assessDesign v s d loss = .prohibitedDesign := by
  simp [assessDesign, hv, hh, hd]

/-- Art. 6(2)-(3): a grandfathered system still cannot be serviced with an F-gas if it
    lost an abnormal amount and has not undergone the necessary repair. -/
theorem repair_blocks_fill (v : Vehicle) (approval : Option Date) (d : Date) (f : Filling)
    (hv : v.covered = true) (hd : nationalApplication ≤ d) (hr : f.repairRequired = true) :
    fillingProhibited v approval d f = true := by
  simp [fillingProhibited, hv, hd, hr]

/-- Art. 6(1): for a covered vehicle after the general retrofit ban the type date is immaterial. -/
theorem no_highGwp_retrofit_from_2017 (v : Vehicle) (t : Option Date) (d : Date)
    (hv : v.covered = true) (hh : v.system.designCharge.highGwp = true)
    (hd : Stage.newVehicle.phaseoutFrom ≤ d) : retrofitProhibited v t d true = true := by
  simp [retrofitProhibited, hv, hh, hd]

/-- Art. 10(1): deadline for adoption and publication of national measures. -/
def transpositionBy : Date := ⟨2008, 1, 4⟩

/-- Art. 11: twentieth day following publication in OJ L 161 on 14 June 2006. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2006, 6, 14⟩ (some .twentiethDay)

/-- Art. 12 of 32006L0040: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art12Addressees : List String := ["Member States"]

end EuLaw.Transport.MobileAirConditioning

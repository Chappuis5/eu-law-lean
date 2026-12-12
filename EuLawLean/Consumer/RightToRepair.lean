import EuLawLean.Consumer.Dir2019_771
import EuLawLean.Time.Reg1182_71

/-!
# Directive (EU) 2024/1799 on common rules promoting the repair of goods

Sources: [Official Journal, 10 July 2024](https://data.europa.eu/eli/dir/2024/1799/oj)
and [consolidation of 31 July 2026](https://eur-lex.europa.eu/eli/dir/2024/1799/2026-07-31/eng),
including Delegated Directive (EU) 2026/74 adding domestic local space heaters to Annex II.

The model covers the scope of Arts. 1(2), (3) and 2(9), the optional repair information form,
diagnostic costs, price quotation and acceptance (Art. 4(1) to (5)), and the request, terms and
responsible operator under Art. 5(1) to (3). The duty concerns an individual good placed on
the Union market, regardless of the manufacturer's establishment (recital 15). Annex II
identifies eleven product groups. Whether a
specific repair falls within an applicable requirement of the listed act is a separate input.
An earlier third-party repair alone does not excuse a refusal (Art. 5(7)).

Dates use Arts. 21 to 23. The amendments to the seller's legal guarantee are modelled in
`Consumer/Dir2019_771`. National transposition is assumed for assessments from the application
date. The model takes the status of the seller's liability, the necessity of a diagnostic
service and the reasonableness of prices and time as factual findings.

The other form information under Art. 4(4) is carried as agreed terms without validating
its content. Art. 4(6), the duties of Arts. 5(4) to (6), (8), (9), Arts. 6 to 20, and
national implementation details are outside the model.
-/

namespace EuLaw.Consumer.RightToRepair

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Art. 23: the twentieth day following publication in the Official Journal on 10 July 2024. -/
def entryIntoForce : Date := (⟨2024, 7, 10⟩ : Date).addDays 20

/-- Art. 22(1): transposition by, and application from, 31 July 2026. Art. 21 uses the same
    date for the amendments made by Art. 16 to sales contracts. -/
def applicationDate : Date := Dir2019_771.repairDirectiveCutoff

/-- Art. 21: the date of conclusion determines whether Art. 16 amends the rules on a sale.
    This is the contract-date test already used in the model of Directive 2019/771. -/
theorem sales_amendments_by_conclusion (c : Dir2019_771.Contract) :
    c.amended = decide (applicationDate ≤ c.concludedOn) := rfl

/-- Art. 1(3), Art. 2(11) and Annex II, points 1 to 11: the product groups identified in the
    consolidated list, plus other goods. Point 10 concerns goods incorporating light means
    of transport batteries. Point 11 was added by Delegated Directive (EU) 2026/74. -/
inductive ProductGroup where
  | householdWashingMachinesAndWasherDryers | householdDishwashers | refrigeratingAppliances
  | electronicDisplays | weldingEquipment | vacuumCleaners | serversAndDataStorage
  | mobilePhonesCordlessPhonesAndSlateTablets | householdTumbleDryers
  | goodsWithLightMeansOfTransportBatteries | domesticLocalSpaceHeaters | other
  deriving DecidableEq, Repr

/-- Art. 1(3) and Annex II: CELEX number of the act whose applicable repairability
    requirements must be checked for this good and the requested repair. -/
def ProductGroup.annexAct : ProductGroup → Option String
  | .householdWashingMachinesAndWasherDryers => some "32019R2023"
  | .householdDishwashers => some "32019R2022"
  | .refrigeratingAppliances => some "32019R2019"
  | .electronicDisplays => some "32019R2021"
  | .weldingEquipment => some "32019R1784"
  | .vacuumCleaners => some "32013R0666"
  | .serversAndDataStorage => some "32019R0424"
  | .mobilePhonesCordlessPhonesAndSlateTablets => some "32023R1670"
  | .householdTumbleDryers => some "32023R2533"
  | .goodsWithLightMeansOfTransportBatteries => some "32023R1542"
  | .domesticLocalSpaceHeaters => some "32024R1103"
  | .other => none

/-- Art. 1(2) and Art. 2(9): facts about the acquisition and defect. Seller liability is
    assessed under Art. 10 of Directive 2019/771, including the applicable national rules. -/
structure ConsumerRepair where
  /-- The consumer purchased goods within Art. 2(5) of Directive 2019/771. -/
  consumerPurchaseOfGoods : Bool
  /-- Art. 5(1), recital 15: the individual good was first made available on the Union market.
      The facts of its supply determine this separately from where the manufacturer is established.
      See also the [Commission's Blue Guide, section 2.3](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:52022XC0629%2804%29). -/
  placedOnUnionMarket : Bool
  waterGasOrElectricity : Bool := false
  defectOutsideSellerLiability : Bool
  product : ProductGroup
  deriving Repr

/-- Arts. 1(2), 2(9) and 22(1): general scope at the time of assessment, also used for the
    Art. 4 form. The sale itself may have preceded 31 July 2026. -/
def ConsumerRepair.inScopeOn (c : ConsumerRepair) (d : Date) : Bool :=
  decide (applicationDate ≤ d) && c.consumerPurchaseOfGoods && !c.waterGasOrElectricity &&
    c.defectOutsideSellerLiability

/-! ## Art. 4: optional repair information form -/

/-- Art. 4(4)(e): a fixed price or a method of calculation with a maximum price. Amounts
    are in euro cents. -/
inductive RepairPrice where
  | fixed (cents : Nat)
  | calculated (method : String) (maximumCents : Nat)
  deriving DecidableEq, Repr

/-- Art. 4(4)(e): the method-and-maximum alternative is available when it is unreasonable
    to calculate the price in advance. The method must actually be stated. -/
def RepairPrice.permitted (priceCalculableInAdvance : Bool) : RepairPrice → Bool
  | .fixed _ => true
  | .calculated method _ => !priceCalculableInAdvance && !method.trimAscii.isEmpty

/-- Art. 4(4) and (5): quoted price and the other conditions specified in the issued form.
    The other conditions are carried together so that acceptance preserves their exact terms. -/
structure RepairTerms where
  price : RepairPrice
  otherConditions : String
  deriving DecidableEq, Repr

/-- Art. 4(1) to (5): a form given to the consumer. A later agreed expiry date is the actual
    final date agreed by both parties. -/
structure RepairForm where
  providedOn : Date
  terms : RepairTerms
  longerAgreedEnd : Option Date := none
  deriving Repr

/-- Art. 4(1) and (2): the form is optional. When supplied it must be free, on a durable medium,
    within a reasonable time after the consumer's request and before the consumer is bound.
    The fee here is solely for the form. Art. 4(3) deals separately with diagnostic work. -/
def formDeliveryCompliant (supplied : Bool) (formFeeCents : Nat)
    (durable timelyAfterRequest beforeConsumerBound : Bool) : Bool :=
  formFeeCents == 0 && (!supplied || (durable && timelyAfterRequest && beforeConsumerBound))

/-- Art. 4(3) and recital 12: a positive diagnostic charge requires a necessary diagnostic
    service and disclosure of its cost to the consumer. The sum charged may not exceed its
    necessary cost. This checks only the charge, before any credit towards the repair price. -/
def diagnosticChargeAllowed (diagnosisNeeded costDisclosedInAdvance : Bool)
    (necessaryCostCents chargedCents : Nat) : Bool :=
  chargedCents == 0 ||
    (diagnosisNeeded && costDisclosedInAdvance && decide (chargedCents ≤ necessaryCostCents))

/-- Art. 4(5): conditions are held for at least 30 calendar days from supply of the form.
    Under Regulation 1182/71, Art. 3(1), (4), the period starts after the event day and a
    non-working final day moves to the next working day. An agreed extension can only add time. -/
def RepairForm.validThrough (f : RepairForm) (hol : List Date) : Nat :=
  let minimumEnd := periodEnd hol f.providedOn (.days 30)
  match f.longerAgreedEnd with
  | none => minimumEnd
  | some d => max minimumEnd d.toDays

/-- Art. 4(5): acceptance of the stated conditions while the supplied form is valid obliges
    the repairer to perform on those terms. Dates have day precision, and same-day acceptance
    is understood to occur after delivery of the form. The result states only this obligation. -/
def RepairForm.bindingTerms (f : RepairForm) (hol : List Date) (c : ConsumerRepair)
    (acceptedOn : Date) : Option RepairTerms :=
  if c.inScopeOn f.providedOn && decide (f.providedOn ≤ acceptedOn) &&
      decide (acceptedOn.toDays ≤ f.validThrough hol) then some f.terms else none

/-- Art. 4(5): even if the form records an earlier agreed end, its unchanged conditions
    remain available for the full statutory period. -/
theorem minimum_validity (f : RepairForm) (hol : List Date) :
    periodEnd hol f.providedOn (.days 30) ≤ f.validThrough hol := by
  unfold RepairForm.validThrough
  split
  · exact Nat.le_refl _
  · exact Nat.le_max_left _ _

/-- Art. 4(5): timely acceptance secures exactly the price and conditions in the form. -/
theorem timely_acceptance_binds (f : RepairForm) (hol : List Date) (c : ConsumerRepair) (d : Date)
    (hscope : c.inScopeOn f.providedOn = true) (hstart : f.providedOn ≤ d)
    (hend : d.toDays ≤ f.validThrough hol) : f.bindingTerms hol c d = some f.terms := by
  simp [RepairForm.bindingTerms, hscope, hstart, hend]

/-! ## Art. 5: obligation to repair -/

/-- Art. 5(1), (3): operator responsible for performing the manufacturer's obligation.
    Each designated operator may subcontract the repair. -/
inductive Operator where
  | manufacturer | authorisedRepresentative | importer | distributor
  deriving DecidableEq, Repr

/-- Art. 5(3): the manufacturer's establishment and the presence of its authorised
    representative in the Union and of an importer of the good. -/
structure SupplyChain where
  manufacturerInUnion : Bool
  hasUnionRepresentative : Bool
  hasImporter : Bool
  deriving Repr

/-- Art. 5(1), (3): the statutory role responsible. For a manufacturer outside the Union,
    the importer takes responsibility in the absence of a Union representative. The distributor
    takes responsibility in the absence of both. -/
def SupplyChain.responsible (s : SupplyChain) : Operator :=
  if s.manufacturerInUnion then .manufacturer
  else if s.hasUnionRepresentative then .authorisedRepresentative
  else if s.hasImporter then .importer
  else .distributor

/-- Art. 5(1), (2)(d) and (7): the consumer's request and the reach of the applicable
    Annex II requirement for this repair, good or component on this date. -/
structure RepairRequest where
  onDate : Date
  consumerRequestsRepair : Bool
  coveredByApplicableRequirement : Bool
  /-- Art. 5(1), recital 24: factual and legal possibility. Cost alone cannot establish
      impossibility, including when spare parts are expensive. -/
  repairPossible : Bool
  previouslyRepairedByOthers : Bool := false
  deriving Repr

/-- Art. 5(1), (2)(d) and (3): whether this request triggers repair, or, where repair is
    impossible, allows the responsible operator to offer a refurbished good. -/
inductive RepairOutcome where
  | outsideRepairDuty
  | repairRequired (operator : Operator)
  | refurbishedOfferOptional (operator : Operator)
  deriving DecidableEq, Repr

/-- Arts. 1(2), (3) and 5(1) to (3), (7): Annex II membership alone is insufficient. A duty
    requires a consumer request for an individual good placed on the Union market (recital 15)
    and a repair within the applicable legal requirements. -/
def repairOutcome (c : ConsumerRepair) (r : RepairRequest) (s : SupplyChain) : RepairOutcome :=
  if c.inScopeOn r.onDate && c.placedOnUnionMarket && r.consumerRequestsRepair &&
      c.product.annexAct.isSome &&
      r.coveredByApplicableRequirement then
    if r.repairPossible then .repairRequired s.responsible else .refurbishedOfferOptional s.responsible
  else .outsideRepairDuty

/-- Art. 5(2)(a) to (c): repair must be free or reasonably priced and timely from the operator's
    possession, receipt of, or access to the good. A temporary loan is optional and its fee,
    if any, must be reasonable. Reasonableness is assessed on the facts of each case. -/
def repairPerformanceCompliant (repairPrice : Nat) (reasonablePrice timelyFromReceiptOrAccess : Bool)
    (loanFee : Option Nat) (reasonableLoanFee : Bool) : Bool :=
  (repairPrice == 0 || reasonablePrice) && timelyFromReceiptOrAccess &&
    (match loanFee with | none => true | some cents => cents == 0 || reasonableLoanFee)

/-- Art. 5(1) and recital 15: even for a listed product, no manufacturer or substitute
    operator owes this repair duty for a unit never placed on the Union market. -/
theorem no_duty_without_union_placement (c : ConsumerRepair) (r : RepairRequest) (s : SupplyChain)
    (h : c.placedOnUnionMarket = false) : repairOutcome c r s = .outsideRepairDuty := by
  simp [repairOutcome, h]

/-- Art. 5(1): without an applicable repairability requirement there is no Art. 5 repair duty,
    even for an Annex II product. -/
theorem no_requirement_no_duty (c : ConsumerRepair) (r : RepairRequest) (s : SupplyChain)
    (h : r.coveredByApplicableRequirement = false) : repairOutcome c r s = .outsideRepairDuty := by
  simp [repairOutcome, h]

/-- Art. 5(3): the authorised representative in the Union takes responsibility for a
    manufacturer outside the Union regardless of whether an importer also exists. -/
theorem representative_precedes_importer (importerExists : Bool) :
    (SupplyChain.mk false true importerExists).responsible = .authorisedRepresentative := rfl

/-- Art. 5(7): the fact that somebody else previously repaired the good cannot, by itself,
    alter the outcome of the request. -/
theorem previous_repair_alone_no_refusal (c : ConsumerRepair) (r : RepairRequest) (s : SupplyChain) :
    repairOutcome c { r with previouslyRepairedByOthers := true } s =
      repairOutcome c { r with previouslyRepairedByOthers := false } s := rfl

/-- Art. 24 of 32024L1799: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art24Addressees : List String := ["Member States"]

end EuLaw.Consumer.RightToRepair

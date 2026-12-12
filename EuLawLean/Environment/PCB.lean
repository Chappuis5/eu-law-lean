import EuLawLean.Time.Calendar

/-!
# Council Directive 96/59/EC on the disposal of polychlorinated biphenyls and polychlorinated
  terphenyls (PCB/PCT)

Source: consolidated version 01996L0059-20090807 (CELLAR,
<http://publications.europa.eu/resource/celex/01996L0059-20090807>), ELI
<http://data.europa.eu/eli/dir/1996/59/oj>, OJ L 243, 24.9.1996, p. 31. CELLAR records one
amending act, Regulation (EC) No 596/2009 of 18 June 2009 (comitology alignment: Art. 10 and the
new Art. 10a), included in this consolidation. No later amending act is recorded.

Relation with the POPs Regulation: the consolidated text and CELLAR's list of amending acts record
no amendment or repeal of this Directive by the POPs Regulation. In judgment C-246/07 (read in
this run), paragraph 14 quotes point 8 of the grounds of Council Decision 2006/507/EC, which lists
this Directive next to Regulation (EC) No 850/2004 on persistent organic pollutants among the
Community instruments covering matters of the Stockholm Convention.
The PCB rules of the POPs Regulation were not read in this run and are not modelled.

Units: PCB contents are in mg/kg (ppm by weight), because 0,005 % is half a basis point:
0,005 % = 50 ppm and 0,05 % = 500 ppm. PCB volumes are in cm3: 5 dm3 = 5000 cm3.

Checked figures and rules:
* Art. 2(a): PCBs are polychlorinated biphenyls and terphenyls, the three named methyl
  diphenyl methanes, and any mixture containing them in a total of more than 0,005 % by weight.
* Art. 2(b): equipment containing PCBs is equipment containing or having contained PCBs which has
  not been decontaminated; equipment of a type which may contain PCBs is presumed to contain them
  unless it is reasonable to assume the contrary.
* Art. 2(c): used PCBs are PCBs which are waste. Art. 2(f): disposal means operations D 8, D 9,
  D 10, D 12 (only deep underground storage in dry rock, only for what cannot be decontaminated)
  and D 15 of Annex II A of Directive 75/442/EEC.
* Art. 3: used PCBs disposed of, PCBs and equipment decontaminated or disposed of as soon as
  possible; equipment subject to inventory under Art. 4(1) at the latest by the end of 2010.
* Art. 4(1): inventories of equipment with PCB volumes of more than 5 dm3; summaries to the
  Commission at the latest three years after adoption (16 September 1999, as held in C-46/01,
  operative part, and C-83/02, paragraph 47); for power capacitors the 5 dm3 include all separate
  elements of a combined set.
* Art. 4(2): equipment whose fluids may reasonably be assumed to contain between 0,05 % and
  0,005 % of PCBs may be inventoried without the third and fourth indents of Art. 4(3), may be
  labelled "PCBs contaminated < 0,05 %", and is decontaminated or disposed of under Art. 9(2).
* Art. 4(3): the five items of an inventory. Art. 4(5): labelling of inventoried equipment and of
  the doors of the premises.
* Art. 5: no separation of PCBs for reuse (5(1)), no topping up of transformers with PCBs (5(2)),
  maintenance of PCB transformers only for dielectric quality, in good working order and not
  leaking (5(3)).
* Art. 6: transfer to licensed undertakings (6(1)), fire precautions (6(2)), separate removal of
  non-inventoried equipment that is part of other equipment where reasonably practicable (6(3)).
* Art. 7: no incineration of PCBs or used PCBs on ships.
* Art. 8: permits under Art. 9 of Directive 75/442/EEC (8(1)); incineration under Directive
  94/67/EC or other methods of equivalent environmental safety meeting best available techniques
  (8(2)).
* Art. 9(1): transformers with more than 0,05 % of PCBs are decontaminated with the objective of
  less than 0,05 % and, if possible, no more than 0,005 %, under conditions (b) to (d); Art. 9(2):
  by derogation from Art. 3, transformers between 0,05 % and 0,005 % are decontaminated under
  9(1)(b) to (d) or disposed of at the end of their useful lives.
* Art. 11: plans and outlines within three years of adoption (16 September 1999); for Malta, by
  Art. 54 of the 2003 Act of Accession, on accession, 1 May 2004 (C-508/06, paragraph 4).
* Art. 12(1): transposition not later than 18 months after adoption (16 March 1998).
* Art. 13: entry into force on adoption (16 September 1996), repeal of Directive 76/403/EEC from
  that date, and the three references construed under 13(2).

Case law read in this run (operative parts): C-46/01 Commission v Italy (no excuse in the absence
of Community reference methods of measurement, since earlier measurements remain valid under what
is now Art. 10(2)(a), paragraphs 12 and 13), C-47/01 Commission v Spain, C-177/01 Commission v
France, C-83/02 Commission v Greece (Arts. 4(1) and 11), C-508/06 Commission v Malta (Art. 11 with
Art. 54 of the Act of Accession).

Not modelled: the purpose (Art. 1), the holder (Art. 2(d)) and decontamination (Art. 2(e))
beyond a Boolean, notification and monitoring of quantities (Art. 4(4) and 4(7)), the registers of
disposal undertakings (Art. 4(6)), installations (Art. 8(3)), the Commission measures and the
committee (Arts. 10 and 10a), Art. 14, and the content of the Annex sign (the extracted text of
the Annex stops after its heading and introductory sentence).

Pending proposals were not checked against their text; none is modelled.

Assumptions:
* A mixture's PCB content is the total of all listed substances; a pure listed substance is PCB
  whatever the concentration.
* A known fluid content (measured or reasonably assumed) rebuts the type presumption of
  Art. 2(b); when the content is unknown, a type which may contain PCBs is presumed to.
* "Having contained PCBs" is read literally: equipment which once contained PCBs and has not been
  decontaminated stays equipment containing PCBs even if its fluid is now at or below 0,005 %.
* "Between 0,05 % and 0,005 %" (Arts. 4(2) and 9(2)) is read as more than 50 and at most 500 ppm:
  at most 50 ppm is not PCB (Art. 2(a)), more than 500 ppm falls under Art. 9(1). Exactly 500 ppm
  thus falls in the band, although the Art. 4(2) label reads "< 0,05 %".
* Art. 4(2) sends all band equipment, not only transformers, to the Art. 9(2) regime (end of
  useful life), whatever its volume; such equipment has no end-2010 deadline.
* "By the end of 2010" (Art. 3) is 31 December 2010.
* `pcbVolume` is the volume of fluid in equipment containing PCBs, whatever its current content.
  So a transformer which once contained PCBs, now at 30 ppm and not decontaminated, is
  inventoried with an end-2010 date, while the same transformer at 300 ppm falls under
  Art. 9(2): the regime is not monotone in content (`regime_not_monotone_in_content`).
* Qualitative findings (reasonable practicability, markedly lesser risk, equivalent safety, best
  available techniques, waste status) are Boolean inputs.
-/

namespace EuLaw.Environment.PCB

open EuLaw.Time

/-! ## Dates (Arts. 3, 4(1), 11, 12 and 13) -/

/-- Art. 13(1): the Directive enters into force on its adoption, 16 September 1996, and
Directive 76/403/EEC is repealed with effect from that date. -/
def adoption : Date := ⟨1996, 9, 16⟩

/-- Art. 13(1): date of the repeal of Directive 76/403/EEC. -/
def repealOf76_403 : Date := adoption

/-- Art. 12(1): transposition not later than 18 months after adoption. -/
def transpositionDeadline : Date := adoption.addMonths 18

/-- Member States as far as the Art. 4(1) and Art. 11 time limits are concerned: those bound on
adoption, and Malta, bound by Art. 54 of the 2003 Act of Accession (C-508/06, paragraph 4). -/
inductive Group where
  /-- Member States on 16 September 1996. -/
  | original
  /-- Malta, from accession on 1 May 2004. -/
  | malta
  deriving DecidableEq, Repr

/-- Art. 11(1): plans and outlines within three years of adoption; for Malta, on accession
(C-508/06, paragraph 4). -/
def plansDeadline : Group → Date
  | .original => adoption.addMonths 36
  | .malta => ⟨2004, 5, 1⟩

/-- Art. 4(1): summaries of the inventories to the Commission at the latest three years after
adoption (C-46/01, operative part: 16 September 1999). -/
def inventorySummaryDeadline : Date := adoption.addMonths 36

/-- Art. 4(1) and Art. 11: a communication made after the time limit, or never made, is late.
The absence of Community reference methods of measurement is no excuse (C-46/01, paragraphs 12
and 13), so no excuse is modelled. -/
def communicationLate (deadline : Date) (sent : Option Date) : Bool :=
  match sent with
  | none => true
  | some d => decide (deadline < d)

/-- Art. 3, second sentence: "by the end of 2010" (31 December 2010). -/
def inventoriedEquipmentDeadline : Date := ⟨2010, 12, 31⟩

/-! ## Definitions (Art. 2) -/

/-- Art. 2(a): the threshold of 0,005 % by weight = 50 ppm. -/
def pcbThreshold : Nat := 50

/-- Art. 9(1): the 0,05 % by weight threshold for transformers = 500 ppm. -/
def transformerThreshold : Nat := 500

/-- Art. 4(1): the inventory threshold, 5 dm3 = 5000 cm3. -/
def inventoryThreshold : Nat := 5000

/-- Art. 2(a): the substances named in the first three indents. -/
inductive Listed where
  | polychlorinatedBiphenyls
  | polychlorinatedTerphenyls
  | monomethylTetrachlorodiphenylMethane
  | monomethylDichlorodiphenylMethane
  | monomethylDibromodiphenylMethane
  deriving DecidableEq, Repr

/-- Art. 2(a): a material is either a pure listed substance or a mixture with a total content of
listed substances in ppm by weight. -/
inductive Material where
  | pure (s : Listed)
  | mixture (ppm : Nat)
  deriving DecidableEq, Repr

/-- Art. 2(a), fourth indent: a total content of more than 0,005 % by weight. -/
def isPCBContent (ppm : Nat) : Bool := decide (pcbThreshold < ppm)

/-- Art. 2(a): whether a material is "PCBs". -/
def Material.isPCB : Material → Bool
  | .pure _ => true
  | .mixture p => isPCBContent p

/-- Art. 2(a): PCB content is more than 50 ppm. -/
theorem isPCBContent_iff (p : Nat) : isPCBContent p = true ↔ 50 < p := by
  unfold isPCBContent pcbThreshold
  exact decide_eq_true_iff

/-- Art. 2(a): a content at or below 0,005 % is not PCB content. -/
theorem isPCBContent_false {p : Nat} (h : p ≤ 50) : isPCBContent p = false := by
  cases hq : isPCBContent p
  · rfl
  · rw [isPCBContent_iff] at hq
    omega

/-- Art. 2(a): a mixture at or below 0,005 % by weight is never PCBs. -/
theorem mixture_below_threshold_not_pcb {p : Nat} (h : p ≤ 50) :
    (Material.mixture p).isPCB = false := by
  simp only [Material.isPCB]
  exact isPCBContent_false h

/-- Art. 2(a): "more than" 0,005 %: exactly 0,005 % is not PCBs, 51 ppm is. -/
theorem threshold_boundary :
    (Material.mixture 50).isPCB = false ∧ (Material.mixture 51).isPCB = true := by decide

/-- Art. 2(a): the PCB status of a mixture is monotone in its content. -/
theorem mixture_isPCB_mono {p q : Nat} (hpq : p ≤ q) (h : (Material.mixture p).isPCB = true) :
    (Material.mixture q).isPCB = true := by
  show isPCBContent q = true
  have h' : isPCBContent p = true := h
  rw [isPCBContent_iff] at *
  omega

/-- Art. 2(a): a pure listed substance is PCBs whatever its concentration. -/
theorem pure_isPCB (s : Listed) : (Material.pure s).isPCB = true := rfl

/-- Art. 2(c): used PCBs are PCBs which are waste within the meaning of Directive 75/442/EEC. -/
def isUsedPCB (m : Material) (isWaste : Bool) : Bool := m.isPCB && isWaste

/-- Art. 2(f): the operations of Annex II A of Directive 75/442/EEC. -/
inductive Operation where
  | d1 | d2 | d3 | d4 | d5 | d6 | d7 | d8 | d9 | d10 | d11 | d12 | d13 | d14 | d15
  deriving DecidableEq, Repr

/-- Art. 2(f): disposal means D 8, D 9, D 10, D 15, and D 12 only as safe, deep, underground
storage in dry rock formations and only for equipment containing PCBs and used PCBs which cannot
be decontaminated. -/
def isDisposal (op : Operation) (deepDryRock cannotBeDecontaminated : Bool) : Bool :=
  match op with
  | .d8 | .d9 | .d10 | .d15 => true
  | .d12 => deepDryRock && cannotBeDecontaminated
  | _ => false

/-- Art. 2(f): ordinary landfill (D 1) is never disposal of PCBs. -/
theorem landfill_not_disposal (a b : Bool) : isDisposal .d1 a b = false := rfl

/-- Art. 2(f): D 12 counts only when both of its conditions hold. -/
theorem d12_needs_both (a b : Bool) : isDisposal .d12 a b = true ↔ a = true ∧ b = true := by
  cases a <;> cases b <;> decide

/-! ## Equipment (Art. 2(b)) and the concentration classes (Arts. 4(2) and 9) -/

/-- Art. 2(b), Art. 4(1) and Art. 10(1): kinds of equipment named in the Directive. -/
inductive EquipmentKind where
  | transformer
  | powerCapacitor
  | otherCapacitor
  | resistor
  | inductanceCoil
  | receptacle
  | other
  deriving DecidableEq, Repr

/-- Art. 2(b) and Art. 4(1): a piece of equipment. `fluidPpm` is the measured or reasonably
assumed PCB content of its fluids (`none` when unknown); `pcbVolume` is its PCB volume in cm3
(for a power capacitor, the total over the elements of a combined set, see
`combinedSetVolume`). -/
structure Equipment where
  kind : EquipmentKind
  fluidPpm : Option Nat
  hasContainedPCBs : Bool
  typeMayContainPCBs : Bool
  decontaminated : Bool
  pcbVolume : Nat
  deriving DecidableEq, Repr

/-- Art. 2(b): equipment containing PCBs: containing or having contained PCBs, not
decontaminated; a type which may contain PCBs is presumed to unless the content is known. -/
def Equipment.containsPCBs (e : Equipment) : Bool :=
  !e.decontaminated &&
    (e.hasContainedPCBs ||
      match e.fluidPpm with
      | some p => isPCBContent p
      | none => e.typeMayContainPCBs)

/-- Art. 2(a) and (b): equipment whose fluid is at or below 0,005 % and which never contained
PCBs is not equipment containing PCBs. -/
theorem below_threshold_not_containing (e : Equipment) {p : Nat} (hp : e.fluidPpm = some p)
    (h : p ≤ 50) (hc : e.hasContainedPCBs = false) : e.containsPCBs = false := by
  simp [Equipment.containsPCBs, hp, hc, isPCBContent_false h]

/-- Art. 2(b): decontaminated equipment is never equipment containing PCBs. -/
theorem decontaminated_not_containing (e : Equipment) (h : e.decontaminated = true) :
    e.containsPCBs = false := by
  simp [Equipment.containsPCBs, h]

/-- Art. 2(b), counterexample: equipment now at 10 ppm which once contained PCBs and has not
been decontaminated is still equipment containing PCBs. -/
theorem formerly_pcb_still_containing :
    (Equipment.mk .receptacle (some 10) true false false 100).containsPCBs = true := by decide

/-- Art. 2(b), presumption: a capacitor of a type which may contain PCBs, content unknown, is
treated as containing PCBs. -/
theorem presumption_applies :
    (Equipment.mk .otherCapacitor none false true false 1000).containsPCBs = true := by decide

/-- Arts. 2(a), 4(2) and 9: the three content classes. -/
inductive ContentClass where
  /-- At most 0,005 %: not PCB (Art. 2(a)). -/
  | notPCB
  /-- Between 0,05 % and 0,005 % (Arts. 4(2) and 9(2)). -/
  | contaminated
  /-- More than 0,05 % (Art. 9(1)). -/
  | above005
  deriving DecidableEq, Repr

/-- Arts. 2(a), 4(2) and 9: classification of a content in ppm. -/
def classify (p : Nat) : ContentClass :=
  if p ≤ pcbThreshold then .notPCB
  else if p ≤ transformerThreshold then .contaminated
  else .above005

/-- Art. 2(a): the lowest class is exactly at or below 0,005 %. -/
theorem classify_notPCB_iff (p : Nat) : classify p = .notPCB ↔ p ≤ 50 := by
  unfold classify pcbThreshold transformerThreshold
  split
  · exact ⟨fun _ => by assumption, fun _ => rfl⟩
  · split
    · exact ⟨fun h => (nomatch h), fun _ => by omega⟩
    · exact ⟨fun h => (nomatch h), fun _ => by omega⟩

/-- Arts. 4(2) and 9(2): the band is more than 50 and at most 500 ppm. -/
theorem classify_contaminated_iff (p : Nat) :
    classify p = .contaminated ↔ (50 < p ∧ p ≤ 500) := by
  unfold classify pcbThreshold transformerThreshold
  split
  · exact ⟨fun h => (nomatch h), fun _ => by omega⟩
  · split
    · exact ⟨fun _ => by omega, fun _ => rfl⟩
    · exact ⟨fun h => (nomatch h), fun _ => by omega⟩

/-- Art. 9(1): the top class is exactly more than 0,05 %. -/
theorem classify_above005_iff (p : Nat) : classify p = .above005 ↔ 500 < p := by
  unfold classify pcbThreshold transformerThreshold
  split
  · exact ⟨fun h => (nomatch h), fun _ => by omega⟩
  · split
    · exact ⟨fun h => (nomatch h), fun _ => by omega⟩
    · exact ⟨fun _ => by omega, fun _ => rfl⟩

/-- Art. 2(a): the classification agrees with the definition of PCB content. -/
theorem classify_notPCB_iff_content (p : Nat) :
    classify p = .notPCB ↔ isPCBContent p = false := by
  rw [classify_notPCB_iff]
  constructor
  · intro h
    exact isPCBContent_false h
  · intro h
    cases Nat.lt_or_ge 50 p with
    | inl hl =>
      have hc := (isPCBContent_iff p).2 hl
      rw [h] at hc
      cases hc
    | inr hr => exact hr

/-- Arts. 4(2) and 9(2): equipment whose known fluid content is in the band. -/
def Equipment.inBand (e : Equipment) : Bool :=
  match e.fluidPpm with
  | some p => classify p == .contaminated
  | none => false

/-! ## Inventory and labelling (Art. 4) -/

/-- Art. 4(1): the PCB volume exceeds 5 dm3. -/
def exceedsInventoryVolume (v : Nat) : Bool := decide (inventoryThreshold < v)

/-- Art. 4(1): the volume test is monotone. -/
theorem exceedsInventoryVolume_mono {v w : Nat} (hvw : v ≤ w)
    (h : exceedsInventoryVolume v = true) : exceedsInventoryVolume w = true := by
  unfold exceedsInventoryVolume inventoryThreshold at *
  rw [decide_eq_true_iff] at *
  omega

/-- Art. 4(1): exactly 5 dm3 is not "more than 5 dm3". -/
theorem inventory_boundary :
    exceedsInventoryVolume 5000 = false ∧ exceedsInventoryVolume 5001 = true := by decide

/-- Art. 4(1), second sentence: for power capacitors, the volume of a combined set includes all
its separate elements. -/
def combinedSetVolume : List Nat → Nat
  | [] => 0
  | v :: vs => v + combinedSetVolume vs

/-- Helper for Art. 4(1): adding an element never lowers the volume of a combined set. -/
theorem combinedSetVolume_cons (v : Nat) (vs : List Nat) :
    combinedSetVolume vs ≤ combinedSetVolume (v :: vs) := by
  simp only [combinedSetVolume]
  omega

/-- Art. 4(1), counterexample: three elements of 2 dm3 each are each below the threshold, but the
combined set is above it. -/
theorem combined_set_counts :
    exceedsInventoryVolume 2000 = false ∧ exceedsInventoryVolume (combinedSetVolume [2000, 2000, 2000]) = true := by
  decide

/-- Art. 4(1): equipment subject to inventory: equipment containing PCBs with a PCB volume of
more than 5 dm3. -/
def Equipment.subjectToInventory (e : Equipment) : Bool :=
  e.containsPCBs && exceedsInventoryVolume e.pcbVolume

/-- Art. 4(1): the inventory duty is monotone in the PCB volume. -/
theorem subjectToInventory_mono_volume (e : Equipment) {v : Nat} (hv : e.pcbVolume ≤ v)
    (h : e.subjectToInventory = true) : ({ e with pcbVolume := v }).subjectToInventory = true := by
  unfold Equipment.subjectToInventory at *
  simp only [Bool.and_eq_true] at *
  exact ⟨h.1, exceedsInventoryVolume_mono hv h.2⟩

/-- Arts. 2(a) and 4(1): equipment at or below 0,005 % which never contained PCBs is never
subject to inventory, whatever its volume. -/
theorem below_threshold_not_inventoried (e : Equipment) {p : Nat} (hp : e.fluidPpm = some p)
    (h : p ≤ 50) (hc : e.hasContainedPCBs = false) : e.subjectToInventory = false := by
  simp [Equipment.subjectToInventory, below_threshold_not_containing e hp h hc]

/-- Art. 4(3): the items of an inventory. -/
inductive InventoryItem where
  | holderNamesAndAddresses
  | locationAndDescription
  | pcbQuantity
  | treatmentDatesAndTypes
  | declarationDates
  deriving DecidableEq, Repr

/-- Art. 4(3), with the reduction of Art. 4(2) (no third and fourth indents). -/
def inventoryItems (reduced : Bool) : List InventoryItem :=
  if reduced then [.holderNamesAndAddresses, .locationAndDescription, .declarationDates]
  else [.holderNamesAndAddresses, .locationAndDescription, .pcbQuantity,
    .treatmentDatesAndTypes, .declarationDates]

/-- Arts. 4(2) and 4(3): the reduced inventory is part of the full one. -/
theorem reduced_subset_full : ∀ i ∈ inventoryItems true, i ∈ inventoryItems false := by decide

/-- Arts. 4(1) to 4(3): the items required for a piece of equipment; band equipment may use the
reduced inventory (`useReduction`). The reduction does not change who is inventoried. -/
def Equipment.requiredItems (e : Equipment) (useReduction : Bool) : List InventoryItem :=
  if e.subjectToInventory then inventoryItems (e.inBand && useReduction) else []

/-- Arts. 4(2), 4(5) and 9(1)(d): labels named in the Directive. -/
inductive Label where
  /-- Art. 4(5): label of inventoried equipment. -/
  | inventoried
  /-- Art. 4(2): "PCBs contaminated < 0,05 %". -/
  | contaminatedBelow005
  /-- Art. 9(1)(d) and the Annex: decontaminated equipment. -/
  | decontaminatedAnnex
  deriving DecidableEq, Repr

/-- Arts. 4(2) and 4(5): the labels which satisfy the labelling duty of inventoried equipment;
empty when there is no duty. -/
def Equipment.acceptableLabels (e : Equipment) : List Label :=
  if e.subjectToInventory then
    if e.inBand then [.contaminatedBelow005, .inventoried] else [.inventoried]
  else []

/-- Art. 4(5), second sentence: a similar label on the doors of the premises. -/
def Equipment.doorLabelRequired (e : Equipment) : Bool := e.subjectToInventory

/-! ## Decontamination or disposal (Arts. 3, 4(2) and 9) -/

/-- Art. 3: what may be done with each subject: used PCBs are disposed of; PCBs and equipment
are decontaminated or disposed of. -/
inductive Subject where
  | usedPCBs
  | pcbs
  | equipment
  deriving DecidableEq, Repr

/-- Art. 3: the treatment routes. -/
inductive Route where
  | decontamination
  | disposal
  deriving DecidableEq, Repr

/-- Art. 3, first sentence: routes allowed for each subject. -/
def allowedRoutes : Subject → List Route
  | .usedPCBs => [.disposal]
  | .pcbs => [.decontamination, .disposal]
  | .equipment => [.decontamination, .disposal]

/-- Arts. 3, 4(2) and 9(2): the time regime for a piece of equipment. -/
inductive Regime where
  /-- Not equipment containing PCBs: no duty. -/
  | notCovered
  /-- Art. 3, first sentence: as soon as possible, no fixed date. -/
  | asSoonAsPossible
  /-- Art. 3, second sentence: at the latest by the end of 2010. -/
  | byEnd2010
  /-- Arts. 4(2) and 9(2): decontamination under 9(1)(b) to (d) or disposal at the end of its
  useful life. -/
  | endOfUsefulLife
  deriving DecidableEq, Repr

/-- Arts. 3, 4(2) and 9(2): the regime of a piece of equipment. -/
def Equipment.regime (e : Equipment) : Regime :=
  if e.containsPCBs = false then .notCovered
  else if e.inBand then .endOfUsefulLife
  else if e.subjectToInventory then .byEnd2010
  else .asSoonAsPossible

/-- Art. 3: the fixed date of a regime, if any. -/
def Regime.deadline : Regime → Option Date
  | .byEnd2010 => some inventoriedEquipmentDeadline
  | _ => none

/-- Arts. 3 and 9(2): the end-2010 date applies exactly to inventoried equipment outside the
band. -/
theorem regime_byEnd2010_iff (e : Equipment) :
    e.regime = .byEnd2010 ↔ (e.subjectToInventory = true ∧ e.inBand = false) := by
  unfold Equipment.regime Equipment.subjectToInventory
  cases hc : e.containsPCBs <;> cases hb : e.inBand <;>
    cases hv : exceedsInventoryVolume e.pcbVolume <;> simp

/-- Art. 3: the end-2010 date is monotone in the PCB volume (outside the band). -/
theorem byEnd2010_mono_volume (e : Equipment) {v : Nat} (hv : e.pcbVolume ≤ v)
    (h : e.regime = .byEnd2010) : ({ e with pcbVolume := v }).regime = .byEnd2010 := by
  rw [regime_byEnd2010_iff] at *
  exact ⟨subjectToInventory_mono_volume e hv h.1, h.2⟩

/-- Arts. 2(a) and 3: equipment at or below 0,005 % which never contained PCBs is not covered. -/
theorem below_threshold_not_covered (e : Equipment) {p : Nat} (hp : e.fluidPpm = some p)
    (h : p ≤ 50) (hc : e.hasContainedPCBs = false) : e.regime = .notCovered := by
  simp [Equipment.regime, below_threshold_not_containing e hp h hc]

/-- Arts. 3 and 9(2), counterexample: a transformer of 8 dm3 at 0,03 % is inventoried, but has
no end-2010 deadline. -/
theorem band_transformer_inventoried_no_2010 :
    (Equipment.mk .transformer (some 300) false true false 8000).subjectToInventory = true ∧
    (Equipment.mk .transformer (some 300) false true false 8000).regime.deadline = none := by
  decide

/-- Art. 3, non-vacuity: a transformer of 8 dm3 at 0,1 % must be decontaminated or disposed of
by 31 December 2010. -/
theorem high_transformer_2010 :
    (Equipment.mk .transformer (some 1000) true true false 8000).regime.deadline =
      some ⟨2010, 12, 31⟩ := by decide

/-- Arts. 3 and 9(2), counterexample: the regime is not monotone in content. A formerly PCB,
not decontaminated transformer of 9 dm3 at 30 ppm has the end-2010 date; at 300 ppm it has
none. -/
theorem regime_not_monotone_in_content :
    (Equipment.mk .transformer (some 30) true true false 9000).regime = .byEnd2010 ∧
    (Equipment.mk .transformer (some 300) true true false 9000).regime = .endOfUsefulLife := by
  decide

/-- Art. 9(1): transformers containing more than 0,05 % of PCBs. -/
def Equipment.art9_1Applies (e : Equipment) : Bool :=
  e.kind == .transformer && e.containsPCBs &&
    (match e.fluidPpm with
     | some p => classify p == .above005
     | none => false)

/-- Art. 9(1)(a) to (d): a decontamination operation on a transformer. -/
structure TransformerDecontamination where
  /-- Art. 9(1)(a): the level aimed at, in ppm. -/
  targetPpm : Nat
  /-- Art. 9(1)(a): whether no more than 0,005 % is possible. -/
  lowerLevelPossible : Bool
  /-- Art. 9(1)(b): the replacement fluid entails markedly lesser risks. -/
  markedlyLesserRisk : Bool
  /-- Art. 9(1)(c): the replacement does not compromise subsequent disposal. -/
  disposalNotCompromised : Bool
  /-- Art. 9(1)(d): the label is replaced by the Annex label. -/
  annexLabel : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1)(b) to (d), also the conditions of Art. 9(2). -/
def TransformerDecontamination.conditionsBD (d : TransformerDecontamination) : Bool :=
  d.markedlyLesserRisk && d.disposalNotCompromised && d.annexLabel

/-- Art. 9(1)(a) to (d): the objective is less than 0,05 % and, if possible, no more than
0,005 %. -/
def TransformerDecontamination.art9_1Compliant (d : TransformerDecontamination) : Bool :=
  decide (d.targetPpm < transformerThreshold) &&
    (!d.lowerLevelPossible || decide (d.targetPpm ≤ pcbThreshold)) && d.conditionsBD

/-- Art. 9: a decontamination which meets Art. 9(1) also meets Art. 9(2). -/
theorem art9_1_implies_art9_2 (d : TransformerDecontamination) (h : d.art9_1Compliant = true) :
    d.conditionsBD = true := by
  simp only [TransformerDecontamination.art9_1Compliant, Bool.and_eq_true] at h
  exact h.2

/-- Art. 9(1)(a): a target of exactly 0,05 % does not meet the objective. -/
theorem target_500_fails (b c d e : Bool) :
    (TransformerDecontamination.mk 500 b c d e).art9_1Compliant = false := by
  cases b <;> cases c <;> cases d <;> cases e <;> decide

/-! ## Prohibitions and maintenance (Arts. 5 and 7) -/

/-- Arts. 5 and 7: activities regulated by the Directive. -/
inductive Activity where
  /-- Art. 5(1): separation of PCBs from other substances for the purpose of reusing them. -/
  | separationForReuse
  /-- Art. 5(2): topping up of transformers with PCBs. -/
  | toppingUpTransformer
  /-- Art. 5(3): maintenance of a transformer containing PCBs. -/
  | maintenance (dielectricObjective goodWorkingOrder noLeak : Bool)
  /-- Art. 7: incineration of PCBs or used PCBs on ships. -/
  | incinerationOnShip
  deriving DecidableEq, Repr

/-- Arts. 5 and 7: whether an activity is permitted. -/
def permitted : Activity → Bool
  | .separationForReuse => false
  | .toppingUpTransformer => false
  | .maintenance a b c => a && b && c
  | .incinerationOnShip => false

/-- Arts. 5(1), 5(2) and 7: the absolute prohibitions. -/
theorem absolute_prohibitions :
    permitted .separationForReuse = false ∧ permitted .toppingUpTransformer = false ∧
    permitted .incinerationOnShip = false := ⟨rfl, rfl, rfl⟩

/-- Art. 5(3): a leaking transformer may not be maintained. -/
theorem leaking_not_maintained (a b : Bool) : permitted (.maintenance a b false) = false := by
  cases a <;> cases b <;> rfl

/-! ## Transfer, undertakings and methods (Arts. 6 and 8) -/

/-- Art. 6(1): used PCBs and inventoried equipment go as soon as possible to licensed
undertakings. -/
def mustTransferToLicensed (usedPCBs : Bool) (e : Option Equipment) : Bool :=
  usedPCBs || match e with
    | some x => x.subjectToInventory
    | none => false

/-- Art. 6(2): before collection, precautions against fire, keeping away from flammable
products. -/
def fireSafe (keptAwayFromFlammables otherPrecautions : Bool) : Bool :=
  keptAwayFromFlammables && otherPrecautions

/-- Art. 6(3): non-inventoried equipment containing PCBs which is part of other equipment is
removed and collected separately when the latter is taken out of use, recycled or disposed of,
where reasonably practicable. -/
def mustRemoveSeparately (e : Equipment) (partOfOther hostOutOfUse practicable : Bool) : Bool :=
  e.containsPCBs && !e.subjectToInventory && partOfOther && hostOutOfUse && practicable

/-- Art. 8(2): disposal methods. -/
inductive Method where
  /-- Incineration, under Directive 94/67/EC. -/
  | incineration (meetsDir94_67 : Bool)
  /-- Other methods: equivalent environmental safety and best available techniques. -/
  | other (equivalentSafety bestAvailableTechniques : Bool)
  deriving DecidableEq, Repr

/-- Art. 8(1) and (2): an undertaking needs a permit under Art. 9 of Directive 75/442/EEC and an
acceptable method. -/
def undertakingCompliant (permit : Bool) : Method → Bool
  | .incineration ok => permit && ok
  | .other s b => permit && s && b

/-- Art. 8(1): no undertaking operates without a permit. -/
theorem no_permit_not_compliant (m : Method) : undertakingCompliant false m = false := by
  cases m <;> rfl

/-! ## References (Art. 13(2)) -/

/-- Art. 13(2): references to Directive 76/403/EEC in other acts. -/
inductive OldReference where
  /-- Art. 10(1) of Directive 87/101/EEC: "PCBs and PCTs within the meaning of Directive
  76/403/EEC". -/
  | dir87_101_art10_1
  /-- Art. 10(2) of Directive 87/101/EEC: Directive 76/403/EEC. -/
  | dir87_101_art10_2
  /-- Art. 2(j) of Regulation (EEC) No 259/93: Art. 6 of Directive 76/403/EEC. -/
  | reg259_93_art2j
  deriving DecidableEq, Repr

/-- Art. 13(2)(a) to (c): how the old references are construed from 16 September 1996. -/
def OldReference.construedAs : OldReference → String
  | .dir87_101_art10_1 => "PCBs within the meaning of Directive 96/59/EC"
  | .dir87_101_art10_2 => "Directive 96/59/EC"
  | .reg259_93_art2j => "Article 8 of Directive 96/59/EC"

/-- Art. 14 of 31996L0059: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art14Addressees : List String := ["Member States"]

end EuLaw.Environment.PCB

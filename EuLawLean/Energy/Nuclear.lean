import EuLawLean.Time.Reg1182_71

/-!
# Euratom and nuclear acts of the energy chapter

Four Council Regulations, texts retrieved from CELLAR on 10 December 2026:

* Council Regulation (Euratom) No 1493/93 of 8 June 1993 on shipments of radioactive substances
  between Member States, OJ L 148, 19.6.1993, p. 1,
  <http://publications.europa.eu/resource/celex/31993R1493>.
* Council Regulation (Euratom) 2021/100 of 25 January 2021 establishing a dedicated financial
  programme for the decommissioning of nuclear facilities and the management of radioactive
  waste (Kozloduy, Bohunice V1 and the JRC sites), and repealing Regulation (Euratom)
  No 1368/2013, OJ L 34, 1.2.2021, p. 3,
  <http://publications.europa.eu/resource/celex/32021R0100>.
* Council Regulation (EU) 2021/101 of 25 January 2021 establishing the nuclear decommissioning
  assistance programme of the Ignalina nuclear power plant in Lithuania and repealing Regulation
  (EU) No 1369/2013, OJ L 34, 1.2.2021, p. 18,
  <http://publications.europa.eu/resource/celex/32021R0101>.
* Council Regulation (Euratom) 2025/1304 of 23 June 2025 establishing the Research and Training
  Programme of the European Atomic Energy Community for the period 2026-2027 complementing
  Horizon Europe and repealing Regulation (Euratom) 2021/765, OJ L, 2025/1304, 3.7.2025,
  <http://publications.europa.eu/resource/celex/32025R1304>.

## Legal status on 10 December 2026

* All four are flagged in force in CELLAR; none has an amending act, a corrigendum or a
  consolidated version of its own (SPARQL query of 10 December 2026).
* Reg. 1493/93: in force, never amended, but partly spent. Art. 11(2): it "shall cease to apply
  to radioactive waste on 1 January 1994" (waste shipments then went to Directive 92/3/Euratom,
  itself repealed by Directive 2006/117/Euratom, Art. 21, from 25 December 2008). The reference
  Directive 80/836/Euratom (sealed source, activity, exemption levels of its Art. 4(a), (b),
  reporting duty of its Art. 3) was repealed by Directive 96/29/Euratom and that one by
  Directive 2013/59/Euratom (Art. 107), whose correlation table makes the references run to
  2013/59 (sealed source Art. 4(90), exemption values of Annex VII, notification and
  authorisation Arts. 25 to 29). The Art. 6 first return (third quarter 1993) and Art. 8 date
  (1 July 1993) are spent.
* Reg. 2021/100: in force, programme period 1 January 2021 to 31 December 2027 (Art. 1(1)).
  Correction to the task brief: 2021/100 is the Euratom regulation and covers Kozloduy (BG),
  Bohunice V1 (SK) and the JRC sites; Ignalina is the separate Reg. (EU) 2021/101.
* Reg. 2021/101: in force, same period; correction: it is an EU (not Euratom) regulation, based
  on Art. 3 of Protocol No 4 to the 2003 Act of Accession, and Ignalina only. The JRC
  programme sits in 2021/100.
* Reg. 2025/1304: the 2026-2027 Euratom Research and Training Programme (Art. 7 Euratom
  Treaty), in force since its publication on 3 July 2025 (Art. 20), programme period 2026-2027;
  it repealed Reg. (Euratom) 2021/765 with effect from 1 January 2026 (Art. 18). CELLAR shows
  two records for its work, one with an end-of-validity date of 3 July 2030 and one open-ended;
  the Regulation itself sets no expiry date (the programme period ends 31 December 2027).
* Pending, not modelled: the Commission proposals of July 2025 for the 2028-2034 MFF, which
  would fold Euratom research into a new Euratom programme complementing FP10 and continue
  decommissioning funding; still in negotiation in 2026.

## Provisions modelled

Reg. 1493/93: scope (Art. 1, with the 1 January 1994 waste cut-off of Art. 11(2)); prior
declaration duty for sealed sources and waste (Art. 4(1)); procedure via the authority's stamp
(Art. 4(2)); multi-shipment declarations and their three-year validity (Art. 5); quarterly
returns 21 days after each calendar quarter with their contents (Art. 6); dates (Arts. 8, 11).

Reg. 2021/100: period, envelope EUR 466 000 000 and its split 63 / 55 / 348 million (Art. 4(1),
(2)); redistribution after evaluation, total preserved (Art. 4(3)); Union co-financing caps
50 % for Kozloduy and Bohunice, 100 % for dissemination (Art. 8); JRC sites and their host
Member States, voluntary liability transfer (Art. 3(3)); deep geological disposal excluded for
Kozloduy and Bohunice, included for the JRC (Annexes I to III, point 3); release-from-control
targets (Annexes I and II, point 1(c)); evaluation deadlines (Art. 11); dates (Art. 17).

Reg. 2021/101: period, envelope EUR 552 000 000 (Art. 4); Union co-financing cap 86 %,
dissemination 100 % funded through the JRC programme of 2021/100 (Arts. 5(2), 8); work
breakdown items P.0 to P.5 and their priorities (Annex I, points 3 to 5); graphite-core timing
(Annex I, point 2(b)); deep geological disposal excluded (Annex I, point 7); evaluations.

Reg. 2025/1304: period, envelope EUR 598 346 804 and its split (Art. 4(1), (2)), fixed JRC
amount, 6 % ceiling on administrative expenses of indirect actions (Art. 4(3)), eligibility of
costs from 1 January 2026 (Art. 4(6)); association of third countries and exclusion of parts
(Art. 5); IPR derogations (Art. 9(3), (4)); cumulative funding and Seal of Excellence
(Art. 10(3), (4)); final evaluation (Art. 14(2)); audits within two years of the balance
(Art. 15(5)); committee configurations and reimbursement (Art. 16(2)); repeal and transition
(Arts. 18, 19).

## Arithmetic and assumptions

* Amounts are natural numbers of euros; rates in basis points (1 % = 100 bp). A rate applied
  to a cost is rounded down. Minimum or maximum shares are checked without division.
* Activities in becquerels are natural numbers; the exemption-level comparison of Art. 1(1) is
  an input (it depends on the radionuclide table of Annex VII to Directive 2013/59).
* Time limits follow Reg. 1182/71 (it applies to Council acts under the Euratom Treaty). The
  Art. 6 return period of 21 days is extended by Art. 3(4) when it ends on a holiday or weekend
  (holidays are an input list). Validity and evaluation periods use Art. 3(2)(c) without the
  Art. 3(4) extension, as they are not periods for a party to act (for the Art. 5(2) validity,
  this is the strict reading: a shipment on the extended day would not be covered).
* "No later than four years after the start of the period" (Art. 11(2) of 2021/100 and
  2021/101) is 1 January 2025; "five years after the end" (Art. 11(3)) is 31 December 2032.
* The JRC programme of 2021/100 has no Art. 8 rate: the JRC sites are the Commission's own
  installations and Art. 3(3), second subparagraph, requires all their decommissioning and
  storage costs to be paid by the Union; that is modelled as a 100 % Union rate.

Not modelled: the narrative objectives and the indicators of the annexes (only named), the
committee procedure under Reg. 182/2011, information and publicity, the general rules for
participation of Horizon Europe Reg. 2021/695 incorporated by Art. 9(2) of 2025/1304.
-/

namespace EuLaw.Energy.Nuclear

open EuLaw.Time

/-! ## Common helpers -/

/-- `rate` basis points of `x`, rounded down. -/
def bpOf (x rate : Nat) : Nat := x * rate / 10000

/-- A share of at most `rate` bp never exceeds the whole when `rate ≤ 10000`. -/
theorem bpOf_le (x rate : Nat) (h : rate ≤ 10000) : bpOf x rate ≤ x := by
  unfold bpOf
  have : x * rate ≤ x * 10000 := Nat.mul_le_mul_left x h
  exact (Nat.div_le_iff_le_mul_add_pred (by decide)).2 (by omega)

/-- Sum of a list of naturals. -/
def sumL : List Nat → Nat
  | [] => 0
  | a :: l => a + sumL l

/-- Largest element of a list of naturals (0 for the empty list). -/
def maxL : List Nat → Nat
  | [] => 0
  | a :: l => max a (maxL l)

/-- The largest element is at most the sum. -/
theorem maxL_le_sumL : ∀ l : List Nat, maxL l ≤ sumL l
  | [] => Nat.le_refl 0
  | a :: l => by
    have := maxL_le_sumL l
    simp only [maxL, sumL]
    omega

/-- The sum is at most the number of elements times the largest element. -/
theorem sumL_le_length_mul_maxL : ∀ l : List Nat, sumL l ≤ l.length * maxL l
  | [] => Nat.le_refl 0
  | a :: l => by
    have ih := sumL_le_length_mul_maxL l
    simp only [sumL, maxL, List.length_cons]
    have h1 : l.length * maxL l ≤ l.length * max a (maxL l) :=
      Nat.mul_le_mul_left _ (Nat.le_max_right _ _)
    have h2 : a ≤ max a (maxL l) := Nat.le_max_left _ _
    rw [Nat.succ_mul]
    omega

/-! ## Regulation (Euratom) No 1493/93: shipments of radioactive substances -/

namespace Shipments

/-- The kinds of radioactive substance the Regulation distinguishes (Art. 2). -/
inductive Substance where
  /-- A sealed source within the meaning of the basic safety standards (now Art. 4(90) of
      Directive 2013/59/Euratom). -/
  | sealedSource
  /-- Art. 2: "other relevant source", a non-sealed radioactive substance intended for use of
      its radiation in medical, veterinary, industrial, commercial, research or agricultural
      applications. -/
  | otherRelevantSource
  /-- Radioactive waste within the meaning of Directive 92/3/Euratom. -/
  | radioactiveWaste
  /-- Nuclear materials: special fissile materials, source materials and ores (Art. 197
      Euratom Treaty). -/
  | nuclearMaterial
  deriving DecidableEq, Repr

/-- Publication in the OJ: 19 June 1993. -/
def publication : Date := ⟨1993, 6, 19⟩

/-- Art. 11(1): entry into force on the 20th day following publication: 9 July 1993. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 11(2): the Regulation ceases to apply to radioactive waste on 1 January 1994. -/
def wasteCutOff : Date := ⟨1994, 1, 1⟩

/-- Art. 8: Member States had to name their competent authorities by 1 July 1993. -/
def authoritiesDeadline : Date := ⟨1993, 7, 1⟩

/-- A shipment as seen by the Regulation. -/
structure Shipment where
  substance : Substance
  /-- Shipped from one Member State to another (Art. 1(1)). -/
  betweenMemberStates : Bool
  /-- Quantities and concentrations exceed the exemption levels (Art. 1(1), now Annex VII to
      Directive 2013/59/Euratom). Relevant for sealed and other relevant sources. -/
  aboveExemption : Bool
  date : Date
  deriving DecidableEq, Repr

/-- Art. 1(1) with Art. 11(2): the Regulation applies to intra-Community shipments of sealed
    and other relevant sources above the exemption levels, and to radioactive waste only before
    1 January 1994. Nuclear materials are left to national controls (Art. 1(2)). -/
def inScope (s : Shipment) : Bool :=
  s.betweenMemberStates &&
    match s.substance with
    | .sealedSource | .otherRelevantSource => s.aboveExemption
    | .radioactiveWaste => decide (s.date < wasteCutOff)
    | .nuclearMaterial => false

/-- Art. 4(1): a prior written declaration of the consignee is needed for sealed sources and
    radioactive waste (not for other relevant sources). -/
def needsPriorDeclaration (s : Shipment) : Bool :=
  inScope s && (s.substance == .sealedSource || s.substance == .radioactiveWaste)

/-- Art. 6: the quarterly return covers sealed sources, other relevant sources and waste. -/
def needsQuarterlyReturn (s : Shipment) : Bool := inScope s

/-- Stages of the Art. 4(2) procedure: the consignee sends the declaration to the competent
    authority of the Member State of destination, which stamps it, then the consignee sends it
    to the holder. -/
inductive DeclStage where
  | drafted
  | sentToAuthority
  | stamped
  | receivedByHolder
  deriving DecidableEq, Repr

/-- The only allowed step of the Art. 4(2) procedure from each stage. -/
def DeclStage.next : DeclStage → Option DeclStage
  | .drafted => some .sentToAuthority
  | .sentToAuthority => some .stamped
  | .stamped => some .receivedByHolder
  | .receivedByHolder => none

/-- A declaration (Annex I for sealed sources, Annex II for waste), possibly covering several
    shipments (Art. 5(1)). -/
structure Declaration where
  stage : DeclStage
  /-- Date of stamping by the competent authority (Art. 4(2)). -/
  stampDate : Date
  substance : Substance
  /-- Highest activity set out in the declaration, in Bq. -/
  maxActivity : Nat
  holder : Nat
  consignee : Nat
  authorities : List Nat
  deriving Repr

/-- A planned shipment under a declaration. -/
structure Planned where
  substance : Substance
  /-- Essentially the same physical and chemical characteristics as declared (Art. 5(1),
      first indent): an input. -/
  sameCharacteristics : Bool
  activity : Nat
  holder : Nat
  consignee : Nat
  authorities : List Nat
  date : Date
  deriving Repr

/-- Art. 5(2): a declaration is valid for not more than three years from stamping; this is the
    last day of validity (Reg. 1182/71 Art. 3(2)(c), no Art. 3(4) extension). -/
def validUntil (d : Declaration) : Date :=
  Date.ofDays ((Reg1182_71.Period.years 3).lastDay d.stampDate)

/-- Art. 4 and 5: the declaration covers the planned shipment when it has been stamped and
    returned to the holder, the shipment falls within the three conditions of Art. 5(1) and
    takes place within the validity period of Art. 5(2). -/
def covers (d : Declaration) (p : Planned) : Bool :=
  d.stage == .receivedByHolder &&
  p.substance == d.substance &&
  p.sameCharacteristics &&
  decide (p.activity ≤ d.maxActivity) &&
  p.holder == d.holder && p.consignee == d.consignee && p.authorities == d.authorities &&
  decide (d.stampDate ≤ p.date) && decide (p.date ≤ validUntil d)

/-- A declaration still with the authority, or not yet back with the holder, never covers a
    shipment (Art. 4(2)). -/
theorem not_covers_before_holder (d : Declaration) (p : Planned)
    (h : d.stage ≠ .receivedByHolder) : covers d p = false := by
  unfold covers
  have : (d.stage == .receivedByHolder) = false := by simp [h]
  simp [this]

/-- Art. 5(1), second indent: a shipment above the declared activity is not covered. -/
theorem not_covers_above_activity (d : Declaration) (p : Planned)
    (h : d.maxActivity < p.activity) : covers d p = false := by
  unfold covers
  have : decide (p.activity ≤ d.maxActivity) = false := by simp; omega
  simp [this]

/-- Art. 5(1), third indent: a different consignee needs a new declaration. -/
theorem not_covers_other_consignee (d : Declaration) (p : Planned)
    (h : p.consignee ≠ d.consignee) : covers d p = false := by
  unfold covers
  have : (p.consignee == d.consignee) = false := by simp [h]
  simp [this]

/-- A shipment may lawfully start when it needs no prior declaration, or one of the holder's
    declarations covers it. -/
def mayShip (s : Shipment) (p : Planned) (decls : List Declaration) : Bool :=
  !needsPriorDeclaration s || decls.any (fun d => covers d p)

/-- Without any declaration, a sealed source within the scope cannot be shipped. -/
theorem sealed_needs_declaration (s : Shipment) (p : Planned)
    (hs : s.substance = .sealedSource) (hb : s.betweenMemberStates = true)
    (ha : s.aboveExemption = true) : mayShip s p [] = false := by
  simp [mayShip, needsPriorDeclaration, inScope, hs, hb, ha]

/-- After 1 January 1994 the Regulation no longer applies to radioactive waste
    (Art. 11(2)). -/
theorem waste_out_of_scope_from_1994 (s : Shipment) (hs : s.substance = .radioactiveWaste)
    (hd : wasteCutOff ≤ s.date) : inScope s = false := by
  have : ¬ s.date < wasteCutOff := fun h => absurd hd (Nat.not_le.2 h)
  simp [inScope, hs, this]

/-- Nuclear materials are never within Arts. 4 to 6 (Art. 1(2)). -/
theorem nuclear_material_out_of_scope (s : Shipment) (hs : s.substance = .nuclearMaterial) :
    inScope s = false := by
  simp [inScope, hs]

/-- Other relevant sources need no prior declaration, only the quarterly return. -/
theorem other_source_no_declaration (s : Shipment) (hs : s.substance = .otherRelevantSource) :
    needsPriorDeclaration s = false := by
  simp [needsPriorDeclaration, hs]

/-! ### Art. 6: quarterly returns -/

/-- The calendar quarter (1 to 4) of a date. -/
def quarterOf (d : Date) : Nat := (d.month - 1) / 3 + 1

/-- The last day of quarter `q` of year `y`. -/
def quarterEnd (y q : Nat) : Date :=
  match q with
  | 1 => ⟨y, 3, 31⟩
  | 2 => ⟨y, 6, 30⟩
  | 3 => ⟨y, 9, 30⟩
  | _ => ⟨y, 12, 31⟩

/-- Art. 6: the return for quarter `q` of year `y` is due within 21 days of the end of the
    quarter (Reg. 1182/71 Art. 3, extended to the next working day). -/
def returnDeadline (hol : List Date) (y q : Nat) : Date :=
  Reg1182_71.periodEndDate hol (quarterEnd y q) (.days 21)

/-- The return covering a shipment made on date `d`. -/
def returnDeadlineFor (hol : List Date) (d : Date) : Date :=
  returnDeadline hol d.year (quarterOf d)

/-- Art. 6, last sentence: the first return covered 1 July to 30 September 1993. A quarter is
    subject to returns when it is not earlier than the third quarter of 1993. -/
def returnsApply (y q : Nat) : Bool := decide (1993 * 4 + 3 ≤ y * 4 + q)

/-- The return is never due earlier than 21 days after the end of the quarter. -/
theorem returnDeadline_ge (hol : List Date) (y q : Nat) :
    (quarterEnd y q).toDays + 21 ≤ (returnDeadline hol y q).toDays := by
  unfold returnDeadline Reg1182_71.periodEndDate
  rw [Date.toDays_ofDays]
  exact Reg1182_71.days_le_periodEnd hol _ 21

/-- One delivery reported in a return (Art. 6, first to fourth indents). -/
structure Delivery where
  consignee : Nat
  /-- Radionuclide, as an identifier. -/
  nuclide : Nat
  /-- Activity delivered, in Bq. -/
  activity : Nat
  kind : Substance
  deriving Repr

/-- The activities delivered to `c` of radionuclide `n`. -/
def activities (ds : List Delivery) (c n : Nat) : List Nat :=
  (ds.filter (fun d => d.consignee == c && d.nuclide == n)).map (·.activity)

/-- Art. 6, second indent: total activity per radionuclide delivered to each consignee. -/
def totalActivity (ds : List Delivery) (c n : Nat) : Nat := sumL (activities ds c n)

/-- Art. 6, second indent: number of such deliveries. -/
def deliveryCount (ds : List Delivery) (c n : Nat) : Nat := (activities ds c n).length

/-- Art. 6, third indent: highest single quantity of each radionuclide to each consignee. -/
def highestSingle (ds : List Delivery) (c n : Nat) : Nat := maxL (activities ds c n)

/-- Consistency of a return: the highest single quantity is at most the total. -/
theorem highest_le_total (ds : List Delivery) (c n : Nat) :
    highestSingle ds c n ≤ totalActivity ds c n := maxL_le_sumL _

/-- Consistency of a return: the total is at most the number of deliveries times the highest
    single quantity, so an authority can check the three figures against each other. -/
theorem total_le_count_mul_highest (ds : List Delivery) (c n : Nat) :
    totalActivity ds c n ≤ deliveryCount ds c n * highestSingle ds c n :=
  sumL_le_length_mul_maxL _

/-- Art. 8 set a date before the Regulation even entered into force (Art. 11(1)). -/
theorem authoritiesDeadline_before_entry : authoritiesDeadline < entryIntoForce := by decide

end Shipments

/-! ## Regulation (Euratom) 2021/100: Kozloduy, Bohunice and JRC decommissioning -/

namespace Decommissioning

/-- Art. 1(1): programme start. -/
def periodStart : Date := ⟨2021, 1, 1⟩
/-- Art. 1(1): programme end. -/
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Whether a date lies in the programme period. -/
def inPeriod (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ periodEnd)

/-- Art. 17: published 1 February 2021, in force on the twentieth day following (21 February
    2021), applicable from 1 January 2021. -/
def publication : Date := ⟨2021, 2, 1⟩
def entryIntoForce : Date := publication.addDays 20
def application : Date := periodStart

/-- The three parts of the programme (Art. 2(3) to (5)). -/
inductive Part where
  | kozloduy
  | bohunice
  | jrc
  deriving DecidableEq, Repr

/-- Member States. -/
inductive MS where
  | BG | SK | BE | DE | IT | NL | LT | other
  deriving DecidableEq, Repr

/-- JRC sites (Art. 1(1)(b), Art. 2(5)). -/
inductive JrcSite where
  | geel | karlsruhe | ispra | petten
  deriving DecidableEq, Repr

/-- Host Member State of each JRC site. -/
def JrcSite.host : JrcSite → MS
  | .geel => .BE
  | .karlsruhe => .DE
  | .ispra => .IT
  | .petten => .NL

/-- The Member State providing the remaining co-financing (Art. 8): Bulgaria for Kozloduy,
    Slovakia for Bohunice; none for the JRC. -/
def coFinancer : Part → Option MS
  | .kozloduy => some .BG
  | .bohunice => some .SK
  | .jrc => none

/-- Art. 4(1): envelope, EUR, current prices. -/
def envelope : Nat := 466000000

/-- Art. 4(2): the distribution among the three parts. -/
def allocation : Part → Nat
  | .kozloduy => 63000000
  | .bohunice => 55000000
  | .jrc => 348000000

/-- Art. 4(2): the three amounts add up to the envelope of Art. 4(1). -/
theorem allocation_sum :
    allocation .kozloduy + allocation .bohunice + allocation .jrc = envelope := by decide

/-- The JRC part is about three quarters of the envelope (74,68 %), more than both national
    programmes together. -/
theorem jrc_majority : allocation .kozloduy + allocation .bohunice < allocation .jrc := by decide

/-- An allocation among the three parts. -/
structure Split where
  kozloduy : Nat
  bohunice : Nat
  jrc : Nat
  deriving DecidableEq, Repr

/-- The split of Art. 4(2). -/
def initialSplit : Split := ⟨allocation .kozloduy, allocation .bohunice, allocation .jrc⟩

/-- Art. 4(3): funds may be redistributed among the activities only after the evaluations of
    Art. 11, and the envelope stays the same. -/
def redistributionAllowed (evaluated : Bool) (old new : Split) : Bool :=
  (new.kozloduy + new.bohunice + new.jrc == old.kozloduy + old.bohunice + old.jrc) &&
  (new == old || evaluated)

/-- Before an evaluation, the split cannot change. -/
theorem no_redistribution_before_evaluation (old new : Split)
    (h : redistributionAllowed false old new = true) : new = old := by
  simp [redistributionAllowed] at h
  exact h.2

/-- Any allowed redistribution keeps the total of the envelope. -/
theorem redistribution_keeps_envelope (e : Bool) (new : Split)
    (h : redistributionAllowed e initialSplit new = true) :
    new.kozloduy + new.bohunice + new.jrc = envelope := by
  simp [redistributionAllowed] at h
  have := h.1
  simp [initialSplit, allocation, envelope] at this ⊢
  omega

/-- Art. 8: maximum Union co-financing rate, in bp. 50 % for Kozloduy and Bohunice; the JRC
    part is fully Union-funded (Art. 3(3), second subparagraph). -/
def maxUnionRate : Part → Nat
  | .kozloduy => 5000
  | .bohunice => 5000
  | .jrc => 10000

/-- Art. 8, last sentence: knowledge dissemination activities (Art. 5) are funded at 100 %. -/
def disseminationRate : Nat := 10000

/-- Maximum Union contribution to eligible costs `cost` of part `p`; dissemination at 100 %. -/
def maxUnionContribution (p : Part) (dissemination : Bool) (cost : Nat) : Nat :=
  if dissemination then bpOf cost disseminationRate else bpOf cost (maxUnionRate p)

/-- The national (or other) remainder. -/
def remainder (p : Part) (dissemination : Bool) (cost : Nat) : Nat :=
  cost - maxUnionContribution p dissemination cost

/-- For Kozloduy and Bohunice, Bulgaria and Slovakia bear at least as much as the Union. -/
theorem national_at_least_union (p : Part) (hp : p ≠ .jrc) (cost : Nat) :
    maxUnionContribution p false cost ≤ remainder p false cost := by
  unfold remainder maxUnionContribution bpOf
  cases p with
  | jrc => exact absurd rfl hp
  | kozloduy | bohunice =>
    simp only [maxUnionRate, Bool.false_eq_true, ite_false]
    omega

/-- Dissemination is fully Union-funded: nothing remains for the Member State. -/
theorem dissemination_fully_funded (p : Part) (cost : Nat) :
    remainder p true cost = 0 := by
  simp [remainder, maxUnionContribution, bpOf, disseminationRate]

/-- The Union contribution never exceeds the eligible cost. -/
theorem contribution_le_cost (p : Part) (d : Bool) (cost : Nat) :
    maxUnionContribution p d cost ≤ cost := by
  unfold maxUnionContribution
  split
  · exact bpOf_le _ _ (by decide)
  · cases p <;> exact bpOf_le _ _ (by decide)

/-- Activities, for the eligibility rule of Art. 7 and point 3 of the Annexes. -/
inductive Activity where
  | dismantling
  | wasteManagement
  | releaseFromControl
  /-- Disposal in a deep geological repository and its preparation. -/
  | deepGeologicalDisposal
  | dissemination
  | humanResources
  | liabilityTransferPreparation
  | unrelated
  deriving DecidableEq, Repr

/-- Art. 7 with Annexes I to III, point 3: deep geological disposal is excluded for Kozloduy
    and Bohunice but included for the JRC (as required by Directive 2011/70/Euratom); the
    preparation of a transfer of liabilities is a JRC objective only (Art. 3(3)(b)); unrelated
    activities are never eligible. -/
def eligible (p : Part) : Activity → Bool
  | .deepGeologicalDisposal => p == .jrc
  | .liabilityTransferPreparation => p == .jrc
  | .humanResources => p != .jrc
  | .unrelated => false
  | _ => true

/-- Deep geological disposal is never funded at the Kozloduy or Bohunice plant. -/
theorem no_dgr_for_national (p : Part) (hp : p ≠ .jrc) :
    eligible p .deepGeologicalDisposal = false := by
  cases p <;> simp_all [eligible]

/-- Art. 3(3), second subparagraph: the transfer of JRC liabilities to the host Member State is
    never imposed; it needs a bilateral agreement in which the Union pays all costs. -/
def liabilityTransferLawful (agreementConcluded unionPaysAllCosts : Bool) : Bool :=
  agreementConcluded && unionPaysAllCosts

/-- Annex I, point 1(c), and Annex II, point 1(c): target dates for the release of the
    facilities from regulatory control (end of 2030 for Kozloduy, 2025 for Bohunice). Read as
    the last day of the year. -/
def releaseTarget : Part → Option Date
  | .kozloduy => some ⟨2030, 12, 31⟩
  | .bohunice => some ⟨2025, 12, 31⟩
  | .jrc => none

/-- On 10 December 2026, only the Bohunice release target has passed. -/
theorem release_targets_2026 :
    (releaseTarget .bohunice).map (fun d => decide (d < ⟨2026, 12, 10⟩)) = some true ∧
    (releaseTarget .kozloduy).map (fun d => decide (d < ⟨2026, 12, 10⟩)) = some false := by decide

/-- Art. 11(2): interim evaluation no later than four years after the start: 1 January 2025. -/
def interimDeadline : Date := Date.ofDays ((Reg1182_71.Period.years 4).lastDay periodStart)

/-- Art. 11(3): final evaluation no later than five years after the end: 31 December 2032. -/
def finalDeadline : Date := Date.ofDays ((Reg1182_71.Period.years 5).lastDay periodEnd)

/-- Art. 16(3): appropriations may be entered beyond 2027 for activities not completed by
    31 December 2027. -/
def mayEnterBeyond2027 (notCompleted : Bool) (budgetYear : Nat) : Bool :=
  budgetYear ≤ 2027 || notCompleted

/-- Art. 15 and 16(1): Reg. 1368/2013 is repealed, but still governs activities initiated
    under it until their closure. -/
def governingRegulation (initiatedUnderOld : Bool) : String :=
  if initiatedUnderOld then "Regulation (Euratom) No 1368/2013" else "Regulation (Euratom) 2021/100"

end Decommissioning

/-! ## Regulation (EU) 2021/101: Ignalina -/

namespace Ignalina

/-- Art. 1(1): programme period. -/
def periodStart : Date := ⟨2021, 1, 1⟩
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 4(1): envelope, EUR, current prices. -/
def envelope : Nat := 552000000

/-- Art. 8, second subparagraph: overall maximum Union co-financing rate 86 %. -/
def maxUnionRate : Nat := 8600

/-- Art. 8: dissemination (Art. 5) funded at 100 %. -/
def disseminationRate : Nat := 10000

/-- Art. 5(2): dissemination activities are financed under the JRC decommissioning and waste
    management programme of Reg. (Euratom) 2021/100, not from the Ignalina envelope. -/
def disseminationFundedBy : Decommissioning.Part := .jrc

/-- Maximum Union contribution to eligible costs. -/
def maxUnionContribution (dissemination : Bool) (cost : Nat) : Nat :=
  bpOf cost (if dissemination then disseminationRate else maxUnionRate)

/-- At least 14 % of the eligible cost of a non-dissemination activity comes from Lithuania or
    sources other than the Union budget. -/
theorem lithuania_at_least_14 (cost : Nat) :
    14 * cost ≤ 100 * (cost - maxUnionContribution false cost) := by
  unfold maxUnionContribution bpOf maxUnionRate
  simp only [Bool.false_eq_true, ite_false]
  omega

/-- Ignalina's Union cap is higher than that of Kozloduy and Bohunice. -/
theorem rate_higher_than_bg_sk :
    Decommissioning.maxUnionRate .kozloduy < maxUnionRate ∧
    Decommissioning.maxUnionRate .bohunice < maxUnionRate := by decide

/-- Total EU decommissioning funding of 2021-2027 under the two Regulations: EUR 1 018 million. -/
theorem total_decommissioning : Decommissioning.envelope + envelope = 1018000000 := by decide

/-- Annex I, point 3: first-level items of the work breakdown structure. -/
inductive Item where
  | P0 | P1 | P2 | P3 | P4 | P5
  deriving DecidableEq, Repr

/-- Annex I, point 5, Table 1: priorities (1 = I, highest). -/
def priority : Item → Nat
  | .P0 => 2
  | .P1 => 1
  | .P2 => 1
  | .P3 => 2
  | .P4 => 1
  | .P5 => 3

/-- Annex I, point 4: key safety challenges are tackled under P.1, P.2 and P.4. -/
def keySafety (i : Item) : Bool := i == .P1 || i == .P2 || i == .P4

/-- Table 1 is consistent with point 4: an item has priority I exactly when it carries key
    safety challenges. -/
theorem priority_one_iff_key (i : Item) : priority i = 1 ↔ keySafety i = true := by
  cases i <;> decide

/-- Annex I, point 2(b): the design for dismantling the graphite cores is to be accomplished
    before 2027; actual dismantling is scheduled after 2027 and so is outside the 2021-2027
    envelope's objectives. -/
def graphiteDesignDeadline : Date := ⟨2026, 12, 31⟩

/-- Annex I, point 7: deep geological disposal and its preparation are excluded. -/
def eligible : Decommissioning.Activity → Bool
  | .deepGeologicalDisposal => false
  | .liabilityTransferPreparation => false
  | .unrelated => false
  | _ => true

/-- Art. 11: interim evaluation by 1 January 2025, final by 31 December 2032. -/
def interimDeadline : Date := Date.ofDays ((Reg1182_71.Period.years 4).lastDay periodStart)
def finalDeadline : Date := Date.ofDays ((Reg1182_71.Period.years 5).lastDay periodEnd)

end Ignalina

/-! ## Regulation (Euratom) 2025/1304: Euratom Research and Training Programme 2026-2027 -/

namespace EuratomResearch

/-- Art. 1: programme period. -/
def periodStart : Date := ⟨2026, 1, 1⟩
def periodEnd : Date := ⟨2027, 12, 31⟩

def inPeriod (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ periodEnd)

/-- Art. 20: entry into force on the day of publication, 3 July 2025. -/
def entryIntoForce : Date := ⟨2025, 7, 3⟩

/-- Art. 18: Reg. (Euratom) 2021/765 repealed with effect from 1 January 2026. -/
def repealOf2021_765 : Date := ⟨2026, 1, 1⟩

/-- Art. 4(1): envelope, EUR, current prices. -/
def envelope : Nat := 598346804

/-- Art. 4(2) budget lines. -/
inductive Line where
  /-- Indirect actions in fusion research and development. -/
  | fusion
  /-- Indirect actions in nuclear fission, safety and radiation protection. -/
  | fission
  /-- Direct actions of the JRC. -/
  | jrc
  deriving DecidableEq, Repr

/-- Art. 4(2): indicative distribution. -/
def indicative : Line → Nat
  | .fusion => 252532225
  | .fission => 115339356
  | .jrc => 230475223

/-- Art. 4(2): the distribution adds up to the envelope exactly. -/
theorem indicative_sum :
    indicative .fusion + indicative .fission + indicative .jrc = envelope := by decide

/-- Fusion receives more than fission and more than the JRC. -/
theorem fusion_largest :
    indicative .fission < indicative .fusion ∧ indicative .jrc < indicative .fusion := by decide

/-- Indirect actions: fusion plus fission. -/
def indirectTotal : Nat := indicative .fusion + indicative .fission

/-- An actual distribution. -/
structure Distribution where
  fusion : Nat
  fission : Nat
  jrc : Nat
  deriving DecidableEq, Repr

/-- Art. 4(2), second subparagraph: the Commission may move money between fusion and fission
    (the figures are indicative) but may not deviate from the JRC amount. -/
def lawfulDistribution (d : Distribution) : Bool :=
  d.fusion + d.fission + d.jrc == envelope && d.jrc == indicative .jrc

/-- A lawful distribution always leaves exactly the indicative indirect total for fusion and
    fission together. -/
theorem lawful_indirect_fixed (d : Distribution) (h : lawfulDistribution d = true) :
    d.fusion + d.fission = indirectTotal := by
  simp [lawfulDistribution] at h
  simp [indirectTotal, indicative, envelope] at h ⊢
  omega

/-- Art. 4(3): administrative expenses related to indirect actions may not exceed 6 % of the
    amount distributed to indirect actions. -/
def adminWithinCap (indirect admin : Nat) : Bool := decide (100 * admin ≤ 6 * indirect)

/-- The ceiling, rounded down, for the indicative indirect amount: EUR 22 072 294. -/
def adminCap : Nat := 6 * indirectTotal / 100

theorem adminCap_value : adminCap = 22072294 := by decide

theorem adminCap_within : adminWithinCap indirectTotal adminCap = true := by decide

theorem adminCap_max : adminWithinCap indirectTotal (adminCap + 1) = false := by decide

/-- Art. 4(6): costs of actions under the first work programme may be eligible from 1 January
    2026. -/
def costEligibleFrom : Date := periodStart

/-- Art. 4(4): appropriations beyond 2027 only for actions not completed by 31 December 2027. -/
def mayEnterBeyond2027 (notCompleted : Bool) (budgetYear : Nat) : Bool :=
  budgetYear ≤ 2027 || notCompleted

/-- Categories of third countries open to association (Art. 5(1)). -/
inductive ThirdCountry where
  /-- Acceding countries, candidate countries and potential candidates. -/
  | candidate
  /-- European Neighbourhood Policy countries. -/
  | neighbourhood
  /-- Other third countries and territories meeting the Art. 5(1)(c) criteria. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5(1)(c): the three criteria for other third countries. -/
structure OtherCriteria where
  goodSTICapacity : Bool
  openMarketDemocracy : Bool
  wellBeingPolicies : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): the four conditions of the specific agreement for other third countries. -/
structure AgreementTerms where
  fairBalance : Bool
  conditionsAndContributions : Bool
  noDecisionalPower : Bool
  financialInterestsProtected : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1) and (2): whether a third country can be associated. Categories (a) and (b) follow
    their framework agreements (an input); category (c) needs the three criteria and the four
    agreement conditions. -/
def mayAssociate (c : ThirdCountry) (frameworkOk : Bool) (crit : OtherCriteria)
    (t : AgreementTerms) : Bool :=
  match c with
  | .candidate | .neighbourhood => frameworkOk
  | .other =>
    crit.goodSTICapacity && crit.openMarketDemocracy && crit.wellBeingPolicies &&
    t.fairBalance && t.conditionsAndContributions && t.noDecisionalPower &&
    t.financialInterestsProtected

/-- An agreement that gives the third country a decisional power is excluded. -/
theorem no_association_with_decisional_power (frameworkOk : Bool) (crit : OtherCriteria)
    (t : AgreementTerms) (h : t.noDecisionalPower = false) :
    mayAssociate .other frameworkOk crit t = false := by
  simp [mayAssociate, h]

/-- Art. 5(3): parts of the programme may be excluded from an association agreement, except for
    acceding, candidate and potential candidate countries. -/
def partsMayBeExcluded (c : ThirdCountry) : Bool := c != .candidate

/-- Art. 9(3): objection right against transfers of ownership and exclusive licences, which may
    be extended to non-exclusive licences (derogation from Art. 40(4) of Reg. 2021/695). -/
inductive Exploitation where
  | ownershipTransfer
  | exclusiveLicence
  | nonExclusiveLicence
  deriving DecidableEq, Repr

def objectionPossible (extendedToNonExclusive : Bool) : Exploitation → Bool
  | .ownershipTransfer | .exclusiveLicence => true
  | .nonExclusiveLicence => extendedToNonExclusive

/-- Art. 9(4): bodies with royalty-free access to results. -/
inductive Requester where
  | communityInstitution
  | fundingBody
  | fusionForEnergy
  | other
  deriving DecidableEq, Repr

/-- Art. 9(4): royalty-free access for Community institutions, funding bodies and Fusion for
    Energy, for policy and programme purposes, limited to non-commercial and non-competitive
    use. -/
def royaltyFreeAccess (r : Requester) (policyPurpose commercialUse : Bool) : Bool :=
  r != .other && policyPurpose && !commercialUse

/-- Commercial use never gets royalty-free access. -/
theorem no_free_commercial_access (r : Requester) (p : Bool) :
    royaltyFreeAccess r p true = false := by
  simp [royaltyFreeAccess]

/-- Art. 10(3): cumulative funding is allowed only when the contributions do not cover the same
    costs and their sum does not exceed the total eligible costs. -/
def cumulativeOk (sameCosts : Bool) (contributions : List Nat) (eligibleCosts : Nat) : Bool :=
  !sameCosts && decide (sumL contributions ≤ eligibleCosts)

/-- Art. 10(4): Seal of Excellence: assessed in a call, meets minimum quality, not financed for
    budgetary reasons. -/
def sealOfExcellence (assessed meetsQuality notFundedForBudget : Bool) : Bool :=
  assessed && meetsQuality && notFundedForBudget

/-- Art. 14(2): the final evaluation, covering also the 2021-2025 programme, is due no later
    than four years after the end of the period: 31 December 2031. -/
def finalDeadline : Date := Date.ofDays ((Reg1182_71.Period.years 4).lastDay periodEnd)

/-- Art. 15(5): audits may be carried out up to two years after payment of the balance. -/
def auditAllowed (balancePaid audit : Date) : Bool :=
  decide (audit.toDays ≤ (Reg1182_71.Period.years 2).lastDay balancePaid)

/-- Art. 16(2): the committee meets in a fission and a fusion configuration. -/
inductive Configuration where
  | fission
  | fusion
  deriving DecidableEq, Repr

/-- Art. 16(2): the Commission reimburses one representative per Member State per meeting, plus
    one expert or adviser where the Member State requires specific expertise. -/
def reimbursedPersons (needsExpertise : Bool) : Nat := if needsExpertise then 2 else 1

theorem reimbursed_le_two (b : Bool) : reimbursedPersons b ≤ 2 := by
  cases b <;> decide

/-- Arts. 18 and 19(1): actions initiated under Reg. 2021/765 stay governed by it until their
    closure; other actions on or after 1 January 2026 fall under 2025/1304. -/
def governingRegulation (initiatedUnderOld : Bool) : String :=
  if initiatedUnderOld then "Regulation (Euratom) 2021/765" else "Regulation (Euratom) 2025/1304"

/-- The two-year research envelope is larger than each seven-year decommissioning envelope. -/
theorem research_larger_than_each :
    Decommissioning.envelope < envelope ∧ Ignalina.envelope < envelope := by decide

end EuratomResearch

/-! ### Art. 17 of 32021R0101: entry into force -/

/-- Art. 17 of 32021R0101: publication in the Official Journal on 1 February 2021. -/
def art17Publication : EuLaw.Time.Date := ⟨2021, 2, 1⟩

/-- Art. 17 of 32021R0101: entry into force on the twentieth day following its publication, that is 21 February 2021. -/
def art17EntryIntoForce : EuLaw.Time.Date := ⟨2021, 2, 21⟩

/-- Art. 17 of 32021R0101: it applies from 1 January 2021. -/
def art17Application : EuLaw.Time.Date := ⟨2021, 1, 1⟩

/-! ### Art. 15 of 32021R0101: repeal -/

/-- Art. 15 of 32021R0101: Regulation (EU) No 1369/2013 is repealed. -/
def art15Repealed : String := "Regulation (EU) No 1369/2013"

end EuLaw.Energy.Nuclear

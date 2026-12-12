import EuLawLean.Time.Reg1182_71

/-!
# Council Directive (EU) 2015/637: consular protection of unrepresented citizens

Source: Council Directive (EU) 2015/637 of 20 April 2015 on the coordination and cooperation
measures to facilitate consular protection for unrepresented citizens of the Union in third
countries and repealing Decision 95/553/EC, OJ L 106, 24.4.2015, p. 1, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32015L0637>). Legal basis: Art. 23, second
paragraph, TFEU (special legislative procedure); the right itself is Art. 20(2)(c) TFEU and
Art. 46 of the Charter.

## Status on 10 December 2026

* In force (CELLAR: in force, end of validity 9999-12-31, entry into force 14 May 2015). The
  only consolidated version is 02015L0637-20150424 (the original text, plus a corrigendum
  32015L0637R(01)): the Directive has never been amended.
* Pending: Commission proposal COM(2023) 930 of 6 December 2023 (procedure 2023/0441(CNS)) for a
  Council Directive amending Directive 2015/637 and Directive 2019/997. Parliament gave a first
  opinion on 24 April 2024; the Council agreed a substantially different text in principle on
  4 February 2026 (ST 5760/26) and reconsulted Parliament on 11 February 2026; Parliament
  approved it on 7 October 2026; Coreper discussed it on 2 December 2026. It was not adopted or
  published on 10 December 2026. Its main changes: mandatory joint consular contingency
  frameworks, joint consular teams (new Art. 13a), and a reworked Art. 14 with 12-month time
  limits counted from the signature of the undertaking or from the request. Not modelled.
* Context: Directive (EU) 2019/997 (EU Emergency Travel Document) repealed Decision 96/409/CFSP,
  to which Art. 9(f) refers, with effect from 36 months after the adoption of the technical
  specifications (Commission Implementing Decision (EU) 2022/2452 of 8 December 2022), i.e. from
  9 December 2025; its Art. 18(2) makes references to the repealed Decision references to the
  new Directive. Its computable rules (time limits, validity, data retention) are modelled at the
  end of this file.

## Provisions modelled

* Art. 2(1): protection on the same conditions as for nationals of the assisting State
  (non-discrimination); Art. 2(2): honorary consuls only where their State has so decided.
* Art. 3: the State of nationality may ask for the case to be redirected; the requested State
  relinquishes it once the State of nationality confirms that it is providing protection.
* Arts. 4 and 6: definition of "unrepresented": a State is not represented in a third country if
  it has no embassy or consulate established there on a permanent basis, or if no embassy,
  consulate or honorary consul of it there is effectively in a position to provide protection in
  the given case. Recital 8: accessibility and proximity count (a post the citizen cannot safely
  reach, or be reached by, is not available), and a citizen with several Member State
  nationalities is unrepresented only if none of them is represented.
* Art. 5: third-country family members accompanying the citizen, to the same extent as family
  members of the assisting State's nationals.
* Art. 7: any Member State's embassy or consulate may be approached; practical arrangements and
  redirection to the designated post unless urgency requires immediate action (Art. 7(3)).
* Art. 8: identification, with any other means of proof when documents are missing.
* Art. 9: the (non-exhaustive) types of assistance, and the emergency travel document instrument.
* Art. 10(2): prior consultation of the State of nationality, except in extreme urgency.
* Art. 13 and recital 23: the Lead State is a Member State represented in the third country.
* Art. 14: undertaking to repay limited to costs nationals of the assisting State would bear;
  reimbursement between States within a reasonable period not exceeding 12 months; unusually
  high costs in arrest or detention cases (Art. 14(3)).
* Art. 15: crisis procedure: no undertaking needed, pro-rata division of actual costs by the
  number of citizens assisted, after deduction of the Union Civil Protection Mechanism
  contribution.
* Arts. 17, 18, 20: entry into force (14 May 2015), transposition and repeal of Decision
  95/553/EC on 1 May 2018.

Arts. 11, 12, 13(1), (2), (4), 16 and 19 (Union delegations, local cooperation, contingency
planning, more favourable treatment, report) set no computable rule; they are described here
only.

## Case law

No judgment of the Court of Justice interprets the Directive (checked 10 December 2026); the model
relies on the statutory text and recitals only.

## Assumptions

* Member States are identified by numbers; a third country is implicit (one model per country).
* Whether a post is "effectively in a position" to act in the given case and whether it is
  accessible (recital 8) are factual inputs.
* The 12-month limit of Art. 14(2) and (3) is counted from the request for reimbursement (the
  Directive does not say; the pending amendment adopts this start), under Reg. 1182/71.
* Pro-rata shares (Art. 15(2)) are rounded down to the cent: amounts are in cents.
-/

namespace EuLaw.Citizenship.ConsularProtection

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Representation (Arts. 4 and 6, recital 8) -/

/-- The kinds of consular posts. -/
inductive PostKind where
  | embassy
  | consulate
  | honoraryConsul
  deriving DecidableEq, Repr

/-- A post of a Member State in the third country. -/
structure Post where
  /-- The Member State the post belongs to. -/
  state : Nat
  kind : PostKind
  /-- Art. 6: established there on a permanent basis. -/
  permanent : Bool := true
  /-- Art. 6: effectively in a position to provide consular protection in the given case. -/
  effective : Bool := true
  /-- Recital 8: the citizen can safely reach, or be reached by, the post. -/
  accessible : Bool := true
  deriving DecidableEq, Repr

/-- An embassy or a consulate (career post), as opposed to an honorary consul. -/
def Post.isMission (p : Post) : Bool :=
  match p.kind with
  | .embassy | .consulate => true
  | .honoraryConsul => false

/-- Art. 6 and recital 8: the post can actually act for the citizen in the given case. -/
def Post.available (p : Post) : Bool := p.effective && p.accessible

/-- Art. 6, first limb: the State has an embassy or consulate established permanently. -/
def established (posts : List Post) (ms : Nat) : Bool :=
  posts.any fun p => p.state == ms && p.isMission && p.permanent

/-- Art. 6, second limb: some embassy, consulate or honorary consul of the State is effectively
    in a position to provide protection in the given case. -/
def effectivelyAvailable (posts : List Post) (ms : Nat) : Bool :=
  posts.any fun p => p.state == ms && p.available

/-- Art. 6: a Member State is represented in the third country only if both limbs hold. -/
def represented (posts : List Post) (ms : Nat) : Bool :=
  established posts ms && effectivelyAvailable posts ms

/-- A Union citizen, through the Member States of which he or she is a national. -/
structure Citizen where
  nationalities : List Nat
  deriving DecidableEq, Repr

/-- Art. 4 with recital 8: a Union citizen (at least one Member State nationality) none of whose
    Member States of nationality is represented. -/
def unrepresented (posts : List Post) (c : Citizen) : Bool :=
  !c.nationalities.isEmpty && c.nationalities.all fun ms => !represented posts ms

/-- Art. 6: a State with only honorary consuls in the country is not represented, even if the
    honorary consul could act (no permanent embassy or consulate). -/
theorem not_represented_of_only_honorary (posts : List Post) (ms : Nat)
    (h : ∀ p ∈ posts, p.state = ms → p.kind = .honoraryConsul) :
    represented posts ms = false := by
  have : established posts ms = false := by
    unfold established
    rw [List.any_eq_false]
    intro p hp
    by_cases hs : p.state = ms
    · simp [Post.isMission, h p hp hs]
    · simp [hs]
  simp [represented, this]

/-- Art. 6, second limb, and recital 8: a State whose posts are all closed, unable to act in the
    given case, or out of the citizen's safe reach is not represented. -/
theorem not_represented_of_none_available (posts : List Post) (ms : Nat)
    (h : ∀ p ∈ posts, p.state = ms → p.available = false) :
    represented posts ms = false := by
  have : effectivelyAvailable posts ms = false := by
    unfold effectivelyAvailable
    rw [List.any_eq_false]
    intro p hp
    by_cases hs : p.state = ms
    · simp [h p hp hs]
    · simp [hs]
  simp [represented, this]

/-- Art. 6: a permanent embassy or consulate able to act in the case means representation. -/
theorem represented_of_mission (posts : List Post) (p : Post) (hp : p ∈ posts)
    (hm : p.isMission = true) (hperm : p.permanent = true) (ha : p.available = true) :
    represented posts p.state = true := by
  simp only [represented, established, effectivelyAvailable, Bool.and_eq_true, List.any_eq_true]
  exact ⟨⟨p, hp, by simp [hm, hperm]⟩, ⟨p, hp, by simp [ha]⟩⟩

/-- Opening one more post never makes a State unrepresented. -/
theorem represented_cons {posts : List Post} {ms : Nat} (q : Post)
    (h : represented posts ms = true) : represented (q :: posts) ms = true := by
  simp only [represented, established, effectivelyAvailable, Bool.and_eq_true,
    List.any_cons, Bool.or_eq_true] at *
  exact ⟨Or.inr h.1, Or.inr h.2⟩

/-- Conversely, a citizen unrepresented after a post opened was unrepresented before. -/
theorem unrepresented_of_cons {posts : List Post} {c : Citizen} (q : Post)
    (h : unrepresented (q :: posts) c = true) : unrepresented posts c = true := by
  simp only [unrepresented, Bool.and_eq_true, List.all_eq_true, Bool.not_eq_true'] at *
  refine ⟨h.1, fun ms hms => ?_⟩
  cases hr : represented posts ms
  · rfl
  · have := h.2 ms hms
    rw [represented_cons q hr] at this
    contradiction

/-- Recital 8: a citizen with several Member State nationalities, one of which is represented,
    is not unrepresented. -/
theorem not_unrepresented_of_represented_nationality {posts : List Post} {c : Citizen}
    {ms : Nat} (hm : ms ∈ c.nationalities) (h : represented posts ms = true) :
    unrepresented posts c = false := by
  cases hu : unrepresented posts c
  · rfl
  · simp only [unrepresented, Bool.and_eq_true, List.all_eq_true, Bool.not_eq_true'] at hu
    have := hu.2 ms hm
    rw [h] at this
    contradiction

/-- Art. 4: an unrepresented citizen has at least one nationality, none represented. -/
theorem unrepresented_iff (posts : List Post) (c : Citizen) :
    unrepresented posts c = true ↔
      c.nationalities ≠ [] ∧ ∀ ms ∈ c.nationalities, represented posts ms = false := by
  simp [unrepresented]

/-! ## Who may be approached (Arts. 2(2), 7(1)) -/

/-- Art. 7(1) with Art. 2(2): an unrepresented citizen may approach the embassy or consulate of
    any other Member State, and an honorary consul only of a State that applies the Directive to
    its honorary consuls (`optIn`). -/
def canApproach (posts : List Post) (optIn : Nat → Bool) (c : Citizen) (p : Post) : Bool :=
  unrepresented posts c && !c.nationalities.contains p.state && (p.isMission || optIn p.state)

/-- Art. 7(1): for an unrepresented citizen every embassy or consulate of another Member State
    is open, whatever the honorary consul decisions. -/
theorem canApproach_mission (posts : List Post) (optIn : Nat → Bool) (c : Citizen) (p : Post)
    (hu : unrepresented posts c = true) (hn : c.nationalities.contains p.state = false)
    (hm : p.isMission = true) : canApproach posts optIn c p = true := by
  simp only [canApproach, hu, hn, hm, Bool.not_false, Bool.true_and, Bool.true_or]

/-- Art. 2(2): an honorary consul of a State that has not opted in cannot be required to act. -/
theorem canApproach_honorary (posts : List Post) (optIn : Nat → Bool) (c : Citizen) (p : Post)
    (hk : p.kind = .honoraryConsul) (ho : optIn p.state = false) :
    canApproach posts optIn c p = false := by
  simp [canApproach, Post.isMission, hk, ho]

/-! ## Handling of a request (Arts. 3, 7(2) and 7(3)) -/

/-- A request for protection made at a post of the `requested` Member State. -/
structure Request where
  requested : Nat
  /-- Art. 7(2): the Member State designated as competent by a practical arrangement, if any. -/
  designated : Option Nat := none
  /-- Art. 7(3): the urgency of the matter requires immediate action by the requested post. -/
  urgent : Bool := false
  /-- Art. 3: the State of nationality asks for the case to be redirected to it. -/
  nationalityAsks : Bool := false
  /-- Art. 3: the State of nationality confirms that it is providing protection. -/
  nationalityConfirms : Bool := false
  deriving DecidableEq, Repr

/-- Who handles the case. -/
inductive Handler where
  /-- A Member State assisting the unrepresented citizen. -/
  | assisting (ms : Nat)
  /-- The Member State of nationality itself (Art. 3, recital 11, e.g. online services). -/
  | nationality
  deriving DecidableEq, Repr

/-- Arts. 3 and 7(3): the requested State keeps the case unless the State of nationality asked
    for it and confirmed it is providing protection (Art. 3), or a practical arrangement
    designates another State and the urgency does not require immediate action (Art. 7(3)). -/
def handler (r : Request) : Handler :=
  if r.nationalityAsks && r.nationalityConfirms then .nationality
  else match r.designated with
    | some d => if d != r.requested && !r.urgent then .assisting d else .assisting r.requested
    | none => .assisting r.requested

/-- Art. 3 and recital 11: a request to redirect, without confirmation that the State of
    nationality is providing protection, does not take the case away from the assisting side, so
    the citizen is never left without protection. -/
theorem handler_needs_confirmation (r : Request) (h : r.nationalityConfirms = false) :
    handler r ≠ .nationality := by
  unfold handler
  rw [h]
  cases r.designated with
  | none => simp
  | some d => by_cases hc : (d != r.requested && !r.urgent) = true <;> simp [hc]

/-- Art. 7(3): in urgent cases the requested post acts itself, whatever the arrangement. -/
theorem handler_urgent (r : Request) (hu : r.urgent = true)
    (hn : (r.nationalityAsks && r.nationalityConfirms) = false) :
    handler r = .assisting r.requested := by
  unfold handler
  rw [hn]
  cases r.designated with
  | none => rfl
  | some d => simp [hu]

/-- Art. 7(1): without a practical arrangement or a transfer, the requested State assists. -/
theorem handler_no_arrangement (r : Request) (hd : r.designated = none)
    (hn : (r.nationalityAsks && r.nationalityConfirms) = false) :
    handler r = .assisting r.requested := by
  simp [handler, hd, hn]

/-- Art. 3: once the State of nationality asked and confirmed, the requested State
    relinquishes the case, even in urgency and under an arrangement. -/
theorem handler_relinquish (r : Request) (ha : r.nationalityAsks = true)
    (hc : r.nationalityConfirms = true) : handler r = .nationality := by
  simp [handler, ha, hc]

/-! ## Family members (Art. 5) -/

/-- A person accompanying the unrepresented citizen. -/
structure Companion where
  /-- A family member under the law or practice of the assisting State. -/
  familyMember : Bool
  /-- Union citizens have their own right (Art. 4) rather than a derived one. -/
  unionCitizen : Bool
  accompanying : Bool
  deriving DecidableEq, Repr

/-- The basis on which a companion is protected. -/
inductive CompanionBasis where
  /-- A Union citizen: the companion's own right, if unrepresented (Art. 4). -/
  | ownRight
  /-- Art. 5: as a third-country family member of the unrepresented citizen. -/
  | derived
  | none
  deriving DecidableEq, Repr

/-- Art. 5: a third-country family member accompanying the citizen is protected to the same
    extent as the assisting State would protect the third-country family members of its own
    nationals (`ownNationalsPolicy`, its national law or practice for the type of help). -/
def companionBasis (ownNationalsPolicy : Bool) (c : Companion) : CompanionBasis :=
  if c.unionCitizen then .ownRight
  else if c.familyMember && c.accompanying && ownNationalsPolicy then .derived
  else .none

/-- Art. 5 is a non-discrimination rule: a third-country family member accompanying the
    citizen gets exactly what the assisting State's nationals' family members would get. -/
theorem companion_same_conditions (policy : Bool) (c : Companion)
    (hu : c.unionCitizen = false) (hf : c.familyMember = true) (ha : c.accompanying = true) :
    companionBasis policy c = .derived ↔ policy = true := by
  cases policy <;> simp [companionBasis, hu, hf, ha]

/-- Art. 5 covers only family members who accompany the citizen. -/
theorem companion_not_accompanying (policy : Bool) (c : Companion)
    (hu : c.unionCitizen = false) (ha : c.accompanying = false) :
    companionBasis policy c = .none := by
  simp [companionBasis, hu, ha]

/-! ## Identification (Art. 8) -/

/-- The evidence of Union citizenship (Art. 8(1), (2)) or of identity and the family
    relationship (Art. 8(3)). -/
structure Evidence where
  /-- Art. 8(1): a passport or identity card. -/
  document : Bool := false
  /-- Art. 8(2), (3): any other means. -/
  otherMeans : Bool := false
  /-- Art. 8(2), (3): verification with the authorities of the State of nationality. -/
  verified : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8: established by the document or, failing it, by any other means or verification. -/
def established' (e : Evidence) : Bool := e.document || e.otherMeans || e.verified

/-- Recital 13: identity documents are only declaratory; their loss is no bar. -/
theorem established_without_document (e : Evidence) (h : e.verified = true) :
    established' e = true := by
  simp [established', h]

/-! ## Types of assistance (Art. 9) -/

/-- Art. 9: the situations listed, "inter alia" (the list is not exhaustive, recital 14). -/
inductive Assistance where
  | arrest
  | crimeVictim
  | seriousAccidentOrIllness
  | death
  | reliefAndRepatriation
  | emergencyTravelDocument
  | other
  deriving DecidableEq, Repr

/-- Art. 9: whether the situation is one of those named in points (a) to (f). -/
def Assistance.listed : Assistance → Bool
  | .other => false
  | _ => true

/-- Art. 2(1) and recital 14: protection is not limited to the listed situations; it is owed on
    the same conditions as to nationals (`forNationals`), whatever the situation. -/
def owed (forNationals : Assistance → Bool) (a : Assistance) : Bool := forNationals a

/-- Art. 2(1): equal treatment with nationals of the assisting State, listed or not. -/
theorem owed_iff_nationals (forNationals : Assistance → Bool) (a : Assistance) :
    owed forNationals a = forNationals a := rfl

/-- The instrument governing an emergency travel document under Art. 9(f). -/
inductive EtdInstrument where
  | decision96_409
  | directive2019_997
  deriving DecidableEq, Repr

/-- Directive 2019/997, Art. 19(1): measures apply from 36 months after the adoption of the
    technical specifications (Implementing Decision 2022/2452 of 8 December 2022). The period
    ends at the end of 8 December 2025 (Reg. 1182/71, Art. 3(2)(c)), so the measures apply from
    9 December 2025 (also the date of Delegated Directive 2024/1986 and of the EUR-Lex
    consolidation). Art. 18: Decision 96/409/CFSP is repealed from that date. -/
def etdApplicationDate : Date :=
  Date.ofDays ((Period.months 36).lastDay ⟨2022, 12, 8⟩ + 1)

/-- Art. 9(f) read with Art. 18(2) of Directive 2019/997. -/
def etdInstrument (d : Date) : EtdInstrument :=
  if d < etdApplicationDate then .decision96_409 else .directive2019_997

/-! ## Consultation (Art. 10(2)) -/

/-- Art. 10(2): the State of nationality is consulted before assistance is provided, except in
    cases of extreme urgency. -/
def consultationCompliant (consultedBefore extremeUrgency : Bool) : Bool :=
  consultedBefore || extremeUrgency

/-- Art. 10(2): outside extreme urgency, assistance without prior consultation breaches it. -/
theorem consultation_required (h : extremeUrgency = false) :
    consultationCompliant false extremeUrgency = false := by
  simp [consultationCompliant, h]

/-! ## Crisis: the Lead State (Art. 13, recital 23) -/

/-- Recital 23: the Lead State is one of the Member States represented in the third country. -/
def validLeadState (posts : List Post) (ms : Nat) : Bool := represented posts ms

/-- Art. 13(3): the Lead State is never a State of nationality of an unrepresented citizen. -/
theorem leadState_not_nationality {posts : List Post} {c : Citizen} {ms : Nat}
    (hu : unrepresented posts c = true) (hl : validLeadState posts ms = true) :
    ms ∉ c.nationalities := by
  intro hm
  rw [not_unrepresented_of_represented_nationality hm hl] at hu
  contradiction

/-! ## Financial procedures (Arts. 14 and 15) -/

/-- An item of cost of consular protection, in cents. -/
structure CostItem where
  amount : Nat
  /-- A national of the assisting State would have to bear it under the same conditions. -/
  borneByNationals : Bool
  deriving DecidableEq, Repr

/-- Art. 14(1): the undertaking to repay covers only the costs nationals of the assisting State
    would bear under the same conditions. -/
def undertakingAmount (items : List CostItem) : Nat :=
  (items.filter (·.borneByNationals)).foldr (fun i acc => i.amount + acc) 0

/-- The total of all costs, in cents. -/
def totalCost (items : List CostItem) : Nat := items.foldr (fun i acc => i.amount + acc) 0

/-- Art. 14(1): the undertaking never exceeds the costs incurred. -/
theorem undertaking_le_total (items : List CostItem) :
    undertakingAmount items ≤ totalCost items := by
  induction items with
  | nil => simp [undertakingAmount, totalCost]
  | cons i is ih =>
    unfold undertakingAmount totalCost at *
    cases h : i.borneByNationals <;> simp [h] <;> omega

/-- Art. 14(1) and recital 27: costs nationals would not bear are never claimed. -/
theorem undertaking_zero_if_none_borne (items : List CostItem)
    (h : ∀ i ∈ items, i.borneByNationals = false) : undertakingAmount items = 0 := by
  have : items.filter (·.borneByNationals) = [] := by
    rw [List.filter_eq_nil_iff]
    intro i hi
    simp [h i hi]
  simp [undertakingAmount, this]

/-- Art. 14(2) and (3): the State of nationality reimburses within a reasonable period not
    exceeding 12 months; under the assumption above, counted from the request (Reg. 1182/71,
    with public holidays `hol` of the State of nationality). -/
def reimbursementDeadline (hol : List Date) (request : Date) : Date :=
  periodEndDate hol request (.months 12)

/-- Art. 14(3): unusually high costs in arrest or detention cases. -/
structure DetentionCost where
  arrestOrDetention : Bool
  unusuallyHigh : Bool
  essentialAndJustified : Bool
  /-- Travel, accommodation or translation for the diplomatic or consular authorities. -/
  travelAccommodationTranslation : Bool
  deriving DecidableEq, Repr

/-- Art. 14(3): all conditions must hold for the assisting State to claim these costs from the
    State of nationality. -/
def detentionCostClaimable (d : DetentionCost) : Bool :=
  d.arrestOrDetention && d.unusuallyHigh && d.essentialAndJustified &&
    d.travelAccommodationTranslation

/-- Arts. 14(2) and 15(1): outside crises reimbursement presupposes an undertaking (or Art.
    14(3) costs); in a crisis no undertaking is needed. -/
def reimbursementClaimable (crisis undertakingSigned art14_3 : Bool) : Bool :=
  crisis || undertakingSigned || art14_3

/-- Art. 15(1): in a crisis, the absence of an undertaking does not bar reimbursement. -/
theorem crisis_no_undertaking (art14_3 : Bool) :
    reimbursementClaimable true false art14_3 = true := by
  simp [reimbursementClaimable]

/-- Art. 15(2) and (3): the pro-rata share of a State of nationality whose `ofNationality`
    citizens were among the `assisted`: the actual costs `total` minus the Union Civil
    Protection Mechanism contribution `ucpm`, divided by the number assisted, times the number of
    its citizens (cents, rounded down). -/
def proRataShare (total ucpm assisted ofNationality : Nat) : Nat :=
  (total - ucpm) * ofNationality / assisted

/-- Art. 15(2): a State is never asked for more than the net costs. -/
theorem proRata_le_net (total ucpm assisted k : Nat) (hk : k ≤ assisted) :
    proRataShare total ucpm assisted k ≤ total - ucpm := by
  unfold proRataShare
  rcases Nat.eq_zero_or_pos assisted with h | h
  · subst h; simp
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm assisted]
    exact Nat.mul_le_mul_left (total - ucpm) hk

/-- Art. 15(2): more citizens assisted of a State, a larger share. -/
theorem proRata_mono (total ucpm assisted : Nat) {k₁ k₂ : Nat} (h : k₁ ≤ k₂) :
    proRataShare total ucpm assisted k₁ ≤ proRataShare total ucpm assisted k₂ :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Art. 15(3): the Union's contribution can only lower the share. -/
theorem proRata_ucpm_lowers (total ucpm assisted k : Nat) :
    proRataShare total ucpm assisted k ≤ proRataShare total 0 assisted k :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.sub_le _ _))

/-- Rounding: the sum of floors is at most the floor of the sum. -/
theorem div_add_div_le (a b n : Nat) : a / n + b / n ≤ (a + b) / n := by
  rcases Nat.eq_zero_or_pos n with h | h
  · subst h; simp
  · apply (Nat.le_div_iff_mul_le h).2
    rw [Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self a n) (Nat.div_mul_le_self b n)

/-- The number of citizens in a list of per-State counts. -/
def countSum (ks : List Nat) : Nat := ks.foldr (· + ·) 0

/-- The sum of the shares of a list of States of nationality. -/
def sharesSum (total ucpm assisted : Nat) (ks : List Nat) : Nat :=
  ks.foldr (fun k acc => proRataShare total ucpm assisted k + acc) 0

theorem sharesSum_le (total ucpm assisted : Nat) (ks : List Nat) :
    sharesSum total ucpm assisted ks ≤ (total - ucpm) * countSum ks / assisted := by
  induction ks with
  | nil => simp [sharesSum, countSum]
  | cons k ks ih =>
    simp only [sharesSum, countSum, List.foldr_cons] at *
    calc proRataShare total ucpm assisted k + List.foldr
          (fun k acc => proRataShare total ucpm assisted k + acc) 0 ks
        ≤ (total - ucpm) * k / assisted + (total - ucpm) * List.foldr (· + ·) 0 ks / assisted :=
          Nat.add_le_add_left ih _
      _ ≤ ((total - ucpm) * k + (total - ucpm) * List.foldr (· + ·) 0 ks) / assisted :=
          div_add_div_le _ _ _
      _ = (total - ucpm) * (k + List.foldr (· + ·) 0 ks) / assisted := by rw [Nat.mul_add]

/-- Art. 15(2) and (3): the States of nationality together never pay more than the costs net of
    the Union contribution, so the assisting State does not profit from a crisis. -/
theorem sharesSum_le_net (total ucpm assisted : Nat) (ks : List Nat)
    (h : countSum ks ≤ assisted) : sharesSum total ucpm assisted ks ≤ total - ucpm :=
  Nat.le_trans (sharesSum_le total ucpm assisted ks)
    (proRata_le_net total ucpm assisted (countSum ks) h)

/-! ## Dates (Arts. 17, 18, 20) -/

/-- Art. 20: published in OJ L 106 of 24 April 2015, in force on the twentieth day following. -/
def entryIntoForce : Date := Date.addDays ⟨2015, 4, 24⟩ 20

/-- Art. 17(1): transposition by 1 May 2018; Art. 18: Decision 95/553/EC repealed from that
    date. -/
def transpositionDate : Date := ⟨2018, 5, 1⟩

/-- The instrument coordinating consular protection of unrepresented citizens on a date. -/
inductive Instrument where
  | decision95_553
  | directive2015_637
  deriving DecidableEq, Repr

/-- Art. 18: Decision 95/553/EC until 30 April 2018, the Directive from 1 May 2018. -/
def instrumentOn (d : Date) : Instrument :=
  if d < transpositionDate then .decision95_553 else .directive2015_637

/-! ## Context: Directive (EU) 2019/997 (EU Emergency Travel Document) -/

/-- The `n`-th working day after day `start` (Directive 2019/997, Art. 2(6): days other than
    public holidays and weekends observed by the authority required to act). -/
def addWorkingDays (hol : List Date) (start : Nat) : Nat → Nat
  | 0 => start
  | n + 1 => nextWorkingDay hol (addWorkingDays hol start n + 1)

/-- Each further working day comes strictly later. -/
theorem addWorkingDays_lt (hol : List Date) (start n : Nat) :
    addWorkingDays hol start n < addWorkingDays hol start (n + 1) :=
  Nat.lt_of_lt_of_le (Nat.lt_succ_self _) (le_nextWorkingDay hol _)

/-- A time limit of at least one working day always ends on a working day. -/
theorem addWorkingDays_isWorking (hol : List Date) (start n : Nat) :
    isWorkingDay hol (addWorkingDays hol start (n + 1)) = true :=
  nextWorkingDay_isWorking hol _

/-- A time limit of `n` working days lasts at least `n` calendar days. -/
theorem addWorkingDays_ge (hol : List Date) (start n : Nat) :
    start + n ≤ addWorkingDays hol start n := by
  induction n with
  | zero => simp [addWorkingDays]
  | succ n ih =>
    have := addWorkingDays_lt hol start n
    omega

/-- Directive 2019/997, Art. 4(1), (3): the latest day for each step, from receipt of the
    application on day `received`, the response arriving on day `response` and the confirmation
    on day `confirmed` (Art. 4(5): longer in justified cases, not modelled). -/
def consultDeadline (hol : List Date) (received : Nat) : Nat := addWorkingDays hol received 2
def responseDeadline (hol : List Date) (infoReceived : Nat) : Nat :=
  addWorkingDays hol infoReceived 3
def issueDeadline (hol : List Date) (confirmed : Nat) : Nat := addWorkingDays hol confirmed 2

/-- Without delay at any step, an EU ETD is issued at the latest seven working days after the
    application (2 + 3 + 2), in calendar days at least seven days later. -/
def fastestFullTimeline (hol : List Date) (received : Nat) : Nat :=
  issueDeadline hol (responseDeadline hol (consultDeadline hol received))

theorem fullTimeline_ge (hol : List Date) (received : Nat) :
    received + 7 ≤ fastestFullTimeline hol received := by
  unfold fastestFullTimeline issueDeadline responseDeadline consultDeadline
  have h1 := addWorkingDays_ge hol received 2
  have h2 := addWorkingDays_ge hol (addWorkingDays hol received 2) 3
  have h3 := addWorkingDays_ge hol (addWorkingDays hol (addWorkingDays hol received 2) 3) 2
  omega

/-- Directive 2019/997, Art. 6: validity is the journey time (with overnight stops and
    connections) plus two days of grace. -/
def etdValidity (journeyDays : Nat) : Nat := journeyDays + 2

/-- Art. 6: save in exceptional circumstances the validity does not exceed 15 calendar days. -/
def etdValidityLawful (validity : Nat) (exceptional : Bool) : Bool :=
  exceptional || validity ≤ 15

/-- Art. 6: an ordinary EU ETD covers journeys of at most 13 days; a longer journey needs
    exceptional circumstances. -/
theorem etd_ordinary_iff (journeyDays : Nat) :
    etdValidityLawful (etdValidity journeyDays) false = true ↔ journeyDays ≤ 13 := by
  simp [etdValidityLawful, etdValidity] <;> omega

/-- Directive 2019/997, Art. 4(4) and (6): issue requires either the confirmation of nationality
    without objection, or extreme urgency after exhausting the means of communication. -/
def etdMayIssue (confirmed objection extremeUrgency exhaustedContact : Bool) : Bool :=
  !objection && (confirmed || (extremeUrgency && exhaustedContact))

/-- Art. 4(4): an objection of the State of nationality always prevents issue. -/
theorem etd_objection (c u e : Bool) : etdMayIssue c true u e = false := by
  simp [etdMayIssue]

/-- Directive 2019/997, Art. 15(4): personal data are kept at most 180 days by the assisting
    State and two years by the State of nationality (counted here from issue, an assumption). -/
def retentionEndAssisting (issued : Date) : Date := issued.addDays 180
def retentionEndNationality (issued : Date) : Date := issued.addMonths 24

/-! ### Art. 20 of 32019L0997: entry into force -/

/-- Art. 20 of 32019L0997: publication in the Official Journal on 20 June 2019. -/
def art20Publication : EuLaw.Time.Date := ⟨2019, 6, 20⟩

/-- Art. 20 of 32019L0997: entry into force on the twentieth day following its publication, that is 10 July 2019. -/
def art20EntryIntoForce : EuLaw.Time.Date := ⟨2019, 7, 10⟩

/-- Art. 21 of 32019L0997: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art21Addressees : List String := ["Member States"]

/-- Art. 21 of 32015L0637: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art21Addressees32015L0637 : List String := ["Member States"]

end EuLaw.Citizenship.ConsularProtection

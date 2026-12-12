import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Unfair trading practices in the agri-food supply chain: Directive (EU) 2019/633 and Regulation (EU) 2026/697

Sources, retrieved from CELLAR on 10 December 2026:
* Directive (EU) 2019/633 of the European Parliament and of the Council of 17 April 2019 on
  unfair trading practices in business-to-business relationships in the agricultural and food
  supply chain, OJ L 111, 25.4.2019, p. 59,
  <http://publications.europa.eu/resource/celex/32019L0633>. Never amended: CELLAR lists no
  amending act and no consolidated version, only three corrigenda (32019L0633R(01) to R(03),
  none in English). In force (CELLAR `resource_legal_in-force` = true).
* Regulation (EU) 2026/697 of the European Parliament and of the Council of 11 March 2026 on
  cooperation among enforcement authorities responsible for the enforcement of Directive (EU)
  2019/633, OJ L, 2026/697, 20.3.2026,
  <http://publications.europa.eu/resource/celex/32026R0697>. In force since 9 April 2026 (20th
  day following publication, Art. 33), applicable from 10 September 2027.
* Case C-311/24 Bundeswettbewerbsbehoerde v M. GmbH, judgment of 29 January 2026, the first
  preliminary ruling on the Directive (Art. 6(1)(e) and the second subparagraph of Art. 6(1)).

## Status on 10 December 2026

* The Commission's first evaluation (Art. 12(1), due by 1 November 2025) was adopted on
  1 December 2025 (COM(2025) 728, SWD(2025) 405). A targeted revision of the Directive is
  announced for the end of 2026; no proposal was published on 10 December 2026, so nothing of it
  is modelled.
* Regulation 2026/697 Art. 31(2) confers the delegated power "for a period of 5 years from
  9 March 2026". That date precedes both the adoption (11 March 2026) and the entry into force
  (9 April 2026); it reads like a slip for 9 April 2026. Both are kept here
  (`Cooperation.delegationStartAsPrinted`, `Cooperation.entryIntoForceDate`) and the anomaly is
  a theorem. No corrigendum was found.

## Modelling choices

* Turnovers in euros (Nat). Art. 1(2) turnover follows the Annex to Recommendation 2003/361/EC
  (Arts. 3, 4 and 6): holdings of more than 50 % are linked enterprises (100 % of their
  turnover), holdings of 25 % to 50 % are partner enterprises (pro rata, rounded down to the
  euro), below 25 % autonomous (nothing). The investor exceptions of Art. 3(2) of the Annex and
  control by other means are not modelled (the share is an input).
* Days are day numbers (`Date.toDays`). The Directive's payment and notice periods are those of
  the national transposing law, counted here in calendar days from the triggering day. The
  Regulation's periods (Arts. 7 and 11) are periods of a Union act and follow Regulation
  1182/71 (`Reg1182_71.periodEnd`, holidays as a parameter).
* Open-textured conditions ("reasonably expected", "clear and unambiguous", "negligence or
  fault") are Boolean inputs.
-/

namespace EuLaw.Competition.UnfairTradingPractices

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Directive 2019/633, Art. 1(2): turnover bands -/

/-- The five supplier/buyer bands of Art. 1(2), first subparagraph, points (a) to (e). -/
inductive Band where
  | a | b | c | d | e
  deriving DecidableEq, Repr

/-- Upper limit of the supplier's turnover in the band, which is also the turnover the buyer
    must exceed: EUR 2m, 10m, 50m, 150m, 350m. -/
def Band.ceiling : Band → Nat
  | .a => 2000000
  | .b => 10000000
  | .c => 50000000
  | .d => 150000000
  | .e => 350000000

/-- The band of a supplier with annual turnover `s` (the bands are contiguous: (a) up to
    EUR 2m, (b) above 2m up to 10m, and so on). Suppliers above EUR 350m have none. -/
def supplierBand (s : Nat) : Option Band :=
  if s ≤ 2000000 then some .a
  else if s ≤ 10000000 then some .b
  else if s ≤ 50000000 then some .c
  else if s ≤ 150000000 then some .d
  else if s ≤ 350000000 then some .e
  else none

/-- Art. 1(2), first subparagraph: a sale by a supplier with turnover `s` to a buyer with
    turnover `b` is covered when the buyer's turnover exceeds the ceiling of the supplier's
    band. -/
def bandCovers (s b : Nat) : Bool :=
  match supplierBand s with
  | some k => decide (b > k.ceiling)
  | none => false

/-- Art. 1(2) points (a) to (e) as printed, clause by clause. -/
def literalBands (s b : Nat) : Bool :=
  (decide (s ≤ 2000000) && decide (b > 2000000)) ||
  (decide (2000000 < s) && decide (s ≤ 10000000) && decide (b > 10000000)) ||
  (decide (10000000 < s) && decide (s ≤ 50000000) && decide (b > 50000000)) ||
  (decide (50000000 < s) && decide (s ≤ 150000000) && decide (b > 150000000)) ||
  (decide (150000000 < s) && decide (s ≤ 350000000) && decide (b > 350000000))

/-- The band function is a faithful reading of the five clauses of Art. 1(2). -/
theorem bandCovers_eq_literal (s b : Nat) : bandCovers s b = literalBands s b := by
  apply Bool.eq_iff_iff.mpr
  unfold bandCovers supplierBand literalBands
  by_cases h1 : s ≤ 2000000
  · simp [h1, Band.ceiling]; omega
  by_cases h2 : s ≤ 10000000
  · simp [h1, h2, Band.ceiling]; omega
  by_cases h3 : s ≤ 50000000
  · simp [h1, h2, h3, Band.ceiling]; omega
  by_cases h4 : s ≤ 150000000
  · simp [h1, h2, h3, h4, Band.ceiling]; omega
  by_cases h5 : s ≤ 350000000
  · simp [h1, h2, h3, h4, h5, Band.ceiling]; omega
  · simp [h1, h2, h3, h4, h5]

/-- Characterisation: covered iff the supplier is at most EUR 350m and the buyer exceeds the
    supplier's band ceiling. -/
theorem bandCovers_iff (s b : Nat) :
    bandCovers s b = true ↔ ∃ k, supplierBand s = some k ∧ b > k.ceiling := by
  unfold bandCovers
  cases h : supplierBand s with
  | none => simp
  | some k => simp

/-- A supplier's turnover never exceeds its band ceiling. -/
theorem le_ceiling {s : Nat} {k : Band} (h : supplierBand s = some k) : s ≤ k.ceiling := by
  unfold supplierBand at h
  by_cases h1 : s ≤ 2000000
  · simp [h1] at h; subst h; simp [Band.ceiling]; omega
  by_cases h2 : s ≤ 10000000
  · simp [h1, h2] at h; subst h; simp [Band.ceiling]; omega
  by_cases h3 : s ≤ 50000000
  · simp [h1, h2, h3] at h; subst h; simp [Band.ceiling]; omega
  by_cases h4 : s ≤ 150000000
  · simp [h1, h2, h3, h4] at h; subst h; simp [Band.ceiling]; omega
  by_cases h5 : s ≤ 350000000
  · simp [h1, h2, h3, h4, h5] at h; subst h; simp [Band.ceiling]; omega
  · simp [h1, h2, h3, h4, h5] at h

/-- Suppliers with a band have a turnover of at most EUR 350m. -/
theorem supplierBand_le {s : Nat} {k : Band} (h : supplierBand s = some k) : s ≤ 350000000 := by
  have := le_ceiling h
  cases k <;> simp [Band.ceiling] at this <;> omega

/-- Art. 1(2): suppliers with a turnover above EUR 350m are never protected by the bands. -/
theorem bandCovers_supplier_le {s b : Nat} (h : bandCovers s b = true) : s ≤ 350000000 := by
  obtain ⟨k, hk, _⟩ := (bandCovers_iff s b).1 h
  exact supplierBand_le hk

/-- The protected supplier always has a strictly smaller turnover than the buyer: the
    Directive protects against buyers with greater bargaining power. -/
theorem bandCovers_supplier_lt_buyer {s b : Nat} (h : bandCovers s b = true) : s < b := by
  obtain ⟨k, hk, hb⟩ := (bandCovers_iff s b).1 h
  have := le_ceiling hk
  omega

/-- Monotonicity in the buyer: a covered sale remains covered if the buyer is larger. -/
theorem bandCovers_mono_buyer {s b b' : Nat} (h : bandCovers s b = true) (hb : b ≤ b') :
    bandCovers s b' = true := by
  obtain ⟨k, hk, hlt⟩ := (bandCovers_iff s b).1 h
  exact (bandCovers_iff s b').2 ⟨k, hk, by omega⟩

/-- Buyers with a turnover of at most EUR 2m are never covered by the bands. -/
theorem not_bandCovers_small_buyer {s b : Nat} (hb : b ≤ 2000000) : bandCovers s b = false := by
  cases h : bandCovers s b
  · rfl
  · obtain ⟨k, _, hlt⟩ := (bandCovers_iff s b).1 h
    cases k <;> simp [Band.ceiling] at hlt <;> omega

/-- Counterexample: protection is not monotone in the supplier's size relative to the buyer.
    "Supplier smaller than buyer" is not enough: a EUR 3m supplier selling to a EUR 5m buyer is
    outside the bands, whereas a EUR 2m supplier selling to the same buyer is inside. -/
theorem bands_not_relative_size :
    bandCovers 2000000 5000000 = true ∧ bandCovers 3000000 5000000 = false ∧ 3000000 < 5000000 :=
  ⟨by decide, by decide, by decide⟩

/-- A sale of agricultural and food products (Art. 1(2) and Art. 2). -/
structure Sale where
  supplierTurnover : Nat
  buyerTurnover : Nat
  /-- Art. 2(3): national, regional or local authority, body governed by public law. -/
  buyerIsPublicAuthority : Bool := false
  supplierInUnion : Bool := true
  buyerInUnion : Bool := true
  /-- Art. 1(2), sixth subparagraph: agreements between suppliers and consumers excluded. -/
  buyerIsConsumer : Bool := false
  /-- Art. 2(1): Annex I TFEU products, or processed for use as food from such products. -/
  agriFoodProduct : Bool := true
  deriving Repr

/-- Art. 1(2): the Directive applies to the sale. Third subparagraph: public-authority buyers
    are covered for all suppliers up to EUR 350m whatever their turnover; fourth: supplier or
    buyer (or both) established in the Union. -/
def Sale.inScope (x : Sale) : Bool :=
  x.agriFoodProduct && !x.buyerIsConsumer && (x.supplierInUnion || x.buyerInUnion) &&
  ((x.buyerIsPublicAuthority && decide (x.supplierTurnover ≤ 350000000)) ||
    bandCovers x.supplierTurnover x.buyerTurnover)

/-- Art. 1(2), fourth subparagraph: a sale between a supplier and a buyer both established
    outside the Union is never covered. -/
theorem not_inScope_outside_union (x : Sale) (hs : x.supplierInUnion = false)
    (hb : x.buyerInUnion = false) : x.inScope = false := by
  simp [Sale.inScope, hs, hb]

/-- Art. 1(2), third subparagraph: any supplier up to EUR 350m selling agri-food products to a
    Union public authority is covered, even a supplier larger than the authority. -/
theorem public_authority_covered (x : Sale) (hp : x.buyerIsPublicAuthority = true)
    (hs : x.supplierTurnover ≤ 350000000) (hprod : x.agriFoodProduct = true)
    (hc : x.buyerIsConsumer = false) (hu : x.buyerInUnion = true) : x.inScope = true := by
  simp [Sale.inScope, hp, hs, hprod, hc, hu]

/-- No supplier above EUR 350m is ever protected, whoever the buyer. -/
theorem large_supplier_not_covered (x : Sale) (h : 350000000 < x.supplierTurnover) :
    x.inScope = false := by
  unfold Sale.inScope
  have h1 : decide (x.supplierTurnover ≤ 350000000) = false := by simp; omega
  have h2 : bandCovers x.supplierTurnover x.buyerTurnover = false := by
    cases hc : bandCovers x.supplierTurnover x.buyerTurnover
    · rfl
    · have := bandCovers_supplier_le hc; omega
  simp [h1, h2]

/-! ### Annual turnover under Recommendation 2003/361/EC (Annex, Arts. 3, 4 and 6) -/

/-- An enterprise: its own turnover and its holdings in (or by) other enterprises upstream or
    downstream, each with the turnover of the other enterprise and the percentage of capital or
    voting rights held (the higher of the two). -/
structure Enterprise where
  own : Nat
  holdings : List (Nat × Nat) := []
  deriving Repr

/-- Annex Art. 6(2) and (3): share of a related enterprise's turnover added: all of it for a
    linked enterprise (more than 50 %), pro rata for a partner enterprise (25 % to 50 %, rounded
    down to the euro), nothing below 25 %. -/
def holdingContribution (h : Nat × Nat) : Nat :=
  if h.2 > 50 then h.1 else if h.2 ≥ 25 then h.1 * h.2 / 100 else 0

/-- Turnover for Art. 1(2) of the Directive. -/
def Enterprise.turnover (e : Enterprise) : Nat :=
  e.own + (e.holdings.map holdingContribution).foldr (· + ·) 0

/-- Aggregation never lowers turnover below the enterprise's own. -/
theorem own_le_turnover (e : Enterprise) : e.own ≤ e.turnover := by
  unfold Enterprise.turnover; omega

/-- A holding below 25 % (autonomous enterprise) does not change the turnover. -/
theorem autonomous_holding_ignored (e : Enterprise) (t p : Nat) (hp : p < 25) :
    ({ e with holdings := (t, p) :: e.holdings } : Enterprise).turnover = e.turnover := by
  simp [Enterprise.turnover, holdingContribution]
  have h1 : ¬ p > 50 := by omega
  have h2 : ¬ p ≥ 25 := by omega
  simp [h1, h2]

/-- A partner holding never contributes more than the partner's whole turnover. -/
theorem holdingContribution_le (h : Nat × Nat) (hp : h.2 ≤ 100) : holdingContribution h ≤ h.1 := by
  unfold holdingContribution
  split
  · exact Nat.le_refl _
  · split
    · have : h.1 * h.2 ≤ h.1 * 100 := Nat.mul_le_mul_left _ hp
      have := Nat.div_le_div_right (c := 100) this
      simpa using this
    · exact Nat.zero_le _

/-! ## Directive 2019/633: application in time (Arts. 1(3), 1(4), 13, 14) -/

/-- Art. 14: published OJ L 111, 25.4.2019; in force on the fifth day following publication. -/
def directivePublication : Date := ⟨2019, 4, 25⟩

/-- Entry into force: 30 April 2019. -/
def directiveEntryIntoForce : Date :=
  entryIntoForce directivePublication (some (.nthDayFollowing 5))

/-- Art. 13(1): adopt and publish transposing measures by 1 May 2021, apply them by
    1 November 2021. -/
def adoptionDeadline : Date := ⟨2021, 5, 1⟩
def applicationDeadline : Date := ⟨2021, 11, 1⟩

/-- A Member State's transposition: publication and application dates of its measures. -/
structure Transposition where
  publication : Date
  application : Date
  deriving Repr

/-- Art. 13(1): timely transposition. -/
def Transposition.timely (t : Transposition) : Bool :=
  decide (t.publication ≤ adoptionDeadline) && decide (t.application ≤ applicationDeadline)

/-- Art. 1(3): agreements concluded after the date of application of the measures. -/
def Transposition.coversNewAgreement (t : Transposition) (concluded : Date) : Bool :=
  decide (t.application < concluded)

/-- Art. 1(4): agreements concluded before the publication of the measures must be brought
    into compliance within 12 months after that publication. -/
def Transposition.legacyDeadline (t : Transposition) : Date := t.publication.addMonths 12

/-- The Directive's prohibitions bind an agreement concluded on `concluded`, assessed on
    `today`. -/
def Transposition.binds (t : Transposition) (concluded today : Date) : Bool :=
  t.coversNewAgreement concluded ||
  (decide (concluded < t.publication) && decide (t.legacyDeadline ≤ today))

/-- Counterexample (a gap in the text): an agreement concluded between the publication and the
    application of the national measures is caught neither by Art. 1(3) (not concluded after
    application) nor by Art. 1(4) (not concluded before publication). National law usually fills
    the gap; the Directive as worded does not. -/
theorem transitional_gap (t : Transposition) (c : Date) (h1 : t.publication ≤ c)
    (h2 : c ≤ t.application) (today : Date) : t.binds c today = false := by
  unfold Transposition.binds Transposition.coversNewAgreement
  have : ¬ c < t.publication := Nat.not_lt.mpr h1
  have : ¬ t.application < c := Nat.not_lt.mpr h2
  simp_all

/-! ## Art. 3(1)(a): payment periods -/

/-- Art. 2(5): perishable products are liable to become unfit for sale within 30 days after
    harvest, production or processing. -/
inductive Perishability where
  | perishable
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1)(a): 30 days for perishable products, 60 days for others. -/
def paymentLimit : Perishability → Nat
  | .perishable => 30
  | .other => 60

/-- The delivery arrangement of the supply agreement. -/
inductive Delivery where
  /-- Point (i): delivery on a regular basis, agreed delivery period from `start` to `agreedEnd`. -/
  | regular (start agreedEnd : Date)
  /-- Point (ii): no regular delivery, delivery on `delivered`. -/
  | single (delivered : Date)
  deriving Repr

/-- The delivery anchor. Point (i), last sentence: the agreed delivery period is in any event
    considered not to exceed one month, so it ends at the earlier of its agreed end and the
    last day of one calendar month counted from its first day (assumption: a period starting
    1 January ends at the latest on 31 January, i.e. the day before `s.addMonths 1`). -/
def Delivery.anchor : Delivery → Nat
  | .regular s e => min e.toDays ((s.addMonths 1).toDays - 1)
  | .single d => d.toDays

/-- Payment terms of a delivery (or delivery period). -/
structure PaymentCase where
  product : Perishability
  delivery : Delivery
  /-- Date on which the amount payable is set. -/
  amountSet : Date
  /-- Second subparagraph after point (ii): where the buyer sets the amount payable, the period
      runs from the delivery anchor only. -/
  buyerSetsAmount : Bool := false
  deriving Repr

/-- Start of the payment period: the later of the delivery anchor and the day the amount is
    set, or the delivery anchor alone where the buyer sets the amount. -/
def PaymentCase.start (p : PaymentCase) : Nat :=
  if p.buyerSetsAmount then p.delivery.anchor else max p.delivery.anchor p.amountSet.toDays

/-- Last day (day number) on which payment is still in time. -/
def PaymentCase.deadline (p : PaymentCase) : Nat := p.start + paymentLimit p.product

/-- Third subparagraph of Art. 3(1): payments to which point (a) does not apply. -/
inductive PaymentExemption where
  /-- School scheme, Art. 23 of Regulation 1308/2013. -/
  | schoolScheme
  /-- Public entities providing healthcare, Art. 4(4)(b) of Directive 2011/7/EU. -/
  | publicHealthcare
  /-- Grapes or must for wine: standard contracts made binding under Art. 164 of Regulation
      1308/2013 before 1 January 2019, renewed without significant changes to the detriment
      of suppliers, and multiannual agreements. -/
  | wine (bindingBefore2019 renewedWithoutDetriment multiannual : Bool)
  deriving DecidableEq, Repr

/-- Whether the exemption applies (the wine exemption only if all its conditions hold). -/
def PaymentExemption.applies : PaymentExemption → Bool
  | .schoolScheme | .publicHealthcare => true
  | .wine b r m => b && r && m

/-- Art. 3(1)(a): the payment on `paid` is a prohibited late payment. -/
def latePayment (p : PaymentCase) (ex : Option PaymentExemption) (paid : Date) : Bool :=
  !(ex.map PaymentExemption.applies).getD false && decide (paid.toDays > p.deadline)

/-- Perishable products always have the shorter deadline. -/
theorem perishable_deadline_le (p : PaymentCase) :
    ({ p with product := .perishable } : PaymentCase).deadline ≤
      ({ p with product := .other } : PaymentCase).deadline := by
  simp [PaymentCase.deadline, PaymentCase.start, paymentLimit]

/-- The payment deadline is never earlier than the limit counted from the delivery anchor. -/
theorem anchor_le_deadline (p : PaymentCase) :
    p.delivery.anchor + paymentLimit p.product ≤ p.deadline := by
  unfold PaymentCase.deadline PaymentCase.start
  split <;> omega

/-- Where the buyer sets the amount payable, the date on which it does so is irrelevant: a
    buyer cannot delay its payment deadline by setting the price late. -/
theorem buyer_sets_amount_irrelevant (p : PaymentCase) (h : p.buyerSetsAmount = true) (d : Date) :
    ({ p with amountSet := d } : PaymentCase).deadline = p.deadline := by
  simp [PaymentCase.deadline, PaymentCase.start, h]

/-- Where the amount is set otherwise, the deadline is monotone in the date it is set. -/
theorem deadline_mono_amountSet (p : PaymentCase) {d₁ d₂ : Date} (h : d₁ ≤ d₂) :
    ({ p with amountSet := d₁ } : PaymentCase).deadline ≤
      ({ p with amountSet := d₂ } : PaymentCase).deadline := by
  simp only [PaymentCase.deadline, PaymentCase.start]
  have : d₁.toDays ≤ d₂.toDays := h
  split <;> omega

/-- Regular delivery: however long the agreed delivery period, when the buyer sets the amount
    the deadline is at most the limit counted from one month after the period's start. -/
theorem regular_deadline_capped (s e d : Date) (k : Perishability) :
    ({ product := k, delivery := .regular s e, amountSet := d, buyerSetsAmount := true } :
      PaymentCase).deadline ≤ (s.addMonths 1).toDays - 1 + paymentLimit k := by
  simp [PaymentCase.deadline, PaymentCase.start, Delivery.anchor]
  omega

/-- Payment on the anchor day itself is never late. -/
theorem pay_on_anchor_not_late (p : PaymentCase) (ex : Option PaymentExemption) (d : Date)
    (h : d.toDays = p.delivery.anchor) : latePayment p ex d = false := by
  have := anchor_le_deadline p
  unfold latePayment
  have : ¬ d.toDays > p.deadline := by omega
  simp [this]

/-- Exempt payments are never prohibited late payments under point (a). -/
theorem exempt_never_late (p : PaymentCase) (e : PaymentExemption) (h : e.applies = true)
    (d : Date) : latePayment p (some e) d = false := by
  simp [latePayment, h]

/-! ## Art. 3(1)(b): cancellation at short notice -/

/-- A cancellation of an order. -/
structure Cancellation where
  perishable : Bool
  /-- Days of notice given before the agreed delivery. -/
  noticeDays : Nat
  /-- Whether the supplier could reasonably be expected to find an alternative means of
      commercialising or using the products. -/
  alternativeReasonable : Bool
  deriving Repr

/-- Threshold below which notice is always short: 30 days, or a shorter period set by the
    Member State for a specific sector in duly justified cases (a longer one cannot lower
    protection below the Directive's, so it is capped at 30). -/
def shortNoticeThreshold (sectorPeriod : Option Nat) : Nat :=
  match sectorPeriod with
  | some n => min n 30
  | none => 30

/-- Art. 3(1)(b): the cancellation is prohibited. Only perishable products are covered. -/
def Cancellation.prohibited (c : Cancellation) (sectorPeriod : Option Nat) : Bool :=
  c.perishable && (decide (c.noticeDays < shortNoticeThreshold sectorPeriod) || !c.alternativeReasonable)

/-- Notice of less than 30 days for perishable products is always short notice (absent a
    sector rule), whatever the supplier's alternatives. -/
theorem under_30_days_prohibited (c : Cancellation) (hp : c.perishable = true)
    (hn : c.noticeDays < 30) : c.prohibited none = true := by
  simp [Cancellation.prohibited, hp, shortNoticeThreshold, hn]

/-- Point (b) never covers non-perishable products (they may fall under other points or
    national rules, Art. 9). -/
theorem nonperishable_not_b (c : Cancellation) (hp : c.perishable = false) (s : Option Nat) :
    c.prohibited s = false := by
  simp [Cancellation.prohibited, hp]

/-- The always-short threshold never exceeds 30 days. -/
theorem threshold_le_30 (s : Option Nat) : shortNoticeThreshold s ≤ 30 := by
  cases s with
  | none => simp [shortNoticeThreshold]
  | some n => exact Nat.min_le_right _ _

/-- A sector rule can only shorten the always-short period: whatever is prohibited under a
    sector rule for the always-short reason is prohibited under the default. -/
theorem sector_rule_weaker (c : Cancellation) (n : Nat) (h : c.prohibited (some n) = true) :
    c.prohibited none = true := by
  unfold Cancellation.prohibited shortNoticeThreshold at *
  have : min n 30 ≤ 30 := Nat.min_le_right _ _
  cases hp : c.perishable <;> cases ha : c.alternativeReasonable <;> simp_all <;> omega

/-! ## Art. 3(1) and (2): the black and grey lists -/

/-- Art. 3(1): practices prohibited in all circumstances. -/
inductive BlackPractice where
  | latePayment               -- (a)
  | shortNoticeCancellation   -- (b)
  | unilateralChange          -- (c)
  | unrelatedPayment          -- (d)
  | lossAfterTransfer         -- (e)
  | refuseWrittenConfirmation -- (f)
  | tradeSecrets              -- (g)
  | retaliation               -- (h)
  | complaintCosts            -- (i)
  deriving DecidableEq, Repr

/-- Art. 3(2): practices prohibited unless previously agreed in clear and unambiguous terms. -/
inductive GreyPractice where
  | returnUnsold      -- (a)
  | listingFees       -- (b)
  | promotionDiscount -- (c)
  | advertising       -- (d)
  | marketing         -- (e)
  | fittingOutStaff   -- (f)
  deriving DecidableEq, Repr

/-- A trading practice of a buyer. -/
inductive Practice where
  | black (p : BlackPractice)
  | grey (p : GreyPractice)
  deriving DecidableEq, Repr

/-- The facts relevant to the conditions attached to the list items. -/
structure Facts where
  /-- Art. 3(2): previously agreed in clear and unambiguous terms in the supply agreement or a
      subsequent agreement. -/
  agreedClearly : Bool := false
  /-- Art. 3(2), second subparagraph: promotion initiated by the buyer. -/
  promotionByBuyer : Bool := false
  /-- Period of the promotion and expected quantity specified in advance by the buyer. -/
  promotionSpecified : Bool := false
  /-- Points (e) and (i): the loss, deterioration or complaint is due to the supplier's
      negligence or fault. -/
  supplierAtFault : Bool := false
  /-- Point (f), second clause: delivery by a member to its producer organisation or
      cooperative whose statutes have similar effects to the agreement's terms. -/
  memberOfPOWithSimilarStatutes : Bool := false
  deriving Repr

/-- Art. 3(1): the black-list item is established on these facts. Points (a) and (b) are
    computed by `latePayment` and `Cancellation.prohibited`; here they are taken as
    established. -/
def BlackPractice.prohibited (p : BlackPractice) (f : Facts) : Bool :=
  match p with
  | .lossAfterTransfer | .complaintCosts => !f.supplierAtFault
  | .refuseWrittenConfirmation => !f.memberOfPOWithSimilarStatutes
  | _ => true

/-- Art. 3(2): the grey-list item is prohibited unless clearly agreed beforehand; promotional
    discounts initiated by the buyer also need the prior specification of the period and
    quantity. -/
def GreyPractice.prohibited (p : GreyPractice) (f : Facts) : Bool :=
  !f.agreedClearly || (p == .promotionDiscount && f.promotionByBuyer && !f.promotionSpecified)

/-- Art. 3(1) and (2). -/
def Practice.prohibited : Practice → Facts → Bool
  | .black p, f => p.prohibited f
  | .grey p, f => p.prohibited f

/-- Black-list practices cannot be cured by agreement: the parties' consent is irrelevant. -/
theorem black_agreement_irrelevant (p : BlackPractice) (f : Facts) (a : Bool) :
    (Practice.black p).prohibited { f with agreedClearly := a } = (Practice.black p).prohibited f := by
  cases p <;> rfl

/-- Every grey-list practice is prohibited absent a clear prior agreement. -/
theorem grey_without_agreement (p : GreyPractice) (f : Facts) (h : f.agreedClearly = false) :
    (Practice.grey p).prohibited f = true := by
  simp [Practice.prohibited, GreyPractice.prohibited, h]

/-- With a clear prior agreement, grey-list practices other than buyer-initiated promotions
    are allowed. -/
theorem grey_agreed_allowed (p : GreyPractice) (f : Facts) (h : f.agreedClearly = true)
    (hp : p ≠ .promotionDiscount) : (Practice.grey p).prohibited f = false := by
  cases p <;> simp_all [Practice.prohibited, GreyPractice.prohibited]

/-- Counterexample: agreement alone does not legalise a buyer-initiated promotion whose period
    and expected quantity were not specified in advance. -/
theorem promotion_agreement_insufficient :
    (Practice.grey .promotionDiscount).prohibited
      { agreedClearly := true, promotionByBuyer := true, promotionSpecified := false } = true := by
  decide

/-- Art. 3(3): estimates in writing owed on request for a payment required in the situations
    of Art. 3(2)(b) to (f): (payment estimate, cost estimate with its basis). The cost
    estimate is not owed for promotions (c); nothing is owed for returns (a). -/
def estimatesOwed (p : GreyPractice) (requested : Bool) : Bool × Bool :=
  if !requested then (false, false) else
  match p with
  | .returnUnsold => (false, false)
  | .promotionDiscount => (true, false)
  | _ => (true, true)

/-- Art. 3(4): the prohibitions are overriding mandatory provisions: the result does not
    depend on the law chosen for the supply agreement. -/
def prohibitedUnderChosenLaw (_chosenLaw : String) (p : Practice) (f : Facts) : Bool :=
  p.prohibited f

/-- Choice of law cannot circumvent the prohibitions (Art. 3(4)). -/
theorem choice_of_law_irrelevant (l₁ l₂ : String) (p : Practice) (f : Facts) :
    prohibitedUnderChosenLaw l₁ p f = prohibitedUnderChosenLaw l₂ p f := rfl

/-! ## Art. 9: national rules -/

/-- A national regime: which practices it prohibits on given facts. -/
def NationalRegime := Practice → Facts → Bool

/-- Art. 9(1) with Art. 3: a regime transposes the minimum list if it prohibits at least what
    the Directive prohibits (it may prohibit more). -/
def NationalRegime.meetsMinimum (r : NationalRegime) : Prop :=
  ∀ p f, Practice.prohibited p f = true → r p f = true

/-- The Directive's own list meets the minimum. -/
theorem directive_meets_minimum : NationalRegime.meetsMinimum Practice.prohibited :=
  fun _ _ h => h

/-- A stricter regime that black-lists listing fees (several Member States did so) meets the
    minimum. -/
def stricterRegime : NationalRegime := fun p f =>
  match p with
  | .grey .listingFees => true
  | _ => p.prohibited f

theorem stricter_meets_minimum : stricterRegime.meetsMinimum := by
  intro p f h
  cases p with
  | black q => exact h
  | grey q => cases q <;> first | rfl | exact h

/-- A regime that allows unrelated payments (point (d)) does not. -/
theorem lax_regime_fails :
    ¬ NationalRegime.meetsMinimum (fun p f => p != .black .unrelatedPayment && p.prohibited f) := by
  intro h
  have := h (.black .unrelatedPayment) {} rfl
  simp at this

/-! ## Arts. 5 and 6: complaints, confidentiality, powers and penalties -/

/-- Art. 5(1): a supplier may complain to the authority of its own Member State or of the
    buyer's; the authority seised is competent. -/
def competentForComplaint (supplierMS buyerMS ms : String) : Bool :=
  ms == supplierMS || ms == buyerMS

/-- Art. 5(2): who may submit a complaint. -/
inductive Complainant where
  | supplier
  /-- Producer organisations, other organisations of suppliers and their associations, at the
      request of one or more (indirect) members who consider themselves affected. -/
  | supplierOrganisation (atMembersRequest : Bool)
  /-- Other organisations with a legitimate interest in representing suppliers: at a
      supplier's request, in its interest, and independent non-profit-making legal persons. -/
  | otherOrganisation (atSuppliersRequest inSuppliersInterest independentNonProfit : Bool)
  deriving Repr

/-- Art. 5(2): standing to complain. -/
def Complainant.hasStanding : Complainant → Bool
  | .supplier => true
  | .supplierOrganisation r => r
  | .otherOrganisation r i n => r && i && n

/-- Art. 6(1)(d): the authority may abstain from a decision finding an infringement where it
    would risk revealing the complainant's identity or information the complainant identified
    under Art. 5(3) as harmful. -/
def mayAbstainFromDecision (riskOfDisclosure identifiedUnder5_3 : Bool) : Bool :=
  riskOfDisclosure && identifiedUnder5_3

/-- A national fining rule for the purposes of Art. 6(1)(e) and its second subparagraph. -/
structure FineRule where
  /-- Several requests made simultaneously to several suppliers with a single intent are
      treated as a single infringement. -/
  groupsSingleIntent : Bool
  /-- Cap on the fine for one infringement, in euros. -/
  cap : Nat
  /-- The authority or court has the discretion to set an effective, proportionate and
      dissuasive fine within the cap, considering nature, duration, recurrence and gravity. -/
  discretion : Bool
  deriving Repr

/-- C-311/24 (29 January 2026): grouping into a single infringement with a single capped fine
    is not precluded, provided the authority or court has the necessary discretion. -/
def FineRule.compatible (r : FineRule) : Bool := r.discretion && decide (r.cap > 0)

/-- The fine actually imposed for `n` simultaneous requests, given the fine `perRequest` that
    would be set for each alone: a single fine capped by the cap if grouped, else the sum of
    capped fines. -/
def FineRule.fine (r : FineRule) (n perRequest : Nat) : Nat :=
  if r.groupsSingleIntent then min (n * perRequest) r.cap else n * min perRequest r.cap

/-- C-311/24: grouping is not in itself incompatible with the Directive. -/
theorem grouping_not_decisive (r : FineRule) (g : Bool) :
    ({ r with groupsSingleIntent := g } : FineRule).compatible = r.compatible := rfl

/-- Under a grouping rule, the fine for one act with a single intent never exceeds the cap,
    however many suppliers were targeted. -/
theorem grouped_fine_le_cap (r : FineRule) (h : r.groupsSingleIntent = true) (n x : Nat) :
    r.fine n x ≤ r.cap := by
  simp [FineRule.fine, h]; omega

/-- Grouping never yields a higher fine than separate fines. -/
theorem grouped_le_separate (r : FineRule) (n x : Nat) :
    ({ r with groupsSingleIntent := true } : FineRule).fine n x ≤
      ({ r with groupsSingleIntent := false } : FineRule).fine n x := by
  simp only [FineRule.fine, ite_true, Bool.false_eq_true, ite_false]
  by_cases h : x ≤ r.cap
  · rw [Nat.min_eq_left (a := x) h]; exact Nat.min_le_left _ _
  · rw [Nat.min_eq_right (a := x) (Nat.le_of_lt (Nat.lt_of_not_le h))]
    cases n with
    | zero => simp
    | succ m =>
      have : r.cap ≤ (m + 1) * r.cap := Nat.le_mul_of_pos_left _ (by omega)
      exact Nat.le_trans (Nat.min_le_right _ _) this

/-! ## Arts. 8, 10 and 12: meetings, reports, evaluation -/

/-- Art. 10(2): by 15 March of each year, the Member States' report on the previous year. -/
def annualReportDeadline (referenceYear : Nat) : Date := ⟨referenceYear + 1, 3, 15⟩

/-- Art. 12(4): interim report by 1 November 2021. -/
def interimReportDeadline : Date := ⟨2021, 11, 1⟩

/-- Art. 12(1): first evaluation by 1 November 2025. -/
def evaluationDeadline : Date := ⟨2025, 11, 1⟩

/-- The evaluation report COM(2025) 728 was adopted on 1 December 2025. -/
def evaluationAdopted : Date := ⟨2025, 12, 1⟩

/-- The evaluation came 30 days after the Art. 12(1) date. -/
theorem evaluation_late : evaluationAdopted.toDays = evaluationDeadline.toDays + 30 := by decide

/-! ## Regulation (EU) 2026/697: cross-border enforcement cooperation -/

namespace Cooperation

/-- A Member State, by ISO code. -/
abbrev MemberState := String

/-- Publication: OJ L, 2026/697, 20 March 2026. -/
def publication : Date := ⟨2026, 3, 20⟩

/-- Art. 33: in force on the twentieth day following publication: 9 April 2026. -/
def entryIntoForceDate : Date := entryIntoForce publication none

/-- Art. 33, second paragraph: applies from 10 September 2027. -/
def applicationDate : Date := ⟨2027, 9, 10⟩

/-- The Regulation's cooperation duties bind enforcement authorities on day `d`. -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-- On 10 December 2026 the Regulation is in force but does not yet apply. -/
theorem in_force_not_applicable :
    entryIntoForceDate ≤ (⟨2026, 12, 10⟩ : Date) ∧ applies ⟨2026, 12, 10⟩ = false := by decide

/-- Art. 31(2) as printed: the delegated power runs "for a period of 5 years from 9 March
    2026". -/
def delegationStartAsPrinted : Date := ⟨2026, 3, 9⟩

/-- The anomaly: the printed start of the delegation precedes the adoption (11 March 2026)
    and the entry into force. -/
theorem delegation_start_anomaly :
    delegationStartAsPrinted < (⟨2026, 3, 11⟩ : Date) ∧ delegationStartAsPrinted < entryIntoForceDate := by
  decide

/-- Art. 31(2): end of a five-year delegation period from `start`. -/
def delegationEnd (start : Date) : Date := start.addMonths 60

/-- Art. 31(2): the Commission's report is due nine months before the end of the period. -/
def delegationReportDue (start : Date) : Date := start.addMonths 51

/-- Art. 31(2): Parliament or Council may oppose tacit extension until three months before the
    end. -/
def extensionObjectionLimit (start : Date) : Date := start.addMonths 57

/-- Art. 31(6): objection period of two months from notification, extendable by two. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 28(1): Commission report by 11 September 2031. -/
def commissionReportDeadline : Date := ⟨2031, 9, 11⟩

/-! ### Scope and definitions (Arts. 2 and 3) -/

/-- One supplier-buyer relationship; `none` = established outside the Union. -/
structure Relation where
  supplierMS : Option MemberState
  buyerMS : Option MemberState
  deriving DecidableEq, Repr

/-- Art. 3(4): one supplier and one buyer established in two different Member States. -/
def Relation.crossBorder (r : Relation) : Bool :=
  match r.supplierMS, r.buyerMS with
  | some a, some b => a != b
  | _, _ => false

/-- Chapter VI (Art. 26): supplier or buyer established outside the Union. -/
def Relation.thirdCountry (r : Relation) : Bool := r.supplierMS.isNone || r.buyerMS.isNone

/-- Remove duplicates, keeping first occurrences. -/
def dedup : List MemberState → List MemberState
  | [] => []
  | x :: xs => let r := dedup xs; if r.contains x then r else x :: r

theorem dedup_length_le (l : List MemberState) : (dedup l).length ≤ l.length := by
  induction l with
  | nil => simp [dedup]
  | cons x xs ih =>
    simp only [dedup]
    split
    · simp; omega
    · simp; omega

/-- The Member States concerned by a practice affecting several relationships (Art. 18(5):
    where buyers and suppliers are established). -/
def memberStatesConcerned (rs : List Relation) : List MemberState :=
  dedup (rs.flatMap fun r => r.supplierMS.toList ++ r.buyerMS.toList)

/-- Art. 3(5): widespread practice with a cross-border dimension: suppliers and buyers
    established in at least three Member States. -/
def widespread (rs : List Relation) : Bool := decide ((memberStatesConcerned rs).length ≥ 3)

/-- A cross-border relationship is not a third-country case. -/
theorem crossBorder_not_thirdCountry (r : Relation) (h : r.crossBorder = true) :
    r.thirdCountry = false := by
  cases r with
  | mk s b => cases s <;> cases b <;> simp_all [Relation.crossBorder, Relation.thirdCountry]

/-- A purely domestic relationship is not cross-border. -/
theorem domestic_not_crossBorder (m : MemberState) : (Relation.mk (some m) (some m)).crossBorder = false := by
  simp [Relation.crossBorder]

/-- A single supplier-buyer relationship is never widespread: it concerns at most two Member
    States, so a coordinated action (Chapter V) always needs several relationships. -/
theorem single_not_widespread (r : Relation) : widespread [r] = false := by
  unfold widespread memberStatesConcerned
  have h1 := dedup_length_le ([r].flatMap fun r => r.supplierMS.toList ++ r.buyerMS.toList)
  have h2 : ([r].flatMap fun r => r.supplierMS.toList ++ r.buyerMS.toList).length ≤ 2 := by
    cases r with
    | mk s b => cases s <;> cases b <;> simp
  simp at h1 h2 ⊢; omega

/-! ### Chapter III: mutual assistance (Arts. 7 to 14) -/

/-- Art. 7(1): reply to a request for information without delay and at the latest 90 days
    from the request, or 120 days if both authorities agree on the 30-day extension. Period
    computed under Regulation 1182/71 (`hol`: public holidays of the requested authority). -/
def informationDeadline (hol : List Date) (request : Date) (extended : Bool) : Nat :=
  periodEnd hol request (.days (if extended then 120 else 90))

/-- Art. 11: notification of a decision finding a cross-border unfair trading practice
    within 30 days of its adoption. -/
def notificationDeadline (hol : List Date) (adopted : Date) : Nat :=
  periodEnd hol adopted (.days 30)

/-- The information deadline is never less than 90 days. -/
theorem informationDeadline_ge (hol : List Date) (r : Date) (e : Bool) :
    r.toDays + 90 ≤ informationDeadline hol r e := by
  have := days_le_periodEnd hol r (if e then 120 else 90)
  unfold informationDeadline
  split at this <;> simp_all <;> omega

/-- With the agreed extension the deadline is at least 120 days. -/
theorem extended_ge_120 (hol : List Date) (r : Date) :
    r.toDays + 120 ≤ informationDeadline hol r true :=
  days_le_periodEnd hol r 120

/-- Art. 9(1) to (3): a request to enforce a fine is admissible only for a final decision and
    if the applicant authority has ascertained that the buyer lacks sufficient assets in its
    own Member State. -/
def enforcementRequestAdmissible (finalDecision insufficientAssetsAtHome : Bool) : Bool :=
  finalDecision && insufficientAssetsAtHome

/-- Types of request or measure, for refusal grounds (Art. 13) and costs (Art. 10). -/
inductive RequestKind where
  | information      -- Art. 7
  | investigation    -- Art. 8
  | enforcement      -- Art. 9
  | voluntaryInfo    -- Art. 15
  | voluntaryInvest  -- Art. 16
  deriving DecidableEq, Repr

/-- The grounds of refusal of Art. 13. -/
inductive RefusalGround where
  /-- 13(1)(a): both authorities agree the information is not needed or can be asked later. -/
  | agreedNotNeeded
  /-- Criminal investigation or judicial proceedings already initiated in the requested
      authority's Member State (13(1)(b), 13(2)(a), 13(3)(a)). -/
  | judicialInRequestedMS
  /-- Judgment given or court settlement reached in the requested authority's Member State
      (13(2)(a), 13(3)(a)). -/
  | judgmentOrSettlementInRequestedMS
  /-- The same in the applicant authority's Member State (13(1)(b), 13(2)(c), 13(3)(c)). -/
  | judicialInApplicantMS
  /-- Administrative proceedings already initiated or decision adopted in the requested
      authority's Member State (13(2)(b), 13(3)(b)). -/
  | administrativeInRequestedMS
  /-- 13(2)(d): measures not among Art. 6(1)(a) to (c) of the Directive. -/
  | measureNotProvided
  /-- 13(2)(d), 13(3)(d): request concerns sector short-notice periods under 30 days or
      stricter national rules (Art. 9(1) of the Directive). -/
  | nationalRulesOnly
  /-- 13(3)(d): the decision could not have been taken or cannot be enforced under the
      requested authority's national law. -/
  | notEnforceableNationally
  /-- 13(2)(e)(i): appropriate confidentiality protection cannot be ensured. -/
  | confidentialityNotEnsured
  /-- 13(2)(e)(ii): the complainant refused consent to share needed information (Art. 6(4)). -/
  | consentWithheld
  /-- 13(2)(f), 13(3)(e): the request lacks the information required by Art. 12. -/
  | incompleteRequest
  deriving DecidableEq, Repr

/-- Whether a ground of refusal is available for a kind of request. -/
def groundAvailable : RequestKind → RefusalGround → Bool
  | .information, g => g == .agreedNotNeeded || g == .judicialInRequestedMS || g == .judicialInApplicantMS
  | .investigation, g => g != .agreedNotNeeded && g != .notEnforceableNationally
  | .enforcement, g =>
      g == .judicialInRequestedMS || g == .judgmentOrSettlementInRequestedMS ||
      g == .judicialInApplicantMS || g == .administrativeInRequestedMS ||
      g == .nationalRulesOnly || g == .notEnforceableNationally || g == .incompleteRequest
  | .voluntaryInfo, _ => true
  | .voluntaryInvest, _ => true

/-- Art. 13 (and Arts. 15(2), 16(2)): the requested authority may refuse. For Arts. 8 and 9
    it must first consult the applicant authority. Under Arts. 15 and 16, Art. 13 does not
    apply and refusal is free (reasons required under Art. 15 only). -/
def mayRefuse (k : RequestKind) (grounds : List RefusalGround) (consulted : Bool) : Bool :=
  match k with
  | .voluntaryInfo | .voluntaryInvest => true
  | .information => grounds.any (groundAvailable .information)
  | .investigation | .enforcement => consulted && grounds.any (groundAvailable k)

/-- Whether reasons must be given for a refusal (Art. 13(4), Art. 15(2); not Art. 16(2)). -/
def reasonsRequired : RequestKind → Bool
  | .voluntaryInvest => false
  | _ => true

/-- The mandatory mechanism: without a listed ground, no refusal. -/
theorem no_ground_no_refusal (k : RequestKind) (c : Bool)
    (hk : k = .information ∨ k = .investigation ∨ k = .enforcement) : mayRefuse k [] c = false := by
  rcases hk with h | h | h <;> subst h <;> cases c <;> rfl

/-- An incomplete request (Art. 12) is a ground for refusing investigative or enforcement
    measures but not a request for information (Art. 13(1) lists only two grounds). -/
theorem incomplete_not_ground_for_information :
    mayRefuse .information [.incompleteRequest] true = false ∧
    mayRefuse .investigation [.incompleteRequest] true = true ∧
    mayRefuse .enforcement [.incompleteRequest] true = true := by decide

/-- Arts. 8 and 9: without prior consultation, even a listed ground does not justify a
    refusal. -/
theorem consultation_required (k : RequestKind) (gs : List RefusalGround)
    (hk : k = .investigation ∨ k = .enforcement) : mayRefuse k gs false = false := by
  rcases hk with h | h <;> subst h <;> rfl

/-- Confidentiality grounds exist only for investigative measures (Art. 13(2)(e)). -/
theorem confidentiality_only_investigation :
    groundAvailable .information .confidentialityNotEnsured = false ∧
    groundAvailable .enforcement .confidentialityNotEnsured = false ∧
    groundAvailable .investigation .confidentialityNotEnsured = true := by decide

/-- Art. 16(1): voluntary investigative cooperation on national short-notice periods requires
    that both Member States have set short-notice periods (under 30 days) of equal length for
    the same sector. -/
def art16ShortNoticeAvailable (applicantPeriod requestedPeriod : Option Nat) : Bool :=
  match applicantPeriod, requestedPeriod with
  | some a, some b => a == b && decide (a < 30)
  | _, _ => false

/-! ### Art. 10: costs -/

/-- Art. 10(1): no fee may be charged to suppliers for the cross-border dimension. -/
def supplierFee : Nat := 0

/-- Art. 10(2), (3): reasonable additional costs the requested authority may claim from the
    applicant, given the requested costs and whether it asked for them. For Art. 9 see
    `art9CostSplit`. -/
def additionalCostsClaimable (k : RequestKind) (costs : Nat) (requested : Bool) : Nat :=
  match k with
  | .enforcement => 0
  | _ => if requested then costs else 0

/-- Art. 10(4): for enforcement of fines, the requested authority first recovers its costs
    from the fines collected; the shortfall may be claimed from the applicant if requested.
    Returns (from fines, from applicant). -/
def art9CostSplit (costs finesCollected : Nat) (requested : Bool) : Nat × Nat :=
  (min costs finesCollected, if requested then costs - min costs finesCollected else 0)

/-- Art. 10(4): if the requested authority asks, its costs are fully covered. -/
theorem art9_costs_covered (c f : Nat) : (art9CostSplit c f true).1 + (art9CostSplit c f true).2 = c := by
  simp [art9CostSplit]; omega

/-- The applicant pays nothing where the fines collected cover the costs. -/
theorem art9_applicant_pays_nothing (c f : Nat) (r : Bool) (h : c ≤ f) :
    (art9CostSplit c f r).2 = 0 := by
  simp [art9CostSplit, Nat.min_eq_left h]

/-- The amount kept out of the fines never exceeds the fines collected. -/
theorem art9_from_fines_le (c f : Nat) (r : Bool) : (art9CostSplit c f r).1 ≤ f :=
  Nat.min_le_right _ _

/-! ### Art. 14: languages -/

/-- Art. 14(2): absent agreement, requests in the applicant's language, replies in the
    requested authority's language (courtesy English translation on request). -/
def requestLanguage (agreed : Option String) (applicantLang : String) : String :=
  agreed.getD applicantLang

def replyLanguage (agreed : Option String) (requestedLang : String) : String :=
  agreed.getD requestedLang

/-! ### Chapter V: coordinated actions (Arts. 18 to 25) -/

/-- Art. 18(1): authorities concerned must launch a coordinated action on reasonable
    suspicion of a widespread practice. -/
def mustLaunchCoordinatedAction (reasonableSuspicion : Bool) (rs : List Relation) : Bool :=
  reasonableSuspicion && widespread rs

/-- Art. 18(2): the coordinator is the authority designated by agreement or, failing
    agreement, the one that issued the Art. 24 alert. -/
def coordinator (agreed : Option MemberState) (alertIssuer : MemberState) : MemberState :=
  agreed.getD alertIssuer

/-- The grounds of Art. 19(1) for refusing to take part. -/
inductive NonParticipationGround where
  | priorProceedings        -- (a)
  | priorInvestigation      -- (b)
  | notOccurredInMS         -- (c)
  deriving DecidableEq, Repr

/-- Art. 19(1): refusal only on a listed ground; any one suffices. -/
def mayRefuseParticipation (grounds : List NonParticipationGround) : Bool := !grounds.isEmpty

/-- Art. 22(1): a coordinated action ceases when the practice has ceased in all Member States
    concerned, or when no practice was committed. -/
def actionCeases (concerned : List MemberState) (ceasedIn : MemberState → Bool)
    (noneCommitted : Bool) : Bool :=
  noneCommitted || concerned.all ceasedIn

/-- The action does not cease while the practice continues in one concerned Member State and
    a practice was committed. -/
theorem continues_if_any_ongoing (concerned : List MemberState) (ceasedIn : MemberState → Bool)
    (m : MemberState) (hm : m ∈ concerned) (hc : ceasedIn m = false) :
    actionCeases concerned ceasedIn false = false := by
  unfold actionCeases
  simp only [Bool.false_or]
  cases h : concerned.all ceasedIn
  · rfl
  · have := List.all_eq_true.1 h m hm
    simp_all

/-! ### Chapter VI: third-country operators (Arts. 26, 27) -/

/-- Art. 26(b): an alert concerning a third-country supplier or buyer may be issued where the
    practice might concern buyers or suppliers established in at least three Member States. -/
def thirdCountryAlertAvailable (rs : List Relation) : Bool :=
  rs.any Relation.thirdCountry && decide ((memberStatesConcerned rs).length ≥ 3)

/-- Art. 27(1): an authority investigating a buyer established outside the Union that does not
    cooperate may require it to designate a contact person established in the Union. -/
def mayRequireContactPerson (buyerOutsideUnion investigating notCooperating : Bool) : Bool :=
  buyerOutsideUnion && investigating && notCooperating

/-- Art. 27(3): failure to designate triggers an alert to the Commission and all authorities. -/
def mustAlertMissingContact (required designated : Bool) : Bool := required && !designated

end Cooperation

/-- Art. 15 of 32019L0633: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art15Addressees : List String := ["Member States"]

end EuLaw.Competition.UnfairTradingPractices

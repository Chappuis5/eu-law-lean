import EuLawLean.Time.Calendar

/-!
# Directive (EU) 2019/770 (Digital Content Directive): liability of the trader

Contracts for the supply of digital content and digital services to consumers. The Directive
has not been amended: the only consolidated version on EUR-Lex is the original text
(02019L0770-20190522), <https://eur-lex.europa.eu/eli/dir/2019/770/oj/eng>. Directive
(EU) 2024/1799 amends Directive 2019/771 only; goods with digital elements stay under
Directive 2019/771 (Art. 3(4) of Directive 2019/770), see `Dir2019_771.lean`.

Modelled:
* Art. 8(2): updates during the supply period (continuous supply) or the period the consumer may
  reasonably expect (single act or series of acts).
* Art. 11(2): single act or series of acts of supply: liability for a lack of conformity existing
  at the time of supply; if national law limits liability to a period, it is at least two years
  from supply (without prejudice to Art. 8(2)(b)).
* Art. 11(3): continuous supply: liability for a lack of conformity occurring or becoming
  apparent during the contractual supply period, even if an established defect is discovered
  later. National limitation periods for bringing proceedings are outside this calculation.
* Art. 12(2), (3), (4): burden of proof on the trader for one year after a single supply and for
  the whole period of a continuous supply, unless the consumer's digital environment is
  incompatible with requirements the trader made clear before the contract. The burden rule
  uses the date of manifestation. The separate cooperation rule in Art. 12(5) is outside scope.
* Art. 24(2): for these liability and proof rules, supply from 1 January 2022 is covered,
  including the part of an ongoing service supplied from that date.
* Art. 14: remedies: bringing into conformity first; price reduction only where a price is paid;
  termination not for a minor lack of conformity where a price is paid (Art. 14(6)), but
  available where the consumer pays with personal data only.
* Art. 16(3) and (4): after termination, continued use by the trader and retrieval on request of
  non-personal content provided or created by the consumer. Art. 16(2) refers personal data to
  the GDPR. Recital 71 preserves rights of non-disclosure under applicable law; whether
  such a right covers the requested item is an input.

Correction to the brief: unlike Directive 2019/771, Art. 11(2) does not itself set a two-year
liability period: the trader is liable for any lack of conformity existing at supply, and only a
national time limit, if any, must be at least two years. That is `liability := none` below.
Art. 12(2) sets the one-year presumption without a Member State option to extend it.

Periods are counted in whole months from supply unless the agreed first and last dates of
a continuous contract are specified. The period of Art. 8(2)(b) (what the consumer may
reasonably expect) is a fact given in months.
-/

namespace EuLaw.Consumer.Dir2019_770

open EuLaw.Time

/-- How the digital content or service is supplied (Art. 11(2), (3)). -/
inductive Supply where
  /-- Single act of supply. -/
  | single
  /-- Series of individual acts of supply. -/
  | series
  /-- Continuous supply over the given number of months. -/
  | continuous (months : Nat)
  deriving Repr, DecidableEq

/-- National rules: a time limit on liability for single or series supply, if any. -/
structure NationalRules where
  /-- Art. 11(2), second subparagraph: `none` if national law sets no time limit. -/
  liability : Option Nat := none
  deriving Repr, DecidableEq

/-- Art. 11(2): a national time limit is at least two years. -/
def NationalRules.lawful (r : NationalRules) : Bool :=
  match r.liability with
  | some m => 24 ≤ m
  | none => true

/-- Art. 24(2): Arts. 11 and 12 apply to supply occurring from this date.
    <https://eur-lex.europa.eu/eli/dir/2019/770/oj/eng#art_24>. -/
def applicationFrom : Date := ⟨2022, 1, 1⟩

/-- Arts. 11(3) and 12(3): the first and last calendar days on which the contract
    provides for continuous supply. -/
structure ContinuousTerm where
  firstDay : Date
  lastDay : Date
  deriving Repr

/-- Arts. 11(3), 12(3) and 24(2): the day lies in the agreed term and in the period
    covered by this Directive. -/
def ContinuousTerm.covers (term : ContinuousTerm) (day : Date) : Bool :=
  decide (applicationFrom ≤ day ∧ term.firstDay ≤ day ∧ day ≤ term.lastDay)

/-- A contract for the supply of digital content or a digital service. -/
structure Contract where
  suppliedOn : Date
  supply : Supply
  /-- Art. 3(1), Art. 14(4), (6): a price is paid (otherwise personal data are provided). -/
  pricePaid : Bool := true
  /-- Art. 8(2)(b): the period during which the consumer may reasonably expect updates, for a
      single act or series of acts of supply. -/
  expectedUpdateMonths : Nat := 0
  /-- Arts. 11(3) and 12(3): agreed calendar dates for continuous supply, if provided.
      Otherwise the existing whole-month convention uses the first supply day through
      its anniversary, inclusive. For individual acts, use the relevant act's supply date. -/
  agreedContinuousTerm : Option ContinuousTerm := none
  deriving Repr

/-- Arts. 11(3) and 12(3): use the period during which the service is due under the contract. -/
def Contract.term (c : Contract) (months : Nat) : ContinuousTerm :=
  c.agreedContinuousTerm.getD ⟨c.suppliedOn, c.suppliedOn.addMonths months⟩

/-- Art. 11(2), (3): the liability window in months from supply; `none` means no time limit. -/
def liabilityMonths (r : NationalRules) (c : Contract) : Option Nat :=
  match c.supply with
  | .continuous d => some d
  | _ => r.liability.map (max c.expectedUpdateMonths)

/-- Art. 8(2): the period during which the trader must inform of and supply updates. -/
def updateMonths (c : Contract) : Nat :=
  match c.supply with
  | .continuous d => d
  | _ => c.expectedUpdateMonths

/-- Art. 12(2), (3): number of months from supply during which the burden of proof is on the
    trader. -/
def burdenMonths (c : Contract) : Nat :=
  match c.supply with
  | .continuous d => d
  | _ => 12

/-- Art. 12(2) to (4): for a lack apparent within the applicable period, the trader bears
    the burden of proving conformity, subject to the proven, previously disclosed
    incompatibility in paragraph 4. This function assumes the consumer has not lost the
    benefit of the rule under paragraph 5.
    <https://eur-lex.europa.eu/eli/dir/2019/770/oj/eng#art_12>. -/
def burdenOnTrader (c : Contract) (apparentOn : Date) (incompatibleEnvironmentInformed : Bool) :
    Bool :=
  !incompatibleEnvironmentInformed && match c.supply with
    | .continuous months => (c.term months).covers apparentOn
    | _ => decide (applicationFrom ≤ c.suppliedOn ∧ c.suppliedOn ≤ apparentOn ∧
        apparentOn ≤ c.suppliedOn.addMonths (burdenMonths c))

/-- Art. 11(2)-(3), Art. 24(2): for continuous supply, liability for a lack under
    Arts. 7–9 follows if it occurred or became apparent during the covered term. Supply
    an occurrence date only when established for this same lack, on or before discovery.
    For individual acts a defect at the relevant supply (or an Art. 8(2)(b) update breach)
    is assumed; a date of occurrence does not extend the national manifestation period.
    <https://eur-lex.europa.eu/eli/dir/2019/770/oj/eng#art_11>. -/
def traderLiable (r : NationalRules) (c : Contract) (apparentOn : Date)
    (occurredOn : Option Date := none) : Bool :=
  match c.supply with
  | .continuous months =>
      let term := c.term months
      term.covers apparentOn || occurredOn.any fun day => term.covers day && decide (day ≤ apparentOn)
  | _ =>
      decide (applicationFrom ≤ c.suppliedOn ∧ c.suppliedOn ≤ apparentOn) &&
        (liabilityMonths r c).all fun months => decide (apparentOn ≤ c.suppliedOn.addMonths months)

/-- Art. 11(3): discovery after the end of continuous supply does not defeat liability for
    a defect established to have occurred during the covered term. Art. 12(3) attaches the
    trader's burden only to a defect that becomes apparent in that term. -/
theorem continuous_occurrence_discovered_late (r : NationalRules) (c : Contract) (months : Nat)
    (continuous : c.supply = .continuous months) (onset discovery : Date)
    (withinTerm : (c.term months).covers onset = true)
    (later : onset ≤ discovery) (outsideTerm : (c.term months).covers discovery = false) :
    traderLiable r c discovery (some onset) = true ∧ burdenOnTrader c discovery false = false := by
  simp [traderLiable, burdenOnTrader, continuous, withinTerm, later, outsideTerm]

/-- Art. 11(2): under lawful national rules, liability for single or series supply lasts at
    least two years, or has no time limit. -/
theorem single_supply_two_years (r : NationalRules) (hl : r.lawful = true) (c : Contract)
    (hs : c.supply = .single ∨ c.supply = .series) {m : Nat}
    (hm : liabilityMonths r c = some m) : 24 ≤ m := by
  unfold NationalRules.lawful at hl
  unfold liabilityMonths at hm
  rcases hs with hs | hs <;> rw [hs] at hm <;>
  · cases hr : r.liability with
    | none => rw [hr] at hm; cases hm
    | some n =>
      rw [hr] at hl hm
      simp only [decide_eq_true_eq] at hl
      simp only [Option.map_some, Option.some.injEq] at hm
      omega

/-- Art. 11(2) "without prejudice to Art. 8(2)(b)": a national time limit never cuts off
    liability before the end of the period during which updates are expected. -/
theorem single_supply_covers_updates (r : NationalRules) (c : Contract)
    (hs : c.supply = .single ∨ c.supply = .series) {m : Nat}
    (hm : liabilityMonths r c = some m) : updateMonths c ≤ m := by
  unfold liabilityMonths at hm
  unfold updateMonths
  rcases hs with hs | hs <;> rw [hs] at hm ⊢ <;>
  · cases hr : r.liability with
    | none => rw [hr] at hm; cases hm
    | some n =>
      rw [hr] at hm
      simp only [Option.map_some, Option.some.injEq] at hm
      dsimp only
      omega

/-- Art. 11(3), Art. 8(2)(a), Art. 12(3): for continuous supply, liability, updates and the
    burden of proof all cover the whole supply period, whatever the national rules. -/
theorem continuous_whole_period (r : NationalRules) (c : Contract) (d : Nat)
    (hs : c.supply = .continuous d) :
    liabilityMonths r c = some d ∧ updateMonths c = d ∧ burdenMonths c = d := by
  simp [liabilityMonths, updateMonths, burdenMonths, hs]

/-- Art. 12(2): for a single act of supply the reversed burden lasts one year. -/
theorem single_burden_one_year (c : Contract) (hs : c.supply = .single) : burdenMonths c = 12 := by
  simp [burdenMonths, hs]

/-- Art. 12(4): the burden is not on the trader where the incompatible environment was
    disclosed. -/
theorem environment_exception (c : Contract) (d : Date) : burdenOnTrader c d true = false := by
  simp [burdenOnTrader]

/-! ## Remedies (Art. 14) -/

/-- Facts after a lack of conformity. -/
structure RemedyFacts where
  /-- Art. 14(2), (4)(a): bringing into conformity is impossible or disproportionate. -/
  cureUnavailable : Bool := false
  /-- Art. 14(4)(b): not brought into conformity within a reasonable time, free of charge and
      without significant inconvenience (Art. 14(3)). -/
  notCured : Bool := false
  /-- Art. 14(4)(c): a lack appears despite the trader's attempt. -/
  reappeared : Bool := false
  /-- Art. 14(4)(d): the lack is so serious as to justify immediate reduction or termination. -/
  serious : Bool := false
  /-- Art. 14(4)(e): the trader will not cure in a reasonable time or without significant
      inconvenience. -/
  traderWillNot : Bool := false
  /-- Art. 14(6): the lack is only minor (burden on the trader). -/
  minor : Bool := false
  deriving Repr, DecidableEq

/-- Art. 14(4): a ground for the second tier of remedies. -/
def secondTier (f : RemedyFacts) : Bool :=
  f.cureUnavailable || f.notCured || f.reappeared || f.serious || f.traderWillNot

/-- Art. 14(2): the consumer is entitled to have the content brought into conformity. -/
def cureAvailable (f : RemedyFacts) : Bool := !f.cureUnavailable

/-- Art. 14(4), (5): price reduction, only where a price is paid. -/
def priceReduction (c : Contract) (f : RemedyFacts) : Bool := c.pricePaid && secondTier f

/-- Art. 14(4), (6): termination; where a price is paid, not for a minor lack. -/
def termination (c : Contract) (f : RemedyFacts) : Bool :=
  secondTier f && (!c.pricePaid || !f.minor)

/-- Art. 14(4): no reduction or termination without a ground of Art. 14(4). -/
theorem second_tier_needs_ground (c : Contract) (f : RemedyFacts) (h : secondTier f = false) :
    priceReduction c f = false ∧ termination c f = false := by
  simp [priceReduction, termination, h]

/-- Art. 14(6): where a price is paid, no termination for a minor lack. -/
theorem minor_no_termination (c : Contract) (f : RemedyFacts) (hp : c.pricePaid = true)
    (hm : f.minor = true) : termination c f = false := by
  simp [termination, hp, hm]

/-- Art. 14(6) applies only to contracts with a price: a consumer who provided personal data can
    terminate even for a minor lack, once a ground of Art. 14(4) exists. -/
theorem data_termination_even_if_minor (c : Contract) (f : RemedyFacts)
    (hp : c.pricePaid = false) (h : secondTier f = true) : termination c f = true := by
  simp [termination, hp, h]

/-- Art. 14(4), (5): no price reduction without a price. -/
theorem no_reduction_without_price (c : Contract) (f : RemedyFacts) (hp : c.pricePaid = false) :
    priceReduction c f = false := by
  simp [priceReduction, hp]

/-! ## Consumer content after termination (Art. 16(3) and (4)) -/

/-- Art. 16(3)(c): whether the trader aggregated the content with other data and, if so,
    what it would take to separate it. -/
inductive Aggregation where
  | none
  | separable
  | disproportionateEffort
  | inseparable
  deriving DecidableEq, Repr

/-- Art. 16(3) and (4): one item of non-personal content provided or created by the consumer
    through use of the digital content or service. The termination is one to which Art. 16 applies. -/
structure ConsumerContent where
  /-- Art. 16(3)(a): the item has no utility outside the supplied content or service. -/
  noOutsideUtility : Bool := false
  /-- Art. 16(3)(b): the item relates only to the consumer's activity in the supplied
      content or service. -/
  solelyUsageActivity : Bool := false
  aggregation : Aggregation := .none
  /-- Art. 16(3)(d): the consumer and others generated the item together. -/
  jointlyGenerated : Bool := false
  /-- Art. 16(3)(d): other consumers can continue to use this item. -/
  othersCanStillUse : Bool := false
  deriving Repr

/-- Art. 16(4), first subparagraph: an item eligible for retrieval under the Directive
    falls outside the three exceptions in Art. 16(3)(a) to (c). -/
def ConsumerContent.retrievable (c : ConsumerContent) : Bool :=
  !(c.noOutsideUtility || c.solelyUsageActivity ||
    c.aggregation == .disproportionateEffort || c.aggregation == .inseparable)

/-- Art. 16(3)(a) to (d): whether the trader must refrain from using the item. -/
def ConsumerContent.traderMustRefrain (c : ConsumerContent) : Bool :=
  c.retrievable && !(c.jointlyGenerated && c.othersCanStillUse)

/-- Art. 16(4), first subparagraph: the trader's duty to make the item available arises
    on the consumer's request. Recital 71 preserves the trader's right under applicable law
    to withhold specific content. Set `lawAllowsWithholding` only if applicable law actually
    entitles or obliges this trader to withhold this item from this consumer. An unsupported
    assertion by the trader does not establish that fact. The default assumes no such ground. -/
def ConsumerContent.mustMakeAvailable (c : ConsumerContent) (requested : Bool)
    (lawAllowsWithholding : Bool := false) : Bool :=
  requested && c.retrievable && !lawAllowsWithholding

/-- Art. 16(4), second subparagraph: terms on which the consumer can retrieve the item.
    The charge is for retrieval, excluding costs of the consumer's own digital environment
    such as network connection costs (recital 71).
    A reasonable time is assessed on the facts of the case. -/
structure Retrieval where
  chargeCents : Nat
  withoutTraderHindrance : Bool
  withinReasonableTime : Bool
  commonlyUsedFormat : Bool
  machineReadableFormat : Bool
  deriving Repr

/-- Art. 16(4), second subparagraph: the five requirements for retrieval are cumulative. -/
def Retrieval.complies (r : Retrieval) : Bool :=
  r.chargeCents == 0 && r.withoutTraderHindrance && r.withinReasonableTime &&
    r.commonlyUsedFormat && r.machineReadableFormat

/-- Art. 16(3) and (4): if the trader must stop using an item and has no separate legal
    ground to withhold it, the requesting consumer is entitled to have it made available. -/
theorem retrievable_on_request_of_restricted_use (c : ConsumerContent)
    (h : c.traderMustRefrain = true) : c.mustMakeAvailable true = true := by
  cases hr : c.retrievable <;> simp_all [ConsumerContent.traderMustRefrain,
    ConsumerContent.mustMakeAvailable]

/-- Art. 16(4), recital 71: a legal right to withhold this particular item removes the
    disclosure obligation even for an otherwise eligible item requested by the consumer. -/
theorem no_disclosure_duty_when_withholding_lawful (c : ConsumerContent) :
    c.mustMakeAvailable true true = false := by simp [ConsumerContent.mustMakeAvailable]

/-- Art. 16(3)(d) and (4): a retrievable joint work still usable by others falls under the
    continued-use exception. Absent a legal ground for withholding this work, the trader
    must make it available to the requesting consumer. -/
theorem joint_content_on_request (c : ConsumerContent) (hr : c.retrievable = true)
    (hj : c.jointlyGenerated = true) (hu : c.othersCanStillUse = true) :
    c.traderMustRefrain = false ∧ c.mustMakeAvailable true = true := by
  simp [ConsumerContent.traderMustRefrain, ConsumerContent.mustMakeAvailable, hr, hj, hu]

/-! ### Art. 26 of 32019L0770: entry into force -/

/-- Art. 26 of 32019L0770: publication in the Official Journal on 22 May 2019. -/
def art26Publication : EuLaw.Time.Date := ⟨2019, 5, 22⟩

/-- Art. 26 of 32019L0770: entry into force on the twentieth day following its publication, that is 11 June 2019. -/
def art26EntryIntoForce : EuLaw.Time.Date := ⟨2019, 6, 11⟩

/-- Art. 27 of 32019L0770: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art27Addressees : List String := ["Member States"]

end EuLaw.Consumer.Dir2019_770

import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.IP.Enforcement

/-!
# Legal protection of designs: Directive 98/71/EC, with the switch to Directive (EU) 2024/2823

* Directive 98/71/EC of the European Parliament and of the Council of 13 October 1998 on the
  legal protection of designs, OJ L 289, 28.10.1998, p. 28, CELEX 31998L0071,
  ELI <http://data.europa.eu/eli/dir/1998/71/oj>. Version used: the original text, the only
  version on CELLAR (no amending act or corrigendum recorded, no consolidated version).
* Directive (EU) 2024/2823 of the European Parliament and of the Council of 23 October 2024 on
  the legal protection of designs (recast), OJ L, 2024/2823, 18.11.2024, CELEX 32024L2823,
  ELI <http://data.europa.eu/eli/dir/2024/2823/oj>, read on CELLAR on 11 December 2026.

## Legal status on 11 December 2026

Directive 98/71 entered into force on 17 November 1998 (Art. 20: twentieth day following
publication on 28 October 1998); transposition by 28 October 2001 (Art. 19(1)). The recast
Directive 2024/2823 entered into force on 8 December 2024 (Art. 38: twentieth day following
publication on 18 November 2024); Member States must transpose Arts. 2, 3, 6, 10 to 19, 21,
23 to 30, 32 and 33 by 9 December 2027 (Art. 36(1)); Arts. 4, 5, 7, 8, 9, 20 and 22 apply from
9 December 2027 (Art. 38, second paragraph); Directive 98/71 is repealed with effect from
9 December 2027 (Art. 37). On 11 December 2026 the 98/71 rules therefore govern; `regimeOn`
switches to the recast on 9 December 2027.

## Checked figures and rules

* Art. 1: design, product (computer programs excluded), complex product.
* Art. 2: registered national, Benelux and international design rights and applications.
* Art. 3: protection by registration; novelty and individual character; component parts of
  complex products only if visible in normal use (maintenance, servicing, repair excluded).
* Art. 4: novelty; identical means differing only in immaterial details.
* Art. 5: individual character, overall impression on the informed user; degree of freedom of
  the designer taken into account (an input of the assessment).
* Art. 6: disclosure, the specialised-circles safeguard, confidentiality, the 12-month grace
  period for disclosures by the designer (6(2)) and for abusive disclosures (6(3)).
* Art. 7: features solely dictated by technical function and must-fit features excluded,
  modular systems allowed (7(3)).
* Art. 8: public policy and morality.
* Art. 9: scope of protection (no different overall impression on the informed user).
* Art. 10: five-year periods from the filing date, renewable up to 25 years in total.
* Art. 11: mandatory and optional grounds of refusal and invalidity, who may invoke them,
  maintenance in amended form (11(7)).
* Art. 12(1): acts covered by the exclusive right.
* Art. 13: limitations (private non-commercial, experimental, citation and teaching with its
  three conditions, foreign ships and aircraft).
* Art. 14: transitional repair clause, a standstill that only allows liberalising changes
  ("freeze plus").
* Art. 15: Union-wide exhaustion, no international exhaustion.
* Art. 17: cumulation with copyright, from creation or fixation.
* Art. 19(1): transposition by 28 October 2001.
* Art. 20: entry into force on the twentieth day following publication (17 November 1998).
* Directive 2024/2823, key differences only: digital acts and goods in transit (Art. 16(2)(d),
  16(3)); referential use and comment, critique or parody limitations (Art. 18); the repair
  clause with the consumer information duty and the derogation until 9 December 2032 for
  Member States protecting spare parts on 8 December 2024 (Art. 19); Art. 23 copyright.

## Case law (operative parts read on CELLAR on 11 December 2026)

* C-395/16 DOCERAM (8 March 2018), on Art. 8(1) of Regulation No 6/2002, worded as Art. 7(1):
  features are solely dictated by technical function when that function is the only factor
  which determined them; the existence of alternative designs is not decisive.
* C-345/13 Karen Millen Fashions (19 June 2014), on Art. 6 of Regulation No 6/2002, worded as
  Art. 5(1): the comparison is with one or more earlier designs taken individually, not with a
  combination of features drawn from several earlier designs.
* C-683/17 Cofemel (12 September 2019): Art. 2(a) of Directive 2001/29 precludes national law
  from granting copyright to designs on the ground that they generate an aesthetically
  significant visual effect; a work requires originality (free and creative choices) and a
  subject matter identifiable with sufficient precision and objectivity (paras 29 to 34, 53 to
  55). This constrains the second sentence of Art. 17.

## Assumptions

* Novelty and individual character are assessed against a list of earlier disclosures, each a
  single earlier design (Karen Millen): the comparison outcome ("identical", "same overall
  impression", the latter taking the designer's freedom into account) is an input.
* For a component part (Art. 3(3)(b)), the comparison inputs concern its visible features.
* The 12-month period of Art. 6(2)(b) excludes the filing (or priority) date and reaches back
  to the same calendar day twelve months earlier, inclusive (`withinGrace`).
* A design whose features are all excluded by Art. 7 does not meet Art. 7; one with some
  excluded features is protected for the rest (`protectedFeatures`).
* A complex product has at least two replaceable components.
* Protection runs from registration (Art. 10, "upon registration") until the anniversary of
  the filing date at the end of the last period paid; the exact last day is left to national
  law.
* Art. 11(1)(d): a conflicting design made public on the filing date itself is treated as made
  public "after" it, so that Arts. 4, 5 and 11(1)(d) dovetail.
* Art. 11: grounds (a) and (b) are not restricted as to who may invoke them (the Directive is
  silent; standing is national procedure).
* Art. 12(1) lists acts "in particular": the digital and transit acts expressly added by
  2024/2823 are modelled as not listed under 98/71, not as permitted.
* Art. 14 is read as binding until the repeal of 98/71 on 9 December 2027, although 2024/2823
  was adopted on 23 October 2024: the recast's own repair clause and its derogation are tied to
  9 December 2027 and 8 December 2024 (Art. 19(4)), not to its adoption.
* Art. 19(4) of 2024/2823: "until 9 December 2032" is read as exclusive of that day.

Not modelled: Arts. 12(2) and 11(8) (spent transitional rules for acts and applications before
transposition), Art. 11(9) (invalidity after lapse or surrender), Art. 16 (relationship to
other forms of protection, a saving clause), Art. 18 (Commission review), Art. 19(1) second
subparagraph and 19(2) (reference and communication duties), Art. 21 (addressees), and of
2024/2823 the extended design and product definitions (animation, non-physical products)
and the other Chapter 3 procedures (application, examination, renewal). See
`EuLawLean.IP.DesignPublication` for Art. 30 of the recast on deferred publication.
-/

namespace EuLaw.IP.Designs

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Dates and the switch to the recast -/

/-- Art. 20 of 98/71: publication in OJ L 289 of 28 October 1998. -/
def published98 : Date := ⟨1998, 10, 28⟩

/-- Art. 20 of 98/71: entry into force on the twentieth day following publication. -/
def inForce98 : Date := ⟨1998, 11, 17⟩

/-- Art. 20 of 98/71, computed with the reusable entry-into-force rule. -/
theorem inForce98_eq : entryIntoForce published98 none = inForce98 := by decide

/-- Art. 19(1) of 98/71: transposition deadline. -/
def transposition98 : Date := ⟨2001, 10, 28⟩

/-- Art. 38 of 2024/2823: publication in the OJ L series of 18 November 2024. -/
def published2823 : Date := ⟨2024, 11, 18⟩

/-- Art. 38 of 2024/2823: entry into force on the twentieth day following publication. -/
def inForce2823 : Date := ⟨2024, 12, 8⟩

/-- Art. 38 of 2024/2823, computed with the reusable entry-into-force rule. -/
theorem inForce2823_eq : entryIntoForce published2823 none = inForce2823 := by decide

/-- Art. 36(1) of 2024/2823: transposition deadline; Art. 38: date of application of
    Arts. 4, 5, 7, 8, 9, 20 and 22. -/
def transposition2823 : Date := ⟨2027, 12, 9⟩

/-- Art. 37 of 2024/2823: repeal of Directive 98/71 with effect from 9 December 2027. -/
def repeal98 : Date := ⟨2027, 12, 9⟩

/-- Art. 19(4) of 2024/2823: end of the derogation for spare-part protection. -/
def repairDerogationEnd : Date := ⟨2032, 12, 9⟩

/-- The Union regime governing registered designs on a date (Art. 37 of 2024/2823). -/
inductive Regime where
  /-- Directive 98/71/EC. -/
  | dir98_71
  /-- Directive (EU) 2024/2823. -/
  | dir2024_2823
  deriving DecidableEq, Repr

/-- Art. 37 and Art. 36(1) of 2024/2823: 98/71 before 9 December 2027, the recast from then. -/
def regimeOn (d : Date) : Regime := if d < repeal98 then .dir98_71 else .dir2024_2823

/-- Art. 37 of 2024/2823: on 11 December 2026 Directive 98/71 still governs. -/
theorem regime_reference_date : regimeOn ⟨2026, 12, 11⟩ = .dir98_71 := by decide

/-- Art. 37 of 2024/2823: the switch happens on 9 December 2027. -/
theorem regime_switch :
    regimeOn ⟨2027, 12, 8⟩ = .dir98_71 ∧ regimeOn ⟨2027, 12, 9⟩ = .dir2024_2823 := by decide

/-- Art. 37 of 2024/2823: once the recast governs, it keeps governing. -/
theorem regimeOn_mono {a b : Date} (h : a ≤ b) (ha : regimeOn a = .dir2024_2823) :
    regimeOn b = .dir2024_2823 := by
  unfold regimeOn at *
  by_cases hb : b < repeal98
  · have hab : a < repeal98 := Nat.lt_of_le_of_lt h hb
    simp only [hab, ↓reduceIte] at ha
    cases ha
  · simp only [hb, ↓reduceIte]

/-! ## Definitions and scope (Arts. 1 and 2) -/

/-- Art. 1(b), (c): a product, described by the facts the definitions turn on. -/
structure Product where
  /-- Art. 1(b): an industrial or handicraft item (parts, packaging, get-up, graphic symbols and
      typefaces included). -/
  industrialOrHandicraft : Bool
  /-- Art. 1(b): computer programs are excluded. -/
  computerProgram : Bool
  /-- Art. 1(c): number of components which can be replaced, permitting disassembly and
      reassembly. -/
  replaceableComponents : Nat
  deriving DecidableEq, Repr

/-- Art. 1(b): a product within the meaning of the Directive. -/
def Product.isProduct (p : Product) : Bool := p.industrialOrHandicraft && !p.computerProgram

/-- Art. 1(c): a complex product is composed of multiple replaceable components. -/
def Product.isComplex (p : Product) : Bool := 2 ≤ p.replaceableComponents

/-- Art. 2(1): the register (or arrangement) under which a design right exists. -/
inductive Registration where
  /-- Art. 2(1)(a): central industrial property office of a Member State. -/
  | nationalOffice
  /-- Art. 2(1)(b): Benelux Design Office. -/
  | benelux
  /-- Art. 2(1)(c): international arrangements with effect in a Member State. -/
  | international
  /-- Unregistered designs: outside the Directive (Art. 16 leaves them to other law). -/
  | unregistered
  deriving DecidableEq, Repr

/-- Art. 2(1): the Directive covers registered rights and applications for them. -/
def Registration.inScope : Registration → Bool
  | .unregistered => false
  | _ => true

/-! ## Excluded features (Art. 7) -/

/-- Art. 7: the facts about one feature of appearance of the product. -/
structure Feature where
  /-- Art. 7(1) as read in C-395/16 DOCERAM: the technical function is the only factor which
      determined the feature. -/
  technicalFunctionOnlyFactor : Bool
  /-- C-395/16 DOCERAM: whether alternative designs exist; not decisive. -/
  alternativeDesignsExist : Bool
  /-- Art. 7(2): the feature must be reproduced in its exact form and dimensions to permit a
      mechanical connection with another product (must-fit). -/
  mustFit : Bool
  /-- Art. 7(3): the feature serves multiple assembly or connection of mutually interchangeable
      products within a modular system. -/
  modularSystem : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1), C-395/16 DOCERAM: solely dictated by technical function. -/
def Feature.solelyTechnical (f : Feature) : Bool := f.technicalFunctionOnlyFactor

/-- Art. 7: a design right may subsist in the feature; Art. 7(3) lifts only the must-fit
    exclusion of Art. 7(2), not the technical-function exclusion of Art. 7(1). -/
def Feature.subsists (f : Feature) : Bool := !f.solelyTechnical && (!f.mustFit || f.modularSystem)

/-- Art. 7(2): a must-fit feature outside a modular system is excluded. -/
theorem mustFit_excluded (f : Feature) (h1 : f.mustFit = true) (h2 : f.modularSystem = false) :
    f.subsists = false := by
  simp [Feature.subsists, h1, h2]

/-- Art. 7(3): a must-fit feature of a modular system may be protected, if not solely technical. -/
theorem modular_allowed (f : Feature) (h1 : f.modularSystem = true)
    (h2 : f.solelyTechnical = false) : f.subsists = true := by
  simp [Feature.subsists, h1, h2]

/-- Art. 7(1) and 7(3): the modular-system exception does not save a feature solely dictated by
    technical function (counterexample to "modular features are always protectable"). -/
theorem modular_not_enough :
    (Feature.subsists ⟨true, false, true, true⟩) = false := by decide

/-- C-395/16 DOCERAM: the existence of alternative designs does not change the outcome. -/
theorem alternatives_not_decisive (f : Feature) (b : Bool) :
    ({ f with alternativeDesignsExist := b } : Feature).subsists = f.subsists := rfl

/-! ## Disclosure, novelty and individual character (Arts. 4, 5 and 6) -/

/-- Arts. 4 and 5: the relevant date, the priority date if priority is claimed, else the filing
    date. -/
def referenceDate (filing : Date) (priority : Option Date) : Date := priority.getD filing

/-- Arts. 4 to 6: one earlier design that was disclosed, taken individually
    (C-345/13 Karen Millen Fashions). -/
structure Disclosure where
  /-- Art. 6(1): date on which the design was published, exhibited, used in trade or otherwise
      disclosed. -/
  date : Date
  /-- Art. 4: identical to the design claimed, or differing only in immaterial details. -/
  identical : Bool
  /-- Art. 5: produces the same overall impression on the informed user, taking into account
      the degree of freedom of the designer (Art. 5(2)). -/
  sameOverallImpression : Bool
  /-- Art. 6(1): could reasonably have become known in the normal course of business to the
      circles specialised in the sector concerned, operating within the Community. -/
  knowableToSpecialisedCircles : Bool
  /-- Art. 6(1), second sentence: disclosed only to a third person under explicit or implicit
      conditions of confidentiality. -/
  confidentialOnly : Bool
  /-- Art. 6(2)(a): made available by the designer, the successor in title, or a third person
      as a result of information provided or action taken by them. -/
  byDesigner : Bool
  /-- Art. 6(3): made available as a consequence of an abuse in relation to the designer or
      the successor in title. -/
  abuse : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2)(b): length of the grace period in months. -/
def gracePeriodMonths : Nat := 12

/-- Art. 6(2)(b): the disclosure falls in the 12-month period preceding the reference date. -/
def withinGrace (disclosure ref : Date) : Bool :=
  decide (disclosure < ref) && decide (ref ≤ disclosure.addMonths gracePeriodMonths)

/-- Art. 6(2) and 6(3): the disclosure is disregarded under the grace period. -/
def Disclosure.graceApplies (p : Disclosure) (ref : Date) : Bool :=
  (p.byDesigner || p.abuse) && withinGrace p.date ref

/-- Art. 6(1): the design was made available to the public before the reference date. -/
def Disclosure.madeAvailable (p : Disclosure) (ref : Date) : Bool :=
  decide (p.date < ref) && p.knowableToSpecialisedCircles && !p.confidentialOnly

/-- Arts. 4 to 6: the disclosure is taken into consideration against the design claimed. -/
def Disclosure.counts (p : Disclosure) (ref : Date) : Bool :=
  p.madeAvailable ref && !p.graceApplies ref

/-- Art. 4: novelty, no identical earlier design taken into consideration. -/
def isNew (ref : Date) (prior : List Disclosure) : Bool :=
  !prior.any (fun p => p.counts ref && p.identical)

/-- Art. 5(1): individual character, every earlier design taken into consideration, taken
    individually (C-345/13 Karen Millen Fashions), produces a different overall impression. -/
def hasIndividualCharacter (ref : Date) (prior : List Disclosure) : Bool :=
  !prior.any (fun p => p.counts ref && p.sameOverallImpression)

/-- Art. 6(2): the grace period is 12 months. -/
theorem gracePeriod_twelve : gracePeriodMonths = 12 := rfl

/-- Art. 6(2): a disclosure by the designer within the grace period is disregarded. -/
theorem grace_disclosure_ignored (ref : Date) (p : Disclosure) (hd : p.byDesigner = true)
    (hw : withinGrace p.date ref = true) : p.counts ref = false := by
  simp [Disclosure.counts, Disclosure.graceApplies, hd, hw]

/-- Art. 6(2)(a): the grace period does not help against an independent third-party
    disclosure. -/
theorem third_party_counts (ref : Date) (p : Disclosure) (h1 : p.byDesigner = false)
    (h2 : p.abuse = false) : p.counts ref = p.madeAvailable ref := by
  simp [Disclosure.counts, Disclosure.graceApplies, h1, h2]

/-- Art. 6(1), second sentence: a disclosure only in confidence never counts. -/
theorem confidential_never_counts (ref : Date) (p : Disclosure) (h : p.confidentialOnly = true) :
    p.counts ref = false := by
  simp [Disclosure.counts, Disclosure.madeAvailable, h]

/-- Arts. 4 and 5: when an identical design always gives the same overall impression, a design
    with individual character is new. -/
theorem new_of_individualCharacter {ref : Date} {prior : List Disclosure}
    (hc : ∀ p ∈ prior, p.identical = true → p.sameOverallImpression = true)
    (h : hasIndividualCharacter ref prior = true) : isNew ref prior = true := by
  simp only [isNew, hasIndividualCharacter, Bool.not_eq_true', List.any_eq_false,
    Bool.and_eq_true, not_and] at *
  intro p hp hcount hid
  exact h p hp hcount (hc p hp hid)

/-- Art. 4: adding prior art can only take novelty away. -/
theorem isNew_cons {ref : Date} {p : Disclosure} {prior : List Disclosure}
    (h : isNew ref (p :: prior) = true) : isNew ref prior = true := by
  simp only [isNew, Bool.not_eq_true', List.any_eq_false, Bool.and_eq_true, not_and,
    List.mem_cons, forall_eq_or_imp] at *
  exact h.2

/-- Art. 5: adding prior art can only take individual character away. -/
theorem individualCharacter_cons {ref : Date} {p : Disclosure} {prior : List Disclosure}
    (h : hasIndividualCharacter ref (p :: prior) = true) :
    hasIndividualCharacter ref prior = true := by
  simp only [hasIndividualCharacter, Bool.not_eq_true', List.any_eq_false, Bool.and_eq_true,
    not_and, List.mem_cons, forall_eq_or_imp] at *
  exact h.2

/-! ## Protection requirements (Arts. 3, 7 and 8) -/

/-- Arts. 1, 3, 7 and 8: a design as filed. -/
structure Design where
  /-- Art. 1(a): the appearance of the whole or a part of a product resulting from its
      features (lines, contours, colours, shape, texture, materials, ornamentation). -/
  appearance : Bool
  /-- Art. 1(b): the product to which the design is applied or in which it is incorporated. -/
  product : Product
  /-- Art. 3(3): the product is a component part of a complex product. -/
  componentPart : Bool
  /-- Art. 3(3)(a), 3(4): the component remains visible during normal use by the end user
      (maintenance, servicing and repair excluded). -/
  visibleInNormalUse : Bool
  /-- Art. 7: the features of appearance. -/
  features : List Feature
  /-- Art. 8: contrary to public policy or to accepted principles of morality. -/
  contraryToPublicPolicy : Bool
  deriving DecidableEq, Repr

/-- Art. 1(a), (b): the subject matter is a design of a product. -/
def Design.isDesign (d : Design) : Bool := d.appearance && d.product.isProduct

/-- Art. 7: the features in which a design right may subsist. -/
def Design.protectedFeatures (d : Design) : List Feature := d.features.filter Feature.subsists

/-- Art. 3(3)(a): a component part qualifies only if visible in normal use. -/
def Design.visibilityMet (d : Design) : Bool := !d.componentPart || d.visibleInNormalUse

/-- Arts. 3 to 8: the requirements for protection; Art. 11(1)(a) and (b) refuse or invalidate
    a design that fails them. -/
def meetsRequirements (d : Design) (ref : Date) (prior : List Disclosure) : Bool :=
  d.isDesign && d.visibilityMet && isNew ref prior && hasIndividualCharacter ref prior &&
    !d.protectedFeatures.isEmpty && !d.contraryToPublicPolicy

/-- Art. 3(3): a component part invisible in normal use (for example under the bonnet) is never
    protected. -/
theorem invisible_component_unprotected (d : Design) (ref : Date) (prior : List Disclosure)
    (h1 : d.componentPart = true) (h2 : d.visibleInNormalUse = false) :
    meetsRequirements d ref prior = false := by
  simp [meetsRequirements, Design.visibilityMet, h1, h2]

/-- Art. 8: a design contrary to public policy is never protected. -/
theorem publicPolicy_unprotected (d : Design) (ref : Date) (prior : List Disclosure)
    (h : d.contraryToPublicPolicy = true) : meetsRequirements d ref prior = false := by
  simp [meetsRequirements, h]

/-- Arts. 4 and 5: protection is antitone in the prior art. -/
theorem meetsRequirements_cons {d : Design} {ref : Date} {p : Disclosure}
    {prior : List Disclosure} (h : meetsRequirements d ref (p :: prior) = true) :
    meetsRequirements d ref prior = true := by
  simp only [meetsRequirements, Bool.and_eq_true] at *
  obtain ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ := h
  exact ⟨⟨⟨⟨⟨h1, h2⟩, isNew_cons h3⟩, individualCharacter_cons h4⟩, h5⟩, h6⟩

/-- Art. 7: a design consisting only of must-fit features (no modular system) is not
    protected. -/
theorem only_mustFit_unprotected (d : Design) (ref : Date) (prior : List Disclosure)
    (h : ∀ f ∈ d.features, f.mustFit = true ∧ f.modularSystem = false) :
    meetsRequirements d ref prior = false := by
  have he : d.protectedFeatures = [] := by
    unfold Design.protectedFeatures
    rw [List.filter_eq_nil_iff]
    intro f hf
    obtain ⟨h1, h2⟩ := h f hf
    simp [mustFit_excluded f h1 h2]
  simp [meetsRequirements, he]

/-! ## Term of protection (Art. 10) -/

/-- Art. 10: length of each period in years. -/
def periodYears : Nat := 5

/-- Art. 10: maximum number of five-year periods (the first and four renewals). -/
def maxPeriods : Nat := 5

/-- Art. 10: maximum total term from the filing date, in years. -/
def maxTermYears : Nat := 25

/-- Art. 10: total term in years for a number of periods paid; renewals beyond 25 years have no
    effect. -/
def termYears (periods : Nat) : Nat := periodYears * min periods maxPeriods

/-- Art. 10: the day on which protection ends (anniversary of the filing date). -/
def termEnd (filing : Date) (periods : Nat) : Date := filing.addMonths (12 * termYears periods)

/-- Art. 10: protected on a date: registered, and before the end of the last period. -/
def protectedOn (filing registration : Date) (periods : Nat) (d : Date) : Bool :=
  decide (registration ≤ d) && decide (d < termEnd filing periods)

/-- Art. 10: five periods of five years make 25 years. -/
theorem maxTerm_eq : periodYears * maxPeriods = maxTermYears := rfl

/-- Art. 10: the term never exceeds 25 years. -/
theorem termYears_le (n : Nat) : termYears n ≤ maxTermYears := by
  unfold termYears periodYears maxPeriods maxTermYears
  omega

/-- Art. 10: five periods reach the maximum; further renewals add nothing. -/
theorem termYears_max {n : Nat} (h : maxPeriods ≤ n) : termYears n = maxTermYears := by
  unfold termYears periodYears maxPeriods maxTermYears at *
  omega

/-- Art. 10: each renewal paid extends the term (monotone). -/
theorem termYears_mono {a b : Nat} (h : a ≤ b) : termYears a ≤ termYears b := by
  unfold termYears periodYears maxPeriods
  omega

/-- Art. 10: at most four renewals after the first period. -/
theorem renewals_max : maxPeriods - 1 = 4 := rfl

/-- Helper for Art. 10: adding more months never gives an earlier date key. -/
theorem addMonths_key_mono_months (d : Date) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).key ≤ (d.addMonths b).key := by
  rcases Nat.eq_or_lt_of_le h with hab | hab
  · subst hab; exact Nat.le_refl _
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
    ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
  have h2 := daysInMonth_le ((d.year * 12 + (d.month - 1) + b) / 12)
    ((d.year * 12 + (d.month - 1) + b) % 12 + 1)
  simp only [Date.addMonths, Date.key]
  omega

/-- Art. 10: the term ends at the latest 25 years after the filing date. -/
theorem termEnd_le_max {filing : Date} (hf : filing.Valid) (n : Nat) :
    termEnd filing n ≤ filing.addMonths (12 * maxTermYears) := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hf _) (Date.addMonths_valid hf _)
  apply addMonths_key_mono_months
  have := termYears_le n
  omega

/-- Art. 10: no design right survives 25 years from the filing date, whatever is paid. -/
theorem not_protected_after_25_years {filing : Date} (hf : filing.Valid) (reg : Date) (n : Nat)
    {d : Date} (hd : filing.addMonths (12 * maxTermYears) ≤ d) :
    protectedOn filing reg n d = false := by
  have h := termEnd_le_max hf n
  have hn : ¬ d < termEnd filing n := fun hlt =>
    absurd (Nat.lt_of_lt_of_le hlt (Nat.le_trans h hd)) (Nat.lt_irrefl _)
  simp only [protectedOn, decide_eq_false hn, Bool.and_false]

/-! ## Invalidity and refusal (Art. 11) -/

/-- Art. 11(1) and (2): grounds of refusal and invalidity. -/
inductive Ground where
  /-- Art. 11(1)(a): not a design within Art. 1(a). -/
  | notADesign
  /-- Art. 11(1)(b): Arts. 3 to 8 not fulfilled. -/
  | requirementsNotMet
  /-- Art. 11(1)(c): applicant or holder not entitled under national law. -/
  | notEntitled
  /-- Art. 11(1)(d): conflict with an earlier design protected from an earlier date. -/
  | earlierDesign
  /-- Art. 11(2)(a) (optional): use of a distinctive sign. -/
  | distinctiveSign
  /-- Art. 11(2)(b) (optional): unauthorised use of a copyright work. -/
  | copyrightWork
  /-- Art. 11(2)(c) (optional): improper use of Art. 6ter Paris Convention items or badges,
      emblems and escutcheons of particular public interest. -/
  | emblem
  deriving DecidableEq, Repr

/-- Art. 11(1) grounds are mandatory, Art. 11(2) grounds optional for Member States. -/
def Ground.mandatory : Ground → Bool
  | .distinctiveSign | .copyrightWork | .emblem => false
  | _ => true

/-- Art. 11(1) and (2): a ground is available in a Member State if mandatory or if the Member
    State has taken up the option. -/
def Ground.available (g : Ground) (optionTaken : Bool) : Bool := g.mandatory || optionTaken

/-- Art. 11(3) to (6): persons who may invoke a ground. -/
inductive Invoker where
  /-- Any person (grounds whose standing the Directive does not restrict). -/
  | anyPerson
  /-- Art. 11(3): the person entitled to the design right. -/
  | entitledPerson
  /-- Art. 11(4): the applicant for or holder of the conflicting right. -/
  | conflictingRightHolder
  /-- Art. 11(5): the person or entity concerned by the use. -/
  | personConcerned
  /-- Art. 11(6): the appropriate authority acting on its own initiative. -/
  | authority
  deriving DecidableEq, Repr

/-- Art. 11(3) to (6): whether `i` may invoke `g`; `exOfficio` is the Member State option of
    Art. 11(6). -/
def mayInvoke (exOfficio : Bool) : Ground → Invoker → Bool
  | .notEntitled, i => i == .entitledPerson
  | .earlierDesign, i => i == .conflictingRightHolder || (exOfficio && i == .authority)
  | .distinctiveSign, i => i == .conflictingRightHolder
  | .copyrightWork, i => i == .conflictingRightHolder
  | .emblem, i => i == .personConcerned || (exOfficio && i == .authority)
  | .notADesign, _ => true
  | .requirementsNotMet, _ => true

/-- Art. 11(4): only the holder of the copyright may rely on Art. 11(2)(b). -/
theorem copyright_only_holder (b : Bool) (i : Invoker) (h : mayInvoke b .copyrightWork i = true) :
    i = .conflictingRightHolder := by
  cases i <;> simp_all [mayInvoke]

/-- Art. 11(1)(d): the facts about an earlier design right. -/
structure EarlierDesign where
  /-- Date from which the earlier design is protected (registration, application or national
      right). -/
  protectedFrom : Date
  /-- Date on which it was made available to the public. -/
  publicFrom : Date
  /-- The later design is in conflict with it. -/
  conflicts : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1)(d): protected before, but made public on or after, the reference date (an
    earlier public disclosure is prior art under Arts. 4 and 5 instead). -/
def earlierDesignConflict (ref : Date) (e : EarlierDesign) : Bool :=
  decide (e.protectedFrom < ref) && decide (ref ≤ e.publicFrom) && e.conflicts

/-- Art. 11(7): maintenance or registration in amended form, only for Art. 11(1)(b) and the
    Art. 11(2) grounds, when the amended form complies and the identity is retained. -/
def maintainableAmended (g : Ground) (compliesAmended identityRetained : Bool) : Bool :=
  (g == .requirementsNotMet || !g.mandatory) && compliesAmended && identityRetained

/-- Art. 11(7): no amended form for a lack of entitlement. -/
theorem notEntitled_no_amendment (a b : Bool) : maintainableAmended .notEntitled a b = false := by
  simp [maintainableAmended, Ground.mandatory]

/-! ## Rights conferred, limitations and exhaustion (Arts. 9, 12, 13 and 15) -/

/-- Art. 12(1) of 98/71 and Art. 16(2), (3) of 2024/2823: acts of use of the design. -/
inductive Act where
  | making | offering | puttingOnMarket | importing | exporting | using | stocking
  /-- Art. 16(2)(d) of 2024/2823: creating, downloading, copying, sharing or distributing a
      medium or software recording the design to enable the product to be made. -/
  | digitalRecording
  /-- Art. 16(3) of 2024/2823: goods from third countries not released for free circulation. -/
  | transitGoods
  deriving DecidableEq, Repr

/-- Art. 12(1) of 98/71 and Art. 16 of 2024/2823: the act is expressly covered. -/
def Act.covered : Regime → Act → Bool
  | .dir98_71, .digitalRecording => false
  | .dir98_71, .transitGoods => false
  | _, _ => true

/-- Art. 13 of 98/71 and Art. 18 of 2024/2823: the facts about the use made of the design. -/
structure Use where
  /-- Art. 13(1)(a): done privately. -/
  privateAct : Bool
  /-- Art. 13(1)(a): for non-commercial purposes. -/
  nonCommercial : Bool
  /-- Art. 13(1)(b): experimental purposes. -/
  experimental : Bool
  /-- Art. 13(1)(c): reproduction for citation or teaching. -/
  citationOrTeaching : Bool
  /-- Art. 18(1)(d) of 2024/2823: identifying or referring to the holder's product. -/
  referential : Bool
  /-- Art. 18(1)(e) of 2024/2823: comment, critique or parody. -/
  commentCritiqueParody : Bool
  /-- Art. 13(1)(c): compatible with fair trade practice. -/
  fairPractice : Bool
  /-- Art. 13(1)(c): no undue prejudice to the normal exploitation of the design. -/
  noUnduePrejudice : Bool
  /-- Art. 13(1)(c): mention is made of the source. -/
  sourceMentioned : Bool
  /-- Art. 13(2)(a): equipment on foreign ships or aircraft temporarily in the territory. -/
  foreignCraftEquipment : Bool
  /-- Art. 13(2)(b): import of spare parts and accessories to repair such craft. -/
  foreignCraftSpares : Bool
  /-- Art. 13(2)(c): execution of repairs on such craft. -/
  foreignCraftRepair : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1)(c) of 98/71 and Art. 18(2) of 2024/2823: fair trade practice and no undue
    prejudice. -/
def Use.fair (u : Use) : Bool := u.fairPractice && u.noUnduePrejudice

/-- Art. 13 of 98/71: the rights may not be exercised against the use. -/
def limited98 (u : Use) : Bool :=
  (u.privateAct && u.nonCommercial) || u.experimental ||
    (u.citationOrTeaching && u.fair && u.sourceMentioned) ||
    u.foreignCraftEquipment || u.foreignCraftSpares || u.foreignCraftRepair

/-- Art. 18 of 2024/2823: Art. 13 of 98/71 plus referential use and comment, critique or parody,
    under the fair-use conditions of Art. 18(2). -/
def limited2823 (u : Use) : Bool :=
  limited98 u || (u.referential && u.fair) || (u.commentCritiqueParody && u.fair)

/-- Art. 13 of 98/71 and Art. 18 of 2024/2823: limitations by regime. -/
def limited : Regime → Use → Bool
  | .dir98_71 => limited98
  | .dir2024_2823 => limited2823

/-- Art. 18 of 2024/2823: the recast only widens the limitations. -/
theorem limited_widens (u : Use) (h : limited98 u = true) : limited2823 u = true := by
  simp [limited2823, h]

/-- Art. 15: exhaustion after placing on the market in the Union (the Community) by the holder
    or with consent. -/
def exhausted (placedInUnion consent : Bool) : Bool := placedInUnion && consent

/-- Art. 15: no international exhaustion; marketing outside the Union exhausts nothing. -/
theorem no_international_exhaustion (c : Bool) : exhausted false c = false := rfl

/-- Arts. 9, 12, 13 and 15: an alleged infringement. -/
structure Infringement where
  /-- Art. 12(1): the act done. -/
  act : Act
  /-- Art. 9: the design used does not produce a different overall impression on the informed
      user, taking into account the designer's freedom. -/
  withinScope : Bool
  /-- Art. 12(1): the holder consented. -/
  consent : Bool
  /-- Art. 13: the use made. -/
  use : Use
  /-- Art. 15: the product was placed on the market in the Union. -/
  placedInUnion : Bool
  /-- Art. 15: by the holder or with the holder's consent. -/
  placedWithConsent : Bool
  deriving DecidableEq, Repr

/-- Arts. 9, 12, 13 and 15: the holder of a design protected on the date may prevent the act. -/
def infringes (r : Regime) (protectedNow : Bool) (i : Infringement) : Bool :=
  protectedNow && i.withinScope && i.act.covered r && !i.consent && !limited r i.use &&
    !exhausted i.placedInUnion i.placedWithConsent

/-- Art. 15: no infringement claim against a product lawfully marketed in the Union. -/
theorem exhausted_no_infringement (r : Regime) (b : Bool) (i : Infringement)
    (h1 : i.placedInUnion = true) (h2 : i.placedWithConsent = true) :
    infringes r b i = false := by
  simp [infringes, exhausted, h1, h2]

/-- Art. 13 of 98/71 and Art. 18 of 2024/2823: a use limited under 98/71 stays non-infringing
    under the recast. -/
theorem infringes_recast_le (b : Bool) (i : Infringement) (hc : i.act.covered .dir98_71 = true)
    (h : infringes .dir2024_2823 b i = true) : infringes .dir98_71 b i = true := by
  simp only [infringes, limited, Bool.and_eq_true, Bool.not_eq_true'] at *
  obtain ⟨⟨⟨⟨⟨h1, h2⟩, _⟩, h4⟩, h5⟩, h6⟩ := h
  refine ⟨⟨⟨⟨⟨h1, h2⟩, hc⟩, h4⟩, ?_⟩, h6⟩
  cases h98 : limited98 i.use
  · rfl
  · have := limited_widens i.use h98
    rw [this] at h5
    cases h5

/-- Art. 12(1), enforced under Art. 2(1) of Directive 2004/48/EC: designs are among the rights
    whose civil infringement falls in its scope (Commission Statement 2005/295/EC), reused from
    the IPRED module. -/
theorem design_infringement_in_IPRED (r : Regime) (b : Bool) (i : Infringement)
    (h : infringes r b i = true) :
    EuLaw.IP.Enforcement.IPRED.inScope .civil (infringes r b i) = true := by
  simp [EuLaw.IP.Enforcement.IPRED.inScope, h]

/-! ## Spare parts: Art. 14 of 98/71 and Art. 19 of 2024/2823 -/

/-- Art. 14 of 98/71: a change of national law on spare parts for repair is permitted only if
    it liberalises the market ("freeze plus"): protection may be removed, not introduced. -/
def art14ChangePermitted (protectedBefore protectedAfter : Bool) : Bool :=
  !protectedAfter || protectedBefore

/-- Art. 14 of 98/71: maintaining the existing law is always permitted. -/
theorem art14_maintain (b : Bool) : art14ChangePermitted b b = true := by
  cases b <;> rfl

/-- Art. 14 of 98/71: liberalising (removing protection) is permitted. -/
theorem art14_liberalise : art14ChangePermitted true false = true := rfl

/-- Art. 14 of 98/71: introducing protection of spare parts is not permitted. -/
theorem art14_no_new_protection : art14ChangePermitted false true = false := rfl

/-- Art. 19 of 2024/2823 and Art. 14 of 98/71: the facts about the use of a component part. -/
structure RepairUse where
  /-- Art. 19(1): the design is that of a component part of a complex product. -/
  componentPart : Bool
  /-- Art. 19(1): the design of the part depends on the appearance of the complex product
      (must-match). -/
  appearanceDependent : Bool
  /-- Art. 19(1); Art. 14 of 98/71: used for the sole purpose of repair to restore the original
      appearance. -/
  soleRepairPurpose : Bool
  /-- Art. 19(2): the repair clause is invoked by the manufacturer or seller of the part. -/
  invokedByMakerOrSeller : Bool
  /-- Art. 19(2): consumers were duly informed of the commercial origin and the manufacturer. -/
  originInformed : Bool
  deriving DecidableEq, Repr

/-- Art. 14 of 98/71 and Art. 19(1) of 2024/2823: a repair use of a must-match component. -/
def RepairUse.isRepair (u : RepairUse) : Bool :=
  u.componentPart && u.appearanceDependent && u.soleRepairPurpose

/-- Art. 19(1) to (3) of 2024/2823: the repair clause applies; Art. 19(3): the maker or seller
    need not guarantee the end use, so only the information duty conditions its plea. -/
def repairClause (u : RepairUse) : Bool :=
  u.isRepair && (!u.invokedByMakerOrSeller || u.originInformed)

/-- Art. 19(4) of 2024/2823: the facts of the national situation for the derogation. -/
structure RepairContext where
  /-- Art. 14 of 98/71: national law protects designs of spare parts used for repair. -/
  nationalLawProtects : Bool
  /-- Art. 19(4): national law protected such designs on 8 December 2024. -/
  protectedOn8Dec2024 : Bool
  /-- Art. 19(4): filing date of the design. -/
  filing : Date
  deriving DecidableEq, Repr

/-- Art. 19(4) of 2024/2823: the national protection continues for designs applied for before
    8 December 2024, until 9 December 2032. -/
def derogationApplies (date : Date) (c : RepairContext) : Bool :=
  c.protectedOn8Dec2024 && decide (c.filing < inForce2823) && decide (date < repairDerogationEnd)

/-- Art. 14 of 98/71 and Art. 19 of 2024/2823: the design right can be enforced against the use
    of the component part on the date. -/
def sparePartProtected (date : Date) (c : RepairContext) (u : RepairUse) : Bool :=
  match regimeOn date with
  | .dir98_71 => !u.isRepair || c.nationalLawProtects
  | .dir2024_2823 => !repairClause u || derogationApplies date c

/-- Art. 19(2) of 2024/2823: a maker who did not inform consumers cannot invoke the clause. -/
theorem uninformed_maker_no_clause (u : RepairUse) (h1 : u.invokedByMakerOrSeller = true)
    (h2 : u.originInformed = false) : repairClause u = false := by
  simp [repairClause, h1, h2]

/-- Art. 19(1) of 2024/2823: from 9 December 2027, a repair use of a design filed on or after
    8 December 2024 is free. -/
theorem repair_free_new_designs (date : Date) (c : RepairContext) (u : RepairUse)
    (hd : regimeOn date = .dir2024_2823) (hf : ¬ c.filing < inForce2823)
    (hu : repairClause u = true) : sparePartProtected date c u = false := by
  simp [sparePartProtected, hd, hu, derogationApplies, decide_eq_false hf]

/-- Art. 19(4) of 2024/2823: from 9 December 2032 the derogation is over everywhere. -/
theorem repair_free_after_2032 (date : Date) (c : RepairContext) (u : RepairUse)
    (hd : regimeOn date = .dir2024_2823) (h : ¬ date < repairDerogationEnd)
    (hu : repairClause u = true) : sparePartProtected date c u = false := by
  simp [sparePartProtected, hd, hu, derogationApplies, decide_eq_false h]

/-! ## Relationship to copyright (Art. 17) -/

/-- Art. 17 read with C-683/17 Cofemel: the copyright assessment of a registered design. -/
structure CopyrightAssessment where
  /-- Cofemel, para. 30: the design reflects the personality of its author, as an expression of
      free and creative choices. -/
  original : Bool
  /-- Cofemel, para. 32: the subject matter is identifiable with sufficient precision and
      objectivity. -/
  identifiable : Bool
  /-- Cofemel, para. 55: the design generates a specific, aesthetically significant visual
      effect over and above its practical purpose. -/
  aestheticEffect : Bool
  deriving DecidableEq, Repr

/-- Art. 17 of 98/71 (as constrained by C-683/17 Cofemel) and Art. 23 of 2024/2823: a registered
    design is also eligible for copyright if it is a work; the aesthetic effect is irrelevant. -/
def copyrightEligible (registeredDesign : Bool) (a : CopyrightAssessment) : Bool :=
  registeredDesign && a.original && a.identifiable

/-- Art. 17: copyright protection runs from creation or fixation, not from registration. -/
def copyrightFrom (createdOrFixed _registration : Date) : Date := createdOrFixed

/-- C-683/17 Cofemel, operative part: an aesthetic effect alone does not make a design a work. -/
theorem aesthetic_effect_not_enough (b : Bool) :
    copyrightEligible b ⟨false, true, true⟩ = false := by
  simp [copyrightEligible]

/-- C-683/17 Cofemel: the aesthetic effect neither adds nor removes eligibility. -/
theorem aesthetic_irrelevant (b : Bool) (a : CopyrightAssessment) (e : Bool) :
    copyrightEligible b { a with aestheticEffect := e } = copyrightEligible b a := rfl

/-! ## Non-vacuity -/

/-- Witness for Arts. 3 to 8: a lamp shade filed on 1 March 2026, with a design shown by the
    designer at a fair on 1 June 2025 (within the grace period) and one ornamental feature. -/
def witnessDesign : Design :=
  { appearance := true
    product := ⟨true, false, 1⟩
    componentPart := false
    visibleInNormalUse := true
    features := [⟨false, true, false, false⟩]
    contraryToPublicPolicy := false }

/-- Witness for Art. 6(2): the designer's own disclosure at a fair. -/
def witnessFair : Disclosure :=
  { date := ⟨2025, 6, 1⟩, identical := true, sameOverallImpression := true
    knowableToSpecialisedCircles := true, confidentialOnly := false, byDesigner := true
    abuse := false }

/-- Non-vacuity for Arts. 3 to 8: the witness design meets the requirements despite its own
    earlier disclosure. -/
theorem witness_protected : meetsRequirements witnessDesign ⟨2026, 3, 1⟩ [witnessFair] = true := by
  decide

/-- Art. 6(2)(b): the same disclosure two days more than 12 months before filing destroys
    novelty (counterexample to an unlimited grace period). -/
theorem witness_late_filing :
    meetsRequirements witnessDesign ⟨2026, 6, 3⟩ [witnessFair] = false := by decide

/-- Art. 21 of 31998L0071: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art21Addressees : List String := ["Member States"]

end EuLaw.IP.Designs

import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Directive 2004/35/CE (Environmental Liability Directive): prevention and remedying of
  environmental damage

Directive 2004/35/CE of the European Parliament and of the Council of 21 April 2004 on
environmental liability with regard to the prevention and remedying of environmental damage,
OJ L 143, 30.4.2004, p. 56. ELI: <http://data.europa.eu/eli/dir/2004/35/oj>.

Version used: consolidated text 02004L0035-20190626 (CELLAR,
<http://publications.europa.eu/resource/celex/02004L0035-20190626>). Amendments checked:
Directive 2006/21/EC (Annex III point 13, extractive waste), Directive 2009/31/EC (Annex III
point 14, CO2 storage sites), Directive 2013/30/EU (Art. 2(1)(b)(ii), marine waters) and
Regulation (EU) 2019/1010 (Art. 18 and Annex VI replaced, Art. 14(2) deleted). CELLAR records
no later amending act on 11 December 2026.

## Checked figures and rules

* Art. 2(1): environmental damage is (a) damage to protected species and natural habitats with
  significant adverse effects on their favourable conservation status, assessed against the
  baseline with the Annex I criteria, excluding previously identified effects of acts expressly
  authorised under Art. 6(3)-(4) or 16 of Directive 92/43 or Art. 9 of the Birds Directive;
  (b) water damage: significant adverse effect on the status of waters under Directive
  2000/60 (except where its Art. 4(7) applies) or on the environmental status of marine waters
  under Directive 2008/56 in so far as not already addressed by Directive 2000/60; (c) land
  damage: land contamination creating a significant risk to human health.
* Annex I: damage with a proven effect on human health must be classified as significant;
  negative variations smaller than natural fluctuations, due to natural causes or normal site
  management, or damage that recovers within a short time without intervention, do not have to
  be classified as significant.
* Art. 3(1): (a) strict liability for environmental damage (all three types) caused by Annex III
  activities; (b) damage to protected species and natural habitats caused by other occupational
  activities only where the operator was at fault or negligent. Art. 3(3): no private right of
  compensation.
* Annex III: fourteen points (point 13 added by 2006/21, point 14 by 2009/31); point 1 excludes
  research, development and testing installations; point 2 lets Member States exclude the
  spreading of treated sewage sludge for agricultural purposes.
* Art. 4: exceptions for (1)(a) armed conflict, hostilities, civil war, insurrection; (1)(b)
  natural phenomena of exceptional, inevitable and irresistible character; (2) incidents within
  the Annex IV conventions in force in the Member State; (4) Euratom activities and the Annex V
  nuclear instruments; (5) diffuse pollution unless a causal link with individual operators can
  be established; (6) activities whose main purpose is national defence or international
  security, or whose sole purpose is protection from natural disasters.
* Art. 5(1): preventive measures without delay on an imminent threat; Art. 5(2): the operator
  informs the authority in any case when the threat is not dispelled despite the measures.
  Art. 6(1): on damage, the operator informs the authority without delay, takes all practicable
  steps to control the damage factors and the remedial measures under Art. 7.
* Art. 5(4) and 6(3): the authority may take the measures itself if the operator fails to comply,
  cannot be identified or is not required to bear the costs (for remediation "as a means of
  last resort").
* Art. 7(1)-(2) and Annex II: operators propose remedial measures, the authority decides. For
  water and protected species and habitats: primary remediation; complementary remediation where
  primary remediation does not fully restore baseline; compensatory remediation for interim
  losses (never financial compensation to the public); Annex II point 1.3.3: no further measures
  if no significant risk remains and the cost would be disproportionate. Land: measures so that
  the land no longer poses a significant risk to human health (Annex II point 2).
* Art. 8(1): the operator bears the costs. Art. 8(2): the authority may decide not to recover full
  costs where recovery would cost more than the recoverable sum or the operator cannot be
  identified. Art. 8(3): no costs (preventive or remedial) where the operator proves (a) third
  party causation despite appropriate safety measures or (b) compliance with a compulsory order
  of a public authority other than one consequent upon his own emission or incident. Art. 8(4):
  Member States may exempt from the costs of remedial actions only, where the operator was not
  at fault or negligent and the damage was caused by (a) a permitted emission or event fully in
  accordance with the authorisation, or (b) a state-of-the-art (development risk) case.
* Art. 9: cost allocation among multiple parties is left to national law.
* Art. 10: cost recovery proceedings within five years from the completion of the measures or
  the identification of the liable operator or third party, whichever is the later.
* Art. 11(4): a decision imposing measures states its exact grounds, is notified forthwith and
  informs of the remedies and their time-limits.
* Art. 12(1): standing of persons affected, with a sufficient interest, or alleging impairment
  of a right; an environmental NGO meeting national requirements is deemed to have a sufficient
  interest and rights capable of impairment. Art. 12(2)-(3): the request is accompanied by
  information and is considered where it shows damage plausibly. Art. 12(5): Member States may
  exclude imminent threats from paras 1 and 4. Art. 13(1): review by a court for the same
  persons.
* Art. 17: not applicable to damage caused by an emission, event or incident before 30 April
  2007, to damage from a specific activity that took place and finished before that date, nor
  where more than 30 years have passed since the emission, event or incident.
* Art. 18 (as replaced by 2019/1010): information collected by 30 April 2022 and every five
  years thereafter; evaluation published before 30 April 2023 and every five years thereafter;
  guidelines on "environmental damage" by 31 December 2020.
* Art. 19(1): transposition by 30 April 2007. Art. 20: in force on the day of publication,
  30 April 2004.

## Assumptions

* The significance of species and habitat damage, the status assessment under Directives
  2000/60 and 2008/56 and the significance of the risk to human health are Boolean inputs.
* Annex I "does not have to be classified as significant" is read as: such damage is not
  significant, unless it has a proven effect on human health (which always makes it significant).
* For Art. 3(1)(b), fault or negligence is a single Boolean input.
* Art. 10 and Art. 17 periods are computed with Reg 1182/71, Art. 3(2)(c) (same date in the
  last year, last day of the month if missing), without the Art. 3(4) extension to the next
  working day: they are applied through national procedural law.
* Art. 17 third indent is read as: the Directive applies as long as the reference date (date of
  the authority's action) is at most 30 years after the event; exactly 30 years is not "more
  than 30 years".
* For prevention, the authority may always act itself under Art. 5(3)(d); the conditions of
  Art. 5(4) and 6(3) are modelled as the conditions for the authority to act in place of the
  operator.
* Art. 9 allocation rules (joint and several or proportionate) are national choices given as
  an input; amounts in cents, shares in basis points.

Not modelled: Art. 4(3) (LLMC and CLNI limitation of liability), Art. 7(3)-(4) prioritisation
and observations, Annex II points 1.2 and 1.3.1 (valuation methods and choice criteria),
Art. 11(1)-(3), Art. 14 (financial security), Art. 15 (cooperation), Art. 16 (more stringent
national law).
-/

namespace EuLaw.Environment.EnvironmentalLiability

open EuLaw.Time

/-! ## Dates -/

/-- Art. 20: entry into force on the day of publication, OJ L 143, 30.4.2004. -/
def entryIntoForce : Date := ⟨2004, 4, 30⟩

/-- Art. 19(1): transposition deadline, 30 April 2007; also the reference date of Art. 17. -/
def transposition : Date := ⟨2007, 4, 30⟩

/-- Art. 18(1): the n-th collection of information (n = 0 is 30 April 2022, then every five
    years). -/
def informationCollection (n : Nat) : Date := ⟨2022 + 5 * n, 4, 30⟩

/-- Art. 18(2): the n-th evaluation is to be published before this date (30 April 2023, then
    every five years). -/
def evaluationBefore (n : Nat) : Date := ⟨2023 + 5 * n, 4, 30⟩

/-- Art. 18(3): Commission guidelines on "environmental damage" by 31 December 2020. -/
def guidelinesBy : Date := ⟨2020, 12, 31⟩

/-! ## Environmental damage (Art. 2 and Annex I) -/

/-- Art. 2(1): the three types of environmental damage, Art. 2(12) natural resources. -/
inductive DamageType where
  /-- Art. 2(1)(a): damage to protected species and natural habitats. -/
  | speciesHabitats
  /-- Art. 2(1)(b): water damage. -/
  | water
  /-- Art. 2(1)(c): land damage. -/
  | land
  deriving DecidableEq, Repr

/-- Art. 2(1)(a), 2(2), 2(3) and Annex I: facts on damage to protected species and habitats. -/
structure SpeciesFacts where
  /-- Art. 2(3): a protected species or natural habitat (Birds and Habitats Directive annexes,
      or designated by the Member State under Art. 2(3)(c)). -/
  protectedResource : Bool
  /-- Art. 2(2): a measurable adverse change or impairment. -/
  measurableChange : Bool
  /-- Art. 2(1)(a) and Annex I: significant adverse effects on the favourable conservation
      status, assessed against the baseline condition (Art. 2(14)). -/
  significantEffect : Bool
  /-- Annex I: proven effect on human health. -/
  provenHealthEffect : Bool := false
  /-- Annex I: negative variation smaller than natural fluctuations. -/
  withinNaturalFluctuation : Bool := false
  /-- Annex I: negative variation due to natural causes or normal site management. -/
  naturalCauseOrNormalManagement : Bool := false
  /-- Annex I: established recovery within a short time without intervention. -/
  quickNaturalRecovery : Bool := false
  /-- Art. 2(1)(a) second subparagraph: previously identified effect of an act expressly
      authorised under Art. 6(3)-(4) or 16 of Directive 92/43, Art. 9 of the Birds Directive or
      equivalent national nature law. -/
  previouslyAuthorised : Bool := false
  deriving DecidableEq, Repr

/-- Annex I: significance of damage to species and habitats. -/
def SpeciesFacts.significant (f : SpeciesFacts) : Bool :=
  f.provenHealthEffect ||
    (f.significantEffect && !f.withinNaturalFluctuation &&
      !f.naturalCauseOrNormalManagement && !f.quickNaturalRecovery)

/-- Art. 2(1)(a): damage to protected species and natural habitats. -/
def SpeciesFacts.isDamage (f : SpeciesFacts) : Bool :=
  f.protectedResource && f.measurableChange && f.significant && !f.previouslyAuthorised

/-- Art. 2(1)(b): facts on water damage. -/
structure WaterFacts where
  /-- Art. 2(1)(b)(i): significant adverse effect on the ecological, chemical or quantitative
      status or ecological potential under Directive 2000/60. -/
  significantWfdEffect : Bool
  /-- Art. 2(1)(b)(i): Art. 4(7) of Directive 2000/60 applies (new modifications). -/
  wfdArt4_7Applies : Bool := false
  /-- Art. 2(1)(b)(ii) (inserted by 2013/30): significant adverse effect on the environmental
      status of marine waters under Directive 2008/56. -/
  significantMarineEffect : Bool := false
  /-- Art. 2(1)(b)(ii): that aspect is already addressed through Directive 2000/60. -/
  marineAspectCoveredByWfd : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1)(b): water damage. -/
def WaterFacts.isDamage (f : WaterFacts) : Bool :=
  (f.significantWfdEffect && !f.wfdArt4_7Applies) ||
    (f.significantMarineEffect && !f.marineAspectCoveredByWfd)

/-- Art. 2(1)(c): facts on land damage. -/
structure LandFacts where
  /-- Art. 2(1)(c): land contamination by the direct or indirect introduction of substances,
      preparations, organisms or micro-organisms. -/
  contamination : Bool
  /-- Art. 2(1)(c): it creates a significant risk of human health being adversely affected. -/
  significantHealthRisk : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(c): land damage. -/
def LandFacts.isDamage (f : LandFacts) : Bool := f.contamination && f.significantHealthRisk

/-- Art. 2(1): the facts of a damage, by type. -/
inductive DamageFacts where
  /-- Art. 2(1)(a). -/
  | species (f : SpeciesFacts)
  /-- Art. 2(1)(b). -/
  | water (f : WaterFacts)
  /-- Art. 2(1)(c). -/
  | land (f : LandFacts)
  deriving DecidableEq, Repr

/-- Art. 2(1): the type of a damage. -/
def DamageFacts.kind : DamageFacts → DamageType
  | .species _ => .speciesHabitats
  | .water _ => .water
  | .land _ => .land

/-- Art. 2(1): is the damage "environmental damage"? -/
def DamageFacts.isEnvironmentalDamage : DamageFacts → Bool
  | .species f => f.isDamage
  | .water f => f.isDamage
  | .land f => f.isDamage

/-- Art. 2(1)(a) and Annex I: a proven effect on human health makes the damage significant. -/
theorem health_effect_significant (f : SpeciesFacts) (h : f.provenHealthEffect = true) :
    f.significant = true := by
  simp [SpeciesFacts.significant, h]

/-- Art. 2(1)(a) second subparagraph: previously identified, expressly authorised effects are
    never damage to species and habitats. -/
theorem authorised_not_damage (f : SpeciesFacts) (h : f.previouslyAuthorised = true) :
    f.isDamage = false := by
  simp [SpeciesFacts.isDamage, h]

/-- Art. 2(1)(b)(i): an effect covered by Art. 4(7) of Directive 2000/60 is not water damage
    unless the marine limb applies. -/
theorem wfd_art4_7_excluded (f : WaterFacts) (h : f.wfdArt4_7Applies = true)
    (hm : f.significantMarineEffect = false) : f.isDamage = false := by
  simp [WaterFacts.isDamage, h, hm]

/-! ## Activities (Annex III) and scope (Art. 3) -/

/-- Annex III: the fourteen activities subject to strict liability. -/
inductive AnnexIII where
  /-- Point 1: installations under Directive 96/61 (IPPC, now 2010/75). -/
  | ippcInstallation
  /-- Point 2: waste management operations subject to permit or registration. -/
  | wasteManagement
  /-- Point 3: discharges into inland surface water under Directive 76/464. -/
  | surfaceWaterDischarge
  /-- Point 4: discharges into groundwater under Directive 80/68. -/
  | groundwaterDischarge
  /-- Point 5: discharge or injection of pollutants under Directive 2000/60. -/
  | wfdDischarge
  /-- Point 6: water abstraction and impoundment subject to prior authorisation. -/
  | waterAbstraction
  /-- Point 7: dangerous substances, preparations, plant protection and biocidal products. -/
  | dangerousSubstances
  /-- Point 8: transport of dangerous or polluting goods. -/
  | dangerousTransport
  /-- Point 9: installations under Directive 84/360 (air pollution). -/
  | airPollutionInstallation
  /-- Point 10: contained use of genetically modified micro-organisms. -/
  | gmmContainedUse
  /-- Point 11: deliberate release and placing on the market of GMOs. -/
  | gmoRelease
  /-- Point 12: transboundary shipment of waste. -/
  | wasteShipment
  /-- Point 13 (inserted by Directive 2006/21): management of extractive waste. -/
  | extractiveWaste
  /-- Point 14 (inserted by Directive 2009/31): operation of CO2 storage sites. -/
  | co2Storage
  deriving DecidableEq, Repr

/-- Annex III: the list of points, in order. -/
def AnnexIII.all : List AnnexIII :=
  [.ippcInstallation, .wasteManagement, .surfaceWaterDischarge, .groundwaterDischarge,
   .wfdDischarge, .waterAbstraction, .dangerousSubstances, .dangerousTransport,
   .airPollutionInstallation, .gmmContainedUse, .gmoRelease, .wasteShipment,
   .extractiveWaste, .co2Storage]

/-- Annex III has fourteen points after Directives 2006/21 and 2009/31. -/
theorem annexIII_count : AnnexIII.all.length = 14 := by decide

/-- Options left to the Member States (Annex III point 2, Art. 8(4), Art. 12(5)). -/
structure NationalOptions where
  /-- Annex III point 2 third subparagraph: spreading of treated sewage sludge for agricultural
      purposes excluded from waste management. -/
  excludeSewageSludge : Bool := false
  /-- Art. 8(4)(a): permit defence allowed. -/
  permitDefence : Bool := false
  /-- Art. 8(4)(b): state-of-the-art defence allowed. -/
  stateOfArtDefence : Bool := false
  /-- Art. 12(5): paras 1 and 4 not applied to imminent threats. -/
  excludeThreatsFromRequests : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(7) and Annex III: an activity of an operator. -/
structure Activity where
  /-- Art. 2(7): carried out in the course of an economic activity, business or undertaking. -/
  occupational : Bool
  /-- Annex III point, if any. -/
  annexIII : Option AnnexIII
  /-- Annex III point 1: installation used for research, development and testing. -/
  researchInstallation : Bool := false
  /-- Annex III point 2: spreading of treated sewage sludge for agricultural purposes. -/
  sewageSludgeSpreading : Bool := false
  /-- Art. 4(6): main purpose is national defence or international security. -/
  defence : Bool := false
  /-- Art. 4(6): sole purpose is protection from natural disasters. -/
  disasterProtection : Bool := false
  deriving DecidableEq, Repr

/-- Annex III, with the exclusions of points 1 and 2. -/
def Activity.isAnnexIII (o : NationalOptions) (a : Activity) : Bool :=
  match a.annexIII with
  | none => false
  | some .ippcInstallation => !a.researchInstallation
  | some .wasteManagement => !(o.excludeSewageSludge && a.sewageSludgeSpreading)
  | some _ => true

/-- Art. 3(1): the Directive applies to (a) any environmental damage from Annex III activities
    and (b) species and habitats damage from other occupational activities with fault or
    negligence. -/
def inScope (o : NationalOptions) (a : Activity) (k : DamageType) (fault : Bool) : Bool :=
  a.occupational && (a.isAnnexIII o || (k == .speciesHabitats && fault))

/-- Art. 3(1)(a): fault is irrelevant for Annex III operators (strict liability). -/
theorem annexIII_fault_irrelevant (o : NationalOptions) (a : Activity) (k : DamageType)
    (h : a.isAnnexIII o = true) : inScope o a k true = inScope o a k false := by
  simp [inScope, h]

/-- Art. 3(1)(a): every type of environmental damage from an Annex III activity is in scope. -/
theorem annexIII_all_types (o : NationalOptions) (a : Activity) (k : DamageType) (fault : Bool)
    (ho : a.occupational = true) (h : a.isAnnexIII o = true) : inScope o a k fault = true := by
  simp [inScope, h, ho]

/-- Art. 3(1)(b): outside Annex III, water and land damage are never in scope. -/
theorem nonAnnexIII_only_species (o : NationalOptions) (a : Activity) (k : DamageType)
    (fault : Bool) (h : a.isAnnexIII o = false) (hk : k ≠ .speciesHabitats) :
    inScope o a k fault = false := by
  simp [inScope, h, hk]

/-- Art. 3(1)(b): outside Annex III, species and habitats damage requires fault or negligence. -/
theorem nonAnnexIII_needs_fault (o : NationalOptions) (a : Activity) (k : DamageType)
    (h : a.isAnnexIII o = false) : inScope o a k false = false := by
  simp [inScope, h]

/-- Art. 3(3): the Directive gives private parties no right of compensation. -/
def privateCompensationRight : Bool := false

/-! ## Exceptions (Art. 4) -/

/-- Annex IV: international conventions referred to in Art. 4(2). -/
inductive AnnexIV where
  /-- (a) Civil Liability Convention 1992. -/
  | clc1992
  /-- (b) Fund Convention 1992. -/
  | fund1992
  /-- (c) Bunker Oil Convention 2001. -/
  | bunker2001
  /-- (d) HNS Convention 1996. -/
  | hns1996
  /-- (e) CRTD 1989. -/
  | crtd1989
  deriving DecidableEq, Repr

/-- Annex V: international instruments referred to in Art. 4(4). -/
inductive AnnexV where
  /-- (a) Paris Convention 1960 and Brussels Supplementary Convention 1963. -/
  | paris1960
  /-- (b) Vienna Convention 1963. -/
  | vienna1963
  /-- (c) Convention on Supplementary Compensation 1997. -/
  | csc1997
  /-- (d) Joint Protocol 1988. -/
  | jointProtocol1988
  /-- (e) Brussels Convention 1971 (maritime carriage of nuclear material). -/
  | brussels1971
  deriving DecidableEq, Repr

/-- Art. 4: facts on the cause of the damage or threat. -/
structure Cause where
  /-- Art. 4(1)(a): act of armed conflict, hostilities, civil war or insurrection. -/
  armedConflict : Bool := false
  /-- Art. 4(1)(b): natural phenomenon of exceptional, inevitable and irresistible character. -/
  exceptionalNaturalPhenomenon : Bool := false
  /-- Art. 4(2): Annex IV convention covering the incident. -/
  annexIV : Option AnnexIV := none
  /-- Art. 4(2): that convention is in force in the Member State concerned. -/
  annexIVInForce : Bool := false
  /-- Art. 4(4): activity covered by the Euratom Treaty. -/
  euratomActivity : Bool := false
  /-- Art. 4(4): Annex V instrument covering the incident or activity. -/
  annexV : Option AnnexV := none
  /-- Art. 4(5): pollution of a diffuse character. -/
  diffuse : Bool := false
  /-- Art. 4(5): causal link with the activities of individual operators established. -/
  causalLink : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(1), (2), (4), (5) and (6): an exception excludes the Directive. -/
def excepted (a : Activity) (c : Cause) : Bool :=
  c.armedConflict || c.exceptionalNaturalPhenomenon ||
    (c.annexIV.isSome && c.annexIVInForce) ||
    c.euratomActivity || c.annexV.isSome ||
    (c.diffuse && !c.causalLink) ||
    a.defence || a.disasterProtection

/-- Art. 4(5): diffuse pollution without a causal link is excepted. -/
theorem diffuse_without_link (a : Activity) (c : Cause) (h1 : c.diffuse = true)
    (h2 : c.causalLink = false) : excepted a c = true := by
  simp [excepted, h1, h2]

/-- Art. 4(2): an Annex IV convention not in force in the Member State does not except. -/
theorem annexIV_needs_force :
    excepted { occupational := true, annexIII := some .dangerousTransport }
      { annexIV := some .crtd1989, annexIVInForce := false } = false := by decide

/-! ## Temporal application (Art. 17) -/

/-- Art. 17: the emission, event or incident at the origin of the damage. -/
structure Event where
  /-- Date of the emission, event or incident. -/
  date : Date
  /-- Art. 17 second indent: derives from a specific activity that took place and finished
      before 30 April 2007. -/
  activityFinishedBefore2007 : Bool := false
  deriving DecidableEq, Repr

/-- Art. 17 third indent: last day (as a day number) on which the Directive still applies,
    30 years after the event (Reg 1182/71, Art. 3(2)(c)). -/
def thirtyYearEnd (e : Event) : Nat := Reg1182_71.Period.lastDay e.date (.years 30)

/-- Art. 17: the Directive applies to the damage, judged on the reference date `asOf`. -/
def temporallyApplicable (e : Event) (asOf : Date) : Bool :=
  decide (transposition ≤ e.date) && !e.activityFinishedBefore2007 &&
    decide (asOf.toDays ≤ thirtyYearEnd e)

/-- Art. 17 first indent: nothing before 30 April 2007. -/
theorem before_2007_excluded (e : Event) (asOf : Date) (h : e.date < transposition) :
    temporallyApplicable e asOf = false := by
  have h' : e.date.toDays < transposition.toDays := h
  have : ¬ (transposition ≤ e.date) := by
    show ¬ (transposition.toDays ≤ e.date.toDays)
    omega
  simp [temporallyApplicable, this]

/-- Art. 17 third indent: the 30-year cut-off. -/
theorem thirty_year_cutoff (e : Event) (asOf : Date) (h : thirtyYearEnd e < asOf.toDays) :
    temporallyApplicable e asOf = false := by
  have : ¬ (asOf.toDays ≤ thirtyYearEnd e) := by omega
  simp [temporallyApplicable, this]

/-- Art. 17: for a valid event date, the Directive applies at least on the day of the event
    when the event is not excluded by the first two indents (non-vacuity). -/
theorem applicable_on_event_day (e : Event) (hv : e.date.Valid) (h1 : transposition ≤ e.date)
    (h2 : e.activityFinishedBefore2007 = false) : temporallyApplicable e e.date = true := by
  have h3 : e.date.toDays ≤ thirtyYearEnd e := by
    simp only [thirtyYearEnd, Reg1182_71.Period.lastDay]
    exact Date.toDays_le_addMonths hv _
  simp [temporallyApplicable, h1, h2, h3]

/-! ## Applicability of the Directive to a case -/

/-- Arts. 2, 3, 4 and 17: a case of damage or imminent threat. -/
structure Case where
  /-- Art. 3(1): the activity. -/
  activity : Activity
  /-- Art. 2(1): the damage (actual or threatened). -/
  damage : DamageFacts
  /-- Art. 3(1)(b): fault or negligence of the operator. -/
  fault : Bool
  /-- Art. 4: the cause. -/
  cause : Cause
  /-- Art. 17: the event. -/
  event : Event
  deriving DecidableEq, Repr

/-- Arts. 2(1), 3(1), 4 and 17: the Directive applies to the case on the date `asOf`. -/
def applies (o : NationalOptions) (c : Case) (asOf : Date) : Bool :=
  c.damage.isEnvironmentalDamage && inScope o c.activity c.damage.kind c.fault &&
    !excepted c.activity c.cause && temporallyApplicable c.event asOf

/-- Art. 4(1)(a): armed conflict always excludes the Directive. -/
theorem armed_conflict_excluded (o : NationalOptions) (c : Case) (asOf : Date)
    (h : c.cause.armedConflict = true) : applies o c asOf = false := by
  simp [applies, excepted, h]

/-- Art. 17 third indent applied to a case. -/
theorem applies_thirty_year (o : NationalOptions) (c : Case) (asOf : Date)
    (h : thirtyYearEnd c.event < asOf.toDays) : applies o c asOf = false := by
  simp [applies, thirty_year_cutoff c.event asOf h]

/-! ## Preventive and remedial action (Arts. 5, 6 and 7) -/

/-- Arts. 5 and 6: imminent threat or damage that has occurred. -/
inductive Situation where
  /-- Art. 5(1): damage has not occurred but there is an imminent threat (Art. 2(9)). -/
  | imminentThreat
  /-- Art. 6(1): environmental damage has occurred. -/
  | damageOccurred
  deriving DecidableEq, Repr

/-- Arts. 5(1)-(2), 6(1) and 7(1): duties of the operator. -/
inductive OperatorDuty where
  /-- Art. 5(1): take the necessary preventive measures without delay. -/
  | preventiveMeasures
  /-- Art. 5(2) and 6(1): inform the competent authority. -/
  | informAuthority
  /-- Art. 6(1)(a): practicable steps to control, contain, remove or manage the damage
      factors. -/
  | controlDamageFactors
  /-- Art. 7(1): identify and submit potential remedial measures. -/
  | proposeRemedialMeasures
  /-- Art. 6(1)(b): take the necessary remedial measures. -/
  | remedialMeasures
  deriving DecidableEq, Repr

/-- Arts. 5 and 6: the duties of the operator. `threatNotDispelled` is the Art. 5(2) condition
    (threat persisting despite preventive measures); `authorityActedItself` the exception of
    Art. 7(1) (action under Art. 6(2)(e) and (3)). -/
def operatorDuties (s : Situation) (threatNotDispelled authorityActedItself : Bool) :
    List OperatorDuty :=
  match s with
  | .imminentThreat =>
    if threatNotDispelled then [.preventiveMeasures, .informAuthority] else [.preventiveMeasures]
  | .damageOccurred =>
    [.informAuthority, .controlDamageFactors, .remedialMeasures] ++
      (if authorityActedItself then [] else [.proposeRemedialMeasures])

/-- Art. 6(1): once damage has occurred the operator always informs the authority. -/
theorem damage_inform (t a : Bool) :
    OperatorDuty.informAuthority ∈ operatorDuties .damageOccurred t a := by
  cases a <;> simp [operatorDuties]

/-- Art. 5(2): a threat not dispelled must be reported. -/
theorem threat_not_dispelled_inform (a : Bool) :
    OperatorDuty.informAuthority ∈ operatorDuties .imminentThreat true a := by
  simp [operatorDuties]

/-- Arts. 5(4) and 6(3): status of the operator. -/
structure OperatorStatus where
  /-- Art. 5(4), 6(3): the operator fails to comply with his obligations. -/
  failsToComply : Bool := false
  /-- Art. 5(4), 6(3): the operator cannot be identified. -/
  unidentified : Bool := false
  /-- Art. 5(4), 6(3): the operator is not required to bear the costs (Art. 8(3) or 8(4)). -/
  notRequiredToBearCosts : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 5(4) and 6(3): the authority may take the measures itself in place of the operator
    (for remediation as a means of last resort). -/
def authorityMayActItself (st : OperatorStatus) : Bool :=
  st.failsToComply || st.unidentified || st.notRequiredToBearCosts

/-- Annex II point 1 (a)-(c) and point 2: kinds of remediation. -/
inductive Remediation where
  /-- Annex II 1(a): primary remediation, towards baseline condition. -/
  | primary
  /-- Annex II 1(b): complementary remediation where primary does not fully restore. -/
  | complementary
  /-- Annex II 1(c): compensatory remediation for interim losses. -/
  | compensatory
  /-- Annex II point 2: removal, control, containment or reduction of land contaminants. -/
  | landRiskRemoval
  deriving DecidableEq, Repr

/-- Annex II: facts for choosing the remediation. -/
structure RemediationFacts where
  /-- Annex II 1.1.2: primary remediation fully restores baseline condition. -/
  primaryFullyRestores : Bool
  /-- Annex II 1(d): interim losses occur pending recovery. -/
  interimLosses : Bool
  /-- Annex II 1.3.3(a) and point 2: no significant risk remains (to human health, water or
      protected species and habitats). -/
  noSignificantRisk : Bool := false
  /-- Annex II 1.3.3(b): the cost of reaching baseline would be disproportionate. -/
  costDisproportionate : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7 and Annex II: the remediation required for a type of damage. Annex II 1.3.3: the
    authority may decide that no further measures are taken. -/
def requiredRemediation (k : DamageType) (f : RemediationFacts) : List Remediation :=
  match k with
  | .land => if f.noSignificantRisk then [] else [.landRiskRemoval]
  | _ =>
    if f.noSignificantRisk && f.costDisproportionate then []
    else
      [.primary] ++ (if f.primaryFullyRestores then [] else [.complementary]) ++
        (if f.interimLosses then [.compensatory] else [])

/-- Annex II 1.1.2: complementary remediation only where primary remediation does not fully
    restore baseline. -/
theorem complementary_needs_shortfall (k : DamageType) (f : RemediationFacts)
    (h : f.primaryFullyRestores = true) :
    Remediation.complementary ∉ requiredRemediation k f := by
  cases k <;> cases hn : f.noSignificantRisk <;> cases hc : f.costDisproportionate <;>
    cases hi : f.interimLosses <;> simp [requiredRemediation, h, hn, hc, hi]

/-- Annex II point 2: land damage never calls for compensatory remediation. -/
theorem land_no_compensatory (f : RemediationFacts) :
    Remediation.compensatory ∉ requiredRemediation .land f := by
  cases h : f.noSignificantRisk <;> simp [requiredRemediation, h]

/-- Annex II 1: unless the authority stops further measures under 1.3.3, primary remediation
    is always required for water and species damage. -/
theorem primary_required (k : DamageType) (f : RemediationFacts) (hk : k ≠ .land)
    (h : f.noSignificantRisk = false) : Remediation.primary ∈ requiredRemediation k f := by
  cases k
  · cases hp : f.primaryFullyRestores <;> cases hi : f.interimLosses <;>
      simp [requiredRemediation, h, hp, hi]
  · cases hp : f.primaryFullyRestores <;> cases hi : f.interimLosses <;>
      simp [requiredRemediation, h, hp, hi]
  · exact absurd rfl hk

/-! ## Costs (Arts. 8 and 9) -/

/-- Art. 8: preventive or remedial actions. -/
inductive ActionKind where
  /-- Art. 5: preventive action. -/
  | preventive
  /-- Arts. 6 and 7: remedial action. -/
  | remedial
  deriving DecidableEq, Repr

/-- Art. 8(3) and 8(4): facts the operator proves. -/
structure CostFacts where
  /-- Art. 8(3)(a): caused by a third party despite appropriate safety measures. -/
  thirdPartyDespiteSafety : Bool := false
  /-- Art. 8(3)(b): compliance with a compulsory order of a public authority. -/
  compulsoryOrder : Bool := false
  /-- Art. 8(3)(b): the order was consequent upon an emission or incident of the operator. -/
  orderFromOwnEmission : Bool := false
  /-- Art. 8(4): the operator was not at fault or negligent. -/
  notAtFault : Bool := false
  /-- Art. 8(4)(a): emission or event expressly authorised and fully in accordance with an
      authorisation under the Annex III legislation. -/
  permitCompliant : Bool := false
  /-- Art. 8(4)(b): not considered likely to cause damage by the state of scientific and
      technical knowledge at the time. -/
  stateOfArt : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(3): the operator does not bear the costs. -/
def art8_3 (f : CostFacts) : Bool :=
  f.thirdPartyDespiteSafety || (f.compulsoryOrder && !f.orderFromOwnEmission)

/-- Art. 8(4): the Member State option for remedial costs. -/
def art8_4 (o : NationalOptions) (f : CostFacts) : Bool :=
  f.notAtFault && ((o.permitDefence && f.permitCompliant) || (o.stateOfArtDefence && f.stateOfArt))

/-- Art. 8(1), (3), (4): does the operator bear the costs of the action? -/
def operatorBearsCosts (o : NationalOptions) (k : ActionKind) (f : CostFacts) : Bool :=
  !art8_3 f && !(k == .remedial && art8_4 o f)

/-- Art. 8(4): the permit and state-of-the-art defences never apply to prevention costs. -/
theorem defences_not_for_prevention (o : NationalOptions) (f : CostFacts) :
    operatorBearsCosts o .preventive f = !art8_3 f := by
  simp [operatorBearsCosts]

/-- Art. 8(4): the defences require the absence of fault or negligence. -/
theorem defences_need_no_fault (o : NationalOptions) (k : ActionKind) (f : CostFacts)
    (h : f.notAtFault = false) : operatorBearsCosts o k f = !art8_3 f := by
  simp [operatorBearsCosts, art8_4, h]

/-- Art. 8(3): the third-party defence covers both prevention and remediation. -/
theorem third_party_both (o : NationalOptions) (k : ActionKind) (f : CostFacts)
    (h : f.thirdPartyDespiteSafety = true) : operatorBearsCosts o k f = false := by
  simp [operatorBearsCosts, art8_3, h]

/-- Art. 8(3)(b): an order consequent upon the operator's own emission is no defence. -/
theorem own_emission_order_no_defence (o : NationalOptions) (k : ActionKind) (f : CostFacts)
    (h1 : f.orderFromOwnEmission = true) (h2 : f.thirdPartyDespiteSafety = false)
    (h3 : f.notAtFault = false) : operatorBearsCosts o k f = true := by
  simp [operatorBearsCosts, art8_3, art8_4, h1, h2, h3]

/-- Art. 8(4): the defence is optional: without the national option a permit-compliant
    operator not at fault still bears remedial costs (counterexample to a mandatory reading). -/
theorem permit_defence_optional :
    operatorBearsCosts {} .remedial { notAtFault := true, permitCompliant := true } = true := by
  decide

/-- Art. 8(4): with the national option, a permit-compliant operator not at fault does not bear
    remedial costs but still bears preventive costs (non-vacuity). -/
theorem permit_defence_witness :
    operatorBearsCosts { permitDefence := true } .remedial
        { notAtFault := true, permitCompliant := true } = false ∧
      operatorBearsCosts { permitDefence := true } .preventive
        { notAtFault := true, permitCompliant := true } = true := by
  decide

/-- Art. 8(2) second subparagraph: the authority may decide not to recover the full costs. -/
def mayWaiveRecovery (recoveryExpenseCents recoverableCents : Nat) (identified : Bool) : Bool :=
  decide (recoveryExpenseCents > recoverableCents) || !identified

/-- Art. 9: cost allocation in multiple causation is left to national law. -/
inductive NationalAllocation where
  /-- Each operator answers for the whole amount. -/
  | jointAndSeveral
  /-- Each operator answers for its share, in basis points. -/
  | proportionate
  deriving DecidableEq, Repr

/-- Art. 9: the amount (in cents) claimable from one operator under the national rule. -/
def claimable (r : NationalAllocation) (totalCents shareBp : Nat) : Nat :=
  match r with
  | .jointAndSeveral => totalCents
  | .proportionate => totalCents * (min shareBp 10000) / 10000

/-- Art. 9 and Art. 8(1): no national rule lets the authority claim more than the costs from one
    operator. -/
theorem claimable_le (r : NationalAllocation) (t s : Nat) : claimable r t s ≤ t := by
  cases r with
  | jointAndSeveral => simp [claimable]
  | proportionate =>
    simp only [claimable]
    have h1 : min s 10000 ≤ 10000 := Nat.min_le_right _ _
    have h2 : t * min s 10000 ≤ t * 10000 := Nat.mul_le_mul_left _ h1
    exact Nat.div_le_of_le_mul (by omega)

/-! ## Limitation period for cost recovery (Art. 10) -/

/-- Art. 10: the period runs from the later of completion of the measures and identification
    of the liable operator or third party. -/
def recoveryStart (completed identified : Date) : Date :=
  if completed.toDays ≤ identified.toDays then identified else completed

/-- Art. 10: last day (day number) for initiating cost recovery proceedings, five years later
    (Reg 1182/71, Art. 3(2)(c)). -/
def recoveryLastDay (completed identified : Date) : Nat :=
  Reg1182_71.Period.lastDay (recoveryStart completed identified) (.years 5)

/-- Art. 10: proceedings initiated on `filed` are in time. -/
def recoveryTimely (completed identified filed : Date) : Bool :=
  decide (filed.toDays ≤ recoveryLastDay completed identified)

/-- Art. 10 "whichever is the later": the start is not before completion. -/
theorem completed_le_start (c i : Date) : c.toDays ≤ (recoveryStart c i).toDays := by
  unfold recoveryStart; split <;> omega

/-- Art. 10 "whichever is the later": the start is not before identification. -/
theorem identified_le_start (c i : Date) : i.toDays ≤ (recoveryStart c i).toDays := by
  unfold recoveryStart; split <;> omega

/-- Art. 10: proceedings initiated by the start date are always in time (valid dates). -/
theorem timely_at_start (c i : Date) (hc : c.Valid) (hi : i.Valid) :
    recoveryTimely c i (recoveryStart c i) = true := by
  have hv : (recoveryStart c i).Valid := by
    unfold recoveryStart; split
    · exact hi
    · exact hc
  have := Date.toDays_le_addMonths hv (12 * 5)
  simp only [recoveryTimely, recoveryLastDay, Reg1182_71.Period.lastDay]
  simp [this]

/-! ## Request for action and review (Arts. 11(4), 12 and 13) -/

/-- Art. 12(1): a natural or legal person submitting observations. -/
structure Requester where
  /-- Art. 12(1)(a): affected or likely to be affected. -/
  affected : Bool := false
  /-- Art. 12(1)(b): sufficient interest as determined by national law. -/
  sufficientInterest : Bool := false
  /-- Art. 12(1)(c): alleging the impairment of a right, where national law requires it. -/
  rightImpaired : Bool := false
  /-- Art. 12(1) third subparagraph: environmental NGO meeting national requirements. -/
  environmentalNgo : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(1): entitled to submit observations and request action. -/
def Requester.entitled (r : Requester) : Bool :=
  r.affected || r.sufficientInterest || r.rightImpaired || r.environmentalNgo

/-- Art. 12(1) and 12(5): may request action in the situation, given the national option. -/
def mayRequestAction (o : NationalOptions) (r : Requester) (s : Situation) : Bool :=
  r.entitled && !(s == .imminentThreat && o.excludeThreatsFromRequests)

/-- Art. 12(2)-(3): the authority must consider the request and hear the operator. -/
def mustConsider (o : NationalOptions) (r : Requester) (s : Situation)
    (accompaniedByData plausible : Bool) : Bool :=
  mayRequestAction o r s && accompaniedByData && plausible

/-- Art. 13(1): access to a court or independent body for the persons of Art. 12(1). -/
def reviewAccess (r : Requester) : Bool := r.entitled

/-- Art. 12(1) third subparagraph: an environmental NGO always has standing on damage. -/
theorem ngo_standing (o : NationalOptions) (r : Requester) (h : r.environmentalNgo = true) :
    mayRequestAction o r .damageOccurred = true := by
  simp [mayRequestAction, Requester.entitled, h]

/-- Art. 13(1): an environmental NGO has access to review. -/
theorem ngo_review (r : Requester) (h : r.environmentalNgo = true) : reviewAccess r = true := by
  simp [reviewAccess, Requester.entitled, h]

/-- Art. 12(5): the exclusion of imminent threats is optional; it never touches damage that
    has occurred. -/
theorem threat_exclusion_only_threats (o : NationalOptions) (r : Requester) :
    mayRequestAction o r .damageOccurred = r.entitled := by
  simp [mayRequestAction]

/-- Art. 11(4): a decision imposing measures states its grounds, is notified forthwith and
    informs of the remedies and their time-limits. -/
def decisionWellFormed (statesGrounds notifiedForthwith informsRemedies : Bool) : Bool :=
  statesGrounds && notifiedForthwith && informsRemedies

/-- Art. 21 of 32004L0035: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art21Addressees : List String := ["Member States"]

end EuLaw.Environment.EnvironmentalLiability

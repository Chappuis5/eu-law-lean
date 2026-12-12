import EuLawLean.Chemicals.PlantProtectionProducts

/-!
# Directive 2009/128/EC establishing a framework for Community action to achieve the
  sustainable use of pesticides

Source: consolidated version 02009L0128-20190726 (CELLAR,
<http://publications.europa.eu/resource/celex/02009L0128-20190726>), ELI
<http://data.europa.eu/eli/dir/2009/128/oj>, OJ L 309, 24.11.2009, p. 71. The consolidation
includes all three amending acts recorded by CELLAR, all dated before it: M1 Regulation (EU)
No 652/2014 (deletes Art. 22), M2 Commission Directive (EU) 2019/782 (replaces Annex IV with the
harmonised risk indicators) and M3 Regulation (EU) 2019/1243 (delegated acts: Arts. 5(3), 8(7),
14(4), 15(1) and 20a, deletes Art. 21(2)), and the corrigendum C1 (OJ L 161, 29.6.2010, p. 11).
The C1 markers of the consolidated text sit on the dated obligations of Arts. 4(2), 4(3),
5(2), 6(4), 7(3), 8(2), 17 and 23(1); the corrigendum itself was not read, and the dates used
are those of the consolidated text. No amending act is recorded after the consolidated
version.

Pending proposals were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 2(1) and Art. 3(10): the Directive applies only to pesticides that are plant protection
  products (point 10(a)), not to biocidal products (point 10(b)).
* Art. 3(5): aerial spraying is application from an aircraft (plane or helicopter).
* Art. 4(2): National Action Plans communicated by 26 November 2012, reviewed at least every
  five years; Art. 4(1) contents; Art. 4(3) Commission reports by 26 November 2014 and
  26 November 2018; Art. 4(5) public participation.
* Art. 5(1) and (2): training for professional users, distributors and advisors; certification
  systems by 26 November 2013.
* Art. 6(1): distributors have sufficient certified staff; micro distributors selling only
  non-professional products may be exempted unless they sell toxic, very toxic, carcinogenic,
  mutagenic or reprotoxic formulations. Art. 6(2): pesticides authorised for professional use
  are sold only to certificate holders. Art. 6(3): information for non-professional buyers.
  Art. 6(4): the measures of 6(1) and 6(2) by 26 November 2015.
* Art. 7(2) and (3): poisoning information systems; guidance document by 26 November 2012.
* Art. 8(1): interval between inspections at most five years until 2020, three years after.
  Art. 8(2): all equipment inspected at least once by 26 November 2016, then only equipment
  that passed inspection is in professional use; new equipment inspected within five years after
  purchase. Art. 8(3): different timetables for equipment not used for spraying, handheld or
  knapsack sprayers and listed very-low-scale equipment, never for train- or aircraft-mounted
  sprayers or boom sprayers larger than 3 m; exemption of handheld and knapsack sprayers.
  Art. 8(4) and Annex II: the eleven points checked. Art. 8(6): recognition of certificates from
  other Member States when the time since that inspection does not exceed the own interval.
* Art. 9(1): aerial spraying is prohibited. Art. 9(2)(a) to (f): the derogation conditions
  ((f) as from 2013). Art. 9(3): the approval specifies warning and protection measures.
  Art. 9(4): approval of an application plan, requests under it, optional deemed approval,
  single requests in particular circumstances.
* Art. 10: optional information provisions in the National Action Plans.
* Art. 11(2)(a) to (d): the measures to protect the aquatic environment and drinking water,
  including buffer and safeguard zones where pesticides must not be used or stored.
* Art. 12(a) to (c): the specific areas where use is minimised or prohibited; low-risk plant
  protection products (Regulation 1107/2009, Art. 47) and biological control considered first.
* Art. 13(1) to (3): handling and storage operations.
* Art. 14(3): report by 30 June 2013; Art. 14(4) with Annex III: the eight general principles of
  integrated pest management, implemented by all professional users by 1 January 2014.
* Art. 15 and Annex IV (as replaced by Directive 2019/782): Harmonised Risk Indicators 1
  (quantities placed on the market) and 2 (Art. 53 emergency authorisations of Regulation
  1107/2009): four groups weighted 1, 8, 16 and 64; baseline 100 = average of 2011 to 2013;
  publication at the latest 20 months after the end of the year.
* Art. 19: fees transparent and corresponding to the actual cost.
* Art. 20a(2): delegation for five years from 26 July 2019, report nine months before the end,
  tacit extension unless opposed three months before the end; Art. 20a(6): objection period of
  two months, extendable by two months.
* Art. 23(1): transposition by 26 November 2011. Art. 24: entry into force on the day following
  publication (24 November 2009), so 25 November 2009.

Differences from the figures given with the task: none found. Added from the text: the
five-year period for new equipment (Art. 8(2), second subparagraph), the Art. 8(3) derogations,
and the two limbs of Art. 9(2)(e).

Case law: in C-162/21 (19 January 2023) the ruling concerns Art. 53(1) of Regulation
1107/2009; the Court relied on Art. 14(1) of this Directive (priority to non-chemical methods)
only as support for that interpretation (paragraph 44). It is not modelled further.

Reuse: `EuLaw.Chemicals.PlantProtection` (Regulation 1107/2009) for the approval routes behind
the Annex IV groups and for low-risk products (Art. 12).

Not modelled: Art. 1 (subject matter), Arts. 2(2) and 2(3), Art. 8(5) calibrations, the first
subparagraph of Art. 8(6) and Art. 8(7), the first subparagraph of Art. 9(3), Arts. 9(5) and
9(6), Art. 13(2), Art. 14(1), (2) and (5) (except the Annex III preference for non-chemical
methods), Art. 15(1) second sentence and 15(2) to (4), Art. 16, the content of Art. 17 other
than its date, Arts. 18, 20 and 21, Art. 23(2), Art. 25, and the content of Annex I (training
subjects). Art. 7(1) is only a Boolean input.

Assumptions:
* Art. 8(1) "until 2020": the applicable maximum interval follows the date of the previous
  inspection; an inspection before 1 January 2020 is valid for five years (60 months), one from
  1 January 2020 for three years (36 months). Consequently the next due date is not monotone in
  the inspection date across the boundary (`nextDue_not_monotone`).
* The Art. 8(1) and (2) functions and theorems describe equipment under the regular regime,
  without an Art. 8(3) derogation (`mayApplyDifferentIntervals`, `mayExempt`).
* `lawfulInUse` treats equipment as lawful until its first-inspection deadline even when an
  earlier passed inspection has already lapsed (for example new equipment bought and inspected
  in 2021, due again in 2024, is still lawful in 2025 within its five years after purchase).
* Art. 8(2): new equipment is inspected within five years (60 months) after purchase, also
  when bought after 2020 and also when that period ends after 26 November 2016 (special rule);
  other equipment by 26 November 2016. The inspection history follows the equipment.
* Periods in years are counted as calendar months with `Date.addMonths` (the day is clamped to
  the end of a shorter month); no Regulation 1182/71 rollover is applied to them, nor to the
  Annex IV publication deadline.
* Art. 9(2)(c): the transitional period "where certification systems are not yet in place"
  ends at the latest on 26 November 2013 (Art. 5(2)). Art. 9(2)(f) "as from 2013" means from
  1 January 2013.
* Art. 6(2): any valid Art. 5(2) certificate qualifies the buyer; the restriction is applied
  from 26 November 2015 (Art. 6(4)).
* Art. 11(2)(c): "where pesticides must not be used or stored" covers both buffer zones and
  safeguard zones.
* Annex IV: Group 1 = Art. 22 low-risk substances (Part D of Implementing Regulation
  540/2011), Group 2 = other approved substances (Parts A and B), Group 3 = candidates for
  substitution (Part E), Group 4 = not approved. Basic substances (Part C) and Art. 4(7)
  derogation substances are placed in no group by the text and get `none`. The index is
  `300 * value / (v2011 + v2012 + v2013)`, rounded down.
* Art. 19(2): "corresponds to the actual cost" read as not exceeding it.
* Qualitative duties (training adequacy, National Action Plan contents, aquatic measures,
  handling, information) are Boolean inputs.
-/

namespace EuLaw.Environment.Pesticides

open EuLaw.Time
open EuLaw.Chemicals.PlantProtection (Approval Route LowRiskProduct isLowRiskProduct)

/-! ## Dates (Arts. 4 to 9, 14, 17, 23 and 24) -/

/-- Art. 24: publication in the Official Journal (OJ L 309, 24.11.2009). -/
def published : Date := ⟨2009, 11, 24⟩

/-- Art. 24: entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 23(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2011, 11, 26⟩

/-- Art. 4(2): National Action Plans communicated by 26 November 2012. -/
def napCommunicationDeadline : Date := ⟨2012, 11, 26⟩

/-- Art. 4(3): the two Commission reports (26 November 2014 and 26 November 2018). -/
def commissionReports : List Date := [⟨2014, 11, 26⟩, ⟨2018, 11, 26⟩]

/-- Art. 5(2): certification systems established by 26 November 2013. -/
def certificationDeadline : Date := ⟨2013, 11, 26⟩

/-- Art. 6(4): the measures of Art. 6(1) and 6(2) established by 26 November 2015. -/
def salesMeasuresDeadline : Date := ⟨2015, 11, 26⟩

/-- Art. 7(3): strategic guidance document by 26 November 2012. -/
def guidanceDeadline : Date := ⟨2012, 11, 26⟩

/-- Art. 8(2): every item of equipment inspected at least once by 26 November 2016. -/
def generalFirstInspectionDeadline : Date := ⟨2016, 11, 26⟩

/-- Art. 8(1): the three-year interval applies to inspections from 1 January 2020 (see the
    Assumptions on "until 2020"). -/
def threeYearRuleFrom : Date := ⟨2020, 1, 1⟩

/-- Art. 9(2)(f): drift-reducing equipment of aircraft required "as from 2013". -/
def driftRuleFrom : Date := ⟨2013, 1, 1⟩

/-- Art. 14(3): report on integrated pest management by 30 June 2013. -/
def ipmReportDeadline : Date := ⟨2013, 6, 30⟩

/-- Art. 14(4): general principles of integrated pest management implemented by all professional
    users by 1 January 2014. -/
def ipmApplicationDate : Date := ⟨2014, 1, 1⟩

/-- Art. 17: penalties notified by 26 November 2012. -/
def penaltiesNotificationDeadline : Date := ⟨2012, 11, 26⟩

/-! ## Scope and definitions (Arts. 2 and 3) -/

/-- Art. 3(10): the two kinds of pesticide. -/
inductive PesticideKind where
  /-- Art. 3(10)(a): plant protection product (Regulation 1107/2009). -/
  | plantProtectionProduct
  /-- Art. 3(10)(b): biocidal product. -/
  | biocidalProduct
  deriving DecidableEq, Repr

/-- Art. 2(1): the Directive applies to pesticides that are plant protection products only. -/
def inScope : PesticideKind → Bool
  | .plantProtectionProduct => true
  | .biocidalProduct => false

/-- Art. 3(5): the means of application. -/
inductive Applicator where
  | plane
  | helicopter
  | ground
  deriving DecidableEq, Repr

/-- Art. 3(5): aerial spraying is application from an aircraft (plane or helicopter). -/
def isAerialSpraying : Applicator → Bool
  | .plane | .helicopter => true
  | .ground => false

/-- Art. 3(1) to (3): the persons who need training and certificates. -/
inductive Role where
  /-- Art. 3(1). -/
  | professionalUser
  /-- Art. 3(2). -/
  | distributor
  /-- Art. 3(3). -/
  | advisor
  deriving DecidableEq, Repr

/-! ## Generic "on time" chains (Arts. 4(2) and 8(1)) -/

/-- Helper for Arts. 4(2) and 8(1): each later event (in `rest`) is no earlier than the previous
    one and no later than the date the previous one makes due. -/
def chainOnTime (due : Date → Date) : Date → List Date → Bool
  | _, [] => true
  | a, b :: rest => decide (a ≤ b) && decide (b ≤ due a) && chainOnTime due b rest

/-- Helper for Arts. 4(2) and 8(1): the last event of a chain starting at `a`. -/
def lastOf : Date → List Date → Date
  | a, [] => a
  | _, b :: rest => lastOf b rest

/-- Helper for Arts. 4(2) and 8(1): in a chain kept on time, every date between the first event
    and the due date of the last one is covered by some event `i` with `i ≤ now ≤ due i`. -/
theorem chain_covers (due : Date → Date) :
    ∀ (a : Date) (rest : List Date) (now : Date), chainOnTime due a rest = true → a ≤ now →
      now ≤ due (lastOf a rest) → ∃ i ∈ a :: rest, i ≤ now ∧ now ≤ due i := by
  intro a rest
  induction rest generalizing a with
  | nil => intro now _ h1 h2; exact ⟨a, List.mem_singleton.mpr rfl, h1, h2⟩
  | cons b r ih =>
    intro now h h1 h2
    simp only [chainOnTime, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨_, hbd⟩, hr⟩ := h
    by_cases hb : b ≤ now
    · obtain ⟨i, hi, hi1, hi2⟩ := ih b now hr hb h2
      exact ⟨i, List.mem_cons_of_mem a hi, hi1, hi2⟩
    · have hb' : ¬ b.toDays ≤ now.toDays := hb
      have hbd' : b.toDays ≤ (due a).toDays := hbd
      exact ⟨a, List.mem_cons_self, h1, (show now.toDays ≤ (due a).toDays by omega)⟩

/-! ## National Action Plans (Art. 4) -/

/-- Art. 4(2): the next review of a National Action Plan is due at the latest five years
    (60 months) after the previous adoption or review. -/
def napReviewDue (prev : Date) : Date := prev.addMonths 60

/-- Art. 4(2): a plan communicated on time and reviewed at least every five years is never
    overdue between its communication and the due date of its last review. -/
theorem nap_never_overdue (first : Date) (reviews : List Date) (now : Date)
    (h : chainOnTime napReviewDue first reviews = true) (h1 : first ≤ now)
    (h2 : now ≤ napReviewDue (lastOf first reviews)) :
    ∃ i ∈ first :: reviews, i ≤ now ∧ now ≤ i.addMonths 60 :=
  chain_covers napReviewDue first reviews now h h1 h2

/-- Art. 4(1) and (5): the elements a National Action Plan must contain or respect. -/
structure NationalActionPlan where
  /-- Art. 4(1), first subparagraph: quantitative objectives, targets, measures, timetables. -/
  objectivesTargetsMeasuresTimetables : Bool
  /-- Art. 4(1), second subparagraph: indicators for products with substances of concern. -/
  indicatorsForSubstancesOfConcern : Bool
  /-- Art. 4(1), third subparagraph: timetables and targets for use reduction. -/
  useReductionTargets : Bool
  /-- Art. 4(1), fourth subparagraph: how Arts. 5 to 15 are implemented. -/
  describesArts5To15 : Bool
  /-- Art. 14(4): how the Annex III principles are implemented. -/
  describesIpm : Bool
  /-- Art. 4(5): public participation (Art. 2 of Directive 2003/35/EC). -/
  publicParticipation : Bool
  /-- Art. 4(2): date communicated. -/
  communicated : Date
  deriving DecidableEq, Repr

/-- Arts. 4(1), 4(2), 4(5) and 14(4): the plan contains every mandatory element and was
    communicated by 26 November 2012. -/
def napCompliant (p : NationalActionPlan) : Bool :=
  p.objectivesTargetsMeasuresTimetables && p.indicatorsForSubstancesOfConcern &&
    p.useReductionTargets && p.describesArts5To15 && p.describesIpm && p.publicParticipation &&
    decide (p.communicated ≤ napCommunicationDeadline)

/-! ## Training, certificates and sales (Arts. 5 and 6) -/

/-- Art. 5(2): a certificate under a national certification system (renewal and withdrawal
    rules are national; validity is an input). -/
structure Certificate where
  holder : Role
  granted : Date
  /-- National expiry, if any. -/
  validUntil : Option Date
  /-- Art. 5(2), second subparagraph: withdrawal. -/
  withdrawn : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): the certificate is valid on `now`. -/
def Certificate.validOn (c : Certificate) (now : Date) : Bool :=
  !c.withdrawn && decide (c.granted ≤ now) &&
    match c.validUntil with
    | some e => decide (now ≤ e)
    | none => true

/-- Art. 5(1): training access duty for each role (initial and additional training by
    designated bodies). -/
def trainingRequired : Role → Bool
  | .professionalUser | .distributor | .advisor => true

/-- Art. 6(1): the distributor's position. -/
structure Distributor where
  sufficientCertifiedStaff : Bool
  isMicro : Bool
  sellsOnlyNonProfessionalProducts : Bool
  /-- Toxic, very toxic, carcinogenic, mutagenic or toxic for reproduction formulations. -/
  sellsHazardousFormulations : Bool
  /-- Whether the Member State uses the micro-distributor exemption ("may be exempted"). -/
  exemptionUsed : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): the micro-distributor exemption applies. -/
def microExempt (d : Distributor) : Bool :=
  d.exemptionUsed && d.isMicro && d.sellsOnlyNonProfessionalProducts &&
    !d.sellsHazardousFormulations

/-- Art. 6(1) and (4): a distributor complies on `now` if it has sufficient certified staff, or
    is exempted, or the date precedes 26 November 2015. -/
def distributorCompliant (d : Distributor) (now : Date) : Bool :=
  decide (now < salesMeasuresDeadline) || d.sufficientCertifiedStaff || microExempt d

/-- Art. 6(1): a micro distributor selling hazardous formulations is never exempted. -/
theorem microExempt_hazardous (d : Distributor) (h : d.sellsHazardousFormulations = true) :
    microExempt d = false := by
  simp [microExempt, h]

/-- Arts. 6(2) and 6(3): a sale. -/
structure Sale where
  /-- The pesticide is authorised for professional use. -/
  professionalProduct : Bool
  buyerCertificate : Option Certificate
  /-- Art. 6(3): general information given to a non-professional buyer. -/
  informationGiven : Bool
  date : Date
  deriving DecidableEq, Repr

/-- Art. 6(2) and (4): from 26 November 2015, a pesticide authorised for professional use is
    sold only to a person holding a valid certificate; Art. 6(3): sales of other pesticides
    come with general risk information. -/
def saleLawful (s : Sale) : Bool :=
  if s.professionalProduct then
    decide (s.date < salesMeasuresDeadline) ||
      (match s.buyerCertificate with
       | some c => c.validOn s.date
       | none => false)
  else s.informationGiven

/-- Art. 6(2): from 26 November 2015, a professional product cannot lawfully be sold to a buyer
    without a certificate. -/
theorem no_certificate_no_sale (s : Sale) (hp : s.professionalProduct = true)
    (hc : s.buyerCertificate = none) (hd : salesMeasuresDeadline ≤ s.date) :
    saleLawful s = false := by
  have hd' : ¬ s.date.toDays < salesMeasuresDeadline.toDays := by
    have : salesMeasuresDeadline.toDays ≤ s.date.toDays := hd
    omega
  have : decide (s.date < salesMeasuresDeadline) = false := decide_eq_false hd'
  simp [saleLawful, hp, hc, this]

/-! ## Information (Arts. 7 and 10) -/

/-- Arts. 7(2) and 10: the information duties and options of a Member State. -/
structure InformationMeasures where
  /-- Art. 7(1). -/
  publicInformation : Bool
  /-- Art. 7(2): acute poisoning incidents. -/
  poisoningSystem : Bool
  /-- Art. 10 (optional): informing persons exposed to spray drift. -/
  driftInformationInNap : Bool
  deriving DecidableEq, Repr

/-- Arts. 7(1), 7(2) and 10: the mandatory measures are in place; Art. 10 is optional. -/
def informationCompliant (m : InformationMeasures) : Bool :=
  m.publicInformation && m.poisoningSystem

/-! ## Inspection of equipment in use (Art. 8) -/

/-- Art. 8(1): maximum interval in months after an inspection carried out on `prev`: five years
    before 1 January 2020, three years from then. -/
def maxIntervalMonths (prev : Date) : Nat :=
  if prev < threeYearRuleFrom then 60 else 36

/-- Art. 8(1): the next inspection is due at the latest on this date. -/
def nextDue (prev : Date) : Date := prev.addMonths (maxIntervalMonths prev)

/-- Art. 8(1): the interval never exceeds five years. -/
theorem maxIntervalMonths_le (prev : Date) : maxIntervalMonths prev ≤ 60 := by
  unfold maxIntervalMonths; split <;> omega

/-- Art. 8(1): from 2020 the interval is three years. -/
theorem maxIntervalMonths_after (prev : Date) (h : threeYearRuleFrom ≤ prev) :
    maxIntervalMonths prev = 36 := by
  have h' : threeYearRuleFrom.toDays ≤ prev.toDays := h
  have hn : ¬ prev < threeYearRuleFrom := fun hc =>
    absurd (show prev.toDays < threeYearRuleFrom.toDays from hc) (by omega)
  simp [maxIntervalMonths, hn]

/-- Art. 8(1), counterexample: the due date is not monotone in the inspection date. An
    inspection on 31 December 2019 is due on 31 December 2024, one on 1 January 2020 already on
    1 January 2023. -/
theorem nextDue_not_monotone :
    (⟨2019, 12, 31⟩ : Date) < ⟨2020, 1, 1⟩ ∧
      nextDue ⟨2020, 1, 1⟩ < nextDue ⟨2019, 12, 31⟩ := by
  decide

/-- Art. 8(2): an item of pesticide application equipment in professional use. -/
structure Equipment where
  purchase : Date
  /-- Art. 8(2), second subparagraph: the equipment was new when purchased. -/
  newWhenPurchased : Bool
  deriving DecidableEq, Repr

/-- Art. 8(2): the first inspection is due by 26 November 2016, or for new equipment within five
    years after purchase. -/
def firstInspectionDeadline (e : Equipment) : Date :=
  if e.newWhenPurchased then e.purchase.addMonths 60 else generalFirstInspectionDeadline

/-- Art. 8(1) and (2): the equipment may lawfully be in professional use on `now` given the dates
    of the inspections it successfully passed: before its first inspection deadline, or within
    the interval of a passed inspection. -/
def lawfulInUse (e : Equipment) (passed : List Date) (now : Date) : Bool :=
  decide (now ≤ firstInspectionDeadline e) ||
    passed.any (fun i => decide (i ≤ now) && decide (now ≤ nextDue i))

/-- Art. 8(1) and (2): equipment first inspected by its deadline and then inspected on time
    under the intervals is lawfully in use on every date up to the due date of its last
    inspection. -/
theorem inspected_on_time_lawful (e : Equipment) (first : Date) (rest : List Date) (now : Date)
    (hf : first ≤ firstInspectionDeadline e) (h : chainOnTime nextDue first rest = true)
    (hn : now ≤ nextDue (lastOf first rest)) :
    lawfulInUse e (first :: rest) now = true := by
  simp only [lawfulInUse, Bool.or_eq_true, decide_eq_true_eq, List.any_eq_true,
    Bool.and_eq_true]
  by_cases h1 : first ≤ now
  · obtain ⟨i, hi, hi1, hi2⟩ := chain_covers nextDue first rest now h h1 hn
    exact Or.inr ⟨i, hi, hi1, hi2⟩
  · have h1' : ¬ first.toDays ≤ now.toDays := h1
    have hf' : first.toDays ≤ (firstInspectionDeadline e).toDays := hf
    exact Or.inl (show now.toDays ≤ (firstInspectionDeadline e).toDays by omega)

/-- Art. 8(1): equipment inspected on time is never more than the allowed interval out of date:
    on every date between the first inspection and the due date of the last, some passed
    inspection lies at most its interval (at most 60 months, 36 months for inspections from
    2020) in the past. -/
theorem never_more_than_interval_out_of_date (first : Date) (rest : List Date) (now : Date)
    (h : chainOnTime nextDue first rest = true) (h1 : first ≤ now)
    (h2 : now ≤ nextDue (lastOf first rest)) :
    ∃ i ∈ first :: rest, i ≤ now ∧ now ≤ i.addMonths (maxIntervalMonths i) ∧
      maxIntervalMonths i ≤ 60 ∧ (threeYearRuleFrom ≤ i → maxIntervalMonths i = 36) := by
  obtain ⟨i, hi, hi1, hi2⟩ := chain_covers nextDue first rest now h h1 h2
  exact ⟨i, hi, hi1, hi2, maxIntervalMonths_le i, maxIntervalMonths_after i⟩

/-- Art. 8(3): kinds of equipment relevant to the derogations. -/
inductive EquipmentKind where
  /-- Art. 8(3)(a): equipment not used for spraying pesticides. -/
  | notForSpraying
  /-- Art. 8(3)(a) and (b): handheld equipment or knapsack sprayers. -/
  | handheldOrKnapsack
  /-- Art. 8(3)(a)(i): spraying equipment mounted on trains. -/
  | trainMounted
  /-- Art. 8(3)(a)(i): spraying equipment mounted on aircraft. -/
  | aircraftMounted
  /-- Art. 8(3)(a)(ii): boom sprayer with its width in centimetres (also on sowing equipment). -/
  | boomSprayer (widthCm : Nat)
  /-- Other spraying equipment (for example air-assisted orchard sprayers). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8(3)(a), second subparagraph: equipment never considered as a very low scale of use. -/
def neverVeryLowScale : EquipmentKind → Bool
  | .trainMounted | .aircraftMounted => true
  | .boomSprayer w => decide (300 < w)
  | _ => false

/-- Art. 8(3)(a): a Member State may, after a risk assessment, apply different timetables and
    intervals to equipment not used for spraying, to handheld or knapsack sprayers, and to other
    equipment of very low scale of use listed in the National Action Plan. -/
def mayApplyDifferentIntervals (k : EquipmentKind) (riskAssessed listedVeryLowScale : Bool) :
    Bool :=
  riskAssessed &&
    (k == .notForSpraying || k == .handheldOrKnapsack ||
      (listedVeryLowScale && !neverVeryLowScale k))

/-- Art. 8(3)(b): a Member State may, after a risk assessment, exempt handheld or knapsack
    sprayers, provided operators are informed and trained. -/
def mayExempt (k : EquipmentKind) (riskAssessed operatorsInformedAndTrained : Bool) : Bool :=
  riskAssessed && k == .handheldOrKnapsack && operatorsInformedAndTrained

/-- Art. 8(3): sprayers mounted on aircraft or trains and boom sprayers wider than 3 m always
    follow the regular intervals. -/
theorem regular_intervals_for_large (k : EquipmentKind) (h : neverVeryLowScale k = true)
    (ra l t : Bool) : mayApplyDifferentIntervals k ra l = false ∧ mayExempt k ra t = false := by
  cases k <;> simp_all [mayApplyDifferentIntervals, mayExempt, neverVeryLowScale]

/-- Art. 8(4) and Annex II: the eleven points of the inspection. -/
inductive AnnexIIPoint where
  | powerTransmission | pump | agitation | sprayTank | measuringSystems | pipesAndHoses
  | filtering | sprayBoom | nozzles | distribution | blower
  deriving DecidableEq, Repr

/-- Annex II: all points. -/
def annexIIPoints : List AnnexIIPoint :=
  [.powerTransmission, .pump, .agitation, .sprayTank, .measuringSystems, .pipesAndHoses,
    .filtering, .sprayBoom, .nozzles, .distribution, .blower]

/-- Annex II points 8 and 11: the spray boom point applies only to boom equipment, the blower
    point only to air-assisted equipment; the others always apply. -/
def pointRelevant (hasBoom airAssisted : Bool) : AnnexIIPoint → Bool
  | .sprayBoom => hasBoom
  | .blower => airAssisted
  | _ => true

/-- Art. 8(4) and Annex II: the equipment passes when every relevant point is satisfactory. -/
def passesInspection (hasBoom airAssisted : Bool) (ok : AnnexIIPoint → Bool) : Bool :=
  annexIIPoints.all (fun p => !pointRelevant hasBoom airAssisted p || ok p)

/-- Art. 8(6), second subparagraph: a Member State recognises a certificate from another Member
    State that verified the Art. 8(4) requirements when the time since that inspection does not
    exceed its own interval. -/
def mustRecognise (meetsArt8_4 : Bool) (foreignInspection now : Date) (ownIntervalMonths : Nat) :
    Bool :=
  meetsArt8_4 && decide (now ≤ foreignInspection.addMonths ownIntervalMonths)

/-! ## Aerial spraying (Art. 9) -/

/-- Art. 9(4): the answer of the competent authority to a request. -/
inductive Answer where
  | approved
  | refused
  | noAnswerInTime
  | pending
  deriving DecidableEq, Repr

/-- Art. 9(4): the route by which a specific application is requested. -/
inductive RequestRoute where
  /-- First subparagraph: an application under an application plan; deemed approval
      (second subparagraph) only where the Member State provides for it. -/
  | underPlan (planApproved requestInDueTime containsTimeAndProducts : Bool) (answer : Answer)
      (deemedApprovalProvided : Bool)
  /-- Third subparagraph: a single request in an emergency or specific difficult situation. -/
  | single (particularCircumstances : Bool) (answer : Answer)
  deriving DecidableEq, Repr

/-- Art. 9(4): the specific application is approved. Deemed approval replaces only the answer to
    a request under an approved plan, never the approval of the plan. -/
def requestApproved : RequestRoute → Bool
  | .underPlan plan due info ans deemed =>
      plan && due && info && (ans == .approved || (ans == .noAnswerInTime && deemed))
  | .single circ ans => circ && ans == .approved

/-- Art. 9(2) to (4): the facts of a request for aerial spraying. -/
structure AerialRequest where
  /-- Art. 9(2): a special case. -/
  specialCase : Bool
  /-- Art. 9(2)(a): no viable alternative. -/
  noViableAlternative : Bool
  /-- Art. 9(2)(a): clear advantages over land-based application. -/
  clearAdvantages : Bool
  /-- Art. 9(2)(b): every pesticide used is explicitly approved for aerial spraying after a
      specific assessment. -/
  pesticidesApprovedForAerial : Bool
  /-- Art. 9(2)(c): the operator holds an Art. 5(2) certificate. -/
  operatorCertificate : Bool
  /-- Art. 9(2)(c): the certification system is in place. -/
  certificationSystemInPlace : Bool
  /-- Art. 9(2)(c): the Member State accepts other evidence of sufficient knowledge. -/
  otherEvidenceAccepted : Bool
  /-- Art. 9(2)(d): the enterprise is certified. -/
  enterpriseCertified : Bool
  /-- Art. 9(2)(e): the area is in close proximity to areas open to the public. -/
  nearPublicAreas : Bool
  /-- Art. 9(2)(e): bystander risk management measures included in the approval. -/
  bystanderMeasuresInApproval : Bool
  /-- Art. 9(2)(e): the area is in close proximity to residential areas. -/
  nearResidentialAreas : Bool
  /-- Art. 9(2)(f): the aircraft has the best available drift-reducing technology. -/
  driftReducingBAT : Bool
  /-- Art. 9(3), second subparagraph: the approval specifies warning and protection measures. -/
  warningMeasuresSpecified : Bool
  /-- Art. 9(4). -/
  route : RequestRoute
  deriving DecidableEq, Repr

/-- Art. 9(2) to (4): the conditions of the derogation. -/
inductive Condition where
  | specialCase | alternatives | pesticideApproval | operatorQualified | enterpriseCertified
  | bystanderMeasures | residentialDistance | driftTechnology | warningMeasures
  | requestApproved
  deriving DecidableEq, Repr

/-- Art. 9(2) to (4): all conditions. -/
def allConditions : List Condition :=
  [.specialCase, .alternatives, .pesticideApproval, .operatorQualified, .enterpriseCertified,
    .bystanderMeasures, .residentialDistance, .driftTechnology, .warningMeasures,
    .requestApproved]

/-- Art. 9(2) to (4): the list of conditions is complete. -/
theorem mem_allConditions (c : Condition) : c ∈ allConditions := by
  cases c <;> simp [allConditions]

/-- Art. 9(2) to (4): whether condition `c` holds for request `r` on date `d`. -/
def conditionHolds (r : AerialRequest) (d : Date) : Condition → Bool
  | .specialCase => r.specialCase
  | .alternatives => r.noViableAlternative || r.clearAdvantages
  | .pesticideApproval => r.pesticidesApprovedForAerial
  | .operatorQualified =>
      r.operatorCertificate ||
        (!r.certificationSystemInPlace && decide (d < certificationDeadline) &&
          r.otherEvidenceAccepted)
  | .enterpriseCertified => r.enterpriseCertified
  | .bystanderMeasures => !r.nearPublicAreas || r.bystanderMeasuresInApproval
  | .residentialDistance => !r.nearResidentialAreas
  | .driftTechnology => decide (d < driftRuleFrom) || r.driftReducingBAT
  | .warningMeasures => r.warningMeasuresSpecified
  | .requestApproved => requestApproved r.route

/-- Art. 9(2) to (4): the conditions that fail. -/
def failedConditions (r : AerialRequest) (d : Date) : List Condition :=
  allConditions.filter (fun c => !conditionHolds r d c)

/-- Art. 9(1) and (2): aerial spraying is allowed only if every condition holds; otherwise the
    prohibition of Art. 9(1) applies. -/
def aerialSprayingAllowed (r : AerialRequest) (d : Date) : Bool :=
  allConditions.all (conditionHolds r d)

/-- Art. 9(1) and (2): aerial spraying is allowed exactly when every condition holds. -/
theorem aerialSprayingAllowed_iff (r : AerialRequest) (d : Date) :
    aerialSprayingAllowed r d = true ↔ ∀ c, conditionHolds r d c = true := by
  simp only [aerialSprayingAllowed, List.all_eq_true]
  exact ⟨fun h c => h c (mem_allConditions c), fun h c _ => h c⟩

/-- Art. 9(1): aerial spraying is prohibited unless every condition holds. -/
theorem prohibited_unless_all (r : AerialRequest) (d : Date) (c : Condition)
    (h : conditionHolds r d c = false) : aerialSprayingAllowed r d = false := by
  cases hA : aerialSprayingAllowed r d with
  | false => rfl
  | true => rw [(aerialSprayingAllowed_iff r d).mp hA c] at h; cases h

/-- Art. 9(1) and (2): the decision procedure agrees with the list of failed conditions. -/
theorem allowed_iff_no_failures (r : AerialRequest) (d : Date) :
    aerialSprayingAllowed r d = true ↔ failedConditions r d = [] := by
  simp only [aerialSprayingAllowed, failedConditions, List.all_eq_true, List.filter_eq_nil_iff,
    Bool.not_eq_eq_eq_not, Bool.not_true]
  constructor
  · intro h c hc; simp [h c hc]
  · intro h c hc; have := h c hc; cases hx : conditionHolds r d c <;> simp_all

/-- Art. 9(2)(e): spraying close to residential areas is never allowed. -/
theorem residential_prohibited (r : AerialRequest) (d : Date)
    (h : r.nearResidentialAreas = true) : aerialSprayingAllowed r d = false :=
  prohibited_unless_all r d .residentialDistance (by simp [conditionHolds, h])

/-- Art. 9(4): without an approved application plan a request under a plan is never approved,
    even if deemed approval is provided and no answer came. -/
theorem no_plan_no_deemed_approval (due info deemed : Bool) (ans : Answer) :
    requestApproved (.underPlan false due info ans deemed) = false := by
  simp [requestApproved]

/-- Art. 9(2)(c): from 26 November 2013 only a certificate qualifies the operator. -/
theorem certificate_needed_after_2013 (r : AerialRequest) (d : Date)
    (hd : certificationDeadline ≤ d) (hc : r.operatorCertificate = false) :
    aerialSprayingAllowed r d = false := by
  have hd' : ¬ d.toDays < certificationDeadline.toDays := by
    have : certificationDeadline.toDays ≤ d.toDays := hd
    omega
  have : decide (d < certificationDeadline) = false := decide_eq_false hd'
  exact prohibited_unless_all r d .operatorQualified (by simp [conditionHolds, hc, this])

/-- Art. 9: a request that meets every condition (non-vacuity witness). -/
def exemplaryRequest : AerialRequest :=
  { specialCase := true, noViableAlternative := true, clearAdvantages := false,
    pesticidesApprovedForAerial := true, operatorCertificate := true,
    certificationSystemInPlace := true, otherEvidenceAccepted := false,
    enterpriseCertified := true, nearPublicAreas := true, bystanderMeasuresInApproval := true,
    nearResidentialAreas := false, driftReducingBAT := true, warningMeasuresSpecified := true,
    route := .underPlan true true true .noAnswerInTime true }

/-- Art. 9(2) and (4): the derogation is not vacuous. -/
theorem exemplary_allowed : aerialSprayingAllowed exemplaryRequest ⟨2024, 6, 1⟩ = true := by
  decide

/-! ## Aquatic environment and specific areas (Arts. 11 and 12) -/

/-- Art. 11(2)(a) to (d): the measures adopted by a Member State. -/
structure AquaticMeasures where
  /-- Art. 11(2)(a). -/
  preferenceNonDangerous : Bool
  /-- Art. 11(2)(b). -/
  preferenceEfficientTechniques : Bool
  /-- Art. 11(2)(c): buffer and safeguard zones. -/
  mitigationAndZones : Bool
  /-- Art. 11(2)(d). -/
  reducedApplicationsOnInfrastructure : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1) and (2): all four kinds of measure are included. -/
def aquaticMeasuresComplete (m : AquaticMeasures) : Bool :=
  m.preferenceNonDangerous && m.preferenceEfficientTechniques && m.mitigationAndZones &&
    m.reducedApplicationsOnInfrastructure

/-- Art. 11(2)(c): zones near water. -/
inductive WaterZone where
  /-- Buffer zone protecting non-target aquatic organisms. -/
  | bufferZone
  /-- Safeguard zone for water abstracted for drinking water. -/
  | safeguardZone
  | outside
  deriving DecidableEq, Repr

/-- Art. 11(2)(c): pesticides must not be used or stored in buffer or safeguard zones. -/
def useOrStorageAllowed : WaterZone → Bool
  | .outside => true
  | _ => false

/-- Art. 12(a) to (c): the specific areas. -/
inductive SpecificArea where
  /-- Art. 12(a). -/
  | publicParkOrGarden | sportsOrRecreationGround | schoolGround | playground
  | nearHealthcareFacility | otherAreaForVulnerableGroups
  /-- Art. 12(b): protected areas under Directive 2000/60/EC or conservation areas under the
      Birds and Habitats Directives. -/
  | waterProtectedArea | conservationArea
  /-- Art. 12(c). -/
  | recentlyTreatedWorkerArea
  /-- Any other area. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 12: the area is one of the specific areas. -/
def isSpecificArea : SpecificArea → Bool
  | .other => false
  | _ => true

/-- Art. 12: the national regime for an area. -/
inductive UseRegime where
  | minimised
  | prohibited
  | unrestricted
  deriving DecidableEq, Repr

/-- Art. 12: in a specific area use is minimised or prohibited. -/
def art12Compliant (a : SpecificArea) (r : UseRegime) : Bool :=
  !isSpecificArea a || r != .unrestricted

/-- Art. 12, second sentence: low-risk plant protection products (Regulation 1107/2009,
    Art. 47(1)) and biological control are considered first. -/
def consideredFirst (p : LowRiskProduct) (biologicalControl : Bool) : Bool :=
  isLowRiskProduct p || biologicalControl

/-! ## Handling and storage (Art. 13) -/

/-- Art. 13(1)(a) to (e): operations by professional users and distributors. -/
inductive Operation where
  | storageHandlingDilutionMixing | packagingAndRemnants | tankMixtureDisposal
  | equipmentCleaning | recoveryOrDisposal
  deriving DecidableEq, Repr

/-- Art. 13(1) and (3): all operations are safe and professional storage areas prevent unwanted
    releases. -/
def handlingCompliant (safe : Operation → Bool) (storagePreventsReleases : Bool) : Bool :=
  [Operation.storageHandlingDilutionMixing, .packagingAndRemnants, .tankMixtureDisposal,
    .equipmentCleaning, .recoveryOrDisposal].all safe && storagePreventsReleases

/-! ## Integrated pest management (Art. 14, Annex III) -/

/-- Annex III points 1 to 8: the general principles of integrated pest management. -/
inductive IpmPrinciple where
  | prevention | monitoring | decisionOnThresholds | nonChemicalPreferred | targetSpecific
  | necessaryLevels | antiResistance | successCheck
  deriving DecidableEq, Repr

/-- Annex III: all eight principles. -/
def ipmPrinciples : List IpmPrinciple :=
  [.prevention, .monitoring, .decisionOnThresholds, .nonChemicalPreferred, .targetSpecific,
    .necessaryLevels, .antiResistance, .successCheck]

/-- Art. 14(4): from 1 January 2014 a professional user applies every Annex III principle. -/
def ipmCompliant (applied : IpmPrinciple → Bool) (now : Date) : Bool :=
  decide (now < ipmApplicationDate) || ipmPrinciples.all applied

/-- Annex III point 3: based on monitoring, a treatment is justified when the observed level
    reaches the threshold defined for the region, crop and conditions, where one exists. -/
def treatmentJustified (observed : Nat) (threshold : Option Nat) : Bool :=
  match threshold with
  | some t => decide (t ≤ observed)
  | none => true

/-- Annex III point 3: a treatment is justified for every level above a justified one. -/
theorem treatmentJustified_mono {a b : Nat} (h : a ≤ b) (t : Option Nat)
    (ha : treatmentJustified a t = true) : treatmentJustified b t = true := by
  cases t <;> simp_all [treatmentJustified]; omega

/-- Annex III point 4: the method chosen. -/
inductive Method where
  | nonChemical
  | chemical
  deriving DecidableEq, Repr

/-- Art. 14(1) and Annex III point 4: non-chemical methods are preferred if they provide
    satisfactory pest control. -/
def preferredMethod (nonChemicalSatisfactory : Bool) : Method :=
  if nonChemicalSatisfactory then .nonChemical else .chemical

/-! ## Harmonised risk indicators (Art. 15, Annex IV) -/

/-- Annex IV, Tables 1 and 2: the four groups. -/
inductive Group where
  | g1 | g2 | g3 | g4
  deriving DecidableEq, Repr

/-- Annex IV, row (vi) of Tables 1 and 2: the hazard weightings. -/
def weight : Group → Nat
  | .g1 => 1
  | .g2 => 8
  | .g3 => 16
  | .g4 => 64

/-- Annex IV, Section 2 point 2(b) to (e): the group of a substance from its status under
    Regulation 1107/2009 (`none` = not approved). Basic substances and Art. 4(7) derogation
    substances are placed in no group by the text. -/
def groupOf : Option Approval → Option Group
  | none => some .g4
  | some (.active .lowRisk) => some .g1
  | some (.active .standard) => some .g2
  | some (.active .candidateForSubstitution) => some .g3
  | some (.active .derogation) => none
  | some .basic => none

/-- Annex IV, Sections 2 and 3: the quantities (kilograms, Indicator 1) or numbers of Art. 53
    authorisations (Indicator 2) per group. -/
structure Quantities where
  g1 : Nat
  g2 : Nat
  g3 : Nat
  g4 : Nat
  deriving DecidableEq, Repr

/-- Annex IV, Section 2 point 3 and Section 3 point 3: the weighted sum. -/
def hri (q : Quantities) : Nat :=
  q.g1 * weight .g1 + q.g2 * weight .g2 + q.g3 * weight .g3 + q.g4 * weight .g4

/-- Annex IV, Section 2 points 5 and 6: the indicator expressed against the baseline (average of
    2011 to 2013 = 100), rounded down; `none` if the baseline is zero. -/
def index (value v2011 v2012 v2013 : Nat) : Option Nat :=
  let s := v2011 + v2012 + v2013
  if s = 0 then none else some (300 * value / s)

/-- Annex IV, row (vi): the weightings strictly increase with the group. -/
theorem weights_increase : weight .g1 < weight .g2 ∧ weight .g2 < weight .g3 ∧
    weight .g3 < weight .g4 := by decide

/-- Annex IV: the indicator is monotone in the quantities of every group. -/
theorem hri_mono (p q : Quantities) (h1 : p.g1 ≤ q.g1) (h2 : p.g2 ≤ q.g2) (h3 : p.g3 ≤ q.g3)
    (h4 : p.g4 ≤ q.g4) : hri p ≤ hri q := by
  simp only [hri, weight]; omega

/-- Annex IV: replacing `x` kg of a non-approved substance (Group 4) by a low-risk one (Group 1)
    lowers Indicator 1 by `63 * x`. -/
theorem substitution_lowers (q : Quantities) (x : Nat) :
    hri { q with g4 := q.g4 + x } = hri { q with g1 := q.g1 + x } + 63 * x := by
  simp only [hri, weight]; omega

/-- Annex IV, Section 2 point 5: a year equal to the baseline average scores 100. -/
theorem index_baseline (v : Nat) (hv : 0 < v) : index v v v v = some 100 := by
  have h3 : v + v + v = 3 * v := by omega
  have h0 : ¬ (3 * v = 0) := by omega
  simp only [index, h3, h0, ite_false]
  rw [show 300 * v = 100 * (3 * v) by omega, Nat.mul_div_cancel _ (by omega)]

/-- Annex IV, Section 2 point 7 and Section 3 point 6: publication at the latest 20 months after
    the end of year `y`. -/
def hriPublicationDeadline (y : Nat) : Date := (⟨y, 12, 31⟩ : Date).addMonths 20

/-- Annex IV, Section 2 point 7: for year `y` the deadline is 31 August of year `y + 2`. -/
theorem hriPublicationDeadline_eq (y : Nat) : hriPublicationDeadline y = ⟨y + 2, 8, 31⟩ := by
  simp only [hriPublicationDeadline, Date.addMonths]
  have h1 : (y * 12 + (12 - 1) + 20) / 12 = y + 2 := by omega
  have h2 : (y * 12 + (12 - 1) + 20) % 12 + 1 = 8 := by omega
  rw [h1, h2]
  simp [daysInMonth]

/-! ## Fees and delegated acts (Arts. 19 and 20a) -/

/-- Art. 19(2): a fee is transparent and does not exceed the actual cost (cents). -/
def feeLawful (transparent : Bool) (feeCents actualCostCents : Nat) : Bool :=
  transparent && decide (feeCents ≤ actualCostCents)

/-- Art. 20a(2): start of the delegation of power. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 20a(2): end of the `k`-th five-year period (0 = the first), tacit extension assumed. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 20a(2): the Commission's report is due nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 20a(2): Parliament or Council may oppose the extension until three months before the
    end of the period. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 20a(6): objection period of two months from notification, four if extended. -/
def objectionPeriodEnd (notification : Date) (extended : Bool) : Date :=
  notification.addMonths (if extended then 4 else 2)

/-- Art. 25 of 32009L0128: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art25Addressees : List String := ["Member States"]

end EuLaw.Environment.Pesticides

import EuLawLean.Social.SocialSecurity
import EuLawLean.Institutions.OfficialJournal

/-!
# Patients' rights in cross-border healthcare: Directive 2011/24/EU

Directive 2011/24/EU of the European Parliament and of the Council of 9 March 2011 on the
application of patients' rights in cross-border healthcare (OJ L 88, 4.4.2011, p. 45),
ELI http://data.europa.eu/eli/dir/2011/24/oj.

Version used: consolidated text 02011L0024-20250112, which includes Council Directive
2013/64/EU (M1, Mayotte, Art. 21(3)), Regulation (EU) 2021/2282 on health technology assessment
(M2, deletion of Art. 15 with effect from 12 January 2025) and Directive (EU) 2024/2839 (M3,
reports, Art. 20(1)). Amendment checked against the text of the amending act: Regulation (EU)
2025/327 on the European Health Data Space (EHDS), Art. 103: "Article 14 of Directive 2011/24/EU
is deleted with effect from 26 March 2031". This is the only amendment the EHDS makes to the
Directive; it is not yet consolidated. (The EHDS itself applies from 26 March 2027 under its
Art. 105, with later dates for some chapters; its Art. 23(6) refers to Art. 11 of this Directive
for the dispensing of electronic prescriptions.)

The Member State type is the one of the social security coordination model
(`EuLaw.Social.SocialSecurity.MemberState`, Reg 883/2004), to which Arts. 3(b), 3(c), 7(1) and
8(3) refer. Reg 883/2004 Art. 20 (scheduled treatment) is not modelled there; whether its
conditions are met is an input here.

## Checked figures and rules
* Art. 1(3): the Directive does not apply to (a) long-term care supporting people in carrying
  out routine, everyday tasks, (b) allocation of and access to organs for transplants, and
  (c) public vaccination programmes against infectious diseases, except for Chapter IV.
* Art. 3(c), (d), (e): Member State of affiliation (the State competent to authorise treatment
  outside the State of residence under Reg 883/2004; for third-country nationals, the State
  competent under Reg 859/2003 or 1231/2010, otherwise the State where the person is insured);
  Member State of treatment (for telemedicine, where the provider is established);
  cross-border healthcare is healthcare provided or prescribed in a Member State other than the
  Member State of affiliation.
* Art. 4(4): same scale of fees as for domestic patients in a comparable medical situation,
  or a price calculated on objective, non-discriminatory criteria if there is no comparable
  price; providers free to set their own prices must not discriminate.
* Art. 7(1), (4): reimbursement if the healthcare is among the benefits to which the insured
  person is entitled, up to the level the Member State of affiliation would have assumed had the
  healthcare been provided in its territory, without exceeding the actual costs; the Member
  State may reimburse the full cost, and related costs (accommodation, travel, extra costs of
  persons with disabilities) under national law, on sufficient documentation.
* Art. 7(8), (10): no prior authorisation except in the cases of Art. 8; authorised healthcare is
  reimbursed in accordance with the authorisation.
* Art. 8(2): prior authorisation limited to healthcare (a) subject to planning requirements
  and involving (i) overnight hospital accommodation for at least one night or (ii) highly
  specialised and cost-intensive medical infrastructure or equipment; (b) treatments presenting
  a particular risk for the patient or the population; (c) care by a provider giving rise, case
  by case, to serious and specific concerns on quality or safety, except healthcare subject to
  Union legislation ensuring a minimum level of safety and quality.
* Art. 8(3): where the conditions of Reg 883/2004 are met, the authorisation is granted under
  that Regulation unless the patient requests otherwise.
* Art. 8(5): without prejudice to Art. 8(6)(a) to (c), no refusal where the patient is entitled
  under Art. 7 and the healthcare cannot be provided on the territory within a medically
  justifiable time limit.
* Art. 8(6): refusal grounds (a) patient-safety risk, (b) public safety hazard, (c) provider
  raising serious and specific concerns, (d) healthcare available on the territory within a
  medically justifiable time limit.
* Art. 9(3), (4): reasonable periods made public in advance, account taken of the medical
  condition and of urgency; reasoned decisions, review, judicial challenge with interim measures.
* Art. 11(1), (5), (6): recognition of prescriptions for a named patient for products authorised
  in the dispensing State; restrictions only if necessary, proportionate and non-discriminatory,
  or on legitimate doubts about the prescription; pharmacist's ethical refusal preserved; not for
  products subject to special medical prescription (Art. 71(2) of Directive 2001/83) or
  excluded categories.
* Art. 12(2): European reference networks pursue at least three of the eight objectives.
* Art. 14: eHealth network; deleted with effect from 26 March 2031 (EHDS Art. 103).
* Art. 19(1): objection to delegated acts within two months of notification, extended by two
  months at the initiative of the Parliament or the Council.
* Art. 20(1), (3): Commission report by 25 October 2027 and every five years thereafter (as
  amended by Directive 2024/2839); first report on Art. 3(c)(i) and Art. 8 by 25 October 2013.
* Art. 21(1), (3): transposition by 25 October 2013; for Mayotte by 30 June 2016.
* Art. 22: entry into force on the twentieth day following publication (4 April 2011), i.e.
  24 April 2011 (Art. 17(1) confirms the date).
* Art. 23: addressed to the Member States.

## Case law (operative parts read on CELLAR)
* C-777/18 WO (23 September 2020), point 2: Art. 8(2)(a) precludes excluding, without prior
  authorisation, the reimbursement of a medical consultation in another Member State; Art. 8(1)
  precludes excluding reimbursement where the insured person was prevented from applying, or
  could not wait for the decision, for reasons of health or urgency, all other conditions being
  met. Point 3: Art. 9(3) does not preclude periods of 31 days to grant and 23 days to refuse,
  where the institution can take account of individual circumstances and urgency.
* C-243/19 A v Veselibas ministrija (29 October 2020), point 2: Art. 8(5) and (6)(d) read with
  Art. 21(1) of the Charter preclude refusing authorisation where the available domestic hospital
  care is contrary to the patient's religious beliefs, unless the refusal is objectively
  justified by a legitimate aim of maintaining treatment capacity or medical competence and is
  appropriate and necessary. Point 1: under Reg 883/2004 Art. 20(2) such a refusal is allowed.
* C-173/09 Elchinov (5 October 2010) was read; it concerns Reg 1408/71 and Art. 49 EC before
  the Directive and is not modelled.

## Assumptions
* Art. 3(c): the competent State under Reg 883/2004 (or 859/2003, 1231/2010) is an input. The
  text gives the fallback on the State where the person is insured only for third-country
  nationals (point (ii)); `affiliationState` applies it whenever no State is competent, which
  for persons under point (i) goes beyond the text (see `affiliationFor` in
  `CrossBorderHealthcareRights`).
* Art. 3(e): "provided or prescribed" in another State: an episode is cross-border if the
  Member State of treatment or the State of prescription differs from the State of affiliation.
* Art. 4(4): under the first subparagraph the foreign patient is charged exactly the domestic
  scale; under the second (free pricing) charging at most the domestic comparable price is not
  discrimination; with free pricing and no comparable domestic price the rule is not engaged.
* Art. 7(4): the "level of costs that would have been assumed" is an input in cents, computed
  under the national mechanism of Art. 7(6). Related costs are kept separate from the cost of
  healthcare; the cap "without exceeding the actual costs" is read as applying to the healthcare
  costs, not to related costs.
* Art. 8(2)(a): the planning requirements (and their notification to the Commission) are one
  input; Art. 8(2) is read as an exhaustive list and a national system is lawful only for listed
  care, so prior authorisation is required only where the national system covers the care and the
  care is listed.
* Art. 8(3) is applied first to any request; the Reg 883/2004 conditions are an input, decided
  without regard to the patient's religious beliefs (C-243/19, point 1).
* Art. 8(6) is read as an exhaustive list of refusal grounds; a patient not entitled under
  Art. 7(1) gets no protection from Art. 8(5) and may be refused.
* C-777/18: "prevented from applying or not able to wait" is one input; "all other conditions
  met" is read as the entitlement of Art. 7(1), already part of the reimbursement formula.
* Art. 14: the deletion takes effect on 26 March 2031, so the Article applies up to 25 March 2031.
* Art. 23: EEA EFTA States and Switzerland are in the shared type; they are not addressees.
  Incorporation of the Directive into the EEA Agreement is not checked here.

Modelled in `EuLawLean/Health/CrossBorderHealthcareRights.lean`: the choice between this
Directive and Reg 883/2004 and the amounts under each (Arts. 2, 7(1), 8(3)), Art. 3(b) and the
telemedicine case law, Art. 4(1), (3), Art. 7(2), (6), (7), (9) to (11), Art. 8(1), (4), (7),
Art. 9(1), (2), (5), Art. 10, Art. 11(1) to (5), Art. 13 and Arts. 16 to 18.
-/

namespace EuLaw.Health.CrossBorderHealthcare

open EuLaw.Time

/-! ## States and dates -/

/-- Arts. 3(c), 3(d), 23: the States, reusing the type of the Reg 883/2004 model (Art. 3(b) and (c)
    define the insured person and the Member State of affiliation by reference to it). -/
abbrev MemberState := EuLaw.Social.SocialSecurity.MemberState

/-- Art. 23: the Directive is addressed to the Member States of the Union, not to the EEA EFTA
    States or Switzerland, which share the type. -/
def addressee : MemberState → Bool
  | .IS | .LI | .NO | .CH => false
  | _ => true

/-- Art. 22: publication in OJ L 88 of 4 April 2011. -/
def published : Date := ⟨2011, 4, 4⟩

/-- Art. 22: entry into force on 24 April 2011 (also the start of the delegation in Art. 17(1)). -/
def inForce : Date := ⟨2011, 4, 24⟩

/-- Art. 22: the twentieth day following publication is 24 April 2011. -/
theorem inForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 21(1): transposition deadline, 25 October 2013. -/
def transpositionDeadline : Date := ⟨2013, 10, 25⟩

/-- Art. 21(3) (inserted by Directive 2013/64/EU): Mayotte, 30 June 2016. -/
def mayotteDeadline : Date := ⟨2016, 6, 30⟩

/-- Art. 21(1) and (3): the transposition deadline, for Mayotte or elsewhere. -/
def transpositionDeadlineFor (mayotte : Bool) : Date :=
  if mayotte then mayotteDeadline else transpositionDeadline

/-- Art. 21(3): the Mayotte derogation never brings the deadline forward. -/
theorem transposition_le (mayotte : Bool) :
    transpositionDeadline ≤ transpositionDeadlineFor mayotte := by
  cases mayotte <;> decide

/-- Art. 20(1) as amended by Directive 2024/2839: the `n`th report (from 0), due by 25 October
    2027 and every five years thereafter. -/
def reportDue (n : Nat) : Date := ⟨2027 + 5 * n, 10, 25⟩

/-- Art. 20(3): first report on Art. 3(c)(i) and Art. 8, by 25 October 2013. -/
def firstMonitoringReport : Date := ⟨2013, 10, 25⟩

/-- Art. 20(1): successive reports are five years apart. -/
theorem reportDue_succ (n : Nat) : (reportDue (n + 1)).year = (reportDue n).year + 5 := by
  show 2027 + 5 * (n + 1) = 2027 + 5 * n + 5
  omega

/-- Art. 20(1): each report is later than the previous one. -/
theorem reportDue_lt (n : Nat) : (reportDue n).key < (reportDue (n + 1)).key := by
  simp only [reportDue, Date.key]
  omega

/-- Art. 19(1): last day for the Parliament or the Council to object to a delegated act, two
    months from notification, four if extended at their initiative. -/
def objectionDeadline (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 19(1): the objection period never ends before the notification. -/
theorem notified_le_objectionDeadline {d : Date} (hd : d.Valid) (e : Bool) :
    d.key ≤ (objectionDeadline d e).key :=
  Date.key_le_addMonths hd _

/-- Art. 14 deleted by Reg (EU) 2025/327 Art. 103 with effect from 26 March 2031. -/
def art14Deleted : Date := ⟨2031, 3, 26⟩

/-- Art. 14: the eHealth network provision applies from entry into force until its deletion. -/
def eHealthArticleApplies (d : Date) : Bool := decide (inForce ≤ d) && decide (d < art14Deleted)

/-- Art. 14 and EHDS Art. 103: on or after 26 March 2031, Art. 14 no longer applies. -/
theorem eHealth_deleted (d : Date) (h : art14Deleted ≤ d) : eHealthArticleApplies d = false := by
  have : ¬ d < art14Deleted := fun h' =>
    Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (show d.toDays < art14Deleted.toDays from h')
      (show art14Deleted.toDays ≤ d.toDays from h))
  simp [eHealthArticleApplies, this]

/-! ## Scope (Art. 1) -/

/-- The chapters of the Directive; Art. 1(3)(c) keeps Chapter IV (cooperation) for vaccination
    programmes. -/
inductive Chapter where
  /-- Chapter I, general provisions (Arts. 1 to 3). -/
  | general
  /-- Chapter II, responsibilities of Member States (Arts. 4 to 6). -/
  | responsibilities
  /-- Chapter III, reimbursement (Arts. 7 to 9). -/
  | reimbursement
  /-- Chapter IV, cooperation in healthcare (Arts. 10 to 14). -/
  | cooperation
  /-- Chapter V, implementing and final provisions. -/
  | final
  deriving DecidableEq, Repr

/-- Art. 1(3): the features of a service that decide whether the Directive applies. -/
structure Service where
  /-- Art. 1(3)(a): long-term care whose purpose is to support people in need of assistance in
      carrying out routine, everyday tasks. -/
  longTermCare : Bool
  /-- Art. 1(3)(b): allocation of and access to organs for the purpose of transplants. -/
  organAllocation : Bool
  /-- Art. 1(3)(c): public vaccination programme against infectious diseases, aimed exclusively
      at the population on the territory of a Member State, with specific planning measures. -/
  publicVaccination : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2), (3): whether a chapter of the Directive applies to a service. -/
def applies (s : Service) (c : Chapter) : Bool :=
  !s.longTermCare && !s.organAllocation && (!s.publicVaccination || decide (c = .cooperation))

/-- Art. 1(3)(a), (b): long-term care and organ allocation are wholly outside the Directive. -/
theorem excluded_ltc_organs (s : Service) (c : Chapter)
    (h : s.longTermCare = true ∨ s.organAllocation = true) : applies s c = false := by
  rcases h with h | h <;> simp [applies, h]

/-- Art. 1(3)(c): a public vaccination programme is covered only by Chapter IV. -/
theorem vaccination_only_cooperation (s : Service) (c : Chapter)
    (hv : s.publicVaccination = true) (h : applies s c = true) : c = .cooperation := by
  simp [applies, hv] at h
  exact h.2

/-! ## Definitions (Art. 3) -/

/-- Art. 3(c): the Member State of affiliation: the State competent under Reg 883/2004 (or
    859/2003, 1231/2010) to authorise treatment abroad; if none, the State where the person is
    insured (a fallback the text gives only in point (ii), for third-country nationals). -/
def affiliationState (competent : Option MemberState) (insuredIn : MemberState) : MemberState :=
  competent.getD insuredIn

/-- Art. 3(d): the Member State of treatment; for telemedicine, where the provider is
    established. -/
def treatmentState (territory providerEstablished : MemberState) (telemedicine : Bool) :
    MemberState :=
  if telemedicine then providerEstablished else territory

/-- Art. 3(c) to (e): one episode of healthcare. -/
structure Episode where
  /-- Art. 3(c): Member State of affiliation. -/
  affiliation : MemberState
  /-- Art. 3(d): territory where the healthcare is actually provided. -/
  territory : MemberState
  /-- Art. 3(d), (g): where the healthcare provider is established. -/
  providerEstablished : MemberState
  /-- Art. 3(d): telemedicine. -/
  telemedicine : Bool
  /-- Art. 3(e), (k): State where the prescription was issued, if any. -/
  prescribedIn : Option MemberState
  deriving DecidableEq, Repr

/-- Art. 3(d): the Member State of treatment of an episode. -/
def Episode.treatment (e : Episode) : MemberState :=
  treatmentState e.territory e.providerEstablished e.telemedicine

/-- Art. 3(e): cross-border healthcare is provided or prescribed in a Member State other than
    the Member State of affiliation. -/
def Episode.crossBorder (e : Episode) : Bool :=
  decide (e.treatment ≠ e.affiliation) ||
    (match e.prescribedIn with
     | some p => decide (p ≠ e.affiliation)
     | none => false)

/-- Art. 3(d), (e): telemedicine from a provider established in another State is cross-border
    even if the patient stays at home. -/
theorem telemedicine_crossBorder (e : Episode) (ht : e.telemedicine = true)
    (hp : e.providerEstablished ≠ e.affiliation) : e.crossBorder = true := by
  simp [Episode.crossBorder, Episode.treatment, treatmentState, ht, hp]

/-! ## Member State of treatment (Art. 4) -/

/-- Art. 4(4): the fee charged to a patient from another Member State. -/
structure Fee where
  /-- Amount charged to the patient from another Member State, in cents. -/
  charged : Nat
  /-- Price for domestic patients in a comparable medical situation, in cents, if any. -/
  domesticComparable : Option Nat
  /-- Price calculated according to objective, non-discriminatory criteria, in cents. -/
  objectivePrice : Nat
  /-- Art. 4(4), second subparagraph: national law lets providers set their own prices. -/
  freePricing : Bool
  deriving DecidableEq, Repr

/-- Art. 4(4): same scale of fees as for comparable domestic patients, or an objective price if
    there is none; with free pricing, no discrimination against patients from other States. -/
def feeCompliant (f : Fee) : Bool :=
  match f.domesticComparable with
  | some p => if f.freePricing then decide (f.charged ≤ p) else decide (f.charged = p)
  | none => f.freePricing || decide (f.charged = f.objectivePrice)

/-- Art. 4(4): charging a patient from another Member State more than a comparable domestic
    patient is never compliant. -/
theorem fee_above_domestic (f : Fee) (p : Nat) (h : f.domesticComparable = some p)
    (hc : p < f.charged) : feeCompliant f = false := by
  unfold feeCompliant
  rw [h]
  cases f.freePricing <;> simp <;> omega

/-- Art. 4(1) to (3): the duties of the Member State of treatment, as qualitative inputs. -/
structure TreatmentStateDuties where
  /-- Art. 4(2)(a): information from the national contact point on standards and guidelines. -/
  ncpInformation : Bool
  /-- Art. 4(2)(b): information from providers, clear invoices and prices. -/
  providerInformation : Bool
  /-- Art. 4(2)(c): transparent complaints procedures. -/
  complaints : Bool
  /-- Art. 4(2)(d): professional liability insurance or equivalent guarantee. -/
  liabilityInsurance : Bool
  /-- Art. 4(2)(e): protection of personal data. -/
  privacy : Bool
  /-- Art. 4(2)(f): written or electronic medical record, with access to a copy. -/
  medicalRecord : Bool
  /-- Art. 4(3): non-discrimination on grounds of nationality. -/
  nonDiscrimination : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2) to (4): the Member State of treatment meets its duties for a given fee. -/
def treatmentStateCompliant (d : TreatmentStateDuties) (f : Fee) : Bool :=
  d.ncpInformation && d.providerInformation && d.complaints && d.liabilityInsurance &&
    d.privacy && d.medicalRecord && d.nonDiscrimination && feeCompliant f

/-! ## Member State of affiliation and contact points (Arts. 5 and 6) -/

/-- Art. 5: the duties of the Member State of affiliation, as qualitative inputs. -/
structure AffiliationDuties where
  /-- Art. 5(a): reimbursement in accordance with Chapter III. -/
  reimbursement : Bool
  /-- Art. 5(b): information on rights, distinguishing the Directive from Reg 883/2004. -/
  information : Bool
  /-- Art. 5(c): same medical follow-up as for domestic care. -/
  followUp : Bool
  /-- Art. 5(d): remote access to, or a copy of, medical records. -/
  records : Bool
  deriving DecidableEq, Repr

/-- Art. 5: all duties of the Member State of affiliation are met. -/
def affiliationCompliant (d : AffiliationDuties) : Bool :=
  d.reimbursement && d.information && d.followUp && d.records

/-- Art. 6: a Member State's national contact points. -/
structure ContactPoints where
  /-- Art. 6(1): number of national contact points designated. -/
  count : Nat
  /-- Art. 6(1): names and contact details communicated to the Commission. -/
  communicated : Bool
  /-- Art. 6(1): consultation of patient organisations, providers and insurers. -/
  consults : Bool
  /-- Art. 6(3), (4): information as Member State of treatment and of affiliation. -/
  informs : Bool
  /-- Art. 6(5): information available electronically and in accessible formats. -/
  accessible : Bool
  deriving DecidableEq, Repr

/-- Art. 6: at least one national contact point, with the listed duties met. -/
def contactPointsCompliant (c : ContactPoints) : Bool :=
  decide (1 ≤ c.count) && c.communicated && c.consults && c.informs && c.accessible

/-! ## Reimbursement (Art. 7) -/

/-- Art. 7(1), (4): a claim for reimbursement of cross-border healthcare, amounts in cents. -/
structure Claim where
  /-- Art. 7(4): actual costs of the healthcare received. -/
  actualCost : Nat
  /-- Art. 7(4), (6): level of costs the Member State of affiliation would have assumed had the
      healthcare been provided in its territory. -/
  domesticLevel : Nat
  /-- Art. 7(1), (3): the healthcare is among the benefits to which the person is entitled in the
      Member State of affiliation. -/
  entitled : Bool
  /-- Art. 7(4), second subparagraph: the Member State decides to reimburse the full cost. -/
  fullCost : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1), (4): reimbursement up to the domestic level, without exceeding the actual costs,
    or the full cost if the Member State so decides; nothing if not entitled. -/
def reimbursement (c : Claim) : Nat :=
  if c.entitled then (if c.fullCost then c.actualCost else min c.domesticLevel c.actualCost)
  else 0

/-- Art. 7(4): reimbursement never exceeds the actual costs of the healthcare received. -/
theorem reimbursement_le_actual (c : Claim) : reimbursement c ≤ c.actualCost := by
  unfold reimbursement
  split
  · split
    · exact Nat.le_refl _
    · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

/-- Art. 7(4), first subparagraph: unless the full cost is reimbursed, reimbursement does not
    exceed the level the Member State of affiliation would have assumed. -/
theorem reimbursement_le_domestic (c : Claim) (h : c.fullCost = false) :
    reimbursement c ≤ c.domesticLevel := by
  unfold reimbursement
  split
  · simp only [h, Bool.false_eq_true, ↓reduceIte]
    exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- Art. 7(4): for an entitled person, reimbursement is the lower of the domestic level and the
    actual costs. -/
theorem reimbursement_eq_min (c : Claim) (he : c.entitled = true) (hf : c.fullCost = false) :
    reimbursement c = min c.domesticLevel c.actualCost := by
  simp [reimbursement, he, hf]

/-- Art. 7(1): no reimbursement for healthcare outside the person's entitlement. -/
theorem reimbursement_not_entitled (c : Claim) (h : c.entitled = false) : reimbursement c = 0 := by
  simp [reimbursement, h]

/-- Art. 7(4): reimbursement is monotone in the actual costs. -/
theorem reimbursement_mono_actual (c : Claim) (a : Nat) (h : c.actualCost ≤ a) :
    reimbursement c ≤ reimbursement { c with actualCost := a } := by
  unfold reimbursement
  cases c.entitled <;> cases c.fullCost <;> simp <;> omega

/-- Art. 7(4), second subparagraph: counterexample to "reimbursement never exceeds the domestic
    level": a Member State may reimburse the full cost. -/
theorem fullCost_exceeds_domestic :
    ∃ c : Claim, c.domesticLevel < reimbursement c :=
  ⟨⟨100000, 60000, true, true⟩, by decide⟩

/-- Art. 7(4), third subparagraph: related costs (accommodation, travel, extra costs of persons
    with disabilities), in cents. -/
structure RelatedCosts where
  /-- Amount of the related costs. -/
  amount : Nat
  /-- The Member State of affiliation has decided to reimburse them under national law. -/
  nationalLaw : Bool
  /-- Sufficient documentation sets out the costs. -/
  documented : Bool
  deriving DecidableEq, Repr

/-- Art. 7(4), third subparagraph: related costs reimbursed only under national law and on
    sufficient documentation. -/
def relatedReimbursement (r : RelatedCosts) : Nat :=
  if r.nationalLaw && r.documented then r.amount else 0

/-- Art. 7(4): total reimbursement of healthcare and related costs. -/
def totalReimbursement (c : Claim) (r : RelatedCosts) : Nat :=
  reimbursement c + relatedReimbursement r

/-- Art. 7(4), third subparagraph: counterexample to "the total never exceeds the actual cost of
    the healthcare": related costs come on top. -/
theorem total_may_exceed_actual :
    ∃ c r, c.actualCost < totalReimbursement c r :=
  ⟨⟨100000, 120000, true, false⟩, ⟨30000, true, true⟩, by decide⟩

/-! ## Prior authorisation (Arts. 7(8), 8) -/

/-- Art. 8(2): the features of the healthcare that decide whether it may be subject to prior
    authorisation. -/
structure Care where
  /-- Art. 8(2)(a): made subject to planning requirements (sufficient and permanent access,
      cost control) and notified to the Commission. -/
  planning : Bool
  /-- Art. 8(2)(a)(i): nights of overnight hospital accommodation. -/
  nights : Nat
  /-- Art. 8(2)(a)(ii): requires highly specialised and cost-intensive medical infrastructure or
      equipment. -/
  specialisedInfrastructure : Bool
  /-- Art. 8(2)(b): treatment presenting a particular risk for the patient or the population. -/
  particularRisk : Bool
  /-- Art. 8(2)(c): provider giving rise, case by case, to serious and specific concerns on
      quality or safety. -/
  providerConcerns : Bool
  /-- Art. 8(2)(c), exception: healthcare subject to Union legislation ensuring a minimum level
      of safety and quality throughout the Union. -/
  unionMinimumStandards : Bool
  deriving DecidableEq, Repr

/-- Art. 8(2): the healthcare is in one of the listed categories. -/
def listed (c : Care) : Bool :=
  (c.planning && (decide (1 ≤ c.nights) || c.specialisedInfrastructure)) || c.particularRisk ||
    (c.providerConcerns && !c.unionMinimumStandards)

/-- Arts. 7(8) and 8(1), (2): prior authorisation is required only where the national system
    covers the care (`system`) and the care is listed in Art. 8(2). -/
def requiresAuthorisation (system : Bool) (c : Care) : Bool := system && listed c

/-- Arts. 7(8) and 8(2): prior authorisation only for the listed categories. -/
theorem authorisation_only_listed (system : Bool) (c : Care)
    (h : requiresAuthorisation system c = true) :
    (c.planning = true ∧ (1 ≤ c.nights ∨ c.specialisedInfrastructure = true)) ∨
      c.particularRisk = true ∨
      (c.providerConcerns = true ∧ c.unionMinimumStandards = false) := by
  simp [requiresAuthorisation, listed] at h
  rcases h.2 with (h1 | h1) | h1
  · exact Or.inl h1
  · exact Or.inr (Or.inl h1)
  · exact Or.inr (Or.inr h1)

/-- Art. 8(2)(a) (C-777/18, point 2): an outpatient consultation with no particular risk and no
    provider concerns may not be made subject to prior authorisation. -/
theorem consultation_free (system : Bool) (c : Care) (hn : c.nights = 0)
    (hi : c.specialisedInfrastructure = false) (hr : c.particularRisk = false)
    (hp : c.providerConcerns = false) : requiresAuthorisation system c = false := by
  simp [requiresAuthorisation, listed, hn, hi, hr, hp]

/-- Art. 8(2)(a): counterexample to "an overnight hospital stay can always be subject to prior
    authorisation": without planning requirements it cannot. -/
theorem overnight_needs_planning :
    ∃ c : Care, 1 ≤ c.nights ∧ requiresAuthorisation true c = false :=
  ⟨⟨false, 3, false, false, false, false⟩, by decide, by decide⟩

/-- Art. 8(3), (5), (6): a request for prior authorisation. -/
structure Request where
  /-- Art. 8(2): the healthcare requested. -/
  care : Care
  /-- Arts. 7(1), 8(5): the patient is entitled to the healthcare under Art. 7. -/
  entitled : Bool
  /-- Art. 8(3): the conditions of Reg 883/2004 (Art. 20) are met. -/
  reg883Met : Bool
  /-- Art. 8(3): the patient requests that the authorisation not be granted under Reg 883/2004. -/
  patientOptsOut : Bool
  /-- Arts. 8(5), 8(6)(d): the healthcare can be provided on the territory within a medically
      justifiable time limit. -/
  withinTimeLimit : Bool
  /-- Art. 8(6)(a): unacceptable patient-safety risk according to a clinical evaluation. -/
  patientSafetyRisk : Bool
  /-- Art. 8(6)(b): substantial safety hazard for the general public. -/
  publicSafetyHazard : Bool
  /-- Art. 8(6)(c): provider raising serious and specific concerns on quality and safety. -/
  providerConcerns : Bool
  /-- C-243/19: the domestic method of treatment is contrary to the patient's religious beliefs. -/
  religiousConflict : Bool
  /-- C-243/19: a refusal is objectively justified by maintaining treatment capacity or medical
      competence, and appropriate and necessary. -/
  capacityJustified : Bool
  deriving DecidableEq, Repr

/-- Art. 8(6): the grounds for refusing prior authorisation. -/
inductive RefusalGround where
  /-- Art. 8(6)(a): patient-safety risk. -/
  | patientSafety
  /-- Art. 8(6)(b): public safety hazard. -/
  | publicSafety
  /-- Art. 8(6)(c): provider concerns. -/
  | provider
  /-- Art. 8(6)(d): available domestically within a medically justifiable time limit. -/
  | timely
  deriving DecidableEq, Repr

/-- Art. 8(6): whether a ground is available; ground (d) is unavailable where the domestic
    treatment conflicts with religious beliefs, unless justified (C-243/19, point 2). -/
def groundAvailable (r : Request) : RefusalGround → Bool
  | .patientSafety => r.patientSafetyRisk
  | .publicSafety => r.publicSafetyHazard
  | .provider => r.providerConcerns
  | .timely => r.withinTimeLimit && (!r.religiousConflict || r.capacityJustified)

/-- Art. 8(6): all refusal grounds. -/
def allGrounds : List RefusalGround := [.patientSafety, .publicSafety, .provider, .timely]

/-- Art. 8(6): the grounds available for a request. -/
def refusalGrounds (r : Request) : List RefusalGround := allGrounds.filter (groundAvailable r)

/-- Art. 8(5): the Member State of affiliation may not refuse an entitled patient for whom no
    ground of Art. 8(6) is available. -/
def mustGrant (r : Request) : Bool := r.entitled && (refusalGrounds r).isEmpty

/-- Arts. 7(8), 8: outcome of a request for prior authorisation. -/
inductive Outcome where
  /-- Art. 8(3): authorisation granted under Reg 883/2004. -/
  | grantReg883
  /-- Arts. 7(8), 8(2): no prior authorisation may be required. -/
  | notRequired
  /-- Art. 8(5): authorisation must be granted under the Directive. -/
  | mustGrant
  /-- Art. 8(6): authorisation may be refused. -/
  | mayRefuse
  deriving DecidableEq, Repr

/-- Arts. 7(8), 8(2), (3), (5), (6): assessment of a request by the Member State of affiliation
    whose national system (`system`) covers the care. -/
def assess (system : Bool) (r : Request) : Outcome :=
  if r.reg883Met && !r.patientOptsOut then .grantReg883
  else if !requiresAuthorisation system r.care then .notRequired
  else if mustGrant r then .mustGrant
  else .mayRefuse

/-- Art. 8(3): where the conditions of Reg 883/2004 are met, authorisation is granted under it
    unless the patient requests otherwise. -/
theorem reg883_priority (system : Bool) (r : Request) (h : r.reg883Met = true)
    (ho : r.patientOptsOut = false) : assess system r = .grantReg883 := by
  simp [assess, h, ho]

/-- Art. 8(3): a patient who requests otherwise is not channelled to Reg 883/2004. -/
theorem patient_opts_out (system : Bool) (r : Request) (ho : r.patientOptsOut = true) :
    assess system r ≠ .grantReg883 := by
  unfold assess
  simp only [ho, Bool.not_true, Bool.and_false]
  split
  · simp_all
  · split
    · simp
    · split <;> simp

/-- Art. 8(5): an entitled patient who cannot be treated domestically within a medically
    justifiable time limit, with no ground under Art. 8(6)(a) to (c), is never refused. -/
theorem undue_delay_not_refused (system : Bool) (r : Request) (he : r.entitled = true)
    (ht : r.withinTimeLimit = false) (ha : r.patientSafetyRisk = false)
    (hb : r.publicSafetyHazard = false) (hc : r.providerConcerns = false) :
    assess system r ≠ .mayRefuse := by
  have hm : mustGrant r = true := by
    simp [mustGrant, refusalGrounds, allGrounds, groundAvailable, he, ht, ha, hb, hc]
  unfold assess
  split
  · simp
  · split
    · simp
    · simp_all

/-- Art. 8(5): same case, when the Directive route applies and the care is subject to prior
    authorisation: authorisation must be granted. -/
theorem undue_delay_mustGrant (system : Bool) (r : Request)
    (hroute : (r.reg883Met && !r.patientOptsOut) = false)
    (hreq : requiresAuthorisation system r.care = true) (he : r.entitled = true)
    (ht : r.withinTimeLimit = false) (ha : r.patientSafetyRisk = false)
    (hb : r.publicSafetyHazard = false) (hc : r.providerConcerns = false) :
    assess system r = .mustGrant := by
  have hm : mustGrant r = true := by
    simp [mustGrant, refusalGrounds, allGrounds, groundAvailable, he, ht, ha, hb, hc]
  simp [assess, hroute, hreq, hm]

/-- Arts. 8(2), 8(6): a refusal is possible only for listed care and only on a ground of
    Art. 8(6) (or for lack of entitlement under Art. 7(1)). -/
theorem refusal_needs_ground (system : Bool) (r : Request) (h : assess system r = .mayRefuse) :
    requiresAuthorisation system r.care = true ∧
      (r.entitled = false ∨ refusalGrounds r ≠ []) := by
  unfold assess at h
  split at h
  · cases h
  · split at h
    · cases h
    · rename_i h2
      split at h
      · cases h
      · rename_i h3
        refine ⟨by simpa using h2, ?_⟩
        simp only [mustGrant, Bool.and_eq_true, List.isEmpty_iff, not_and] at h3
        cases he : r.entitled
        · exact Or.inl rfl
        · exact Or.inr (h3 he)

/-- Art. 8(5) "without prejudice to points (a) to (c)": counterexample to "undue delay always
    forces a grant": a patient-safety risk still allows refusal. -/
theorem undue_delay_safety_refusal :
    ∃ r : Request, r.entitled = true ∧ r.withinTimeLimit = false ∧
      assess true r = .mayRefuse :=
  ⟨⟨⟨true, 2, false, false, false, false⟩, true, false, false, false, true, false, false, false,
    false⟩, rfl, rfl, by decide⟩

/-- Art. 8(6)(d) read with Art. 21(1) of the Charter (C-243/19, point 2): where the domestic
    treatment is contrary to the patient's religious beliefs and no capacity justification is
    shown, timely domestic availability is no ground for refusal. -/
theorem religious_conflict_no_timely_ground (r : Request) (hr : r.religiousConflict = true)
    (hj : r.capacityJustified = false) : groundAvailable r .timely = false := by
  simp [groundAvailable, hr, hj]

/-- Art. 8(5): non-vacuity witness: a planned hospital stay of two nights, unavailable in time
    at home, must be authorised. -/
theorem mustGrant_witness :
    ∃ r : Request, assess true r = .mustGrant :=
  ⟨⟨⟨true, 2, false, false, false, false⟩, true, false, false, false, false, false, false, false,
    false⟩, by decide⟩

/-- Arts. 7(1), (8), (10), 8 and C-777/18 point 2: amount due for a claim, where `required` says
    whether prior authorisation is required, `authorised` whether it was granted, and `prevented`
    whether the patient was prevented from applying or could not wait for the decision for
    reasons of health or urgency. -/
def amountDue (required authorised prevented : Bool) (c : Claim) : Nat :=
  if !required || authorised || prevented then reimbursement c else 0

/-- Art. 7(4), (10): the amount due never exceeds the actual costs. -/
theorem amountDue_le_actual (q a p : Bool) (c : Claim) : amountDue q a p c ≤ c.actualCost := by
  unfold amountDue
  split
  · exact reimbursement_le_actual c
  · exact Nat.zero_le _

/-- Art. 7(8): where no prior authorisation may be required, its absence never reduces the
    reimbursement. -/
theorem amountDue_not_required (a p : Bool) (c : Claim) :
    amountDue false a p c = reimbursement c := by
  simp [amountDue]

/-! ## Administrative procedures (Art. 9) -/

/-- Art. 9(3), (4): a national procedure for requests on cross-border healthcare. -/
structure Procedure where
  /-- Art. 9(3): days within which a request is granted. -/
  grantDays : Nat
  /-- Art. 9(3): days within which a request is refused. -/
  refuseDays : Nat
  /-- Art. 9(3): periods made public in advance. -/
  publishedInAdvance : Bool
  /-- Art. 9(3)(a), (b): account taken of the medical condition, urgency and individual
      circumstances. -/
  considersUrgency : Bool
  /-- Art. 9(4): decisions properly reasoned. -/
  reasoned : Bool
  /-- Art. 9(4): review and judicial challenge, including interim measures. -/
  judicialReview : Bool
  deriving DecidableEq, Repr

/-- Art. 9(3), (4): the procedural requirements are met (C-777/18, point 3: the length of
    reasonable periods is for the Member State). -/
def procedureCompliant (p : Procedure) : Bool :=
  p.publishedInAdvance && p.considersUrgency && p.reasoned && p.judicialReview

/-- Art. 9(3): latest date of a decision granting (`grant`) or refusing a request. -/
def decisionDeadline (p : Procedure) (request : Date) (grant : Bool) : Date :=
  request.addDays (if grant then p.grantDays else p.refuseDays)

/-- Art. 9(3): a later request never gets an earlier deadline. -/
theorem decisionDeadline_mono (p : Procedure) {a b : Date} (h : a ≤ b) (g : Bool) :
    decisionDeadline p a g ≤ decisionDeadline p b g :=
  Date.addDays_mono_left h _

/-! ## Prescriptions (Art. 11) -/

/-- Art. 11(1), (5), (6): a prescription issued in another Member State. -/
structure Prescription where
  /-- Art. 11(1): the product is authorised (or the device lawfully marketed) in the dispensing
      Member State. -/
  authorisedHere : Bool
  /-- Art. 11(1): issued for a named patient. -/
  namedPatient : Bool
  /-- Art. 11(6): medicinal product subject to special medical prescription (Art. 71(2) of
      Directive 2001/83/EC). -/
  specialPrescription : Bool
  /-- Art. 11(5): category excluded by delegated act. -/
  excludedCategory : Bool
  /-- Art. 11(1)(a): restriction necessary, proportionate and non-discriminatory. -/
  justifiedRestriction : Bool
  /-- Art. 11(1)(b): legitimate and justified doubts about authenticity, content or
      comprehensibility. -/
  doubts : Bool
  /-- Art. 11(1), third subparagraph: the pharmacist could refuse on ethical grounds had the
      prescription been issued domestically. -/
  ethicalRefusal : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1), (5), (6): the prescription falls under the recognition obligation. -/
def recognitionApplies (p : Prescription) : Bool :=
  p.authorisedHere && p.namedPatient && !p.specialPrescription && !p.excludedCategory

/-- Art. 11(1): the prescription must be dispensed (subject to national rules on dispensing). -/
def mustDispense (p : Prescription) : Bool :=
  recognitionApplies p && !p.justifiedRestriction && !p.doubts && !p.ethicalRefusal

/-- Art. 11(6): prescriptions for products subject to special medical prescription are outside
    the recognition obligation. -/
theorem special_not_recognised (p : Prescription) (h : p.specialPrescription = true) :
    mustDispense p = false := by
  simp [mustDispense, recognitionApplies, h]

/-! ## European reference networks (Art. 12) -/

/-- Art. 12(2): the objectives of European reference networks. -/
inductive ErnObjective where
  /-- Art. 12(2)(a): cooperation on highly specialised healthcare. -/
  | highlySpecialised
  /-- Art. 12(2)(b): pooling knowledge on sickness prevention. -/
  | prevention
  /-- Art. 12(2)(c): diagnosis and delivery where expertise is rare. -/
  | rareExpertise
  /-- Art. 12(2)(d): cost-effective use of resources. -/
  | resources
  /-- Art. 12(2)(e): research, surveillance and training. -/
  | research
  /-- Art. 12(2)(f): mobility of expertise. -/
  | mobility
  /-- Art. 12(2)(g): quality and safety benchmarks. -/
  | benchmarks
  /-- Art. 12(2)(h): help Member States with too few patients or lacking expertise. -/
  | smallStates
  deriving DecidableEq, Repr

/-- Helper for Art. 12(2): the distinct elements of a list. -/
def distinct : List ErnObjective → List ErnObjective
  | [] => []
  | o :: os => if o ∈ distinct os then distinct os else o :: distinct os

/-- Art. 12(2): a network has at least three of the objectives. -/
def ernObjectivesMet (os : List ErnObjective) : Bool := decide (3 ≤ (distinct os).length)

end EuLaw.Health.CrossBorderHealthcare

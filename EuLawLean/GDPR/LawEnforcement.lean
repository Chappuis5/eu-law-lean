import EuLawLean.GDPR.Breach
import EuLawLean.GDPR.LawfulBasis
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive (EU) 2016/680 (Law Enforcement Directive)

Directive (EU) 2016/680 of the European Parliament and of the Council of 27 April 2016 on the
protection of natural persons with regard to the processing of personal data by competent
authorities for the purposes of the prevention, investigation, detection or prosecution of
criminal offences or the execution of criminal penalties, and on the free movement of such data,
and repealing Council Framework Decision 2008/977/JHA (OJ L 119, 4.5.2016, p. 89,
ELI <http://data.europa.eu/eli/dir/2016/680/oj>). Text retrieved from CELLAR on 11 December 2026:
the only consolidated version CELLAR serves is 02016L0680-20160504, the original text, so no
amendment has been consolidated.

Modelled:
* scope, Arts. 1(1), 2 and 3(7): competent authorities, the criminal law purposes, the exclusion
  of activities outside Union law (national security, Recital 14) and of the Union institutions,
  and the fall-back to Regulation (EU) 2016/679 for other purposes (Art. 9(1) and (2));
* principles, Art. 4(1) and (2); time limits for erasure or periodic review, Art. 5; categories of
  data subjects, Art. 6;
* lawfulness, Art. 8: necessary for a task of a competent authority for an Art. 1(1) purpose and
  based on Union or Member State law. There is no consent ground (Recital 35);
* special categories, Art. 10, read with C-205/21 Ministerstvo na vatreshnite raboti
  (judgment of 26 January 2023, CELEX 62021CJ0205, operative part read on CELLAR): strict
  necessity must be verified and demonstrated by the authority, and point (a) needs a
  sufficiently clear and precise legal basis;
* automated individual decisions, Art. 11;
* rights, Arts. 12 to 18: free of charge unless manifestly unfounded or excessive (Art. 12(4)),
  restrictions on the grounds of Arts. 13(3), 15(1) and 16(4), indirect exercise through the
  supervisory authority (Art. 17), national law for judicial files (Art. 18), and erasure or
  restriction (Art. 16(2) and (3));
* logging, Art. 25, with the deadlines of Art. 63(2) and (3);
* personal data breaches, Arts. 30 and 31, reusing `EuLaw.GDPR.Breach`: the same 72 hours and
  the same exemptions, plus the restriction of Art. 31(5) and the information of the other
  Member State's controller (Art. 30(6));
* the data protection officer, Art. 32(1), with the optional exemption of courts;
* transfers, Arts. 35 to 39: the general conditions, the order adequacy, appropriate safeguards,
  derogations, and the direct transfer to a non-competent recipient (Art. 39);
* dates: entry into force (Art. 64) and transposition (Art. 63(1)).

Assumptions:
* Art. 2(3)(a): national security is outside the scope of Union law (Art. 4(2) TEU, Recital 14);
  it is an input, `outsideUnionLaw`.
* Art. 16(4) restricts only the information on a refusal; it is modelled as a restriction of the
  right concerned, because Art. 17(1) then opens indirect exercise in the same way as for
  Arts. 13(3) and 15.
* Art. 18 applies only where the Member State has made use of it (`nationalLawForFiles`).
* Art. 30(6): the controller of the other Member State is informed whenever the breach is one
  that must be notified under Art. 30(1).
* Art. 39 replaces only point (b) of Art. 35(1); points (a), (c), (d) and (e) still apply ("only if
  the other provisions of this Directive are complied with"). The other reading, Art. 39 as a
  stand-alone ground, is `art39Conditions` alone.
* Art. 63(3): a specified period ending before 6 May 2023 is read as 6 May 2023, since it runs
  "after the period referred to in paragraph 2".
* Art. 30(1): the 72 hours are counted under Regulation 1182/71, Art. 3, as `EuLaw.GDPR.Breach`
  does for Art. 33(1) GDPR on the EDPB's reading; no guidance on this Directive was read.
* Art. 8 and Recital 35: `gdprBasisHasCounterpart` maps only point (e) of Art. 6(1) GDPR to
  Art. 8; this mapping is a reading, not text of the Directive.
* Art. 63(3): the further period is open only to a system that already benefits from Art. 63(2)
  (disproportionate effort); a pre-2016 system without it must comply by 6 May 2018.
* Qualitative tests (necessity, proportionality, appropriate safeguards, "manifestly unfounded")
  are Boolean inputs.

Not modelled: definitions other than Art. 3(7) (Art. 3); quality of data (Art. 7); specific
processing conditions on transmission (Art. 9(3) and (4)); the content of the information and of
the access reply (Arts. 13(1) and (2), 14 points (a) to (g)); controller and processor duties
(Arts. 19 to 24, 26 to 29); DPO position and tasks (Arts. 33, 34); adequacy assessment (Art. 36(2)
to (8)); international cooperation (Art. 40); supervisory authorities (Arts. 41 to 51);
remedies, liability and penalties (Arts. 52 to 57); committee, repeal and review (Arts. 58 to 62).
-/

namespace EuLaw.GDPR.LawEnforcement

open EuLaw.Time

/-! ## Scope (Arts. 1, 2, 3(7) and 9) -/

/-- Art. 1(1): the purposes of the Directive, and any other purpose. -/
inductive Purpose where
  /-- Prevention of criminal offences. -/
  | prevention
  /-- Investigation of criminal offences. -/
  | investigation
  /-- Detection of criminal offences. -/
  | detection
  /-- Prosecution of criminal offences. -/
  | prosecution
  /-- Execution of criminal penalties. -/
  | executionOfPenalties
  /-- Safeguarding against and preventing threats to public security. -/
  | publicSecurityThreats
  /-- Any purpose not in Art. 1(1) (Art. 9(1) and (2)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(1): the purpose is one of the criminal law purposes. -/
def Purpose.criminal : Purpose → Bool
  | .other => false
  | _ => true

/-- The facts that decide which data protection regime applies (Arts. 2 and 3(7)). -/
structure ScopeFacts where
  /-- Art. 3(7)(a): a public authority competent for the Art. 1(1) purposes. -/
  publicAuthority : Bool := false
  /-- Art. 3(7)(b): another body entrusted by Member State law with public authority for the
      Art. 1(1) purposes. -/
  entrustedBody : Bool := false
  /-- The purpose of the processing (Art. 2(1)). -/
  purpose : Purpose
  /-- Art. 2(2): processing wholly or partly by automated means. -/
  automated : Bool := true
  /-- Art. 2(2): manual processing of data in or intended for a filing system. -/
  filingSystem : Bool := false
  /-- Art. 2(3)(a): an activity outside the scope of Union law, such as national security. -/
  outsideUnionLaw : Bool := false
  /-- Art. 2(3)(b): processing by a Union institution, body, office or agency. -/
  unionInstitution : Bool := false
  deriving Repr

/-- Art. 3(7): a competent authority. -/
def ScopeFacts.competentAuthority (s : ScopeFacts) : Bool := s.publicAuthority || s.entrustedBody

/-- Arts. 2 and 9: the regime applicable to the processing. -/
inductive Regime where
  /-- This Directive (Art. 2(1)). -/
  | led
  /-- Regulation (EU) 2016/679, for other purposes (Art. 9(1) and (2)). -/
  | gdpr
  /-- Union institutions, excluded by Art. 2(3)(b); Recital 19 names Regulation (EC) No 45/2001,
      since replaced by Regulation (EU) 2018/1725 (our note). -/
  | unionInstitutions
  /-- Outside Union data protection law (Art. 2(2) and 2(3)(a)). -/
  | outside
  deriving DecidableEq, Repr

/-- Arts. 2 and 9(1) and (2): the regime applicable. -/
def regime (s : ScopeFacts) : Regime :=
  if s.outsideUnionLaw || !(s.automated || s.filingSystem) then .outside
  else if s.unionInstitution then .unionInstitutions
  else if s.competentAuthority && s.purpose.criminal then .led
  else .gdpr

/-- Art. 2(3)(b): processing by a Union institution is never under this Directive. -/
theorem unionInstitution_not_led (s : ScopeFacts) (h : s.unionInstitution = true) :
    regime s ≠ .led := by
  unfold regime; rw [h]; split <;> simp

/-- Art. 2(3)(a): an activity outside Union law is never under this Directive. -/
theorem outsideUnionLaw_not_led (s : ScopeFacts) (h : s.outsideUnionLaw = true) :
    regime s = .outside := by
  simp [regime, h]

/-- Arts. 1(1) and 2(1): the Directive applies only to competent authorities acting for a
    criminal law purpose. -/
theorem led_needs_competent_and_purpose (s : ScopeFacts) (h : regime s = .led) :
    s.competentAuthority = true ∧ s.purpose.criminal = true := by
  unfold regime at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · next hc => simpa using hc
      · cases h

/-- Art. 9(1) and (2): a competent authority acting for another purpose falls under the GDPR. -/
theorem other_purpose_gdpr (s : ScopeFacts) (hp : s.purpose = .other)
    (ho : s.outsideUnionLaw = false) (hu : s.unionInstitution = false) (ha : s.automated = true) :
    regime s = .gdpr := by
  simp [regime, hp, ho, hu, ha, Purpose.criminal]

/-! ## Principles (Arts. 4, 5 and 6) -/

/-- Art. 4(1)(a) to (f): the principles, each as assessed on the facts. -/
structure Principles where
  /-- (a) lawfully and fairly. -/
  lawfulFair : Bool
  /-- (b) specified, explicit and legitimate purposes, no incompatible processing. -/
  purposeLimitation : Bool
  /-- (c) adequate, relevant and not excessive. -/
  minimisation : Bool
  /-- (d) accurate and kept up to date. -/
  accuracy : Bool
  /-- (e) identification no longer than necessary. -/
  storageLimitation : Bool
  /-- (f) appropriate security. -/
  security : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1): all principles are met. -/
def Principles.met (p : Principles) : Bool :=
  p.lawfulFair && p.purposeLimitation && p.minimisation && p.accuracy && p.storageLimitation &&
    p.security

/-- Art. 4(2): processing for another Art. 1(1) purpose is permitted if (a) the controller is
    authorised by law to process for it and (b) it is necessary and proportionate to it. An
    other purpose outside Art. 1(1) falls under Art. 9(1). -/
def furtherProcessingPermitted (newPurpose : Purpose) (authorisedByLaw necessaryProportionate : Bool) :
    Bool :=
  newPurpose.criminal && authorisedByLaw && necessaryProportionate

/-- Art. 5: the time limit set by the Member State, for erasure or for a periodic review of the
    need for storage, in days. -/
inductive StorageRule where
  /-- Erase the data a number of days after the reference date. -/
  | eraseAfter (days : Nat)
  /-- Review the need for storage every number of days. -/
  | reviewEvery (days : Nat)
  deriving DecidableEq, Repr

/-- Art. 5: the date by which the controller must erase or review, counted from the collection or
    the last review. -/
def StorageRule.due (r : StorageRule) (reference : Date) : Date :=
  match r with
  | .eraseAfter n => reference.addDays n
  | .reviewEvery n => reference.addDays n

/-- Art. 5: the time limit is observed on `today` if the due date has not passed. -/
def StorageRule.observed (r : StorageRule) (reference today : Date) : Bool :=
  decide (today ≤ r.due reference)

/-- Art. 6(a) to (d): the categories of data subjects to be distinguished. -/
inductive SubjectCategory where
  /-- (a) serious grounds for believing they committed or are about to commit an offence. -/
  | suspect
  /-- (b) convicted of a criminal offence. -/
  | convicted
  /-- (c) victims or potential victims. -/
  | victim
  /-- (d) other parties: witnesses, informants, contacts or associates of (a) and (b). -/
  | otherParty
  deriving DecidableEq, Repr

/-! ## Lawfulness (Arts. 8 and 10) -/

/-- Art. 10(a) to (c): the grounds for processing special categories. -/
inductive Art10Ground where
  /-- (a) authorised by Union or Member State law. -/
  | a_authorisedByLaw
  /-- (b) to protect the vital interests of the data subject or another natural person. -/
  | b_vitalInterests
  /-- (c) data manifestly made public by the data subject. -/
  | c_manifestlyPublic
  deriving DecidableEq, Repr

/-- A processing operation by a controller (Arts. 8 and 10). -/
structure Processing where
  /-- Art. 3(7): the controller is a competent authority. -/
  competentAuthority : Bool := true
  /-- Art. 1(1): the purpose. -/
  purpose : Purpose := .investigation
  /-- Art. 8(1): necessary for the performance of a task of the competent authority. -/
  necessaryForTask : Bool := true
  /-- Art. 8(1): based on Union or Member State law. -/
  basedOnLaw : Bool := true
  /-- Art. 8(2): that law specifies at least the objectives, the data and the purposes. -/
  lawSpecifies : Bool := true
  /-- Whether the data subject consented. Not a ground under Art. 8 (Recital 35). -/
  consent : Bool := false
  /-- Art. 10: data of a special category (including biometric data for unique identification
      and genetic data). -/
  special : Bool := false
  /-- Art. 10 with C-205/21, point 3: the authority verified and can demonstrate that the
      processing is strictly necessary for the specific objectives. -/
  strictNecessityVerified : Bool := false
  /-- Art. 10 with C-205/21, point 3: the objectives cannot be achieved by a less serious
      interference. -/
  noLessIntrusiveMeans : Bool := false
  /-- Art. 10: appropriate safeguards for the rights and freedoms of the data subject. -/
  safeguards : Bool := false
  /-- Art. 10(a) to (c): the grounds met on the facts. -/
  grounds : List Art10Ground := []
  /-- C-205/21, point 1: the law authorising under Art. 10(a) is sufficiently clear and
      precise. -/
  clearPreciseLaw : Bool := true
  deriving Repr

/-- Art. 10 with C-205/21, point 3: strictly necessary. -/
def Processing.strictlyNecessary (p : Processing) : Bool :=
  p.strictNecessityVerified && p.noLessIntrusiveMeans

/-- Art. 10(a) to (c): a ground holds; (a) needs a clear and precise legal basis (C-205/21,
    point 1). -/
def Processing.groundHolds (p : Processing) : Art10Ground → Bool
  | .a_authorisedByLaw => p.grounds.contains .a_authorisedByLaw && p.clearPreciseLaw
  | g => p.grounds.contains g

/-- Art. 10: special categories are allowed only where strictly necessary, with safeguards, and
    on one of the grounds (a) to (c). -/
def special_ok (p : Processing) : Bool :=
  !p.special || (p.strictlyNecessary && p.safeguards &&
    [Art10Ground.a_authorisedByLaw, .b_vitalInterests, .c_manifestlyPublic].any p.groundHolds)

/-- Art. 8(1) and (2): the single ground of lawfulness. -/
def art8Lawful (p : Processing) : Bool :=
  p.competentAuthority && p.purpose.criminal && p.necessaryForTask && p.basedOnLaw && p.lawSpecifies

/-- Arts. 8 and 10: the processing is lawful. -/
def lawful (p : Processing) : Bool := art8Lawful p && special_ok p

/-- Art. 8 (Recital 35): the GDPR grounds of Art. 6(1) with a counterpart in Art. 8 of this
    Directive. Only the task carried out under law, point (e), has one; consent, contract and
    legitimate interests have none, and vital interests appear only in Arts. 10(b) and 38(1)(a). -/
def gdprBasisHasCounterpart : EuLaw.GDPR.LawfulBasis.Basis → Bool
  | .e_publicTask => true
  | _ => false

/-- Art. 8 (Recital 35): consent of the data subject changes nothing to lawfulness. -/
theorem consent_irrelevant (p : Processing) :
    lawful { p with consent := true } = lawful { p with consent := false } := rfl

/-- Art. 8 (Recital 35): consent is never a lawful basis on its own: without a task based on law,
    the processing is unlawful whatever the consent. -/
theorem consent_not_basis (p : Processing) (h : p.necessaryForTask = false ∨ p.basedOnLaw = false) :
    lawful p = false := by
  rcases h with h | h <;> simp [lawful, art8Lawful, h]

/-- Recital 35: the GDPR consent ground has no counterpart in Art. 8. -/
theorem gdpr_consent_no_counterpart :
    gdprBasisHasCounterpart .a_consent = false := rfl

/-- Art. 10: a lawful processing of special categories is strictly necessary, has safeguards and
    rests on a ground of points (a) to (c). -/
theorem special_requires (p : Processing) (hs : p.special = true) (h : lawful p = true) :
    p.strictlyNecessary = true ∧ p.safeguards = true ∧ ∃ g, p.groundHolds g = true := by
  simp only [lawful, special_ok, hs, Bool.and_eq_true, Bool.not_true, Bool.false_or] at h
  obtain ⟨_, ⟨hn, hsg⟩, hg⟩ := h
  refine ⟨hn, hsg, ?_⟩
  obtain ⟨g, _, hg⟩ := List.any_eq_true.mp hg
  exact ⟨g, hg⟩

/-- C-205/21, point 3: systematic collection without verifying strict necessity is unlawful. -/
theorem unverified_special_unlawful (p : Processing) (hs : p.special = true)
    (hv : p.strictNecessityVerified = false) : lawful p = false := by
  simp [lawful, special_ok, Processing.strictlyNecessary, hs, hv]

/-- Art. 10 (non-vacuity of `special_requires`): biometric data processed after a verification of
    strict necessity, with safeguards and under a clear law, is lawful. -/
theorem special_lawful_witness :
    ∃ p : Processing, p.special = true ∧ lawful p = true :=
  ⟨{ special := true, safeguards := true, grounds := [.a_authorisedByLaw],
     strictNecessityVerified := true, noLessIntrusiveMeans := true }, rfl, rfl⟩

/-- Art. 10 (counterexample): strict necessity and safeguards are not enough without a ground of
    points (a) to (c), even with the data subject's consent. -/
theorem necessity_without_ground_unlawful :
    lawful { special := true, safeguards := true, consent := true,
             strictNecessityVerified := true, noLessIntrusiveMeans := true } = false := rfl

/-! ## Automated individual decisions (Art. 11) -/

/-- Art. 11: a decision about the data subject. -/
structure AutomatedDecision where
  /-- Art. 11(1): based solely on automated processing, including profiling. -/
  solelyAutomated : Bool
  /-- Art. 11(1): adverse legal effect or significant effect. -/
  significantEffect : Bool
  /-- Art. 11(1): authorised by law providing appropriate safeguards. -/
  authorisedByLaw : Bool := false
  /-- Art. 11(1): at least the right to obtain human intervention. -/
  humanIntervention : Bool := false
  /-- Art. 11(2): based on special categories of Art. 10. -/
  usesSpecial : Bool := false
  /-- Art. 11(2): suitable measures to safeguard rights, freedoms and legitimate interests. -/
  suitableMeasures : Bool := false
  /-- Art. 11(3): profiling resulting in discrimination on the basis of special categories. -/
  discriminatoryProfiling : Bool := false
  deriving Repr

/-- Art. 11(1) to (3): the decision is permitted. -/
def AutomatedDecision.permitted (d : AutomatedDecision) : Bool :=
  !d.discriminatoryProfiling &&
    (!(d.solelyAutomated && d.significantEffect) ||
      (d.authorisedByLaw && d.humanIntervention && (!d.usesSpecial || d.suitableMeasures)))

/-- Art. 11(1): without human intervention, a solely automated significant decision is
    prohibited. -/
theorem automated_needs_human (d : AutomatedDecision) (hs : d.solelyAutomated = true)
    (he : d.significantEffect = true) (hh : d.humanIntervention = false) : d.permitted = false := by
  simp [AutomatedDecision.permitted, hs, he, hh]

/-- Art. 11(3): discriminatory profiling is always prohibited. -/
theorem discriminatory_prohibited (d : AutomatedDecision) (h : d.discriminatoryProfiling = true) :
    d.permitted = false := by
  simp [AutomatedDecision.permitted, h]

/-! ## Rights of the data subject (Arts. 12 to 18) -/

/-- Arts. 13 to 16: the rights. -/
inductive Right where
  /-- Art. 13(1): general information made available. -/
  | basicInformation
  /-- Art. 13(2): further information in specific cases. -/
  | furtherInformation
  /-- Art. 14: access. -/
  | access
  /-- Art. 16(1): rectification. -/
  | rectification
  /-- Art. 16(2): erasure. -/
  | erasure
  /-- Art. 16(3): restriction of processing. -/
  | restriction
  deriving DecidableEq, Repr

/-- Arts. 13(3), 15(1) and 16(4), points (a) to (e): the grounds for restriction by legislative
    measure. -/
inductive RestrictionGround where
  /-- (a) avoid obstructing official or legal inquiries, investigations or procedures. -/
  | a_inquiries
  /-- (b) avoid prejudicing the prevention, detection, investigation or prosecution of criminal
      offences or the execution of penalties. -/
  | b_criminal
  /-- (c) protect public security. -/
  | c_publicSecurity
  /-- (d) protect national security. -/
  | d_nationalSecurity
  /-- (e) protect the rights and freedoms of others. -/
  | e_othersRights
  deriving DecidableEq, Repr

/-- Arts. 13(3), 15(1) and 16(4): the rights a legislative measure may restrict. The information
    of Art. 13(1) cannot be restricted. -/
def Right.restrictable : Right → Bool
  | .basicInformation => false
  | _ => true

/-- Arts. 12 to 18: a request or an exercise of a right. -/
structure Request where
  /-- The right exercised. -/
  right : Right
  /-- Arts. 13(3), 15(1), 16(4): a legislative measure restricting the right, on a ground. -/
  restriction : Option RestrictionGround := none
  /-- The restriction is necessary and proportionate in a democratic society, for as long as it
      is so. -/
  necessaryAndProportionate : Bool := false
  /-- Art. 12(4): the request is manifestly unfounded or excessive, as the controller
      demonstrates. -/
  manifestlyUnfounded : Bool := false
  /-- Art. 18: the data are in a judicial decision, record or case file in criminal
      proceedings. -/
  inJudicialFile : Bool := false
  /-- Art. 18: the Member State provides for national law to govern such cases. -/
  nationalLawForFiles : Bool := false
  deriving Repr

/-- Arts. 12(4), 13(3), 15, 16(4) and 18: what the controller does with a request. -/
inductive Outcome where
  /-- The right is given effect, free of charge (Art. 12(4)). -/
  | granted
  /-- Art. 12(4)(a) or (b): a reasonable fee or a refusal. -/
  | feeOrRefusal
  /-- Arts. 13(3), 15, 16(4): restricted; the data subject may act through the supervisory
      authority (Art. 17(1)). -/
  | restricted
  /-- Art. 18: exercised in accordance with national law. -/
  | nationalLaw
  deriving DecidableEq, Repr

/-- Arts. 12(4), 13(3), 15, 16(4) and 18: the outcome of a request. -/
def outcome (r : Request) : Outcome :=
  if r.inJudicialFile && r.nationalLawForFiles then .nationalLaw
  else if r.manifestlyUnfounded then .feeOrRefusal
  else if r.restriction.isSome && r.right.restrictable && r.necessaryAndProportionate then
    .restricted
  else .granted

/-- Art. 17(1) and (2): the right may be exercised through the supervisory authority, which then
    informs the data subject that verifications took place (Art. 17(3)). -/
def indirectExercise (r : Request) : Bool := outcome r == .restricted

/-- Art. 12(4): a request is answered free of charge unless manifestly unfounded or excessive. -/
def fee (r : Request) : Bool := outcome r == .feeOrRefusal

/-- Art. 13(1): the general information is never restricted. -/
theorem basicInformation_not_restricted (r : Request) (h : r.right = .basicInformation) :
    outcome r ≠ .restricted := by
  unfold outcome; split <;> (try split) <;> (try split) <;> simp_all [Right.restrictable]

/-- Arts. 13(3), 15(1) and 16(4): without a necessary and proportionate measure there is no
    restriction. -/
theorem restriction_needs_proportionality (r : Request) (h : r.necessaryAndProportionate = false) :
    outcome r ≠ .restricted := by
  unfold outcome; split <;> (try split) <;> (try split) <;> simp_all

/-- Art. 17(1): every restriction opens indirect exercise through the supervisory authority. -/
theorem restricted_indirect (r : Request) (h : outcome r = .restricted) : indirectExercise r = true := by
  simp [indirectExercise, h]

/-- Art. 16(2) and (3): the facts on erasure. -/
structure ErasureFacts where
  /-- Art. 16(2): the processing infringes the provisions adopted under Art. 4, 8 or 10. -/
  infringes : Bool := false
  /-- Art. 16(2): erasure is required by a legal obligation of the controller. -/
  legalObligation : Bool := false
  /-- Art. 16(3)(a): accuracy is contested and cannot be ascertained. -/
  accuracyContested : Bool := false
  /-- Art. 16(3)(b): the data must be maintained for the purposes of evidence. -/
  evidence : Bool := false
  deriving Repr

/-- Art. 16(2) and (3): what happens to the data. -/
inductive DataAction where
  /-- Art. 16(2): erase without undue delay. -/
  | erase
  /-- Art. 16(3): restrict processing instead of erasing. -/
  | restrict
  /-- No erasure ground. -/
  | keep
  deriving DecidableEq, Repr

/-- Art. 16(2) and (3): erasure, or restriction instead. -/
def dataAction (e : ErasureFacts) : DataAction :=
  if e.infringes || e.legalObligation then
    if e.accuracyContested || e.evidence then .restrict else .erase
  else if e.accuracyContested then .restrict
  else .keep

/-- Art. 16(3)(b): data needed as evidence are never erased, only restricted. -/
theorem evidence_not_erased (e : ErasureFacts) (h : e.evidence = true) : dataAction e ≠ .erase := by
  unfold dataAction; split <;> (try split) <;> simp_all

/-! ## Logging (Art. 25) and its deadlines (Art. 63(2) and (3)) -/

/-- Art. 25(1): processing operations in automated systems. -/
inductive Operation where
  /-- Collection. -/
  | collection
  /-- Alteration. -/
  | alteration
  /-- Consultation. -/
  | consultation
  /-- Disclosure, including transfers. -/
  | disclosure
  /-- Combination. -/
  | combination
  /-- Erasure. -/
  | erasure
  /-- Any other operation, for which Art. 25(1) sets no minimum. -/
  | otherOp
  deriving DecidableEq, Repr

/-- Art. 25(1): operations that must at least be logged. -/
def mustLog : Operation → Bool
  | .otherOp => false
  | _ => true

/-- Art. 25(1): a log entry. -/
structure LogEntry where
  /-- The operation logged. -/
  op : Operation
  /-- Justification of the operation. -/
  justification : Bool := false
  /-- Date and time recorded. -/
  timestamp : Bool := false
  /-- Identification of the person who consulted or disclosed, as far as possible. -/
  person : Bool := false
  /-- Identity of the recipients, as far as possible. -/
  recipients : Bool := false
  deriving Repr

/-- Art. 25(1), second sentence: logs of consultation and disclosure establish the justification
    and the date and time (person and recipients only "as far as possible", not required). -/
def LogEntry.complete (l : LogEntry) : Bool :=
  match l.op with
  | .consultation | .disclosure => l.justification && l.timestamp
  | _ => true

/-- Art. 25(2): uses of logs. -/
inductive LogUse where
  /-- Verification of the lawfulness of processing. -/
  | lawfulnessCheck
  /-- Self-monitoring. -/
  | selfMonitoring
  /-- Integrity and security of the data. -/
  | integrity
  /-- Criminal proceedings. -/
  | criminalProceedings
  /-- Any other use. -/
  | otherUse
  deriving DecidableEq, Repr

/-- Art. 25(2): logs are used solely for the four purposes. -/
def LogUse.permitted : LogUse → Bool
  | .otherUse => false
  | _ => true

/-- Art. 63(1): date of transposition and application. -/
def transposition : Date := ⟨2018, 5, 6⟩

/-- Art. 63(2): systems set up before this date may benefit from the extension. -/
def legacyCutoff : Date := ⟨2016, 5, 6⟩

/-- Art. 63(2): extended logging deadline. -/
def loggingExtension : Date := ⟨2023, 5, 6⟩

/-- Art. 63(3): the latest possible logging deadline. -/
def loggingLongstop : Date := ⟨2026, 5, 6⟩

/-- Art. 63(2) and (3): an automated processing system and the Member State's choices. -/
structure System where
  /-- Date on which the system was set up. -/
  setUp : Date
  /-- Art. 63(2): the Member State provides for the extension, conformity involving
      disproportionate effort. -/
  disproportionateEffort : Bool := false
  /-- Art. 63(3): serious difficulties, grounds notified to the Commission, and the specified
      period ending on this date. -/
  specifiedEnd : Option Date := none
  deriving Repr

/-- Helper for Art. 63(3): clamp the specified date between 6 May 2023 and 6 May 2026. -/
def clampSpecified (d : Date) : Date :=
  if d.toDays ≤ loggingLongstop.toDays then
    (if loggingExtension.toDays ≤ d.toDays then d else loggingExtension)
  else loggingLongstop

/-- Art. 63(1) to (3): date by which the system must comply with Art. 25(1). -/
def loggingDeadline (s : System) : Date :=
  if s.setUp.toDays < legacyCutoff.toDays && s.disproportionateEffort then
    match s.specifiedEnd with
    | some d => clampSpecified d
    | none => loggingExtension
  else transposition

/-- Art. 63: the three logging dates are ordered. -/
theorem logging_dates_ordered :
    transposition.toDays < loggingExtension.toDays ∧
      loggingExtension.toDays < loggingLongstop.toDays := by decide

/-- Art. 63(3): no system may comply later than 6 May 2026. -/
theorem loggingDeadline_le_longstop (s : System) :
    (loggingDeadline s).toDays ≤ loggingLongstop.toDays := by
  unfold loggingDeadline
  split
  · split
    · next d _ =>
      unfold clampSpecified
      split
      · next h => split
                  · exact h
                  · decide
      · exact Nat.le_refl _
    · decide
  · decide

/-- Art. 63(1) and (2): no system has to comply before 6 May 2018. -/
theorem transposition_le_loggingDeadline (s : System) :
    transposition.toDays ≤ (loggingDeadline s).toDays := by
  unfold loggingDeadline
  split
  · split
    · next d _ =>
      unfold clampSpecified
      split
      · split
        · next h => exact Nat.le_trans (by decide) h
        · decide
      · decide
    · decide
  · exact Nat.le_refl _

/-- Art. 63(2): a system set up on or after 6 May 2016 has no extension. -/
theorem new_system_no_extension (s : System) (h : legacyCutoff.toDays ≤ s.setUp.toDays) :
    loggingDeadline s = transposition := by
  unfold loggingDeadline
  have : ¬ s.setUp.toDays < legacyCutoff.toDays := Nat.not_lt.mpr h
  simp [this]

/-! ## Personal data breach (Arts. 30 and 31) -/

/-- Arts. 30 and 31: a breach, as in the GDPR model, with the features of this Directive. -/
structure LEDBreach where
  /-- The breach facts shared with Arts. 33 and 34 GDPR (risk, awareness, Art. 31(3) and (4)). -/
  base : EuLaw.GDPR.Breach.Breach
  /-- Art. 30(6): the data were transmitted by or to the controller of another Member State. -/
  otherMemberState : Bool := false
  /-- Art. 31(5): the communication is delayed, restricted or omitted on an Art. 13(3) ground. -/
  art13_3Restriction : Bool := false
  deriving Repr

/-- Art. 30(1): notify the supervisory authority unless the breach is unlikely to result in a
    risk. -/
def LEDBreach.notifyAuthority (b : LEDBreach) : Bool := b.base.risk != .unlikely

/-- Art. 30(1): first minute after the 72 hours (Regulation 1182/71, Art. 3, as for the GDPR). -/
def LEDBreach.deadline (b : LEDBreach) : Nat := EuLaw.GDPR.Breach.hourPeriodEnd 72 b.base.awareAt

/-- Art. 31(1) to (5): the data subjects are informed directly. -/
def LEDBreach.communicateSubjects (b : LEDBreach) : Bool :=
  (EuLaw.GDPR.Breach.obligations b.base).communicateSubjects && !b.art13_3Restriction

/-- Art. 31(3)(c) and (5): a public communication instead. -/
def LEDBreach.publicCommunication (b : LEDBreach) : Bool :=
  (EuLaw.GDPR.Breach.obligations b.base).publicCommunication && !b.art13_3Restriction

/-- Art. 30(6): the information of Art. 30(3) goes to the controller of the other Member
    State. -/
def LEDBreach.informOtherController (b : LEDBreach) : Bool := b.otherMemberState && b.notifyAuthority

/-- Art. 30(1): the deadline is the same as under Art. 33(1) GDPR. -/
theorem deadline_eq_gdpr (b : LEDBreach) : b.deadline = EuLaw.GDPR.Breach.deadline b.base := rfl

/-- Art. 30(1): the notification duty is the same as under Art. 33(1) GDPR. -/
theorem notify_eq_gdpr (b : LEDBreach) :
    b.notifyAuthority = (EuLaw.GDPR.Breach.obligations b.base).notifyAuthority := rfl

/-- Art. 31(5): with a restriction under Art. 13(3) no one is informed directly. -/
theorem restriction_no_communication (b : LEDBreach) (h : b.art13_3Restriction = true) :
    b.communicateSubjects = false := by
  simp [LEDBreach.communicateSubjects, h]

/-! ## Data protection officer (Art. 32) -/

/-- Art. 32(1): a DPO must be designated, unless the controller is a court or independent
    judicial authority acting in its judicial capacity and the Member State exempts it. -/
def dpoRequired (judicialCapacity memberStateExempts : Bool) : Bool :=
  !(judicialCapacity && memberStateExempts)

/-- Art. 32(1): only courts may be exempted. -/
theorem dpo_nonCourt (e : Bool) : dpoRequired false e = true := rfl

/-! ## Transfers (Arts. 35 to 39) -/

/-- Art. 37(1): appropriate safeguards. -/
inductive Safeguard where
  /-- (a) a legally binding instrument. -/
  | a_bindingInstrument
  /-- (b) the controller's assessment of all circumstances. -/
  | b_selfAssessment
  deriving DecidableEq, Repr

/-- Art. 38(1): derogations. -/
inductive Derogation where
  /-- (a) vital interests of the data subject or another person. -/
  | a_vitalInterests
  /-- (b) legitimate interests of the data subject, where the transferring law so provides. -/
  | b_subjectInterests
  /-- (c) immediate and serious threat to public security. -/
  | c_publicSecurity
  /-- (d) individual cases for the Art. 1(1) purposes. -/
  | d_individualCase
  /-- (e) individual case for legal claims relating to the Art. 1(1) purposes. -/
  | e_legalClaims
  deriving DecidableEq, Repr

/-- Arts. 36 to 38: the ground used. -/
inductive TransferGround where
  /-- Art. 36: adequacy decision. -/
  | adequacy
  /-- Art. 37: appropriate safeguards. -/
  | safeguards (s : Safeguard)
  /-- Art. 38: derogation. -/
  | derogation (d : Derogation)
  deriving DecidableEq, Repr

/-- A transfer to a third country or international organisation (Arts. 35 to 39). -/
structure Transfer where
  /-- Art. 35(1)(a): necessary for the Art. 1(1) purposes. -/
  necessary : Bool := true
  /-- Art. 35(1)(b): the recipient is a controller competent for the Art. 1(1) purposes. -/
  recipientCompetent : Bool := true
  /-- Art. 35(1)(c): the data come from another Member State. -/
  fromOtherMemberState : Bool := false
  /-- Art. 35(1)(c): that Member State authorised the transfer. -/
  priorAuthorisation : Bool := false
  /-- Art. 35(2): immediate and serious threat, authorisation not obtainable in good time. -/
  urgentThreat : Bool := false
  /-- Art. 36: adequacy decision for the destination. -/
  adequacy : Bool := false
  /-- Art. 37(1): safeguards in place, if any. -/
  safeguard : Option Safeguard := none
  /-- Art. 38(1): derogation relied on, if any. -/
  derogation : Option Derogation := none
  /-- Art. 38(2): fundamental rights override the public interest. -/
  rightsOverride : Bool := false
  /-- Art. 35(1)(e): onward transfer. -/
  onward : Bool := false
  /-- Art. 35(1)(e): authorised by the original competent authority. -/
  onwardAuthorised : Bool := false
  /-- Art. 39(1): the transferring authority is a public authority of Art. 3(7)(a). -/
  publicAuthority : Bool := true
  /-- Art. 39(1): Union or Member State law provides for direct transfers. -/
  lawProvidesArt39 : Bool := false
  /-- Art. 39(1)(a): strictly necessary for a task of the transferring authority. -/
  strictlyNecessary : Bool := false
  /-- Art. 39(1)(b): no fundamental rights override the public interest. -/
  noOverride : Bool := false
  /-- Art. 39(1)(c): transfer to the competent authority is ineffective or inappropriate. -/
  competentIneffective : Bool := false
  /-- Art. 39(1)(d): the competent third-country authority is informed (or that is
      ineffective). -/
  thirdCountryInformed : Bool := false
  /-- Art. 39(1)(e): the recipient is informed of the specified purposes. -/
  purposeInformed : Bool := false
  deriving Repr

/-- Arts. 36 to 38: the ground, in the order of the Directive: adequacy, then safeguards, then a
    derogation (Art. 38(2) blocks (d) and (e) where rights override). -/
def Transfer.ground (t : Transfer) : Option TransferGround :=
  if t.adequacy then some .adequacy
  else match t.safeguard with
    | some s => some (.safeguards s)
    | none => match t.derogation with
      | some d =>
        if t.rightsOverride && (d == .d_individualCase || d == .e_legalClaims) then none
        else some (.derogation d)
      | none => none

/-- Art. 35(1)(c) and (2): authorisation of the Member State of origin. -/
def Transfer.authorisationOk (t : Transfer) : Bool :=
  !t.fromOtherMemberState || t.priorAuthorisation || t.urgentThreat

/-- Art. 39(1)(a) to (e): conditions for a direct transfer to a non-competent recipient. -/
def Transfer.art39Conditions (t : Transfer) : Bool :=
  t.publicAuthority && t.lawProvidesArt39 && t.strictlyNecessary && t.noOverride &&
    t.competentIneffective && t.thirdCountryInformed && t.purposeInformed

/-- Arts. 35 and 39: the transfer is permitted. -/
def Transfer.permitted (t : Transfer) : Bool :=
  t.necessary && (t.recipientCompetent || t.art39Conditions) && t.authorisationOk &&
    t.ground.isSome && (!t.onward || t.onwardAuthorised)

/-- Arts. 37(2) and 39(3): the supervisory authority is informed (of the category of transfers
    under Art. 37(1)(b), or of the transfer under Art. 39). -/
def Transfer.informAuthority (t : Transfer) : Bool :=
  t.ground == some (.safeguards .b_selfAssessment) || !t.recipientCompetent

/-- Arts. 37(3), 38(3) and 39(4): the transfer must be documented. -/
def Transfer.documented (t : Transfer) : Bool :=
  match t.ground with
  | some (.safeguards .b_selfAssessment) | some (.derogation _) => true
  | _ => !t.recipientCompetent

/-- Art. 35(1)(b) and 39: a non-competent recipient needs every condition of Art. 39. -/
theorem nonCompetent_needs_art39 (t : Transfer) (h : t.recipientCompetent = false)
    (hp : t.permitted = true) : t.art39Conditions = true := by
  simp only [Transfer.permitted, h, Bool.false_or, Bool.and_eq_true] at hp
  exact hp.1.1.1.2

/-- Art. 35(1)(d): no transfer without a ground of Arts. 36 to 38. -/
theorem permitted_has_ground (t : Transfer) (hp : t.permitted = true) : t.ground.isSome = true := by
  simp only [Transfer.permitted, Bool.and_eq_true] at hp
  exact hp.1.2

/-- Art. 36(1): an adequacy decision is a ground. -/
theorem adequacy_ground (t : Transfer) (h : t.adequacy = true) : t.ground = some .adequacy := by
  simp [Transfer.ground, h]

/-- Art. 38(2): derogation (d) fails where fundamental rights override. -/
theorem override_blocks_d (t : Transfer) (ha : t.adequacy = false) (hs : t.safeguard = none)
    (hd : t.derogation = some .d_individualCase) (ho : t.rightsOverride = true) :
    t.ground = none := by
  simp [Transfer.ground, ha, hs, hd, ho]

/-! ## Dates (Arts. 63 and 64) -/

/-- Art. 64: publication in the Official Journal, OJ L 119, 4.5.2016. -/
def publication : Date := ⟨2016, 5, 4⟩

/-- Art. 64: entry into force on the day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some .dayFollowing)

/-- Art. 64: the Directive entered into force on 5 May 2016. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2016, 5, 5⟩ := by decide

/-- Art. 65 of 32016L0680: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art65Addressees : List String := ["Member States"]

end EuLaw.GDPR.LawEnforcement

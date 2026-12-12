import EuLawLean.Time.Calendar

/-!
# Directive 2006/21/EC on the management of waste from extractive industries

Directive 2006/21/EC of the European Parliament and of the Council of 15 March 2006 on the
management of waste from extractive industries and amending Directive 2004/35/EC (OJ L 102,
11.4.2006, p. 15), ELI <http://data.europa.eu/eli/dir/2006/21/oj>.

Version used: consolidated text 02006L0021-20090807 (CELLAR). The only amending act recorded by
CELLAR is Regulation (EC) No 596/2009 of 18 June 2009 (comitology alignment of Arts. 22 and 23),
which is included in that consolidation; no later amending act is recorded.

Checked figures and rules:
* Art. 2(1) and (2): scope (waste resulting directly from prospecting, extraction, treatment and
  storage of mineral resources and the working of quarries), excluding waste not directly
  resulting from those operations, offshore waste and authorised water injection under
  Art. 11(3)(j) of Directive 2000/60/EC.
* Art. 2(3): inert waste, unpolluted soil and peat waste are not subject to Arts. 7, 8, 11(1)
  and (3), 12, 13(6), 14 and 16 unless deposited in a Category A facility; the competent authority
  may reduce or waive requirements for non-hazardous prospecting waste (except oil and evaporites
  other than gypsum and anhydrite), unpolluted soil and peat waste if Art. 4 is met; Member States
  may reduce or waive Arts. 11(3), 12(5) and (6), 13(6), 14 and 16 for non-hazardous non-inert
  waste unless deposited in a Category A facility.
* Art. 2(4): waste within scope is not subject to Directive 1999/31/EC (landfill).
* Art. 3(15): a waste facility needs no minimum period for Category A facilities and facilities
  for waste characterised as hazardous in the plan; more than six months for hazardous waste
  generated unexpectedly; more than one year for non-hazardous non-inert waste; more than three
  years for unpolluted soil, non-hazardous prospecting waste, peat waste and inert waste;
  excavation voids backfilled for rehabilitation and construction are excluded.
* Art. 5: waste management plan; Art. 5(3)(a) first indent: for a Category A facility the plan
  contains a document demonstrating that a major-accident prevention policy, a safety management
  system and an internal emergency plan will be put into effect; second indent: otherwise a
  justification; Art. 5(4): review every five years and amendment on substantial changes,
  amendments notified; Art. 5(6): approval by the competent authority.
* Art. 6(1): Art. 6 applies to Category A facilities other than those within Directive 96/82/EC;
  Art. 6(3): policy before the start of operations, safety management system, internal emergency
  plan, safety manager, external emergency plan by the competent authority with information
  provided in the permit application; Art. 6(6): public information reviewed every three years.
* Art. 7: no operation without a permit (7(1)); contents of the application (7(2)(a) to (e));
  grant conditions (7(3)); reconsideration triggers (7(4)).
* Art. 8: information of the public (8(1)), documents (8(2)), comments before the decision (8(4)),
  results taken into account (8(5)), publication of the decision and reasons (8(6)).
* Art. 9 and Annex III: Category A if a failure could give rise to a major accident, or if the
  facility contains hazardous waste or dangerous substances above a threshold.
* Art. 10(2): Directive 1999/31/EC continues to apply to non-extractive waste used to fill
  excavation voids, as read in Case C-147/15 (operative part read in this run).
* Art. 11(3): notification within 48 hours at the latest; reports at least once a year.
* Art. 12(2) and (3): conditions to start closure and for final closure; Art. 12(4) after-closure
  responsibility of the operator unless the authority takes over.
* Art. 13(6): weak acid dissociable cyanide at the point of discharge of existing facilities at
  most 50 ppm from 1 May 2008, 25 ppm from 1 May 2013, 10 ppm from 1 May 2018; 10 ppm for
  facilities permitted after 1 May 2008.
* Art. 14: guarantee before deposit operations start (14(1)), calculated on third-party cost
  (14(2)(b)), released on approval of closure except after-closure obligations (14(4)).
* Art. 16(1): forwarding of permit information to another Member State for Category A
  facilities.
* Art. 20: inventory of closed and abandoned facilities by 1 May 2012.
* Art. 24: existing facilities comply by 1 May 2012 (Art. 14(1) by 1 May 2014, Art. 13(6) on its
  own timetable), not for facilities closed by 1 May 2008; Art. 24(3) from 1 May 2006; Art. 24(4)
  disapplies Arts. 5, 6(3) to (5), 7, 8, 12(1) and (2) and 14(1) to (3) for facilities that
  stopped accepting waste before 1 May 2006, are completing closure and will be effectively
  closed by 31 December 2010; notification by 1 August 2008.
* Art. 25: transposition before 1 May 2008. The Court declared failures to transpose within the
  prescribed period in Cases C-259/09 (United Kingdom), C-515/09 (Estonia) and C-35/10 (France)
  (operative parts read in this run).
* Art. 26: entry into force on the 20th day following publication: 1 May 2006.

Difference from the task: the text does not support "every Category A facility needs a
major-accident prevention policy" without qualification. Art. 5(3)(a) requires the plan of every
Category A facility to demonstrate one, but Art. 24(4) disapplies Arts. 5 and 6(3) for facilities
closing around the entry into force, and Art. 6(1) excludes facilities within Directive 96/82/EC
from Art. 6, so the Art. 6(3) duty itself only binds the others (`categoryA_needs_mapp`,
`seveso_no_art6`, `legacy_no_policy`). The other figures given with the task match the text. No
module of Directive 2012/18/EU (Seveso III) exists on main, so the Seveso criterion of Art. 6(1)
is a Boolean input. Art. 6(1) refers to Directive 96/82/EC; the effect of its repeal is not
modelled. The thresholds of Annex III are set by Commission act under Art. 22(2)(d), which was not
read: they are Boolean inputs.

Pending proposals were not checked against their text; none is modelled.

Assumptions:
* Waste is described by one class among hazardous (characterised as such in the plan),
  hazardous generated unexpectedly, non-hazardous non-inert, inert, unpolluted soil and peat
  waste, plus flags for prospecting and for oil or evaporites (other than gypsum and anhydrite).
* Art. 3(15): non-hazardous non-inert prospecting waste falls under the more specific
  three-year indent ("non-hazardous prospecting waste"), not the one-year indent.
* Art. 3(15): the periods are compared with the period for which the area is designated (its
  end date is an input); "more than" is strict.
* Art. 5(3)(a) applies to every Category A facility, including those under Directive 96/82/EC,
  which are only excluded from Art. 6.
* Art. 5(4): the five-year period runs from the approval of the plan (Art. 5(6)) or from its last
  full review; an amendment for a substantial change does not restart it.
* Art. 6(6) is not listed in Art. 24(4), so it still applies to the facilities covered there.
* Art. 11(3): the 48 hours run from the moment the event is revealed, counted in whole hours.
* Art. 14: the guarantee must cover the third-party cost estimate of all outstanding permit
  obligations, rehabilitation included (one figure in cents).
* Art. 24(2): "closed by 1 May 2008" includes that day; Art. 24(4): the dates are inputs.
* Art. 2(3), second subparagraph, unlike the first and third, has no "unless deposited in a
  Category A facility" clause. `authorityMayReduce` only tests eligibility; `duties`,
  `provisionApplies` and the Category A theorems assume the competent authority did not use that
  discretion.
* Qualitative findings (risk assessment, compliance, conflicts with waste plans) are inputs.

Not modelled: Arts. 1 and 4 (general duties), Annex II (characterisation), Annex I (content of
the policy and of the information), Art. 11(2) content, Art. 13(1) to (5), Art. 15 (amendment of
Directive 2004/35/EC), Arts. 17 to 19, 21 to 23 and 27.
-/

namespace EuLaw.Environment.MiningWaste

open EuLaw.Time

/-! ## Dates (Arts. 20, 24, 25 and 26) -/

/-- Art. 26: publication in OJ L 102 of 11 April 2006. -/
def published : Date := ⟨2006, 4, 11⟩

/-- Art. 26: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 26: entry into force on 1 May 2006. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2006, 5, 1⟩ := by decide

/-- Art. 25(1): the transposition measures had to be in force before 1 May 2008. -/
def transpositionLimit : Date := ⟨2008, 5, 1⟩

/-- Art. 25(1): measures in force on day `d` are in time only if `d` is before 1 May 2008 (Cases
C-259/09, C-515/09 and C-35/10 declared failures to meet this deadline). -/
def transposedInTime (d : Date) : Bool := decide (d.toDays < transpositionLimit.toDays)

/-- Art. 24(1): reference date for existing facilities, 1 May 2008. -/
def existingReference : Date := ⟨2008, 5, 1⟩

/-- Art. 24(1): general compliance date for existing facilities, 1 May 2012. -/
def existingComplianceGeneral : Date := ⟨2012, 5, 1⟩

/-- Art. 24(1): compliance date for the guarantee of Art. 14(1), 1 May 2014. -/
def existingComplianceGuarantee : Date := ⟨2014, 5, 1⟩

/-- Art. 24(3): extractive waste is managed consistently with Art. 4(1) from 1 May 2006. -/
def art24_3From : Date := ⟨2006, 5, 1⟩

/-- Art. 24(3): that date is the day of entry into force (Art. 26). -/
theorem art24_3From_eq_entryIntoForce : art24_3From = entryIntoForce := by decide

/-- Art. 24(4): the cut-off for having stopped accepting waste (before 1 May 2006). -/
def legacyStopBefore : Date := ⟨2006, 5, 1⟩

/-- Art. 24(4): effective closure by 31 December 2010. -/
def legacyClosedBy : Date := ⟨2010, 12, 31⟩

/-- Art. 24(4), second subparagraph: notification of those cases by 1 August 2008. -/
def legacyNotificationDeadline : Date := ⟨2008, 8, 1⟩

/-- Art. 20: the inventory of closed waste facilities is carried out by 1 May 2012. -/
def inventoryDeadline : Date := ⟨2012, 5, 1⟩

/-! ## Scope (Art. 2) -/

/-- Art. 2(1) and (2): the facts deciding whether waste is extractive waste within scope. -/
structure Origin where
  /-- Art. 2(1): the waste comes from prospecting, extraction, treatment or storage of mineral
  resources or the working of quarries (Art. 3(5): water is not a mineral resource). -/
  extractiveOperation : Bool
  /-- Art. 2(2)(a): it results directly from those operations. -/
  directlyResults : Bool
  /-- Art. 2(2)(b): offshore prospecting, extraction or treatment (Art. 3(7)). -/
  offshore : Bool
  /-- Art. 2(2)(c): injection or re-injection of water authorised under Art. 11(3)(j) of
  Directive 2000/60/EC. -/
  authorisedWaterInjection : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): extractive waste within the scope of the Directive. -/
def inScope (o : Origin) : Bool :=
  o.extractiveOperation && o.directlyResults && !o.offshore && !o.authorisedWaterInjection

/-- Art. 2(4): waste within scope is not subject to Directive 1999/31/EC on landfill. -/
def landfillDirectiveExcluded (o : Origin) : Bool := inScope o

/-- Art. 10(2), as read in Case C-147/15: Directive 1999/31/EC may continue to apply to waste
other than extractive waste used for filling excavation voids, but not where the operation is a
recovery of waste (a matter for the national court). -/
def landfillMayApplyToVoidFilling (extractiveWaste recovery : Bool) : Bool :=
  !extractiveWaste && !recovery

/-- Art. 2(2)(b): offshore waste is never in scope. -/
theorem offshore_out (o : Origin) (h : o.offshore = true) : inScope o = false := by
  simp [inScope, h]

/-- Art. 10(2) and Case C-147/15: backfilling with non-extractive waste that is a recovery is
not brought under the Landfill Directive. -/
theorem recovery_not_landfill (e : Bool) : landfillMayApplyToVoidFilling e true = false := by
  simp [landfillMayApplyToVoidFilling]

/-- Art. 3(2), (3), (4) and (15) and Art. 2(3): the classes of extractive waste used by the
Directive. -/
inductive WasteClass where
  /-- Art. 3(15), first indent: waste characterised as hazardous in the waste management plan. -/
  | hazardousPlanned
  /-- Art. 3(15), second indent: hazardous waste generated unexpectedly. -/
  | hazardousUnexpected
  /-- Art. 3(15), third indent: non-hazardous non-inert waste. -/
  | nonHazardousNonInert
  /-- Art. 3(3): inert waste. -/
  | inert
  /-- Art. 3(4): unpolluted soil. -/
  | unpollutedSoil
  /-- Art. 2(3): waste from the extraction, treatment and storage of peat. -/
  | peat
  deriving DecidableEq, Repr

/-- Art. 3(2): the two hazardous classes. -/
def WasteClass.hazardous : WasteClass → Bool
  | .hazardousPlanned | .hazardousUnexpected => true
  | _ => false

/-- Art. 2(3) and Art. 3(15): a body of extractive waste. -/
structure ExtractiveWaste where
  /-- Art. 3(15): its class. -/
  cls : WasteClass
  /-- Art. 3(21): it is generated from prospecting. -/
  prospecting : Bool
  /-- Art. 2(3), second subparagraph: prospecting for oil or for evaporites other than gypsum
  and anhydrite. -/
  oilOrEvaporite : Bool
  deriving DecidableEq, Repr

/-- Art. 2(3), first subparagraph: inert waste, unpolluted soil and peat waste. -/
def relievedClass : WasteClass → Bool
  | .inert | .unpollutedSoil | .peat => true
  | _ => false

/-- Art. 2(3): the provisions from which some waste is relieved. Art. 12 is split because the
third subparagraph only names Art. 12(5) and (6). -/
inductive Provision where
  /-- Art. 7: permit. -/
  | art7
  /-- Art. 8: public participation. -/
  | art8
  /-- Art. 11(1): competent person. -/
  | art11_1
  /-- Art. 11(3): notification and reporting. -/
  | art11_3
  /-- Art. 12(1) to (4): closure and after-closure. -/
  | art12_1to4
  /-- Art. 12(5): after-closure control. -/
  | art12_5
  /-- Art. 12(6): after-closure notification and reporting. -/
  | art12_6
  /-- Art. 13(6): cyanide. -/
  | art13_6
  /-- Art. 14: financial guarantee. -/
  | art14
  /-- Art. 16: transboundary effects. -/
  | art16
  deriving DecidableEq, Repr

/-- Art. 2(3), third subparagraph: the provisions a Member State may reduce or waive for
non-hazardous non-inert waste. -/
def Provision.memberStateWaivable : Provision → Bool
  | .art11_3 | .art12_5 | .art12_6 | .art13_6 | .art14 | .art16 => true
  | _ => false

/-- Art. 2(3), first and third subparagraphs: whether provision `p` applies to the deposit of
waste `w` in a facility, `catA` saying whether it is a Category A facility and `msWaiver` whether
the Member State used the third subparagraph. -/
def provisionApplies (w : ExtractiveWaste) (catA msWaiver : Bool) (p : Provision) : Bool :=
  if catA then true
  else if relievedClass w.cls then false
  else if !w.cls.hazardous && msWaiver && p.memberStateWaivable then false
  else true

/-- Art. 2(3), second subparagraph: the competent authority may reduce or waive the requirements
for the deposit of non-hazardous prospecting waste (not oil or evaporites other than gypsum and
anhydrite), unpolluted soil and peat waste, if satisfied that Art. 4 is met. -/
def authorityMayReduce (w : ExtractiveWaste) (art4Met : Bool) : Bool :=
  art4Met &&
    ((!w.cls.hazardous && w.prospecting && !w.oilOrEvaporite) ||
      w.cls == .unpollutedSoil || w.cls == .peat)

/-- Art. 2(3), first and third subparagraphs: in a Category A facility every provision applies
(absent a reduction by the competent authority under the second subparagraph). -/
theorem catA_all_apply (w : ExtractiveWaste) (m : Bool) (p : Provision) :
    provisionApplies w true m p = true := by
  simp [provisionApplies]

/-- Art. 2(3): hazardous waste is never relieved. -/
theorem hazardous_all_apply (w : ExtractiveWaste) (c m : Bool) (p : Provision)
    (h : w.cls.hazardous = true) : provisionApplies w c m p = true := by
  cases hw : w.cls <;> rw [hw] at h <;>
    simp_all [provisionApplies, relievedClass, WasteClass.hazardous]

/-- Art. 2(3), third subparagraph: a Member State cannot waive the permit (Art. 7) or public
participation (Art. 8) for non-hazardous non-inert waste. -/
theorem permit_not_waivable (w : ExtractiveWaste) (c m : Bool)
    (h : w.cls = .nonHazardousNonInert) :
    provisionApplies w c m .art7 = true ∧ provisionApplies w c m .art8 = true := by
  simp [provisionApplies, h, relievedClass, Provision.memberStateWaivable]

/-! ## Waste facility (Art. 3(15)) -/

/-- Art. 3(15): the minimum designated period in months for an area to be a waste facility;
`none` when no period applies. -/
def facilityThresholdMonths (catA : Bool) (w : ExtractiveWaste) : Option Nat :=
  if catA then none
  else match w.cls with
    | .hazardousPlanned => none
    | .hazardousUnexpected => some 6
    | .nonHazardousNonInert => if w.prospecting then some 36 else some 12
    | .inert | .unpollutedSoil | .peat => some 36

/-- Art. 3(15): whether a period beginning on `start` and designated to end on `endDate` is long
enough ("more than" the threshold). -/
def periodMet : Option Nat → Date → Date → Bool
  | none, _, _ => true
  | some m, start, endDate => decide ((start.addMonths m).toDays < endDate.toDays)

/-- Art. 3(15): an area designated for the accumulation or deposit of extractive waste from
`start` to `endDate` is a waste facility; excavation voids backfilled for rehabilitation and
construction are excluded. -/
def isWasteFacility (catA : Bool) (w : ExtractiveWaste) (voidBackfill : Bool)
    (start endDate : Date) : Bool :=
  !voidBackfill && periodMet (facilityThresholdMonths catA w) start endDate

/-- Helper for Art. 3(15): a longer designated period never takes an area out of the
definition. -/
theorem periodMet_mono (o : Option Nat) (s : Date) {a b : Date}
    (h : periodMet o s a = true) (hab : a.toDays ≤ b.toDays) : periodMet o s b = true := by
  cases o with
  | none => rfl
  | some m =>
    simp only [periodMet, decide_eq_true_eq] at h ⊢
    omega

/-- Art. 3(15): monotone in the end of the designated period. -/
theorem isWasteFacility_mono (c : Bool) (w : ExtractiveWaste) (v : Bool) (s : Date) {a b : Date}
    (h : isWasteFacility c w v s a = true) (hab : a.toDays ≤ b.toDays) :
    isWasteFacility c w v s b = true := by
  unfold isWasteFacility at *
  cases hv : v
  · simp only [hv, Bool.not_false, Bool.true_and] at h ⊢
    exact periodMet_mono _ s h hab
  · simp [hv] at h

/-- Art. 3(15), first indent: a Category A facility needs no minimum period. -/
theorem catA_facility_any_period (w : ExtractiveWaste) (s u : Date) :
    isWasteFacility true w false s u = true := by
  simp [isWasteFacility, facilityThresholdMonths, periodMet]

/-! ## Category A (Art. 9 and Annex III) -/

/-- Annex III: the three criteria for Category A. The thresholds are inputs. -/
structure AnnexIII where
  /-- Annex III, first indent: on a risk assessment, a failure or incorrect operation could
  give rise to a major accident (Art. 3(16)). -/
  failureMajorAccident : Bool
  /-- Annex III, second indent: hazardous waste above a certain threshold. -/
  hazardousAboveThreshold : Bool
  /-- Annex III, third indent: dangerous substances or preparations above a certain threshold
  (Art. 3(17)). -/
  dangerousAboveThreshold : Bool
  deriving DecidableEq, Repr

/-- Art. 9 and Annex III: classification as Category A if any criterion is met. -/
def isCategoryA (r : AnnexIII) : Bool :=
  r.failureMajorAccident || r.hazardousAboveThreshold || r.dangerousAboveThreshold

/-- Annex III: each criterion alone suffices (first indent). -/
theorem catA_of_accident (r : AnnexIII) (h : r.failureMajorAccident = true) :
    isCategoryA r = true := by simp [isCategoryA, h]

/-- Annex III: each criterion alone suffices (second indent). -/
theorem catA_of_hazardous (r : AnnexIII) (h : r.hazardousAboveThreshold = true) :
    isCategoryA r = true := by simp [isCategoryA, h]

/-- Annex III: each criterion alone suffices (third indent). -/
theorem catA_of_dangerous (r : AnnexIII) (h : r.dangerousAboveThreshold = true) :
    isCategoryA r = true := by simp [isCategoryA, h]

/-- Annex III: a facility meeting no criterion is not Category A. -/
theorem not_catA (r : AnnexIII) (h1 : r.failureMajorAccident = false)
    (h2 : r.hazardousAboveThreshold = false) (h3 : r.dangerousAboveThreshold = false) :
    isCategoryA r = false := by simp [isCategoryA, h1, h2, h3]

/-! ## Facilities and their duties (Arts. 5, 6, 7, 14 and 24(4)) -/

/-- Art. 24(4): facts on a facility closing around the entry into force. -/
structure Legacy where
  /-- Art. 24(4), first indent: the day it stopped accepting waste, if it did. -/
  stoppedAccepting : Option Date
  /-- Art. 24(4), second indent: it is completing closure under applicable law or programmes. -/
  completingClosure : Bool
  /-- Art. 24(4), third indent: the day it is (or will be) effectively closed, if known. -/
  effectiveClosure : Option Date
  deriving DecidableEq, Repr

/-- Art. 24(4): the three cumulative conditions. -/
def art24_4 (l : Legacy) : Bool :=
  match l.stoppedAccepting, l.effectiveClosure with
  | some s, some c =>
    decide (s.toDays < legacyStopBefore.toDays) && l.completingClosure &&
      decide (c.toDays ≤ legacyClosedBy.toDays)
  | _, _ => false

/-- Arts. 6(1), 9 and 24(4): a waste facility. -/
structure Facility where
  /-- Art. 9 and Annex III: classification facts. -/
  annexIII : AnnexIII
  /-- Art. 6(1): the facility falls within Directive 96/82/EC. -/
  seveso : Bool
  /-- Art. 24(4): transitional facts. -/
  legacy : Legacy
  deriving DecidableEq, Repr

/-- Art. 6(1): Art. 6 applies to Category A facilities outside Directive 96/82/EC. -/
def art6Applies (f : Facility) : Bool := isCategoryA f.annexIII && !f.seveso

/-- Arts. 5, 6, 7 and 14: the duties attached to a facility. -/
inductive Duty where
  /-- Art. 5(1): the operator draws up a waste management plan. -/
  | wasteManagementPlan
  /-- Art. 5(3)(a), first indent: the plan demonstrates that a major-accident prevention policy,
  a safety management system and an internal emergency plan will be put into effect. -/
  | mappDocumentInPlan
  /-- Art. 5(3)(a), second indent: justification that Category A is not required. -/
  | justifyNotCategoryA
  /-- Art. 6(3), first subparagraph: major-accident prevention policy before operations start. -/
  | majorAccidentPreventionPolicy
  /-- Art. 6(3), first subparagraph: safety management system (Annex I, Section 1). -/
  | safetyManagementSystem
  /-- Art. 6(3), first subparagraph: internal emergency plan. -/
  | internalEmergencyPlan
  /-- Art. 6(3), second subparagraph: safety manager. -/
  | safetyManager
  /-- Art. 6(3), third subparagraph: external emergency plan, drawn up by the competent
  authority. -/
  | externalEmergencyPlan
  /-- Art. 6(6): information to the public concerned (Annex I, Section 2). -/
  | publicSafetyInformation
  /-- Art. 7(1): permit. -/
  | permit
  /-- Art. 14(1): financial guarantee. -/
  | financialGuarantee
  deriving DecidableEq, Repr

/-- Arts. 5, 6, 7, 14, 2(3) and 24(4): the duties for a facility `f` receiving waste `w`;
`msWaiver` says whether the Member State used Art. 2(3), third subparagraph. -/
def duties (f : Facility) (w : ExtractiveWaste) (msWaiver : Bool) : List Duty :=
  let catA := isCategoryA f.annexIII
  let legacy := art24_4 f.legacy
  (if legacy then [] else
    [.wasteManagementPlan] ++ (if catA then [.mappDocumentInPlan] else [.justifyNotCategoryA])) ++
  (if art6Applies f && !legacy then
    [.majorAccidentPreventionPolicy, .safetyManagementSystem, .internalEmergencyPlan,
      .safetyManager, .externalEmergencyPlan] else []) ++
  (if art6Applies f then [.publicSafetyInformation] else []) ++
  (if !legacy && provisionApplies w catA msWaiver .art7 then [.permit] else []) ++
  (if !legacy && provisionApplies w catA msWaiver .art14 then [.financialGuarantee] else [])

/-- Arts. 5(3)(a) and 6(3): every Category A facility (outside Art. 24(4)) needs a
major-accident prevention policy: its waste management plan must demonstrate one, and, unless the
facility falls within Directive 96/82/EC, the operator must draw it up under Art. 6(3) with a
safety management system, an internal emergency plan and a safety manager. -/
theorem categoryA_needs_mapp (f : Facility) (w : ExtractiveWaste) (m : Bool)
    (hA : isCategoryA f.annexIII = true) (hl : art24_4 f.legacy = false) :
    Duty.mappDocumentInPlan ∈ duties f w m ∧
      (f.seveso = false →
        Duty.majorAccidentPreventionPolicy ∈ duties f w m ∧
        Duty.safetyManager ∈ duties f w m ∧ Duty.internalEmergencyPlan ∈ duties f w m) := by
  refine ⟨?_, fun hs => ?_⟩
  · simp [duties, hA, hl]
  · simp [duties, hA, hl, hs, art6Applies]

/-- Arts. 7(1) and 14(1) with Art. 2(3): every Category A facility (outside Art. 24(4)) needs a
permit and a financial guarantee, whatever waste it holds, absent a reduction by the competent
authority under Art. 2(3), second subparagraph. -/
theorem categoryA_needs_permit (f : Facility) (w : ExtractiveWaste) (m : Bool)
    (hA : isCategoryA f.annexIII = true) (hl : art24_4 f.legacy = false) :
    Duty.permit ∈ duties f w m ∧ Duty.financialGuarantee ∈ duties f w m := by
  simp [duties, hA, hl, provisionApplies]

/-- Art. 6(1): a facility that is not Category A has no Art. 6(3) policy duty. -/
theorem notCatA_no_art6 (f : Facility) (w : ExtractiveWaste) (m : Bool)
    (hA : isCategoryA f.annexIII = false) :
    Duty.majorAccidentPreventionPolicy ∉ duties f w m := by
  simp [duties, hA, art6Applies]
  all_goals (split <;> simp)

/-- Art. 6(1): a Category A facility within Directive 96/82/EC has no Art. 6(3) policy duty
under this Directive (counterexample to reading Art. 6 as covering all Category A facilities). -/
theorem seveso_no_art6 (f : Facility) (w : ExtractiveWaste) (m : Bool) (hs : f.seveso = true) :
    Duty.majorAccidentPreventionPolicy ∉ duties f w m := by
  simp [duties, hs, art6Applies]
  all_goals (split <;> simp)

/-! ## Waste management plan review (Art. 5(4)) and public information (Art. 6(6)) -/

/-- Art. 5(4): the next review is due five years after the approval or the last full review. -/
def nextReview (last : Date) : Date := last.addMonths 60

/-- Art. 5(4): the `n`-th scheduled review (from 0) counted from the approval of the plan. -/
def scheduledReview (approved : Date) (n : Nat) : Date := approved.addMonths (60 * (n + 1))

/-- Art. 5(4): the review is overdue on `asOf` if that day is after the due date and no
review took place since `last`. -/
def reviewOverdue (last asOf : Date) : Bool :=
  decide ((nextReview last).toDays < asOf.toDays)

/-- Art. 5(4): the plan is in order if its review is not overdue and every substantial change
has led to an amendment notified to the competent authority. -/
def planInOrder (last asOf : Date) (substantialChange amendedAndNotified : Bool) : Bool :=
  !reviewOverdue last asOf && (!substantialChange || amendedAndNotified)

/-- Art. 6(6): the public information is reviewed every three years. -/
def nextInformationReview (last : Date) : Date := last.addMonths 36

/-- Helper for Art. 5(4): adding more months never gives an earlier date. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
  have h2 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
  simp only [Date.addMonths, Date.key]
  rcases Nat.lt_or_ge m n with hlt | hge
  · omega
  · have e : m = n := by omega
    subst e
    omega

/-- Art. 5(4): scheduled reviews come in chronological order. -/
theorem scheduledReview_mono {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    scheduledReview d m ≤ scheduledReview d n :=
  addMonths_le_addMonths hd (by omega)

/-- Art. 5(4): no review falls due before the plan is approved. -/
theorem approved_le_review {d : Date} (hd : d.Valid) (n : Nat) : d ≤ scheduledReview d n :=
  Date.toDays_le_addMonths hd _

/-- Art. 6(6) and Art. 5(4): public information is reviewed more often than the plan. -/
theorem information_before_plan {d : Date} (hd : d.Valid) :
    nextInformationReview d ≤ nextReview d :=
  addMonths_le_addMonths hd (by decide)

/-! ## Permit (Arts. 7, 8 and 16) -/

/-- Art. 7(2): the contents of an application, plus the information of Art. 6(3), third
subparagraph. -/
structure Application where
  /-- Art. 7(2)(a): identity of the operator. -/
  operatorIdentity : Bool
  /-- Art. 7(2)(b): proposed location, with any alternatives. -/
  location : Bool
  /-- Art. 7(2)(c): the waste management plan of Art. 5. -/
  wasteManagementPlan : Bool
  /-- Art. 7(2)(d): arrangements for a financial guarantee under Art. 14. -/
  financialGuarantee : Bool
  /-- Art. 7(2)(e): the information under Art. 5 of Directive 85/337/EEC. -/
  eiaInformation : Bool
  /-- Art. 6(3), third subparagraph: information for the external emergency plan. -/
  externalPlanInformation : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2) and Art. 6(3): the application is complete; guarantee arrangements only where
Art. 14 applies (Art. 7(2)(d) "as required under Article 14", see Art. 2(3)), EIA information
only if an assessment is required, external-plan information only where Art. 6 applies. -/
def applicationComplete (a : Application) (art14 eiaRequired art6 : Bool) : Bool :=
  a.operatorIdentity && a.location && a.wasteManagementPlan &&
    (!art14 || a.financialGuarantee) &&
    (!eiaRequired || a.eiaInformation) && (!art6 || a.externalPlanInformation)

/-- Art. 8: the steps of public participation before the decision. -/
structure Participation where
  /-- Art. 8(1): the public is informed early of the matters in points (a) to (g). -/
  publicInformed : Bool
  /-- Art. 8(2): reports, advice and later information made available. -/
  documentsAvailable : Bool
  /-- Art. 8(4): the public concerned could comment before the decision. -/
  commentsBeforeDecision : Bool
  /-- Art. 8(5): the results are duly taken into account. -/
  resultsTakenIntoAccount : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1), (2), (4) and (5): participation before the decision is complete. -/
def participationComplete (p : Participation) : Bool :=
  p.publicInformed && p.documentsAvailable && p.commentsBeforeDecision &&
    p.resultsTakenIntoAccount

/-- Art. 8(6): after the decision, its content (with a copy of the permit) and reasons are made
available. -/
def decisionPublished (content reasons : Bool) : Bool := content && reasons

/-- Art. 16(1): permit information is forwarded to another Member State for a Category A
facility likely to have significant adverse effects there, or at that State's request. -/
def transboundaryForwarding (catA likelyEffects requested : Bool) : Bool :=
  catA && (likelyEffects || requested)

/-- Arts. 7 and 8: the facts of a permit procedure. -/
structure PermitCase where
  /-- Art. 7(2): the application. -/
  application : Application
  /-- Arts. 7(2)(d) and 2(3): Art. 14 applies to the facility. -/
  guaranteeRequired : Bool
  /-- Art. 7(2)(e): an EIA is required under Directive 85/337/EEC. -/
  eiaRequired : Bool
  /-- Art. 8: public participation. -/
  participation : Participation
  /-- Art. 7(3)(a): the operator complies with the Directive. -/
  operatorComplies : Bool
  /-- Art. 7(3)(b): no conflict with the waste management plans under Art. 7 of Directive
  75/442/EEC. -/
  noConflictWithPlans : Bool
  /-- Art. 7(1): the permit clearly indicates the category of the facility. -/
  categoryIndicated : Bool
  deriving DecidableEq, Repr

/-- Arts. 7(1) to (3) and 8: the competent authority may grant the permit. -/
def mayGrant (art6 : Bool) (c : PermitCase) : Bool :=
  applicationComplete c.application c.guaranteeRequired c.eiaRequired art6 &&
    participationComplete c.participation &&
    c.operatorComplies && c.noConflictWithPlans && c.categoryIndicated

/-- Art. 7(1): a facility may operate only with a permit where Art. 7 applies to it. -/
def mayOperate (permitRequired permitGranted : Bool) : Bool := !permitRequired || permitGranted

/-- Art. 7(4): the events that make the authority reconsider the permit conditions. -/
inductive ReconsiderationTrigger where
  /-- Art. 7(4), first indent: substantial changes in operation or waste (Art. 3(29)). -/
  | substantialChange
  /-- Art. 7(4), second indent: monitoring results (Art. 11(3)) or inspections (Art. 17). -/
  | monitoringOrInspection
  /-- Art. 7(4), third indent: substantial changes in best available techniques (Art. 21(3)). -/
  | batChange
  deriving DecidableEq, Repr

/-- Art. 7(4) and Art. 8(3): any trigger requires reconsideration, and an update must be made
known to the public. -/
def mustReconsider (ts : List ReconsiderationTrigger) : Bool := !ts.isEmpty

/-- Arts. 7(2)(d) and 14(1): where Art. 14 applies, a grantable permit comes with guarantee
arrangements. -/
theorem mayGrant_guarantee (a6 : Bool) (c : PermitCase) (hg : c.guaranteeRequired = true)
    (h : mayGrant a6 c = true) : c.application.financialGuarantee = true := by
  simp only [mayGrant, applicationComplete, Bool.and_eq_true] at h
  simpa [hg] using h.1.1.1.1.1.1.2

/-- Art. 8(4): a permit is never grantable unless the public concerned could comment first. -/
theorem mayGrant_comments (a6 : Bool) (c : PermitCase) (h : mayGrant a6 c = true) :
    c.participation.commentsBeforeDecision = true := by
  simp only [mayGrant, participationComplete, Bool.and_eq_true] at h
  exact h.1.1.1.2.1.2

/-- Art. 6(3), third subparagraph: where Art. 6 applies, the application must give the
information for the external emergency plan. -/
theorem mayGrant_externalPlan (c : PermitCase) (h : mayGrant true c = true) :
    c.application.externalPlanInformation = true := by
  simp only [mayGrant, applicationComplete, Bool.and_eq_true] at h
  simpa using h.1.1.1.1.2

/-! ## Operation and closure (Arts. 11, 12 and 14) -/

/-- Art. 11(3), first subparagraph: notification at the latest 48 hours after the event is
revealed (hours as natural numbers). -/
def notifiedInTime (revealedHour notifiedHour : Nat) : Bool :=
  decide (notifiedHour ≤ revealedHour + 48)

/-- Art. 11(3), third subparagraph: monitoring reports at least once a year. -/
def reportingFrequencyOk (intervalMonths : Nat) : Bool := decide (intervalMonths ≤ 12)

/-- Art. 12(2): closure may start only if (a) the permit conditions are met, (b) the authority
authorises it at the operator's request, or (c) the authority issues a reasoned decision. -/
def closureMayStart (permitConditions authorised reasonedDecision : Bool) : Bool :=
  permitConditions || authorised || reasonedDecision

/-- Art. 12(3): the steps before a facility is finally closed. -/
structure ClosureSteps where
  /-- Art. 12(3): final on-site inspection. -/
  finalInspection : Bool
  /-- Art. 12(3): all operator reports assessed. -/
  reportsAssessed : Bool
  /-- Art. 12(3): rehabilitation of the land certified. -/
  rehabilitationCertified : Bool
  /-- Art. 12(3): approval of closure communicated to the operator. -/
  approvalCommunicated : Bool
  deriving DecidableEq, Repr

/-- Art. 12(3): final closure requires all four steps. -/
def finallyClosed (s : ClosureSteps) : Bool :=
  s.finalInspection && s.reportsAssessed && s.rehabilitationCertified && s.approvalCommunicated

/-- Art. 14(1) and (4): the obligations backed by the guarantee. -/
inductive GuaranteeObligation where
  /-- Art. 14(1)(a): obligations under the permit. -/
  | permitObligations
  /-- Art. 14(1)(b): rehabilitation of the land. -/
  | rehabilitation
  /-- Art. 14(4) and Art. 12(4): after-closure obligations. -/
  | afterClosure
  deriving DecidableEq, Repr

/-- Art. 14(4): on approval of closure the operator is released from the guarantee, except for
the after-closure obligations of Art. 12(4). -/
def guaranteed (s : ClosureSteps) : List GuaranteeObligation :=
  if finallyClosed s then [.afterClosure]
  else [.permitObligations, .rehabilitation, .afterClosure]

/-- Art. 12(4): the operator remains responsible after closure unless the authority takes the
tasks over. -/
def operatorAfterClosureResponsible (authorityTakesOver : Bool) : Bool := !authorityTakesOver

/-- Arts. 12(4) and 14(4): after-closure obligations are always backed by the guarantee. -/
theorem afterClosure_always (s : ClosureSteps) :
    GuaranteeObligation.afterClosure ∈ guaranteed s := by
  unfold guaranteed; split <;> simp

/-- Art. 12(3): closure cannot be final without certified rehabilitation. -/
theorem closed_needs_rehabilitation (s : ClosureSteps) (h : finallyClosed s = true) :
    s.rehabilitationCertified = true := by
  simp only [finallyClosed, Bool.and_eq_true] at h
  exact h.1.2

/-- Art. 14(2)(b): the guarantee is sufficient if it covers the cost for independent third
parties of the outstanding obligations (cents). -/
def guaranteeSufficient (amountCents thirdPartyCostCents : Nat) : Bool :=
  decide (thirdPartyCostCents ≤ amountCents)

/-- Art. 14(2): a larger guarantee stays sufficient. -/
theorem guaranteeSufficient_mono {a b c : Nat} (h : guaranteeSufficient a c = true)
    (hab : a ≤ b) :
    guaranteeSufficient b c = true := by
  simp only [guaranteeSufficient, decide_eq_true_eq] at h ⊢
  omega

/-! ## Cyanide (Art. 13(6)) -/

/-- Art. 13(6): 1 May 2008. -/
def cyanide2008 : Date := ⟨2008, 5, 1⟩

/-- Art. 13(6): 1 May 2013. -/
def cyanide2013 : Date := ⟨2013, 5, 1⟩

/-- Art. 13(6): 1 May 2018. -/
def cyanide2018 : Date := ⟨2018, 5, 1⟩

/-- Art. 13(6): maximum weak acid dissociable cyanide at the point of discharge into the pond,
in ppm, on day `d`; `existing` for facilities permitted or operating on 1 May 2008. -/
def cyanideLimitPpm (existing : Bool) (d : Date) : Option Nat :=
  if !existing then some 10
  else if d.toDays < cyanide2008.toDays then none
  else if d.toDays < cyanide2013.toDays then some 50
  else if d.toDays < cyanide2018.toDays then some 25
  else some 10

/-- Art. 13(6): the limits for existing facilities never rise over time. -/
theorem cyanideLimit_antitone {a b : Date} (ha : cyanide2008.toDays ≤ a.toDays)
    (hab : a.toDays ≤ b.toDays) :
    (cyanideLimitPpm true b).getD 0 ≤ (cyanideLimitPpm true a).getD 0 := by
  have o1 : cyanide2008.toDays < cyanide2013.toDays := by decide
  have o2 : cyanide2013.toDays < cyanide2018.toDays := by decide
  simp only [cyanideLimitPpm, Bool.not_true]
  by_cases b1 : b.toDays < cyanide2013.toDays
  · have a1 : a.toDays < cyanide2013.toDays := by omega
    simp [show ¬ b.toDays < cyanide2008.toDays by omega,
      show ¬ a.toDays < cyanide2008.toDays by omega,
      b1, a1]
  · by_cases b2 : b.toDays < cyanide2018.toDays
    · by_cases a1 : a.toDays < cyanide2013.toDays
      · simp [show ¬ b.toDays < cyanide2008.toDays by omega,
          show ¬ a.toDays < cyanide2008.toDays by omega, b1, b2, a1]
      · simp [show ¬ b.toDays < cyanide2008.toDays by omega,
          show ¬ a.toDays < cyanide2008.toDays by omega, b1, b2, a1,
          show a.toDays < cyanide2018.toDays by omega]
    · simp only [show ¬ b.toDays < cyanide2008.toDays by omega, b1, b2, ite_false]
      by_cases a1 : a.toDays < cyanide2013.toDays
      · simp [show ¬ a.toDays < cyanide2008.toDays by omega, a1]
      · by_cases a2 : a.toDays < cyanide2018.toDays
        · simp [show ¬ a.toDays < cyanide2008.toDays by omega, a1, a2]
        · simp [show ¬ a.toDays < cyanide2008.toDays by omega, a1, a2]

/-! ## Transitional provisions (Art. 24) and inventory (Art. 20) -/

/-- Art. 24(1) and (2): the compliance date for a facility permitted or operating on
1 May 2008 (`existing`), none for facilities closed by that date or not existing;
`guarantee` selects the Art. 14(1) date. Art. 13(6) follows `cyanideLimitPpm`. -/
def existingComplianceDate (existing closedBy2008 guarantee : Bool) : Option Date :=
  if existing && !closedBy2008 then
    some (if guarantee then existingComplianceGuarantee else existingComplianceGeneral)
  else none

/-- Art. 24(1): the guarantee date comes two years after the general date. -/
theorem guarantee_after_general :
    existingComplianceGeneral.toDays < existingComplianceGuarantee.toDays := by decide

/-- Art. 24(2): facilities closed by 1 May 2008 have no Art. 24(1) date. -/
theorem closed_no_date (e g : Bool) : existingComplianceDate e true g = none := by
  simp [existingComplianceDate]

/-- Art. 20: a closed (or abandoned) facility goes in the inventory if it causes serious
negative impacts or could become a serious threat in the medium or short term. -/
def inInventory (closedOrAbandoned seriousImpact potentialThreat : Bool) : Bool :=
  closedOrAbandoned && (seriousImpact || potentialThreat)

/-- Art. 24(4): a facility meeting the three conditions has no Art. 6(3) or permit duty, but
Art. 6(6) information still applies to it (counterexample to "every Category A facility has a
policy"). -/
theorem legacy_no_policy (f : Facility) (w : ExtractiveWaste) (m : Bool)
    (hl : art24_4 f.legacy = true) :
    Duty.majorAccidentPreventionPolicy ∉ duties f w m ∧ Duty.permit ∉ duties f w m ∧
      (art6Applies f = true → Duty.publicSafetyInformation ∈ duties f w m) := by
  refine ⟨?_, ?_, fun h6 => ?_⟩
  · simp [duties, hl]
    all_goals (split <;> simp)
  · simp [duties, hl]
    all_goals (split <;> simp)
  · simp [duties, hl, h6]

/-- Art. 27 of 32006L0021: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art27Addressees : List String := ["Member States"]

end EuLaw.Environment.MiningWaste

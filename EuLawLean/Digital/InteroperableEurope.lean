import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Regulation (EU) 2024/903 (Interoperable Europe Act)

Source: Regulation (EU) 2024/903 of the European Parliament and of the Council of 13 March 2024
laying down measures for a high level of public sector interoperability across the Union
(Interoperable Europe Act), OJ L, 2024/903, 22.3.2024, ELI
<http://data.europa.eu/eli/reg/2024/903/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32024R0903>, text retrieved from
CELLAR on 11 December 2026.

## Version used and amendments checked

Version used: the original text `32024R0903`. CELLAR records no amending act and no corrigendum,
so Arts. 1 to 23 and the Annex are in force as adopted. CELLAR links no judgment of the Court of
Justice to the Regulation; none is cited. Pending proposals were not checked against their
text; none is modelled. The European Interoperability Framework (Art. 6), the Board guidelines
(Arts. 3(5), 4(7)) and the implementing acts on sandboxes (Art. 12(10)) were not read; whether
and when they were adopted is not modelled, only the deadlines the Regulation sets for them.

## Relation to other modules

* `Institutions.OfficialJournal.entryIntoForce` gives the date of entry into force (Art. 23(1))
  and `OfficialJournal.officialLanguages` the official languages of Art. 5(1).
* `Institutions.MemberState` and `Institutions.allStates` give the Member State representatives
  of the Board (Art. 15(2)) and the nationality of peer reviewers (Art. 14(2)).
* `Time.Reg1182_71.periodEnd` computes the one-month period of Art. 14(4).

## Checked figures and rules

* Art. 1(2): applies to Union entities and public sector bodies that regulate, provide, manage
  or implement trans-European digital public services. Art. 1(3) to (5): without prejudice
  clauses (public services, security, defence), not modelled.
* Art. 2(2): trans-European digital public services: digital services provided by Union entities
  or public sector bodies to one another or to persons in the Union, requiring interaction across
  Member State borders, among Union entities or between Union entities and public sector bodies,
  through network and information systems (three limbs, `Interaction`).
* Art. 2(15): binding requirement: an obligation, prohibition, condition, criterion or limit of a
  legal, organisational, semantic or technical nature, set by a Union entity or public sector
  body, concerning one or more trans-European digital public services, with an effect on
  cross-border interoperability.
* Art. 3(1): an interoperability assessment before a decision on new or substantially modified
  binding requirements; the public sector body concerned is not required to repeat it where an
  assessment has already been carried out or where the requirements are implemented by
  solutions provided by Union entities; one assessment may cover a set of requirements;
  voluntary assessments in other cases.
* Art. 3(2): points (a) to (c) (effects, using the EIF as a support tool; stakeholders;
  Interoperable Europe solutions); report in a machine-readable format facilitating automated
  translation, with the Annex items, on an official website, shared electronically with the
  Board. Art. 3(4): consultation of the recipients directly affected.
* Art. 3(5): the Board adopts the guidelines of Art. 15(5)(a) by 12 January 2025.
* Art. 4(1): duty to share, on request, a solution supporting a trans-European digital public
  service with any other Union entity or public sector body; exceptions (a) (outside the public
  task, provided its scope is transparent and subject to review), (b) (third-party IP rights),
  (c)(i) (critical infrastructure information, Directive 2008/114/EC) and (c)(ii) (defence or
  public security). Art. 4(2): conditions of reuse; Art. 4(3): publication on the portal
  fulfils the duty and then Art. 4(2) does not apply to the sharing entity; Art. 4(4): adaptation
  unless third-party IP rights restrict it, an adapted public solution is made public in the same
  way; Art. 4(6): priority for solutions without restrictive licensing terms where equivalent.
* Art. 5(1): machine-translated versions in all the official languages (24).
* Art. 6(1) to (3): EIF developed by the Board, adopted by the Commission, published in the
  Official Journal; specialised frameworks after consulting the Board, based on the EIF.
* Art. 7(1): the label "Interoperable Europe solution" follows the Board's recommendation and is
  removed on withdrawal.
* Art. 8(1): eight functions (a) to (h) of the portal, free of charge; Art. 8(3): five
  conditions (a) to (e) for solutions accessible through the portal.
* Art. 9(2): three contents (a) to (c) of a policy implementation support project; Arts. 9(4) and
  10(3): the Board may propose a sandbox.
* Art. 11(1): supervision by the national data protection authorities (public sector bodies) or
  the European Data Protection Supervisor (Union entities). Art. 11(4): authorisation by the
  Commission, after consulting the Board, on a joint request of at least three participants; none
  where the sandbox is established by one or more Union entities.
* Art. 12(2): participation at most two years from establishment, extensible by up to one year.
  Art. 12(3): plan elements (a) to (g). Art. 12(6): ten cumulative conditions (a) to (j) for
  further processing of personal data. Art. 12(10): implementing acts by 12 April 2025.
* Art. 14(2): peer reviewers from Member States other than that of the reviewed body; Art. 14(4):
  report within one month of the finalisation of the review.
* Art. 15(2) and (3): one representative from each Member State and from the Commission (28
  members); three observers (Committee of the Regions, ENISA, the European Cybersecurity
  Competence Centre). Art. 15(4): consensus, otherwise a simple majority of the component
  members. Art. 15(5): 22 tasks (a) to (v).
* Art. 16(2): registration in the Community of stakeholders residing or having their registered
  office in a Member State.
* Art. 17(1): the single point of contact is designated from among the competent authorities;
  Art. 17(5): notification to the Commission and publication.
* Art. 18: an interoperability coordinator in every Union entity that regulates, provides or
  manages trans-European digital public services (not "implements", unlike Art. 1(2)).
* Art. 19: an annual agenda after a public consultation, with five contents (a) to (e).
* Art. 20(4): annual report; Art. 20(5): report on the application by 12 January 2028 and every
  four years thereafter.
* Art. 21(1): three cost items (a) to (c) borne by the Union budget, subject to funding.
* Art. 23: entry into force on the twentieth day after publication (22 March 2024), that is
  11 April 2024; application from 12 July 2024; Art. 3(1) to (4) and Art. 17 from
  12 January 2025. Art. 3(5) is not deferred, and no provision applies later.

## Assumptions

* Art. 3(1), second subparagraph, exempts "the public sector body concerned"; read literally, a
  Union entity does not benefit from it (`unionEntity_not_exempt`).
* Art. 3(1) applies from 12 January 2025 (Art. 23(2)); the duty is keyed on the date of the
  decision. "Before taking a decision" is read in days: an assessment completed on the day of the
  decision counts.
* Art. 3(2) sets no deadline for the publication of the report; none is modelled. The clause on
  intellectual property, trade secrets, public order and security limits the content published,
  not the duty to publish.
* The Annex item "other relevant interoperability solutions" is required only "where
  applicable"; the other eight items always.
* Art. 11(4): "established ... by one or more Union entities, including with the participation of
  public sector bodies" is read as: at least one participant is a Union entity. The three
  participants of a joint request are counted among Union entities and public sector bodies.
* Art. 4(1)(a): the proviso "provided that the scope of the public tasks is transparent and
  subject to review" is read as attaching to the limb on common administrative practice; a
  public task defined by law or binding rules needs no further check.
* Art. 11(1): only the data protection supervisors (national authorities, EDPS) are modelled;
  the "other relevant national, regional or local supervisory authorities" are not.
* Art. 20(7): Art. 20(4) fixes no date for the annual report; `reportsMayBeCombined` assumes
  that it falls in the same year as a report under Art. 20(5).
* Art. 12(2): the two years and the extension of up to one year are maximum durations counted by
  calendar months from establishment (`Date.addMonths`), not Reg 1182/71 periods.
* Art. 15(4): "simple majority of the component members" counts all 28 members, not the votes
  cast; the Commission representative is read as a voting member.
* Art. 23(2): `appliesFrom 3 0` (Art. 3 without a paragraph) gives the deferred date, as most of
  Art. 3 is deferred.
* Qualitative requirements (effects assessed, consultation, maintenance, licences) are Boolean
  inputs.

Not modelled: Art. 1(3) to (5), Art. 10 beyond Art. 10(3), Art. 13 (training), Art. 22
(committee procedure, examination procedure of Art. 5 of Regulation (EU) No 182/2011).
-/

namespace EuLaw.Digital.InteroperableEurope

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions (MemberState allStates)
open EuLaw.Institutions.OfficialJournal (Language officialLanguages)

/-! ## Timeline (Arts. 3(5), 12(10), 20(5), 23) -/

/-- Art. 23(1): publication in the Official Journal, OJ L, 2024/903, 22.3.2024. -/
def publication : Date := ⟨2024, 3, 22⟩

/-- Art. 23(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 23(1): that is 11 April 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 4, 11⟩ := by decide

/-- Art. 23(2), first subparagraph: general date of application. -/
def generalApplication : Date := ⟨2024, 7, 12⟩

/-- Art. 23(2), second subparagraph: date of application of Art. 3(1) to (4) and Art. 17. -/
def deferredApplication : Date := ⟨2025, 1, 12⟩

/-- Art. 23(2): date from which paragraph `para` of Article `art` applies (`para = 0` for the
    article without a paragraph). Art. 3(1) to (4) and all of Art. 17 are deferred. -/
def appliesFrom (art para : Nat) : Date :=
  if art = 17 ∨ (art = 3 ∧ para ≤ 4) then deferredApplication else generalApplication

/-- Art. 23(2): whether paragraph `para` of Article `art` applies on date `d`. -/
def applies (art para : Nat) (d : Date) : Bool := decide (appliesFrom art para ≤ d)

/-- Art. 3(5): the Board adopts the guidelines of Art. 15(5)(a) by 12 January 2025. -/
def assessmentGuidelinesDue : Date := ⟨2025, 1, 12⟩

/-- Art. 12(10): the Commission adopts the implementing acts on sandboxes by 12 April 2025. -/
def sandboxImplementingActsDue : Date := ⟨2025, 4, 12⟩

/-- Art. 20(5): the `n`-th report on the application of the Regulation (`n` from 0): by
    12 January 2028 and every four years thereafter. -/
def applicationReportDue (n : Nat) : Date := (⟨2028, 1, 12⟩ : Date).addMonths (48 * n)

/-- Art. 23: entry into force precedes general application, which precedes the deferred date. -/
theorem timeline_ordered :
    entryIntoForce < generalApplication ∧ generalApplication < deferredApplication := by decide

/-- Art. 23(2): no provision applies before 12 July 2024 or after 12 January 2025. -/
theorem appliesFrom_bounds (art para : Nat) :
    generalApplication ≤ appliesFrom art para ∧ appliesFrom art para ≤ deferredApplication := by
  unfold appliesFrom
  split <;> decide

/-- Art. 23(2): Art. 3(5) is not deferred. -/
theorem art3_5_not_deferred : appliesFrom 3 5 = generalApplication := by decide

/-- Art. 23(2): Art. 17 is deferred in full. -/
theorem art17_deferred (para : Nat) : appliesFrom 17 para = deferredApplication := by
  simp [appliesFrom]

/-- Art. 23(2): once a provision applies, it keeps applying. -/
theorem applies_mono (art para : Nat) {d e : Date} (h : d ≤ e)
    (ha : applies art para d = true) : applies art para e = true := by
  simp only [applies, decide_eq_true_eq] at ha ⊢
  have h1 : (appliesFrom art para).toDays ≤ d.toDays := ha
  have h2 : d.toDays ≤ e.toDays := h
  show (appliesFrom art para).toDays ≤ e.toDays
  omega

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 2(5) and (6): Union entities, public sector bodies of a Member State, and others. -/
inductive Actor where
  /-- Art. 2(5): Union institutions, bodies, offices and agencies. -/
  | unionEntity
  /-- Art. 2(6) (Art. 2(1) of Directive (EU) 2019/1024): a public sector body. -/
  | publicSectorBody (ms : MemberState)
  /-- Anyone else (companies, GovTech actors, citizens). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2): the Regulation addresses Union entities and public sector bodies. -/
def Actor.isCovered : Actor → Bool
  | .unionEntity => true
  | .publicSectorBody _ => true
  | .other => false

/-- Art. 2(2): the interaction a service requires. -/
inductive Interaction where
  /-- Art. 2(2): across Member State borders. -/
  | acrossMemberStateBorders
  /-- Art. 2(2): among Union entities. -/
  | amongUnionEntities
  /-- Art. 2(2): between Union entities and public sector bodies. -/
  | unionEntityAndPublicSectorBody
  /-- None of the three: a purely domestic service. -/
  | domesticOnly
  deriving DecidableEq, Repr

/-- Art. 2(2): the facts of a service. -/
structure Service where
  /-- Art. 2(2): the provider. -/
  provider : Actor
  /-- Art. 2(2): a digital service. -/
  digital : Bool
  /-- Art. 2(2): provided to Union entities or public sector bodies, or to natural or legal
      persons in the Union. -/
  recipientsInUnion : Bool
  /-- Art. 2(2): the interaction it requires. -/
  interaction : Interaction
  /-- Art. 2(2) and (3): the interaction takes place by means of network and information
      systems (Art. 6(1) of Directive (EU) 2022/2555). -/
  viaNetworkAndInformationSystems : Bool
  deriving Repr

/-- Art. 2(2): a trans-European digital public service. -/
def Service.isTransEuropean (s : Service) : Bool :=
  s.provider.isCovered && s.digital && s.recipientsInUnion &&
    s.interaction != .domesticOnly && s.viaNetworkAndInformationSystems

/-- Art. 1(2): an actor that regulates, provides, manages or implements service `s` is subject
    to the Regulation. -/
def inScope (a : Actor) (s : Service) : Bool := a.isCovered && s.isTransEuropean

/-- Art. 2(15): the nature of a binding requirement. -/
inductive Nature where
  | legal | organisational | semantic | technical
  deriving DecidableEq, Repr

/-- Art. 2(15): the forms a binding requirement takes. -/
inductive RequirementForm where
  | obligation | prohibition | condition | criterion | limit
  deriving DecidableEq, Repr

/-- Art. 2(15): a requirement set by an actor. -/
structure Requirement where
  /-- Art. 2(15): obligation, prohibition, condition, criterion or limit. -/
  form : RequirementForm
  /-- Art. 2(15): legal, organisational, semantic or technical. -/
  nature : Nature
  /-- Art. 2(15): who sets it. -/
  setBy : Actor
  /-- Art. 2(15): the services it concerns. -/
  services : List Service
  /-- Art. 2(15): it has an effect on cross-border interoperability. -/
  affectsCrossBorderInteroperability : Bool
  deriving Repr

/-- Art. 2(15): a binding requirement. -/
def Requirement.isBinding (r : Requirement) : Bool :=
  r.setBy.isCovered && r.services.any (·.isTransEuropean) && r.affectsCrossBorderInteroperability

/-- Art. 18: the roles of Art. 1(2). -/
inductive Role where
  | regulates | provides | manages | implements
  deriving DecidableEq, Repr

/-- Art. 18: the roles that trigger the designation of a coordinator ("regulates, provides or
    manages"; not "implements"). -/
def Role.art18 : Role → Bool
  | .implements => false
  | _ => true

/-- Art. 18: a Union entity in such a role must designate an interoperability coordinator. -/
def coordinatorRequired (a : Actor) (s : Service) (r : Role) : Bool :=
  a == .unionEntity && s.isTransEuropean && r.art18

/-! ## Interoperability assessment (Art. 3 and the Annex) -/

/-- Art. 3(1): what the decision does to the requirements. -/
inductive Change where
  | new | substantiallyModified | minorModification | unchanged
  deriving DecidableEq, Repr

/-- Art. 3(1): only new or substantially modified requirements trigger the duty. -/
def Change.triggers : Change → Bool
  | .new | .substantiallyModified => true
  | _ => false

/-- Art. 3(1): a decision on requirements. -/
structure Decision where
  /-- Art. 3(1): the Union entity or public sector body deciding. -/
  author : Actor
  /-- Art. 3(1): the requirements (a set may be assessed together). -/
  requirements : List Requirement
  /-- Art. 3(1): new, substantially modified, or neither. -/
  change : Change
  /-- Art. 3(1) and 23(2): the date of the decision. -/
  date : Date
  /-- Art. 3(1), second subparagraph: an assessment has already been carried out. -/
  alreadyAssessed : Bool
  /-- Art. 3(1), second subparagraph: implemented by solutions provided by Union entities. -/
  implementedByUnionEntitySolutions : Bool
  deriving Repr

/-- Art. 3(1), second subparagraph: the exemption of "the public sector body concerned". -/
def exempt (d : Decision) : Bool :=
  match d.author with
  | .publicSectorBody _ => d.alreadyAssessed || d.implementedByUnionEntitySolutions
  | _ => false

/-- Art. 3(1): an interoperability assessment is required before the decision. -/
def assessmentRequired (d : Decision) : Bool :=
  d.author.isCovered && d.change.triggers && d.requirements.any (·.isBinding) && !exempt d &&
    applies 3 1 d.date

/-- Art. 3(1), third subparagraph: a voluntary assessment is open to every Union entity and
    public sector body. -/
def assessmentPermitted (a : Actor) : Bool := a.isCovered

/-- Art. 3(2), first subparagraph, and Art. 3(4): what the assessment did. -/
structure Assessment where
  /-- Art. 3(2)(a): effects on cross-border interoperability, using the EIF. -/
  effectsAssessed : Bool
  /-- Art. 3(2)(b): stakeholders identified. -/
  stakeholdersIdentified : Bool
  /-- Art. 3(2)(c): supporting Interoperable Europe solutions identified. -/
  solutionsIdentified : Bool
  /-- Art. 3(4): recipients directly affected, or their representatives, consulted. -/
  recipientsConsulted : Bool
  /-- Art. 3(1): the day the assessment was completed. -/
  completedOn : Date
  deriving Repr

/-- Annex: the items of the common checklist. -/
inductive ChecklistItem where
  /-- Annex, point 1: the reporting Union entity or public sector body. -/
  | reportingBody
  /-- Annex, point 1: the initiative, project or action concerned. -/
  | initiative
  /-- Annex, point 2: the trans-European digital public services concerned. -/
  | servicesConcerned
  /-- Annex, point 2: the binding requirements assessed. -/
  | requirementsAssessed
  /-- Annex, point 2: the public and private stakeholders affected. -/
  | stakeholdersAffected
  /-- Annex, point 2: the identified effects on cross-border interoperability. -/
  | effectsIdentified
  /-- Annex, point 3: the Interoperable Europe solutions identified for use. -/
  | interoperableEuropeSolutions
  /-- Annex, point 3: other relevant solutions, "where applicable". -/
  | otherSolutions
  /-- Annex, point 3: remaining barriers to cross-border interoperability. -/
  | remainingBarriers
  deriving DecidableEq, Repr

/-- Annex: the point (1 general information, 2 requirements, 3 results) of an item. -/
def ChecklistItem.point : ChecklistItem → Nat
  | .reportingBody | .initiative => 1
  | .servicesConcerned | .requirementsAssessed | .stakeholdersAffected | .effectsIdentified => 2
  | .interoperableEuropeSolutions | .otherSolutions | .remainingBarriers => 3

/-- Annex: the full checklist. -/
def annexChecklist : List ChecklistItem :=
  [.reportingBody, .initiative, .servicesConcerned, .requirementsAssessed, .stakeholdersAffected,
   .effectsIdentified, .interoperableEuropeSolutions, .otherSolutions, .remainingBarriers]

/-- Annex: nine items, two under point 1, four under point 2, three under point 3. -/
theorem annexChecklist_counts : annexChecklist.length = 9 ∧
    (annexChecklist.filter (·.point == 1)).length = 2 ∧
    (annexChecklist.filter (·.point == 2)).length = 4 ∧
    (annexChecklist.filter (·.point == 3)).length = 3 := by decide

/-- Annex: the items a report must contain; "other relevant solutions" only where applicable. -/
def requiredItems (otherApplicable : Bool) : List ChecklistItem :=
  annexChecklist.filter (fun i => i != .otherSolutions || otherApplicable)

/-- Art. 3(2), second subparagraph: the report on the outcome. -/
structure Report where
  /-- Annex: the items included. -/
  items : List ChecklistItem
  /-- Annex: other relevant solutions are applicable. -/
  otherSolutionsApplicable : Bool
  /-- Art. 3(2): machine-readable format (Art. 2(8)). -/
  machineReadable : Bool
  /-- Art. 3(2): a format facilitating automated translation. -/
  facilitatesAutomatedTranslation : Bool
  /-- Art. 3(2): published on an official website. -/
  onOfficialWebsite : Bool
  /-- Art. 3(2): shared electronically with the Board. -/
  sharedWithBoard : Bool
  deriving Repr

/-- Art. 3(2) and the Annex: the report contains every required item. -/
def Report.complete (r : Report) : Bool :=
  (requiredItems r.otherSolutionsApplicable).all (r.items.contains ·)

/-- Art. 3(2), second subparagraph: the report meets the form, publication and sharing rules. -/
def Report.compliant (r : Report) : Bool :=
  r.complete && r.machineReadable && r.facilitatesAutomatedTranslation && r.onOfficialWebsite &&
    r.sharedWithBoard

/-- Arts. 3(1), 3(2) and 3(4): an assessment and its report satisfy Art. 3 for decision `d`. -/
def assessmentCompliant (d : Decision) (a : Assessment) (r : Report) : Bool :=
  a.effectsAssessed && a.stakeholdersIdentified && a.solutionsIdentified &&
    a.recipientsConsulted && decide (a.completedOn ≤ d.date) && r.compliant

/-- Art. 3: the decision is procedurally in order: no assessment was required, or a compliant
    one was carried out. -/
def art3Satisfied (d : Decision) (done : Option (Assessment × Report)) : Bool :=
  !assessmentRequired d ||
    match done with
    | some (a, r) => assessmentCompliant d a r
    | none => false

/-- Art. 3(1): non-vacuity witness: a decision of a public sector body adopting a new binding
    requirement after 12 January 2025 requires an assessment. -/
theorem assessmentRequired_witness : ∃ d : Decision, assessmentRequired d = true :=
  ⟨⟨.publicSectorBody .germany, [⟨.obligation, .technical, .publicSectorBody .germany,
    [⟨.publicSectorBody .germany, true, true, .acrossMemberStateBorders, true⟩], true⟩],
    .new, ⟨2026, 3, 2⟩, false, false⟩, by decide⟩

/-- Art. 3(1): a Union entity is never exempt under the second subparagraph. -/
theorem unionEntity_not_exempt (d : Decision) (h : d.author = .unionEntity) :
    exempt d = false := by
  simp [exempt, h]

/-- Art. 3(1) with Art. 23(2): no assessment is required for a decision before
    12 January 2025. -/
theorem not_required_before_application (d : Decision) (h : d.date < deferredApplication) :
    assessmentRequired d = false := by
  have h1 : d.date.toDays < deferredApplication.toDays := h
  have h2 : ¬ (appliesFrom 3 1 ≤ d.date) := by
    show ¬ (appliesFrom 3 1).toDays ≤ d.date.toDays
    have : appliesFrom 3 1 = deferredApplication := by decide
    rw [this]; omega
  simp [assessmentRequired, applies, h2]

/-- Art. 3(1): only Union entities and public sector bodies are bound. -/
theorem required_author_covered (d : Decision) (h : assessmentRequired d = true) :
    d.author.isCovered = true := by
  simp only [assessmentRequired, Bool.and_eq_true] at h
  exact h.1.1.1.1

/-- Art. 3(1): a decision that neither adopts nor substantially modifies requirements needs no
    assessment. -/
theorem minor_not_required (d : Decision) (h : d.change.triggers = false) :
    assessmentRequired d = false := by
  simp [assessmentRequired, h]

/-- Art. 3(1): where an assessment is required, the decision is in order only with one. -/
theorem required_needs_assessment (d : Decision) (h : assessmentRequired d = true) :
    art3Satisfied d none = false := by
  simp [art3Satisfied, h]

/-- Art. 3(2) and the Annex: the complete checklist always makes a report complete. -/
theorem full_checklist_complete (r : Report) (h : r.items = annexChecklist) :
    r.complete = true := by
  cases hb : r.otherSolutionsApplicable <;> simp [Report.complete, h, hb] <;> intro x hx <;>
    simp only [requiredItems, List.mem_filter] at hx <;> exact hx.1

/-! ## Sharing and reuse of interoperability solutions (Art. 4) -/

/-- Art. 4(1), second subparagraph: the exceptions to the duty to share. -/
inductive ShareException where
  /-- Art. 4(1)(a): processes outside the public task. -/
  | outsidePublicTask
  /-- Art. 4(1)(b): third-party intellectual property rights restricting sharing. -/
  | thirdPartyIPR
  /-- Art. 4(1)(c)(i): sensitive critical infrastructure protection related information. -/
  | criticalInfrastructureInformation
  /-- Art. 4(1)(c)(ii): defence interests or public security. -/
  | defenceOrPublicSecurity
  deriving DecidableEq, Repr

/-- Art. 4: the facts of an interoperability solution (Art. 2(4)). -/
structure Solution where
  /-- Art. 4(1): the entity holding the solution. -/
  owner : Actor
  /-- Art. 4(1): it supports a trans-European digital public service. -/
  supportsTransEuropeanService : Bool
  /-- Art. 4(1)(a): it supports processes within the public task of the owner. -/
  withinPublicTask : Bool
  /-- Art. 4(1)(a): the public task is defined by law or other binding rules (rather than by
      common administrative practice). -/
  publicTaskDefinedByLaw : Bool
  /-- Art. 4(1)(a): the scope of the public task is transparent and subject to review. -/
  publicTaskScopeTransparent : Bool
  /-- Art. 4(1)(b): third-party IP rights restrict sharing for reuse. -/
  thirdPartyIPRRestrictsSharing : Bool
  /-- Art. 4(4): third-party IP rights restrict adaptation. -/
  thirdPartyIPRRestrictsAdaptation : Bool
  /-- Art. 4(1)(c)(i): access excluded or restricted on critical infrastructure grounds. -/
  restrictedCriticalInfrastructure : Bool
  /-- Art. 4(1)(c)(ii): access excluded or restricted on defence or public security grounds. -/
  restrictedDefenceOrSecurity : Bool
  /-- Art. 4(3): published on the Interoperable Europe portal or a connected portal. -/
  publishedOnPortal : Bool
  deriving Repr

/-- Art. 4(1), second subparagraph: the exceptions that apply to a solution. Where the public
    task rests on common administrative practice, exception (a) requires its scope to be
    transparent and subject to review. -/
def exceptions (s : Solution) : List ShareException :=
  (if !s.withinPublicTask && (s.publicTaskDefinedByLaw || s.publicTaskScopeTransparent) then
    [.outsidePublicTask] else []) ++
  (if s.thirdPartyIPRRestrictsSharing then [.thirdPartyIPR] else []) ++
  (if s.restrictedCriticalInfrastructure then [.criticalInfrastructureInformation] else []) ++
  (if s.restrictedDefenceOrSecurity then [.defenceOrPublicSecurity] else [])

/-- Art. 4(1): the owner must make the solution available to the requesting Union entity or
    public sector body. -/
def mustShare (s : Solution) (requester : Actor) : Bool :=
  s.owner.isCovered && requester.isCovered && s.supportsTransEuropeanService &&
    (exceptions s).isEmpty

/-- Art. 4(1) and (3): the duty is fulfilled by sharing on request or by publication on the
    portal. -/
def shareDutyFulfilled (s : Solution) (madeAvailableOnRequest : Bool) : Bool :=
  s.publishedOnPortal || madeAvailableOnRequest

/-- Arts. 4(2) and 4(3): the sharing entity must specify the conditions of reuse, unless it
    published the solution on the portal. -/
def mustSpecifyConditions (s : Solution) : Bool := !s.publishedOnPortal

/-- Art. 4(4): any reusing entity, or a third party, may adapt the solution unless third-party
    IP rights restrict adaptation. -/
def mayAdapt (s : Solution) : Bool := !s.thirdPartyIPRRestrictsAdaptation

/-- Art. 4(4): an adapted solution must be made public in the same way where the original was
    made public under Art. 4(3). -/
def adaptedMustBePublished (s : Solution) : Bool := mayAdapt s && s.publishedOnPortal

/-- Art. 4(6): a candidate solution when deciding on implementation. -/
structure Candidate where
  /-- Art. 4(6): it carries restrictive licensing terms. -/
  restrictiveLicence : Bool
  deriving Repr

/-- Art. 4(6): `a` must be prioritised over `b` where they are equivalent (functionalities,
    total cost, user-centricity, cybersecurity or other objective criteria) and only `b` carries
    restrictive licensing terms. -/
def prioritised (a b : Candidate) (equivalent : Bool) : Bool :=
  equivalent && !a.restrictiveLicence && b.restrictiveLicence

/-- Art. 4(1): any applicable exception removes the duty to share. -/
theorem exception_removes_duty (s : Solution) (r : Actor) (e : ShareException)
    (h : e ∈ exceptions s) : mustShare s r = false := by
  have hne : (exceptions s).isEmpty = false := by
    cases hs : exceptions s with
    | nil => rw [hs] at h; cases h
    | cons _ _ => rfl
  simp [mustShare, hne]

/-- Art. 4(1)(a): a public task resting on opaque administrative practice does not give rise to
    the exception. -/
theorem opaque_task_no_exception (s : Solution) (h1 : s.publicTaskDefinedByLaw = false)
    (h : s.publicTaskScopeTransparent = false) :
    ShareException.outsidePublicTask ∉ exceptions s := by
  simp [exceptions, h, h1]

/-- Art. 4(1): a requester outside Union entities and public sector bodies has no claim. -/
theorem other_requester_no_claim (s : Solution) : mustShare s .other = false := by
  simp [mustShare, Actor.isCovered]

/-- Arts. 4(2) and 4(3): publication on the portal both fulfils the duty and lifts the duty to
    specify conditions. -/
theorem portal_publication (s : Solution) (h : s.publishedOnPortal = true) :
    shareDutyFulfilled s false = true ∧ mustSpecifyConditions s = false := by
  simp [shareDutyFulfilled, mustSpecifyConditions, h]

/-- Art. 4(6): priority is never mutual. -/
theorem prioritised_asymmetric (a b : Candidate) (e : Bool) (h : prioritised a b e = true) :
    prioritised b a e = false := by
  simp only [prioritised, Bool.and_eq_true, Bool.not_eq_true'] at h
  simp [prioritised, h.2]

/-! ## Interoperable Europe enablers (Arts. 5 to 8) -/

/-- Art. 5(1): machine-translated versions exist in every official language. -/
def translationsComplete (available : List Language) : Bool :=
  officialLanguages.all (available.contains ·)

/-- Art. 6(1): the steps of the EIF. -/
inductive EIFStep where
  /-- Art. 6(1): developed by the Board. -/
  | developedByBoard
  /-- Art. 6(1): submitted to the Commission. -/
  | submittedToCommission
  /-- Art. 6(1): adopted by the Commission. -/
  | adoptedByCommission
  /-- Art. 6(1): published in the Official Journal. -/
  | publishedInOJ
  deriving DecidableEq, Repr

/-- Art. 6(1): the order of the steps. -/
def EIFStep.rank : EIFStep → Nat
  | .developedByBoard => 0
  | .submittedToCommission => 1
  | .adoptedByCommission => 2
  | .publishedInOJ => 3

/-- Art. 6(1): a sequence of steps follows the procedure (each step once, in order). -/
def eifProcedureValid (steps : List EIFStep) : Bool :=
  steps.map (·.rank) == List.range steps.length

/-- Art. 6(3): a specialised interoperability framework may be adopted after consulting the
    Board and must be based on the EIF. -/
def specialisedFrameworkValid (boardConsulted basedOnEIF : Bool) : Bool :=
  boardConsulted && basedOnEIF

/-- Art. 7(1): an act of the Board on a solution. -/
inductive BoardAct where
  | recommend | withdraw
  deriving DecidableEq, Repr

/-- Art. 7(1): a solution carries the label "Interoperable Europe solution" exactly when the
    Board's last act on it is a recommendation. -/
def labelled (history : List BoardAct) : Bool :=
  history.foldl (fun _ a => a == .recommend) false

/-- Art. 7(1): the label follows the Board's last act. -/
theorem labelled_append (h : List BoardAct) (a : BoardAct) :
    labelled (h ++ [a]) = (a == .recommend) := by
  simp [labelled, List.foldl_append]

/-- Art. 8(1): the functions of the Interoperable Europe portal, points (a) to (h). -/
inductive PortalFunction where
  | interoperableEuropeSolutions | otherSolutions | ictTechnicalSpecifications
  | sandboxPersonalDataInformation | knowledgeExchange | bestPractices | monitoringData
  | feedback
  deriving DecidableEq, Repr

/-- Art. 8(1): the minimum list of functions. -/
def portalFunctions : List PortalFunction :=
  [.interoperableEuropeSolutions, .otherSolutions, .ictTechnicalSpecifications,
   .sandboxPersonalDataInformation, .knowledgeExchange, .bestPractices, .monitoringData,
   .feedback]

/-- Art. 8(1): eight functions, (a) to (h). -/
theorem portalFunctions_length : portalFunctions.length = 8 := rfl

/-- Art. 8(1): a portal offers "at least" the listed functions. -/
def portalCompliant (offered : List PortalFunction) (freeOfCharge : Bool) : Bool :=
  freeOfCharge && portalFunctions.all (offered.contains ·)

/-- Art. 8(3): the facts of a solution accessible through the portal. -/
structure PortalSolution where
  /-- Art. 8(3)(a): third-party rights prevent its distribution and use. -/
  thirdPartyRightsPreventUse : Bool
  /-- Art. 8(3)(b): it contains personal data or confidential information. -/
  containsPersonalOrConfidentialData : Bool
  /-- Art. 8(3)(c): high level of alignment with the Interoperable Europe solutions. -/
  highAlignment : Bool
  /-- Art. 8(3)(d): a licence allowing reuse by other Union entities or public sector bodies. -/
  reuseLicence : Bool
  /-- Art. 8(3)(d): issued as open source. -/
  openSource : Bool
  /-- Art. 8(3)(e): regularly maintained by its owner. -/
  regularlyMaintained : Bool
  deriving Repr

/-- Art. 8(3): the five conditions, (a) to (e). -/
def portalAdmissible (p : PortalSolution) : Bool :=
  !p.thirdPartyRightsPreventUse && !p.containsPersonalOrConfidentialData && p.highAlignment &&
    (p.reuseLicence || p.openSource) && p.regularlyMaintained

/-- Art. 8(3)(b): a solution containing personal data is never accessible through the portal. -/
theorem personal_data_excluded (p : PortalSolution)
    (h : p.containsPersonalOrConfidentialData = true) : portalAdmissible p = false := by
  simp [portalAdmissible, h]

/-! ## Support measures (Arts. 9, 10, 12, 14) -/

/-- Art. 9(2): the contents of a policy implementation support project, points (a) to (c). -/
inductive SupportProjectContent where
  | existingSolutions | missingSolutions | otherSupportMeasures
  deriving DecidableEq, Repr

/-- Art. 9(2): the full list of contents. -/
def supportProjectContents : List SupportProjectContent :=
  [.existingSolutions, .missingSolutions, .otherSupportMeasures]

/-- Art. 9(2): a project sets out all three contents. -/
def supportProjectComplete (c : List SupportProjectContent) : Bool :=
  supportProjectContents.all (c.contains ·)

/-- Arts. 9(4) and 10(3): what the Board may propose a sandbox for. -/
inductive SandboxPurpose where
  /-- Art. 9(4): to reinforce a policy implementation support project. -/
  | supportProject
  /-- Art. 10(3): to support the development of innovation measures. -/
  | innovationMeasure
  deriving DecidableEq, Repr

/-! ## Interoperability regulatory sandboxes (Arts. 11 and 12) -/

/-- Art. 11(1): the authority supervising the processing of personal data in a sandbox. -/
inductive Supervisor where
  /-- Art. 11(1): national data protection authority (public sector bodies). -/
  | nationalDPA (ms : MemberState)
  /-- Art. 11(1): the European Data Protection Supervisor (Union entities). -/
  | edps
  deriving DecidableEq, Repr

/-- Art. 11: a proposed sandbox. -/
structure Sandbox where
  /-- Art. 11(1): the participating actors. -/
  participants : List Actor
  /-- Art. 11(1): the sandbox entails the processing of personal data. -/
  processesPersonalData : Bool
  /-- Art. 12(2): the date of establishment. -/
  established : Date
  deriving Repr

/-- Art. 11(1): the data protection supervisors of a sandbox. -/
def supervisors (s : Sandbox) : List Supervisor :=
  if s.processesPersonalData then
    (s.participants.filterMap fun
      | .unionEntity => some Supervisor.edps
      | .publicSectorBody ms => some (Supervisor.nationalDPA ms)
      | .other => none).eraseDups
  else []

/-- Art. 11(4), last sentence: no authorisation where a Union entity establishes the sandbox. -/
def authorisationRequired (s : Sandbox) : Bool :=
  !s.participants.contains .unionEntity

/-- Art. 11(4), first sentence: the request must be joint, from at least three participants
    among Union entities and public sector bodies. -/
def validJointRequest (s : Sandbox) : Bool :=
  (s.participants.filter (·.isCovered)).length ≥ 3

/-- Art. 11(4): the sandbox may be established, either without authorisation or with the
    Commission's authorisation, after consulting the Board, on a valid joint request. -/
def mayBeEstablished (s : Sandbox) (boardConsulted commissionAuthorised : Bool) : Bool :=
  !authorisationRequired s || (validJointRequest s && boardConsulted && commissionAuthorised)

/-- Art. 12(2): the latest end of participation: two years from establishment, or three with
    the extension of up to one year. -/
def maxParticipationEnd (s : Sandbox) (extended : Bool) : Date :=
  s.established.addMonths (if extended then 36 else 24)

/-- Art. 12(2): participation ending on `ends` respects the time limit. -/
def participationWithinLimit (s : Sandbox) (extended : Bool) (ends : Date) : Bool :=
  decide (ends ≤ maxParticipationEnd s extended)

/-- Art. 12(3): the elements of the sandbox plan, points (a) to (g). -/
inductive PlanElement where
  | participantsAndSolution | regulatoryIssues | collaborationArrangements | riskManagement
  | milestones | evaluationAndReporting | personalDataProcessing
  deriving DecidableEq, Repr

/-- Art. 12(3): the elements required; (g) only where personal data are processed. -/
def requiredPlanElements (personalData : Bool) : List PlanElement :=
  [.participantsAndSolution, .regulatoryIssues, .collaborationArrangements, .riskManagement,
   .milestones, .evaluationAndReporting] ++ (if personalData then [.personalDataProcessing] else [])

/-- Art. 12(3): the plan contains "at least" the required elements. -/
def planComplete (s : Sandbox) (plan : List PlanElement) : Bool :=
  (requiredPlanElements s.processesPersonalData).all (plan.contains ·)

/-- Art. 12(6): the ten conditions for further processing of personal data, (a) to (j). -/
inductive FurtherProcessingCondition where
  /-- Art. 12(6)(a): public interest in efficient, high-quality public administration. -/
  | publicInterest
  /-- Art. 12(6)(b): necessity; anonymised, synthetic or non-personal data would not do. -/
  | necessity
  /-- Art. 12(6)(c): monitoring of high risks and a response mechanism. -/
  | riskMonitoring
  /-- Art. 12(6)(d): functionally separate, isolated and protected environment. -/
  | isolatedEnvironment
  /-- Art. 12(6)(e): no transmission to non-participants save under the GDPR or EUDPR. -/
  | noTransmission
  /-- Art. 12(6)(f): data subjects' rights unaffected. -/
  | rightsUnaffected
  /-- Art. 12(6)(g): technical and organisational measures, erasure at the end. -/
  | protectionAndErasure
  /-- Art. 12(6)(h): logs kept for the duration of participation. -/
  | logs
  /-- Art. 12(6)(i): description of training, testing and validation sent to the Board. -/
  | documentation
  /-- Art. 12(6)(j): short summary on the portal. -/
  | summaryOnPortal
  deriving DecidableEq, Repr

/-- Art. 12(6): all the conditions. -/
def furtherProcessingConditions : List FurtherProcessingCondition :=
  [.publicInterest, .necessity, .riskMonitoring, .isolatedEnvironment, .noTransmission,
   .rightsUnaffected, .protectionAndErasure, .logs, .documentation, .summaryOnPortal]

/-- Art. 12(6): ten conditions. -/
theorem furtherProcessingConditions_length : furtherProcessingConditions.length = 10 := rfl

/-- Art. 12(6): further processing is allowed only if "all of the following conditions" are met. -/
def furtherProcessingAllowed (met : List FurtherProcessingCondition) : Bool :=
  furtherProcessingConditions.all (met.contains ·)

/-- Art. 12(6): one missing condition is enough to bar further processing. -/
theorem missing_condition_bars (met : List FurtherProcessingCondition)
    (c : FurtherProcessingCondition) (h : met.contains c = false) :
    furtherProcessingAllowed met = false := by
  have hc : c ∈ furtherProcessingConditions := by cases c <;> decide
  simp only [furtherProcessingAllowed, List.all_eq_false]
  refine ⟨c, hc, ?_⟩
  intro hm
  rw [h] at hm
  cases hm

/-- Art. 11(4): a sandbox with a Union entity among its participants needs no authorisation. -/
theorem unionEntity_no_authorisation (s : Sandbox) (h : Actor.unionEntity ∈ s.participants) :
    mayBeEstablished s false false = true := by
  simp [mayBeEstablished, authorisationRequired, h]

/-- Art. 11(4): without a Union entity, two participants can never obtain an authorisation. -/
theorem two_participants_insufficient (s : Sandbox) (h1 : s.participants.length = 2)
    (h2 : Actor.unionEntity ∉ s.participants) (b c : Bool) :
    mayBeEstablished s b c = false := by
  have hlen : (s.participants.filter (·.isCovered)).length ≤ 2 := by
    have := List.length_filter_le (fun a : Actor => a.isCovered) s.participants
    omega
  have hj : validJointRequest s = false := by
    simp only [validJointRequest, decide_eq_false_iff_not]
    omega
  simp [mayBeEstablished, authorisationRequired, h2, hj]

/-! ## Peer review (Art. 14) -/

/-- Art. 14(2): peer reviewers come from Member States other than that of the reviewed body. -/
def expertsEligible (bodyState : MemberState) (experts : List MemberState) : Bool :=
  !experts.isEmpty && experts.all (· != bodyState)

/-- Art. 14(4): the day at whose end the peer review report is due: one month from the
    finalisation of the review, under Reg 1182/71. -/
def peerReviewReportDue (hol : List Date) (finalised : Date) : Date :=
  periodEndDate hol finalised (.months 1)

/-! ## Governance (Arts. 15 to 18) -/

/-- Art. 15(2): a member of the Board. -/
inductive BoardMember where
  /-- Art. 15(2): the representative of a Member State. -/
  | memberState (ms : MemberState)
  /-- Art. 15(2) and (4): the representative of the Commission, which chairs the Board. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 15(2): the component members of the Board. -/
def boardMembers : List BoardMember := allStates.map .memberState ++ [.commission]

/-- Art. 15(2): 27 Member States plus the Commission. -/
theorem boardMembers_length : boardMembers.length = 28 := by decide

/-- Art. 15(3): the observers that must be invited. -/
inductive Observer where
  | committeeOfTheRegions | enisa | cybersecurityCompetenceCentre
  deriving DecidableEq, Repr

/-- Art. 15(3): three designated experts. -/
def mandatoryObservers : List Observer :=
  [.committeeOfTheRegions, .enisa, .cybersecurityCompetenceCentre]

/-- Art. 15(4): a vote of the Board. -/
structure BoardVote where
  /-- Members voting in favour. -/
  inFavour : Nat
  /-- Members voting against. -/
  against : Nat
  /-- Members abstaining. -/
  abstaining : Nat
  deriving Repr

/-- Art. 15(4): a vote is consistent with the size of the Board. -/
def BoardVote.valid (v : BoardVote) : Bool :=
  v.inFavour + v.against + v.abstaining ≤ boardMembers.length

/-- Art. 15(4): "simple majority of the component members": more than half of all members. -/
def boardAdopts (v : BoardVote) : Bool := 2 * v.inFavour > boardMembers.length

/-- Art. 15(4): adoption by vote needs 15 of the 28 members. -/
theorem boardAdopts_iff (v : BoardVote) : boardAdopts v = true ↔ 15 ≤ v.inFavour := by
  simp only [boardAdopts, boardMembers_length, decide_eq_true_eq]
  constructor <;> intro h <;> omega

/-- Art. 15(4): adoption is monotone in the votes in favour. -/
theorem boardAdopts_mono (v w : BoardVote) (h : v.inFavour ≤ w.inFavour)
    (hv : boardAdopts v = true) : boardAdopts w = true := by
  rw [boardAdopts_iff] at hv ⊢
  omega

/-- Art. 15(4): a majority of the votes cast is not enough (counterexample: 10 to 5 with 13
    abstentions). -/
theorem majority_of_votes_cast_insufficient :
    boardAdopts ⟨10, 5, 13⟩ = false ∧ (⟨10, 5, 13⟩ : BoardVote).valid = true := by decide

/-- Art. 15(5): the tasks of the Board, points (a) to (v). -/
inductive BoardTask where
  | assessmentGuidelines | analyseAssessments | sharingGuidelines | fosterReuse | developEIF
  | supportFrameworks | assessSpecialisedFrameworks | adoptAgenda | recommendSolutions
  | monitorCoherence | proposeCompatibility | proposePortalPublication | proposeSupportMeasures
  | procurementBestPractices | reviewReports | proposeCapabilityMeasures | standardisation
  | internationalCollaboration | dataInnovationBoard | coordinators | adviseMonitoring
  | inputForReports
  deriving DecidableEq, Repr

/-- Art. 15(5): all the tasks. -/
def boardTasks : List BoardTask :=
  [.assessmentGuidelines, .analyseAssessments, .sharingGuidelines, .fosterReuse, .developEIF,
   .supportFrameworks, .assessSpecialisedFrameworks, .adoptAgenda, .recommendSolutions,
   .monitorCoherence, .proposeCompatibility, .proposePortalPublication, .proposeSupportMeasures,
   .procurementBestPractices, .reviewReports, .proposeCapabilityMeasures, .standardisation,
   .internationalCollaboration, .dataInnovationBoard, .coordinators, .adviseMonitoring,
   .inputForReports]

/-- Art. 15(5): 22 tasks, (a) to (v). -/
theorem boardTasks_length : boardTasks.length = 22 := rfl

/-- Art. 16(2): an applicant for membership of the Interoperable Europe Community. -/
inductive CommunityApplicantKind where
  | publicStakeholder | privateStakeholder | civilSociety | academic
  deriving DecidableEq, Repr

/-- Art. 16(2): every listed kind may register if it resides or has its registered office in a
    Member State. -/
def mayRegister (_kind : CommunityApplicantKind) (inMemberState : Bool) : Bool := inMemberState

/-- Art. 17: a Member State's designations. -/
structure NationalDesignation where
  /-- Art. 17(1): the competent authorities. -/
  competentAuthorities : List String
  /-- Art. 17(1): the single point of contact. -/
  singlePointOfContact : Option String
  /-- Art. 17(5): notified to the Commission. -/
  notified : Bool
  /-- Art. 17(5): made public. -/
  madePublic : Bool
  deriving Repr

/-- Art. 17(1) and (5): the designations are complete; the single point of contact is one of
    the competent authorities. -/
def designationCompliant (n : NationalDesignation) : Bool :=
  match n.singlePointOfContact with
  | some s => n.competentAuthorities.contains s && n.notified && n.madePublic
  | none => false

/-- Art. 17 with Art. 23(2): the designations are due from 12 January 2025. -/
def designationDue (d : Date) : Bool := applies 17 1 d

/-- Art. 17(1): a single point of contact outside the competent authorities is not compliant. -/
theorem spoc_among_authorities (n : NationalDesignation)
    (h : designationCompliant n = true) :
    ∃ s, n.singlePointOfContact = some s ∧ s ∈ n.competentAuthorities := by
  unfold designationCompliant at h
  split at h
  · rename_i s hs
    simp only [Bool.and_eq_true, List.contains_iff_mem] at h
    exact ⟨s, hs, h.1.1⟩
  · cases h

/-! ## Planning and monitoring (Arts. 19 to 21) -/

/-- Art. 19(2): the contents of the Interoperable Europe Agenda, points (a) to (e). -/
inductive AgendaContent where
  | needsAssessment | supportMeasures | followUpActions | synergies | financialOpportunities
  deriving DecidableEq, Repr

/-- Art. 19(2): all the contents. -/
def agendaContents : List AgendaContent :=
  [.needsAssessment, .supportMeasures, .followUpActions, .synergies, .financialOpportunities]

/-- Art. 19(1) and (2): the agenda is adopted each year after a public consultation through the
    portal and contains every item. -/
def agendaCompliant (consulted : Bool) (c : List AgendaContent) : Bool :=
  consulted && agendaContents.all (c.contains ·)

/-- Art. 20(2): the topics monitored by the Commission, points (a) to (e). -/
inductive MonitoringTopic where
  | crossBorderProgress | eifImplementation | takeUp | openSource | skills
  deriving DecidableEq, Repr

/-- Art. 20(2): five topics. -/
def monitoringTopics : List MonitoringTopic :=
  [.crossBorderProgress, .eifImplementation, .takeUp, .openSource, .skills]

/-- Art. 20(4): the annual report on interoperability is due in every year; Art. 20(7): it may
    be combined with the report of Art. 20(5) when they coincide. -/
def reportsMayBeCombined (year : Nat) : Bool :=
  year ≥ 2028 && (year - 2028) % 4 == 0

/-- Art. 21(1): the costs borne by the general budget of the Union, subject to funding. -/
inductive BudgetCost where
  | portal | interoperableEuropeSolutions | supportMeasures
  deriving DecidableEq, Repr

/-- Art. 21(1): the three cost items, (a) to (c). -/
def budgetCosts : List BudgetCost := [.portal, .interoperableEuropeSolutions, .supportMeasures]

/-- Art. 20(5): the reports on the application fall in January of 2028, 2032, 2036 and so on. -/
theorem applicationReport_years :
    (applicationReportDue 0).year = 2028 ∧ (applicationReportDue 1).year = 2032 ∧
    (applicationReportDue 2).year = 2036 := by decide

/-- Arts. 3(5), 12(10) and 23(2): the guidelines deadline coincides with the deferred
    application of Art. 3(1) to (4), and the sandbox acts follow three months later. -/
theorem deadlines_ordered :
    assessmentGuidelinesDue = deferredApplication ∧
    deferredApplication < sandboxImplementingActsDue := by decide

/-! ### Art. 22 of 32024R0903: committee procedure -/

/-- Art. 22(1) of 32024R0903: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art22Committee : String := "a committee"

/-- Art. 22(2) of 32024R0903: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art22ExaminationProcedure : Bool := true

/-- Art. 22(2) of 32024R0903: no provision that a missing opinion bars adoption. -/
def art22NoOpinionBars : Bool := false

end EuLaw.Digital.InteroperableEurope

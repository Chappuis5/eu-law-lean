import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.ServicesDirective

/-!
# Directive (EU) 2018/958: proportionality test before new regulation of professions

Directive (EU) 2018/958 of the European Parliament and of the Council of 28 June 2018 on a
proportionality test before adoption of new regulation of professions, OJ L 173, 9.7.2018,
p. 25, ELI <http://data.europa.eu/eli/dir/2018/958/oj>, CELEX 32018L0958.

Version used: the original text 32018L0958, retrieved from CELLAR on 11 December 2026. CELLAR
records no amending act and no corrigendum, so the original text is the text in force.

Pending proposals were not checked against their text; none is modelled.

## Modelled

* Scope (Art. 2(1)): legislative, regulatory or administrative provisions restricting access
  to a regulated profession, its pursuit or a mode of pursuit, including the use of titles and
  the activities allowed under a title, for professions within Directive 2005/36/EC; whoever
  drafts the provision (C-518/24, operative part point 1); Art. 2(2) for requirements fixed by
  a Union act that leaves no choice.
* Definitions of protected professional title and reserved activities (Art. 3(a) and (b)).
* The ex ante assessment (Art. 4(1) to (5)) and monitoring after adoption (Art. 4(6), as
  interpreted in C-518/24, operative part point 2).
* Non-discrimination on grounds of nationality or residence (Art. 5).
* Justification by public interest objectives (Art. 6(1) and (2)), with purely economic and
  purely administrative grounds excluded (Art. 6(3)); the grounds are linked to the overriding
  reasons of the Services Directive (`ServicesDirective.Reason`).
* Proportionality (Art. 7): suitability and necessity (7(1)); the six considerations of the
  first subparagraph of Art. 7(2) and the six elements of its second subparagraph; the duty to
  look for less restrictive means than reserved activities when consumer protection alone is
  invoked (7(2)(e)); the combined effect with the twelve kinds of requirement of Art. 7(3);
  specific requirements on temporary provision of services (7(4)); health protection for
  healthcare professions (7(5)).
* Information and involvement of stakeholders (Art. 8).
* Recording and publication of the reasons (Art. 11(1)).
* Review reports (Art. 12(1)), transposition deadline (Art. 13(1)) and entry into force
  (Art. 14).

Not modelled: the subject matter (Art. 1), effective remedies (Art. 9), exchange of
information (Art. 10), comments under Art. 11(2), the information duties of Art. 13 and the
addressees (Art. 15).

## Checked figures and rules

* Art. 2(1): provisions "restricting access to a regulated profession or its pursuit, or one
  of its modes of pursuit, including the use of professional titles and the professional
  activities allowed under such title", within the scope of Directive 2005/36/EC.
* Art. 2(2): the corresponding provisions do not apply to requirements established in a
  separate Union act which leaves no choice as to the way they are transposed.
* Art. 3(a): protected title = use of title subject to a specific qualification and improper
  use sanctioned; Art. 3(b): reserved activities = access reserved to members of a regulated
  profession holding a specific qualification, including when shared with other professions.
* Art. 4(1): assessment before introducing or amending; 4(3): sufficiently detailed
  explanation; 4(4): qualitative and, wherever possible and relevant, quantitative elements;
  4(5): objective and independent; 4(6): monitoring after adoption, with due regard to later
  developments.
* Art. 5: neither directly nor indirectly discriminatory on the basis of nationality or
  residence.
* Art. 6(2): public policy, public security, public health and twelve overriding reasons
  listed "such as" (the protection of consumers, recipients of services and workers is one
  item, split into three constructors here); Art. 6(3): purely economic or purely
  administrative grounds excluded.
* Art. 7(1): suitable for the objective and not going beyond what is necessary.
* Art. 7(2): six considerations (a) to (f) in all cases, six elements (a) to (f) where relevant;
  7(2)(e): less restrictive means than reserving activities where consumer protection alone is
  invoked and the risks do not affect third parties.
* Art. 7(3): twelve kinds of requirement (a) to (l); effects may be positive or negative.
* Art. 7(4): three kinds of requirement (a) to (c) on temporary provision of services; not for
  measures ensuring compliance with employment terms and conditions.
* Art. 7(5): healthcare professions with patient safety implications: a high level of human
  health protection is taken into account.
* Art. 8(1): information before adoption, including to non-members of the profession; 8(2):
  involvement of all parties concerned, public consultation where relevant and appropriate.
* Art. 11(1): reasons communicated under Art. 59(5) and recorded in the database of Art. 59(1)
  of Directive 2005/36/EC, made public by the Commission.
* Art. 12(1): report by 18 January 2024 and every five years thereafter.
* Art. 13(1): transposition by 30 July 2020.
* Art. 14: entry into force on the twentieth day following publication (9 July 2018), that is
  29 July 2018.

## Case law

* C-518/24, Commission v Greece, judgment of 20 November 2025 (read in French on CELLAR, the
  English version not being available). Operative part point 1: the transposing measures must
  cover every type of body competent to regulate or propose regulation, including measures of
  professional associations or bodies and initiatives of the national parliament, including
  parliamentary amendments (Art. 2(1) read with Art. 4(1)). Point 2: a review of
  proportionality that is not carried out "over time" (our translation of "au fil du temps"),
  with due regard to developments since
  adoption, does not comply with Art. 4(6); a single evaluation three to five years after entry
  into force (paras. 54 and 59) was found insufficient.

## Assumptions

* Qualitative findings (whether a provision restricts access, whether an assessment is
  objective, whether a measure is suitable, whether an alternative attains the objective) are
  Boolean inputs: the model checks how the Directive combines them.
* Art. 4(2): whether the extent of the assessment is proportionate to the provision is a
  Boolean input; no scale of depth is modelled.
* Art. 4(4): "wherever possible and relevant" is one Boolean input; when it is true,
  quantitative elements are required.
* Art. 4(6): a review "over time" (continuous or recurring) with due regard to developments
  complies; a single evaluation does not (C-518/24). Whether a given recurrence suffices was not
  decided by the Court; the model treats any recurring review as "over time".
* Art. 6: a provision is justified when at least one invoked objective is a public interest
  objective; purely economic or administrative grounds invoked alongside are disregarded.
  Overriding reasons not listed in Art. 6(2) ("such as") are represented by `otherOverriding`.
* Art. 7(1): necessity is modelled as the absence of an alternative that attains the objective
  with a strictly lower restrictiveness score; the scores are inputs.
* Art. 7(2)(b): when existing rules are sufficient to attain the objective, the new provision
  is not necessary.
* Art. 7(2)(e): "justified by consumer protection only" means that the only objective invoked
  is the protection of consumers; the duty to assess means less restrictive than reserving
  activities is read as arising when the provision itself introduces or amends a reservation
  of activities.
* Regional and local authorities (`Author.localAuthority`) are included on the basis of
  recital 14 and the wording of Art. 2(1), not of the operative part of C-518/24.
* Art. 7(3): the requirements listed are those already applying to the profession, with which
  the new provision is combined; each must be assessed in combination.
* Art. 2(2) is applied requirement by requirement: a requirement fixed by a Union act that
  leaves no choice needs no assessment under the Directive.
* The verdict on adoption checks the conditions in the order of the Directive (Arts. 4 to 8);
  Art. 11 applies after adoption and is checked separately.
-/

namespace EuLaw.InternalMarket.ProportionalityTest

open EuLaw.Time

/-! ## Scope (Art. 2) -/

/-- Art. 2(1), read with Art. 4(1) as interpreted in C-518/24 (operative part point 1, for
    parliamentary initiatives and amendments and professional bodies) and recital 14 (local
    authorities): the national author of a provision. All are within the Directive. -/
inductive Author where
  /-- A ministry, the government or another competent authority. -/
  | executive
  /-- A bill introduced on the initiative of members of the national parliament. -/
  | parliamentaryInitiative
  /-- An amendment adopted in the national parliament. -/
  | parliamentaryAmendment
  /-- A professional association or body with power to regulate the profession. -/
  | professionalBody
  /-- A regional or local authority. -/
  | localAuthority
  deriving DecidableEq, Repr

/-- Art. 2(1): the form of the provision (legislative, regulatory or administrative). -/
inductive Form where
  /-- Art. 2(1): a legislative provision. -/
  | legislative
  /-- Art. 2(1): a regulatory provision. -/
  | regulatory
  /-- Art. 2(1): an administrative provision. -/
  | administrative
  deriving DecidableEq, Repr

/-- Art. 2(1): what a provision may restrict. -/
inductive Aspect where
  /-- Art. 2(1): access to the regulated profession. -/
  | access
  /-- Art. 2(1): its pursuit. -/
  | pursuit
  /-- Art. 2(1): one of its modes of pursuit. -/
  | modeOfPursuit
  /-- Art. 2(1): the use of professional titles. -/
  | useOfTitle
  /-- Art. 2(1): the professional activities allowed under a title. -/
  | activitiesUnderTitle
  deriving DecidableEq, Repr

/-- Art. 4(1): whether the provision is new, amends an existing provision, or is an existing
    provision left unchanged. -/
inductive Change where
  /-- Art. 4(1): introducing a new provision. -/
  | new
  /-- Art. 4(1): amending an existing provision. -/
  | amendment
  /-- An existing provision not being changed (only Art. 4(6) monitoring can concern it, if it
      was adopted under the Directive). -/
  | unchanged
  deriving DecidableEq, Repr

/-- Art. 7(3): the kinds of requirement whose combined effect must be assessed; they are also
    used to describe what a new provision introduces. -/
inductive Requirement where
  /-- Art. 7(3)(a): reserved activities (Art. 3(b)). -/
  | reservedActivities
  /-- Art. 7(3)(a): protected professional title (Art. 3(a)). -/
  | protectedTitle
  /-- Art. 7(3)(a): any other form of regulation within Art. 3(1)(a) of Directive
      2005/36/EC. -/
  | otherRegulation
  /-- Art. 7(3)(b): obligations to undergo continuous professional development. -/
  | continuousDevelopment
  /-- Art. 7(3)(c): rules on the organisation of the profession, professional ethics and
      supervision. -/
  | organisationEthicsSupervision
  /-- Art. 7(3)(d): compulsory membership of a professional body, registration or
      authorisation schemes. -/
  | membershipRegistrationAuthorisation
  /-- Art. 7(3)(e): quantitative restrictions (number of authorisations, minimum or maximum
      number of qualified employees, managers or representatives). -/
  | quantitativeRestriction
  /-- Art. 7(3)(f): legal form, shareholding or management requirements directly linked to the
      exercise of the profession. -/
  | legalFormShareholding
  /-- Art. 7(3)(g): territorial restrictions, including different regulation in parts of the
      territory. -/
  | territorialRestriction
  /-- Art. 7(3)(h): restrictions on joint exercise or partnership, and incompatibility
      rules. -/
  | jointExerciseIncompatibility
  /-- Art. 7(3)(i): professional liability insurance or other protection. -/
  | insurance
  /-- Art. 7(3)(j): language knowledge requirements. -/
  | language
  /-- Art. 7(3)(k): fixed minimum or maximum tariffs. -/
  | tariffs
  /-- Art. 7(3)(l): requirements on advertising. -/
  | advertising
  deriving DecidableEq, Repr

/-- Art. 7(3): all the kinds of requirement listed, points (a) to (l). -/
def Requirement.all : List Requirement :=
  [.reservedActivities, .protectedTitle, .otherRegulation, .continuousDevelopment,
   .organisationEthicsSupervision, .membershipRegistrationAuthorisation,
   .quantitativeRestriction, .legalFormShareholding, .territorialRestriction,
   .jointExerciseIncompatibility, .insurance, .language, .tariffs, .advertising]

/-- Art. 7(3): the list is complete. -/
theorem Requirement.mem_all (r : Requirement) : r ∈ Requirement.all := by
  cases r <;> simp [Requirement.all]

/-- Art. 7(3): the point (a) to (l) under which a kind of requirement is listed. -/
def Requirement.point : Requirement → Char
  | .reservedActivities | .protectedTitle | .otherRegulation => 'a'
  | .continuousDevelopment => 'b'
  | .organisationEthicsSupervision => 'c'
  | .membershipRegistrationAuthorisation => 'd'
  | .quantitativeRestriction => 'e'
  | .legalFormShareholding => 'f'
  | .territorialRestriction => 'g'
  | .jointExerciseIncompatibility => 'h'
  | .insurance => 'i'
  | .language => 'j'
  | .tariffs => 'k'
  | .advertising => 'l'

/-- Art. 7(3): twelve points, (a) to (l). -/
theorem Requirement.twelve_points :
    (Requirement.all.map Requirement.point).eraseDups.length = 12 := by decide

/-- Art. 2(1) and 4(1): a draft national provision concerning a profession. -/
structure Provision where
  /-- Art. 2(1) and C-518/24: who drafts or adopts the provision. -/
  author : Author := .executive
  /-- Art. 2(1): legislative, regulatory or administrative. -/
  form : Form := .legislative
  /-- Art. 2(1): what the provision restricts (empty: it restricts nothing). -/
  restricts : List Aspect := [.access]
  /-- Art. 2(1): the profession is a regulated profession within Directive 2005/36/EC. -/
  under2005_36 : Bool := true
  /-- Art. 4(1): new, amending or unchanged. -/
  change : Change := .new
  /-- Art. 2(2): the requirement is fixed by a separate Union act that leaves no choice as to
      its transposition. -/
  fixedByUnionAct : Bool := false
  /-- Art. 7(2)(e) and 7(3): the kinds of requirement the provision introduces or amends. -/
  introduces : List Requirement := [.reservedActivities]
  deriving Repr

/-- Art. 2(1): the provision falls within the scope of the Directive. -/
def Provision.inScope (p : Provision) : Bool := !p.restricts.isEmpty && p.under2005_36

/-- Arts. 2 and 4(1): a proportionality assessment under the Directive is required before
    adoption: the provision is within scope, new or amending, and not fixed by a Union act
    leaving no choice (Art. 2(2)). -/
def Provision.assessmentRequired (p : Provision) : Bool :=
  p.inScope && p.change != .unchanged && !p.fixedByUnionAct

/-- Art. 2(1) as interpreted in C-518/24 (operative part point 1): the author of the provision
    does not matter; parliamentary initiatives and amendments and measures of professional
    bodies are covered as much as government drafts. -/
theorem assessmentRequired_author (p : Provision) (a : Author) :
    ({ p with author := a } : Provision).assessmentRequired = p.assessmentRequired := rfl

/-- Art. 2(1): the form of the provision does not matter either. -/
theorem assessmentRequired_form (p : Provision) (f : Form) :
    ({ p with form := f } : Provision).assessmentRequired = p.assessmentRequired := rfl

/-- Art. 2(1): a provision on a profession outside Directive 2005/36/EC needs no assessment
    under this Directive. -/
theorem not_required_outside_2005_36 (p : Provision) (h : p.under2005_36 = false) :
    p.assessmentRequired = false := by
  simp [Provision.assessmentRequired, Provision.inScope, h]

/-- Art. 2(2): a requirement fixed by a Union act leaving no choice needs no assessment. -/
theorem not_required_fixed (p : Provision) (h : p.fixedByUnionAct = true) :
    p.assessmentRequired = false := by
  simp [Provision.assessmentRequired, h]

/-- Art. 4(1): an existing provision that is not amended needs no ex ante assessment. -/
theorem not_required_unchanged (p : Provision) (h : p.change = .unchanged) :
    p.assessmentRequired = false := by
  simp [Provision.assessmentRequired, h]

/-! ## Definitions (Art. 3) -/

/-- Art. 3(a): a rule on the use of a title. -/
structure TitleRule where
  /-- Art. 3(a): the use of the title is subject, directly or indirectly, to possession of a
      specific professional qualification. -/
  subjectToQualification : Bool
  /-- Art. 3(a): improper use of the title is subject to sanctions. -/
  improperUseSanctioned : Bool
  deriving Repr

/-- Art. 3(a): the rule makes the title a protected professional title. -/
def TitleRule.isProtectedTitle (t : TitleRule) : Bool :=
  t.subjectToQualification && t.improperUseSanctioned

/-- Art. 3(b): a rule on access to an activity. -/
structure ActivityRule where
  /-- Art. 3(b): access to the activity is reserved, directly or indirectly, to members of a
      regulated profession holding a specific professional qualification. -/
  reservedToQualifiedMembers : Bool
  /-- Art. 3(b): the activity is shared with other regulated professions. -/
  sharedWithOtherProfessions : Bool := false
  deriving Repr

/-- Art. 3(b): the rule makes the activity a reserved activity. -/
def ActivityRule.isReserved (a : ActivityRule) : Bool := a.reservedToQualifiedMembers

/-- Art. 3(b): an activity shared with other regulated professions is still reserved. -/
theorem shared_still_reserved (a : ActivityRule) (h : a.reservedToQualifiedMembers = true) :
    ({ a with sharedWithOtherProfessions := true } : ActivityRule).isReserved = true := h

/-- Art. 3(a): a title whose improper use carries no sanction is not protected. -/
theorem unsanctioned_title_not_protected (q : Bool) :
    (TitleRule.mk q false).isProtectedTitle = false := by
  cases q <;> rfl

/-! ## Ex ante assessment and monitoring (Art. 4) -/

/-- Art. 4(1) to (5): the assessment carried out for a provision. -/
structure Assessment where
  /-- Art. 4(1): the assessment is made before the provision is introduced or amended. -/
  beforeAdoption : Bool := true
  /-- Art. 4(2): its extent is proportionate to the nature, content and impact of the
      provision. -/
  extentProportionate : Bool := true
  /-- Art. 4(3): the provision is accompanied by a sufficiently detailed explanation. -/
  explanation : Bool := true
  /-- Art. 4(4): the reasons are substantiated by qualitative elements. -/
  qualitative : Bool := true
  /-- Art. 4(4): quantitative elements are possible and relevant. -/
  quantitativePossible : Bool := false
  /-- Art. 4(4): quantitative elements are given. -/
  quantitative : Bool := false
  /-- Art. 4(5): the assessment is objective. -/
  objective : Bool := true
  /-- Art. 4(5): the assessment is independent. -/
  independent : Bool := true
  deriving Repr

/-- Art. 4(1) to (5): the assessment meets the Directive's procedural requirements. -/
def Assessment.compliant (a : Assessment) : Bool :=
  a.beforeAdoption && a.extentProportionate && a.explanation && a.qualitative &&
    (!a.quantitativePossible || a.quantitative) && a.objective && a.independent

/-- Art. 4(4): quantitative elements are required only where possible and relevant. -/
theorem quantitative_only_where_possible (a : Assessment) (h : a.quantitativePossible = false) :
    ({ a with quantitative := false } : Assessment).compliant = a.compliant := by
  simp [Assessment.compliant, h]

/-- Art. 4(5): an assessment that is not independent never complies. -/
theorem dependent_not_compliant (a : Assessment) (h : a.independent = false) :
    a.compliant = false := by
  simp [Assessment.compliant, h]

/-- Art. 4(6): the arrangements for monitoring a provision after its adoption. -/
inductive Monitoring where
  /-- No monitoring. -/
  | none
  /-- A single evaluation the given number of years after entry into force (the Greek scheme
      in C-518/24, paras. 54 and 59: after three and before five years). -/
  | oneOff (years : Nat)
  /-- A continuous or recurring review "over time" (C-518/24, para. 58). -/
  | overTime
  deriving DecidableEq, Repr

/-- Art. 4(6), as interpreted in C-518/24 (operative part point 2): monitoring complies only
    if carried out over time with due regard to developments since adoption. -/
def monitoringCompliant (m : Monitoring) (dueRegardToDevelopments : Bool) : Bool :=
  m == .overTime && dueRegardToDevelopments

/-- Art. 4(6) and C-518/24: a single evaluation, however timed, does not comply. -/
theorem oneOff_not_compliant (y : Nat) (b : Bool) : monitoringCompliant (.oneOff y) b = false := by
  simp [monitoringCompliant]

/-- Art. 4(6): a review that ignores developments since adoption does not comply. -/
theorem developments_required (m : Monitoring) : monitoringCompliant m false = false := by
  simp [monitoringCompliant]

/-! ## Non-discrimination (Art. 5) -/

/-- Art. 5: the discriminatory features of a provision. -/
structure Discrimination where
  /-- Art. 5: directly discriminatory on the basis of nationality. -/
  directNationality : Bool := false
  /-- Art. 5: directly discriminatory on the basis of residence. -/
  directResidence : Bool := false
  /-- Art. 5: indirectly discriminatory on the basis of nationality. -/
  indirectNationality : Bool := false
  /-- Art. 5: indirectly discriminatory on the basis of residence. -/
  indirectResidence : Bool := false
  deriving Repr

/-- Art. 5: the provision is neither directly nor indirectly discriminatory on the basis of
    nationality or residence. -/
def Discrimination.none (d : Discrimination) : Bool :=
  !d.directNationality && !d.directResidence && !d.indirectNationality && !d.indirectResidence

/-! ## Justification (Art. 6) -/

/-- Art. 6(2) and (3): grounds invoked to justify a provision. -/
inductive Objective where
  /-- Art. 6(2): public policy. -/
  | publicPolicy
  /-- Art. 6(2): public security. -/
  | publicSecurity
  /-- Art. 6(2): public health. -/
  | publicHealth
  /-- Art. 6(2): preserving the financial equilibrium of the social security system. -/
  | socialSecurityBalance
  /-- Art. 6(2): protection of consumers. -/
  | consumerProtection
  /-- Art. 6(2): protection of recipients of services. -/
  | recipientProtection
  /-- Art. 6(2): protection of workers. -/
  | workerProtection
  /-- Art. 6(2): safeguarding the proper administration of justice. -/
  | administrationOfJustice
  /-- Art. 6(2): ensuring the fairness of trade transactions. -/
  | fairTrade
  /-- Art. 6(2): combating fraud, preventing tax evasion and avoidance, safeguarding the
      effectiveness of fiscal supervision. -/
  | fraudAndTax
  /-- Art. 6(2): transport safety. -/
  | transportSafety
  /-- Art. 6(2): protection of the environment and the urban environment. -/
  | environment
  /-- Art. 6(2): the health of animals. -/
  | animalHealth
  /-- Art. 6(2): intellectual property. -/
  | intellectualProperty
  /-- Art. 6(2): safeguarding and conservation of the national historic and artistic
      heritage. -/
  | heritage
  /-- Art. 6(2): social policy objectives. -/
  | socialPolicy
  /-- Art. 6(2): cultural policy objectives. -/
  | culturalPolicy
  /-- Art. 6(2) ("such as"): another overriding reason in the public interest. -/
  | otherOverriding
  /-- Art. 6(3): a ground of a purely economic nature. -/
  | purelyEconomic
  /-- Art. 6(3): a purely administrative reason. -/
  | purelyAdministrative
  deriving DecidableEq, Repr

/-- Art. 6(2) and (3): the ground is a public interest objective capable of justifying a
    restriction. -/
def Objective.justifies : Objective → Bool
  | .purelyEconomic | .purelyAdministrative => false
  | _ => true

/-- Art. 6(1) to (3): the provision is justified by public interest objectives (at least one
    invoked objective qualifies; see the assumptions). -/
def justified (objs : List Objective) : Bool := objs.any Objective.justifies

/-- Art. 6(3): purely economic or administrative grounds alone never justify a restriction. -/
theorem economic_administrative_not_justified (objs : List Objective)
    (h : ∀ o ∈ objs, o = .purelyEconomic ∨ o = .purelyAdministrative) :
    justified objs = false := by
  simp only [justified, List.any_eq_false]
  intro o ho
  rcases h o ho with rfl | rfl <;> decide

/-- Art. 6(1): invoking more objectives cannot make a justified provision unjustified. -/
theorem justified_mono (objs extra : List Objective) (h : justified objs = true) :
    justified (objs ++ extra) = true := by
  simp only [justified] at h
  simp only [justified, List.any_append, h, Bool.true_or]

/-- Art. 6(2), Art. 4(8) of Directive 2006/123/EC: the overriding reasons of the Services
    Directive read as grounds under this Directive (public safety and other reasons recognised
    by the Court as other overriding reasons, economic aims as purely economic grounds). -/
def Objective.ofServices : ServicesDirective.Reason → Objective
  | .publicPolicy => .publicPolicy
  | .publicSecurity => .publicSecurity
  | .publicSafety => .otherOverriding
  | .publicHealth => .publicHealth
  | .socialSecurityBalance => .socialSecurityBalance
  | .consumerProtection => .consumerProtection
  | .fairTrading => .fairTrade
  | .combatingFraud => .fraudAndTax
  | .environment => .environment
  | .urbanEnvironment => .environment
  | .animalHealth => .animalHealth
  | .intellectualProperty => .intellectualProperty
  | .heritage => .heritage
  | .socialPolicy => .socialPolicy
  | .culturalPolicy => .culturalPolicy
  | .otherRecognised => .otherOverriding
  | .economic => .purelyEconomic

/-- Art. 6(2) and (3): a reason justifies a restriction under this Directive exactly when it is
    an overriding reason under the Services Directive (Art. 4(8) of Directive 2006/123/EC). -/
theorem justifies_ofServices (r : ServicesDirective.Reason) :
    (Objective.ofServices r).justifies = r.overriding := by
  cases r <;> rfl

/-! ## Proportionality (Art. 7) -/

/-- Art. 7(2), first subparagraph: the considerations that must always be taken into
    account. -/
inductive Criterion where
  /-- Art. 7(2)(a): the nature of the risks to service recipients, professionals or third
      parties. -/
  | risks
  /-- Art. 7(2)(b): whether existing specific or general rules are insufficient. -/
  | existingRulesInsufficient
  /-- Art. 7(2)(c): suitability, including consistency and systematic pursuit of the
      objective. -/
  | suitability
  /-- Art. 7(2)(d): impact on free movement, consumer choice and quality of service. -/
  | freeMovementImpact
  /-- Art. 7(2)(e): the possibility of less restrictive means. -/
  | lessRestrictiveMeans
  /-- Art. 7(2)(f): the combined effect with other restrictions on the profession. -/
  | combinedEffect
  deriving DecidableEq, Repr

/-- Art. 7(2), first subparagraph, points (a) to (f). -/
def Criterion.all : List Criterion :=
  [.risks, .existingRulesInsufficient, .suitability, .freeMovementImpact,
   .lessRestrictiveMeans, .combinedEffect]

/-- Art. 7(2), first subparagraph: the list is complete. -/
theorem Criterion.mem_all (c : Criterion) : c ∈ Criterion.all := by
  cases c <;> simp [Criterion.all]

/-- Art. 7(2), second subparagraph: the elements to consider where relevant. -/
inductive Element where
  /-- Art. 7(2), second subparagraph, (a): link between scope of activities and the
      qualification required. -/
  | scopeQualificationLink
  /-- Art. 7(2), second subparagraph, (b): link between complexity of tasks and the level,
      nature and duration of training or experience. -/
  | complexityQualificationLink
  /-- Art. 7(2), second subparagraph, (c): alternative routes to the qualification. -/
  | alternativeRoutes
  /-- Art. 7(2), second subparagraph, (d): whether reserved activities can be shared. -/
  | sharingOfActivities
  /-- Art. 7(2), second subparagraph, (e): degree of autonomy and organisational and
      supervision arrangements. -/
  | autonomySupervision
  /-- Art. 7(2), second subparagraph, (f): scientific and technological developments affecting
      the asymmetry of information. -/
  | scientificDevelopments
  deriving DecidableEq, Repr

/-- Art. 7(4): specific requirements related to temporary or occasional provision of services
    under Title II of Directive 2005/36/EC. -/
inductive TempRequirement where
  /-- Art. 7(4)(a): automatic temporary registration or pro forma membership (Art. 6, first
      paragraph, (a) of Directive 2005/36/EC). -/
  | proFormaRegistration
  /-- Art. 7(4)(b): advance declaration under Art. 7(1) of Directive 2005/36/EC, documents
      under Art. 7(2), or an equivalent requirement. -/
  | advanceDeclaration
  /-- Art. 7(4)(c): fees or charges for the administrative procedures. -/
  | fee
  deriving DecidableEq, Repr

/-- Art. 7(1): a less restrictive alternative considered in the assessment. -/
structure Alternative where
  /-- Art. 7(1) and 7(2)(e): how restrictive the alternative is (an ordinal score). -/
  restrictiveness : Nat
  /-- Art. 7(2)(e): whether it would attain the same public interest objective. -/
  attainsObjective : Bool
  deriving Repr

/-- Art. 7(1) and (2): the substantive findings on the provision. -/
structure Substance where
  /-- Art. 7(1): restrictiveness score of the provision. -/
  restrictiveness : Nat := 5
  /-- Art. 7(1) and 7(2)(c): the provision is appropriate to attain the objective. -/
  suitable : Bool := true
  /-- Art. 7(2)(c): it genuinely reflects the objective in a consistent and systematic
      manner. -/
  consistent : Bool := true
  /-- Art. 7(2)(b): existing rules are already sufficient to attain the objective. -/
  existingRulesSufficient : Bool := false
  /-- Art. 7(2)(e): the alternatives examined. -/
  alternatives : List Alternative := []
  deriving Repr

/-- Art. 7(1), 7(2)(b) and (e): an alternative defeats the provision when it attains the
    objective and is strictly less restrictive. -/
def Alternative.defeats (a : Alternative) (r : Nat) : Bool :=
  a.attainsObjective && decide (a.restrictiveness < r)

/-- Art. 7(1): the provision does not go beyond what is necessary: existing rules are not
    sufficient (7(2)(b)) and no less restrictive means attains the objective (7(2)(e)). -/
def Substance.necessary (s : Substance) : Bool :=
  !s.existingRulesSufficient && !(s.alternatives.any (·.defeats s.restrictiveness))

/-- Art. 7(1): the provision is suitable and necessary. -/
def Substance.proportionate (s : Substance) : Bool :=
  s.suitable && s.consistent && s.necessary

/-- Art. 7(2)(e): a less restrictive alternative that attains the objective makes the
    provision unnecessary. -/
theorem defeated_not_necessary (s : Substance) (a : Alternative) (ha : a ∈ s.alternatives)
    (h1 : a.attainsObjective = true) (h2 : a.restrictiveness < s.restrictiveness) :
    s.necessary = false := by
  have : s.alternatives.any (·.defeats s.restrictiveness) = true :=
    List.any_eq_true.mpr ⟨a, ha, by simp [Alternative.defeats, h1, h2]⟩
  simp [Substance.necessary, this]

/-- Art. 7(2)(e): considering one more alternative can only make a provision unnecessary,
    never necessary. -/
theorem necessary_of_cons (s : Substance) (a : Alternative)
    (h : ({ s with alternatives := a :: s.alternatives } : Substance).necessary = true) :
    s.necessary = true := by
  simp only [Substance.necessary, List.any_cons, Bool.and_eq_true, Bool.not_eq_true',
    Bool.or_eq_false_iff] at h ⊢
  exact ⟨h.1, h.2.2⟩

/-- Art. 7(1): a less restrictive version of a necessary provision is still necessary. -/
theorem necessary_of_le (s : Substance) (r : Nat) (hr : r ≤ s.restrictiveness)
    (h : s.necessary = true) : ({ s with restrictiveness := r } : Substance).necessary = true := by
  simp only [Substance.necessary, Bool.and_eq_true, Bool.not_eq_true', List.any_eq_false]
    at h ⊢
  refine ⟨h.1, fun a ha => ?_⟩
  have := h.2 a ha
  simp only [Alternative.defeats, Bool.and_eq_true, decide_eq_true_eq, not_and] at this ⊢
  intro h1 h2
  exact this h1 (Nat.lt_of_lt_of_le h2 hr)

/-- Art. 7(2)(b): when existing rules suffice, the provision is not necessary. -/
theorem existing_rules_suffice (s : Substance) (h : s.existingRulesSufficient = true) :
    s.necessary = false := by
  simp [Substance.necessary, h]

/-- Art. 7(1): suitability does not imply necessity (counterexample). -/
theorem suitable_not_necessary :
    ∃ s : Substance, s.suitable = true ∧ s.consistent = true ∧ s.proportionate = false :=
  ⟨{ alternatives := [⟨2, true⟩] }, rfl, rfl, rfl⟩

/-- Art. 7(2)(e), second sentence: consumer protection is the only objective invoked, the risks
    do not affect third parties and the provision reserves activities, so less restrictive
    means than reserving activities must be assessed in particular. -/
def reservationAlternativesRequired (objs : List Objective) (thirdPartyRisk : Bool)
    (introduces : List Requirement) : Bool :=
  introduces.contains .reservedActivities && !thirdPartyRisk && !objs.isEmpty &&
    objs.all (· == .consumerProtection)

/-- Art. 7(2)(e): the special duty does not arise when third parties are at risk. -/
theorem reservation_third_party (objs : List Objective) (rs : List Requirement) :
    reservationAlternativesRequired objs true rs = false := by
  simp [reservationAlternativesRequired]

/-- Art. 7(2) to (5): how the proportionality assessment was conducted. -/
structure ProportionalityAssessment where
  /-- Art. 7(2), first subparagraph: considerations taken into account. -/
  considered : List Criterion := Criterion.all
  /-- Art. 7(2), second subparagraph: elements relevant to the provision. -/
  relevantElements : List Element := []
  /-- Art. 7(2), second subparagraph: elements taken into account. -/
  consideredElements : List Element := []
  /-- Art. 7(2)(e): the risks affect third parties, not only the professional-consumer
      relationship. -/
  thirdPartyRisk : Bool := true
  /-- Art. 7(2)(e): means less restrictive than reserving activities were assessed. -/
  reservationAlternativesAssessed : Bool := false
  /-- Art. 7(3): the requirements already applying with which the provision combines. -/
  existing : List Requirement := []
  /-- Art. 7(3): the requirements whose combined effect was assessed. -/
  combinedAssessed : List Requirement := []
  /-- Art. 7(3): positive and negative effects were both weighed. -/
  bothDirections : Bool := true
  /-- Art. 7(4): specific requirements on temporary provision of services in the provision. -/
  tempRequirements : List TempRequirement := []
  /-- Art. 7(4): those whose proportionality was checked. -/
  tempChecked : List TempRequirement := []
  /-- Art. 7(4), last subparagraph: the measure ensures compliance with employment terms and
      conditions applied in accordance with Union law. -/
  employmentTermsMeasure : Bool := false
  /-- Art. 7(5): the provision concerns a healthcare profession and has patient safety
      implications. -/
  healthcarePatientSafety : Bool := false
  /-- Art. 7(5): a high level of human health protection was taken into account. -/
  healthProtectionWeighed : Bool := false
  deriving Repr

/-- Art. 7(4): the temporary-services requirements whose proportionality must be checked; none
    for measures on employment terms and conditions. -/
def ProportionalityAssessment.tempToCheck (a : ProportionalityAssessment) :
    List TempRequirement :=
  if a.employmentTermsMeasure then [] else a.tempRequirements

/-- Art. 7(3): every existing requirement was assessed in combination, weighing positive and
    negative effects. -/
def ProportionalityAssessment.combinedComplete (a : ProportionalityAssessment) : Bool :=
  a.existing.all a.combinedAssessed.contains && (a.existing.isEmpty || a.bothDirections)

/-- Art. 7(2) to (5): the assessment considered everything the Directive requires. -/
def ProportionalityAssessment.complete (a : ProportionalityAssessment) (objs : List Objective)
    (introduces : List Requirement) : Bool :=
  Criterion.all.all a.considered.contains &&
    a.relevantElements.all a.consideredElements.contains &&
    (!reservationAlternativesRequired objs a.thirdPartyRisk introduces ||
      a.reservationAlternativesAssessed) &&
    a.combinedComplete &&
    a.tempToCheck.all a.tempChecked.contains &&
    (!a.healthcarePatientSafety || a.healthProtectionWeighed)

/-- Art. 7(2): an assessment that omits one of the six considerations is incomplete. -/
theorem complete_needs_criterion (a : ProportionalityAssessment) (objs : List Objective)
    (rs : List Requirement) (c : Criterion) (h : c ∉ a.considered) :
    a.complete objs rs = false := by
  have : Criterion.all.all a.considered.contains = false := by
    simp only [List.all_eq_false, List.contains_iff_mem]
    exact ⟨c, Criterion.mem_all c, by simpa using h⟩
  simp [ProportionalityAssessment.complete, this]

/-- Art. 7(3): assessing more requirements in combination cannot make a complete combined
    assessment incomplete. -/
theorem combinedComplete_mono (a : ProportionalityAssessment) (extra : List Requirement)
    (h : a.combinedComplete = true) :
    ({ a with combinedAssessed := a.combinedAssessed ++ extra } :
      ProportionalityAssessment).combinedComplete = true := by
  simp only [ProportionalityAssessment.combinedComplete, Bool.and_eq_true, List.all_eq_true,
    List.contains_iff_mem, List.mem_append] at h ⊢
  exact ⟨fun x hx => Or.inl (h.1 x hx), h.2⟩

/-- Art. 7(4), last subparagraph: measures on employment terms and conditions are outside the
    paragraph. -/
theorem employment_terms_excluded (a : ProportionalityAssessment)
    (h : a.employmentTermsMeasure = true) : a.tempToCheck = [] := by
  simp [ProportionalityAssessment.tempToCheck, h]

/-! ## Stakeholders (Art. 8) -/

/-- Art. 8: information and involvement of stakeholders before adoption. -/
structure Consultation where
  /-- Art. 8(1): information made available by appropriate means before adoption. -/
  informationBefore : Bool := true
  /-- Art. 8(1): including to stakeholders who are not members of the profession. -/
  reachesNonMembers : Bool := true
  /-- Art. 8(2): all parties concerned involved and given the opportunity to make their views
      known. -/
  partiesInvolved : Bool := true
  /-- Art. 8(2): a public consultation is relevant and appropriate. -/
  publicConsultationAppropriate : Bool := false
  /-- Art. 8(2): a public consultation was carried out under national procedures. -/
  publicConsultation : Bool := false
  deriving Repr

/-- Art. 8(1) and (2): the stakeholders were informed and involved. -/
def Consultation.compliant (c : Consultation) : Bool :=
  c.informationBefore && c.reachesNonMembers && c.partiesInvolved &&
    (!c.publicConsultationAppropriate || c.publicConsultation)

/-! ## Verdict on adoption (Arts. 2 to 8) -/

/-- Arts. 2 to 8: a draft provision with the assessment made for it. -/
structure Measure where
  /-- Arts. 2 and 4(1): the provision. -/
  provision : Provision := {}
  /-- Art. 6: the objectives invoked. -/
  objectives : List Objective := [.publicHealth]
  /-- Art. 4(1) to (5): the assessment. -/
  assessment : Assessment := {}
  /-- Art. 5: discriminatory features. -/
  discrimination : Discrimination := {}
  /-- Art. 7(2) to (5): conduct of the proportionality assessment. -/
  proportionality : ProportionalityAssessment := {}
  /-- Art. 7(1): substantive findings. -/
  substance : Substance := {}
  /-- Art. 8: stakeholder involvement. -/
  consultation : Consultation := {}
  deriving Repr

/-- Arts. 2 to 8: the outcome of checking a draft provision against the Directive. -/
inductive Verdict where
  /-- Arts. 2 and 4(1): no assessment under the Directive is required. -/
  | notCovered
  /-- Art. 4(1) to (5): the assessment is defective. -/
  | defectiveAssessment
  /-- Art. 5: the provision discriminates on nationality or residence. -/
  | discriminatory
  /-- Art. 6: no public interest objective justifies it. -/
  | notJustified
  /-- Art. 7(2) to (5): the proportionality assessment is incomplete. -/
  | incompleteAssessment
  /-- Art. 7(1): the provision is unsuitable or goes beyond what is necessary. -/
  | disproportionate
  /-- Art. 8: stakeholders were not informed or involved. -/
  | stakeholdersNotInvolved
  /-- Arts. 4 to 8: the provision may be adopted. -/
  | compliant
  deriving DecidableEq, Repr

/-- Arts. 2 to 8: the verdict, checking the Articles in order. -/
def verdict (m : Measure) : Verdict :=
  if !m.provision.assessmentRequired then .notCovered
  else if !m.assessment.compliant then .defectiveAssessment
  else if !m.discrimination.none then .discriminatory
  else if !justified m.objectives then .notJustified
  else if !m.proportionality.complete m.objectives m.provision.introduces then
    .incompleteAssessment
  else if !m.substance.proportionate then .disproportionate
  else if !m.consultation.compliant then .stakeholdersNotInvolved
  else .compliant

/-- Arts. 4 to 8: a compliant verdict means every condition of the Directive is met. -/
theorem verdict_compliant {m : Measure} (h : verdict m = .compliant) :
    m.provision.assessmentRequired = true ∧ m.assessment.compliant = true ∧
      m.discrimination.none = true ∧ justified m.objectives = true ∧
      m.proportionality.complete m.objectives m.provision.introduces = true ∧
      m.substance.proportionate = true ∧ m.consultation.compliant = true := by
  unfold verdict at h
  revert h
  cases m.provision.assessmentRequired <;> cases m.assessment.compliant <;>
    cases m.discrimination.none <;> cases justified m.objectives <;>
    cases m.proportionality.complete m.objectives m.provision.introduces <;>
    cases m.substance.proportionate <;> cases m.consultation.compliant <;> simp

/-- Art. 6(3): a provision justified only on purely economic grounds is never compliant. -/
theorem economic_never_compliant (m : Measure) (h : m.objectives = [.purelyEconomic]) :
    verdict m ≠ .compliant := by
  intro hv
  have := (verdict_compliant hv).2.2.2.1
  rw [h] at this
  exact absurd this (by decide)

/-- Art. 2(1) and C-518/24: the author of the provision does not change the verdict. -/
theorem verdict_author (m : Measure) (a : Author) :
    verdict { m with provision := { m.provision with author := a } } = verdict m := rfl

/-- Arts. 4 to 8, non-vacuity: a well-prepared provision is compliant. -/
theorem compliant_exists : ∃ m : Measure, verdict m = .compliant := ⟨{}, by decide⟩

/-! ## Transparency (Art. 11) -/

/-- Art. 11(1): the reasons communicated after adoption. -/
structure Transparency where
  /-- Art. 11(1), Art. 59(5) of Directive 2005/36/EC: the provision and the reasons were
      communicated to the Commission. -/
  communicated : Bool
  /-- Art. 11(1), Art. 59(1) of Directive 2005/36/EC: the reasons were recorded in the
      database of regulated professions. -/
  recordedInDatabase : Bool
  deriving Repr

/-- Art. 11(1): the Member State's transparency duties are met. -/
def Transparency.compliant (t : Transparency) : Bool := t.communicated && t.recordedInDatabase

/-- Art. 11(1): the Commission makes the reasons public once they are recorded. -/
def Transparency.publiclyAvailable (t : Transparency) : Bool := t.recordedInDatabase

/-! ## Dates (Arts. 12 to 14) -/

/-- Art. 14: publication in the Official Journal, OJ L 173, 9.7.2018, p. 25. -/
def publication : Date := ⟨2018, 7, 9⟩

/-- Art. 14: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 14: the Directive entered into force on 29 July 2018. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2018, 7, 29⟩ := by decide

/-- Art. 13(1): transposition deadline, 30 July 2020. -/
def transpositionDeadline : Date := ⟨2020, 7, 30⟩

/-- Art. 13(1): national measures brought into force on date `d` are in time. -/
def transposedInTime (d : Date) : Bool := decide (d ≤ transpositionDeadline)

/-- Arts. 13 and 14: the deadline falls after entry into force. -/
theorem entryIntoForce_lt_deadline : entryIntoForce < transpositionDeadline := by decide

/-- Art. 12(1): the date of the `n`-th review report (0: 18 January 2024, then every five
    years). -/
def reviewReport (n : Nat) : Date := ⟨2024 + 5 * n, 1, 18⟩

/-- Art. 12(1): every review report date is a valid date. -/
theorem reviewReport_valid (n : Nat) : (reviewReport n).Valid := by
  simp only [Date.Valid, reviewReport, daysInMonth]
  refine ⟨by omega, by omega, by omega, by omega, ?_⟩
  simp

/-- Art. 12(1): the review reports follow one another. -/
theorem reviewReport_lt {n k : Nat} (h : n < k) : reviewReport n < reviewReport k :=
  Date.toDays_lt_of_key_lt (reviewReport_valid n) (reviewReport_valid k)
    (by simp only [reviewReport, Date.key]; omega)

/-- Art. 12(1): the first report falls after the transposition deadline. -/
theorem deadline_lt_first_review : transpositionDeadline < reviewReport 0 := by decide

/-- Art. 15 of 32018L0958: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art15Addressees : List String := ["Member States"]

end EuLaw.InternalMarket.ProportionalityTest

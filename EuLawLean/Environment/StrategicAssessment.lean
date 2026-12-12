import EuLawLean.Time.Calendar
import EuLawLean.Environment.EIA
import EuLawLean.Environment.Natura2000

/-!
# Directive 2001/42/EC: strategic environmental assessment of plans and programmes (SEA)

Source: Directive 2001/42/EC of the European Parliament and of the Council of 27 June 2001 on
the assessment of the effects of certain plans and programmes on the environment, OJ L 197,
21.7.2001, p. 30, ELI <http://data.europa.eu/eli/dir/2001/42/oj>, CELEX 32001L0042, text as
published (retrieved from CELLAR). CELLAR records no amending act and no corrigendum; the text in
force is the original text. References to Directive 85/337/EEC are read as references to its
codification, Directive 2011/92/EU (modelled in `EuLawLean.Environment.EIA`), and references to
Directive 79/409/EEC as references to Directive 2009/147/EC. Pending proposal, not modelled: the
Commission proposal COM(2025) 984 on speeding up environmental assessments (procedure
2025/0391(COD)).

## Checked figures and rules

* Art. 2(a): plans and programmes, including modifications, which are (i) prepared and/or
  adopted by an authority (or prepared by one for adoption by Parliament or Government) and
  (ii) required by legislative, regulatory or administrative provisions. Both indents are
  cumulative.
* Art. 3(2)(a): mandatory assessment for plans prepared for agriculture, forestry, fisheries,
  energy, industry, transport, waste management, water management, telecommunications, tourism,
  town and country planning or land use which set the framework for future development consent
  of projects listed in Annexes I and II to the EIA Directive (here `EIA.AnnexRoute.annexI`
  and `.annexII`). Art. 3(2)(b): mandatory assessment for plans which, in view of the likely
  effect on sites, require an assessment under Art. 6 or 7 of the Habitats Directive (here
  `Natura2000.assessmentRequired`, which covers SPAs through Art. 7).
* Art. 3(3): plans under Art. 3(2) which determine the use of small areas at local level, and
  minor modifications, need an assessment only where the Member State determines that they are
  likely to have significant environmental effects. Art. 3(4): the same for other plans which
  set the framework for future development consent of projects.
* Art. 3(5): the determination is made case by case, by types, or by combining both; the
  relevant Annex II criteria are taken into account in all cases, so that plans with likely
  significant effects are covered. Art. 3(6): the Art. 6(3) authorities are consulted.
  Art. 3(7): the conclusions, including the reasons for not requiring an assessment, are made
  available to the public.
* Art. 3(8): plans whose sole purpose is national defence or civil emergency, and financial or
  budget plans, are not subject to the Directive. Art. 3(9): plans co-financed under the
  2000-2006 programming period of Regulation 1260/1999 and the 2000-2006 and 2000-2007
  programming periods of Regulation 1257/1999 (footnote 11) are excluded.
* Art. 4(1): the assessment is carried out during preparation and before adoption or submission
  to the legislative procedure.
* Art. 5(1) and Annex I (a) to (j): the environmental report identifies, describes and evaluates
  the likely significant effects and the reasonable alternatives. Art. 5(2): it includes the
  information that may reasonably be required. Art. 5(4): the Art. 6(3) authorities are consulted
  on scope and level of detail.
* Art. 6(1) and (2): the draft and the report are made available to the authorities and the
  public, who get an early and effective opportunity to give their opinion before adoption.
* Art. 7(1): where the Member State considers that significant effects on another Member State
  are likely, or where that State so requests, a copy of the draft and the report is forwarded
  before adoption. Art. 7(2): if the receiving State wishes, consultations take place, with
  arrangements informing its authorities and public. Art. 7(3): a reasonable timeframe is agreed
  at the beginning of the consultations.
* Art. 8: the report, the opinions and the transboundary results are taken into account before
  adoption.
* Art. 9(1): on adoption the authorities, the public and every Member State consulted under
  Art. 7 are informed and get (a) the plan as adopted, (b) the summary statement and (c) the
  monitoring measures.
* Art. 10(1): the significant environmental effects of implementation are monitored.
* Art. 11(1): an SEA is without prejudice to the EIA Directive; Art. 11(2): coordinated or joint
  procedures are allowed where obligations arise simultaneously from several acts.
* Art. 12(3): first Commission report before 21 July 2006, then a new evaluation report at
  seven-year intervals.
* Art. 13(1): transposition before 21 July 2004. Art. 13(3): the obligation of Art. 4(1)
  applies to plans whose first formal preparatory act is subsequent to that date; plans whose
  first formal preparatory act is before it and which are adopted or submitted more than 24
  months thereafter are subject to it unless the Member State decides case by case that this is
  not feasible and informs the public.
* Art. 14: entry into force on the day of publication, 21 July 2001.

## Assumptions

* Whether a measure is "required" by provisions (Art. 2(a)), whether it "sets the framework"
  (Art. 3(2)(a) and (4)), whether an area is small and local or a modification minor (Art. 3(3)),
  and whether effects are in fact likely to be significant are legal qualifications given as
  inputs.
* Art. 3(3) and (4) without any determination yet: the outcome is "determination pending" and the
  plan is not lawful, since Art. 3(4) and (5) oblige the Member State to determine.
* A type-based or case-by-case negative determination is unlawful where the plan's effects are in
  fact likely to be significant (Art. 3(5), second sentence, "in all cases").
* Art. 5(1) makes Annex I points (f) (effects) and (h) (alternatives) always required; the other
  points are required where they are reasonably required under Art. 5(2) (an input list).
* "Before the adoption" (Arts. 4(1), 6(2), 7(1)) is strict: the opinion period ends on a day
  before the adoption date.
* Art. 9(1) "any Member State consulted under Article 7" is read as every State to which the draft
  was forwarded under Art. 7(1).
* Art. 13(3): a first formal preparatory act on 21 July 2004 itself is neither "subsequent to"
  nor "before" that date; it is treated as subsequent (obligation applies), the reading most
  protective of the objective of Art. 1. "More than 24 months thereafter" counts from 21 July
  2004, so the adoption must fall strictly after 21 July 2006.
* Art. 12(3): the seven-year evaluation reports are dated from the first report deadline (21 July
  2013, 2020, ...).
* Qualitative duties (early and effective opportunity, taking into account, monitoring, quality)
  are Boolean inputs.
-/

namespace EuLaw.Environment.StrategicAssessment

open EuLaw.Time

/-! ## Art. 2(a) and Art. 3: scope -/

/-- Art. 3(2)(a): the sectors listed for mandatory assessment, plus `other`. -/
inductive Sector where
  | agriculture | forestry | fisheries | energy | industry | transport
  | wasteManagement | waterManagement | telecommunications | tourism
  | townAndCountryPlanning | landUse | other
  deriving DecidableEq, Repr

/-- Art. 3(2)(a): the sector is one of the twelve listed. -/
def Sector.listed : Sector → Bool
  | .other => false
  | _ => true

/-- Art. 3(9) and footnote 11: the co-financing regime of a plan. -/
inductive Cofinancing where
  | none
  /-- Regulation 1260/1999 (Structural Funds), 2000-2006 programming period. -/
  | structuralFunds2000to2006
  /-- Regulation 1257/1999 (rural development), 2000-2006 or 2000-2007 programming period. -/
  | ruralDevelopment2000to2007
  /-- Co-financed under a later programming period (Art. 11(3) applies, no exclusion). -/
  | laterPeriod
  deriving DecidableEq, Repr

/-- Arts. 2(a) and 3: the facts of a plan or programme (or a modification of one). -/
structure Plan where
  /-- Art. 2(a), first indent: prepared and/or adopted by an authority, or prepared by one for
      adoption through a legislative procedure. -/
  byAuthority : Bool := true
  /-- Art. 2(a), second indent: required by legislative, regulatory or administrative
      provisions (a legal qualification, an input). -/
  required : Bool := true
  /-- Art. 3(2)(a): the sector for which it is prepared. -/
  sector : Sector := .other
  /-- Art. 3(2)(a): the EIA classification of the projects whose future development consent the
      plan frames (reusing `EIA.AnnexRoute`). -/
  framedProjects : List EIA.AnnexRoute := []
  /-- Art. 3(4): it sets the framework for future development consent of other projects. -/
  framesOtherProjects : Bool := false
  /-- Art. 3(2)(b): the Natura 2000 sites likely affected, with the plan's facts for Art. 6(3)
      of the Habitats Directive. -/
  sites : List (Natura2000.Site × Natura2000.Project) := []
  /-- Art. 3(3): it determines the use of a small area at local level. -/
  smallAreaLocal : Bool := false
  /-- Art. 3(3): it is a minor modification of an Art. 3(2) plan. -/
  minorModification : Bool := false
  /-- Art. 3(8), first indent: its sole purpose is national defence or civil emergency. -/
  soleDefenceOrEmergency : Bool := false
  /-- Art. 3(8), second indent: it is a financial or budget plan. -/
  financialOrBudget : Bool := false
  /-- Art. 3(9): co-financing regime. -/
  cofinancing : Cofinancing := .none

/-- Art. 2(a): a "plan or programme" within the Directive (both indents). -/
def Plan.isPlanOrProgramme (p : Plan) : Bool := p.byAuthority && p.required

/-- Art. 3(8) and (9): the plan is excluded from the Directive. -/
def Plan.excluded (p : Plan) : Bool :=
  p.soleDefenceOrEmergency || p.financialOrBudget ||
    p.cofinancing == .structuralFunds2000to2006 || p.cofinancing == .ruralDevelopment2000to2007

/-- Art. 3(2)(a): it sets the framework for consent of projects in Annex I or II to the EIA
    Directive. -/
def Plan.framesAnnexProjects (p : Plan) : Bool :=
  p.framedProjects.any (fun r => r == .annexI || r == .annexII)

/-- Art. 3(2)(b): an assessment under Art. 6 or 7 of the Habitats Directive is required for at
    least one site (reusing `Natura2000.assessmentRequired`). -/
def Plan.habitatsAssessment (p : Plan) : Bool :=
  p.sites.any (fun sq => Natura2000.assessmentRequired sq.1 sq.2)

/-- Art. 3(2): the plan falls under paragraph 2, (a) or (b). -/
def Plan.underArt3_2 (p : Plan) : Bool :=
  (p.sector.listed && p.framesAnnexProjects) || p.habitatsAssessment

/-- Art. 3(4): it sets the framework for future development consent of any project. -/
def Plan.framesConsent (p : Plan) : Bool :=
  p.framesAnnexProjects || p.framesOtherProjects

/-- Art. 3: the route a plan takes through the scope rules. -/
inductive ScopeRoute where
  /-- Not a plan or programme under Art. 2(a). -/
  | notAPlan
  /-- Excluded by Art. 3(8) or (9). -/
  | excluded
  /-- Art. 3(2): assessment always required. -/
  | mandatory
  /-- Art. 3(3) or (4): a determination under Art. 3(5) decides. -/
  | screening
  /-- Outside Art. 3(2) to (4). -/
  | outOfScope
  deriving DecidableEq, Repr

/-- Art. 3(1) to (4), (8) and (9): the scope route. -/
def scopeRoute (p : Plan) : ScopeRoute :=
  if !p.isPlanOrProgramme then .notAPlan
  else if p.excluded then .excluded
  else if p.underArt3_2 then
    (if p.smallAreaLocal || p.minorModification then .screening else .mandatory)
  else if p.framesConsent then .screening
  else .outOfScope

/-! ## Art. 3(5) to (7): screening determinations -/

/-- Art. 3(5): case-by-case examination, specification of types, or both. -/
inductive Method where
  | caseByCase | byType | combined
  deriving DecidableEq, Repr

/-- Annex II: the criteria for determining the likely significance of effects. -/
inductive Criterion where
  /-- Annex II(1), first indent: degree to which it sets a framework for projects. -/
  | framework
  /-- Annex II(1), second indent: influence on other plans, including in a hierarchy. -/
  | influenceOnOtherPlans
  /-- Annex II(1), third indent: relevance for integrating environmental considerations. -/
  | integrationRelevance
  /-- Annex II(1), fourth indent: relevant environmental problems. -/
  | environmentalProblems
  /-- Annex II(1), fifth indent: relevance for implementing Community environmental law. -/
  | unionLawRelevance
  /-- Annex II(2): probability, duration, frequency and reversibility of the effects. -/
  | probabilityDurationReversibility
  /-- Annex II(2): cumulative nature. -/
  | cumulative
  /-- Annex II(2): transboundary nature. -/
  | transboundary
  /-- Annex II(2): risks to human health or the environment. -/
  | risks
  /-- Annex II(2): magnitude and spatial extent. -/
  | magnitude
  /-- Annex II(2): value and vulnerability of the area. -/
  | valueVulnerability
  /-- Annex II(2): effects on areas or landscapes with recognised protection status. -/
  | protectedAreas
  deriving DecidableEq, Repr

/-- Annex II: all twelve criteria. -/
def allCriteria : List Criterion :=
  [.framework, .influenceOnOtherPlans, .integrationRelevance, .environmentalProblems,
   .unionLawRelevance, .probabilityDurationReversibility, .cumulative, .transboundary, .risks,
   .magnitude, .valueVulnerability, .protectedAreas]

/-- Art. 3(5) to (7): a Member State's determination on a plan in the screening route. -/
structure Determination where
  /-- Art. 3(5), first sentence. -/
  method : Method
  /-- Art. 3(5), second sentence: the Annex II criteria relevant to the plan (an input). -/
  relevantCriteria : List Criterion
  /-- The Annex II criteria actually taken into account. -/
  criteriaConsidered : List Criterion
  /-- Art. 3(6): the Art. 6(3) authorities were consulted. -/
  authoritiesConsulted : Bool
  /-- The conclusion: likely significant environmental effects. -/
  likelySignificant : Bool
  /-- Art. 3(7): the conclusion is made available to the public. -/
  madeAvailable : Bool
  /-- Art. 3(7): reasons for not requiring an assessment are made available. -/
  reasonsGiven : Bool
  deriving DecidableEq, Repr

/-- Art. 3(5) to (7): the determination is lawful, given whether the effects are in fact likely
    to be significant (Art. 3(5), second sentence: such plans must be covered). -/
def Determination.lawful (d : Determination) (effectsLikelySignificant : Bool) : Bool :=
  d.relevantCriteria.all (fun c => d.criteriaConsidered.contains c) &&
    d.authoritiesConsulted && d.madeAvailable && (d.likelySignificant || d.reasonsGiven) &&
    (!effectsLikelySignificant || d.likelySignificant)

/-- Art. 3(1) to (5): the outcome for a plan, given an optional determination. -/
inductive Outcome where
  /-- Outside the Directive (Art. 2(a) or Art. 3(2) to (4)). -/
  | notCovered
  /-- Excluded by Art. 3(8) or (9). -/
  | excluded
  /-- An environmental assessment under Arts. 4 to 9 is required. -/
  | assess
  /-- Screened out by a negative determination under Art. 3(5). -/
  | screenedOut
  /-- Art. 3(3) or (4) applies but no determination has been made yet. -/
  | determinationPending
  deriving DecidableEq, Repr

/-- Art. 3(1): whether an environmental assessment is carried out. -/
def outcome (p : Plan) (d : Option Determination) : Outcome :=
  match scopeRoute p with
  | .notAPlan => .notCovered
  | .outOfScope => .notCovered
  | .excluded => .excluded
  | .mandatory => .assess
  | .screening =>
    match d with
    | none => .determinationPending
    | some d => if d.likelySignificant then .assess else .screenedOut

/-! ## Art. 5 and Annex I: the environmental report -/

/-- Annex I: the information in the environmental report. -/
inductive ReportItem where
  /-- (a) contents, main objectives, relationship with other plans. -/
  | outline
  /-- (b) current state of the environment and evolution without the plan. -/
  | baseline
  /-- (c) environmental characteristics of areas likely to be significantly affected. -/
  | areaCharacteristics
  /-- (d) existing environmental problems, in particular Birds and Habitats areas. -/
  | existingProblems
  /-- (e) relevant environmental protection objectives and how they were taken into account. -/
  | protectionObjectives
  /-- (f) likely significant effects (biodiversity, population, health, fauna, flora, soil,
      water, air, climatic factors, material assets, cultural heritage, landscape). -/
  | significantEffects
  /-- (g) measures to prevent, reduce and offset significant adverse effects. -/
  | mitigation
  /-- (h) reasons for selecting the alternatives and how the assessment was undertaken. -/
  | alternatives
  /-- (i) monitoring measures under Art. 10. -/
  | monitoring
  /-- (j) non-technical summary. -/
  | nonTechnicalSummary
  deriving DecidableEq, Repr

/-- Art. 5(1): items always required (likely significant effects and reasonable alternatives). -/
def coreItems : List ReportItem := [.significantEffects, .alternatives]

/-- Art. 5(1) and (2), Annex I: the report contains the core items and every item reasonably
    required. -/
def reportComplete (reasonablyRequired supplied : List ReportItem) : Bool :=
  (coreItems ++ reasonablyRequired).all (fun i => supplied.contains i)

/-! ## Art. 7: transboundary consultations -/

/-- Art. 7: the dealings with one other Member State. -/
structure Transboundary where
  /-- Art. 7(1): the State of origin considers significant effects on the other State likely. -/
  originConsidersLikely : Bool
  /-- Art. 7(1): the State likely to be significantly affected so requests. -/
  affectedStateRequested : Bool
  /-- Art. 7(1): a copy of the draft and the report was forwarded before adoption. -/
  copyForwarded : Bool
  /-- Art. 7(2): the receiving State indicated that it wishes to consult. -/
  wishesToConsult : Bool
  /-- Art. 7(2): consultations on the transboundary effects and measures took place. -/
  consultationsHeld : Bool
  /-- Art. 7(2), second subparagraph: its authorities and public were informed and could give
      their opinion. -/
  localAuthoritiesAndPublicInformed : Bool
  /-- Art. 7(3): a reasonable timeframe was agreed at the beginning. -/
  timeframeAgreed : Bool
  /-- Art. 9(1): that State was informed of the decision and got the Art. 9(1) items. -/
  informedOfDecision : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1): forwarding is required. -/
def Transboundary.triggered (t : Transboundary) : Bool :=
  t.originConsidersLikely || t.affectedStateRequested

/-- Art. 7 and Art. 9(1): the duties towards this State are met. -/
def Transboundary.compliant (t : Transboundary) : Bool :=
  !t.triggered ||
    (t.copyForwarded &&
      (!t.wishesToConsult ||
        (t.consultationsHeld && t.localAuthoritiesAndPublicInformed && t.timeframeAgreed)) &&
      t.informedOfDecision)

/-! ## Arts. 4 to 10: the assessment procedure -/

/-- Art. 9(1): information on the decision to the authorities and the public. -/
structure DecisionInfo where
  /-- Art. 9(1): the Art. 6(3) authorities are informed. -/
  authoritiesInformed : Bool
  /-- Art. 9(1): the public is informed. -/
  publicInformed : Bool
  /-- Art. 9(1)(a): the plan as adopted is available. -/
  planAvailable : Bool
  /-- Art. 9(1)(b): the summary statement (integration, account taken, reasons for the chosen
      alternative) is available. -/
  statementAvailable : Bool
  /-- Art. 9(1)(c): the monitoring measures are available. -/
  monitoringAvailable : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1): all items made available to the authorities and the public. -/
def DecisionInfo.compliant (i : DecisionInfo) : Bool :=
  i.authoritiesInformed && i.publicInformed && i.planAvailable && i.statementAvailable &&
    i.monitoringAvailable

/-- Arts. 4 to 10: the facts of an assessment procedure. -/
structure Procedure where
  /-- Art. 5(4): authorities consulted on the scope and level of detail of the report. -/
  scopingConsulted : Bool
  /-- Art. 5(2): Annex I items reasonably required in addition to the core items (an input). -/
  reasonablyRequired : List ReportItem
  /-- Annex I items supplied in the report. -/
  supplied : List ReportItem
  /-- Art. 5(1): reasonable alternatives were identified, described and evaluated. -/
  alternativesEvaluated : Bool
  /-- Art. 6(1): draft and report made available to the authorities. -/
  availableToAuthorities : Bool
  /-- Art. 6(1): draft and report made available to the public. -/
  availableToPublic : Bool
  /-- Art. 6(2): the opportunity was early and effective, within appropriate time frames. -/
  earlyAndEffective : Bool
  /-- Art. 6(2): last day for opinions. -/
  opinionPeriodEnd : Date
  /-- Art. 4(1): adoption or submission to the legislative procedure. -/
  adoption : Date
  /-- Art. 7: one entry per other Member State concerned. -/
  transboundary : List Transboundary
  /-- Art. 8: report, opinions and transboundary results taken into account. -/
  takenIntoAccount : Bool
  /-- Art. 9(1). -/
  info : DecisionInfo
  /-- Art. 10(1): monitoring of significant effects is arranged. -/
  monitoringArranged : Bool

/-- Art. 6(2) and Art. 4(1): the opinion period closes before adoption. -/
def Procedure.consultedBeforeAdoption (pr : Procedure) : Bool :=
  decide (pr.opinionPeriodEnd < pr.adoption)

/-- Arts. 4 to 10: the procedure meets the modelled requirements. -/
def Procedure.compliant (pr : Procedure) : Bool :=
  pr.scopingConsulted && reportComplete pr.reasonablyRequired pr.supplied &&
    pr.alternativesEvaluated && pr.availableToAuthorities && pr.availableToPublic &&
    pr.earlyAndEffective && pr.consultedBeforeAdoption &&
    pr.transboundary.all Transboundary.compliant && pr.takenIntoAccount &&
    pr.info.compliant && pr.monitoringArranged

/-- Arts. 3 to 10: the plan is lawfully handled, given the determination (if any), the facts on
    significance and the assessment procedure (if any). -/
def planLawful (p : Plan) (d : Option Determination) (effectsLikelySignificant : Bool)
    (pr : Option Procedure) : Bool :=
  let detOk : Bool :=
    match d with
    | none => true
    | some d => scopeRoute p != .screening || d.lawful effectsLikelySignificant
  let procOk : Bool :=
    match outcome p d with
    | .notCovered | .excluded | .screenedOut => true
    | .determinationPending => false
    | .assess =>
      match pr with
      | none => false
      | some pr => pr.compliant
  detOk && procOk

/-! ## Art. 11: relationship with other legislation -/

/-- Art. 11(1): an SEA is without prejudice to the EIA Directive: the EIA requirement of a
    project is unaffected by whether its framework plan was assessed. -/
def projectEIARequired (_planAssessed : Bool) (eiaRequired : Bool) : Bool := eiaRequired

/-- Art. 11(2): a coordinated or joint procedure is available where obligations to assess arise
    simultaneously from this Directive and other Union law. -/
def jointProcedureAvailable (seaRequired otherRequired : Bool) : Bool :=
  seaRequired && otherRequired

/-! ## Arts. 12 to 14: dates -/

/-- Art. 14: entry into force on the day of publication (OJ L 197, 21.7.2001). -/
def entryIntoForce : Date := ⟨2001, 7, 21⟩

/-- Art. 13(1): transposition before 21 July 2004 (also the Art. 13(4) date). -/
def transpositionDate : Date := ⟨2004, 7, 21⟩

/-- Art. 13(3): 24 months after the transposition date. -/
def lateAdoptionThreshold : Date := transpositionDate.addMonths 24

/-- Art. 12(3): first Commission report before 21 July 2006. -/
def firstReportDeadline : Date := ⟨2006, 7, 21⟩

/-- Art. 12(3): the n-th evaluation report (n = 0 is the first report), at seven-year
    intervals. -/
def evaluationReportDate (n : Nat) : Date := ⟨2006 + 7 * n, 7, 21⟩

/-- Art. 13(3): the transitional position of a plan. -/
inductive Transition where
  /-- First sentence: first formal preparatory act after the transposition date. -/
  | applies
  /-- Second sentence: earlier act, adoption more than 24 months after; applies unless a
      case-by-case infeasibility decision is made and the public informed. -/
  | appliesUnlessInfeasible
  /-- Earlier act, adoption within 24 months: Art. 4(1) does not apply. -/
  | notApplicable
  deriving DecidableEq, Repr

/-- Art. 13(3): classification by first formal preparatory act and adoption (or submission). -/
def transition (firstAct adoption : Date) : Transition :=
  if transpositionDate ≤ firstAct then .applies
  else if lateAdoptionThreshold < adoption then .appliesUnlessInfeasible
  else .notApplicable

/-- Art. 13(3), second sentence: a Member State decision that the assessment is not feasible. -/
structure InfeasibilityDecision where
  /-- Taken on a case-by-case basis. -/
  caseByCase : Bool
  /-- The public was informed of it. -/
  publicInformed : Bool
  deriving DecidableEq, Repr

/-- Art. 13(3): the obligation of Art. 4(1) applies to the plan. -/
def obligationApplies (firstAct adoption : Date) (dec : Option InfeasibilityDecision) : Bool :=
  match transition firstAct adoption with
  | .applies => true
  | .notApplicable => false
  | .appliesUnlessInfeasible =>
    match dec with
    | none => true
    | some d => !(d.caseByCase && d.publicInformed)

/-! ## Theorems -/

/-- Art. 3(2)(a): a plan in a listed sector framing Annex I or II projects, not small, minor or
    excluded, is in the mandatory route. -/
theorem listedSector_mandatory (p : Plan) (h1 : p.isPlanOrProgramme = true)
    (h2 : p.excluded = false) (h3 : p.sector.listed = true) (h4 : p.framesAnnexProjects = true)
    (h5 : p.smallAreaLocal = false) (h6 : p.minorModification = false) :
    scopeRoute p = .mandatory := by
  simp [scopeRoute, Plan.underArt3_2, h1, h2, h3, h4, h5, h6]

/-- Art. 3(2)(b): a plan requiring a Habitats assessment is in the mandatory route whatever its
    sector, unless small, minor or excluded. -/
theorem habitats_mandatory (p : Plan) (h1 : p.isPlanOrProgramme = true)
    (h2 : p.excluded = false) (h3 : p.habitatsAssessment = true)
    (h5 : p.smallAreaLocal = false) (h6 : p.minorModification = false) :
    scopeRoute p = .mandatory := by
  simp [scopeRoute, Plan.underArt3_2, h1, h2, h3, h5, h6]

/-- Art. 3(1) and (2): a plan in the mandatory route is always assessed, whatever any
    determination says. -/
theorem mandatory_always_assessed (p : Plan) (d : Option Determination)
    (h : scopeRoute p = .mandatory) : outcome p d = .assess := by
  simp [outcome, h]

/-- Art. 3(8) and (9): an excluded plan is never assessed. -/
theorem excluded_never_assessed (p : Plan) (d : Option Determination)
    (h1 : p.isPlanOrProgramme = true) (h2 : p.excluded = true) :
    outcome p d = .excluded := by
  simp [outcome, scopeRoute, h1, h2]

/-- Art. 3(3): a small-area plan under Art. 3(2) is not automatically assessed: it goes to
    screening. -/
theorem smallArea_screening (p : Plan) (h1 : p.isPlanOrProgramme = true)
    (h2 : p.excluded = false) (h3 : p.underArt3_2 = true) (h4 : p.smallAreaLocal = true) :
    scopeRoute p = .screening := by
  simp [scopeRoute, h1, h2, h3, h4]

/-- Art. 3(3) to (5): in the screening route an assessment is required exactly when the
    determination is positive. -/
theorem screening_assess_iff (p : Plan) (d : Determination) (h : scopeRoute p = .screening) :
    outcome p (some d) = .assess ↔ d.likelySignificant = true := by
  cases hd : d.likelySignificant <;> simp [outcome, h, hd]

/-- Art. 3(7): a lawful negative determination is made available to the public with reasons. -/
theorem negative_determination_published (d : Determination) (e : Bool)
    (h : d.lawful e = true) (hn : d.likelySignificant = false) :
    d.madeAvailable = true ∧ d.reasonsGiven = true := by
  cases ha : d.madeAvailable <;> cases hr : d.reasonsGiven <;>
    simp_all [Determination.lawful]

/-- Art. 3(6): a lawful determination was preceded by consulting the Art. 6(3) authorities. -/
theorem determination_consulted (d : Determination) (e : Bool) (h : d.lawful e = true) :
    d.authoritiesConsulted = true := by
  cases ha : d.authoritiesConsulted <;> simp_all [Determination.lawful]

/-- Art. 3(5), second sentence: no lawful determination screens out a plan whose effects are in
    fact likely to be significant, whatever the method (in particular by types). -/
theorem likelySignificant_not_screenedOut (d : Determination) (h : d.lawful true = true) :
    d.likelySignificant = true := by
  cases hl : d.likelySignificant <;> simp_all [Determination.lawful]

/-- Art. 3(4) and (5): a plan in the screening route without a determination is not lawfully
    handled. -/
theorem pending_unlawful (p : Plan) (e : Bool) (pr : Option Procedure)
    (h : scopeRoute p = .screening) : planLawful p none e pr = false := by
  simp [planLawful, outcome, h]

/-- Art. 3(2), Arts. 4 to 9: a mandatory plan is lawful only with a compliant procedure. -/
theorem mandatory_needs_procedure (p : Plan) (d : Option Determination) (e : Bool)
    (h : scopeRoute p = .mandatory) : planLawful p d e none = false := by
  cases d <;> simp [planLawful, outcome, h]

/-- Art. 6(2): a compliant procedure closes the opinion period before adoption. -/
theorem compliant_consulted_before (pr : Procedure) (h : pr.compliant = true) :
    pr.opinionPeriodEnd < pr.adoption := by
  have hc : pr.consultedBeforeAdoption = true := by
    cases hc : pr.consultedBeforeAdoption <;> simp_all [Procedure.compliant]
  simpa [Procedure.consultedBeforeAdoption] using hc

/-- Art. 7(1): in a compliant procedure, every triggered State received the draft and report. -/
theorem triggered_copy_forwarded (pr : Procedure) (h : pr.compliant = true)
    (t : Transboundary) (ht : t ∈ pr.transboundary) (hg : t.triggered = true) :
    t.copyForwarded = true := by
  have hall : pr.transboundary.all Transboundary.compliant = true := by
    cases hc : pr.transboundary.all Transboundary.compliant <;> simp_all [Procedure.compliant]
  have htc : t.compliant = true := by
    simp only [List.all_eq_true] at hall
    exact hall t ht
  cases hf : t.copyForwarded <;> simp_all [Transboundary.compliant]

/-- Art. 5(1): a report lacking the evaluation of alternatives (Annex I(h)) is never complete. -/
theorem report_needs_alternatives (r s : List ReportItem) (h : s.contains .alternatives = false) :
    reportComplete r s = false := by
  simp_all [reportComplete, coreItems]

/-- Art. 11(1): the EIA requirement of a framed project is unchanged by the SEA. -/
theorem sea_without_prejudice (a b : Bool) (e : Bool) :
    projectEIARequired a e = projectEIARequired b e := rfl

/-- Art. 13(3), first sentence: a first formal preparatory act on or after the transposition
    date makes Art. 4(1) apply whatever the adoption date. -/
theorem late_start_applies (firstAct adoption : Date) (h : transpositionDate ≤ firstAct) :
    obligationApplies firstAct adoption none = true := by
  simp [obligationApplies, transition, h]

/-- Art. 13(3): an earlier plan adopted within 24 months escapes Art. 4(1). -/
theorem early_and_timely_exempt (firstAct adoption : Date) (h1 : firstAct < transpositionDate)
    (h2 : adoption ≤ lateAdoptionThreshold) (dec : Option InfeasibilityDecision) :
    obligationApplies firstAct adoption dec = false := by
  have n1 : ¬ (transpositionDate ≤ firstAct) := fun h' =>
    Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h1 h')
  have n2 : ¬ (lateAdoptionThreshold < adoption) := fun h' =>
    Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h' h2)
  simp [obligationApplies, transition, n1, n2]

/-- Art. 13(3), second sentence: an infeasibility decision of which the public was not informed
    does not lift the obligation. -/
theorem uninformed_infeasibility_ineffective (firstAct adoption : Date) (c : Bool)
    (h1 : firstAct < transpositionDate) (h2 : lateAdoptionThreshold < adoption) :
    obligationApplies firstAct adoption (some ⟨c, false⟩) = true := by
  have n1 : ¬ (transpositionDate ≤ firstAct) := fun h' =>
    Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h1 h')
  simp [obligationApplies, transition, n1, h2]

/-- Art. 15 of 32001L0042: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art15Addressees : List String := ["Member States"]

end EuLaw.Environment.StrategicAssessment

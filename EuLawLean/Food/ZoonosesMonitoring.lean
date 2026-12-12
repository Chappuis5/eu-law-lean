import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Food.Zoonoses
import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Zoonoses Monitoring Directive 2003/99/EC

Directive 2003/99/EC of the European Parliament and of the Council of 17 November 2003 on the
monitoring of zoonoses and zoonotic agents, amending Council Decision 90/424/EEC and repealing
Council Directive 92/117/EEC (OJ L 325, 12.12.2003, p. 31),
ELI <http://data.europa.eu/eli/dir/2003/99/oj>.

Version used: consolidated version 02003L0099-20130701, retrieved from CELLAR. It includes the
four amending acts CELLAR records, all earlier than that version: Directive 2006/104/EC
(Bulgaria and Romania, Art. 9(1)), Regulation (EC) No 219/2009 (regulatory procedure with
scrutiny, Arts. 4(4), 5(1), 11 and 12(3), (4)), Council Decision 2009/470/EC (Art. 16, which
amended Decision 90/424/EEC, deleted) and Directive 2013/20/EU (Croatia, Art. 9(1)). CELLAR
records no later amending act, so the version used is the text in force. Implementing acts
adopted under Arts. 7(3) and 9(1) (for instance on the monitoring of antimicrobial resistance)
do not amend the Directive and were not read; none is modelled. Pending proposals were not
checked against their text; none is modelled.

Checked figures and rules:
* Art. 1(1), (2): purpose and the four matters covered (monitoring of zoonoses and agents,
  monitoring of related antimicrobial resistance, investigation of food-borne outbreaks,
  exchange of information).
* Art. 2(2)(d): a food-borne outbreak is two or more human cases of the same disease or
  infection, or more cases than expected, linked or probably linked to the same food source.
* Art. 3(2): competent authorities designated and notified; with more than one, a contact point
  notified and cooperation ensured (the same rule as Art. 3(1)(a) of Regulation 2160/2003,
  reused). Art. 3(3): five cooperation partners. Art. 3(4): training.
* Art. 4(2): monitoring at primary production and/or other stages, including food and feed.
  Art. 4(3) and Annex I: the eight Part A zoonoses are always monitored; the sixteen named
  Part B zoonoses (five viral, seven bacterial, four parasitic) and the open point B.4 only
  where the epidemiological situation warrants it. Art. 4(4): Annex I amended by the urgency
  procedure of Art. 12(4). Art. 4(5): six matters that detailed rules may specify. Art. 4(6):
  priority to Part A.
* Art. 5 and Annex III: coordinated monitoring programmes when routine data are insufficient,
  by the regulatory procedure with scrutiny, with the eleven characteristics of Annex III;
  Art. 5(2): reference to the populations of Annex I to Regulation 2160/2003 (reused).
* Art. 6(1): food business operators keep results, preserve isolates for the period set by the
  competent authority and communicate them on request.
* Art. 7(1) and Annex II: antimicrobial resistance monitoring of zoonotic agents and, in so far
  as they threaten public health, other agents; the seven items of Part A; Part B: Salmonella
  spp., Campylobacter jejuni and C. coli from cattle, pigs and poultry and food of animal origin
  derived from them. Art. 7(3): detailed rules "shall" be laid down by the regulatory procedure.
* Art. 8(1): preservation of the foodstuff when the operator informs the authority under
  Art. 19(3) of Regulation 178/2002 (reused). Art. 8(2): investigation contents and the summary
  report with the Annex IV Part E information.
* Art. 9(1): annual report to the Commission by the end of May on the previous year; Bulgaria
  and Romania first by the end of May 2008, Croatia by the end of May 2014. Art. 9(2): EFSA
  publishes the summary report by the end of November. Annex IV Parts A to E.
* Art. 10(3): national reference laboratories for each field where a Community reference
  laboratory has been established.
* Arts. 4(4), 5(1), 11 and 12: which procedure applies to which measure; Art. 12(2): the period
  of Art. 5(6) of Decision 1999/468/EC is three months. Art. 13: EFSA consulted before amending
  Annexes I or II or establishing a coordinated programme.
* Art. 14(1): transposition by 12 April 2004, application by 12 June 2004. Art. 15: Directive
  92/117/EEC repealed from 12 June 2004; national measures under it survive until the
  corresponding programmes are approved under Art. 5 of Regulation 2160/2003. Art. 16 deleted.
  Art. 17: in force on the day of publication, 12 December 2003.

Assumptions:
* Art. 2(2)(d): the facts describe cases of one disease or infection; the link to the same food
  source is required in both limbs, and a single case counts under the second limb when the
  expected number is zero.
* Art. 4(3), Annex I, Part B, point 4: an unlisted zoonotic agent falls under "other zoonoses
  and zoonotic agents" and is monitored only where the situation warrants it.
* Art. 8(1): the operator "provides information pursuant to Article 19(3)" exactly when the
  Art. 19(3) trigger of `GeneralFoodLaw.duties` (food that may be injurious) holds.
* Art. 9(1): "by the end of May" is read as 31 May, a fixed date to which the extension of
  Art. 3(4) of Regulation 1182/71 for periods is not applied. The text fixes a first report only
  for Bulgaria, Romania and Croatia; for the other Member States the first data year is taken
  as 2004, the year from which the Directive applies (Art. 14(1)).
* Art. 9(2): the EFSA summary of the reports received in year `y` is due by 30 November of `y`.
* Art. 12: the references to Decision 1999/468/EC are kept as written; their translation by
  Art. 13 of Regulation 182/2011 is not modelled.
-/

namespace EuLaw.Food.ZoonosesMonitoring

open EuLaw.Time EuLaw.Institutions

/-! ## Art. 1: subject matter -/

/-- Art. 1(2)(a) to (d): the matters the Directive covers. -/
inductive Matter where
  | monitoringZoonoses | monitoringResistance | outbreakInvestigation | informationExchange
  deriving DecidableEq, Repr

/-- Art. 1(2): the four matters covered. -/
def matters : List Matter :=
  [.monitoringZoonoses, .monitoringResistance, .outbreakInvestigation, .informationExchange]

/-- Art. 1(2): every matter is covered. -/
theorem matters_complete (m : Matter) : m ∈ matters := by
  cases m <;> decide

/-! ## Art. 2(2)(d): food-borne outbreak -/

/-- Art. 2(2)(d): how the cases relate to a food source. -/
inductive FoodLink where
  | linked | probablyLinked | notLinked
  deriving DecidableEq, Repr

/-- Art. 2(2)(d): the facts about human cases of one disease or infection. -/
structure CaseFacts where
  /-- Observed human cases. -/
  cases : Nat
  /-- Expected number of cases. -/
  expected : Nat
  /-- Link of the cases to the same food source. -/
  link : FoodLink
  deriving DecidableEq, Repr

/-- Art. 2(2)(d): a food-borne outbreak (two or more cases, or more than expected, linked or
    probably linked to the same food source). -/
def isOutbreak (f : CaseFacts) : Bool :=
  (decide (2 ≤ f.cases) || decide (f.expected < f.cases)) && f.link != .notLinked

/-- Art. 2(2)(d): no outbreak without a (probable) link to the same food source. -/
theorem notLinked_no_outbreak (f : CaseFacts) (h : f.link = .notLinked) : isOutbreak f = false := by
  simp [isOutbreak, h]

/-- Art. 2(2)(d): no outbreak without any case. -/
theorem zero_cases_no_outbreak (f : CaseFacts) (h : f.cases = 0) : isOutbreak f = false := by
  simp [isOutbreak, h]

/-- Art. 2(2)(d): two linked cases always make an outbreak, whatever was expected. -/
theorem two_linked_outbreak (f : CaseFacts) (h : 2 ≤ f.cases) (hl : f.link ≠ .notLinked) :
    isOutbreak f = true := by
  simp [isOutbreak, h, hl]

/-- Art. 2(2)(d): more cases never undo an outbreak. -/
theorem isOutbreak_mono (f : CaseFacts) (n : Nat) (h : isOutbreak f = true) :
    isOutbreak { f with cases := f.cases + n } = true := by
  simp only [isOutbreak, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨?_, h.2⟩
  omega

/-- Art. 2(2)(d), second limb: a single case counts when none was expected (non-vacuity of
    the second limb). -/
theorem single_unexpected_case : isOutbreak ⟨1, 0, .probablyLinked⟩ = true := by decide

/-! ## Art. 3: competent authorities -/

/-- Art. 3(2): the designation of competent authorities by a Member State. -/
structure Designation where
  /-- Number of competent authorities designated. -/
  authorities : Nat
  /-- The Commission was notified of the designation. -/
  notified : Bool
  /-- Art. 3(2)(a): the Commission was notified of the contact point. -/
  contactPointNotified : Bool
  /-- Art. 3(2)(b): the authorities' cooperation is ensured. -/
  cooperationEnsured : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2): at least one authority designated and notified; with more than one, contact
    point and cooperation (Art. 3(1)(a) of Regulation 2160/2003 states the same rule). -/
def Designation.compliant (d : Designation) : Bool :=
  decide (1 ≤ d.authorities) && d.notified &&
    (!Zoonoses.contactPointNeeded d.authorities || (d.contactPointNotified && d.cooperationEnsured))

/-- Art. 3(2): a single authority needs no contact point. -/
theorem single_authority_no_contact_point (d : Designation) (h1 : d.authorities = 1)
    (hn : d.notified = true) : d.compliant = true := by
  simp [Designation.compliant, Zoonoses.contactPointNeeded, h1, hn]

/-- Art. 3(2)(a): several authorities without a contact point are not compliant. -/
theorem several_need_contact_point (d : Designation) (h : 2 ≤ d.authorities)
    (hc : d.contactPointNotified = false) : d.compliant = false := by
  simp [Designation.compliant, Zoonoses.contactPointNeeded, hc]
  omega

/-- Art. 3(3)(a) to (e): the authorities the competent authority cooperates with. -/
inductive Partner where
  | animalHealth | feed | foodHygiene | communicableDiseaseNetwork | otherConcerned
  deriving DecidableEq, Repr

/-- Art. 3(3): the five cooperation partners. -/
def partners : List Partner :=
  [.animalHealth, .feed, .foodHygiene, .communicableDiseaseNetwork, .otherConcerned]

/-- Art. 3(3): five partners. -/
theorem partners_length : partners.length = 5 := rfl

/-- Art. 3(3), (4): the Member State's set-up: cooperation established with each partner and
    training of the officials (qualitative inputs). -/
structure Organisation where
  designation : Designation
  cooperatingWith : List Partner
  /-- Art. 3(4): suitable initial and ongoing training. -/
  officialsTrained : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2) to (4): the organisation complies. -/
def Organisation.compliant (o : Organisation) : Bool :=
  o.designation.compliant && partners.all (· ∈ o.cooperatingWith) && o.officialsTrained

/-! ## Art. 4 and Annex I: zoonoses and zoonotic agents to be monitored -/

/-- Annex I: the zoonoses and zoonotic agents (Part A, Part B points 1 to 3, and point 4
    "other zoonoses and zoonotic agents"). -/
inductive Agent where
  -- Part A
  | brucellosis | campylobacteriosis | echinococcosis | listeriosis | salmonellosis
  | trichinellosis | tuberculosisBovis | verotoxigenicEColi
  -- Part B, point 1 (viral)
  | calicivirus | hepatitisA | influenza | rabies | arthropodBorneViruses
  -- Part B, point 2 (bacterial)
  | borreliosis | botulism | leptospirosis | psittacosis | tuberculosisOther | vibriosis
  | yersiniosis
  -- Part B, point 3 (parasitic)
  | anisakiasis | cryptosporidiosis | cysticercosis | toxoplasmosis
  -- Part B, point 4
  | other (name : String)
  deriving DecidableEq, Repr

/-- Annex I: the part and point an agent belongs to. -/
inductive AnnexIPoint where
  | partA | viral | bacterial | parasitic | otherB
  deriving DecidableEq, Repr

/-- Annex I: where each agent is listed. -/
def Agent.point : Agent → AnnexIPoint
  | .brucellosis | .campylobacteriosis | .echinococcosis | .listeriosis | .salmonellosis
  | .trichinellosis | .tuberculosisBovis | .verotoxigenicEColi => .partA
  | .calicivirus | .hepatitisA | .influenza | .rabies | .arthropodBorneViruses => .viral
  | .borreliosis | .botulism | .leptospirosis | .psittacosis | .tuberculosisOther | .vibriosis
  | .yersiniosis => .bacterial
  | .anisakiasis | .cryptosporidiosis | .cysticercosis | .toxoplasmosis => .parasitic
  | .other _ => .otherB

/-- Annex I, Part A. -/
def Agent.inPartA (a : Agent) : Bool := a.point == .partA

/-- Annex I, Part A: the eight zoonoses always monitored. -/
def partA : List Agent :=
  [.brucellosis, .campylobacteriosis, .echinococcosis, .listeriosis, .salmonellosis,
   .trichinellosis, .tuberculosisBovis, .verotoxigenicEColi]

/-- Annex I, Part B, points 1 to 3: the named zoonoses monitored according to the
    epidemiological situation. -/
def partBNamed : List Agent :=
  [.calicivirus, .hepatitisA, .influenza, .rabies, .arthropodBorneViruses,
   .borreliosis, .botulism, .leptospirosis, .psittacosis, .tuberculosisOther, .vibriosis,
   .yersiniosis, .anisakiasis, .cryptosporidiosis, .cysticercosis, .toxoplasmosis]

/-- Annex I: eight Part A and sixteen named Part B entries. -/
theorem annexI_counts : partA.length = 8 ∧ partBNamed.length = 16 := ⟨rfl, rfl⟩

/-- Annex I, Part A: the list is exactly the agents classified in Part A. -/
theorem partA_iff (a : Agent) : a ∈ partA ↔ a.inPartA = true := by
  cases a <;> simp [partA, Agent.inPartA, Agent.point]

/-- Art. 4(3): whether an agent must be monitored, given whether the epidemiological situation
    in the Member State warrants it. -/
def mustMonitor (a : Agent) (situationWarrants : Bool) : Bool :=
  a.inPartA || situationWarrants

/-- Art. 4(3), first sentence: Part A is always monitored. -/
theorem partA_always (a : Agent) (h : a.inPartA = true) (w : Bool) : mustMonitor a w = true := by
  simp [mustMonitor, h]

/-- Art. 4(3), second sentence: a Part B agent is monitored only where the situation warrants
    it (counterexample to "every listed zoonosis is always monitored"). -/
theorem partB_conditional : mustMonitor .rabies false = false ∧ mustMonitor .rabies true = true :=
  ⟨rfl, rfl⟩

/-- Art. 4(3): the duty is monotone in the epidemiological situation. -/
theorem mustMonitor_mono (a : Agent) (_h : mustMonitor a false = true) : mustMonitor a true = true := by
  simp [mustMonitor]

/-- Art. 4(2): the stages of the food chain where monitoring takes place. -/
inductive Stage where
  | primaryProduction | otherStage | foodAndFeed
  deriving DecidableEq, Repr

/-- Art. 4(2): monitoring at one or more stages ("and/or"); an empty choice does not comply. -/
def stagesValid (s : List Stage) : Bool := !s.isEmpty

/-- Art. 4(5)(a) to (f): what detailed monitoring rules may specify. -/
inductive DetailedRuleItem where
  | populations | dataNature | caseDefinitions | samplingSchemes | laboratoryMethods
  | reportingFrequency
  deriving DecidableEq, Repr

/-- Art. 4(5): the six items. -/
def detailedRuleItems : List DetailedRuleItem :=
  [.populations, .dataNature, .caseDefinitions, .samplingSchemes, .laboratoryMethods,
   .reportingFrequency]

/-- Art. 4(5): six items. -/
theorem detailedRuleItems_length : detailedRuleItems.length = 6 := rfl

/-- Art. 4(6): the Commission gives priority to Part A when proposing detailed rules: the
    order of priority between two agents (`true` when `a` comes first). -/
def priorityOver (a b : Agent) : Bool := a.inPartA && !b.inPartA

/-! ## Arts. 4(4), 5(1), 11, 12 and 13: procedures and EFSA consultation -/

/-- Art. 12(2) to (4): the committee procedures. -/
inductive Procedure where
  /-- Art. 12(2): regulatory procedure (Arts. 5 and 7 of Decision 1999/468/EC). -/
  | regulatory
  /-- Art. 12(3): regulatory procedure with scrutiny (Art. 5a(1) to (4)). -/
  | withScrutiny
  /-- Art. 12(4): regulatory procedure with scrutiny, urgency (Art. 5a(1), (2), (4), (6)). -/
  | urgency
  deriving DecidableEq, Repr

/-- Arts. 4 to 11: the Commission measures the Directive provides for. -/
inductive Measure where
  /-- Art. 4(4). -/
  | amendAnnexI
  /-- Art. 4(5). -/
  | detailedMonitoringRules
  /-- Art. 5(1). -/
  | coordinatedProgramme
  /-- Art. 6(2). -/
  | operatorRules
  /-- Art. 7(3). -/
  | resistanceRules
  /-- Art. 8(3). -/
  | outbreakRules
  /-- Art. 9(1), fourth subparagraph. -/
  | reportAssessmentRules
  /-- Art. 10(1). -/
  | designateCommunityLab
  /-- Art. 10(2). -/
  | communityLabTasks
  /-- Art. 10(4). -/
  | nationalLabTasks
  /-- Art. 11, first paragraph (Annex II). -/
  | amendAnnexII
  /-- Art. 11, first paragraph (Annexes III and IV). -/
  | amendAnnexIIIorIV
  /-- Art. 11, second paragraph. -/
  | transitionalGeneralScope
  /-- Art. 11, third paragraph. -/
  | otherImplementing
  deriving DecidableEq, Repr

/-- Arts. 4(4), 4(5), 5(1), 6(2), 7(3), 8(3), 9(1), 10, 11: the procedure for each measure. -/
def Measure.procedure : Measure → Procedure
  | .amendAnnexI => .urgency
  | .coordinatedProgramme | .amendAnnexII | .amendAnnexIIIorIV | .transitionalGeneralScope =>
    .withScrutiny
  | _ => .regulatory

/-- Arts. 7(3) and 10(2): the measures the Commission "shall" adopt (the others "may"). -/
def Measure.mandatory : Measure → Bool
  | .resistanceRules | .communityLabTasks => true
  | _ => false

/-- Art. 13: EFSA must be consulted in particular before amending Annexes I or II or
    establishing a coordinated programme; otherwise when the matter could have a significant
    impact on public health. -/
def efsaConsultationRequired (m : Measure) (significantImpact : Bool) : Bool :=
  match m with
  | .amendAnnexI | .amendAnnexII | .coordinatedProgramme => true
  | _ => significantImpact

/-- Art. 12(2), second subparagraph: the period of Art. 5(6) of Decision 1999/468/EC, in
    months. -/
def councilPeriodMonths : Nat := 3

/-- Arts. 4(4), 5(1), 11: every measure amending non-essential elements goes through
    scrutiny, urgent or not. -/
theorem annex_amendments_scrutiny :
    Measure.amendAnnexI.procedure ≠ .regulatory ∧ Measure.amendAnnexII.procedure ≠ .regulatory ∧
    Measure.amendAnnexIIIorIV.procedure ≠ .regulatory ∧
    Measure.coordinatedProgramme.procedure ≠ .regulatory := by decide

/-- Art. 13: consultation is never optional for the Annex I and II amendments. -/
theorem efsa_annexI (b : Bool) : efsaConsultationRequired .amendAnnexI b = true := rfl

/-! ## Art. 5 and Annex III: coordinated monitoring programmes -/

/-- Annex III: the characteristics a coordinated monitoring programme must define. -/
inductive Characteristic where
  | purpose | duration | geographicalArea | zoonosesConcerned | sampleTypes | minimumSampling
  | laboratoryMethods | authorityTasks | resources | costsAndCoverage | reportingMethodAndTime
  deriving DecidableEq, Repr

/-- Annex III: the eleven characteristics. -/
def characteristics : List Characteristic :=
  [.purpose, .duration, .geographicalArea, .zoonosesConcerned, .sampleTypes, .minimumSampling,
   .laboratoryMethods, .authorityTasks, .resources, .costsAndCoverage, .reportingMethodAndTime]

/-- Annex III: eleven characteristics. -/
theorem characteristics_length : characteristics.length = 11 := rfl

/-- Art. 5(1), (2) and Annex III: a proposed coordinated programme. -/
structure Programme where
  /-- Art. 5(1): data from routine monitoring under Art. 4 are not sufficient. -/
  routineInsufficient : Bool
  /-- Art. 13: EFSA was consulted. -/
  efsaConsulted : Bool
  /-- Art. 5(1): the procedure used. -/
  procedure : Procedure
  /-- Annex III: the characteristics defined. -/
  defined : List Characteristic
  /-- Art. 5(2): the populations of Annex I to Regulation 2160/2003 referred to. -/
  populations : List Zoonoses.Population
  deriving DecidableEq, Repr

/-- Art. 5(1), (3), Art. 13 and Annex III: a coordinated programme is lawfully established. -/
def Programme.lawful (p : Programme) : Bool :=
  p.routineInsufficient && p.efsaConsulted && p.procedure == .withScrutiny &&
    characteristics.all (· ∈ p.defined)

/-- Art. 5(1): no programme where routine monitoring already gives sufficient data. -/
theorem programme_needs_insufficiency (p : Programme) (h : p.routineInsufficient = false) :
    p.lawful = false := by
  simp [Programme.lawful, h]

/-- Annex III: a programme missing its cost estimate is not lawful. -/
theorem programme_needs_costs (p : Programme) (h : Characteristic.costsAndCoverage ∉ p.defined) :
    p.lawful = false := by
  simp only [Programme.lawful, Bool.and_eq_false_iff]
  right
  simp only [List.all_eq_false]
  exact ⟨.costsAndCoverage, by simp [characteristics], by simp [h]⟩

/-! ## Art. 6: food business operators -/

/-- Art. 6(1): what an operator did with its own examination for a monitored zoonosis. -/
structure OperatorExamination where
  resultsKept : Bool
  /-- Days the relevant isolate was preserved. -/
  isolateKeptDays : Nat
  /-- Period specified by the competent authority, in days. -/
  periodDays : Nat
  /-- The competent authority requested results or isolates. -/
  requested : Bool
  /-- Results or isolates were communicated. -/
  communicated : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1)(a), (b): the operator complies. -/
def OperatorExamination.compliant (e : OperatorExamination) : Bool :=
  e.resultsKept && decide (e.periodDays ≤ e.isolateKeptDays) && (!e.requested || e.communicated)

/-- Art. 6(1)(b): without a request there is no duty to communicate. -/
theorem no_request_no_communication (e : OperatorExamination) (h1 : e.resultsKept = true)
    (h2 : e.periodDays ≤ e.isolateKeptDays) (h3 : e.requested = false) : e.compliant = true := by
  simp [OperatorExamination.compliant, h1, h2, h3]

/-! ## Art. 7 and Annex II: antimicrobial resistance -/

/-- Art. 7(1) and Annex II, Part B: the bacteria concerned. -/
inductive Bacterium where
  | salmonella | campylobacterJejuni | campylobacterColi
  /-- Any other agent, with whether it is zoonotic and whether it presents a threat to public
      health. -/
  | other (zoonotic : Bool) (publicHealthThreat : Bool)
  deriving DecidableEq, Repr

/-- Art. 7(1): the agents whose resistance is monitored: zoonotic agents and, in so far as
    they present a threat to public health, other agents. -/
def Bacterium.inScope : Bacterium → Bool
  | .other z t => z || t
  | _ => true

/-- Annex II, Part B: the animal species. -/
inductive Species where
  | cattle | pigs | poultry | otherSpecies
  deriving DecidableEq, Repr

/-- Annex II, Part B: the origin of an isolate. -/
inductive Origin where
  | animal (s : Species)
  | foodOfAnimalOrigin (s : Species)
  deriving DecidableEq, Repr

/-- Annex II, Part B: the species named. -/
def Species.named : Species → Bool
  | .otherSpecies => false
  | _ => true

/-- Annex II, Part B: a representative number of isolates must be covered. -/
def representativeIsolatesRequired (b : Bacterium) (o : Origin) : Bool :=
  let bOk := match b with
    | .salmonella | .campylobacterJejuni | .campylobacterColi => true
    | .other _ _ => false
  let s := match o with
    | .animal s | .foodOfAnimalOrigin s => s
  bOk && s.named

/-- Annex II, Part B: Salmonella from pork is always covered. -/
theorem salmonella_pork : representativeIsolatesRequired .salmonella (.foodOfAnimalOrigin .pigs) = true :=
  rfl

/-- Annex II, Part B: a bacterium outside the three named is never required by Part B, even
    when it is zoonotic (it stays in scope under Art. 7(1)). -/
theorem other_not_partB (z t : Bool) (o : Origin) :
    representativeIsolatesRequired (.other z t) o = false := by
  cases o <;> rfl

/-- Annex II, Part B is within the scope of Art. 7(1). -/
theorem partB_in_scope (b : Bacterium) (o : Origin) (h : representativeIsolatesRequired b o = true) :
    b.inScope = true := by
  cases b <;> simp_all [representativeIsolatesRequired, Bacterium.inScope]

/-- Annex II, Part A, points 1 to 7: the information the system provides. -/
inductive ResistanceInfo where
  | animalSpecies | bacterialSpecies | samplingStrategy | antimicrobials | detectionMethod
  | identificationMethod | dataCollectionMethod
  deriving DecidableEq, Repr

/-- Annex II, Part A: the seven items. -/
def resistanceInfo : List ResistanceInfo :=
  [.animalSpecies, .bacterialSpecies, .samplingStrategy, .antimicrobials, .detectionMethod,
   .identificationMethod, .dataCollectionMethod]

/-- Annex II, Part A: seven items. -/
theorem resistanceInfo_length : resistanceInfo.length = 7 := rfl

/-- Annex II, Part A: a monitoring system provides every item. -/
def resistanceSystemComplete (provided : List ResistanceInfo) : Bool :=
  resistanceInfo.all (· ∈ provided)

/-! ## Art. 8 and Annex IV, Part E: food-borne outbreaks -/

/-- Art. 8(1): the foodstuff (or a sample) is preserved when the operator informs the
    authority under Art. 19(3) of Regulation 178/2002. -/
def preservationRequired (f : GeneralFoodLaw.RecallFacts) : Bool := f.mayBeInjurious

/-- Art. 8(1) with Art. 19(3) of Regulation 178/2002: preservation always comes with the
    operator's duty to inform the authority. -/
theorem preservation_with_information (f : GeneralFoodLaw.RecallFacts)
    (h : preservationRequired f = true) : (GeneralFoodLaw.duties f).informAuthority = true :=
  GeneralFoodLaw.injurious_inform f h

/-- Art. 8(2): the content of an investigation. -/
structure Investigation where
  epidemiologicalProfile : Bool
  implicatedFoodstuffs : Bool
  potentialCauses : Bool
  /-- With the authorities of Art. 1 of Decision 2119/98/EC. -/
  withHealthAuthorities : Bool
  deriving DecidableEq, Repr

/-- Art. 8(2): the investigation provides the three data and is done in cooperation. -/
def Investigation.adequate (i : Investigation) : Bool :=
  i.epidemiologicalProfile && i.implicatedFoodstuffs && i.potentialCauses && i.withHealthAuthorities

/-- Annex IV, Part E(c): the causative agent. -/
inductive Causative where
  | identified (a : Agent)
  /-- Not identified, with whether the reason is stated. -/
  | unidentified (reasonStated : Bool)
  deriving DecidableEq, Repr

/-- Annex IV, Part E: the yearly outbreak data. -/
structure OutbreakData where
  /-- (a) total number of outbreaks over the year. -/
  outbreaks : Nat
  /-- (b) human deaths. -/
  deaths : Nat
  /-- (b) human illnesses. -/
  illnesses : Nat
  /-- (c) causative agents, one per outbreak. -/
  agents : List Causative
  /-- (d), (e), (f): foodstuffs and vehicles, type of place, contributory factors given. -/
  foodstuffs : Bool
  placeType : Bool
  contributoryFactors : Bool
  deriving DecidableEq, Repr

/-- Annex IV, Part E(c): an agent entry is complete when identified, or the reason why it
    could not be is stated. -/
def Causative.complete : Causative → Bool
  | .identified _ => true
  | .unidentified r => r

/-- Annex IV, Part E: the outbreak data are complete. -/
def OutbreakData.complete (d : OutbreakData) : Bool :=
  d.agents.length == d.outbreaks && d.agents.all Causative.complete && d.foodstuffs &&
    d.placeType && d.contributoryFactors

/-- Annex IV, Part E(c): an unidentified agent without a reason makes the data incomplete. -/
theorem unexplained_unidentified (d : OutbreakData) (h : Causative.unidentified false ∈ d.agents) :
    d.complete = false := by
  have hall : d.agents.all Causative.complete = false := by
    simp only [List.all_eq_false]
    exact ⟨_, h, by simp [Causative.complete]⟩
  simp [OutbreakData.complete, hall]

/-! ## Art. 9 and Annex IV: reports -/

/-- Art. 9(1), second subparagraph: the first data year (Bulgaria and Romania: first report by
    the end of May 2008; Croatia: by the end of May 2014; others: see Assumptions). -/
def firstDataYear : MemberState → Nat
  | .bulgaria | .romania => 2007
  | .croatia => 2013
  | _ => 2004

/-- Art. 9(1): whether a report on the given data year is owed. -/
def reportOwed (ms : MemberState) (dataYear : Nat) : Bool := decide (firstDataYear ms ≤ dataYear)

/-- Art. 9(1): the annual report on the data of `dataYear` is due by the end of May of the next
    year. -/
def annualReportDue (dataYear : Nat) : Date := ⟨dataYear + 1, 5, 31⟩

/-- Art. 9(2): EFSA publishes the summary report on the reports received in `year` by the end
    of November. -/
def efsaSummaryDue (year : Nat) : Date := ⟨year, 11, 30⟩

/-- Art. 9(1): the first reports of Bulgaria, Romania and Croatia. -/
theorem first_reports :
    annualReportDue (firstDataYear .bulgaria) = ⟨2008, 5, 31⟩ ∧
    annualReportDue (firstDataYear .romania) = ⟨2008, 5, 31⟩ ∧
    annualReportDue (firstDataYear .croatia) = ⟨2014, 5, 31⟩ := ⟨rfl, rfl, rfl⟩

/-- Helper for Art. 9: 31 May is a valid date. -/
theorem may31_valid (y : Nat) (hy : 1 ≤ y) : (⟨y, 5, 31⟩ : Date).Valid := by
  refine ⟨hy, ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth]

/-- Helper for Art. 9: 30 November is a valid date. -/
theorem nov30_valid (y : Nat) (hy : 1 ≤ y) : (⟨y, 11, 30⟩ : Date).Valid := by
  refine ⟨hy, ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth]

/-- Helper for Art. 9: 31 December is a valid date. -/
theorem dec31_valid (y : Nat) (hy : 1 ≤ y) : (⟨y, 12, 31⟩ : Date).Valid := by
  refine ⟨hy, ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth]

/-- Art. 9(1), (2): the national report is due before EFSA's summary of the same year. -/
theorem report_before_summary (y : Nat) : annualReportDue y < efsaSummaryDue (y + 1) :=
  Date.toDays_lt_of_key_lt (may31_valid (y + 1) (by omega)) (nov30_valid (y + 1) (by omega))
    (by simp only [annualReportDue, efsaSummaryDue, Date.key]; omega)

/-- Art. 9(1): the report is due after the end of the data year it covers. -/
theorem data_year_before_report (y : Nat) (hy : 1 ≤ y) : (⟨y, 12, 31⟩ : Date) < annualReportDue y :=
  Date.toDays_lt_of_key_lt (dec31_valid y hy) (may31_valid (y + 1) (by omega))
    (by simp only [annualReportDue, Date.key]; omega)

/-- Art. 9(1): successive reports are due in successive years. -/
theorem annualReportDue_mono {a b : Nat} (h : a < b) : annualReportDue a < annualReportDue b :=
  Date.toDays_lt_of_key_lt (may31_valid (a + 1) (by omega)) (may31_valid (b + 1) (by omega))
    (by simp only [annualReportDue, Date.key]; omega)

/-- Art. 9(1): once owed, a report stays owed for every later year. -/
theorem reportOwed_mono (ms : MemberState) {a b : Nat} (h : a ≤ b) (ha : reportOwed ms a = true) :
    reportOwed ms b = true := by
  simp only [reportOwed, decide_eq_true_eq] at ha ⊢
  omega

/-- Annex IV, Part A: the initial description is given in the first report; later only
    changes are reported. -/
def partARequired (firstReport changed : Bool) : Bool := firstReport || changed

/-- Annex IV, Part D: a result line (epidemiological units investigated and positives). -/
structure ResultLine where
  investigated : Nat
  positives : Nat
  deriving DecidableEq, Repr

/-- Annex IV, Part D: positives cannot exceed the units investigated. -/
def ResultLine.wellFormed (r : ResultLine) : Bool := decide (r.positives ≤ r.investigated)

/-- Annex IV, Part D: the share of positive units, in basis points (0 when none was
    investigated). -/
def ResultLine.prevalenceBps (r : ResultLine) : Nat :=
  if r.investigated = 0 then 0 else r.positives * 10000 / r.investigated

/-- Annex IV, Part D: the share of a well-formed line is at most 100 %. -/
theorem prevalence_le (r : ResultLine) (h : r.wellFormed = true) : r.prevalenceBps ≤ 10000 := by
  simp only [ResultLine.wellFormed, decide_eq_true_eq] at h
  unfold ResultLine.prevalenceBps
  split
  · omega
  · apply Nat.div_le_of_le_mul
    exact Nat.mul_le_mul_right 10000 h

/-! ## Art. 10: reference laboratories -/

/-- Art. 10(1): the fields of the reference laboratories. -/
inductive LabField where
  | agent (a : Agent)
  | resistance
  deriving DecidableEq, Repr

/-- Art. 10(3): a Member State's national reference laboratories. -/
structure NationalLabs where
  designated : List LabField
  commissionInformed : Bool
  deriving DecidableEq, Repr

/-- Art. 10(3): every field with a Community reference laboratory has a national one, and the
    Commission is informed. -/
def NationalLabs.compliant (communityFields : List LabField) (n : NationalLabs) : Bool :=
  communityFields.all (· ∈ n.designated) && (communityFields.isEmpty || n.commissionInformed)

/-- Art. 10(3): without any Community reference laboratory there is no duty. -/
theorem no_community_lab (n : NationalLabs) : NationalLabs.compliant [] n = true := by
  simp [NationalLabs.compliant]

/-- Art. 10(3): a missing national laboratory in a Community field breaks compliance. -/
theorem missing_lab (fs : List LabField) (f : LabField) (hf : f ∈ fs) (n : NationalLabs)
    (h : f ∉ n.designated) : NationalLabs.compliant fs n = false := by
  simp only [NationalLabs.compliant, Bool.and_eq_false_iff]
  left
  simp only [List.all_eq_false]
  exact ⟨f, hf, by simp [h]⟩

/-! ## Arts. 14, 15 and 17: dates -/

/-- Art. 17 and OJ L 325, 12.12.2003: publication. -/
def published : Date := ⟨2003, 12, 12⟩

/-- Art. 17: entry into force on the day of publication. -/
def entryIntoForce : Date := OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 14(1), first subparagraph: transposition deadline. -/
def transposition : Date := ⟨2004, 4, 12⟩

/-- Art. 14(1), second subparagraph: application of the national measures. -/
def application : Date := ⟨2004, 6, 12⟩

/-- Art. 15, first paragraph: repeal of Directive 92/117/EEC. -/
def repeal92_117 : Date := ⟨2004, 6, 12⟩

/-- Art. 17: in force on 12 December 2003. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2003, 12, 12⟩ := rfl

/-- Arts. 14, 15, 17: entry into force, transposition, application and repeal in order; the
    repeal coincides with the application. -/
theorem dates_in_order :
    entryIntoForce < transposition ∧ transposition < application ∧ repeal92_117 = application := by
  decide

/-- Art. 15, second paragraph: a national measure under Art. 8(1) or 10(1) of Directive
    92/117/EEC, or a plan approved under its Art. 8(3), stays in force until the corresponding
    programme is approved under Art. 5 of Regulation 2160/2003. -/
def oldMeasureInForce (programmeApproved : Option Date) (d : Date) : Bool :=
  match programmeApproved with
  | none => true
  | some a => decide (d < a)

/-- Art. 15: once the programme is approved, the old measure lapses for good. -/
theorem oldMeasure_lapses (a d : Date) (h : a ≤ d) : oldMeasureInForce (some a) d = false := by
  simp only [oldMeasureInForce, decide_eq_false_iff_not]
  intro hlt
  exact absurd (Nat.lt_of_lt_of_le hlt h) (Nat.lt_irrefl _)

/-- Art. 18 of 32003L0099: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art18Addressees : List String := ["Member States"]

end EuLaw.Food.ZoonosesMonitoring

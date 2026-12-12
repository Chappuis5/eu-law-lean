import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2010/63/EU on the protection of animals used for scientific purposes

Source: consolidated version 02010L0063-20190626 (CELLAR,
<http://publications.europa.eu/resource/celex/02010L0063-20190626>), ELI
<http://data.europa.eu/eli/dir/2010/63/oj>, OJ L 276, 20.10.2010, p. 33. The consolidation includes
Regulation (EU) 2019/1010 (marker M1), whose Art. 6 replaced Art. 43(2) and (3), added Art. 43(4),
replaced the title and Art. 54(1), (2) and (4), and deleted Art. 57; its text was read on CELLAR in
this run. Commission Delegated Directive (EU) 2024/1262 of 13 March 2024 (OJ L, 2024/1262,
15.5.2024), read on CELLAR in this run, is not in that consolidation: by its Art. 1 it amends only
Annexes III (establishments, care and accommodation) and IV (methods of killing), which are not
modelled; Member States transpose it by 4 December 2025 and apply it from 4 December 2026 (its
Art. 2(1)), and it entered into force on the twentieth day following publication (its Art. 3).
Pending proposals were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 1(2) and (3): the Directive applies to live non-human vertebrates (independently feeding
  larval forms and foetal mammals from the last third of their normal development included) and
  live cephalopods, used or intended to be used in procedures or bred specifically for their
  organs or tissues, until killed, rehomed or returned to a suitable habitat or husbandry system;
  anaesthesia or analgesia that eliminates the harm does not take a use out of scope.
* Art. 1(4): earlier developmental stages are covered when the animal is to live beyond that
  stage and is likely to experience pain, suffering, distress or lasting harm after reaching it.
* Art. 1(5): the six exclusions (a) to (f), (f) being the needle threshold.
* Art. 2: stricter national provisions in force on 9 November 2010 may be maintained; the
  Commission is informed before 1 January 2013; they may not impede animals bred or kept, or
  products developed, in another Member State in accordance with the Directive.
* Art. 3(1): a procedure is a use for experimental, other scientific or educational purposes
  reaching the needle threshold; killing solely for organs or tissues is not a procedure.
* Art. 5: the seven permitted purposes (a) to (g).
* Art. 6(2) to (5): place and person of killing, Annex IV methods, exemptions, emergencies.
* Art. 7: endangered Annex A species (Regulation 338/97) only for Art. 5(b)(i), (c) or (e) with a
  scientific justification; not for non-human primates (7(2)).
* Art. 8: non-human primates; 8(1) purposes Art. 5(b)(i) or (c) aimed at debilitating or
  potentially life-threatening human clinical conditions, or Art. 5(a) or (e); 8(2) for Annex A
  primates, Art. 5(a) is not available and the justification must also exclude species not in
  Annex A; 8(3) great apes banned subject to Art. 55(2).
* Arts. 9 to 11: animals taken from the wild, purpose-bred Annex I species and the Annex II
  primate generations (marmoset from 1 January 2013, other primates five years after the
  feasibility study, due by 10 November 2017; second study due by 10 November 2022), stray and
  feral animals of domestic species.
* Arts. 12 and 13(1): user establishment, project framework, recognised non-animal methods.
* Art. 14(1) and (2): anaesthesia unless inappropriate; never without it for serious injuries
  that may cause severe pain.
* Art. 15 and Annex VIII Sections I and III: non-recovery, mild, moderate, severe; Art. 15(2)
  ban on severe pain, suffering or distress likely to be long-lasting and not ameliorable, subject
  to Art. 55(3).
* Art. 16: reuse conditions (a) to (d) and the derogation of 16(2) (at most one previous severe
  procedure).
* Art. 17(2): an animal likely to remain in moderate or severe pain is killed.
* Arts. 36, 38(1) and (2)(f), 39, 40(1), (3) and (4), 42, 44(1) to (3): project authorisation,
  evaluation, retrospective assessment (mandatory for non-human primates and severe procedures,
  optional exemption for mild and non-recovery projects), five-year maximum, simplified procedure.
* Art. 41: decision within 40 working days from receipt of the complete and correct application,
  extendable once by at most 15 working days, motivated and notified before the period expires.
* Art. 43(2) and (3): non-technical summaries submitted within six months of authorisation and
  updated within six months of the retrospective assessment, from 1 January 2021.
* Art. 45: documentation kept at least three years, and until the retrospective assessment.
* Art. 54 (as replaced by Regulation 2019/1010): implementation information by 10 November 2023
  and every five years; annual statistics by 10 November of the following year, including actual
  severity and the origin and species of non-human primates; Commission overview within six
  months of submission.
* Art. 55: the three safeguard clauses and the 30-day referral to the Committee (55(4)).
* Arts. 58 to 62, 64 and 65: review 10 November 2017, contact point 10 February 2011, penalties
  10 February 2013, transposition 10 November 2012 and application 1 January 2013, repeal of
  Directive 86/609/EEC on 1 January 2013 (its Art. 13 on 10 May 2013), transitional rule for
  projects approved before 1 January 2013, entry into force on the 20th day after publication
  (9 November 2010).

Not modelled: Art. 4 (as such), Art. 13(2) and (3), Art. 14(3) to (5), Art. 17(1) and (3), Art. 18,
the authorisation and duties of breeders, suppliers and users and the animal welfare body (Arts. 19
to 29), records and care (Arts. 30 to 33), inspections and Commission controls (Arts. 34 and 35),
Art. 37, Art. 38(2)(a) to (e), (3) and (4), Art. 39(1) (content of the assessment), Art. 40(2),
Art. 41(3) and (4) (acknowledgement and incomplete applications), Art. 43(1) and (4), Art. 44(4)
and (5), Chapter V (Arts. 46 to 49), Arts. 50 to 53, Art. 54(3) and (4), Art. 56, Art. 63, and
Annexes I to VII except the Annex I list membership and the Annex II dates (inputs).

Assumptions:
* Art. 1(3)(b) sets no developmental threshold for cephalopods, and Art. 1(4) refers only to
  point (a): every live cephalopod is taken to be covered, whatever its stage.
* Foetal forms of non-mammalian vertebrates and embryos in eggs are "earlier stages" (Art. 1(4)).
* Art. 1(5)(f) is read together with the needle threshold of Art. 3(1); it is not applied to
  animals bred for their organs or tissues, which Art. 1(2) brings into scope expressly.
* Whether a use reaches the needle threshold is an input assessed without regard to anaesthesia
  or analgesia (Art. 1(2), third subparagraph).
* Annex VIII Section I: the severity is the highest category triggered by any of the three
  axes (intensity of pain, suffering or distress; its duration; impairment of well-being), all
  assessed after refinement (Section II). Short-term severe pain is severe.
* Art. 16 sets conditions only where a naive animal could also be used; otherwise the reuse is
  not restricted by Art. 16.
* Art. 55(1) relaxes only Art. 8(1), which it names, not Art. 8(2). A provisional measure under
  Art. 55 is effective until the Commission requires its revocation, and, once authorised, until
  the end of the period set in the decision.
* Art. 41(2): a notification on the last day of the 40-working-day period is "before the expiry"
  of that period. The simplified procedure (Art. 42(2)(c)) excludes the extension.
* Working days and holidays follow Regulation 1182/71 (Art. 2(2)); the holidays of the Member
  State concerned are an input. Periods in months (Arts. 43, 54(1)) and days (Art. 55(4)) use
  Regulation 1182/71, Art. 3. The maxima of Art. 40(3) and 45(1) are calendar months from the
  date given, without rollover.
* Art. 43(3): the six-month submission deadline applies to projects authorised from
  1 January 2021.
* Art. 64: a project "extends beyond" 1 January 2018 when its end date is after that day.
* Qualitative findings (scientific justification, harm-benefit analysis, veterinary advice,
  complexity) are Boolean inputs.
-/

namespace EuLaw.Environment.AnimalsInScience

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays addWorkingDays_add addWorkingDays_mono
  le_addWorkingDays addWorkingDays_isWorking)

/-! ## Dates: Arts. 2, 10, 58 to 62 and 65 -/

/-- Art. 65: the Directive was published in OJ L 276 of 20 October 2010. -/
def published : Date := ⟨2010, 10, 20⟩

/-- Art. 65: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 65: that day is 9 November 2010, the reference date of Art. 2(1). -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2010, 11, 9⟩ := by decide

/-- Art. 61(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2012, 11, 10⟩

/-- Art. 61(1): the national provisions apply from 1 January 2013. -/
def applicationDate : Date := ⟨2013, 1, 1⟩

/-- Art. 62(1): Directive 86/609/EEC is repealed from 1 January 2013, its Article 13 from
    10 May 2013. -/
def repeal86_609 (article13 : Bool) : Date :=
  if article13 then ⟨2013, 5, 10⟩ else ⟨2013, 1, 1⟩

/-- Art. 59(2): the contact point is communicated by 10 February 2011. -/
def contactPointDeadline : Date := ⟨2011, 2, 10⟩

/-- Art. 60: the penalty rules are notified by 10 February 2013. -/
def penaltiesNotificationDeadline : Date := ⟨2013, 2, 10⟩

/-- Art. 58: the Commission reviews the Directive by 10 November 2017. -/
def reviewDeadline : Date := ⟨2017, 11, 10⟩

/-- Art. 10(1), fourth subparagraph: the feasibility study is published no later than
    10 November 2017. -/
def feasibilityStudyDeadline : Date := ⟨2017, 11, 10⟩

/-- Art. 10(2): the study on sourcing only from self-sustaining colonies is published no later
    than 10 November 2022. -/
def selfSustainingStudyDeadline : Date := ⟨2022, 11, 10⟩

/-- Art. 2(1): the Commission is informed of stricter national provisions before this day. -/
def stricterMeasuresInformBefore : Date := ⟨2013, 1, 1⟩

/-- Art. 2(1) and (2): a stricter national provision may be applied to a situation if it was in
    force on 9 November 2010 and still is, and the situation is not the supply or use of animals
    bred or kept in another Member State in accordance with the Directive, or the placing on the
    market of products developed with such animals. -/
def stricterMeasureApplies (inForceSince : Date) (stillInForce otherMemberStateAnimalsOrProducts :
    Bool) : Bool :=
  decide (inForceSince ≤ entryIntoForce) && stillInForce && !otherMemberStateAnimalsOrProducts

/-! ## Scope: Arts. 1 and 3(1) -/

/-- Art. 1(3): the groups of animals that matter for scope. -/
inductive Taxon where
  /-- Human beings (not "non-human"). -/
  | human
  /-- Non-human mammals. -/
  | mammal
  /-- Other vertebrates: birds, reptiles, amphibians, fish, cyclostomes. -/
  | otherVertebrate
  /-- Cephalopods (Art. 1(3)(b)). -/
  | cephalopod
  /-- Other invertebrates. -/
  | otherInvertebrate
  deriving DecidableEq, Repr

/-- Art. 1(3)(a): non-human vertebrates. -/
def Taxon.nonHumanVertebrate : Taxon → Bool
  | .mammal => true
  | .otherVertebrate => true
  | _ => false

/-- Art. 1(3)(a)(i) and (ii) and Art. 1(4): developmental stages. -/
inductive Stage where
  /-- Born or hatched and not a larval form. -/
  | free
  /-- A larval form; `independentlyFeeding` per Art. 1(3)(a)(i). -/
  | larval (independentlyFeeding : Bool)
  /-- A foetal form; `lastThird` when in the last third of its normal development
      (Art. 1(3)(a)(ii)). -/
  | foetal (lastThird : Bool)
  /-- An embryo or egg. -/
  | embryonic
  deriving DecidableEq, Repr

/-- Art. 1(3): the forms covered as such (see the assumption on cephalopods). -/
def protectedForm (t : Taxon) (s : Stage) : Bool :=
  match t with
  | .cephalopod => true
  | .mammal =>
    match s with
    | .free => true
    | .larval f => f
    | .foetal l => l
    | .embryonic => false
  | .otherVertebrate =>
    match s with
    | .free => true
    | .larval f => f
    | .foetal _ => false
    | .embryonic => false
  | .human => false
  | .otherInvertebrate => false

/-- Art. 1(5)(a) to (e): practices outside the Directive. -/
inductive ExcludedPractice where
  /-- Art. 1(5)(a). -/
  | agricultural
  /-- Art. 1(5)(b). -/
  | clinicalVeterinary
  /-- Art. 1(5)(c): veterinary clinical trials required for a marketing authorisation. -/
  | veterinaryClinicalTrial
  /-- Art. 1(5)(d). -/
  | recognisedHusbandry
  /-- Art. 1(5)(e). -/
  | identification
  deriving DecidableEq, Repr

/-- Arts. 1 and 3(1): the facts that decide scope. -/
structure UseCase where
  /-- Art. 1(3). -/
  taxon : Taxon
  /-- Art. 1(3) and (4). -/
  stage : Stage
  /-- Art. 1(3): "live". -/
  alive : Bool
  /-- Art. 3(1): use (or intended use) for experimental, other scientific or educational
      purposes. -/
  scientificOrEducational : Bool
  /-- Arts. 3(1) and 1(5)(f): the use may cause pain, suffering, distress or lasting harm at
      least equal to the introduction of a needle in accordance with good veterinary practice,
      assessed without regard to anaesthesia (Art. 1(2), third subparagraph). -/
  harmAtLeastNeedle : Bool
  /-- Art. 1(2), third subparagraph: anaesthesia or analgesia eliminates the harm. Irrelevant. -/
  harmEliminatedByAnaesthesia : Bool
  /-- Art. 3(1), second subparagraph: killing solely for the use of organs or tissues. -/
  killingSolelyForTissues : Bool
  /-- Art. 1(2): bred specifically so that its organs or tissues may be used for scientific
      purposes. -/
  bredForTissues : Bool
  /-- Art. 1(4): the animal is to be allowed to live beyond its current stage. -/
  allowedToLiveBeyondStage : Bool
  /-- Art. 1(4): it is likely to experience pain, suffering, distress or lasting harm after
      reaching the covered stage, as a result of the procedures. -/
  harmAfterReachingStage : Bool
  /-- Art. 1(5)(a) to (e). -/
  excluded : Option ExcludedPractice
  /-- Art. 1(2), second subparagraph: killed, rehomed or returned to a suitable habitat or
      husbandry system. -/
  released : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the use is a procedure. -/
def UseCase.isProcedure (u : UseCase) : Bool :=
  u.scientificOrEducational && u.harmAtLeastNeedle && !u.killingSolelyForTissues

/-- Art. 1(4): an earlier stage of a non-human vertebrate covered because of later harm. -/
def UseCase.earlierStageCovered (u : UseCase) : Bool :=
  u.taxon.nonHumanVertebrate && !protectedForm u.taxon u.stage && u.isProcedure &&
    u.allowedToLiveBeyondStage && u.harmAfterReachingStage

/-- Art. 1(3) and (4): the animal is of a covered kind and form. -/
def UseCase.coveredAnimal (u : UseCase) : Bool :=
  u.alive && (protectedForm u.taxon u.stage || u.earlierStageCovered)

/-- Art. 1: the Directive applies (decision procedure for scope). -/
def UseCase.inScope (u : UseCase) : Bool :=
  u.coveredAnimal && (u.isProcedure || u.bredForTissues) && u.excluded.isNone && !u.released

/-- Art. 1(3): human beings are never covered. -/
theorem human_not_in_scope (u : UseCase) (h : u.taxon = .human) : u.inScope = false := by
  simp [UseCase.inScope, UseCase.coveredAnimal, UseCase.earlierStageCovered, h, protectedForm,
    Taxon.nonHumanVertebrate]

/-- Art. 1(3): invertebrates other than cephalopods are never covered. -/
theorem invertebrate_not_in_scope (u : UseCase) (h : u.taxon = .otherInvertebrate) :
    u.inScope = false := by
  simp [UseCase.inScope, UseCase.coveredAnimal, UseCase.earlierStageCovered, h, protectedForm,
    Taxon.nonHumanVertebrate]

/-- Art. 1(5): an excluded practice is outside the Directive. -/
theorem excluded_not_in_scope (u : UseCase) (p : ExcludedPractice) (h : u.excluded = some p) :
    u.inScope = false := by
  simp [UseCase.inScope, h]

/-- Art. 1(2), second subparagraph: the Directive stops applying once the animal is killed,
    rehomed or returned. -/
theorem released_not_in_scope (u : UseCase) (h : u.released = true) : u.inScope = false := by
  simp [UseCase.inScope, h]

/-- Art. 1(2), third subparagraph: eliminating the harm by anaesthesia changes nothing. -/
theorem inScope_anaesthesia (u : UseCase) (b : Bool) :
    { u with harmEliminatedByAnaesthesia := b }.inScope = u.inScope := rfl

/-- Art. 1(3)(b): a live cephalopod used in a procedure is covered, whatever its stage. -/
theorem cephalopod_in_scope (u : UseCase) (h1 : u.taxon = .cephalopod) (h2 : u.alive = true)
    (h3 : u.isProcedure = true) (h4 : u.excluded = none) (h5 : u.released = false) :
    u.inScope = true := by
  simp [UseCase.inScope, UseCase.coveredAnimal, h1, h2, h3, h4, h5, protectedForm]

/-- Art. 1(4): an earlier stage that is not allowed to live beyond it is not covered. -/
theorem earlier_stage_needs_survival (u : UseCase) (h1 : protectedForm u.taxon u.stage = false)
    (h2 : u.allowedToLiveBeyondStage = false) : u.inScope = false := by
  simp [UseCase.inScope, UseCase.coveredAnimal, UseCase.earlierStageCovered, h1, h2]

/-! ## Purposes: Art. 5 -/

/-- Art. 5: the purposes of procedures, plus any other purpose (not permitted). -/
inductive Purpose where
  /-- Art. 5(a). -/
  | basicResearch
  /-- Art. 5(b)(i): disease, ill-health or abnormality in human beings, animals or plants. -/
  | diseaseResearch
  /-- Art. 5(b)(ii): physiological conditions. -/
  | physiologicalResearch
  /-- Art. 5(b)(iii): animal welfare and production conditions of farm animals. -/
  | welfareResearch
  /-- Art. 5(c): development, manufacture or testing of drugs, foodstuffs, feed and other
      substances or products. -/
  | productTesting
  /-- Art. 5(d). -/
  | environmentalProtection
  /-- Art. 5(e). -/
  | speciesPreservation
  /-- Art. 5(f): higher education or vocational training. -/
  | education
  /-- Art. 5(g). -/
  | forensic
  /-- Any purpose not listed. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5: procedures may be carried out "for the following purposes only". -/
def Purpose.permitted (p : Purpose) : Bool := p != .other

/-- Arts. 8(1)(a)(i), 8(2)(a)(i) and 55(1): purposes of Art. 5(b)(i) or (c). -/
def Purpose.clinical (p : Purpose) : Bool := p == .diseaseResearch || p == .productTesting

/-! ## Endangered species and primates: Arts. 7, 8 and 55(1) and (2) -/

/-- Art. 7(1): use of a specimen of an Annex A species (Regulation 338/97) outside Art. 7(1) of
    that Regulation, other than a primate (Art. 7(2)): purposes Art. 5(b)(i), (c) or (e) and a
    scientific justification that other species will not do. -/
def endangeredAllowed (p : Purpose) (noNonListedSpecies : Bool) : Bool :=
  (p.clinical || p == .speciesPreservation) && noNonListedSpecies

/-- Arts. 8 and 55(1) and (2): the facts about the use of a non-human primate. -/
structure PrimateUse where
  /-- Art. 5. -/
  purpose : Purpose
  /-- Art. 8(1)(a)(i): undertaken with a view to the avoidance, prevention, diagnosis or
      treatment of debilitating or potentially life-threatening clinical conditions in human
      beings. -/
  humanDebilitating : Bool
  /-- Art. 55(1) and (2): the purpose is with regard to human beings. -/
  regardingHumans : Bool
  /-- Art. 8(2): listed in Annex A to Regulation 338/97 and outside its Art. 7(1). -/
  annexA : Bool
  /-- Art. 8(3). -/
  greatApe : Bool
  /-- Art. 8(1)(b) and 55(1): the purpose cannot be achieved with species other than
      primates. -/
  noNonPrimate : Bool
  /-- Art. 8(2)(b): nor with species not listed in Annex A. -/
  noNonAnnexA : Bool
  /-- Art. 55(1): an effective provisional measure of the Member State. -/
  measure55_1 : Bool
  /-- Art. 55(2): an effective provisional measure for great apes. -/
  measure55_2 : Bool
  /-- Art. 55(2): preservation of the species, or an unexpected outbreak of a life-threatening
      or debilitating clinical condition in human beings. -/
  greatApeGround : Bool
  /-- Art. 55(2): the purpose cannot be achieved with species other than great apes. -/
  noNonGreatApe : Bool
  /-- Art. 55(2): nor by alternative methods. -/
  noAlternativeMethod : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1): primates not in Annex A. -/
def PrimateUse.art8_1 (u : PrimateUse) : Bool :=
  ((u.purpose.clinical && u.humanDebilitating) || u.purpose == .basicResearch ||
    u.purpose == .speciesPreservation) && u.noNonPrimate

/-- Art. 8(2): primates listed in Annex A: no basic research, and a double justification. -/
def PrimateUse.art8_2 (u : PrimateUse) : Bool :=
  ((u.purpose.clinical && u.humanDebilitating) || u.purpose == .speciesPreservation) &&
    u.noNonPrimate && u.noNonAnnexA

/-- Art. 55(1): provisional measure for Art. 8(1)(a)(i) purposes regarding human beings that are
    not aimed at debilitating or life-threatening conditions. -/
def PrimateUse.art55_1 (u : PrimateUse) : Bool :=
  u.measure55_1 && u.purpose.clinical && u.regardingHumans && u.noNonPrimate

/-- Art. 55(2): great apes, for Art. 5(b)(i) (human beings only), (c) or (e). -/
def PrimateUse.art55_2 (u : PrimateUse) : Bool :=
  u.measure55_2 && u.greatApeGround &&
    ((u.purpose == .diseaseResearch && u.regardingHumans) || u.purpose == .productTesting ||
      u.purpose == .speciesPreservation) &&
    u.noNonGreatApe && u.noAlternativeMethod

/-- Arts. 8 and 55(1) and (2): the use of the primate is allowed. -/
def PrimateUse.allowed (u : PrimateUse) : Bool :=
  if u.greatApe then u.art55_2
  else if u.annexA then u.art8_2
  else u.art8_1 || u.art55_1

/-- Art. 8(3): no great ape without a safeguard measure under Art. 55(2). -/
theorem greatApe_needs_safeguard (u : PrimateUse) (h1 : u.greatApe = true)
    (h2 : u.measure55_2 = false) : u.allowed = false := by
  simp [PrimateUse.allowed, PrimateUse.art55_2, h1, h2]

/-- Art. 8(2) is stricter than Art. 8(1). -/
theorem art8_2_imp_art8_1 (u : PrimateUse) (h : u.art8_2 = true) : u.art8_1 = true := by
  unfold PrimateUse.art8_2 at h
  unfold PrimateUse.art8_1
  cases h1 : u.purpose.clinical && u.humanDebilitating <;>
    cases h2 : u.purpose == .speciesPreservation <;> cases h3 : u.noNonPrimate <;>
    simp_all

/-- Art. 8(2)(a): basic research is never allowed on an Annex A primate. -/
theorem annexA_no_basicResearch (u : PrimateUse) (h1 : u.greatApe = false) (h2 : u.annexA = true)
    (h3 : u.purpose = .basicResearch) : u.allowed = false := by
  simp [PrimateUse.allowed, PrimateUse.art8_2, Purpose.clinical, h1, h2, h3]

/-! ## Origin of animals: Arts. 9 to 11 -/

/-- Art. 9(1) and (2): animals taken from the wild only under an exemption based on a scientific
    justification that a purpose-bred animal will not do. -/
def wildAllowed (takenFromWild exemption : Bool) : Bool := !takenFromWild || exemption

/-- Annex II: the primate species with dates under Art. 10(1), second subparagraph. -/
inductive AnnexIIPrimate where
  /-- Marmoset (Callithrix jacchus). -/
  | marmoset
  /-- Cynomolgus monkey (Macaca fascicularis). -/
  | cynomolgus
  /-- Rhesus monkey (Macaca mulatta). -/
  | rhesus
  /-- Other species of non-human primates. -/
  | other
  deriving DecidableEq, Repr

/-- Annex II: from this day only offspring of captive-bred primates or animals from
    self-sustaining colonies may be used: 1 January 2013 for marmosets; otherwise five years
    after the publication of the feasibility study (`studyPublished`, an input), unless the study
    recommends an extended period (`laterDate`). -/
def annexIIDate (s : AnnexIIPrimate) (studyPublished : Date) (laterDate : Option Date) : Date :=
  match s with
  | .marmoset => ⟨2013, 1, 1⟩
  | _ =>
    match laterDate with
    | some d => d
    | none => studyPublished.addMonths 60

/-- Art. 10(1) and (3): Annex I species must be purpose-bred; Annex II primates must, from the
    Annex II date, be offspring of captive-bred primates or come from self-sustaining colonies;
    the competent authority may grant exemptions on a scientific justification. -/
def purposeBredAllowed (annexISpecies bredForProcedures : Bool) (primate : Option AnnexIIPrimate)
    (captiveOffspringOrColony : Bool) (asOf studyPublished : Date) (laterDate : Option Date)
    (exemption : Bool) : Bool :=
  exemption ||
    ((!annexISpecies || bredForProcedures) &&
      match primate with
      | none => true
      | some s => !decide (annexIIDate s studyPublished laterDate ≤ asOf) ||
          captiveOffspringOrColony)

/-- Art. 11: stray and feral animals of domestic species only under an exemption, granted only
    for an essential need (health and welfare studies or serious threats) and on a scientific
    justification that only such an animal will do. -/
def strayAllowed (strayOrFeral essentialNeed onlyStrayWillDo exemptionGranted : Bool) : Bool :=
  !strayOrFeral || (exemptionGranted && essentialNeed && onlyStrayWillDo)

/-- Art. 11(2): no exemption can help without the essential need of point (a). -/
theorem stray_needs_essentialNeed (b c : Bool) : strayAllowed true false b c = false := by
  cases b <;> cases c <;> rfl

/-! ## Killing and anaesthesia: Arts. 6, 14 and 17 -/

/-- Art. 6(2) to (5): killing in an establishment (or outside in a field study) by a competent
    person, by an Annex IV method unless exempted under 6(4); in emergencies paragraphs 2 and 3
    do not apply. -/
def killingCompliant (inEstablishment fieldStudy competentPerson annexIVMethod exemption6_4
    emergency : Bool) : Bool :=
  emergency ||
    ((inEstablishment || fieldStudy) && competentPerson && (annexIVMethod || exemption6_4))

/-- Art. 14(1) and (2): anaesthesia is required unless inappropriate (more traumatic than the
    procedure, or incompatible with its purpose), and always for serious injuries that may cause
    severe pain. -/
def anaesthesiaRequired (seriousInjurySeverePain moreTraumatic incompatible : Bool) : Bool :=
  seriousInjurySeverePain || !(moreTraumatic || incompatible)

/-- Art. 14(1), second subparagraph: no exception for serious injuries. -/
theorem anaesthesia_serious (a b : Bool) : anaesthesiaRequired true a b = true := rfl

/-! ## Severity: Art. 15 and Annex VIII -/

/-- Art. 15(1): the four severity categories. -/
inductive Severity where
  /-- Annex VIII, Section I: entirely under general anaesthesia without recovery. -/
  | nonRecovery
  /-- Annex VIII, Section I. -/
  | mild
  /-- Annex VIII, Section I. -/
  | moderate
  /-- Annex VIII, Section I. -/
  | severe
  deriving DecidableEq, Repr

/-- Helper for Art. 15: the order of the categories. -/
def Severity.rank : Severity → Nat
  | .nonRecovery => 0
  | .mild => 1
  | .moderate => 2
  | .severe => 3

/-- Annex VIII, Section I: intensity of pain, suffering or distress. -/
inductive Intensity where
  /-- Mild. -/
  | mild
  /-- Moderate. -/
  | moderate
  /-- Severe. -/
  | severe
  deriving DecidableEq, Repr

/-- Helper for Annex VIII: the order of intensities. -/
def Intensity.rank : Intensity → Nat
  | .mild => 0
  | .moderate => 1
  | .severe => 2

/-- Annex VIII, Section I: impairment of the well-being or general condition. -/
inductive Impairment where
  /-- No significant impairment. -/
  | notSignificant
  /-- Moderate impairment. -/
  | moderate
  /-- Severe impairment. -/
  | severe
  deriving DecidableEq, Repr

/-- Helper for Annex VIII: the order of impairments. -/
def Impairment.rank : Impairment → Nat
  | .notSignificant => 0
  | .moderate => 1
  | .severe => 2

/-- Annex VIII, Section II: the most severe effects likely to be experienced by an individual
    animal after all appropriate refinement. -/
structure Effects where
  /-- Annex VIII, Section I: performed entirely under general anaesthesia from which the animal
      does not recover consciousness. -/
  terminal : Bool
  /-- Intensity of pain, suffering or distress. -/
  intensity : Intensity
  /-- Long-lasting rather than short-term. -/
  longLasting : Bool
  /-- Impairment of well-being or general condition. -/
  impairment : Impairment
  /-- Art. 15(2): the pain, suffering or distress can be ameliorated. -/
  ameliorable : Bool
  deriving DecidableEq, Repr

/-- Art. 15(1) and Annex VIII, Section I: classification. -/
def Effects.classify (e : Effects) : Severity :=
  if e.terminal then .nonRecovery
  else if e.intensity == .severe || (e.intensity == .moderate && e.longLasting) ||
      e.impairment == .severe then .severe
  else if e.intensity == .moderate || e.longLasting || e.impairment == .moderate then .moderate
  else .mild

/-- Annex VIII: more pain, longer duration or more impairment never lowers the category. -/
theorem classify_mono (i₁ i₂ : Intensity) (l₁ l₂ : Bool) (m₁ m₂ : Impairment) (a₁ a₂ : Bool)
    (hi : i₁.rank ≤ i₂.rank) (hl : l₁ = true → l₂ = true) (hm : m₁.rank ≤ m₂.rank) :
    (Effects.classify ⟨false, i₁, l₁, m₁, a₁⟩).rank ≤
      (Effects.classify ⟨false, i₂, l₂, m₂, a₂⟩).rank := by
  have e₁ : Effects.classify ⟨false, i₁, l₁, m₁, a₁⟩ =
      Effects.classify ⟨false, i₁, l₁, m₁, false⟩ := rfl
  have e₂ : Effects.classify ⟨false, i₂, l₂, m₂, a₂⟩ =
      Effects.classify ⟨false, i₂, l₂, m₂, false⟩ := rfl
  rw [e₁, e₂]
  revert hi hl hm
  cases i₁ <;> cases i₂ <;> cases l₁ <;> cases l₂ <;> cases m₁ <;> cases m₂ <;> decide

/-- Art. 15(2): the prohibited case: severe pain, suffering or distress likely to be long-lasting
    that cannot be ameliorated. -/
def Effects.prohibited (e : Effects) : Bool :=
  e.intensity == .severe && e.longLasting && !e.ameliorable

/-- Arts. 15(2) and 39(2): a prohibited procedure is always classified as severe. -/
theorem prohibited_is_severe (e : Effects) (h1 : e.terminal = false) (h2 : e.prohibited = true) :
    e.classify = .severe := by
  unfold Effects.prohibited at h2
  have hi : e.intensity = .severe := by
    cases hh : e.intensity <;> simp_all
  simp [Effects.classify, h1, hi]

/-- Art. 55(3): a provisional measure allowing a prohibited procedure. -/
structure SevereSafeguard where
  /-- The measure is in effect (see `CommissionDecision.effective`). -/
  effective : Bool
  /-- Art. 55(3), second sentence: the Member State does not allow primates in such
      procedures. -/
  excludesPrimates : Bool
  deriving DecidableEq, Repr

/-- Arts. 15(2) and 55(3): the procedure may be performed as regards its severity. -/
def mayBePerformed (e : Effects) (primate : Bool) (sg : Option SevereSafeguard) : Bool :=
  !e.prohibited ||
    match sg with
    | some s => s.effective && !(primate && s.excludesPrimates)
    | none => false

/-- Art. 15(2): without a safeguard measure a prohibited procedure is never performed. -/
theorem prohibited_without_safeguard (e : Effects) (p : Bool) (h : e.prohibited = true) :
    mayBePerformed e p none = false := by
  simp [mayBePerformed, h]

/-- Annex VIII, Section III: some examples of procedures. -/
inductive Example where
  /-- 1(d): ear and tail biopsies. -/
  | earOrTailBiopsy
  /-- 1(j): short-term (< 24 h) restraint in metabolic cages. -/
  | metabolicCageUnder24h
  /-- 1(m)(vi): withdrawal of food for < 24 h in adult rats. -/
  | foodWithdrawalUnder24hRat
  /-- 2(c): surgery under general anaesthesia and analgesia, e.g. laparotomy. -/
  | surgeryWithAnalgesia
  /-- 2(j): withdrawal of food for 48 hours in adult rats. -/
  | foodWithdrawal48hRat
  /-- 3(a): toxicity testing where death is the end-point. -/
  | lethalToxicityTest
  /-- 3(j): inescapable electric shock. -/
  | inescapableShock
  /-- 3(m): forced swim or exercise tests with exhaustion as the end-point. -/
  | forcedSwimExhaustion
  deriving DecidableEq, Repr

/-- Annex VIII, Section III: the category the example indicates (a first indication only;
    Section II requires a case-by-case final classification). -/
def Example.indicated : Example → Severity
  | .earOrTailBiopsy => .mild
  | .metabolicCageUnder24h => .mild
  | .foodWithdrawalUnder24hRat => .mild
  | .surgeryWithAnalgesia => .moderate
  | .foodWithdrawal48hRat => .moderate
  | .lethalToxicityTest => .severe
  | .inescapableShock => .severe
  | .forcedSwimExhaustion => .severe

/-! ## Reuse and end of procedure: Arts. 16 and 17 -/

/-- Art. 16: the facts about a reuse. -/
structure Reuse where
  /-- Art. 16(1): a naive animal could also be used. -/
  naiveCouldBeUsed : Bool
  /-- Art. 16(1)(a): the actual severities of the previous procedures. -/
  previous : List Severity
  /-- Art. 16(1)(b): general state of health and well-being fully restored. -/
  healthRestored : Bool
  /-- Art. 16(1)(c): classification of the further procedure. -/
  next : Severity
  /-- Art. 16(1)(d): in accordance with veterinary advice. -/
  vetAdvice : Bool
  /-- Art. 16(2): authorisation by the competent authority in exceptional circumstances after a
      veterinary examination. -/
  derogation : Bool
  deriving DecidableEq, Repr

/-- Art. 16(1)(a) and (2): the condition on previous severities. -/
def Reuse.previousOk (r : Reuse) : Bool :=
  r.previous.all (fun s => s == .mild || s == .moderate) ||
    (r.derogation && r.previous.all (fun s => s != .nonRecovery) &&
      decide ((r.previous.filter (· == .severe)).length ≤ 1))

/-- Art. 16: the reuse is allowed. -/
def Reuse.allowed (r : Reuse) : Bool :=
  !r.naiveCouldBeUsed ||
    (r.previousOk && r.healthRestored && r.next != .severe && r.vetAdvice)

/-- Art. 16(1)(c): the derogation of 16(2) never allows a severe further procedure. -/
theorem reuse_not_into_severe (r : Reuse) (h1 : r.naiveCouldBeUsed = true)
    (h2 : r.next = .severe) : r.allowed = false := by
  simp [Reuse.allowed, h1, h2]

/-- Art. 16(1)(b): health must be restored, even under the derogation. -/
theorem reuse_needs_recovery (r : Reuse) (h1 : r.naiveCouldBeUsed = true)
    (h2 : r.healthRestored = false) : r.allowed = false := by
  simp [Reuse.allowed, h1, h2]

/-- Art. 17(2): an animal likely to remain in moderate or severe pain, suffering, distress or
    lasting harm at the end of the procedure is killed. -/
def mustBeKilled (likelyToRemain : Option Intensity) : Bool :=
  match likelyToRemain with
  | some .moderate => true
  | some .severe => true
  | some .mild => false
  | none => false

/-! ## Projects: Arts. 12, 13, 36, 38 to 40, 42 and 44 -/

/-- Arts. 12, 13(1), 15(2) and 5: the overall check of a procedure. -/
structure ProcedureCheck where
  /-- Art. 5. -/
  purpose : Purpose
  /-- Art. 12(1): carried out in a user's establishment, or exempted. -/
  userEstablishmentOrExempt : Bool
  /-- Arts. 12(2) and 36: within an authorised project (or one under Art. 42). -/
  withinProject : Bool
  /-- Art. 13(1): a non-animal method is recognised under Union legislation. -/
  alternativeRecognised : Bool
  /-- Art. 15. -/
  effects : Effects
  /-- Art. 55(3), second sentence. -/
  primate : Bool
  /-- Art. 55(3). -/
  safeguard : Option SevereSafeguard
  /-- Arts. 7 to 11: the result of the species and origin checks. -/
  speciesRulesMet : Bool
  deriving DecidableEq, Repr

/-- Arts. 5, 12, 13(1), 15(2) and 7 to 11: the procedure may be carried out. -/
def ProcedureCheck.lawful (c : ProcedureCheck) : Bool :=
  c.purpose.permitted && c.userEstablishmentOrExempt && c.withinProject &&
    !c.alternativeRecognised && mayBePerformed c.effects c.primate c.safeguard &&
    c.speciesRulesMet

/-- Art. 13(1): a recognised alternative rules the procedure out. -/
theorem alternative_excludes (c : ProcedureCheck) (h : c.alternativeRecognised = true) :
    c.lawful = false := by
  simp [ProcedureCheck.lawful, h]

/-- Art. 38(1) and (2)(d): the favourable outcome of the project evaluation. -/
def evaluationFavourable (justified purposesJustifyAnimals humaneDesign harmBenefitPositive :
    Bool) : Bool :=
  justified && purposesJustifyAnimals && humaneDesign && harmBenefitPositive

/-- Art. 36: a project is carried out only with prior authorisation (or under the simplified
    procedure of Art. 42) and a favourable evaluation. -/
def projectMayStart (authorised simplifiedProcedure favourableEvaluation : Bool) : Bool :=
  (authorised || simplifiedProcedure) && favourableEvaluation

/-- Arts. 39 and 42: the facts about a project. -/
structure Project where
  /-- Art. 40(1)(b): the severity classifications of its procedures. -/
  procedures : List Severity
  /-- Arts. 39(2) and 42(1). -/
  usesPrimates : Bool
  /-- Art. 42(1): necessary to satisfy regulatory requirements, or using animals for production
      or diagnostic purposes with established methods. -/
  regulatoryOrEstablished : Bool
  /-- Art. 38(2)(f): the evaluation determined a retrospective assessment. -/
  retrospectiveDetermined : Bool
  deriving DecidableEq, Repr

/-- Art. 39(2) and (3): retrospective assessment is required; `exemptsMild` is the Member State's
    choice under 39(3). -/
def Project.retrospectiveRequired (p : Project) (exemptsMild : Bool) : Bool :=
  p.usesPrimates || p.procedures.contains .severe ||
    (p.retrospectiveDetermined &&
      !(exemptsMild && p.procedures.all (fun s => s == .mild || s == .nonRecovery)))

/-- Art. 39(2): projects using primates always undergo a retrospective assessment. -/
theorem retrospective_primates (p : Project) (b : Bool) (h : p.usesPrimates = true) :
    p.retrospectiveRequired b = true := by
  simp [Project.retrospectiveRequired, h]

/-- Art. 39(2): so do projects with a severe procedure, whatever the Member State's choice. -/
theorem retrospective_severe (p : Project) (b : Bool) (h : p.procedures.contains .severe = true) :
    p.retrospectiveRequired b = true := by
  unfold Project.retrospectiveRequired
  rw [h]
  simp

/-- Art. 42(1): eligibility for the simplified administrative procedure. -/
def Project.simplifiedEligible (p : Project) : Bool :=
  !p.procedures.contains .severe && !p.usesPrimates && p.regulatoryOrEstablished

/-- Arts. 39 and 42: for a simplified project, a retrospective assessment is required only if
    the evaluation determined one. -/
theorem simplified_retrospective (p : Project) (b : Bool) (h1 : p.simplifiedEligible = true)
    (h2 : p.retrospectiveRequired b = true) : p.retrospectiveDetermined = true := by
  unfold Project.simplifiedEligible at h1
  unfold Project.retrospectiveRequired at h2
  cases hs : p.procedures.contains .severe <;> cases hp : p.usesPrimates <;>
    cases hd : p.retrospectiveDetermined <;> simp_all

/-- Art. 40(3): the latest expiry of an authorisation granted on `granted` (five years). -/
def maxExpiry (granted : Date) : Date := granted.addMonths 60

/-- Art. 40(3): the authorised period does not exceed five years. -/
def durationLawful (granted expiry : Date) : Bool := decide (expiry ≤ maxExpiry granted)

/-- Art. 40(4): multiple generic projects of one user may be authorised together (if the Member
    State allows it) when they satisfy regulatory requirements or use animals for production or
    diagnostic purposes with established methods. -/
def genericAuthorisationPossible (memberStateAllows regulatoryOrEstablished : Bool) : Bool :=
  memberStateAllows && regulatoryOrEstablished

/-- Arts. 42(3) and 44(1) and (2): a change that may harm animal welfare needs an amendment or
    renewal (or, under Art. 42, an additional evaluation) with a favourable evaluation. -/
def changeAllowed (negativeWelfareImpact amendedOrReevaluated favourable : Bool) : Bool :=
  !negativeWelfareImpact || (amendedOrReevaluated && favourable)

/-- Art. 44(3): the authorisation may be withdrawn if the project departs from it. -/
def mayWithdraw (inAccordance : Bool) : Bool := !inAccordance

/-! ## Authorisation decisions: Art. 41 -/

/-- Art. 41(1): the day number by which the decision is taken and communicated: 40 working days
    from the receipt of the complete and correct application (the day of receipt not counted). -/
def decisionPeriodEnd (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 40

/-- Art. 41(2): an extension. -/
structure Extension where
  /-- Its length in working days. -/
  workingDays : Nat
  /-- Justified by the complexity or the multi-disciplinary nature of the project. -/
  complexOrMultidisciplinary : Bool
  /-- Duly motivated. -/
  motivated : Bool
  /-- Day on which it is notified to the applicant. -/
  notifiedOn : Date
  deriving DecidableEq, Repr

/-- Art. 41(2): the extension is lawful: at most 15 working days, justified, motivated and
    notified before the expiry of the Art. 41(1) period. -/
def Extension.valid (hol : List Date) (received : Date) (x : Extension) : Bool :=
  decide (x.workingDays ≤ 15) && x.complexOrMultidisciplinary && x.motivated &&
    decide (x.notifiedOn.toDays ≤ decisionPeriodEnd hol received)

/-- Helper for Art. 41(2): a valid extension is at most 15 working days. -/
theorem Extension.le_fifteen {hol : List Date} {r : Date} {x : Extension}
    (h : x.valid hol r = true) : x.workingDays ≤ 15 := by
  unfold Extension.valid at h
  cases h1 : decide (x.workingDays ≤ 15)
  · rw [h1] at h; simp at h
  · exact of_decide_eq_true h1

/-- Arts. 41(1) and (2) and 42(2)(c): the day number of the decision deadline. A single
    extension is possible (`Option`); none under the simplified procedure. -/
def decisionDeadline (hol : List Date) (received : Date) (simplified : Bool)
    (ext : Option Extension) : Nat :=
  match ext with
  | some x =>
    if (!simplified && x.valid hol received) then
      addWorkingDays hol (decisionPeriodEnd hol received) x.workingDays
    else decisionPeriodEnd hol received
  | none => decisionPeriodEnd hol received

/-- Art. 41: the deadline as a date. -/
def decisionDeadlineDate (hol : List Date) (received : Date) (simplified : Bool)
    (ext : Option Extension) : Date :=
  Date.ofDays (decisionDeadline hol received simplified ext)

/-- Art. 41(2): an extension never shortens the period. -/
theorem periodEnd_le_deadline (hol : List Date) (r : Date) (b : Bool) (e : Option Extension) :
    decisionPeriodEnd hol r ≤ decisionDeadline hol r b e := by
  cases e with
  | none => exact Nat.le_refl _
  | some x =>
    simp only [decisionDeadline]
    split
    · have := le_addWorkingDays hol (decisionPeriodEnd hol r) x.workingDays
      omega
    · exact Nat.le_refl _

/-- Art. 41(1) and (2): the decision is never due later than 55 working days after receipt. -/
theorem deadline_le_55 (hol : List Date) (r : Date) (b : Bool) (e : Option Extension) :
    decisionDeadline hol r b e ≤ addWorkingDays hol r.toDays 55 := by
  cases e with
  | none => exact addWorkingDays_mono hol _ (by decide)
  | some x =>
    simp only [decisionDeadline]
    split
    · rename_i hv
      have hx : x.valid hol r = true := by
        revert hv; cases x.valid hol r <;> simp
      have hk := Extension.le_fifteen hx
      simp only [decisionPeriodEnd]
      rw [← addWorkingDays_add]
      exact addWorkingDays_mono hol _ (by omega)
    · exact addWorkingDays_mono hol _ (by decide)

/-- Art. 41(1): without an extension the deadline falls on a working day. -/
theorem deadline_isWorking (hol : List Date) (r : Date) (b : Bool) :
    isWorkingDay hol (decisionDeadline hol r b none) = true :=
  addWorkingDays_isWorking hol r.toDays 39

/-- Art. 41(2): an extension notified after the period has expired has no effect. -/
theorem late_extension (hol : List Date) (r : Date) (b : Bool) (x : Extension)
    (h : decisionPeriodEnd hol r < x.notifiedOn.toDays) :
    decisionDeadline hol r b (some x) = decisionPeriodEnd hol r := by
  have hv : x.valid hol r = false := by
    unfold Extension.valid
    have : decide (x.notifiedOn.toDays ≤ decisionPeriodEnd hol r) = false :=
      decide_eq_false (by omega)
    rw [this]; simp
  simp [decisionDeadline, hv]

/-- Art. 42(2)(c): under the simplified procedure the Art. 41(1) period is never exceeded. -/
theorem simplified_no_extension (hol : List Date) (r : Date) (e : Option Extension) :
    decisionDeadline hol r true e = decisionPeriodEnd hol r := by
  cases e <;> simp [decisionDeadline]

/-! ## Non-technical summaries, documentation and transition: Arts. 43, 45 and 64 -/

/-- Art. 43(3): from 1 January 2021, the non-technical summary is submitted for publication
    within six months of authorisation (before that day: published, without a time limit). -/
def summaryDeadline (hol : List Date) (authorised : Date) : Option Date :=
  if authorised < (⟨2021, 1, 1⟩ : Date) then none
  else some (periodEndDate hol authorised (.months 6))

/-- Art. 43(2): where the Member State requires the summary to say whether a retrospective
    assessment is due, from 1 January 2021 it is updated within six months of its completion. -/
def summaryUpdateDeadline (hol : List Date) (required : Bool) (completed : Date) : Option Date :=
  if required && decide ((⟨2021, 1, 1⟩ : Date) ≤ completed) then
    some (periodEndDate hol completed (.months 6))
  else none

/-- Art. 45: documentation is kept at least three years from the expiry of the authorisation (or
    of the Art. 41(1) period), and in any case until the retrospective assessment is completed. -/
def retentionUntil (expiry : Date) (retrospectiveCompleted : Option Date) : Date :=
  let base := expiry.addMonths 36
  match retrospectiveCompleted with
  | some c => if base.toDays ≤ c.toDays then c else base
  | none => base

/-- Art. 45(2): retention never ends before the retrospective assessment is completed. -/
theorem retention_after_assessment (e c : Date) : c ≤ retentionUntil e (some c) := by
  show c.toDays ≤ (retentionUntil e (some c)).toDays
  simp only [retentionUntil]
  split <;> omega

/-- Art. 45(1): nor before three years from expiry. -/
theorem retention_three_years (e : Date) (c : Option Date) :
    e.addMonths 36 ≤ retentionUntil e c := by
  show (e.addMonths 36).toDays ≤ (retentionUntil e c).toDays
  cases c with
  | none => exact Nat.le_refl _
  | some c => simp only [retentionUntil]; split <;> omega

/-- Art. 64(1): national rules under Arts. 36 to 45 do not apply to projects approved before
    1 January 2013 whose duration does not extend beyond 1 January 2018. -/
def newRulesApply (approved projectEnd : Date) : Bool :=
  !(approved < (⟨2013, 1, 1⟩ : Date) && projectEnd ≤ (⟨2018, 1, 1⟩ : Date))

/-- Art. 64(2): projects approved before 1 January 2013 and running beyond 1 January 2018 obtain
    a project authorisation by 1 January 2018. -/
def authorisationNeededBy (approved projectEnd : Date) : Option Date :=
  if approved < (⟨2013, 1, 1⟩ : Date) && (⟨2018, 1, 1⟩ : Date) < projectEnd then
    some ⟨2018, 1, 1⟩
  else none

/-! ## Reporting: Art. 54 as replaced by Regulation 2019/1010 -/

/-- Art. 54(1): implementation information is sent by 10 November 2023 and every five years
    thereafter (`k`-th round, from 0). -/
def implementationReportDeadline (k : Nat) : Date := ⟨2023 + 5 * k, 11, 10⟩

/-- Art. 54(2): statistics for calendar year `y` are submitted by 10 November of year `y + 1`. -/
def statisticsDeadline (y : Nat) : Date := ⟨y + 1, 11, 10⟩

/-- Art. 54(1), third subparagraph: the Commission publishes the Union-wide overview within six
    months of the Member States' submission. -/
def overviewDeadline (hol : List Date) (submitted : Date) : Date :=
  periodEndDate hol submitted (.months 6)

/-- Art. 54(2): an annual statistical return. -/
structure StatisticsReturn where
  /-- The calendar year covered. -/
  year : Nat
  /-- Day of submission. -/
  submitted : Date
  /-- Includes the actual severity of the procedures. -/
  actualSeverity : Bool
  /-- Includes the origin and species of the primates used. -/
  primateOriginAndSpecies : Bool
  /-- Non-summarised format, electronic transfer. -/
  nonSummarisedElectronic : Bool
  deriving DecidableEq, Repr

/-- Art. 54(2): the return is compliant. -/
def StatisticsReturn.compliant (s : StatisticsReturn) : Bool :=
  decide (s.submitted ≤ statisticsDeadline s.year) && s.actualSeverity &&
    s.primateOriginAndSpecies && s.nonSummarisedElectronic

/-- Art. 54(1): consecutive implementation reports are five years apart. -/
theorem implementationReport_period (k : Nat) :
    (implementationReportDeadline (k + 1)).year = (implementationReportDeadline k).year + 5 := by
  simp [implementationReportDeadline]; omega

/-- Art. 54(2): the statistics are due in the year after the year they cover. -/
theorem statistics_next_year (y : Nat) : (statisticsDeadline y).year = y + 1 := rfl

/-! ## Safeguard procedure: Art. 55(4) -/

/-- Art. 55(4): the Commission's decision on a provisional measure. -/
inductive CommissionDecision where
  /-- Not yet decided. -/
  | pending
  /-- Art. 55(4)(a): authorised until the end of the period defined in the decision. -/
  | authorised (endDate : Date)
  /-- Art. 55(4)(b): the Member State must revoke the measure. -/
  | revocationRequired
  deriving DecidableEq, Repr

/-- Art. 55(4): the provisional measure is in effect on `asOf`. -/
def CommissionDecision.effective (d : CommissionDecision) (asOf : Date) : Bool :=
  match d with
  | .pending => true
  | .authorised endDate => decide (asOf ≤ endDate)
  | .revocationRequired => false

/-- Art. 55(4), second subparagraph: the Commission puts the matter before the Committee within
    30 days of receiving the information. -/
def committeeReferralDeadline (hol : List Date) (received : Date) : Date :=
  periodEndDate hol received (.days 30)

/-- Art. 66 of 32010L0063: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art66Addressees : List String := ["Member States"]

end EuLaw.Environment.AnimalsInScience

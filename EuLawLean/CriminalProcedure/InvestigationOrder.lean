import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.GDPR.Breach
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2014/41/EU: the European Investigation Order in criminal matters

Source: Directive 2014/41/EU of the European Parliament and of the Council of 3 April 2014
regarding the European Investigation Order in criminal matters, OJ L 130, 1.5.2014, p. 1,
corrected by OJ L 143, 9.6.2015, p. 16, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32014L0041>), ELI
<http://data.europa.eu/eli/dir/2014/41/oj>.

## Version used and amendments checked

Consolidated version `02014L0041-20220313` (38 articles in force). It includes Directive
(EU) 2022/228, which deleted Art. 20 (personal data protection). Directive (EU) 2023/2843
(digitalisation of judicial cooperation) is not yet in the consolidated text; its Art. 11 was
read on CELLAR: it inserts Art. 5a (means of communication through the decentralised IT system
of Regulation (EU) 2023/2844), replaces Art. 7(1) and Art. 15(2) (the issuing authority is
informed "thereof" instead of "by any means capable of producing a written record") and amends
Art. 16(2) and (3). Under its Art. 12 those changes apply only from the first day of the month
following two years after the entry into force of the implementing act under Art. 10(3)(a) of
Regulation (EU) 2023/2844. None of them changes a rule modelled here: the duty to inform under
Art. 15(2) is modelled without the form of the communication.

## Checked figures and rules

* Art. 1(1): an EIO is a judicial decision issued or validated by a judicial authority.
* Art. 2(c): issuing authority: judge, court, investigating judge or public prosecutor, or another
  competent investigating authority whose EIO is validated by one of them.
* Art. 3: every investigative measure except joint investigation teams (save Art. 13(8) of the
  2000 Convention).
* Art. 4: the four types of proceedings (criminal, administrative and judicial with a court
  having criminal jurisdiction, legal persons).
* Art. 6(1): necessary and proportionate, and available under the same conditions in a similar
  domestic case; Art. 6(3) consultation.
* Art. 9(1) and 9(3): recognition without further formality; return of an EIO not issued by an
  issuing authority.
* Art. 10(1) to 10(5): recourse to another measure; the five measures of Art. 10(2) which are
  always available; less intrusive measure; information and notification of impossibility.
* Art. 11(1)(a) to (h), 11(2), 11(3) and 11(4): optional grounds for non-recognition; Annex D
  categories punishable by a maximum of at least three years escape the double criminality
  ground (g); (g) and (h) do not apply to the Art. 10(2) measures; tax offences; prior
  consultation for (a), (b), (d), (e) and (f).
* Art. 12(2) to 12(6): decision within 30 days of receipt, extendable by at most 30 days after
  informing the issuing State; execution within 90 days of the decision unless postponed or the
  evidence is already held; specific date indicated by the issuing authority; delay
  information.
* Art. 15: two grounds for postponement; duty to execute and inform once the ground ceases.
* Arts. 22 and 23: temporary transfer of persons in custody: additional grounds (consent, and for
  Art. 22 only, prolonged detention), deduction of custody, immunity ceasing after an opportunity
  of 15 consecutive days to leave, transfer costs borne by the issuing State (by derogation
  from the general rule of Art. 21(1)).
* Art. 24: hearing by videoconference: additional grounds (consent of a suspected or accused
  person only, fundamental principles of the executing State).
* Arts. 26 and 27: information on accounts and operations: powers of attorney on request,
  information held by the bank only, reasons, additional ground for non-bank institutions.
* Art. 30: interception with technical assistance: priority to the Member State where the subject
  is, mandatory contents, additional ground, transcription costs on the issuing State.
* Art. 31: notification of the Member State where the subject is (before or during the
  interception); objection by the notified State within 96 hours where the interception would not
  be authorised in a similar domestic case.
* Art. 34(1) and Art. 36: replacement of the conventions and transposition by 22 May 2017.
* Art. 38: entry into force on the twentieth day after publication on 1 May 2014, so 21 May 2014.
* Annex D: the 32 categories of offences.

Not modelled: Arts. 5, 7, 8, 13, 14, 16 to 19, Art. 21(2) and (3), 25, 28, 29, 32, 33, 35 and 37 (forms,
transmission, transfer of evidence, remedies, information duties, confidentiality, costs,
hearing by telephone, real-time and covert measures, provisional measures, notifications,
transitional provisions and report), Annexes A to C (forms), the national transposition laws.
No judgment of the Court of Justice was read for this module, so none is cited.

## Assumptions

* Facts that the text leaves to the authorities ("necessary and proportionate", "harm essential
  national security interests", "substantial grounds to believe", the existence of an immunity,
  the law of the executing State) are Boolean inputs.
* The grounds for non-recognition are optional ("may be refused"): the model says which grounds
  are available, and a refusal is lawful only if one is.
* Art. 12 time limits are counted under Regulation 1182/71 (the day of receipt or of the decision
  does not count, a period ending on a weekend or holiday ends on the next working day). The
  Directive does not say so: this is an assumption of the module. Holidays are those of the
  executing State, supplied by the caller.
* Art. 12(2): a shorter deadline or a specific date indicated by the issuing authority does not
  replace the statutory limits ("take as full account as possible"); only the duty of Art. 12(5)
  to inform the issuing State when the specific date cannot be met is checked.
* Art. 12(4): where a ground for postponement under Art. 15 exists, or the evidence is already in
  the possession of the executing State, the 90-day limit is read as not applying (`none`).
* Art. 12(5): the decision deadline is extended only if the issuing State was informed; Art. 12(6)
  sets no cap on the delay of execution once the issuing State is informed.
* Art. 11(3): a tax offence that is not an offence in the executing State only because that
  State lacks the same kind of tax or duty is treated as an offence there for points (e) and (g).
* A hearing by videoconference (Art. 24) is treated as a measure of its own, not as the hearing in
  the territory of the executing State of Art. 10(2)(c).
* Art. 31(3): the 96 hours run from the receipt of the notification; `hourPeriodEnd` of
  `GDPR.Breach` gives the first minute after the period (the hour of receipt does not count).
-/

namespace EuLaw.CriminalProcedure.InvestigationOrder

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Key dates (Arts. 34, 36 and 38) -/

/-- Art. 38: publication in OJ L 130 of 1 May 2014. -/
def published : Date := ⟨2014, 5, 1⟩

/-- Art. 38: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 36(1): transposition deadline, 22 May 2017; Art. 34(1): the Directive replaces the
    corresponding provisions of the conventions from that date. -/
def transpositionDeadline : Date := ⟨2017, 5, 22⟩

/-- Art. 38: the Directive entered into force on 21 May 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 5, 21⟩ := by decide

/-! ## Arts. 1 to 4: notion, issuing authority, scope, proceedings -/

/-- Art. 2(c): the authority which issued the EIO. -/
inductive IssuingAuthority where
  /-- Art. 2(c)(i): a judge. -/
  | judge
  /-- Art. 2(c)(i): a court. -/
  | court
  /-- Art. 2(c)(i): an investigating judge. -/
  | investigatingJudge
  /-- Art. 2(c)(i): a public prosecutor competent in the case. -/
  | prosecutor
  /-- Art. 2(c)(ii): another competent investigating authority; `validated` records the
      validation by a judge, court, investigating judge or public prosecutor. -/
  | other (validated : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(c) and Art. 1(1): the EIO is issued or validated by a judicial authority. -/
def IssuingAuthority.qualifies : IssuingAuthority → Bool
  | .other v => v
  | _ => true

/-- The investigative measure requested (Art. 3, Art. 10(2) and Chapters IV and V). -/
inductive Measure where
  /-- Art. 10(2)(a): information or evidence already held by the executing authority. -/
  | possessionEvidence
  /-- Art. 10(2)(b): information in police or judicial databases directly accessible. -/
  | policeDatabase
  /-- Art. 10(2)(c): hearing of a witness, expert, victim, suspect or third party in the
      territory of the executing State. -/
  | hearing
  /-- Art. 10(2)(d): any non-coercive measure as defined by the executing State. -/
  | nonCoercive
  /-- Art. 10(2)(e): identification of the holder of a phone number or IP address. -/
  | subscriberIdentification
  /-- Any other (coercive) measure, for instance a search. -/
  | coercive
  /-- Art. 22: temporary transfer to the issuing State of a person in custody. -/
  | transferToIssuing
  /-- Art. 23: temporary transfer to the executing State of a person in custody. -/
  | transferToExecuting
  /-- Art. 24: hearing by videoconference; `suspect` if the person is suspected or accused. -/
  | videoconference (suspect : Bool)
  /-- Art. 26: information on accounts; `nonBank` for non-bank financial institutions
      (Art. 26(6)). -/
  | accountInformation (nonBank : Bool)
  /-- Art. 27: information on operations; `nonBank` for non-bank institutions (Art. 27(5)). -/
  | operationsInformation (nonBank : Bool)
  /-- Art. 30: interception of telecommunications with technical assistance. -/
  | interception
  /-- Art. 3: setting up of, or gathering evidence within, a joint investigation team. -/
  | jointInvestigationTeam
  deriving DecidableEq, Repr

/-- Art. 3: the EIO covers any measure except a joint investigation team, unless the EIO is
    used for the purposes of Art. 13(8) of the 2000 Convention or Art. 1(8) of Framework Decision
    2002/465/JHA (`jitArt13_8`). -/
def inScope (m : Measure) (jitArt13_8 : Bool) : Bool :=
  match m with
  | .jointInvestigationTeam => jitArt13_8
  | _ => true

/-- Art. 10(2): measures which always have to be available under the law of the executing
    State. -/
def Measure.alwaysAvailable : Measure → Bool
  | .possessionEvidence | .policeDatabase | .hearing | .nonCoercive
  | .subscriberIdentification => true
  | _ => false

/-- Art. 4: the type of proceedings in which the EIO is issued. -/
inductive Proceedings where
  /-- Art. 4(a): criminal proceedings before a judicial authority. -/
  | criminal
  /-- Art. 4(b): proceedings by administrative authorities which may go before a court having
      jurisdiction in criminal matters. -/
  | administrative
  /-- Art. 4(c): proceedings by judicial authorities for infringements of the rules of law
      which may go before a court having jurisdiction in criminal matters. -/
  | judicialInfringement
  /-- Proceedings of none of these types. -/
  | otherProceedings
  deriving DecidableEq, Repr

/-- Art. 4: an EIO may be issued in proceedings of types (a), (b) and (c), including where a
    legal person may be held liable (Art. 4(d)). -/
def Proceedings.eligible : Proceedings → Bool
  | .otherProceedings => false
  | _ => true

/-! ## Art. 6: issuing conditions -/

/-- Art. 6(1): the issuing authority may issue an EIO only if it is necessary and proportionate
    (point (a)) and the measure could have been ordered under the same conditions in a similar
    domestic case (point (b)); the proceedings must be of an Art. 4 type. -/
def mayIssue (p : Proceedings) (necessaryProportionate domesticallyAvailable : Bool) : Bool :=
  p.eligible && necessaryProportionate && domesticallyAvailable

/-- Art. 6(3): the executing authority may consult the issuing authority where it has reason to
    believe that the Art. 6(1) conditions are not met. -/
def mayConsultOnConditions (doubtsConditions : Bool) : Bool := doubtsConditions

/-! ## Annex D: categories of offences -/

/-- Annex D: the 32 categories of offences referred to in Art. 11(1)(g). -/
inductive AnnexD where
  /-- Annex D: participation in a criminal organisation. -/
  | criminalOrganisation
  /-- Annex D: terrorism. -/
  | terrorism
  /-- Annex D: trafficking in human beings. -/
  | humanTrafficking
  /-- Annex D: sexual exploitation of children and child pornography. -/
  | childSexualExploitation
  /-- Annex D: illicit trafficking in narcotic drugs and psychotropic substances. -/
  | drugTrafficking
  /-- Annex D: illicit trafficking in weapons, munitions and explosives. -/
  | weaponsTrafficking
  /-- Annex D: corruption. -/
  | corruption
  /-- Annex D: fraud, including fraud affecting the financial interests of the Union. -/
  | fraud
  /-- Annex D: laundering of the proceeds of crime. -/
  | moneyLaundering
  /-- Annex D: counterfeiting currency, including of the euro. -/
  | counterfeitingCurrency
  /-- Annex D: computer-related crime. -/
  | computerCrime
  /-- Annex D: environmental crime. -/
  | environmentalCrime
  /-- Annex D: facilitation of unauthorised entry and residence. -/
  | facilitationOfEntry
  /-- Annex D: murder, grievous bodily injury. -/
  | murder
  /-- Annex D: illicit trade in human organs and tissue. -/
  | organTrade
  /-- Annex D: kidnapping, illegal restraint and hostage-taking. -/
  | kidnapping
  /-- Annex D: racism and xenophobia. -/
  | racismXenophobia
  /-- Annex D: organised or armed robbery. -/
  | armedRobbery
  /-- Annex D: illicit trafficking in cultural goods. -/
  | culturalGoodsTrafficking
  /-- Annex D: swindling. -/
  | swindling
  /-- Annex D: racketeering and extortion. -/
  | racketeering
  /-- Annex D: counterfeiting and piracy of products. -/
  | productPiracy
  /-- Annex D: forgery of administrative documents and trafficking therein. -/
  | documentForgery
  /-- Annex D: forgery of means of payment. -/
  | paymentForgery
  /-- Annex D: illicit trafficking in hormonal substances and other growth promoters. -/
  | hormonalSubstances
  /-- Annex D: illicit trafficking in nuclear or radioactive materials. -/
  | nuclearMaterials
  /-- Annex D: trafficking in stolen vehicles. -/
  | stolenVehicles
  /-- Annex D: rape. -/
  | rape
  /-- Annex D: arson. -/
  | arson
  /-- Annex D: crimes within the jurisdiction of the International Criminal Court. -/
  | iccCrimes
  /-- Annex D: unlawful seizure of aircraft or ships. -/
  | unlawfulSeizure
  /-- Annex D: sabotage. -/
  | sabotage
  deriving DecidableEq, Repr

/-- Annex D: the list of categories, in the order of the Annex. -/
def annexD : List AnnexD :=
  [.criminalOrganisation, .terrorism, .humanTrafficking, .childSexualExploitation,
   .drugTrafficking, .weaponsTrafficking, .corruption, .fraud, .moneyLaundering,
   .counterfeitingCurrency, .computerCrime, .environmentalCrime, .facilitationOfEntry, .murder,
   .organTrade, .kidnapping, .racismXenophobia, .armedRobbery, .culturalGoodsTrafficking,
   .swindling, .racketeering, .productPiracy, .documentForgery, .paymentForgery,
   .hormonalSubstances, .nuclearMaterials, .stolenVehicles, .rape, .arson, .iccCrimes,
   .unlawfulSeizure, .sabotage]

/-- Annex D lists 32 categories. -/
theorem annexD_length : annexD.length = 32 := by decide

/-- Annex D: the list is complete. -/
theorem mem_annexD (c : AnnexD) : c ∈ annexD := by cases c <;> decide

/-! ## Art. 11 and the specific grounds of Chapter IV and V -/

/-- The facts of an EIO relevant to Art. 11 and the additional grounds of Arts. 22, 23, 24, 26,
    27 and 30. -/
structure EIO where
  /-- The measure requested. -/
  measure : Measure
  /-- Art. 4: type of proceedings. -/
  proceedings : Proceedings := .criminal
  /-- Art. 11(1)(a): an immunity, privilege or press-freedom rule makes execution impossible. -/
  immunity : Bool := false
  /-- Art. 11(1)(b): harm to essential national security interests, sources or classified
      intelligence information. -/
  nationalSecurity : Bool := false
  /-- Arts. 11(1)(c), 26(6), 27(5) and 30(5): the measure would be authorised in a similar
      domestic case in the executing State. -/
  authorisedDomestic : Bool := true
  /-- Art. 11(1)(d): execution would be contrary to ne bis in idem. -/
  neBisInIdem : Bool := false
  /-- Art. 11(1)(e): the offence is alleged to have been committed outside the issuing State. -/
  outsideIssuingState : Bool := false
  /-- Art. 11(1)(e): ...and wholly or partially on the territory of the executing State. -/
  onExecutingTerritory : Bool := false
  /-- Art. 11(1)(e) and (g): the conduct is an offence under the law of the executing State. -/
  offenceInExecutingState : Bool := true
  /-- Art. 11(3): the conduct is not an offence there only because the executing State has no
      tax, duty, customs or exchange rule of the same kind. -/
  taxKindOnly : Bool := false
  /-- Art. 11(1)(f): substantial grounds to believe execution would breach Art. 6 TEU and the
      Charter. -/
  fundamentalRights : Bool := false
  /-- Art. 11(1)(g): the Annex D category indicated by the issuing authority, if any. -/
  annexDCategory : Option AnnexD := none
  /-- Art. 11(1)(g): maximum custodial sentence or detention order in the issuing State, in
      months. -/
  maxSentenceMonths : Nat := 0
  /-- Art. 11(1)(h): the measure is restricted in the executing State to a list or threshold of
      offences that does not include this offence. -/
  measureRestricted : Bool := false
  /-- Arts. 22(2)(a), 23(2) and 24(2)(a): the person concerned consents. -/
  consent : Bool := true
  /-- Art. 22(2)(b): the transfer is liable to prolong the detention. -/
  prolongsDetention : Bool := false
  /-- Art. 24(2)(b): the hearing would be contrary to fundamental principles of the law of the
      executing State. -/
  contraryFundamentalPrinciples : Bool := false
  deriving Repr

/-- Art. 11(3): the conduct counts as an offence in the executing State. -/
def EIO.dualCriminality (e : EIO) : Bool := e.offenceInExecutingState || e.taxKindOnly

/-- Art. 11(1)(g): an Annex D category punishable in the issuing State by a maximum of at least
    three years (36 months). -/
def EIO.listedThreeYears (e : EIO) : Bool := e.annexDCategory.isSome && 36 ≤ e.maxSentenceMonths

/-- Art. 11(1) and Arts. 22(2), 24(2), 26(6), 27(5) and 30(5): a ground for non-recognition or
    non-execution. -/
inductive Ground where
  /-- Art. 11(1)(a): immunity or privilege. -/
  | immunity
  /-- Art. 11(1)(b): national security. -/
  | nationalSecurity
  /-- Art. 11(1)(c): Art. 4(b) or (c) proceedings and not authorised domestically. -/
  | notAuthorisedNonCriminal
  /-- Art. 11(1)(d): ne bis in idem. -/
  | neBisInIdem
  /-- Art. 11(1)(e): territoriality combined with lack of double criminality. -/
  | territoriality
  /-- Art. 11(1)(f): fundamental rights. -/
  | fundamentalRights
  /-- Art. 11(1)(g): double criminality. -/
  | doubleCriminality
  /-- Art. 11(1)(h): offence outside the list or threshold of the measure. -/
  | offenceThreshold
  /-- Arts. 22(2)(a), 23(2) and 24(2)(a): no consent. -/
  | noConsent
  /-- Art. 22(2)(b): the transfer would prolong detention. -/
  | prolongsDetention
  /-- Art. 24(2)(b): contrary to fundamental principles of the executing State. -/
  | fundamentalPrinciples
  /-- Arts. 26(6), 27(5) and 30(5): not authorised in a similar domestic case. -/
  | notAuthorisedDomestic
  deriving DecidableEq, Repr

/-- Art. 11(1) and the additional grounds: all grounds, in the order of the Directive. -/
def allGrounds : List Ground :=
  [.immunity, .nationalSecurity, .notAuthorisedNonCriminal, .neBisInIdem, .territoriality,
   .fundamentalRights, .doubleCriminality, .offenceThreshold, .noConsent, .prolongsDetention,
   .fundamentalPrinciples, .notAuthorisedDomestic]

/-- Arts. 22(2) (and 23(2) for consent only), 24(2), 26(6), 27(5) and 30(5): whether the measure
    carries the additional ground. -/
def Measure.extraGround : Measure → Ground → Bool
  | .transferToIssuing, .noConsent => true
  | .transferToIssuing, .prolongsDetention => true
  | .transferToExecuting, .noConsent => true
  | .videoconference s, .noConsent => s
  | .videoconference _, .fundamentalPrinciples => true
  | .accountInformation nb, .notAuthorisedDomestic => nb
  | .operationsInformation nb, .notAuthorisedDomestic => nb
  | .interception, .notAuthorisedDomestic => true
  | _, _ => false

/-- Art. 11(1), 11(2) and the additional grounds: whether ground `g` is available to the
    executing authority. -/
def groundAvailable (e : EIO) : Ground → Bool
  | .immunity => e.immunity
  | .nationalSecurity => e.nationalSecurity
  | .notAuthorisedNonCriminal =>
      (e.proceedings == .administrative || e.proceedings == .judicialInfringement)
        && !e.authorisedDomestic
  | .neBisInIdem => e.neBisInIdem
  | .territoriality => e.outsideIssuingState && e.onExecutingTerritory && !e.dualCriminality
  | .fundamentalRights => e.fundamentalRights
  | .doubleCriminality =>
      !e.dualCriminality && !e.listedThreeYears && !e.measure.alwaysAvailable
  | .offenceThreshold => e.measureRestricted && !e.measure.alwaysAvailable
  | .noConsent => e.measure.extraGround .noConsent && !e.consent
  | .prolongsDetention => e.measure.extraGround .prolongsDetention && e.prolongsDetention
  | .fundamentalPrinciples =>
      e.measure.extraGround .fundamentalPrinciples && e.contraryFundamentalPrinciples
  | .notAuthorisedDomestic =>
      e.measure.extraGround .notAuthorisedDomestic && !e.authorisedDomestic

/-- Art. 11(1): the grounds available in a given case. -/
def grounds (e : EIO) : List Ground := allGrounds.filter (groundAvailable e)

/-- Art. 11(1): refusal is lawful only on an available ground (refusal is optional). -/
def refusalLawful (e : EIO) (g : Ground) : Bool := groundAvailable e g

/-- Art. 11(4): prior consultation of the issuing authority is required before refusing on
    points (a), (b), (d), (e) or (f). -/
def consultationRequired : Ground → Bool
  | .immunity | .nationalSecurity | .neBisInIdem | .territoriality | .fundamentalRights => true
  | _ => false

/-- Art. 11(1)(g): an Annex D offence punishable in the issuing State by a maximum of at least
    three years can never be refused for lack of double criminality under point (g). -/
theorem annexD_no_doubleCriminality (e : EIO) (h1 : e.annexDCategory.isSome = true)
    (h2 : 36 ≤ e.maxSentenceMonths) : groundAvailable e .doubleCriminality = false := by
  have : e.listedThreeYears = true := by
    simp [EIO.listedThreeYears, h1, h2]
  simp [groundAvailable, this]

/-- Art. 11(2): points (g) and (h) never apply to the measures of Art. 10(2). -/
theorem alwaysAvailable_no_g_h (e : EIO) (h : e.measure.alwaysAvailable = true) :
    groundAvailable e .doubleCriminality = false ∧ groundAvailable e .offenceThreshold = false := by
  simp [groundAvailable, h]

/-- Art. 11(3): a lack of the same kind of tax never opens point (g). -/
theorem taxKind_no_doubleCriminality (e : EIO) (h : e.taxKindOnly = true) :
    groundAvailable e .doubleCriminality = false := by
  simp [groundAvailable, EIO.dualCriminality, h]

/-- Art. 11(1)(g): if the conduct is an offence in the executing State, point (g) is closed. -/
theorem dualCriminality_no_g (e : EIO) (h : e.offenceInExecutingState = true) :
    groundAvailable e .doubleCriminality = false := by
  simp [groundAvailable, EIO.dualCriminality, h]

/-- Counterexample for Art. 11(1)(e): an Annex D offence punishable by ten years may still be
    refused on the territoriality ground, which has no Annex D exception. -/
def territorialCase : EIO :=
  { measure := .coercive, annexDCategory := some .computerCrime, maxSentenceMonths := 120,
    offenceInExecutingState := false, outsideIssuingState := true, onExecutingTerritory := true }

/-- Art. 11(1)(e) and (g): the Annex D exception closes (g) but not (e). -/
theorem territorial_counterexample :
    groundAvailable territorialCase .doubleCriminality = false ∧
      groundAvailable territorialCase .territoriality = true := by decide

/-- Non-vacuity witness for `annexD_no_doubleCriminality`: a search for an Annex D fraud
    punishable by five years, not an offence in the executing State, committed in the issuing
    State: no ground at all is available. -/
def annexDWitness : EIO :=
  { measure := .coercive, annexDCategory := some .fraud, maxSentenceMonths := 60,
    offenceInExecutingState := false }

/-- Art. 11(1)(g): the witness satisfies the hypotheses, lacks double criminality, and has no
    available ground. -/
theorem annexDWitness_spec :
    annexDWitness.annexDCategory.isSome = true ∧ 36 ≤ annexDWitness.maxSentenceMonths ∧
      annexDWitness.dualCriminality = false ∧ grounds annexDWitness = [] := by decide

/-- Counterexample for Art. 11(1)(g): an Annex D offence punishable by two years only is
    refusable for lack of double criminality. -/
theorem annexD_short_sentence_refusable :
    groundAvailable { annexDWitness with maxSentenceMonths := 24 } .doubleCriminality = true := by
  decide

/-- Counterexample for Art. 11(1)(g): a serious offence outside Annex D (ten years) is
    refusable for lack of double criminality: the threshold alone does not help. -/
theorem nonListed_long_sentence_refusable :
    groundAvailable { annexDWitness with annexDCategory := none, maxSentenceMonths := 120 }
      .doubleCriminality = true := by decide

/-- Art. 23(2): only Art. 22(2)(a) applies to transfers to the executing State, not the prolonged
    detention ground of Art. 22(2)(b). -/
theorem transferToExecuting_no_prolongation (e : EIO) (h : e.measure = .transferToExecuting) :
    groundAvailable e .prolongsDetention = false := by
  simp [groundAvailable, h, Measure.extraGround]

/-- Art. 24(2)(a): a witness heard by videoconference cannot block execution by refusing
    consent. -/
theorem witness_consent_irrelevant (e : EIO) (h : e.measure = .videoconference false) :
    groundAvailable e .noConsent = false := by
  simp [groundAvailable, h, Measure.extraGround]

/-! ## Art. 9: recognition -/

/-- Art. 9: what the executing authority does with an EIO it receives. -/
inductive Decision where
  /-- Art. 9(3): return the EIO to the issuing State. -/
  | returnToIssuingState
  /-- Art. 11: refuse recognition or execution. -/
  | refuse
  /-- Art. 15: postpone. -/
  | postpone
  /-- Art. 9(1): recognise without further formality and execute. -/
  | recognise
  deriving DecidableEq, Repr

/-- Art. 9(1) and 9(3): an EIO not issued by an Art. 2(c) authority is returned; otherwise it is
    recognised unless the authority invokes an available ground (`invoked`) or a ground for
    postponement (`postpones`, Art. 15). An invoked ground that is not available is ignored. -/
def decide9 (auth : IssuingAuthority) (e : EIO) (invoked : Option Ground) (postpones : Bool) :
    Decision :=
  if !auth.qualifies then .returnToIssuingState
  else match invoked with
    | some g => if groundAvailable e g then .refuse else if postpones then .postpone else .recognise
    | none => if postpones then .postpone else .recognise

/-- Art. 9(1): without an available ground and without postponement, the EIO is recognised. -/
theorem recognised_without_ground (auth : IssuingAuthority) (e : EIO) (h : auth.qualifies = true)
    (hg : grounds e = []) (g : Option Ground) :
    decide9 auth e g false = .recognise := by
  cases g with
  | none => simp [decide9, h]
  | some g =>
    have : groundAvailable e g = false := by
      cases hga : groundAvailable e g
      · rfl
      · have hm : g ∈ grounds e := by
          simp only [grounds, List.mem_filter]
          exact ⟨by cases g <;> decide, hga⟩
        rw [hg] at hm; cases hm
    simp [decide9, h, this]

/-! ## Art. 10: recourse to a different measure -/

/-- Art. 10: outcome of the choice of measure. -/
inductive Art10Outcome where
  /-- The measure indicated in the EIO is carried out. -/
  | asIndicated
  /-- Art. 10(1) or 10(3): another measure is used (the issuing authority is first informed,
      Art. 10(4)). -/
  | otherMeasure
  /-- Art. 10(5): the assistance cannot be provided. -/
  | notifyImpossible
  deriving DecidableEq, Repr

/-- Art. 10(1), 10(2), 10(3) and 10(5): `existsInLaw` and `availableDomestic` describe the
    measure under the law of the executing State; `alternative` whether another measure gives the
    same result; `lessIntrusive` whether the executing authority opts for a less intrusive one. -/
def art10 (m : Measure) (existsInLaw availableDomestic alternative lessIntrusive : Bool) :
    Art10Outcome :=
  if !m.alwaysAvailable && (!existsInLaw || !availableDomestic) then
    if alternative then .otherMeasure else .notifyImpossible
  else if lessIntrusive then .otherMeasure else .asIndicated

/-- Art. 10(2): a measure that is always available never ends in impossibility. -/
theorem alwaysAvailable_never_impossible (m : Measure) (h : m.alwaysAvailable = true)
    (a b c d : Bool) : art10 m a b c d ≠ .notifyImpossible := by
  unfold art10; cases d <;> simp [h]

/-- Art. 10(4): the issuing authority must first be informed when another measure is used. -/
def informBeforeOtherMeasure (o : Art10Outcome) : Bool := o == .otherMeasure

/-! ## Arts. 12 and 15: time limits and postponement -/

/-- Art. 15(1): grounds for postponement: prejudice to an ongoing investigation or prosecution
    (point (a)), or the objects, documents or data are used in other proceedings (point (b)). -/
def mayPostpone (prejudicesInvestigation usedElsewhere : Bool) : Bool :=
  prejudicesInvestigation || usedElsewhere

/-- Art. 15(2): once the ground has ceased, the authority must execute forthwith and inform the
    issuing authority. -/
def mustResume (postponed groundCeased : Bool) : Bool := postponed && groundCeased

/-- Art. 12(3) and 12(5): last day (day number) for the recognition decision: 30 days after
    receipt, extended by `ext` days, capped at 30, if the issuing State was informed. -/
def decisionDeadline (hol : List Date) (received : Date) (informed : Bool) (ext : Nat) : Nat :=
  periodEnd hol received (.days (30 + if informed then min ext 30 else 0))

/-- Art. 12(4): last day for execution, 90 days after the decision, unless there is a ground for
    postponement (Art. 15) or the evidence is already held by the executing State. -/
def executionDeadline (hol : List Date) (decision : Date) (postponed evidenceHeld : Bool) :
    Option Nat :=
  if postponed || evidenceHeld then none else some (periodEnd hol decision (.days 90))

/-- Art. 12(3): the decision deadline is at least 30 days after receipt. -/
theorem decisionDeadline_ge (hol : List Date) (r : Date) (i : Bool) (ext : Nat) :
    r.toDays + 30 ≤ decisionDeadline hol r i ext := by
  unfold decisionDeadline
  have := days_le_periodEnd hol r (30 + if i then min ext 30 else 0)
  omega

/-- Art. 12(5): before the working-day adjustment, the decision period is never more than
    60 days. -/
theorem decisionPeriod_le_60 (r : Date) (i : Bool) (ext : Nat) :
    Period.lastDay r (.days (30 + if i then min ext 30 else 0)) ≤ r.toDays + 60 := by
  simp only [Period.lastDay]
  cases i <;> simp <;> omega

/-- Art. 12(4): execution is due at least 90 days after the decision. -/
theorem executionDeadline_ge (hol : List Date) (d : Date) (n : Nat)
    (h : executionDeadline hol d false false = some n) : d.toDays + 90 ≤ n := by
  simp only [executionDeadline] at h
  simp at h
  have := days_le_periodEnd hol d 90
  omega

/-- Art. 12(3) and 12(4): the deadlines are in order: for a decision taken on or after receipt,
    execution is due at least 90 days after receipt (the 90 days run from the actual decision,
    not from the end of the 30-day period). -/
theorem deadlines_in_order (hol : List Date) (r d : Date) (h : r ≤ d) (n : Nat)
    (hn : executionDeadline hol d false false = some n) : r.toDays + 90 ≤ n := by
  have h1 := executionDeadline_ge hol d n hn
  have h2 : r.toDays ≤ d.toDays := h
  omega

/-- Art. 12(4): a later decision never gives an earlier execution deadline. -/
theorem executionDeadline_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    executionDeadline hol a false false ≤ executionDeadline hol b false false := by
  simp only [executionDeadline]
  simp
  exact periodEnd_days_mono h hol 90

/-- Art. 12: the timeline of the execution of an EIO (dates in the executing State). -/
structure Timeline where
  /-- Art. 12(3): receipt by the competent executing authority. -/
  received : Date
  /-- Art. 12(3): the recognition decision. -/
  decided : Date
  /-- Art. 12(4): the measure is carried out. -/
  executed : Date
  /-- Art. 12(5): the issuing State was informed of the delay of the decision. -/
  decisionDelayInformed : Bool := false
  /-- Art. 12(5): the extension used, in days. -/
  extension : Nat := 0
  /-- Art. 12(4) and Art. 15: a ground for postponement exists. -/
  postponed : Bool := false
  /-- Art. 12(4): the evidence is already in the possession of the executing State. -/
  evidenceHeld : Bool := false
  /-- Art. 12(6): the issuing State was informed of the delay of execution. -/
  executionDelayInformed : Bool := false
  /-- Art. 12(2): the specific date on which the issuing authority asked for the measure. -/
  specificDate : Option Date := none
  /-- Art. 12(5): the issuing State was informed that the specific date could not be met. -/
  specificDateDelayInformed : Bool := false
  deriving Repr

/-- Art. 12(2) and 12(5): a specific date indicated by the issuing authority is respected, or
    the issuing State was informed that it could not be met. -/
def Timeline.specificDateOk (t : Timeline) : Bool :=
  match t.specificDate with
  | none => true
  | some d => decide (t.executed.toDays ≤ d.toDays) || t.specificDateDelayInformed

/-- Art. 12(2) to 12(6): the decision is taken within the (possibly extended) time limit, the
    measure is carried out within 90 days unless that limit does not apply or the issuing State
    was informed of the delay (Art. 12(6) sets no cap), and a specific date is met or its delay
    reported (Art. 12(5)). -/
def Timeline.compliant (hol : List Date) (t : Timeline) : Bool :=
  (decide (t.decided.toDays ≤ decisionDeadline hol t.received t.decisionDelayInformed t.extension)
    && match executionDeadline hol t.decided t.postponed t.evidenceHeld with
      | none => true
      | some n => decide (t.executed.toDays ≤ n) || t.executionDelayInformed)
    && t.specificDateOk

/-- Art. 12(3) and 12(4): a decision within 30 days of receipt and an execution within 90 days
    of the decision always comply (no specific date requested). -/
theorem compliant_of_within (hol : List Date) (t : Timeline)
    (h1 : t.decided.toDays ≤ t.received.toDays + 30)
    (h2 : t.executed.toDays ≤ t.decided.toDays + 90) (hs : t.specificDate = none) :
    t.compliant hol = true := by
  have a := decisionDeadline_ge hol t.received t.decisionDelayInformed t.extension
  have b := days_le_periodEnd hol t.decided 90
  unfold Timeline.compliant Timeline.specificDateOk executionDeadline
  rw [hs]
  cases t.postponed <;> cases t.evidenceHeld <;> simp <;> omega

/-! ## Arts. 22 and 23: temporary transfer -/

/-- Art. 22(7): custody in the issuing State is deducted from the detention still to be served
    in the executing State (days). -/
def remainingDetention (remaining custodyAbroad : Nat) : Nat := remaining - custodyAbroad

/-- Art. 22(9): the immunity of Art. 22(8) ceases if the person, having had an opportunity to
    leave for 15 consecutive days, remained or left and returned. -/
def immunityCeased (opportunityDays : Nat) (remained returned : Bool) : Bool :=
  decide (15 ≤ opportunityDays) && (remained || returned)

/-- Art. 22(9): with fewer than 15 days of opportunity the immunity never ceases. -/
theorem immunity_kept_before_15 (d : Nat) (h : d < 15) (r s : Bool) :
    immunityCeased d r s = false := by
  simp [immunityCeased]; omega

/-- Arts. 22(10), 23(3) and 30(8): which State bears a cost. -/
inductive Payer where
  /-- The issuing State. -/
  | issuingState
  /-- The executing State. -/
  | executingState
  deriving DecidableEq, Repr

/-- Arts. 21, 22(10), 23(3) and 30(8): items of cost. -/
inductive CostItem where
  /-- Art. 21(1): costs undertaken on the territory of the executing State. -/
  | executionOnTerritory
  /-- Arts. 22(10) and 23(3): transfer of the person to and from the other State. -/
  | personTransfer
  /-- Art. 30(8): transcription, decoding and decrypting of intercepted communications. -/
  | transcription
  deriving DecidableEq, Repr

/-- Art. 21(1): the executing State bears the costs on its territory unless otherwise provided;
    Arts. 22(10), 23(3) and 30(8) put transfer and transcription costs on the issuing State. -/
def costPayer : CostItem → Payer
  | .executionOnTerritory => .executingState
  | .personTransfer => .issuingState
  | .transcription => .issuingState

/-! ## Arts. 26 and 27: banking information -/

/-- Art. 26: an account found at a bank in the executing State. -/
structure Account where
  /-- Art. 26(1): held or controlled by the person subject to the proceedings. -/
  heldOrControlled : Bool
  /-- Art. 26(3): the person has powers of attorney over it. -/
  powerOfAttorney : Bool
  /-- Art. 26(4): the information is in the possession of the bank. -/
  inBankPossession : Bool := true
  deriving Repr

/-- Art. 26(1), 26(3) and 26(4): the account is reported if held or controlled, or covered by a
    power of attorney when the EIO asks for it, and only if the bank has the information. -/
def reportAccount (askPowersOfAttorney : Bool) (a : Account) : Bool :=
  a.inBankPossession && (a.heldOrControlled || (askPowersOfAttorney && a.powerOfAttorney))

/-- Art. 26(5) and Art. 27(4): the issuing authority must state why the information is of
    substantial value (Art. 26) or relevant (Art. 27); for Art. 26 also why it presumes that banks
    in the executing State hold the account. -/
def bankEIOComplete (isArt26 reasonsStated groundsForPresumption : Bool) : Bool :=
  reasonsStated && (!isArt26 || groundsForPresumption)

/-! ## Arts. 30 and 31: interception of telecommunications -/

/-- Art. 30(2): where several Member States can give the full technical assistance, priority goes
    to the State where the subject is or will be (Member States as numbers). -/
def chooseInterceptionState (candidates : List Nat) (subjectState : Nat) : Option Nat :=
  if subjectState ∈ candidates then some subjectState else candidates.head?

/-- Art. 30(3) and 30(4): mandatory contents of an interception EIO. -/
def interceptionEIOComplete (subjectInfo duration technicalData reasons : Bool) : Bool :=
  subjectInfo && duration && technicalData && reasons

/-- Art. 30(2): the subject's State always gets priority when it is a candidate. -/
theorem subjectState_priority (cs : List Nat) (s : Nat) (h : s ∈ cs) :
    chooseInterceptionState cs s = some s := by
  simp [chooseInterceptionState, h]

/-- Art. 31(1): when the notified State must be notified. -/
inductive NotificationTime where
  /-- Art. 31(1)(a): before the interception. -/
  | prior
  /-- Art. 31(1)(b): immediately on becoming aware, during or after the interception. -/
  | onAwareness
  deriving DecidableEq, Repr

/-- Art. 31(1): no technical assistance from the State whose territory is used means a
    notification; it is prior if the intercepting State knew at the time of the order that the
    subject is or will be there. -/
def notification (assistanceNeeded knownAtOrder : Bool) : Option NotificationTime :=
  if assistanceNeeded then none else if knownAtOrder then some .prior else some .onAwareness

/-- Art. 31(3): last minute (exclusive) for the notified State's objection: 96 hours after
    receipt of the notification (minutes). -/
def objectionDeadline (receivedAt : Nat) : Nat := GDPR.Breach.hourPeriodEnd 96 receivedAt

/-- Art. 31(3): the notified State may require the interception not to be carried out or to be
    terminated, and restrict the use of material, only where it would not be authorised in a
    similar domestic case and the objection is sent within the 96 hours. -/
def objectionEffective (authorisedDomestic : Bool) (receivedAt objectedAt : Nat) : Bool :=
  !authorisedDomestic && decide (objectedAt < objectionDeadline receivedAt)

/-- Art. 31(3): an objection sent within 96 clock hours of receipt is in time. -/
theorem objection_within_96h (r t : Nat) (h : t ≤ r + 96 * 60) :
    objectionEffective false r t = true := by
  simp only [objectionEffective, objectionDeadline, GDPR.Breach.hourPeriodEnd, Bool.not_false,
    Bool.true_and]
  exact decide_eq_true (by omega)

/-- Art. 31(3): an interception that would be authorised domestically cannot be stopped. -/
theorem no_objection_if_authorised (r t : Nat) : objectionEffective true r t = false := by
  simp [objectionEffective]

/-- Art. 39 of 32014L0041: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art39Addressees : List String := ["Member States"]

end EuLaw.CriminalProcedure.InvestigationOrder

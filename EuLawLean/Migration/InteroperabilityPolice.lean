import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Migration.Interoperability

/-!
# Regulation (EU) 2019/818: interoperability of EU information systems (police and judicial cooperation, asylum and migration)

Regulation (EU) 2019/818 of the European Parliament and of the Council of 20 May 2019 on
establishing a framework for interoperability between EU information systems in the field of
police and judicial cooperation, asylum and migration and amending Regulations (EU) 2018/1726,
(EU) 2018/1862 and (EU) 2019/816, OJ L 135, 22.5.2019, p. 85,
ELI <http://data.europa.eu/eli/reg/2019/818/oj>, CELEX 32019R0818.

Its twin, Regulation (EU) 2019/817 (borders and visa), is modelled in
`EuLaw.Migration.Interoperability`. Where the two texts are the same (the colour rules of
Arts. 28 and 30 to 33, the access rules of Art. 26(2) to (4), the Art. 48 periods, the
transitional periods), this module reuses the definitions and theorems of that module; what is
specific to this Regulation (scope, sources of the shared BMS and the CIR, triggers, the
authorities responsible for manual verification, Art. 22 limited to Eurodac, the Eurodac clause
of Art. 75) is defined here.

## Version used

Consolidated version 02019R0818-20260612 (CELLAR), which includes M1, Regulation (EU) 2021/1133;
M3, Regulation (EU) 2021/1151 (Art. 18(1a) and (1b), Art. 68(1a) and (1b)); M4, Regulation (EU)
2024/982 (Art. 6(2)(d), the Prüm II router); M5, Regulation (EU) 2024/1352 (screening:
Art. 20a, Art. 24(2a) and the references to Art. 20a in Arts. 7, 17, 18 and 24); M6, Regulation
(EU) 2024/1358 (the Eurodac recast: Arts. 4(20), 10(1), 13(1)(c), 18(1)(a), 26(1)(c) to (h),
27(1)(c), 29(1)(c) to (h), 47(3), 50); M7, Regulation (EU) 2025/13 (advance passenger
information: Art. 39(1), CRRS, not modelled); and corrigendum C1 (OJ L 10, 15.1.2020, p. 5).
The consolidated header lists M2, Regulation (EU) 2021/1150, without a marker, and no M2 marker
appears in the body: its text was not read in this run, so any change it makes is not modelled.
CELLAR records no amending act dated after the consolidated version.
Pending proposals were not checked against their text; none is modelled.

The start-of-operations dates of the ESP, the shared BMS, the CIR, the MID, the data quality
mechanisms and the CRRS are set by Commission implementing acts (Art. 68) that were not read in
this run, nor was the date from which Regulation (EU) 2024/1358 applies (Art. 75, ninth
paragraph: this Regulation applies to Eurodac from that date): they are parameters (`Dates`,
`none` = not determined or not checked), and no date is asserted. CELLAR links no judgment of
the Court of Justice to this Regulation; none is cited.

## Checked figures and rules

* Art. 1: the six EU information systems and the four components (ESP, shared BMS, CIR, MID);
  Art. 1(4) and Art. 2(2)(f): designated authorities' access to the EES, VIS, ETIAS and Eurodac.
* Art. 2(1)(a) to (g): the objectives; Art. 20(5) limits national identification measures to
  the purposes of Art. 2(1)(b) and (c).
* Art. 3(1): this Regulation applies to Eurodac, SIS and ECRIS-TCN (Regulation 2019/817 covers
  the EES, VIS, ETIAS and SIS: the twins together cover all six, overlapping only on SIS).
* Art. 7(2): Member State authorities and Union agencies shall use the ESP for Eurodac,
  ECRIS-TCN and the CIR; Art. 7(3): Member State authorities may use it for Central SIS;
  Art. 7(4): Union agencies shall use it for Central SIS where Union law so provides;
  Art. 7(5): Europol data, optional. Art. 11(3) and Art. 63(1): the obligations of Art. 7(2)
  and (4) do not apply during a technical failure, nor for two years from the start of the ESP,
  extendable once by no more than one year (Art. 63(2)).
* Art. 9(4) and (6): replies only from systems to which the user has access; Art. 9(5) and
  Art. 68(1), second subparagraph: the Interpol databases are queried only once Art. 9(5) can be
  complied with, which does not delay the start of the ESP.
* Arts. 10(3), 16(3), 24(7) and 36(3): logs erased one year after creation unless monitoring
  procedures already begun need them; Art. 24(2) to (6): fields of the CIR logs (Art. 22 logs
  at eu-LISA without the purpose, which the Member State logs with the national file
  reference); Art. 24(4): Art. 22 logs verified at intervals not exceeding six months;
  Art. 24(5): Union agencies log only Art. 21 and Art. 22 queries.
* Art. 13(1)(a) to (c): shared BMS templates from SIS (palm prints excluded), ECRIS-TCN and
  Eurodac data. Art. 15: templates kept only while the biometric data are in the CIR or SIS.
* Arts. 17(1) and 18(1)(a) and (b): the CIR holds an individual file for persons in the EES,
  VIS, ETIAS, Eurodac and ECRIS-TCN; under this Regulation its data come from Eurodac and
  ECRIS-TCN. Art. 18(1a) and (1b): the ECRIS-TCN flag of Art. 5(1)(c) of Regulation 2019/816,
  stored separately for Arts. 9a and 22b of Regulation 767/2008 and Art. 20 of Regulation
  2018/1240, accessible only as Art. 5(7) of Regulation 2019/816 provides.
* Art. 19(2), Art. 32(3) and Art. 33(3): white or red links between CIR systems merge the files.
* Art. 20: identification by police authorities (circumstances (a) to (e), not against minors
  under 12 unless in the best interests of the child, national legislative measures, live
  biometric data in the presence of the person, identity data as a fallback); Art. 20(3): data
  of Art. 18(1). Art. 20a: screening authorities, data of Art. 18(1) of both Regulations.
* Art. 21: access of the verifying authority to yellow links and of the Art. 26(2) authorities
  to red links.
* Art. 22: designated authorities and Europol, in a specific case, on reasonable grounds, for
  a terrorist or serious criminal offence (Art. 4(21) and (22)), learn only whether data are in
  Eurodac; after a match, a request for full access or a recorded justification. Art. 64:
  Art. 22 applies from the start of the CIR.
* Art. 23(2): the individual file is kept while data remain in at least one of the systems
  whose data are in the CIR; a link does not affect retention.
* Art. 26(1)(a) to (h) and Art. 29(1)(a) to (h): the authorities responsible for manual
  verification (SIRENE Bureau, central authorities of the convicting Member State, Eurodac
  authorities by Chapter II, III, IV, V, VI or VIII of Regulation 2024/1358); Art. 29(2): the
  SIRENE Bureau of the alerting State for links to arrest, missing persons, judicial procedure
  and check alerts. Art. 26(2) to (4): red, white and green links.
* Art. 27(1)(a) to (c): detection launched on SIS alerts on persons under Chapters VI to IX of
  Regulation 2018/1862, ECRIS-TCN records and Eurodac datasets; Art. 27(2): shared BMS when the
  data contain biometric data; Art. 27(5): only across different systems.
* Arts. 28 and 30 to 33: the colours, reused from the twin (same text): white or yellow on
  creation, green, red or white after manual verification. Art. 29(3): the assessment takes
  place "without delay"; this Regulation sets no hour figure (the 12-hour border target is in
  Art. 29(4) of Regulation 2019/817 only).
* Art. 31(3), Art. 32(7), Art. 33(5): action on evidence of a wrong link. Art. 32(2): no legal
  consequence solely from a red link. Art. 32(4), Art. 33(4): information of the person.
* Art. 34: the identity confirmation file. Art. 35: kept while the linked data are in two or
  more systems.
* Art. 37(2): only data meeting the minimum quality standards may be entered; Art. 37(5):
  evaluation one year after the mechanisms are established and every year thereafter.
* Art. 39(1) and (4)(c): the CRRS serves SIS, Eurodac and ECRIS-TCN.
* Art. 40: controllers (Member State authorities; the European Border and Coast Guard Agency
  for the ETIAS Central Unit); Art. 41: eu-LISA is processor.
* Art. 46: compensation, with exemption on proof of non-responsibility; liability of a Member
  State for damage to the components.
* Art. 48: reply within 45 days, extendable by 15; contact within seven days; check within 30
  days, extendable by 15 (reused from the twin).
* Arts. 51(3) and 52: audits at least every four years. Art. 53(3): joint report by
  12 June 2021 and every two years.
* Art. 54(4) and (5): Programme Management Board of at most 10 members (seven from the eu-LISA
  Management Board, the Advisory Group chair, one eu-LISA member, one Commission member),
  meeting at least three times per quarter.
* Art. 65: transitional detection by the ETIAS Central Unit for one year from eu-LISA's
  notification of the MID test, with biometric data only, on data in the EES, VIS, Eurodac and
  SIS; extensions of six months, renewable twice; the SIRENE Bureau of the alerting State
  verifies links to SIS alerts other than return, refusal-of-entry and object alerts
  (Art. 65(4)); notification only once no link is yellow (Art. 65(6)).
* Art. 66(3) and (4): EUR 32 077 000 from the EUR 791 000 000 envelope: EUR 22 861 000 to
  eu-LISA, EUR 9 072 000 to Europol, EUR 144 000 to CEPOL (the sum is proved).
* Art. 67(1): consolidated list of authorities published within three months of the start.
* Art. 68(1) to (6): the conditions for each start date, set within 30 days of adoption;
  Art. 68(1a) and (1b): the ESP for VIS and ETIAS automated processing.
* Art. 69(2) and (6): delegation for five years from 11 June 2019; objection within two months,
  extendable by two.
* Art. 74(2) to (6) and (9): reporting dates.
* Art. 75: entry into force on the twentieth day after publication (11 June 2019); component
  provisions from the Art. 68 dates; Arts. 6, 12, 17, 25, 38, 42, 54, 56, 58, 66, 67, 69, 70,
  71, 73 and 74(1) from 11 June 2019; Eurodac from the date the recast applies.

## Assumptions

* Colours: the twin's encoding applies (biometric data same, different or absent; identity
  data same, similar or different; travel document data same or not). The overlap of
  Art. 30(1)(a) and Art. 33(1)(a) (same biometric data, similar identity data) and the residual
  matches covered by neither article are white, following Art. 28(3); findings that fit none of
  Arts. 31, 32 and 33(1)(d) get no colour.
* Art. 27(1)(c) lists articles of Regulation 2024/1358, Art. 29(1)(c) to (h) its chapters; that
  Regulation was not read, so a Eurodac trigger carries the chapter of the transmitting
  authority, and no mapping of articles to chapters is asserted. Likewise, whether an SIS alert
  falls under Chapters VI to IX of Regulation 2018/1862 is an input, and no mapping to the alert
  kinds of Art. 29(2) is asserted.
* Art. 75, ninth paragraph: the Eurodac trigger and Art. 22 (which concerns only Eurodac) apply
  once the date from which the recast applies (a parameter) is reached.
* Art. 68(1a) and (1b): "without prejudice to paragraph 1" read as: the ESP operates for those
  purposes from the earlier of the general date and the VIS or ETIAS date (parameters).
* Art. 7(4): where Union law does not provide for it, nothing is said; the model only says
  whether use of the ESP is mandatory.
* Periods in days follow Regulation 1182/71 through the twin's functions; periods in months or
  years use `Date.addMonths` (same day number, clamped to the end of a shorter month).
-/

namespace EuLaw.Migration.InteroperabilityPolice

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Migration.Interoperability (InfoSystem euInformationSystems mem_euInformationSystems
  Component StartDates applies startDateWithinLimit AccessRights Storage Comparison Colour Finding
  Bio Ident TravelDoc automatedColour verifiedColour AlertKind Offence IdentificationQuery
  Circumstance QueryData EvidenceAction midRetained mergesIndividualFiles logLastDay logMayBeKept
  verificationIntervalOk espTransitionLastDay espExtensionValid midTransitionLastDay
  midExtensionsValid assessmentDeadline art22FollowUpOk redAccess whiteAccess greenAccess)

/-! ## Systems and objectives (Arts. 1 to 4, 13, 17, 18, 39) -/

/-- Art. 3(1): this Regulation applies to Eurodac, SIS and ECRIS-TCN. -/
def inScope : InfoSystem → Bool
  | .eurodac | .sis | .ecrisTCN => true
  | _ => false

/-- Art. 3(1) of this Regulation and of Regulation 2019/817: together the twins cover every EU
    information system (Art. 4(15)), and they overlap only on SIS. -/
theorem twin_scopes (s : InfoSystem) :
    (inScope s || Interoperability.inScope s) = true ∧
      ((inScope s && Interoperability.inScope s) = true ↔ s = .sis) := by
  cases s <;> decide

/-- Art. 13(1)(a) to (c): systems whose biometric data feed the shared BMS under this
    Regulation (SIS, ECRIS-TCN, Eurodac). -/
def sbmsSource : InfoSystem → Bool
  | .sis | .ecrisTCN | .eurodac => true
  | _ => false

/-- Art. 13(1) of both Regulations: every system except ETIAS feeds the shared BMS. -/
theorem sbms_sources_combined (s : InfoSystem) :
    (sbmsSource s || Interoperability.sbmsSource s) = (s != .etias) := by
  cases s <;> rfl

/-- Art. 18(1)(a) and (b): systems whose data the CIR stores under this Regulation (Eurodac and
    ECRIS-TCN). -/
def cirSource : InfoSystem → Bool
  | .eurodac | .ecrisTCN => true
  | _ => false

/-- Art. 17(1) and Art. 18(1) of both Regulations: together the twins fill the CIR with the data
    of exactly the five systems of Art. 17(1) (all but SIS). -/
theorem cir_sources_combined (s : InfoSystem) :
    (cirSource s || Interoperability.cirSource s) = Interoperability.inCIR s := by
  cases s <;> rfl

/-- Art. 1(4) and Art. 2(2)(f): the systems to which designated authorities and Europol have
    streamlined access (EES, VIS, ETIAS, Eurodac). -/
def designatedAccessSystems : List InfoSystem := [.ees, .vis, .etias, .eurodac]

/-- Art. 39(1) and (4)(c): the systems connected to the CRRS under this Regulation. -/
def crrsSystems : List InfoSystem := [.sis, .eurodac, .ecrisTCN]

/-- Art. 39(1) and Art. 3(1): the CRRS serves exactly the systems in scope. -/
theorem crrs_in_scope (s : InfoSystem) : crrsSystems.contains s = inScope s := by
  cases s <;> rfl

/-- Art. 2(1)(a) to (g): the objectives of this Regulation. -/
inductive Objective where
  /-- (a) border checks at external borders. -/
  | borderChecks
  /-- (b) preventing and combating illegal immigration. -/
  | illegalImmigration
  /-- (c) a high level of security in the area of freedom, security and justice. -/
  | security
  /-- (d) the common visa policy. -/
  | visaPolicy
  /-- (e) examination of applications for international protection. -/
  | internationalProtection
  /-- (f) terrorist offences and other serious criminal offences. -/
  | seriousCrime
  /-- (g) identification of unknown persons and human remains after a disaster. -/
  | unknownPersons
  deriving DecidableEq, Repr

/-- Art. 20(5): national legislative measures specify purposes of identification within
    Art. 2(1)(b) and (c) only. -/
def art20NationalPurposeOk : Objective → Bool
  | .illegalImmigration | .security => true
  | _ => false

/-- Art. 18(1a) and (1b): purposes for which the CIR stores, logically separated, the ECRIS-TCN
    flag of Art. 5(1)(c) of Regulation 2019/816. -/
inductive FlagPurpose where
  /-- Art. 18(1a): Arts. 9a and 22b of Regulation 767/2008 (VIS). -/
  | visAutomatedProcessing
  /-- Art. 18(1b): Art. 20 of Regulation 2018/1240 (ETIAS). -/
  | etiasAutomatedProcessing
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 18(1a) and (1b): the flag is accessible only for those purposes and only in the manner
    of Art. 5(7) of Regulation 2019/816. -/
def ecrisFlagAccessible (p : FlagPurpose) (inArt5_7Manner : Bool) : Bool :=
  p != .other && inArt5_7Manner

/-! ## Dates (Arts. 63 to 69, 75) -/

/-- Art. 75: publication in OJ L 135 of 22 May 2019. -/
def published : Date := ⟨2019, 5, 22⟩

/-- Art. 75, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 75: entry into force on 11 June 2019, the same day as Regulation 2019/817. -/
theorem entryIntoForce_eq :
    entryIntoForce = ⟨2019, 6, 11⟩ ∧ entryIntoForce = Interoperability.entryIntoForce := by
  decide

/-- Art. 75, eighth paragraph: the articles applying from 11 June 2019. -/
def earlyArticles : List String :=
  ["6", "12", "17", "25", "38", "42", "54", "56", "58", "66", "67", "69", "70", "71", "73", "74(1)"]

/-- Art. 68 and Art. 75: the facilities whose start is set by implementing act. -/
inductive Facility where
  /-- Art. 68(1): the ESP. -/
  | esp
  /-- Art. 68(2): the shared BMS. -/
  | sbms
  /-- Art. 68(3): the CIR. -/
  | cir
  /-- Art. 68(4): the MID. -/
  | mid
  /-- Art. 68(5): the data quality mechanisms, indicators and minimum standards. -/
  | dataQuality
  /-- Art. 68(6): the CRRS. -/
  | crrs
  deriving DecidableEq, Repr

/-- Art. 68 and Art. 75: dates set outside the text (`none`: not determined or not checked in
    this run). -/
structure Dates where
  /-- Art. 68(1) to (4): the four components. -/
  start : StartDates := {}
  /-- Art. 68(5): data quality. -/
  dataQuality : Option Date := none
  /-- Art. 68(6): the CRRS. -/
  crrs : Option Date := none
  /-- Art. 75, ninth paragraph: the date from which the recast of Regulation 603/2013
      (Regulation 2024/1358) applies. -/
  eurodacRecast : Option Date := none
  /-- Art. 68(1a): start of operations of VIS under Art. 11 of Regulation 2021/1134. -/
  visStart : Option Date := none
  /-- Art. 68(1b): the date the conditions of Art. 88 of Regulation 2018/1240 are met. -/
  etiasArt88 : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 75: whether a date set outside the text has been reached on day `d`. -/
def onOrAfter (start : Option Date) (d : Date) : Bool :=
  match start with
  | some x => decide (x ≤ d)
  | none => false

/-- Art. 68(1) to (6): the start date of a facility. -/
def Dates.facility (s : Dates) : Facility → Option Date
  | .esp => s.start.esp
  | .sbms => s.start.sbms
  | .cir => s.start.cir
  | .mid => s.start.mid
  | .dataQuality => s.dataQuality
  | .crrs => s.crrs

/-- Art. 75, second to seventh paragraphs, and Art. 68(8): the provisions on a facility apply
    from its start date. -/
def Dates.appliesTo (s : Dates) (f : Facility) (d : Date) : Bool := onOrAfter (s.facility f) d

/-- Art. 75: for the CIR, the same rule as Art. 79 of Regulation 2019/817 on the same dates. -/
theorem appliesTo_cir (s : Dates) (d : Date) : s.appliesTo .cir d = applies s.start .cir d := rfl

/-- Art. 75, ninth paragraph: this Regulation applies in relation to Eurodac from the date the
    recast applies. -/
def eurodacApplies (s : Dates) (d : Date) : Bool := onOrAfter s.eurodacRecast d

/-- Art. 68(1) to (6): the conditions for the Commission to set a start date. -/
structure StartConditions where
  /-- Point (a) of each paragraph: the implementing and delegated measures adopted. -/
  measuresAdopted : Bool
  /-- Point (b): eu-LISA declared the comprehensive test completed. -/
  testDone : Bool
  /-- Point (c): technical and legal arrangements validated and notified. -/
  arrangementsValidated : Bool
  /-- Art. 68(2)(d), (3)(d) and (4)(e): the data quality test of Art. 68(5)(b) completed. -/
  qualityTestDone : Bool
  /-- Art. 68(4)(d): the ETIAS Central Unit notified the end of the Art. 65 period. -/
  etiasNotified : Bool
  /-- Art. 68(4)(e): the tests of Art. 68(1)(b), (2)(b) and (3)(b) completed. -/
  otherTestsDone : Bool
  deriving DecidableEq, Repr

/-- Art. 68(1) to (6): the conditions required for each facility. -/
def startConditionsMet (f : Facility) (c : StartConditions) : Bool :=
  match f with
  | .esp | .crrs => c.measuresAdopted && c.testDone && c.arrangementsValidated
  | .sbms | .cir => c.measuresAdopted && c.testDone && c.arrangementsValidated && c.qualityTestDone
  | .mid =>
    c.measuresAdopted && c.testDone && c.arrangementsValidated && c.qualityTestDone &&
      c.etiasNotified && c.otherTestsDone
  | .dataQuality => c.measuresAdopted && c.testDone

/-- Art. 68(4)(d) and Art. 65(6): the MID cannot start before the ETIAS Central Unit notified
    the end of the transitional detection. -/
theorem mid_needs_etias_notification (c : StartConditions) (h : startConditionsMet .mid c = true) :
    c.etiasNotified = true := by
  cases hc : c.etiasNotified <;> simp_all [startConditionsMet]

/-- Art. 68(2)(d) and (3)(d): the shared BMS and the CIR need the data quality test. -/
theorem cir_needs_quality_test (c : StartConditions) (h : startConditionsMet .cir c = true) :
    c.qualityTestDone = true := by
  cases hc : c.qualityTestDone <;> simp_all [startConditionsMet]

/-- Art. 68(1)(a) to (6)(a): the measures (article and paragraph) that must be adopted first. -/
def requiredMeasures : Facility → List String
  | .esp => ["8(2)", "9(7)", "43(5)"]
  | .sbms => ["13(5)", "43(5)"]
  | .cir => ["43(5)", "74(10)"]
  | .mid => ["28(5)", "28(7)", "32(5)", "33(6)", "43(5)", "49(6)"]
  | .dataQuality => ["37(4)"]
  | .crrs => ["39(5)", "43(5)"]

/-- Art. 68(1)(a) to (6)(a): the security incident cooperation measure of Art. 43(5) is needed
    for every facility except the data quality mechanisms. -/
theorem art43_5_needed (f : Facility) :
    (requiredMeasures f).contains "43(5)" = (f != .dataQuality) := by
  cases f <;> decide

/-- Art. 68(1)(a): the ESP operates for its general purposes from the date set under
    Art. 68(1); Art. 68(1a) and (1b): for VIS automated processing (Arts. 9a and 22b of
    Regulation 767/2008) and for ETIAS automated verifications, also from the VIS date or the
    date the conditions of Art. 88 of Regulation 2018/1240 are met. -/
inductive EspPurpose where
  | general | visAutomated | etiasAutomated
  deriving DecidableEq, Repr

/-- Art. 68(1), (1a) and (1b): whether the ESP operates for a purpose on day `d`. -/
def espOperates (s : Dates) (p : EspPurpose) (d : Date) : Bool :=
  s.appliesTo .esp d ||
    match p with
    | .general => false
    | .visAutomated => onOrAfter s.visStart d
    | .etiasAutomated => onOrAfter s.etiasArt88 d

/-- Art. 68(1a) and (1b): the special purposes never start later than the general one. -/
theorem espOperates_general (s : Dates) (p : EspPurpose) (d : Date)
    (h : espOperates s .general d = true) : espOperates s p d = true := by
  simp only [espOperates, Bool.or_false] at h
  simp [espOperates, h]

/-- Art. 68(1), second subparagraph, and Art. 9(5): the ESP queries the Interpol databases only
    once it operates and the technical arrangements allow compliance with Art. 9(5). -/
def espQueriesInterpol (s : Dates) (d : Date) (art9_5Compliant : Bool) : Bool :=
  s.appliesTo .esp d && art9_5Compliant

/-- Art. 67(1): the consolidated list of authorities is published within three months of the
    start of each component. -/
def authorityListDeadline (start : Date) : Date := start.addMonths 3

/-- Art. 69(6): end of the objection period, two months from notification, extended by two
    months at the initiative of the Parliament or the Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 69(2): the delegation runs for five years from 11 June 2019 (same dates as
    Art. 73(2) of Regulation 2019/817). -/
theorem delegation_dates :
    Interoperability.delegationEnd = ⟨2024, 6, 11⟩ ∧
      Interoperability.delegationReportDue = ⟨2023, 9, 11⟩ :=
  Interoperability.delegation_dates

/-! ## European search portal (Arts. 7, 9, 11, 63) -/

/-- Art. 7(1): users of the ESP. -/
inductive EspUser where
  | memberStateAuthority | unionAgency
  deriving DecidableEq, Repr

/-- Art. 7(2) to (5): what is searched via the ESP. -/
inductive EspTarget where
  | eurodac | ecrisTCN | cir | centralSIS | europolData
  deriving DecidableEq, Repr

/-- Art. 7(2) to (5): whether use of the ESP is mandatory: always for Eurodac, ECRIS-TCN and
    the CIR (Art. 7(2)); for Central SIS only for Union agencies where Union law so provides
    (Art. 7(3) and (4)); never for Europol data (Art. 7(5)). -/
def espMandatory (u : EspUser) (t : EspTarget) (providedByUnionLaw : Bool) : Bool :=
  match t, u with
  | .eurodac, _ | .ecrisTCN, _ | .cir, _ => true
  | .centralSIS, .unionAgency => providedByUnionLaw
  | .centralSIS, .memberStateAuthority => false
  | .europolData, _ => false

/-- Art. 7(2) and (4), Art. 11(3) and Art. 63(1): whether the user must use the ESP on day
    `d`: the target requires it, the ESP has started, the two-year optional period (plus any
    extension, `extMonths`, at most one year) has passed, and no technical failure lasts. -/
def mustUseESP (s : Dates) (extMonths : Nat) (failure : Bool) (d : Date) (u : EspUser)
    (t : EspTarget) (providedByUnionLaw : Bool) : Bool :=
  espMandatory u t providedByUnionLaw && Interoperability.espObligatory s.start extMonths failure d

/-- Art. 7(3): Member State authorities are never obliged to use the ESP for Central SIS. -/
theorem member_state_sis_optional (s : Dates) (e : Nat) (f : Bool) (d : Date) (p : Bool) :
    mustUseESP s e f d .memberStateAuthority .centralSIS p = false := by
  simp [mustUseESP, espMandatory]

/-- Art. 11(3): during a technical failure no one is obliged to use the ESP. -/
theorem failure_suspends (s : Dates) (e : Nat) (d : Date) (u : EspUser) (t : EspTarget)
    (p : Bool) : mustUseESP s e true d u t p = false := by
  simp only [mustUseESP, Interoperability.espObligatory]
  split <;> simp

/-- Art. 9(4), third subparagraph, and Art. 9(6): the ESP reply lists only systems holding data
    on the person to which the user has access (same rule as in Regulation 2019/817). -/
def espReply (access : AccessRights) (holds : InfoSystem → Bool) : List InfoSystem :=
  Interoperability.espReply access holds

/-- Art. 9(4): no information on a system to which the user has no access. -/
theorem espReply_accessible (access : AccessRights) (holds : InfoSystem → Bool) (s : InfoSystem)
    (h : s ∈ espReply access holds) : access s = true :=
  Interoperability.espReply_accessible access holds s h

/-! ## Logs (Arts. 10, 16, 24, 36) -/

/-- Arts. 20, 20a, 21 and 22: the kinds of access to the CIR that are logged (Art. 24(2) to
    (4)). -/
inductive CIRAccess where
  /-- Art. 20: identification by a police authority. -/
  | identification
  /-- Art. 20a: identification or verification during screening. -/
  | screening
  /-- Art. 21: detection of multiple identities. -/
  | multipleIdentity
  /-- Art. 22: terrorist offences and serious criminal offences. -/
  | lawEnforcement
  deriving DecidableEq, Repr

/-- Art. 24(2) to (6): the fields of a log. -/
inductive LogField where
  | launcher | purpose | dateTime | queryData | results | nationalFileReference
  | officialIdentities
  deriving DecidableEq, Repr

/-- Art. 24(2), (2a), (3) and (4): the fields of the logs kept by eu-LISA. For Art. 21, the
    query data and results are logged where a link is created (Art. 24(3)(d)). -/
def euLisaLogFields : CIRAccess → List LogField
  | .identification | .screening | .multipleIdentity =>
    [.launcher, .purpose, .dateTime, .queryData, .results]
  | .lawEnforcement => [.dateTime, .queryData, .results, .launcher]

/-- Art. 24(5), second subparagraph: the further fields Member States log for Art. 22 access
    (the national file reference, the purpose and, under national rules, the identities of the
    officials who carried out and ordered the query; Europol logs the identities, Art. 24(6)). -/
def memberStateExtraLogFields : CIRAccess → List LogField
  | .lawEnforcement => [.nationalFileReference, .purpose, .officialIdentities]
  | _ => []

/-- Art. 24(4) and (5): the purpose of an Art. 22 query is logged by the Member State, not in
    the eu-LISA log. -/
theorem art22_purpose_logged_nationally :
    LogField.purpose ∉ euLisaLogFields .lawEnforcement ∧
      LogField.purpose ∈ memberStateExtraLogFields .lawEnforcement := by decide

/-- Art. 24(5), first subparagraph: Union agencies log their queries under Arts. 21 and 22
    (they make no Art. 20 or 20a queries). -/
def unionAgencyLogs : CIRAccess → Bool
  | .multipleIdentity | .lawEnforcement => true
  | _ => false

/-- Arts. 10(3), 16(3), 24(7) and 36(3): a log may be kept on `today` if a year has not passed
    since its creation or a monitoring procedure already begun still needs it (same rule as
    Regulation 2019/817). -/
def logKept (created today : Date) (monitoringNeedsIt : Bool) : Bool :=
  logMayBeKept created today monitoringNeedsIt

/-- Art. 24(8): logs of the history of the data are erased once the data are erased. -/
def historyLogKept (dataStillStored : Bool) : Bool := dataStillStored

/-- Art. 24(4): the logs of Art. 22 access are verified at intervals not exceeding six months. -/
def art22LogVerificationOk (previous next : Date) : Bool := verificationIntervalOk previous next

/-! ## Retention (Arts. 15, 19, 23, 35) -/

/-- Art. 15: a template from system `s` stays in the shared BMS only while the biometric data
    remain in the CIR or SIS. -/
def sbmsTemplateRetained (st : Storage) (s : InfoSystem) : Bool := sbmsSource s && st s

/-- Art. 23(2): the individual file stays in the CIR only while data remain in at least one of
    the systems whose data are in the CIR (Art. 17(1): EES, VIS, ETIAS, Eurodac, ECRIS-TCN).
    Links are not an input (a link does not affect retention). -/
def cirFileRetained (st : Storage) : Bool :=
  euInformationSystems.any (fun s => Interoperability.inCIR s && st s)

/-- Art. 23(2): whenever the file is kept under Regulation 2019/817 it is kept here too. -/
theorem cirFileRetained_of_twin (st : Storage) (h : Interoperability.cirFileRetained st = true) :
    cirFileRetained st = true := by
  simp only [Interoperability.cirFileRetained, Bool.or_eq_true] at h
  simp only [cirFileRetained, List.any_eq_true, Bool.and_eq_true]
  rcases h with (h | h) | h
  · exact ⟨.ees, mem_euInformationSystems _, rfl, h⟩
  · exact ⟨.vis, mem_euInformationSystems _, rfl, h⟩
  · exact ⟨.etias, mem_euInformationSystems _, rfl, h⟩

/-- Art. 23(2): counterexample to reading the CIR rule of either twin alone. Data left only in
    Eurodac keep the individual file, although the twin's EES, VIS and ETIAS rule would not;
    data in SIS alone keep no file (SIS is not in the CIR). -/
theorem eurodac_keeps_file :
    cirFileRetained (fun s => s == .eurodac) = true ∧
      Interoperability.cirFileRetained (fun s => s == .eurodac) = false ∧
      cirFileRetained (fun s => s == .sis) = false := by decide

/-- Art. 23(2) and Art. 35: once the data are deleted from every system, both the individual
    file and the identity confirmation file are erased. -/
theorem all_deleted_erased (st : Storage) (h : ∀ s, st s = false) (linked : List InfoSystem) :
    cirFileRetained st = false ∧ midRetained st linked = false := by
  constructor
  · simp [cirFileRetained, h]
  · exact (Interoperability.all_deleted_erased st h linked).2

/-! ## Multiple-identity detection (Arts. 25 to 35) -/

/-- Art. 29(1)(c) to (h) and Art. 26(1)(c) to (h): the chapters of Regulation 2024/1358 under
    which the Eurodac data were collected. -/
inductive EurodacChapter where
  | ii | iii | iv | v | vi | viii
  deriving DecidableEq, Repr

/-- Art. 27(1)(a) to (c): the events launching multiple-identity detection. -/
inductive Trigger where
  /-- (a) an alert on a person created or updated in SIS; `chaptersVItoIX`: under Chapters VI
      to IX of Regulation 2018/1862. -/
  | sisAlert (chaptersVItoIX : Bool)
  /-- (b) a data record created or modified in ECRIS-TCN (Art. 5 or 9 of Regulation 2019/816). -/
  | ecrisRecord
  /-- (c) a dataset transmitted to Eurodac (Arts. 17, 19, 21, 22, 23, 24 or 26 of Regulation
      2024/1358), with the chapter of the transmitting authority. -/
  | eurodacDataset (ch : EurodacChapter)
  deriving DecidableEq, Repr

/-- Art. 27(1): the system of the triggering data. -/
def Trigger.system : Trigger → InfoSystem
  | .sisAlert _ => .sis
  | .ecrisRecord => .ecrisTCN
  | .eurodacDataset _ => .eurodac

/-- Art. 27(1)(a): only alerts under Chapters VI to IX launch detection; (b) and (c) always. -/
def Trigger.launches : Trigger → Bool
  | .sisAlert ch => ch
  | _ => true

/-- Art. 27(1) and Art. 3(1): every trigger comes from a system in scope. -/
theorem trigger_in_scope (t : Trigger) : inScope t.system = true := by
  cases t <;> rfl

/-- Art. 27(1), Art. 75: detection runs on day `d` once the MID applies; for Eurodac, also
    once the Eurodac recast applies. -/
def detectionRuns (s : Dates) (t : Trigger) (d : Date) : Bool :=
  t.launches && s.appliesTo .mid d && (t.system != .eurodac || eurodacApplies s d)

/-- Art. 27(2): the shared BMS is used when the triggering data contain biometric data. -/
def usesSBMS (t : Trigger) (hasBiometricData : Bool) : Bool :=
  sbmsSource t.system && hasBiometricData

/-- Art. 29(1)(a) to (h), Art. 29(2) and Art. 65(1) and (4): authorities responsible for manual
    verification. -/
inductive Authority where
  /-- Art. 29(1)(a): the SIRENE Bureau of the Member State creating or updating the alert. -/
  | sireneOfTriggeringState
  /-- Art. 29(1)(b): the central authorities of the convicting Member State. -/
  | convictingCentralAuthority
  /-- Art. 29(1)(c) to (h): the authorities competent to collect Eurodac data under the given
      chapter of Regulation 2024/1358. -/
  | eurodacAuthority (ch : EurodacChapter)
  /-- Art. 29(2) and Art. 65(4): the SIRENE Bureau of the Member State that created the linked
      alert. -/
  | sireneOfAlertingState
  /-- Art. 65(1): the ETIAS Central Unit during the transitional period. -/
  | etiasCentralUnit
  deriving DecidableEq, Repr

/-- Art. 29(1) and (2): the authority responsible for the manual verification of a link created
    by `t`, possibly to data in an alert of kind `linkedAlert` (Art. 29(2)(a) to (d): arrest,
    missing or vulnerable persons, judicial procedure, checks). -/
def responsibleAuthority (t : Trigger) (linkedAlert : Option AlertKind) : Authority :=
  match linkedAlert with
  | some .arrest | some .missing | some .judicial | some .checks => .sireneOfAlertingState
  | _ =>
    match t with
    | .sisAlert _ => .sireneOfTriggeringState
    | .ecrisRecord => .convictingCentralAuthority
    | .eurodacDataset ch => .eurodacAuthority ch

/-- Art. 29(2): a link to an arrest alert is verified by the alerting State, whatever the
    trigger. -/
theorem arrest_alert_sirene (t : Trigger) :
    responsibleAuthority t (some .arrest) = .sireneOfAlertingState := rfl

/-- Art. 29(1)(c) to (h): without an Art. 29(2) alert, a Eurodac link is verified by the
    authority of the chapter under which the data were collected. -/
theorem eurodac_by_chapter (ch : EurodacChapter) (a : Option AlertKind)
    (h : a = none ∨ a = some .other) :
    responsibleAuthority (.eurodacDataset ch) a = .eurodacAuthority ch := by
  rcases h with rfl | rfl <;> rfl

/-- Art. 34(a) to (e): a link in the identity confirmation file. -/
structure Link where
  /-- Art. 34(a): the comparison behind the link. -/
  comparison : Comparison
  /-- Art. 34(b): the systems holding the linked data. -/
  sysA : InfoSystem
  /-- Art. 34(b): the other system. -/
  sysB : InfoSystem
  /-- Art. 34(a): the colour (Arts. 30 to 33). -/
  colour : Colour
  /-- Art. 34(c): the single identification number. -/
  sin : Nat
  /-- Art. 34(d): the authority responsible for manual verification. -/
  responsible : Authority
  /-- Art. 34(e): date of creation of the link. -/
  createdOn : Date
  /-- Art. 34(e): date of the last update. -/
  updatedOn : Option Date := none
  /-- Whether the colour results from manual verification (Art. 29(3), Art. 33(4)). -/
  verified : Bool := false
  deriving DecidableEq, Repr

/-- Art. 27(5) and Art. 28(1) to (4): the link created between data in systems `a` and `b`, if
    any; its colour is white or yellow (Arts. 28(3), 28(4), 30 and 33, as in Regulation
    2019/817). -/
def createLink (c : Comparison) (a b : InfoSystem) (sin : Nat) (resp : Authority) (d : Date) :
    Option Link :=
  if a = b then none
  else
    match automatedColour c with
    | some col => some { comparison := c, sysA := a, sysB := b, colour := col, sin := sin,
                         responsible := resp, createdOn := d }
    | none => none

/-- Art. 27(5): no link within a single system. -/
theorem no_link_same_system (c : Comparison) (a : InfoSystem) (n : Nat) (r : Authority)
    (d : Date) : createLink c a a n r d = none := by
  simp [createLink]

/-- Art. 29(3), with Arts. 31, 32 and 33: the link after manual verification of a yellow link
    (`none` where the text gives no colour). Links of other colours stay as they are. -/
def manualVerify (l : Link) (f : Finding) (d : Date) : Option Link :=
  if l.colour = .yellow then
    match verifiedColour l.comparison f with
    | some col => some { l with colour := col, verified := true, updatedOn := some d }
    | none => none
  else some l

/-- Art. 29(3) and Art. 65(6): a yellow link never remains yellow after manual verification. -/
theorem yellow_not_yellow_after_verification (l : Link) (f : Finding) (d : Date) (l' : Link)
    (h : manualVerify l f d = some l') : l'.colour ≠ .yellow := by
  unfold manualVerify at h
  split at h
  · split at h
    · rename_i col hc
      cases h
      intro hy
      exact Interoperability.verifiedColour_ne_yellow l.comparison f
        (by rw [hc]; exact congrArg some hy)
    · cases h
  · cases h
    assumption

/-- Non-vacuity: a yellow link created by a Eurodac transmission (Art. 30(1)(c): same identity
    data, different biometric data) and found to concern two different persons in an
    unjustified manner becomes red (Art. 32(1)(c)). -/
theorem verification_witness :
    ((createLink ⟨.different, .same, .differentOrNone⟩ .eurodac .sis 7
        (.eurodacAuthority .ii) ⟨2026, 12, 1⟩).bind
      (fun l => manualVerify l .differentPersonsUnjustified ⟨2026, 12, 2⟩)).map (·.colour) =
      some .red := by
  decide

/-! ## Access to the MID and consequences of links (Arts. 21, 26, 31 to 33) -/

/-- Art. 26(1) and Art. 21(1): a yellow link is accessible to the authority responsible for its
    manual verification; Art. 26(2) and Art. 21(2): red links to any authority with access to a
    system in the CIR or to SIS; Art. 26(3): white links with access to both systems;
    Art. 26(4): green links with access to both systems and a match on both. -/
def mayAccess (access : AccessRights) (who : Authority) (l : Link) (matchOnBoth : Bool) : Bool :=
  match l.colour with
  | .red => redAccess access
  | .white => whiteAccess access l.sysA l.sysB
  | .green => greenAccess access l.sysA l.sysB matchOnBoth
  | .yellow => who == l.responsible

/-- Art. 32(2): legal consequences are based only on the relevant data on the person, never
    solely on the existence of a red link. -/
def mayDeriveConsequence (_redLinkExists relevantDataSupport : Bool) : Bool :=
  relevantDataSupport

/-- Art. 32(2): a red link alone supports no legal consequence. -/
theorem red_link_alone_insufficient : mayDeriveConsequence true false = false := rfl

/-- Art. 32(4) and Art. 33(4): the person is informed of a red link, or of a white link created
    after manual verification, unless a limitation (security, public order, crime prevention,
    national investigation) applies. -/
def mustInformPerson (l : Link) (limitation : Bool) : Bool :=
  !limitation && (l.colour == .red || (l.colour == .white && l.verified))

/-- Art. 32(4) and Art. 33(4): green links and automated white links are not notified. -/
theorem no_information_green_or_automated_white (l : Link) (lim : Bool)
    (h : l.colour = .green ∨ (l.colour = .white ∧ l.verified = false)) :
    mustInformPerson l lim = false := by
  rcases h with h | ⟨h1, h2⟩ <;> simp [mustInformPerson, *]

/-- Art. 31(3), Art. 32(7) and Art. 33(5): the action of an authority with evidence that a link
    is wrong: for a red link to an Art. 29(2) alert, inform the SIRENE Bureau of the alerting
    State (Art. 32(7)(a)); otherwise rectify or erase the link (Art. 32(7)(b), Art. 31(3),
    Art. 33(5)). -/
def onEvidence (l : Link) (linkedAlert : Option AlertKind) : EvidenceAction :=
  if l.colour == .red && (linkedAlert != none && linkedAlert != some .other) then .informSirene
  else .rectifyOrErase

/-- Art. 32(6): the MID notifies the authorities responsible for the linked data when a red link
    is created. -/
def notifiesResponsibleAuthorities (l : Link) : Bool := l.colour == .red

/-! ## Access to the CIR (Arts. 20, 20a, 22, 64) -/

/-- Art. 20(1) to (3) and (5), with Art. 75: an identification query by a police authority,
    once the CIR applies (same conditions as Art. 20 of Regulation 2019/817). -/
def art20Permitted (s : Dates) (d : Date) (q : IdentificationQuery) : Bool :=
  s.appliesTo .cir d && Interoperability.art20Permitted q

/-- Art. 20(1), second subparagraph: no query against a child under 12 unless in the child's
    best interests. -/
theorem art20_child (s : Dates) (d : Date) (q : IdentificationQuery) (h1 : q.age < 12)
    (h2 : q.bestInterestsOfChild = false) : art20Permitted s d q = false := by
  simp [art20Permitted, Interoperability.art20_child q h1 h2]

/-- Art. 20(3): the police authority consults the data of Art. 18(1) of this Regulation. -/
def art20Sources (s : InfoSystem) : Bool := cirSource s

/-- Art. 20a(2): screening authorities consult the data of Art. 18(1) of this Regulation and of
    Regulation 2019/817. -/
def art20aSources (s : InfoSystem) : Bool := cirSource s || Interoperability.cirSource s

/-- Arts. 20(3) and 20a(2): screening reaches every source of an identification query, and more
    (the EES, for example). -/
theorem art20a_wider (s : InfoSystem) (h : art20Sources s = true) :
    art20aSources s = true ∧ (art20aSources .ees = true ∧ art20Sources .ees = false) := by
  refine ⟨?_, by decide⟩
  simp [art20aSources, art20Sources] at *
  simp [h]

/-- Art. 22(1), Art. 64 and Art. 75: designated authorities and Europol may consult the CIR in a
    specific case with reasonable grounds, for a terrorist or serious criminal offence
    (Art. 4(21) and (22)), from the start of the CIR, and only once this Regulation applies to
    Eurodac (the consultation concerns Eurodac only). -/
def art22Permitted (s : Dates) (d : Date) (specificCase reasonableGrounds : Bool)
    (o : Offence) : Bool :=
  s.appliesTo .cir d && eurodacApplies s d && specificCase && reasonableGrounds && o.qualifies

/-- Art. 64: before the start of the CIR, no Art. 22 consultation. -/
theorem art22_needs_cir (s : Dates) (d : Date) (a b : Bool) (o : Offence)
    (h : s.appliesTo .cir d = false) : art22Permitted s d a b o = false := by
  simp [art22Permitted, h]

/-- Art. 22(1) with Art. 4(22): an offence punishable by a maximum of two years does not
    qualify, even if listed in Art. 2(2) of Framework Decision 2002/584/JHA. -/
theorem art22_two_years (s : Dates) (d : Date) :
    art22Permitted s d true true (.other true 2) = false := by
  simp [art22Permitted, Offence.qualifies]

/-- Art. 22(2): the reply is only a reference indicating that Eurodac holds matching data. -/
def art22Reply (eurodacHolds : Bool) : List InfoSystem := if eurodacHolds then [.eurodac] else []

/-- Art. 22(2): the reply never points to a system other than Eurodac. -/
theorem art22Reply_eurodac_only (h : Bool) (x : InfoSystem) (hx : x ∈ art22Reply h) :
    x = .eurodac := by
  unfold art22Reply at hx
  split at hx <;> simp_all

/-- Art. 1(4) and Art. 22 of both Regulations: together the twins' replies cover exactly the
    EES, VIS, ETIAS and Eurodac. -/
theorem art22_twins_cover :
    Interoperability.art22Reply (fun _ => true) ++ art22Reply true = designatedAccessSystems := by
  decide

/-- Art. 22(2), third and fourth subparagraphs: after a match in Eurodac, full access is
    requested, or the justification for not doing so is recorded (as in Regulation 2019/817). -/
def art22FollowUp (eurodacHolds requested justificationRecorded : Bool) : Bool :=
  art22FollowUpOk (art22Reply eurodacHolds) (if requested then [.eurodac] else [])
    justificationRecorded

/-! ## Transitional detection (Art. 65) -/

/-- Art. 65(1): the systems whose data the ETIAS Central Unit compares (EES, VIS, Eurodac,
    SIS). -/
def transitionalSource : InfoSystem → Bool
  | .ees | .vis | .eurodac | .sis => true
  | _ => false

/-- Art. 65(1) and (2): with biometric data only, a match exists only on the same biometric
    data; the link is white if the identity data are the same or similar, yellow otherwise. -/
def transitionalColour (c : Comparison) : Option Colour :=
  if c.bio == .same then (if c.ident == .different then some .yellow else some .white) else none

/-- Art. 65(2) against Art. 28: on the same biometric data, the transitional colour is the
    colour of the permanent regime. -/
theorem transitional_agrees (c : Comparison) (h : c.bio = .same) :
    transitionalColour c = automatedColour c := by
  obtain ⟨b, i, t⟩ := c
  simp only at h
  subst h
  cases i <;> cases t <;> decide

/-- Art. 65(1): counterexample: the same travel document with no biometric data gives no
    transitional link, although the permanent regime links it (Art. 27(4)). -/
theorem transitional_narrower :
    transitionalColour ⟨.absent, .different, .same⟩ = none ∧
      automatedColour ⟨.absent, .different, .same⟩ = some .yellow := by decide

/-- Art. 65(4): the SIS alert, if any, to which a transitional link is created. -/
inductive TransitionalAlert where
  /-- Art. 3 of Regulation 2018/1860 (return). -/
  | returnAlert
  /-- Arts. 24 and 25 of Regulation 2018/1861 (refusal of entry and stay). -/
  | refusalOfEntry
  /-- Art. 38 of Regulation 2018/1862 (objects). -/
  | objectAlert
  /-- Any other alert, with its kind under Art. 29(2). -/
  | other (k : AlertKind)
  deriving DecidableEq, Repr

/-- Art. 65(4) and (5): the SIRENE Bureau of the alerting State verifies links to SIS alerts
    other than return, refusal-of-entry and object alerts; the ETIAS Central Unit the others. -/
def transitionalVerifier (linked : Option TransitionalAlert) : Authority :=
  match linked with
  | some (.other _) => .sireneOfAlertingState
  | _ => .etiasCentralUnit

/-- Art. 65(4) against Art. 29(2): the transitional SIRENE rule is wider. A link to an alert
    outside the four kinds of Art. 29(2) goes to the alerting SIRENE Bureau during the
    transition, but to the transmitting authority afterwards. -/
theorem transition_wider_than_art29 :
    transitionalVerifier (some (.other .other)) = .sireneOfAlertingState ∧
      responsibleAuthority (.eurodacDataset .ii) (some .other) = .eurodacAuthority .ii := by
  decide

/-- Art. 65(1) and (8): last day of the transitional detection, one year from eu-LISA's
    notification plus `ext` six-month extensions, at most three (as Art. 69 of Regulation
    2019/817). -/
def transitionLastDay (notified : Date) (ext : Nat) : Nat := midTransitionLastDay notified ext

/-- Art. 65(8): no more than three extensions count. -/
theorem transition_capped (notified : Date) (ext : Nat) (h : 3 ≤ ext) :
    transitionLastDay notified ext = transitionLastDay notified 3 := by
  simp [transitionLastDay, midTransitionLastDay, Nat.min_eq_right h]

/-- Art. 65(6): the ETIAS Central Unit notifies the end of the period only once no link is
    yellow. -/
def mayNotifyEndOfTransition (links : List Link) : Bool :=
  links.all (fun l => l.colour != .yellow)

/-! ## Data quality, controllers, liability (Arts. 37, 40, 41, 46) -/

/-- Art. 37(2), second subparagraph, with Art. 75: once the minimum quality standards apply,
    only data meeting them may be entered. -/
def mayEnterData (s : Dates) (d : Date) (meetsMinimumQuality : Bool) : Bool :=
  !s.appliesTo .dataQuality d || meetsMinimumQuality

/-- Art. 37(5): the `k`-th annual evaluation (from 0), one year after the mechanisms are
    established and every year thereafter. -/
def qualityEvaluationDue (established : Date) (k : Nat) : Date :=
  established.addMonths (12 * (k + 1))

/-- Art. 40 and Art. 41: processing operations and their controller. -/
inductive Processing where
  /-- Art. 40(1): biometric templates in the shared BMS. -/
  | sbmsTemplates
  /-- Art. 40(2): data in the CIR. -/
  | cirData
  /-- Art. 40(3)(a): processing in the MID by the ETIAS Central Unit. -/
  | midByEtiasCentralUnit
  /-- Art. 40(3)(b): data added or modified in the identity confirmation file by a Member State
      authority. -/
  | midByMemberState
  deriving DecidableEq, Repr

/-- Art. 40: controllers; Art. 41: eu-LISA is the processor for the shared BMS, the CIR and the
    MID. -/
inductive Role where
  | memberStateAuthority | borderAndCoastGuardAgency | euLISA
  deriving DecidableEq, Repr

/-- Art. 40(1) to (3): the controller of a processing operation. -/
def controller : Processing → Role
  | .midByEtiasCentralUnit => .borderAndCoastGuardAgency
  | _ => .memberStateAuthority

/-- Art. 41: eu-LISA is processor and never controller. -/
theorem eulisa_not_controller (p : Processing) : controller p ≠ .euLISA := by
  cases p <;> decide

/-- Art. 46(1): compensation for damage from an unlawful processing operation or an act
    incompatible with this Regulation, unless the Member State or agency proves that it is not
    responsible for the event (exemption in whole: partial exemption not modelled). -/
def compensationDue (incompatibleAct damage provesNotResponsible : Bool) : Bool :=
  incompatibleAct && damage && !provesNotResponsible

/-- Art. 46(2): a Member State is liable for damage to the components caused by its failure,
    unless eu-LISA or another Member State failed to take reasonable measures. -/
def componentDamageLiability (failure damage othersFailedReasonableMeasures : Bool) : Bool :=
  failure && damage && !othersFailedReasonableMeasures

/-! ## Data subject rights (Art. 48) -/

/-- Art. 48(2): reply within 45 days of receipt, or 60 days if extended (same periods as
    Art. 48(2) of Regulation 2019/817, Regulation 1182/71). -/
def replyDeadline (hol : List Date) (receipt : Date) (extended : Bool) : Nat :=
  Interoperability.replyDeadline hol receipt extended

/-- Art. 48(3) and (4): contact of the responsible Member State or of the ETIAS Central Unit
    within seven days. -/
def contactDeadline (hol : List Date) (request : Date) : Nat :=
  Interoperability.contactDeadline hol request

/-- Art. 48(3) and (4): check (or opinion) within 30 days of the contact, 45 if extended. -/
def checkDeadline (hol : List Date) (contact : Date) (extended : Bool) : Nat :=
  Interoperability.checkDeadline hol contact extended

/-- Art. 48(2) and (3): the contact deadline falls within the reply period, and the extension
    never shortens it. -/
theorem art48_order (hol : List Date) (r : Date) :
    contactDeadline hol r ≤ replyDeadline hol r false ∧
      replyDeadline hol r false ≤ replyDeadline hol r true :=
  ⟨Interoperability.contact_before_reply hol r, Interoperability.replyDeadline_extension hol r⟩

/-! ## Supervision, governance, costs, reporting (Arts. 51 to 54, 66, 74) -/

/-- Art. 51(3) and Art. 52: audits at least every four years. -/
def auditIntervalOk (previous next : Date) : Bool :=
  decide (next.toDays ≤ (previous.addMonths 48).toDays)

/-- Art. 53(3): the `k`-th joint report (from 0), by 12 June 2021 and every two years. -/
def jointReportDue (k : Nat) : Date := Date.addMonths ⟨2021, 6, 12⟩ (24 * k)

/-- Art. 54(4): the Programme Management Board. -/
structure ProgrammeBoard where
  /-- Members appointed by eu-LISA's Management Board. -/
  managementBoardMembers : Nat
  /-- The chair of the Interoperability Advisory Group (Art. 71). -/
  advisoryGroupChair : Bool
  /-- A member representing eu-LISA. -/
  euLisaMember : Bool
  /-- A member appointed by the Commission. -/
  commissionMember : Bool
  deriving DecidableEq, Repr

/-- Art. 54(4): the number of members. -/
def ProgrammeBoard.size (b : ProgrammeBoard) : Nat :=
  b.managementBoardMembers + (if b.advisoryGroupChair then 1 else 0) +
    (if b.euLisaMember then 1 else 0) + (if b.commissionMember then 1 else 0)

/-- Art. 54(4): seven Management Board members, the chair, one eu-LISA member, one Commission
    member, and at most 10 members. -/
def ProgrammeBoard.valid (b : ProgrammeBoard) : Bool :=
  b.managementBoardMembers == 7 && b.advisoryGroupChair && b.euLisaMember && b.commissionMember &&
    decide (b.size ≤ 10)

/-- Art. 54(4): a valid board has exactly 10 members. -/
theorem valid_board_size (b : ProgrammeBoard) (h : b.valid = true) : b.size = 10 := by
  obtain ⟨m, c, e, k⟩ := b
  simp only [ProgrammeBoard.valid, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨⟨⟨⟨hm, hc⟩, he⟩, hk⟩, _⟩ := h
  subst hm hc he hk
  rfl

/-- Art. 54(5): the board meets at least three times per quarter. -/
def boardMeetingsOk (perQuarter : Nat) : Bool := decide (3 ≤ perQuarter)

/-- Art. 66: recipients of the funding in Art. 66(4). -/
inductive Agency where
  | euLISA | europol | cepol
  deriving DecidableEq, Repr

/-- Art. 66(3): EUR 32 077 000 mobilised (in cents). -/
def mobilisedCents : Nat := 3207700000

/-- Art. 66(3): the envelope of Art. 5(5)(b) of Regulation 515/2014, EUR 791 000 000 (cents). -/
def envelopeCents : Nat := 79100000000

/-- Art. 66(4): the allocations (in cents). -/
def allocationCents : Agency → Nat
  | .euLISA => 2286100000
  | .europol => 907200000
  | .cepol => 14400000

/-- Art. 66(3) and (4): the allocations add up to the amount mobilised, within the envelope. -/
theorem allocations_sum :
    allocationCents .euLISA + allocationCents .europol + allocationCents .cepol = mobilisedCents ∧
      mobilisedCents ≤ envelopeCents := by decide

/-- Art. 74(2): the `k`-th development report (from 0), by 12 December 2019 and every six
    months. -/
def developmentReportDue (k : Nat) : Date := Date.addMonths ⟨2019, 12, 12⟩ (6 * k)

/-- Art. 74(3): the `k`-th technical report (from 0), four years after the start of the
    component and every four years. -/
def technicalReportDue (start : Date) (k : Nat) : Date := start.addMonths (48 * (k + 1))

/-- Art. 74(4): the Commission's overall evaluation, one year after each eu-LISA report. -/
def overallEvaluationDue (report : Date) : Date := report.addMonths 12

/-- Art. 74(5): the `k`-th preparation report (from 0), by 12 June 2020 and every year until the
    Art. 68 implementing acts are adopted. -/
def preparationReportDue (k : Nat) : Date := Date.addMonths ⟨2020, 6, 12⟩ (12 * k)

/-- Art. 74(6): examination of the impact of the MID on non-discrimination, two years after its
    start. -/
def nonDiscriminationExamDue (midStart : Date) : Date := midStart.addMonths 24

/-- Art. 74(9): annual reports on Art. 22 access for `year`, transmitted by 30 June of the
    following year. -/
def accessReportDue (year : Nat) : Date := ⟨year + 1, 6, 30⟩

/-! ### Art. 70 of 32019R0818: committee procedure -/

/-- Art. 70(1) of 32019R0818: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art70Committee : String := "a committee"

/-- Art. 70(2) of 32019R0818: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art70ExaminationProcedure : Bool := true

/-- Art. 70(2) of 32019R0818: where the committee delivers no opinion, the Commission does not adopt the draft (third subparagraph of Art. 5(4) of Regulation 182/2011). -/
def art70NoOpinionBars : Bool := true

end EuLaw.Migration.InteroperabilityPolice

import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 515/97: mutual assistance in customs and agricultural matters

Council Regulation (EC) No 515/97 of 13 March 1997 on mutual assistance between the
administrative authorities of the Member States and cooperation between the latter and the
Commission to ensure the correct application of the law on customs or agricultural matters,
OJ L 82, 22.3.1997, p. 1, ELI <http://data.europa.eu/eli/reg/1997/515/oj>.

Version used: consolidated version 01997R0515-20210101, retrieved from CELLAR on
11 December 2026. It includes Regulation (EC) No 807/2003, Regulation (EC) No 766/2008 and
Regulation (EU) 2015/1525. Regulation (EU) 2021/785 (Union Anti-Fraud Programme), dated
29 April 2021, is later than the version but applies from 1 January 2021 (its Art. 19); its only
amendment (Art. 16: Art. 42a(1) and (2) deleted) is already shown in the consolidated text. The
final provisions of Regulation 2015/1525 (Art. 2) and its recitals 14 and 17 were read on CELLAR
in this run. Pending proposals were not checked against their text; none is modelled.

References in the act to Directive 95/46/EC and Regulation (EC) No 45/2001 (Arts. 18a(2),
18d(3), 34(3), 37) are now to be read as references to Regulation (EU) 2016/679 and
Regulation (EU) 2018/1725 (see `EuLaw.GDPR.EUDPR`); no type of those modules matches the
closed lists of this Regulation, so they are not imported. Art. 2(1) defines "customs
legislation" by reference to Art. 5(2) of the Union Customs Code (see `EuLaw.Customs.UCC`).

## Checked figures and rules

* Art. 2(1): regular automatic exchange (predefined information, no prior request, at regular
  intervals) and occasional automatic exchange (as the information becomes available).
* Art. 3: information obtained under measures needing judicial authorisation is communicated,
  with prior judicial authorisation where national law requires it.
* Arts. 4 to 10: assistance on request: information (Art. 4), documents (Art. 5), notification
  of instruments and decisions, with the subject mentioned and a translation unless waived
  (Art. 6(2)), special watch "as far as possible" (Art. 7), information on breaches; originals
  only where national law allows (Art. 8), administrative enquiries (Art. 9), information
  obtained by officials of the applicant authority in the offices of the requested State
  (Art. 10).
* Art. 9(2): officials of the applicant authority may be present by agreement; enquiries are
  always carried out by staff of the requested authority; the visiting officials may not assume
  powers of inspection, take part in acts reserved by national criminal procedure, searches or
  formal questioning; they access premises and documents through the intermediary of the
  requested staff. Art. 10: they may take copies. Art. 11: written authority at all times.
* Arts. 12 and 16 (as replaced by Regulation 2015/1525), and Art. 21(2): information obtained is
  admissible evidence in administrative proceedings, and in judicial proceedings unless the
  communicating authority explicitly stated otherwise at the time of communication.
* Arts. 13 to 15: spontaneous assistance; Art. 15(1): relevant information on breaches is sent
  "immediately" to the other Member States concerned; Art. 15(2): automatic exchange.
* Art. 18(1): operations of particular relevance at Community level are communicated to the
  Commission; within six months of receipt of the information conveyed by the Commission, the
  Member States forward a summary of their anti-fraud measures. Art. 18(2): a Member State that
  invokes Art. 18(1) need not communicate under Arts. 14(b) and 15.
* Art. 18a(4): carriers report Container Status Messages (CSMs) for (a) containers brought by
  maritime vessel into the customs territory from a third country, except containers remaining
  on board, or unloaded and reloaded onto the same vessel, and leaving on it; (b) containers
  leaving for a third country by maritime vessel with goods within Art. 2 of Directive 92/84/EEC
  (alcohol), Art. 2 of Directive 2011/64/EU (tobacco) or Art. 2(1) of Directive 2003/96/EC
  (energy). Art. 18a(5): reporting periods; Art. 18a(6): the nine events. Art. 18a(7): personal
  data stored for no more than three years. Art. 18a(8): data from carriers no more than five
  years.
* Art. 18d(2): direct access of Member States to the import, export and transit directory;
  Art. 18d(3): no more than five years, with an additional two years if justified.
* Art. 18e: the Member State answers a Commission request within four weeks of receipt; the
  documentation may, subject to justification, be provided within an additional six weeks.
* Art. 24: eight categories of CIS data. Art. 25(1): no personal data in "fraud trends";
  Art. 25(2) to (4): the closed lists of personal data items; Art. 25(5): no sensitive data.
* Art. 27: four suggested actions; personal data only on a real indication of a breach of
  particular relevance at Community level. Art. 28(2): specific checks not permitted by
  national law are converted into sighting and reporting or discreet surveillance.
* Arts. 29, 30 and 35(1): access and use by designated authorities, for the aim of Art. 23(2)
  or with the supplier's authorisation; Art. 30(4): onward communication with the prior
  authorisation of the supplying Member State. Art. 32(1): only the supplier amends or deletes.
* Art. 33 (as replaced by Regulation 2015/1525): CIS data are kept only for the time necessary
  and not more than five years, with an additional period of two years if justified. The
  annual review was removed (recital 14 of Regulation 2015/1525).
* Art. 35(3): personal data copied from the CIS into risk management or operational analysis
  systems: only designated analysts; retention reviewed at least annually; at most ten years.
* Art. 36(2): access by the data subject may be refused while sighting and reporting, discreet
  surveillance, operational analysis or an enquiry or investigation is ongoing.
* Art. 41b(1): FIDE entries need a ground (suspicion, finding, decision or penalty) and a case
  of particular relevance at Community level; data are entered separately for each person or
  business and links are prohibited. Art. 41b(2): the closed lists of items for persons and
  businesses. Art. 41c(2): a consultation specifies at least one of the listed search keys.
* Art. 41d(1): FIDE maximum and non-cumulative periods from the date of entry of the data in
  the investigation file: (a) current files three years without an operation in breach being
  observed, anonymised before that if one year has elapsed since the last observation; (b) six
  years where a breach is established without decision; (c) ten years after a decision or
  penalty. Art. 41d(2): deletion as soon as the person or business is cleared. Art. 45(4): data
  of an exonerated person are removed from the CIS.
* Art. 48: assistance may be refused where it would injure public policy or other fundamental
  interests; reasons are stated.
* Art. 53: entry into force on the third day following publication (25 March 1997), application
  from 13 March 1998. Regulation 2015/1525 (OJ L 243, 18.9.2015) entered into force on
  8 October 2015 and applies from 1 September 2016 (its Art. 2(2)), points 5, 8, 9, 17 and 18
  of its Art. 1 from 8 October 2015 (Art. 2(3)); for carriers bound on 8 October 2015 by private
  contracts preventing them from reporting, the CSM obligation applies from 9 October 2016.

## Assumptions

* Maximum storage periods run from the inclusion of the data (Art. 33 does not say from when;
  Art. 41d(1) says from entry in the investigation file; Art. 35(3) is read from the copy). The
  last day of a period of `n` years is computed by Art. 3(2)(c) of Regulation 1182/71
  (`Period.lastDay`), without the Art. 3(4) extension to a working day, since a ceiling on
  storage is not a time limit for an act: data may be kept up to and including that day.
* "If justified" (Arts. 18d(3), 33) is an input: the two extra years apply only when the input
  is true. The transport directory (Art. 18a(8)) has no extension.
* Art. 18a(7), third sentence "they" is read as the personal data of the transport directory
  that are necessary; unnecessary data are deleted at once (`necessaryUntil`).
* Art. 41d(1)(a): the data must be anonymised at the earlier of three years from entry and one
  year after the last observation; three years remain the ceiling. FIDE is governed by
  Art. 41d, not Art. 33, as a specific rule of Title Va (Art. 41a(1)): its ten years exceed the
  seven years of Art. 33.
* Art. 35(3): the copy date counts as the first assessment; a copy may not be kept after the
  next review falls due without a review having taken place.
* Art. 18e: the additional six weeks are added to the four weeks (ten weeks from receipt), and
  apply only to the provision of the documentation, not to the two other answers. Week
  periods follow Art. 3(2)(b) and 3(4) of Regulation 1182/71.
* Art. 18(1): the two indents ("and especially") are examples of particular relevance at
  Community level, so either of them suffices.
* Art. 18a(5)(b): "three months prior to the physical arrival" is read as an event whose date
  plus three months is not before the arrival.

## Doubt

* Art. 39(1) still refers to "the review functions set out in Article 33 (1) and (2)"; Art. 33
  as replaced by Regulation 2015/1525 has no paragraphs and no review.
-/

namespace EuLaw.Customs.MutualAssistance

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Art. 53; Art. 2 of Regulation 2015/1525) -/

/-- Art. 53: publication in OJ L 82 of 22 March 1997. -/
def publication : Date := ⟨1997, 3, 22⟩

/-- Art. 53, first subparagraph: entry into force on the third day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce publication (some (.nthDayFollowing 3))

/-- Art. 53, first subparagraph: application from 13 March 1998. -/
def applicationDate : Date := ⟨1998, 3, 13⟩

/-- Art. 53: entry into force on 25 March 1997. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨1997, 3, 25⟩ := by decide

/-- Art. 53: the Regulation entered into force before it applied. -/
theorem entryIntoForce_lt_application : entryIntoForce < applicationDate := by decide

/-- Art. 53 (as amended by Regulation 2015/1525): publication of Regulation 2015/1525 in
    OJ L 243 of 18 September 2015. -/
def amend2015Published : Date := ⟨2015, 9, 18⟩

/-- Art. 53: entry into force of Regulation 2015/1525, on the twentieth day following its
    publication (its Art. 2(1)). -/
def amend2015InForce : Date := Institutions.OfficialJournal.entryIntoForce amend2015Published none

/-- Art. 53: Regulation 2015/1525 entered into force on 8 October 2015, the date named in
    Art. 53 and Art. 43(2). -/
theorem amend2015InForce_eq : amend2015InForce = ⟨2015, 10, 8⟩ := by decide

/-- Art. 33 and Art. 18a(4) as amended: Regulation 2015/1525 applies from 1 September 2016
    (its Art. 2(2)). -/
def amend2015Applies : Date := ⟨2016, 9, 1⟩

/-- Art. 53, second subparagraph: the CSM reporting obligation of Art. 18a(4) applies from
    1 September 2016, or from 9 October 2016 for carriers bound on 8 October 2015 by private
    contracts preventing them from reporting. -/
def csmDutyStart (privateContract : Bool) : Date :=
  if privateContract then ⟨2016, 10, 9⟩ else amend2015Applies

/-- Art. 53: the deferred date is the day after the first anniversary of the entry into force
    of Regulation 2015/1525. -/
theorem csmDutyStart_deferred :
    csmDutyStart true = (amend2015InForce.addMonths 12).addDays 1 := by decide

/-- Art. 53: the deferral only postpones the CSM obligation. -/
theorem csmDutyStart_mono : csmDutyStart false ≤ csmDutyStart true := by decide

/-- Art. 18a(4) and Art. 53: whether the CSM obligation applies to a carrier on day `d`. -/
def csmDutyApplies (privateContract : Bool) (d : Date) : Bool :=
  decide (csmDutyStart privateContract ≤ d)

/-! ## Exchange modes (Arts. 2(1), 4, 13 and 15(2)) -/

/-- Art. 2(1), Arts. 4 and 13: the modes of exchange of information. -/
inductive ExchangeMode where
  /-- Assistance on request (Title I, Arts. 4 to 12). -/
  | onRequest
  /-- Spontaneous assistance (Title II, Arts. 13 to 15(1)). -/
  | spontaneous
  /-- Art. 2(1): systematic communication of predefined information at regular intervals. -/
  | regularAutomatic
  /-- Art. 2(1): systematic communication of predefined information as it becomes available. -/
  | occasionalAutomatic
  deriving DecidableEq, Repr

/-- Arts. 4 and 13: only assistance on request presupposes a prior request. -/
def ExchangeMode.priorRequest : ExchangeMode → Bool
  | .onRequest => true
  | _ => false

/-- Art. 2(1): both automatic exchanges concern predefined information. -/
def ExchangeMode.predefined : ExchangeMode → Bool
  | .regularAutomatic | .occasionalAutomatic => true
  | _ => false

/-- Art. 2(1): automatic exchanges are without prior request. -/
theorem predefined_no_request (m : ExchangeMode) (h : m.predefined = true) :
    m.priorRequest = false := by
  cases m <;> simp_all [ExchangeMode.predefined, ExchangeMode.priorRequest]

/-! ## Assistance on request (Arts. 3 to 12 and 48) -/

/-- Arts. 4 to 10: the kinds of assistance on request. -/
inductive RequestKind where
  /-- Art. 4: information to ensure compliance with customs or agricultural legislation. -/
  | information
  /-- Art. 5: attestations, documents, certified true copies. -/
  | documents
  /-- Art. 6: notification of instruments or decisions. -/
  | notification
  /-- Art. 7: special watch on persons, places, movements of goods and means of transport. -/
  | specialWatch
  /-- Art. 8: information on operations in breach, findings of the special watch. -/
  | breachInformation
  /-- Art. 9: administrative enquiries. -/
  | enquiry
  /-- Art. 10: information obtained by officials of the applicant authority in the offices of
      the requested State. -/
  | officialsAtOffices
  deriving DecidableEq, Repr

/-- Arts. 4 to 10: the article governing each kind of request. -/
def RequestKind.article : RequestKind → Nat
  | .information => 4
  | .documents => 5
  | .notification => 6
  | .specialWatch => 7
  | .breachInformation => 8
  | .enquiry => 9
  | .officialsAtOffices => 10

/-- Art. 7 ("as far as possible") is the only best-efforts duty among Arts. 4 to 9; Art. 10
    rests on agreement. -/
def RequestKind.bestEfforts : RequestKind → Bool
  | .specialWatch => true
  | _ => false

/-- Art. 10: information at the offices of the requested State needs an agreement between the
    two authorities. -/
def RequestKind.needsAgreement : RequestKind → Bool
  | .officialsAtOffices => true
  | _ => false

/-- Arts. 4 to 10: every kind of request is governed by one of Arts. 4 to 10 (Title I). -/
theorem article_in_title_I (k : RequestKind) : 4 ≤ k.article ∧ k.article ≤ 10 := by
  cases k <;> decide

/-- Arts. 6(2) and 48: a request for assistance. -/
structure Request where
  /-- Arts. 4 to 10: the kind of assistance requested. -/
  kind : RequestKind
  /-- Art. 6(2): the request for notification mentions the subject of the instrument. -/
  subjectMentioned : Bool := true
  /-- Art. 6(2): a translation into an official language of the requested State is attached. -/
  translated : Bool := false
  /-- Art. 6(2): the requested authority waived the translation. -/
  translationWaived : Bool := false
  /-- Art. 48(1): assistance would be likely to injure public policy or other fundamental
      interests of the requested State, in particular data protection. -/
  injuresPublicPolicy : Bool := false
  deriving Repr

/-- Art. 6(2): a request for notification mentions the subject and is accompanied by a
    translation, unless the requested authority waives it. Other requests have no such
    formal requirement. -/
def Request.formallyComplete (r : Request) : Bool :=
  match r.kind with
  | .notification => r.subjectMentioned && (r.translated || r.translationWaived)
  | _ => true

/-- Arts. 4 to 10 and 48(1): the requested authority is bound to assist (as far as possible for
    Art. 7; by agreement for Art. 10) unless the request is incomplete or assistance would
    injure public policy. -/
def Request.bound (r : Request) : Bool := r.formallyComplete && !r.injuresPublicPolicy

/-- Art. 48(2): a refusal of assistance. -/
structure Refusal where
  /-- Art. 48(2), first subparagraph: reasons are stated. -/
  reasonsStated : Bool
  /-- Art. 48(2), second subparagraph: the Commission is informed of the refusal. -/
  commissionInformed : Bool
  deriving Repr

/-- Art. 48: a refusal is lawful only when the requested authority is not bound, with reasons
    stated and the Commission informed. -/
def Refusal.lawful (r : Request) (f : Refusal) : Bool :=
  !r.bound && f.reasonsStated && f.commissionInformed

/-- Art. 48(1): an injury to public policy releases the requested authority. -/
theorem publicPolicy_not_bound (r : Request) (h : r.injuresPublicPolicy = true) :
    r.bound = false := by
  simp [Request.bound, h]

/-- Art. 48: a refusal of a complete request that injures nothing is unlawful. -/
theorem refusal_unlawful_when_bound (r : Request) (f : Refusal) (h : r.bound = true) :
    Refusal.lawful r f = false := by
  simp [Refusal.lawful, h]

/-- Art. 8, second paragraph: originals of documents and items are provided only where this is
    not contrary to the law of the requested State. -/
def providesOriginals (allowedByNationalLaw : Bool) : Bool := allowedByNationalLaw

/-- Arts. 9(2), 10 and 11, and Art. 3: acts that officials of the applicant authority might
    wish to perform in the requested State. -/
inductive OfficialAct where
  /-- Art. 9(2): being present at the administrative enquiry. -/
  | attend
  /-- Art. 9(2): access to the same premises, through the requested staff. -/
  | accessPremises
  /-- Art. 9(2): access to the same documents, through the requested staff. -/
  | accessDocuments
  /-- Art. 10: obtaining information at the offices of the requested State. -/
  | obtainAtOffices
  /-- Art. 10: taking copies of the documentation. -/
  | takeCopies
  /-- Art. 9(2), third subparagraph, and Art. 3: access to information obtained by criminal
      procedure acts. -/
  | accessCriminalInfo
  /-- Art. 9(2): assuming powers of inspection on their own initiative. -/
  | ownInspectionPowers
  /-- Art. 9(2): searches of premises. -/
  | searchPremises
  /-- Art. 9(2): formal questioning of persons under criminal law. -/
  | formalQuestioning
  /-- Art. 9(2): acts reserved by national criminal procedure to designated officials. -/
  | reservedCriminalAct
  deriving DecidableEq, Repr

/-- Arts. 9(2), 10 and 11, and Art. 3: the circumstances of a visit. -/
structure Presence where
  /-- Arts. 9(2) and 10: agreement between the applicant and the requested authority. -/
  agreed : Bool
  /-- Art. 11: the officials can produce written authority stating identity and functions. -/
  writtenAuthority : Bool
  /-- Art. 3: prior judicial authorisation where national law requires it. -/
  judicialAuthorisation : Bool := true
  deriving Repr

/-- Arts. 9(2), 10 and 11: whether officials of the applicant authority may perform an act. -/
def permitted (p : Presence) : OfficialAct → Bool
  | .attend | .accessPremises | .accessDocuments | .obtainAtOffices | .takeCopies =>
      p.agreed && p.writtenAuthority
  | .accessCriminalInfo => p.agreed && p.writtenAuthority && p.judicialAuthorisation
  | .ownInspectionPowers | .searchPremises | .formalQuestioning | .reservedCriminalAct => false

/-- Arts. 9(2) and 11: no act without agreement and written authority. -/
theorem permitted_requires (p : Presence) (a : OfficialAct) (h : permitted p a = true) :
    p.agreed = true ∧ p.writtenAuthority = true := by
  cases a <;> simp_all [permitted]

/-- Art. 9(2): visiting officials never search premises nor formally question persons, and
    never exercise inspection powers of their own, whatever the agreement. -/
theorem never_coercive (p : Presence) :
    permitted p .searchPremises = false ∧ permitted p .formalQuestioning = false ∧
      permitted p .ownInspectionPowers = false ∧ permitted p .reservedCriminalAct = false :=
  ⟨rfl, rfl, rfl, rfl⟩

/-! ## Evidence (Arts. 12, 16 and 21(2)) -/

/-- Arts. 12 and 16: the proceedings in the Member State of the receiving authority. -/
inductive Proceedings where
  /-- Arts. 12(a) and 16(a): administrative proceedings, including appeals. -/
  | administrative
  /-- Arts. 12(b) and 16(b): judicial proceedings. -/
  | judicial
  deriving DecidableEq, Repr

/-- Arts. 12 and 16, and Art. 21(2): information received may be admissible evidence as if
    obtained in the Member State of the proceedings; in judicial proceedings, unless the
    communicating authority explicitly stated otherwise when communicating it. -/
def admissible (proc : Proceedings) (statedOtherwise : Bool) : Bool :=
  match proc with
  | .administrative => true
  | .judicial => !statedOtherwise

/-- Arts. 12(a) and 16(a): the reservation has no effect in administrative proceedings. -/
theorem administrative_admissible (s : Bool) : admissible .administrative s = true := rfl

/-- Arts. 12(b) and 16(b): in judicial proceedings, admissibility depends only on the
    reservation. -/
theorem judicial_admissible_iff (s : Bool) : admissible .judicial s = true ↔ s = false := by
  cases s <;> decide

/-! ## Spontaneous assistance and relations with the Commission (Arts. 13 to 18) -/

/-- Arts. 14, 15 and 18: facts known to the competent authorities of a Member State. -/
structure Facts where
  /-- Arts. 14(b), 15(1), 18(1): operations which constitute, or appear to constitute,
      breaches of customs or agricultural legislation. -/
  breach : Bool
  /-- Art. 15(1): other Member States are concerned. -/
  otherStatesConcerned : Bool
  /-- Art. 18(1): particular relevance at Community level. -/
  particularRelevance : Bool := false
  /-- Art. 18(1), first indent: ramifications in other Member States or third countries. -/
  ramifications : Bool := false
  /-- Art. 18(1), second indent: similar operations likely in other Member States. -/
  similarElsewhere : Bool := false
  /-- Art. 18(2): the Member State invoked Art. 18(1) and informed the Commission. -/
  invokedArt18 : Bool := false
  deriving Repr

/-- Art. 18(1): the Member State communicates the information to the Commission. -/
def mustInformCommission (f : Facts) : Bool :=
  f.breach && (f.particularRelevance || f.ramifications || f.similarElsewhere)

/-- Art. 15(1) and Art. 18(2): duty to send the information immediately to the other Member
    States concerned, lifted where Art. 18(1) is invoked. -/
def mustSendToStates (f : Facts) : Bool :=
  f.breach && f.otherStatesConcerned && !f.invokedArt18

/-- Art. 18(2): invoking Art. 18(1) relieves the duty under Arts. 14(b) and 15. -/
theorem art18_relieves (f : Facts) (h : f.invokedArt18 = true) : mustSendToStates f = false := by
  simp [mustSendToStates, h]

/-- Arts. 15(1) and 18(1): without a breach, neither duty arises. -/
theorem no_breach_no_duty (f : Facts) (h : f.breach = false) :
    mustSendToStates f = false ∧ mustInformCommission f = false := by
  simp [mustSendToStates, mustInformCommission, h]

/-- Art. 18(1), third subparagraph: last day (day number) for the summary of anti-fraud
    measures, six months from receipt of the information conveyed by the Commission
    (Regulation 1182/71). -/
def summaryDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 6)

/-- Art. 18(1): the summary deadline is not before six calendar months from receipt. -/
theorem summaryDeadline_ge (hol : List Date) (receipt : Date) :
    (receipt.addMonths 6).toDays ≤ summaryDeadline hol receipt :=
  lastDay_le_periodEnd hol receipt (.months 6)

/-- Art. 18e: the three possible answers to a Commission request for supporting documents. -/
inductive Art18eAnswer where
  /-- Art. 18e, first indent: the requested documentation is provided. -/
  | provided
  /-- Art. 18e, second indent: impossible because the economic operator failed to provide it. -/
  | impossible
  /-- Art. 18e, third indent: declined after a decision under Art. 3. -/
  | declined
  deriving DecidableEq, Repr

/-- Art. 18e: last day (day number) to answer a request received on `receipt`: four weeks, or
    ten weeks when the additional six weeks are justified. -/
def docsDeadline (hol : List Date) (receipt : Date) (extended : Bool) : Nat :=
  periodEnd hol receipt (.weeks (if extended then 10 else 4))

/-- Art. 18e: an answer given on day `d`; the extension is available only for providing the
    documentation, subject to justification. -/
def answerTimely (hol : List Date) (receipt : Date) (a : Art18eAnswer) (justified : Bool)
    (d : Date) : Bool :=
  decide (d.toDays ≤ docsDeadline hol receipt (decide (a = .provided) && justified))

/-- Art. 18e: the four weeks are at least 28 days from receipt. -/
theorem docsDeadline_ge (hol : List Date) (receipt : Date) :
    receipt.toDays + 28 ≤ docsDeadline hol receipt false :=
  lastDay_le_periodEnd hol receipt (.weeks 4)

/-- Art. 18e: the additional six weeks never shorten the period. -/
theorem docsDeadline_extension (hol : List Date) (receipt : Date) :
    docsDeadline hol receipt false ≤ docsDeadline hol receipt true := by
  have h := nextWorkingDay_mono hol
    (show Period.lastDay receipt (.weeks 4) ≤ Period.lastDay receipt (.weeks 10) by
      simp only [Period.lastDay]; omega)
  show max (nextWorkingDay hol (Period.lastDay receipt (.weeks 4))) (secondWorkingDay hol receipt)
    ≤ max (nextWorkingDay hol (Period.lastDay receipt (.weeks 10))) (secondWorkingDay hol receipt)
  exact Nat.max_le.mpr ⟨Nat.le_trans h (Nat.le_max_left _ _), Nat.le_max_right _ _⟩

/-- Art. 18e: a refusal or an impossibility notice gets no extension. -/
theorem no_extension_unless_provided (hol : List Date) (receipt : Date) (a : Art18eAnswer)
    (j : Bool) (d : Date) (ha : a ≠ .provided) :
    answerTimely hol receipt a j d = decide (d.toDays ≤ docsDeadline hol receipt false) := by
  cases a <;> simp_all [answerTimely]

/-! ## Container Status Messages and directories (Arts. 18a and 18d) -/

/-- Art. 18a(4): the direction of a maritime container movement. -/
inductive Direction where
  /-- Art. 18a(4)(a): brought into the customs territory of the Union from a third country. -/
  | intoUnion
  /-- Art. 18a(4)(b): leaving the customs territory of the Union to a third country. -/
  | outOfUnion
  /-- Any other movement. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 18a(4)(b) and Art. 18d(1)(c): the excise directives whose goods are covered. -/
inductive ExciseScope where
  /-- Art. 2 of Directive 92/84/EEC (alcohol and alcoholic beverages). -/
  | alcohol
  /-- Art. 2 of Directive 2011/64/EU (manufactured tobacco). -/
  | tobacco
  /-- Art. 2(1) of Directive 2003/96/EC (energy products). -/
  | energy
  deriving DecidableEq, Repr

/-- Art. 18a(4): a container shipment. -/
structure Shipment where
  /-- Art. 18a(4): carried by maritime vessel. -/
  maritime : Bool
  /-- Art. 18a(4)(a) and (b): direction of the movement. -/
  direction : Direction
  /-- Art. 18a(4)(a): the container remains on board and leaves on the same vessel. -/
  remainsOnBoard : Bool := false
  /-- Art. 18a(4)(a): unloaded and reloaded onto the same vessel and leaving on it. -/
  unloadReloadSameVessel : Bool := false
  /-- Art. 18a(4)(b): the excise directive covering the goods, if any. -/
  excise : Option ExciseScope := none
  /-- Art. 18a(4): the carrier stores, or has stored, data on container movements. -/
  carrierHoldsData : Bool := true
  deriving Repr

/-- Art. 18a(4): whether the carrier must report CSMs for the shipment. -/
def csmRequired (s : Shipment) : Bool :=
  s.carrierHoldsData && s.maritime &&
    match s.direction with
    | .intoUnion => !s.remainsOnBoard && !s.unloadReloadSameVessel
    | .outOfUnion => s.excise.isSome
    | .other => false

/-- Art. 18a(4)(b): exports without excise goods are outside the obligation. -/
theorem export_needs_excise (s : Shipment) (hd : s.direction = .outOfUnion)
    (he : s.excise = none) : csmRequired s = false := by
  simp [csmRequired, hd, he]

/-- Art. 18a(4)(a): incoming containers that stay on board are excluded. -/
theorem remainOnBoard_excluded (s : Shipment) (hd : s.direction = .intoUnion)
    (h : s.remainsOnBoard = true) : csmRequired s = false := by
  simp [csmRequired, hd, h]

/-- Art. 18a(4): only maritime movements are covered. -/
theorem not_maritime (s : Shipment) (h : s.maritime = false) : csmRequired s = false := by
  simp [csmRequired, h]

/-- Art. 18a(5)(b): fallback period for imports, from (at least) three months before physical
    arrival to one month after entry; `e` is the date of a container event. -/
def inboundFallbackCovers (arrival entry e : Date) : Bool :=
  decide (arrival.toDays ≤ (e.addMonths 3).toDays) && decide (e.toDays ≤ (entry.addMonths 1).toDays)

/-- Art. 18a(5)(c): fallback period for exports, at least three months after exit. -/
def outboundFallbackCovers (exit e : Date) : Bool :=
  decide (exit.toDays ≤ e.toDays) && decide (e.toDays ≤ (exit.addMonths 3).toDays)

/-- Art. 18a(6): the container events reported in CSMs. -/
inductive CSMEvent where
  /-- Confirmation of booking. -/
  | bookingConfirmed
  /-- Arrival at a loading or unloading facility. -/
  | arrivalAtFacility
  /-- Departure from a loading or unloading facility. -/
  | departureFromFacility
  /-- Loading onto or unloading from a conveyance. -/
  | loadingUnloading
  /-- Instruction of stuffing or stripping. -/
  | stuffingInstruction
  /-- Confirmation of stuffing or stripping. -/
  | stuffingConfirmed
  /-- Intra-terminal movements. -/
  | intraTerminal
  /-- Terminal gate inspection. -/
  | gateInspection
  /-- Sending for heavy repair. -/
  | heavyRepair
  deriving DecidableEq, Repr

/-- Art. 18a(6): the list of events. -/
def CSMEvent.all : List CSMEvent :=
  [.bookingConfirmed, .arrivalAtFacility, .departureFromFacility, .loadingUnloading,
   .stuffingInstruction, .stuffingConfirmed, .intraTerminal, .gateInspection, .heavyRepair]

/-- Art. 18a(6): nine events, each listed. -/
theorem CSMEvent.all_complete (e : CSMEvent) : e ∈ CSMEvent.all ∧ CSMEvent.all.length = 9 := by
  cases e <;> decide

/-- Art. 18d(2): an item of the import, export and transit directory, seen from a Member
    State. -/
structure DirectoryItem where
  /-- Art. 18d(2)(a): a declaration established and lodged in that Member State. -/
  lodgedThere : Bool := false
  /-- Art. 18d(2)(b): an economic operator whose EORI number that Member State assigned. -/
  eoriThere : Bool := false
  /-- Art. 18d(2)(c): transit data. -/
  transit : Bool := false
  /-- Art. 18d(2)(d): personal data within Art. 41b(2). -/
  personal : Bool := false
  /-- Art. 18d(2), third subparagraph: linked to a CIS entry or FIDE file of that State. -/
  linkedToOwnEntry : Bool := false
  deriving Repr

/-- Art. 18d(2): direct access of a Member State to an item of the directory. -/
def directAccess (i : DirectoryItem) : Bool :=
  i.lodgedThere || i.eoriThere || i.transit || !i.personal || i.linkedToOwnEntry

/-- Art. 18d(2): personal data of another State's declaration, not transit and not linked to an
    own entry, are not directly accessible. -/
theorem personal_foreign_no_access (i : DirectoryItem) (h1 : i.lodgedThere = false)
    (h2 : i.eoriThere = false) (h3 : i.transit = false) (h4 : i.personal = true)
    (h5 : i.linkedToOwnEntry = false) : directAccess i = false := by
  simp [directAccess, h1, h2, h3, h4, h5]

/-! ## Customs Information System: content and use (Arts. 23 to 32 and 35) -/

/-- Art. 24: categories of data in the CIS. -/
inductive Category where
  /-- Art. 24(a). -/
  | commodities
  /-- Art. 24(b). -/
  | meansOfTransport
  /-- Art. 24(c). -/
  | businesses
  /-- Art. 24(d). -/
  | persons
  /-- Art. 24(e). -/
  | fraudTrends
  /-- Art. 24(f). -/
  | expertise
  /-- Art. 24(g): goods detained, seized or confiscated. -/
  | detainedGoods
  /-- Art. 24(h): cash detained, seized or confiscated. -/
  | detainedCash
  deriving DecidableEq, Repr

/-- Art. 25(2) to (4): items of personal data. -/
inductive Item where
  /-- Name, maiden name, forenames, former surnames and aliases. -/
  | names
  /-- Date and place of birth. -/
  | birth
  /-- Nationality. -/
  | nationality
  /-- Sex. -/
  | sex
  /-- Number, place and date of issue of identity papers. -/
  | identityPapers
  /-- Address. -/
  | address
  /-- Particular objective and permanent physical characteristics. -/
  | physicalCharacteristics
  /-- Warning code: armed, violent or escaped. -/
  | warningCode
  /-- Reason for inclusion of data. -/
  | reason
  /-- Suggested action. -/
  | suggestedAction
  /-- Registration number of the means of transport. -/
  | registrationNumber
  /-- Art. 25(3): the experts' names and forenames. -/
  | expertName
  deriving DecidableEq, Repr

/-- Art. 25(1) to (4): the personal data items allowed in each category. -/
def allowedItems : Category → List Item
  | .commodities | .meansOfTransport | .businesses | .persons =>
      [.names, .birth, .nationality, .sex, .identityPapers, .address, .physicalCharacteristics,
       .warningCode, .reason, .suggestedAction, .registrationNumber]
  | .fraudTrends => []
  | .expertise => [.expertName]
  | .detainedGoods | .detainedCash => [.names, .birth, .nationality, .sex, .address]

/-- Art. 25(5): data that may never be included. -/
inductive Sensitive where
  /-- Racial or ethnic origin. -/
  | racialOrEthnicOrigin
  /-- Political opinions. -/
  | politicalOpinions
  /-- Religious or philosophical beliefs. -/
  | religiousBeliefs
  /-- Trade union membership. -/
  | tradeUnion
  /-- Health. -/
  | health
  /-- Sex life. -/
  | sexLife
  deriving DecidableEq, Repr

/-- Art. 27(1): the suggested actions for which personal data may be included. -/
inductive SuggestedAction where
  /-- Art. 27(1)(a). -/
  | sightingReporting
  /-- Art. 27(1)(b). -/
  | discreetSurveillance
  /-- Art. 27(1)(c). -/
  | specificChecks
  /-- Art. 27(1)(d). -/
  | operationalAnalysis
  deriving DecidableEq, Repr

/-- Arts. 24, 25 and 27: an entry proposed for inclusion in the CIS. -/
structure Entry where
  /-- Art. 24: the category. -/
  category : Category
  /-- Art. 25: the personal data items. -/
  items : List Item
  /-- Art. 25(5): sensitive data included, if any. -/
  sensitive : List Sensitive := []
  /-- Art. 27(1): the suggested action. -/
  action : SuggestedAction
  /-- Art. 27(2): a real indication of operations in breach of particular relevance at
      Community level by the person concerned. -/
  realIndication : Bool
  deriving Repr

/-- Arts. 25 and 27(2): the entry may be included in the CIS. -/
def Entry.admissible (e : Entry) : Bool :=
  e.items.all (fun i => (allowedItems e.category).contains i) && e.sensitive.isEmpty &&
    (e.items.isEmpty || e.realIndication)

/-- Art. 25(1): no personal data in the category "fraud trends". -/
theorem fraudTrends_no_personal (e : Entry) (hc : e.category = .fraudTrends)
    (h : e.admissible = true) : e.items = [] := by
  cases hi : e.items with
  | nil => rfl
  | cons i is => simp [Entry.admissible, hc, hi, allowedItems] at h

/-- Art. 25(5): an admissible entry contains no sensitive data. -/
theorem admissible_no_sensitive (e : Entry) (h : e.admissible = true) : e.sensitive = [] := by
  simp only [Entry.admissible, Bool.and_eq_true, List.isEmpty_iff] at h
  exact h.1.2

/-- Art. 27(2): personal data need a real indication of a breach. -/
theorem personal_needs_indication (e : Entry) (h : e.admissible = true) (hne : e.items ≠ []) :
    e.realIndication = true := by
  simp only [Entry.admissible, Bool.and_eq_true, Bool.or_eq_true, List.isEmpty_iff] at h
  rcases h.2 with h2 | h2
  · exact absurd h2 hne
  · exact h2

/-- Art. 28(2): the action actually carried out; specific checks not permitted by national
    law become discreet surveillance (if the executing State so chooses) or sighting and
    reporting. -/
def executedAction (a : SuggestedAction) (checksPermitted preferSurveillance : Bool) :
    SuggestedAction :=
  if a = .specificChecks ∧ checksPermitted = false then
    (if preferSurveillance then .discreetSurveillance else .sightingReporting)
  else a

/-- Art. 28(2): specific checks are never carried out where national law does not permit
    them. -/
theorem no_checks_if_unlawful (a : SuggestedAction) (p : Bool) :
    executedAction a false p ≠ .specificChecks := by
  unfold executedAction
  cases a <;> cases p <;> simp

/-- Art. 29 and Art. 32: a CIS partner (Art. 23(6)). -/
inductive Partner where
  /-- A Member State, by its code. -/
  | memberState (code : String)
  /-- The Commission. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 32(1): only the supplying CIS partner amends, supplements, corrects or deletes its
    data. -/
def mayAmend (actor supplier : Partner) : Bool := decide (actor = supplier)

/-- Art. 32(1): another partner may not amend the data (it advises the supplier, Art. 32(3)). -/
theorem other_may_not_amend (a s : Partner) (h : a ≠ s) : mayAmend a s = false := by
  simp [mayAmend, h]

/-- Arts. 29, 30(1), (2) and 35(1): a use of CIS data. -/
structure Use where
  /-- Arts. 29(1) and 30(2): a designated national authority or Commission department. -/
  designated : Bool
  /-- Art. 23(2): the aim of the CIS (preventing, investigating, prosecuting breaches). -/
  forCISAim : Bool
  /-- Art. 30(1): prior authorisation of the partner which introduced the data. -/
  supplierAuthorised : Bool := false
  deriving Repr

/-- Arts. 29, 30(1), 30(2) and 35(1): the use is lawful. -/
def Use.lawful (u : Use) : Bool := u.designated && (u.forCISAim || u.supplierAuthorised)

/-- Art. 35(1): personal data are not used for another purpose without the authorisation of
    Art. 30(1). -/
theorem other_purpose_needs_authorisation (u : Use) (h : u.lawful = true)
    (ha : u.forCISAim = false) : u.supplierAuthorised = true := by
  simp_all [Use.lawful]

/-- Art. 35(3): the systems into which personal data from the CIS may be copied. -/
inductive CopySystem where
  /-- A risk management system directing national customs controls. -/
  | riskManagement
  /-- An operational analysis system coordinating action at Community level. -/
  | operationalAnalysis
  /-- Any other data-processing system. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 35(2) and (3): personal data may be copied only into those systems and processed only
    by designated analysts. -/
def mayCopy (s : CopySystem) (designatedAnalyst : Bool) : Bool :=
  designatedAnalyst && s != .other

/-- Art. 36(2): access by the data subject may be refused where communication would prejudice
    the prevention, investigation or prosecution of breaches, and in any event while sighting
    and reporting, discreet surveillance, operational analysis or an enquiry or investigation
    is ongoing (national security grounds are not modelled). -/
def accessMayBeRefused (prejudice ongoing : Bool) : Bool := prejudice || ongoing

/-! ## Customs files identification database, FIDE (Arts. 41a to 41c) -/

/-- Art. 41b(1)(a): grounds on which a person or business under administrative enquiry or
    criminal investigation may be entered in the FIDE. -/
inductive FideGround where
  /-- Suspected of committing, or participating in, an operation in breach. -/
  | suspected
  /-- Subject of a finding relating to such an operation. -/
  | finding
  /-- Subject of an administrative decision or an administrative or judicial penalty. -/
  | decisionOrPenalty
  deriving DecidableEq, Repr

/-- Art. 41b(2): the personal data items of the FIDE (persons in (a), businesses in (b)). -/
inductive FideItem where
  /-- Art. 41b(2)(a): name. -/
  | name
  /-- Art. 41b(2)(a): maiden name. -/
  | maidenName
  /-- Art. 41b(2)(a): forename. -/
  | forename
  /-- Art. 41b(2)(a): former surnames. -/
  | formerSurnames
  /-- Art. 41b(2)(a): alias. -/
  | alias
  /-- Art. 41b(2)(a): date of birth. -/
  | birthDate
  /-- Art. 41b(2)(a): place of birth. -/
  | birthPlace
  /-- Art. 41b(2)(a): nationality. -/
  | nationality
  /-- Art. 41b(2)(a): sex. -/
  | sex
  /-- Art. 41b(2)(b): business name. -/
  | businessName
  /-- Art. 41b(2)(b): trading name. -/
  | tradingName
  /-- Art. 41b(2)(b): address of the business. -/
  | businessAddress
  /-- Art. 41b(2)(b): VAT identification number. -/
  | vatNumber
  /-- Art. 41b(2)(b): excise duties identification number. -/
  | exciseNumber
  deriving DecidableEq, Repr

/-- Art. 41b(2)(a): the items stored for persons. -/
def fidePersonItems : List FideItem :=
  [.name, .maidenName, .forename, .formerSurnames, .alias, .birthDate, .birthPlace,
   .nationality, .sex]

/-- Art. 41b(2)(b): the items stored for businesses. -/
def fideBusinessItems : List FideItem :=
  [.businessName, .tradingName, .businessAddress, .vatNumber, .exciseNumber]

/-- Art. 41c(2)(a): the items of which a consultation on a person must specify at least one. -/
def fidePersonKeys : List FideItem :=
  [.forename, .name, .maidenName, .formerSurnames, .alias, .birthDate]

/-- Art. 41c(2)(b): the items of which a consultation on a business must specify at least
    one. -/
def fideBusinessKeys : List FideItem := [.businessName, .tradingName, .vatNumber, .exciseNumber]

/-- Art. 41b(1): a FIDE entry for one person or business. -/
structure FideEntry where
  /-- Art. 41b(1)(a): the subject is a business (otherwise a person). -/
  business : Bool
  /-- Art. 41b(1)(a): the ground of entry, if any. -/
  ground : Option FideGround
  /-- Art. 41b(1): the case is of particular relevance at Community level. -/
  particularRelevance : Bool
  /-- Art. 41b(2): the personal data items entered. -/
  items : List FideItem
  /-- Art. 41b(1), last subparagraph: links are created with other persons or businesses. -/
  linked : Bool := false
  deriving Repr

/-- Art. 41b(1) and (2): the entry may be made; data are entered separately for each person or
    business, without links. -/
def FideEntry.admissible (e : FideEntry) : Bool :=
  e.ground.isSome && e.particularRelevance && !e.linked &&
    e.items.all (fun i => (if e.business then fideBusinessItems else fidePersonItems).contains i)

/-- Art. 41c(2): a consultation specifies at least one of the search keys. -/
def fideQueryValid (business : Bool) (keys : List FideItem) : Bool :=
  keys.any (fun k => (if business then fideBusinessKeys else fidePersonKeys).contains k)

/-- Arts. 41b(2) and 41c(2): every search key is a stored item. -/
theorem fide_keys_stored :
    (∀ k ∈ fidePersonKeys, k ∈ fidePersonItems) ∧
      (∀ k ∈ fideBusinessKeys, k ∈ fideBusinessItems) := by decide

/-- Arts. 41b(2)(b) and 41c(2)(b): the business address is stored but is not a search key. -/
theorem address_not_a_key :
    FideItem.businessAddress ∈ fideBusinessItems ∧ FideItem.businessAddress ∉ fideBusinessKeys := by
  decide

/-- Art. 41b(1), last subparagraph: links between entries are prohibited. -/
theorem fide_no_links (e : FideEntry) (h : e.admissible = true) : e.linked = false := by
  simp only [FideEntry.admissible, Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at h
  exact h.1.2

/-- Art. 18a(4)(b): an outgoing container of tobacco that remains on board (witness). -/
def tobaccoOnBoard : Shipment :=
  { maritime := true, direction := .outOfUnion, remainsOnBoard := true, excise := some .tobacco }

/-- Art. 18a(4)(b), counterexample: the "remaining on board" exclusion is for incoming
    containers only; an outgoing container of excise goods must still be reported. -/
theorem remainOnBoard_outbound_reported : csmRequired tobaccoOnBoard = true := by decide

/-! ## Storage of data (Arts. 18a(7), 18a(8), 18d(3), 33, 35(3), 41d and 45(4)) -/

/-- Arts. 18a(7), 18a(8), 18d(3), 33, 35(3) and 41d(1): the data stores with a maximum storage
    period. -/
inductive Store where
  /-- Art. 33: data included in the CIS. -/
  | cis
  /-- Art. 35(3): personal data copied from the CIS. -/
  | cisCopy
  /-- Art. 18a(7): personal data in the transport directory. -/
  | transportPersonal
  /-- Art. 18a(8): data received from carriers (transport and CSM directories). -/
  | transportCarrier
  /-- Art. 18d(3): the import, export and transit directory. -/
  | ietDirectory
  /-- Art. 41d(1)(a): FIDE, current investigation files. -/
  | fideCurrent
  /-- Art. 41d(1)(b): FIDE, breach established, no decision or penalty. -/
  | fideEstablished
  /-- Art. 41d(1)(c): FIDE, decision, conviction, fine or penalty. -/
  | fideDecided
  deriving DecidableEq, Repr

/-- Arts. 18a(7), 18a(8), 18d(3), 33, 35(3) and 41d(1): maximum storage period in years;
    `justified` is the justification for the additional two years of Arts. 18d(3) and 33. -/
def Store.maxYears : Store → Bool → Nat
  | .cis, j | .ietDirectory, j => if j then 7 else 5
  | .cisCopy, _ => 10
  | .transportPersonal, _ => 3
  | .transportCarrier, _ => 5
  | .fideCurrent, _ => 3
  | .fideEstablished, _ => 6
  | .fideDecided, _ => 10

/-- Arts. 18a, 18d, 33, 35(3), 41d and 45(4): a stored record. -/
structure Record where
  /-- The store. -/
  store : Store
  /-- Inclusion in the CIS or directory, copy, or entry in the investigation file
      (Art. 41d(1)). -/
  start : Date
  /-- Arts. 18d(3) and 33: the additional two years are justified. -/
  justified : Bool := false
  /-- Arts. 18a(7), 18a(8), 33, 35(3): last day on which the data are necessary for the
      purpose; `none` while they remain necessary. -/
  necessaryUntil : Option Date := none
  /-- Art. 41d(1)(a): date of the last observation, for current FIDE files. -/
  lastObservation : Option Date := none
  /-- Art. 41d(2) and Art. 45(4): the person or business was cleared or exonerated. -/
  cleared : Bool := false
  /-- Art. 35(3): date of the last review of the need for retention (`none`: the copy date). -/
  lastReview : Option Date := none
  deriving Repr

/-- Arts. 18a(7), 18a(8), 18d(3), 33, 35(3), 41d(1): the last day (day number) of the maximum
    storage period, by Art. 3(2)(c) of Regulation 1182/71. -/
def maxEnd (r : Record) : Nat := (Period.years (r.store.maxYears r.justified)).lastDay r.start

/-- Arts. 18a(7), 18a(8), 33, 35(3): data are kept only for the time necessary. -/
def necessityEnd (r : Record) : Nat :=
  match r.necessaryUntil with
  | some d => d.toDays
  | none => maxEnd r

/-- Art. 41d(1)(a): current FIDE files are anonymised once one year has elapsed since the last
    observation. -/
def anonymiseEnd (r : Record) : Nat :=
  match r.store, r.lastObservation with
  | .fideCurrent, some o => (o.addMonths 12).toDays
  | _, _ => maxEnd r

/-- Art. 35(3): the need to retain copied personal data is reviewed at least annually. -/
def reviewEnd (r : Record) : Nat :=
  match r.store with
  | .cisCopy => ((r.lastReview.getD r.start).addMonths 12).toDays
  | _ => maxEnd r

/-- Arts. 18a, 18d, 33, 35(3) and 41d: the last day on which the record may be kept in
    identifiable form. -/
def deadline (r : Record) : Nat :=
  min (min (maxEnd r) (necessityEnd r)) (min (anonymiseEnd r) (reviewEnd r))

/-- Arts. 18a, 18d, 33, 35(3), 41d and 45(4): whether the record may still be kept on day `t`.
    Cleared persons' data are deleted immediately (Art. 41d(2)) and exonerated persons' data
    removed (Art. 45(4)). -/
def mayKeep (r : Record) (t : Date) : Bool :=
  !r.cleared && decide (r.start.toDays ≤ t.toDays) && decide (t.toDays ≤ deadline r)

/-- Arts. 33 and 41d(3): the store after deletion of every record that may no longer be kept. -/
def purge (rs : List Record) (t : Date) : List Record := rs.filter (fun r => mayKeep r t)

/-- Helper for Arts. 33 and 41d: adding more months never gives an earlier date. -/
theorem addMonths_toDays_mono {d : Date} (hd : d.Valid) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).toDays ≤ (d.addMonths b).toDays := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
  rcases Nat.lt_or_eq_of_le h with h | h
  · have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
    have h3 : min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
        ((d.year * 12 + (d.month - 1) + a) % 12 + 1)) ≤ 31 :=
      Nat.le_trans (Nat.min_le_right _ _) h1
    simp only [Date.addMonths, Date.key]
    omega
  · subst h; exact Nat.le_refl _

/-- Helper for Art. 33: the maximum end is the start plus `12 × maxYears` months. -/
theorem maxEnd_eq (r : Record) :
    maxEnd r = (r.start.addMonths (12 * r.store.maxYears r.justified)).toDays := rfl

/-- Helper for Arts. 33 and 41d: the deadline never exceeds the maximum period. -/
theorem deadline_le_maxEnd (r : Record) : deadline r ≤ maxEnd r :=
  Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_left _ _)

/-- Arts. 18a, 18d, 33, 35(3), 41d: a record kept on day `t` is within its maximum period. -/
theorem mayKeep_le_maxEnd (r : Record) (t : Date) (h : mayKeep r t = true) :
    t.toDays ≤ maxEnd r := by
  simp only [mayKeep, Bool.and_eq_true, decide_eq_true_eq] at h
  exact Nat.le_trans h.2 (deadline_le_maxEnd r)

/-- Arts. 18a, 18d, 33, 35(3), 41d: no store has a period longer than ten years. -/
theorem maxYears_le_ten (s : Store) (j : Bool) : s.maxYears j ≤ 10 := by
  cases s <;> cases j <;> decide

/-- Art. 33: the CIS ceiling is seven years with justification, five without. -/
theorem cis_maxYears (j : Bool) : Store.cis.maxYears j = if j then 7 else 5 := rfl

/-- Arts. 18d(3) and 33: the justification only lengthens the period. -/
theorem maxYears_mono_justified (s : Store) : s.maxYears false ≤ s.maxYears true := by
  cases s <;> decide

/-- Art. 41d(1): the FIDE periods grow with the stage of the file. -/
theorem fide_stage_mono (j : Bool) :
    Store.fideCurrent.maxYears j ≤ Store.fideEstablished.maxYears j ∧
      Store.fideEstablished.maxYears j ≤ Store.fideDecided.maxYears j := by
  cases j <;> decide

/-- Arts. 18a, 18d, 33, 35(3) and 41d: no data are kept beyond ten years from their start. -/
theorem kept_within_ten_years (r : Record) (t : Date) (hv : r.start.Valid)
    (h : mayKeep r t = true) : t.toDays ≤ (r.start.addMonths 120).toDays := by
  have h1 := mayKeep_le_maxEnd r t h
  rw [maxEnd_eq] at h1
  have h2 := maxYears_le_ten r.store r.justified
  exact Nat.le_trans h1 (addMonths_toDays_mono hv (by omega))

/-- Art. 33: no CIS data are kept beyond seven years from their inclusion. -/
theorem cis_within_seven_years (r : Record) (t : Date) (hv : r.start.Valid)
    (hs : r.store = .cis) (h : mayKeep r t = true) :
    t.toDays ≤ (r.start.addMonths 84).toDays := by
  have h1 := mayKeep_le_maxEnd r t h
  rw [maxEnd_eq, hs] at h1
  have h2 : 12 * Store.cis.maxYears r.justified ≤ 84 := by cases r.justified <;> decide
  exact Nat.le_trans h1 (addMonths_toDays_mono hv h2)

/-- Art. 33: without justification, no CIS data are kept beyond five years. -/
theorem cis_unjustified_within_five_years (r : Record) (t : Date) (hs : r.store = .cis)
    (hj : r.justified = false) (h : mayKeep r t = true) :
    t.toDays ≤ (r.start.addMonths 60).toDays := by
  have h1 := mayKeep_le_maxEnd r t h
  rw [maxEnd_eq, hs, hj] at h1
  exact h1

/-- Art. 18d(3): the import, export and transit directory keeps data at most seven years. -/
theorem iet_within_seven_years (r : Record) (t : Date) (hv : r.start.Valid)
    (hs : r.store = .ietDirectory) (h : mayKeep r t = true) :
    t.toDays ≤ (r.start.addMonths 84).toDays := by
  have h1 := mayKeep_le_maxEnd r t h
  rw [maxEnd_eq, hs] at h1
  have h2 : 12 * Store.ietDirectory.maxYears r.justified ≤ 84 := by
    cases r.justified <;> decide
  exact Nat.le_trans h1 (addMonths_toDays_mono hv h2)

/-- Art. 18a(7): personal data in the transport directory are kept at most three years. -/
theorem transportPersonal_within_three_years (r : Record) (t : Date)
    (hs : r.store = .transportPersonal) (h : mayKeep r t = true) :
    t.toDays ≤ (r.start.addMonths 36).toDays := by
  have h1 := mayKeep_le_maxEnd r t h
  rw [maxEnd_eq, hs] at h1
  exact h1

/-- Art. 41d(1): the periods are non-cumulative: whatever the stage of the file, the clock
    runs from the entry of the data, so a file moving from (a) to (c) is still bounded by ten
    years from entry (not 3 + 6 + 10). -/
theorem fide_noncumulative (r : Record) (s : Store) (t : Date) (hv : r.start.Valid)
    (h : mayKeep { r with store := s } t = true) :
    t.toDays ≤ (r.start.addMonths 120).toDays :=
  kept_within_ten_years { r with store := s } t hv h

/-- Art. 41d(1)(a): current files are anonymised one year after the last observation. -/
theorem fide_current_anonymised (r : Record) (o t : Date) (hs : r.store = .fideCurrent)
    (ho : r.lastObservation = some o) (h : mayKeep r t = true) :
    t.toDays ≤ (o.addMonths 12).toDays := by
  simp only [mayKeep, Bool.and_eq_true, decide_eq_true_eq] at h
  have h1 : deadline r ≤ anonymiseEnd r :=
    Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)
  have h2 : anonymiseEnd r = (o.addMonths 12).toDays := by simp [anonymiseEnd, hs, ho]
  omega

/-- Art. 35(3): a copy is not kept once the annual review is overdue. -/
theorem copy_review_due (r : Record) (t : Date) (hs : r.store = .cisCopy)
    (h : mayKeep r t = true) :
    t.toDays ≤ ((r.lastReview.getD r.start).addMonths 12).toDays := by
  simp only [mayKeep, Bool.and_eq_true, decide_eq_true_eq] at h
  have h1 : deadline r ≤ reviewEnd r :=
    Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)
  have h2 : reviewEnd r = ((r.lastReview.getD r.start).addMonths 12).toDays := by
    simp [reviewEnd, hs]
  omega

/-- Arts. 18a(7), 33, 35(3): data are not kept once no longer necessary. -/
theorem not_kept_after_necessity (r : Record) (d t : Date) (hn : r.necessaryUntil = some d)
    (h : mayKeep r t = true) : t.toDays ≤ d.toDays := by
  simp only [mayKeep, Bool.and_eq_true, decide_eq_true_eq] at h
  have h1 : deadline r ≤ necessityEnd r :=
    Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_right _ _)
  have h2 : necessityEnd r = d.toDays := by simp [necessityEnd, hn]
  omega

/-- Arts. 41d(2) and 45(4): data of a cleared or exonerated person are never kept. -/
theorem cleared_not_kept (r : Record) (t : Date) (h : r.cleared = true) : mayKeep r t = false := by
  simp [mayKeep, h]

/-- Arts. 33 and 41d(3): after a purge, every remaining record is within ten years. -/
theorem purge_within_ten_years (rs : List Record) (t : Date) (hv : ∀ r ∈ rs, r.start.Valid) :
    ∀ r ∈ purge rs t, t.toDays ≤ (r.start.addMonths 120).toDays := by
  intro r hr
  rw [purge, List.mem_filter] at hr
  exact kept_within_ten_years r t (hv r hr.1) hr.2

/-- Art. 33: after a purge, every remaining CIS record is within seven years of inclusion. -/
theorem purge_cis_within_seven_years (rs : List Record) (t : Date)
    (hv : ∀ r ∈ rs, r.start.Valid) :
    ∀ r ∈ purge rs t, r.store = .cis → t.toDays ≤ (r.start.addMonths 84).toDays := by
  intro r hr hs
  rw [purge, List.mem_filter] at hr
  exact cis_within_seven_years r t (hv r hr.1) hs hr.2

/-- Arts. 41d(2) and 45(4): a purge removes every cleared record. -/
theorem purge_no_cleared (rs : List Record) (t : Date) :
    ∀ r ∈ purge rs t, r.cleared = false := by
  intro r hr
  rw [purge, List.mem_filter] at hr
  cases hc : r.cleared with
  | false => rfl
  | true => rw [cleared_not_kept r t hc] at hr; exact absurd hr.2 (by decide)

/-- Art. 33: a CIS record included on 10 March 2020 (witness). -/
def cisExample : Record := { store := .cis, start := ⟨2020, 3, 10⟩ }

/-- Art. 33, non-vacuity: the record may be kept on the last day of the five years. -/
theorem cisExample_kept : mayKeep cisExample ⟨2025, 3, 10⟩ = true := by decide

/-- Art. 33, counterexample: without justification, it may not be kept the next day. -/
theorem cisExample_gone : mayKeep cisExample ⟨2025, 3, 11⟩ = false := by decide

/-- Art. 33: with justification, it may be kept until the end of the seventh year only. -/
theorem cisExample_justified :
    mayKeep { cisExample with justified := true } ⟨2027, 3, 10⟩ = true ∧
      mayKeep { cisExample with justified := true } ⟨2027, 3, 11⟩ = false := by decide

/-- Art. 33 with Art. 3(2)(c) of Regulation 1182/71: data included on 29 February 2020 may be
    kept until 28 February 2025. -/
theorem leap_day_inclusion :
    maxEnd { store := .cis, start := ⟨2020, 2, 29⟩ } = (Date.mk 2025 2 28).toDays := by decide

/-! ### Art. 43a of 31997R0515: committee procedure -/

/-- Art. 43a(1) of 31997R0515: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art43aCommittee : String := "a committee"

/-- Art. 43a(2) of 31997R0515: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art43aExaminationProcedure : Bool := true

/-- Art. 43a(2) of 31997R0515: no provision that a missing opinion bars adoption. -/
def art43aNoOpinionBars : Bool := false

end EuLaw.Customs.MutualAssistance

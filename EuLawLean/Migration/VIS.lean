import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.GDPR.Rights
import EuLawLean.Migration.SchengenBorders
import EuLawLean.Migration.VisaCode

/-!
# Regulation (EC) No 767/2008: the Visa Information System (VIS Regulation)

Regulation (EC) No 767/2008 of the European Parliament and of the Council of 9 July 2008
concerning the Visa Information System (VIS) and the exchange of data between Member States on
short-stay visas (VIS Regulation), OJ L 218, 13.8.2008, p. 60, ELI
<http://data.europa.eu/eli/reg/2008/767/oj>, CELEX 32008R0767.

## Version used

Consolidated version 02008R0767-20260612 (CELLAR), which includes Regulation (EC) No 810/2009
(M1), Regulation (EU) No 610/2013 (M2), Regulation (EU) 2017/2226 (M3, interoperability with the
EES), Regulation (EU) 2019/817 (M5, the common identity repository), the provisions of Regulation
(EU) 2021/1134 (M6, revised VIS) and of Regulation (EU) 2021/1152 (M7, ETIAS) that already apply,
Regulation (EU) 2023/2667 (M8: Art. 45(2)(g) to (r) and the references in Art. 48a(2), (3)
and (6)) and Regulation (EU) 2024/1356 (M9,
screening: Art. 6(2) and 6(2-a)), with corrigenda C1, C3 and C4. CELLAR records no amending act
after Regulation 2024/1356, so every amending act predates the version used. The text also
lists M4, Commission Implementing Decision (EU) 2025/1544, as amending M3; it was not read in this
run, and the EES start of operations is reused from `SchengenBorders.eesStart`.

The revised VIS of Regulation (EU) 2021/1134 is only partly in the consolidated text: of it, the
text contains Art. 36a, Arts. 37 to 43 as replaced, Arts. 45, 45e, 45f, 48a and 49, and the
empowerment paragraphs alone of Arts. 5a, 9 (list of occupations), 9h, 9j, 22b, 29(2a), 29a,
45c and 45d. The queries against other systems (Art. 9a), the long-stay visa and residence
permit chapter (Chapter IIIa beyond Art. 22b(18)), law enforcement access (Chapter IIIb), the
facial image wording and any age for fingerprinting minors are NOT in the version used. Why
they are absent (their application date under Regulation 2021/1134) was not checked, since that
Regulation was not read in this run; none of them is modelled. Art. 9(6) still refers to "the relevant provisions of the Common Consular
Instructions" for fingerprints. Art. 44 is deleted (marker of M6). Pending proposals were not
checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: subject matter; the VIS stores identity, travel document and biometric data in the CIR
  of Regulation (EU) 2019/817 (context only).
* Art. 2: the seven purposes (a) to (g). C-70/18 (3 October 2019), operative part read: a
  national rule making a temporary residence permit conditional on the collection, recording
  and retention of biometric data in a central filing system is a "new restriction" under
  Art. 13 of Decision No 1/80 but is justified by the objective of preventing and combating
  identity and document fraud; the Court relied on Art. 2(c) of this Regulation (para. 48).
* Art. 3: law enforcement access in a specific case on a reasoned request with reasonable
  grounds; oral requests and ex-post verification in an exceptional case of urgency
  (Art. 3(2)); no transfer to third countries except in urgency (Art. 3(3)).
* Art. 4(1): uniform visa, airport transit visa, visa with limited territorial validity (point
  (b) deleted); Art. 4(13): identity data are Art. 9(4)(a) and (aa); Art. 4(14): five
  fingerprints of the right hand and, where present, of the left hand.
* Art. 5(1): four categories (alphanumeric, photographs, fingerprints, links); Art. 5(1a): the
  CIR holds Art. 9(4)(a) to (c), (5) and (6), the VIS Central System the rest; Art. 5(2):
  messages of Arts. 16, 24(2) and 25(2) are not recorded.
* Art. 6(1): only visa authorities enter, amend and delete; Art. 6(2): consultation by the
  authorities competent for Arts. 15 to 22, 45e, the ETIAS units (Arts. 18c and 18d), the
  screening authorities, and the authorities of Arts. 20, 20a and 21 of Regulation 2019/817;
  Art. 6(2-a): screening security check, hit only on a refusal, annulment or revocation on the
  grounds of Art. 12(2)(a)(i), (v) or (vi); Art. 6(3): consolidated list within 3 months of
  the start of operations, then once a year.
* Art. 8: file created when the application is admissible under Art. 19 of the Visa Code
  (reusing `VisaCode.Admissibility`); links to previous files (8(3)) and to fellow travellers
  (8(4)); "not applicable" marking and the four-year expiry of the fingerprint distinction
  (8(5)).
* Arts. 9 to 14: the data of the application file (19 items in Art. 9), of the visa issued
  (Art. 10), of discontinuation (Art. 11, by a representing Member State), of refusal with the
  grounds of Art. 12(2)(a)(i) to (vii), (b), (c), (d), of annulment or revocation with the
  grounds of Art. 13(2), and of extension with the grounds of Art. 14(2) (force majeure,
  humanitarian reasons, serious personal reasons); export to the EES (Arts. 13(3), 14(3)).
* Arts. 15 to 22, 18d and 45f: search keys and data returned per purpose (the access matrix).
  Art. 21(2): only for a visa expiring no more than six months before the asylum application.
* Art. 17: the 14 statistical fields; Art. 17a: interoperability with the EES from its start of
  operations (12 October 2025, reused from `SchengenBorders.eesStart`); Art. 18b: connection to
  the ETIAS ESP from the ETIAS start of operations (a parameter).
* Art. 23: storage for a maximum of five years from the four starting events (a) to (d);
  automatic deletion (23(2)). Art. 24: only the Member State responsible amends. Art. 25:
  advance deletion on acquisition of nationality; deletion of refusal data once a court's
  annulment of the refusal is final.
* Art. 26(3a): the Management Authority takes over the communication infrastructure tasks from
  30 June 2018. Art. 27: Strasbourg and Sankt Johann im Pongau.
* Art. 31: transfers only of Art. 9(4)(a), (b), (c), (k) and (m), only to a third country or to
  the organisations of the Annex (UN organisations, IOM, ICRC), under conditions (a) to (d).
* Art. 32: the eleven security measures (a) to (k). Art. 33: liability with exoneration.
  Art. 34(2): records deleted one year after the Art. 23(1) retention period has expired.
* Art. 36a: Regulation 2018/1725, Regulation 2016/679, Directive 2016/680, Regulation 2016/794.
* Art. 37(1): the information items (a) to (f). Art. 38: reply to an access request within one
  month of receipt; rectification or erasure within one month; a Member State other than the
  one responsible contacts it within seven days; record available to the supervisory
  authorities within seven days of the decision; restriction grounds of Art. 38(7)(a) to (e).
  Art. 40: action where a request is refused or not answered in time.
* Arts. 41(3) and 42(2): audits at least every four years; Art. 43(3): meetings at least twice
  a year; Art. 43(4): joint report every two years.
* Art. 45f: access by European Border and Coast Guard teams (host authorisation and necessity)
  routed to Arts. 18, 19 and 20.
* Art. 48a: delegation for five years from 2 August 2021, report nine months before the end,
  tacit extension unless opposed three months before the end; objection period two months,
  extendable by two.
* Art. 50(3) and (4): technical report two years after the start of operations and every two
  years; overall evaluation after three years and every four years.
* Art. 51: entry into force on the 20th day after publication (2 September 2008); Arts. 26, 27,
  32, 45, 48(1), (2) and (4) and 49 from 2 September 2008; the rest from the Art. 48(1) date.

## Assumptions

* The start of operations under Art. 48(1) and the ETIAS start are parameters: the Commission
  decisions were not read in this run.
* Art. 5(1a) "Article 9(4)(a) to (c)" includes point (aa), which lies between (a) and (b); a list
  of points such as "point (4)(a) and (b)" (Arts. 21(2), 22(2), 31(2)) excludes (aa), as Art. 4(13)
  names (a) and (aa) separately.
* Art. 23(1): the five years are computed as in Reg 1182/71, Art. 3(2)(c) without the
  working-day extension of Art. 3(4), since deletion is automatic: the file is stored up to and
  including the same date five years after the starting day. A file still pending has no
  starting event and is kept.
* Art. 34(2): the further year runs from the last day of the Art. 23(1) period.
* Art. 8(5): the four years run from the start of operations.
* Art. 21(2): the Art. 10 and Art. 14 data it lists ((a), (c), (d), for a visa issued or
  extended) are represented by the whole Art. 10 and Art. 14 categories; the matrix records
  categories, not single fields. Art. 21(2)(e), "the duration of the intended stay", is read as
  Art. 9(4)(g) (an application form item); read as the authorised stay of Art. 10(1)(i), it would
  fall within the Art. 10 category, and `asylum21_not_subset_22` would then fail.
* Art. 18d(2) gives the ETIAS National Units the data of Arts. 9 to 14 but says nothing of
  linked files: no link is followed.
* Art. 13(2)(b): the request of the holder is a ground for revocation only, not annulment.
* Art. 48a(2): the five-year period beginning on 2 August 2021 ends before 2 August 2026, so the
  power is in force on a day strictly before the end of the period whose extension was opposed.
* Mapping of Visa Code refusal grounds (Art. 32(1)) onto Art. 12(2): one-to-one where the wording
  matches; Art. 32(1)(a)(iia) and 32(1)(b) have no single counterpart and map to none.
-/

namespace EuLaw.Migration.VIS

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 26(3a), 48, 51) -/

/-- Art. 51(1): date of publication in the Official Journal (OJ L 218, 13.8.2008). -/
def published : Date := ⟨2008, 8, 13⟩

/-- Art. 51(1): entry into force on the 20th day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 51(1): the 20th day is 2 September 2008. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2008, 9, 2⟩ := by decide

/-- Art. 51(3): Arts. 26, 27, 32, 45, 48(1), (2) and (4) and 49 apply from 2 September 2008. -/
def earlyApplication : Date := ⟨2008, 9, 2⟩

/-- Art. 51(3): the early date coincides with entry into force. -/
theorem early_eq_entryIntoForce : earlyApplication = entryIntoForce := by decide

/-- Art. 51(3): the provisions applying from 2 September 2008. -/
def earlyProvisions : List String := ["26", "27", "32", "45", "48(1)", "48(2)", "48(4)", "49"]

/-- Art. 51(2) and (3): whether a provision applies on `d`, given the start of operations set
    under Art. 48(1) (`visStart`, a parameter). -/
def applies (visStart : Date) (provision : String) (d : Date) : Bool :=
  if earlyProvisions.contains provision then decide (earlyApplication.toDays ≤ d.toDays)
  else decide (visStart.toDays ≤ d.toDays)

/-- Art. 48(1): the three conditions for the Commission to set the start of operations. -/
def startConditionsMet (measuresAdopted testCompleted firstRegionNotified : Bool) : Bool :=
  measuresAdopted && testCompleted && firstRegionNotified

/-- Art. 48(6): a Member State may consult data of others only once it (or a Member State
    representing it) has started entering data. -/
def mayConsultOthers (startedEntering : Bool) : Bool := startedEntering

/-- Art. 26(3a): from 30 June 2018 the Management Authority performs the tasks of Art. 26(3). -/
def commsTransferDate : Date := ⟨2018, 6, 30⟩

/-- Art. 26(3) and (3a): the body responsible for the remaining communication infrastructure
    tasks (budget, acquisition, contracts). -/
inductive CommsBody where
  | commission
  | managementAuthority
  deriving DecidableEq, Repr

/-- Art. 26(3) and (3a): responsible body on `d`. -/
def commsResponsible (d : Date) : CommsBody :=
  if commsTransferDate.toDays ≤ d.toDays then .managementAuthority else .commission

/-- Art. 27: location of the principal central VIS. -/
def principalSite : String := "Strasbourg (France)"

/-- Art. 27: location of the back-up central VIS. -/
def backupSite : String := "Sankt Johann im Pongau (Austria)"

/-- Art. 6(3): the Commission publishes the consolidated list of authorities within 3 months
    after the VIS has become operational. -/
def authorityListDue (visStart : Date) : Date := visStart.addMonths 3

/-! ## Art. 2: purposes -/

/-- Art. 2(a) to (g): the purposes of the VIS. Art. 2(c), the fight against fraud, was relied
    on in C-70/18 (para. 48) to justify the collection of biometric data. -/
inductive VisPurpose where
  /-- Art. 2(a). -/
  | facilitateProcedure
  /-- Art. 2(b). -/
  | preventShopping
  /-- Art. 2(c). -/
  | fightFraud
  /-- Art. 2(d). -/
  | facilitateChecks
  /-- Art. 2(e). -/
  | assistIdentification
  /-- Art. 2(f). -/
  | dublin
  /-- Art. 2(g). -/
  | internalSecurity
  deriving DecidableEq, Repr

/-- Art. 2: all seven purposes. -/
def visPurposes : List VisPurpose :=
  [.facilitateProcedure, .preventShopping, .fightFraud, .facilitateChecks, .assistIdentification,
   .dublin, .internalSecurity]

/-! ## Art. 4: definitions -/

/-- Art. 4(1)(a), (c) and (d): the visas covered (point (b) deleted by Regulation 810/2009). -/
inductive VisaType where
  /-- Art. 4(1)(a). -/
  | uniform
  /-- Art. 4(1)(c). -/
  | airportTransit
  /-- Art. 4(1)(d). -/
  | limitedTerritorial
  deriving DecidableEq, Repr

/-- Art. 4(14): number of fingerprints in the fingerprint data: five of the right hand and,
    where present, five of the left hand. -/
def fingerprintCount (leftHandPresent : Bool) : Nat := if leftHandPresent then 10 else 5

/-- Art. 4(14): at most ten fingerprints. -/
theorem fingerprintCount_le (b : Bool) : fingerprintCount b ≤ 10 := by
  cases b <;> decide

/-! ## Arts. 5 and 9 to 14: data -/

/-- Arts. 9 to 14: items of the application file. -/
inductive DataItem where
  /-- Art. 9(1). -/
  | applicationNumber
  /-- Art. 9(2) and status information under Arts. 10 to 14. -/
  | status
  /-- Art. 9(3). -/
  | lodgingAuthority
  /-- Art. 9(4)(a): surname, first names, date of birth, sex. -/
  | identity
  /-- Art. 9(4)(aa): surname at birth, place and country of birth, nationalities. -/
  | identityBirth
  /-- Art. 9(4)(b): type and number of the travel document, issuing country code. -/
  | travelDocument
  /-- Art. 9(4)(c): expiry of the travel document. -/
  | travelDocExpiry
  /-- Art. 9(4)(ca): issuing authority and date of issue of the travel document. -/
  | travelDocIssuer
  /-- Art. 9(4)(d). -/
  | placeDateApplication
  /-- Art. 9(4)(f): inviting person or organisation. -/
  | inviter
  /-- Art. 9(4)(g): Member States of destination and duration of the intended stay. -/
  | destinationDuration
  /-- Art. 9(4)(h). -/
  | mainPurpose
  /-- Art. 9(4)(i). -/
  | travelDates
  /-- Art. 9(4)(j). -/
  | firstEntry
  /-- Art. 9(4)(k). -/
  | homeAddress
  /-- Art. 9(4)(l). -/
  | occupation
  /-- Art. 9(4)(m). -/
  | guardian
  /-- Art. 9(5). -/
  | photograph
  /-- Art. 9(6). -/
  | fingerprints
  /-- Art. 10. -/
  | issueData
  /-- Art. 11. -/
  | discontinuationData
  /-- Art. 12. -/
  | refusalData
  /-- Art. 13. -/
  | annulmentRevocationData
  /-- Art. 14. -/
  | extensionData
  deriving DecidableEq, Repr

/-- Art. 9(4): the data taken from the application form ((e) deleted by Regulation 810/2009). -/
def applicationFormData : List DataItem :=
  [.identity, .identityBirth, .travelDocument, .travelDocExpiry, .travelDocIssuer,
   .placeDateApplication, .inviter, .destinationDuration, .mainPurpose, .travelDates,
   .firstEntry, .homeAddress, .occupation, .guardian]

/-- Art. 9: the data entered on application. -/
def art9Data : List DataItem :=
  [.applicationNumber, .status, .lodgingAuthority] ++ applicationFormData ++
    [.photograph, .fingerprints]

/-- Arts. 10 to 14: the data added on decisions. -/
def decisionData : List DataItem :=
  [.issueData, .discontinuationData, .refusalData, .annulmentRevocationData, .extensionData]

/-- Arts. 9 to 14: the whole application file. -/
def fileData : List DataItem := art9Data ++ decisionData

/-- Art. 5(1): categories of data recorded. -/
inductive Category where
  /-- Art. 5(1)(a). -/
  | alphanumeric
  /-- Art. 5(1)(b). -/
  | photograph
  /-- Art. 5(1)(c). -/
  | fingerprint
  /-- Art. 5(1)(d): links of Art. 8(3) and (4). -/
  | link
  deriving DecidableEq, Repr

/-- Art. 5(1): category of each item. -/
def category : DataItem → Category
  | .photograph => .photograph
  | .fingerprints => .fingerprint
  | _ => .alphanumeric

/-- Art. 5(1a): the items stored in the common identity repository (Art. 9(4)(a) to (c), (5)
    and (6)); the rest is stored in the VIS Central System. -/
def inCIR : DataItem → Bool
  | .identity | .identityBirth | .travelDocument | .travelDocExpiry | .photograph
  | .fingerprints => true
  | _ => false

/-- Art. 5(1a): the biometric data are all in the CIR. -/
theorem biometrics_in_cir (i : DataItem) (h : category i ≠ .alphanumeric) : inCIR i = true := by
  cases i <;> first | rfl | exact absurd rfl h

/-- Art. 5(2): messages transmitted by the VIS infrastructure under Arts. 16, 24(2) and 25(2)
    are not recorded. -/
def messageRecorded (_article : String) : Bool := false

/-! ## Art. 6: access rights -/

/-- Arts. 3, 6 and 45e: the authorities with access. -/
inductive Authority where
  /-- Art. 4(3): visa authorities. -/
  | visa
  /-- Arts. 18, 19a and 20: border authorities. -/
  | border
  /-- Arts. 19 and 20: authorities checking within the territory. -/
  | territory
  /-- Arts. 21 and 22: asylum authorities. -/
  | asylum
  /-- Art. 6(2)(b) and Art. 18c. -/
  | etiasCentralUnit
  /-- Art. 6(2)(b) and Art. 18d. -/
  | etiasNationalUnit
  /-- Art. 6(2)(c) and (2-a). -/
  | screening
  /-- Art. 6(2)(d): Arts. 20, 20a and 21 of Regulation 2019/817. -/
  | interoperability
  /-- Art. 45e and Art. 45f. -/
  | ebcgTeam
  /-- Art. 3: designated law enforcement authorities. -/
  | designated
  /-- Art. 3(1). -/
  | europol
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): operations on VIS data. -/
inductive Operation where
  | enter
  | amend
  | delete
  | consult
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): entering, amending and deleting are reserved to visa authorities; the
    others may only consult, for their purposes. -/
def mayOperate : Authority → Operation → Bool
  | .visa, _ => true
  | _, .consult => true
  | _, _ => false

/-- Art. 6(1): only visa authorities may enter, amend or delete data. -/
theorem only_visa_writes (a : Authority) (o : Operation) (ho : o ≠ .consult)
    (h : mayOperate a o = true) : a = .visa := by
  cases a <;> cases o <;> first | rfl | exact absurd rfl ho | exact absurd h (by decide)

/-- Art. 12(2): the grounds for refusal recorded in the file. -/
inductive Ground where
  /-- Art. 12(2)(a)(i). -/
  | falseDocument
  /-- Art. 12(2)(a)(ii). -/
  | noPurposeJustification
  /-- Art. 12(2)(a)(iii). -/
  | noMeans
  /-- Art. 12(2)(a)(iv). -/
  | ninetyDaysUsed
  /-- Art. 12(2)(a)(v). -/
  | sisAlert
  /-- Art. 12(2)(a)(vi). -/
  | threat
  /-- Art. 12(2)(a)(vii). -/
  | noInsurance
  /-- Art. 12(2)(b). -/
  | unreliableInformation
  /-- Art. 12(2)(c). -/
  | intentionToLeave
  /-- Art. 12(2)(d). -/
  | noBorderVisaJustification
  deriving DecidableEq, Repr

/-- Art. 12(2)(a)(iv): 90 days already used in the current 180-day period, computed with the
    Schengen Borders Code module. -/
def ninetyDaysUsed (h : List SchengenBorders.Stay) (d : Date) : Bool :=
  decide (90 ≤ SchengenBorders.daysInWindow h d)

/-- Art. 12(2)(a): the Visa Code refusal grounds (Art. 32(1) of Regulation 810/2009) that have a
    one-to-one counterpart. -/
def ofVisaCode : VisaCode.RefusalGround → Option Ground
  | .falseDocument => some .falseDocument
  | .noPurposeJustification => some .noPurposeJustification
  | .noTransitJustification => none
  | .noMeans => some .noMeans
  | .ninetyDaysUsed => some .ninetyDaysUsed
  | .sisAlert => some .sisAlert
  | .threat => some .threat
  | .noInsurance => some .noInsurance
  | .reasonableDoubts => none

/-- Art. 6(2-a): the grounds whose recording gives a hit in the screening security check
    (Art. 12(2)(a)(i), (v) and (vi)). -/
def screeningGround : Ground → Bool
  | .falseDocument | .sisAlert | .threat => true
  | _ => false

/-- Art. 6(2-a): a hit, given the grounds of the refusals, annulments and revocations recorded in
    the matching file. -/
def screeningHit (gs : List Ground) : Bool := gs.any screeningGround

/-- Art. 6(2-a): a hit requires one of the three grounds. -/
theorem screeningHit_iff (gs : List Ground) :
    screeningHit gs = true ↔ ∃ g ∈ gs, screeningGround g = true := List.any_eq_true

/-! ## Art. 3: designated authorities and Europol -/

/-- Art. 3(1) and (2): a request by a designated authority. -/
structure LERequest where
  /-- Art. 3(1): a specific case. -/
  specificCase : Bool
  /-- Art. 3(1): a reasoned written or electronic request. -/
  reasonedWritten : Bool
  /-- Art. 3(1): reasonable grounds that consultation will substantially contribute to the
      prevention, detection or investigation of terrorist or other serious criminal offences. -/
  reasonableGrounds : Bool
  /-- Art. 3(2): an exceptional case of urgency. -/
  urgent : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1) and (2): access through the central access point; in urgency the request may be
    oral. -/
def leAccess (r : LERequest) : Bool :=
  r.specificCase && r.reasonableGrounds && (r.reasonedWritten || r.urgent)

/-- Art. 3(2): in urgency, the conditions are verified ex post without undue delay. -/
def expostVerification (r : LERequest) : Bool := r.urgent

/-- Art. 3(1): there is no access outside a specific case. -/
theorem leAccess_specific (r : LERequest) (h : leAccess r = true) : r.specificCase = true := by
  cases hs : r.specificCase <;> simp_all [leAccess]

/-- Art. 3(3): data obtained under Art. 3 may go to a third country or international
    organisation only in urgency and under the conditions of Decision 2008/633/JHA. -/
def leTransferAllowed (urgent conditionsMet : Bool) : Bool := urgent && conditionsMet

/-! ## Art. 8: creating and linking files -/

/-- Art. 8(1): the application file is created once the application is admissible under Art. 19
    of the Visa Code (including the Art. 19(4) derogation). -/
def fileCreated (r : VisaCode.Admissibility) : Bool := VisaCode.examined r

/-- Art. 8(3) and (4): kinds of link. -/
inductive LinkKind where
  /-- Art. 8(3): to a previous application of the same applicant. -/
  | previous
  /-- Art. 8(4): to fellow travellers (group, spouse, children). -/
  | fellowTraveller
  deriving DecidableEq, Repr

/-- Art. 8(3) and (4): the links created for a new file. -/
def links (previousRegistered travellingTogether : Bool) : List LinkKind :=
  (if previousRegistered then [.previous] else []) ++
    (if travellingTogether then [.fellowTraveller] else [])

/-- Art. 8(5): the end of the functionality distinguishing fingerprints not required for legal
    reasons from those that cannot be provided factually: four years after the start of
    operations, unless confirmed by a Commission decision (`none`: no end). -/
def distinctionExpiry (visStart : Date) (confirmed : Bool) : Option Date :=
  if confirmed then none else some (visStart.addMonths 48)

/-! ## Arts. 10 to 14: outcomes -/

/-- Art. 13(2): grounds for annulment or revocation. -/
inductive AnnulGround where
  /-- Art. 13(2)(a). -/
  | listed (g : Ground)
  /-- Art. 13(2)(b). -/
  | holderRequest
  deriving DecidableEq, Repr

/-- Art. 14(2): grounds for extension ((c) deleted by Regulation 810/2009). -/
inductive ExtensionGround where
  /-- Art. 14(2)(a). -/
  | forceMajeure
  /-- Art. 14(2)(b). -/
  | humanitarian
  /-- Art. 14(2)(d). -/
  | seriousPersonal
  deriving DecidableEq, Repr

/-- Arts. 10 to 14: the latest outcome recorded in a file. -/
inductive Outcome where
  /-- Art. 9: lodged, no decision yet. -/
  | pending
  /-- Art. 10(1): visa issued, with its expiry date (Art. 10(1)(g)). -/
  | issued (expiry : Date)
  /-- Art. 14(1): visa extended, with the new expiry date (Art. 14(1)(e)). -/
  | extended (newExpiry : Date) (grounds : List ExtensionGround)
  /-- Art. 10(2): application withdrawn or not pursued, closed. -/
  | closed
  /-- Art. 11: examination discontinued. -/
  | discontinued
  /-- Art. 12: refused on the date of decision, with grounds. -/
  | refused (decision : Date) (grounds : List Ground)
  /-- Art. 13: annulled on the date of decision. -/
  | annulled (decision : Date) (grounds : List AnnulGround)
  /-- Art. 13: revoked on the date of decision. -/
  | revoked (decision : Date) (grounds : List AnnulGround)
  deriving Repr

/-- Art. 11: only a visa authority representing another Member State discontinues the
    examination. -/
def mayDiscontinue (representing : Bool) : Bool := representing

/-- Arts. 12(2), 13(2) and 14(2): an outcome with a ground requirement records at least one;
    the request of the holder (Art. 13(2)(b)) is a ground for revocation only. -/
def groundsRecorded : Outcome → Bool
  | .refused _ gs => !gs.isEmpty
  | .annulled _ gs => !gs.isEmpty && !gs.contains .holderRequest
  | .revoked _ gs => !gs.isEmpty
  | .extended _ gs => !gs.isEmpty
  | _ => true

/-- Arts. 13(3) and 14(3), Art. 17a(2)(b): annulment, revocation or extension data are exported
    to the EES once the EES operates. -/
def exportToEES (o : Outcome) (d : Date) : Bool :=
  decide (SchengenBorders.eesStart.toDays ≤ d.toDays) &&
    match o with
    | .annulled .. | .revoked .. | .extended .. => true
    | _ => false

/-- Art. 17a(1): interoperability with the EES from the start of operations of the EES. -/
def eesInteroperability (d : Date) : Bool :=
  decide (SchengenBorders.eesStart.toDays ≤ d.toDays)

/-- Art. 18b(1): the VIS is connected to the ESP from the ETIAS start of operations (a
    parameter: `none` while not set). -/
def etiasConnected (etiasStart : Option Date) (d : Date) : Bool :=
  match etiasStart with
  | some s => decide (s.toDays ≤ d.toDays)
  | none => false

/-! ## Arts. 15 to 22, 18d and 45f: the access matrix -/

/-- Arts. 15 to 22 and Art. 18d: the purposes of consultation. -/
inductive Purpose where
  /-- Art. 15: examining applications. -/
  | examination
  /-- Art. 18: verification at borders at which the EES is operated. -/
  | borderCheck
  /-- Art. 19: verification within the territory. -/
  | territoryCheck
  /-- Art. 19a: visa-exempt persons before creating an EES file. -/
  | visaExemptCheck
  /-- Art. 20: identification. -/
  | identification
  /-- Art. 21: determining the Member State responsible for an asylum application. -/
  | asylumResponsibility
  /-- Art. 22: examining an asylum application. -/
  | asylumExamination
  /-- Art. 18d: manual processing by ETIAS National Units. -/
  | etiasManual
  deriving DecidableEq, Repr

/-- Arts. 15(2), 18(1), 19(1), 19a(2), 20(1), 21(1) and 22(1): search keys. -/
inductive SearchKey where
  /-- Art. 15(2)(a). -/
  | applicationNumber
  /-- Arts. 15(2)(b), 18(1)(a), 19a(2): identity and nationality data. -/
  | identity
  /-- Arts. 15(2)(c), 18(1)(a), 19a(2): travel document data. -/
  | travelDocument
  /-- Art. 15(2)(d). -/
  | inviter
  /-- Arts. 15(2)(e), 19(1), 20(1), 21(1), 22(1). -/
  | fingerprints
  /-- Arts. 15(2)(f), 18(1)(b), 19(1): visa sticker number. -/
  | stickerNumber
  deriving DecidableEq, Repr

/-- Arts. 15(2), 18(1), 19(1), 19a(2), 20(1), 21(1), 22(1) and 18d(1): the search keys. For
    Arts. 20 to 22 the alphanumeric keys are a fallback (`alphanumericFallback`). -/
def searchKeys : Purpose → List SearchKey
  | .examination => [.applicationNumber, .identity, .travelDocument, .inviter, .fingerprints,
      .stickerNumber]
  | .borderCheck => [.identity, .travelDocument, .stickerNumber]
  | .territoryCheck => [.stickerNumber, .fingerprints]
  | .visaExemptCheck => [.identity, .travelDocument]
  | .identification | .asylumResponsibility | .asylumExamination =>
      [.fingerprints, .identity, .travelDocument]
  | .etiasManual => [.identity, .travelDocument]

/-- Arts. 20(1), 21(1) and 22(1), second subparagraphs: alphanumeric search is allowed where the
    fingerprints cannot be used or the fingerprint search fails. -/
def alphanumericFallback (fingerprintsUsable fingerprintSearchFailed : Bool) : Bool :=
  !fingerprintsUsable || fingerprintSearchFailed

/-- Arts. 15(3), 18(4) and (5), 19(2), 19a(5), 20(2), 21(2), 22(2) and 18d(2): the data
    returned after a hit. -/
def returnedData : Purpose → List DataItem
  | .examination | .etiasManual => fileData
  | .borderCheck | .territoryCheck | .visaExemptCheck =>
      [.status] ++ applicationFormData ++
        [.photograph, .issueData, .annulmentRevocationData, .extensionData]
  | .identification =>
      [.applicationNumber, .status, .lodgingAuthority] ++ applicationFormData ++
        [.photograph, .issueData, .discontinuationData, .refusalData, .annulmentRevocationData,
         .extensionData]
  | .asylumResponsibility =>
      [.applicationNumber, .issueData, .extensionData, .identity, .travelDocument,
       .destinationDuration, .photograph]
  | .asylumExamination =>
      [.applicationNumber, .identity, .travelDocument, .travelDocExpiry, .photograph, .issueData,
       .annulmentRevocationData, .extensionData]

/-- Arts. 15(3), 18(4), 19(2), 19a(5), 20(2), 21(2), 22(2) and 18d(2): the links followed. -/
def linksFollowed : Purpose → List LinkKind
  | .examination | .identification | .asylumExamination => [.previous, .fellowTraveller]
  | .etiasManual => []
  | _ => [.fellowTraveller]

/-- Art. 6(2), Arts. 15 to 22, 18d and 45f(5): authorities that may consult for each purpose. -/
def authorisedFor : Purpose → List Authority
  | .examination => [.visa]
  | .borderCheck => [.border, .ebcgTeam]
  | .visaExemptCheck => [.border]
  | .territoryCheck => [.territory, .ebcgTeam]
  | .identification => [.border, .territory, .visa, .ebcgTeam]
  | .asylumResponsibility | .asylumExamination => [.asylum]
  | .etiasManual => [.etiasNationalUnit]

/-- Arts. 18 to 22: fingerprints are a search or verification key, never returned outside the
    file-wide access of Arts. 15(3) and 18d(2). -/
theorem fingerprints_not_returned (p : Purpose) :
    p ≠ .examination → p ≠ .etiasManual → (returnedData p).contains .fingerprints = false := by
  cases p <;> decide

/-- Art. 20(2)(d): refusal data are returned for identification, and otherwise only within the
    whole file (Arts. 15(3) and 18d(2)); not for Arts. 18, 19, 19a, 21 or 22. -/
theorem refusal_access (p : Purpose) :
    (returnedData p).contains .refusalData = true →
      p = .examination ∨ p = .identification ∨ p = .etiasManual := by
  cases p <;> decide

/-- Art. 15(3): every purpose returns a subset of what the visa authority sees. -/
theorem returned_subset_examination (p : Purpose) :
    (returnedData p).all (fun x => (returnedData .examination).contains x) = true := by
  cases p <;> decide

/-- Arts. 21(2)(e) and 22(2): counterexample: the Dublin access is not a subset of the access
    for examining the asylum application (the duration of the intended stay). -/
theorem asylum21_not_subset_22 :
    (returnedData .asylumResponsibility).contains .destinationDuration = true ∧
      (returnedData .asylumExamination).contains .destinationDuration = false := by decide

/-- Art. 21(2): access only if a visa is recorded whose (possibly extended) expiry date is no
    more than six months before the date of the asylum application. -/
def asylumResponsibilityAccess (visaExpiry asylumDate : Date) : Bool :=
  decide (asylumDate.toDays ≤ (visaExpiry.addMonths 6).toDays)

/-- Art. 21(2): a later expiry date never loses access. -/
theorem asylumAccess_mono {e₁ e₂ : Date} (h₁ : e₁.Valid) (h₂ : e₂.Valid) (h : e₁ ≤ e₂)
    (a : Date) (hx : asylumResponsibilityAccess e₁ a = true) :
    asylumResponsibilityAccess e₂ a = true := by
  unfold asylumResponsibilityAccess at *
  have hm : (e₁.addMonths 6).toDays ≤ (e₂.addMonths 6).toDays := Date.addMonths_mono h₁ h₂ h 6
  have hx' : a.toDays ≤ (e₁.addMonths 6).toDays := of_decide_eq_true hx
  exact decide_eq_true (Nat.le_trans hx' hm)

/-- Art. 22(2): access to examine an asylum application requires an issued visa recorded. -/
def asylumExaminationAccess (visaIssuedRecorded : Bool) : Bool := visaIssuedRecorded

/-- Arts. 21(3) and 22(3): only the authorities designated under Art. 21(6) of Regulation (EC)
    No 343/2003 consult. -/
def asylumConsultant (designatedUnderDublin : Bool) : Bool := designatedUnderDublin

/-- Art. 20(3): a visa holder is checked first under Art. 18 (at the border) or Art. 19 (within
    the territory). -/
def firstRoute (holdsVisa atBorder : Bool) : Purpose :=
  if holdsVisa then (if atBorder then .borderCheck else .territoryCheck) else .identification

/-- Art. 18(2) and (3): how the border authority searches the VIS. -/
inductive Route where
  /-- Art. 18(2): from the EES. -/
  | viaEES
  /-- Art. 18(3): directly in the VIS. -/
  | directVIS
  deriving DecidableEq, Repr

/-- Art. 18(2) and (3): direct search where specific circumstances require it (for instance a
    search by visa sticker number) or the EES is temporarily unavailable or has failed. -/
def borderRoute (specificCircumstances eesUnavailable : Bool) : Route :=
  if specificCircumstances || eesUnavailable then .directVIS else .viaEES

/-- Art. 18(6): fingerprint verification against the VIS is required if the person is recorded
    and the identity cannot be verified against the EES (points (a)(i) to (iv)) or Art. 23(5) of
    Regulation 2017/2226 applies (point (b)); with unusable fingerprints, alphanumeric data
    only. -/
def mustVerifyFingerprints (recorded verifiedAgainstEES art23_5 : Bool) : Bool :=
  recorded && (!verifiedAgainstEES || art23_5)

/-- Arts. 18(8), 19(3) and 19a(6): identification access under Art. 20 where verification
    fails or there are doubts. -/
def identificationFallback (verificationFailed doubts : Bool) : Bool :=
  verificationFailed || doubts

/-- Art. 19a(1) and (2): VIS consulted before creating an EES file for a visa-exempt person not
    recorded in the EES. -/
def visaExemptCheckRequired (visaExempt inEES : Bool) : Bool := visaExempt && !inEES

/-- Art. 15(5): the visa authority may identify under Art. 20 if no data are recorded or the
    identity is in doubt. -/
def examinationIdentification (recorded doubts : Bool) : Bool := !recorded || doubts

/-! ## Art. 17: statistics -/

/-- Art. 17(1) to (14): the fields available for reporting and statistics, without
    identification of individual applicants. -/
inductive StatField where
  | status | authority | nationality | firstEntry | dateAndPlace | visaType | documentType
  | grounds | refusingAuthority | multipleAuthorities | mainPurpose | fingerprintsImpossible
  | fingerprintsNotRequired | refusedWithoutFingerprints
  deriving DecidableEq, Repr

/-- Art. 17: all 14 fields. -/
def statFields : List StatField :=
  [.status, .authority, .nationality, .firstEntry, .dateAndPlace, .visaType, .documentType,
   .grounds, .refusingAuthority, .multipleAuthorities, .mainPurpose, .fingerprintsImpossible,
   .fingerprintsNotRequired, .refusedWithoutFingerprints]

/-! ## Art. 23: retention; Arts. 24 and 25: amendment and deletion; Art. 34: records -/

/-- An application file (Arts. 8 and 23). -/
structure ApplicationFile where
  /-- Art. 8(1) and 23(1)(c): date of creation of the file. -/
  created : Date
  /-- Arts. 10 to 14: latest outcome. -/
  outcome : Outcome
  deriving Repr

/-- Art. 23(1): the maximum storage period in years. -/
def retentionYears : Nat := 5

/-- Art. 23(1)(a) to (d): the day on which the storage period starts (`none` while pending). -/
def retentionStart (f : ApplicationFile) : Option Date :=
  match f.outcome with
  | .pending => none
  | .issued e => some e
  | .extended e _ => some e
  | .closed | .discontinued => some f.created
  | .refused d _ | .annulled d _ | .revoked d _ => some d

/-- Art. 23(1): day number of the last day of storage, five years after the starting day. -/
def retentionLastDay (start : Date) : Nat := (Period.years retentionYears).lastDay start

/-- Art. 23(1): the storage period never ends before it starts. -/
theorem start_le_retentionLastDay (s : Date) (hs : s.Valid) : s.toDays ≤ retentionLastDay s :=
  Date.toDays_le_addMonths hs (12 * 5)

/-- Art. 23(1): a later starting event never shortens storage. -/
theorem retentionLastDay_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    retentionLastDay a ≤ retentionLastDay b :=
  Reg1182_71.lastDay_mono ha hb h (.years 5)

/-- Arts. 23 and 25(1): whether the file is still stored on `today`. Acquisition of the
    nationality of a Member State deletes it in advance. -/
def stored (f : ApplicationFile) (nationalityAcquired : Bool) (today : Date) : Bool :=
  !nationalityAcquired &&
    match retentionStart f with
    | none => true
    | some s => decide (today.toDays ≤ retentionLastDay s)

/-- Art. 23(2): after the five years, the file is deleted automatically. -/
theorem deleted_after (f : ApplicationFile) (s : Date) (hs : retentionStart f = some s)
    (n : Bool) (today : Date) (h : retentionLastDay s < today.toDays) :
    stored f n today = false := by
  unfold stored
  rw [hs]
  have : decide (today.toDays ≤ retentionLastDay s) = false := decide_eq_false (by omega)
  simp [this]

/-- Art. 25(1): advance deletion on acquisition of nationality. -/
theorem nationality_deletes (f : ApplicationFile) (today : Date) : stored f true today = false :=
  rfl

/-- Art. 25(3): the refusal data of Art. 12 are deleted once the annulment of the refusal by a
    court or appeal body is final. -/
def refusalDataDeleted (o : Outcome) (annulmentFinal : Bool) : Bool :=
  match o with
  | .refused .. => annulmentFinal
  | _ => false

/-- Art. 24(1): only the Member State responsible (Art. 4(8)) may amend or delete its data. -/
def mayAmend (memberState responsible : String) : Bool := memberState == responsible

/-- Art. 24(2) and (3): another Member State with evidence of inaccuracy informs the Member State
    responsible, which checks and corrects or deletes. -/
def mustInformResponsible (memberState responsible : String) (evidence : Bool) : Bool :=
  evidence && memberState != responsible

/-- Art. 34(2): day number of the last day on which the records of processing may be kept: one
    year after the Art. 23(1) period has expired. -/
def recordLastDay (start : Date) : Nat :=
  (Period.years 1).lastDay (Date.ofDays (retentionLastDay start))

/-- Art. 34(2): records outlive the file they concern. -/
theorem retention_le_record (s : Date) : retentionLastDay s ≤ recordLastDay s := by
  have h := Date.toDays_le_addMonths (Date.ofDays_valid (retentionLastDay s)) (12 * 1)
  rw [(Date.ofDays_spec (retentionLastDay s)).2] at h
  exact h

/-- Art. 34(2): records may be kept until `recordLastDay`, or longer if a monitoring procedure
    already begun requires them. -/
def recordKept (start today : Date) (monitoringBegun : Bool) : Bool :=
  monitoringBegun || decide (today.toDays ≤ recordLastDay start)

/-- Art. 34(1)(a) to (e): the fields of each record. -/
structure ProcessingRecord where
  /-- Art. 34(1)(a). -/
  purpose : Purpose
  /-- Art. 34(1)(b). -/
  date : Date
  /-- Art. 34(1)(c). -/
  dataTransmitted : List DataItem
  /-- Art. 34(1)(d). -/
  searchKeysUsed : List SearchKey
  /-- Art. 34(1)(e). -/
  authority : String
  deriving Repr

/-- Art. 34(1)(d) with Art. 6(2): a record is consistent if the keys used are keys allowed for
    its purpose. -/
def ProcessingRecord.consistent (r : ProcessingRecord) : Bool :=
  r.searchKeysUsed.all (fun k => (searchKeys r.purpose).contains k)

/-! ## Art. 31: transfers to third countries -/

/-- Art. 31(2) and Annex: recipients. -/
inductive Recipient where
  | thirdCountry
  /-- Annex, point 1. -/
  | unOrganisation
  /-- Annex, point 2. -/
  | iom
  /-- Annex, point 3. -/
  | icrc
  | otherOrganisation
  deriving DecidableEq, Repr

/-- Art. 31(2): the data that may be transferred: Art. 9(4)(a), (b), (c), (k) and (m). -/
def transferableItems : List DataItem :=
  [.identity, .travelDocument, .travelDocExpiry, .homeAddress, .guardian]

/-- Art. 31(2): a proposed transfer. -/
structure Transfer where
  items : List DataItem
  recipient : Recipient
  /-- Art. 31(2): necessary in an individual case to prove identity, including for return. -/
  identityProof : Bool
  /-- Art. 31(2)(a): adequacy decision, readmission agreement, or Art. 26(1)(d) of Directive
      95/46/EC. -/
  adequacyOrReadmission : Bool
  /-- Art. 31(2)(b). -/
  purposeLimitation : Bool
  /-- Art. 31(2)(c). -/
  lawfulTransfer : Bool
  /-- Art. 31(2)(d). -/
  consentOfEnteringState : Bool
  deriving Repr

/-- Art. 31(1) and (2): whether a transfer is allowed. -/
def transferAllowed (t : Transfer) : Bool :=
  t.recipient != .otherOrganisation &&
    t.items.all (fun i => transferableItems.contains i) &&
    t.identityProof && t.adequacyOrReadmission && t.purposeLimitation && t.lawfulTransfer &&
    t.consentOfEnteringState

/-- Art. 31(2): fingerprints are never transferred. -/
theorem no_fingerprint_transfer (t : Transfer) (h : DataItem.fingerprints ∈ t.items) :
    transferAllowed t = false := by
  cases hc : t.items.all (fun i => transferableItems.contains i) with
  | false => simp only [transferAllowed, hc, Bool.and_false, Bool.false_and]
  | true =>
    rw [List.all_eq_true] at hc
    exact absurd (hc _ h) (by decide)

/-! ## Arts. 32, 33, 36: security, liability, penalties -/

/-- Art. 32(2)(a) to (k): the security measures. -/
inductive SecurityMeasure where
  | physical | entranceControl | mediaControl | storageControl | entryControl | accessControl
  | personnelProfiles | communicationControl | recordingControl | transportControl | selfAudit
  deriving DecidableEq, Repr

/-- Art. 32(2): all eleven measures. -/
def securityMeasures : List SecurityMeasure :=
  [.physical, .entranceControl, .mediaControl, .storageControl, .entryControl, .accessControl,
   .personnelProfiles, .communicationControl, .recordingControl, .transportControl, .selfAudit]

/-- Art. 32(2): a security plan covers all the measures. -/
def securityPlanComplete (adopted : List SecurityMeasure) : Bool :=
  securityMeasures.all adopted.contains

/-- Art. 33(1): the Member State responsible compensates unless it proves it is not responsible
    for the event giving rise to the damage. -/
def liable (damageFromUnlawfulProcessing provesNotResponsible : Bool) : Bool :=
  damageFromUnlawfulProcessing && !provesNotResponsible

/-- Art. 33(2): liability for damage to the VIS, unless the Management Authority or another
    Member State failed to take reasonable measures. -/
def liableForVisDamage (failure othersFailedReasonableMeasures : Bool) : Bool :=
  failure && !othersFailedReasonableMeasures

/-- Art. 36: penalties for misuse must be effective, proportionate and dissuasive. -/
def penaltiesCompliant (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

/-! ## Arts. 36a to 43: data protection -/

/-- Art. 36a: processors. -/
inductive Processor where
  /-- Art. 36a(1). -/
  | ebcga
  /-- Art. 36a(1). -/
  | euLisa
  /-- Art. 36a(2): visa, border, asylum and immigration authorities. -/
  | nationalAuthority
  /-- Art. 36a(3): designated authorities under Chapter IIIb. -/
  | designatedAuthority
  /-- Art. 36a(4). -/
  | europol
  deriving DecidableEq, Repr

/-- Art. 36a: data protection instruments. -/
inductive DPLaw where
  /-- Regulation (EU) 2018/1725. -/
  | euidpr
  /-- Regulation (EU) 2016/679. -/
  | gdpr
  /-- Directive (EU) 2016/680. -/
  | led
  /-- Regulation (EU) 2016/794. -/
  | europolReg
  deriving DecidableEq, Repr

/-- Art. 36a(1) to (4): the applicable instrument. -/
def applicableLaw : Processor → DPLaw
  | .ebcga | .euLisa => .euidpr
  | .nationalAuthority => .gdpr
  | .designatedAuthority => .led
  | .europol => .europolReg

/-- Art. 37(1)(a) to (f): information to be given to applicants and to the persons of
    Art. 9(4)(f). -/
inductive InfoItem where
  | controller | purposes | recipients | lawEnforcementAccess | retentionPeriod | mandatory
  | transfers | rights
  deriving DecidableEq, Repr

/-- Art. 37(1): all eight items ((a), (b), (c), (ca), (d), (e), (ea), (f)). -/
def infoItems : List InfoItem :=
  [.controller, .purposes, .recipients, .lawEnforcementAccess, .retentionPeriod, .mandatory,
   .transfers, .rights]

/-- Art. 38(1): day number of the last day to reply to an access request: one month of
    receipt, with no extension (unlike Art. 12(3) of Regulation 2016/679). -/
def accessDeadline (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.months 1)

/-- Art. 38(2), second subparagraph: last day for the Member State responsible to rectify or
    erase. -/
def rectificationDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-- Art. 38(1) uses the one-month period of the GDPR module, without its extension. -/
theorem accessDeadline_eq_gdpr (hol : List Date) (r : GDPR.Rights.Request) :
    accessDeadline hol r.receipt = GDPR.Rights.oneMonthDeadline hol r := rfl

/-- Art. 38(2), third subparagraph: a Member State other than the one responsible contacts it
    within seven days. -/
def forwardDeadline (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.days 7)

/-- Art. 38(6): the written record is made available to the supervisory authorities not later
    than seven days after the decision. -/
def recordToSupervisorDeadline (hol : List Date) (decision : Date) : Nat :=
  periodEnd hol decision (.days 7)

/-- Art. 38(2) and (3): the response of the Member State responsible. -/
inductive Response where
  /-- Art. 38(2): rectify or erase, and confirm in writing. -/
  | rectifyOrErase
  /-- Art. 38(3) and (4): administrative decision with reasons and remedies. -/
  | refusalDecision
  deriving DecidableEq, Repr

/-- Art. 38(2) and (3): the response follows the finding. -/
def response (inaccurateOrUnlawful : Bool) : Response :=
  if inaccurateOrUnlawful then .rectifyOrErase else .refusalDecision

/-- Art. 38(7)(a) to (e): grounds to restrict information on reasoned opinions. -/
inductive RestrictionGround where
  | inquiries | criminalOffences | publicSecurity | nationalSecurity | othersRights
  deriving DecidableEq, Repr

/-- Art. 38(7): a restriction needs a ground and must be necessary and proportionate. -/
def restrictionAllowed (gs : List RestrictionGround) (necessaryProportionate : Bool) : Bool :=
  !gs.isEmpty && necessaryProportionate

/-- Art. 40(1): an action or complaint lies where the right was refused, or the request was not
    answered within the Art. 38 deadline (`deadline`, a day number). -/
def actionAvailable (refused : Bool) (deadline : Nat) (answered : Option Date) (today : Date) :
    Bool :=
  refused ||
    match answered with
    | some d => decide (deadline < d.toDays)
    | none => decide (deadline < today.toDays)

/-- Art. 41(3) and Art. 42(2): an audit at least every four years. -/
def auditIntervalOk (previous next : Date) : Bool :=
  decide (next.toDays ≤ (previous.addMonths 48).toDays)

/-- Art. 43(3): at least two meetings a year. -/
def meetingsOk (meetingsInYear : Nat) : Bool := decide (2 ≤ meetingsInYear)

/-- Art. 43(4): the joint report is due every two years after the previous one. -/
def jointReportDue (previous : Date) : Date := previous.addMonths 24

/-! ## Art. 45f: European Border and Coast Guard teams -/

/-- Art. 45f(1) and (2): a request by a team. -/
structure TeamRequest where
  /-- Art. 45f(1): refers to the operational plan. -/
  refersToPlan : Bool
  /-- Art. 45f(2)(a). -/
  hostAuthorises : Bool
  /-- Art. 45f(2)(b). -/
  necessary : Bool
  deriving DecidableEq, Repr

/-- Art. 45f(1) and (2): the central access point processes the request. -/
def teamAccess (r : TeamRequest) : Bool := r.refersToPlan && r.hostAuthorises && r.necessary

/-- Art. 45f(5): team tasks. -/
inductive TeamTask where
  | borderChecks
  | stayConditions
  | identification
  deriving DecidableEq, Repr

/-- Art. 45f(5)(a) to (c): the access route for each task (Arts. 18, 19, 20). -/
def teamPurpose : TeamTask → Purpose
  | .borderChecks => .borderCheck
  | .stayConditions => .territoryCheck
  | .identification => .identification

/-- Art. 45f(5): teams are among the authorities authorised for their route. -/
theorem team_authorised (t : TeamTask) : (authorisedFor (teamPurpose t)).contains .ebcgTeam :=
  by cases t <;> decide

/-- Art. 45f(4): in case of doubt or failed verification, refer to a host border guard. -/
def teamMustRefer (doubt verificationFailed : Bool) : Bool := doubt || verificationFailed

/-! ## Arts. 48a and 50: delegation and reporting -/

/-- Art. 48a(2): start of the delegation period. -/
def delegationStart : Date := ⟨2021, 8, 2⟩

/-- Art. 48a(2): end of the (k+1)-th five-year period (tacit extensions). -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 48a(2): the report is due nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 48a(2): the Parliament or the Council may oppose extension three months before the
    end. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 48a(2): first period ends on 2 August 2026, report due 2 November 2025, opposition by
    2 May 2026. -/
theorem first_period :
    delegationPeriodEnd 0 = ⟨2026, 8, 2⟩ ∧ delegationReportDue 0 = ⟨2025, 11, 2⟩ ∧
      oppositionDeadline 0 = ⟨2026, 5, 2⟩ := by decide

/-- Art. 48a(2) and (3): the power is in force on `d` unless the extension of the k-th period
    was opposed (`opposedAfter = some k`) or a revocation published on a date before `d` took
    effect (the day after publication). -/
def powerInForce (opposedAfter : Option Nat) (revocation : Option Date) (d : Date) : Bool :=
  decide (delegationStart.toDays ≤ d.toDays) &&
    (match opposedAfter with
     | some k => decide (d.toDays < (delegationPeriodEnd k).toDays)
     | none => true) &&
    (match revocation with
     | some p => decide (d.toDays ≤ p.toDays)
     | none => true)

/-- Art. 48a(6): end of the objection period, two months after notification, extended by two
    months on request. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 48a(6): a delegated act enters into force if no objection was expressed. -/
def delegatedActEntersIntoForce (objection : Bool) : Bool := !objection

/-- Art. 50(3): the (n+1)-th technical report, every two years from the start of operations. -/
def technicalReportDue (visStart : Date) (n : Nat) : Date := visStart.addMonths (24 * (n + 1))

/-- Art. 50(4): the (n+1)-th overall evaluation, after three years and then every four. -/
def evaluationDue (visStart : Date) (n : Nat) : Date := visStart.addMonths (36 + 48 * n)

/-! ### Art. 49 of 32008R0767: committee procedure -/

/-- Art. 49(1) of 32008R0767: the Commission is assisted by the committee established by Article 68(1) of Regulation (EU) 2017/2226, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art49Committee : String := "the committee established by Article 68(1) of Regulation (EU) 2017/2226"

/-- Art. 49(2) of 32008R0767: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art49ExaminationProcedure : Bool := true

/-- Art. 49(2) of 32008R0767: no provision that a missing opinion bars adoption. -/
def art49NoOpinionBars : Bool := false

end EuLaw.Migration.VIS

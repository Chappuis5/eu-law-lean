import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.GDPR.Breach
import EuLawLean.GDPR.Rights
import EuLawLean.Migration.SchengenBorders

/-!
# Regulation (EU) 2019/817: interoperability of EU information systems (borders and visa)

Regulation (EU) 2019/817 of the European Parliament and of the Council of 20 May 2019 on
establishing a framework for interoperability between EU information systems in the field of
borders and visa, OJ L 135, 22.5.2019, p. 27, ELI <http://data.europa.eu/eli/reg/2019/817/oj>,
CELEX 32019R0817. Its twin, Regulation (EU) 2019/818 (police and judicial cooperation, asylum
and migration), is not modelled.

## Version used

Consolidated version 02019R0817-20260612 (CELLAR), which includes M1, Regulation (EU) 2021/1152
(Art. 72(1b), start of the ESP for ETIAS automated verifications), M2, Regulation (EU) 2024/982
(Art. 6(2)(d), the Prüm II router), M3, Regulation (EU) 2024/1356 (screening: Art. 20a and the
references to it in Arts. 7, 17, 18 and 24), M4, Regulation (EU) 2025/12 (advance passenger
information: Art. 39(1) and (2) on the CRRS, not modelled), and corrigenda C1 (OJ L 10, 15.1.2020) and C2 (27.11.2025, Art. 18(1)(c)).
CELLAR also records Regulation (EU) 2021/1134 as an amending act, but the consolidated header
lists only M1 to M4 and its number does not appear in the consolidated text; its text was not
read in this run, so any change it makes to this Regulation is not modelled. CELLAR records no
amending act dated after the consolidated version.
Pending proposals were not checked against their text; none is modelled.

The start-of-operations dates of the ESP, the shared BMS, the CIR and the MID are set by
Commission implementing acts (Art. 72) that were not read in this run: they are parameters
(`StartDates`, `none` = not determined), and no date is asserted. There is no ETIAS module in the
repository; ETIAS appears here only as one of the connected systems. The start of operations of
the EES (12 October 2025) is reused from `EuLaw.Migration.SchengenBorders.eesStart`.

## Checked figures and rules

* Art. 1: the six EU information systems (EES, VIS, ETIAS, Eurodac, SIS, ECRIS-TCN) and the four
  components (ESP, shared BMS, CIR, MID).
* Art. 3: this Regulation applies to the EES, VIS, ETIAS and SIS (Eurodac and ECRIS-TCN are
  covered by Regulation 2019/818; Art. 79 makes it apply to Eurodac from the recast).
* Art. 4: point (15) (the six systems) and point (22) (serious criminal offence: an offence of
  Art. 2(2) of Framework Decision 2002/584/JHA punishable by a maximum of at least three years).
* Art. 7 and Art. 9: ESP replies contain only data of systems to which the user has access
  (Art. 9(4), third subparagraph); Art. 7(2) obligation to use the ESP, suspended in case of
  failure (Art. 11(3)) and optional for two years from the start of the ESP (Art. 67(1)),
  extendable once by no more than one year (Art. 67(2)).
* Art. 10, Art. 16, Art. 24 and Art. 36: logs erased one year after creation unless monitoring
  procedures already begun still need them (Arts. 10(3), 16(3), 24(7), 36(3)); Art. 24(4): the
  logs of Art. 22 access verified at intervals not exceeding six months.
* Art. 13: shared BMS templates come from EES, VIS and SIS data (not ETIAS, which holds no
  biometric data). Art. 15: templates stored only while the biometric data are in the CIR or SIS.
* Art. 17 and Art. 18: the CIR holds an individual file for persons in the EES, VIS, ETIAS,
  Eurodac and ECRIS-TCN (Art. 17(1)); under this Regulation its data come from the EES, VIS and
  ETIAS (Art. 18(1)(a) to (c)).
* Art. 19: automated update (Art. 19(1)); a white or red link between CIR systems merges the
  individual files (Art. 19(2), Art. 32(3), Art. 33(3)).
* Art. 20: identification queries by a police authority: one of the circumstances (a) to (e);
  not against minors under 12 unless in the best interests of the child; national legislative
  measures (Art. 20(5)); live biometric data, procedure initiated in the presence of the person
  (Art. 20(2)); identity data only where the biometric data cannot be used or the query fails
  (Art. 20(3)); disaster identification under national measures (Art. 20(4) and (6)).
* Art. 20a: screening authorities, identification or verification under Art. 14 of Regulation
  2024/1356, in the presence of the person.
* Art. 21: access for the authority verifying a yellow link and, for red links, for the
  authorities of Art. 26(2).
* Art. 22: designated authorities and Europol, specific case, reasonable grounds, terrorist or
  serious criminal offence; hit/no-hit reply limited to the EES, VIS and ETIAS (Art. 22(2));
  after a match, a request for full access or a recorded justification. Art. 68: Art. 22 applies
  from the start of the CIR.
* Art. 23: CIR data deleted with the underlying data; the individual file kept only while data
  remain in at least one system; a link does not affect retention.
* Art. 26: access to MID data: verifying authorities (Art. 26(1)); red links for any authority
  with access to one system in the CIR or SIS (Art. 26(2)); white links with access to both
  systems (Art. 26(3)); green links with access to both and a match on both (Art. 26(4)).
* Art. 27: detection launched on EES, VIS, ETIAS and SIS records (Art. 27(1)(a) to (d)); shared
  BMS when the record has biometric data (Art. 27(2)); identity and travel document searches
  (Art. 27(3) and (4)); only across different systems (Art. 27(5)).
* Art. 28: no match, no link (Art. 28(1)); white or yellow link (Art. 28(3) and (4)).
* Art. 29: authority responsible for manual verification by trigger (Art. 29(1)(a) to (d)); the
  SIRENE Bureau of the alerting State for links to alerts on arrest, missing persons, judicial
  procedure and discreet, inquiry or specific checks (Art. 29(2)); update of the link after
  verification (Art. 29(3)); EES verification in the presence of the person and, at the border,
  within 12 hours of the creation of the yellow link "where possible" (Art. 29(4)).
* Art. 30: yellow link cases (a) to (d), before manual verification.
* Art. 31: green link cases (a) to (c), after a finding of two different persons; Art. 31(3)
  rectification or erasure on evidence.
* Art. 32: red link cases (a) to (d); no legal consequence solely from a red link (Art. 32(2));
  information of the person (Art. 32(4)); evidence: inform the SIRENE Bureau for Art. 29(2)
  alerts, otherwise rectify or erase immediately (Art. 32(7)).
* Art. 33: white link cases (a) to (c) (automated) and (d) (after verification); information of
  the person only for a white link created after manual verification (Art. 33(4)).
* Art. 34: the identity confirmation file (link, systems, single identification number,
  responsible authority, date of creation or update).
* Art. 35: identity confirmation files kept only while the linked data are in two or more systems.
* Art. 48: reply within 45 days of receipt, extendable by 15 days with notice within the 45 days
  (Art. 48(2)); contact of the responsible Member State within seven days and check within 30
  days, extendable by 15 (Art. 48(3)); same periods for the ETIAS Central Unit (Art. 48(4));
  who rectifies (Art. 48(5)). The rights are those of Arts. 15 to 18 GDPR (Art. 48(1)), reused
  as `EuLaw.GDPR.Rights.Right`.
* Art. 69: transitional detection by the ETIAS Central Unit for one year from eu-LISA's
  notification, extendable by six months up to three times, assessment no later than three
  months before expiry (Art. 69(8)); notification only once all yellow links are verified
  (Art. 69(6)).
* Art. 72: start dates set "within 30 days from adoption" of each implementing act; the
  conditions for the MID (Art. 72(4)(a) to (e)) as inputs.
* Art. 73(2): delegation for five years from 11 June 2019, report nine months before the end.
* Art. 79: entry into force on the twentieth day after publication (11 June 2019); component
  provisions apply from the dates of Art. 72; Arts. 6, 12, 17, 25, 38, 42, 54, 56, 57, 70, 71,
  73, 74, 75, 77 and 78(1) from 11 June 2019.

## Assumptions

* Link inputs: biometric data the same, different, or absent from at least one system;
  identity data the same, similar or different; travel document data the same or not (different
  or none). Whether data are "similar" is an input (Art. 28(5) delegated act not read).
* Overlap: same biometric data with similar identity data satisfies both Art. 30(1)(a) (yellow)
  and Art. 33(1)(a) (white); `art30_art33_overlap` proves that this is the only overlap. The
  model follows Art. 28(3) ("same or similar" gives a white link).
* Residual cases: a match covered by neither Art. 30 nor Art. 33 (no biometric data in one
  system, same or similar identity data, travel document not the same; or different biometric
  data, similar identity data, travel document not the same) follows Art. 28(3): white.
* A match exists when the biometric data are the same, the identity data are the same or
  similar, or the travel document data are the same (Art. 27(2) to (4)).
* Findings of the verifying authority: same person, justified or unjustified; two different
  persons; two different persons in an unjustified manner (including Art. 32(1)(b), one of whom
  uses the same travel document in an unjustified manner).
* Where a finding fits none of Arts. 31, 32 and 33(1)(d) (for example the same biometric data
  but two different persons), the text gives no colour: `verifiedColour` returns `none` and no
  colour is invented. Verification is only of yellow links (Art. 28(4), Art. 30(2)).
* Art. 48(2) to (4): "extended by 15 further days" counts 60 (or 45) days from the same event.
  Periods follow Regulation 1182/71 (`Reg1182_71.periodEnd`).
* Logs are kept up to and including the last day of the year after creation
  (`Reg1182_71.Period.lastDay`, no extension to a working day).
* Art. 69(8): "three months before the expiry" is the same day three months earlier, computed
  from the notification; the period of Art. 69(1) runs from eu-LISA's notification of the test.
* Art. 72: "within 30 days from adoption" means a start date from the day of adoption to the
  thirtieth day after it.
-/

namespace EuLaw.Migration.Interoperability

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Systems and components (Arts. 1, 3, 4, 13, 17, 18) -/

/-- Art. 1(1) and Art. 4(15): the EU information systems. -/
inductive InfoSystem where
  | ees | vis | etias | eurodac | sis | ecrisTCN
  deriving DecidableEq, Repr

/-- Art. 4(15): the list of EU information systems. -/
def euInformationSystems : List InfoSystem := [.ees, .vis, .etias, .eurodac, .sis, .ecrisTCN]

/-- Art. 4(15): every system is in the list. -/
theorem mem_euInformationSystems (s : InfoSystem) : s ∈ euInformationSystems := by
  cases s <;> decide

/-- Art. 3(1): this Regulation applies to the EES, VIS, ETIAS and SIS. -/
def inScope : InfoSystem → Bool
  | .ees | .vis | .etias | .sis => true
  | .eurodac | .ecrisTCN => false

/-- Art. 17(1): systems whose registered persons have an individual file in the CIR (together
    with Regulation 2019/818). -/
def inCIR : InfoSystem → Bool
  | .sis => false
  | _ => true

/-- Art. 18(1)(a) to (c): systems whose data the CIR stores under this Regulation. -/
def cirSource : InfoSystem → Bool
  | .ees | .vis | .etias => true
  | _ => false

/-- Art. 13(1)(a) to (d): systems whose biometric data feed the shared BMS (ETIAS holds none). -/
def sbmsSource : InfoSystem → Bool
  | .ees | .vis | .sis => true
  | _ => false

/-- Art. 1(2): the interoperability components. -/
inductive Component where
  | esp | sbms | cir | mid
  deriving DecidableEq, Repr

/-! ## Dates (Arts. 67, 69, 72, 73, 79) -/

/-- Art. 79: publication in OJ L 135 of 22 May 2019. -/
def published : Date := ⟨2019, 5, 22⟩

/-- Art. 79, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 79: entry into force on 11 June 2019. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 6, 11⟩ := by decide

/-- Art. 79, eighth paragraph: the articles applying from 11 June 2019. -/
def earlyArticles : List String :=
  ["6", "12", "17", "25", "38", "42", "54", "56", "57", "70", "71", "73", "74", "75", "77", "78(1)"]

/-- Art. 72(1) to (4): start-of-operations dates set by implementing acts (`none`: not yet
    determined, or not checked in this run). -/
structure StartDates where
  esp : Option Date := none
  sbms : Option Date := none
  cir : Option Date := none
  mid : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 72(1) to (4): the start date of a component. -/
def StartDates.of (s : StartDates) : Component → Option Date
  | .esp => s.esp
  | .sbms => s.sbms
  | .cir => s.cir
  | .mid => s.mid

/-- Art. 79, second to fifth paragraphs, and Art. 72(8): the provisions on a component apply,
    and the component is used, from its start date. -/
def applies (s : StartDates) (c : Component) (d : Date) : Bool :=
  match s.of c with
  | some x => decide (x ≤ d)
  | none => false

/-- Art. 72(1) to (6), last subparagraph: the start date is set within 30 days from adoption of
    the implementing act. -/
def startDateWithinLimit (adoption start : Date) : Bool :=
  decide (adoption ≤ start) && decide (start.toDays ≤ adoption.toDays + 30)

/-- Art. 72(4)(a) to (e): conditions for the Commission to set the start of the MID. -/
structure MidStartConditions where
  /-- (a) Arts. 28(5) and (7), 32(5), 33(6), 43(5) and 49(6) measures adopted. -/
  measuresAdopted : Bool
  /-- (b) comprehensive test of the MID completed. -/
  midTestDone : Bool
  /-- (c) arrangements for the Art. 34 data validated and notified. -/
  arrangementsValidated : Bool
  /-- (d) ETIAS Central Unit notification under Art. 71(3) (end of the Art. 69 period). -/
  etiasNotified : Bool
  /-- (e) tests of Art. 72(1)(b), (2)(b), (3)(b) and (5)(b) completed. -/
  otherTestsDone : Bool
  deriving DecidableEq, Repr

/-- Art. 72(4): all conditions met. -/
def MidStartConditions.met (c : MidStartConditions) : Bool :=
  c.measuresAdopted && c.midTestDone && c.arrangementsValidated && c.etiasNotified &&
    c.otherTestsDone

/-- Art. 72(4)(d): the MID cannot start before the transitional detection of Art. 69 ended. -/
theorem mid_start_needs_transition_end (c : MidStartConditions) (h : c.met = true) :
    c.etiasNotified = true := by
  simp only [MidStartConditions.met, Bool.and_eq_true] at h
  exact h.1.2

/-- Art. 67(1) and (2): last day of the period during which use of the ESP is optional: two
    years from its start, plus one extension of no more than one year (`extMonths`, capped
    at 12). -/
def espTransitionLastDay (start : Date) (extMonths : Nat) : Nat :=
  (Period.months (24 + min extMonths 12)).lastDay start

/-- Art. 67(2): a valid extension is of no more than one year. -/
def espExtensionValid (extMonths : Nat) : Bool := extMonths ≤ 12

/-- Art. 7(2) and (4), Art. 11(3), Art. 67(1): whether a Member State authority must use the
    ESP on day `d`: not during the optional period and not while a technical failure lasts. -/
def espObligatory (s : StartDates) (extMonths : Nat) (failure : Bool) (d : Date) : Bool :=
  match s.esp with
  | none => false
  | some start => !failure && decide (espTransitionLastDay start extMonths < d.toDays)

/-- Art. 69(1) and (8): last day of the transitional detection by the ETIAS Central Unit: one
    year from eu-LISA's notification, plus `ext` extensions of six months, at most three. -/
def midTransitionLastDay (notified : Date) (ext : Nat) : Nat :=
  (Period.months (12 + 6 * min ext 3)).lastDay notified

/-- Art. 69(8): an extension of six months, renewable twice: at most three extensions. -/
def midExtensionsValid (ext : Nat) : Bool := ext ≤ 3

/-- Art. 69(8), last sentence: the assessment for an extension after `granted` extensions is
    carried out no later than three months before the expiry of the current period. -/
def assessmentDeadline (notified : Date) (granted : Nat) : Nat :=
  (notified.addMonths (9 + 6 * granted)).toDays

/-- Art. 73(2): end of the first five-year period of delegation, from 11 June 2019. -/
def delegationEnd : Date := Date.addMonths ⟨2019, 6, 11⟩ 60

/-- Art. 73(2): the report is due no later than nine months before the end of the period. -/
def delegationReportDue : Date := Date.addMonths ⟨2019, 6, 11⟩ 51

/-- Art. 73(2): the dates. -/
theorem delegation_dates : delegationEnd = ⟨2024, 6, 11⟩ ∧ delegationReportDue = ⟨2023, 9, 11⟩ := by
  decide

/-! ## Logs (Arts. 10, 16, 24, 36) -/

/-- Arts. 10(3), 16(3), 24(7) and 36(3): last day on which a log may be kept, one year after its
    creation. -/
def logLastDay (created : Date) : Nat := (Period.years 1).lastDay created

/-- Arts. 10(3), 16(3), 24(7) and 36(3): a log may still be kept on `today` if the year has not
    passed or a monitoring procedure already begun still needs it. -/
def logMayBeKept (created today : Date) (monitoringNeedsIt : Bool) : Bool :=
  monitoringNeedsIt || decide (today.toDays ≤ logLastDay created)

/-- Art. 24(4): the logs of Art. 22 access are verified at intervals not exceeding six months. -/
def verificationIntervalOk (previous next : Date) : Bool :=
  decide (next.toDays ≤ (previous.addMonths 6).toDays)

/-! ## European search portal (Arts. 7, 9, 11) -/

/-- An authority's access rights: the systems it may consult (Art. 7(1), Art. 9(4)). -/
abbrev AccessRights := InfoSystem → Bool

/-- Art. 9(4), third subparagraph, and Art. 9(6): the ESP reply lists only systems that hold
    data on the person and to which the user has access. -/
def espReply (access : AccessRights) (holds : InfoSystem → Bool) : List InfoSystem :=
  euInformationSystems.filter (fun s => access s && holds s)

/-- Art. 9(4): no information on a system to which the user has no access. -/
theorem espReply_accessible (access : AccessRights) (holds : InfoSystem → Bool) (s : InfoSystem)
    (h : s ∈ espReply access holds) : access s = true := by
  simp only [espReply, List.mem_filter, Bool.and_eq_true] at h
  exact h.2.1

/-! ## Retention (Arts. 15, 19, 23, 35) -/

/-- Arts. 15, 23 and 35: which systems still store data on the person (or the linked data). -/
abbrev Storage := InfoSystem → Bool

/-- Art. 23(2), with Art. 18(1): the individual file stays in the CIR only while data remain in
    at least one of the EES, VIS and ETIAS. Links are not an input (Art. 23(2), second
    sentence: a link does not affect retention). -/
def cirFileRetained (st : Storage) : Bool := st .ees || st .vis || st .etias

/-- Art. 15: a template from system `s` stays in the shared BMS only while the biometric data
    remain in the CIR or SIS, that is, in `s` itself (Arts. 19(1) and 23(1)). -/
def sbmsTemplateRetained (st : Storage) (s : InfoSystem) : Bool := sbmsSource s && st s

/-- Art. 35: an identity confirmation file stays in the MID only while the linked data remain in
    two or more systems (`linked`: the systems holding the linked data). -/
def midRetained (st : Storage) (linked : List InfoSystem) : Bool :=
  (euInformationSystems.filter (fun s => linked.contains s && st s)).length ≥ 2

/-- Art. 23(1) and (2), Art. 35: once the data are deleted from every system, the individual
    file and the identity confirmation file are erased. -/
theorem all_deleted_erased (st : Storage) (h : ∀ s, st s = false) (linked : List InfoSystem) :
    cirFileRetained st = false ∧ midRetained st linked = false := by
  constructor
  · simp [cirFileRetained, h]
  · simp [midRetained, h, euInformationSystems]

/-- Art. 23(2): deleting data in the underlying systems can only shorten retention in the CIR. -/
theorem cirFileRetained_mono {st st' : Storage} (h : ∀ s, st s = true → st' s = true)
    (hr : cirFileRetained st = true) : cirFileRetained st' = true := by
  simp only [cirFileRetained, Bool.or_eq_true] at hr ⊢
  rcases hr with (h1 | h2) | h3
  · exact Or.inl (Or.inl (h _ h1))
  · exact Or.inl (Or.inr (h _ h2))
  · exact Or.inr (h _ h3)

/-- Art. 35 against Art. 23(2): data left in the EES only keep the individual file but not the
    identity confirmation file. -/
theorem cir_outlives_mid :
    cirFileRetained (fun s => s == .ees) = true ∧
      midRetained (fun s => s == .ees) [.ees, .vis] = false := by decide

/-- Art. 19(2), Art. 32(3) and Art. 33(3): a white or red link between two systems of the CIR
    merges the individual files. -/
def mergesIndividualFiles (white_or_red : Bool) (a b : InfoSystem) : Bool :=
  white_or_red && inCIR a && inCIR b

/-! ## Multiple-identity detection (Arts. 27 to 34) -/

/-- Art. 27(1)(a) to (d): the events launching multiple-identity detection. -/
inductive Trigger where
  /-- (a) EES individual file created or updated (Art. 14 of Regulation 2017/2226). -/
  | eesFile
  /-- (b) VIS application file created or updated. -/
  | visApplication
  /-- (c) ETIAS application file created or updated (Art. 19 of Regulation 2018/1240). -/
  | etiasApplication
  /-- (d) SIS alert on a person created or updated. -/
  | sisAlert
  deriving DecidableEq, Repr

/-- Art. 27(1): the system of the triggering record. -/
def Trigger.system : Trigger → InfoSystem
  | .eesFile => .ees
  | .visApplication => .vis
  | .etiasApplication => .etias
  | .sisAlert => .sis

/-- Art. 27(2): the shared BMS is used when the triggering record has biometric data. -/
def Trigger.usesSBMS (t : Trigger) : Bool := sbmsSource t.system

/-- Art. 27(2) with Art. 13(1): ETIAS applications are checked without the shared BMS. -/
theorem etias_without_sbms : Trigger.etiasApplication.usesSBMS = false := rfl

/-- Art. 27(1) and Art. 79: detection runs on day `d` once the MID applies; for EES files, also
    once the EES operates (`SchengenBorders.eesStart`, 12 October 2025). -/
def detectionRuns (s : StartDates) (t : Trigger) (d : Date) : Bool :=
  applies s .mid d && (t != .eesFile || decide (SchengenBorders.eesStart ≤ d))

/-- The comparison of biometric data between two linked records (Arts. 30 to 33). -/
inductive Bio where
  | same
  | different
  /-- At least one of the systems holds no biometric data on the person. -/
  | absent
  deriving DecidableEq, Repr

/-- The comparison of identity data (Art. 4(8), Art. 28(3) and (4)). -/
inductive Ident where
  | same | similar | different
  deriving DecidableEq, Repr

/-- The comparison of travel document data (Art. 4(14)). -/
inductive TravelDoc where
  | same
  /-- Different, or no travel document data (Art. 32(1)(c)). -/
  | differentOrNone
  deriving DecidableEq, Repr

/-- The result of the automated comparisons of Art. 27(2) to (4) between two records. -/
structure Comparison where
  bio : Bio
  ident : Ident
  td : TravelDoc
  deriving DecidableEq, Repr

/-- Art. 28(1) and (2): a match (see the assumptions). -/
def Comparison.isMatch (c : Comparison) : Bool :=
  c.bio == .same || c.ident != .different || c.td == .same

/-- The colours of links (Arts. 30 to 33). -/
inductive Colour where
  | white | yellow | green | red
  deriving DecidableEq, Repr

/-- Art. 30(1)(a) to (d): the yellow cases, before manual verification. -/
def art30 (c : Comparison) : Bool :=
  (c.bio == .same && c.ident != .same) ||
  (c.ident == .different && c.td == .same && c.bio == .absent) ||
  (c.ident == .same && c.bio == .different) ||
  (c.ident != .same && c.td == .same && c.bio == .different)

/-- Art. 33(1)(a) to (c): the white cases without manual verification. -/
def art33auto (c : Comparison) : Bool :=
  (c.bio == .same && c.ident != .different) ||
  (c.ident != .different && c.td == .same && c.bio == .absent) ||
  (c.bio == .same && c.td == .same && c.ident == .similar)

/-- Arts. 30(1)(a) and 33(1)(a): the only overlap of the yellow and white cases is the same
    biometric data with similar identity data. -/
theorem art30_art33_overlap (c : Comparison) :
    (art30 c && art33auto c) = true ↔ c.bio = .same ∧ c.ident = .similar := by
  obtain ⟨b, i, t⟩ := c
  cases b <;> cases i <;> cases t <;> decide

/-- Arts. 30 and 33: the matches covered by neither article (resolved by Art. 28(3)). -/
theorem residual_cases (c : Comparison) :
    (c.isMatch && !art30 c && !art33auto c) = true ↔
      (c.bio = .absent ∧ c.ident ≠ .different ∧ c.td = .differentOrNone) ∨
      (c.bio = .different ∧ c.ident = .similar ∧ c.td = .differentOrNone) := by
  obtain ⟨b, i, t⟩ := c
  cases b <;> cases i <;> cases t <;> decide

/-- Art. 28(1), (3) and (4), Arts. 30 and 33(1)(a) to (c): the colour of a new link, or `none`
    when there is no match. White prevails in the overlap and in the residual cases (Art. 28(3);
    see the assumptions). -/
def automatedColour (c : Comparison) : Option Colour :=
  if !c.isMatch then none
  else if art33auto c then some .white
  else if art30 c then some .yellow
  else some .white

/-- Arts. 31 and 32: green and red links only result from manual verification. -/
theorem automated_not_green_red (c : Comparison) :
    automatedColour c ≠ some .green ∧ automatedColour c ≠ some .red := by
  obtain ⟨b, i, t⟩ := c
  cases b <;> cases i <;> cases t <;> decide

/-- Art. 28(4) and Art. 30: a new link is yellow exactly in the Art. 30 cases outside Art. 33. -/
theorem automated_yellow_iff (c : Comparison) :
    automatedColour c = some .yellow ↔ art30 c = true ∧ art33auto c = false := by
  obtain ⟨b, i, t⟩ := c
  cases b <;> cases i <;> cases t <;> decide

/-- Art. 28(1): no link without a match. -/
theorem automated_none_iff (c : Comparison) : automatedColour c = none ↔ c.isMatch = false := by
  obtain ⟨b, i, t⟩ := c
  cases b <;> cases i <;> cases t <;> decide

/-- The conclusion of the authority after manual verification (Arts. 31 to 33). -/
inductive Finding where
  /-- Art. 33(1)(d): the same person, in a justified manner. -/
  | samePersonJustified
  /-- Art. 32(1)(a) and (d): the same person, in an unjustified manner. -/
  | samePersonUnjustified
  /-- Art. 31(1): two different persons. -/
  | differentPersons
  /-- Art. 32(1)(b) and (c): two different persons in an unjustified manner (including one of
      them using the same travel document in an unjustified manner). -/
  | differentPersonsUnjustified
  deriving DecidableEq, Repr

/-- Art. 31(1)(a) to (c): the green cases. -/
def art31 (c : Comparison) (f : Finding) : Bool :=
  f == .differentPersons &&
    ((c.bio == .different && c.ident == .same) ||
     (c.bio == .different && c.ident != .same && c.td == .same) ||
     (c.ident == .different && c.td == .same && c.bio == .absent))

/-- Art. 32(1)(a) to (d): the red cases. -/
def art32 (c : Comparison) (f : Finding) : Bool :=
  (c.bio == .same && c.ident != .same && f == .samePersonUnjustified) ||
  (c.td == .same && c.bio == .different && f == .differentPersonsUnjustified) ||
  (c.ident == .same && c.bio == .different && c.td == .differentOrNone &&
    f == .differentPersonsUnjustified) ||
  (c.ident == .different && c.td == .same && c.bio == .absent && f == .samePersonUnjustified)

/-- Art. 33(1)(d): the white case after manual verification. -/
def art33d (c : Comparison) (f : Finding) : Bool :=
  c.bio == .same && c.ident != .same && f == .samePersonJustified

/-- Arts. 31, 32 and 33(1)(d): the cases are mutually exclusive. -/
theorem verified_cases_exclusive (c : Comparison) (f : Finding) :
    !(art31 c f && art32 c f) && !(art31 c f && art33d c f) && !(art32 c f && art33d c f) =
      true := by
  obtain ⟨b, i, t⟩ := c
  cases b <;> cases i <;> cases t <;> cases f <;> decide

/-- Art. 29(3): the colour after manual verification, in accordance with Arts. 31, 32 and 33;
    `none` where the text gives no colour for the finding. -/
def verifiedColour (c : Comparison) (f : Finding) : Option Colour :=
  if art33d c f then some .white
  else if art32 c f then some .red
  else if art31 c f then some .green
  else none

/-- Art. 29(3): verification never yields a yellow link. -/
theorem verifiedColour_ne_yellow (c : Comparison) (f : Finding) :
    verifiedColour c f ≠ some .yellow := by
  unfold verifiedColour
  split
  · simp
  · split
    · simp
    · split <;> simp

/-- Arts. 31, 32 and 33(1)(d): each listed case gets its colour. -/
theorem verifiedColour_sound (c : Comparison) (f : Finding) :
    (art31 c f = true → verifiedColour c f = some .green) ∧
    (art32 c f = true → verifiedColour c f = some .red) ∧
    (art33d c f = true → verifiedColour c f = some .white) := by
  obtain ⟨b, i, t⟩ := c
  cases b <;> cases i <;> cases t <;> cases f <;> decide

/-- Art. 30(1)(a) can become white (Art. 33(1)(d)) or red (Art. 32(1)(a)). -/
theorem yellow_a_reachable :
    verifiedColour ⟨.same, .different, .same⟩ .samePersonJustified = some .white ∧
    verifiedColour ⟨.same, .different, .same⟩ .samePersonUnjustified = some .red := by decide

/-- Art. 30(1)(b) can become green (Art. 31(1)(c)) or red (Art. 32(1)(d)). -/
theorem yellow_b_reachable :
    verifiedColour ⟨.absent, .different, .same⟩ .differentPersons = some .green ∧
    verifiedColour ⟨.absent, .different, .same⟩ .samePersonUnjustified = some .red := by decide

/-- Art. 30(1)(c) can become green (Art. 31(1)(a)) or red (Art. 32(1)(c)). -/
theorem yellow_c_reachable :
    verifiedColour ⟨.different, .same, .differentOrNone⟩ .differentPersons = some .green ∧
    verifiedColour ⟨.different, .same, .differentOrNone⟩ .differentPersonsUnjustified =
      some .red := by decide

/-- Art. 30(1)(d) can become green (Art. 31(1)(b)) or red (Art. 32(1)(b)). -/
theorem yellow_d_reachable :
    verifiedColour ⟨.different, .different, .same⟩ .differentPersons = some .green ∧
    verifiedColour ⟨.different, .different, .same⟩ .differentPersonsUnjustified = some .red := by
  decide

/-- Arts. 31 to 33: gaps in the text. Same biometric data found to be two different persons
    (Art. 30(1)(a)); no biometric data, different identity data, same travel document, found to
    be the same person in a justified manner (Art. 30(1)(b)); different biometric data found to
    be the same person (Art. 30(1)(c)): no article gives a colour. -/
theorem verification_gaps :
    verifiedColour ⟨.same, .different, .same⟩ .differentPersons = none ∧
    verifiedColour ⟨.absent, .different, .same⟩ .samePersonJustified = none ∧
    verifiedColour ⟨.different, .same, .differentOrNone⟩ .samePersonJustified = none := by
  decide

/-- Art. 29(1)(a) to (d), Art. 29(2) and Art. 69(1): authorities responsible for manual
    verification. -/
inductive Authority where
  /-- Art. 29(1)(a): the authority designated under Art. 9(2) of Regulation 2017/2226. -/
  | eesAuthority
  /-- Art. 29(1)(b): the visa authorities of Art. 6(1) of Regulation 767/2008. -/
  | visaAuthority
  /-- Art. 29(1)(c): the ETIAS Central Unit and the ETIAS National Units. -/
  | etiasUnits
  /-- Art. 29(1)(d): the SIRENE Bureau of the Member State creating or updating the alert. -/
  | sireneOfTriggeringState
  /-- Art. 29(2): the SIRENE Bureau of the Member State that created the linked alert. -/
  | sireneOfAlertingState
  /-- Art. 69(1): the ETIAS Central Unit during the transitional period. -/
  | etiasCentralUnit
  deriving DecidableEq, Repr

/-- Art. 29(2)(a) to (d): SIS alerts (Regulation 2018/1862) whose linked data are verified by
    the alerting State. -/
inductive AlertKind where
  /-- Art. 26 of Regulation 2018/1862: arrest for surrender or extradition. -/
  | arrest
  /-- Art. 32: missing or vulnerable persons. -/
  | missing
  /-- Art. 34: persons sought to assist with a judicial procedure. -/
  | judicial
  /-- Art. 36: discreet, inquiry or specific checks. -/
  | checks
  /-- Any other alert. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 29(1) and (2): the authority responsible for the manual verification of a link created
    by `t`, possibly to data in an alert of kind `linkedAlert`. -/
def responsibleAuthority (t : Trigger) (linkedAlert : Option AlertKind) : Authority :=
  match linkedAlert with
  | some .arrest | some .missing | some .judicial | some .checks => .sireneOfAlertingState
  | _ =>
    match t with
    | .eesFile => .eesAuthority
    | .visApplication => .visaAuthority
    | .etiasApplication => .etiasUnits
    | .sisAlert => .sireneOfTriggeringState

/-- Art. 29(2): a link to an arrest alert is verified by the alerting State, whatever the
    trigger. -/
theorem arrest_alert_sirene (t : Trigger) :
    responsibleAuthority t (some .arrest) = .sireneOfAlertingState := rfl

/-- Art. 34(a) to (e): a link in the identity confirmation file. -/
structure Link where
  /-- Art. 34(a): the comparison behind the link. -/
  comparison : Comparison
  /-- Art. 34(b): the systems holding the linked data. -/
  sysA : InfoSystem
  sysB : InfoSystem
  /-- Art. 34(a): the colour (Arts. 30 to 33). -/
  colour : Colour
  /-- Art. 34(c): the single identification number. -/
  sin : Nat
  /-- Art. 34(d): the authority responsible for manual verification. -/
  responsible : Authority
  /-- Art. 34(e): creation of the link (minute). -/
  createdAt : Nat
  /-- Art. 34(e): last update (minute). -/
  updatedAt : Option Nat := none
  /-- Whether the colour results from manual verification (Art. 29(3), Art. 33(4)). -/
  verified : Bool := false
  deriving DecidableEq, Repr

/-- Art. 27(5) and Art. 28(2) to (4): the link created between data in systems `a` and `b`, if
    any. -/
def createLink (c : Comparison) (a b : InfoSystem) (sin : Nat) (resp : Authority) (t : Nat) :
    Option Link :=
  if a = b then none
  else
    match automatedColour c with
    | some col => some { comparison := c, sysA := a, sysB := b, colour := col, sin := sin,
                         responsible := resp, createdAt := t }
    | none => none

/-- Art. 29(3), with Arts. 31, 32 and 33: the link after manual verification of a yellow link
    (`none` where the text gives no colour). Links of other colours are not verified and stay
    as they are. -/
def manualVerify (l : Link) (f : Finding) (t : Nat) : Option Link :=
  if l.colour = .yellow then
    match verifiedColour l.comparison f with
    | some col => some { l with colour := col, verified := true, updatedAt := some t }
    | none => none
  else some l

/-- Art. 29(3) and Art. 69(6): a yellow link never remains yellow after manual verification. -/
theorem yellow_not_yellow_after_verification (l : Link) (f : Finding) (t : Nat) (l' : Link)
    (h : manualVerify l f t = some l') : l'.colour ≠ .yellow := by
  unfold manualVerify at h
  split at h
  · split at h
    · rename_i col hc
      cases h
      intro hy
      exact verifiedColour_ne_yellow l.comparison f (by rw [hc]; exact congrArg some hy)
    · cases h
  · cases h
    assumption

/-- Arts. 31 to 33: every new yellow link has a colour for at least one finding of fraud (red)
    and for at least one finding without fraud (white or green). -/
theorem yellow_has_exits (c : Comparison) (h : automatedColour c = some .yellow) :
    ((verifiedColour c .samePersonUnjustified).isSome ||
      (verifiedColour c .differentPersonsUnjustified).isSome) = true ∧
    ((verifiedColour c .samePersonJustified).isSome ||
      (verifiedColour c .differentPersons).isSome) = true := by
  revert h
  obtain ⟨b, i, t⟩ := c
  cases b <;> cases i <;> cases t <;> decide

/-- Non-vacuity: a yellow link created by an EES check (Art. 30(1)(c)) and verified as two
    different persons becomes green. -/
theorem verification_witness :
    ((createLink ⟨.different, .same, .differentOrNone⟩ .ees .sis 1 .eesAuthority 0).bind
        (fun l => manualVerify l .differentPersons 60)).map (·.colour) = some .green := by
  decide

/-- Art. 69(6): the ETIAS Central Unit notifies the end of the transitional period only once
    no link is yellow. -/
def mayNotifyEndOfTransition (links : List Link) : Bool :=
  links.all (fun l => l.colour != .yellow)

/-- Art. 69(6): once no link is yellow any more, the notification is possible. -/
theorem notify_after_verification (links : List Link)
    (h : ∀ l ∈ links, l.colour ≠ .yellow) : mayNotifyEndOfTransition links = true := by
  simp only [mayNotifyEndOfTransition, List.all_eq_true, bne_iff_ne, ne_eq]
  exact h

/-- Art. 29(4), third subparagraph: at the border, the verification takes place within
    12 hours of the creation of the yellow link, where possible (hours counted as in
    `GDPR.Breach.hourPeriodEnd`, Regulation 1182/71). -/
def borderTarget (createdAt : Nat) : Nat := GDPR.Breach.hourPeriodEnd 12 createdAt

/-- Art. 29(4): verification at minute `verifiedAt` meets the target, or was not possible. -/
def borderVerificationOk (createdAt verifiedAt : Nat) (notPossible : Bool) : Bool :=
  decide (verifiedAt < borderTarget createdAt) || notPossible

/-- Art. 29(4): a verification within 12 hours meets the target. -/
theorem within_12_hours (createdAt verifiedAt : Nat) (h : verifiedAt ≤ createdAt + 12 * 60) :
    borderVerificationOk createdAt verifiedAt false = true := by
  simp only [borderVerificationOk, borderTarget, GDPR.Breach.hourPeriodEnd, Bool.or_false]
  apply decide_eq_true
  omega

/-- Art. 29(4): after 13 hours the target is missed unless verification was not possible. -/
theorem after_13_hours (createdAt verifiedAt : Nat) (h : createdAt + 13 * 60 ≤ verifiedAt) :
    borderVerificationOk createdAt verifiedAt false = false := by
  simp only [borderVerificationOk, borderTarget, GDPR.Breach.hourPeriodEnd, Bool.or_false]
  apply decide_eq_false
  omega

/-- Art. 29(4), second subparagraph: EES verification is initiated in the presence of the
    person, who may explain the circumstances. -/
def eesVerificationProper (inPresence explanationOffered : Bool) : Bool :=
  inPresence && explanationOffered

/-! ## Access to the MID (Arts. 21, 26) -/

/-- Art. 26(2) and Art. 21(2): red links are accessible to authorities with access to at least
    one system included in the CIR or to SIS. -/
def redAccess (access : AccessRights) : Bool := euInformationSystems.any access

/-- Art. 26(3): white links are accessible with access to both systems. -/
def whiteAccess (access : AccessRights) (a b : InfoSystem) : Bool := access a && access b

/-- Art. 26(4): green links are accessible with access to both systems and a match on both. -/
def greenAccess (access : AccessRights) (a b : InfoSystem) (matchOnBoth : Bool) : Bool :=
  access a && access b && matchOnBoth

/-- Art. 26(1) and Art. 21(1): a yellow link is accessible only to the authority responsible for
    its manual verification. -/
def yellowAccess (who : Authority) (l : Link) : Bool := who == l.responsible

/-- Art. 26(2) to (4): access to green links implies access to white links, which implies
    access to red links. -/
theorem access_chain (access : AccessRights) (a b : InfoSystem) (m : Bool) :
    (greenAccess access a b m = true → whiteAccess access a b = true) ∧
    (whiteAccess access a b = true → redAccess access = true) := by
  constructor
  · intro h
    simp only [greenAccess, whiteAccess, Bool.and_eq_true] at h ⊢
    exact h.1
  · intro h
    simp only [whiteAccess, Bool.and_eq_true] at h
    exact List.any_eq_true.mpr ⟨a, mem_euInformationSystems a, h.1⟩

/-- Art. 26: access to a link for an authority with the given rights. -/
def mayAccess (access : AccessRights) (who : Authority) (l : Link) (matchOnBoth : Bool) : Bool :=
  match l.colour with
  | .red => redAccess access
  | .white => whiteAccess access l.sysA l.sysB
  | .green => greenAccess access l.sysA l.sysB matchOnBoth
  | .yellow => yellowAccess who l

/-! ## Consequences of links (Arts. 31 to 33) -/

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

/-- Art. 32(4), Art. 33(4): green links and automated white links are not notified. -/
theorem no_information_green_or_automated_white (l : Link) (lim : Bool)
    (h : l.colour = .green ∨ (l.colour = .white ∧ l.verified = false)) :
    mustInformPerson l lim = false := by
  rcases h with h | ⟨h1, h2⟩ <;> simp [mustInformPerson, *]

/-- Art. 32(4) and Art. 33(4): the information given (Art. 34(c), Art. 34(d), Art. 49). -/
inductive InfoItem where
  | singleIdentificationNumber | responsibleAuthority | webPortalAddress
  deriving DecidableEq, Repr

/-- Art. 32(4) and Art. 33(4): all three items are given. -/
def infoItems : List InfoItem := [.singleIdentificationNumber, .responsibleAuthority, .webPortalAddress]

/-- Art. 31(3), Art. 32(7) and Art. 33(5): action on evidence that a link is wrong. -/
inductive EvidenceAction where
  /-- Art. 32(7)(a): inform the SIRENE Bureau of the State that created the alert. -/
  | informSirene
  /-- Art. 32(7)(b), Art. 31(3), Art. 33(5): rectify or erase the link. -/
  | rectifyOrErase
  deriving DecidableEq, Repr

/-- Art. 31(3), Art. 32(7) and Art. 33(5): the action required of the authority with evidence. -/
def onEvidence (l : Link) (linkedAlert : Option AlertKind) : EvidenceAction :=
  if l.colour == .red && (linkedAlert != none && linkedAlert != some .other) then .informSirene
  else .rectifyOrErase

/-! ## Common identity repository access (Arts. 20, 20a, 22, 68) -/

/-- Art. 20(1)(a) to (e): circumstances allowing an identification query. -/
inductive Circumstance where
  /-- (a) no travel document or other credible document. -/
  | noDocument
  /-- (b) doubts about the identity data provided. -/
  | doubtsIdentityData
  /-- (c) doubts about the authenticity of the document. -/
  | doubtsAuthenticity
  /-- (d) doubts about the identity of the holder. -/
  | doubtsHolder
  /-- (e) unable or refusing to cooperate. -/
  | noCooperation
  deriving DecidableEq, Repr

/-- Art. 20(2) and (3): the data used for the query. -/
inductive QueryData where
  | biometricLive | identityAndTravelDocument | identityProvided
  deriving DecidableEq, Repr

/-- Art. 20: an identification query by a police authority. -/
structure IdentificationQuery where
  /-- Art. 20(1): the circumstances present. -/
  circumstances : List Circumstance
  /-- Art. 20(1), second subparagraph: age of the person. -/
  age : Nat
  /-- Art. 20(1), second subparagraph: the query is in the best interests of the child. -/
  bestInterestsOfChild : Bool := false
  /-- Art. 20(2) and (5): national legislative measures empower the authority. -/
  nationalMeasures : Bool
  /-- Art. 20(2): the procedure was initiated in the presence of the person. -/
  inPresence : Bool
  /-- Art. 20(2) and (3): the data used. -/
  data : QueryData
  /-- Art. 20(3): the biometric data cannot be used or the biometric query failed. -/
  biometricFailed : Bool := false
  deriving DecidableEq, Repr

/-- Art. 20(1) to (3) and (5): the query is permitted. -/
def art20Permitted (q : IdentificationQuery) : Bool :=
  !q.circumstances.isEmpty && (decide (12 ≤ q.age) || q.bestInterestsOfChild) &&
    q.nationalMeasures && q.inPresence &&
    (q.data == .biometricLive || q.biometricFailed)

/-- Art. 20(1), second subparagraph: no query against a child under 12 unless in the child's
    best interests. -/
theorem art20_child (q : IdentificationQuery) (h1 : q.age < 12)
    (h2 : q.bestInterestsOfChild = false) : art20Permitted q = false := by
  have : decide (12 ≤ q.age) = false := by simp; omega
  simp [art20Permitted, this, h2]

/-- Art. 20(5): without national legislative measures there is no query. -/
theorem art20_needs_national_measures (q : IdentificationQuery) (h : q.nationalMeasures = false) :
    art20Permitted q = false := by
  simp [art20Permitted, h]

/-- Art. 20(4) and (6): disaster identification of unknown persons or human remains, with
    biometric data, under national measures. -/
def art20DisasterPermitted (disasterAccidentOrAttack nationalMeasures unknownPerson : Bool) :
    Bool :=
  disasterAccidentOrAttack && nationalMeasures && unknownPerson

/-- Art. 20a(1): screening authorities may query the CIR for identification or verification
    under Art. 14 of Regulation 2024/1356, in the presence of the person. -/
def art20aPermitted (screeningAuthority screeningPurpose inPresence : Bool) : Bool :=
  screeningAuthority && screeningPurpose && inPresence

/-- Art. 4(21) and (22): the offences for which designated authorities may consult the CIR. -/
inductive Offence where
  | terrorist
  /-- An offence: listed in Art. 2(2) of Framework Decision 2002/584/JHA or not, and the
      maximum custodial sentence in years. -/
  | other (listedEAW : Bool) (maxYears : Nat)
  deriving DecidableEq, Repr

/-- Art. 4(21) and (22): a terrorist offence, or a serious criminal offence (listed and
    punishable by a maximum of at least three years). -/
def Offence.qualifies : Offence → Bool
  | .terrorist => true
  | .other listed y => listed && decide (3 ≤ y)

/-- Art. 22(1): designated authorities and Europol may consult the CIR in a specific case with
    reasonable grounds to believe that consultation will contribute to the prevention, detection
    or investigation of the offence; Art. 68: from the start of the CIR. -/
def art22Permitted (s : StartDates) (d : Date) (specificCase reasonableGrounds : Bool)
    (o : Offence) : Bool :=
  applies s .cir d && specificCase && reasonableGrounds && o.qualifies

/-- Art. 22(2): the reply is only a reference to the EES, VIS or ETIAS holding matching data. -/
def art22Reply (holds : InfoSystem → Bool) : List InfoSystem := [.ees, .vis, .etias].filter holds

/-- Art. 22(2): the reply never points to SIS, Eurodac or ECRIS-TCN. -/
theorem art22Reply_scope (holds : InfoSystem → Bool) (s : InfoSystem)
    (h : s ∈ art22Reply holds) : cirSource s = true := by
  simp only [art22Reply, List.mem_filter] at h
  rcases h with ⟨hm, _⟩
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hm
  rcases hm with rfl | rfl | rfl <;> rfl

/-- Art. 22(2), third and fourth subparagraphs: after a match, full access is requested to at
    least one matching system, or the justification for not doing so is recorded. -/
def art22FollowUpOk (reply requested : List InfoSystem) (justificationRecorded : Bool) : Bool :=
  reply.isEmpty || requested.any (fun s => reply.contains s) || justificationRecorded

/-! ## Data subject rights in the MID (Art. 48) -/

/-- Art. 48(1): the rights of Arts. 15 to 18 GDPR. -/
def art48Rights : List GDPR.Rights.Right := [.access, .rectification, .erasure, .restriction]

/-- Art. 48(2): reply within 45 days of receipt, or 60 days if extended. -/
def replyDeadline (hol : List Date) (receipt : Date) (extended : Bool) : Nat :=
  periodEnd hol receipt (.days (if extended then 60 else 45))

/-- Art. 48(2): the extension is notified, with reasons, within 45 days of receipt. -/
def extensionNoticeOnTime (hol : List Date) (receipt notice : Date) : Bool :=
  decide (notice.toDays ≤ periodEnd hol receipt (.days 45))

/-- Art. 48(3) and (4): contact of the responsible Member State or of the ETIAS Central Unit
    within seven days. -/
def contactDeadline (hol : List Date) (request : Date) : Nat := periodEnd hol request (.days 7)

/-- Art. 48(3) and (4): check (or opinion of the ETIAS Central Unit) within 30 days of the
    contact, or 45 if extended. -/
def checkDeadline (hol : List Date) (contact : Date) (extended : Bool) : Nat :=
  periodEnd hol contact (.days (if extended then 45 else 30))

/-- Helper for Art. 48: a longer period of days (two days or more) never ends earlier. -/
theorem periodEnd_days_le (hol : List Date) (e : Date) {a b : Nat} (ha : 2 ≤ a) (hab : a ≤ b) :
    periodEnd hol e (.days a) ≤ periodEnd hol e (.days b) := by
  have hb : 2 ≤ b := Nat.le_trans ha hab
  have hn := nextWorkingDay_mono hol (show e.toDays + a ≤ e.toDays + b by omega)
  have h1 : (Period.days a).twoDaysOrMore = true := by simp [Period.twoDaysOrMore, ha]
  have h2 : (Period.days b).twoDaysOrMore = true := by simp [Period.twoDaysOrMore, hb]
  simp only [periodEnd, h1, h2, ↓reduceIte, Period.lastDay]
  exact Nat.max_le.mpr ⟨Nat.le_trans hn (Nat.le_max_left _ _), Nat.le_max_right _ _⟩

/-- Art. 48(2): the extension never shortens the period. -/
theorem replyDeadline_extension (hol : List Date) (r : Date) :
    replyDeadline hol r false ≤ replyDeadline hol r true :=
  periodEnd_days_le hol r (a := 45) (b := 60) (by decide) (by decide)

/-- Art. 48(2) and (3): the seven-day contact deadline falls within the 45-day reply period. -/
theorem contact_before_reply (hol : List Date) (r : Date) :
    contactDeadline hol r ≤ replyDeadline hol r false :=
  periodEnd_days_le hol r (a := 7) (b := 45) (by decide) (by decide)

/-- Art. 48(5): who verified the link. -/
inductive Verifier where
  | memberState | etiasCentralUnit | noVerification
  deriving DecidableEq, Repr

/-- Art. 48(5): the Member State that rectifies or erases inaccurate or unlawful data. -/
inductive Rectifier where
  | responsibleMemberState | requestedMemberState
  deriving DecidableEq, Repr

/-- Art. 48(5): the responsible Member State, or the Member State to which the request was made
    where none was responsible or the ETIAS Central Unit was. -/
def rectifier : Verifier → Rectifier
  | .memberState => .responsibleMemberState
  | .etiasCentralUnit | .noVerification => .requestedMemberState

/-! ### Art. 74 of 32019R0817: committee procedure -/

/-- Art. 74(1) of 32019R0817: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art74Committee : String := "a committee"

/-- Art. 74(2) of 32019R0817: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art74ExaminationProcedure : Bool := true

/-- Art. 74(2) of 32019R0817: where the committee delivers no opinion, the Commission does not adopt the draft (third subparagraph of Art. 5(4) of Regulation 182/2011). -/
def art74NoOpinionBars : Bool := true

end EuLaw.Migration.Interoperability

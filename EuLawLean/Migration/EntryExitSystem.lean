import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Migration.SchengenBorders
import EuLawLean.Migration.ETIAS

/-!
# Regulation (EU) 2017/2226: the Entry/Exit System (EES)

Regulation (EU) 2017/2226 of the European Parliament and of the Council of 30 November 2017
establishing an Entry/Exit System (EES) to register entry and exit data and refusal of entry
data of third-country nationals crossing the external borders of the Member States and
determining the conditions for access to the EES for law enforcement purposes, and amending the
Convention implementing the Schengen Agreement and Regulations (EC) No 767/2008 and (EU)
No 1077/2011, OJ L 327, 9.12.2017, p. 20, ELI <http://data.europa.eu/eli/reg/2017/2226/oj>,
CELEX 32017R2226.

## Version used

Consolidated version 02017R2226-20260612 (CELLAR), which includes Regulation (EU) 2018/1240
(M1, ETIAS; its only marker is in Art. 64), Regulation (EU) 2019/817 (M2, interoperability: the
CIR and the ESP, markers among others in Arts. 1(3), 3(1), 21, 23(2a), 32(1a), 33(1a) and 35),
Regulation (EU) 2021/1152 (M3, the ETIAS connections: markers among others in Arts. 8a, 8b, 9,
13a, 17(2), 18(1), 25a, 25b, 28 and Annex III), Regulation (EU) 2024/1356 (M4, screening:
Arts. 9(2b) and 24a) and the corrigenda C1 and C2. CELLAR also records
Regulations (EU) 2021/1134 and 2023/2667 (VIS reform and digitalisation of the visa procedure)
as amending acts; they leave no marker in the consolidated text and their text was not read in
this run, so their amendments to this Regulation are not modelled. No amending act is dated
after the version used.

Two acts outside the consolidated text were read on CELLAR in this run:

* Commission Implementing Decision (EU) 2025/1544 of 30 July 2025 (OJ L, 2025/1544, 31.7.2025),
  Art. 1: the EES "shall start operations on 12 October 2025" (Art. 66(1)); recital 13: Cyprus
  does not operate the EES from the start. The date is reused from
  `EuLaw.Migration.SchengenBorders.eesStart`. Which Member States operate the EES on a given
  day is an input, never asserted.
* Regulation (EU) 2025/1534 of 18 July 2025 on temporary derogations from certain provisions of
  Regulations (EU) 2017/2226 and (EU) 2016/399 as regards the progressive start of operations of
  the EES (OJ L, 2025/1534, 23.7.2025). It does not amend this Regulation but derogates from it
  during a "progressive start of operations" of 180 days (its Art. 2(1)). Modelled: its Art. 4
  (milestones on days 30, 60, 90, 150 and 170), Art. 5(3) (stamp or EES data prevails),
  Art. 5(4) (presumption without stamp or file), Art. 5(6) (calculator and overstayer list
  disregarded), Art. 5(12) (Arts. 11(3), 12(1), 12(2), 13(1), 13(2), 20 and 21 suspended),
  Art. 5(13) (transitional period of Art. 22 after the progressive start), Art. 6(2)
  (carriers), Art. 7 (suspensions, 6-hour notification, 90 days extended by 60 below 80 %
  biometric files) and Art. 8 (application and cessation dates). In this module its articles
  are always cited as "Regulation 2025/1534, Art. N".

No CJEU judgment is linked to the act by CELLAR; none is cited. Pending proposals were not
checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: purposes (recording entries, exits and refusals; calculating the authorised stay;
  alerts; law enforcement access).
* Art. 2(1): in scope: (a) third-country nationals admitted for a short stay and subject to
  border checks; (b) family members of Union citizens (or of equivalent free movers) without a
  residence card or permit. Art. 2(2): persons refused entry for a short stay (Art. 2(3) still
  prevails: "does not apply to"). Art. 2(3)(a) to
  (h): exclusions (card holders, residence permits, mobility under Directives 2014/66 and
  2016/801, long-stay visas, Andorra, Monaco, San Marino and Vatican passports, persons of
  Art. 6a(3)(g) to (k) of the Schengen Borders Code). Art. 2(4): no calculator for the
  Art. 2(1)(b) family members. The categories are those of Art. 6a of the Code
  (`SchengenBorders.Category`), whose wording Art. 2 mirrors.
* Art. 3(1)(8): short stay of no more than 90 days in any 180-day period; (16) fingerprint data
  are four fingerprints (index, middle, ring and little finger) of the right hand, otherwise the
  left; (19) overstayer.
* Art. 4: the EES at the external borders and at internal borders with Member States not yet
  applying the Schengen acquis in full; Art. 4(5): no biometric functionalities at internal land
  borders between two such Member States both operating the EES.
* Art. 9: access reserved to border, visa and immigration authorities (Art. 9(2)), read-only
  for ETIAS National Units (9(2a)), consultation for screening authorities (9(2b)), law
  enforcement under Chapter IV (9(3)).
* Art. 11: the automated calculator: maximum duration of authorised stay on entry and whether
  the entries of a one- or two-entry visa are exhausted (11(2)(a)); remaining stay or overstay
  within the territory (11(2)(b)); overstay on exit (11(2)(c)); not for Art. 2(1)(b) family
  members (11(1)); only the 90/180-day limit and the visa validity in a Member State not yet
  applying the Schengen acquis in full (11(4)); entries counted only in Member States applying
  it in full (11(5)); a visa with limited territorial validity under Art. 25(1)(b) of the Visa
  Code is followed even beyond 90/180 days (11(6)). The 90/180-day count reuses
  `SchengenBorders.windowDays`.
* Arts. 12 and 16(4): overstay when there is no exit data after the expiry of the authorised
  stay.
* Art. 13(1) to (3): web service for travellers (OK/NOT OK, remaining stay) and for carriers
  (entries used on one- or two-entry visas); logs kept two years (13(4)).
* Art. 15: facial image taken live; eMRTD chip only in exceptional cases.
* Art. 16(1): individual file of visa holders: identity, travel document, its expiry, facial
  image (no fingerprints: those are in the VIS, Art. 23(2)). Art. 16(6): national facilitation
  programme.
* Art. 17(1): visa-exempt: the same plus fingerprint data. Art. 17(3): children under 12
  exempt from fingerprints. Art. 17(4): physical impossibility; temporary impossibility recorded
  and fingerprints taken on exit or next entry. Art. 17(5): field marked "not applicable".
* Art. 18: refusals: alphanumeric data always (18(1)); biometric data on grounds B, D, H of
  Annex V, Part B, of the Code (18(2)), not for H when the SIS alert holds the biometric data
  (18(3)), for I only on an internal security threat (18(4)), none for J, facial image from the
  eMRTD (18(5)); fingerprints also for visa holders not in the VIS (18(2)(c)).
* Art. 22: 180-day transitional period checking stamps as well as EES data (22(1)), moved to the
  day after the progressive start by Regulation 2025/1534, Art. 5(13); entry before the start
  and exit after it: the stamped date is entered and prevails (22(2)).
* Art. 24a: screening hit on refusal records on grounds B, D, H, I or J.
* Arts. 23, 24, 26, 27: verification and identification by border, visa and immigration
  authorities.
* Arts. 29 to 33: law enforcement access through central access points: necessity, specific
  case, reasonable grounds (32(1)); for identification, prior national search and a Prüm search
  completed or not completed within two days, unless urgency or reasonable grounds (32(2));
  travel history (32(3)); search keys (32(4)); urgency procedure with ex post verification
  within seven working days (31(2)); Europol (33(1) and (2)).
* Art. 34: retention: entry/exit and refusal records three years after the exit or refusal
  record (34(1)); individual file three years and one day after the last exit or refusal record
  absent a new entry (34(2)); five years after the expiry of the authorised stay without exit
  record, Member States informed three months before (34(3)); Art. 2(1)(b) family members: one
  year after exit, five years after the last entry without exit (34(4)).
* Art. 35(6): erasure within five working days after acquiring the nationality of a Member State
  or falling under Art. 2(3).
* Art. 52: reply within 45 days (52(1)); check within 30 days, or contact within seven days
  and check within 30 days of the contact (52(2)).
* Art. 66: start of operations decided by the Commission (66(1)); operated by the Member States
  applying the Schengen acquis in full and by those meeting the conditions of 66(2)(b).
* Art. 73: entry into force on the 20th day after publication, 29 December 2017; application
  from the start of operations, except the provisions listed, which apply from 29 December 2017.

## Assumptions

* Day counting of Regulation 2025/1534 follows `SchengenBorders`: the 180 days "starting from"
  12 October 2025 include that day (day 1), so the progressive start ends on 9 April 2026; "the
  N-th day from the first day" of Art. 4 is day N counting 12 October 2025 as day 1
  (`milestone n = start + (n - 1)`). A provision that "shall cease to apply n days from" the
  start date (Art. 8(2)) applies on the days before start + n.
* "Five years and 180 days" (Art. 8(2)(a) of Regulation 2025/1534) is 60 months, then 180 days.
* Retention (Art. 34): "three years following the date" ends on the same calendar date three
  years later (`Date.addMonths 36`, 28 February for 29 February), and similarly for one and five
  years. The three-month advance notice of Art. 34(3) is 57 months after the expiry. Weekend
  rolling of Regulation 1182/71 is not applied to storage periods (they are not time limits for
  an act). Time of day is not modelled.
* Art. 34(3) applies while there is no exit record; once a (late) exit is recorded, Art. 34(1)
  runs from that exit (literal reading of "no exit record").
* Calculator: days are whole calendar days (entry and exit days count, as in Art. 6(2) of the
  Code). The maximum duration on entry is the longest run of days starting on the entry date
  during which every day respects the 90/180-day rule, capped at 90, combined with the remaining
  duration and validity of the visa. Where several rules of Art. 11 could apply, Art. 11(4)
  (Member State not yet applying the acquis in full) is taken before Art. 11(6) (limited
  territorial validity).
* Art. 18: where several grounds of Annex V, Part B are given, biometric data are entered if any
  ground triggers them (B, D, H without SIS biometrics, I with an internal security threat); J
  only matters when no other ground does. Point J: the text of the consolidated Code
  02016R0399-20251012 read on CELLAR in this run shows the form of Annex V, Part B, with points
  (A) to (I) only (followed by an M3 marker), so the content of J could not be read; it is taken
  from Arts. 18(5) and 24a as a letter. The exemption of children under 12 (Art. 17(3)) is not
  applied to the biometric data of a refusal (`refusalBiometrics` ignores age).
* Regulation 2025/1534, Art. 5(3): the overstay flag of Art. 16(4) (case by case, point
  (c)(ii)) is tested before the missing stamp (point (b)(ii)).
* FTD holders (Art. 16(7), Annex II): `SchengenBorders.Category.facilitatedTransit` (Art. 6a(3)(k)
  of the Code, excluded by Art. 2(3)(h)) is read as the train transit without disembarking of
  Annex II(5); other FTD holders are registered as short-stay travellers under Annex II.
* Art. 32(2)(b): "within two days of being launched" is counted in whole calendar days.
* Qualitative conditions (necessity, proportionality, reasonable grounds, threat, urgency) are
  Boolean inputs.

Not modelled: Arts. 5 to 8b (set-up, objectives, architecture, VIS and ETIAS interoperability),
10, 14 (procedure, except as reflected in Arts. 16 to 18), 19 (revocation and extension data),
20, 21, 25, 25a, 28, 29, 30, 36 to 51 (development, responsibilities, communication to third
countries, security, liability, logs, penalties, information), 53 to 65 and 67 to 72, and the
Annexes except Annex II(5).
-/

namespace EuLaw.Migration.EntryExitSystem

open EuLaw.Time

/-! ## Dates: Arts. 66 and 73, Implementing Decision 2025/1544 -/

/-- Art. 73: publication in OJ L 327 of 9 December 2017. -/
def published : Date := ⟨2017, 12, 9⟩

/-- Art. 73, first paragraph: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 73, first paragraph: the Regulation entered into force on 29 December 2017. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2017, 12, 29⟩ := by decide

/-- Art. 73, second paragraph: the provisions applying from 29 December 2017 (Arts. 5, 36, 37,
    38, 43, 51, 61(5) and 61(10) as regards the VIS Regulation, 62, 64, 65, 66, 68, 69, 70 and
    72(2)). -/
def earlyProvisions : List String :=
  ["5", "36", "37", "38", "43", "51", "61(5)", "61(10)", "62", "64", "65", "66", "68", "69",
   "70", "72(2)"]

/-- Art. 73, second paragraph: date of application of the early provisions. -/
def earlyApplication : Date := ⟨2017, 12, 29⟩

/-- Art. 73: the early provisions apply from the day of entry into force. -/
theorem early_eq_entryIntoForce : earlyApplication = entryIntoForce := by decide

/-- Art. 66(1) and Implementing Decision 2025/1544, Art. 1: the EES starts operations on
    12 October 2025 (reused from `SchengenBorders.eesStart`). -/
def startOfOperations : Date := SchengenBorders.eesStart

/-- Art. 73, second paragraph: the Regulation (apart from the early provisions) applies from the
    start of operations. -/
def applies (d : Date) : Bool := decide (startOfOperations ≤ d)

/-- Art. 66(2): a Member State operates the EES if it applies the Schengen acquis in full, or
    if the Schengen evaluation is complete and the SIS and the VIS provisions needed for the EES
    are in effect (66(2)(b)(i) to (iii)). -/
def operatesEES (fullSchengen evaluationDone sisInEffect visInEffect : Bool) : Bool :=
  fullSchengen || (evaluationDone && sisInEffect && visInEffect)

/-- Art. 66(3) and (6): a Member State not covered by Art. 66(2) at the start uses the EES from
    the date decided by the Commission for it (`connection`, an input). -/
def usesEES (d : Date) (coveredAtStart : Bool) (connection : Option Date) : Bool :=
  applies d && (coveredAtStart || match connection with
    | some c => decide (c ≤ d)
    | none => false)

/-- Art. 66(3): a Member State without a connection decision does not use the EES. -/
theorem not_connected (d : Date) : usesEES d false none = false := by
  simp [usesEES]

/-! ## Art. 4: borders at which the EES is operated -/

/-- Art. 4: the status of a Member State. -/
inductive MemberStateKind where
  /-- Applies the Schengen acquis in full. -/
  | full
  /-- Does not yet apply the Schengen acquis in full but operates the EES. -/
  | notFullOperating
  /-- Does not yet apply the Schengen acquis in full and does not operate the EES. -/
  | notFullNotOperating
  deriving DecidableEq, Repr

/-- Art. 4(2) to (4): the EES at the internal border between Member States `a` and `b` (none
    between two Member States applying the acquis in full, nor between two not operating it). -/
def eesAtInternalBorder (a b : MemberStateKind) : Bool :=
  match a, b with
  | .full, .full => false
  | .notFullNotOperating, .notFullNotOperating => false
  | _, _ => true

/-- Art. 4(5): biometric functionalities, except at internal land borders between two Member
    States not yet applying the acquis in full that both operate the EES. -/
def biometricAtInternalBorder (a b : MemberStateKind) (land : Bool) : Bool :=
  eesAtInternalBorder a b &&
    !(a == .notFullOperating && b == .notFullOperating && land)

/-- Art. 4(2) to (4): the rule is symmetric. -/
theorem eesAtInternalBorder_symm (a b : MemberStateKind) :
    eesAtInternalBorder a b = eesAtInternalBorder b a := by
  cases a <;> cases b <;> rfl

/-! ## Regulation 2025/1534: progressive start of operations -/

/-- Regulation 2025/1534, Art. 2(1): whether `d` falls in the 180-day progressive start
    (12 October 2025 to 9 April 2026, `SchengenBorders.phase`). -/
def inProgressiveStart (d : Date) : Bool := SchengenBorders.phase d == .progressive

/-- Regulation 2025/1534, Art. 4: the date of "the N-th day from the first day" of the
    progressive start (day 1 is 12 October 2025; see the assumptions). -/
def milestone (n : Nat) : Date := startOfOperations.addDays (n - 1)

/-- Regulation 2025/1534, Art. 4: the number of the day `d` within the progressive start
    (1 to 180), if any. -/
def progressiveDay (d : Date) : Option Nat :=
  if inProgressiveStart d then some (d.toDays + 1 - startOfOperations.toDays) else none

/-- Regulation 2025/1534, Art. 4(2) to (5): the state of a Member State's roll-out. Shares of
    the "estimated number of border crossings" (Art. 2(3)) are in basis points. -/
structure Rollout where
  /-- Art. 4(2): border crossing points using the EES on entry and exit. -/
  bcpsOperating : Nat
  /-- Art. 4(3) to (5): border crossing points with biometric functionalities. -/
  bcpsBiometric : Nat
  /-- Art. 4(3) to (5): all border crossing points of the Member State. -/
  bcpsTotal : Nat
  /-- Art. 4(2) to (4): registered crossings, in basis points of the estimated number. -/
  registeredBp : Nat
  /-- Art. 4(5): all third-country nationals of Art. 2(1) and (2) are registered. -/
  allRegistered : Bool
  deriving DecidableEq, Repr

/-- Regulation 2025/1534, Art. 4(2) to (5): whether a roll-out meets the thresholds that apply
    on day `n` of the progressive start: at least one border crossing point from day 1; 10 % by
    day 30; biometrics at half of the crossing points and 35 % by day 90; biometrics at all
    crossing points and 50 % by day 150; all travellers by day 170. -/
def rolloutOk (n : Nat) (r : Rollout) : Bool :=
  decide (1 ≤ r.bcpsOperating) &&
  (decide (n < 30) || decide (1000 ≤ r.registeredBp)) &&
  (decide (n < 90) || (decide (r.bcpsTotal ≤ 2 * r.bcpsBiometric) &&
    decide (3500 ≤ r.registeredBp))) &&
  (decide (n < 150) || (decide (r.bcpsTotal ≤ r.bcpsBiometric) &&
    decide (5000 ≤ r.registeredBp))) &&
  (decide (n < 170) || (decide (r.bcpsTotal ≤ r.bcpsBiometric) && r.allRegistered))

/-- Regulation 2025/1534, Art. 4: the thresholds only tighten: a roll-out compliant on day `m`
    is compliant on every earlier day. -/
theorem rolloutOk_antitone {m n : Nat} (h : n ≤ m) (r : Rollout) (hm : rolloutOk m r = true) :
    rolloutOk n r = true := by
  simp only [rolloutOk, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at hm ⊢
  obtain ⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, h4⟩ := hm
  refine ⟨⟨⟨⟨h0, ?_⟩, ?_⟩, ?_⟩, ?_⟩
  · rcases h1 with h1 | h1
    · exact Or.inl (by omega)
    · exact Or.inr h1
  · rcases h2 with h2 | h2
    · exact Or.inl (by omega)
    · exact Or.inr h2
  · rcases h3 with h3 | h3
    · exact Or.inl (by omega)
    · exact Or.inr h3
  · rcases h4 with h4 | h4
    · exact Or.inl (by omega)
    · exact Or.inr h4

/-- Regulation 2025/1534, Art. 4(2), second subparagraph: during the first 60 days the EES may
    be operated, and files created, without biometric functionalities. -/
def mayOperateWithoutBiometrics (n : Nat) : Bool := decide (n ≤ 60)

/-- Regulation 2025/1534, Art. 6(2): carriers may use the web service of Art. 13(3) from the
    90th day of the progressive start. -/
def carrierWebServiceFrom : Date := milestone 90

/-- Regulation 2025/1534, Art. 5(6) and Art. 5(12): the results of the automated calculator and
    the overstayer list are disregarded, and Arts. 11(3), 12(1), 12(2), 13(1), 13(2), 20 and 21
    suspended, until the end of the progressive start. -/
def calculatorBinding (d : Date) : Bool :=
  SchengenBorders.phase d == .transitional || SchengenBorders.phase d == .full

/-- Art. 22(1) with Regulation 2025/1534, Art. 5(13): the 180-day transitional period runs from
    the day after the progressive start (10 April to 6 October 2026). -/
def transitionalPeriod (d : Date) : Bool := SchengenBorders.phase d == .transitional

/-- Regulation 2025/1534, Art. 5(3): which evidence prevails. -/
inductive Prevails where
  /-- Art. 5(3)(a): the stamp. -/
  | stamp
  /-- Art. 5(3)(b): the EES data. -/
  | ees
  /-- Art. 5(3)(c): case by case. -/
  | caseByCase
  deriving DecidableEq, Repr

/-- Regulation 2025/1534, Art. 5(3): the evidence on a traveller during the progressive
    start. -/
structure Evidence where
  /-- Relevant EES data exist. -/
  eesData : Bool
  /-- A stamp is in the travel document. -/
  stamp : Bool
  /-- The individual file contains biometric data. -/
  biometricFile : Bool
  /-- The stamp and the EES data differ. -/
  discrepancy : Bool
  /-- Art. 16(4) of Regulation 2017/2226: the record is flagged as an overstay. -/
  overstayFlag : Bool := false
  deriving DecidableEq, Repr

/-- Regulation 2025/1534, Art. 5(3)(a) to (c). Without a conflict (no discrepancy, stamp
    present) the EES data are used. -/
def prevails (e : Evidence) : Prevails :=
  if !e.eesData then .stamp
  else if e.overstayFlag then .caseByCase
  else if !e.stamp then .ees
  else if e.discrepancy then (if e.biometricFile then .ees else .caseByCase)
  else .ees

/-- Regulation 2025/1534, Art. 5(3)(b)(i): a biometric file beats a discordant stamp. -/
theorem biometric_file_prevails (e : Evidence) (h1 : e.eesData = true)
    (h2 : e.overstayFlag = false) (h3 : e.biometricFile = true) : prevails e = .ees := by
  unfold prevails; simp [h1, h2, h3]

/-- Regulation 2025/1534, Art. 5(4): the presumption that the conditions of entry or stay are
    not fulfilled (no stamp, no individual file, no credible evidence of free movement, a
    residence permit or a long-stay visa). It is rebuttable by credible evidence (input
    `rebutted`). -/
def presumedIrregular (stamp file freeMovementOrPermit rebutted : Bool) : Bool :=
  !stamp && !file && !freeMovementOrPermit && !rebutted

/-- Art. 22(2): entry before the start of operations and exit after it: the stamped entry date
    is entered and prevails over EES data. -/
def entryDateOnExit (stamped : Date) (_eesDate : Option Date) : Date := stamped

/-- Regulation 2025/1534, Art. 7(1), fourth subparagraph, and Art. 7(3): notification of a
    suspension within 6 hours; Art. 7(3): maximum duration of a partial suspension after the
    progressive start. -/
def suspensionHours : Nat := 6

/-- Regulation 2025/1534, Art. 7(3) and (4): days after the progressive start during which
    partial suspensions remain possible: 90, extended by 60 where less than 80 % of the files
    registered during the progressive start contain biometric data. -/
def postProgressiveSuspensionDays (biometricShareBp : Nat) : Nat :=
  if biometricShareBp < 8000 then 150 else 90

/-- Regulation 2025/1534, Art. 7(3): a partial suspension after the progressive start is lawful
    only within the window, for excessive waiting times, for at most 6 hours. -/
def postProgressiveSuspensionOk (d : Date) (biometricShareBp : Nat) (excessiveWaiting : Bool)
    (hours : Nat) : Bool :=
  decide (SchengenBorders.transitionalFirstDay ≤ d) &&
  decide (d < SchengenBorders.transitionalFirstDay.addDays
    (postProgressiveSuspensionDays biometricShareBp)) &&
  excessiveWaiting && decide (hours ≤ suspensionHours)

/-- Regulation 2025/1534, Art. 8(2): the day from which a provision that "shall cease to apply
    n days from" the start date no longer applies. -/
def ceasesOn (n : Nat) : Date := startOfOperations.addDays n

/-- Regulation 2025/1534, Art. 8(2)(a): Art. 5(13) and Art. 6(1), (3) and (4) cease to apply
    5 years and 180 days from the start date. -/
def longCessation : Date := (startOfOperations.addMonths 60).addDays 180

/-- Regulation 2025/1534, Art. 8(2): the cessation dates fit Arts. 2(1), 6(2) and 7(3) to (5):
    the Regulation ceases with the progressive start (day 180); Art. 6(2), second subparagraph,
    after 180 more days (360); Art. 7(3) and (4) after the 90 + 60 days (330); Art. 7(5) after
    its 30 days (210). -/
theorem cessation_consistent :
    ceasesOn 180 = SchengenBorders.transitionalFirstDay ∧
    ceasesOn 330 = SchengenBorders.transitionalFirstDay.addDays (postProgressiveSuspensionDays 0) ∧
    ceasesOn 210 = SchengenBorders.transitionalFirstDay.addDays 30 ∧
    ceasesOn 360 = SchengenBorders.transitionalFirstDay.addDays 180 := by
  decide

/-! ## Art. 2: scope -/

/-- Art. 2: how the Regulation treats a category of `SchengenBorders.Category`. -/
inductive Scope where
  /-- Art. 2(1)(a): registered, with the automated calculator. -/
  | registered
  /-- Art. 2(1)(b) and 2(4): registered, without the calculator and overstay alerts. -/
  | registeredNoCalculator
  /-- Art. 2(3)(a) to (h): outside the Regulation. -/
  | excluded
  deriving DecidableEq, Repr

/-- Art. 2(1), (3) and (4) for the categories of Art. 6a of the Schengen Borders Code: short
    stay (2(1)(a)); family members without a card or permit (2(1)(b)); card holders (2(3)(a)
    and (b)), residence permits (2(3)(c)), mobility (2(3)(d)), long-stay visas (2(3)(e)),
    microstates and Vatican passports (2(3)(f)), persons of Art. 6a(3)(g) to (k) of the Code
    (2(3)(g) and (h)). -/
def scope : SchengenBorders.Category → Scope
  | .shortStay => .registered
  | .unionFamilyNoCard | .equivalentFamilyNoCard => .registeredNoCalculator
  | _ => .excluded

/-- Art. 2(1) to (3): whether the entries, exits or refusals of entry of a person of category
    `c` are recorded. Art. 2(2) adds persons refused entry for a short stay, but Art. 2(3)
    ("does not apply to") prevails, so a refusal never brings an excluded category in. -/
def inScope (c : SchengenBorders.Category) : Bool := scope c != .excluded

/-- Art. 2 of this Regulation and Art. 6a of the Code agree: the persons registered on entry
    and exit are exactly those of `SchengenBorders.eesRegistered`. -/
theorem inScope_iff_eesRegistered (c : SchengenBorders.Category) :
    inScope c = SchengenBorders.eesRegistered c := by
  cases c <;> rfl

/-- Art. 2(3)(c): a residence permit holder stays outside the EES, even when refused entry. -/
theorem permit_excluded : inScope .residencePermit = false := rfl

/-- Art. 11(1) and Art. 2(4): the automated calculator applies only to short-stay travellers. -/
def calculatorApplies (c : SchengenBorders.Category) : Bool := scope c == .registered

/-- Art. 2(3)(f): nationals of Andorra, Monaco and San Marino and Vatican passport holders are
    outside the Regulation. -/
theorem microstate_excluded : inScope .microstate = false := rfl

/-- Annex II(5): Annex II (registration of FTD holders) does not apply to a train transit
    without disembarking. -/
def ftdRegistered (byTrain disembarks : Bool) : Bool := !(byTrain && !disembarks)

/-- Art. 35(6): erasure, within five working days, after acquiring the nationality of a Member
    State or falling under Art. 2(3): the day number of the deadline (working days of
    Regulation 1182/71, holidays `hol`). -/
def art35_6Deadline (hol : List Date) (event : Date) : Nat :=
  Institutions.AccessToDocuments.addWorkingDays hol event.toDays 5

/-- Art. 35(6): the deadline is at least five days after the event. -/
theorem art35_6_after (hol : List Date) (event : Date) :
    event.toDays + 5 ≤ art35_6Deadline hol event :=
  Institutions.AccessToDocuments.le_addWorkingDays hol _ 5

/-! ## Arts. 15 to 18: data recorded -/

/-- Art. 3(1)(16): fingerprint data are four fingerprints. -/
def fingerprintCount : Nat := 4

/-- Arts. 16(1), 16(6) and 17(1): items of an individual file. -/
inductive DataItem where
  /-- Art. 16(1)(a): surname, first names, date of birth, nationality, sex. -/
  | identity
  /-- Art. 16(1)(b): type and number of the travel document, issuing country. -/
  | travelDocument
  /-- Art. 16(1)(c): expiry of the travel document. -/
  | documentExpiry
  /-- Art. 16(1)(d), 17(1)(b) and Art. 15: facial image. -/
  | facialImage
  /-- Art. 17(1)(c): fingerprint data (four fingers). -/
  | fingerprints
  /-- Art. 16(6) and 17(1)(d): national facilitation programme. -/
  | facilitation
  deriving DecidableEq, Repr

/-- Arts. 16 and 17: a traveller whose individual file is created. -/
structure Traveller where
  /-- Art. 16 (visa holder) or Art. 17 (visa-exempt). -/
  visaRequired : Bool
  /-- Date of birth, for the age limit of Art. 17(3). -/
  birth : Date
  /-- Art. 17(4): fingerprinting physically impossible. -/
  fingerprintImpossible : Bool := false
  /-- Art. 17(4), second subparagraph: the impossibility is temporary. -/
  temporary : Bool := false
  /-- Art. 16(6): benefits from a national facilitation programme. -/
  facilitation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 17(3): age in completed years (reused from `ETIAS.ageAt`). -/
def ageAt (birth d : Date) : Nat := ETIAS.ageAt birth d

/-- Arts. 16, 17(3) to (5) and 23(2): the fingerprint field. -/
inductive FingerprintField where
  /-- Art. 17(1)(c): four fingerprints captured. -/
  | captured
  /-- Art. 17(5): "not applicable" (under 12, or permanent impossibility). -/
  | notApplicable
  /-- Art. 17(4), second subparagraph: temporary impossibility recorded; fingerprints due on
      exit or at the next entry. -/
  | deferred
  /-- Arts. 16(1) and 23(2): visa holders: fingerprints are verified in the VIS, not stored in
      the EES. -/
  | inVIS
  deriving DecidableEq, Repr

/-- Arts. 16(1), 17(1)(c), 17(3) and 17(4): the fingerprint field of a traveller on date `d`. -/
def fingerprintField (t : Traveller) (d : Date) : FingerprintField :=
  if t.visaRequired then .inVIS
  else if ageAt t.birth d < 12 then .notApplicable
  else if t.fingerprintImpossible then (if t.temporary then .deferred else .notApplicable)
  else .captured

/-- Arts. 16(1), 16(6) and 17(1): the data of the individual file. -/
def individualFile (t : Traveller) (d : Date) : List DataItem :=
  [.identity, .travelDocument, .documentExpiry, .facialImage] ++
  (if fingerprintField t d == .captured then [.fingerprints] else []) ++
  (if t.facilitation then [.facilitation] else [])

/-- Art. 17(3): no child under 12 gives fingerprints. -/
theorem child_no_fingerprints (t : Traveller) (d : Date) (h : ageAt t.birth d < 12) :
    .fingerprints ∉ individualFile t d := by
  unfold individualFile fingerprintField
  by_cases hv : t.visaRequired <;> cases t.facilitation <;> simp [hv, h]

/-- Arts. 16(1) and 17(1): every file holds a facial image. -/
theorem facial_always (t : Traveller) (d : Date) : .facialImage ∈ individualFile t d := by
  simp [individualFile]

/-- Art. 16(1): visa holders' fingerprints are not stored in the EES. -/
theorem visa_holder_no_fingerprints (t : Traveller) (d : Date) (h : t.visaRequired = true) :
    .fingerprints ∉ individualFile t d := by
  unfold individualFile fingerprintField
  cases hf : t.facilitation <;> simp [h]

/-- Art. 17(1)(c) and 17(3): a visa-exempt adult able to give fingerprints gives them. -/
theorem exempt_adult_fingerprints (t : Traveller) (d : Date) (h1 : t.visaRequired = false)
    (h2 : 12 ≤ ageAt t.birth d) (h3 : t.fingerprintImpossible = false) :
    .fingerprints ∈ individualFile t d := by
  have h4 : ¬ ageAt t.birth d < 12 := by omega
  simp [individualFile, fingerprintField, h1, h3, h4]

/-- Art. 18 and Annex V, Part B, of the Code: a refusal of entry. -/
structure Refusal where
  /-- Annex V, Part B: the letters of the grounds of refusal. -/
  grounds : List Char
  /-- Art. 18(1)(a) and (2)(a): the person needs a visa. -/
  visaRequired : Bool
  /-- Art. 18(2)(c): a visa holder registered in the VIS. -/
  inVIS : Bool := true
  /-- Art. 18(2) and (4): a previous file with biometric data exists in the EES. -/
  biometricFileExists : Bool := false
  /-- Art. 18(3): the SIS alert causing the refusal holds the biometric data. -/
  sisAlertBiometrics : Bool := false
  /-- Art. 18(4): ground I because of a threat to internal security. -/
  internalSecurity : Bool := false
  /-- Art. 18(5): the person holds an eMRTD. -/
  eMRTD : Bool := false
  deriving DecidableEq, Repr

/-- Art. 18: biometric data entered on a refusal. -/
inductive RefusalBiometrics where
  /-- Alphanumeric data only (Art. 18(1), 18(3), 18(5) without eMRTD). -/
  | none
  /-- Art. 18(2)(a): facial image (visa holder registered in the VIS). -/
  | facialImage
  /-- Art. 18(2)(b) and (c): facial image and fingerprints. -/
  | facialAndFingerprints
  /-- Art. 18(5): facial image extracted from the eMRTD. -/
  | facialFromChip
  deriving DecidableEq, Repr

/-- Art. 18(2) to (4): whether the grounds trigger the recording of biometric data: B or D;
    H unless the SIS alert holds the biometric data; I on an internal security threat. -/
def biometricTrigger (r : Refusal) : Bool :=
  r.grounds.contains 'B' || r.grounds.contains 'D' ||
  (r.grounds.contains 'H' && !r.sisAlertBiometrics) ||
  (r.grounds.contains 'I' && r.internalSecurity)

/-- Art. 18(1) to (5): the biometric data entered on a refusal (see the assumptions on several
    grounds). -/
def refusalBiometrics (r : Refusal) : RefusalBiometrics :=
  if r.biometricFileExists then .none
  else if biometricTrigger r then
    (if r.visaRequired && r.inVIS then .facialImage else .facialAndFingerprints)
  else if r.grounds.contains 'J' && r.eMRTD then .facialFromChip
  else .none

/-- Regulation 2025/1534, Art. 4(6): at a crossing point without biometric functionalities,
    refusals are recorded without biometric data. -/
def refusalBiometricsAt (biometricBCP : Bool) (r : Refusal) : RefusalBiometrics :=
  if biometricBCP then refusalBiometrics r else .none

/-- Art. 18(1): a refusal on ground F alone (90 days already used) records no biometric data. -/
theorem groundF_alphanumeric (v : Bool) :
    refusalBiometrics { grounds := ['F'], visaRequired := v } = .none := by
  cases v <;> rfl

/-- Art. 18(3): an SIS alert holding the biometric data: none are entered in the EES. -/
theorem sis_biometrics_not_copied (v : Bool) :
    refusalBiometrics { grounds := ['H'], visaRequired := v, sisAlertBiometrics := true } =
      .none := by
  cases v <;> rfl

/-- Art. 24a: a screening hit requires a refusal record on ground B, D, H, I or J. -/
def screeningHit (refusalGrounds : List Char) : Bool :=
  refusalGrounds.any (fun g => g == 'B' || g == 'D' || g == 'H' || g == 'I' || g == 'J')

/-! ## Art. 11: the automated calculator -/

/-- Art. 11 with Art. 6(1) of the Code: presence on day `n`, counting the earlier stays `h` and
    a continuous stay from day `s` onwards. -/
def presenceFrom (h : List SchengenBorders.Stay) (s n : Nat) : Bool :=
  SchengenBorders.presence h n || decide (s ≤ n)

/-- Art. 11(2)(a) and Art. 3(1)(8): day `s + i` of a stay from day `s` respects the 90/180-day
    rule (the days after `s + i` do not count in its window). -/
def dayFits (h : List SchengenBorders.Stay) (s i : Nat) : Bool :=
  decide (SchengenBorders.windowDays (presenceFrom h s) (s + i) ≤ 90)

/-- Helper for Art. 11(2)(a): the first day, from `i` on and with `fuel` more steps, that does
    not fit. -/
def firstMisfit (h : List SchengenBorders.Stay) (s : Nat) : Nat → Nat → Nat
  | 0, i => i
  | fuel + 1, i => if dayFits h s i then firstMisfit h s fuel (i + 1) else i

/-- Art. 11(2)(a): the maximum number of days, from the entry date `d`, allowed by the
    90/180-day rule (at most 90). -/
def ruleDays (h : List SchengenBorders.Stay) (d : Date) : Nat := firstMisfit h d.toDays 90 0

/-- Helper for Art. 11(2)(a): bounds of `firstMisfit`. -/
theorem firstMisfit_le (h : List SchengenBorders.Stay) (s : Nat) :
    ∀ fuel i, i ≤ firstMisfit h s fuel i ∧ firstMisfit h s fuel i ≤ i + fuel := by
  intro fuel
  induction fuel with
  | zero => intro i; simp [firstMisfit]
  | succ f ih =>
    intro i
    simp only [firstMisfit]
    split
    · have := ih (i + 1); omega
    · omega

/-- Helper for Art. 11(2)(a): every day before `firstMisfit` fits. -/
theorem firstMisfit_sound (h : List SchengenBorders.Stay) (s : Nat) :
    ∀ fuel i j, i ≤ j → j < firstMisfit h s fuel i → dayFits h s j = true := by
  intro fuel
  induction fuel with
  | zero => intro i j h1 h2; simp [firstMisfit] at h2; omega
  | succ f ih =>
    intro i j h1 h2
    simp only [firstMisfit] at h2
    split at h2
    · rename_i hfit
      by_cases hij : i = j
      · subst hij; exact hfit
      · exact ih (i + 1) j (by omega) h2
    · omega

/-- Helper for Art. 11(2)(a): when the fuel is not exhausted, `firstMisfit` does not fit. -/
theorem firstMisfit_stops (h : List SchengenBorders.Stay) (s : Nat) :
    ∀ fuel i, firstMisfit h s fuel i < i + fuel → dayFits h s (firstMisfit h s fuel i) = false := by
  intro fuel
  induction fuel with
  | zero => intro i h1; simp [firstMisfit] at h1
  | succ f ih =>
    intro i h1
    simp only [firstMisfit] at h1 ⊢
    split
    · rename_i hfit
      simp only [hfit, ↓reduceIte] at h1
      exact ih (i + 1) (by omega)
    · rename_i hfit
      simpa using hfit

/-- Art. 11(2)(a) and Art. 3(1)(8): the calculator never allows more than 90 days. -/
theorem ruleDays_le_90 (h : List SchengenBorders.Stay) (d : Date) : ruleDays h d ≤ 90 := by
  have := (firstMisfit_le h d.toDays 90 0).2; simpa [ruleDays] using this

/-- Art. 11(2)(a): every day of the allowed stay respects the 90/180-day rule. -/
theorem ruleDays_sound (h : List SchengenBorders.Stay) (d : Date) (j : Nat)
    (hj : j < ruleDays h d) : dayFits h d.toDays j = true :=
  firstMisfit_sound h d.toDays 90 0 j (Nat.zero_le _) hj

/-- Art. 11(2)(a): the allowed stay is maximal: below 90 days, one more day would breach the
    rule. -/
theorem ruleDays_maximal (h : List SchengenBorders.Stay) (d : Date) (hlt : ruleDays h d < 90) :
    dayFits h d.toDays (ruleDays h d) = false :=
  firstMisfit_stops h d.toDays 90 0 (by simpa [ruleDays] using hlt)

/-- Arts. 11 and 16(2)(d) to (f): a short-stay visa, as recorded in the EES. -/
structure Visa where
  /-- Art. 16(2)(d): end of the validity of the visa. -/
  validUntil : Date
  /-- Art. 16(2)(e): duration of stay authorised by the visa, in days. -/
  durationDays : Nat
  /-- Days already used under this visa. -/
  daysUsed : Nat := 0
  /-- Art. 16(2)(e): number of entries authorised (`none` for a multiple-entry visa). -/
  entries : Option Nat := none
  /-- Art. 11(5): entries already made into Member States applying the acquis in full. -/
  entriesUsed : Nat := 0
  /-- Art. 11(6) and 16(2)(f): limited territorial validity under Art. 25(1)(b) of the Visa
      Code. -/
  ltv : Bool := false
  /-- Art. 3(1)(10) and 16(2)(g): national short-stay visa. -/
  national : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(2)(a): days left under the visa's authorised duration. -/
def Visa.daysLeft (v : Visa) : Nat := v.durationDays - v.daysUsed

/-- Art. 11(4)(b): days of validity left from `d` (inclusive). -/
def Visa.validityDays (v : Visa) (d : Date) : Nat := v.validUntil.toDays + 1 - d.toDays

/-- Art. 11(2)(a), (3), (4) and (6): the maximum duration of authorised stay on entry on `d`,
    with earlier stays `h`, an optional visa, in a Member State applying the acquis in full
    (`full`) or not. -/
def maxAuthorisedStay (h : List SchengenBorders.Stay) (d : Date) (v : Option Visa)
    (full : Bool) : Nat :=
  match v with
  | none => ruleDays h d
  | some v =>
    if !full then
      (if v.national then ruleDays h d else min (ruleDays h d) (v.validityDays d))
    else if v.ltv then min v.daysLeft (v.validityDays d)
    else min (ruleDays h d) (min v.daysLeft (v.validityDays d))

/-- Art. 11(2)(a) and Art. 3(1)(8): outside the Art. 11(6) case, the calculator never exceeds
    90 days. -/
theorem maxAuthorisedStay_le_90 (h : List SchengenBorders.Stay) (d : Date) (v : Option Visa)
    (full : Bool) (hv : ∀ w, v = some w → full = true → w.ltv = false) :
    maxAuthorisedStay h d v full ≤ 90 := by
  have h90 := ruleDays_le_90 h d
  unfold maxAuthorisedStay
  cases v with
  | none => exact h90
  | some w =>
    simp only
    cases hf : full
    · simp only [Bool.not_false, ↓reduceIte]
      split <;> omega
    · have hl := hv w rfl hf
      simp [hl]
      omega

/-- Art. 11(6): a visa with limited territorial validity is followed even beyond the 90/180-day
    rule: an example where it allows 30 days after 90 days already spent. -/
theorem ltv_beyond_90 :
    maxAuthorisedStay [{ entryDate := ⟨2026, 1, 1⟩, exitDate := ⟨2026, 3, 31⟩ }] ⟨2026, 4, 1⟩
      (some { validUntil := ⟨2026, 5, 31⟩, durationDays := 30, ltv := true }) true = 30 := by
  decide

/-- Art. 11(2)(a) and 11(5): the entries of a one- or two-entry visa are exhausted (only entries
    into Member States applying the acquis in full count; no check on entry into the others). -/
def entriesExhausted (v : Visa) (full : Bool) : Bool :=
  full && match v.entries with
    | some n => decide (n ≤ v.entriesUsed)
    | none => false

/-- Art. 11(5): no entry check at the entry into a Member State not yet applying the acquis in
    full. -/
theorem entries_not_checked_notFull (v : Visa) : entriesExhausted v false = false := rfl

/-- Art. 11(2)(b): remaining authorised stay on day `c`, for a stay of `len` authorised days
    from the entry date. -/
def remainingStay (entry : Date) (len : Nat) (c : Date) : Nat :=
  entry.toDays + len - c.toDays

/-- Art. 11(2)(b) and (c): days of overstay on day `c` (day `c` included). -/
def overstayDays (entry : Date) (len : Nat) (c : Date) : Nat :=
  c.toDays + 1 - (entry.toDays + len)

/-- Art. 11(2)(b): the calculator shows either a remaining stay or an overstay, never both. -/
theorem remaining_or_overstay (entry : Date) (len : Nat) (c : Date) :
    (0 < remainingStay entry len c ↔ overstayDays entry len c = 0) := by
  unfold remainingStay overstayDays; omega

/-- Art. 3(1)(19), Art. 12(1) and Art. 16(4): a person is an overstayer when the exit (or, with
    no exit, the day `today`) comes after the last authorised day. -/
def isOverstayer (entry : Date) (len : Nat) (exit : Option Date) (today : Date) : Bool :=
  match exit with
  | some x => decide (entry.toDays + len ≤ x.toDays)
  | none => decide (entry.toDays + len ≤ today.toDays)

/-- Art. 11(1), Art. 2(4) and Regulation 2025/1534, Art. 5(6): whether the calculator's result
    is used for a traveller of category `c` on date `d`. -/
def calculatorUsed (c : SchengenBorders.Category) (d : Date) : Bool :=
  calculatorApplies c && calculatorBinding d

/-- Regulation 2025/1534, Art. 5(6)(a): during the progressive start the calculator is
    disregarded. -/
theorem calculator_disregarded (c : SchengenBorders.Category) :
    calculatorUsed c ⟨2026, 1, 15⟩ = false := by
  cases c <;> decide

/-- Art. 13(3) and (6): the carrier web service answers NOT OK when the entries of a one- or
    two-entry Schengen visa are exhausted; national short-stay visas are not checked. -/
def carrierAnswerOk (v : Visa) : Bool := v.national || !entriesExhausted v true

/-- Art. 13(4): carrier logs are kept for two years. -/
def carrierLogYears : Nat := 2

/-! ## Art. 34: retention -/

/-- Helper for Art. 34: more months never give an earlier date. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {a b : Nat} (h : a ≤ b) :
    d.addMonths a ≤ d.addMonths b := by
  show (d.addMonths a).toDays ≤ (d.addMonths b).toDays
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
  rcases Nat.eq_or_lt_of_le h with rfl | hlt
  · exact Nat.le_refl _
  · have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
    have h2 : min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
        ((d.year * 12 + (d.month - 1) + a) % 12 + 1)) ≤ 31 :=
      Nat.le_trans (Nat.min_le_right _ _) h1
    simp only [Date.addMonths, Date.key]
    omega

/-- Art. 34(1): an entry/exit or refusal record is kept until three years after the date of the
    exit or refusal record. -/
def recordErasure (recordDate : Date) : Date := recordDate.addMonths 36

/-- Art. 34(2): the individual file is kept three years and one day after the last exit or
    refusal record, absent an entry record within the three years. -/
def fileErasure (lastExitOrRefusal : Date) : Date := (lastExitOrRefusal.addMonths 36).addDays 1

/-- Art. 34(3): without an exit record, the data are kept five years after the expiry of the
    authorised stay. -/
def overstayerErasure (authorisedEnd : Date) : Date := authorisedEnd.addMonths 60

/-- Art. 34(3), second sentence: the Member States are informed three months before the
    scheduled erasure of overstayer data. -/
def overstayerNotice (authorisedEnd : Date) : Date := authorisedEnd.addMonths 57

/-- Art. 34(4): records of Art. 2(1)(b) family members: at most one year after exit; without an
    exit record, five years after the last entry record. -/
def familyErasure (exit : Option Date) (lastEntry : Date) : Date :=
  match exit with
  | some x => x.addMonths 12
  | none => lastEntry.addMonths 60

/-- Art. 34(1) and (3): the end of storage of an entry/exit record: three years after the exit,
    or five years after the expiry of the authorised stay without exit record. -/
def retentionEnd (authorisedEnd : Date) (exit : Option Date) : Date :=
  match exit with
  | some x => recordErasure x
  | none => overstayerErasure authorisedEnd

/-- Art. 34(2): the file outlives its last record by one day. -/
theorem file_after_record (x : Date) : recordErasure x < fileErasure x := by
  show (recordErasure x).toDays < (fileErasure x).toDays
  simp [fileErasure, recordErasure]

/-- Art. 34(3): the notice precedes the erasure. -/
theorem notice_before_erasure {e : Date} (he : e.Valid) :
    overstayerNotice e ≤ overstayerErasure e :=
  addMonths_le_addMonths he (by decide)

/-- Art. 34(1) and (3): a traveller who leaves in time is kept no longer than an overstayer
    without exit record. -/
theorem timely_exit_shorter {x e : Date} (hx : x.Valid) (he : e.Valid) (h : x ≤ e) :
    retentionEnd e (some x) ≤ retentionEnd e none := by
  show (x.addMonths 36).toDays ≤ (e.addMonths 60).toDays
  have h1 : (x.addMonths 36).toDays ≤ (e.addMonths 36).toDays := Date.addMonths_mono hx he h 36
  have h2 : (e.addMonths 36).toDays ≤ (e.addMonths 60).toDays :=
    addMonths_le_addMonths he (by decide)
  exact Nat.le_trans h1 h2

/-- Art. 34(1) and (3), counterexample: "no exit record means the longest retention" fails: a
    very late exit (four years after the expiry) is kept longer than five years after expiry. -/
theorem late_exit_longer :
    retentionEnd ⟨2026, 3, 31⟩ none < retentionEnd ⟨2026, 3, 31⟩ (some ⟨2030, 4, 1⟩) := by
  decide

/-- Art. 34(4): family members' records are kept no longer than other records after exit. -/
theorem family_shorter {x : Date} (hx : x.Valid) (e : Date) :
    familyErasure (some x) e ≤ recordErasure x :=
  addMonths_le_addMonths hx (by decide)

/-! ## Access: Arts. 9, 13, 23 to 27, 31 to 33, 52 -/

/-- Art. 9: authorities with access to the EES. -/
inductive Authority where
  /-- Arts. 9(2) and 23: border authorities. -/
  | border
  /-- Arts. 9(2) and 24: visa authorities. -/
  | visa
  /-- Arts. 9(2) and 26: immigration authorities. -/
  | immigration
  /-- Arts. 9(2a) and 25b: ETIAS National Units (read-only). -/
  | etiasNationalUnit
  /-- Arts. 9(2b) and 24a: screening authorities. -/
  | screening
  /-- Arts. 9(3) and 29: designated authorities, through a central access point. -/
  | designated
  /-- Arts. 30 and 33: Europol, through its central access point. -/
  | europol
  /-- Art. 13(3): carriers (web service only). -/
  | carrier
  deriving DecidableEq, Repr

/-- Art. 9: what an authority may do. -/
inductive Operation where
  /-- Art. 9(1) and (2): enter, amend or erase data. -/
  | write
  /-- Art. 9: consult data. -/
  | consult
  /-- Arts. 11(2), 24(3) and 26(2): consult the automated calculator. -/
  | calculator
  /-- Art. 27: biometric identification search. -/
  | identify
  /-- Art. 13(3): OK/NOT OK answer of the web service. -/
  | webService
  deriving DecidableEq, Repr

/-- Arts. 9, 13(3), 23, 24, 24a, 25b, 26, 27 and 31 to 33: the operations open to each
    authority (law enforcement consultation only under the conditions of Arts. 32 and 33). -/
def mayDo : Authority → Operation → Bool
  | .border, .webService => false
  | .border, _ => true
  | .immigration, .webService => false
  | .immigration, _ => true
  | .visa, .write => true
  | .visa, .consult => true
  | .visa, .calculator => true
  | .visa, _ => false
  | .etiasNationalUnit, .consult => true
  | .screening, .consult => true
  | .designated, .consult => true
  | .europol, .consult => true
  | .carrier, .webService => true
  | _, _ => false

/-- Arts. 9(2a) and 25b(2): ETIAS National Units have read-only access. -/
theorem etias_readOnly : mayDo .etiasNationalUnit .write = false := rfl

/-- Art. 13(3): carriers see only the web service answer. -/
theorem carrier_only_webService (o : Operation) (h : mayDo .carrier o = true) :
    o = .webService := by
  cases o <;> simp_all [mayDo]

/-- Art. 32(2) and (3): purposes of law enforcement access. -/
inductive LEPurpose where
  /-- Art. 32(2): identifying an unknown suspect, perpetrator or suspected victim. -/
  | identification
  /-- Art. 32(3): travel history of a known person. -/
  | travelHistory
  deriving DecidableEq, Repr

/-- Arts. 31 and 32: a request by a designated authority. -/
structure LERequest where
  /-- Art. 32(1)(a): necessary for a terrorist or other serious criminal offence. -/
  necessary : Bool
  /-- Art. 32(1)(b): necessary and proportionate in a specific case. -/
  proportionate : Bool
  /-- Art. 32(1)(c): evidence or reasonable grounds that the consultation will contribute. -/
  reasonableGrounds : Bool
  /-- Art. 32(2) or (3). -/
  purpose : LEPurpose
  /-- Art. 32(2)(a): prior search in national databases. -/
  priorNationalSearch : Bool := false
  /-- Art. 32(2)(b): search with fingerprints. -/
  fingerprintSearch : Bool := false
  /-- Art. 32(2)(b): comparisons technically available under Decision 2008/615/JHA. -/
  prumAvailable : Bool := true
  /-- Art. 32(2)(b): date the Prüm search was launched. -/
  prumLaunched : Option Date := none
  /-- Art. 32(2)(b): the Prüm search has been fully carried out. -/
  prumCompleted : Bool := false
  /-- Art. 32(2), second subparagraph: urgency (imminent danger to life). -/
  urgency : Bool := false
  /-- Art. 32(2), second subparagraph: reasonable grounds that Prüm would not verify the
      identity. -/
  prumUseless : Bool := false
  deriving DecidableEq, Repr

/-- Art. 32(2)(b): the Prüm condition on day `today`: not applicable, fully carried out, or not
    carried out within two days of its launch. -/
def prumOk (r : LERequest) (today : Date) : Bool :=
  !r.fingerprintSearch || !r.prumAvailable || r.prumCompleted ||
  match r.prumLaunched with
  | some l => decide (l.addDays 2 ≤ today)
  | none => false

/-- Art. 32(1) to (3): whether a designated authority may consult the EES on `today`. -/
def designatedAccess (r : LERequest) (today : Date) : Bool :=
  r.necessary && r.proportionate && r.reasonableGrounds &&
  (r.purpose == .travelHistory || r.urgency || r.prumUseless ||
    (r.priorNationalSearch && prumOk r today))

/-- Art. 32(1): the three general conditions are always required. -/
theorem designated_needs_general (r : LERequest) (today : Date)
    (h : designatedAccess r today = true) :
    r.necessary = true ∧ r.proportionate = true ∧ r.reasonableGrounds = true := by
  simp only [designatedAccess, Bool.and_eq_true] at h
  exact ⟨h.1.1.1, h.1.1.2, h.1.2⟩

/-- Art. 32(4): search keys for identification. -/
inductive SearchKey where
  /-- Art. 32(4)(a): fingerprints (including latent). -/
  | fingerprints
  /-- Art. 32(4)(b): facial image. -/
  | facialImage
  /-- Alphanumeric data (allowed only for travel history, Art. 32(5)). -/
  | alphanumeric
  deriving DecidableEq, Repr

/-- Art. 32(4): identification searches use fingerprints of visa-exempt persons or FTD holders,
    or facial images. -/
def identificationKeyOk (k : SearchKey) (visaRequired ftd : Bool) : Bool :=
  match k with
  | .fingerprints => !visaRequired || ftd
  | .facialImage => true
  | .alphanumeric => false

/-- Art. 33(1) and (2): Europol access: the three conditions and, for identification, a prior
    unsuccessful check of the databases accessible to Europol. -/
def europolAccess (necessary proportionate reasonableGrounds : Bool) (purpose : LEPurpose)
    (ownDatabasesFailed : Bool) : Bool :=
  necessary && proportionate && reasonableGrounds &&
  (purpose == .travelHistory || ownDatabasesFailed)

/-- Art. 31(2): ex post verification of an urgent request at the latest seven working days after
    its processing (day number; holidays `hol`). -/
def expostDeadline (hol : List Date) (processed : Date) : Nat :=
  Institutions.AccessToDocuments.addWorkingDays hol processed.toDays 7

/-- Art. 52(1): reply to a data subject's request within 45 days of receipt (Regulation
    1182/71). -/
def replyDeadline (hol : List Date) (receipt : Date) : Nat :=
  Reg1182_71.periodEnd hol receipt (.days 45)

/-- Art. 52(2): check by the Member State addressed within 30 days, or, where the Member State
    responsible must be consulted, contact within seven days and check within 30 days of the
    contact (`contact`, the actual contact date). -/
def checkDeadline (hol : List Date) (receipt : Date) (contact : Option Date) : Nat :=
  match contact with
  | none => Reg1182_71.periodEnd hol receipt (.days 30)
  | some c => Reg1182_71.periodEnd hol c (.days 30)

/-- Art. 52(2): the deadline to contact the Member State responsible. -/
def contactDeadline (hol : List Date) (receipt : Date) : Nat :=
  Reg1182_71.periodEnd hol receipt (.days 7)

/-- Art. 52(1): the reply deadline falls at least 45 days after receipt. -/
theorem reply_after_45 (hol : List Date) (receipt : Date) :
    receipt.toDays + 45 ≤ replyDeadline hol receipt :=
  Reg1182_71.days_le_periodEnd hol receipt 45

/-- Art. 52(1): a later request never has an earlier reply deadline. -/
theorem reply_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    replyDeadline hol a ≤ replyDeadline hol b :=
  Reg1182_71.periodEnd_days_mono h hol 45

/-! ### Art. 68 of 32017R2226: committee procedure -/

/-- Art. 68(1) of 32017R2226: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art68Committee : String := "a committee"

/-- Art. 68(2) of 32017R2226: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art68ExaminationProcedure : Bool := true

/-- Art. 68(2) of 32017R2226: no provision that a missing opinion bars adoption. -/
def art68NoOpinionBars : Bool := false

end EuLaw.Migration.EntryExitSystem

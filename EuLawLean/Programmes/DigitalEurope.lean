import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Programmes.CERV

/-!
# Digital Europe Programme: Regulation (EU) 2021/694

Regulation (EU) 2021/694 of the European Parliament and of the Council of 29 April 2021
establishing the Digital Europe Programme and repealing Decision (EU) 2015/2240, OJ L 166,
11.5.2021, p. 1, ELI <http://data.europa.eu/eli/reg/2021/694/oj>.

Version used: the consolidated text `02021R0694-20251223`, retrieved from CELLAR. It includes
the three amending acts recorded by CELLAR, whose texts were also read in this run:

* M1, Regulation (EU) 2023/1781 (Chips Act), OJ L 229, 18.9.2023, p. 1, in force on the third
  day following publication (21 September 2023): Specific Objective 6 (Art. 8a), new Art. 9(1)
  and (2), Art. 11(2) and Art. 12(6) extended to Specific Objective 6, Arts. 13(3) and 14(4).
* M2, Regulation (EU) 2025/38 (Cyber Solidarity Act), OJ L, 2025/38, 15.1.2025, in force on the
  twentieth day (4 February 2025): Art. 6(1)(aa) and (g), Art. 9(2)(b) to (d) replaced,
  Art. 9(8), Art. 12(5a), (5b) and (6), Art. 14(2), Art. 16a, Art. 19; corrected by the
  corrigendum C1 (OJ L, 6.11.2025), which restores "Specific Objectives 1, 2 and 6" in
  Art. 12(6) (the Cyber Solidarity Act had written "1 and 2").
* M3, Regulation (EU) 2025/2653 (incentivising defence-related investment, ReArm Europe), OJ L,
  2025/2653, 22.12.2025, in force on the day following publication (23 December 2025):
  Art. 3(1)(c) (dual use), Art. 4(1)(d) (AI Factories and AI Gigafactories), Art. 6(1)(e) and
  (f), Art. 8(1)(a), Art. 12(5) (dual-use actions under any objective), Art. 20(1)(d), Annex I.

No amending act later than the consolidated version is recorded. The STEP Regulation 2024/795
does not appear among the acts amending this Regulation, neither in CELLAR nor in the
consolidated text. CELLAR links no judgment of the Court of Justice to this Regulation; none is
cited. Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1 and Art. 9(1): the Programme runs for the MFF 2021-2027, 1 January 2021 to
  31 December 2027.
* Art. 2(4): international organisation of European interest (majority of Member States or
  headquarters in a Member State); Art. 2(12): exascale is 10^18 operations per second.
* Art. 3(2): six specific objectives since the Chips Act (five originally); Art. 3(1)(c):
  dual-use aim since 23 December 2025.
* Art. 4(1)(d): AI Factories and AI Gigafactories under Specific Objective 1 since 23 December
  2025. Arts. 4(2), 5(3), 6(2), 7(2), 8(2): primary implementation channel of each objective;
  the EU Cybersecurity Reserve is implemented by the Commission and ENISA. Art. 8a: Specific
  Objective 6 pursues Art. 4(2)(a) to (d) of the Chips Act.
* Art. 9(1) and (2): envelope and indicative split, in three versions:
  original EUR 7 588 000 000 (2 226 914 000; 2 061 956 000; 1 649 566 000; 577 347 000;
  1 072 217 000, exact sum); Chips Act EUR 8 168 000 000 (2 019 914 000; 1 663 956 000;
  1 399 566 000; 507 347 000; 1 002 217 000; 1 575 000 000, exact sum); Cyber Solidarity Act
  points (b) to (d) replaced by 1 760 806 000, 1 372 020 000 and 482 640 000 without changing
  paragraph 1, so that since 4 February 2025 the indicative split adds up to
  EUR 8 212 597 000, EUR 44 597 000 more than the envelope (`current_split_exceeds`).
* Art. 9(5) to (8): shared-management transfers for the benefit of the Member State, transfer
  back of uncommitted resources, retroactive eligibility from 1 January 2021, automatic carry-over
  of Reserve and mutual-assistance appropriations to 31 December of the following year.
* Art. 10: association of third countries, same four categories and specific-agreement
  conditions as CERV Art. 8 (reused); Art. 10(2): without prejudice to Art. 12(5).
* Art. 11(2): cooperation under Specific Objectives 1, 2, 3 (and 6 since the Chips Act) is
  subject to Art. 12.
* Art. 12(5), (5a), (5b), (6): exclusion of associated-country and third-country-controlled
  entities, its scope (Specific Objective 3; dual-use actions under any objective since
  23 December 2025), the two exceptions for third-country-controlled entities (Alert System and
  Reserve), and the conditional participation under Specific Objectives 1, 2 and 6.
* Art. 14(2): procurement as the primary form; grants, prizes; financial instruments only within
  blending operations; grants for innovative procurement only to contracting authorities or
  entities; single request enough for the Reserve central purchasing.
* Art. 16(1), (2), (6), (7): initial network of European Digital Innovation Hubs, at least one
  per Member State unless no candidate; four designation criteria; activities; funding only by
  grants.
* Art. 18: eligible legal entities; non-associated third countries only where necessary, at
  their own cost unless the work programme says otherwise; natural persons only for grants under
  Specific Objective 4; Art. 18(4) grounds for limiting participation.
* Art. 19: grants up to 100 % of eligible costs; direct award by the ECCC without a call to the
  Alert System Member States, Hosting Consortia and, for the Cybersecurity Emergency Mechanism,
  Member States; pre-application costs of mutual-assistance actions.
* Art. 20(1): three mandatory award elements, plus the trans-European dimension for dual-use
  calls since 23 December 2025.
* Art. 23: cumulative funding and Seal of Excellence (same rules as CERV Art. 13, reused).
* Art. 24(6): work programmes adopted by implementing act for Specific Objectives 2, 4 and 5 and
  for direct-management actions under Specific Objectives 1 and 3.
* Art. 26(2) and (3): interim evaluation by 1 January 2025, final evaluation by
  31 December 2031.
* Art. 30(2) and (6): delegation until 31 December 2028; objection period of two months,
  extendable by two.
* Arts. 32 to 34: repeal of Decision 2015/2240 from 1 January 2021; old rules continue for
  actions under Regulation 283/2014 and Decision 2015/2240; appropriations beyond 2027; entry
  into force on publication (11 May 2021), application from 1 January 2021.

## Assumptions

1. Art. 9(2) is "indicative": the excess of the split over the envelope since the Cyber
   Solidarity Act is modelled as a fact, not as a rule; commitments are checked against the
   envelope of Art. 9(1) (`withinEnvelope`).
2. Art. 12(5): a restriction that does not meet the conditions of the version in force (scope,
   duly justified security reasons and, since 23 December 2025, proportionality and strict
   necessity) is disregarded, so the entity stays eligible. Where both Art. 12(5) and
   Art. 12(6) could apply to the same action, the exclusion prevails.
3. Art. 12(5a) and (5b) concern only entities established in the Union and controlled from third
   countries; entities established in associated countries are never covered by them.
4. The corrigendum C1 applies from the entry into force of the Cyber Solidarity Act, so
   Art. 12(6) covers Specific Objective 6 throughout from the Chips Act onwards.
5. Art. 16(1): "the first year of the implementation of the Programme" is calendar year 2021.
   Art. 16(6): a hub must perform activities (a), (b), (c) and (e) and at least one thematic
   service under (d), as the last subparagraph frees it from providing all of them.
6. Art. 26(2): implementation started on 1 January 2021 (Art. 34); four years later is
   1 January 2025 under Reg. 1182/71 Art. 3(2)(c), as in CERV.
7. Art. 18(2) covers every legal entity established in a non-associated third country; other
   international organisations are not separately modelled.
8. Qualitative duties (security self-assessment, ethics checks, award criteria content, hub
   criteria) are Boolean inputs.

Not modelled: Arts. 13, 15, 22, 25, 27 to 29 and 31, and Annexes I to III, beyond the
references above.
-/

namespace EuLaw.Programmes.DigitalEurope

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions (MemberState allStates)
open EuLaw.Institutions

/-! ## Dates and versions (Arts. 1, 32 to 34) -/

/-- Art. 34: publication in the OJ (OJ L 166, 11.5.2021). -/
def published : Date := ⟨2021, 5, 11⟩

/-- Art. 34, first paragraph: entry into force on the day of publication. -/
def entryIntoForce : Date := OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 34, second paragraph: application from 1 January 2021. -/
def applicationDate : Date := ⟨2021, 1, 1⟩

/-- Arts. 1 and 9(1): first day of the Programme period. -/
def periodStart : Date := ⟨2021, 1, 1⟩

/-- Arts. 1 and 9(1): last day of the Programme period. -/
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Arts. 1 and 9(1): whether a day falls within the Programme period 2021-2027. -/
def inPeriod (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ periodEnd)

/-- Art. 32: Decision (EU) 2015/2240 is repealed with effect from 1 January 2021. -/
def repealOfDecision2015_2240 : Date := ⟨2021, 1, 1⟩

/-- Art. 34: the Regulation applies retroactively, before its entry into force. -/
theorem applies_before_in_force : applicationDate < entryIntoForce := by decide

/-- Art. 34: entry into force on 11 May 2021. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2021, 5, 11⟩ := by decide

/-- Art. 8a and Art. 9 (version M1): publication of the Chips Act, Regulation (EU) 2023/1781. -/
def chipsPublished : Date := ⟨2023, 9, 18⟩

/-- Art. 8a (version M1): the Chips Act enters into force on the third day following
    publication (its Art. 42). -/
def chipsInForce : Date :=
  OfficialJournal.entryIntoForce chipsPublished (some (.nthDayFollowing 3))

/-- Art. 9(2)(b) to (d) (version M2): publication of the Cyber Solidarity Act 2025/38. -/
def csaPublished : Date := ⟨2025, 1, 15⟩

/-- Art. 9(2)(b) to (d) (version M2): the Cyber Solidarity Act enters into force on the
    twentieth day following publication. -/
def csaInForce : Date := OfficialJournal.entryIntoForce csaPublished none

/-- Art. 12(5) (version M3): publication of Regulation (EU) 2025/2653. -/
def defencePublished : Date := ⟨2025, 12, 22⟩

/-- Art. 12(5) (version M3): Regulation 2025/2653 enters into force on the day following
    publication. -/
def defenceInForce : Date := OfficialJournal.entryIntoForce defencePublished (some .dayFollowing)

/-- Art. 9 and Art. 12: the entry-into-force dates of the amending acts. -/
theorem amendment_dates :
    chipsInForce = ⟨2023, 9, 21⟩ ∧ csaInForce = ⟨2025, 2, 4⟩ ∧
      defenceInForce = ⟨2025, 12, 23⟩ := by decide

/-- Art. 9 and Art. 12: the amendments entered into force in order, all after the Regulation. -/
theorem amendments_in_order :
    entryIntoForce < chipsInForce ∧ chipsInForce < csaInForce ∧ csaInForce < defenceInForce ∧
      defenceInForce ≤ periodEnd := by decide

/-- Arts. 3, 9 and 12: the successive versions of the Regulation. -/
inductive Version where
  /-- The OJ text of 11 May 2021. -/
  | original
  /-- As amended by the Chips Act 2023/1781 (M1). -/
  | chips2023
  /-- As amended by the Cyber Solidarity Act 2025/38 (M2), with corrigendum C1. -/
  | csa2025
  /-- As amended by Regulation 2025/2653 (M3), the version in force. -/
  | defence2025
  deriving DecidableEq, Repr

/-- Arts. 3, 9 and 12: chronological rank of a version. -/
def Version.rank : Version → Nat
  | .original => 0
  | .chips2023 => 1
  | .csa2025 => 2
  | .defence2025 => 3

/-- Arts. 3, 9 and 12: the version in force on a day. -/
def versionAt (d : Date) : Version :=
  if defenceInForce.toDays ≤ d.toDays then .defence2025
  else if csaInForce.toDays ≤ d.toDays then .csa2025
  else if chipsInForce.toDays ≤ d.toDays then .chips2023
  else .original

/-- Arts. 3, 9 and 12: the version in force only moves forward in time. -/
theorem versionAt_mono {a b : Date} (h : a ≤ b) : (versionAt a).rank ≤ (versionAt b).rank := by
  have hab : a.toDays ≤ b.toDays := h
  have o1 : chipsInForce.toDays ≤ csaInForce.toDays := by decide
  have o2 : csaInForce.toDays ≤ defenceInForce.toDays := by decide
  unfold versionAt
  repeat' split
  all_goals simp only [Version.rank]
  all_goals omega

/-! ## Objectives (Arts. 3 to 8a) -/

/-- Art. 3(2): the specific objectives. -/
inductive Objective where
  /-- Art. 4: Specific Objective 1, High Performance Computing. -/
  | hpc
  /-- Art. 5: Specific Objective 2, Artificial Intelligence. -/
  | ai
  /-- Art. 6: Specific Objective 3, Cybersecurity and Trust. -/
  | cyber
  /-- Art. 7: Specific Objective 4, Advanced Digital Skills. -/
  | skills
  /-- Art. 8: Specific Objective 5, Deployment and Best Use of Digital Capacities and
      Interoperability. -/
  | deployment
  /-- Art. 8a: Specific Objective 6, Semiconductors (added by the Chips Act). -/
  | semiconductors
  deriving DecidableEq, Repr

/-- Art. 3(2): all specific objectives, in the order of Art. 9(2). -/
def Objective.all : List Objective := [.hpc, .ai, .cyber, .skills, .deployment, .semiconductors]

/-- Art. 3(2): whether a specific objective exists in a version (Specific Objective 6 since the
    Chips Act). -/
def Objective.existsIn (v : Version) : Objective → Bool
  | .semiconductors => decide (1 ≤ v.rank)
  | _ => true

/-- Art. 3(2): the specific objectives of a version. -/
def objectives (v : Version) : List Objective := Objective.all.filter (·.existsIn v)

/-- Art. 3(2): "six interrelated specific objectives" since the Chips Act, five before. -/
theorem objectives_count :
    (objectives .original).length = 5 ∧ (objectives .chips2023).length = 6 ∧
      (objectives .defence2025).length = 6 := by decide

/-- Art. 3(1), second subparagraph, point (c): the dual-use aim, added by Regulation 2025/2653. -/
def dualUseAim (v : Version) : Bool := decide (3 ≤ v.rank)

/-- Art. 4(1)(d): AI Factories and AI Gigafactories are an operational objective of Specific
    Objective 1 since Regulation 2025/2653. -/
def aiGigafactoriesUnderHpc (v : Version) : Bool := decide (3 ≤ v.rank)

/-- Arts. 4(2), 5(3), 6(2), 7(2), 8(2): the primary implementation channel. -/
inductive Channel where
  /-- Art. 4(2): the EuroHPC Joint Undertaking (Regulation 2018/1488). -/
  | euroHpcJU
  /-- Arts. 5(3), 7(2), 8(2): direct management. -/
  | directManagement
  /-- Art. 6(2): the ECCC and the Network of National Coordination Centres (Reg. 2021/887). -/
  | eccc
  /-- Art. 6(2), second sentence: the Commission and ENISA, for the EU Cybersecurity Reserve. -/
  | commissionAndEnisa
  deriving DecidableEq, Repr

/-- Arts. 4(2), 5(3), 6(2), 7(2), 8(2) and 8a: the primary channel of a specific objective;
    for a Reserve action under Specific Objective 3 (since the Cyber Solidarity Act), the
    Commission and ENISA. Art. 8a names no channel for Specific Objective 6 (`none`). -/
def primaryChannel (v : Version) (o : Objective) (reserveAction : Bool) : Option Channel :=
  match o with
  | .hpc => some .euroHpcJU
  | .ai | .skills | .deployment => some .directManagement
  | .cyber => if reserveAction && decide (2 ≤ v.rank) then some .commissionAndEnisa else some .eccc
  | .semiconductors => none

/-- Art. 5(2): funding of an AI action that does not comply with the ethical requirements of
    the work programme may be suspended, terminated or reduced. -/
def aiFundingMayBeCut (o : Objective) (compliesWithEthics : Bool) : Bool :=
  o == .ai && !compliesWithEthics

/-- Art. 17(1): only actions contributing to the objectives of Arts. 3 to 8a are eligible; an
    action under Specific Objective 6 only once it exists. -/
def actionEligible (v : Version) (o : Objective) (contributes : Bool) : Bool :=
  o.existsIn v && contributes

/-! ## Budget (Art. 9) -/

/-- Art. 9: euro amounts are held in cents. -/
def eur (x : Nat) : Nat := x * 100

/-- Art. 9(1): the financial envelope for 2021-2027, in current prices (cents). -/
def envelope : Version → Nat
  | .original => eur 7588000000
  | _ => eur 8168000000

/-- Art. 9(2): the indicative distribution of the envelope (cents). Points (b) to (d) were
    replaced by the Cyber Solidarity Act. -/
def allocation : Version → Objective → Nat
  | .original, .hpc => eur 2226914000
  | .original, .ai => eur 2061956000
  | .original, .cyber => eur 1649566000
  | .original, .skills => eur 577347000
  | .original, .deployment => eur 1072217000
  | .original, .semiconductors => 0
  | .chips2023, .ai => eur 1663956000
  | .chips2023, .cyber => eur 1399566000
  | .chips2023, .skills => eur 507347000
  | _, .hpc => eur 2019914000
  | _, .ai => eur 1760806000
  | _, .cyber => eur 1372020000
  | _, .skills => eur 482640000
  | _, .deployment => eur 1002217000
  | _, .semiconductors => eur 1575000000

/-- Art. 9(2): total of the indicative distribution. -/
def splitTotal (v : Version) : Nat := (Objective.all.map (allocation v)).sum

/-- Art. 9(2): in the original text the split adds up exactly to the envelope. -/
theorem original_split_exact : splitTotal .original = envelope .original := by decide

/-- Art. 9(2): in the Chips Act version the split adds up exactly to the envelope. -/
theorem chips_split_exact : splitTotal .chips2023 = envelope .chips2023 := by decide

/-- Art. 9(2): since the Cyber Solidarity Act the indicative split exceeds the envelope of
    Art. 9(1) by EUR 44 597 000. -/
theorem csa_split_exceeds : splitTotal .csa2025 = envelope .csa2025 + eur 44597000 := by decide

/-- Art. 9(2): the excess remains in the version in force (Regulation 2025/2653 did not touch
    Art. 9). -/
theorem current_split_exceeds :
    splitTotal .defence2025 = envelope .defence2025 + eur 44597000 := by decide

/-- Art. 9(2)(b) to (d): the Cyber Solidarity Act raised Specific Objective 2 by
    EUR 96 850 000 and cut Specific Objectives 3 and 4 by EUR 27 546 000 and EUR 24 707 000;
    the net change is the excess. -/
theorem csa_changes :
    allocation .csa2025 .ai = allocation .chips2023 .ai + eur 96850000 ∧
      allocation .csa2025 .cyber + eur 27546000 = allocation .chips2023 .cyber ∧
      allocation .csa2025 .skills + eur 24707000 = allocation .chips2023 .skills ∧
      eur 96850000 = eur 27546000 + eur 24707000 + eur 44597000 := by decide

/-- Art. 9(1) and (2): the Chips Act financed Specific Objective 6 with EUR 580 000 000 of new
    money and EUR 995 000 000 redeployed from Specific Objectives 1 to 5. -/
theorem chips_semiconductors_funding :
    allocation .chips2023 .semiconductors =
      (envelope .chips2023 - envelope .original) + eur 995000000 ∧
    (Objective.all.map (fun o => allocation .original o - allocation .chips2023 o)).sum =
      eur 995000000 := by decide

/-- Art. 9(1): commitments per specific objective stay within the envelope (the split of
    Art. 9(2) being only indicative). -/
def withinEnvelope (v : Version) (commit : Objective → Nat) : Bool :=
  decide ((Objective.all.map commit).sum ≤ envelope v)

/-- Art. 9(1) and (2): committing the full indicative split of the version in force would
    exceed the envelope. -/
theorem indicative_split_not_within : withinEnvelope .defence2025 (allocation .defence2025) = false :=
  by decide

/-- Art. 9(6): uncommitted transferred resources may go back to the source programme only if the
    Commission has not entered into a legal commitment for them. -/
def transferBackAllowed (legallyCommitted : Bool) : Bool := !legallyCommitted

/-- Art. 9(5): resources transferred from shared management are used for the benefit of the
    Member State concerned. -/
def transferUseOk (source beneficiary : MemberState) : Bool := decide (source = beneficiary)

/-- Art. 9(7): in duly justified cases specified in the financing decision, costs incurred before
    the application are eligible from 1 January 2021; otherwise only from the application. -/
def costEligibleInTime (incurred application : Date) (justified : Bool) : Bool :=
  decide (application ≤ incurred) || (justified && decide (periodStart ≤ incurred))

/-- Art. 9(7): no cost incurred before 2021 and before the application is eligible. -/
theorem no_cost_before_2021 (incurred application : Date) (j : Bool)
    (h1 : incurred < periodStart) (h2 : incurred < application) :
    costEligibleInTime incurred application j = false := by
  have h3 : ¬ (application ≤ incurred) := fun h => absurd h (Nat.not_le.mpr h2)
  have h4 : ¬ (periodStart ≤ incurred) := fun h => absurd h (Nat.not_le.mpr h1)
  simp [costEligibleInTime, h3, h4]

/-- Art. 9(8): appropriations for the EU Cybersecurity Reserve and mutual assistance
    (Art. 6(1)(g)) are carried over automatically, since the Cyber Solidarity Act. -/
def autoCarryOver (v : Version) (reserveOrMutualAssistance : Bool) : Bool :=
  decide (2 ≤ v.rank) && reserveOrMutualAssistance

/-- Art. 9(8): carried-over appropriations of a financial year may be committed and paid up to
    31 December of the following year. -/
def carryOverDeadline (financialYear : Nat) : Date := ⟨financialYear + 1, 12, 31⟩

/-- Art. 33(3): appropriations may be entered beyond 2027 for the Art. 9(4) expenses of actions
    not completed by 31 December 2027. -/
def appropriationAllowed (budgetYear : Nat) (forUncompletedAction : Bool) : Bool :=
  decide (budgetYear ≤ 2027) || forUncompletedAction

/-! ## Association and cooperation (Arts. 10 and 11) -/

/-- Art. 10(1): association of a third country; the four categories and the four conditions of
    the specific agreement of point (d) are those of CERV Art. 8, reused. -/
def associated (c : CERV.Country) : Bool := CERV.associated c

/-- Art. 11(2): cooperation with third countries and organisations under a specific objective is
    subject to Art. 12 for Specific Objectives 1, 2 and 3, and 6 since the Chips Act. -/
def cooperationSubjectToSecurity (v : Version) : Objective → Bool
  | .hpc | .ai | .cyber => true
  | .semiconductors => decide (1 ≤ v.rank)
  | _ => false

/-- Art. 11(1): the costs of cooperation are not covered by the Programme, without prejudice to
    Art. 18 (participation of eligible entities). -/
def cooperationCostCovered (participatesUnderArt18 : Bool) : Bool := participatesUnderArt18

/-! ## Security (Art. 12) -/

/-- Art. 12(5) and (6): the kinds of legal entity relevant to the security restrictions. -/
inductive EntityKind where
  /-- Established, or deemed established, in a Member State and controlled by Member States or
      by nationals of Member States. -/
  | unionControlled
  /-- Established in the Union but controlled from a third country. -/
  | unionThirdControlled
  /-- Established in an associated country (Art. 10). -/
  | associatedCountry
  deriving DecidableEq, Repr

/-- Art. 12(5) and (6): whether the entity is one of the two kinds the work programme may
    restrict. -/
def EntityKind.targeted : EntityKind → Bool
  | .unionControlled => false
  | _ => true

/-- Art. 12(5a) and (5b): whether the entity is established in the Union but controlled from a
    third country. -/
def EntityKind.thirdControlled : EntityKind → Bool
  | .unionThirdControlled => true
  | _ => false

/-- Art. 12: an action, as far as the security rules are concerned. -/
structure Action where
  objective : Objective
  /-- Art. 12(5) (version M3): focused on technologies with dual-use potential. -/
  dualUseFocus : Bool
  /-- Art. 12(5a): implements the European Cybersecurity Alert System. -/
  alertSystem : Bool
  /-- Art. 12(5b): implements the EU Cybersecurity Reserve. -/
  reserve : Bool
  /-- Art. 12(5a)(a) and (5b)(a): real risk that what is needed is not available from
      Union-controlled entities, taking into account the mapping under Regulation 2025/38. -/
  unavailabilityRisk : Bool
  /-- Art. 12(5a)(b) and (5b)(b): the security risk is proportionate to the benefits and does
      not undermine the essential security interests of the Union and its Member States. -/
  riskProportionate : Bool
  deriving Repr

/-- Art. 12(5) and (6): the choices made by the work programme. -/
structure WorkProgramme where
  /-- Art. 12(5): the work programme excludes the targeted entities from the action. -/
  restrict : Bool
  /-- Art. 12(6): the work programme sets security requirements for the targeted entities. -/
  securityRequirements : Bool
  /-- Art. 12(5) and (6): duly justified security reasons. -/
  justified : Bool
  /-- Art. 12(5), last sentence (version M3): the restriction is proportionate. -/
  proportionate : Bool
  /-- Art. 12(5), last sentence (version M3): the restriction is strictly necessary. -/
  strictlyNecessary : Bool
  deriving Repr

/-- Art. 12(5): actions open to the restriction: those under Specific Objective 3 and, since
    Regulation 2025/2653, actions focused on dual-use technologies under any objective. -/
def restrictable (v : Version) (a : Action) : Bool :=
  a.objective == .cyber || (decide (3 ≤ v.rank) && a.dualUseFocus)

/-- Art. 12(5): conditions for a lawful restriction in the version in force. -/
def restrictionLawful (v : Version) (wp : WorkProgramme) (a : Action) : Bool :=
  restrictable v a && wp.justified &&
    (decide (v.rank < 3) || (wp.proportionate && wp.strictlyNecessary))

/-- Art. 12(5a) and (5b): since the Cyber Solidarity Act, Art. 12(5) does not apply to
    third-country-controlled Union entities in Alert System or Reserve actions when both
    conditions are met. -/
def exception5a5b (v : Version) (a : Action) : Bool :=
  decide (2 ≤ v.rank) && (a.alertSystem || a.reserve) && a.unavailabilityRisk &&
    a.riskProportionate

/-- Art. 12(6): specific objectives under which the work programme may set security
    requirements: 1 and 2, and 6 since the Chips Act (with corrigendum C1). -/
def conditionsObjective (v : Version) : Objective → Bool
  | .hpc | .ai => true
  | .semiconductors => decide (1 ≤ v.rank)
  | _ => false

/-- Art. 12(5): the entity is excluded from the action. -/
def excludedBy (v : Version) (wp : WorkProgramme) (a : Action) (e : EntityKind) : Bool :=
  e.targeted && wp.restrict && restrictionLawful v wp a && !(e.thirdControlled && exception5a5b v a)

/-- Art. 12(6), first and second subparagraphs: the entity may participate only if it meets the
    security requirements of the work programme. -/
def conditionalBy (v : Version) (wp : WorkProgramme) (a : Action) (e : EntityKind) : Bool :=
  e.targeted && wp.securityRequirements && wp.justified &&
    (conditionsObjective v a.objective ||
      (e.thirdControlled && a.objective == .cyber && exception5a5b v a))

/-- Art. 12(5) and (6): outcome for an entity. -/
inductive Access where
  | eligible
  /-- Art. 12(6): eligible only if it complies with the security requirements. -/
  | conditional
  /-- Art. 12(5): not eligible. -/
  | excluded
  deriving DecidableEq, Repr

/-- Art. 12(5) and (6): access of an entity to an action (exclusion prevails, Assumption 2). -/
def access (v : Version) (wp : WorkProgramme) (a : Action) (e : EntityKind) : Access :=
  if excludedBy v wp a e then .excluded
  else if conditionalBy v wp a e then .conditional
  else .eligible

/-- Art. 12(5): characterisation of exclusion. -/
theorem access_excluded_iff (v : Version) (wp : WorkProgramme) (a : Action) (e : EntityKind) :
    access v wp a e = .excluded ↔ excludedBy v wp a e = true := by
  unfold access
  by_cases h1 : excludedBy v wp a e = true <;> by_cases h2 : conditionalBy v wp a e = true <;>
    simp [h1, h2]

/-- Art. 12(5) and (6): entities established in a Member State and controlled from the Union are
    never restricted. -/
theorem unionControlled_eligible (v : Version) (wp : WorkProgramme) (a : Action) :
    access v wp a .unionControlled = .eligible := by
  simp [access, excludedBy, conditionalBy, EntityKind.targeted]

/-- Art. 12(5): an exclusion needs an action within its scope. -/
theorem excluded_restrictable {v : Version} {wp : WorkProgramme} {a : Action} {e : EntityKind}
    (h : access v wp a e = .excluded) : restrictable v a = true := by
  rw [access_excluded_iff] at h
  cases hr : restrictable v a
  · simp [excludedBy, restrictionLawful, hr] at h
  · rfl

/-- Art. 12(5): the scope is Specific Objective 3 or, since Regulation 2025/2653, dual-use
    actions. -/
theorem restrictable_scope {v : Version} {a : Action} (h : restrictable v a = true) :
    a.objective = .cyber ∨ (3 ≤ v.rank ∧ a.dualUseFocus = true) := by
  simpa [restrictable] using h

/-- Art. 12(5): before Regulation 2025/2653 only Specific Objective 3 actions could be
    restricted. -/
theorem restrictable_before_defence {v : Version} (hv : v.rank < 3) (a : Action) :
    restrictable v a = (a.objective == .cyber) := by
  have : ¬ 3 ≤ v.rank := by omega
  simp [restrictable, this]

/-- Art. 12(5a) and (5b): the exceptions never help entities established in associated
    countries (Assumption 3). -/
theorem associated_not_exempted {v : Version} {wp : WorkProgramme} {a : Action}
    (h : wp.restrict = true) (hl : restrictionLawful v wp a = true) :
    access v wp a .associatedCountry = .excluded := by
  rw [access_excluded_iff]
  simp [excludedBy, h, hl, EntityKind.targeted, EntityKind.thirdControlled]

/-- Art. 12(5a) and (5b): when the exception applies, a third-country-controlled Union entity is
    not excluded. -/
theorem exception_not_excluded {v : Version} {wp : WorkProgramme} {a : Action}
    (h : exception5a5b v a = true) : access v wp a .unionThirdControlled ≠ .excluded := by
  rw [Ne, access_excluded_iff]
  simp [excludedBy, h, EntityKind.thirdControlled]

/-- Art. 12(5a) and (5b): the exceptions exist only since the Cyber Solidarity Act. -/
theorem no_exception_before_csa {v : Version} (hv : v.rank < 2) (a : Action) :
    exception5a5b v a = false := by
  have : ¬ 2 ≤ v.rank := by omega
  simp [exception5a5b, this]

/-! ## Forms of funding (Arts. 14 and 19) -/

/-- Art. 14(2): forms of Union funding. -/
inductive Form where
  | procurement
  | grant
  | prize
  /-- Art. 14(2), last subparagraph: only within blending operations. -/
  | financialInstrument
  /-- Any other form of the Financial Regulation. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 14(2), first subparagraph: procurement is the primary form. -/
def primaryForm : Form := .procurement

/-- Art. 14(2): whether a form may be used; financial instruments only within blending
    operations (Art. 22). -/
def formAllowed (f : Form) (withinBlending : Bool) : Bool :=
  match f with
  | .financialInstrument => withinBlending
  | _ => true

/-- Art. 14(2), second subparagraph: a grant for the procurement of innovative goods and services
    only to contracting authorities or entities (Directives 2014/24 and 2014/25). -/
def innovativeProcurementGrantOk (beneficiaryIsContractingAuthority : Bool) : Bool :=
  beneficiaryIsContractingAuthority

/-- Art. 14(2), fifth and sixth subparagraphs: for the EU Cybersecurity Reserve, a request from a
    single associated third country or Union body suffices to mandate the Commission or ENISA as
    central purchasing body (since the Cyber Solidarity Act). -/
def singleRequestSuffices (v : Version) (reserveProcurement : Bool) : Bool :=
  decide (2 ≤ v.rank) && reserveProcurement

/-- Art. 19, first subparagraph: grants may cover up to 100 % of the eligible costs (rate in basis
    points). -/
def grantRateOk (rateBp : Nat) : Bool := decide (rateBp ≤ 10000)

/-- Art. 19: grant amount for eligible costs and a rate in basis points (rounded down). -/
def grantAmount (eligibleCosts rateBp : Nat) : Nat := eligibleCosts * rateBp / 10000

/-- Art. 19: a grant at an allowed rate never exceeds the eligible costs. -/
theorem grant_le_costs (c r : Nat) (h : grantRateOk r = true) : grantAmount c r ≤ c := by
  simp only [grantRateOk, decide_eq_true_eq] at h
  unfold grantAmount
  have : c * r ≤ c * 10000 := Nat.mul_le_mul_left c h
  have h2 : c * r / 10000 ≤ c * 10000 / 10000 := Nat.div_le_div_right this
  simpa using h2

/-- Art. 19: the grant amount grows with the rate. -/
theorem grant_mono_rate (c : Nat) {r s : Nat} (h : r ≤ s) : grantAmount c r ≤ grantAmount c s :=
  Nat.div_le_div_right (Nat.mul_le_mul_left c h)

/-- Art. 19, second and third subparagraphs: recipients of a direct grant by the ECCC without a
    call for proposals. -/
inductive DirectRecipient where
  /-- A Member State selected under Art. 9 of Regulation 2025/38 (Alert System). -/
  | alertSystemMemberState
  /-- A Hosting Consortium under Art. 5 of Regulation 2025/38. -/
  | hostingConsortium
  /-- A Member State, for the Cybersecurity Emergency Mechanism. -/
  | emergencyMechanismMemberState
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 19, second and third subparagraphs: direct award by the ECCC without a call, since the
    Cyber Solidarity Act. -/
def withoutCallAllowed (v : Version) (byECCC : Bool) (r : DirectRecipient) : Bool :=
  decide (2 ≤ v.rank) && byECCC && r != .other

/-- Art. 19, last subparagraph: for mutual-assistance actions (Art. 18 of Regulation 2025/38),
    costs incurred before the application may be eligible in duly justified cases. -/
def mutualAssistanceCostEligible (v : Version) (incurred application : Date) (justified : Bool) :
    Bool :=
  decide (application ≤ incurred) || (decide (2 ≤ v.rank) && justified)

/-! ## European Digital Innovation Hubs (Art. 16) -/

/-- Art. 16(1): the initial network is established during the first year of implementation
    (Assumption 5: by 31 December 2021). -/
def initialNetworkDeadline : Date := ⟨2021, 12, 31⟩

/-- Art. 16(1): at least one hub per Member State, unless there is no candidate there. -/
def initialNetworkOk (hubs : MemberState → Nat) (hasCandidate : MemberState → Bool) : Bool :=
  allStates.all (fun s => !hasCandidate s || decide (1 ≤ hubs s))

/-- Art. 16(1): a network that meets the rule covers every Member State with a candidate. -/
theorem initialNetwork_covers {hubs : MemberState → Nat} {hasCandidate : MemberState → Bool}
    (h : initialNetworkOk hubs hasCandidate = true) (s : MemberState) (hs : s ∈ allStates)
    (hc : hasCandidate s = true) : 1 ≤ hubs s := by
  simp only [initialNetworkOk, List.all_eq_true] at h
  have := h s hs
  simpa [hc] using this

/-- Art. 16(2): the four designation criteria for a candidate entity. -/
structure Candidate where
  /-- Art. 16(2)(a): competences for the hub activities and in an area of Art. 3(2). -/
  competences : Bool
  /-- Art. 16(2)(b): management capacity, staff and infrastructure. -/
  managementCapacity : Bool
  /-- Art. 16(2)(c): operational and legal means to apply Union management rules. -/
  operationalMeans : Bool
  /-- Art. 16(2)(d): financial viability. -/
  financialViability : Bool
  deriving Repr

/-- Art. 16(2): a candidate may be designated only if it meets all four criteria. -/
def Candidate.designable (c : Candidate) : Bool :=
  c.competences && c.managementCapacity && c.operationalMeans && c.financialViability

/-- Art. 16(6): what a hub provides. -/
structure HubActivities where
  /-- Art. 16(6)(a): awareness and access to digital transformation expertise. -/
  awareness : Bool
  /-- Art. 16(6)(b): assistance to businesses and administrations. -/
  assistance : Bool
  /-- Art. 16(6)(c): transfer of expertise between regions. -/
  interregional : Bool
  /-- Art. 16(6)(d): the thematic services provided (AI, HPC, cybersecurity and trust, ...). -/
  thematicServices : Nat
  /-- Art. 16(6)(e): financial support to third parties under Specific Objective 4. -/
  thirdPartySupport : Bool
  deriving Repr

/-- Art. 16(6): a hub performs the listed activities; under point (d) it may specialise
    (Assumption 5: at least one thematic service). -/
def HubActivities.ok (h : HubActivities) : Bool :=
  h.awareness && h.assistance && h.interregional && decide (1 ≤ h.thematicServices) &&
    h.thirdPartySupport

/-- Art. 16(7): funding of a hub under the Programme is in the form of grants only. -/
def hubFundingOk (f : Form) : Bool := f == .grant

/-! ## Eligible entities (Arts. 2 and 18) -/

/-- Art. 2(4): an international organisation is of European interest if the majority of its
    members are Member States or its headquarters are in a Member State. -/
def europeanInterest (members memberStateMembers : Nat) (hqInMemberState : Bool) : Bool :=
  decide (members < 2 * memberStateMembers) || hqInMemberState

/-- Art. 2(12): a computing system is exascale if it executes 10^18 floating operations per
    second. -/
def isExascale (flops : Nat) : Bool := decide (10 ^ 18 ≤ flops)

/-- Art. 18(1) and (2): where a legal entity is established, or what it is. -/
inductive Establishment where
  | memberState
  /-- Art. 18(1)(a)(i): an overseas country or territory linked to a Member State. -/
  | oct
  /-- Art. 18(1)(a)(ii): a third country associated under Arts. 10 and 12. -/
  | associatedCountry
  /-- Art. 18(2): a third country not associated. -/
  | nonAssociatedCountry
  /-- Art. 18(1)(b): created under Union law. -/
  | unionLaw
  /-- Art. 18(1)(b): an international organisation of European interest (Art. 2(4)). -/
  | europeanInterestOrganisation
  deriving DecidableEq, Repr

/-- Art. 18: a participant; natural persons are legal entities under Art. 2(2). -/
structure Participant where
  establishment : Establishment
  naturalPerson : Bool
  deriving Repr

/-- Art. 18(1) to (3): eligibility of a participant for an action under an objective. A
    non-associated third-country entity only where its participation is necessary (Art. 18(2));
    a natural person only for a grant under Specific Objective 4 (Art. 18(3)). -/
def eligible (p : Participant) (o : Objective) (isGrant necessary : Bool) : Bool :=
  (!p.naturalPerson || (o == .skills && isGrant)) &&
    match p.establishment with
    | .nonAssociatedCountry => necessary
    | _ => true

/-- Art. 18(2): a non-associated third-country entity bears its own costs unless the work
    programme provides otherwise. -/
def bearsOwnCosts (e : Establishment) (workProgrammeFunds : Bool) : Bool :=
  e == .nonAssociatedCountry && !workProgrammeFunds

/-- Art. 18(3): natural persons are never eligible outside Specific Objective 4 grants. -/
theorem naturalPerson_only_skills_grants (p : Participant) (o : Objective) (g n : Bool)
    (hp : p.naturalPerson = true) (h : eligible p o g n = true) : o = .skills ∧ g = true := by
  simp only [eligible, hp, Bool.not_true, Bool.false_or, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1

/-- Art. 18(4): grounds on which the work programme may limit participation to Member States
    (and specific associated or other third countries). -/
def limitationAllowed (securityReasons strategicAutonomy : Bool) : Bool :=
  securityReasons || strategicAutonomy

/-! ## Award and evaluation of proposals (Arts. 20, 21 and 23) -/

/-- Art. 20: the elements the award criteria take into account. -/
inductive Criterion where
  /-- Art. 20(1)(a). -/
  | maturity
  /-- Art. 20(1)(b). -/
  | soundness
  /-- Art. 20(1)(c). -/
  | financialObstacles
  /-- Art. 20(1)(d) (version M3): trans-European dimension for dual-use calls. -/
  | transEuropeanDualUse
  /-- Art. 20(2)(a) to (h): elements taken into account where applicable. -/
  | stimulatingEffect | impact | accessibility | transEuropean | geographicBalance
  | sustainability | reuse | synergies
  deriving DecidableEq, Repr

/-- Art. 20(1): elements every call must take into account. -/
def mandatoryCriteria (v : Version) (dualUseCall : Bool) : List Criterion :=
  [.maturity, .soundness, .financialObstacles] ++
    (if decide (3 ≤ v.rank) && dualUseCall then [.transEuropeanDualUse] else [])

/-- Art. 20(1): a call's award criteria take into account every mandatory element. -/
def criteriaOk (v : Version) (dualUseCall : Bool) (used : List Criterion) : Bool :=
  (mandatoryCriteria v dualUseCall).all used.contains

/-- Art. 21: an evaluation committee of `members` experts, `external` of them external
    independent experts (fully or partially external). -/
def committeeOk (members external : Nat) : Bool := decide (0 < members) && decide (external ≤ members)

/-- Art. 23(1): cumulative funding; same rule as CERV Art. 13(1), reused. -/
def cumulativeOk (eligibleCosts : Nat) (cs : List CERV.Contribution) : Bool :=
  CERV.cumulativeOk eligibleCosts cs

/-- Art. 23(2) and Art. 2(11): Seal of Excellence, three cumulative conditions; same rule as
    CERV Art. 13(2), reused. -/
def sealOfExcellence (p : CERV.Proposal) : Bool := CERV.sealOfExcellence p

/-! ## Work programmes, evaluation and delegated acts (Arts. 24, 26, 30) -/

/-- Art. 24(6): the work programme is adopted by implementing act (examination procedure of
    Art. 31(2)) for Specific Objectives 2, 4 and 5, and for direct-management actions under
    Specific Objectives 1 and 3. -/
def wpByImplementingAct (o : Objective) (directManagement : Bool) : Bool :=
  match o with
  | .ai | .skills | .deployment => true
  | .hpc | .cyber => directManagement
  | .semiconductors => false

/-- Art. 26(2): the interim evaluation is due no later than four years after the start of
    implementation (Assumption 6): 1 January 2025. -/
def interimDeadline : Date := Date.ofDays ((Reg1182_71.Period.years 4).lastDay periodStart)

/-- Art. 26(3): the final evaluation is due no later than four years after the end of the period
    of Art. 1: 31 December 2031. -/
def finalDeadline : Date := Date.ofDays ((Reg1182_71.Period.years 4).lastDay periodEnd)

/-- Art. 26: the evaluation deadlines fall in order, the final one after the Programme ends. -/
theorem evaluation_deadlines :
    interimDeadline = ⟨2025, 1, 1⟩ ∧ finalDeadline = ⟨2031, 12, 31⟩ ∧
      interimDeadline < finalDeadline ∧ periodEnd < finalDeadline := by decide

/-- Art. 30(2): the power to adopt delegated acts runs until 31 December 2028. -/
def delegationEnd : Date := ⟨2028, 12, 31⟩

/-- Art. 30(2): whether the Commission may adopt a delegated act on a day. -/
def mayAdoptDelegated (d : Date) : Bool := decide (d ≤ delegationEnd)

/-- Art. 30(6): last day of the objection period, two months after notification, four if
    extended (Reg. 1182/71); same rule as CERV Art. 18(6), reused. -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  CERV.objectionEnd hol notified extended

/-- Art. 30(6): the objection period never ends before the notification. -/
theorem objection_after_notification (hol : List Date) {notified : Date} (hd : notified.Valid)
    (extended : Bool) : notified.toDays ≤ objectionEnd hol notified extended := by
  unfold objectionEnd CERV.objectionEnd
  have h1 := lastDay_le_periodEnd hol notified (.months (if extended then 4 else 2))
  have h2 : notified.toDays ≤ (Period.months (if extended then 4 else 2)).lastDay notified :=
    Date.toDays_le_addMonths hd _
  omega

/-- Art. 33(1): actions initiated under Regulation 283/2014 or Decision 2015/2240 continue to be
    governed by them until closure. -/
def governedByOldRules (initiatedUnderOldActs : Bool) : Bool := initiatedUnderOldActs

/-! ### Art. 31 of 32021R0694: committee procedure -/

/-- Art. 31(1) of 32021R0694: the Commission is assisted by the Digital Europe Programme Coordination Committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art31Committee : String := "the Digital Europe Programme Coordination Committee"

/-- Art. 31(2) of 32021R0694: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art31ExaminationProcedure : Bool := true

/-- Art. 31(2) of 32021R0694: no provision that a missing opinion bars adoption. -/
def art31NoOpinionBars : Bool := false

end EuLaw.Programmes.DigitalEurope

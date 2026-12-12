import EuLawLean.Sanctions.AssetFreeze

/-!
# Sanctions regimes on Iran, Yemen and Libya

Four Council regulations under Article 215 TFEU, with a shared skeleton for what they have in
common (UN Sanctions Committee procedures, the humanitarian carve-out inserted after UNSCR 2664
(2022), the no-claims clause, time limits counted in working days).

* Council Regulation (EU) No 267/2012 of 23 March 2012 concerning restrictive measures against
  Iran (<https://eur-lex.europa.eu/eli/reg/2012/267/oj>), the nuclear (non-proliferation)
  regime, CFSP basis Decision 2010/413/CFSP. Consolidated version used: 02012R0267-20260801
  (1 August 2026, M56 = Council Regulation (EU) 2026/1867), retrieved from CELLAR.
* Council Regulation (EU) 2023/1529 of 20 July 2023 concerning restrictive measures in view of
  Iran's military support to Russia's war of aggression against Ukraine and to armed groups and
  entities in the Middle East and the Red Sea region as well as Iran's actions undermining
  freedom of navigation in the Middle East (<https://eur-lex.europa.eu/eli/reg/2023/1529/oj>),
  CFSP basis Decision (CFSP) 2023/1532. Consolidated version used: 02023R1529-20260801 (M16 =
  Council Regulation (EU) 2026/1891).
* Council Regulation (EU) No 1352/2014 of 18 December 2014 concerning restrictive measures in
  view of the situation in Yemen (<https://eur-lex.europa.eu/eli/reg/2014/1352/oj>), CFSP basis
  Decision 2014/932/CFSP, implementing UNSCR 2140 (2014) and 2216 (2015). Consolidated version
  used: 02014R1352-20240913 (M17 = Commission Implementing Regulation (EU) 2024/2465); no later
  amendment was found in CELLAR on 11 December 2026.
* Council Regulation (EU) 2016/44 of 18 January 2016 concerning restrictive measures in view of
  the situation in Libya (<https://eur-lex.europa.eu/eli/reg/2016/44/oj>), CFSP basis Decision
  (CFSP) 2015/1333, implementing UNSCR 1970 (2011) and following resolutions. Consolidated
  version used: 02016R0044-20261013 (M57 = Council Regulation (EU) 2026/2259).

## Status on 11 December 2026

### Regulation 267/2012 after the JCPOA snapback

* On 28 August 2025 France, Germany and the United Kingdom notified the UN Security Council of
  Iran's significant non-performance of the JCPOA (UNSCR 2231 (2015), para. 11). No resolution
  continuing the lifting was adopted within 30 days, so the UN measures of UNSCR 1696, 1737,
  1747, 1803, 1835 and 1929 were re-imposed on 28 September 2025 (recitals 5 to 7 of
  Regulation 2025/1975). Russia, China and Iran contest the validity of the snapback; the Union
  treats it as effective, so the JCPOA "Termination Day" of 18 October 2025 did not end the
  measures.
* Council Decision (CFSP) 2025/1972 and Council Regulation (EU) 2025/1975 of 29 September 2025
  (in force 30 September 2025, the day after publication) re-imposed all the Union
  nuclear-related measures suspended or terminated under the JCPOA: the export bans on dual-use
  (Annex I) and nuclear (Annex II) items, the authorisation regime for Annex IIA, the oil, gas
  and petrochemical import bans (Arts. 11 to 14a), key equipment (Arts. 8 to 10), naval
  equipment (Arts. 10a to 10c), software (Arts. 10d to 10f), metals (Arts. 15a to 15c), gold
  (Art. 15), banknotes (Art. 16), the investment bans (Arts. 17 to 22), the financial
  restrictions (Arts. 30 to 35, with the EUR 10 000 / 40 000 / 100 000 transfer thresholds) and
  the shipping measures (Arts. 36 to 37b). Implementing Regulations (EU) 2025/1982 (Annex VIII,
  UN designations) and 2025/1980 (Annex IX, autonomous listings) of the same day re-listed the
  persons and entities delisted under the JCPOA.
* Recital 8 of Regulation 2025/1975 and JCPOA para. 37: no retroactive effect for contracts
  concluded before 30 September 2025. Hence the wind-down exemptions "until 1 January 2026" for
  contracts concluded before 30 September 2025 (Arts. 6(d), (e), 10(1), 10c(2), 10f, 12(1)(a),
  12(2), 14(1)(a), 14(2), 15c, 28a(b), 30b(1)); they are spent on 11 December 2026 (theorem
  `windDown_spent`), but they are still modelled because they govern performance in the
  transition period. The exemptions that are not time-limited remain: Arts. 12(1)(b), (c),
  14(1)(b), (c) (reimbursement contracts, oil exported before 30 September 2025), 20 and 21
  (investment contracts concluded before 30 September 2025), 28(b), 28a(a), 39 (production
  sharing agreements awarded before 30 September 2025). Art. 37a (classification services)
  applies from 1 January 2026.
* Later amendments: Council Regulation (EU) 2026/759 of 30 March 2026 (references to
  Regulation (EU) 2021/821 in Arts. 2(2), (3) and 3(2), Annexes; corrigendum C8 of
  23 April 2026); Implementing Regulations (EU) 2026/775 (six persons and two entities delisted
  from Annex IX), 2026/1838 (three persons delisted) and 2026/1883 (one person and one entity
  added); Council Regulation (EU) 2026/1867 of 30 July 2026 (Art. 7 replaced: derogation for
  dual-use goods needed by Union and Member State diplomatic representations in Iran, for
  instance for visa processing). No amendment after 1 August 2026 was found in CELLAR.
* Duration: Decision 2010/413/CFSP has no expiry date; Art. 46(6) requires the review of
  Annex IX "at least every 12 months".

### Regulation 2023/1529

* Amended by Council Regulation (EU) 2024/2897 (18 November 2024: Annex II goods, transit ban,
  Art. 2a ports and locks, Art. 3ca aviation, Art. 3f), 2026/271 (29 January 2026, Annex II
  extended), 2026/1164 (22 May 2026: new title, criterion (ba) on freedom of navigation in the
  Middle East) and 2026/1891 (30 July 2026: Art. 2(3)(c), diplomatic representations).
* Duration: Art. 10 of Decision (CFSP) 2023/1532 as amended by Decision (CFSP) 2026/1837 of
  24 July 2026: the Decision applies until 27 July 2027; Art. 7(4) of the Regulation: Annex III
  reviewed at least every 12 months.

### Regulation 1352/2014 (Yemen)

* A UN-derived regime: listings are made by the UNSCR 2140 Sanctions Committee only (Arts. 3,
  15); the humanitarian carve-out of Art. 2(3) was inserted by Council Regulation (EU) 2023/331.
  The UN measures are renewed yearly by the Security Council; the Regulation itself has no
  expiry.

### Regulation 2016/44 (Libya)

* Council Regulation (EU) 2025/813 (25 April 2025) replaced Arts. 2, 3 and 3a (arms embargo,
  internal repression) and Art. 11a (investment of the Libyan Investment Authority's frozen cash
  reserves, UNSCR 2769 (2025)); Council Regulation (EU) 2026/1332 of 12 June 2026 (UNSCR 2819
  (2026)) replaced Art. 6(1) and Art. 11a(1) and inserted Art. 11b (change of global custodian);
  Council Regulation (EU) 2026/2259 of 9 October 2026 deleted Art. 22a (inspections on the high
  seas by EUNAVFOR MED IRINI) because the UNSCR 2292 (2016) authorisation, last extended by
  UNSCR 2804 (2025), lapsed on 25 May 2026; Commission Implementing Regulation (EU) 2026/1941
  added one vessel to Annex V.
* Art. 14 (contracts of port authorities executed until 15 July 2011) is spent but still in the
  text. Art. 21(6): Annex III reviewed at least every 12 months; Decision (CFSP) 2015/1333 has
  no expiry date.

## Scope of the model

The annex lists (names, vessels, ports, goods and nomenclature codes) are not modelled: listing
and classification are inputs. Everything else in the operative articles is modelled: the
prohibitions, the listing criteria, every exemption and derogation with its conditions and time
limits, the reporting and information duties that have time limits, circumvention, liability,
the no-claims clause, jurisdiction and review. Penalties (left to Member States), the
designation of competent authorities and the Commission's powers to amend annexes are
procedural and left out.

## Assumptions

* "until 1 January 2026" (and "until 15 July 2011", "until 27 October 2023") means strictly
  before that day; Art. 30b(1) of Regulation 267/2012, which says the transfers "shall be
  executed before 1 January 2026", supports that reading. `until_inclusive_differs` shows the
  two readings differ only on the day itself.
* "has not objected within five working days of notification" is met only once the five working
  days have run in full; the authorisation is granted on a later day. "Notified ... ten working
  days in advance" is met if the grant is on or after the tenth working day after notification.
  Working days are counted with `addWorkingDays` and the holidays of the relevant body as an
  input (the UN Secretariat's for the Sanctions Committee).
* "at least two weeks" and "at least ten days" before an authorisation are calendar periods.
* Regulation 2023/1529 Art. 12(1) reads "knowingly or intentionally", the other regulations
  "knowingly and intentionally"; both are modelled with the C-72/11 Afrasiabi reading
  (`Reg269.circumvents`), which already treats knowledge plus acceptance of the risk as enough,
  so the textual difference has no effect in the model (stated, not proved).
* Art. 30(1) of Regulation 267/2012: a transfer with an Iranian bank whose purpose is outside
  Art. 30(2) is prohibited at any amount; Art. 30(4) only removes the procedural requirements for
  transfers below EUR 10 000 that fall within Art. 30(2).
* The jurisdiction clauses (Art. 49 of 267/2012, Art. 16 of 2023/1529, Art. 18 of 1352/2014,
  Art. 24 of 2016/44) are those of Art. 17 of Regulation 269/2014 and reuse `Reg269.applies`
  (Art. 24(d) of 2016/44 omits "inside or outside the territory of the Union", read as having
  the same meaning).
-/

namespace EuLaw.Sanctions.Regime

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments

/-! ## Shared skeleton: time limits -/

/-- "until `limit`": strictly before that day (assumption, see the module docstring). -/
def untilDay (limit d : Date) : Bool := decide (d < limit)

/-- The inclusive reading, for comparison. -/
def untilDayInclusive (limit d : Date) : Bool := decide (d ≤ limit)

/-- The two readings of "until" differ only on the day itself. -/
theorem until_inclusive_differs (limit d : Date) (h : d.toDays ≠ limit.toDays) :
    untilDay limit d = untilDayInclusive limit d := by
  simp only [untilDay, untilDayInclusive]
  show decide (d.toDays < limit.toDays) = decide (d.toDays ≤ limit.toDays)
  by_cases h1 : d.toDays < limit.toDays
  · simp [h1, Nat.le_of_lt h1]
  · have : ¬ d.toDays ≤ limit.toDays := by omega
    simp [h1, this]

/-- Day number of the end of `n` working days after `start`. -/
def workingDaysEnd (hol : List Date) (start : Date) (n : Nat) : Nat :=
  addWorkingDays hol start.toDays n

/-- A notice given at least `days` calendar days before `grant` (two weeks = 14). -/
def calendarNotice (days : Nat) (notified : Option Date) (grant : Date) : Bool :=
  match notified with
  | some n => decide (n.toDays + days ≤ grant.toDays)
  | none => false

/-- A notice given at least `days` working days before `grant`. -/
def workingNotice (hol : List Date) (days : Nat) (notified : Option Date) (grant : Date) : Bool :=
  match notified with
  | some n => decide (workingDaysEnd hol n days ≤ grant.toDays)
  | none => false

/-- A working-day notice is at least as long in calendar days. -/
theorem workingNotice_calendar (hol : List Date) (days : Nat) (n grant : Date)
    (h : workingNotice hol days (some n) grant = true) :
    calendarNotice days (some n) grant = true := by
  simp only [workingNotice, workingDaysEnd] at h
  have h2 := of_decide_eq_true h
  have := le_addWorkingDays hol n.toDays days
  simp only [calendarNotice, decide_eq_true_eq]; omega

/-! ## Shared skeleton: the UN Sanctions Committee -/

/-- The involvement of a UN Sanctions Committee that a derogation requires. -/
inductive CommitteeStep where
  /-- No involvement (autonomous listings). -/
  | none
  /-- The Committee has been notified (e.g. Yemen Art. 6(e), Iran Art. 24(e)). -/
  | notified
  /-- The Committee has approved in advance (e.g. Yemen Art. 5, Libya Art. 3(4)). -/
  | approved
  /-- The Committee has not objected within `days` working days of notification. -/
  | noObjection (days : Nat)
  /-- The Committee was notified `days` working days in advance of the authorisation. -/
  | advanceNotice (days : Nat)
  deriving DecidableEq, Repr

/-- What happened at the Committee. -/
structure CommitteeFacts where
  notifiedOn : Option Date := none
  approved : Bool := false
  objectionOn : Option Date := none
  deriving Repr

/-- An objection made by the end of the `n`-th working day after notification. -/
def objectedWithin (hol : List Date) (n : Nat) (notified : Date) : Option Date → Bool
  | none => false
  | some o => decide (o.toDays ≤ workingDaysEnd hol notified n)

/-- The Committee step is cleared for an authorisation granted on `grant`. -/
def stepCleared (hol : List Date) (grant : Date) (f : CommitteeFacts) : CommitteeStep → Bool
  | .none => true
  | .notified => match f.notifiedOn with
      | some d => decide (d ≤ grant)
      | none => false
  | .approved => f.approved
  | .noObjection n => match f.notifiedOn with
      | some d => decide (workingDaysEnd hol d n < grant.toDays)
          && !objectedWithin hol n d f.objectionOn
      | none => false
  | .advanceNotice n => workingNotice hol n f.notifiedOn grant

/-- No-objection procedure: an authorisation granted before the period has run is premature. -/
theorem noObjection_premature (hol : List Date) (grant d : Date) (f : CommitteeFacts) (n : Nat)
    (hn : f.notifiedOn = some d) (h : grant.toDays ≤ workingDaysEnd hol d n) :
    stepCleared hol grant f (.noObjection n) = false := by
  have : ¬ workingDaysEnd hol d n < grant.toDays := by omega
  simp [stepCleared, hn, this]

/-- No-objection procedure: an objection within the period blocks the authorisation. -/
theorem noObjection_objection_blocks (hol : List Date) (grant d o : Date) (f : CommitteeFacts)
    (n : Nat) (hn : f.notifiedOn = some d) (ho : f.objectionOn = some o)
    (h : o.toDays ≤ workingDaysEnd hol d n) :
    stepCleared hol grant f (.noObjection n) = false := by
  simp [stepCleared, hn, ho, objectedWithin, h]

/-- Without notification no Committee procedure other than `none` and `approved` is cleared. -/
theorem unnotified_not_cleared (hol : List Date) (grant : Date) (f : CommitteeFacts)
    (hn : f.notifiedOn = none) (n : Nat) :
    stepCleared hol grant f (.noObjection n) = false ∧
      stepCleared hol grant f (.advanceNotice n) = false ∧
      stepCleared hol grant f .notified = false := by
  simp [stepCleared, workingNotice, hn]

/-- A longer no-objection period is harder to clear: clearing 10 working days (Iran Art. 25(b))
    clears 5 (Iran Art. 26(1)(b)). -/
theorem noObjection_mono (hol : List Date) (grant : Date) (f : CommitteeFacts) {m n : Nat}
    (hmn : m ≤ n) (h : stepCleared hol grant f (.noObjection n) = true) :
    stepCleared hol grant f (.noObjection m) = true := by
  cases hd : f.notifiedOn with
  | none => simp [stepCleared, hd] at h
  | some d =>
    have hle : workingDaysEnd hol d m ≤ workingDaysEnd hol d n :=
      addWorkingDays_mono hol d.toDays hmn
    simp only [stepCleared, hd, Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at h ⊢
    refine ⟨by omega, ?_⟩
    cases ho : f.objectionOn with
    | none => rfl
    | some o =>
      rw [ho] at h
      simp only [objectedWithin, decide_eq_false_iff_not] at h ⊢
      omega

/-! ## Shared skeleton: humanitarian carve-out (UNSCR 2664 (2022)) -/

/-- The actors of the humanitarian carve-out inserted by Council Regulation (EU) 2023/331
    (Yemen Art. 2(3), Libya Art. 5(5), Iran Art. 23(7)). -/
inductive HumanitarianActor where
  /-- (a) the United Nations, its programmes, funds, specialised agencies. -/
  | unitedNations
  /-- (b) international organisations. -/
  | internationalOrganisation
  /-- (c) humanitarian organisations with UN General Assembly observer status, and members. -/
  | gaObserver
  /-- (d) NGOs funded bilaterally or multilaterally participating in UN response plans,
      appeals or OCHA clusters. -/
  | responsePlanNgo
  /-- (e) employees, grantees, subsidiaries or implementing partners of (a) to (d), while and
      to the extent that they act in that capacity. -/
  | partner
  /-- (f) other actors determined by the Sanctions Committee (UN list) or the Council
      (autonomous list). -/
  | determinedActor
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Points (a) to (f). -/
def HumanitarianActor.covered : HumanitarianActor → Bool
  | .other => false
  | _ => true

/-- The carve-out: the freeze and the making-available prohibition do not apply to funds
    necessary for the timely delivery of humanitarian assistance or other activities supporting
    basic human needs, carried out by a covered actor. No authorisation is needed. -/
def humanitarianCarveOut (actor : HumanitarianActor) (necessary : Bool) : Bool :=
  actor.covered && necessary

/-- An actor outside points (a) to (f) never benefits from the carve-out. -/
theorem carveOut_other (necessary : Bool) :
    humanitarianCarveOut .other necessary = false := rfl

/-! ## Shared skeleton: no-claims clause -/

/-- Who makes a claim in connection with a contract affected by the measures. -/
inductive Claimant where
  /-- A listed person. -/
  | listed
  /-- Another person of the target country (Iranian, Libyan), including its government. -/
  | targetNational
  /-- A person acting through or on behalf of one of the above. -/
  | onBehalf
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- The no-claims clause: a claim connected with a contract whose performance was affected by
    the measures is not satisfied if made by a barred claimant. `coversNationals` says whether
    the regime bars nationals of the target country (Iran Art. 38(1)(b), 2023/1529 Art. 11(1)(b),
    Libya Art. 17(1)(b); not Yemen Art. 12(1)). -/
def claimBarred (coversNationals affected : Bool) : Claimant → Bool
  | .listed | .onBehalf => affected
  | .targetNational => affected && coversNationals
  | .other => false

/-- The burden of proof (e.g. Iran Art. 38(3)): the claim is enforced only if the claimant proves
    that satisfying it is not prohibited. -/
def claimEnforced (coversNationals affected : Bool) (c : Claimant) (proved : Bool) : Bool :=
  proved && !claimBarred coversNationals affected c

/-- Without proof the claim fails even if it is not in fact barred. -/
theorem no_proof_no_enforcement (cn a : Bool) (c : Claimant) :
    claimEnforced cn a c false = false := rfl

/-! ## Shared skeleton: applications for derogations -/

/-- An application for an authorisation of a competent authority. -/
structure Application where
  /-- Date of designation or listing of the person concerned. -/
  listedOn : Date
  /-- Date of the authorisation. -/
  grantOn : Date
  /-- The competent authority grants the authorisation. -/
  authorised : Bool := false
  /-- The authority has determined that the purpose required by the ground is met. -/
  purposeShown : Bool := true
  committee : CommitteeFacts := {}
  /-- Notification to the other Member States and the Commission. -/
  msNotifiedOn : Option Date := none
  /-- Lien, judgment or decision relied on. -/
  decision : Option Reg269.Decision := none
  /-- Used exclusively for the claims secured or recognised. -/
  limitedToClaims : Bool := true
  /-- The lien, judgment, decision or payment benefits a listed person. -/
  benefitsListed : Bool := false
  /-- Recognition is not contrary to public policy in the Member State. -/
  publicPolicyOk : Bool := true
  /-- Date of the contract, agreement or obligation for a payment by the listed person. -/
  contractOn : Option Date := none
  /-- The payment breaches the making-available prohibition. -/
  paymentBreaches : Bool := false

/-- UN-style lien clause: a judicial, administrative or arbitral lien or judgment established or
    rendered before the listing date (Yemen Art. 6(a), Libya Art. 9(1)(a), Iran Art. 24(a)). -/
def priorLien (listedOn : Date) : Option Reg269.Decision → Bool
  | some d => decide (d.renderedOn < listedOn)
  | none => false

/-- The common conditions of a lien or decision clause. -/
def lienConditions (a : Application) (qualifies : Bool) : Bool :=
  qualifies && a.limitedToClaims && !a.benefitsListed && a.publicPolicyOk

/-- A contract concluded, or obligation arisen, before the listing date. -/
def priorContract (listedOn : Date) : Option Date → Bool
  | some c => decide (c < listedOn)
  | none => false

/-- A contract concluded on or after the listing date never qualifies. -/
theorem priorContract_late (l c : Date) (h : l ≤ c) : priorContract l (some c) = false := by
  have : ¬ c.toDays < l.toDays := by have : l.toDays ≤ c.toDays := h; omega
  simp only [priorContract, decide_eq_false_iff_not]; exact this

end EuLaw.Sanctions.Regime

/-! # Regulation (EU) No 1352/2014: Yemen -/

namespace EuLaw.Sanctions.Yemen

open EuLaw.Time EuLaw.Sanctions.Regime

/-- Art. 3(1)(a) to (d): the listing criteria, applied by the UNSCR 2140 Sanctions Committee. -/
inductive Criterion where
  /-- (a) obstructing the political transition (GCC Initiative). -/
  | obstructingTransition
  /-- (b) impeding the National Dialogue outcomes through violence or attacks on
      infrastructure. -/
  | impedingDialogue
  /-- (c) violations of human rights or IHL, sexual violence, recruitment of children. -/
  | humanRights
  /-- (d) violating the arms embargo or obstructing humanitarian assistance. -/
  | armsEmbargoOrAid
  deriving DecidableEq, Repr

/-- Arts. 3(1) and 15(1): a person is included in Annex I only if the Security Council or the
    Sanctions Committee has designated it; the Council has no autonomous listing power. -/
def includedInAnnexI (designatedByUN : Bool) (_c : Criterion) : Bool := designatedByUN

/-- Art. 15(3): a UN delisting removes the person from Annex I. -/
def staysListed (designatedByUN delistedByUN : Bool) : Bool := designatedByUN && !delistedByUN

theorem no_autonomous_listing (c : Criterion) : includedInAnnexI false c = false := rfl

/-- Art. 1a: technical assistance or financing related to military activities and arms,
    provided to a listed person, is prohibited (no derogation other than Art. 3a). -/
def art1aProhibited (toListed militaryRelated : Bool) : Bool := toListed && militaryRelated

/-- The derogations of the Yemen regime. -/
inductive Ground where
  /-- Art. 3a(1): case-by-case determination of the Sanctions Committee (UN or humanitarian
      work, objectives of UNSCR 2140 and 2216), for Art. 1a or Art. 2. -/
  | committeeCase
  /-- Art. 4(a)(i): basic needs. -/
  | basicNeeds
  /-- Art. 4(a)(ii): legal fees. -/
  | legalFees
  /-- Art. 4(a)(iii): holding and maintenance fees. -/
  | holdingFees
  /-- Art. 5: extraordinary expenses. -/
  | extraordinary
  /-- Art. 6: prior lien or judgment. -/
  | priorLien
  /-- Art. 7: payment due under a contract concluded before the UN designation. -/
  | priorContract
  deriving DecidableEq, Repr

/-- The Committee step required by each ground. -/
def Ground.step : Ground → CommitteeStep
  | .committeeCase => .approved
  | .basicNeeds | .legalFees | .holdingFees => .noObjection 5
  | .extraordinary => .approved
  | .priorLien => .notified
  | .priorContract => .advanceNotice 10

/-- The substantive conditions. -/
def conditions (g : Ground) (a : Application) : Bool :=
  match g with
  | .priorLien => lienConditions a (Regime.priorLien a.listedOn a.decision)
  | .priorContract => Regime.priorContract a.listedOn a.contractOn && !a.paymentBreaches
  | _ => a.purposeShown

/-- A derogation is lawful if authorised, its conditions are met and the Committee step is
    cleared. -/
def permitted (hol : List Date) (g : Ground) (a : Application) : Bool :=
  a.authorised && conditions g a && stepCleared hol a.grantOn a.committee g.step

/-- Art. 4(b): basic needs may not be authorised before the Committee's five working days have
    run. -/
theorem basicNeeds_waits (hol : List Date) (a : Application) (d : Date)
    (hn : a.committee.notifiedOn = some d) (h : a.grantOn.toDays ≤ workingDaysEnd hol d 5) :
    permitted hol .basicNeeds a = false := by
  simp [permitted, Ground.step, noObjection_premature hol a.grantOn d a.committee 5 hn h]

/-- Art. 7(c): the grant comes at least 10 calendar days after the notice to the Committee. -/
theorem priorContract_ten_days (hol : List Date) (a : Application) (d : Date)
    (hn : a.committee.notifiedOn = some d) (h : permitted hol .priorContract a = true) :
    d.toDays + 10 ≤ a.grantOn.toDays := by
  simp only [permitted, Ground.step, stepCleared, Bool.and_eq_true] at h
  have := workingNotice_calendar hol 10 d a.grantOn (by rw [← hn]; exact h.2)
  simpa [calendarNotice] using this

/-- Art. 7: a contract concluded on or after the designation never qualifies. -/
theorem priorContract_late_excluded (hol : List Date) (a : Application) (c : Date)
    (hc : a.contractOn = some c) (h : a.listedOn ≤ c) :
    permitted hol .priorContract a = false := by
  simp [permitted, conditions, hc, Regime.priorContract_late _ _ h]

/-- Art. 8(1), (2): crediting of frozen accounts, interest and prior payments are allowed if the
    additions are frozen. -/
def creditingAllowed (additionsFrozen : Bool) : Bool := additionsFrozen

/-- Art. 12: the Yemen no-claims clause covers listed persons and those acting on their behalf,
    not Yemeni persons as such. -/
def claimBarred (affected : Bool) (c : Claimant) : Bool := Regime.claimBarred false affected c

/-- Art. 12(1): unlike the Iran and Libya regimes, an unlisted Yemeni claimant is not barred. -/
theorem yemeni_claimant_not_barred : claimBarred true .targetNational = false := rfl

end EuLaw.Sanctions.Yemen

/-! # Regulation (EU) 2016/44: Libya -/

namespace EuLaw.Sanctions.Libya

open EuLaw.Time EuLaw.Sanctions.Regime

/-! ## Trade measures (Arts. 2 to 4) -/

/-- The goods concerned. -/
inductive Goods where
  /-- Annex I: equipment which might be used for internal repression (Art. 2). -/
  | internalRepression
  /-- Annex VII: items which could be used for migrant smuggling and trafficking (Art. 2a). -/
  | smugglingItems
  /-- Common Military List items, firearms and ammunition (Art. 3). -/
  | military
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- A supply (or related technical assistance, brokering or financing) to a person in Libya or
    for use in Libya. -/
structure Export where
  goods : Goods
  /-- Art. 2(3), 3(3)(b): protective clothing temporarily exported by UN, Union or Member State
      personnel, media, humanitarian or development workers for personal use. -/
  protectiveClothing : Bool := false
  /-- Art. 2(4), (5): intended solely for humanitarian or protective use (authorisation). -/
  humanitarianOrProtective : Bool := false
  /-- Art. 3(3)(a): non-lethal military equipment solely for humanitarian or protective use. -/
  nonLethalHumanitarian : Bool := false
  /-- Art. 3(3)(c): non-lethal equipment solely for security or disarmament assistance to the
      Libyan government. -/
  nonLethalToGovernment : Bool := false
  /-- Art. 3(5): solely for security or disarmament assistance to the Libyan government. -/
  securityAssistanceToGovernment : Bool := false
  /-- Art. 3(6): arms temporarily exported for the sole use of UN personnel, media, humanitarian
      workers. -/
  forUNPersonnel : Bool := false
  /-- Art. 3(7): technical assistance by Member States for reunification of military and
      security institutions (and temporary entry of goods for its providers). -/
  reunificationAssistance : Bool := false
  /-- Art. 3(8): military aircraft or vessels temporarily introduced by a Member State to
      deliver exempted items, or defensive goods kept on board. -/
  memberStateCraft : Bool := false
  /-- Art. 2a(3): supply by Member State authorities to the Libyan government. -/
  memberStateToGovernment : Bool := false
  /-- Art. 2a(4): reasonable grounds to believe the goods would be used for smuggling. -/
  smugglingRisk : Bool := false
  /-- An authorisation of the competent authority. -/
  authorised : Bool := false
  grantOn : Date := ⟨2026, 1, 1⟩
  committee : CommitteeFacts := {}
  deriving Repr

/-- Arts. 2, 2a and 3: the supply is lawful. -/
def exportLawful (hol : List Date) (x : Export) : Bool :=
  match x.goods with
  | .internalRepression =>
      x.protectiveClothing || (x.humanitarianOrProtective && x.authorised)
  | .smugglingItems =>
      x.memberStateToGovernment || (x.authorised && !x.smugglingRisk)
  | .military =>
      -- exemptions, Art. 3(3), (7), (8)
      x.nonLethalHumanitarian || x.protectiveClothing || x.nonLethalToGovernment
        || (x.reunificationAssistance && stepCleared hol x.grantOn x.committee .notified)
        || x.memberStateCraft
        -- derogations, Art. 3(4), (5) (prior approval) and (6) (no objection in 5 working days)
        || (x.authorised && stepCleared hol x.grantOn x.committee .approved)
        || (x.authorised && x.forUNPersonnel
              && stepCleared hol x.grantOn x.committee (.noObjection 5))
  | .other => true

/-- Art. 2a(4): an authorisation for Annex VII goods is unlawful where there are reasonable
    grounds to believe they would be used for smuggling, unless supplied by Member State
    authorities to the Libyan government. -/
theorem smuggling_risk_blocks (hol : List Date) (x : Export) (hg : x.goods = .smugglingItems)
    (hr : x.smugglingRisk = true) (hm : x.memberStateToGovernment = false) :
    exportLawful hol x = false := by
  simp [exportLawful, hg, hr, hm]

/-- Art. 3: military items without an exemption and without Committee approval are banned, even
    if the competent authority authorises. -/
theorem military_needs_committee (hol : List Date) (x : Export) (hg : x.goods = .military)
    (h1 : x.nonLethalHumanitarian = false) (h2 : x.protectiveClothing = false)
    (h3 : x.nonLethalToGovernment = false) (h4 : x.reunificationAssistance = false)
    (h5 : x.memberStateCraft = false) (h6 : x.committee.approved = false)
    (h7 : x.forUNPersonnel = false) : exportLawful hol x = false := by
  simp [exportLawful, hg, h1, h2, h3, h4, h5, h6, h7, stepCleared]

/-- Arts. 2(2) and 3a: imports, purchases or transfers from Libya of internal repression
    equipment and military items are prohibited, with no derogation. -/
def importProhibited : Goods → Bool
  | .internalRepression | .military => true
  | _ => false

/-! ## Asset freeze (Arts. 5 to 14) -/

/-- The annexes of persons subject to the freeze. -/
inductive Annex where
  /-- Annex II: designated by the Security Council or the Sanctions Committee (Art. 6(1)). -/
  | II
  /-- Annex III: listed by the Council (Art. 6(2)). -/
  | III
  /-- Annex VI: entities whose funds held on 16 September 2011 outside Libya remain frozen
      (Art. 5(4)), such as the Libyan Investment Authority (entry 1). -/
  | VI
  deriving DecidableEq, Repr

/-- Art. 6(2)(a) to (e): criteria for the autonomous Annex III. -/
inductive Criterion where
  | humanRightsAbuses
  | violatingUNSCR1970OrRegulation
  | formerQadhafiRegime
  /-- (d)(i) to (vii), including entities owned or controlled by listed persons. -/
  | threateningPeace
  | misappropriatedFunds
  deriving DecidableEq, Repr

/-- Art. 6(2): Annex III persons must not already be covered by Annex II. -/
def annexIIIEligible (inAnnexII meetsCriterion : Bool) : Bool := !inAnnexII && meetsCriterion

/-- The date of the Annex VI freeze. -/
def annexVIDate : Date := ⟨2011, 9, 16⟩

/-- Art. 5(4): funds of an Annex VI entity remain frozen only if held on 16 September 2011 and
    located outside Libya on that date; later acquired funds are not caught. -/
def annexVIFrozen (heldOnDate outsideLibya : Bool) : Bool := heldOnDate && outsideLibya

/-- Art. 7: a non-designated entity in which a designated person has a stake may continue
    legitimate business, as long as no funds are made available to the designated person. -/
def legitimateBusinessAllowed (entityDesignated makesFundsAvailable : Bool) : Bool :=
  !entityDesignated && !makesFundsAvailable

/-- Grounds for release or making available. -/
inductive Ground where
  | basicNeeds
  | legalFees
  | holdingFees
  /-- Art. 8(2). -/
  | extraordinary
  /-- Art. 9(1) (Annexes II and VI) and 9(2) (Annex III). -/
  | lienOrDecision
  /-- Art. 10: humanitarian purposes (Annex III only). -/
  | humanitarian
  /-- Art. 13 (Annexes II and III) and Art. 11(2) (Annex VI). -/
  | priorContract
  /-- Art. 14: port authorities in Annex III, contracts before 7 June 2011 executed until
      15 July 2011 (spent). -/
  | portAuthorities
  deriving DecidableEq, Repr

/-- The Committee step, by ground and annex. -/
def committeeStep : Ground → Annex → CommitteeStep
  | .basicNeeds, .III | .legalFees, .III | .holdingFees, .III => .none
  | .basicNeeds, _ | .legalFees, _ | .holdingFees, _ => .noObjection 5
  | .extraordinary, .III => .none
  | .extraordinary, _ => .approved
  | .lienOrDecision, .III => .none
  | .lienOrDecision, _ => .notified
  | .priorContract, .III => .none
  | .priorContract, _ => .advanceNotice 10
  | .humanitarian, _ => .none
  | .portAuthorities, _ => .none

/-- Art. 14 dates. -/
def portContractLimit : Date := ⟨2011, 6, 7⟩
def portExecutionLimit : Date := ⟨2011, 7, 15⟩

/-- The substantive conditions, including the notices to the Member States. -/
def conditions (g : Ground) (n : Annex) (a : Application) (executedOn : Date) : Bool :=
  match g, n with
  -- Art. 8(2)(b): two weeks' notice to the other Member States for Annex III
  | .extraordinary, .III => a.purposeShown && calendarNotice 14 a.msNotifiedOn a.grantOn
  -- Art. 9(2): arbitral decision before listing, Union decision at any time
  | .lienOrDecision, .III =>
      lienConditions a (Reg269.decisionQualifies a.listedOn a.decision)
  -- Art. 9(1): lien or judgment before listing (or UN designation, Annex VI)
  | .lienOrDecision, _ => lienConditions a (Regime.priorLien a.listedOn a.decision)
  | .humanitarian, .III => a.purposeShown
  | .humanitarian, _ => false
  -- Art. 13(c): two weeks' notice to the other Member States for Annex III
  | .priorContract, .III =>
      Regime.priorContract a.listedOn a.contractOn && !a.paymentBreaches
        && calendarNotice 14 a.msNotifiedOn a.grantOn
  | .priorContract, _ => Regime.priorContract a.listedOn a.contractOn && !a.paymentBreaches
  | .portAuthorities, .III =>
      Regime.priorContract portContractLimit a.contractOn && untilDay portExecutionLimit executedOn
  | .portAuthorities, _ => false
  | _, _ => a.purposeShown

/-- Arts. 8 to 14: the release or making available is lawful. -/
def permitted (hol : List Date) (g : Ground) (n : Annex) (a : Application) (executedOn : Date) :
    Bool :=
  a.authorised && conditions g n a executedOn && stepCleared hol a.grantOn a.committee (committeeStep g n)

/-- Art. 10: the humanitarian derogation exists only for the autonomous Annex III. -/
theorem humanitarian_only_annexIII (hol : List Date) (a : Application) (e : Date) :
    permitted hol .humanitarian .II a e = false ∧ permitted hol .humanitarian .VI a e = false := by
  simp [permitted, conditions]

/-- Art. 14 is spent: no execution on or after 15 July 2011 is covered. -/
theorem portAuthorities_spent (hol : List Date) (a : Application) (e : Date)
    (h : portExecutionLimit ≤ e) : permitted hol .portAuthorities .III a e = false := by
  have : ¬ e.toDays < portExecutionLimit.toDays := by
    have : portExecutionLimit.toDays ≤ e.toDays := h; omega
  simp [permitted, conditions, untilDay, show ¬ e < portExecutionLimit from this]

/-- Art. 8(1): basic needs of a UN-designated person wait for the Committee; those of an Annex III
    person do not. -/
theorem basicNeeds_annexIII_no_committee (hol : List Date) (a : Application) (e : Date)
    (ha : a.authorised = true) (hp : a.purposeShown = true) :
    permitted hol .basicNeeds .III a e = true := by
  simp [permitted, conditions, committeeStep, stepCleared, ha, hp]

/-- Art. 11(1): release of frozen funds (in practice of Annex VI entities) for civilian
    purposes. -/
structure Art11Release where
  /-- (a)(i) to (v): humanitarian needs, civilian fuel, electricity and water, hydrocarbon
      production, civilian government institutions, banking sector. -/
  purpose : Bool
  /-- (b) Committee notified and no objection within 5 working days. -/
  committee : CommitteeFacts
  /-- (c) Committee notified that no listed person will benefit. -/
  notifiedNoListedBenefit : Bool
  /-- (d) prior consultation of the Libyan authorities. -/
  consultedLibya : Bool
  /-- (e) notifications shared with the Libyan authorities, which have not objected within
      5 working days. -/
  libya : CommitteeFacts
  grantOn : Date
  authorised : Bool
  deriving Repr

/-- Art. 11(1): all five conditions, with two separate no-objection periods. -/
def art11Permitted (hol libyaHol : List Date) (r : Art11Release) : Bool :=
  r.authorised && r.purpose && stepCleared hol r.grantOn r.committee (.noObjection 5)
    && r.notifiedNoListedBenefit && r.consultedLibya
    && stepCleared libyaHol r.grantOn r.libya (.noObjection 5)

/-- Art. 11(1)(e): an objection of the Libyan authorities within 5 working days blocks the
    release even if the Sanctions Committee did not object. -/
theorem art11_libyan_objection (hol libyaHol : List Date) (r : Art11Release) (d o : Date)
    (hn : r.libya.notifiedOn = some d) (ho : r.libya.objectionOn = some o)
    (h : o.toDays ≤ Regime.workingDaysEnd libyaHol d 5) : art11Permitted hol libyaHol r = false := by
  simp [art11Permitted,
    noObjection_objection_blocks libyaHol r.grantOn d o r.libya 5 hn ho h]

/-- Art. 11a: investment of frozen cash reserves of the Annex VI entry 1 entity (UNSCR 2769
    (2025) and 2819 (2026)). Once the Committee has approved, the authority "shall authorise":
    the authorisation is mandatory. -/
inductive Investment where
  /-- (a) low-risk time deposits in the Member State where the funds are frozen
      (recommendation 7.1). -/
  | timeDeposit (inFreezingState : Bool)
  /-- (b) fixed income instruments (recommendation 7.2). -/
  | fixedIncome
  deriving DecidableEq, Repr

/-- Art. 11a(1): authorisation due (mandatory) for an approved investment of the permitted
    kind; Art. 11a(2): every reinvestment goes through the same procedure. -/
def art11aMustAuthorise (notified approved : Bool) : Investment → Bool
  | .timeDeposit inState => notified && approved && inState
  | .fixedIncome => notified && approved

/-- Art. 11a(2) and 11b(1)(a): the investments, income, and assets in transfer stay frozen. -/
def staysFrozenAfterInvestment : Bool := true

/-- Art. 11b: change of global custodian within the same jurisdiction, after Committee
    approval, keeping form and value; the notification states amount, nature and both
    custodians (Art. 11b(2)). -/
def art11bMustAuthorise (approved sameJurisdiction formAndValueKept notificationComplete : Bool) :
    Bool :=
  approved && sameJurisdiction && formAndValueKept && notificationComplete

/-- Arts. 10, 11a(3), 11b(3): the Member State informs the others and the Commission within two
    weeks of the authorisation. -/
def informDeadline (grant : Date) : Nat := grant.toDays + 14

/-! ## Designated vessels (Art. 15) -/

/-- A vessel designated by the Sanctions Committee (Annex V), and what the Committee specified. -/
structure Vessel where
  /-- Flies the flag of a Member State. -/
  memberStateFlag : Bool := false
  portBanSpecified : Bool := false
  servicesBanSpecified : Bool := false
  financialBanSpecified : Bool := false
  deriving Repr

/-- Art. 15(1): loading, transporting or discharging Libyan petroleum on a designated vessel
    flying a Member State flag needs an authorisation after consulting the Libyan focal point. -/
def petroleumLoadingAllowed (v : Vessel) (authorisedAfterConsultation : Bool) : Bool :=
  !v.memberStateFlag || authorisedAfterConsultation

/-- Art. 15(2), (3): port access refused if the Committee so specified, except for inspection,
    emergency or return to Libya. -/
def portAccessAllowed (v : Vessel) (inspectionEmergencyOrReturn : Bool) : Bool :=
  !v.portBanSpecified || inspectionEmergencyOrReturn

/-- Art. 15(4), (5): bunkering and servicing prohibited if specified; exemption for humanitarian
    or safety purposes or return to Libya, notified to the Committee and the Commission. -/
def servicingAllowed (v : Vessel) (exempted : Bool) : Bool :=
  !v.servicesBanSpecified || exempted

/-- Art. 15(6): financial transactions on petroleum aboard prohibited if specified, except port
    fees in the cases of Art. 15(3). -/
def financialTransactionAllowed (v : Vessel) (portFeeInArt15_3 : Bool) : Bool :=
  !v.financialBanSpecified || portFeeInArt15_3

/-- Art. 17(1): the Libya no-claims clause also covers Libyan persons, including the Libyan
    government. -/
def claimBarred (affected : Bool) (c : Claimant) : Bool := Regime.claimBarred true affected c

/-- Art. 21(6): Annex III reviewed at least every 12 months. -/
def nextReviewDue (last : Date) : Date := last.addMonths 12

/-- Council Regulation (EU) 2026/2259: Art. 22a (IRINI inspections) deleted with effect from
    13 October 2026 (entry into force the day after publication on 12 October 2026). -/
def art22aDeletedFrom : Date := ⟨2026, 10, 13⟩

/-- Art. 22a applies to a day only before its deletion. -/
def art22aApplies (d : Date) : Bool := untilDay art22aDeletedFrom d

end EuLaw.Sanctions.Libya

/-! # Regulation (EU) No 267/2012: Iran (nuclear) -/

namespace EuLaw.Sanctions.Iran

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Sanctions.Regime

/-! ## Key dates of the snapback -/

/-- Recital 8 of Regulation 2025/1975 and JCPOA para. 37: contracts concluded before this day
    are protected ("concluded before 30 September 2025"). -/
def snapbackDate : Date := ⟨2025, 9, 30⟩

/-- End of the wind-down period ("until 1 January 2026"). -/
def windDownEnd : Date := ⟨2026, 1, 1⟩

/-- Art. 37a(2): classification services prohibited from this day. -/
def classificationBanFrom : Date := ⟨2026, 1, 1⟩

/-- Wind-down exemption: contract concluded before 30 September 2025 and executed before
    1 January 2026 (Arts. 6(d), (e), 10(1), 10c(2), 10f, 12(1)(a), 14(1)(a), 15c, 28a(b)). -/
def windDown (contractOn executedOn : Date) : Bool :=
  decide (contractOn < snapbackDate) && untilDay windDownEnd executedOn

/-- On 11 December 2026 the wind-down exemptions are spent. -/
theorem windDown_spent (c : Date) : windDown c ⟨2026, 12, 11⟩ = false := by
  have : decide ((⟨2026, 12, 11⟩ : Date) < windDownEnd) = false := by decide
  simp [windDown, untilDay, this]

/-! ## Iranian persons (Art. 1(o), Art. 39) -/

/-- Art. 1(o). -/
structure Person where
  /-- (i) the State of Iran or a public authority. -/
  iranianState : Bool := false
  /-- (ii) a natural person in, or resident in, Iran. -/
  inIran : Bool := false
  /-- (iii) a legal person with registered office in Iran. -/
  registeredInIran : Bool := false
  /-- (iv) owned or controlled, directly or indirectly, by (i) to (iii), inside or outside Iran
      (ownership and control as established with `Ownership.frozen`-style analysis). -/
  ownedOrControlledByIranian : Bool := false
  /-- A natural person. -/
  natural : Bool := false
  /-- Art. 39: holder of rights derived from an original award before 30 September 2025, by a
      sovereign government other than Iran, of a production sharing agreement. -/
  psaHolder : Bool := false
  deriving Repr

/-- Art. 1(o). -/
def Person.iranian (p : Person) : Bool :=
  p.iranianState || p.inIran || p.registeredInIran || p.ownedOrControlledByIranian

/-- Art. 39: for Arts. 8, 9, 17(2)(b), 30 and 35, a PSA holder is not Iranian. -/
def Person.iranianFor39 (p : Person) : Bool := p.iranian && !p.psaHolder

/-- A subsidiary in the Union of an Iranian company is an Iranian person (Art. 1(o)(iv)). -/
theorem eu_subsidiary_iranian :
    ({ ownedOrControlledByIranian := true } : Person).iranian = true := rfl

/-! ## Export, transfer and service prohibitions (Arts. 2 to 16) -/

/-- The goods and technology categories of the Regulation. -/
inductive Goods where
  /-- Annex I: dual-use items of Regulation (EU) 2021/821 (Art. 2(2)). -/
  | annexI
  /-- Annex II: other nuclear-relevant and IAEA-concern items (Art. 2(4)). -/
  | annexII
  /-- Annex IIA: items subject to prior authorisation (Art. 3). -/
  | annexIIA
  /-- Annex III: Missile Technology Control Regime list (Art. 4a). -/
  | annexIII
  /-- Annexes VI and VIA: key oil, gas and petrochemical equipment (Art. 8). -/
  | annexVI
  /-- Annex VIB: key naval equipment (Art. 10a). -/
  | annexVIB
  /-- Annex VIIA: industrial process software (Art. 10d). -/
  | annexVIIA
  /-- Annex VIIB: graphite and raw or semi-finished metals (Art. 15a). -/
  | annexVIIB
  /-- Annex VII: gold, precious metals and diamonds (Art. 15). -/
  | gold
  /-- Iranian banknotes and coinage (Art. 16). -/
  | banknotes
  /-- Common Military List items: the Regulation bans related technical assistance and
      financing (Art. 5(1)(a), (c)); the export itself falls under national arms export
      control under Decision 2010/413/CFSP. -/
  | military
  | other
  deriving DecidableEq, Repr

/-- Art. 2(4), 4a, 8(4): Annex I and II items are part of the NSG list, Annex III of the MTCR
    list; Art. 7(1a)(a) asks for a Committee determination for them. -/
def Goods.nsgOrMtcr : Goods → Bool
  | .annexI | .annexII | .annexIII => true
  | _ => false

/-- A supply to an Iranian person or for use in Iran (or, for gold, to the Government of Iran;
    for banknotes, to the Central Bank). -/
structure Supply where
  goods : Goods
  /-- To an Iranian person or for use in Iran (Art. 1(o), Art. 39 where relevant). -/
  toIranOrIranian : Bool := true
  /-- Art. 15: to the Government of Iran, its bodies, agents or entities owned or controlled. -/
  toGovernment : Bool := false
  /-- Art. 16: to or for the benefit of the Central Bank of Iran. -/
  toCentralBank : Bool := false
  /-- Art. 6(a): Annex I Part B goods in transit for a light water reactor whose construction
      began before December 2006. -/
  lwrPartBTransit : Bool := false
  lwrConstructionStart : Option Date := none
  /-- Art. 6(b): mandated by the IAEA technical cooperation programme. -/
  iaeaProgramme : Bool := false
  /-- Art. 6(c): Chemical Weapons Convention obligations. -/
  cwcObligation : Bool := false
  /-- Art. 6(d): Annex I Part C goods. -/
  partC : Bool := false
  /-- Art. 7(1)(a): food, agricultural, medical or other humanitarian purposes. -/
  humanitarian : Bool := false
  /-- Art. 7(1)(b): Annex I goods for official purposes of Union or Member State diplomatic
      representations in Iran (Regulation 2026/1867). -/
  diplomatic : Bool := false
  /-- Art. 7(1a)(a): Committee case-by-case determination (NSG or MTCR items). -/
  committeeDetermination : Bool := false
  /-- Art. 10c(1): supply to a non-Iranian vessel forced into Iranian port by force majeure. -/
  forceMajeureVessel : Bool := false
  /-- Wind-down dates (contract, execution). -/
  contractOn : Option Date := none
  executedOn : Date := ⟨2026, 12, 11⟩
  /-- Art. 10(1): notified at least 20 working days in advance. -/
  notifiedOn : Option Date := none
  /-- Arts. 3(5), 5(3): reasonable grounds of use for enrichment, delivery systems or IAEA
      concerns. -/
  proliferationRisk : Bool := false
  /-- Art. 3(8): an essentially identical transaction is subject to a valid denial by another
      Member State, which has been consulted. -/
  identicalDenial : Bool := false
  deniedStateConsulted : Bool := false
  authorised : Bool := false
  deriving Repr

/-- The construction date limit of Art. 6(a) ("before December 2006"). -/
def lwrLimit : Date := ⟨2006, 12, 1⟩

/-- Art. 6(a) to (c): exemptions from Arts. 2(1) and 5(1) (Annexes I and II). -/
def art6Exempt (s : Supply) : Bool :=
  (s.goods == .annexI && s.lwrPartBTransit
      && (match s.lwrConstructionStart with | some d => decide (d < lwrLimit) | none => false))
    || s.iaeaProgramme || s.cwcObligation

/-- Wind-down with the date of the contract. -/
def windDownOf (s : Supply) : Bool :=
  match s.contractOn with
  | some c => windDown c s.executedOn
  | none => false

/-- Art. 7: derogation by authorisation for Annex I and II goods. -/
def art7Derogation (s : Supply) : Bool :=
  s.authorised && (s.humanitarian || (s.diplomatic && s.goods == .annexI))
    && (!s.goods.nsgOrMtcr || s.committeeDetermination)

/-- Arts. 2 to 16: the supply is lawful. `hol` are the holidays for the 20 working days of
    Art. 10(1). -/
def supplyLawful (hol : List Date) (s : Supply) : Bool :=
  match s.goods with
  | .annexI | .annexII =>
      !s.toIranOrIranian || art6Exempt s || art7Derogation s
        || (s.goods == .annexI && s.partC && windDownOf s)
  | .annexIIA =>
      !s.toIranOrIranian
        || (s.authorised && !s.proliferationRisk && (!s.identicalDenial || s.deniedStateConsulted))
  | .annexIII => !s.toIranOrIranian
  | .annexVI => !s.toIranOrIranian || (windDownOf s && workingNotice hol 20 s.notifiedOn s.executedOn)
  | .annexVIB => !s.toIranOrIranian || s.forceMajeureVessel || windDownOf s
  | .annexVIIA | .annexVIIB => !s.toIranOrIranian || windDownOf s
  | .gold => !s.toGovernment
  | .banknotes => !s.toCentralBank
  | .military | .other => true

/-- Art. 4a: Missile Technology Control Regime items (Annex III) can never be supplied to Iran;
    the Regulation has no exemption or derogation for them (Art. 7 covers only Art. 2(1) and
    5(1)). -/
theorem mtcr_absolute (hol : List Date) (s : Supply) (hg : s.goods = .annexIII)
    (hi : s.toIranOrIranian = true) : supplyLawful hol s = false := by
  simp [supplyLawful, hg, hi]

/-- Arts. 3(5) and 3(6): no authorisation of Annex IIA items where there are reasonable grounds
    of proliferation use. -/
theorem annexIIA_risk_refused (hol : List Date) (s : Supply) (hg : s.goods = .annexIIA)
    (hi : s.toIranOrIranian = true) (hr : s.proliferationRisk = true) :
    supplyLawful hol s = false := by
  simp [supplyLawful, hg, hi, hr]

/-- Art. 7(1a)(a): a humanitarian authorisation for Annex II (NSG) goods requires the
    Committee's prior case-by-case determination. -/
theorem annexII_humanitarian_needs_committee (hol : List Date) (s : Supply)
    (hg : s.goods = .annexII) (hi : s.toIranOrIranian = true) (hc : s.committeeDetermination = false)
    (h6 : art6Exempt s = false) : supplyLawful hol s = false := by
  simp [supplyLawful, hg, hi, hc, h6, art7Derogation, Goods.nsgOrMtcr]

/-- Art. 7(1)(b): the diplomatic derogation is for Annex I goods only. -/
theorem diplomatic_annexI_only (s : Supply) (hg : s.goods = .annexII) (hh : s.humanitarian = false) :
    art7Derogation s = false := by
  simp [art7Derogation, hg, hh]

/-- After 1 January 2026 the wind-down no longer saves an Annex VIB (naval) supply. -/
theorem naval_after_windDown (hol : List Date) (s : Supply) (hg : s.goods = .annexVIB)
    (hi : s.toIranOrIranian = true) (hf : s.forceMajeureVessel = false)
    (he : windDownEnd ≤ s.executedOn) : supplyLawful hol s = false := by
  have h1 : ¬ s.executedOn < windDownEnd := by
    show ¬ s.executedOn.toDays < windDownEnd.toDays
    have : windDownEnd.toDays ≤ s.executedOn.toDays := he; omega
  cases hc : s.contractOn <;> simp [supplyLawful, hg, hi, hf, windDownOf, windDown, untilDay, hc, h1]

/-! ## Import prohibitions (Arts. 4, 4c, 11 to 15) -/

/-- The products imported, purchased or transported. -/
inductive Product where
  /-- Annexes I and II (Art. 4), III (Art. 4c). -/
  | listedItems
  /-- Annex IV crude oil and petroleum products (Art. 11). -/
  | crudeOil
  /-- Annex V petrochemical products (Art. 13). -/
  | petrochemical
  /-- Annex IVA natural gas (Art. 14a). -/
  | naturalGas
  /-- Annex VII gold from the Government of Iran (Art. 15(1)(b)). -/
  | goldFromGovernment
  | other
  deriving DecidableEq, Repr

/-- An import, purchase or transport of Iranian products (originating in or exported from
    Iran). -/
structure Purchase where
  product : Product
  /-- Arts. 12(1)(a), 14(1)(a): trade contract before 30 September 2025, executed before
      1 January 2026. -/
  contractOn : Option Date := none
  executedOn : Date := ⟨2026, 12, 11⟩
  /-- Arts. 12(1)(b), 14(1)(b): contract before 30 September 2025 providing for the
      reimbursement of outstanding amounts to persons under Member State jurisdiction. -/
  reimbursementContract : Bool := false
  /-- Arts. 12(1)(c), 14(1)(c): exported from Iran before 30 September 2025. -/
  exportedOn : Option Date := none
  /-- Art. 12(1)(d), (e): bunker oil from a third country, or for a vessel in Iran by force
      majeure. -/
  bunkerException : Bool := false
  /-- Art. 14a(2)(a) to (c): gas commingled abroad, purchase in Iran by EU nationals for civilian
      use or missions, delivery of non-Iranian gas. -/
  gasException : Bool := false
  /-- Notification to the competent authority (20 working days in advance). -/
  notifiedOn : Option Date := none
  deriving Repr

/-- Arts. 12(1) and 14(1), last subparagraph: the 20-working-day notice. -/
def notified20 (hol : List Date) (p : Purchase) : Bool :=
  workingNotice hol 20 p.notifiedOn p.executedOn

/-- The oil and petrochemical exemptions of Arts. 12(1)(a) to (c) and 14(1)(a) to (c). -/
def oilExemption (hol : List Date) (p : Purchase) : Bool :=
  notified20 hol p &&
    ((match p.contractOn with | some c => windDown c p.executedOn | none => false)
      || (p.reimbursementContract
            && (match p.contractOn with | some c => decide (c < snapbackDate) | none => false))
      || (match p.exportedOn with | some e => decide (e < snapbackDate) | none => false))

/-- Arts. 4, 4c, 11 to 15: the import, purchase or transport is lawful. -/
def purchaseLawful (hol : List Date) (p : Purchase) : Bool :=
  match p.product with
  | .listedItems | .goldFromGovernment => false
  | .crudeOil => p.bunkerException || oilExemption hol p
  | .petrochemical => oilExemption hol p
  | .naturalGas => p.gasException
  | .other => true

/-- Art. 12(1)(b): a reimbursement contract concluded before 30 September 2025 still allows the
    import of Iranian crude after the wind-down, if notified 20 working days in advance. -/
theorem reimbursement_survives (hol : List Date) (p : Purchase) (c : Date)
    (hp : p.product = .crudeOil) (hc : p.contractOn = some c) (hb : c < snapbackDate)
    (hr : p.reimbursementContract = true) (hn : notified20 hol p = true) :
    purchaseLawful hol p = true := by
  have hb' : decide (c < snapbackDate) = true := decide_eq_true hb
  simp [purchaseLawful, oilExemption, hp, hc, hr, hn, hb']

/-- Art. 12: without the advance notice no exemption applies. -/
theorem oil_needs_notice (hol : List Date) (p : Purchase) (hp : p.product = .petrochemical)
    (hn : notified20 hol p = false) : purchaseLawful hol p = false := by
  simp [purchaseLawful, oilExemption, hp, hn]

/-! ## Investment (Arts. 17 to 22) -/

/-- Art. 17(2): sectors of the Iranian counterpart. -/
inductive Sector where
  /-- (a) manufacture of Common Military List or Annex I or II items. -/
  | military
  /-- (b) exploration or production of crude oil and gas, refining, liquefaction. -/
  | oilGas
  /-- (c) petrochemical industry. -/
  | petrochemical
  /-- Art. 18: manufacture of Annex IIA items (authorisation). -/
  | annexIIA
  | other
  deriving DecidableEq, Repr

/-- Art. 17(1): the transaction. -/
inductive InvestmentKind where
  | loanOrCredit
  | participation
  | jointVenture
  deriving DecidableEq, Repr

/-- An outward investment in an Iranian person. -/
structure Investment where
  sector : Sector
  kind : InvestmentKind
  counterpart : Person
  /-- Art. 19: food, agricultural, medical or humanitarian purposes, authorised. -/
  humanitarianAuthorised : Bool := false
  /-- Art. 19(1)(b): counterpart makes NSG or MTCR items, Committee determination given. -/
  nsgMtcrManufacturer : Bool := false
  committeeDetermination : Bool := false
  /-- Arts. 20, 21: required by an agreement or contract concluded before 30 September 2025. -/
  contractOn : Option Date := none
  /-- Arts. 20(b), 21(b): authority informed (20 working days in advance). -/
  informedOn : Option Date := none
  transactionOn : Date := ⟨2026, 12, 11⟩
  /-- Art. 18: authorisation for Annex IIA manufacturers, and reasonable grounds (18(2)). -/
  authorised : Bool := false
  proliferationRisk : Bool := false
  deriving Repr

/-- Arts. 20, 21: prior contract and 20 working days' information; joint ventures are not
    covered. -/
def priorContractException (hol : List Date) (i : Investment) : Bool :=
  i.kind != .jointVenture
    && (match i.contractOn with | some c => decide (c < snapbackDate) | none => false)
    && workingNotice hol 20 i.informedOn i.transactionOn

/-- Arts. 17 to 21: the investment is lawful. -/
def investmentLawful (hol : List Date) (i : Investment) : Bool :=
  match i.sector with
  | .military =>
      !i.counterpart.iranian
        || (i.humanitarianAuthorised && (!i.nsgMtcrManufacturer || i.committeeDetermination))
  | .oilGas => !i.counterpart.iranianFor39 || priorContractException hol i
  | .petrochemical => !i.counterpart.iranian || priorContractException hol i
  | .annexIIA => !i.counterpart.iranian || (i.authorised && !i.proliferationRisk)
  | .other => true

/-- Arts. 20 and 21 are not time-limited: a loan required by a contract concluded before
    30 September 2025 can still be granted in December 2026, after notice. -/
theorem art20_still_available (hol : List Date) (i : Investment) (c : Date)
    (hs : i.sector = .oilGas) (hk : i.kind = .loanOrCredit) (hc : i.contractOn = some c)
    (hb : c < snapbackDate) (hn : workingNotice hol 20 i.informedOn i.transactionOn = true) :
    investmentLawful hol i = true := by
  have hb' : decide (c < snapbackDate) = true := decide_eq_true hb
  simp [investmentLawful, priorContractException, hs, hk, hc, hn, hb']

/-- Arts. 20, 21: a new joint venture in the oil and gas sector is never covered. -/
theorem jointVenture_oil_banned (hol : List Date) (i : Investment) (hs : i.sector = .oilGas)
    (hk : i.kind = .jointVenture) (hi : i.counterpart.iranianFor39 = true) :
    investmentLawful hol i = false := by
  simp [investmentLawful, priorContractException, hs, hk, hi]

/-- Art. 17(4), (5): cooperation with Iranian gas transmission (shared investment costs in a
    supply chain to or from Iran, or LNG facilities in or connected to Iran) is prohibited. -/
def gasCooperationProhibited (sharedCosts lngInvestment : Bool) : Bool :=
  sharedCosts || lngInvestment

/-- Art. 22: accepting Iranian investment in an enterprise engaged in uranium mining,
    enrichment or reprocessing, or NSG or MTCR manufacture, is prohibited. -/
def inwardInvestmentProhibited (byIranian sensitiveActivity : Bool) : Bool :=
  byIranian && sensitiveActivity

/-! ## Asset freeze (Arts. 23 to 29) -/

/-- Annex VIII: UN designations (UNSCR 1737, 1803, 1929); Annex IX: Council listings under
    Art. 20(1)(b), (c) of Decision 2010/413/CFSP. -/
inductive Annex where
  | VIII
  | IX
  deriving DecidableEq, Repr

/-- Art. 23(2)(a) to (e): criteria of Annex IX. -/
inductive Criterion where
  /-- (a) proliferation-sensitive nuclear activities or delivery systems, procurement. -/
  | proliferation
  /-- (b) evading or violating the Regulation, the Decision or the UNSCRs. -/
  | evasion
  /-- (c) IRGC members, entities owned or controlled, essential services. -/
  | irgc
  /-- (d) support to the Government of Iran. -/
  | governmentSupport
  /-- (e) IRISL, its entities, agents, essential services. -/
  | irisl
  deriving DecidableEq, Repr

/-- Art. 23(2) second and third subparagraphs: loading and unloading on IRISL vessels in Member
    State ports is prohibited; the freeze does not require detaining vessels, third-party cargo
    or crew. -/
def irislLoadingProhibited (vesselOwnedOrCharteredByIrisl inMemberStatePort : Bool) : Bool :=
  vesselOwnedOrCharteredByIrisl && inMemberStatePort

def detentionRequired : Bool := false

/-- Grounds for release or making available. -/
inductive Ground where
  /-- Art. 24: prior lien or judgment. -/
  | priorLien
  /-- Art. 25: payment due under a prior contract. -/
  | priorContract
  /-- Art. 26(1)(a)(i) to (iv): basic needs, legal fees, holding fees, de-flagging fees. -/
  | basicNeeds
  | legalFees
  | holdingFees
  | deflagging
  /-- Art. 26(2): extraordinary expenses, light water reactor goods, Art. 6(b), (c) goods. -/
  | extraordinary
  | lightWaterReactor
  | iaeaOrCwc
  /-- Art. 27: diplomatic or consular missions, international organisations (Annex IX). -/
  | diplomatic
  /-- Art. 28(a), (b): Central Bank of Iran (Annex IX): trade liquidity, reimbursement. -/
  | cbiTradeLiquidity
  | cbiReimbursement
  deriving DecidableEq, Repr

/-- The Committee step (only for Annex VIII). -/
def committeeStep : Ground → Annex → CommitteeStep
  | _, .IX => .none
  | .priorLien, .VIII => .notified
  | .priorContract, .VIII => .noObjection 10
  | .basicNeeds, .VIII | .legalFees, .VIII | .holdingFees, .VIII | .deflagging, .VIII =>
      .noObjection 5
  | .extraordinary, .VIII | .lightWaterReactor, .VIII | .iaeaOrCwc, .VIII => .approved
  | _, .VIII => .none

/-- Facts specific to the Iran derogations. -/
structure FreezeApp extends Application where
  /-- Art. 25(a)(ii): the payment will not contribute to a prohibited activity. -/
  noContribution : Bool := false
  /-- Art. 25(a)(ii): consideration for a trade activity already performed, confirmed as not
      prohibited by another Member State's authority beforehand (prima facie presumption). -/
  priorConfirmation : Bool := false
  rebutted : Bool := false
  /-- Art. 26(2): construction of the light water reactor began on this date. -/
  lwrStart : Option Date := none
  /-- Art. 28(b): contract concluded by an Iranian person providing for reimbursement. -/
  reimbursementContractOn : Option Date := none
  /-- Art. 28: the funds are those of (or held by) the Central Bank of Iran. -/
  cbiFunds : Bool := false

/-- The substantive conditions. -/
def conditions (hol : List Date) (g : Ground) (n : Annex) (a : FreezeApp) : Bool :=
  match g, n with
  | .priorLien, _ => lienConditions a.toApplication (Regime.priorLien a.listedOn a.decision)
  | .priorContract, _ =>
      Regime.priorContract a.listedOn a.contractOn && !a.paymentBreaches
        && (a.noContribution || (a.priorConfirmation && !a.rebutted))
  | .lightWaterReactor, _ =>
      a.purposeShown && (match a.lwrStart with | some d => decide (d < snapbackDate) | none => false)
  | .diplomatic, .VIII => false
  | .cbiTradeLiquidity, .VIII | .cbiReimbursement, .VIII => false
  | .cbiTradeLiquidity, .IX => a.cbiFunds && a.purposeShown && workingNotice hol 10 a.msNotifiedOn a.grantOn
  | .cbiReimbursement, .IX =>
      a.cbiFunds && workingNotice hol 10 a.msNotifiedOn a.grantOn
        && (match a.reimbursementContractOn with | some c => decide (c < snapbackDate) | none => false)
  | _, _ => a.purposeShown

/-- Arts. 24 to 28: the release or making available is lawful. -/
def permitted (hol msHol : List Date) (g : Ground) (n : Annex) (a : FreezeApp) : Bool :=
  a.authorised && conditions msHol g n a && stepCleared hol a.grantOn a.committee (committeeStep g n)

/-- Art. 27: no derogation for diplomatic missions in favour of UN-designated persons
    (Art. 27 derogates only from Art. 23(2) and (3)). -/
theorem diplomatic_not_for_un_listed (hol msHol : List Date) (a : FreezeApp) :
    permitted hol msHol .diplomatic .VIII a = false := by
  simp [permitted, conditions]

/-- Art. 25(a)(ii): prior confirmation by another Member State is enough, unless rebutted. -/
theorem prima_facie_confirmation (hol msHol : List Date) (a : FreezeApp) (c : Date)
    (ha : a.authorised = true) (hc : a.contractOn = some c) (hcl : c < a.listedOn)
    (hb : a.paymentBreaches = false) (hp : a.priorConfirmation = true) (hr : a.rebutted = false) :
    permitted hol msHol .priorContract .IX a = true := by
  have : decide (c < a.listedOn) = true := decide_eq_true hcl
  simp [permitted, conditions, committeeStep, stepCleared, Regime.priorContract, ha, hc, hb, hp,
    hr, this]

/-- Exemptions applying by law. -/
inductive Exemption where
  /-- Art. 23(7): humanitarian carve-out. -/
  | humanitarian (actor : HumanitarianActor) (necessary : Bool)
  /-- Art. 28a(a): Annex IX entities holding PSA rights awarded before 30 September 2025, for
      their participation in that agreement. -/
  | psa (awardOn : Date) (relatesToParticipation : Bool)
  /-- Art. 29: crediting, interest, prior payments, if the additions are frozen. -/
  | crediting (additionsFrozen : Bool)
  deriving Repr

/-- The exemption applies (Art. 28a(a) only for Annex IX). -/
def exemptionApplies (n : Annex) : Exemption → Bool
  | .humanitarian actor nec => humanitarianCarveOut actor nec
  | .psa award rel => n == .IX && decide (award < snapbackDate) && rel
  | .crediting frozen => frozen

/-- Art. 23(4): specialised financial messaging services to listed persons are prohibited,
    "without prejudice to" the derogations of Arts. 24 to 29. -/
def messagingAllowed (derogationOrExemptionApplies : Bool) : Bool := derogationOrExemptionApplies

/-! ## Transfers of funds (Arts. 30 to 31) -/

/-- What a transfer requires. -/
inductive Requirement where
  | nothing
  | notify
  | authorise
  | prohibited
  deriving DecidableEq, Repr

/-- Severity order. -/
def Requirement.rank : Requirement → Nat
  | .nothing => 0
  | .notify => 1
  | .authorise => 2
  | .prohibited => 3

/-- The thresholds, in euro cents. -/
def euro10k : Nat := 1000000
def euro40k : Nat := 4000000
def euro100k : Nat := 10000000

/-- Art. 30(2): purposes for which transfers with Iranian banks may be authorised. -/
inductive Purpose where
  /-- (a) foodstuffs, healthcare, medical equipment, agricultural or humanitarian purposes. -/
  | humanitarian
  /-- (b) personal remittances. -/
  | remittance
  /-- (c) a specific trade contract, not otherwise prohibited. -/
  | trade
  /-- (d) diplomatic missions, consular posts, international organisations. -/
  | diplomatic
  /-- (e) claims by or against an Iranian person (10 days' notice to the Member States). -/
  | claims
  /-- (f) contracts of Art. 12(1)(b). -/
  | reimbursement
  /-- Anything else (investment, gifts other than remittances, ...). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 30(1) to (4): transfers between EU institutions and Iranian banks (amount in cents,
    linked operations aggregated, Art. 30b(2)). -/
def art30Requirement (p : Purpose) (amount : Nat) : Requirement :=
  if p = .other then .prohibited
  else if amount < euro10k then .nothing
  else match p with
    | .humanitarian => if amount < euro100k then .notify else .authorise
    | .remittance => if amount < euro40k then .notify else .authorise
    | _ => .authorise

/-- Art. 30a(1), (2): transfers with other Iranian persons. -/
def art30aRequirement (humanitarian : Bool) (amount : Nat) : Requirement :=
  if amount < euro10k then .nothing
  else if humanitarian then .notify
  else if amount < euro40k then .notify
  else .authorise

/-- Art. 30b(2): linked operations count together. -/
def linkedAmount (parts : List Nat) : Nat := parts.foldr (· + ·) 0

/-- Art. 30a: the requirement grows with the amount. -/
theorem art30a_mono (h : Bool) {a b : Nat} (hab : a ≤ b) :
    (art30aRequirement h a).rank ≤ (art30aRequirement h b).rank := by
  unfold art30aRequirement
  cases h <;> simp only [Bool.false_eq_true, ↓reduceIte] <;>
    (repeat' split) <;> simp [Requirement.rank] <;> omega

/-- Art. 30: the requirement grows with the amount. -/
theorem art30_mono (p : Purpose) {a b : Nat} (hab : a ≤ b) :
    (art30Requirement p a).rank ≤ (art30Requirement p b).rank := by
  unfold art30Requirement
  cases p <;> simp only [reduceCtorEq, ↓reduceIte] <;> (repeat' split) <;>
    simp [Requirement.rank] <;> omega

/-- Art. 30a(1)(a): humanitarian transfers to non-bank Iranian persons never need an
    authorisation, whatever the amount. -/
theorem art30a_humanitarian_never_authorised (amount : Nat) :
    art30aRequirement true amount ≠ .authorise := by
  unfold art30aRequirement; split <;> simp

/-- Art. 30(3)(a): a humanitarian transfer to an Iranian bank of EUR 100 000 or more needs
    authorisation. -/
theorem art30_humanitarian_large (amount : Nat) (h : euro100k ≤ amount) :
    art30Requirement .humanitarian amount = .authorise := by
  have h1 : ¬ amount < euro10k := by unfold euro10k euro100k at *; omega
  have h2 : ¬ amount < euro100k := by omega
  simp [art30Requirement, h1, h2]

/-- Art. 30b(2): splitting a transfer into linked parts does not lower the requirement. -/
theorem split_no_escape (h : Bool) (parts : List Nat) (x : Nat) (hx : x ∈ parts) :
    (art30aRequirement h x).rank ≤ (art30aRequirement h (linkedAmount parts)).rank := by
  apply art30a_mono
  induction parts with
  | nil => simp at hx
  | cons y ys ih =>
    simp only [List.mem_cons] at hx
    simp only [linkedAmount, List.foldr] at ih ⊢
    rcases hx with rfl | hx
    · omega
    · have := ih hx; omega

/-- Art. 30(2)(e): authorisation of claims transfers needs 10 days' notice to the Member States
    and the Commission. -/
def claimsNoticeOk (notified : Option Date) (grant : Date) : Bool := calendarNotice 10 notified grant

/-- Art. 30b(4): a written request under Art. 30a(1)(c) is deemed granted if the authority has
    not objected in writing within four weeks (Regulation 1182/71 counting). -/
def deemedGranted (hol : List Date) (received : Date) (objection : Option Date) : Bool :=
  match objection with
  | none => true
  | some o => decide (periodEnd hol received (.weeks 4) < o.toDays)

/-- Art. 30b(4): an objection within the four weeks prevents the deemed grant. -/
theorem objection_in_time (hol : List Date) (r o : Date)
    (h : o.toDays ≤ periodEnd hol r (.weeks 4)) : deemedGranted hol r (some o) = false := by
  simp [deemedGranted]; omega

/-- Art. 30b(3): the authority shall grant unless it has reasonable grounds to suspect a breach
    (a bound duty, not a discretion). -/
def mustGrant (reasonableGroundsOfBreach : Bool) : Bool := !reasonableGroundsOfBreach

/-- Art. 31(1): branches and subsidiaries of Iranian banks notify each transfer within five
    working days. -/
def art31Deadline (hol : List Date) (transfer : Date) : Nat := workingDaysEnd hol transfer 5

/-- Art. 30(6)(c): records kept for five years. -/
def recordsUntil (transaction : Date) : Date := transaction.addMonths 60

/-! ## Banking, bonds, insurance (Arts. 33 to 35) -/

/-- Art. 33(1), (2): new accounts, correspondent relationships, offices, branches, subsidiaries,
    joint ventures with Iranian banks are prohibited; Art. 33(2)(c): authorisation of an
    Iranian bank's branch only if operational before 30 September 2025. -/
def branchAuthorisable (operationalSince : Option Date) : Bool :=
  match operationalSince with
  | some d => decide (d < snapbackDate)
  | none => false

/-- Art. 34: dealing in public or public-guaranteed bonds of Iran, Iranian banks, their agents
    or owned entities is prohibited for bonds issued after 30 September 2025. -/
def bondDealingProhibited (iranianPublicIssuerOrBank : Bool) (issuedOn : Date) : Bool :=
  iranianPublicIssuerOrBank && decide (snapbackDate < issuedOn)

/-- Bonds issued on or before 30 September 2025 are not caught. -/
theorem old_bonds_free (b : Bool) (d : Date) (h : d ≤ snapbackDate) :
    bondDealingProhibited b d = false := by
  have : ¬ snapbackDate.toDays < d.toDays := by have : d.toDays ≤ snapbackDate.toDays := h; omega
  simp only [bondDealingProhibited, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  exact Or.inr this

/-- Art. 35(1): the insured. -/
inductive Insured where
  /-- (a) Iran, its government and public bodies. -/
  | government
  /-- (b) an Iranian person other than a natural person. -/
  | iranianEntity
  /-- (c) a person acting on behalf or at the direction of (a) or (b). -/
  | agent
  /-- An Iranian natural person (not in (b)). -/
  | iranianIndividual
  | other
  deriving DecidableEq, Repr

/-- An insurance or reinsurance contract, or its brokering. -/
structure Insurance where
  insured : Insured
  /-- Art. 35(2): compulsory or third-party liability insurance to Iranian persons based in the
      Union, or insurance of Iranian diplomatic missions in the Union. -/
  unionCompulsoryOrMission : Bool := false
  /-- Art. 35(3): an individual acting in a private capacity, not listed. -/
  privateIndividual : Bool := false
  listed : Bool := false
  /-- Art. 35(3): the owner of a vessel, aircraft or vehicle chartered by (a) or (b). -/
  charteredCraftOwner : Bool := false
  /-- Art. 35(3): direction only for docking, loading, unloading or safe transit in Iranian
      waters or airspace (not "acting at the direction"). -/
  transitDirectionOnly : Bool := false
  /-- Art. 35(4): performance of an agreement concluded before 30 September 2025, without
      extension or renewal. -/
  preExistingPerformance : Bool := false
  deriving Repr

/-- Art. 35: the insurance is prohibited. -/
def insuranceProhibited (c : Insurance) : Bool :=
  !c.preExistingPerformance &&
    match c.insured with
    | .government | .iranianEntity => !c.unionCompulsoryOrMission
    | .agent =>
        !c.transitDirectionOnly && !((c.privateIndividual && !c.listed) || c.charteredCraftOwner)
    | .iranianIndividual | .other => false

/-- Art. 35(1)(b): an Iranian individual's travel or health insurance is not prohibited. -/
theorem individual_insurance_free :
    insuranceProhibited { insured := .iranianIndividual } = false := rfl

/-- Art. 35(4): renewal of a pre-existing policy for an Iranian company is prohibited. -/
theorem renewal_prohibited :
    insuranceProhibited { insured := .iranianEntity, preExistingPerformance := false } = true := rfl

/-! ## Transport (Arts. 36 to 37b) -/

/-- Art. 37(1), (2), (3): bunkering, ship supply or cargo aircraft maintenance for Iranian-owned
    craft, when there are reasonable grounds that they carry prohibited or military goods, is
    prohibited until the cargo is inspected (and if necessary seized), unless necessary for
    humanitarian and safety purposes. -/
def servicingProhibited (iranianOwned reasonableGrounds inspected humanitarianSafety : Bool) :
    Bool :=
  iranianOwned && reasonableGrounds && !inspected && !humanitarianSafety

/-- Art. 37a: classification, survey and certification services for oil tankers and cargo
    vessels flagged in Iran or owned, chartered or operated by Iranian persons, from
    1 January 2026. -/
def classificationProhibited (iranianVessel : Bool) (d : Date) : Bool :=
  iranianVessel && decide (classificationBanFrom ≤ d)

/-- Art. 37b(1): making available oil or petrochemical vessels to Iranian persons, or to others
    without appropriate action against carrying Iranian oil, is prohibited; 37b(2) preserves
    notified contracts of Arts. 12(1)(b), (c), 14(1)(b), (c). -/
def vesselProvisionProhibited (toIranian preventiveAction notifiedPriorContract : Bool) : Bool :=
  !notifiedPriorContract && (toIranian || !preventiveAction)

/-! ## General provisions (Arts. 38 to 49) -/

/-- Art. 38: the no-claims clause also covers Iranian persons and the Iranian government. -/
def claimBarred (affected : Bool) (c : Claimant) : Bool := Regime.claimBarred true affected c

/-- Art. 41: the measures whose circumvention is prohibited. -/
inductive Measure where
  | art2 | art3 | art4 | art4a | art4b | art4c | art5_1 | art5_2 | art8 | art9 | art10a | art10b
  | art10d | art10e | art11 | art13 | art14a | art15 | art15a | art15b | art16 | art17 | art18
  | art22 | art23 | art30 | art30a | art31 | art33 | art34 | art35 | art37 | art37a | art37b
  deriving DecidableEq, Repr

/-- Art. 41 lists Arts. 2, 4a, 4b, 5(1), 8, 9, 10a, 10b, 10d, 10e, 11, 13, 14a, 15a, 15b, 17,
    22, 23, 30, 30a, 34, 35, 37a and 37b. -/
def Measure.inArt41 : Measure → Bool
  | .art2 | .art4a | .art4b | .art5_1 | .art8 | .art9 | .art10a | .art10b | .art10d | .art10e
  | .art11 | .art13 | .art14a | .art15a | .art15b | .art17 | .art22 | .art23 | .art30 | .art30a
  | .art34 | .art35 | .art37a | .art37b => true
  | _ => false

/-- Art. 41: participation in circumvention of a listed measure (C-72/11 Afrasiabi reading). -/
def circumvents (m : Measure) (p : Reg269.Participation) : Bool :=
  m.inArt41 && Reg269.circumvents p

/-- Art. 41 does not list Arts. 4, 4c (imports of listed items), 15 (gold), 16 (banknotes),
    33 (banking) or 3 and 18 (authorisation regimes): their circumvention is not caught by
    Art. 41 as such (direct or indirect breaches remain caught by the prohibitions). -/
theorem art41_gaps : Measure.inArt41 .art4 = false ∧ Measure.inArt41 .art15 = false ∧
    Measure.inArt41 .art16 = false ∧ Measure.inArt41 .art33 = false ∧
    Measure.inArt41 .art3 = false := by decide

/-- Art. 43: authorisation for health and safety of workers or environmental protection. Ten
    working days' prior notice to the Member States; in urgency, notice within three working
    days after the grant. -/
def art43NoticeOk (hol : List Date) (urgent : Bool) (notified : Option Date) (grant : Date) :
    Bool :=
  if urgent then
    match notified with
    | some n => decide (grant ≤ n) && decide (n.toDays ≤ workingDaysEnd hol grant 3)
    | none => false
  else workingNotice hol 10 notified grant

/-- Art. 43a: hydrocarbons licence in the Union held by an Annex IX person. -/
structure Art43a where
  licenceOn : Date
  designatedOn : Date
  /-- (b) necessary to avoid or remediate environmental damage or permanent destruction of
      the licence's value. -/
  necessary : Bool
  /-- Validity of the derogation and of the licence, in months. -/
  derogationMonths : Nat
  licenceMonthsLeft : Nat
  /-- Art. 43a(2): subrogation to contracts or indemnities. -/
  subrogation : Bool := false
  urgent : Bool := false
  notifiedOn : Option Date := none
  grantOn : Date
  deriving Repr

/-- Art. 43a(1) to (3). -/
def art43aPermitted (hol : List Date) (x : Art43a) : Bool :=
  decide (x.licenceOn < x.designatedOn) && x.necessary
    && decide (x.derogationMonths ≤ x.licenceMonthsLeft)
    && (!x.subrogation || decide (x.derogationMonths ≤ 60))
    && art43NoticeOk hol x.urgent x.notifiedOn x.grantOn

/-- Art. 43a(2): with subrogation, never more than five years. -/
theorem art43a_five_years (hol : List Date) (x : Art43a) (hs : x.subrogation = true)
    (h : art43aPermitted hol x = true) : x.derogationMonths ≤ 60 := by
  simp only [art43aPermitted, hs, Bool.and_eq_true, decide_eq_true_eq, Bool.not_true,
    Bool.false_or] at h
  exact h.1.2

/-- Art. 46(6): Annex IX reviewed at least every 12 months. -/
def nextReviewDue (last : Date) : Date := last.addMonths 12

end EuLaw.Sanctions.Iran

/-! # Regulation (EU) 2023/1529: Iran's military support (UAVs, missiles, navigation) -/

namespace EuLaw.Sanctions.IranMilitary

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Sanctions.Regime

/-- Art. 10 of Decision (CFSP) 2023/1532 (as amended by Decision (CFSP) 2026/1837). -/
def applicationEnd : Date := ⟨2027, 7, 27⟩

/-- Art. 2(7): wind-down of the original prohibitions (spent). -/
def originalContractLimit : Date := ⟨2023, 7, 26⟩
def originalWindDownEnd : Date := ⟨2023, 10, 27⟩

/-- An export of Annex II goods (UAV and missile components). -/
structure Export where
  /-- Art. 2(1): to a person in Iran or for use in Iran. -/
  toIran : Bool := true
  /-- Art. 2(1) second subparagraph: transit via Iran of goods exported from the Union. -/
  transitViaIran : Bool := false
  /-- Art. 2(3): non-military use and non-military end-user. -/
  nonMilitary : Bool := false
  /-- Art. 2(3)(a) to (c): medical or pharmaceutical; humanitarian, health emergency,
      prevention of serious events, natural disasters; diplomatic representations. -/
  permittedPurpose : Bool := false
  authorised : Bool := false
  /-- Art. 2(4): authorisation annulled, suspended or revoked. -/
  revoked : Bool := false
  contractOn : Option Date := none
  performedOn : Date := ⟨2026, 12, 11⟩
  deriving Repr

/-- Art. 2(7): obligations under contracts concluded before 26 July 2023, until 27 October
    2023. -/
def originalWindDown (x : Export) : Bool :=
  match x.contractOn with
  | some c => decide (c < originalContractLimit) && untilDay originalWindDownEnd x.performedOn
  | none => false

/-- Art. 2(1) to (4), (7): the export, transit or related service is lawful. -/
def exportLawful (x : Export) : Bool :=
  (!x.toIran && !x.transitViaIran)
    || (x.authorised && !x.revoked && x.nonMilitary && x.permittedPurpose)
    || originalWindDown x

/-- Art. 2(3): even for a medical purpose, a military end-user excludes the derogation. -/
theorem military_end_user_excluded (x : Export) (hi : x.toIran = true)
    (hm : x.nonMilitary = false) (hw : originalWindDown x = false) : exportLawful x = false := by
  simp [exportLawful, hi, hm, hw]

/-- Art. 2(1): the transit ban catches exports to third countries routed through Iran. -/
theorem transit_caught (x : Export) (ht : x.transitViaIran = true) (ha : x.authorised = false)
    (hw : originalWindDown x = false) : exportLawful x = false := by
  simp [exportLawful, ht, ha, hw]

/-- Art. 2a(2): grounds for listing a port or lock in Annex IV. -/
inductive PortGround where
  /-- (a) owned, operated or controlled by a listed person. -/
  | ownedByListed
  /-- (b) owned, operated or controlled by an entity 50 % or more owned by a listed entity. -/
  | ownedBySubsidiary (shareBasisPoints : Nat)
  /-- (c) by a person acting on behalf of (a) or (b). -/
  | agent
  /-- (d) used for the transfer of Iranian UAVs or missiles to Russia. -/
  | transferToRussia
  deriving DecidableEq, Repr

/-- Art. 2a(2)(b): 50 % or more, in basis points (`Ownership.ownershipThreshold`). -/
def PortGround.valid : PortGround → Bool
  | .ownedBySubsidiary s => decide (Ownership.ownershipThreshold ≤ s)
  | _ => true

/-- Art. 2a(1), (3): transactions with a listed port or lock are prohibited, except for a
    vessel in need of assistance, emergency port call, saving life, humanitarian purposes,
    prevention of serious events, natural disasters. -/
def portTransactionAllowed (portListed emergencyException : Bool) : Bool :=
  !portListed || emergencyException

/-- Art. 3(1): listing criteria. -/
inductive Criterion where
  /-- (a) Iran's UAV or missile programme. -/
  | programme
  /-- (b)(i) transfers of UAVs or missiles to Russia. -/
  | transferRussia
  /-- (b)(ii) to armed groups in the Middle East and Red Sea region. -/
  | transferArmedGroups
  /-- (b)(iii) to persons acting in breach of UNSCR 2216 (2015) (Yemen). -/
  | transferUNSCR2216
  /-- (ba) freedom of navigation in the Middle East (Regulation 2026/1164). -/
  | navigation
  /-- (c) association with (a), (b) or (ba). -/
  | associated
  deriving DecidableEq, Repr

/-- Criterion (ba) applies only from 27 May 2026 (Regulation 2026/1164 in force the day after
    publication on 26 May 2026). -/
def navigationCriterionFrom : Date := ⟨2026, 5, 27⟩

/-- A criterion was available on a given day. -/
def Criterion.availableOn (c : Criterion) (d : Date) : Bool :=
  match c with
  | .navigation => decide (navigationCriterionFrom ≤ d)
  | _ => true

/-- Derogations by authorisation (Arts. 3a to 3ca, 3e(2)). -/
inductive Ground where
  /-- Art. 3a(a) to (c): basic needs, legal fees, holding fees. -/
  | basicNeeds
  | legalFees
  | holdingFees
  /-- Art. 3a(d): extraordinary expenses, two weeks' notice. -/
  | extraordinary
  /-- Art. 3a(e): diplomatic missions, consular posts, international organisations. -/
  | diplomatic
  /-- Art. 3b: decisions (as Reg 269/2014 Art. 5). -/
  | decision
  /-- Art. 3c: prior contracts. -/
  | priorContract
  /-- Art. 3ca(1): ground handling for Annex III entries 10 to 12. -/
  | groundHandling
  /-- Art. 3ca(2): critical air safety matters, after consulting EASA. -/
  | airSafety
  /-- Art. 3e(2): exclusively humanitarian purposes in Iran. -/
  | humanitarian
  deriving DecidableEq, Repr

/-- Facts of a 2023/1529 application. -/
structure App extends Application where
  /-- Art. 3a(a): the beneficiary of basic needs is a natural person. -/
  naturalPerson : Bool := true
  /-- Art. 3ca(1): the entity is entry 10, 11 or 12 of Annex III. -/
  entryNumber : Nat := 0
  /-- Art. 3ca(2): EASA consulted beforehand. -/
  easaConsulted : Bool := false

/-- The conditions of each derogation. -/
def conditions (g : Ground) (a : App) : Bool :=
  match g with
  | .basicNeeds => a.purposeShown && a.naturalPerson
  | .extraordinary => a.purposeShown && calendarNotice 14 a.msNotifiedOn a.grantOn
  | .decision => lienConditions a.toApplication (Reg269.decisionQualifies a.listedOn a.decision)
  | .priorContract => Regime.priorContract a.listedOn a.contractOn && !a.paymentBreaches
  | .groundHandling => a.purposeShown && (a.entryNumber == 10 || a.entryNumber == 11 || a.entryNumber == 12)
  | .airSafety => a.purposeShown && a.easaConsulted
  | _ => a.purposeShown

/-- Art. 3e(3): a humanitarian request is deemed granted absent a reaction within five working
    days (the rule of Reg 269/2014 Art. 2a(3)). -/
def permitted (hol : List Date) (g : Ground) (a : App) (receipt : Option Date := none)
    (reaction : Option Date := none) : Bool :=
  conditions g a &&
    (a.authorised ||
      (g == .humanitarian &&
        match receipt with
        | some r => Reg269.deemedGranted hol r reaction
        | none => false))

/-- Art. 3a(a): basic needs are available only for natural persons. -/
theorem basicNeeds_natural_only (hol : List Date) (a : App) (h : a.naturalPerson = false) :
    permitted hol .basicNeeds a = false := by
  simp [permitted, conditions, h]

/-- Art. 3ca(1): ground handling only for entries 10 to 12. -/
theorem groundHandling_entries (hol : List Date) (a : App) (h : a.entryNumber = 9) :
    permitted hol .groundHandling a = false := by
  simp [permitted, conditions, h]

/-- Art. 3e(3): silence beyond five working days grants the humanitarian authorisation. -/
theorem humanitarian_silence (hol : List Date) (a : App) (r : Date) (hp : a.purposeShown = true) :
    permitted hol .humanitarian a (some r) none = true := by
  simp [permitted, conditions, hp, Reg269.deemedGranted]

/-- Exemptions by law (no authorisation): Art. 3d crediting, Art. 3e(1) pillar-assessed
    humanitarian partners, Art. 3f(1)(a) to (d) humanitarian, evacuation, disaster relief,
    flights for negotiations, emergency landings, official diplomatic travel. -/
inductive Exemption where
  | crediting (additionsFrozen : Bool)
  | pillarAssessedPartner (exclusivelyHumanitarian : Bool)
  | art3f
  deriving DecidableEq, Repr

def Exemption.applies : Exemption → Bool
  | .crediting f => f
  | .pillarAssessedPartner h => h
  | .art3f => true

/-- Art. 3f(2): the operator informs its competent authority within two weeks of making funds
    available under Art. 3f(1). -/
def art3fReportDeadline (madeAvailable : Date) : Nat := madeAvailable.toDays + 14

/-- Art. 12(2)(a): listed persons report their assets within six weeks of listing
    (Regulation 1182/71 counting). -/
def listedReportDeadline (hol : List Date) (listedOn : Date) : Nat :=
  periodEnd hol listedOn (.weeks 6)

/-- Art. 12(3): failing to report in time counts as participation in circumvention. -/
def failureToReport (hol : List Date) (listedOn : Date) (reportedOn : Option Date)
    (today : Date) : Bool :=
  match reportedOn with
  | some r => decide (listedReportDeadline hol listedOn < r.toDays)
  | none => decide (listedReportDeadline hol listedOn < today.toDays)

/-- Art. 12(2)(a): the deadline is at least 42 days after listing. -/
theorem listedReportDeadline_ge (hol : List Date) (l : Date) :
    l.toDays + 42 ≤ listedReportDeadline hol l := by
  have := lastDay_le_periodEnd hol l (.weeks 6)
  simp only [Period.lastDay] at this
  simp only [listedReportDeadline]; omega

/-- Art. 11: the no-claims clause covers Iranian persons. -/
def claimBarred (affected : Bool) (c : Claimant) : Bool := Regime.claimBarred true affected c

/-- Art. 7(4): Annex III reviewed at least every 12 months. -/
def nextReviewDue (last : Date) : Date := last.addMonths 12

/-- The measures apply on a day up to the end date of the Decision (inclusive, "shall apply
    until 27 July 2027": the Decision's end date is read inclusively as in Reg 269/2014's
    `Listing.activeOn`). -/
def inForceOn (d : Date) : Bool := decide (d ≤ applicationEnd)

/-! ### Art. 17 of 32023R1529: entry into force -/

/-- Art. 17 of 32023R1529: publication in the Official Journal on 25 July 2023. -/
def art17Publication : EuLaw.Time.Date := ⟨2023, 7, 25⟩

/-- Art. 17 of 32023R1529: entry into force on the day following its publication, that is 26 July 2023. -/
def art17EntryIntoForce : EuLaw.Time.Date := ⟨2023, 7, 26⟩

/-! ### Art. 19 of 32014R1352: entry into force -/

/-- Art. 19 of 32014R1352: publication in the Official Journal on 19 December 2014. -/
def art19Publication : EuLaw.Time.Date := ⟨2014, 12, 19⟩

/-- Art. 19 of 32014R1352: entry into force on the day of its publication, that is 19 December 2014. -/
def art19EntryIntoForce : EuLaw.Time.Date := ⟨2014, 12, 19⟩

/-! ### Art. 26 of 32016R0044: entry into force -/

/-- Art. 26 of 32016R0044: publication in the Official Journal on 19 January 2016. -/
def art26Publication : EuLaw.Time.Date := ⟨2016, 1, 19⟩

/-- Art. 26 of 32016R0044: entry into force on the day following its publication, that is 20 January 2016. -/
def art26EntryIntoForce : EuLaw.Time.Date := ⟨2016, 1, 20⟩

/-! ### Art. 51 of 32012R0267: entry into force -/

/-- Art. 51 of 32012R0267: publication in the Official Journal on 24 March 2012. -/
def art51Publication : EuLaw.Time.Date := ⟨2012, 3, 24⟩

/-- Art. 51 of 32012R0267: entry into force on the day of its publication, that is 24 March 2012. -/
def art51EntryIntoForce : EuLaw.Time.Date := ⟨2012, 3, 24⟩

/-! ### Art. 25 of 32016R0044: repeal -/

/-- Art. 25 of 32016R0044: Regulation (EU) No 204/2011 is repealed. -/
def art25Repealed : String := "Regulation (EU) No 204/2011"

end EuLaw.Sanctions.IranMilitary

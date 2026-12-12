import EuLawLean.Time.Reg1182_71

/-!
# European Parliament elections: Directive 93/109/EC, its recast 2025/1788, and the 1976 Electoral Act

## Legal status on 10 December 2026

* Council Directive 93/109/EC of 6 December 1993 (OJ L 329, 30.12.1993, p. 34), CELEX 31993L0109,
  is in force. Latest consolidation: 01993L0109-20130127, retrieved from CELLAR
  (<http://publications.europa.eu/resource/celex/01993L0109-20130127>). Its only amendment is
  Council Directive 2013/1/EU of 20 December 2012 (OJ L 26, 26.1.2013, p. 27), which rewrote
  Art. 6 (deprivation of the right to stand, five-working-day exchange) and Art. 10(1)(a), (d)
  and deleted Art. 10(2) (the old attestation from the home State).
* The recast proposal COM(2021) 732 of 25 November 2021 has been ADOPTED: Council Directive
  (EU) 2025/1788 of 24 June 2025 (recast), OJ L, 2025/1788, 8.9.2025, CELEX 32025L1788 (special
  legislative procedure, Art. 22(2) TFEU, Parliament consulted). It entered into force on the
  twentieth day after publication, 28 September 2025 (Art. 23). Art. 22 repeals Directive
  93/109/EC "with effect from 30 September 2027" (CELLAR records 29 September 2027 as the last
  day of validity of 31993L0109); Art. 21(1): transposition of the substantively amended
  provisions "within 29 September 2027"; Art. 23: Arts. 1 to 8, 9(1) and (3), 10(2) and 11(2)
  apply from 30 September 2027. So on 10 December 2026 the 1993 Directive governs; the 2029
  elections will be governed by the recast. Both are modelled (`Regime`).
* The 1976 Electoral Act (Act annexed to Decision 76/787/ECSC, EEC, Euratom, OJ L 278,
  8.10.1976, p. 5, CELEX 41976X1008(01)), latest consolidation 01976X1008(01)-20020923 after
  Decision 2002/772/EC, Euratom. Council Decision (EU, Euratom) 2018/994 of 13 July 2018
  amending it (compulsory threshold of 2 % to 5 % for constituencies of more than 35 seats,
  penalties for double voting, postal and electronic voting) is NOT in force: it needs approval
  by all Member States and CELLAR still records it as not in force on 10 December 2026 (the
  Parliament's resolution TA-10-2026-0006 of 20 January 2026 still calls for its entry into
  force). The 2022 Parliament proposal for a new Electoral Act (2020/2220(INL), Art. 223(1)
  TFEU, transnational list) is pending in the Council. Neither is modelled.

## What is modelled

Electoral Act: Art. 3 (threshold at most 5 % of votes cast), Art. 5 (five-year term), Art. 7(1)
and (2) (incompatibilities, national parliament since 2004), Art. 9 (no one votes twice),
Art. 10(1) (one electoral period from Thursday morning to Sunday), Art. 10(2) (no results before
the last polls close), Art. 11(2) (alternative period at most two months before or one month
after) and 11(3) (constitutive session on the first Tuesday after one month from the end of the
electoral period).

Directive 93/109/EC (and the same article numbers in 2025/1788 unless stated):
* Art. 3: the right to vote and stand of a non-national Union citizen on the reference date who
  meets the conditions imposed on nationals; second subparagraph: nationality periods are met by
  being a national of any Member State.
* Art. 4: one vote, one candidacy. Art. 8: the choice to vote in the residence State, and
  compulsory voting once that choice is made.
* Art. 5: residence periods required of nationals are met by equivalent residence in other
  Member States (not for a constituency or locality).
* Art. 6 as amended by 2013/1/EU: deprivation of the right to stand by an individual judicial
  decision or an administrative decision open to judicial remedy, under the law of either State;
  the home State answers within five working days (or a shorter requested time); the candidate
  is admitted if no answer comes in time; invalidating information leads to refusal, or failing
  that to preventing election or the exercise of the mandate.
* Art. 7: deprivation of the right to vote in the home State by an individual civil law or
  criminal law decision.
* Arts. 9 and 10: the elements of the formal declarations, mandatory and optional, in both
  versions (the recast adds name, date and place of birth, identification number, document
  serial, date, contact details).
* Art. 13: the information exchange; the recast adds the start "no later than six weeks before
  the first day of the electoral period".
* Art. 14 (93/109) and Art. 16 (2025/1788): the derogation for a Member State where non-national
  Union citizens of voting age exceed 20 % of all Union citizens of voting age residing there:
  residence periods of at most 5 years (vote) and 10 years (stand), not applicable to those who
  lost their home vote because they live abroad. Under 93/109 the share is measured "on 1
  January 1993"; the recast drops that date (current share). Only Luxembourg has invoked it;
  the Commission's report COM(2023) 688 under Art. 14(3) notes that Luxembourg no longer makes
  voting or candidacy subject to a minimum residence period, and still considers the derogation
  warranted (list composition).
* Recast only: Art. 14 (advance, postal, electronic voting on the same terms as nationals),
  Art. 16(3) (Commission report 18 months before each election), Art. 17 (Member State report
  within six months, Commission report within one year after each election), Art. 18 (evaluation
  within two years after the 2034 elections), Art. 20(6) (two-month objection period for
  delegated acts, extendable by two months).

## Case law

* Préfet du Gers, C-673/20 (Grand Chamber, 9 June 2022): the right under Arts. 20(2)(b) and 22
  TFEU presupposes Union citizenship; a United Kingdom national who lost Union citizenship on 1
  February 2020 has no right to vote in his Member State of residence. `unionCitizen` is checked
  on the reference date (Art. 3(a)).
* Delvigne, C-650/13 (Grand Chamber, 6 October 2015): Art. 39(2) of the Charter applies to the
  conditions a Member State sets for its own nationals; a loss of the right to vote by operation
  of law after a serious criminal conviction can be a proportionate limitation (Art. 52(1)).
  This is a residence-State condition (Art. 3(b)) and enters as `meetsVoteConditions`; by
  contrast, under Art. 7 only an individual civil or criminal law decision of the home State
  bars voting in the residence State.
* Eman and Sevinger, C-300/04 (Grand Chamber, 12 September 2006): the definition of who votes
  is for the Member States, within the principle of equal treatment; Spain v United Kingdom,
  C-145/04 (same day): Member States may extend the franchise beyond their nationals and Union
  citizens. Neither is a rule modelled here, but both justify treating the national conditions
  as an input.
* Junqueras Vies, C-502/19 (Grand Chamber, 19 December 2019): a person officially declared
  elected acquires the status of member of the Parliament from that proclamation (relevant to
  Art. 6(4): "preventing the exercise of the mandate" is the last-stage remedy).

## Assumptions

* Member States are ISO 3166 codes (`String`). Durations are inputs in months (residence) and
  years (nationality). A derogation of `n` years is met by `12 * n` months of residence.
* "Exceeds 20 %" is strict: `total < 5 * nonNationals`.
* The five working days of Art. 6(3) run from the day after reception (Regulation 1182/71,
  Art. 3(1)), with the home State's public holidays as a parameter.
* Art. 11(2) of the Electoral Act: "not more than two months before" is checked as
  `normal ≤ alt + 2 months` and "one month after" as `alt ≤ normal + 1 month`.
* Art. 11(3): "the first Tuesday after expiry of an interval of one month from the end of the
  electoral period" is the first Tuesday strictly after the day one month after the Sunday. This
  gives 2 July 2019 and 16 July 2024, the actual constitutive sessions.
-/

namespace EuLaw.Citizenship.EPElections

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- A Member State, by ISO 3166 code. -/
abbrev MS := String

/-! ## Legal status: which directive applies -/

/-- The two versions of the detailed arrangements. -/
inductive Regime where
  | dir93_109
  | dir2025_1788
  deriving DecidableEq, Repr

/-- Publication of Directive 2025/1788 (OJ L, 8.9.2025). -/
def publication2025 : Date := ⟨2025, 9, 8⟩
/-- Art. 23 of 2025/1788: entry into force on the twentieth day after publication. -/
def entryIntoForce2025 : Date := ⟨2025, 9, 28⟩
/-- Art. 21(1) of 2025/1788: transposition "within 29 September 2027". -/
def transpositionDeadline : Date := ⟨2027, 9, 29⟩
/-- Art. 22 of 2025/1788: repeal of 93/109 with effect from 30 September 2027; Art. 23 second
    paragraph: Arts. 1 to 8, 9(1) and (3), 10(2), 11(2) apply from that day. -/
def repealDate : Date := ⟨2027, 9, 30⟩

/-- The regime governing a reference date. -/
def regimeOn (d : Date) : Regime :=
  if d.toDays < repealDate.toDays then .dir93_109 else .dir2025_1788

/-- Art. 23: the recast entered into force twenty days after publication. -/
theorem entryIntoForce_twentieth_day : publication2025.addDays 20 = entryIntoForce2025 := by
  decide

/-- Repeal takes effect the day after the transposition deadline. -/
theorem repeal_day_after_transposition : transpositionDeadline.addDays 1 = repealDate := by
  decide

/-- On 10 December 2026 the 1993 Directive governs. -/
theorem regime_today : regimeOn ⟨2026, 12, 10⟩ = .dir93_109 := by decide

/-- The 2029 elections (any day of 2029) are governed by the recast. -/
theorem regime_2029 (m d : Nat) : regimeOn ⟨2029, m, d⟩ = .dir2025_1788 := by
  unfold regimeOn
  split
  · rename_i h
    simp only [Date.toDays, repealDate] at h
    have h1 : daysBeforeYear 2027 + daysBeforeMonth 2027 9 + (30 - 1) < daysBeforeYear 2029 := by
      decide
    omega
  · rfl

/-- Regimes switch once: the recast never gives way to the 1993 Directive later. -/
theorem regimeOn_mono {a b : Date} (h : a.toDays ≤ b.toDays)
    (ha : regimeOn a = .dir2025_1788) : regimeOn b = .dir2025_1788 := by
  unfold regimeOn at *
  split at ha
  · cases ha
  · split
    · omega
    · rfl

/-! ## The 1976 Electoral Act -/

section ElectoralAct

/-- Art. 3: a national threshold, in basis points of votes cast, is lawful if at most 5 %. -/
def thresholdLawful (bp : Nat) : Bool := bp ≤ 500

/-- A list reaches a threshold of `bp` basis points if `votes / cast ≥ bp / 10000`. -/
def passesThreshold (bp votes cast : Nat) : Bool := bp * cast ≤ votes * 10000

/-- Art. 3: a list with at least 5 % of votes cast passes every lawful threshold. -/
theorem fivePercent_passes {bp votes cast : Nat} (h : thresholdLawful bp = true)
    (hv : 500 * cast ≤ votes * 10000) : passesThreshold bp votes cast = true := by
  simp only [thresholdLawful, passesThreshold, decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_right cast h) hv

/-- A lower threshold lets through every list a higher one lets through. -/
theorem passes_antitone {bp bp' votes cast : Nat} (h : bp ≤ bp')
    (hp : passesThreshold bp' votes cast = true) : passesThreshold bp votes cast = true := by
  simp only [passesThreshold, decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_right cast h) hp

/-- Art. 5(1): the term is five years. -/
def termYears : Nat := 5

/-- Art. 7(1) and (2): offices incompatible with that of member of the European Parliament. -/
inductive Office where
  | nationalGovernment
  | commission
  | courtOfJustice
  | ecbBoard
  | courtOfAuditors
  | ombudsman
  | eesc
  | committeeOfRegions
  | fundManagementBody
  | eib
  | unionOfficial
  | nationalParliament
  | regionalParliament
  | mayor
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2) (national parliament from the 2004 elections; the Irish and United Kingdom
    transitional dual mandates are spent). Regional and local offices are only incompatible
    where national law extends incompatibilities (Art. 7(3)): `nationalExtension`. -/
def incompatible (nationalExtension : Office → Bool) : Office → Bool
  | .regionalParliament => nationalExtension .regionalParliament
  | .mayor => nationalExtension .mayor
  | _ => true

/-- Art. 7(2): a seat in a national parliament is incompatible whatever national law says. -/
theorem nationalParliament_incompatible (ext : Office → Bool) :
    incompatible ext .nationalParliament = true := rfl

/-- Art. 10(1): an electoral period, given by its first day. -/
structure ElectoralPeriod where
  start : Date
  deriving DecidableEq, Repr

/-- Art. 10(1): the period starts on a Thursday. -/
def ElectoralPeriod.valid (p : ElectoralPeriod) : Bool := p.start.weekday == .thursday

/-- Art. 10(1): its last day, the following Sunday. -/
def ElectoralPeriod.endDay (p : ElectoralPeriod) : Date := p.start.addDays 3

/-- Art. 10(1): every Member State's polling day falls within the period. -/
def ElectoralPeriod.contains (p : ElectoralPeriod) (d : Date) : Bool :=
  p.start.toDays ≤ d.toDays && d.toDays ≤ p.start.toDays + 3

theorem weekdayOfDays_thursday {n : Nat} (h : weekdayOfDays n = .thursday) : n % 7 = 3 := by
  unfold weekdayOfDays at h
  split at h <;> simp_all

/-- Art. 10(1): a valid electoral period ends on a Sunday. -/
theorem endDay_sunday (p : ElectoralPeriod) (h : p.valid = true) :
    p.endDay.weekday = .sunday := by
  simp only [ElectoralPeriod.valid, beq_iff_eq, Date.weekday] at h
  have h3 := weekdayOfDays_thursday h
  simp only [ElectoralPeriod.endDay, Date.weekday, Date.addDays, (Date.ofDays_spec _).2]
  have : (p.start.toDays + 3) % 7 = 6 := by omega
  unfold weekdayOfDays
  rw [this]
  rfl

/-- Art. 10(2): results may be made public once polls have closed in every Member State (times
    in minutes UTC). -/
def mayPublishResults (closingTimes : List Nat) (t : Nat) : Bool := closingTimes.all (· ≤ t)

/-- Art. 10(2): no Member State publishes before the last polls close. -/
theorem publish_after_every_close {cs : List Nat} {t c : Nat}
    (h : mayPublishResults cs t = true) (hc : c ∈ cs) : c ≤ t := by
  simp only [mayPublishResults, List.all_eq_true, decide_eq_true_eq] at h
  exact h c hc

/-- Art. 11(2) second subparagraph: an alternative period is at most two months before, or one
    month after, the normal period. -/
def alternativeLawful (normal alt : ElectoralPeriod) : Bool :=
  alt.valid && normal.start.toDays ≤ (alt.start.addMonths 2).toDays &&
    alt.start.toDays ≤ (normal.start.addMonths 1).toDays

/-- Art. 11(2): the Council decides at least one year before the end of the term. -/
def alternativeDecisionTimely (decision termEnd : Date) : Bool :=
  (decision.addMonths 12).toDays ≤ termEnd.toDays

/-- The normal period itself is always a lawful choice. -/
theorem normal_alternativeLawful (p : ElectoralPeriod) (hv : p.start.Valid)
    (h : p.valid = true) : alternativeLawful p p = true := by
  simp only [alternativeLawful, h, Bool.true_and, Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨Date.toDays_le_addMonths hv 2, Date.toDays_le_addMonths hv 1⟩

/-- First day number strictly after `n` that is a Tuesday (day numbers `≡ 1 mod 7`). -/
def firstTuesdayAfter (n : Nat) : Nat := n + 1 + (8 - (n + 1) % 7) % 7

theorem firstTuesdayAfter_tuesday (n : Nat) : (firstTuesdayAfter n) % 7 = 1 := by
  unfold firstTuesdayAfter; omega

theorem firstTuesdayAfter_bounds (n : Nat) :
    n < firstTuesdayAfter n ∧ firstTuesdayAfter n ≤ n + 7 := by
  unfold firstTuesdayAfter; omega

/-- Art. 11(3): the constitutive session. -/
def constitutiveSession (p : ElectoralPeriod) : Date :=
  Date.ofDays (firstTuesdayAfter (p.endDay.addMonths 1).toDays)

/-- Art. 11(3): the constitutive session is a Tuesday, after the one-month interval and within
    a week of its expiry. -/
theorem constitutiveSession_spec (p : ElectoralPeriod) :
    (constitutiveSession p).weekday = .tuesday ∧
    (p.endDay.addMonths 1).toDays < (constitutiveSession p).toDays ∧
    (constitutiveSession p).toDays ≤ (p.endDay.addMonths 1).toDays + 7 := by
  simp only [constitutiveSession, Date.weekday, (Date.ofDays_spec _).2]
  refine ⟨?_, (firstTuesdayAfter_bounds _).1, (firstTuesdayAfter_bounds _).2⟩
  unfold weekdayOfDays
  rw [firstTuesdayAfter_tuesday]
  rfl

end ElectoralAct

/-! ## Arts. 3, 5, 6, 7 and 14/16: who may vote and stand -/

/-- The form of a decision depriving a person of electoral rights. -/
inductive DecisionKind where
  /-- An individual decision of a civil or criminal court. -/
  | civilOrCriminalCourt
  /-- Another individual judicial decision. -/
  | otherJudicial
  /-- An administrative decision that can be subject to judicial remedies. -/
  | appealableAdministrative
  /-- An administrative decision not open to judicial remedy. -/
  | unappealableAdministrative
  /-- A loss by operation of law, without an individual decision. -/
  | operationOfLaw
  deriving DecidableEq, Repr

/-- Art. 6(1) as amended by 2013/1/EU: a deprivation of the right to stand that counts. -/
def DecisionKind.barsStanding : DecisionKind → Bool
  | .civilOrCriminalCourt | .otherJudicial | .appealableAdministrative => true
  | .unappealableAdministrative | .operationOfLaw => false

/-- Art. 7(1): a home-State deprivation of the right to vote that counts. -/
def DecisionKind.barsVotingFromHome : DecisionKind → Bool
  | .civilOrCriminalCourt => true
  | _ => false

/-- A Union citizen as seen on the reference date (Art. 2(8)). -/
structure Citizen where
  nationalities : List MS
  residence : MS
  /-- Union citizen on the reference date (Art. 3(a); Préfet du Gers). -/
  unionCitizen : Bool := true
  /-- Meets the conditions the residence State imposes on its nationals for voting, other than
      residence and nationality periods (age, capacity, its own disqualifications). -/
  meetsVoteConditions : Bool := true
  /-- The same for standing. -/
  meetsStandConditions : Bool := true
  /-- Months of residence in the residence State. -/
  monthsInHost : Nat := 0
  /-- Months of residence in other Member States (Art. 5). -/
  monthsInOtherMS : Nat := 0
  /-- Years as a national of any Member State (Art. 3, second subparagraph). -/
  yearsAsMSNational : Nat := 0
  homeVoteDeprivation : Option DecisionKind := none
  /-- A deprivation of the right to stand under the law of either State (Art. 6(1)). -/
  standDeprivation : Option DecisionKind := none
  /-- Has lost the right to vote in the home State because of residence abroad (Art. 14(1)
      third subparagraph, Art. 16(1) third subparagraph of the recast). -/
  lostHomeRightsByResidence : Bool := false
  deriving Repr

/-- Art. 14(1)(a), (b) of 93/109, Art. 16(1)(a), (b) of the recast: a residence derogation. -/
structure Derogation where
  voteYears : Nat
  standYears : Nat
  deriving DecidableEq, Repr

/-- The residence State's rules. -/
structure NationalRules where
  /-- Minimum residence in the electoral territory required of nationals (months, Art. 5). -/
  minResidenceMonths : Nat := 0
  /-- Minimum years of nationality required of national candidates (Art. 3). -/
  minNationalityYears : Nat := 0
  derogation : Option Derogation := none
  deriving Repr

/-- Art. 2(3) and 3(b): the person is not a national of the residence State. A dual national who
    holds the residence State's nationality votes there as a national, outside the Directive. -/
def Citizen.nonNational (c : Citizen) : Bool := !c.nationalities.contains c.residence

/-- Art. 3(a), (b): within the Directive. -/
def Citizen.inScope (c : Citizen) : Bool := c.unionCitizen && c.nonNational

/-- Art. 5: residence anywhere in the Union counts towards a residence period required of
    nationals. -/
def residenceOk (r : NationalRules) (c : Citizen) : Bool :=
  r.minResidenceMonths ≤ c.monthsInHost + c.monthsInOtherMS

/-- Art. 3, second subparagraph: nationality of any Member State counts. -/
def nationalityOk (r : NationalRules) (c : Citizen) : Bool :=
  r.minNationalityYears ≤ c.yearsAsMSNational

/-- Art. 14(1)(a) / 16(1)(a) and the third subparagraph. -/
def derogationVoteOk (r : NationalRules) (c : Citizen) : Bool :=
  match r.derogation with
  | none => true
  | some d => c.lostHomeRightsByResidence || 12 * d.voteYears ≤ c.monthsInHost

/-- Art. 14(1)(b) / 16(1)(b) and the third subparagraph. -/
def derogationStandOk (r : NationalRules) (c : Citizen) : Bool :=
  match r.derogation with
  | none => true
  | some d => c.lostHomeRightsByResidence || 12 * d.standYears ≤ c.monthsInHost

/-- Arts. 3, 5, 7 and 14: the right to vote in the residence State. -/
def mayVote (r : NationalRules) (c : Citizen) : Bool :=
  c.inScope && c.meetsVoteConditions && residenceOk r c &&
    !(c.homeVoteDeprivation.any DecisionKind.barsVotingFromHome) && derogationVoteOk r c

/-- Arts. 3, 5, 6 and 14: the right to stand in the residence State. -/
def mayStand (r : NationalRules) (c : Citizen) : Bool :=
  c.inScope && c.meetsStandConditions && residenceOk r c && nationalityOk r c &&
    !(c.standDeprivation.any DecisionKind.barsStanding) && derogationStandOk r c

/-! ### Theorems on the rights -/

/-- Préfet du Gers: without Union citizenship on the reference date there is no right to vote. -/
theorem mayVote_requires_citizenship (r : NationalRules) (c : Citizen)
    (h : c.unionCitizen = false) : mayVote r c = false := by
  simp [mayVote, Citizen.inScope, h]

/-- Art. 3(b): a national of the residence State (even a dual national) is outside the
    Directive. -/
theorem national_outside (r : NationalRules) (c : Citizen) (h : c.residence ∈ c.nationalities) :
    mayVote r c = false ∧ mayStand r c = false := by
  have : c.nonNational = false := by simp [Citizen.nonNational, h]
  simp [mayVote, mayStand, Citizen.inScope, this]

/-- Art. 5: only total residence in the Union matters, not where it was spent (without a
    derogation). -/
theorem residence_where_irrelevant (r : NationalRules) (c : Citizen) (k : Nat)
    (hk : k ≤ c.monthsInHost) :
    residenceOk r { c with monthsInHost := c.monthsInHost - k, monthsInOtherMS :=
      c.monthsInOtherMS + k } = residenceOk r c := by
  simp only [residenceOk]
  have : c.monthsInHost - k + (c.monthsInOtherMS + k) = c.monthsInHost + c.monthsInOtherMS := by
    omega
  rw [this]

/-- Art. 6(1): an administrative decision not open to judicial remedy does not bar standing. -/
theorem unappealable_does_not_bar (r : NationalRules) (c : Citizen) :
    mayStand r { c with standDeprivation := some .unappealableAdministrative } =
    mayStand r { c with standDeprivation := none } := by
  simp [mayStand, DecisionKind.barsStanding, Citizen.inScope, Citizen.nonNational, residenceOk,
    nationalityOk, derogationStandOk]

/-- Art. 7(1): a home-State loss of the vote by operation of law (no individual civil or criminal
    decision) does not bar voting in the residence State. -/
theorem operationOfLaw_does_not_bar_vote (r : NationalRules) (c : Citizen) :
    mayVote r { c with homeVoteDeprivation := some .operationOfLaw } =
    mayVote r { c with homeVoteDeprivation := none } := by
  simp [mayVote, DecisionKind.barsVotingFromHome, Citizen.inScope, Citizen.nonNational,
    residenceOk, derogationVoteOk]

/-- Art. 6(1): an individual criminal judgment depriving the right to stand always bars. -/
theorem court_deprivation_bars (r : NationalRules) (c : Citizen)
    (h : c.standDeprivation = some .civilOrCriminalCourt) : mayStand r c = false := by
  simp [mayStand, h, DecisionKind.barsStanding]

/-- A derogation can only restrict: whoever may vote with it may vote without it. -/
theorem derogation_only_restricts (r : NationalRules) (c : Citizen)
    (h : mayVote r c = true) : mayVote { r with derogation := none } c = true := by
  simp only [mayVote, Bool.and_eq_true, residenceOk] at *
  exact ⟨h.1, rfl⟩

/-- More residence never takes the right to vote away. -/
theorem mayVote_mono_residence (r : NationalRules) (c : Citizen) (k : Nat)
    (h : mayVote r c = true) : mayVote r { c with monthsInHost := c.monthsInHost + k } = true := by
  have hs : ({ c with monthsInHost := c.monthsInHost + k } : Citizen).inScope = c.inScope := rfl
  unfold mayVote residenceOk derogationVoteOk at *
  rw [hs]
  cases hd : r.derogation with
  | none =>
    simp only [hd, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
    obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, -⟩ := h
    exact ⟨⟨⟨⟨h1, h2⟩, by omega⟩, h4⟩, trivial⟩
  | some dv =>
    simp only [hd, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
    obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := h
    refine ⟨⟨⟨⟨h1, h2⟩, by omega⟩, h4⟩, ?_⟩
    rcases h5 with h5 | h5
    · exact Or.inl h5
    · exact Or.inr (by omega)

/-! ### The derogation (Art. 14 of 93/109, Art. 16 of 2025/1788) -/

/-- Union citizens of voting age residing in a Member State: non-nationals and the total. -/
structure Electorate where
  nonNationals : Nat
  total : Nat
  deriving DecidableEq, Repr

/-- "Exceeds 20 %" of the total. -/
def Electorate.exceeds20 (e : Electorate) : Bool := e.total < 5 * e.nonNationals

/-- The facts relevant to the derogation: the share on 1 January 1993 and today. -/
structure DerogationFacts where
  on1993 : Electorate
  current : Electorate
  deriving DecidableEq, Repr

/-- Art. 14(1) of 93/109 (share on 1 January 1993) and Art. 16(1) of 2025/1788 (no date). -/
def mayDerogate : Regime → DerogationFacts → Bool
  | .dir93_109, f => f.on1993.exceeds20
  | .dir2025_1788, f => f.current.exceeds20

/-- The caps: 5 years for voting, 10 years for standing. -/
def Derogation.withinCaps (d : Derogation) : Bool := d.voteYears ≤ 5 && d.standYears ≤ 10

/-- A lawful derogation: an eligible Member State and residence periods within the caps. -/
def derogationLawful (r : Regime) (f : DerogationFacts) (d : Derogation) : Bool :=
  mayDerogate r f && d.withinCaps

/-- Exactly 20 % does not exceed 20 %. -/
theorem exactly20_not_eligible (n : Nat) : ({ nonNationals := n, total := 5 * n } :
    Electorate).exceeds20 = false := by
  simp [Electorate.exceeds20]

/-- Five years of residence satisfy any lawful voting derogation. -/
theorem fiveYears_enough (rg : Regime) (f : DerogationFacts) (r : NationalRules) (c : Citizen)
    (d : Derogation) (hr : r.derogation = some d) (hl : derogationLawful rg f d = true)
    (h : 60 ≤ c.monthsInHost) : derogationVoteOk r c = true := by
  simp only [derogationLawful, Derogation.withinCaps, Bool.and_eq_true, decide_eq_true_eq] at hl
  simp only [derogationVoteOk, hr, Bool.or_eq_true, decide_eq_true_eq]
  right; omega

/-- Ten years of residence satisfy any lawful candidacy derogation. -/
theorem tenYears_enough (rg : Regime) (f : DerogationFacts) (r : NationalRules) (c : Citizen)
    (d : Derogation) (hr : r.derogation = some d) (hl : derogationLawful rg f d = true)
    (h : 120 ≤ c.monthsInHost) : derogationStandOk r c = true := by
  simp only [derogationLawful, Derogation.withinCaps, Bool.and_eq_true, decide_eq_true_eq] at hl
  simp only [derogationStandOk, hr, Bool.or_eq_true, decide_eq_true_eq]
  right; omega

/-- Third subparagraph: a citizen who lost the home vote by living abroad is never subject to the
    residence periods. -/
theorem lostHome_exempt (r : NationalRules) (c : Citizen) (h : c.lostHomeRightsByResidence = true) :
    derogationVoteOk r c = true ∧ derogationStandOk r c = true := by
  simp only [derogationVoteOk, derogationStandOk]
  split <;> simp [h]

/-- The recast changes the test: a Member State below 20 % in 1993 but above it now may derogate
    only under the recast, and conversely. -/
theorem regimes_differ :
    (∃ f, mayDerogate .dir93_109 f = false ∧ mayDerogate .dir2025_1788 f = true) ∧
    (∃ f, mayDerogate .dir93_109 f = true ∧ mayDerogate .dir2025_1788 f = false) :=
  ⟨⟨⟨⟨10, 100⟩, ⟨30, 100⟩⟩, by decide⟩, ⟨⟨⟨30, 100⟩, ⟨10, 100⟩⟩, by decide⟩⟩

/-! ## Art. 4 and Electoral Act Art. 9: one vote; Art. 13: the information exchange -/

/-- An entry on a residence State's roll, with the home State named in the formal declaration
    (Art. 9(2)). -/
structure Registration where
  id : Nat
  home : MS
  residence : MS
  deriving DecidableEq, Repr

/-- Art. 13: on the information supplied, the home State removes (or blocks) the persons
    registered abroad from its roll for this election. Home rolls are (person, State) pairs. -/
def afterExchange (resRoll : List Registration) (homeRolls : List (Nat × MS)) :
    List (Nat × MS) :=
  homeRolls.filter (fun e => !resRoll.any (fun r => r.id == e.1 && r.home == e.2))

/-- Art. 13: after the exchange no one stays on the roll of the home State named in the
    declaration. -/
theorem exchange_removes (resRoll : List Registration) (homeRolls : List (Nat × MS))
    (r : Registration) (hr : r ∈ resRoll) : (r.id, r.home) ∉ afterExchange resRoll homeRolls := by
  intro hm
  simp only [afterExchange, List.mem_filter, Bool.not_eq_true', List.any_eq_false] at hm
  have := hm.2 r hr
  simp at this

/-- Number of rolls on which a person stands for one election. -/
def rollsOf (resRoll : List Registration) (homeRolls : List (Nat × MS)) (id : Nat) : Nat :=
  (resRoll.filter (·.id == id)).length +
    ((afterExchange resRoll homeRolls).filter (·.1 == id)).length

/-- Art. 4(1) is not guaranteed by Art. 13 for dual nationals: the exchange informs only the
    home State declared, so a citizen of FR and IT registered in BE who declared FR stays on the
    Italian roll. -/
theorem dualNational_gap :
    rollsOf [⟨1, "FR", "BE"⟩] [(1, "FR"), (1, "IT")] 1 = 2 := by decide

/-! ## Arts. 6(3) and (4): checking candidates -/

/-- The day `k` working days after day `start` (the start day excluded). -/
def nthWorkingDayAfter (hol : List Date) (start : Nat) : Nat → Nat
  | 0 => start
  | k + 1 => nextWorkingDay hol (nthWorkingDayAfter hol start k + 1)

theorem nthWorkingDayAfter_succ_gt (hol : List Date) (s k : Nat) :
    nthWorkingDayAfter hol s k < nthWorkingDayAfter hol s (k + 1) :=
  Nat.lt_of_lt_of_le (Nat.lt_succ_self _) (le_nextWorkingDay hol _)

theorem nthWorkingDayAfter_mono (hol : List Date) (s : Nat) {a b : Nat} (h : a ≤ b) :
    nthWorkingDayAfter hol s a ≤ nthWorkingDayAfter hol s b := by
  induction b with
  | zero => cases Nat.le_zero.mp h; exact Nat.le_refl _
  | succ b ih =>
    rcases Nat.lt_or_ge a (b + 1) with hl | hl
    · exact Nat.le_trans (ih (Nat.le_of_lt_succ hl))
        (Nat.le_of_lt (nthWorkingDayAfter_succ_gt hol s b))
    · rw [Nat.le_antisymm h hl]; exact Nat.le_refl _

/-- Art. 6(3): the home State answers within five working days of receiving the notification,
    or within the shorter time requested by the residence State where possible. -/
def answerDeadline (hol : List Date) (received : Date) (requested : Option Nat := none) : Nat :=
  nthWorkingDayAfter hol received.toDays (min 5 (requested.getD 5))

/-- A shorter requested time never extends the deadline. -/
theorem answerDeadline_le_five (hol : List Date) (received : Date) (req : Option Nat) :
    answerDeadline hol received req ≤ answerDeadline hol received none :=
  nthWorkingDayAfter_mono hol _ (Nat.min_le_left _ _)

/-- What the home State's information says, and when it arrives (day number). -/
structure HomeAnswer where
  day : Nat
  invalidates : Bool
  deriving DecidableEq, Repr

/-- Art. 6(3) second subparagraph and 6(4): the admissibility decision. The candidate is refused
    only if invalidating information arrived in time; no answer means admission. -/
def admittedAtDeadline (deadline : Nat) (answer : Option HomeAnswer) : Bool :=
  match answer with
  | some a => !(a.invalidates && a.day ≤ deadline)
  | none => true

/-- The stage reached when invalidating information is acted on (Art. 6(4)). -/
inductive Stage where
  | beforeListsClosed
  | beforeElection
  | afterElection
  deriving DecidableEq, Repr

/-- The steps Art. 6(4) requires. -/
inductive Step where
  | preventStanding
  | preventElection
  | preventMandate
  | nothing
  deriving DecidableEq, Repr

/-- Art. 6(4): prevent standing or, where not possible, prevent election or the exercise of the
    mandate, "irrespective of whether [the information arrives] within the time-limit or at a
    later stage". -/
def art6_4 (invalidates : Bool) (s : Stage) : Step :=
  if !invalidates then .nothing else
  match s with
  | .beforeListsClosed => .preventStanding
  | .beforeElection => .preventElection
  | .afterElection => .preventMandate

/-- Art. 6(3) second subparagraph: silence of the home State never blocks a candidacy. -/
theorem silence_admits (deadline : Nat) : admittedAtDeadline deadline none = true := rfl

/-- Late information does not block admission, but Art. 6(4) still acts on it at every stage. -/
theorem late_info (deadline : Nat) (a : HomeAnswer) (hl : deadline < a.day) (s : Stage)
    (hi : a.invalidates = true) :
    admittedAtDeadline deadline (some a) = true ∧ art6_4 a.invalidates s ≠ .nothing := by
  refine ⟨?_, ?_⟩
  · simp [admittedAtDeadline, hi]; omega
  · cases s <;> simp [art6_4, hi]

/-- Information that does not invalidate the declaration never leads to any step. -/
theorem no_step_without_invalidation (s : Stage) : art6_4 false s = .nothing := rfl

/-! ## Art. 8: the choice and compulsory voting -/

/-- Art. 8(1): a Union voter votes in the residence State only if he expressed the wish to;
    Art. 8(2): where voting is compulsory there, that wish makes him obliged to vote. -/
def obligedToVote (compulsoryInResidence expressedWish : Bool) : Bool :=
  compulsoryInResidence && expressedWish

/-- Compulsory voting never reaches a Union citizen who did not register. -/
theorem not_obliged_without_wish (c : Bool) : obligedToVote c false = false := by
  cases c <;> rfl

/-! ## Arts. 9 and 10: the formal declarations -/

/-- Elements of a formal declaration. -/
inductive Element where
  | name
  | nationality
  | birthDateAndPlace
  | lastHomeAddress
  | residenceAddress
  | lastHomeConstituency
  | voteHereOnly
  | notStandingElsewhere
  | notDeprivedVote
  | notDeprivedStand
  | idDocument
  | personalIdNumber
  | documentTypeAndSerial
  | declarationDate
  | contactDetails
  | residenceSince
  | nationalSince
  deriving DecidableEq, Repr

/-- Art. 9(2): mandatory elements of the voter's declaration. -/
def voterMandatory : Regime → List Element
  | .dir93_109 => [.nationality, .residenceAddress, .lastHomeConstituency, .voteHereOnly]
  | .dir2025_1788 => [.name, .nationality, .birthDateAndPlace, .residenceAddress,
      .lastHomeConstituency, .voteHereOnly]

/-- Art. 9(3): what the residence State may additionally require of voters. -/
def voterOptional : Regime → List Element
  | .dir93_109 => [.notDeprivedVote, .idDocument, .residenceSince]
  | .dir2025_1788 => [.idDocument, .notDeprivedVote, .personalIdNumber, .documentTypeAndSerial,
      .declarationDate, .contactDetails, .residenceSince]

/-- Art. 10(1): mandatory elements of the candidate's declaration (93/109 as amended by
    2013/1/EU). -/
def candidateMandatory : Regime → List Element
  | .dir93_109 => [.nationality, .birthDateAndPlace, .lastHomeAddress, .residenceAddress,
      .notStandingElsewhere, .lastHomeConstituency, .notDeprivedStand]
  | .dir2025_1788 => [.name, .nationality, .birthDateAndPlace, .lastHomeAddress,
      .residenceAddress, .notStandingElsewhere, .lastHomeConstituency, .notDeprivedStand]

/-- Art. 10(3) of 93/109, Art. 10(2) of the recast: optional elements for candidates. -/
def candidateOptional : Regime → List Element
  | .dir93_109 => [.idDocument, .nationalSince]
  | .dir2025_1788 => [.idDocument, .personalIdNumber, .documentTypeAndSerial, .declarationDate,
      .contactDetails, .nationalSince]

/-- A residence State's demands are lawful if every element demanded is listed (beyond the
    documents also required of nationals, which are not elements of the declaration). -/
def demandsLawful (mand opt : List Element) (demanded : List Element) : Bool :=
  demanded.all (fun e => mand.contains e || opt.contains e)

/-- A declaration is complete if it contains every mandatory element and every lawful demand. -/
def declarationComplete (mand : List Element) (demanded provided : List Element) : Bool :=
  (mand ++ demanded).all provided.contains

/-- Every element a residence State could demand of voters under 93/109 it may still demand under
    the recast. -/
theorem voter_demands_preserved (e : Element)
    (h : demandsLawful (voterMandatory .dir93_109) (voterOptional .dir93_109) [e] = true) :
    demandsLawful (voterMandatory .dir2025_1788) (voterOptional .dir2025_1788) [e] = true := by
  cases e <;> simp_all [demandsLawful, voterMandatory, voterOptional]

/-- The same for candidates. -/
theorem candidate_demands_preserved (e : Element)
    (h : demandsLawful (candidateMandatory .dir93_109) (candidateOptional .dir93_109) [e] = true) :
    demandsLawful (candidateMandatory .dir2025_1788) (candidateOptional .dir2025_1788) [e] =
      true := by
  cases e <;> simp_all [demandsLawful, candidateMandatory, candidateOptional]

/-- A voter declaration complete under the recast is complete under 93/109 (for the same
    demands). -/
theorem voter_complete_2025_to_1993 (demanded provided : List Element)
    (h : declarationComplete (voterMandatory .dir2025_1788) demanded provided = true) :
    declarationComplete (voterMandatory .dir93_109) demanded provided = true := by
  simp only [declarationComplete, List.all_append, Bool.and_eq_true, List.all_eq_true] at *
  refine ⟨?_, h.2⟩
  intro x hx
  apply h.1
  simp only [voterMandatory, List.mem_cons, List.mem_nil_iff, or_false] at hx ⊢
  rcases hx with h | h | h | h <;> simp [h]

/-- The converse fails: the recast's voter declaration also needs name, date and place of
    birth. -/
theorem voter_1993_not_enough :
    declarationComplete (voterMandatory .dir93_109) [] (voterMandatory .dir93_109) = true ∧
    declarationComplete (voterMandatory .dir2025_1788) [] (voterMandatory .dir93_109) = false := by
  decide

/-- Arts. 9(2) and (3): the lists are exhaustive for the declaration; a voter may not be asked
    since when he has been a national (that element is listed only for candidates). -/
theorem nationalSince_not_demandable_of_voters (r : Regime) :
    demandsLawful (voterMandatory r) (voterOptional r) [.nationalSince] = false := by
  cases r <;> decide

/-! ## Recast only: Art. 13(1) timing, Art. 14 means of voting, Arts. 16(3), 17, 18, 20(6) -/

/-- Art. 13(1) of the recast: information supply begins no later than six weeks before the first
    day of the electoral period. -/
def exchangeStartDeadline (p : ElectoralPeriod) : Nat := p.start.toDays - 42

def exchangeTimely (p : ElectoralPeriod) (firstSupply : Date) : Bool :=
  firstSupply.toDays ≤ exchangeStartDeadline p

/-- Six weeks before a Thursday is a Thursday. -/
theorem exchangeStartDeadline_thursday (p : ElectoralPeriod) (h : p.valid = true)
    (hs : 42 ≤ p.start.toDays) : weekdayOfDays (exchangeStartDeadline p) = .thursday := by
  simp only [ElectoralPeriod.valid, beq_iff_eq, Date.weekday] at h
  have h3 := weekdayOfDays_thursday h
  have : (exchangeStartDeadline p) % 7 = 3 := by unfold exchangeStartDeadline; omega
  unfold weekdayOfDays
  rw [this]
  rfl

/-- Specific means of voting. -/
inductive Means where
  | advance
  | postal
  | electronic
  deriving DecidableEq, Repr

/-- Art. 14 of the recast: every means available to nationals is available to Union voters. -/
def means_compliant (forNationals forUnionVoters : List Means) : Bool :=
  forNationals.all forUnionVoters.contains

/-- Art. 16(3) of the recast (Art. 14(3) of 93/109): the Commission's derogation report is due
    18 months before each election. -/
def derogationReportTimely (report : Date) (p : ElectoralPeriod) : Bool :=
  (report.addMonths 18).toDays ≤ p.start.toDays

/-- Art. 17(1): the Member State report, within six months after each election (Regulation
    1182/71 from the last day of the electoral period). -/
def memberStateReportDeadline (hol : List Date) (p : ElectoralPeriod) : Nat :=
  periodEnd hol p.endDay (.months 6)

/-- Art. 17(2): the Commission report, within one year after each election. -/
def commissionReportDeadline (hol : List Date) (p : ElectoralPeriod) : Nat :=
  periodEnd hol p.endDay (.years 1)

/-- Art. 18: the evaluation, within two years after the 2034 elections. -/
def evaluationDeadline (hol : List Date) (p2034 : ElectoralPeriod) : Nat :=
  periodEnd hol p2034.endDay (.years 2)

/-- Adding more months never gives an earlier date. -/
theorem addMonths_toDays_mono {d : Date} (hd : d.Valid) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).toDays ≤ (d.addMonths b).toDays := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
    ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
  have h2 : min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1)) ≤ 31 :=
    Nat.le_trans (Nat.min_le_right _ _) h1
  rcases Nat.eq_or_lt_of_le h with rfl | hlt
  · exact Nat.le_refl _
  simp only [Date.addMonths, Date.key]
  omega

/-- The Member State report is never due after the Commission's. -/
theorem msReport_before_commission (hol : List Date) (p : ElectoralPeriod)
    (hv : p.endDay.Valid) :
    memberStateReportDeadline hol p ≤ commissionReportDeadline hol p := by
  unfold memberStateReportDeadline commissionReportDeadline periodEnd
  simp only [Period.twoDaysOrMore, Period.lastDay]
  simp only [show (1 ≥ 1) = True from by simp, decide_true, ite_true]
  have h : (p.endDay.addMonths 6).toDays ≤ (p.endDay.addMonths (12 * 1)).toDays :=
    addMonths_toDays_mono hv (by decide)
  exact Nat.max_le.mpr ⟨Nat.le_trans (nextWorkingDay_mono hol h) (Nat.le_max_left _ _),
    Nat.le_max_right _ _⟩

/-- Art. 20(6): a delegated act enters into force if the Council does not object within two
    months of notification, extended by two months at the Council's initiative. -/
def objectionPeriodEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  periodEnd hol notified (.months (if extended then 4 else 2))

/-! ### Art. 18 of 31993L0109: entry into force -/

/-- Art. 18 of 31993L0109: publication in the Official Journal on 30 December 1993. -/
def art18Publication : EuLaw.Time.Date := ⟨1993, 12, 30⟩

/-- Art. 18 of 31993L0109: entry into force on the day of its publication, that is 30 December 1993. -/
def art18EntryIntoForce : EuLaw.Time.Date := ⟨1993, 12, 30⟩

/-- Art. 19 of 31993L0109: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art19Addressees : List String := ["Member States"]

end EuLaw.Citizenship.EPElections

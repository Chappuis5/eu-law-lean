import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Transport.RegistrationDocuments

/-!
# Directive (EU) 2015/413: cross-border exchange of information on road-safety-related traffic offences

Source: Directive (EU) 2015/413 of the European Parliament and of the Council of 11 March 2015,
OJ L 68, 13.3.2015, p. 9, ELI <http://data.europa.eu/eli/dir/2015/413/oj>, CELEX 32015L0413.
Directive (EU) 2024/3237 replaced its title, which now reads "facilitating cross-border exchange
of information and mutual assistance on road-safety-related traffic offences".

Version used: the consolidated text 02015L0413-20250119, retrieved from CELLAR, which includes
Directive (EU) 2024/3237 of 19 December 2024 (OJ L, 2024/3237, 30.12.2024). CELLAR records no
other amending act and no corrigendum: no amending act of 2025 is recorded, so the "2025
amendment" is Directive 2024/3237, which entered into force on 19 January 2025. The OJ text of
Directive 2024/3237 was read on CELLAR for its final provisions: Art. 1(19) deletes Annex II
(the template of the information letter); Art. 2(1) sets transposition by 20 July 2027; Art. 3:
entry into force on the twentieth day following publication. The original OJ text of
Directive 2015/413 was also read on CELLAR, for the 2015 list of offences (Art. 2), the
information letter (Art. 5), the recitals and Art. 12.

## Checked figures and rules

* Art. 1: cross-border offences only (vehicle registered in a Member State other than the
  Member State of the offence).
* Art. 2(1): eighteen offences, points (a) to (r); the 2015 text listed the first eight, (a) to
  (h). Second subparagraph: vehicle-access offences (point (p)) are excluded where the
  restriction data were not made accessible via the national access point under Delegated
  Regulation 2022/670, or where the rule concerns charges to be paid before entering.
  Art. 3(q): failure to pay parking fees is not dangerous parking.
* Art. 3a(1): national contact points for four tasks (VRD exchange, identification, service,
  enforcement).
* Art. 4(1): the Member State of registration grants the national contact points of the Member
  State of the offence automated search access to vehicle data and to holders' (and, where
  available, owners' and end users') data. Art. 4(2): full registration number; name of the
  authority, username and case number in each outgoing request. Art. 4(3): technical data
  (Annex, Section 2, Parts I and II) first; personal data (Part I and Parts III to VI) once the
  offence is established. Art. 4(5): six specific messages, (a) to (f).
* Art. 4a(2): Parts V and VI retained for at least 12 months after a change of holder, owner or
  end user.
* Annex, Section 1: offence codes 1, 3, 4, 2, 10, 11, 5, 12 for points (a) to (h); 14 to 20 for
  (i) to (o); 33, 34, 35 for (p), (q), (r). Section 2, Part I: codes A, E, D.1, D.3, J, B, I of
  Directive 1999/37 are mandatory, with the Member State of registration and the language of the
  registration document.
* Art. 5(1) and (2): the traffic offence notice (which replaces the 2015 information letter)
  and its contents, points (a) to (k). Art. 5(3) and (4): roadside checks.
* Art. 5a(2): notice issued no later than 11 months after the offence where the automated search
  succeeded and the holder, owner or end user was identified; otherwise no later than 5 months
  after the identity and address are established. The 2015 text set no time limit.
* Art. 5b(1): notice and essential follow-up documents in the language of the registration
  document; Art. 5b(4): follow-up documents, on request, in one additional official language of
  the Union institutions. The 2015 text (Art. 5(3)) allowed, failing the language of the
  registration document, one of the official languages of the Member State of registration.
  Art. 5(4), second subparagraph: on-the-spot documents in an official language of the Member
  State of the offence or another official language of the Union deemed appropriate.
* Art. 5c: mutual assistance in identification only after exhausting other means; response no
  later than 2 months after gathering (Art. 5c(7)); refusal grounds (a) to (f), notified within
  2 months; the ground may be left unspecified for (c), (d) and (f) (Art. 5c(8)).
* Art. 5e(1): service via the Member State of registration or residence on four grounds.
* Art. 5f(3): enforcement assistance only for final, enforceable administrative decisions, with
  proof of service and remedies, and a fine higher than EUR 70. Art. 5f(8): seven grounds of
  non-recognition, (a) to (g).
* Art. 5g(3): implementing acts by 20 January 2026. Art. 5g(4)(d): one month for the Member
  State of the offence to reply before the registration data may be refused.
* Art. 5h: no empowerment of private entities from 20 July 2029; in the transitional period only
  competent authorities initiate and conduct procedures.
* Art. 6(1): reports by 20 January 2029 and every four years. Art. 10b and Art. 11: Commission
  reports by 20 July 2030. Art. 10c: comprehensive report by 6 May 2026.
* Art. 12(1): transposition by 6 May 2015; Denmark, Ireland and the United Kingdom may postpone
  until 6 May 2017. Art. 13: entry into force on the fourth day following publication.

## The United Kingdom, Ireland and Denmark

The 2015 recitals (read in the OJ text) state that Denmark, Ireland and the United Kingdom were
not subject to Directive 2011/82/EU and had not transposed it, hence the additional time of
Art. 12(1), third subparagraph; another recital asks those three Member States, without
prejudice to their duty to transpose, to cooperate with the Commission on the evaluation. The
Directive is based on Art. 91(1)(c) TFEU and binds all Member States. The recitals of
Directive 2024/3237 do not mention Denmark, Ireland or the United Kingdom.

## Case law (operative part read on CELLAR in this run)

* C-43/12 Commission v Parliament and Council (judgment of 6 May 2014): point 1 annuls
  Directive 2011/82/EU; point 2 maintains its effects until the entry into force, within at
  most twelve months of the judgment, of a new directive based on Art. 91(1)(c) TFEU.
  `c43_12_window` checks that this Directive entered into force within that period.

Pending proposals were not checked against their text; none is modelled.

## Not modelled

Art. 2(2) (other Union acts), the definitions of Art. 3 beyond the offences, Art. 3a(2), Art. 4a(1),
Art. 5(5) and (6), Art. 5a(1) and (3), Art. 5b(2), (3), (5) and (6), Art. 5c(2) to (6), Art. 5d,
Art. 5e(2) and (3), Art. 5f(5), (7), (9) and (10), Art. 5g(1), (2), (5) and (6), Art. 6(2) to (4),
Arts. 7, 7a, 8, 8a, 9, 10(1), (3) to (5), 10a, 14, and the Annex beyond the codes listed above.

## Units

Amounts in euro cents.

## Assumptions

1. Versions: national rules transposing the 2015 text apply until the transposition deadline of
   Directive 2024/3237 (20 July 2027 excluded); the amended text applies from that date
   (`versionFor`). The earlier dates written into the amended text (Arts. 5g(3), 10c) are
   modelled as stated.
2. Art. 5a(2): "no later than 11 months after" and "5 months after" are computed with
   `Date.addMonths` (same day of the month, or the last day of a shorter month). The extension
   to the next working day of Reg. 1182/71 is not applied: the time limit is set for national
   authorities and the text does not refer to it.
3. Art. 5a(2): the first subparagraph applies only where the automated search succeeded and the
   identity and address were established; every other case falls under the second
   subparagraph, with the date on which the information was established as input.
4. Art. 4(3): once the offence is established, the authority may request both technical and
   personal data; the technical first step is optional ("may first").
5. Art. 5h: before 20 July 2029, private entities may be empowered for activities other than
   initiating and conducting procedures; from that date they may not be empowered at all.
6. Art. 5f(3)(d): "higher than EUR 70" is strict: a fine of exactly EUR 70 does not qualify.
7. Art. 5f(6) and (8): refusal is optional; the decision is recognised unless the authority has
   established a ground and decides to invoke it.
8. Languages are the 24 official languages of `OfficialJournal.Language`; the registration
   document is assumed to be in one of them.
-/

namespace EuLaw.Transport.CrossBorderTrafficOffences

open EuLaw.Time
open EuLaw.Institutions (MemberState)
open EuLaw.Institutions.OfficialJournal (Language entryIntoForce EntryIntoForceRule)
open EuLaw.Transport.RegistrationDocuments (Code)

/-! ## Dates (Arts. 5g, 5h, 6, 10b, 10c, 11, 12, 13; Directive 2024/3237) -/

/-- Art. 13: publication in OJ L 68 of 13 March 2015. -/
def publication : Date := ⟨2015, 3, 13⟩

/-- Art. 13: entry into force on the fourth day following publication. -/
def entryIntoForce2015 : Date := ⟨2015, 3, 17⟩

/-- Art. 13: the fourth day following 13 March 2015 is 17 March 2015. -/
theorem art13_entryIntoForce :
    entryIntoForce publication (some (.nthDayFollowing 4)) = entryIntoForce2015 := by decide

/-- Art. 12(1), first subparagraph: transposition by 6 May 2015. -/
def transposition2015 : Date := ⟨2015, 5, 6⟩

/-- Art. 12(1), third subparagraph: postponed deadline for Denmark, Ireland and the United
    Kingdom. -/
def postponedTransposition : Date := ⟨2017, 5, 6⟩

/-- Directive 2024/3237, Art. 3: the publication from which its entry into force runs, OJ L
    series of 30 December 2024. -/
def amendPublication : Date := ⟨2024, 12, 30⟩

/-- Directive 2024/3237, Art. 3: entry into force on 19 January 2025. -/
def amendEntryIntoForce : Date := ⟨2025, 1, 19⟩

/-- Directive 2024/3237, Art. 3: the twentieth day following 30 December 2024. -/
theorem amend_entryIntoForce :
    entryIntoForce amendPublication none = amendEntryIntoForce := by decide

/-- Directive 2024/3237, Art. 2(1): transposition by 20 July 2027. -/
def amendTransposition : Date := ⟨2027, 7, 20⟩

/-- Art. 5g(3): implementing acts by 20 January 2026. -/
def implementingActsDue : Date := ⟨2026, 1, 20⟩

/-- Art. 10c: comprehensive transitional report by 6 May 2026. -/
def transitionalReportDue : Date := ⟨2026, 5, 6⟩

/-- Art. 5h(1): end of the transitional period, 20 July 2029. -/
def transitionalPeriodEnd : Date := ⟨2029, 7, 20⟩

/-- Art. 6(1): the `k`th Member State report (k = 0 for the first), due 20 January 2029 and
    every four years thereafter. -/
def memberStateReportDue (k : Nat) : Date := ⟨2029 + 4 * k, 1, 20⟩

/-- Art. 10b and Art. 11: first Commission report by 20 July 2030. -/
def commissionReportDue : Date := ⟨2030, 7, 20⟩

/-- Art. 6(1): Member State reports are four years apart. -/
theorem memberStateReportDue_succ (k : Nat) :
    (memberStateReportDue (k + 1)).year = (memberStateReportDue k).year + 4 := by
  simp only [memberStateReportDue]; omega

/-- Helper for the final provisions: the dated duties of the amended text fall in the order
    transposition (Directive 2024/3237), end of the transitional period (Art. 5h), first Commission
    report (Arts. 10b and 11). -/
theorem amended_dates_ordered :
    amendEntryIntoForce < implementingActsDue ∧ implementingActsDue < transitionalReportDue ∧
    transitionalReportDue < amendTransposition ∧ amendTransposition < memberStateReportDue 0 ∧
    memberStateReportDue 0 < transitionalPeriodEnd ∧
    transitionalPeriodEnd < commissionReportDue := by decide

/-- C-43/12, operative part, point 2: the date of the judgment, 6 May 2014. -/
def c43_12_judgment : Date := ⟨2014, 5, 6⟩

/-- C-43/12, operative part, point 2: the effects of Directive 2011/82 were maintained until a
    new directive based on Art. 91(1)(c) TFEU entered into force within twelve months of the
    judgment; this Directive (Art. 13) entered into force within that period. -/
theorem c43_12_window : entryIntoForce2015 ≤ c43_12_judgment.addMonths 12 := by decide

/-- Art. 12(1): the States to which the 2015 Directive was addressed (the United Kingdom was then
    a Member State). -/
inductive Art12State where
  /-- A current Member State. -/
  | memberState (m : MemberState)
  /-- The United Kingdom of Great Britain and Northern Ireland. -/
  | unitedKingdom
  deriving DecidableEq, Repr

/-- Art. 12(1), third subparagraph: Denmark, Ireland and the United Kingdom may postpone. -/
def Art12State.mayPostpone : Art12State → Bool
  | .memberState m => decide (m = .denmark) || decide (m = .ireland)
  | .unitedKingdom => true

/-- Art. 12(1): the transposition deadline, `postponed` recording use of the derogation. -/
def originalTranspositionDeadline (s : Art12State) (postponed : Bool) : Date :=
  if postponed && s.mayPostpone then postponedTransposition else transposition2015

/-- Art. 12(1): the derogation cannot shorten the deadline. -/
theorem originalTranspositionDeadline_ge (s : Art12State) (p : Bool) :
    transposition2015 ≤ originalTranspositionDeadline s p := by
  unfold originalTranspositionDeadline
  split
  · decide
  · decide

/-- Art. 12(1): a Member State other than Denmark and Ireland cannot postpone. -/
theorem germany_cannot_postpone :
    originalTranspositionDeadline (.memberState .germany) true = transposition2015 := rfl

/-! ## Versions -/

/-- Arts. 2 and 5: the text applicable, the 2015 text or the text as amended by
    Directive 2024/3237. -/
inductive Version where
  /-- Directive 2015/413 as published in 2015. -/
  | original
  /-- Directive 2015/413 as amended by Directive 2024/3237. -/
  | amended2024
  deriving DecidableEq, Repr

/-- Directive 2024/3237, Art. 2(1): the amended rules apply from the transposition deadline
    (Assumption 1). -/
def versionFor (d : Date) : Version :=
  if d < amendTransposition then .original else .amended2024

/-! ## Art. 2(1): offences -/

/-- Art. 2(1): the road-safety-related traffic offences, points (a) to (r). -/
inductive Offence where
  /-- Art. 2(1)(a), Art. 3(d): speeding. -/
  | speeding
  /-- Art. 2(1)(b), Art. 3(e): failing to use a seat-belt. -/
  | seatBelt
  /-- Art. 2(1)(c), Art. 3(f): failing to stop at a red traffic light. -/
  | redLight
  /-- Art. 2(1)(d), Art. 3(g): drink-driving. -/
  | drinkDriving
  /-- Art. 2(1)(e), Art. 3(h): driving under the influence of drugs. -/
  | drugs
  /-- Art. 2(1)(f), Art. 3(i): failing to wear a safety helmet. -/
  | helmet
  /-- Art. 2(1)(g), Art. 3(j): use of a forbidden lane. -/
  | forbiddenLane
  /-- Art. 2(1)(h), Art. 3(k): illegally using a mobile telephone or other communication device
      while driving. -/
  | mobilePhone
  /-- Art. 2(1)(i), Art. 3(o): failing to keep a safe distance. -/
  | safeDistance
  /-- Art. 2(1)(j), Art. 3(p): dangerous overtaking. -/
  | dangerousOvertaking
  /-- Art. 2(1)(k), Art. 3(q): dangerous parking or stopping. -/
  | dangerousParking
  /-- Art. 2(1)(l), Art. 3(r): crossing one or more solid lines. -/
  | solidLine
  /-- Art. 2(1)(m), Art. 3(s): wrong-way driving. -/
  | wrongWay
  /-- Art. 2(1)(n), Art. 3(t): emergency corridors and giving way to emergency vehicles. -/
  | emergencyCorridor
  /-- Art. 2(1)(o), Art. 3(u): using an overloaded vehicle. -/
  | overloaded
  /-- Art. 2(1)(p), Art. 3(aa): vehicle-access restrictions. -/
  | vehicleAccess
  /-- Art. 2(1)(q), Art. 3(ab): hit-and-run. -/
  | hitAndRun
  /-- Art. 2(1)(r), Art. 3(ac): railway level-crossings. -/
  | levelCrossing
  deriving DecidableEq, Repr

/-- Art. 2 of the 2015 text: the eight original offences, (a) to (h). -/
def originalOffences : List Offence :=
  [.speeding, .seatBelt, .redLight, .drinkDriving, .drugs, .helmet, .forbiddenLane, .mobilePhone]

/-- Art. 2(1) as amended by Directive 2024/3237: points (i) to (r), added in 2024. -/
def addedOffences : List Offence :=
  [.safeDistance, .dangerousOvertaking, .dangerousParking, .solidLine, .wrongWay,
   .emergencyCorridor, .overloaded, .vehicleAccess, .hitAndRun, .levelCrossing]

/-- Art. 2(1): the offences listed in each version. -/
def offences : Version → List Offence
  | .original => originalOffences
  | .amended2024 => originalOffences ++ addedOffences

/-- Art. 2(1): eight offences in 2015, eighteen after Directive 2024/3237. -/
theorem offences_length :
    (offences .original).length = 8 ∧ (offences .amended2024).length = 18 := by decide

/-- Art. 2(1): the amended list covers every offence, and keeps the eight of 2015. -/
theorem offences_amended_complete (o : Offence) : o ∈ offences .amended2024 := by
  cases o <;> decide

/-- Art. 2(1): the 2015 offences remain listed after the amendment. -/
theorem original_sub_amended (o : Offence) (_h : o ∈ offences .original) :
    o ∈ offences .amended2024 := offences_amended_complete o

/-- Art. 2(1): hit-and-run was not in the 2015 list. -/
theorem hitAndRun_new : Offence.hitAndRun ∉ offences .original := by decide

/-- Annex, Section 1: the code indicating the type of offence ("purpose of the search"). -/
def Offence.annexCode : Offence → Nat
  | .speeding => 1 | .drinkDriving => 2 | .seatBelt => 3 | .redLight => 4
  | .forbiddenLane => 5 | .drugs => 10 | .helmet => 11 | .mobilePhone => 12
  | .safeDistance => 14 | .dangerousOvertaking => 15 | .dangerousParking => 16
  | .solidLine => 17 | .wrongWay => 18 | .emergencyCorridor => 19 | .overloaded => 20
  | .vehicleAccess => 33 | .hitAndRun => 34 | .levelCrossing => 35

/-- Annex, Section 1: the eighteen codes are pairwise distinct. -/
theorem annexCode_nodup : ((offences .amended2024).map Offence.annexCode).Nodup := by decide

/-- Annex, Section 1: distinct offences have distinct codes. -/
theorem annexCode_injective (a b : Offence) (h : a.annexCode = b.annexCode) : a = b := by
  cases a <;> cases b <;> simp_all [Offence.annexCode]

/-- Art. 1 and Art. 3(c): where the vehicle is registered. -/
inductive Registration where
  /-- A Member State of registration. -/
  | memberState (m : MemberState)
  /-- A third country (relevant only for the statistics of Art. 6(3)). -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 2(1) and Art. 3: a conduct detected in the Member State of the offence. -/
structure Conduct where
  /-- Art. 2(1): the offence. -/
  offence : Offence
  /-- Art. 3(b): the Member State of the offence. -/
  offenceState : MemberState
  /-- Art. 3(c): where the vehicle is registered. -/
  registration : Registration
  /-- Art. 2(1), second subparagraph, point (a): restriction data made accessible via the
      national access point under Delegated Regulation 2022/670. -/
  accessDataPublished : Bool := true
  /-- Art. 2(1), second subparagraph, point (b): the rule concerns charges or fees to be paid
      before entering. -/
  chargeRule : Bool := false
  /-- Art. 3(q): the conduct is only failure to pay parking fees or a similar offence. -/
  parkingFeeOnly : Bool := false
  deriving Repr

/-- Art. 1: the vehicle is registered in a Member State other than the Member State of the
    offence. -/
def Conduct.crossBorder (c : Conduct) : Bool :=
  match c.registration with
  | .memberState m => decide (m ≠ c.offenceState)
  | .thirdCountry => false

/-- Art. 2(1), second subparagraph, and Art. 3(q): exclusions specific to points (p) and (k). -/
def Conduct.notExcluded (c : Conduct) : Bool :=
  match c.offence with
  | .vehicleAccess => c.accessDataPublished && !c.chargeRule
  | .dangerousParking => !c.parkingFeeOnly
  | _ => true

/-- Arts. 1 and 2(1): the conduct falls within the Directive in the given version. -/
def Conduct.inScope (v : Version) (c : Conduct) : Bool :=
  c.crossBorder && decide (c.offence ∈ offences v) && c.notExcluded

/-- Art. 1: a domestic offence is never within the Directive. -/
theorem domestic_out (v : Version) (c : Conduct) (h : c.registration = .memberState c.offenceState) :
    c.inScope v = false := by
  simp [Conduct.inScope, Conduct.crossBorder, h]

/-- Art. 2(1), second subparagraph, point (b): charge-related access rules are excluded. -/
theorem vehicleAccess_charge_out (v : Version) (c : Conduct) (h1 : c.offence = .vehicleAccess)
    (h2 : c.chargeRule = true) : c.inScope v = false := by
  simp [Conduct.inScope, Conduct.notExcluded, h1, h2]

/-- Art. 2(1): scope grows with the amendment (monotonicity in the version). -/
theorem inScope_mono (c : Conduct) (h : c.inScope .original = true) :
    c.inScope .amended2024 = true := by
  simp only [Conduct.inScope, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨⟨h.1.1, offences_amended_complete _⟩, h.2⟩

/-! ## Art. 4 and the Annex: automated search of vehicle registration data -/

/-- Annex, Section 2: the parts of the data provided in response to a search. -/
inductive AnnexPart where
  /-- Part I: data relating to vehicles. -/
  | I
  /-- Part II: technical data relating to vehicles. -/
  | II
  /-- Part III: holders and owners. -/
  | III
  /-- Part IV: end users. -/
  | IV
  /-- Part V: previous holder and owner at the time of the offence. -/
  | V
  /-- Part VI: previous end user at the time of the offence. -/
  | VI
  deriving DecidableEq, Repr

/-- Art. 4(3), first subparagraph: the technical data (Parts I and II). -/
def technicalParts : List AnnexPart := [.I, .II]

/-- Art. 4(3), second subparagraph: the personal data (Part I and Parts III to VI). -/
def personalParts : List AnnexPart := [.I, .III, .IV, .V, .VI]

/-- Art. 4(3): the parts that may be requested, before and after the offence is established
    (Assumption 4). -/
def accessibleParts (offenceEstablished : Bool) : List AnnexPart :=
  if offenceEstablished then technicalParts ++ personalParts else technicalParts

/-- Art. 4(3): no personal data on holders, owners or end users before the offence is
    established. -/
theorem no_personal_before_established (p : AnnexPart) (hp : p ∈ [AnnexPart.III, .IV, .V, .VI]) :
    p ∉ accessibleParts false := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl <;> decide

/-- Art. 4(3): access only widens once the offence is established. -/
theorem accessibleParts_mono (p : AnnexPart) (h : p ∈ accessibleParts false) :
    p ∈ accessibleParts true := by
  simp only [accessibleParts] at h
  simp only [accessibleParts, ite_true, List.mem_append]
  exact Or.inl h

/-- Annex, Section 2, Part I: the mandatory items carrying a harmonised code of
    Directive 1999/37 (A, E, D.1, D.3, J, B, I); the Member State of registration and the
    language of the registration document are also mandatory. -/
def partICodes : List Code := [.A, .E, .D1, .D3, .J, .B, .I]

/-- Annex, Section 2, Part II: the mandatory items whose code is in the sample of
    `RegistrationDocuments.Code` (F.1, F.2, F.3, G, L); codes M, N and O are not in that
    sample. -/
def partIIMandatoryCodes : List Code := [.F1, .F2, .F3, .G, .L]

/-- Annex, Section 2, Part II: the optional items (P.3 fuel, V.9 EURO type). -/
def partIIOptionalCodes : List Code := [.P3, .V9]

/-- Art. 4(2) and Annex, Section 1: an outgoing request for VRD. -/
structure OutgoingRequest where
  /-- Art. 4(2): made by a competent authority via the national contact point. -/
  byCompetentAuthority : Bool
  /-- Art. 4(2): full registration number used. -/
  fullRegistrationNumber : Bool
  /-- Art. 4(2), second subparagraph: name of the competent authority. -/
  authorityName : Bool
  /-- Art. 4(2), second subparagraph: username of the person handling the request. -/
  username : Bool
  /-- Art. 4(2), second subparagraph: case number. -/
  caseNumber : Bool
  /-- Annex, Section 1: the purpose of the search (offence code). -/
  purpose : Offence
  deriving Repr

/-- Art. 4(2): the request meets the formal requirements. -/
def OutgoingRequest.valid (r : OutgoingRequest) : Bool :=
  r.byCompetentAuthority && r.fullRegistrationNumber && r.authorityName && r.username &&
    r.caseNumber

/-- Art. 4(5): the specific messages the Member State of registration must send. -/
inductive Message where
  /-- Art. 4(5)(a): vehicle recorded as destroyed. -/
  | destroyed
  /-- Art. 4(5)(b): vehicle recorded as stolen. -/
  | vehicleStolen
  /-- Art. 4(5)(c): registration plate recorded as stolen. -/
  | plateStolen
  /-- Art. 4(5)(d): no information in any national register. -/
  | notFound
  /-- Art. 4(5)(e): search input not correct under national syntax requirements. -/
  | syntaxError
  /-- Art. 4(5)(f): disclosure would reveal a protected person. -/
  | protectedPerson
  deriving DecidableEq, Repr

/-- Art. 4(5): the state of the national register at the time of the offence. -/
structure RegisterState where
  /-- Art. 4(5)(a). -/
  destroyed : Bool := false
  /-- Art. 4(5)(b). -/
  vehicleStolen : Bool := false
  /-- Art. 4(5)(c). -/
  plateStolen : Bool := false
  /-- Art. 4(5)(d). -/
  notFound : Bool := false
  /-- Art. 4(5)(e). -/
  syntaxError : Bool := false
  /-- Art. 4(5)(f). -/
  protectedPerson : Bool := false
  deriving Repr

/-- Art. 4(5): the messages owed ("in at least the following cases"). -/
def messages (s : RegisterState) : List Message :=
  (if s.destroyed then [.destroyed] else []) ++
  (if s.vehicleStolen then [.vehicleStolen] else []) ++
  (if s.plateStolen then [.plateStolen] else []) ++
  (if s.notFound then [.notFound] else []) ++
  (if s.syntaxError then [.syntaxError] else []) ++
  (if s.protectedPerson then [.protectedPerson] else [])

/-- Art. 4(5)(f): a protected person always triggers the specific message. -/
theorem protected_message (s : RegisterState) (h : s.protectedPerson = true) :
    Message.protectedPerson ∈ messages s := by
  simp [messages, h]

/-- Art. 4a(2): earliest end of the retention of Parts V and VI after a change of holder, owner
    or end user (at least 12 months). -/
def retentionMinimumEnd (change : Date) : Date := change.addMonths 12

/-- Art. 4a(2): retention never ends before the change. -/
theorem change_le_retention {d : Date} (hd : d.Valid) : d ≤ retentionMinimumEnd d :=
  Date.toDays_le_addMonths hd 12

/-! ## Art. 5: the traffic offence notice -/

/-- Art. 5(2): the items of the traffic offence notice, points (a) to (k). -/
inductive NoticeItem where
  /-- Art. 5(2)(a): issued for the purposes of this Directive. -/
  | purpose
  /-- Art. 5(2)(b): name, postal address, telephone and email of the competent authority. -/
  | authorityContact
  /-- Art. 5(2)(c): vehicle, registration number, place, date, time, nature, legal provisions,
      detection device. -/
  | offenceDetails
  /-- Art. 5(2)(d): legal classification, sanctions and driving disqualifications. -/
  | legalClassification
  /-- Art. 5(2)(e): rights of defence and appeal, admissibility, time limit, in absentia. -/
  | defenceRights
  /-- Art. 5(2)(f): identification measures under Art. 5d (where applicable). -/
  | identificationMeasures
  /-- Art. 5(2)(g): payment details, IBAN, deadline, alternative methods (where applicable). -/
  | payment
  /-- Art. 5(2)(h): data protection rules and rights. -/
  | dataProtection
  /-- Art. 5(2)(i): mitigation, including early payment (where applicable). -/
  | mitigation
  /-- Art. 5(2)(j): private entity empowered, during the transitional period (where
      applicable). -/
  | privateEntity
  /-- Art. 5(2)(k): link (and if possible QR code) to the CBE Portal. -/
  | portalLink
  deriving DecidableEq, Repr

/-- Art. 5(2): all items, in the order of the text. -/
def allNoticeItems : List NoticeItem :=
  [.purpose, .authorityContact, .offenceDetails, .legalClassification, .defenceRights,
   .identificationMeasures, .payment, .dataProtection, .mitigation, .privateEntity, .portalLink]

/-- Art. 5(2): the facts that make the conditional items applicable. -/
structure NoticeContext where
  /-- Art. 5(2)(f): Art. 5d measures taken. -/
  identificationMeasures : Bool := false
  /-- Art. 5(2)(g): a financial penalty imposed. -/
  financialPenalty : Bool := false
  /-- Art. 5(2)(i): sanctions can be mitigated. -/
  mitigationPossible : Bool := false
  /-- Art. 5(2)(j): a private entity sends the notice. -/
  sentByPrivateEntity : Bool := false
  /-- Art. 5(2)(j): date of issue (for the transitional period). -/
  issued : Date
  deriving Repr

/-- Art. 5(2): whether an item is required in the given context. -/
def NoticeItem.required (ctx : NoticeContext) : NoticeItem → Bool
  | .identificationMeasures => ctx.identificationMeasures
  | .payment => ctx.financialPenalty
  | .mitigation => ctx.mitigationPossible
  | .privateEntity => ctx.sentByPrivateEntity && decide (ctx.issued < transitionalPeriodEnd)
  | _ => true

/-- Art. 5(2): the notice contains every required item. -/
def noticeComplete (ctx : NoticeContext) (included : List NoticeItem) : Bool :=
  allNoticeItems.all fun i => !i.required ctx || decide (i ∈ included)

/-- Art. 5(2): the unconditional core, points (a) to (e), (h) and (k). -/
def coreNoticeItems : List NoticeItem :=
  [.purpose, .authorityContact, .offenceDetails, .legalClassification, .defenceRights,
   .dataProtection, .portalLink]

/-- Art. 5(2): the core items are always required. -/
theorem core_required (ctx : NoticeContext) (i : NoticeItem) (h : i ∈ coreNoticeItems) :
    i.required ctx = true := by
  simp only [coreNoticeItems, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

/-- Art. 5(2): adding items never makes a complete notice incomplete. -/
theorem noticeComplete_mono (ctx : NoticeContext) {l l' : List NoticeItem}
    (h : ∀ i, i ∈ l → i ∈ l') (hc : noticeComplete ctx l = true) :
    noticeComplete ctx l' = true := by
  unfold noticeComplete at *
  rw [List.all_eq_true] at hc ⊢
  intro i hi
  have h1 := hc i hi
  cases hr : i.required ctx
  · simp
  · simp only [hr, Bool.not_true, Bool.false_or, decide_eq_true_eq] at h1 ⊢
    exact h i h1

/-- Art. 5(3) and (4): what a non-resident driver checked at the roadside receives. -/
inductive RoadsideOutcome where
  /-- Art. 5(3): no on-the-spot enforcement: a traffic offence notice under Art. 5a. -/
  | trafficOffenceNotice
  /-- Art. 5(4): on-the-spot enforcement: receipt or penalty charge notice, contact details,
      information on the offence and, if possible, a link to the CBE Portal. -/
  | receiptAndInformation
  deriving DecidableEq, Repr

/-- Art. 5(3) and (4): the outcome of a roadside check of a non-resident driver. -/
def roadsideOutcome (enforcedOnTheSpot : Bool) : RoadsideOutcome :=
  if enforcedOnTheSpot then .receiptAndInformation else .trafficOffenceNotice

/-! ## Art. 5a(2): time limit for issuing the traffic offence notice -/

/-- Art. 5a(2): how the holder, owner or end user was identified (Assumption 3). -/
inductive Identification where
  /-- First subparagraph: automated search successful and identity and address established. -/
  | automatedSearch
  /-- Second subparagraph: otherwise, with the date on which the information was
      established. -/
  | otherwise (established : Date)
  deriving DecidableEq, Repr

/-- Art. 5a(2): the last day for issuing the notice: 11 months after the offence, or 5 months
    after the information was established (Assumption 2). -/
def noticeDeadline (offence : Date) : Identification → Date
  | .automatedSearch => offence.addMonths 11
  | .otherwise e => e.addMonths 5

/-- Art. 5a(2): the notice is issued in time. -/
def noticeInTime (offence issued : Date) (i : Identification) : Bool :=
  decide (issued ≤ noticeDeadline offence i)

/-- Art. 5a(2), first subparagraph: the deadline is not before the offence. -/
theorem offence_le_noticeDeadline {d : Date} (hd : d.Valid) :
    d ≤ noticeDeadline d .automatedSearch :=
  Date.toDays_le_addMonths hd 11

/-- Art. 5a(2), second subparagraph: the deadline is not before the identification. -/
theorem established_le_noticeDeadline (d : Date) {e : Date} (he : e.Valid) :
    e ≤ noticeDeadline d (.otherwise e) :=
  Date.toDays_le_addMonths he 5

/-- Art. 5a(2), first subparagraph: a later offence never has an earlier deadline. -/
theorem noticeDeadline_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    noticeDeadline a .automatedSearch ≤ noticeDeadline b .automatedSearch :=
  Date.addMonths_mono ha hb h 11

/-- Art. 5a(2): being in time is preserved by issuing earlier. -/
theorem noticeInTime_earlier (o : Date) (i : Identification) {s t : Date} (hst : s ≤ t)
    (h : noticeInTime o t i = true) : noticeInTime o s i = true := by
  simp only [noticeInTime, decide_eq_true_eq] at h ⊢
  exact Nat.le_trans hst h

/-- Art. 5a(2), counterexample: the second subparagraph sets no absolute cap; where the
    identity is established late, the deadline falls more than 11 months after the offence. -/
theorem no_absolute_cap :
    noticeDeadline ⟨2028, 1, 10⟩ .automatedSearch <
      noticeDeadline ⟨2028, 1, 10⟩ (.otherwise ⟨2028, 11, 1⟩) := by decide

/-! ## Art. 5b and Art. 5(4): languages -/

/-- Art. 5b(1): the notice and essential follow-up documents are issued in the language of the
    registration document of the vehicle. -/
def noticeLanguage (registrationDocument : Language) : Language := registrationDocument

/-- Art. 5b(1) and (4): the languages of the follow-up documents, with the optional request for
    one additional official language. -/
def followUpLanguages (registrationDocument : Language) (requested : Option Language) :
    List Language :=
  match requested with
  | some l => if l = registrationDocument then [registrationDocument]
              else [registrationDocument, l]
  | none => [registrationDocument]

/-- Art. 5b(1) and (4): the language of the registration document is always used. -/
theorem regDoc_in_followUp (r : Language) (o : Option Language) :
    r ∈ followUpLanguages r o := by
  unfold followUpLanguages
  cases o with
  | none => simp
  | some l => by_cases h : l = r <;> simp [h]

/-- Art. 5b(4): at most one additional language. -/
theorem followUpLanguages_length (r : Language) (o : Option Language) :
    (followUpLanguages r o).length ≤ 2 := by
  unfold followUpLanguages
  cases o with
  | none => simp
  | some l => by_cases h : l = r <;> simp [h]

/-- Art. 5(3) of the 2015 text: the languages admissible for the information letter: that of
    the registration document if available, otherwise an official language of the Member State
    of registration. -/
def originalLetterLanguages (registrationDocument : Option Language)
    (registrationStateLanguages : List Language) : List Language :=
  match registrationDocument with
  | some l => [l]
  | none => registrationStateLanguages

/-- Art. 5(4), second subparagraph: the language of on-the-spot documents is admissible if it
    is an official language of the Member State of the offence or another official language of
    the Union deemed appropriate by the competent authority. -/
def onTheSpotLanguageOk (offenceStateLanguages : List Language) (l : Language)
    (deemedAppropriate : Bool) : Bool :=
  decide (l ∈ offenceStateLanguages) || deemedAppropriate

/-! ## Art. 5c: mutual assistance in identifying the person concerned -/

/-- Art. 5c(1): the means used before asking for assistance. -/
structure IdentificationEffort where
  /-- Art. 5c(1): automated search under Art. 4(1) conducted. -/
  automatedSearch : Bool
  /-- Art. 5c(1): other databases allowed by Union and national law consulted. -/
  otherDatabases : Bool
  /-- Art. 5c(1): the person concerned identified to the degree of certainty required. -/
  identified : Bool
  deriving Repr

/-- Art. 5c(1): mutual assistance is available only once other means are exhausted and the
    person is still not identified. -/
def IdentificationEffort.assistanceAvailable (e : IdentificationEffort) : Bool :=
  e.automatedSearch && e.otherDatabases && !e.identified

/-- Art. 5c(1): no assistance without a prior automated search. -/
theorem assistance_needs_search (e : IdentificationEffort) (h : e.automatedSearch = false) :
    e.assistanceAvailable = false := by
  simp [IdentificationEffort.assistanceAvailable, h]

/-- Art. 5c(8): the grounds for refusing identification assistance. -/
inductive IdentificationRefusal where
  /-- Art. 5c(8)(a): immunity or privilege. -/
  | immunity
  /-- Art. 5c(8)(b): ne bis in idem. -/
  | neBisInIdem
  /-- Art. 5c(8)(c): ongoing criminal investigation. -/
  | ongoingInvestigation
  /-- Art. 5c(8)(d): national security, sources, classified intelligence. -/
  | nationalSecurity
  /-- Art. 5c(8)(e): Art. 6 TEU and the Charter. -/
  | fundamentalRights
  /-- Art. 5c(8)(f): safety of an individual or a protected person. -/
  | personalSafety
  deriving DecidableEq, Repr

/-- Art. 5c(8), second subparagraph: the ground may be left unspecified for points (c), (d) and
    (f). -/
def IdentificationRefusal.mayLeaveUnspecified : IdentificationRefusal → Bool
  | .ongoingInvestigation | .nationalSecurity | .personalSafety => true
  | _ => false

/-- Art. 5c(7), second subparagraph: last day to respond, 2 months after gathering the
    information. -/
def identificationResponseDeadline (gathered : Date) : Date := gathered.addMonths 2

/-- Art. 5c(8), second subparagraph: last day to inform of a refusal or impossibility, 2 months
    after the decision. -/
def refusalNoticeDeadline (decided : Date) : Date := decided.addMonths 2

/-! ## Art. 5e: service via the Member State of registration or residence -/

/-- Art. 5e(1): the grounds for service via the competent authorities of the Member State of
    registration or residence. -/
inductive ServiceGround where
  /-- Art. 5e(1)(a): address unknown, incomplete or uncertain. -/
  | addressUncertain
  /-- Art. 5e(1)(b): national law requires another proof of service. -/
  | proofRequired
  /-- Art. 5e(1)(c): service by post or electronic means failed. -/
  | serviceFailed
  /-- Art. 5e(1)(d): justified reasons that postal service would be ineffective or
      inappropriate. -/
  | ineffective
  deriving DecidableEq, Repr

/-- Art. 5e(1): service via the other Member State is possible if at least one ground holds. -/
def serviceViaOtherState (grounds : List ServiceGround) : Bool := !grounds.isEmpty

/-! ## Art. 5f: mutual assistance in enforcement -/

/-- Art. 5f(3)(d): the threshold, EUR 70, in cents. -/
def enforcementThresholdCents : Nat := 7000

/-- Art. 5f(2) and (3): a request for enforcement assistance. -/
structure EnforcementRequest where
  /-- Art. 5f(2): after service of the traffic offence notice and non-payment. -/
  noticeServedAndUnpaid : Bool
  /-- Art. 5f(3)(a): administrative, final and enforceable. -/
  administrativeFinalEnforceable : Bool
  /-- Art. 5f(3)(b): proof of service of the payment request. -/
  proofOfService : Bool
  /-- Art. 5f(3)(c): informed of and able to exercise legal remedies. -/
  remediesAvailable : Bool
  /-- Art. 5f(3)(d): the fine, in cents. -/
  fineCents : Nat
  deriving Repr

/-- Art. 5f(2) and (3): all conditions met (Assumption 6). -/
def EnforcementRequest.allowed (r : EnforcementRequest) : Bool :=
  r.noticeServedAndUnpaid && r.administrativeFinalEnforceable && r.proofOfService &&
    r.remediesAvailable && decide (r.fineCents > enforcementThresholdCents)

/-- Art. 5f(3)(d): a fine of exactly EUR 70 does not qualify. -/
theorem seventy_not_enough (r : EnforcementRequest) (h : r.fineCents = 7000) :
    r.allowed = false := by
  simp [EnforcementRequest.allowed, h, enforcementThresholdCents]

/-- Art. 5f(3)(d): a higher fine keeps a request admissible. -/
theorem allowed_mono_fine (r : EnforcementRequest) (n : Nat) (hn : r.fineCents ≤ n)
    (h : r.allowed = true) : ({ r with fineCents := n } : EnforcementRequest).allowed = true := by
  simp only [EnforcementRequest.allowed, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.lt_of_lt_of_le h.2 hn⟩

/-- Art. 5f(8): the grounds for non-recognition or non-enforcement. -/
inductive NonRecognition where
  /-- Art. 5f(8)(a): ne bis in idem. -/
  | neBisInIdem
  /-- Art. 5f(8)(b): immunity. -/
  | immunity
  /-- Art. 5f(8)(c): time-barred in the executing Member State. -/
  | timeBarred
  /-- Art. 5f(8)(d): not final. -/
  | notFinal
  /-- Art. 5f(8)(e): not translated under Art. 5b. -/
  | notTranslated
  /-- Art. 5f(8)(f): incomplete request that cannot be completed. -/
  | incomplete
  /-- Art. 5f(8)(g): infringement of fundamental rights or principles of the Charter. -/
  | fundamentalRights
  deriving DecidableEq, Repr

/-- Art. 5f(6) and (8): the decision is recognised unless an established ground is invoked
    (Assumption 7). -/
def recognised (established : List NonRecognition) (invoke : Bool) : Bool :=
  !(invoke && !established.isEmpty)

/-- Art. 5f(6): without an established ground, the decision must be recognised. -/
theorem recognised_without_ground (invoke : Bool) : recognised [] invoke = true := by
  cases invoke <;> rfl

/-! ## Art. 5g(4)(d) and Art. 5h -/

/-- Art. 5g(4)(d): the Member State of registration may refuse the data if the Member State of
    the offence does not reply within one month to a request for details. -/
def detailsReplyDeadline (asked : Date) : Date := asked.addMonths 1

/-- Art. 5h: activities for which a private entity might be empowered. -/
inductive PrivateTask where
  /-- Art. 5h(2): initiating and conducting procedures (exchange, enforcement, assistance). -/
  | initiateOrConduct
  /-- Art. 5h(1): any other activity related to the application of the Directive. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5h: whether a private entity may be empowered on a date (Assumption 5). -/
def privateEmpowermentAllowed (d : Date) : PrivateTask → Bool
  | .initiateOrConduct => false
  | .other => decide (d < transitionalPeriodEnd)

/-- Art. 5h(1): from 20 July 2029, no empowerment at all. -/
theorem no_private_after (d : Date) (h : transitionalPeriodEnd ≤ d) (t : PrivateTask) :
    privateEmpowermentAllowed d t = false := by
  cases t with
  | initiateOrConduct => rfl
  | other =>
    simp only [privateEmpowermentAllowed, decide_eq_false_iff_not]
    exact Nat.not_lt.mpr h

/-- Art. 5h: non-vacuity: before 20 July 2029 a private entity may still send notices. -/
theorem private_other_2028 : privateEmpowermentAllowed ⟨2028, 1, 1⟩ .other = true := by decide

/-- Art. 14 of 32015L0413: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art14Addressees : List String := ["Member States"]

end EuLaw.Transport.CrossBorderTrafficOffences

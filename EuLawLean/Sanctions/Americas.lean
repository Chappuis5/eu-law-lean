import EuLawLean.Sanctions.AssetFreeze

/-!
# Restrictive measures in the Americas: Venezuela, Nicaragua, Haiti, Guatemala

Four Council regulations adopted under Art. 215 TFEU, each implementing a CFSP decision:

* Council Regulation (EU) 2017/2063 of 13 November 2017 concerning restrictive measures in view
  of the situation in Venezuela (OJ L 295, 14.11.2017, p. 21),
  ELI <http://data.europa.eu/eli/reg/2017/2063/oj>; CFSP basis Decision (CFSP) 2017/2074.
  Consolidated version used: 02017R2063-20251217 (after Council Implementing Regulation (EU)
  2025/2559 of 15 December 2025, M21, which updated entries 2, 11, 31 and 37 of Annex IV).
* Council Regulation (EU) 2019/1716 of 14 October 2019 concerning restrictive measures in view
  of the situation in Nicaragua (OJ L 262, 15.10.2019, p. 1),
  ELI <http://data.europa.eu/eli/reg/2019/1716/oj>; CFSP basis Decision (CFSP) 2019/1720.
  Consolidated version used: 02019R1716-20261013 (after Council Implementing Regulation (EU)
  2026/2271 of 9 October 2026, M11, which updated the statement of reasons of entry A.4).
* Council Regulation (EU) 2022/2309 of 25 November 2022 concerning restrictive measures in view
  of the situation in Haiti (OJ L 307, 28.11.2022, p. 1),
  ELI <http://data.europa.eu/eli/reg/2022/2309/oj>; CFSP basis Decision (CFSP) 2022/2319.
  Consolidated version used: 02022R2309-20251215 (after Council Implementing Regulation (EU)
  2025/2567 of 15 December 2025, M13, which added three persons and one entity to Annex Ia).
  Council Regulation (EU) 2025/608 (M9) aligned the regime with UNSCR 2752 (2024): new
  criterion "illicit exploitation of natural resources" and definitions of brokering and
  financing.
* Council Regulation (EU) 2024/287 of 12 January 2024 concerning restrictive measures in view
  of the situation in Guatemala (OJ L, 2024/287, 15.1.2024),
  ELI <http://data.europa.eu/eli/reg/2024/287/oj>; CFSP basis Decision (CFSP) 2024/254.
  Consolidated version used: 02024R0287-20260113 (after Council Implementing Regulation (EU)
  2026/87 of 9 January 2026, M4, which updated five entries).

All four texts were retrieved from CELLAR on 11 December 2026. No amending act later than these
consolidations was found (CELLAR "amends" relations on the four regulations and their
decisions).

## Duration (CFSP decisions; the regulations have no end date of their own)

* Venezuela: Decision 2017/2074 Art. 13, as amended by Decision (CFSP) 2025/2586 of
  15 December 2025: applies until 10 January 2027.
* Nicaragua: Decision 2019/1720 Art. 9, as amended by Decision (CFSP) 2026/2272 of
  9 October 2026: applies until 15 October 2027.
* Haiti: Decision 2022/2319 Art. 8(2), as amended by Decision (CFSP) 2026/1438 of 10 July 2026:
  the autonomous measures (Annex Ia) apply until 29 July 2027. The UN measures (Annex I) follow
  the Security Council (Art. 8(1) of the Decision, Art. 16(1) and (3) of the Regulation); the
  Council renewed the UN regime on 14 October 2026 (press reports; not modelled).
* Guatemala: Decision 2024/254 Art. 9, as amended by Decision (CFSP) 2026/88 of 9 January 2026:
  applies until 13 January 2027.

## Lists on the consolidation dates (names not modelled)

Venezuela Annex IV: 69 entries (numbered 1 to 70, entry 3 deleted by Implementing Regulation
2023/2500); Annex V (associated persons, Art. 8(4)): empty. Nicaragua Annex I: 21 natural persons
and 3 entities. Haiti Annex I (UN): 9 persons and 2 entities; Annex Ia (Council): 9 natural
persons and 1 entity. Guatemala Annex I: 8 natural persons and 1 entity.

## Articles modelled

* Sectoral measures: Venezuela Arts. 2 to 7 (military services, internal repression equipment
  of Annex I, surveillance equipment of Annex II, monitoring services), Haiti Art. 2 (arms
  embargo with the derogations of Art. 2(3) to (5)). Nicaragua and Guatemala have none.
* Asset freeze: Venezuela Art. 8, Nicaragua Art. 2, Haiti Art. 3, Guatemala Art. 2, with
  ownership and control computed by `EuLaw.Sanctions.Ownership.frozen`.
* Listing criteria: Venezuela Art. 8(3), (4); Nicaragua Art. 2(3); Haiti Arts. 4 and 4a;
  Guatemala Art. 2(3).
* Derogations and exemptions: Venezuela Arts. 9, 9a, 10, 11; Nicaragua Arts. 3 to 7; Haiti
  Arts. 5 to 9; Guatemala Arts. 3 to 7; the time limits for informing the other Member States
  and the Commission.
* Reporting by listed persons: Haiti Art. 11(2) to (3), Guatemala Art. 9(2) to (3).
* Information duties (Venezuela Art. 12, Nicaragua Art. 8, Haiti Art. 10, Guatemala Art. 8),
  circumvention, liability, no-claims clause, review, duration and territorial scope.

## Reuse

From `EuLaw.Sanctions.Reg269` (Regulation 269/2014, whose wording these regimes share):
`Decision` and `decisionQualifies` (prior judicial and arbitral decisions), `deemedGranted`
(5-working-day silence rule of the humanitarian derogation), `Participation` and `circumvents`,
`liableForFreezing` and `liableForAction`, `Connection` and `applies` (scope), `Listing`.

## Assumptions

* Ownership and control: unlike Regulation 269/2014 since Regulation 2025/2037, none of these
  regulations defines owning or controlling. The Council's Best Practices for the effective
  implementation of restrictive measures (50 % test, control indicators) are applied, as the
  Commission does across regimes; hence `Ownership.frozen` is reused.
* "Knowingly and intentionally" (circumvention) includes accepting the possibility of the
  effect: C-72/11 Afrasiabi (EU:C:2011:874), paras. 66 to 68, interpreting these very words.
* Haiti Art. 6(1), UN list: the authorisation may be granted only once the 5 working days after
  notification to the Sanctions Committee have elapsed without a negative decision. Working days
  of the Committee (New York) are given by the `hol` parameter.
* Purposes, the absence of benefit to a listed person and the facts behind each criterion are
  inputs (`purposeShown`, `benefitsListed`, `meets`).

## Not modelled

The annex lists (names, identifiers, reasons), the equipment lists of Venezuela Annexes I and II,
the travel bans (in the CFSP decisions only), penalties (Venezuela Art. 18, Nicaragua Art. 15,
Haiti Art. 17, Guatemala Art. 15; national law and Directive (EU) 2024/1226), personal data
processing (Venezuela Art. 18a, Nicaragua Art. 16, Haiti Art. 18, Guatemala Art. 16), the
designation of competent authorities, and the spent transitional deferrals of Haiti
Art. 11(5) and (5a) (until 1 January 2023 and 2 September 2023).
-/

namespace EuLaw.Sanctions.Americas

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments
open EuLaw.Sanctions

/-! ## Regimes and lists -/

/-- The four regimes. -/
inductive Regime where
  /-- Regulation (EU) 2017/2063. -/
  | venezuela
  /-- Regulation (EU) 2019/1716. -/
  | nicaragua
  /-- Regulation (EU) 2022/2309. -/
  | haiti
  /-- Regulation (EU) 2024/287. -/
  | guatemala
  deriving DecidableEq, Repr

/-- The kind of list: designated by the Council (autonomous), or by the UN Security Council or
    its Sanctions Committee (Haiti Annex I, Art. 4 and Art. 16(1)). -/
inductive ListKind where
  | autonomous
  | un
  deriving DecidableEq, Repr

/-- Only the Haiti regime transposes a UN list (Art. 4(1)); the others are autonomous. -/
def Regime.hasUNList : Regime → Bool
  | .haiti => true
  | _ => false

/-- The list exists in the regime. -/
def validList (r : Regime) (k : ListKind) : Bool := k == .autonomous || r.hasUNList

/-! ## Listing criteria -/

/-- The actions threatening the peace, security or stability of Haiti: Art. 4(1)(a) to (i)
    (UN list) and Art. 4a(1)(a)(i) to (ix) (Council list). -/
inductive HaitiAction where
  /-- 4(1)(a), 4a(1)(a)(i): criminal activities and violence of armed groups. -/
  | gangViolence
  /-- 4(1)(b), 4a(1)(a)(ii): illicit arms trafficking and related financial flows. -/
  | armsTrafficking
  /-- 4(1)(c), 4a(1)(a)(iii): acting for, supporting or financing designated persons. -/
  | supportingDesignated
  /-- 4(1)(d), 4a(1)(a)(iv): violating the arms embargo. -/
  | armsEmbargoViolation
  /-- 4(1)(e), 4a(1)(a)(v): human rights violations or abuses. -/
  | humanRightsAbuse
  /-- 4(1)(f), 4a(1)(a)(vi): sexual and gender-based violence. -/
  | sexualViolence
  /-- 4(1)(g), 4a(1)(a)(vii): obstructing humanitarian assistance. -/
  | obstructingHumanitarian
  /-- 4(1)(h): attacking UN missions and operations (UN list only). -/
  | attackingUN
  /-- 4a(1)(a)(viii): attacking Union delegations and Member State diplomatic missions
      (Council list only). -/
  | attackingEUMissions
  /-- 4(1)(i), 4a(1)(a)(ix), added by Regulation 2025/608: illicit exploitation of or trade in
      natural resources. -/
  | naturalResources
  deriving DecidableEq, Repr

/-- Listing criteria across the four regimes. -/
inductive Criterion where
  /-- Venezuela Art. 8(3)(a), Nicaragua Art. 2(3)(a): serious human rights violations or the
      repression of civil society and democratic opposition. -/
  | humanRightsRepression
  /-- Venezuela Art. 8(3)(b), Nicaragua Art. 2(3)(b): undermining democracy or the rule of law;
      Guatemala Art. 2(3)(a): also the peaceful transfer of power, including (i) persecution of
      electoral officials and (ii) repression of civil society, media, judges and prosecutors. -/
  | underminingDemocracy
  /-- Guatemala Art. 2(3)(b), Haiti Art. 4a(1)(b): serious financial misconduct concerning
      public funds or unauthorised export of capital. -/
  | financialMisconduct
  /-- Haiti Art. 4(1) and 4a(1)(a). -/
  | threat (a : HaitiAction)
  /-- Venezuela Art. 8(4) (Annex V), Nicaragua Art. 2(3)(c), Haiti Art. 4a(1)(c), Guatemala
      Art. 2(3)(c): association with persons designated under the other criteria. -/
  | associated
  deriving DecidableEq, Repr

/-- The criterion exists for that regime and list. The UN criteria of Haiti Art. 4(1) are
    "including but not limited to" the listed actions; the UN list has no association
    criterion of its own (point (c) covers acting for designated persons). -/
def available : Regime → ListKind → Criterion → Bool
  | .venezuela, .autonomous, c | .nicaragua, .autonomous, c =>
      c == .humanRightsRepression || c == .underminingDemocracy || c == .associated
  | .guatemala, .autonomous, c =>
      c == .underminingDemocracy || c == .financialMisconduct || c == .associated
  | .haiti, .autonomous, .threat a => a != .attackingUN
  | .haiti, .autonomous, c => c == .financialMisconduct || c == .associated
  | .haiti, .un, .threat a => a != .attackingEUMissions
  | _, _, _ => false

/-- The person may be listed. Guatemala Art. 2(3)(c) covers only persons associated with
    natural persons designated under points (a) and (b) (`associateIsNatural`); the other
    regimes cover association with any designated person. -/
def eligible (r : Regime) (k : ListKind) (c : Criterion) (meets : Bool)
    (associateIsNatural : Bool := true) : Bool :=
  available r k c && meets &&
    (c != .associated || r != .guatemala || associateIsNatural)

/-- Venezuela Art. 8(3), (4): Annex IV for the main criteria, Annex V for associated persons. -/
def venezuelaAnnex (c : Criterion) : Nat := if c == .associated then 5 else 4

/-- Financial misconduct is a criterion only in Guatemala and for the Haiti Council list. -/
theorem financialMisconduct_only (r : Regime) (k : ListKind)
    (h : available r k .financialMisconduct = true) :
    (r = .guatemala ∧ k = .autonomous) ∨ (r = .haiti ∧ k = .autonomous) := by
  cases r <;> cases k <;> simp_all [available]

/-- Guatemala Art. 2(3)(c): association with a listed entity alone is not a ground. -/
theorem guatemala_association_with_entity :
    eligible .guatemala .autonomous .associated true (associateIsNatural := false) = false := rfl

/-- Nicaragua Art. 2(3)(c): association with any designated person is a ground. -/
theorem nicaragua_association_with_entity :
    eligible .nicaragua .autonomous .associated true (associateIsNatural := false) = true := rfl

/-- Haiti: attacks on UN missions are a UN criterion (Art. 4(1)(h)); attacks on Union and
    Member State missions a Council criterion (Art. 4a(1)(a)(viii)); neither list has both. -/
theorem haiti_attack_criteria_split :
    available .haiti .un (.threat .attackingUN) = true ∧
    available .haiti .autonomous (.threat .attackingUN) = false ∧
    available .haiti .autonomous (.threat .attackingEUMissions) = true ∧
    available .haiti .un (.threat .attackingEUMissions) = false := by decide

/-- No criterion exists for a UN list outside Haiti. -/
theorem no_un_list_outside_haiti (r : Regime) (c : Criterion) (h : r ≠ .haiti) :
    available r .un c = false := by
  cases r <;> cases c <;> simp_all [available]

/-! ## Duration and review -/

/-- End of application of the measures (CFSP decisions): Venezuela Decision 2017/2074 Art. 13
    (Decision 2025/2586), Nicaragua Decision 2019/1720 Art. 9 (Decision 2026/2272), Haiti
    Decision 2022/2319 Art. 8(2) (Decision 2026/1438, Annex Ia only), Guatemala Decision
    2024/254 Art. 9 (Decision 2026/88). The Haiti UN list has no Union end date. -/
def applicationEnd : Regime → ListKind → Option Date
  | .venezuela, _ => some ⟨2027, 1, 10⟩
  | .nicaragua, _ => some ⟨2027, 10, 15⟩
  | .haiti, .autonomous => some ⟨2027, 7, 29⟩
  | .haiti, .un => none
  | .guatemala, _ => some ⟨2027, 1, 13⟩

/-- Periodic review of the list in the Regulation, in months: Venezuela Art. 17(4), Haiti
    Art. 16(3) second subparagraph (Annex Ia), Guatemala Art. 13(4): at least every 12 months.
    The Nicaragua Regulation has no such clause (Decision 2019/1720 Art. 9: "constant review");
    the Haiti UN list follows the Sanctions Committee (Art. 16(3)). -/
def reviewMonths : Regime → ListKind → Option Nat
  | .venezuela, .autonomous | .guatemala, .autonomous | .haiti, .autonomous => some 12
  | _, _ => none

/-- The latest date of the next review after a review on `last`. -/
def nextReviewDue (r : Regime) (k : ListKind) (last : Date) : Option Date :=
  (reviewMonths r k).map last.addMonths

/-- The person is listed on `d`: listed, not delisted, and the measures still apply. -/
def activeOn (r : Regime) (k : ListKind) (l : Reg269.Listing) (d : Date) : Bool :=
  match applicationEnd r k with
  | some e => l.activeOn d e
  | none => l.activeOn d d

/-- Every autonomous regime of this file lapses in 2027 unless renewed. -/
theorem autonomous_end_2027 (r : Regime) :
    ∃ e, applicationEnd r .autonomous = some e ∧ e.year = 2027 := by
  cases r <;> exact ⟨_, rfl, rfl⟩

/-- Without a renewal, no one is listed after the end date. -/
theorem not_active_after_end (r : Regime) (k : ListKind) (l : Reg269.Listing) {e d : Date}
    (he : applicationEnd r k = some e) (h : e < d) : activeOn r k l d = false := by
  simp only [activeOn, he]; exact Reg269.not_active_after_end l h

/-! ## Asset freeze -/

/-- Venezuela Art. 8(1), Nicaragua Art. 2(1), Haiti Art. 3(1) ("directly or indirectly"),
    Guatemala Art. 2(1): the funds of `e` are frozen if `e` is listed or owned or controlled by
    listed persons (Council Best Practices, see the assumptions). -/
def assetsFrozen (N : Ownership.Network) (e : Nat) : Bool := Ownership.frozen N e

/-- A listed person's funds are frozen. -/
theorem listed_assetsFrozen (N : Ownership.Network) {e : Nat} (h : N.listed e = true) :
    assetsFrozen N e = true := Ownership.listed_frozen N h

/-! ## Derogations and exemptions -/

/-- Humanitarian actors exempted from the freeze. -/
inductive HumanitarianActor where
  /-- The UN, its programmes, funds, specialised agencies and related organisations. -/
  | un
  /-- International organisations. -/
  | internationalOrg
  /-- Humanitarian organisations with observer status at the UN General Assembly. -/
  | observerOrg
  /-- NGOs participating in UN response plans, appeals or OCHA clusters. -/
  | ngoInUNPlan
  /-- Holders of the Humanitarian Partnership Certificate, or organisations certified or
      recognised by a Member State. -/
  | certified
  /-- Member States' specialised agencies. -/
  | memberStateAgency
  /-- Employees, grantees, subsidiaries or implementing partners of a principal. -/
  | partner (principal : HumanitarianActor)
  /-- Haiti Art. 5(f): other actors determined by the Sanctions Committee (Annex I) or by the
      Council (Annex Ia). -/
  | designated
  deriving DecidableEq, Repr

/-- The exemption covers the actor. Venezuela Art. 9a(1)(a) to (g), Nicaragua Art. 6(1)(a) to
    (g), Guatemala Art. 4(1)(a) to (g): the seven categories, partners of (a) to (f). Haiti
    Art. 5(a) to (f): no certified organisations or Member State agencies; partners only of
    (a) to (d); actors designated case by case. -/
def exemptActor (r : Regime) : HumanitarianActor → Bool
  | .partner (.partner _) | .partner .designated => false
  | .partner p => exemptActor r p
  | .designated => r == .haiti
  | .certified | .memberStateAgency => r != .haiti
  | _ => true

/-- Grounds for releasing frozen funds or making funds available. -/
inductive Ground where
  /-- Venezuela 9(1)(a), Nicaragua 3(1)(a), Haiti 6(1)(a), Guatemala 3(1)(a): basic needs. -/
  | basicNeeds
  /-- Point (b) of the same articles: reasonable legal fees. -/
  | legalFees
  /-- Point (c): routine holding or maintenance fees. -/
  | holdingFees
  /-- Venezuela 9(1)(d), Nicaragua 3(1)(d), Haiti 6(2), Guatemala 3(1)(d). -/
  | extraordinary
  /-- Venezuela 9(1)(e), Nicaragua 3(1)(e), Haiti 6b (Annex Ia only), Guatemala 3(1)(e):
      diplomatic or consular missions, international organisations. -/
  | diplomatic
  /-- Venezuela 9a(1), Nicaragua 6(1), Haiti 5, Guatemala 4(1): humanitarian exemption. -/
  | humanitarianExemption
  /-- Venezuela 9a(2), Nicaragua 6(2), Haiti 6a (Annex Ia only), Guatemala 4(2). -/
  | humanitarianAuthorisation
  /-- Venezuela 10, Nicaragua 4, Haiti 7, Guatemala 5: prior decisions (and liens, Haiti). -/
  | priorDecision
  /-- Venezuela 11(1), Nicaragua 5, Haiti 8, Guatemala 6: payments under prior contracts. -/
  | priorContract
  /-- Venezuela 11(3), (4), Nicaragua 7, Haiti 9, Guatemala 7: crediting of frozen accounts. -/
  | crediting
  deriving DecidableEq, Repr

/-- Exemptions apply by law; every other ground needs an authorisation. -/
def Ground.isExemption : Ground → Bool
  | .humanitarianExemption | .crediting => true
  | _ => false

/-- The ground exists for the list. Haiti Arts. 6a and 6b apply only to Annex Ia. -/
def Ground.availableFor (g : Ground) (r : Regime) (k : ListKind) : Bool :=
  validList r k &&
    !(r == .haiti && k == .un && (g == .diplomatic || g == .humanitarianAuthorisation))

/-- A request to release frozen funds or to make funds available. -/
structure Request where
  regime : Regime
  list : ListKind := .autonomous
  ground : Ground
  listedOn : Date
  /-- The competent authority has authorised (including a deemed grant). -/
  authorised : Bool := false
  authorisedOn : Option Date := none
  /-- Extraordinary expenses (autonomous lists): notification of the grounds to the other
      Member States and the Commission. -/
  notifiedOn : Option Date := none
  /-- Haiti Annex I: notification to the Sanctions Committee. -/
  committeeNotifiedOn : Option Date := none
  /-- Haiti Annex I, Art. 6(1): date of a negative decision of the Sanctions Committee. -/
  committeeNegativeOn : Option Date := none
  /-- Haiti Annex I, Art. 6(2)(a): approval of the Sanctions Committee. -/
  committeeApproved : Bool := false
  /-- The decision relied on (prior decision ground). -/
  decision : Option Reg269.Decision := none
  /-- Haiti Art. 7(1)(a)(i): date of a judicial, administrative or arbitral lien. -/
  lienOn : Option Date := none
  /-- The decision, lien or payment benefits a listed person. -/
  benefitsListed : Bool := false
  /-- Recognition of the decision is not contrary to public policy. -/
  publicPolicyOk : Bool := true
  /-- Used exclusively to satisfy the claims secured or recognised. -/
  limitedToClaims : Bool := true
  /-- Date of the contract, or when the obligation arose. -/
  contractOn : Option Date := none
  /-- The humanitarian actor carrying out the activity. -/
  actor : Option HumanitarianActor := none
  /-- Additions to frozen accounts are themselves frozen. -/
  proceedsFrozen : Bool := true
  /-- The purpose required by the ground, as determined by the competent authority. -/
  purposeShown : Bool := true

/-- Extraordinary expenses, autonomous lists: notification at least two weeks before the
    authorisation (Venezuela 9(1)(d), Nicaragua 3(1)(d), Haiti 6(2)(b), Guatemala 3(1)(d)). -/
def notifiedTwoWeeksBefore (q : Request) : Bool :=
  match q.notifiedOn, q.authorisedOn with
  | some n, some a => decide (n.toDays + 14 ≤ a.toDays)
  | _, _ => false

/-- Haiti Art. 6(1), UN list: the 5 working days after notification to the Sanctions Committee
    have elapsed before the authorisation, and no negative decision came within them. -/
def committeeSilenceElapsed (hol : List Date) (q : Request) : Bool :=
  match q.committeeNotifiedOn, q.authorisedOn with
  | some n, some a =>
      let e := addWorkingDays hol n.toDays 5
      decide (e < a.toDays) &&
        (match q.committeeNegativeOn with | none => true | some x => decide (e < x.toDays))
  | _, _ => false

/-- Haiti Art. 8(1a), UN list: notification to the Sanctions Committee 10 working days before
    the authorisation. -/
def committeeTenDaysBefore (hol : List Date) (q : Request) : Bool :=
  match q.committeeNotifiedOn, q.authorisedOn with
  | some n, some a => decide (addWorkingDays hol n.toDays 10 ≤ a.toDays)
  | _, _ => false

/-- Haiti Art. 7(1)(a)(i), UN list: a judicial, administrative or arbitral decision, or a lien,
    established before the listing. -/
def unDecisionQualifies (q : Request) : Bool :=
  (match q.decision with | some d => decide (d.renderedOn < q.listedOn) | none => false) ||
    (match q.lienOn with | some x => decide (x < q.listedOn) | none => false)

/-- The substantive conditions of the ground. -/
def conditions (hol : List Date) (q : Request) : Bool :=
  let un := q.list == .un
  match q.ground with
  | .basicNeeds | .legalFees | .holdingFees =>
      q.purposeShown && (!un || committeeSilenceElapsed hol q)
  | .extraordinary =>
      q.purposeShown &&
        (if un then q.committeeNotifiedOn.isSome && q.committeeApproved
         else notifiedTwoWeeksBefore q)
  | .humanitarianExemption =>
      q.purposeShown && (match q.actor with | some a => exemptActor q.regime a | none => false)
  | .priorDecision =>
      (if un then unDecisionQualifies q && q.committeeNotifiedOn.isSome
       else Reg269.decisionQualifies q.listedOn q.decision)
        && q.limitedToClaims && !q.benefitsListed && q.publicPolicyOk
  | .priorContract =>
      (match q.contractOn with | some c => decide (c < q.listedOn) | none => false)
        && !q.benefitsListed && (!un || committeeTenDaysBefore hol q)
  | .crediting => q.proceedsFrozen
  | _ => q.purposeShown

/-- The release or making available is lawful. -/
def permitted (hol : List Date) (q : Request) : Bool :=
  q.ground.availableFor q.regime q.list && conditions hol q &&
    (q.ground.isExemption || q.authorised)

/-- Derogations require an authorisation. -/
theorem derogation_requires_authorisation (hol : List Date) (q : Request)
    (hg : q.ground.isExemption = false) (h : permitted hol q = true) : q.authorised = true := by
  simp [permitted, hg] at h; exact h.2

/-- Exemptions apply without authorisation. -/
theorem exemption_without_authorisation (hol : List Date) (q : Request)
    (hg : q.ground.isExemption = true) (ha : q.ground.availableFor q.regime q.list = true)
    (hc : conditions hol q = true) : permitted hol q = true := by
  simp [permitted, hg, ha, hc]

/-- Haiti Arts. 6a and 6b: no humanitarian authorisation and no diplomatic derogation for a
    person on the UN list, whatever the authority decides. -/
theorem haiti_un_no_humanitarian_or_diplomatic (hol : List Date) (q : Request)
    (hr : q.regime = .haiti) (hk : q.list = .un)
    (hg : q.ground = .humanitarianAuthorisation ∨ q.ground = .diplomatic) :
    permitted hol q = false := by
  rcases hg with hg | hg <;> simp [permitted, Ground.availableFor, hr, hk, hg]

/-- Haiti Art. 6(1): an authorisation for basic needs of a UN-listed person given before the
    5 working days after notification to the Sanctions Committee have elapsed is unlawful. -/
theorem haiti_un_basic_needs_too_early (hol : List Date) (q : Request) (hk : q.list = .un)
    (hg : q.ground = .basicNeeds) {n a : Date} (hn : q.committeeNotifiedOn = some n)
    (ha : q.authorisedOn = some a) (h : a.toDays ≤ addWorkingDays hol n.toDays 5) :
    permitted hol q = false := by
  have : ¬ addWorkingDays hol n.toDays 5 < a.toDays := by omega
  simp [permitted, conditions, hk, hg, committeeSilenceElapsed, hn, ha, this]

/-- Haiti Art. 6(2)(a): for a UN-listed person, extraordinary expenses need the approval of
    the Sanctions Committee; notifying the Member States is not enough. -/
theorem haiti_un_extraordinary_needs_approval (hol : List Date) (q : Request)
    (hk : q.list = .un) (hg : q.ground = .extraordinary) (h : q.committeeApproved = false) :
    permitted hol q = false := by
  simp [permitted, conditions, hk, hg, h]

/-- Haiti Art. 8(1a): a notification to the Sanctions Committee less than 10 working days
    before the authorisation excludes the prior-contract derogation. -/
theorem haiti_un_prior_contract_ten_days (hol : List Date) (q : Request) (hk : q.list = .un)
    (hg : q.ground = .priorContract) {n a : Date} (hn : q.committeeNotifiedOn = some n)
    (ha : q.authorisedOn = some a) (h : a.toDays < addWorkingDays hol n.toDays 10) :
    permitted hol q = false := by
  have : ¬ addWorkingDays hol n.toDays 10 ≤ a.toDays := by omega
  simp [permitted, conditions, hk, hg, committeeTenDaysBefore, hn, ha, this]

/-- A request relying on a Union judgment rendered on `j` for a Haiti-listed person listed on
    `l`, authorised, with notification of the Sanctions Committee on `l`. -/
def haitiJudgmentRequest (k : ListKind) (l j : Date) : Request :=
  { regime := .haiti, list := k, ground := .priorDecision, listedOn := l, authorised := true,
    decision := some ⟨.judicialUnion, j⟩, committeeNotifiedOn := some l }

/-- Haiti Art. 7(1)(a): a Union judgment rendered after the listing can be relied on for a
    person on the Council list (point (ii)), but not for a person on the UN list (point (i)). -/
theorem haiti_late_judgment_contrast (hol : List Date) (l j : Date) (h : l < j) :
    permitted hol (haitiJudgmentRequest .autonomous l j) = true ∧
    permitted hol (haitiJudgmentRequest .un l j) = false := by
  have : ¬ j < l := by
    show ¬ j.toDays < l.toDays
    have : l.toDays < j.toDays := h; omega
  constructor
  · simp [haitiJudgmentRequest, permitted, conditions, Ground.availableFor, validList,
      Regime.hasUNList, Reg269.decisionQualifies]
  · simp [haitiJudgmentRequest, permitted, conditions, unDecisionQualifies, this]

/-- An arbitral award rendered after the listing never qualifies, on any list. -/
theorem late_award_excluded (hol : List Date) (q : Request) (hg : q.ground = .priorDecision)
    {d : Date} (hd : q.decision = some ⟨.arbitral, d⟩) (hl : q.lienOn = none)
    (hlate : q.listedOn ≤ d) : permitted hol q = false := by
  have : ¬ d < q.listedOn := by
    show ¬ d.toDays < q.listedOn.toDays
    have : q.listedOn.toDays ≤ d.toDays := hlate; omega
  cases hk : q.list <;>
    simp [permitted, conditions, hg, hk, hd, hl, unDecisionQualifies, Reg269.decisionQualifies,
      this]

/-- A partner of a Member State's specialised agency is exempt in Venezuela but not in
    Haiti (Venezuela Art. 9a(1)(g) against Haiti Art. 5(e)). -/
theorem partner_of_agency_contrast :
    exemptActor .venezuela (.partner .memberStateAgency) = true ∧
    exemptActor .haiti (.partner .memberStateAgency) = false := by decide

/-! ## Humanitarian authorisation: deemed grant -/

/-- Venezuela Art. 9a(3), Nicaragua Art. 6(3), Guatemala Art. 4(3): the humanitarian
    authorisation is deemed granted without a reaction within 5 working days of receipt. Haiti
    Art. 6a has no silence rule. -/
def deemedAuthorised (r : Regime) (hol : List Date) (receipt : Date)
    (reaction : Option Date) : Bool :=
  r != .haiti && Reg269.deemedGranted hol receipt reaction

/-- Haiti: silence never grants an authorisation. -/
theorem haiti_no_deemed_grant (hol : List Date) (receipt : Date) (x : Option Date) :
    deemedAuthorised .haiti hol receipt x = false := rfl

/-- Elsewhere, silence grants it. -/
theorem silence_grants (r : Regime) (h : r ≠ .haiti) (hol : List Date) (receipt : Date) :
    deemedAuthorised r hol receipt none = true := by
  cases r <;> simp_all [deemedAuthorised, Reg269.deemedGranted]

/-! ## Informing the other Member States and the Commission -/

/-- Period after an authorisation within which the Member State informs the other Member States
    and the Commission; `none` where the Regulation sets no time limit or nothing is granted.
    Venezuela: Art. 9(2) and 10(2) no limit, Arts. 9a(4) and 11(2) four weeks. Nicaragua:
    Arts. 3(2), 4(2), 5(2) two weeks, Art. 6(4) four weeks. Guatemala: Arts. 3(2), 5(2), 6(2)
    two weeks, Art. 4(4) four weeks. Haiti: Arts. 6(3), 6a(2), 6b(2), 7(2), 8(2) two weeks. -/
def informPeriod : Regime → Ground → Option Period
  | _, .humanitarianExemption | _, .crediting => none
  | .venezuela, .humanitarianAuthorisation | .venezuela, .priorContract => some (.weeks 4)
  | .venezuela, _ => none
  | .haiti, _ => some (.weeks 2)
  | _, .humanitarianAuthorisation => some (.weeks 4)
  | _, _ => some (.weeks 2)

/-- The last day (day number) for informing, after an authorisation on `a`. -/
def informDeadline (hol : List Date) (r : Regime) (g : Ground) (a : Date) : Option Nat :=
  (informPeriod r g).map (periodEnd hol a)

/-- Venezuela Art. 6(4): authorisations for Annex II equipment are notified within four
    weeks. -/
def venezuelaSurveillanceInform : Period := .weeks 4

/-- Venezuela Art. 9(2) sets no time limit, unlike Nicaragua Art. 3(2) (two weeks). -/
theorem basic_needs_inform_contrast :
    informPeriod .venezuela .basicNeeds = none ∧
    informPeriod .nicaragua .basicNeeds = some (.weeks 2) := ⟨rfl, rfl⟩

/-! ## Reporting by listed persons -/

/-- Haiti Art. 11(2)(a): "before 9 January 2023" (UN list): last day 8 January 2023. -/
def haitiUNReportLastDay : Date := ⟨2023, 1, 8⟩

/-- Haiti Art. 11(2)(aa): "before 9 September 2023" (Council list): last day 8 September
    2023. -/
def haitiCouncilReportLastDay : Date := ⟨2023, 9, 8⟩

/-- The deadline for a listed person to report its funds: Haiti Art. 11(2)(a), (aa), the later
    of the fixed date and 6 weeks from listing; Guatemala Art. 9(2)(a), 6 weeks from listing.
    Venezuela and Nicaragua impose no such duty. -/
def listedReportDeadline (hol : List Date) (r : Regime) (k : ListKind) (listedOn : Date) :
    Option Nat :=
  let six := periodEnd hol listedOn (.weeks 6)
  match r, k with
  | .haiti, .un => some (max haitiUNReportLastDay.toDays six)
  | .haiti, .autonomous => some (max haitiCouncilReportLastDay.toDays six)
  | .guatemala, .autonomous => some six
  | _, _ => none

/-- The deadline is never earlier than 6 weeks after listing. -/
theorem listedReportDeadline_ge (hol : List Date) (r : Regime) (k : ListKind) (l : Date)
    {x : Nat} (h : listedReportDeadline hol r k l = some x) : l.toDays + 42 ≤ x := by
  have := lastDay_le_periodEnd hol l (.weeks 6)
  simp only [Period.lastDay] at this
  cases r <;> cases k <;> simp [listedReportDeadline] at h <;> omega

/-- Haiti Art. 11(3), Guatemala Art. 9(3): failure to report by the deadline is participation in
    circumvention. -/
def failureToReport (hol : List Date) (r : Regime) (k : ListKind) (listedOn : Date)
    (reportedOn : Option Date) (today : Date) : Bool :=
  match listedReportDeadline hol r k listedOn with
  | none => false
  | some dl =>
      match reportedOn with
      | some x => decide (dl < x.toDays)
      | none => decide (dl < today.toDays)

/-- Venezuela and Nicaragua: no failure to report is possible. -/
theorem no_report_duty_venezuela_nicaragua (hol : List Date) (k : ListKind) (l t : Date)
    (x : Option Date) :
    failureToReport hol .venezuela k l x t = false ∧ failureToReport hol .nicaragua k l x t = false := by
  cases k <;> simp [failureToReport, listedReportDeadline]

/-! ## Information duty, circumvention, liability -/

/-- Venezuela Art. 12(1), Nicaragua Art. 8(1), Haiti Art. 10(1), Guatemala Art. 8(1), (2):
    information facilitating compliance is supplied immediately to the competent authority,
    without prejudice to confidentiality and professional secrecy (Guatemala Art. 8(2):
    lawyer-client communications in connection with judicial proceedings). -/
def mustSupply (facilitatesCompliance privileged : Bool) : Bool :=
  facilitatesCompliance && !privileged

/-- Venezuela Art. 14, Nicaragua Art. 9, Haiti Art. 11(1), Guatemala Art. 9(1): knowing and
    intentional participation in circumvention, read with C-72/11 Afrasiabi. -/
def circumvents (p : Reg269.Participation) : Bool := Reg269.circumvents p

/-- Circumvention requires an object or effect of circumvention. -/
theorem no_circumvention_without_effect (p : Reg269.Participation)
    (h : p.objectOrEffect = false) : circumvents p = false :=
  Reg269.no_circumvention_without_effect p h

/-- Venezuela Art. 13, Nicaragua Art. 10, Haiti Art. 12, Guatemala Art. 10: good-faith freezing
    gives no liability unless negligence is proved; an action without knowledge or reasonable
    cause to suspect gives none. -/
def liableForFreezing := Reg269.liableForFreezing

/-- See `liableForFreezing`. -/
def liableForAction := Reg269.liableForAction

/-! ## No-claims clause -/

/-- A claim in connection with a contract or transaction. -/
structure Claim where
  /-- The performance was affected, directly or indirectly, by the measures. -/
  affected : Bool
  /-- Made by a listed person (point (a)). -/
  byListed : Bool := false
  /-- Made by a person acting through or on behalf of a listed person (point (b)). -/
  onBehalfOfListed : Bool := false

/-- Venezuela Art. 15(1), Nicaragua Art. 11(1), Haiti Art. 13(1), Guatemala Art. 11(1): the
    claim shall not be satisfied. -/
def claimBarred (c : Claim) : Bool := c.affected && (c.byListed || c.onBehalfOfListed)

/-- Art. 15(2) (Venezuela) and corresponding provisions: in enforcement proceedings, the
    claimant must prove that satisfying the claim is not prohibited. -/
def enforceable (c : Claim) (claimantProved : Bool) : Bool := claimantProved && !claimBarred c

/-- The burden of proof lies on the claimant: without proof, no enforcement, even of a claim
    that is not in fact barred. -/
theorem no_proof_no_enforcement (c : Claim) : enforceable c false = false := rfl

/-- A claim whose performance was not affected by the measures is never barred. -/
theorem unaffected_not_barred (c : Claim) (h : c.affected = false) : claimBarred c = false := by
  simp [claimBarred, h]

/-! ## Scope -/

/-- Venezuela Art. 20, Nicaragua Art. 18, Haiti Art. 20, Guatemala Art. 19 (same five
    connecting factors as Regulation 269/2014 Art. 17). -/
def applies (c : Reg269.Connection) : Bool := Reg269.applies c

/-! ## Sectoral measures (Venezuela Arts. 2 to 7, Haiti Art. 2) -/

/-- Goods and technology. -/
inductive Item where
  /-- Goods and technology of the EU Common Military List. -/
  | militaryList
  /-- Haiti Art. 2(1): firearms, parts, essential components and ammunition (Regulation (EU)
      No 258/2012). For Venezuela, civilian firearms fall under Annex I, item 1. -/
  | firearms
  /-- Venezuela Annex I: equipment which might be used for internal repression. -/
  | repressionEquipment
  /-- Venezuela Annex II: monitoring and interception equipment, technology and software. -/
  | surveillanceEquipment
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Activities. -/
inductive Activity where
  /-- Sale, supply, transfer or export. -/
  | supply
  /-- Technical assistance (and other related services). -/
  | technicalAssistance
  | brokering
  /-- Financing or financial assistance. -/
  | financing
  /-- Venezuela Art. 7(1)(c): telecommunication or internet monitoring or interception
      services. -/
  | monitoringService
  deriving DecidableEq, Repr

/-- Purposes relevant to the trade derogations. -/
inductive Purpose where
  | none
  /-- Humanitarian or protective use (Venezuela 4(1)(a)(i), (b); Haiti 2(5)). -/
  | humanitarianProtective
  /-- Institution-building programmes of the UN, the Union or Member States (Venezuela). -/
  | institutionBuilding
  /-- Crisis-management operations (Venezuela 4(1)(a)(ii), (b)). -/
  | crisisManagement
  /-- Demining (Venezuela 4(1)(c)). -/
  | demining
  /-- Haiti 2(3): the UN, a UN-authorised mission, or a security unit under the command of the
      Government of Haiti, solely to further peace and stability. -/
  | unOrGovernmentSecurity
  /-- Haiti 2(4): approved in advance by the Sanctions Committee. -/
  | committeeApproved
  deriving DecidableEq, Repr

/-- An export or service. -/
structure TradeAct where
  regime : Regime
  item : Item
  activity : Activity
  /-- To a person in, or for use in, the country concerned. -/
  toCountry : Bool := true
  /-- Venezuela Art. 7(1)(c): for the benefit of the government, public bodies or persons
      acting on their behalf. -/
  toGovernment : Bool := false
  purpose : Purpose := .none
  /-- Non-lethal military equipment (Venezuela 4(1)(a)(i), Haiti 2(5)). -/
  nonLethal : Bool := false
  authorised : Bool := false
  /-- Venezuela Art. 4(2), 6(1), 7(1): the authorisation was given before the activity. -/
  authorisedBefore : Bool := true
  /-- Venezuela Art. 6(2): reasonable grounds to determine use for internal repression. -/
  repressionRisk : Bool := false
  /-- Venezuela Art. 5: protective clothing temporarily exported by UN, Union or Member State
      personnel, media, humanitarian or development workers, for personal use only. -/
  personalProtective : Bool := false
  /-- Venezuela Art. 2(2): date of the contract executed. -/
  contractOn : Option Date := none
  /-- Venezuela Art. 2(2): the contract complies with Common Position 2008/944/CFSP. -/
  compliesCommonPosition : Bool := false
  /-- Venezuela Art. 2(2): date the contract was notified to the competent authority. -/
  contractNotifiedOn : Option Date := none

/-- Venezuela: date of entry into force (Art. 21: publication, OJ L 295, 14.11.2017). -/
def venezuelaEntryIntoForce : Date := ⟨2017, 11, 14⟩

/-- Venezuela Art. 2(2): contracts concluded before 13 November 2017. -/
def venezuelaContractCutoff : Date := ⟨2017, 11, 13⟩

/-- The act falls within a prohibition. Venezuela Art. 2(1): only services and financing related
    to Common Military List items (the export itself is left to Member States' arms export
    controls under the Decision); Art. 3: all four activities for Annex I equipment; Arts. 6(1)
    and 7(1)(a), (b): Annex II equipment; Art. 7(1)(c): monitoring services to the government.
    Haiti Art. 2(1), (2): all four activities for Common Military List items and firearms.
    Nicaragua and Guatemala: no sectoral prohibition. -/
def prohibited (t : TradeAct) : Bool :=
  match t.regime, t.item, t.activity with
  | .venezuela, _, .monitoringService => t.toGovernment
  | .venezuela, .militaryList, a => t.toCountry && a != .supply
  | .venezuela, .repressionEquipment, _ | .venezuela, .surveillanceEquipment, _ => t.toCountry
  | .haiti, .militaryList, a | .haiti, .firearms, a => t.toCountry && a != .monitoringService
  | _, _, _ => false

/-- Venezuela Art. 2(2): execution of a contract concluded before 13 November 2017, compliant
    with Common Position 2008/944/CFSP and notified within 5 working days of entry into force. -/
def venezuelaPriorContract (hol : List Date) (t : TradeAct) : Bool :=
  t.item == .militaryList &&
    (match t.contractOn with | some c => decide (c < venezuelaContractCutoff) | none => false) &&
    t.compliesCommonPosition &&
    (match t.contractNotifiedOn with
     | some n => decide (n.toDays ≤ addWorkingDays hol venezuelaEntryIntoForce.toDays 5)
     | none => false)

/-- Venezuela Art. 4(1): the authorisable cases. (a) financing and technical assistance for
    non-lethal military equipment for humanitarian or protective use or institution building,
    or for crisis-management material; (b) supply of Annex I equipment and associated financing
    and assistance for humanitarian, protective, institution-building or crisis-management
    purposes; (c) demining equipment and associated financing and assistance. Brokering is not
    covered. -/
def venezuelaArt4Case (t : TradeAct) : Bool :=
  match t.item, t.activity, t.purpose with
  | _, .brokering, _ | _, .monitoringService, _ => false
  | _, _, .demining => true
  | .militaryList, .supply, _ => false
  | .militaryList, _, .humanitarianProtective | .militaryList, _, .institutionBuilding =>
      t.nonLethal
  | .militaryList, _, .crisisManagement => true
  | .repressionEquipment, _, .humanitarianProtective
  | .repressionEquipment, _, .institutionBuilding
  | .repressionEquipment, _, .crisisManagement => true
  | _, _, _ => false

/-- A derogation or exemption covers the act. -/
def tradeAllowed (hol : List Date) (t : TradeAct) : Bool :=
  match t.regime, t.item with
  | .venezuela, .militaryList | .venezuela, .repressionEquipment =>
      venezuelaPriorContract hol t || t.personalProtective ||
        (venezuelaArt4Case t && t.authorised && t.authorisedBefore)
  | .venezuela, .surveillanceEquipment => t.authorised && t.authorisedBefore && !t.repressionRisk
  | .venezuela, _ =>
      t.activity == .monitoringService && t.authorised && t.authorisedBefore && !t.repressionRisk
  | .haiti, _ =>
      t.authorised &&
        (t.purpose == .unOrGovernmentSecurity || t.purpose == .committeeApproved ||
          (t.purpose == .humanitarianProtective && t.nonLethal && t.item == .militaryList))
  | _, _ => false

/-- The act is lawful. -/
def tradePermitted (hol : List Date) (t : TradeAct) : Bool :=
  !prohibited t || tradeAllowed hol t

/-- Venezuela Art. 2: the Regulation itself does not prohibit the export of Common Military List
    items (the arms embargo of the Decision is applied through national export controls). -/
theorem venezuela_cml_export_outside_regulation (t : TradeAct) (hr : t.regime = .venezuela)
    (hi : t.item = .militaryList) (ha : t.activity = .supply) : prohibited t = false := by
  simp [prohibited, hr, hi, ha]

/-- Haiti Art. 2(1): the export of firearms to Haiti without authorisation is prohibited. -/
theorem haiti_firearms_unauthorised (hol : List Date) (t : TradeAct) (hr : t.regime = .haiti)
    (hi : t.item = .firearms) (ha : t.activity = .supply) (hc : t.toCountry = true)
    (hn : t.authorised = false) : tradePermitted hol t = false := by
  simp [tradePermitted, prohibited, tradeAllowed, hr, hi, ha, hc, hn]

/-- Haiti Art. 2(5): firearms are never "non-lethal military equipment"; only Committee approval
    or the UN or Government security route can authorise them. -/
theorem haiti_firearms_not_humanitarian (hol : List Date) (t : TradeAct) (hr : t.regime = .haiti)
    (hi : t.item = .firearms) (ha : t.activity = .supply) (hc : t.toCountry = true)
    (hp : t.purpose = .humanitarianProtective) : tradePermitted hol t = false := by
  simp [tradePermitted, prohibited, tradeAllowed, hr, hi, ha, hc, hp]

/-- Venezuela Art. 4(2): an authorisation given after the activity does not cure it. -/
theorem venezuela_authorisation_after_activity (hol : List Date) (t : TradeAct)
    (hr : t.regime = .venezuela) (hi : t.item = .repressionEquipment) (hc : t.toCountry = true)
    (hb : t.authorisedBefore = false) (hpc : venezuelaPriorContract hol t = false)
    (hpp : t.personalProtective = false) (ha : t.activity ≠ .monitoringService) :
    tradePermitted hol t = false := by
  cases hact : t.activity <;> simp_all [tradePermitted, prohibited, tradeAllowed]

/-- Venezuela Art. 4(1)(b): brokering of Annex I equipment cannot be authorised, even for
    humanitarian purposes. -/
theorem venezuela_repression_brokering (hol : List Date) (t : TradeAct)
    (hr : t.regime = .venezuela) (hi : t.item = .repressionEquipment)
    (ha : t.activity = .brokering) (hc : t.toCountry = true)
    (hpp : t.personalProtective = false) : tradePermitted hol t = false := by
  simp [tradePermitted, prohibited, tradeAllowed, venezuelaPriorContract, venezuelaArt4Case,
    hr, hi, ha, hc, hpp]

/-- Venezuela Art. 6(2): no authorisation for Annex II equipment where there are reasonable
    grounds to determine use for internal repression. -/
theorem venezuela_surveillance_repression (hol : List Date) (t : TradeAct)
    (hr : t.regime = .venezuela) (hi : t.item = .surveillanceEquipment) (hc : t.toCountry = true)
    (hk : t.repressionRisk = true) (ha : t.activity ≠ .monitoringService) :
    tradePermitted hol t = false := by
  cases hact : t.activity <;> simp_all [tradePermitted, prohibited, tradeAllowed]

/-- Venezuela Art. 2(2): a contract concluded on or after 13 November 2017 is not covered. -/
theorem venezuela_late_contract (hol : List Date) (t : TradeAct) {c : Date}
    (hc : t.contractOn = some c) (h : venezuelaContractCutoff ≤ c) :
    venezuelaPriorContract hol t = false := by
  have : ¬ c < venezuelaContractCutoff := by
    show ¬ c.toDays < venezuelaContractCutoff.toDays
    have : venezuelaContractCutoff.toDays ≤ c.toDays := h; omega
  simp [venezuelaPriorContract, hc, this]

/-- Nicaragua and Guatemala have no sectoral prohibitions. -/
theorem no_trade_measures (t : TradeAct) (h : t.regime = .nicaragua ∨ t.regime = .guatemala) :
    prohibited t = false := by
  rcases h with h | h <;> cases hi : t.item <;> cases ha : t.activity <;>
    simp [prohibited, h, hi, ha]

/-! ### Art. 21 of 32022R2309: entry into force -/

/-- Art. 21 of 32022R2309: publication in the Official Journal on 28 November 2022. -/
def art21Publication : EuLaw.Time.Date := ⟨2022, 11, 28⟩

/-- Art. 21 of 32022R2309: entry into force on the day of its publication, that is 28 November 2022. -/
def art21EntryIntoForce : EuLaw.Time.Date := ⟨2022, 11, 28⟩

/-! ### Art. 19 of 32019R1716: entry into force -/

/-- Art. 19 of 32019R1716: publication in the Official Journal on 15 October 2019. -/
def art19Publication : EuLaw.Time.Date := ⟨2019, 10, 15⟩

/-- Art. 19 of 32019R1716: entry into force on the day following its publication, that is 16 October 2019. -/
def art19EntryIntoForce : EuLaw.Time.Date := ⟨2019, 10, 16⟩

end EuLaw.Sanctions.Americas

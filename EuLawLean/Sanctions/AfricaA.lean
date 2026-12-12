import EuLawLean.Sanctions.AssetFreeze

/-!
# Sanctions regimes for Somalia, Zimbabwe, the DR Congo, Guinea, the Central African Republic and Sudan

Eight Council regulations adopted under Article 215 TFEU, each giving effect to a CFSP decision
(and, for the UN-based regimes, to Security Council resolutions):

| CELEX | Act | Measures | CFSP basis |
|---|---|---|---|
| 32003R0147 | Reg (EC) No 147/2003, Somalia | arms-related services, charcoal ban, IED components | Decision 2010/231/CFSP |
| 32004R0314 | Reg (EC) No 314/2004, Zimbabwe | arms embargo, internal repression equipment | Decision 2011/101/CFSP |
| 32005R1183 | Reg (EC) No 1183/2005, DR Congo | arms embargo (non-governmental), asset freeze (UN and autonomous) | Decision 2010/788/CFSP |
| 32009R1284 | Reg (EU) No 1284/2009, Guinea | asset freeze (28 September 2009 events) | Decision 2010/638/CFSP |
| 32010R0356 | Reg (EU) No 356/2010, Somalia | asset freeze, military services to listed persons | Decision 2010/231/CFSP |
| 32014R0224 | Reg (EU) No 224/2014, Central African Republic | arms embargo (armed groups), asset freeze | Decision 2013/798/CFSP |
| 32014R0747 | Reg (EU) No 747/2014, Sudan (Darfur) | arms-related services, asset freeze | Decision 2014/450/CFSP |
| 32023R2147 | Reg (EU) 2023/2147, Sudan (political transition) | asset freeze, gold import ban, mining goods export ban | Decision (CFSP) 2023/2135 |

ELIs: <http://data.europa.eu/eli/reg/2003/147/oj>, <http://data.europa.eu/eli/reg/2004/314/oj>,
<http://data.europa.eu/eli/reg/2005/1183/oj>, <http://data.europa.eu/eli/reg/2009/1284/oj>,
<http://data.europa.eu/eli/reg/2010/356/oj>, <http://data.europa.eu/eli/reg/2014/224/oj>,
<http://data.europa.eu/eli/reg/2014/747/oj>, <http://data.europa.eu/eli/reg/2023/2147/oj>.

## Texts used (CELLAR, retrieved 11 December 2026)

* 147/2003: consolidated 02003R0147-20240913 (after Council Regulation (EU) 2024/898, which
  aligned it on UNSC Resolution 2713 (2023), and Commission Implementing Regulation (EU)
  2024/2465). No later amendment found.
* 314/2004: consolidated 02004R0314-20260219, after Council Regulation (EU) 2026/384 of
  17 February 2026 (M40), which deleted the asset freeze (Arts. 6, 7, 9 and Annex III), retitled
  the act "concerning an arms embargo" and replaced Art. 2 by a full arms embargo. Decision
  (CFSP) 2026/383 deleted the travel ban and asset freeze from Decision 2011/101/CFSP and renewed
  it until 20 February 2027 (Art. 10(2)).
* 1183/2005: consolidated 02005R1183-20251210, plus three acts not yet consolidated: Council
  Implementing Regulation (EU) 2026/1880 (28 July 2026, two persons and one entity added to
  Annex I after UN designations of 14 July 2026), Implementing Regulation (EU) 2026/2191
  (28 September 2026, four persons and one entity moved from Annex Ia to Annex I) and Council
  Regulation (EU) 2026/2374 of 26 October 2026 (after UNSCR 2667 (2022) and 2825 (2026)):
  new Art. 1a(-1) (sale of military goods and firearms to non-governmental entities or persons
  operating in the DRC), Art. 1a(1) replaced, Art. 1a(2) (prior notification to the Sanctions
  Committee) deleted, Art. 1b replaced, new criterion Art. 2a(1)(l) (obstructing MONUSCO),
  Art. 6 replaced (reporting and exchange of information), Art. 7b replaced (circumvention, now
  with dolus eventualis), Arts. 8, 8a, 8b, 9a, 10 and 11 replaced or inserted. Decision
  2010/788/CFSP: Art. 9(2), the autonomous measures (Annex Ia) "shall apply until
  12 December 2026" (Decision (CFSP) 2025/2507). A renewal was in preparation (Council
  document ST 15864/26 of 30 November 2026, implementing Regulation 1183/2005, listed for the
  Council meeting of 10 December 2026), but no renewal was found published in the Official
  Journal on 11 December 2026: the end date is therefore 12 December 2026 here and is a
  parameter (`Listing.activeOn`).
* 1284/2009: consolidated 02009R1284-20261015, after Council Implementing Regulation (EU)
  2026/2318 of 13 October 2026, which deleted entries 4 and 5 of Annex II (three entries
  remain). Decision 2010/638/CFSP Art. 8(2), as amended by Decision (CFSP) 2026/2317: until
  27 October 2027.
* 356/2010: consolidated 02010R0356-20240913; last amendments Council Implementing Regulation
  (EU) 2024/1724 and Commission Implementing Regulation (EU) 2024/2465. No later amendment found.
  Check: Art. 1(e) still defines the Sanctions Committee as the committee established by UNSCR
  751 (1992), whereas UNSCR 2713 (2023) re-established it as the committee concerning
  Al-Shabaab and Reg 147/2003 Art. 1a(c) was updated accordingly by Reg 2024/898; the
  definition in 356/2010 has not been updated (the committee is the same body, renamed).
* 224/2014: consolidated 02014R0224-20250326, after Council Regulation (EU) 2025/610 of
  24 March 2025 (M35), which limited the arms embargo of Art. 2 to armed groups and associated
  individuals operating in the CAR and deleted Arts. 3 and 4 (derogations).
* 747/2014: consolidated 02014R0747-20260622 (last amendment Council Implementing Regulation
  (EU) 2026/1393, listings). Decision 2014/450/CFSP Art. 8: review at least every 12 months.
* 2023/2147: consolidated 02023R2147-20261010, after Council Regulation (EU) 2026/1724 of
  13 July 2026 (M11: Art. 1(i) to (k), Arts. 1a and 1b, Annexes III and IV: gold and mining
  goods) and Council Implementing Regulation (EU) 2026/2262 (M12, listings). Decision (CFSP)
  2023/2135 Art. 9(1): until 10 October 2027.

None of the eight acts is repealed or spent.

## The model

A shared skeleton (`FreezeRules`, `Request`, `permitted`) covers the asset freeze and its
derogations in every regime that has one; each regime is an instance with its own parameters
(designating body, Sanctions Committee no-objection periods, notification periods, which
humanitarian actors are exempt, which rule on prior decisions applies). Common provisions are
reused from Regulation 269/2014 (`EuLaw.Sanctions.Reg269`): the kinds of decision (`Decision`),
circumvention (`circumvents`, with C-72/11 Afrasiabi), liability (`liableForFreezing`,
`liableForAction`), scope (`Connection`, `applies`), listings and end dates (`Listing`) and the
deemed humanitarian authorisation after five working days (`deemedGranted`). The trade
measures (arms embargoes, internal repression equipment, charcoal, IED components, gold, mining
goods) are modelled per regime.

Assumptions: whether a listing criterion is met, whether a purpose is shown (basic needs,
humanitarian use, civilian mining use) and good faith are inputs. Sanctions Committee working
days are counted with `addWorkingDays` on a holiday list given as a parameter; a committee
period "within n working days of notification" ends at the end of the n-th working day after
the day of notification, and an authorisation may be granted from the next day. A lien is
dated by the day it was established (`Decision.renderedOn`).

Not modelled: the annex lists of names (only the counts after the latest changes are recorded),
the content of the Common Military List and of the annexes of goods (the classes are inputs),
penalties (national law and Directive (EU) 2024/1226), the processing of personal data, the
designation of competent authorities.
-/

namespace EuLaw.Sanctions.AfricaA

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments
open EuLaw.Sanctions.Reg269 (Decision DecisionKind Listing Participation circumvents Connection
  applies liableForFreezing liableForAction deemedGranted)

/-! ## Shared skeleton: committee periods -/

/-- The day number of the end of a period of `n` working days after `start` (the day of the
    notification does not count). -/
def workingDaysEnd (hol : List Date) (start : Date) (n : Nat) : Nat :=
  addWorkingDays hol start.toDays n

/-- "The Sanctions Committee has not objected within `n` working days of notification":
    notified, no objection, and the act takes place after the period. -/
def noObjectionLapsed (hol : List Date) (n : Nat) (notified : Option Date) (objected : Bool)
    (act : Option Date) : Bool :=
  match notified, act with
  | some s, some a => !objected && decide (workingDaysEnd hol s n < a.toDays)
  | _, _ => false

/-- "Notified `n` working days in advance": the act takes place no earlier than the end of
    the period. -/
def notifiedInAdvance (hol : List Date) (n : Nat) (notified : Option Date)
    (act : Option Date) : Bool :=
  match notified, act with
  | some s, some a => decide (workingDaysEnd hol s n ≤ a.toDays)
  | _, _ => false

/-- A notification at least `days` calendar days before the act (two weeks = 14 days, as in
    Art. 8(1)(d) of Reg 1284/2009 and Art. 3(1)(d) of Reg 2023/2147). -/
def calendarNotice (days : Nat) (notified act : Option Date) : Bool :=
  match notified, act with
  | some n, some a => decide (n.toDays + days ≤ a.toDays)
  | _, _ => false

/-- A no-objection procedure is stricter than a mere advance notification of the same
    length. -/
theorem notifiedInAdvance_of_noObjection (hol : List Date) (n : Nat) (s a : Option Date)
    (o : Bool) (h : noObjectionLapsed hol n s o a = true) : notifiedInAdvance hol n s a = true := by
  cases s <;> cases a <;> simp_all [noObjectionLapsed, notifiedInAdvance]; omega

/-- Any working-day period of `n` days lasts at least `n` calendar days. -/
theorem workingDaysEnd_ge (hol : List Date) (s : Date) (n : Nat) :
    s.toDays + n ≤ workingDaysEnd hol s n := le_addWorkingDays hol _ n

/-- Art. 4b(2) Reg 1183/2005, Art. 8a(4) Reg 1284/2009, Art. 4(3) Reg 2023/2147: informing the
    other Member States and the Commission within `w` weeks of an authorisation (last day, under
    Regulation 1182/71). -/
def informDeadline (hol : List Date) (authorisedOn : Date) (w : Nat) : Nat :=
  periodEnd hol authorisedOn (.weeks w)

/-! ## Shared skeleton: humanitarian actors -/

/-- The actors of the humanitarian exemptions introduced after UNSC Resolution 2664 (2022) by
    Council Regulation (EU) 2023/331 and its successors. -/
inductive HumActor where
  /-- The United Nations, its programmes, funds, bodies, specialised agencies. -/
  | un
  /-- International organisations. -/
  | intlOrg
  /-- Humanitarian organisations with observer status at the UN General Assembly. -/
  | observerOrg
  /-- NGOs participating in UN response plans, appeals or OCHA clusters. -/
  | appealNgo
  /-- Holders of the Union Humanitarian Partnership Certificate, or certified by a Member State. -/
  | certifiedPartner
  /-- Member States' specialised agencies. -/
  | msAgency
  /-- Employees, grantees, subsidiaries, implementing partners of the above, acting as such. -/
  | implementingPartner
  /-- Other actors determined by the Sanctions Committee (or, for Annex Ia of Reg 1183/2005,
      by the Council). -/
  | designatedOther
  deriving DecidableEq, Repr

/-- The UN-based list, points (a) to (f): no certified partners, no Member State agencies. -/
def unActors : HumActor → Bool
  | .certifiedPartner | .msAgency => false
  | _ => true

/-- The autonomous list, points (a) to (g): certified partners and Member State agencies, but
    no actors designated by a committee. -/
def autonomousActors : HumActor → Bool
  | .designatedOther => false
  | _ => true

/-! ## Shared skeleton: asset freeze derogations -/

/-- Who designated the person: the UN Sanctions Committee (or Security Council), or the
    Council on its own initiative. -/
inductive Designator where
  | un
  | council
  deriving DecidableEq, Repr

/-- Rule on the judicial, administrative or arbitral decisions (or liens) that may be relied on
    to release frozen funds. -/
inductive PriorDecisionRule where
  /-- Lien established, or judgment rendered, before the listing (UN-type text). -/
  | beforeListing
  /-- Lien or judgment before a fixed date (Art. 4(1)(a)(i) Reg 1183/2005: 18 April 2005). -/
  | beforeDate (d : Date)
  /-- Arbitral decision before the listing, or judicial or administrative decision rendered in
      the Union, or judicial decision enforceable in the Member State, at any time. -/
  | arbitralBeforeOrUnionAny
  deriving Repr

/-- The parameters of an asset-freeze regime. -/
structure FreezeRules where
  /-- Actors covered by the humanitarian exemption. -/
  humActor : HumActor → Bool
  /-- A humanitarian authorisation is available for persons listed by this designator. -/
  humAuth : Designator → Bool
  /-- Working days within which the Sanctions Committee may object to a basic-needs, legal-fees
      or holding-fees authorisation (none: no committee step). -/
  basicNoObjection : Designator → Option Nat
  /-- Extraordinary expenses need the approval of the Sanctions Committee. -/
  extraordinaryApproval : Designator → Bool
  /-- Extraordinary expenses: calendar days of prior notice to the other Member States and the
      Commission (none: no such notice). -/
  extraordinaryNotice : Designator → Option Nat
  /-- Payments into or from accounts of diplomatic missions or international organisations. -/
  diplomatic : Bool
  /-- Decisions that may be relied on. -/
  priorDecision : Designator → PriorDecisionRule
  /-- The Member State must notify the lien or judgment to the Sanctions Committee. -/
  priorDecisionCommittee : Designator → Bool
  /-- Release for a payment by the listed person under a prior contract: none if unavailable;
      `some n`: available, with notice to the Sanctions Committee `n` working days in advance
      (`n = 0`: no committee notice). -/
  priorContract : Option Nat

/-- Grounds for releasing frozen funds or making funds available. -/
inductive Ground where
  /-- Humanitarian exemption (by law). -/
  | humanitarianActor
  /-- Humanitarian authorisation. -/
  | humanitarianAuth
  | basicNeeds
  | legalFees
  | holdingFees
  | extraordinary
  /-- Accounts of diplomatic or consular missions or international organisations. -/
  | diplomatic
  /-- Judicial, administrative or arbitral lien or decision. -/
  | priorDecision
  /-- Payment by the listed person due under a contract concluded before the listing. -/
  | priorContract
  /-- Crediting of frozen accounts, interest and payments due, provided they are frozen (by
      law): Art. 5 Reg 1183/2005, Art. 10 Reg 1284/2009, Art. 3 Reg 356/2010, Art. 10 Reg
      224/2014, Art. 8 Reg 747/2014, Art. 7 Reg 2023/2147. -/
  | crediting
  deriving DecidableEq, Repr

/-- Exemptions apply by law; every other ground needs an authorisation. -/
def Ground.isExemption : Ground → Bool
  | .humanitarianActor | .crediting => true
  | _ => false

/-- A request to release frozen funds or to make funds available. -/
structure Request where
  ground : Ground
  designator : Designator := .un
  listedOn : Date
  authorised : Bool := false
  authorisedOn : Option Date := none
  /-- The purpose required by the ground, as determined by the competent authority. -/
  purposeShown : Bool := true
  /-- The actor carrying out the humanitarian activity (exemption). -/
  actor : Option HumActor := none
  /-- Notification to the Sanctions Committee. -/
  committeeNotifiedOn : Option Date := none
  committeeObjected : Bool := false
  committeeApproved : Bool := false
  /-- Notification to the other Member States and the Commission. -/
  msNotifiedOn : Option Date := none
  decision : Option Decision := none
  limitedToClaims : Bool := true
  benefitsListed : Bool := false
  publicPolicyOk : Bool := true
  contractOn : Option Date := none
  /-- The additions to the frozen account are themselves frozen. -/
  proceedsFrozen : Bool := true

/-- Whether a decision qualifies under a rule. -/
def PriorDecisionRule.qualifies (listedOn : Date) : PriorDecisionRule → Option Decision → Bool
  | .beforeListing, some d => decide (d.renderedOn < listedOn)
  | .beforeDate x, some d => decide (d.renderedOn < x)
  | .arbitralBeforeOrUnionAny, some ⟨.arbitral, d⟩ => decide (d < listedOn)
  | .arbitralBeforeOrUnionAny, some _ => true
  | _, none => false

/-- The committee step for basic needs, legal fees and holding fees. -/
def basicCommittee (hol : List Date) (R : FreezeRules) (r : Request) : Bool :=
  match R.basicNoObjection r.designator with
  | none => true
  | some n => noObjectionLapsed hol n r.committeeNotifiedOn r.committeeObjected r.authorisedOn

/-- The substantive and procedural conditions of a ground, other than the authorisation. -/
def conditions (hol : List Date) (R : FreezeRules) (r : Request) : Bool :=
  match r.ground with
  | .humanitarianActor =>
      r.purposeShown && (match r.actor with | some a => R.humActor a | none => false)
  | .humanitarianAuth => R.humAuth r.designator && r.purposeShown
  | .basicNeeds | .legalFees | .holdingFees => r.purposeShown && basicCommittee hol R r
  | .extraordinary =>
      r.purposeShown
        && (!R.extraordinaryApproval r.designator
            || (r.committeeNotifiedOn.isSome && r.committeeApproved))
        && (match R.extraordinaryNotice r.designator with
            | none => true
            | some d => calendarNotice d r.msNotifiedOn r.authorisedOn)
  | .diplomatic => R.diplomatic && r.purposeShown
  | .priorDecision =>
      (R.priorDecision r.designator).qualifies r.listedOn r.decision && r.limitedToClaims
        && !r.benefitsListed && r.publicPolicyOk
        && (!R.priorDecisionCommittee r.designator || r.committeeNotifiedOn.isSome)
  | .priorContract =>
      (match R.priorContract with
       | none => false
       | some n => n == 0 || notifiedInAdvance hol n r.committeeNotifiedOn r.authorisedOn)
        && (match r.contractOn with | some c => decide (c < r.listedOn) | none => false)
        && !r.benefitsListed
  | .crediting => r.proceedsFrozen

/-- The release or making available is lawful. -/
def permitted (hol : List Date) (R : FreezeRules) (r : Request) : Bool :=
  conditions hol R r && (r.ground.isExemption || r.authorised)

/-- In every regime, a derogation needs an authorisation of the competent authority. -/
theorem derogation_requires_authorisation (hol : List Date) (R : FreezeRules) (r : Request)
    (hg : r.ground.isExemption = false) (h : permitted hol R r = true) : r.authorised = true := by
  simp [permitted, hg] at h; exact h.2

/-- In every regime, an authorisation never makes lawful what the conditions exclude. -/
theorem permitted_conditions (hol : List Date) (R : FreezeRules) (r : Request)
    (h : permitted hol R r = true) : conditions hol R r = true := by
  simp only [permitted, Bool.and_eq_true] at h; exact h.1

/-- Exemptions apply without authorisation. -/
theorem exemption_without_authorisation (hol : List Date) (R : FreezeRules) (r : Request)
    (hg : r.ground.isExemption = true) (hc : conditions hol R r = true) :
    permitted hol R r = true := by
  simp [permitted, hg, hc]

/-- Where the Sanctions Committee has a no-objection period, an authorisation for basic needs
    granted before the period has run is unlawful. -/
theorem basic_committee_period (hol : List Date) (R : FreezeRules) (r : Request) {n : Nat}
    {s a : Date} (hg : r.ground = .basicNeeds) (hn : R.basicNoObjection r.designator = some n)
    (hs : r.committeeNotifiedOn = some s) (ha : r.authorisedOn = some a)
    (hlate : a.toDays ≤ workingDaysEnd hol s n) : permitted hol R r = false := by
  have : ¬ workingDaysEnd hol s n < a.toDays := by omega
  simp [permitted, conditions, hg, basicCommittee, hn, hs, ha, noObjectionLapsed, this]

/-- An objection of the Sanctions Committee bars the authorisation. -/
theorem basic_committee_objection (hol : List Date) (R : FreezeRules) (r : Request) {n : Nat}
    (hg : r.ground = .basicNeeds) (hn : R.basicNoObjection r.designator = some n)
    (ho : r.committeeObjected = true) : permitted hol R r = false := by
  simp only [permitted, conditions, hg, basicCommittee, hn, Bool.and_eq_false_iff]
  left; right
  cases r.committeeNotifiedOn <;> cases r.authorisedOn <;> simp [noObjectionLapsed, ho]

/-- A release for a prior decision never benefits a listed person. -/
theorem priorDecision_not_for_listed (hol : List Date) (R : FreezeRules) (r : Request)
    (hg : r.ground = .priorDecision) (hb : r.benefitsListed = true) :
    permitted hol R r = false := by
  simp [permitted, conditions, hg, hb]

/-- Where the regime has no prior-contract derogation, no such release is possible. -/
theorem no_priorContract (hol : List Date) (R : FreezeRules) (r : Request)
    (hg : r.ground = .priorContract) (hR : R.priorContract = none) :
    permitted hol R r = false := by
  simp [permitted, conditions, hg, hR]

/-! ## Shared skeleton: no-claims clauses -/

/-- No-claims clauses (Art. 7a Reg 1183/2005, Art. 14 Reg 224/2014, Art. 12 Reg 747/2014,
    Art. 11 Reg 2023/2147): a claim connected with a contract affected by the measures is not
    satisfied if made by a listed person or someone acting through or on its behalf; in
    enforcement proceedings, the claimant bears the burden of proving that satisfying the claim
    is not prohibited (para. 2). Without such a clause, the claim is outside this rule. -/
def claimSatisfiable (clause : Bool) (byListedOrAgent provenNotProhibited : Bool) : Bool :=
  !clause || (!byListedOrAgent && provenNotProhibited)

/-- Under a no-claims clause, a claimant who does not discharge the burden of proof fails. -/
theorem claim_burden (b : Bool) : claimSatisfiable true b false = false := by
  simp [claimSatisfiable]

/-- Under a no-claims clause, a listed claimant always fails. -/
theorem claim_listed (p : Bool) : claimSatisfiable true true p = false := by
  simp [claimSatisfiable]

/-! ## Shared skeleton: scope -/

/-- Art. 8 Reg 147/2003: the older four-factor scope, without "business done within the
    Union". -/
def appliesFourFactors (c : Connection) : Bool :=
  c.inUnion || c.onMemberStateCraft || c.memberStateNational || c.memberStateIncorporated

/-- A third-country company doing business in the Union is caught by the five-factor clauses
    (Art. 13 Reg 314/2004, Art. 11 Reg 1183/2005, Art. 18 Reg 1284/2009, Art. 17 Reg 356/2010,
    Art. 21 Reg 224/2014, Art. 19 Regs 747/2014 and 2023/2147) but not by Art. 8 of Reg
    147/2003. -/
theorem business_in_union_only_five_factor :
    applies { businessInUnion := true } = true ∧
    appliesFourFactors { businessInUnion := true } = false := ⟨rfl, rfl⟩

/-! ## Shared skeleton: arms embargo activities -/

/-- The activities an arms embargo can cover. -/
inductive ArmsActivity where
  /-- Sale, supply, transfer or export of the goods. -/
  | sale
  | technicalAssistance
  | brokering
  | financing
  /-- Other services (Reg 1183/2005 Art. 1a(1)(a) as replaced by Reg 2026/2374). -/
  | otherServices
  /-- Investment services (Reg 356/2010 Art. 8(1)(c)). -/
  | investmentServices
  deriving DecidableEq, Repr

/-! ## Regulation (EC) No 147/2003: Somalia -/

namespace Somalia147

/-- Art. 1: the prohibited activities, related to goods and technology of the Common Military
    List, for any person, entity or body in Somalia. The sale of arms itself is prohibited by
    Decision 2010/231/CFSP and national law, not by this Regulation. -/
def art1Covers : ArmsActivity → Bool
  | .financing | .technicalAssistance => true
  | _ => false

/-- Recipients for Art. 3(1) and (2). -/
inductive EndUser where
  /-- Art. 3(1)(a): GFRS, Somali National Army, NISA, Somali National Police Force, Somali
      Custodial Corps. -/
  | federalGovernment
  /-- Art. 3(1)(b): UN personnel, UNSOM, UNSOS. -/
  | unPersonnel
  /-- Art. 3(1)(c): ATMIS, its troop- and police-contributing countries and strategic partners,
      under the AU Strategic Concept of Operations. -/
  | atmis
  /-- Art. 3(1)(d): EU training, Türkiye, the United Kingdom, the United States, and other
      State forces with a SOFA or MoU with the GFRS. -/
  | partnerState
  /-- Art. 3(2): Federal Member States and regional governments. -/
  | federalMemberState
  /-- Art. 3(2): licensed private security companies operating in Somalia. -/
  | licensedPsc
  | other
  deriving DecidableEq, Repr

/-- Classes of goods for Art. 3(2). -/
inductive ItemClass where
  /-- Annex IV: MANPADS, calibre above 12,7 mm, mortars above 82 mm, ATGW, charges and mines,
      night-vision sights, military aircraft, vessels, combat drones. -/
  | annexIV
  /-- Annex V: calibre up to 12,7 mm, RPG-7s, sights, military helicopters, body armour level
      III, military ground vehicles and communications. -/
  | annexV
  /-- Other Common Military List items. -/
  | otherCml
  deriving DecidableEq, Repr

/-- Art. 3(4): exemptions by law. -/
inductive Art3_4 where
  /-- (a) protective clothing temporarily exported by UN personnel, media, private security
      contractors, humanitarian and development workers, for personal use only. -/
  | protectiveClothing
  /-- (b) non-lethal military equipment by Member States or international organisations, solely
      for humanitarian or protective use. -/
  | nonLethalHumanitarian
  /-- (c) temporary port visits of vessels carrying defensive weapons kept on board. -/
  | portVisit
  deriving DecidableEq, Repr

/-- A financing or technical assistance transaction for Art. 1 and 3. -/
structure Transaction where
  activity : ArmsActivity
  endUser : EndUser
  item : ItemClass
  exemption : Option Art3_4 := none
  /-- Art. 3(1)(d): the partner State has informed the Sanctions Committee of its agreement. -/
  partnerInformedCommittee : Bool := false
  /-- Art. 3(4): the conditions of the exemption (personal use, items kept on board) are met. -/
  exemptionConditionsMet : Bool := true
  authorised : Bool := false
  /-- Art. 3(2): date of the GFRS notification received by the Sanctions Committee. -/
  committeeNotifiedOn : Option Date := none
  committeeObjected : Bool := false
  /-- Date of the authorisation (and of the transaction). -/
  authorisedOn : Option Date := none

/-- Art. 3(1): end users for which Art. 1 does not apply. -/
def exemptEndUser (t : Transaction) : Bool :=
  match t.endUser with
  | .federalGovernment | .unPersonnel | .atmis => true
  | .partnerState => t.partnerInformedCommittee
  | _ => false

/-- Art. 3(2): the 5-working-day conditions: no objection for Annex IV items; prior
    notification for information for Annex V items; no committee step for other items. -/
def art3_2Conditions (hol : List Date) (t : Transaction) : Bool :=
  match t.item with
  | .annexIV => noObjectionLapsed hol 5 t.committeeNotifiedOn t.committeeObjected t.authorisedOn
  | .annexV => notifiedInAdvance hol 5 t.committeeNotifiedOn t.authorisedOn
  | .otherCml => true

/-- Art. 1 and 3: the transaction is lawful. -/
def lawful (hol : List Date) (t : Transaction) : Bool :=
  !art1Covers t.activity || exemptEndUser t
    || (t.exemption.isSome && t.exemptionConditionsMet)
    || ((t.endUser == .federalMemberState || t.endUser == .licensedPsc) && t.authorised
        && art3_2Conditions hol t)

/-- Art. 3(2): for Annex IV items, an objection of the Sanctions Committee bars the
    authorisation for a Federal Member State. -/
theorem annexIV_objection (hol : List Date) (t : Transaction) (ha : art1Covers t.activity = true)
    (hu : t.endUser = .federalMemberState) (hi : t.item = .annexIV) (he : t.exemption = none)
    (ho : t.committeeObjected = true) : lawful hol t = false := by
  have h2 : art3_2Conditions hol t = false := by
    simp only [art3_2Conditions, hi]
    cases t.committeeNotifiedOn <;> cases t.authorisedOn <;> simp [noObjectionLapsed, ho]
  simp [lawful, ha, exemptEndUser, hu, he, h2]

/-- Art. 3(1)(d): a partner State that has not informed the Sanctions Committee of its
    agreement is not exempt. -/
theorem partner_must_inform (t : Transaction) (hu : t.endUser = .partnerState)
    (hi : t.partnerInformedCommittee = false) : exemptEndUser t = false := by
  simp [exemptEndUser, hu, hi]

/-- Art. 3(3): the four elements of a notification. -/
structure Notification where
  manufacturerAndSupplier : Bool
  description : Bool
  dateAndPlaceOfDelivery : Bool
  destinationUnit : Bool

/-- Art. 3(3): a notification is complete if it contains all four elements. -/
def Notification.complete (n : Notification) : Bool :=
  n.manufacturerAndSupplier && n.description && n.dateAndPlaceOfDelivery && n.destinationUnit

/-! ### Charcoal (Art. 3b) -/

/-- Art. 3b(1): the charcoal activities (Annex II: HS 4402). -/
inductive CharcoalActivity where
  /-- (a) import into the Union. -/
  | importIntoUnion
  /-- (b) purchase. -/
  | purchase
  /-- (c) transport. -/
  | transport
  /-- (d) financing, insurance and reinsurance of (a) to (c). -/
  | financing
  deriving DecidableEq, Repr

/-- Facts about a consignment of charcoal. -/
structure Charcoal where
  originSomalia : Bool
  locatedInSomalia : Bool := false
  exportedFromSomalia : Bool := false
  /-- Date of export from Somalia, if exported. -/
  exportedOn : Option Date := none

/-- Art. 3b(3): 22 February 2012. -/
def charcoalCutoff : Date := ⟨2012, 2, 22⟩

/-- Art. 3b(3): exported from Somalia before 22 February 2012. -/
def exportedBeforeCutoff (c : Charcoal) : Bool :=
  match c.exportedOn with
  | some d => decide (d < charcoalCutoff)
  | none => false

/-- Art. 3b(1)(a) to (d) and (3). The exception of para. 3 covers purchase and transport only
    (assumption: also the financing of such purchase or transport, since (d) is defined by
    reference to (a) to (c)). -/
def charcoalProhibited (a : CharcoalActivity) (c : Charcoal) : Bool :=
  match a with
  | .importIntoUnion => c.originSomalia || c.exportedFromSomalia
  | .purchase => (c.locatedInSomalia || c.originSomalia) && !exportedBeforeCutoff c
  | .transport => (c.originSomalia || c.exportedFromSomalia) && !exportedBeforeCutoff c
  | .financing => (c.originSomalia || c.exportedFromSomalia || c.locatedInSomalia)
      && !exportedBeforeCutoff c

/-- Art. 3b(3): the pre-2012 exception does not cover the import into the Union. -/
theorem old_charcoal_import_still_banned (c : Charcoal) (h : c.originSomalia = true) :
    charcoalProhibited .importIntoUnion c = true := by
  simp [charcoalProhibited, h]

/-! ### IED components (Art. 3c) -/

/-- Art. 3c(1) and (2): the export of Annex III items to Somalia needs prior authorisation,
    which must be refused if there is sufficient evidence, or a significant risk, of use in the
    manufacture of IEDs in Somalia. -/
def iedExportLawful (authorised evidenceOfIedUse significantRisk : Bool) : Bool :=
  authorised && !evidenceOfIedUse && !significantRisk

/-- Art. 3c(3): the Member State notifies the GFRS and the Sanctions Committee no more than
    15 working days after the transfer (day number of the last day). -/
def iedReportDeadline (hol : List Date) (transfer : Date) : Nat :=
  workingDaysEnd hol transfer 15

/-- Art. 3c(4): the five elements of the notification. -/
structure IedNotification where
  purpose : Bool
  endUser : Bool
  technicalSpecifications : Bool
  quantity : Bool
  storageLocation : Bool

def IedNotification.complete (n : IedNotification) : Bool :=
  n.purpose && n.endUser && n.technicalSpecifications && n.quantity && n.storageLocation

/-- Art. 3c(2): a significant risk alone bars the export, even with an authorisation. -/
theorem ied_risk_bars : iedExportLawful true false true = false := rfl

/-- Art. 3a(3): the pre-arrival or pre-departure declaration states whether the goods are on
    the Common Military List and, if their export is exempted, the particulars of the
    licence. -/
def preDeclarationComplete (statesCmlStatus coveredAndExempt licenceParticulars : Bool) : Bool :=
  statesCmlStatus && (!coveredAndExempt || licenceParticulars)

/-- Art. 8: scope (four factors). -/
abbrev scope := appliesFourFactors

end Somalia147

/-! ## Regulation (EC) No 314/2004: Zimbabwe (arms embargo) -/

namespace Zimbabwe314

/-- Classes of items. -/
inductive Item where
  /-- Art. 2(1): Common Military List goods and technology. -/
  | cml
  /-- Art. 2(1): firearms, parts, essential components and ammunition (Regulation 258/2012). -/
  | firearm
  /-- Art. 3: equipment for internal repression (Annex I), other than explosives. -/
  | repression
  /-- Annex I, point 4: explosive substances and related equipment. -/
  | explosives
  deriving DecidableEq, Repr

/-- Art. 4(1) and 4a: grounds for authorisation; Art. 5: exemption. -/
inductive Ground where
  /-- Art. 4(1)(a)(i): non-lethal military equipment for humanitarian or protective use, or EU
      and UN institution-building programmes. -/
  | nonLethal
  /-- Art. 4(1)(a)(ii): materiel for EU and UN crisis-management operations. -/
  | crisisManagement
  /-- Art. 4(1)(b): Annex I equipment for humanitarian or protective use. -/
  | repressionHumanitarian
  /-- Art. 4a: explosives for civilian use in mining and infrastructure projects. -/
  | civilianMining
  /-- Art. 5: protective clothing temporarily exported for personal use (exemption). -/
  | protectiveClothing
  deriving DecidableEq, Repr

/-- A transaction to a person in Zimbabwe or for use in Zimbabwe. -/
structure Transaction where
  item : Item
  activity : ArmsActivity
  /-- Art. 3(a): the sale of repression equipment is prohibited only if done knowingly and
      intentionally. -/
  knowingAndIntentional : Bool := true
  ground : Option Ground := none
  purposeShown : Bool := true
  authorisedOn : Option Date := none
  activityOn : Date
  /-- Art. 4a(4): date on which the other Member States and the Commission were informed. -/
  msInformedOn : Option Date := none

/-- Arts. 2 and 3: the transaction falls under a prohibition. -/
def prohibited (t : Transaction) : Bool :=
  match t.item, t.activity with
  | .cml, _ | .firearm, _ => true
  | .repression, .sale | .explosives, .sale => t.knowingAndIntentional
  | .repression, .technicalAssistance | .repression, .financing
  | .explosives, .technicalAssistance | .explosives, .financing => true
  | _, _ => false

/-- The ground fits the item. -/
def Ground.fits : Ground → Item → Bool
  | .nonLethal, .cml | .nonLethal, .firearm => true
  | .crisisManagement, .cml | .crisisManagement, .firearm => true
  | .repressionHumanitarian, .repression | .repressionHumanitarian, .explosives => true
  | .civilianMining, .explosives => true
  | .protectiveClothing, _ => true
  | _, _ => false

/-- Art. 4(2): no authorisation for activities that have already taken place. -/
def notRetroactive (t : Transaction) : Bool :=
  match t.authorisedOn with
  | some a => decide (a ≤ t.activityOn)
  | none => false

/-- Arts. 4, 4a and 5: the transaction is lawful. -/
def lawful (t : Transaction) : Bool :=
  !prohibited t ||
    match t.ground with
    | none => false
    | some .protectiveClothing => t.purposeShown
    | some .civilianMining =>
        Ground.fits .civilianMining t.item && t.purposeShown && notRetroactive t
          && calendarNotice 14 t.msInformedOn t.authorisedOn
    | some g => g.fits t.item && t.purposeShown && notRetroactive t

/-- Art. 4(2): an authorisation granted after the activity never covers it. -/
theorem retroactive_authorisation_void (t : Transaction) (hp : prohibited t = true)
    (hg : t.ground = some .nonLethal) {a : Date} (ha : t.authorisedOn = some a)
    (hlate : t.activityOn < a) : lawful t = false := by
  have : ¬ a ≤ t.activityOn := by
    show ¬ a.toDays ≤ t.activityOn.toDays
    have : t.activityOn.toDays < a.toDays := hlate; omega
  simp [lawful, hp, hg, notRetroactive, ha, this]

/-- Art. 3(a): an unknowing sale of repression equipment is not prohibited (unlike the
    technical assistance for it, which is). -/
theorem unknowing_repression_sale :
    prohibited { item := .repression, activity := .sale, knowingAndIntentional := false,
                 activityOn := ⟨2026, 12, 1⟩ } = false ∧
    prohibited { item := .repression, activity := .technicalAssistance,
                 knowingAndIntentional := false, activityOn := ⟨2026, 12, 1⟩ } = true :=
  ⟨rfl, rfl⟩

/-- Art. 4a(4): explosives for mining need two weeks' prior information of the other Member
    States and the Commission. -/
theorem mining_two_weeks (t : Transaction) (hp : prohibited t = true)
    (hg : t.ground = some .civilianMining) {n a : Date} (hn : t.msInformedOn = some n)
    (ha : t.authorisedOn = some a) (h : a.toDays < n.toDays + 14) : lawful t = false := by
  have : ¬ n.toDays + 14 ≤ a.toDays := by omega
  simp [lawful, hp, hg, calendarNotice, hn, ha, this]

/-- Decision 2011/101/CFSP Art. 10(2), as amended by Decision (CFSP) 2026/383: until
    20 February 2027. -/
def applicationEnd : Date := ⟨2027, 2, 20⟩

/-- Since Regulation 2026/384 (Arts. 6, 7 and 9 and Annex III deleted), the Regulation has no
    asset freeze. -/
def hasAssetFreeze : Bool := false

/-- Art. 13: scope. -/
abbrev scope := applies

end Zimbabwe314

/-! ## Regulation (EC) No 1183/2005: Democratic Republic of the Congo -/

namespace DRC1183

/-- Art. 1a, as amended by Regulation 2026/2374: the embargo covers non-governmental entities
    or persons operating in the territory of the DRC, for all listed activities (sale of
    military goods and firearms, technical assistance, brokering, other services, financing). -/
def prohibited (nonGovernmental : Bool) (a : ArmsActivity) : Bool :=
  nonGovernmental && a != .investmentServices

/-- Art. 1b(1), as replaced by Regulation 2026/2374: grounds for authorisation. -/
inductive Ground where
  /-- (a) MONUSCO or the African Union Regional Task Force. -/
  | monusco
  /-- (b) protective clothing temporarily exported for personal use. -/
  | protectiveClothing
  /-- (c) non-lethal military equipment for humanitarian or protective use. -/
  | nonLethal
  /-- (d) other sales approved in advance by the Sanctions Committee. -/
  | committeeApproved
  deriving DecidableEq, Repr

/-- Art. 1b: a transaction is lawful if not prohibited or if authorised on a ground, before the
    activity (Art. 1b(2)), with prior committee approval for point (d). -/
def armsLawful (nonGovernmental : Bool) (a : ArmsActivity) (g : Option Ground)
    (authorisedOn : Option Date) (activityOn : Date) (approvedInAdvance : Bool) : Bool :=
  !prohibited nonGovernmental a ||
    match g, authorisedOn with
    | some g, some d => decide (d ≤ activityOn) && (g != .committeeApproved || approvedInAdvance)
    | _, _ => false

/-- Art. 1a: supplies to the DRC Government are outside the embargo. -/
theorem government_outside (a : ArmsActivity) : prohibited false a = false := by
  simp [prohibited]

/-- Art. 1b(1)(b): unlike Art. 5 of Reg 314/2004 (Zimbabwe), protective clothing needs an
    authorisation. -/
theorem protective_clothing_needs_authorisation (d : Date) :
    armsLawful true .sale (some .protectiveClothing) none d false = false ∧
    Zimbabwe314.lawful { item := .cml, activity := .sale, ground := some .protectiveClothing,
                         activityOn := d } = true := ⟨rfl, rfl⟩

/-- Art. 2a(1): criteria for UN designations (Annex I), points (a) to (l); point (l)
    (obstructing MONUSCO) was added by Regulation 2026/2374 after UNSCR 2825 (2026). -/
inductive UnCriterion where
  | armsEmbargo | foreignArmedGroupLeaders | militiaLeaders | children | humanRights
  | humanitarianObstruction | naturalResources | actingForDesignated | attacksOnUn
  | supportToDesignated | ied | obstructingMonusco
  deriving DecidableEq, Repr

/-- Art. 2b(1): criteria for autonomous designations (Annex Ia), points (a) to (g). -/
inductive CouncilCriterion where
  | obstructingElections | humanRights | sustainingConflict | supportingThoseSustaining
  | incitingViolence | exploitingConflict | associated
  deriving DecidableEq, Repr

/-- The asset freeze rules: Art. 2(3) (humanitarian exemption, UN-type actors, with actors
    determined by the Council for Annex Ia), Art. 3(1) (committee: 4 working days, Annex I
    only), Art. 3(2) (extraordinary: committee approval for Annex I, two weeks' notice for Annex
    Ia), Art. 4 (liens or judgments before 18 April 2005 for Annex I, notified to the
    committee; modern rule for Annex Ia), Art. 4b (humanitarian authorisation, Annex Ia only).
    There is no prior-contract derogation and no diplomatic-account derogation. -/
def rules : FreezeRules where
  humActor := unActors
  humAuth := fun d => d == .council
  basicNoObjection := fun | .un => some 4 | .council => none
  extraordinaryApproval := fun d => d == .un
  extraordinaryNotice := fun | .un => none | .council => some 14
  diplomatic := false
  priorDecision := fun | .un => .beforeDate ⟨2005, 4, 18⟩ | .council => .arbitralBeforeOrUnionAny
  priorDecisionCommittee := fun d => d == .un
  priorContract := none

/-- Art. 4(1)(a)(i): for a UN-listed person, a judgment rendered after 18 April 2005 cannot
    be relied on, even if rendered before the listing. -/
theorem annexI_late_judgment (hol : List Date) (r : Request) (hg : r.ground = .priorDecision)
    (hd : r.designator = .un) {k : DecisionKind} {d : Date} (hdec : r.decision = some ⟨k, d⟩)
    (hlate : (⟨2005, 4, 18⟩ : Date) ≤ d) : permitted hol rules r = false := by
  have : ¬ d < (⟨2005, 4, 18⟩ : Date) := by
    show ¬ d.toDays < Date.toDays ⟨2005, 4, 18⟩
    have : Date.toDays ⟨2005, 4, 18⟩ ≤ d.toDays := hlate; omega
  simp [permitted, conditions, hg, hd, rules, hdec, PriorDecisionRule.qualifies, this]

/-- Art. 3(1): basic needs of an Annex Ia person need no committee step. -/
theorem annexIa_basic_no_committee (hol : List Date) (r : Request) (hg : r.ground = .basicNeeds)
    (hd : r.designator = .council) (hp : r.purposeShown = true) (ha : r.authorised = true) :
    permitted hol rules r = true := by
  simp [permitted, conditions, hg, basicCommittee, rules, hd, hp, ha, Ground.isExemption]

/-- Art. 4b: the humanitarian authorisation is not available for UN-listed persons (Annex I),
    for which only the exemption of Art. 2(3) applies. -/
theorem annexI_no_humanitarian_authorisation (hol : List Date) (r : Request)
    (hg : r.ground = .humanitarianAuth) (hd : r.designator = .un) :
    permitted hol rules r = false := by
  simp [permitted, conditions, hg, rules, hd]

/-- Art. 7b, as replaced by Regulation 2026/2374: circumvention includes dolus eventualis
    (as C-72/11 Afrasiabi had held for "knowingly and intentionally"). -/
abbrev circumvention := circumvents

/-- Art. 7a: there is a no-claims clause. -/
def noClaims : Bool := true

/-- Decision 2010/788/CFSP Art. 9(2): the autonomous measures (Annex Ia) apply until
    12 December 2026 (Decision (CFSP) 2025/2507); the UN measures (Annex I) follow the
    Security Council. -/
def autonomousEnd : Date := ⟨2026, 12, 12⟩

/-- UN designations of 14 July 2026 (recitals of Implementing Regulations 2026/1880 and
    2026/2191): six persons and two entities, as (persons, entities). -/
def unDesignationsJuly2026 : Nat × Nat := (6, 2)

/-- Implementing Regulation 2026/1880: new entries in Annex I (persons 45 and 46, entity 10). -/
def addedToAnnexI : Nat × Nat := (2, 1)

/-- Implementing Regulation 2026/2191: entries moved from Annex Ia (persons 20, 30, 35, 39,
    entity 1) to Annex I (persons 47 to 50, entity 11). A move does not change whether the
    funds are frozen, only which rules apply (`Designator`: committee steps, Art. 4 date, no
    Art. 4b authorisation, no end date). -/
def movedToAnnexI : Nat × Nat := (4, 1)

/-- The two implementing regulations together transpose all the UN designations of
    14 July 2026. -/
theorem july2026_complete :
    addedToAnnexI.1 + movedToAnnexI.1 = unDesignationsJuly2026.1 ∧
    addedToAnnexI.2 + movedToAnnexI.2 = unDesignationsJuly2026.2 := ⟨rfl, rfl⟩

/-- Art. 11, as replaced by Regulation 2026/2374: scope. -/
abbrev scope := applies

end DRC1183

/-! ## Regulation (EU) No 1284/2009: Guinea -/

namespace Guinea1284

/-- The asset freeze rules: Art. 8(1)(a) to (c) without committee; Art. 8(1)(d) two weeks'
    notice; Art. 8a(1) humanitarian exemption (autonomous list, points (a) to (g)); Art. 8a(2)
    and (3) humanitarian authorisation, deemed granted after five working days; Art. 9 liens or
    judgments before the listing, without the "Union decision at any time" rule; no
    prior-contract or diplomatic derogation. -/
def rules : FreezeRules where
  humActor := autonomousActors
  humAuth := fun _ => true
  basicNoObjection := fun _ => none
  extraordinaryApproval := fun _ => false
  extraordinaryNotice := fun _ => some 14
  diplomatic := false
  priorDecision := fun _ => .beforeListing
  priorDecisionCommittee := fun _ => false
  priorContract := none

/-- Art. 6(3): the listing criterion: persons identified by the International Commission of
    Inquiry as responsible for the events of 28 September 2009, and persons associated with
    them, as designated by the Council. -/
def eligible (identifiedByCommission associated : Bool) : Bool :=
  identifiedByCommission || associated

/-- Art. 9(1)(a): a judgment rendered in the Union after the listing cannot be relied on (in
    contrast with Art. 5 of Reg 2023/2147). -/
theorem union_judgment_after_listing (hol : List Date) (r : Request)
    (hg : r.ground = .priorDecision) {d : Date}
    (hdec : r.decision = some ⟨.judicialUnion, d⟩) (hlate : r.listedOn ≤ d) :
    permitted hol rules r = false := by
  have : ¬ d < r.listedOn := by
    show ¬ d.toDays < r.listedOn.toDays
    have : r.listedOn.toDays ≤ d.toDays := hlate; omega
  simp [permitted, conditions, hg, rules, hdec, PriorDecisionRule.qualifies, this]

/-- Art. 8a(3): deemed authorisation (five working days, as in Art. 2a(3) of Reg 269/2014). -/
abbrev humanitarianDeemed := deemedGranted

/-- Art. 15a(4): review at least every 12 months. -/
def reviewMonths : Nat := 12

/-- Decision 2010/638/CFSP Art. 8(2), as amended by Decision (CFSP) 2026/2317. -/
def applicationEnd : Date := ⟨2027, 10, 27⟩

/-- The previous end date. -/
def previousApplicationEnd : Date := ⟨2026, 10, 27⟩

/-- Entries in Annex II after Implementing Regulation 2026/2318 (entries 4 and 5 deleted). -/
def entries : Nat := 3

/-- No no-claims clause. -/
def noClaims : Bool := false

/-- Art. 18: scope. -/
abbrev scope := applies

end Guinea1284

/-! ## Regulation (EU) No 356/2010: Somalia (listed persons) -/

namespace Somalia356

/-- Art. 2(3): the criteria for designation by the Security Council or the Sanctions
    Committee. -/
inductive Criterion where
  /-- (a) threatening peace, security or stability, including sexual and gender-based
      violence, threats to the peace process, threats to the Federal Government or ATMIS. -/
  | threat
  /-- (b) violating the arms embargo or the resale restrictions of UNSCR 2093 (2013). -/
  | armsEmbargo
  /-- (c) obstructing humanitarian assistance. -/
  | humanitarianObstruction
  /-- (d) recruiting or using children. -/
  | children
  /-- (e) targeting civilians. -/
  | civilians
  /-- (f) association with Al-Shabaab. -/
  | alShabaab
  deriving DecidableEq, Repr

/-- The asset freeze rules: Art. 4 humanitarian exemption (UN-type list); Art. 5(1) committee
    no-objection within three working days; Art. 5(2) extraordinary expenses approved by the
    committee; Art. 6 liens or judgments before the designation, notified to the committee; no
    humanitarian authorisation, prior-contract or diplomatic derogation. -/
def rules : FreezeRules where
  humActor := unActors
  humAuth := fun _ => false
  basicNoObjection := fun _ => some 3
  extraordinaryApproval := fun _ => true
  extraordinaryNotice := fun _ => none
  diplomatic := false
  priorDecision := fun _ => .beforeListing
  priorDecisionCommittee := fun _ => true
  priorContract := none

/-- Art. 8(1): technical assistance, financing and investment services related to military
    activities or Common Military List goods, to listed persons. -/
def art8Covers : ArmsActivity → Bool
  | .technicalAssistance | .financing | .investmentServices => true
  | _ => false

/-- Art. 8(1): the prohibition applies only to persons listed in Annex I. -/
def art8Prohibited (recipientListed : Bool) (a : ArmsActivity) : Bool :=
  recipientListed && art8Covers a

/-- Art. 4(2), 2(5), 8(3): no liability without knowledge or reasonable cause to suspect. -/
abbrev liability := liableForAction

/-- Art. 5(1)(b): an authorisation on the third working day after notification is too early. -/
theorem basic_three_days (hol : List Date) (r : Request) {s a : Date}
    (hg : r.ground = .basicNeeds) (hs : r.committeeNotifiedOn = some s)
    (ha : r.authorisedOn = some a) (hlate : a.toDays ≤ workingDaysEnd hol s 3) :
    permitted hol rules r = false :=
  basic_committee_period hol rules r hg rfl hs ha hlate

/-- No no-claims clause. -/
def noClaims : Bool := false

/-- Art. 17: scope. -/
abbrev scope := applies

end Somalia356

/-! ## Regulation (EU) No 224/2014: Central African Republic -/

namespace CAR224

/-- Art. 2, as replaced by Regulation 2025/610: sale of military goods and firearms,
    technical assistance, brokering and financing, to armed groups and associated individuals
    operating in the CAR. The Regulation has no derogation from Art. 2 (Arts. 3 and 4 deleted);
    supplies to the CAR security forces are outside it. -/
def armsProhibited (armedGroup : Bool) (a : ArmsActivity) : Bool :=
  armedGroup && (a == .sale || a == .technicalAssistance || a == .brokering || a == .financing)

/-- Art. 5(3): the criteria (a) to (k). -/
inductive Criterion where
  | peaceStability | armsEmbargo | humanRights | sexualViolence | children | naturalResources
  | humanitarianObstruction | attacksOnMissions | leadersOrSupport | incitement | ihl
  deriving DecidableEq, Repr

/-- The asset freeze rules: Art. 5(4) humanitarian exemption; Art. 6 committee no-objection
    within five working days; Art. 7 extraordinary expenses approved by the committee; Art. 8
    liens or judgments before the listing, notified to the committee; Art. 9 prior-contract
    payments, notified to the committee ten working days in advance. -/
def rules : FreezeRules where
  humActor := unActors
  humAuth := fun _ => false
  basicNoObjection := fun _ => some 5
  extraordinaryApproval := fun _ => true
  extraordinaryNotice := fun _ => none
  diplomatic := false
  priorDecision := fun _ => .beforeListing
  priorDecisionCommittee := fun _ => true
  priorContract := some 10

/-- Art. 9(c): a prior-contract payment authorised before the ten working days have run is
    unlawful. -/
theorem priorContract_ten_days (hol : List Date) (r : Request) {s a : Date}
    (hg : r.ground = .priorContract) (hs : r.committeeNotifiedOn = some s)
    (ha : r.authorisedOn = some a) (hearly : a.toDays < workingDaysEnd hol s 10) :
    permitted hol rules r = false := by
  have : ¬ workingDaysEnd hol s 10 ≤ a.toDays := by omega
  simp [permitted, conditions, hg, rules, notifiedInAdvance, hs, ha, this]

/-- Art. 2: the CAR Government is outside the embargo. -/
theorem government_outside (a : ArmsActivity) : armsProhibited false a = false := by
  simp [armsProhibited]

/-- Art. 14: there is a no-claims clause. -/
def noClaims : Bool := true

/-- Art. 21: scope. -/
abbrev scope := applies

end CAR224

/-! ## Regulation (EU) No 747/2014: Sudan (Darfur) -/

namespace Sudan747

/-- Art. 2: technical assistance, brokering and financing related to arms, to anyone in Sudan
    or for use in Sudan. -/
def armsProhibited (a : ArmsActivity) : Bool :=
  a == .technicalAssistance || a == .brokering || a == .financing

/-- Art. 3(a) to (c): grounds for authorisation; Art. 4: protective clothing (exemption). -/
inductive Ground where
  | nonLethal | crisisManagement | demining | protectiveClothing
  deriving DecidableEq, Repr

/-- Arts. 3 and 4. Art. 3 has no rule against authorising activities already carried out. -/
def armsLawful (a : ArmsActivity) (g : Option Ground) (authorised : Bool) : Bool :=
  !armsProhibited a ||
    match g with
    | some .protectiveClothing => true
    | some _ => authorised
    | none => false

/-- The asset freeze rules: Art. 5(4) humanitarian exemption; Art. 6(1) committee no-objection
    within two working days; Art. 6(2) extraordinary expenses approved by the committee; Art. 7
    liens or judgments before the listing, notified to the committee. -/
def rules : FreezeRules where
  humActor := unActors
  humAuth := fun _ => false
  basicNoObjection := fun _ => some 2
  extraordinaryApproval := fun _ => true
  extraordinaryNotice := fun _ => none
  diplomatic := false
  priorDecision := fun _ => .beforeListing
  priorDecisionCommittee := fun _ => true
  priorContract := none

/-- Art. 5(3): the criteria: impeding the peace process, threatening stability in Darfur and
    the region, violations of international humanitarian or human rights law, violating the
    arms embargo, offensive military overflights, as designated by the Sanctions Committee. -/
inductive Criterion where
  | peaceProcess | stability | violations | armsEmbargo | overflights
  deriving DecidableEq, Repr

/-- Art. 12: there is a no-claims clause. -/
def noClaims : Bool := true

/-- Decision 2014/450/CFSP Art. 8: review at least every 12 months. -/
def reviewMonths : Nat := 12

/-- Art. 19: scope. -/
abbrev scope := applies

end Sudan747

/-! ## Regulation (EU) 2023/2147: Sudan (political transition) -/

namespace Sudan2147

/-- Art. 1a(1): gold exported from Sudan after 15 July 2026 is covered. -/
def goldCutoff : Date := ⟨2026, 7, 15⟩

/-- Art. 1a(1) to (3): purchase, import or transfer (and related services and financing) of
    gold of Annex III (CN 7108, 7112 91, ex 7118 90) originating in Sudan and exported from Sudan
    after 15 July 2026, except gold for the official purposes of diplomatic missions, consular
    posts or international organisations in Sudan. -/
def goldProhibited (originSudan : Bool) (exportedOn : Date) (diplomaticUse : Bool) : Bool :=
  originSudan && decide (goldCutoff < exportedOn) && !diplomaticUse

/-- Art. 1a(1): gold exported on 15 July 2026 itself is not covered ("after"). -/
theorem gold_on_cutoff_not_covered : goldProhibited true goldCutoff false = false := by
  decide

/-- Art. 1b(4): contracts concluded before 15 July 2026, executed until 16 January 2027. -/
def windDownContractBefore : Date := ⟨2026, 7, 15⟩
def windDownUntil : Date := ⟨2027, 1, 16⟩

/-- Annex IV goods. -/
inductive MiningGood where
  /-- CN 2805 40. -/
  | mercury
  /-- CN 2837 11. -/
  | sodiumCyanide
  deriving DecidableEq, Repr

/-- Art. 1b(1) to (4): the export to Sudan (and related services and financing) of Annex IV
    goods is prohibited, except for humanitarian purposes, health emergencies, prevention of
    serious harm to health, safety or the environment, or natural disasters (para. 3), and, for
    sodium cyanide only, the execution until 16 January 2027 of contracts concluded before
    15 July 2026 (para. 4). -/
def miningExportProhibited (g : MiningGood) (humanitarian : Bool) (contractOn : Option Date)
    (executedOn : Date) : Bool :=
  !humanitarian &&
    !(g == .sodiumCyanide &&
      match contractOn with
      | some c => decide (c < windDownContractBefore) && decide (executedOn ≤ windDownUntil)
      | none => false)

/-- Art. 1b(4): the wind-down does not cover mercury. -/
theorem mercury_no_wind_down (c e : Date) :
    miningExportProhibited .mercury false (some c) e = true := by
  simp [miningExportProhibited]

/-- Art. 1b(4): execution after 16 January 2027 is prohibited even under an old contract. -/
theorem cyanide_after_wind_down :
    miningExportProhibited .sodiumCyanide false (some ⟨2026, 3, 1⟩) ⟨2027, 1, 17⟩ = true := by
  decide

/-- Art. 2(3): criteria (a) to (e). -/
inductive Criterion where
  | peaceStability | politicalTransition | humanitarianObstruction | humanRights | associated
  deriving DecidableEq, Repr

/-- The asset freeze rules: Art. 3(1)(a) to (c) without committee; Art. 3(1)(d) two weeks'
    notice; Art. 3(1)(e) diplomatic accounts; Art. 4(1) humanitarian exemption (autonomous list,
    (a) to (g)); Art. 4(2) and (3) humanitarian authorisation deemed granted after five working
    days; Art. 5 arbitral decisions before listing, Union decisions at any time; Art. 6
    prior-contract payments without committee notice. -/
def rules : FreezeRules where
  humActor := autonomousActors
  humAuth := fun _ => true
  basicNoObjection := fun _ => none
  extraordinaryApproval := fun _ => false
  extraordinaryNotice := fun _ => some 14
  diplomatic := true
  priorDecision := fun _ => .arbitralBeforeOrUnionAny
  priorDecisionCommittee := fun _ => false
  priorContract := some 0

/-- Art. 5(1)(a): a judgment rendered in the Union after the listing may be relied on (in
    contrast with Art. 9 of Reg 1284/2009). -/
theorem union_judgment_after_listing (hol : List Date) (r : Request)
    (hg : r.ground = .priorDecision) {d : Date}
    (hdec : r.decision = some ⟨.judicialUnion, d⟩) (ha : r.authorised = true)
    (hl : r.limitedToClaims = true) (hb : r.benefitsListed = false)
    (hp : r.publicPolicyOk = true) : permitted hol rules r = true := by
  simp [permitted, conditions, hg, rules, hdec, PriorDecisionRule.qualifies, ha, hl, hb, hp,
    Ground.isExemption]

/-- Art. 9(2)(a): listed persons report their assets within six weeks of listing (last day). -/
def listedReportDeadline (hol : List Date) (listedOn : Date) : Nat :=
  periodEnd hol listedOn (.weeks 6)

/-- Art. 9(3): failure to report in time is participation in circumvention. -/
def failureToReport (hol : List Date) (listedOn : Date) (reportedOn : Option Date)
    (today : Date) : Bool :=
  match reportedOn with
  | some r => decide (listedReportDeadline hol listedOn < r.toDays)
  | none => decide (listedReportDeadline hol listedOn < today.toDays)

/-- Art. 9(2)(a): the reporting period is at least 42 days. -/
theorem listedReportDeadline_ge (hol : List Date) (listedOn : Date) :
    listedOn.toDays + 42 ≤ listedReportDeadline hol listedOn := by
  have := lastDay_le_periodEnd hol listedOn (.weeks 6)
  simp only [Period.lastDay] at this
  simp only [listedReportDeadline]; omega

/-- Art. 9(1): the anti-circumvention clause covers "the measures referred to in Article 2"
    only, so it does not extend to the gold and mining goods prohibitions of Arts. 1a and 1b
    (inserted by Regulation 2026/1724 without amending Art. 9). -/
def circumventionCovers (article : Nat) : Bool := article == 2

/-- Art. 3(2), 5(2), 6(2): authorisations are notified to the other Member States and the
    Commission within two weeks; Art. 4(3): within four weeks. -/
def informWeeks : Ground → Nat
  | .humanitarianAuth | .humanitarianActor => 4
  | _ => 2

/-- Art. 11: there is a no-claims clause. -/
def noClaims : Bool := true

/-- Art. 13(4): review at least every 12 months. -/
def reviewMonths : Nat := 12

/-- Decision (CFSP) 2023/2135 Art. 9(1). -/
def applicationEnd : Date := ⟨2027, 10, 10⟩

/-- Art. 19: scope. -/
abbrev scope := applies

end Sudan2147

/-! ## Comparisons across regimes -/

/-- The UN-type humanitarian exemption does not cover Member State agencies; the autonomous
    one (Guinea, Sudan 2023/2147) does. -/
theorem ms_agency_coverage :
    DRC1183.rules.humActor .msAgency = false ∧ Guinea1284.rules.humActor .msAgency = true ∧
    Sudan2147.rules.humActor .msAgency = true ∧ CAR224.rules.humActor .msAgency = false :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- The Sanctions Committee no-objection periods for basic expenses, in working days: Sudan
    (Darfur) 2, Somalia 3, DR Congo (Annex I) 4, CAR 5. -/
theorem committee_periods :
    Sudan747.rules.basicNoObjection .un = some 2 ∧ Somalia356.rules.basicNoObjection .un = some 3 ∧
    DRC1183.rules.basicNoObjection .un = some 4 ∧ CAR224.rules.basicNoObjection .un = some 5 :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Only the CAR and Sudan 2023/2147 regimes allow releases for prior-contract payments. -/
theorem priorContract_availability :
    CAR224.rules.priorContract = some 10 ∧ Sudan2147.rules.priorContract = some 0 ∧
    DRC1183.rules.priorContract = none ∧ Guinea1284.rules.priorContract = none ∧
    Somalia356.rules.priorContract = none ∧ Sudan747.rules.priorContract = none :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-! ### Art. 22 of 32014R0224: entry into force -/

/-- Art. 22 of 32014R0224: publication in the Official Journal on 11 March 2014. -/
def art22Publication : EuLaw.Time.Date := ⟨2014, 3, 11⟩

/-- Art. 22 of 32014R0224: entry into force on the day of its publication, that is 11 March 2014. -/
def art22EntryIntoForce : EuLaw.Time.Date := ⟨2014, 3, 11⟩

/-! ### Art. 21 of 32014R0747: entry into force -/

/-- Art. 21 of 32014R0747: publication in the Official Journal on 11 July 2014. -/
def art21Publication : EuLaw.Time.Date := ⟨2014, 7, 11⟩

/-- Art. 21 of 32014R0747: entry into force on the day of its publication, that is 11 July 2014. -/
def art21EntryIntoForce : EuLaw.Time.Date := ⟨2014, 7, 11⟩

/-! ### Art. 19 of 32009R1284: entry into force -/

/-- Art. 19 of 32009R1284: publication in the Official Journal on 23 December 2009. -/
def art19Publication : EuLaw.Time.Date := ⟨2009, 12, 23⟩

/-- Art. 19 of 32009R1284: entry into force on the day of its publication, that is 23 December 2009. -/
def art19EntryIntoForce : EuLaw.Time.Date := ⟨2009, 12, 23⟩

/-! ### Art. 14 of 32004R0314: entry into force -/

/-- Art. 14 of 32004R0314: entry into force on 21 February 2004, that is 21 February 2004. -/
def art14EntryIntoForce : EuLaw.Time.Date := ⟨2004, 2, 21⟩

/-! ### Art. 18 of 32010R0356: entry into force -/

/-- Art. 18 of 32010R0356: publication in the Official Journal on 27 April 2010. -/
def art18Publication : EuLaw.Time.Date := ⟨2010, 4, 27⟩

/-- Art. 18 of 32010R0356: entry into force on the day following its publication, that is 28 April 2010. -/
def art18EntryIntoForce : EuLaw.Time.Date := ⟨2010, 4, 28⟩

/-! ### Art. 9 of 32003R0147: entry into force -/

/-- Art. 9 of 32003R0147: publication in the Official Journal on 29 January 2003. -/
def art9Publication : EuLaw.Time.Date := ⟨2003, 1, 29⟩

/-- Art. 9 of 32003R0147: entry into force on the day following its publication, that is 30 January 2003. -/
def art9EntryIntoForce : EuLaw.Time.Date := ⟨2003, 1, 30⟩

/-! ### Art. 18 of 32014R0269: entry into force -/

/-- Art. 18 of 32014R0269: publication in the Official Journal on 17 March 2014. -/
def art18FinalPublication : EuLaw.Time.Date := ⟨2014, 3, 17⟩

/-- Art. 18 of 32014R0269: entry into force on the day of its publication, that is 17 March 2014. -/
def art18FinalEntryIntoForce : EuLaw.Time.Date := ⟨2014, 3, 17⟩

/-! ### Art. 12 of 32005R1183: entry into force -/

/-- Art. 12 of 32005R1183: publication in the Official Journal on 23 July 2005. -/
def art12Publication : EuLaw.Time.Date := ⟨2005, 7, 23⟩

/-- Art. 12 of 32005R1183: entry into force on the day of its publication, that is 23 July 2005. -/
def art12EntryIntoForce : EuLaw.Time.Date := ⟨2005, 7, 23⟩

end EuLaw.Sanctions.AfricaA

import EuLawLean.Sanctions.AssetFreeze

/-!
# Counter-terrorism sanctions regimes

Five Council Regulations, with two implementing acts of the first, modelled on one shared
skeleton (asset freeze, derogations and exemptions, listing, review, no-claims, scope):

* Council Regulation (EC) No 2580/2001 of 27 December 2001 on specific restrictive measures
  directed against certain persons and entities with a view to combating terrorism
  (<https://eur-lex.europa.eu/eli/reg/2001/2580/oj>), the autonomous EU terrorist list.
  Consolidated version 02001R2580-20260227 (after Council Regulation (EU) 2026/456 of
  26 February 2026, M16, which replaced Arts. 1 to 10 and the Annexes). Not yet consolidated:
  Council Implementing Regulation (EU) 2026/1878 of 30 July 2026 (Art. 7: new list in Annex II,
  13 natural persons and 23 groups and entities, in force 31 July 2026) and Council Implementing
  Regulation (EU) 2026/2616 of 23 November 2026 (first entry in Annex III, in force on
  publication, 23 November 2026). CFSP basis: Council Decision (CFSP) 2026/455, which repealed
  Arts. 2, 3 and 3a of Common Position 2001/931/CFSP and added a travel ban (Art. 3 of the
  Decision, a Member State measure not in the Regulation).
* Council Implementing Regulation (EU) 2016/1127 of 12 July 2016
  (<https://eur-lex.europa.eu/eli/reg_impl/2016/1127/oj>) and Council Implementing Regulation
  (EU) 2023/2765 of 7 December 2023 (<https://eur-lex.europa.eu/eli/reg_impl/2023/2765/oj>),
  two former Art. 2(3) list acts of Regulation 2580/2001, both spent (see `ListAct`).
* Council Regulation (EC) No 881/2002 of 27 May 2002 (<https://eur-lex.europa.eu/eli/reg/2002/881/oj>),
  ISIL (Da'esh) and Al-Qaida, implementing the UN 1267 list. Consolidated version
  02002R0881-20261105 (364th amendment, Commission Implementing Regulation (EU) 2026/2490).
* Council Regulation (EU) 2016/1686 of 20 September 2016 (<https://eur-lex.europa.eu/eli/reg/2016/1686/oj>),
  additional autonomous ISIL (Da'esh) and Al-Qaeda measures. Consolidated version
  02016R1686-20251124 (after Council Regulation (EU) 2025/2397, which added Art. 4(5)).
  CFSP basis: Decision (CFSP) 2016/1693, consolidated 02016D1693-20261028; its Art. 6(6), as
  amended by Decision (CFSP) 2026/2378, applies the autonomous measures until 31 October 2027.
* Council Regulation (EU) 2024/386 of 19 January 2024 (<https://eur-lex.europa.eu/eli/reg/2024/386/oj>),
  Hamas and Palestinian Islamic Jihad. Consolidated version 02024R0386-20260528 (after Council
  Regulation (EU) 2026/1175, which retitled the act and added Art. 2(4) and (5), Politburo
  members). Not yet consolidated: Council Implementing Regulation (EU) 2026/2568 of
  16 November 2026 (one person and one entity added to Annex I). CFSP basis: Decision (CFSP)
  2024/385, consolidated 02024D0385-20260528, which applies until 20 January 2027 (Art. 9).
* Council Regulation (EU) No 753/2011 of 1 August 2011 (<https://eur-lex.europa.eu/eli/reg/2011/753/oj>),
  Taliban (UN 1988 list). Consolidated version 02011R0753-20260924 (after Council Implementing
  Regulation (EU) 2026/2138, Art. 11(4) delisting).

All texts retrieved from CELLAR on 11 December 2026; no later amendment was found.

## What is modelled

* The freeze and the prohibition on making funds available, with ownership and control taken
  from `EuLaw.Sanctions.Ownership` (Art. 2(1) of each Regulation covers funds "owned, held or
  controlled" by listed persons; Regulation 2580/2001 Art. 1(k), (l) now defines owning and
  controlling in the same words as Regulation 269/2014 Art. 1(i), (j)).
* Regulation 881/2002: Annex Ia (Art. 2(3a)) is frozen (Art. 2(1)) but not covered by the
  prohibition on making available (Art. 2(2) names Annex I only); Art. 2(2a) (ransoms, hosting,
  travel, oil).
* Every derogation and exemption of each Regulation, with its conditions: prior notification of
  extraordinary expenses (two weeks, Regs 2580/2001 and 2024/386, none in 2016/1686), the UN
  Sanctions Committee steps (no objection within three working days, approval, assurances and
  30 days for Annex Ia), the humanitarian exemptions (actors (a) to (g), sunset of 22 February
  2027 in Reg 2580/2001 Art. 6(6), Afghanistan-wide exemption of Reg 753/2011 Art. 3(4)), the
  humanitarian authorisation with deemed grant after five working days (reusing
  `Reg269.deemedGranted`), and the deadlines to inform the other Member States.
* Listing criteria: competent-authority decisions (Reg 2580/2001 Art. 2(3) to (5), with
  C-599/14 P LTTE and C-79/15 P Hamas), Annex III associates, Reg 2016/1686 Art. 3, Reg 2024/386
  Art. 2(3) to (5), Reg 753/2011 Art. 4, UN designation for Reg 881/2002.
* Listing procedure and review: communication, observations, review (Art. 7 of 2580/2001,
  Arts. 7a and 7c of 881/2002, Art. 4 of 2016/1686, Art. 13 of 2024/386, Art. 11 of 753/2011);
  review intervals and end dates; judicial review of UN listings after Kadi (C-402/05 P and
  C-415/05 P, C-584/10 P Kadi II); the UN delisting channels (Ombudsperson for 1267, Focal
  Point for 1988) as background, with their voting rules.
* Military-related service bans (881/2002 Art. 3, 2016/1686 Art. 9, 753/2011 Art. 2), no-claims
  clauses, reporting, circumvention and liability (reusing `Reg269`), scope.

Not modelled: the names in the Annexes (only counts and dates of list acts), the travel ban of
Decision (CFSP) 2026/455 Art. 3 and Decision 2016/1693 (Member State measures), penalties
(Member State law), data protection articles.
-/

namespace EuLaw.Sanctions.Terrorism

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Sanctions

/-! ## The regimes -/

/-- The five Regulations. -/
inductive Regime where
  /-- Reg 2580/2001: EU autonomous terrorist list (Annexes II and III). -/
  | eu2580
  /-- Reg 881/2002: UN ISIL (Da'esh) and Al-Qaida list (Annexes I and Ia). -/
  | un881
  /-- Reg 2016/1686: EU autonomous ISIL (Da'esh) and Al-Qaeda list (Annex I). -/
  | isil1686
  /-- Reg 2024/386: Hamas and Palestinian Islamic Jihad (Annex I). -/
  | hamas386
  /-- Reg 753/2011: UN 1988 Taliban list (Annex I). -/
  | taliban753
  deriving DecidableEq, Repr

/-- Whether the list implements a UN Security Council list. -/
def Regime.unBased : Regime → Bool
  | .un881 | .taliban753 => true
  | _ => false

/-- The institution that amends the list of names. -/
inductive Body where
  | council
  | commission
  deriving DecidableEq, Repr

/-- Reg 2580/2001 Art. 7(1); Reg 881/2002 Art. 7(1)(a) and 7a(1) (the Commission, with the
    committee of Art. 7b); Reg 2016/1686 Art. 4(1); Reg 2024/386 Art. 13(1); Reg 753/2011
    Art. 11(1). -/
def Regime.listingBody : Regime → Body
  | .un881 => .commission
  | _ => .council

/-- The annexes of names. -/
inductive Annex where
  /-- Annex I of 881/2002, 2016/1686, 2024/386, 753/2011. -/
  | annexI
  /-- Annex Ia of 881/2002 (Art. 2(3a)). -/
  | annexIa
  /-- Annex II of 2580/2001 (Art. 2(3)): persons involved in terrorist acts. -/
  | annexII
  /-- Annex III of 2580/2001 (Art. 2(6)): associates. -/
  | annexIII
  deriving DecidableEq, Repr

/-- Art. 2(1) of each Regulation (Art. 3(1) of 753/2011): annexes whose persons' funds are
    frozen. Reg 2580/2001: Annexes II and III; Reg 881/2002: Annexes I and Ia. -/
def freezeAnnex : Regime → Annex → Bool
  | .eu2580, .annexII | .eu2580, .annexIII => true
  | .un881, .annexI | .un881, .annexIa => true
  | .isil1686, .annexI | .hamas386, .annexI | .taliban753, .annexI => true
  | _, _ => false

/-- Art. 2(2) of each Regulation (Art. 3(2) of 753/2011): annexes covered by the prohibition on
    making funds available. Reg 881/2002 Art. 2(2) names Annex I only. -/
def makingAvailableAnnex : Regime → Annex → Bool
  | .un881, .annexIa => false
  | r, a => freezeAnnex r a

/-- The annexes of each Regulation, for searching. -/
def annexes : List Annex := [.annexI, .annexIa, .annexII, .annexIII]

/-- The ownership network of a regime: the "listed" persons are those in a freeze annex. -/
def network (r : Regime) (inAnnex : Annex → Nat → Bool) (hs : List Ownership.Holding)
    (cs : List Ownership.ControlLink) : Ownership.Network :=
  { listed := fun x => annexes.any (fun a => freezeAnnex r a && inAnnex a x)
    holdings := hs, controls := cs }

/-- Art. 2(1): the funds of `e` are frozen: `e` is in a freeze annex, or owned or controlled,
    directly or indirectly, by such persons. -/
def frozen (r : Regime) (inAnnex : Annex → Nat → Bool) (hs : List Ownership.Holding)
    (cs : List Ownership.ControlLink) (e : Nat) : Bool :=
  Ownership.frozen (network r inAnnex hs cs) e

/-- Art. 2(2): making funds available directly to `e` is prohibited: `e` is in an annex
    covered by the prohibition. (Indirect making available through an owned or controlled
    entity is `Ownership.makingAvailableProhibited`.) -/
def makingAvailableProhibited (r : Regime) (inAnnex : Annex → Nat → Bool) (e : Nat) : Bool :=
  annexes.any (fun a => makingAvailableAnnex r a && inAnnex a e)

/-- Reg 881/2002 Art. 2(1) and (2): a person only in Annex Ia has its funds frozen but the
    prohibition on making funds available does not reach it. -/
theorem annexIa_frozen_not_making_available (e : Nat) :
    let inAnnex : Annex → Nat → Bool := fun a x => a == .annexIa && x == e
    frozen .un881 inAnnex [] [] e = true ∧
      makingAvailableProhibited .un881 inAnnex e = false := by
  refine ⟨?_, ?_⟩
  · apply Ownership.listed_frozen
    simp [network, annexes, freezeAnnex]
  · simp [makingAvailableProhibited, annexes, makingAvailableAnnex, freezeAnnex]

/-- Every person covered by the prohibition on making available is also frozen. -/
theorem makingAvailable_implies_frozen (r : Regime) (inAnnex : Annex → Nat → Bool)
    (hs : List Ownership.Holding) (cs : List Ownership.ControlLink) (e : Nat)
    (h : makingAvailableProhibited r inAnnex e = true) : frozen r inAnnex hs cs e = true := by
  apply Ownership.listed_frozen
  simp only [makingAvailableProhibited, List.any_eq_true, Bool.and_eq_true] at h
  obtain ⟨a, ha, hm, hi⟩ := h
  simp only [network, List.any_eq_true, Bool.and_eq_true]
  refine ⟨a, ha, ?_, hi⟩
  cases r <;> cases a <;> simp_all [makingAvailableAnnex, freezeAnnex]

/-- Reg 881/2002 Art. 2(2a): kinds of payment expressly within the prohibition. -/
inductive PaymentKind where
  | ordinary
  | internetHosting
  /-- Ransoms, "regardless of how or by whom the ransom is paid". -/
  | ransom
  /-- Travel, transportation and lodging of listed natural persons. -/
  | travel
  /-- Trade in oil, refined oil products, modular refineries, other natural resources. -/
  | oilTrade
  deriving DecidableEq, Repr

/-- Art. 2(2) with 2(2a) of 881/2002: a payment of any of these kinds to an Annex I person is
    prohibited; the listed kinds are illustrations ("includes, but is not limited to"). -/
def paymentProhibited (r : Regime) (inAnnex : Annex → Nat → Bool) (recipient : Nat)
    (_kind : PaymentKind) : Bool :=
  makingAvailableProhibited r inAnnex recipient

/-- Art. 2(2a) of 881/2002: a ransom to an Annex I person is prohibited, whoever pays it. -/
theorem ransom_prohibited (inAnnex : Annex → Nat → Bool) (e : Nat)
    (h : inAnnex .annexI e = true) : paymentProhibited .un881 inAnnex e .ransom = true := by
  simp [paymentProhibited, makingAvailableProhibited, annexes, makingAvailableAnnex,
    freezeAnnex, h]

/-! ## Derogations and exemptions -/

/-- Grounds for releasing frozen funds or making funds available. -/
inductive Ground where
  /-- Basic needs or basic expenses: 2580 Art. 2a(1)(a); 881 Art. 2a(1)(a)(i); 1686 Art. 5(a);
      386 Art. 3(1)(a); 753 Art. 5(1)(a). -/
  | basicNeeds
  /-- Legal fees: 2580 Art. 2a(1)(b); 881 Art. 2a(1)(a)(ii); 1686 Art. 5(b); 386 Art. 3(1)(b);
      753 Art. 5(1)(b). -/
  | legalFees
  /-- Holding fees: 2580 Art. 2a(1)(c); 881 Art. 2a(1)(a)(iii); 1686 Art. 5(c);
      386 Art. 3(1)(c); 753 Art. 5(1)(c). -/
  | holdingFees
  /-- Extraordinary expenses: 2580 Art. 2a(1)(d); 881 Art. 2a(1)(a)(iv); 1686 Art. 5(d);
      386 Art. 3(1)(d); 753 Art. 5(2). -/
  | extraordinaryExpenses
  /-- Diplomatic and consular missions, international organisations: 2580 Art. 2a(1)(e);
      386 Art. 3(1)(e). -/
  | diplomatic
  /-- Prior judicial, administrative or arbitral decision: 2580 Art. 2b; 1686 Art. 6;
      386 Art. 5. -/
  | priorDecision
  /-- Payment due under a prior contract: 2580 Art. 2c; 1686 Art. 7; 386 Art. 6. -/
  | priorContract
  /-- Humanitarian authorisation: 2580 Art. 6(2); 386 Art. 4(2). -/
  | humanitarianAuthorisation
  /-- Funds frozen because of the Annex I listing of a person now in Annex Ia:
      881 Art. 2a(1)(a)(v). -/
  | annexIaRelease
  /-- Humanitarian exemption: 2580 Art. 6(1); 881 Art. 2(5); 1686 Art. 2(3); 386 Art. 4(1);
      753 Art. 3(4). -/
  | humanitarianActor
  /-- Crediting of frozen accounts with incoming transfers: 2580 Art. 5(1); 881 Art. 2b;
      1686 Art. 8; 386 Art. 7(1); 753 Art. 6(2). -/
  | crediting
  /-- Interest and earnings added to frozen accounts: 2580 Art. 5(2)(a); 881 Art. 2a(4)(a);
      386 Art. 7(2)(a); 753 Art. 6(1)(a). -/
  | earnings
  /-- Payments under prior contracts added to frozen accounts: 2580 Art. 5(2)(b);
      881 Art. 2a(4)(b); 386 Art. 7(2)(b); 753 Art. 6(1)(b). -/
  | priorObligationAddition
  /-- Payments under decisions added to frozen accounts: 2580 Art. 5(2)(c); 386 Art. 7(2)(c). -/
  | decisionPaymentAddition
  deriving DecidableEq, Repr

/-- Which grounds each Regulation provides. -/
def Ground.available : Regime → Ground → Bool
  | .eu2580, g => g != .annexIaRelease
  | .hamas386, g => g != .annexIaRelease
  | .un881, g => g ∈ [.basicNeeds, .legalFees, .holdingFees, .extraordinaryExpenses,
      .annexIaRelease, .humanitarianActor, .crediting, .earnings, .priorObligationAddition]
  | .isil1686, g => g ∈ [.basicNeeds, .legalFees, .holdingFees, .extraordinaryExpenses,
      .priorDecision, .priorContract, .humanitarianActor, .crediting]
  | .taliban753, g => g ∈ [.basicNeeds, .legalFees, .holdingFees, .extraordinaryExpenses,
      .humanitarianActor, .crediting, .earnings, .priorObligationAddition]

/-- Grounds that apply by law; the others need a decision of the competent authority (for
    881/2002 Art. 2a(1), a "determination" upon request, treated as an authorisation). -/
def Ground.isExemption : Ground → Bool
  | .humanitarianActor | .crediting | .earnings | .priorObligationAddition
  | .decisionPaymentAddition => true
  | _ => false

/-- Humanitarian actors named in the exemptions. -/
inductive Actor where
  /-- (a) the UN, its programmes, funds, agencies and related organisations. -/
  | un
  /-- (b) international organisations. -/
  | internationalOrg
  /-- (c) humanitarian organisations with UN General Assembly observer status, and members. -/
  | gaObserver
  /-- (d) NGOs funded bilaterally or multilaterally in UN response plans, appeals or clusters. -/
  | ngoInUnPlan
  /-- 2580 Art. 6(1)(e), 386 Art. 4(1)(e): Humanitarian Partnership Certificate holders or
      organisations certified by a Member State. -/
  | certified
  /-- 2580 Art. 6(1)(f), 386 Art. 4(1)(f): Member States' specialised agencies. -/
  | memberStateAgency
  /-- Employees, grantees, subsidiaries or implementing partners of the above, in that
      capacity. -/
  | implementingPartner
  /-- 881 Art. 2(5)(f): actors determined by the Sanctions Committee; 1686 Art. 2(3)(f): by
      the Council. -/
  | designatedOther
  /-- Any other actor. -/
  | other
  deriving DecidableEq, Repr

/-- The actors covered by each humanitarian exemption. Reg 753/2011 Art. 3(4) names no actor
    (it follows UNSCR 2615 (2021)): every actor is covered, for activities in Afghanistan. -/
def actorCovered : Regime → Actor → Bool
  | .eu2580, a | .hamas386, a => a ∈ [.un, .internationalOrg, .gaObserver, .ngoInUnPlan,
      .certified, .memberStateAgency, .implementingPartner]
  | .un881, a | .isil1686, a => a ∈ [.un, .internationalOrg, .gaObserver, .ngoInUnPlan,
      .implementingPartner, .designatedOther]
  | .taliban753, _ => true

/-- Reg 2580/2001 Art. 6(6): "Paragraph 1 shall apply until 22 February 2027". -/
def humanitarianSunset2580 : Date := ⟨2027, 2, 22⟩

/-- The steps before the UN Sanctions Committee (881/2002 Art. 2a(1)(b); 753/2011 Art. 5(1),
    (2)). -/
inductive CommitteeStep where
  | none
  /-- Notification, and no objection within three working days. -/
  | noObjection3WorkingDays
  /-- Notification and approval. -/
  | approval
  /-- 881 Art. 2a(1)(b)(iii): assurances that the funds will not go to Annex I persons or be
      used for terrorist purposes, and no objection by any member within 30 days. -/
  | assurances30Days
  deriving DecidableEq, Repr

/-- The Committee step of each ground. -/
def committeeStep : Regime → Ground → CommitteeStep
  | .un881, .basicNeeds | .un881, .legalFees | .un881, .holdingFees
  | .taliban753, .basicNeeds | .taliban753, .legalFees | .taliban753, .holdingFees =>
      .noObjection3WorkingDays
  | .un881, .extraordinaryExpenses | .taliban753, .extraordinaryExpenses => .approval
  | .un881, .annexIaRelease => .assurances30Days
  | _, _ => .none

/-- 2580 Art. 2a(1)(d) and 386 Art. 3(1)(d): the extraordinary-expenses authorisation needs a
    notification to the other Member States and the Commission at least two weeks before.
    Reg 2016/1686 Art. 5(d) has no such condition. -/
def needsPriorNotification : Regime → Ground → Bool
  | .eu2580, .extraordinaryExpenses | .hamas386, .extraordinaryExpenses => true
  | _, _ => false

/-- A request to release frozen funds, or to make funds available. -/
structure Request where
  regime : Regime
  ground : Ground
  /-- Date of listing of the person concerned. -/
  listedOn : Date
  /-- Date of the release or making available. -/
  on : Date
  authorised : Bool := false
  authorisedOn : Option Date := none
  /-- Prior notification to the other Member States and the Commission. -/
  notifiedOn : Option Date := none
  /-- Notification to the UN Sanctions Committee. -/
  committeeNotifiedOn : Option Date := none
  /-- Objection by the Committee (or by one of its members, for Annex Ia). -/
  committeeObjectedOn : Option Date := none
  committeeApproved : Bool := false
  /-- 881 Art. 2a(1)(b)(iii): assurances given to the Committee. -/
  assurancesGiven : Bool := false
  decision : Option Reg269.Decision := none
  benefitsListed : Bool := false
  publicPolicyOk : Bool := true
  limitedToClaims : Bool := true
  contractOn : Option Date := none
  /-- Additions to frozen accounts are themselves frozen. -/
  proceedsFrozen : Bool := true
  /-- The purpose required by the ground has been shown. -/
  purposeShown : Bool := true
  actor : Actor := .other
  /-- 753 Art. 3(4): the humanitarian activity is in Afghanistan. -/
  inAfghanistan : Bool := false

/-- 881 Art. 2a(1)(b) and 753 Art. 5(1), (2): the Committee step is complete before the
    authorisation. The three working days are counted with `addWorkingDays` (Committee working
    days modelled by the holiday list `hol`); the 30 days are calendar days (assumption). The
    authorisation must come after the objection period has run. -/
def committeeCleared (hol : List Date) (r : Request) : Bool :=
  let afterPeriod (endDay : Nat) : Bool :=
    (match r.committeeObjectedOn with
      | none => true
      | some o => decide (endDay < o.toDays)) &&
    (match r.authorisedOn with
      | some a => decide (endDay < a.toDays)
      | none => false)
  match committeeStep r.regime r.ground, r.committeeNotifiedOn with
  | .none, _ => true
  | .approval, some _ => r.committeeApproved
  | .noObjection3WorkingDays, some n => afterPeriod (addWorkingDays hol n.toDays 3)
  | .assurances30Days, some n => r.assurancesGiven && afterPeriod (n.toDays + 30)
  | _, none => false

/-- The prior notification of 2580 Art. 2a(1)(d) and 386 Art. 3(1)(d). -/
def priorNotificationOk (r : Request) : Bool :=
  !needsPriorNotification r.regime r.ground || Reg269.notifiedInTime
    { ground := .extraordinaryExpenses, listedOn := r.listedOn, authorisedOn := r.authorisedOn,
      notifiedOn := r.notifiedOn }

/-- The substantive conditions of the ground, other than the authorisation. -/
def conditions (hol : List Date) (r : Request) : Bool :=
  committeeCleared hol r && priorNotificationOk r &&
  match r.ground with
  | .priorDecision =>
      Reg269.decisionQualifies r.listedOn r.decision && r.limitedToClaims && !r.benefitsListed
        && r.publicPolicyOk
  | .priorContract =>
      (match r.contractOn with | some c => decide (c < r.listedOn) | none => false)
        && !r.benefitsListed
  | .humanitarianActor =>
      actorCovered r.regime r.actor && r.purposeShown
        && (r.regime != .eu2580 || decide (r.on ≤ humanitarianSunset2580))
        && (r.regime != .taliban753 || r.inAfghanistan)
  | .crediting | .earnings | .decisionPaymentAddition => r.proceedsFrozen
  | .priorObligationAddition =>
      r.proceedsFrozen && (match r.contractOn with
        | some c => decide (c < r.listedOn) | none => false)
  | _ => r.purposeShown

/-- The release or making available is lawful. -/
def permitted (hol : List Date) (r : Request) : Bool :=
  r.ground.available r.regime && conditions hol r && (r.ground.isExemption || r.authorised)

/-- A ground the Regulation does not provide never makes a release lawful. -/
theorem unavailable_never_permitted (hol : List Date) (r : Request)
    (h : r.ground.available r.regime = false) : permitted hol r = false := by
  simp [permitted, h]

/-- The diplomatic-mission ground exists only in 2580/2001 and 2024/386. -/
theorem diplomatic_only_2580_386 (r : Regime) (h : Ground.available r .diplomatic = true) :
    r = .eu2580 ∨ r = .hamas386 := by
  cases r <;> simp_all [Ground.available]

/-- Prior decisions and prior contracts are no ground under the UN-based regimes. -/
theorem un_regimes_no_prior_contract (r : Regime) (h : r.unBased = true) :
    Ground.available r .priorContract = false ∧ Ground.available r .priorDecision = false := by
  cases r <;> simp_all [Regime.unBased, Ground.available]

/-- 1686 Art. 5(d): extraordinary expenses without any prior notification, unlike 2580 and
    386. -/
theorem isil_no_prior_notification :
    needsPriorNotification .isil1686 .extraordinaryExpenses = false ∧
      needsPriorNotification .eu2580 .extraordinaryExpenses = true := ⟨rfl, rfl⟩

/-- 881 Art. 2a(1)(b)(i): an objection of the Committee within the three working days
    excludes the release. -/
theorem objection_in_time_blocks (hol : List Date) (r : Request)
    (hs : committeeStep r.regime r.ground = .noObjection3WorkingDays) {n o : Date}
    (hn : r.committeeNotifiedOn = some n) (ho : r.committeeObjectedOn = some o)
    (hin : o.toDays ≤ addWorkingDays hol n.toDays 3) : permitted hol r = false := by
  have : committeeCleared hol r = false := by
    simp only [committeeCleared, hs, hn, ho]
    have : ¬ addWorkingDays hol n.toDays 3 < o.toDays := by omega
    simp [this]
  simp [permitted, conditions, this]

/-- 881 Art. 2a(1)(b)(ii), 753 Art. 5(2): without Committee approval, no release for
    extraordinary expenses. -/
theorem extraordinary_needs_approval (hol : List Date) (r : Request)
    (hr : r.regime = .un881 ∨ r.regime = .taliban753) (hg : r.ground = .extraordinaryExpenses)
    (ha : r.committeeApproved = false) : permitted hol r = false := by
  have hs : committeeStep r.regime r.ground = .approval := by
    rcases hr with h | h <;> simp [committeeStep, h, hg]
  have : committeeCleared hol r = false := by
    unfold committeeCleared
    rw [hs]
    cases r.committeeNotifiedOn <;> simp [ha]
  simp [permitted, conditions, this]

/-- 2580 Art. 6(6): the humanitarian exemption no longer applies after 22 February 2027. -/
theorem humanitarian_2580_sunset (hol : List Date) (r : Request) (hr : r.regime = .eu2580)
    (hg : r.ground = .humanitarianActor) (hd : humanitarianSunset2580 < r.on) :
    permitted hol r = false := by
  have : ¬ r.on ≤ humanitarianSunset2580 := by
    show ¬ r.on.toDays ≤ humanitarianSunset2580.toDays
    have : humanitarianSunset2580.toDays < r.on.toDays := hd
    omega
  simp [permitted, conditions, hr, hg, this]

/-- 753 Art. 3(4): any actor is covered, but only in Afghanistan. -/
theorem taliban_humanitarian_afghanistan_only (hol : List Date) (r : Request)
    (hr : r.regime = .taliban753) (hg : r.ground = .humanitarianActor)
    (ha : r.inAfghanistan = false) : permitted hol r = false := by
  simp [permitted, conditions, hr, hg, ha]

/-- An actor that is neither a UN body nor otherwise named is outside the humanitarian
    exemptions of 2580/2001 and 2024/386 (it needs an Art. 6(2) or 4(2) authorisation). -/
theorem other_actor_outside_2580 : actorCovered .eu2580 .other = false := rfl

/-- The humanitarian authorisation with deemed grant (2580 Art. 6(3), 386 Art. 4(3)) is
    available only in those two Regulations. -/
theorem silence_rule_regimes (r : Regime)
    (h : Ground.available r .humanitarianAuthorisation = true) :
    r = .eu2580 ∨ r = .hamas386 := by
  cases r <;> simp_all [Ground.available]

/-- 2580 Art. 6(3), 386 Art. 4(3): deemed grant after five working days, as in Reg 269/2014
    Art. 2a(3). -/
def deemedGranted (hol : List Date) (receipt : Date) (reaction : Option Date) : Bool :=
  Reg269.deemedGranted hol receipt reaction

/-- Deadline (in weeks) to inform the other Member States and the Commission of an
    authorisation: two weeks (2580 Arts. 2a(2), 2b(2), 2c(2); 386 Arts. 3(2), 5(2), 6(2)),
    four weeks for humanitarian authorisations (2580 Art. 6(4), 386 Art. 4(4)). The other
    Regulations require information "immediately" (881 Art. 8, 1686 Art. 14) or without a
    fixed time (753 Art. 5(3)): `none`. -/
def informDeadlineWeeks : Regime → Ground → Option Nat
  | .eu2580, g | .hamas386, g =>
      if g = .humanitarianAuthorisation then some 4
      else if g.isExemption then none else some 2
  | _, _ => none

/-- 881 Art. 2a(3), 753 Art. 5(4): funds released and transferred within the Union are not
    frozen again. -/
def refreezeAfterRelease (r : Regime) : Bool := !r.unBased

/-! ## Listing criteria -/

/-- 2580 Art. 2(5): judicial authority, or an equivalent authority where judicial
    authorities have no competence. -/
inductive AuthorityKind where
  | judicial
  | equivalent
  deriving DecidableEq, Repr

/-- 2580 Art. 2(4): what the decision concerns. -/
inductive DecisionType where
  | investigation
  | prosecution
  | condemnation
  deriving DecidableEq, Repr

/-- A decision of a competent authority, on which an Annex II listing rests. -/
structure AuthorityDecision where
  kind : AuthorityKind
  type : DecisionType
  /-- Investigation or prosecution based on serious and credible evidence or clues. -/
  seriousCredibleEvidence : Bool
  /-- Judicial authorities are competent in the area (2580 Art. 2(5)). -/
  judicialCompetent : Bool := true
  /-- Authority of a third State. -/
  thirdState : Bool := false
  /-- C-599/14 P Council v LTTE (2017), paras. 24 and 31: for a third-State authority, the
      Council has verified that the rights of defence and effective judicial protection were
      respected. -/
  rightsVerified : Bool := false

/-- 2580 Art. 2(3) to (5): the decision supports an Annex II listing. -/
def AuthorityDecision.qualifies (d : AuthorityDecision) : Bool :=
  (d.kind == .judicial || !d.judicialCompetent)
    && (d.type == .condemnation || d.seriousCredibleEvidence)
    && (!d.thirdState || d.rightsVerified)

/-- 2580 Art. 2(3): Annex II persons commit, attempt, participate in or facilitate terrorist
    acts (Art. 1(i)) and are the subject of a qualifying decision. -/
def annexIIEligible (involved : Bool) (d : AuthorityDecision) : Bool := involved && d.qualifies

/-- Retention on review (Decision (CFSP) 2026/455 Art. 10(1), every six months): the Council
    may keep a person listed on the original national decision only if it relies on updated
    material showing that the risk persists, or on a new decision (C-79/15 P Council v Hamas
    (2017), paras. 32 to 35; C-599/14 P LTTE, paras. 46 to 62). -/
def retainOnReview (originalQualifies newDecision updatedEvidence : Bool) : Bool :=
  newDecision || (originalQualifies && updatedEvidence)

/-- A decision of an authority without judicial character never suffices where judicial
    authorities are competent. -/
theorem administrative_insufficient (d : AuthorityDecision) (h1 : d.kind = .equivalent)
    (h2 : d.judicialCompetent = true) : d.qualifies = false := by
  simp [AuthorityDecision.qualifies, h1, h2]

/-- LTTE: a third-State decision whose procedural guarantees were not verified cannot found a
    listing. -/
theorem third_state_unverified (d : AuthorityDecision) (h1 : d.thirdState = true)
    (h2 : d.rightsVerified = false) : d.qualifies = false := by
  simp [AuthorityDecision.qualifies, h1, h2]

/-- Hamas: the age of the original decision alone does not keep a person listed. -/
theorem stale_decision_not_enough : retainOnReview true false false = false := rfl

/-- 2580 Art. 2(6): Annex III categories. -/
inductive AnnexIIICategory where
  /-- (a) legal persons, groups or entities owned or controlled by Annex II persons. -/
  | ownedControlled
  /-- (b) acting on behalf or at the direction of Annex II persons. -/
  | actingOnBehalf
  /-- (c) leading members of Annex II legal persons, groups or entities. -/
  | leadingMember
  /-- (d) associated: financing (i), planning or perpetrating (ii), training (iii),
      recruitment (iv). -/
  | associated
  deriving DecidableEq, Repr

/-- 2580 Art. 2(6): every Annex III category requires a link with a person in Annex II;
    point (a) applies to legal persons, groups or entities only. -/
def annexIIIEligible (c : AnnexIIICategory) (legalPerson linkToAnnexII : Bool) : Bool :=
  linkToAnnexII && (c != .ownedControlled || legalPerson)

/-- No Annex III listing without a link to an Annex II person. -/
theorem annexIII_needs_annexII (c : AnnexIIICategory) (lp : Bool) :
    annexIIIEligible c lp false = false := by simp [annexIIIEligible]

/-- An entity owned by an Annex II person is frozen under Art. 2(1) even before it is entered
    in Annex III ("owned ... by"). -/
theorem owned_frozen_before_annexIII (a e : Nat) (s : Nat) (hs : 5000 ≤ s) :
    let inAnnex : Annex → Nat → Bool := fun x y => x == .annexII && y == a
    frozen .eu2580 inAnnex [⟨a, e, s⟩] [] e = true := by
  intro inAnnex
  apply Ownership.frozen_of_listed_majority
  simp only [Ownership.heldShare, network, inAnnex, annexes, freezeAnnex]
  simp [Ownership.ownershipThreshold]
  omega

/-- 2016/1686 Art. 3(1), points (a) to (f). -/
inductive IsilCriterion where
  /-- (a) association: financing, planning, trade (oil, cultural property), arms. -/
  | associated
  /-- (b) travelling outside the Union for terrorist purposes. -/
  | travelOutside
  /-- (c) seeking to travel into the Union for those purposes. -/
  | travelInto
  /-- (d) recruiting or otherwise supporting. -/
  | recruiting
  /-- (e) inciting or publicly provoking. -/
  | inciting
  /-- (f) serious human rights abuses outside the Union. -/
  | humanRightsAbuses
  deriving DecidableEq, Repr

/-- 2024/386 Art. 2(3), points (a) to (h), and Art. 2(4) (Politburo members). -/
inductive HamasCriterion where
  | materialSupport
  | financing
  | planningViolentActions
  | arms
  | underminingIsrael
  | ihlViolations
  | inciting
  /-- (h) support to persons engaged in (a) to (g). -/
  | supportingSupporters
  /-- Art. 2(4), added by Regulation 2026/1175. -/
  | politburoMember
  deriving DecidableEq, Repr

/-- 2024/386 Art. 2(3) to (5): a person may be listed on criterion `c`. A Politburo member is
    not included or retained if sufficient information shows that he does not exercise
    influence over Hamas's violent actions (Art. 2(5)). -/
def hamasListable (c : HamasCriterion) (meets noInfluenceShown : Bool) : Bool :=
  meets && (c != .politburoMember || !noInfluenceShown)

/-- Art. 2(5): a Politburo member shown to have no influence over violent actions is not
    listed on membership alone. -/
theorem politburo_rebuttal : hamasListable .politburoMember true true = false := rfl

/-- Art. 2(5) does not limit the other criteria. -/
theorem rebuttal_only_politburo (c : HamasCriterion) (h : c ≠ .politburoMember) :
    hamasListable c true true = true := by
  simp [hamasListable, h]

/-- Date of adoption of UNSC Resolution 1988 (2011), 17 June 2011. -/
def unscr1988Date : Date := ⟨2011, 6, 17⟩

/-- 753/2011 Art. 4(1): (a) on sections A or B of the 1267 Consolidated List immediately
    before the adoption of UNSCR 1988 (2011), or (b) designated by the 1988 Committee. -/
def talibanListable (on1267TalibanSectionsBefore1988 designatedBy1988Committee : Bool) :
    Bool :=
  on1267TalibanSectionsBefore1988 || designatedBy1988Committee

/-- 881/2002 Art. 2(3): Annex I consists of persons designated by the UNSC or the 1267
    Committee as associated with ISIL (Da'esh) or Al-Qaida; the Union does not apply its own
    criteria. -/
def isilUnListable (designatedByUn : Bool) : Bool := designatedByUn

/-! ## Listing procedure, review and duration -/

/-- Review interval for the list, in months: 2580/2001: six months (Decision (CFSP) 2026/455
    Art. 10(1)); 2016/1686: twelve months (Art. 4(4)); 2024/386: twelve months (Art. 13(4)).
    The UN-based lists follow the UN (`none`). -/
def reviewMonths : Regime → Option Nat
  | .eu2580 => some 6
  | .isil1686 | .hamas386 => some 12
  | _ => none

/-- End of application of the CFSP measures given effect by the Regulation: 2016/1686:
    31 October 2027 (Decision 2016/1693 Art. 6(6), as amended by Decision (CFSP) 2026/2378);
    2024/386: 20 January 2027 (Decision (CFSP) 2024/385 Art. 9). Decision (CFSP) 2026/455 and
    the UN-based Decisions have no end date. -/
def applicationEnd : Regime → Option Date
  | .isil1686 => some ⟨2027, 10, 31⟩
  | .hamas386 => some ⟨2027, 1, 20⟩
  | _ => none

/-- The measures apply on `d` (before a renewal). -/
def inForceOn (r : Regime) (d : Date) : Bool :=
  match applicationEnd r with
  | none => true
  | some e => decide (d ≤ e)

/-- The latest date of the next periodic review after a review on `last`. -/
def nextReviewDue (r : Regime) (last : Date) : Option Date :=
  (reviewMonths r).map last.addMonths

/-- The EU terrorist list is reviewed more often than the other autonomous lists. -/
theorem eu_list_reviewed_most_often :
    reviewMonths .eu2580 = some 6 ∧ reviewMonths .isil1686 = some 12 ∧
      reviewMonths .hamas386 = some 12 := ⟨rfl, rfl, rfl⟩

/-- On 11 December 2026 all five regimes apply; the Hamas measures lapse after
    20 January 2027 unless renewed. -/
theorem in_force_today (r : Regime) : inForceOn r ⟨2026, 12, 11⟩ = true := by
  cases r <;> decide

theorem hamas_lapses_without_renewal : inForceOn .hamas386 ⟨2027, 1, 21⟩ = false := by decide

/-- Steps of the listing procedure (2580 Art. 7(2), (3); 881 Art. 7a; 1686 Art. 4(2), (3);
    386 Art. 13(2), (3); 753 Art. 11(2), (3)). -/
structure ListingFile where
  /-- 881 Art. 7a(1): the Sanctions Committee has provided a statement of reasons. -/
  statementOfReasons : Bool := true
  /-- Grounds communicated directly or by a notice in the Official Journal. -/
  communicated : Bool
  observationsSubmitted : Bool := false
  substantialNewEvidence : Bool := false
  reviewed : Bool := false

/-- 881 Art. 7a(1): the Commission lists a UN-designated person "as soon as a statement of
    reasons has been provided". -/
def mayList (r : Regime) (f : ListingFile) : Bool :=
  r != .un881 || f.statementOfReasons

/-- Observations or substantial new evidence oblige the listing body to review. -/
def reviewOwed (f : ListingFile) : Bool := f.observationsSubmitted || f.substantialNewEvidence

/-- The procedure was followed: communication and, where owed, a review. -/
def procedureRespected (f : ListingFile) : Bool := f.communicated && (!reviewOwed f || f.reviewed)

/-- 881 Art. 7c: date of the Kadi judgment (C-402/05 P and C-415/05 P, 3 September 2008).
    Persons in Annex I before that date may ask for a statement of reasons. -/
def kadiDate : Date := ⟨2008, 9, 3⟩

/-- 881 Art. 7c(1): the person may request a statement of reasons. -/
def mayRequestStatement (listedOn : Date) (stillListed : Bool) : Bool :=
  stillListed && decide (listedOn < kadiDate)

/-- A reason stated for a listing. -/
structure Reason where
  /-- Sufficiently detailed and specific. -/
  precise : Bool
  /-- Substantiated by information or evidence (where contested). -/
  substantiated : Bool

/-- Judicial review of a listing, including a UN listing (C-402/05 P Kadi I, paras. 326 and
    327: no immunity from review because the list implements a UN resolution; C-584/10 P
    Kadi II, paras. 111 to 119 and 130): the reasons must be disclosed and the listing stands
    if at least one reason is sufficiently precise and substantiated. -/
def listingUpheld (procedure : Bool) (reasons : List Reason) : Bool :=
  procedure && reasons.any (fun x => x.precise && x.substantiated)

/-- Kadi II, para. 130: one sufficient reason is enough. -/
theorem one_reason_suffices (rs : List Reason) (x : Reason) (h1 : x.precise = true)
    (h2 : x.substantiated = true) : listingUpheld true (x :: rs) = true := by
  simp [listingUpheld, h1, h2]

/-- Kadi I: a listing without disclosed and substantiated reasons is annulled, whatever its
    UN origin. -/
theorem no_reasons_annulled (p : Bool) : listingUpheld p [] = false := by
  simp [listingUpheld]

/-- More reasons never weaken a listing. -/
theorem listingUpheld_mono (p : Bool) (rs : List Reason) (x : Reason)
    (h : listingUpheld p rs = true) : listingUpheld p (x :: rs) = true := by
  simp only [listingUpheld, Bool.and_eq_true, List.any_cons, Bool.or_eq_true] at h ⊢
  exact ⟨h.1, Or.inr h.2⟩

/-- The UN delisting channel. -/
inductive UnChannel where
  /-- Office of the Ombudsperson (UNSCR 1904 (2009), 1989 (2011), 2161 (2014) Annex II and
      later renewals): 1267 ISIL (Da'esh) and Al-Qaida list. -/
  | ombudsperson
  /-- Focal Point for Delisting (UNSCR 1730 (2006)): 1988 Taliban list. -/
  | focalPoint
  deriving DecidableEq, Repr

/-- The channel for each UN-based Regulation. -/
def Regime.unChannel : Regime → Option UnChannel
  | .un881 => some .ombudsperson
  | .taliban753 => some .focalPoint
  | _ => none

/-- The UN outcome of a delisting petition, as background (UN law, not EU law). Under the
    Ombudsperson procedure, a recommendation to delist takes effect unless the Committee
    decides by consensus to retain, or the matter is referred to the Security Council, which
    retains (UNSCR 1989 (2011) para. 23; the waiting period is not modelled). Under the Focal
    Point procedure, the Committee delists only by consensus. -/
def unDelisted (c : UnChannel) (recommendsDelisting consensusToRetain councilRetains
    consensusToDelist : Bool) : Bool :=
  match c with
  | .ombudsperson =>
      (recommendsDelisting && !consensusToRetain && !councilRetains) || consensusToDelist
  | .focalPoint => consensusToDelist

/-- Without consensus to retain, an Ombudsperson recommendation to delist prevails: one
    Committee member cannot block it. Under the Focal Point, one member can. -/
theorem ombudsperson_reverse_consensus :
    unDelisted .ombudsperson true false false false = true ∧
      unDelisted .focalPoint true false false false = false := ⟨rfl, rfl⟩

/-- 881 Art. 7a(5), 753 Art. 11(4): when the UN delists, the Commission (881) or the Council
    (753) amends Annex I; the EU name follows the UN decision. -/
def euDelistingFollows (r : Regime) (unDelisting : Bool) : Bool := r.unBased && unDelisting

/-- 1686 Art. 4(5), added by Regulation 2025/2397: the freeze is suspended for the Allied
    Democratic Forces while Regulation 1183/2005 (DRC) Art. 2(1), (2) applies to it. -/
def adfSuspended (drcFreezeApplies : Bool) : Bool := drcFreezeApplies

/-! ## Military-related services -/

/-- Kinds of service. -/
inductive Service where
  /-- Technical advice, assistance or training on military activities or Common Military
      List items. -/
  | militaryTechnicalAssistance
  | militaryBrokering
  /-- Financing or financial assistance related to military activities, including insurance
      and reinsurance of arms exports. -/
  | militaryFinancing
  deriving DecidableEq, Repr

/-- 881 Art. 3 (technical advice, assistance or training related to military activities);
    1686 Art. 9(a), (b); 753 Art. 2(a) (technical assistance related to the Common Military
    List). The provision of the service to a listed person is prohibited. 2580/2001 and
    2024/386 have no such ban. -/
def serviceBanned : Regime → Service → Bool
  | .un881, .militaryTechnicalAssistance | .taliban753, .militaryTechnicalAssistance => true
  | .isil1686, _ => true
  | _, _ => false

theorem no_service_ban_2580 (s : Service) : serviceBanned .eu2580 s = false := by
  cases s <;> rfl

/-! ## No-claims clauses -/

/-- 2580 Art. 6b(1), 1686 Art. 13, 386 Art. 11(1): no claim connected with a contract affected
    by the measures is satisfied if made by a listed person or one acting through or on its
    behalf. 881/2002 and 753/2011 have no such clause. -/
def noClaimsClause : Regime → Bool
  | .eu2580 | .isil1686 | .hamas386 => true
  | _ => false

/-- 2580 Art. 6b(2), 386 Art. 11(2): the claimant bears the burden of proving that satisfying
    the claim is not prohibited. 1686 Art. 13 has no burden rule. -/
def burdenOnClaimant : Regime → Bool
  | .eu2580 | .hamas386 => true
  | _ => false

/-- A claim may be satisfied. -/
def claimSatisfiable (r : Regime) (byListedOrThrough affected : Bool) : Bool :=
  !(noClaimsClause r && byListedOrThrough && affected)

/-- The burden of proof is never imposed without a no-claims clause. -/
theorem burden_implies_clause (r : Regime) (h : burdenOnClaimant r = true) :
    noClaimsClause r = true := by
  cases r <;> simp_all [burdenOnClaimant, noClaimsClause]

theorem claim_barred_2580 : claimSatisfiable .eu2580 true true = false := rfl

theorem claim_not_barred_881 : claimSatisfiable .un881 true true = true := rfl

/-! ## Reporting, circumvention, liability -/

/-- Reporting: information is supplied "immediately" (2580 Art. 4(1)(a); 881 Art. 5(1)(a);
    1686 Art. 10(1)(a); 386 Art. 8(1)(a); 753 Art. 8(1)(a)): the report is due on the day the
    information is acquired, unlike the two weeks of Reg 269/2014 Art. 8(1). -/
def reportDue (acquired : Date) : Nat := acquired.toDays

/-- A report made on `r` complies. -/
def reportInTime (acquired r : Date) : Bool := decide (r.toDays ≤ reportDue acquired)

/-- 2580 Art. 3(1); 881 Art. 4(1); 1686 Art. 11(1); 386 Art. 9(1); 753 Arts. 2(b), 3(3):
    circumvention, read as in C-72/11 Afrasiabi (`Reg269.circumvents`). 2580/2001 says
    "knowingly or intentionally", the others "knowingly and intentionally"; under Afrasiabi
    both cover accepting the possibility of the effect. -/
def circumvents (p : Reg269.Participation) : Bool := Reg269.circumvents p

/-- 2580 Art. 6a, 881 Arts. 2(4) and 6, 1686 Art. 12, 386 Art. 10, 753 Art. 7: the same
    liability rules as Reg 269/2014 Art. 10. -/
def liableForFreezing (goodFaith negligenceProved : Bool) : Bool :=
  Reg269.liableForFreezing goodFaith negligenceProved

/-! ## Scope -/

/-- 2580 Art. 10; 881 Art. 11; 1686 Art. 18; 386 Art. 19; 753 Art. 14. Point (e) (business done
    in the Union) covers natural persons only in 881/2002 ("any natural or legal person");
    the others say "legal person, group or entity". -/
def applies (r : Regime) (c : Reg269.Connection) (naturalPerson : Bool) : Bool :=
  c.inUnion || c.onMemberStateCraft || c.memberStateNational || c.memberStateIncorporated
    || (c.businessInUnion && (r == .un881 || !naturalPerson))

/-- A third-country national abroad doing business in the Union is caught by 881/2002 but
    not, through point (e), by 2580/2001. -/
theorem business_point_e_difference :
    applies .un881 { businessInUnion := true } true = true ∧
      applies .eu2580 { businessInUnion := true } true = false := ⟨rfl, rfl⟩

/-! ## List acts of Regulation 2580/2001 -/

/-- An act establishing or amending the list of 2580/2001. -/
structure ListAct where
  celex : String
  inForceFrom : Date
  /-- Date from which it no longer has effect (repeal, or replacement of the list it
      amends). -/
  spentFrom : Option Date
  /-- Natural persons it lists (or adds). -/
  persons : Nat
  /-- Groups and entities it lists (or adds). -/
  entities : Nat

/-- Implementing Regulation 2016/1127: list of 10 persons and 22 groups and entities (Art. 1 and
    the Annex), in force 14 July 2016 (Art. 3: day after publication, OJ L 188, 13.7.2016);
    repealed by Art. 2 of Implementing Regulation 2017/150 from 29 January 2017 (day after
    publication, OJ L 23, 28.1.2017). -/
def impl2016_1127 : ListAct := ⟨"32016R1127", ⟨2016, 7, 14⟩, some ⟨2017, 1, 29⟩, 10, 22⟩

/-- Implementing Regulation 2023/2765: adds two persons (entries 14 and 15) to the list of
    Implementing Regulation 2023/1505 (Art. 1), in force on publication, 7 December 2023
    (Art. 2). Spent from 16 January 2024, when Implementing Regulation 2024/329 (Art. 2)
    repealed 2023/1505 and re-established the list, including both persons. One was deleted by Implementing
    Regulation 2025/206 (from 1 February 2025), the other by 2025/1578 (from 31 July 2025). -/
def impl2023_2765 : ListAct := ⟨"32023R2765", ⟨2023, 12, 7⟩, some ⟨2024, 1, 16⟩, 2, 0⟩

/-- Implementing Regulation 2026/1878: Annex II as reviewed, 13 persons and 23 groups and
    entities (the same counts as Regulation 2026/456), in force 31 July 2026. -/
def impl2026_1878 : ListAct := ⟨"32026R1878", ⟨2026, 7, 31⟩, none, 13, 23⟩

/-- Implementing Regulation 2026/2616: first entry in Annex III (one natural person), in
    force 23 November 2026. -/
def impl2026_2616 : ListAct := ⟨"32026R2616", ⟨2026, 11, 23⟩, none, 1, 0⟩

/-- The act has effect on `d`. -/
def ListAct.activeOn (a : ListAct) (d : Date) : Bool :=
  decide (a.inForceFrom ≤ d) && (match a.spentFrom with | none => true | some s => decide (d < s))

/-- Number of days the act had effect (0 if still in force). -/
def ListAct.daysInEffect (a : ListAct) : Nat :=
  match a.spentFrom with
  | none => 0
  | some s => s.toDays - a.inForceFrom.toDays

/-- Both implementing acts named in the coverage table are spent today. -/
theorem implementing_acts_spent :
    impl2016_1127.activeOn ⟨2026, 12, 11⟩ = false ∧
      impl2023_2765.activeOn ⟨2026, 12, 11⟩ = false := by decide

/-- 2023/2765 had effect for 40 days, 2016/1127 for 199 days. -/
theorem list_act_durations :
    impl2023_2765.daysInEffect = 40 ∧ impl2016_1127.daysInEffect = 199 := by decide

/-- The current Annex II has 36 entries. -/
theorem annexII_size : impl2026_1878.persons + impl2026_1878.entities = 36 := rfl

/-- An entry added to the list of Art. 2(3) of Regulation 2580/2001: its number, name and
    identifying information as published. -/
structure ListEntry where
  number : Nat
  name : String
  identifiers : String
  deriving DecidableEq, Repr

/-- Art. 1 and Annex of Implementing Regulation 2023/2765: the two persons added (section I,
    entries 14 and 15). -/
def impl2023_2765_entries : List ListEntry :=
  [ ⟨14, "DEIF Mohammed (a.k.a AL-DAYF Muhammad; AL-MASRI Mohammed)",
      "born 12.8.1965 in Khan Younis, Gaza Strip"⟩,
    ⟨15, "ISSA Marwan", "born 1965, Gaza Strip"⟩ ]

/-- Art. 1 of 2023/2765: the Annex lists natural persons only, as many as the count recorded
    for the act, numbered after the 13 persons of the list it amends. -/
theorem impl2023_2765_entries_match :
    impl2023_2765_entries.length = impl2023_2765.persons ∧ impl2023_2765.entities = 0 ∧
      impl2023_2765_entries.map (·.number) = [14, 15] := by decide

/-- Art. 1 and Annex of Implementing Regulation 2016/1127, section I: the persons listed, by
    primary name (aliases and identifiers omitted), in the order of the Annex. Entries 11 to 13
    were added by Implementing Regulation 2016/2373 (M1, from 23 December 2016). -/
def impl2016_1127_persons : List String :=
  [ "ABDOLLAHI Hamed",
    "AL-NASSER, Abdelkarim Hussein Mohamed",
    "AL YACOUB, Ibrahim Salih Mohammed",
    "ARBABSIAR Manssor",
    "BOUYERI, Mohammed",
    "IZZ-AL-DIN, Hasan",
    "MOHAMMED, Khalid Shaikh",
    "SHAHLAI Abdul Reza",
    "SHAKURI Ali Gholam",
    "SOLEIMANI Qasem",
    "EL HAJJ, Hassan Hassan",
    "MELIAD, Farah",
    "ȘANLI, Dalokay" ]

/-- Art. 1 and Annex of 2016/1127, section II: the groups and entities listed, by primary
    name. -/
def impl2016_1127_entities : List String :=
  [ "Abu Nidal Organisation",
    "Al-Aqsa Martyrs' Brigade",
    "Al-Aqsa e.V.",
    "Babbar Khalsa",
    "Communist Party of the Philippines",
    "Gama'a al-Islamiyya",
    "İslami Büyük Doğu Akıncılar Cephesi",
    "Hamas",
    "Hizballah Military Wing",
    "Hizbul Mujahideen",
    "Hofstadgroep",
    "Khalistan Zindabad Force",
    "Kurdistan Workers' Party",
    "Liberation Tigers of Tamil Eelam",
    "Ejército de Liberación Nacional",
    "Palestinian Islamic Jihad",
    "Popular Front for the Liberation of Palestine",
    "Popular Front for the Liberation of Palestine — General Command",
    "Fuerzas armadas revolucionarias de Colombia",
    "Devrimci Halk Kurtuluș Partisi-Cephesi",
    "Sendero Luminoso",
    "Teyrbazen Azadiya Kurdistan" ]

/-- Art. 1 of 2016/1127: the original Annex lists the 10 persons and 22 groups and entities
    recorded for the act; 2016/2373 brought the persons to 13. -/
theorem impl2016_1127_annex :
    (impl2016_1127_persons.take 10).length = impl2016_1127.persons ∧
      impl2016_1127_persons.length = 13 ∧
      impl2016_1127_entities.length = impl2016_1127.entities := by decide

/-- Art. 2 of 2016/1127: Implementing Regulation 2015/2425 (the previous list) is repealed from
    the entry into force of 2016/1127 (Art. 3: the day after publication in OJ L 188 of
    13 July 2016). -/
def impl2015_2425_repealedFrom : Date := impl2016_1127.inForceFrom

theorem impl2015_2425_repealed : impl2015_2425_repealedFrom = ⟨2016, 7, 14⟩ := rfl

/-! ### Art. 15 of 32011R0753: entry into force -/

/-- Art. 15 of 32011R0753: publication in the Official Journal on 2 August 2011. -/
def art15Publication : EuLaw.Time.Date := ⟨2011, 8, 2⟩

/-- Art. 15 of 32011R0753: entry into force on the day of its publication, that is 2 August 2011. -/
def art15EntryIntoForce : EuLaw.Time.Date := ⟨2011, 8, 2⟩

/-! ### Art. 11 of 32001R2580: entry into force -/

/-- Art. 11 of 32001R2580: publication in the Official Journal on 28 December 2001. -/
def art11Publication : EuLaw.Time.Date := ⟨2001, 12, 28⟩

/-- Art. 11 of 32001R2580: entry into force on the day of its publication, that is 28 December 2001. -/
def art11EntryIntoForce : EuLaw.Time.Date := ⟨2001, 12, 28⟩

/-! ### Art. 19 of 32016R1686: entry into force -/

/-- Art. 19 of 32016R1686: publication in the Official Journal on 21 September 2016. -/
def art19Publication : EuLaw.Time.Date := ⟨2016, 9, 21⟩

/-- Art. 19 of 32016R1686: entry into force on the day following its publication, that is 22 September 2016. -/
def art19EntryIntoForce : EuLaw.Time.Date := ⟨2016, 9, 22⟩

/-! ### Art. 12 of 32002R0881: repeal -/

/-- Art. 12 of 32002R0881: Regulation (EC) No 467/2001 is repealed. -/
def art12Repealed : String := "Regulation (EC) No 467/2001"

end EuLaw.Sanctions.Terrorism

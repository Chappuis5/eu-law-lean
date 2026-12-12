import EuLawLean.Sanctions.AssetFreeze

/-!
# Sanctions regimes for Belarus, Moldova, Türkiye, the DPRK and Myanmar/Burma

Five autonomous or UN-implementing restrictive-measure regulations of the Council, adopted under
Art. 215 TFEU on the basis of a CFSP Decision, with a shared skeleton (asset freeze,
derogations, humanitarian exemption, information duties, no-claims clause, liability,
circumvention, jurisdiction, review and duration) and the sectoral measures of each regime.

| Act | ELI | Consolidated version used | CFSP Decision (consolidated) |
|---|---|---|---|
| Reg (EC) 765/2006 (Belarus) | <https://eur-lex.europa.eu/eli/reg/2006/765/oj> | 02006R0765-20261015 (after Implementing Reg 2026/2313) | 2012/642/CFSP, 02012D0642-20261015 |
| Reg (EU) 2023/888 (Moldova) | <https://eur-lex.europa.eu/eli/reg/2023/888/oj> | 02023R0888-20260615 (after Implementing Reg 2026/1358) | (CFSP) 2023/891, 02023D0891-20260615 |
| Reg (EU) 2019/1890 (Türkiye) | <https://eur-lex.europa.eu/eli/reg/2019/1890/oj> | 02019R1890-20251126 (after Implementing Reg 2025/2396) | (CFSP) 2019/1894, 02019D1894-20251126, and Decision (CFSP) 2026/2621 (not consolidated) |
| Impl Reg (EU) 2025/487 (Türkiye) | <https://eur-lex.europa.eu/eli/reg_impl/2025/487/oj> | original (a list amendment) | |
| Reg (EU) 2017/1509 (DPRK) | <https://eur-lex.europa.eu/eli/reg/2017/1509/oj> | 02017R1509-20261012 (after Implementing Reg 2026/2278) | (CFSP) 2016/849, 02016D0849-20261012 |
| Reg (EU) 401/2013 (Myanmar/Burma) | <https://eur-lex.europa.eu/eli/reg/2013/401/oj> | 02013R0401-20260429 (after Implementing Reg 2026/926) | 2013/184/CFSP, 02013D0184-20260429 |

All texts were retrieved from CELLAR on 11 December 2026; the SPARQL endpoint lists no amending
act after those consolidations except Decision (CFSP) 2026/2621 of 23 November 2026 (Türkiye
renewal until 30 November 2027).

## Status on 11 December 2026

* Belarus: Decision 2012/642/CFSP Art. 8(1) applies until 28 February 2027. Since 2021 the
  Regulation has grown from an asset freeze and an arms embargo into a sectoral regime that
  mirrors Regulation (EU) No 833/2014 (Russia): dual-use and Annex Va export bans with transit
  bans, import bans (potash, mineral products, wood, cement, steel, rubber, Annex XXVII goods,
  gold, diamonds), financial measures (securities, loans, deposits over EUR 100 000, CSDs,
  banknotes, crypto-assets), services bans, the road transport ban, the aviation ban and the
  no-claims and damages provisions (Arts. 8d, 8h to 8m). The last substantive amendments are
  Council Regulations (EU) 2026/513 (23 April 2026) and 2026/1846 (23 July 2026); Implementing
  Regulation 2026/2313 (13 October 2026) deleted two entries from Annex I.
* Moldova: Decision (CFSP) 2023/891 Art. 8 applies until 29 April 2027 (Decision (CFSP)
  2026/897); last list amendment Implementing Regulation 2026/1358 (15 June 2026).
* Türkiye: Annex I has been empty since Implementing Regulation 2025/2396 (in force
  26 November 2025); Decision (CFSP) 2026/2621 extended the regime, with an empty list, until
  30 November 2027. Implementing Regulation 2025/487 (11 March 2025, in force 13 March 2025)
  deleted one of the two entries listed on 27 February 2020 by Implementing Regulation
  2020/274.
* DPRK: Decision (CFSP) 2016/849 has no expiry date (Art. 36(1): reviewed and amended as
  necessary); autonomous listings are reviewed at least every 12 months (Art. 47a(1) of the
  Regulation). Implementing Regulation 2026/2278 (12 October 2026) added three persons and four
  entities to Annexes XV and XVI.
* Myanmar/Burma: Decision 2013/184/CFSP Art. 9 applies until 30 April 2027.
* No pending proposal affecting the articles modelled was found.

## Shared skeleton

`Params` collects what differs between the five asset freezes: the period to inform the other
Member States of an authorisation (two weeks, four weeks for Myanmar, none fixed for the DPRK and
Belarus Art. 3), the advance notice for extraordinary expenses (two weeks), the advance notice
for payments under prior contracts (Belarus Art. 4a: two weeks; DPRK Art. 36(3): 10 days), the
decision rule (arbitral awards before listing and Union decisions at any time, or, for the
DPRK, any decision or lien established before designation), the circumvention standard
(knowing and intentional, or, for Belarus Art. 1m, also dolus eventualis), the humanitarian
exemption and its deemed-authorisation period, and the end date of the CFSP Decision.

Ownership and control (whose assets are frozen) reuse `EuLaw.Sanctions.Ownership` (Reg
269/2014 Art. 1(i), (j)); the Commission and Council Best Practices apply the same test to
every regime (assumption: the other regulations do not define owning or controlling). Liability
(`Reg269.liableForFreezing`, `Reg269.liableForAction`), the five connecting factors of
jurisdiction (`Reg269.applies`), dolus eventualis (`Reg269.circumvents`) and the five-working-day
deemed authorisation (`Reg269.deemedGranted`) are reused from `EuLaw.Sanctions.Reg269`.

## Not modelled

The annex lists (names, grounds, identifying data, goods lists by CN code) are inputs; whether a
person meets a criterion, whether goods fall in an annex, and the purposes determined by the
competent authority are inputs. Penalties (national law and Directive (EU) 2024/1226), personal
data processing and the designation of competent authorities are not modelled.
-/

namespace EuLaw.Sanctions.Skeleton

open EuLaw.Time EuLaw.Sanctions

/-! ## Parameters of an asset-freeze regime -/

/-- How decisions may be relied on to release frozen funds. -/
inductive DecisionRule where
  /-- An arbitral decision rendered before the listing, or a judicial or administrative decision
      rendered in the Union, or a judicial decision enforceable in the Member State, before or
      after that date (Belarus Art. 3a, Moldova Art. 5, Türkiye Art. 4, Myanmar Art. 4c). -/
  | arbitralBeforeListing
  /-- A judicial, administrative or arbitral decision or lien established before the
      designation (DPRK Art. 36(1)(a)). -/
  | allBeforeListing
  deriving DecidableEq, Repr

/-- The mental element of the circumvention prohibition. -/
inductive CircumventionStandard where
  /-- "knowingly and intentionally" (Moldova Art. 9, Türkiye Art. 8, DPRK Art. 52, Myanmar
      Art. 4g, Belarus Art. 2(3)). -/
  | intentional
  /-- Also "being aware that the participation may have that object or effect and accepting
      that possibility" (Belarus Art. 1m, codifying C-72/11 Afrasiabi). -/
  | dolusEventualis
  deriving DecidableEq, Repr

/-- Grounds for releasing frozen funds or making funds available. -/
inductive Ground where
  /-- Basic needs of listed persons and dependants. -/
  | basicNeeds
  /-- Reasonable legal fees and expenses. -/
  | legalFees
  /-- Routine holding or maintenance fees. -/
  | holdingFees
  /-- Extraordinary expenses, with prior notification. -/
  | extraordinary
  /-- Accounts of diplomatic or consular missions or international organisations. -/
  | diplomatic
  /-- A judicial, administrative or arbitral decision. -/
  | priorDecision
  /-- A payment due under a contract or obligation predating the listing. -/
  | priorContract
  /-- Crediting of frozen accounts (exemption, additions frozen). -/
  | crediting
  /-- Humanitarian actors (exemption: Moldova Art. 4(1), Myanmar Art. 4da(1), DPRK
      Art. 34(10)). -/
  | humanitarianActor
  /-- Humanitarian authorisation (Moldova Art. 4(2), Myanmar Art. 4da(2)). -/
  | humanitarianAuthorised
  /-- Belarus Art. 3(1)(d), (e): humanitarian and adoption flights, crisis meetings, emergency
      landings, air safety after consulting EASA. -/
  | aviation
  /-- Belarus Art. 4c: setting up a firewall removing a listed person's control. -/
  | firewall
  /-- Belarus Art. 4d: funds frozen because a listed bank acted as intermediary. -/
  | intermediaryBank
  /-- Myanmar Art. 4db: decommissioning of oil and gas wells by the entity in entry 10. -/
  | decommissioning
  /-- DPRK Art. 34(7) and Art. 37: missions, and the Foreign Trade Bank and KNIC (exemption). -/
  | dprkMissions
  deriving DecidableEq, Repr

/-- Exemptions apply by law; every other ground needs an authorisation. -/
def Ground.isExemption : Ground → Bool
  | .crediting | .humanitarianActor | .dprkMissions => true
  | _ => false

/-- What differs between the asset freezes. -/
structure Params where
  /-- The grounds the regulation provides. -/
  offers : Ground → Bool
  /-- Days before the authorisation by which extraordinary expenses must be notified. -/
  extraordinaryNoticeDays : Nat := 14
  /-- Days after an authorisation within which the other Member States and the Commission are
      informed (`none`: no fixed period, "promptly" or without a time limit). -/
  informDays : Option Nat := some 14
  decisionRule : DecisionRule := .arbitralBeforeListing
  /-- Days of advance notice before an authorisation for a payment under a prior contract. -/
  priorContractNoticeDays : Option Nat := none
  circumvention : CircumventionStandard := .intentional
  /-- Working days after receipt of a humanitarian request after which it is deemed granted. -/
  humanitarianSilenceDays : Option Nat := none
  /-- The date until which the CFSP Decision applies (`none`: no expiry date). -/
  endDate : Option Date
  /-- Review of the autonomous list, in months. -/
  reviewMonths : Nat := 12

/-! ## Requests -/

/-- A decision relied on (Art. 5-type derogations). -/
structure Decision where
  kind : Reg269.DecisionKind
  renderedOn : Date

/-- A request to release frozen funds or make funds available. -/
structure Request where
  ground : Ground
  listedOn : Date
  authorised : Bool := false
  authorisedOn : Option Date := none
  /-- Notification of the other Member States and the Commission (extraordinary expenses, prior
      contracts). -/
  notifiedOn : Option Date := none
  decision : Option Decision := none
  benefitsListed : Bool := false
  publicPolicyOk : Bool := true
  limitedToClaims : Bool := true
  contractOn : Option Date := none
  /-- Additions to frozen accounts remain frozen. -/
  proceedsFrozen : Bool := true
  /-- The UN Sanctions Committee requirement is met (DPRK Art. 35 and 36, Annex XIII). -/
  committeeOk : Bool := true
  /-- The purpose required by the ground has been determined. -/
  purposeShown : Bool := true

/-- Advance notification of at least `days` days before the authorisation. -/
def noticeInTime (days : Nat) (r : Request) : Bool :=
  match r.notifiedOn, r.authorisedOn with
  | some n, some a => decide (n.toDays + days ≤ a.toDays)
  | _, _ => false

/-- Whether a decision qualifies under the regime's rule. -/
def decisionQualifies (rule : DecisionRule) (listedOn : Date) (d : Option Decision) : Bool :=
  match rule with
  | .arbitralBeforeListing => Reg269.decisionQualifies listedOn (d.map fun x => ⟨x.kind, x.renderedOn⟩)
  | .allBeforeListing =>
      match d with
      | some x => decide (x.renderedOn < listedOn)
      | none => false

/-- The substantive conditions of a ground, other than the authorisation. -/
def conditions (P : Params) (r : Request) : Bool :=
  match r.ground with
  | .extraordinary => r.purposeShown && noticeInTime P.extraordinaryNoticeDays r && r.committeeOk
  | .priorDecision =>
      decisionQualifies P.decisionRule r.listedOn r.decision && r.limitedToClaims
        && !r.benefitsListed && r.publicPolicyOk && r.committeeOk
  | .priorContract =>
      (match r.contractOn with | some c => decide (c < r.listedOn) | none => false)
        && !r.benefitsListed
        && (match P.priorContractNoticeDays with | some k => noticeInTime k r | none => true)
  | .crediting => r.proceedsFrozen
  | _ => r.purposeShown && r.committeeOk

/-- Lawful: the regime offers the ground, its conditions are met, and it is an exemption or the
    competent authority has authorised it. -/
def permitted (P : Params) (r : Request) : Bool :=
  P.offers r.ground && conditions P r && (r.ground.isExemption || r.authorised)

/-- A ground the regulation does not provide never justifies a release. -/
theorem not_offered (P : Params) (r : Request) (h : P.offers r.ground = false) :
    permitted P r = false := by simp [permitted, h]

/-- Derogations need an authorisation. -/
theorem derogation_requires_authorisation (P : Params) (r : Request)
    (hg : r.ground.isExemption = false) (h : permitted P r = true) : r.authorised = true := by
  simp [permitted, hg] at h; exact h.2

/-- An authorisation never cures missing conditions. -/
theorem permitted_conditions (P : Params) (r : Request) (h : permitted P r = true) :
    conditions P r = true := by
  simp only [permitted, Bool.and_eq_true] at h; exact h.1.2

/-- Extraordinary expenses: an authorisation granted less than the notice period after the
    notification is unlawful. -/
theorem extraordinary_notice (P : Params) (r : Request) (hg : r.ground = .extraordinary)
    {n a : Date} (hn : r.notifiedOn = some n) (ha : r.authorisedOn = some a)
    (h : a.toDays < n.toDays + P.extraordinaryNoticeDays) : permitted P r = false := by
  have : ¬ n.toDays + P.extraordinaryNoticeDays ≤ a.toDays := by omega
  simp [permitted, conditions, hg, noticeInTime, hn, ha, this]

/-- Under the standard rule an arbitral award rendered on or after the listing date never
    qualifies. -/
theorem late_award_excluded (P : Params) (r : Request) (hg : r.ground = .priorDecision)
    (hrule : P.decisionRule = .arbitralBeforeListing) {d : Date}
    (hd : r.decision = some ⟨.arbitral, d⟩) (hlate : r.listedOn ≤ d) : permitted P r = false := by
  have : ¬ d < r.listedOn := by
    show ¬ d.toDays < r.listedOn.toDays
    have : r.listedOn.toDays ≤ d.toDays := hlate; omega
  simp [permitted, conditions, hg, hrule, hd, decisionQualifies, Reg269.decisionQualifies, this]

/-- Under the DPRK rule even a Union judgment rendered on or after the designation date never
    qualifies (contrast with Reg 269/2014 Art. 5(1)(a)). -/
theorem dprk_rule_late_judgment_excluded (P : Params) (r : Request)
    (hg : r.ground = .priorDecision) (hrule : P.decisionRule = .allBeforeListing) {d : Date}
    (hd : r.decision = some ⟨.judicialUnion, d⟩) (hlate : r.listedOn ≤ d) :
    permitted P r = false := by
  have : ¬ d < r.listedOn := by
    show ¬ d.toDays < r.listedOn.toDays
    have : r.listedOn.toDays ≤ d.toDays := hlate; omega
  simp [permitted, conditions, hg, hrule, hd, decisionQualifies, this]

/-- A payment under a contract concluded on or after the listing date never qualifies. -/
theorem later_contract_excluded (P : Params) (r : Request) (hg : r.ground = .priorContract)
    {c : Date} (hc : r.contractOn = some c) (hlate : r.listedOn ≤ c) : permitted P r = false := by
  have : ¬ c < r.listedOn := by
    show ¬ c.toDays < r.listedOn.toDays
    have : r.listedOn.toDays ≤ c.toDays := hlate; omega
  simp [permitted, conditions, hg, hc, this]

/-- Where advance notice is required for prior-contract payments, an authorisation without a
    notification is unlawful. -/
theorem prior_contract_needs_notice (P : Params) (r : Request) (hg : r.ground = .priorContract)
    {k : Nat} (hk : P.priorContractNoticeDays = some k) (hn : r.notifiedOn = none) :
    permitted P r = false := by
  simp [permitted, conditions, hg, hk, noticeInTime, hn]

/-! ## Information of the other Member States -/

/-- The day number by which the other Member States and the Commission must be informed of an
    authorisation granted on `a`, if a period is fixed. -/
def informDeadline (P : Params) (a : Date) : Option Nat :=
  P.informDays.map fun k => a.toDays + k

/-! ## Humanitarian deemed authorisation -/

/-- A humanitarian authorisation is deemed granted if the authority does not react within the
    regime's period of working days (Moldova Art. 4(3), Myanmar Art. 4da(3)); regimes without
    such a rule never deem a request granted. -/
def deemedGranted (P : Params) (hol : List Date) (receipt : Date) (reaction : Option Date) :
    Bool :=
  match P.humanitarianSilenceDays with
  | some 5 => Reg269.deemedGranted hol receipt reaction
  | some k =>
      match reaction with
      | none => true
      | some x => decide (EuLaw.Institutions.AccessToDocuments.addWorkingDays hol receipt.toDays k
          < x.toDays)
  | none => false

/-! ## Circumvention -/

/-- Circumvention under the regime's mental standard. -/
def circumvents (P : Params) (p : Reg269.Participation) : Bool :=
  match P.circumvention with
  | .intentional => p.objectOrEffect && p.intentional
  | .dolusEventualis => Reg269.circumvents p

/-- Under the "knowingly and intentionally" standard, accepting the possibility is not enough. -/
theorem intentional_needs_intent (P : Params) (h : P.circumvention = .intentional)
    (p : Reg269.Participation) (hi : p.intentional = false) : circumvents P p = false := by
  simp [circumvents, h, hi]

/-- The dolus eventualis standard catches everything the intentional standard catches. -/
theorem intentional_implies_eventualis (p : Reg269.Participation)
    (h : circumvents { offers := fun _ => true, endDate := none } p = true) :
    Reg269.circumvents p = true := by
  simp only [circumvents, Bool.and_eq_true] at h
  simp [Reg269.circumvents, h.1, h.2]

/-! ## Listing, review and duration -/

/-- The person is listed on `d`: listed, not yet delisted, and the CFSP Decision still
    applies. -/
def activeOn (P : Params) (l : Reg269.Listing) (d : Date) : Bool :=
  match P.endDate with
  | some e => l.activeOn d e
  | none =>
      decide (l.listedOn ≤ d) && (match l.delistedOn with | none => true | some x => decide (d < x))

/-- The next review is due within `reviewMonths` of the last one. -/
def nextReviewDue (P : Params) (last : Date) : Date := last.addMonths P.reviewMonths

/-- The regime is in force on `d` if its CFSP Decision still applies. -/
def inForce (P : Params) (d : Date) : Bool :=
  match P.endDate with
  | some e => decide (d ≤ e)
  | none => true

/-- Without an expiry date, a listing without delisting lasts. -/
theorem no_expiry_listing_lasts (P : Params) (h : P.endDate = none) (l : Reg269.Listing)
    (hl : l.delistedOn = none) {d : Date} (hd : l.listedOn ≤ d) : activeOn P l d = true := by
  simp [activeOn, h, hl, hd]

/-! ## Who is frozen (ownership and control) -/

/-- Nobody holds shares on behalf of an empty set of listed persons. -/
theorem heldShare_none (e : Nat) :
    ∀ hs : List Ownership.Holding, Ownership.heldShare (fun _ => false) e hs = 0
  | [] => rfl
  | h :: hs => by simp [Ownership.heldShare, heldShare_none e hs]

/-- Nobody controls anything on behalf of an empty set of listed persons. -/
theorem controlledBy_none (e : Nat) :
    ∀ cs : List Ownership.ControlLink, Ownership.controlledBy (fun _ => false) e cs = false
  | [] => rfl
  | c :: cs => by simp [Ownership.controlledBy, controlledBy_none e cs]

/-- With no listed person, no step of the ownership iteration adds anyone. -/
theorem reach_none (N : Ownership.Network) (hN : ∀ x, N.listed x = false) :
    ∀ k e, Ownership.reach N k e = false
  | 0, e => hN e
  | k + 1, e => by
    have ih : Ownership.reach N k = fun _ => false := funext (reach_none N hN k)
    simp only [Ownership.reach, ih, Ownership.step, heldShare_none, controlledBy_none]
    decide

/-- With an empty list nothing is frozen, however the ownership network looks (Türkiye since
    26 November 2025). -/
theorem empty_list_nothing_frozen (N : Ownership.Network) (hN : ∀ x, N.listed x = false)
    (e : Nat) : Ownership.frozen N e = false :=
  reach_none N hN _ e

/-! ## Catalogue of authorisation-type derogations -/

/-- What an authorisation-type derogation requires, besides the purpose determined by the
    competent authority. -/
structure Requirement where
  /-- Advance approval or determination of the UN Sanctions Committee or Security Council. -/
  committee : Bool := false
  /-- Days of advance notice to the other Member States and the Commission. -/
  priorNoticeDays : Option Nat := none
  /-- Days after the authorisation within which they are informed (`none`: no fixed period). -/
  informDays : Option Nat := none
  /-- The derogation is time-limited and expired on this date (inclusive). -/
  expiredAfter : Option Date := none

/-- An authorisation under a derogation is lawful on `d`: purpose shown, Committee requirement
    met, notified in time, and not expired. -/
def Requirement.lawful (q : Requirement) (purpose committeeOk : Bool) (notified granted : Option Date)
    (d : Date) : Bool :=
  purpose && (!q.committee || committeeOk)
    && (match q.priorNoticeDays with
        | none => true
        | some k => match notified, granted with
          | some n, some g => decide (n.toDays + k ≤ g.toDays)
          | _, _ => false)
    && (match q.expiredAfter with | none => true | some e => decide (d ≤ e))

/-! ## Cooperation duty -/

/-- The duty to supply information facilitating compliance (accounts and amounts frozen) and to
    cooperate in its verification: "immediately" in Türkiye Art. 7, Moldova Art. 8, Myanmar
    Art. 4e, DPRK Art. 50 and Belarus Art. 5; Belarus Art. 8j(1)(a) adds a duty to supply any
    information facilitating implementation within two weeks of acquiring it. The information is
    used only for the purposes for which it was provided. -/
inductive ReportingDuty where
  | immediately
  | withinDays (n : Nat)
  deriving DecidableEq, Repr

/-- Whether a report made `delay` days after acquiring the information complies (an immediate
    duty is met only by a report on the same day, an assumption). -/
def ReportingDuty.met : ReportingDuty → Nat → Bool
  | .immediately, delay => delay == 0
  | .withinDays n, delay => decide (delay ≤ n)

/-! ## No-claims clause -/

/-- The claimant, for the no-claims clauses. -/
structure Claimant where
  listed : Bool := false
  /-- Acting through or on behalf of a person whose claims are barred. -/
  actingForBarred : Bool := false
  /-- Any other national or entity of the target country, including its Government (Belarus
      Art. 8d(1)(c), DPRK Art. 53(1)(b)). -/
  targetCountryPerson : Bool := false
  /-- Entities under the sectoral measures (Belarus Art. 8d(1)(b)); shipowners of listed vessels
      (DPRK Art. 53(1)(a)). -/
  sectoralTarget : Bool := false
  /-- A third-country supplier of prohibited goods to barred persons or for use in Belarus,
      other than from a partner country (Belarus Art. 8d(1)(e)). -/
  prohibitedSupplier : Bool := false

/-- How wide the clause is. -/
structure ClaimsScope where
  targetCountryPersons : Bool := false
  sectoralTargets : Bool := false
  prohibitedSuppliers : Bool := false

/-- The claim, in connection with a contract affected by the measures, is not satisfied. -/
def claimBarred (s : ClaimsScope) (c : Claimant) : Bool :=
  c.listed || c.actingForBarred || (s.targetCountryPersons && c.targetCountryPerson)
    || (s.sectoralTargets && c.sectoralTarget) || (s.prohibitedSuppliers && c.prohibitedSupplier)

/-- The burden of proving that satisfying a claim is not prohibited lies on the person seeking
    enforcement: a claim is enforced only if that person proves it is not barred. -/
def enforced (s : ClaimsScope) (c : Claimant) (provedNotBarred : Bool) : Bool :=
  provedNotBarred && !claimBarred s c

/-- A listed person's claims are never satisfied, under any regime. -/
theorem listed_claim_barred (s : ClaimsScope) (c : Claimant) (h : c.listed = true) :
    claimBarred s c = true := by simp [claimBarred, h]

/-- Without proof, no enforcement (burden of proof). -/
theorem no_proof_no_enforcement (s : ClaimsScope) (c : Claimant) :
    enforced s c false = false := rfl

/-- A wider clause bars more claims. -/
theorem claimBarred_mono {s t : ClaimsScope}
    (h1 : s.targetCountryPersons = true → t.targetCountryPersons = true)
    (h2 : s.sectoralTargets = true → t.sectoralTargets = true)
    (h3 : s.prohibitedSuppliers = true → t.prohibitedSuppliers = true)
    (c : Claimant) (h : claimBarred s c = true) : claimBarred t c = true := by
  simp only [claimBarred, Bool.or_eq_true, Bool.and_eq_true] at h ⊢
  rcases h with ((((h | h) | ⟨hs, h⟩) | ⟨hs, h⟩) | ⟨hs, h⟩)
  · exact Or.inl (Or.inl (Or.inl (Or.inl h)))
  · exact Or.inl (Or.inl (Or.inl (Or.inr h)))
  · exact Or.inl (Or.inl (Or.inr ⟨h1 hs, h⟩))
  · exact Or.inl (Or.inr ⟨h2 hs, h⟩)
  · exact Or.inr ⟨h3 hs, h⟩

end EuLaw.Sanctions.Skeleton

/-! # Türkiye: Regulation (EU) 2019/1890 and Implementing Regulation (EU) 2025/487 -/

namespace EuLaw.Sanctions.Turkiye

open EuLaw.Time EuLaw.Sanctions EuLaw.Sanctions.Skeleton

/-- Art. 2(3): listing criteria. -/
inductive Criterion where
  /-- (a) responsible for or involved in drilling for hydrocarbons not authorised by the
      Republic of Cyprus in its territorial sea, exclusive economic zone or continental shelf,
      including where not delimited with an opposite State, or in jeopardising delimitation. -/
  | drilling
  /-- (b) financial, technical or material support for such drilling. -/
  | support
  /-- (c) associated with persons under (a) or (b). -/
  | associated
  deriving DecidableEq, Repr

/-- The asset freeze: Arts. 3 (basic needs, legal fees, holding fees, extraordinary expenses with
    two weeks' notice, diplomatic accounts; information within two weeks, Art. 3(2)), 4
    (decisions, Art. 4(2) two weeks), 5 (prior contracts, Art. 5(2) two weeks), 6 (crediting);
    circumvention "knowingly and intentionally" (Art. 8); no humanitarian exemption; Decision
    (CFSP) 2019/1894 Art. 8 as amended by Decision (CFSP) 2026/2621: until 30 November 2027. -/
def params : Params where
  offers
    | .basicNeeds | .legalFees | .holdingFees | .extraordinary | .diplomatic
    | .priorDecision | .priorContract | .crediting => true
    | _ => false
  endDate := some ⟨2027, 11, 30⟩

/-- The end date before Decision (CFSP) 2026/2621 (Decision (CFSP) 2025/2395). -/
def previousEndDate : Date := ⟨2026, 11, 30⟩

/-- Implementing Regulation (EU) 2020/274, in force on its publication, 27 February 2020: the two
    entries listed (Art. 12(1)). -/
def firstListing : Date := ⟨2020, 2, 27⟩

/-- Implementing Regulation (EU) 2025/487 (Art. 12(4) review), published 12 March 2025, in force
    the following day (Art. 2): entry 1 deleted (Art. 1 and Annex). -/
def implReg2025_487InForce : Date := ⟨2025, 3, 13⟩

/-- Implementing Regulation (EU) 2025/2396, published 25 November 2025, in force the following
    day: Annex I replaced by an empty list (recital 2: renewal "with an empty list"). -/
def emptyListFrom : Date := ⟨2025, 11, 26⟩

/-- The two entries of Annex I (names not modelled). -/
def entries : List Reg269.Listing :=
  [ { listedOn := firstListing, delistedOn := some implReg2025_487InForce },
    { listedOn := firstListing, delistedOn := some emptyListFrom } ]

/-- Number of persons listed on `d`. -/
def listedCount (d : Date) : Nat := (entries.filter fun l => activeOn params l d).length

/-- Two persons before Implementing Regulation 2025/487, one after it. -/
theorem count_2024 : listedCount ⟨2024, 6, 1⟩ = 2 := by decide
/-- Implementing Regulation 2025/487: one entry left after 13 March 2025. -/
theorem count_after_2025_487 : listedCount ⟨2025, 6, 1⟩ = 1 := by decide

/-- Since 26 November 2025, and on 11 December 2026, nobody is listed, but the regime remains
    in force until 30 November 2027. -/
theorem count_today : listedCount ⟨2026, 12, 11⟩ = 0 := by decide
/-- Decision (CFSP) 2019/1894 Art. 8, as amended by Decision (CFSP) 2026/2621. -/
theorem in_force_today : inForce params ⟨2026, 12, 11⟩ = true := by decide

/-- Art. 12(4): reviews at least every 12 months; the next review after the renewal of
    23 November 2026 is due by 23 November 2027, before the end date. -/
theorem review_before_end : nextReviewDue params ⟨2026, 11, 23⟩ ≤ ⟨2027, 11, 30⟩ := by decide

/-- Art. 10: the no-claims clause covers listed persons and those acting on their behalf only. -/
def claims : ClaimsScope := {}

/-- A Turkish company that is not listed keeps its claims under Art. 10. -/
theorem unlisted_turkish_claim_not_barred :
    claimBarred claims { targetCountryPerson := true } = false := rfl

end EuLaw.Sanctions.Turkiye

/-! # Moldova: Regulation (EU) 2023/888 -/

namespace EuLaw.Sanctions.Moldova

open EuLaw.Time EuLaw.Sanctions EuLaw.Sanctions.Skeleton

/-- Art. 2(3): listing criteria. -/
inductive Criterion where
  /-- (a)(i) obstructing or undermining the democratic political process, including elections,
      or attempting to destabilise or overthrow the constitutional order. -/
  | democraticProcess
  /-- (a)(ii) violent demonstrations or other acts of violence. -/
  | violence
  /-- (a)(iii) serious financial misconduct concerning public funds and unauthorised export of
      capital. -/
  | financialMisconduct
  /-- (b) associated persons. -/
  | associated
  deriving DecidableEq, Repr

/-- Art. 2(3)(a): actions undermining or threatening Moldova's sovereignty, independence,
    democracy, rule of law, stability or security count only through one of the three listed
    actions; (b) needs an association with a person designated under (a). -/
def listable (c : Criterion) (undermines associatedWithDesignated : Bool) : Bool :=
  match c with
  | .associated => associatedWithDesignated
  | _ => undermines

/-- The asset freeze: Arts. 3 (basic needs, fees, extraordinary expenses with two weeks' notice,
    diplomatic accounts), 4 (humanitarian partners exempt, Art. 4(1); humanitarian
    authorisations, Art. 4(2), deemed granted after 5 working days, Art. 4(3)), 5 (decisions),
    6 (prior contracts), 7 (crediting); information within two weeks (Arts. 3(2), 4(4), 5(2),
    6(2)); circumvention knowingly and intentionally (Art. 9); Decision (CFSP) 2023/891 Art. 8:
    until 29 April 2027. -/
def params : Params where
  offers
    | .basicNeeds | .legalFees | .holdingFees | .extraordinary | .diplomatic
    | .priorDecision | .priorContract | .crediting | .humanitarianActor
    | .humanitarianAuthorised => true
    | _ => false
  humanitarianSilenceDays := some 5
  endDate := some ⟨2027, 4, 29⟩

/-- Art. 4(1): the exemption covers only pillar-assessed organisations and agencies with a
    financial framework partnership agreement acting as humanitarian partners of the Union, and
    only for exclusively humanitarian purposes in Moldova. -/
def humanitarianExempt (pillarAssessedPartner exclusivelyHumanitarianInMoldova : Bool) : Bool :=
  pillarAssessedPartner && exclusivelyHumanitarianInMoldova

/-- Art. 4(2): an NGO that is not a pillar-assessed partner needs an authorisation. -/
theorem ngo_needs_authorisation : humanitarianExempt false true = false := rfl

/-- Art. 13(4): review at least every 12 months; Art. 11: listed persons' claims barred. -/
def claims : ClaimsScope := {}

/-- The regime is in force on 11 December 2026. -/
theorem in_force_today : inForce params ⟨2026, 12, 11⟩ = true := by decide

/-- Without renewal it lapses after 29 April 2027. -/
theorem lapses_2027 : inForce params ⟨2027, 4, 30⟩ = false := by decide

end EuLaw.Sanctions.Moldova

/-! # Humanitarian actors (UNSCR 2664 (2022) model) -/

namespace EuLaw.Sanctions.Skeleton

/-- Actors whose humanitarian activities are exempt from the asset freeze (Myanmar
    Art. 4da(1), DPRK Art. 34(10)). -/
inductive HumanitarianActor where
  /-- The UN, its programmes, funds, bodies, specialised agencies and related organisations. -/
  | unitedNations
  | internationalOrganisation
  /-- Humanitarian organisations with UN General Assembly observer status, and their members. -/
  | observerStatusOrganisation
  /-- NGOs participating in UN Humanitarian Response Plans, Refugee Response Plans, other UN
      appeals or OCHA clusters. -/
  | responsePlanNgo
  /-- Holders of the Union's Humanitarian Partnership Certificate, or organisations certified by
      a Member State (Myanmar Art. 4da(1)(e)). -/
  | certifiedPartner
  /-- Member States' specialised agencies (Myanmar Art. 4da(1)(f)). -/
  | memberStateAgency
  /-- Employees, grantees, subsidiaries or implementing partners of the above, acting as such. -/
  | implementingPartner
  /-- Other actors determined by the Sanctions Committee or the Council (DPRK Art. 34(10)(f)). -/
  | otherDetermined
  /-- Any other NGO. -/
  | otherNgo
  deriving DecidableEq, Repr

end EuLaw.Sanctions.Skeleton

/-! # Myanmar/Burma: Regulation (EU) No 401/2013 -/

namespace EuLaw.Sanctions.Myanmar

open EuLaw.Time EuLaw.Sanctions EuLaw.Sanctions.Skeleton

/-! ## Trade and services (Arts. 2 to 5) -/

/-- Categories of items. -/
inductive Item where
  /-- Equipment which might be used for internal repression, Annex I (Art. 2). -/
  | repressionEquipment
  /-- Dual-use goods and technology of Annex I to Regulation (EU) 2021/821 (Art. 3a; the text
      still cites Regulation (EC) No 428/2009). -/
  | dualUse
  /-- Monitoring and interception equipment, technology and software, Annex III (Art. 3b). -/
  | monitoring
  /-- Protective clothing, flak jackets and helmets. -/
  | protectiveClothing
  | other
  deriving DecidableEq, Repr

/-- Purposes for which the derogations of Art. 4 may be granted. -/
inductive Purpose where
  /-- Humanitarian or protective use, or UN and EU institution-building (Art. 4(1)(a),
      4(2)(a)). -/
  | humanitarianProtective
  /-- EU and UN crisis-management operations (Art. 4(1)(a), 4(2)(b)). -/
  | crisisManagement
  /-- De-mining equipment for de-mining operations (Art. 4(1)(b)). -/
  | demining
  | none
  deriving DecidableEq, Repr

/-- An export to a person in Myanmar/Burma or for use there. -/
structure Export where
  item : Item
  /-- Art. 3a(1): intended in whole or in part for military use, a military end-user or the
      Border Guard Police. -/
  militaryUse : Bool := false
  /-- Art. 3a(1), second subparagraph: the end-user is Myanmar's military. -/
  endUserMilitary : Bool := false
  /-- Arts. 2(2), 3a(6): temporarily exported by UN, EU or Member State personnel, media,
      humanitarian or development workers for personal use only. -/
  personalProtectiveUse : Bool := false
  /-- Art. 3a(5): the date of the contract executed. -/
  contractOn : Option Date := none
  /-- Art. 3b(2): reasonable grounds to determine the item would be used for internal
      repression. -/
  repressionRisk : Bool := false
  authorised : Bool := false
  purpose : Purpose := .none
  /-- Art. 5: the authorisation is sought for an activity that has already taken place. -/
  alreadyTookPlace : Bool := false

/-- Art. 3a(5): contracts concluded before 27 April 2018 are not affected. -/
def dualUseGrandfatherDate : Date := ⟨2018, 4, 27⟩

/-- Art. 3a(1): military use, deemed when the end-user is the military. -/
def militaryDestination (x : Export) : Bool := x.militaryUse || x.endUserMilitary

/-- Art. 4(1)(a), (b) and Art. 5: a valid derogation for Annex I or dual-use items. -/
def art4Derogation (x : Export) : Bool :=
  x.authorised && !x.alreadyTookPlace && x.purpose != .none

/-- Arts. 2, 3a, 3b, 4 and 5: the export is lawful. -/
def exportLawful (x : Export) : Bool :=
  match x.item with
  | .repressionEquipment => art4Derogation x
  | .protectiveClothing => true
  | .dualUse =>
      !militaryDestination x || x.personalProtectiveUse
        || (match x.contractOn with | some c => decide (c < dualUseGrandfatherDate) | none => false)
        || (art4Derogation x && x.purpose != .demining)
  | .monitoring => x.authorised && !x.repressionRisk
  | .other => true

/-- Art. 3a(1): a dual-use export to the military is prohibited even if the exporter claims a
    civilian use, unless an exception applies. -/
theorem military_end_user_deemed (x : Export) (h1 : x.item = .dualUse) (h2 : x.endUserMilitary = true)
    (h3 : x.personalProtectiveUse = false) (h4 : x.contractOn = none) (h5 : x.authorised = false) :
    exportLawful x = false := by
  simp [exportLawful, h1, militaryDestination, h2, h3, h4, art4Derogation, h5]

/-- Art. 3b(2): no authorisation can make lawful an export of monitoring equipment that would be
    used for internal repression. -/
theorem monitoring_repression_excluded (x : Export) (h1 : x.item = .monitoring)
    (h2 : x.repressionRisk = true) : exportLawful x = false := by
  simp [exportLawful, h1, h2]

/-- Art. 5: authorisations are never granted for activities that have already taken place. -/
theorem no_retroactive_authorisation (x : Export) (h1 : x.item = .repressionEquipment)
    (h2 : x.alreadyTookPlace = true) : exportLawful x = false := by
  simp [exportLawful, h1, art4Derogation, h2]

/-- Art. 3a(5): a contract of 1 March 2018 may still be executed. -/
theorem grandfathered_contract :
    exportLawful { item := .dualUse, endUserMilitary := true, contractOn := some ⟨2018, 3, 1⟩ }
      = true := by decide

/-- Services: Art. 3(1) military technical and financial assistance, Art. 3(2) for Annex I,
    Art. 3a(4) for dual-use goods to military end-users, Art. 3c for Annex III (prior
    authorisation, including monitoring services to the Government, Art. 3c(1)(c)). -/
inductive Service where
  | militaryAssistance
  | repressionAssistance
  | dualUseMilitaryAssistance
  | monitoringServices
  deriving DecidableEq, Repr

/-- Whether a service is lawful, given an authorisation for a purpose (Art. 4(1)(c), 4(2)) or
    a prior authorisation under Art. 3b (Art. 3c), and Art. 5. -/
def serviceLawful (s : Service) (authorised alreadyTookPlace : Bool) (purpose : Purpose)
    (contractOn : Option Date := none) : Bool :=
  match s with
  | .militaryAssistance =>
      authorised && !alreadyTookPlace && (purpose == .humanitarianProtective || purpose == .crisisManagement)
  | .repressionAssistance => authorised && !alreadyTookPlace && purpose != .none
  | .dualUseMilitaryAssistance =>
      (match contractOn with | some c => decide (c < dualUseGrandfatherDate) | none => false)
        || (authorised && !alreadyTookPlace && purpose != .none && purpose != .demining)
  | .monitoringServices => authorised

/-- Art. 4(2): military technical assistance cannot be authorised for de-mining (only Art. 4(1)
    covers de-mining equipment). -/
theorem demining_not_for_military_assistance :
    serviceLawful .militaryAssistance true false .demining = false := rfl

/-- Art. 3b(4): authorisations for Annex III items are notified within four weeks. -/
def annexIIIInformDays : Nat := 28

/-! ## Asset freeze (Arts. 4a to 4i) -/

/-- Art. 4a(3): listing criteria. -/
inductive Criterion where
  /-- (a) members of the Tatmadaw, Police Force or Border Guard Police responsible for serious
      human rights violations. -/
  | humanRights
  /-- (b) undermining democracy or the rule of law, or threatening peace, security or
      stability. -/
  | democracy
  /-- (c) members of those forces obstructing humanitarian assistance. -/
  | obstructingAid
  /-- (d) members of those forces obstructing independent investigations. -/
  | obstructingInvestigations
  /-- (e) legal persons owned or controlled by the Tatmadaw, or generating revenue for,
      supporting or benefiting from it. -/
  | tatmadawEntities
  /-- (f) associated persons. -/
  | associated
  deriving DecidableEq, Repr

/-- Art. 4a(3): who each criterion can reach; (a), (c), (d) require membership of the armed
    forces, the police or the Border Guard Police. -/
def Criterion.reaches : Criterion → Reg269.PersonKind → (forcesMember : Bool) → Bool
  | .humanRights, k, m | .obstructingAid, k, m | .obstructingInvestigations, k, m =>
      k == .natural && m
  | .tatmadawEntities, k, _ => k == .legal
  | _, _, _ => true

/-- A civilian official cannot be listed under point (a); point (b) may reach them. -/
theorem civilian_not_under_a : Criterion.reaches .humanRights .natural false = false := rfl
/-- Art. 4a(3)(b) reaches civilians. -/
theorem civilian_under_b : Criterion.reaches .democracy .natural false = true := rfl

/-- Art. 4da(1): the exempt humanitarian actors. -/
def exemptActor : HumanitarianActor → Bool
  | .otherDetermined | .otherNgo => false
  | _ => true

/-- Arts. 4b to 4da: derogations with information within four weeks (Arts. 4b(2), 4c(2),
    4d(2), 4da(4)); humanitarian exemption (Art. 4da(1)) and authorisation deemed granted after
    five working days (Art. 4da(3)); Art. 4db decommissioning for entry 10 of Annex IV;
    Decision 2013/184/CFSP Art. 9: until 30 April 2027. -/
def params : Params where
  offers
    | .basicNeeds | .legalFees | .holdingFees | .extraordinary | .diplomatic
    | .priorDecision | .priorContract | .crediting | .humanitarianActor
    | .humanitarianAuthorised | .decommissioning => true
    | _ => false
  informDays := some 28
  humanitarianSilenceDays := some 5
  endDate := some ⟨2027, 4, 30⟩

/-- Art. 4db(b): transfers of shares needed to terminate contracts with entry 10 concluded
    before 21 February 2022 could be authorised only before 31 July 2022. -/
def shareTransferWindowOpen (d : Date) : Bool := decide (d < ⟨2022, 7, 31⟩)

/-- Art. 4db(b) is spent; only point (a) (decommissioning) remains. -/
theorem share_transfer_spent : shareTransferWindowOpen ⟨2026, 12, 11⟩ = false := by decide

/-- Art. 4h: listed persons' claims barred. -/
def claims : ClaimsScope := {}

/-- Decision 2013/184/CFSP Art. 9: in force until 30 April 2027. -/
theorem in_force_today : inForce params ⟨2026, 12, 11⟩ = true := by decide

/-- Information on an authorisation of 1 December 2026 is due by 29 December 2026. -/
theorem inform_four_weeks :
    informDeadline params ⟨2026, 12, 1⟩ = some (Date.toDays ⟨2026, 12, 29⟩) := by decide

end EuLaw.Sanctions.Myanmar

/-! # DPRK: Regulation (EU) 2017/1509 -/

namespace EuLaw.Sanctions.DPRK

open EuLaw.Time EuLaw.Sanctions EuLaw.Sanctions.Skeleton

/-! ## Trade (Chapter II) -/

/-- Goods covered by the import and export bans, by annex. -/
inductive Good where
  /-- Annex II: dual-use, WMD, missile and conventional-arms items (Art. 3(1)(a), (c)). -/
  | annexII
  /-- Annex III: aviation fuel (Art. 3(1)(b)). -/
  | aviationFuel
  /-- Annex IV: gold, titanium ore, vanadium ore, rare-earth minerals (Art. 3(1)(d)). -/
  | goldOres
  /-- Annex V: coal, iron, iron ore (Art. 3(1)(e)). -/
  | coalIron
  /-- Annex VI: petroleum products, import (Art. 3(1)(f)). -/
  | petroleumImport
  /-- Annex VII: copper, nickel, silver, zinc (Art. 3(1)(g)). -/
  | baseMetals
  /-- Annex VIII: luxury goods (Art. 10). -/
  | luxury
  /-- Annex VIII point 17 (Art. 10(4)). -/
  | luxuryItem17
  /-- Annex IX: gold, precious metals, diamonds, to or from the Government (Art. 11). -/
  | preciousMetals
  /-- New DPRK banknotes and coinage, to the Central Bank (Art. 12). -/
  | banknotes
  /-- Annex X: statues (Art. 13). -/
  | statues
  /-- Annex XI: helicopters and vessels, export (Art. 15). -/
  | helicoptersVessels
  /-- Annex XIa: seafood, and fishing rights (Art. 16a). -/
  | seafood
  /-- Annex XIb: lead and lead ore (Art. 16b). -/
  | lead
  /-- Annex XIc: condensates and natural gas liquids (Art. 16c). -/
  | condensates
  /-- Annex XId: refined petroleum products, export (Art. 16d). -/
  | refinedPetroleum
  /-- Annex XIe: crude oil, export (Art. 16f). -/
  | crudeOil
  /-- Annex XIf: textiles (Art. 16h). -/
  | textiles
  /-- Annexes XIg to XIk: food and agricultural products, machinery and electrical equipment,
      earth and stone, wood, vessels, import (Arts. 16j, 16k, 16l, 16m and 16n). -/
  | ungsr2397Imports
  /-- Annex XIl part A: industrial machinery, transport vehicles, iron, steel and other metals,
      export (Art. 16p). -/
  | industrialMachinery
  /-- Annex XIl part B: spare parts for listed civilian passenger aircraft (Art. 16q). -/
  | aircraftSpareParts
  /-- Food or medicine (excluded from the Art. 5 catch-all). -/
  | foodOrMedicine
  | other
  deriving DecidableEq, Repr

/-- Direction of the trade. -/
inductive Direction where
  | toDPRK
  | fromDPRK
  deriving DecidableEq, Repr

/-- Whether the trade in `g` in direction `dir` is prohibited in principle. Art. 11 applies only
    to the Government and its bodies (`withGovernment`), Art. 12 only to the Central Bank. -/
def banned (g : Good) (dir : Direction) (withGovernment : Bool := false) : Bool :=
  match g, dir with
  | .annexII, _ | .luxury, _ | .luxuryItem17, _ => true
  | .aviationFuel, .toDPRK => true
  | .goldOres, .fromDPRK | .coalIron, .fromDPRK | .petroleumImport, .fromDPRK
  | .baseMetals, .fromDPRK | .statues, .fromDPRK | .seafood, .fromDPRK | .lead, .fromDPRK
  | .textiles, .fromDPRK | .ungsr2397Imports, .fromDPRK => true
  | .preciousMetals, _ => withGovernment
  | .banknotes, .toDPRK => withGovernment
  | .helicoptersVessels, .toDPRK | .condensates, .toDPRK | .refinedPetroleum, .toDPRK
  | .crudeOil, .toDPRK | .industrialMachinery, .toDPRK | .aircraftSpareParts, .toDPRK => true
  | _, _ => false

/-- What has been obtained to justify a trade otherwise banned. -/
structure Justification where
  authorised : Bool := false
  /-- Advance approval of the UN Sanctions Committee, case by case. -/
  committeeApproval : Bool := false
  /-- The UN Security Council approved the request (Art. 8(2)). -/
  unscApproval : Bool := false
  /-- Food, agricultural, medical or other humanitarian purposes (Arts. 4(1), 8(1), 10(4),
      16e, 16g). -/
  humanitarian : Bool := false
  /-- Art. 3(3): aviation fuel for a civilian passenger aircraft outside the DPRK, for the flight
      to the DPRK and back. -/
  returnFlightFuel : Bool := false
  /-- Art. 4(2): coal originating outside the DPRK, transported through it solely for export
      from Rajin, notified to the Committee, unrelated to revenue for prohibited programmes. -/
  rajinTransitCoal : Bool := false
  /-- Art. 10(2), (3): travellers' personal effects (imports), diplomatic missions' official
      needs. -/
  personalOrDiplomatic : Bool := false
  /-- Art. 16e(1)(a) to (d): not involving associated persons, unrelated to revenue, the 90 %
      cap not notified, notification to the Committee every 30 days. -/
  refinedPetroleumConditions : Bool := false

/-- The trade is lawful: not banned, or justified under the specific derogation or exemption. -/
def tradeLawful (g : Good) (dir : Direction) (j : Justification) (withGovernment : Bool := false) :
    Bool :=
  !banned g dir withGovernment ||
  match g, dir with
  | .aviationFuel, _ => j.returnFlightFuel || (j.authorised && j.committeeApproval && j.humanitarian)
  | .annexII, .toDPRK => j.authorised && (j.humanitarian || j.unscApproval)
  | .annexII, .fromDPRK => false
  | .coalIron, _ => j.authorised && j.rajinTransitCoal
  | .luxury, _ => j.personalOrDiplomatic
  | .luxuryItem17, _ => j.personalOrDiplomatic || (j.authorised && j.humanitarian)
  | .statues, _ | .helicoptersVessels, _ | .textiles, _ => j.authorised && j.committeeApproval
  | .refinedPetroleum, _ => j.authorised && j.humanitarian && j.refinedPetroleumConditions
  | .crudeOil, _ => j.authorised && j.humanitarian && j.committeeApproval
  | .aircraftSpareParts, _ => j.authorised
  | _, _ => false

/-- Imports of Annex II items, seafood, coal without the Rajin conditions, etc. admit no
    derogation in the Regulation itself (only Art. 45 committee exemptions). -/
theorem seafood_no_derogation (j : Justification) : tradeLawful .seafood .fromDPRK j = false := by
  cases j; rfl

/-- Art. 16g: crude oil needs both a humanitarian determination and the Committee's approval. -/
theorem crude_needs_committee (j : Justification) (h : j.committeeApproval = false) :
    tradeLawful .crudeOil .toDPRK j = false := by
  simp [tradeLawful, banned, h]

/-- Art. 11: precious metals may be sold to private persons outside the Government. -/
theorem precious_private_ok (j : Justification) :
    tradeLawful .preciousMetals .toDPRK j false = true := by simp [tradeLawful, banned]

/-- Arts. 16i(2) and 16o: the wind-down windows for textiles (until 10 December 2017, contracts
    before 11 September 2017) and Arts. 16j to 16n goods (until 21 January 2018, contracts before
    22 December 2017) are spent. -/
def windDownOpen (d : Date) : Bool := decide (d ≤ ⟨2017, 12, 10⟩) || decide (d ≤ ⟨2018, 1, 21⟩)

/-- Arts. 16i(2) and 16o are spent on 11 December 2026. -/
theorem wind_down_spent : windDownOpen ⟨2026, 12, 11⟩ = false := by decide

/-- Art. 5: the catch-all ban on any item, except food or medicine, where the exporter knows or
    has reasonable grounds to believe that it is destined for the DPRK's armed forces or could
    enhance another State's armed forces. -/
def catchAllBanned (g : Good) (knowsOrReasonableGrounds forArmedForces : Bool) : Bool :=
  g != .foodOrMedicine && knowsOrReasonableGrounds && forArmedForces

/-- Art. 6(2): the Member State notifies its intention at least one week before granting an
    Art. 6 authorisation. -/
def art6NoticeDays : Nat := 7

/-- Art. 6(1)(a) to (c) and 6(2): an authorisation against the catch-all is lawful if one
    ground holds and the intention was notified at least one week before. -/
def art6Authorisation (ground : Bool) (notified granted : Date) : Bool :=
  ground && decide (notified.toDays + art6NoticeDays ≤ granted.toDays)

/-- Art. 5(1): food and medicine are outside the catch-all. -/
theorem food_outside_catch_all (k a : Bool) : catchAllBanned .foodOrMedicine k a = false := by
  simp [catchAllBanned]

/-! ## Commercial activities (Chapter III) -/

/-- Art. 17(3): existing joint ventures had to be closed by 9 January 2018, or within 120 days
    after the Sanctions Committee denied a request for approval. -/
def jvClosureDeadline (denial : Option Date) : Date :=
  match denial with
  | some d => d.addDays 120
  | none => ⟨2018, 1, 9⟩

/-- Art. 17a(2): humanitarian authorisations of investments (other than joint ventures) are
    excluded in mining, refining, chemical, metallurgy, metalworking, aerospace and conventional
    arms industries. -/
inductive Sector where
  | mining | refining | chemical | metallurgy | metalworking | aerospace | arms | other
  deriving DecidableEq, Repr

def art17aHumanitarianPossible (jointVenture : Bool) (s : Sector) : Bool :=
  !jointVenture && s == .other

/-! ## Transfers of funds (Chapter IV) -/

/-- Art. 21(4) and (5): categories of transfers to and from the DPRK. -/
inductive TransferKind where
  /-- (4)(a) foodstuffs, healthcare, medical equipment, agricultural or humanitarian. -/
  | foodHealthHumanitarian
  /-- (4)(b) execution of the exemptions of the Regulation. -/
  | exemptions
  /-- (4)(c) a specific trade contract not prohibited. -/
  | tradeContract
  /-- (4)(d) Union or Member State development or denuclearisation projects. -/
  | developmentProject
  /-- (4)(e) diplomatic or consular missions or international organisations (official). -/
  | diplomaticTransaction
  /-- (5) personal remittances. -/
  | personalRemittance
  /-- Art. 21(3): official purposes of a Member State mission in the DPRK, or an international
      organisation enjoying immunities there. -/
  | officialMission
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Thresholds in euro cents: EUR 15 000 (Art. 21(4)), EUR 5 000 (Art. 21(5)). -/
def threshold : TransferKind → Option Nat
  | .personalRemittance => some 500000
  | .other | .officialMission => none
  | _ => some 1500000

/-- The status of a (possibly split) transfer under Arts. 21 and 22. -/
inductive TransferStatus where
  /-- Exempt (Art. 21(3) to (5)). -/
  | exempt
  /-- Needs a prior authorisation (Art. 22(1)). -/
  | needsAuthorisation
  /-- Prohibited (Art. 21(1), (2)); only Art. 22(4) claims payments may be authorised. -/
  | prohibited
  deriving DecidableEq, Repr

/-- Art. 22(2): operations which appear to be linked are aggregated; at or below the threshold
    the transfer is exempt, above it it needs authorisation. -/
def transferStatus (k : TransferKind) (linkedAmounts : List Nat) : TransferStatus :=
  match k, threshold k with
  | .officialMission, _ => .exempt
  | _, some t => if linkedAmounts.sum ≤ t then .exempt else .needsAuthorisation
  | _, none => .prohibited

/-- Art. 22(2): splitting a remittance into linked parts does not escape authorisation. -/
theorem split_remittance : transferStatus .personalRemittance [300000, 300000] = .needsAuthorisation := by
  decide

/-- EUR 15 000 exactly is still exempt ("equal to or below"). -/
theorem at_threshold_exempt : transferStatus .tradeContract [1500000] = .exempt := by decide

/-- Art. 22(2): if a linked series exceeds a threshold, a longer series does too. -/
theorem ite_threshold (t y : Nat) (xs : List Nat)
    (h : (if xs.sum ≤ t then TransferStatus.exempt else .needsAuthorisation) = .needsAuthorisation) :
    (if y + xs.sum ≤ t then TransferStatus.exempt else .needsAuthorisation) = .needsAuthorisation := by
  by_cases hx : xs.sum ≤ t
  · simp [hx] at h
  · have : ¬ y + xs.sum ≤ t := by omega
    simp [this]

/-- Adding a linked transfer never turns an authorisation requirement into an exemption. -/
theorem linked_mono (k : TransferKind) (xs : List Nat) (y : Nat)
    (h : transferStatus k xs = .needsAuthorisation) :
    transferStatus k (y :: xs) = .needsAuthorisation := by
  cases k <;> simp only [transferStatus, threshold, List.sum_cons] at h ⊢ <;>
    first | exact ite_threshold _ _ _ h | cases h

/-- Art. 22(4): authorisations for payments satisfying claims against the DPRK need 10 days'
    notice to the other Member States and the Commission. -/
def claimsPaymentNoticeDays : Nat := 10

/-- Art. 29(1), (2): one account per mission, post and member, hosted or accredited in the
    Member State. -/
def accountAuthorisable (hostedOrAccredited : Bool) (otherAccountsInMemberState : Nat) : Bool :=
  hostedOrAccredited && otherAccountsInMemberState == 0

/-! ## Asset freeze (Chapter V) -/

/-- The annexes of persons frozen under Art. 34. -/
inductive Annex where
  /-- Annex XIII: designated by the UN Security Council or the Sanctions Committee. -/
  | xiii
  /-- Annex XV: designated autonomously by the Council (Art. 34(4)). -/
  | xv
  /-- Annex XVI: working for listed persons, or assisting the evasion of sanctions (Art. 34(5)). -/
  | xvi
  /-- Annex XVII: Government and Workers' Party entities associated with prohibited programmes
      (Art. 34(6)). -/
  | xvii
  deriving DecidableEq, Repr

/-- Art. 34(10)(a) to (f): exempt humanitarian actors. -/
def exemptActor : HumanitarianActor → Bool
  | .certifiedPartner | .memberStateAgency | .otherNgo => false
  | _ => true

/-- The parameters for a person in `a`:
    * Art. 35(1): basic needs and fees, for Annex XIII only if the Committee did not object
      within five working days (`committeeOk`);
    * Art. 35(2): extraordinary expenses, Committee approval for Annex XIII, two weeks' notice
      for the others;
    * Art. 36(1): decisions or liens established before the designation;
    * Art. 36(2), (3): prior contracts only for Annexes XV to XVII, with 10 days' notice;
    * Art. 34(7) and Art. 37: missions, FTB and KNIC exemptions (Annex XVII only in the model);
    * Art. 34(8), (9): crediting; Art. 34(10): humanitarian actors;
    * Art. 35(3) "promptly": no fixed information period; no expiry date. -/
def paramsFor (a : Annex) : Params where
  offers
    | .basicNeeds | .legalFees | .holdingFees | .extraordinary | .priorDecision
    | .crediting | .humanitarianActor => true
    | .priorContract => a != .xiii
    | .dprkMissions => a == .xvii
    | _ => false
  extraordinaryNoticeDays := if a == .xiii then 0 else 14
  informDays := none
  decisionRule := .allBeforeListing
  priorContractNoticeDays := some 10
  endDate := none

/-- Art. 36(2): no prior-contract derogation for UN-listed persons. -/
theorem un_listed_no_prior_contract (r : Request) (h : r.ground = .priorContract) :
    permitted (paramsFor .xiii) r = false := by
  simp [permitted, paramsFor, h]

/-- Art. 47a(1): only the autonomous annexes XV to XVIII are reviewed by the Council at least
    every 12 months; Annexes XIII and XIV follow the UN (Art. 47(1), (5)). -/
def councilReviewed : Annex → Bool
  | .xiii => false
  | _ => true

/-! ## Transport (Chapter VI) -/

/-- Art. 39(1)(a) to (g): grounds for refusing port access. -/
structure Vessel where
  dprkOwnedOperatedCrewed : Bool := false
  dprkFlagged : Bool := false
  ownedByListed : Bool := false
  prohibitedCargo : Bool := false
  refusedInspection : Bool := false
  statelessRefusedInspection : Bool := false
  /-- Listed in Annex XIV, if the Committee so specified. -/
  annexXIV : Bool := false

/-- Art. 39(1)(a) to (e). -/
def Vessel.groundAtoE (v : Vessel) : Bool :=
  v.dprkOwnedOperatedCrewed || v.dprkFlagged || v.ownedByListed || v.prohibitedCargo
    || v.refusedInspection

/-- Art. 39(2): exceptions; Art. 40: derogations. -/
structure PortCall where
  emergency : Bool := false
  returningToOrigin : Bool := false
  forInspection : Bool := false
  /-- Art. 40(1): humanitarian or consistent purpose determined by the Committee or the Member
      State; (2) Committee direction for stateless vessels; (3) Committee for Annex XIV. -/
  memberStateAuthorisation : Bool := false
  committeeDetermination : Bool := false

/-- Arts. 39 and 40: port access is lawful. The inspection exception (Art. 39(2)(c)) and the
    Member State derogation (Art. 40(1)(b)) cover only grounds (a) to (e); grounds (f) and (g)
    need a Committee direction or determination (Art. 40(2), (3)). A vessel caught by several
    grounds needs a justification for each (assumption). -/
def portAccessLawful (v : Vessel) (p : PortCall) : Bool :=
  let e := v.groundAtoE
  let fg := v.statelessRefusedInspection || v.annexXIV
  !(e || fg) || p.emergency || p.returningToOrigin || (p.forInspection && e && !fg)
    || ((!e || p.memberStateAuthorisation || p.committeeDetermination)
        && (!fg || p.committeeDetermination))

/-- Art. 40(3): for an Annex XIV vessel, the Member State alone cannot authorise entry. -/
theorem annex_xiv_needs_committee :
    portAccessLawful { annexXIV := true } { memberStateAuthorisation := true } = false := rfl

/-- Art. 41: aircraft operated by DPRK carriers or originating from the DPRK may not take off,
    land or overfly, except for inspection or emergency landing (41(2)) or with an authorisation
    (Art. 42). -/
def aircraftLawful (dprkAircraft inspectionOrEmergency authorised : Bool) : Bool :=
  !dprkAircraft || inspectionOrEmergency || authorised

/-! ## Catalogue of derogations -/

/-- Every authorisation-type derogation of the Regulation. -/
inductive Derogation where
  /-- Art. 4(1): aviation fuel for verified essential humanitarian needs, Committee approval. -/
  | art4_1
  /-- Art. 4(2): Rajin transit coal. -/
  | art4_2
  /-- Art. 6: catch-all items (one week's notice). -/
  | art6
  /-- Art. 8(1): Annex II and military services for food, agricultural, medical or humanitarian
      purposes; Art. 8(2): with UNSC approval (information within four weeks, Art. 8(4)). -/
  | art8_1
  | art8_2
  /-- Art. 10(4): Annex VIII point 17 for humanitarian purposes. -/
  | art10_4
  /-- Arts. 14, 16: statues; helicopters and vessels (Committee approval). -/
  | art14
  | art16
  /-- Art. 16e: refined petroleum (humanitarian, conditions (a) to (d)). -/
  | art16e
  /-- Art. 16g: crude oil (humanitarian and Committee approval). -/
  | art16g
  /-- Art. 16i(1): textiles (Committee); 16i(2): legacy until 10 December 2017. -/
  | art16i_1
  | art16i_2
  /-- Art. 16o: Arts. 16j to 16n goods, legacy until 21 January 2018. -/
  | art16o
  /-- Art. 16q: aircraft spare parts. -/
  | art16q
  /-- Art. 17a(1): non-commercial public utility joint ventures (Committee); 17a(2): other
      humanitarian investments; Art. 17b: joint ventures remaining operational (Committee). -/
  | art17a_1
  | art17a_2
  | art17b
  /-- Art. 19: mining, refining, computer services for development or denuclearisation. -/
  | art19
  /-- Art. 22(1): transfers above the thresholds; Art. 22(4): claims payments (10 days). -/
  | art22_1
  | art22_4
  /-- Art. 25: correspondent banking and joint ventures with DPRK banks (Committee). -/
  | art25
  /-- Art. 27: offices, subsidiaries or accounts remaining operational (Committee). -/
  | art27
  /-- Art. 29: accounts of DPRK missions and members. -/
  | art29
  /-- Art. 33: financial support for trade (Committee). -/
  | art33
  /-- Art. 35(1): basic needs (Annex XIII: no Committee objection in five working days). -/
  | art35_1
  /-- Art. 35(2): extraordinary expenses (Annex XIII: Committee approval; others: two weeks). -/
  | art35_2
  /-- Art. 36(1): decisions and liens; Art. 36(2): prior contracts (10 days). -/
  | art36_1
  | art36_2
  /-- Art. 40: port entry; Art. 42: aircraft. -/
  | art40
  | art42
  /-- Art. 44(1) to (5): vessel leasing, flagging, classification, registration, insurance
      (Committee). -/
  | art44
  /-- Art. 45: assistance and relief activities (Committee); Art. 45a: diplomatic missions and
      international organisations in the DPRK. -/
  | art45
  | art45a
  deriving DecidableEq, Repr

/-- The requirements of each derogation; `unListed` is whether the person concerned is in
    Annex XIII (UN list). -/
def Derogation.requirement (unListed : Bool := false) : Derogation → Requirement
  | .art4_1 | .art14 | .art16 | .art16g | .art16i_1 | .art17a_1 | .art17b | .art25 | .art27
  | .art33 | .art44 | .art45 => { committee := true }
  | .art8_2 => { committee := true, informDays := some 28 }
  | .art8_1 => { informDays := some 28 }
  | .art6 => { priorNoticeDays := some 7 }
  | .art16i_2 => { expiredAfter := some ⟨2017, 12, 10⟩ }
  | .art16o => { expiredAfter := some ⟨2018, 1, 21⟩ }
  | .art22_4 => { priorNoticeDays := some 10 }
  | .art35_1 | .art36_1 => { committee := unListed }
  | .art35_2 => if unListed then { committee := true } else { priorNoticeDays := some 14 }
  | .art36_2 => { priorNoticeDays := some 10 }
  | _ => {}

/-- Art. 16i(2) can no longer be used. -/
theorem art16i_2_expired (p c : Bool) (n g : Option Date) :
    (Derogation.requirement false .art16i_2).lawful p c n g ⟨2026, 12, 11⟩ = false := by
  have h : ¬ (⟨2026, 12, 11⟩ : Date) ≤ ⟨2017, 12, 10⟩ := by decide
  simp [Derogation.requirement, Requirement.lawful, h]

/-- Art. 33: trade finance without Committee approval is never lawful. -/
theorem art33_needs_committee (p : Bool) (n g : Option Date) (d : Date) :
    (Derogation.requirement false .art33).lawful p false n g d = false := by
  simp [Derogation.requirement, Requirement.lawful]

/-! ## Other prohibitions -/

/-- Art. 7(1): technical assistance, brokering, financing and insurance related to the Common
    Military List or Annex II, provided to or obtained from the DPRK, except ballistic-protection
    vehicles for Union personnel (Art. 7(2)) and Art. 8 authorisations. Art. 18: mining,
    refining and chemical services (Annex XII part A) and computer services (part B), except for
    missions (18(2)) and publicly funded development or denuclearisation services (18(3)).
    Art. 20: real property leased to or from the Government other than for diplomatic purposes.
    Art. 24: accounts, correspondent relations, offices and joint ventures with DPRK banks;
    Art. 26: to be ended by 31 May 2016; Art. 28(2): mission accounts closed by 11 April 2017;
    Art. 30: DPRK bank establishments in the Union; Art. 31: public bonds issued after
    19 February 2013; Art. 32: financing of trade. Art. 43: leasing, chartering, crew,
    flagging, classification, registration and insurance of vessels; Art. 44a: ship-to-ship
    transfers with DPRK-flagged vessels. -/
inductive Prohibition where
  | art7 | art18a | art18b | art20 | art24 | art30 | art31 | art32 | art43 | art44a
  deriving DecidableEq, Repr

/-- Exceptions that apply without authorisation. -/
def Prohibition.exempt : Prohibition → (missionOrPublicDevelopment : Bool) → Bool
  | .art7, x | .art18b, x | .art20, x => x
  | _, _ => false

/-- The derogation that may lift each prohibition, if any. -/
def Prohibition.derogation : Prohibition → Option Derogation
  | .art7 => some .art8_1
  | .art18a | .art18b => some .art19
  | .art24 => some .art25
  | .art32 => some .art33
  | .art43 => some .art44
  | _ => none

/-- Art. 31 (bonds) and Art. 44a (ship-to-ship transfers) admit no derogation. -/
theorem bonds_no_derogation : Prohibition.derogation .art31 = none := rfl
/-- Art. 44a: no derogation for ship-to-ship transfers. -/
theorem sts_no_derogation : Prohibition.derogation .art44a = none := rfl

/-- Art. 31: bonds issued after 19 February 2013. -/
def bondCovered (issuedOn : Date) : Bool := decide (⟨2013, 2, 19⟩ < issuedOn)

/-- Art. 38(1), (2): cargo inspection grounds; (4): no bunkering of DPRK vessels with reasonable
    grounds of prohibited cargo, unless necessary for humanitarian purposes. -/
def bunkeringLawful (dprkVessel reasonableGrounds humanitarian : Bool) : Bool :=
  !(dprkVessel && reasonableGrounds) || humanitarian

/-! ## No claims, review and duration -/

/-- Art. 53(1): listed persons, shipowners of vessels in Annexes XIV and XVIII, any other DPRK
    person including the Government, and persons acting for them. -/
def claims : ClaimsScope := { targetCountryPersons := true, sectoralTargets := true }

/-- Any DPRK company, listed or not, loses claims affected by the measures (unlike Türkiye). -/
theorem dprk_company_barred : claimBarred claims { targetCountryPerson := true } = true := rfl

/-- Decision (CFSP) 2016/849 has no expiry date: the regime is in force indefinitely. -/
theorem always_in_force (d : Date) : inForce (paramsFor .xv) d = true := rfl

end EuLaw.Sanctions.DPRK

/-! # Belarus: Regulation (EC) No 765/2006 -/

namespace EuLaw.Sanctions.Belarus

open EuLaw.Time EuLaw.Sanctions EuLaw.Sanctions.Skeleton

/-! ## Asset freeze (Arts. 2 to 8a) -/

/-- Art. 2(4) to (8): listing criteria, with the corresponding point of Art. 4(1) of Decision
    2012/642/CFSP. -/
inductive Criterion where
  /-- Art. 2(4), Decision point (a): serious human rights violations, repression of civil
      society and opposition, undermining democracy or the rule of law; associated and owned or
      controlled persons. -/
  | repression
  /-- Art. 2(5), point (b): benefiting from or supporting the Lukashenka regime. -/
  | regimeSupport
  /-- Art. 2(6)(a), point (c): facilitating illegal crossing of the Union's external borders or
      the transfer of prohibited or restricted goods into the Union. -/
  | instrumentalisation
  /-- Art. 2(6)(b), point (d): owned or controlled by persons under Art. 2(6)(a). -/
  | instrumentalisationOwned
  /-- Art. 2(6a)(a), point (ca): hybrid threats: information manipulation, attacks on democratic
      institutions or critical infrastructure, sabotage. -/
  | hybrid
  /-- Art. 2(6a)(b), point (cb): supporting persons under Art. 2(6a)(a). -/
  | hybridSupport
  /-- Art. 2(6a)(c), point (e): owned or controlled by persons under Art. 2(6a)(a) or (b). -/
  | hybridOwned
  /-- Art. 2(7), point (d): facilitating circumvention or significantly frustrating the
      measures. -/
  | frustrating
  /-- Art. 2(7a), point (da): the military and industrial complex of Belarus. -/
  | militaryIndustrial
  deriving DecidableEq, Repr

/-- Art. 2(8): association extends paragraphs 5, 6, 6a(a), 7 and 7a (paragraph 4 contains its
    own association limb). -/
def Criterion.associationExtends : Criterion → Bool
  | .regimeSupport | .instrumentalisation | .hybrid | .frustrating | .militaryIndustrial => true
  | _ => false

/-- The asset freeze:
    * Art. 3(1)(a) to (c) basic needs and fees, Art. 3(1)(d), (e) aviation (humanitarian and
      adoption flights, crisis meetings, emergency landings by EU carriers, air safety after
      consulting EASA), Art. 3(2) extraordinary expenses with two weeks' notice;
    * Art. 3a decisions (information within two weeks, Art. 3a(2));
    * Art. 4 crediting and additions (exemption); Art. 4a prior contracts, not for the benefit
      of a listed person and notified two weeks in advance; Art. 4b diplomatic purposes;
      Art. 4c firewall; Art. 4d intermediary bank;
    * Art. 1m: circumvention includes dolus eventualis;
    * Art. 3(3): information "of any authorisation", without a fixed period (`informDays`);
    * Decision 2012/642/CFSP Art. 8(1): until 28 February 2027. -/
def params : Params where
  offers
    | .basicNeeds | .legalFees | .holdingFees | .extraordinary | .diplomatic | .priorDecision
    | .priorContract | .crediting | .aviation | .firewall | .intermediaryBank => true
    | _ => false
  informDays := none
  priorContractNoticeDays := some 14
  circumvention := .dolusEventualis
  endDate := some ⟨2027, 2, 28⟩

/-- Art. 4d(1) and (2): release of funds frozen because a listed bank acted as intermediary or
    initiated the transfer. -/
structure IntermediaryRelease where
  /-- (1)(a), (2)(a): between two persons not listed in Annex I. -/
  partiesUnlisted : Bool
  /-- (1)(b): using accounts at credit institutions not listed (only paragraph 1). -/
  accountsUnlisted : Bool
  /-- (1)(c), (2)(b): not in breach of Art. 2(2) or Art. 1m. -/
  noBreach : Bool
  /-- Held by a central securities depository (excluded in both paragraphs). -/
  heldByCsd : Bool
  /-- Paragraph 2 (initiated through a listed bank) rather than paragraph 1. -/
  initiatedThroughListed : Bool
  /-- (2): beneficiary a national of a Member State, EEA country or Switzerland, or a permit
      holder there. -/
  beneficiaryEuEeaCh : Bool := true
  /-- (2): authorisations already granted to this applicant under paragraph 2. -/
  previousAuthorisations : Nat := 0

/-- Art. 4d: the conditions for an authorisation. -/
def IntermediaryRelease.authorisable (x : IntermediaryRelease) : Bool :=
  x.partiesUnlisted && x.noBreach && !x.heldByCsd &&
    (if x.initiatedThroughListed then x.beneficiaryEuEeaCh && x.previousAuthorisations == 0
     else x.accountsUnlisted)

/-- Art. 4d(2), fourth subparagraph: one authorisation per applicant. -/
theorem one_authorisation_per_applicant (x : IntermediaryRelease) (h1 : x.initiatedThroughListed = true)
    (h2 : 0 < x.previousAuthorisations) : x.authorisable = false := by
  have : (x.previousAuthorisations == 0) = false := by
    simp only [beq_eq_false_iff_ne]; omega
  simp [IntermediaryRelease.authorisable, h1, this]

/-- Information periods: two weeks for Art. 3a (Art. 3a(2)), one week for Art. 4d(2). -/
def informDaysFor : Ground → Option Nat
  | .priorDecision => some 14
  | .intermediaryBank => some 7
  | _ => none

/-- Art. 1m: accepting the possibility of circumvention suffices in Belarus. -/
theorem belarus_dolus_eventualis :
    circumvents params { objectOrEffect := true, acceptsPossibility := true } = true := rfl

/-- In Moldova the same conduct is not circumvention (Art. 9: knowingly and intentionally). -/
theorem moldova_needs_intent :
    circumvents Moldova.params { objectOrEffect := true, acceptsPossibility := true } = false :=
  rfl

/-! ## Export bans and dual-use goods (Arts. 1a to 1gd, 1s, 1sa) -/

/-- The export bans "to any person in Belarus or for use in Belarus", by list. -/
inductive ExportList where
  /-- Art. 1a: Annex III, equipment for internal repression. -/
  | repression
  /-- Art. 1ab: Common Military List. -/
  | military
  /-- Art. 1ba: firearms and ammunition (Annex I to Reg 258/2012, Annex XVI). -/
  | firearms
  /-- Art. 1bb: Annex XVIII, goods enhancing industrial capacities. -/
  | industrial
  /-- Art. 1c: Annex IV, monitoring and interception equipment (prior authorisation). -/
  | monitoring
  /-- Art. 1e: dual-use goods and technology. -/
  | dualUse
  /-- Art. 1f: Annex Va, military and technological enhancement. -/
  | annexVa
  /-- Art. 1fd: Annex XXIV, maritime navigation goods. -/
  | maritime
  /-- Art. 1g: Annex VI, tobacco production goods. -/
  | tobacco
  /-- Art. 1ga: Annex XXV, luxury goods above EUR 300 per item. -/
  | luxury
  /-- Art. 1gc: Annex XX, oil refining and gas liquefaction. -/
  | refining
  /-- Art. 1gd: Annex XXXII, software. -/
  | software
  /-- Art. 1s: Annex XIV, machinery. -/
  | machinery
  /-- Art. 1sa: Annex XVII, aviation and space. -/
  | aviation
  /-- Art. 1za: banknotes in an official currency of a Member State. -/
  | banknotes
  deriving DecidableEq, Repr

/-- Transit via Belarus of goods exported from the Union is also prohibited for these lists
    (Arts. 1ba(1a), 1bb(2) for Annex XIX, 1e(1a), 1f(1a), 1s(1a) for Annex XIVa, 1sa(1a)). -/
def ExportList.transitBanned : ExportList → Bool
  | .firearms | .industrial | .dualUse | .annexVa | .machinery | .aviation => true
  | _ => false

/-- Art. 1ga(3): luxury goods are covered only above EUR 300 per item, unless the Annex sets
    another value (amounts in euro cents). -/
def luxuryCovered (valuePerItem : Nat) (annexThreshold : Option Nat := none) : Bool :=
  decide (annexThreshold.getD 30000 < valuePerItem)

/-- EUR 300 exactly is not covered ("exceeds"). -/
theorem luxury_at_threshold : luxuryCovered 30000 = false := rfl
/-- Art. 1ga(3): one cent above EUR 300 is covered. -/
theorem luxury_above : luxuryCovered 30001 = true := rfl

/-- Purposes of the exemption of Arts. 1e(3) and 1f(3) (non-military use and end-user). -/
inductive ExemptPurpose where
  /-- (a) humanitarian purposes, health emergencies, urgent prevention or mitigation of events
      with a serious impact on health, safety or the environment, natural disasters. -/
  | humanitarianEmergency
  /-- (b) medical or pharmaceutical purposes, if not listed in Annex XXX. -/
  | medical
  deriving DecidableEq, Repr

/-- Purposes of the authorisations of Arts. 1e(4) (points (b) to (k)) and 1f(4) (points (b) to
    (h) and (j) to (l)). -/
inductive AuthPurpose where
  | space | civilNuclear | maritimeSafety | civilianTelecomNotPublic | euOwnedEntities
  | diplomatic | cyberSecurityEuOwned | softwareUpdates | consumerDevices
  /-- Medical or pharmaceutical purposes for goods listed in Annex XXX. -/
  | medicalAnnexXXX
  deriving DecidableEq, Repr

/-- Arts. 1e(5), 1f(5), 1fa(1b)(b): contracts concluded before 3 March 2022, authorisation
    requested before 1 May 2022. -/
def legacyContractDate : Date := ⟨2022, 3, 3⟩
def legacyRequestDate : Date := ⟨2022, 5, 1⟩

/-- An export of dual-use goods (Art. 1e) or Annex Va goods (Art. 1f). -/
structure DualUseExport where
  nonMilitary : Bool
  exemptPurpose : Option ExemptPurpose := none
  /-- The goods are common high priority items of Annex XXX. -/
  inAnnexXXX : Bool := false
  /-- Arts. 1e(3), 1f(3), second subparagraph: declared in the customs declaration and the first
      use per recipient notified. -/
  declaredAndNotified : Bool := true
  authPurpose : Option AuthPurpose := none
  authorised : Bool := false
  /-- Art. 1e(7)(i), 1f(7)(i): reasonable grounds that the end-user might be military, listed
      in Annex V, or the end-use military. -/
  militaryRisk : Bool := false
  /-- Art. 1e(7)(ii), 1f(7)(ii): intended for aviation or the space industry. -/
  aviationOrSpace : Bool := false
  contractOn : Option Date := none
  requestedOn : Option Date := none
  /-- Art. 1fa: the end-user is listed in Annex V. -/
  endUserAnnexV : Bool := false
  /-- Art. 1fa(1b)(a): necessary for urgent prevention or mitigation of a serious event. -/
  urgentPrevention : Bool := false

/-- Arts. 1e(5), 1f(5), 1fa(1b)(b): the legacy-contract condition. -/
def DualUseExport.legacy (x : DualUseExport) : Bool :=
  match x.contractOn, x.requestedOn with
  | some c, some r => decide (c < legacyContractDate) && decide (r < legacyRequestDate)
  | _, _ => false

/-- Arts. 1e, 1f and 1fa: the export is lawful. -/
def DualUseExport.lawful (x : DualUseExport) : Bool :=
  if x.endUserAnnexV then
    x.authorised && (x.urgentPrevention || x.legacy)
  else
    let exempt := x.nonMilitary && x.declaredAndNotified &&
      (match x.exemptPurpose with
       | some .humanitarianEmergency => true
       | some .medical => !x.inAnnexXXX
       | none => false)
    let authorisable := x.nonMilitary && x.authorised && !x.aviationOrSpace &&
      (!x.militaryRisk) &&
      (match x.authPurpose with
       | some .medicalAnnexXXX => x.inAnnexXXX
       | some _ => true
       | none => x.legacy)
    exempt || authorisable

/-- Annex XXX medical goods cannot use the exemption; they need an authorisation under point (k)
    or (l). -/
theorem annex_xxx_medical_needs_authorisation :
    DualUseExport.lawful { nonMilitary := true, exemptPurpose := some .medical, inAnnexXXX := true }
      = false := rfl

/-- Art. 1e(7)(ii): no authorisation for aviation or the space industry, whatever the purpose. -/
theorem no_authorisation_for_aviation (x : DualUseExport) (h1 : x.endUserAnnexV = false)
    (h2 : x.exemptPurpose = none) (h3 : x.aviationOrSpace = true) : x.lawful = false := by
  simp [DualUseExport.lawful, h1, h2, h3]

/-- Arts. 1e(5), 1f(5): the legacy window closed on 1 May 2022. -/
theorem legacy_request_too_late :
    ({ nonMilitary := true, authorised := true, contractOn := some ⟨2022, 1, 10⟩,
       requestedOn := some ⟨2022, 5, 2⟩ } : DualUseExport).lawful = false := rfl

/-- Art. 1s(3): the exporter notifies the first use of an exception (other than points (f) and
    (g)) within 30 days from the first export. -/
def machineryFirstUseNoticeDays : Nat := 30

/-! ## Import bans (Arts. 1aa, 1h, 1i, 1o to 1rc) -/

/-- Goods whose import, purchase or transfer from Belarus is prohibited. -/
inductive ImportList where
  /-- Art. 1aa: Common Military List. -/
  | military
  /-- Art. 1h: Annex VII mineral products and Annex XXIII crude oil. -/
  | mineralOil
  /-- Art. 1i: Annex VIII potash. -/
  | potash
  /-- Arts. 1o to 1r: wood (X), cement (XI), iron and steel (XII), rubber (XIII). -/
  | woodCementSteelRubber
  /-- Art. 1ra: Annex XXVII, goods diversifying Belarus's revenue. -/
  | revenueGoods
  /-- Art. 1rb: gold (Annexes XXI, XXII) exported after 1 July 2024. -/
  | gold
  /-- Art. 1rc: diamonds (Annex XXIX), as of 1 July 2024, including transit via Belarus. -/
  | diamonds
  deriving DecidableEq, Repr

/-- Arts. 1rb, 1rc: the date from which the gold and diamond bans apply. -/
def goldDiamondsFrom : Date := ⟨2024, 7, 1⟩

/-- Art. 1rb(1), (3): gold exported from Belarus on or before 1 July 2024 is not covered
    ("after 1 July 2024"). -/
def goldCovered (exportedOn : Date) : Bool := decide (goldDiamondsFrom < exportedOn)

/-- Art. 1ra(7): vehicles already in the Union on 1 July 2024 may be registered. -/
def vehicleRegistrable (inUnionOn : Date) : Bool := decide (inUnionOn ≤ ⟨2024, 7, 1⟩)

/-- Art. 1ra(9c), (9d): from 26 January 2026 until 31 December 2026, purchases or imports into
    Hungary of CN 2901 10 00 goods for exclusive use in Hungary, not resold outside Hungary. -/
def hungaryEthyleneExempt (d : Date) (exclusiveUseInHungary resoldAbroad : Bool) : Bool :=
  decide (⟨2026, 1, 26⟩ ≤ d) && decide (d ≤ ⟨2026, 12, 31⟩) && exclusiveUseInHungary
    && !resoldAbroad

/-- Art. 1ra(9c): the Hungarian exemption still runs on 11 December 2026. -/
theorem hungary_open_today : hungaryEthyleneExempt ⟨2026, 12, 11⟩ true false = true := by decide
/-- Art. 1ra(9c): it ends on 31 December 2026. -/
theorem hungary_closed_2027 : hungaryEthyleneExempt ⟨2027, 1, 1⟩ true false = false := by decide

/-! ## Legacy-contract clauses -/

/-- A clause allowing the execution of contracts concluded before a date, until an end date
    (`none`: until the contract's own expiry). -/
structure LegacyClause where
  concludedBefore : Date
  executeUntil : Option Date

/-- The clause covers the execution on `execution` of a contract concluded on `contract`. -/
def LegacyClause.covers (c : LegacyClause) (contract execution : Date) : Bool :=
  decide (contract < c.concludedBefore) &&
    (match c.executeUntil with | some u => decide (execution ≤ u) | none => true)

/-- The clause can still be relied on at `d`. -/
def LegacyClause.openOn (c : LegacyClause) (d : Date) : Bool :=
  match c.executeUntil with | some u => decide (d ≤ u) | none => true

/-- Art. 1aa(2)(b): imports of military goods under contracts before 20 July 2025. -/
def art1aa : LegacyClause := ⟨⟨2025, 7, 20⟩, none⟩
/-- Art. 1bb(3e): Annex XVIII goods under ten CN codes, contracts before 24 April 2026, until
    25 July 2026. -/
def art1bb : LegacyClause := ⟨⟨2026, 4, 24⟩, some ⟨2026, 7, 25⟩⟩
/-- Art. 1gd(3): Annex XXXII software, contracts before 25 February 2025, until 26 May 2025. -/
def art1gd : LegacyClause := ⟨⟨2025, 2, 25⟩, some ⟨2025, 5, 26⟩⟩
/-- Art. 1jc(10a): banking software, contracts before 24 October 2025, until 25 January 2026. -/
def art1jc10a : LegacyClause := ⟨⟨2025, 10, 24⟩, some ⟨2026, 1, 25⟩⟩
/-- Art. 1jc(10b): services to the Government under Art. 1jc(5a), contracts before
    24 October 2025, until 1 January 2026. -/
def art1jc10b : LegacyClause := ⟨⟨2025, 10, 24⟩, some ⟨2026, 1, 1⟩⟩
/-- Art. 1jc(10c): tourism services, contracts before 24 April 2026, until 25 June 2026. -/
def art1jc10c : LegacyClause := ⟨⟨2026, 4, 24⟩, some ⟨2026, 6, 25⟩⟩
/-- Art. 1ra(9e): Annex XXVII goods under fourteen CN codes, contracts before 24 April 2026,
    until 25 July 2026. -/
def art1ra9e : LegacyClause := ⟨⟨2026, 4, 24⟩, some ⟨2026, 7, 25⟩⟩
/-- Art. 1ra(9f): Annex XXVII goods under twelve CN codes, contracts before 24 July 2026, until
    25 October 2026. -/
def art1ra9f : LegacyClause := ⟨⟨2026, 7, 24⟩, some ⟨2026, 10, 25⟩⟩
/-- Art. 8g(2)(b): the no-re-export clause is not required in contracts concluded before
    1 July 2024, until their expiry. -/
def art8g : LegacyClause := ⟨⟨2024, 7, 1⟩, none⟩

/-- The time-limited clauses. -/
def timeLimited : List LegacyClause :=
  [art1bb, art1gd, art1jc10a, art1jc10b, art1jc10c, art1ra9e, art1ra9f]

/-- On 11 December 2026 every time-limited wind-down clause has expired. -/
theorem all_time_limited_expired :
    timeLimited.all (fun c => !c.openOn ⟨2026, 12, 11⟩) = true := by decide

/-- A contract concluded on the cut-off date itself is not covered ("before"). -/
theorem cutoff_day_excluded : art1ra9f.covers ⟨2026, 7, 24⟩ ⟨2026, 8, 1⟩ = false := by decide

/-! ## Financial measures (Arts. 1j to 1l, 1t to 1za) -/

/-- Issuers and borrowers under Arts. 1j and 1k. -/
inductive Issuer where
  /-- (a) the Republic of Belarus, its Government, public bodies, corporations or agencies. -/
  | state
  /-- (b) a major state-owned credit institution listed in Annex IX. -/
  | annexIXBank
  /-- (c) established outside the Union, owned for more than 50 % by (a) or (b); share in basis
      points. -/
  | subsidiary (shareBp : Nat)
  /-- (d) acting on behalf or at the direction of (a) to (c). -/
  | agent
  | other
  deriving DecidableEq, Repr

/-- Arts. 1j(c), 1k(1)(c): strictly more than 50 %. -/
def Issuer.covered : Issuer → Bool
  | .subsidiary s => decide (5000 < s)
  | .other => false
  | _ => true

/-- Arts. 1j, 1k: the cut-off date and maturity. -/
def financeCutoff : Date := ⟨2021, 6, 29⟩
def maxMaturityDays : Nat := 90

/-- Art. 1j: dealing in transferable securities or money-market instruments with a maturity
    exceeding 90 days issued after 29 June 2021 by a covered issuer. -/
def securitiesBanned (i : Issuer) (maturityDays : Nat) (issuedOn : Date) : Bool :=
  i.covered && decide (maxMaturityDays < maturityDays) && decide (financeCutoff < issuedOn)

/-- Art. 1k(1), (2): new loans or credit with a maturity exceeding 90 days after 29 June 2021,
    unless specifically financing non-prohibited trade. -/
def loanBanned (i : Issuer) (maturityDays : Nat) (madeOn : Date) (tradeFinance : Bool) : Bool :=
  securitiesBanned i maturityDays madeOn && !tradeFinance

/-- A 50/50 joint venture is not a covered subsidiary. -/
theorem exactly_half_not_covered : securitiesBanned (.subsidiary 5000) 365 ⟨2025, 1, 1⟩ = false := by
  decide

/-- A 90-day bill is outside Art. 1j. -/
theorem ninety_days_outside : securitiesBanned .state 90 ⟨2025, 1, 1⟩ = false := by decide

/-- Art. 1u(1), (4): deposits. Amounts in euro cents. -/
structure Depositor where
  belarusNationalOrResident : Bool := false
  belarusEstablished : Bool := false
  /-- Established outside the Union and owned for more than 50 % by Belarusian nationals or
      residents (basis points). -/
  belarusOwnedShareBp : Nat := 0
  /-- Art. 1u(4): national of a Member State, EEA country or Switzerland, or holder of a
      residence permit there. -/
  euEeaChOrPermit : Bool := false

/-- Art. 1u(1): EUR 100 000 per credit institution. -/
def depositCap : Nat := 10000000

def Depositor.covered (d : Depositor) : Bool :=
  !d.euEeaChOrPermit &&
    (d.belarusNationalOrResident || d.belarusEstablished || decide (5000 < d.belarusOwnedShareBp))

/-- Art. 1u(1): accepting a deposit is prohibited if the total deposits of the person at that
    institution would exceed EUR 100 000. -/
def depositBanned (d : Depositor) (existingTotal newDeposit : Nat) : Bool :=
  d.covered && decide (depositCap < existingTotal + newDeposit)

/-- Art. 1u(4): a Belarusian who is also a Member State national is outside Art. 1u(1). -/
theorem dual_national_exempt (x y : Nat) :
    depositBanned { belarusNationalOrResident := true, euEeaChOrPermit := true } x y = false := by
  simp [depositBanned, Depositor.covered]

/-- Art. 1u(1): a total of exactly EUR 100 000 is allowed ("exceeds"). -/
theorem deposit_at_cap_ok : depositBanned { belarusNationalOrResident := true } 9000000 1000000 = false := by
  decide

/-- Art. 1u(3): from 26 March 2025, Belarusians may not own, control or sit on the boards of
    Union crypto-asset wallet, account or custody providers; from 25 August 2026, of any Union
    crypto-asset service provider. -/
def cryptoGovernanceBanned (walletOrCustody : Bool) (d : Date) : Bool :=
  if walletOrCustody then decide (⟨2025, 3, 26⟩ ≤ d) else decide (⟨2026, 8, 25⟩ ≤ d)

/-- Art. 1u(3): since 25 August 2026 all crypto-asset service providers are covered. -/
theorem crypto_any_service_today : cryptoGovernanceBanned false ⟨2026, 12, 11⟩ = true := by decide

/-- Art. 1zf(3): the transaction ban with Belarusian crypto-asset service providers applies as of
    24 May 2026. -/
def cryptoProviderBanFrom : Date := ⟨2026, 5, 24⟩

/-- Art. 1t: public financing for trade with or investment in Belarus. Commitments before
    10 March 2022 and trade in food, agricultural, medical or humanitarian goods are exempt
    (Art. 1t(2)); an authorisation may be granted up to EUR 10 000 000 per project for Union SMEs
    (Art. 1t(3)). Amounts in cents. -/
def publicFinancingLawful (commitmentOn : Date) (foodAgriMedical euSme authorised : Bool)
    (amount : Nat) : Bool :=
  decide (commitmentOn < ⟨2022, 3, 10⟩) || foodAgriMedical
    || (euSme && authorised && decide (amount ≤ 1000000000))

/-- Art. 1t(3): one cent above EUR 10 000 000 cannot be authorised. -/
theorem sme_cap : publicFinancingLawful ⟨2026, 1, 1⟩ false true true 1000000001 = false := by decide

/-- Art. 1z(a): credit institutions reported deposits over EUR 100 000 by 27 May 2022 and update
    the amounts every 12 months. -/
def depositReportDue (lastReport : Date) : Date := lastReport.addMonths 12

/-! ## Services (Art. 1jc) -/

/-- Services restricted by Art. 1jc. -/
inductive Service where
  /-- (1) accounting, auditing, bookkeeping, tax, management consulting, public relations. -/
  | accounting
  /-- (2) architecture, engineering, technical testing, legal advisory, IT consultancy. -/
  | engineeringLegalIT
  /-- (3) advertising, market research, opinion polling. -/
  | advertising
  /-- (4) Annex XXVI software. -/
  | enterpriseSoftware
  /-- (4a) Earth observation, satellite navigation, AI, high-performance and quantum computing,
      as of 25 November 2025. -/
  | spaceAiComputing
  /-- (4b) managed security services, as of 25 May 2026. -/
  | managedSecurity
  /-- (4c) services directly related to tourism activities in Belarus (to anyone). -/
  | tourism
  /-- (5a) any other service to the Government: prior authorisation. -/
  | otherService
  deriving DecidableEq, Repr

/-- The date from which a service restriction applies. -/
def Service.appliesFrom : Service → Option Date
  | .spaceAiComputing => some ⟨2025, 11, 25⟩
  | .managedSecurity => some ⟨2026, 5, 25⟩
  | _ => none

/-- Status of a service. -/
inductive Status where
  | allowed | needsAuthorisation | prohibited
  deriving DecidableEq, Repr

/-- Art. 1jc: the status of providing service `s` on `d`. Paragraphs 1 to 4b and 5a concern the
    Government and its public bodies and agents (`toGovernment`); paragraph 4c applies to
    anyone. Exceptions: (5b) consular or diplomatic representation of Belarus in a Member State
    for (5a); (7), (8) rights of defence and access to proceedings for (1) and (2). Derogations
    (11) to (14) are authorisations. Legacy clauses are separate (`art1jc10a` to `art1jc10c`). -/
def serviceStatus (s : Service) (toGovernment : Bool) (d : Date)
    (belarusMissionInMS defenceOrProceedings : Bool := false) : Status :=
  let started := match s.appliesFrom with | some f => decide (f ≤ d) | none => true
  if !started then .allowed
  else match s with
    | .tourism => .prohibited
    | .otherService =>
        if toGovernment && !belarusMissionInMS then .needsAuthorisation else .allowed
    | .accounting | .engineeringLegalIT =>
        if toGovernment && !defenceOrProceedings then .prohibited else .allowed
    | _ => if toGovernment then .prohibited else .allowed

/-- Managed security services to the Government became prohibited on 25 May 2026. -/
theorem managed_security_before : serviceStatus .managedSecurity true ⟨2026, 5, 24⟩ = .allowed := by
  decide
/-- Art. 1jc(4b): from 25 May 2026. -/
theorem managed_security_after : serviceStatus .managedSecurity true ⟨2026, 5, 25⟩ = .prohibited := by
  decide

/-- Art. 1jc(4c): tourism services are prohibited whoever the client. -/
theorem tourism_to_private : serviceStatus .tourism false ⟨2026, 12, 11⟩ = .prohibited := by decide

/-- Art. 1jc(7): legal advice for the defence of the Government in proceedings stays allowed. -/
theorem defence_allowed :
    serviceStatus .engineeringLegalIT true ⟨2026, 12, 11⟩ false true = .allowed := by decide

/-! ## Transactions with Annex XV entities (Art. 1zb) -/

/-- Art. 1zb(1a): exceptions. -/
inductive ZbException where
  /-- (a) diplomatic and consular representations, international organisations. -/
  | diplomatic
  /-- (b) Member State nationals resident in Belarus since before 24 February 2022. -/
  | longTermResident
  /-- (c) pharmaceutical, medical, agricultural and food products allowed to Belarus. -/
  | foodMedical
  /-- (d) access to proceedings in a Member State, recognition or enforcement. -/
  | proceedings
  /-- (e) humanitarian purposes. -/
  | humanitarian
  /-- (f) receiving payments due by the entity under contracts performed before
      24 April 2026. -/
  | paymentsDue
  /-- (g) reasonable legal fees. -/
  | legalFees
  /-- (h) state-funded cultural intermediaries of the Member States. -/
  | cultural
  deriving DecidableEq, Repr

/-- Art. 1zb(1), (1a)(f), (2): a transaction with `entity` (listed in Annex XV from `from`, or a
    Belarus-established subsidiary owned for more than 50 % by it) on `d`. -/
def zbProhibited (listedOrSubsidiaryShareBp : Option Nat) (from_ d : Date)
    (exc : Option ZbException) (contractPerformedOn : Option Date := none)
    (divestmentAuthorised : Bool := false) : Bool :=
  let covered := match listedOrSubsidiaryShareBp with
    | none => true
    | some s => decide (5000 < s)
  let excepted := match exc with
    | some .paymentsDue =>
        match contractPerformedOn with
        | some p => decide (p < ⟨2026, 4, 24⟩)
        | none => false
    | some _ => true
    | none => false
  covered && decide (from_ ≤ d) && !excepted && !divestmentAuthorised

/-- Art. 1zb(1a)(f): payments under contracts performed on or after 24 April 2026 are not excepted. -/
theorem zb_payments_cutoff :
    zbProhibited none ⟨2026, 4, 24⟩ ⟨2026, 12, 1⟩ (some .paymentsDue) (some ⟨2026, 5, 1⟩) = true := by
  decide

/-! ## Road transport (Art. 1zc) -/

/-- Where a road transport undertaking is established. -/
inductive Establishment where
  | belarus | union | other
  deriving DecidableEq, Repr

/-- A road haulage operation within the Union, including transit. -/
structure Haulage where
  establishment : Establishment
  /-- Art. 1zc(1a): trailers or semi-trailers registered in Belarus. -/
  belarusTrailer : Bool := false
  /-- Share owned by Belarusian persons (basis points). -/
  belarusShareBp : Nat := 0
  establishedOn : Date := ⟨2000, 1, 1⟩
  /-- Art. 1zc(2a): the Belarusian owners are also Member State nationals or permit holders. -/
  ownersEuOrPermit : Bool := false
  /-- Art. 1zc(2): mail as a universal service. -/
  universalMail : Bool := false
  /-- Art. 1zc(4)(a) to (d): authorisation for energy and metals, food and medicines,
      humanitarian purposes, diplomatic representations. -/
  authorised : Bool := false

/-- Art. 1zc(1b), (1c): 25 %. -/
def ownershipThreshold : Nat := 2500

/-- Art. 1zc(1c): from 2 August 2024 for undertakings established after 8 April 2022. -/
def ownershipBanFrom : Date := ⟨2024, 8, 2⟩
def ownershipCutoff : Date := ⟨2022, 4, 8⟩

/-- Art. 1zc: the haulage is lawful on `d`. -/
def haulageLawful (h : Haulage) (d : Date) : Bool :=
  match h.establishment with
  | .belarus => h.universalMail || h.authorised
  | _ =>
    (!h.belarusTrailer || h.authorised) &&
    (h.establishment != .union || h.ownersEuOrPermit ||
      !(decide (ownershipThreshold ≤ h.belarusShareBp) && decide (ownershipCutoff < h.establishedOn)
        && decide (ownershipBanFrom ≤ d)))

/-- Art. 1zc(1b): admission as a road transport undertaking is refused at 25 % Belarusian
    ownership; Art. 1zc(1b), second subparagraph: an undertaking established before
    8 April 2022 may change its capital only if the Belarusian share stays below 25 %. -/
def admissible (belarusShareBp : Nat) (ownersEuOrPermit : Bool) : Bool :=
  ownersEuOrPermit || decide (belarusShareBp < ownershipThreshold)

def capitalChangeAllowed (oldBp newBp : Nat) : Bool :=
  decide (newBp ≤ oldBp) || decide (newBp < ownershipThreshold)

/-- A Union haulier founded in 2023 and owned 25 % by Belarusians may not operate since
    2 August 2024; at 24.99 % it may. -/
theorem quarter_owned_banned :
    haulageLawful { establishment := .union, belarusShareBp := 2500, establishedOn := ⟨2023, 3, 1⟩ }
      ⟨2026, 12, 11⟩ = false := by decide
/-- Art. 1zc(1c): below 25 % the haulier may operate. -/
theorem below_quarter_ok :
    haulageLawful { establishment := .union, belarusShareBp := 2499, establishedOn := ⟨2023, 3, 1⟩ }
      ⟨2026, 12, 11⟩ = true := by decide

/-- A Union haulier established before 8 April 2022 is not caught by Art. 1zc(1c). -/
theorem old_haulier_ok :
    haulageLawful { establishment := .union, belarusShareBp := 9000, establishedOn := ⟨2020, 1, 1⟩ }
      ⟨2026, 12, 11⟩ = true := by decide

/-- A Belarusian haulier needs an Art. 1zc(4) authorisation (or universal mail). -/
theorem belarus_haulier_needs_authorisation (h : Haulage) (d : Date)
    (he : h.establishment = .belarus) (hm : h.universalMail = false) (ha : h.authorised = false) :
    haulageLawful h d = false := by
  simp [haulageLawful, he, hm, ha]

/-! ## Aviation (Arts. 8b, 8c) -/

/-- Art. 8b: aircraft operated by Belarusian air carriers, including as marketing carriers in
    code-share or blocked-space arrangements, may not land in, take off from or overfly the
    Union, except emergencies (8b(2)) or an authorisation for humanitarian or consistent purposes
    (Art. 8c). -/
def flightLawful (belarusCarrier emergency authorised : Bool) : Bool :=
  !belarusCarrier || emergency || authorised

/-! ## No claims, damages, no-Belarus clause, due diligence, reporting -/

/-- Art. 8d(1)(a) to (e): listed persons, sectoral targets (Arts. 1j, 1k, 1l, 1zb, Annexes V,
    IX, XV), any other Belarusian person including the Government, persons acting for them, and
    third-country suppliers of prohibited goods (except from partner countries of Annex Vba). -/
def claims : ClaimsScope :=
  { targetCountryPersons := true, sectoralTargets := true, prohibitedSuppliers := true }

/-- The Belarus clause is the widest of the five regimes. -/
theorem claims_widest (s : ClaimsScope) (c : Claimant) (h : claimBarred s c = true) :
    claimBarred claims c = true :=
  claimBarred_mono (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) c h

/-- Art. 8h: Union persons may recover damages caused by claims of barred persons in
    third-country courts; Art. 8k: a Member State court may hear such a claim exceptionally,
    where no court has jurisdiction otherwise and the case has a sufficient connection
    (forum necessitatis). -/
def forumNecessitatis (otherJurisdiction sufficientConnection : Bool) : Bool :=
  !otherJurisdiction && sufficientConnection

/-- Art. 8g(1): exporters of Annexes XVI, XVII, XXVIII, XXX goods and firearms to third countries
    must contractually prohibit re-export to Belarus, unless the destination is a partner country
    (Annex Vba), the contract predates 1 July 2024 (until expiry), the contract concerns five CN
    codes of Annex XXX, or it is a public contract with a third-country authority or an
    international organisation (Art. 8g(3); reported within two weeks, Art. 8g(4)). -/
def noBelarusClauseRequired (partnerCountry fiveCnCodes publicContract : Bool)
    (contractOn : Date) : Bool :=
  !partnerCountry && !fiveCnCodes && !publicContract && decide (art8g.concludedBefore ≤ contractOn)

/-- Art. 8ga(1a), (3a): risk assessment and policies apply from 2 January 2025 for Annex XXX and
    from 26 May 2025 for Annex XXXI. -/
def dueDiligenceFrom (annexXXXI : Bool) : Date :=
  if annexXXXI then ⟨2025, 5, 26⟩ else ⟨2025, 1, 2⟩

/-- Art. 8j(1)(a): information to the competent authority within two weeks of acquiring it;
    Art. 8j(3): the Member State transmits it to the Commission within one month. -/
def operatorReportDays : Nat := 14

def commissionTransmissionDue (received : Date) : Date := received.addMonths 1

/-! ## Further sectoral rules -/

/-- Art. 1gc(5): in duly justified emergencies Annex XX goods may be exported without prior
    authorisation if the exporter notifies the competent authority within five working days
    after the export (day number of the last day). -/
def refiningEmergencyNoticeEnd (hol : List Date) (exportedOn : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol exportedOn.toDays 5

/-- Art. 1gb(1), (2): new participations, loans, joint ventures or investment services in the
    Belarusian energy sector, unless authorised for critical energy supply or transport into the
    Union, or for entities owned by Union companies. -/
def energyInvestmentLawful (criticalSupplyOrEuOwned authorised : Bool) : Bool :=
  criticalSupplyOrEuOwned && authorised

/-- Art. 1ja: transactions with the Central Bank of Belarus on reserves or assets, unless
    authorised as strictly necessary for the financial stability of the Union or the Member State,
    the intention being notified to the other Member States and the Commission immediately. -/
def centralBankTransactionLawful (financialStability authorised notifiedIntention : Bool) : Bool :=
  financialStability && authorised && notifiedIntention

/-- Art. 1l: insurance to the State, except compulsory or third-party liability insurance for
    risks situated in the Union, and insurance for Belarusian missions in the Union. -/
def insuranceLawful (toState compulsoryEuRisk mission : Bool) : Bool :=
  !toState || compulsoryEuRisk || mission

/-- Arts. 1x(2), 1y(2): the CSD and euro-securities bans do not reach Member State nationals or
    permit holders (and, for Art. 1y, EEA and Swiss nationals); issued after 12 April 2022. -/
def securitiesSaleBanned (belarusianClient exemptPerson : Bool) (issuedOn : Date) : Bool :=
  belarusianClient && !exemptPerson && decide (⟨2022, 4, 12⟩ < issuedOn)

/-- Art. 1za(2): banknotes may be exported for travellers' personal use, official purposes of
    missions, or publicly funded civil society and media promoting democracy. -/
def banknotesLawful (personalTravel official publiclyFundedCivilSociety : Bool) : Bool :=
  personalTravel || official || publiclyFundedCivilSociety

/-- Art. 1sa(6): aircraft financial leases concluded before 5 August 2023 may be executed with
    an authorisation, if strictly necessary for lease repayments to an unsanctioned Union lessor
    and no economic resources go to the Belarusian counterpart (except the transfer of ownership
    after full reimbursement). -/
def leaseExecutionAuthorisable (leaseOn : Date) (repaymentsToUnionLessor noResources : Bool) :
    Bool :=
  decide (leaseOn < ⟨2023, 8, 5⟩) && repaymentsToUnionLessor && noResources

/-- Art. 1v(1)(c): deposits for extraordinary expenses need two weeks' prior notification; the
    other grounds of Art. 1v(1) and Art. 1w (humanitarian, civil society) are purposes determined
    by the competent authority. -/
def depositDerogationNoticeDays : Nat := 14

/-- Art. 8da: the divestment derogations expired on 31 December 2024. -/
def divestmentOpen (d : Date) : Bool := decide (d ≤ ⟨2024, 12, 31⟩)

/-- Art. 8da is spent on 11 December 2026. -/
theorem divestment_spent : divestmentOpen ⟨2026, 12, 11⟩ = false := by decide

/-! ## Catalogue of authorisation-type derogations -/

/-- The authorisation-type derogations of the sectoral measures, with their information
    periods; the purposes are inputs. -/
inductive Derogation where
  /-- Art. 1a(3): repression equipment for humanitarian or protective use. -/
  | art1a_3
  /-- Arts. 1ab(2), 1b(2): non-lethal military equipment, protected vehicles (prior approval). -/
  | art1ab_2
  /-- Art. 1bb(8) to (14b): Annex XVIII goods (medical, humanitarian, leased areas, civil
      nuclear, medical devices, household use, food production, telecoms; transit to
      Azerbaijan from Hungary), information within two weeks (Art. 1bb(16)), and no
      authorisation with grounds of military end use (Art. 1bb(15)). -/
  | art1bb
  /-- Art. 1c: Annex IV monitoring equipment (two weeks), refused if used for repression. -/
  | art1c
  /-- Arts. 1e(4), (5), 1f(4), (5), 1fa(1b): dual-use and Annex Va (Regulation 2021/821
      procedures, valid throughout the Union; maritime safety information within two weeks,
      Art. 1fc(3a)). -/
  | art1e1f
  /-- Art. 1ga(6): cultural goods on loan (two weeks). -/
  | art1ga_6
  /-- Art. 1gb(2): energy sector investments (two weeks). -/
  | art1gb_2
  /-- Art. 1gc(4): refining goods for urgent prevention (two weeks). -/
  | art1gc_4
  /-- Art. 1gd(4): software for critical energy supply (two weeks). -/
  | art1gd_4
  /-- Art. 1ja(2): Central Bank transactions (immediate notice of the intention). -/
  | art1ja_2
  /-- Art. 1jc(5a), (11) to (14): services (two weeks, Art. 1jc(15)). -/
  | art1jc
  /-- Art. 1k(3): loans for the civilian population or reserve requirements (two weeks). -/
  | art1k_3
  /-- Art. 1ra(4), (5), (10), (11): personal imports, vehicles, civil nuclear, medical device
      components (two weeks for (10) and (11)). -/
  | art1ra
  /-- Arts. 1rb(7), 1rc(5): cultural goods on loan. -/
  | art1rb1rc
  /-- Art. 1s(4), (4a), (4b): machinery (two weeks). -/
  | art1s
  /-- Art. 1sa(6) to (7b): aircraft leases, titanium, satellites, medical, leased areas (two
      weeks, Art. 1sa(8)). -/
  | art1sa
  /-- Art. 1t(3): public financing for SMEs up to EUR 10 000 000 (two weeks). -/
  | art1t_3
  /-- Arts. 1v, 1w: deposits and payment services (two weeks; extraordinary expenses with two
      weeks' notice). -/
  | art1v1w
  /-- Art. 1zb(1b): divestment from Annex XV entities. -/
  | art1zb_1b
  /-- Art. 1zc(4): road transport (two weeks). -/
  | art1zc_4
  /-- Art. 8c: flights. -/
  | art8c
  /-- Art. 8da: divestment until 31 December 2024 (two weeks). -/
  | art8da
  deriving DecidableEq, Repr

def Derogation.requirement : Derogation → Requirement
  | .art1bb | .art1c | .art1ga_6 | .art1gb_2 | .art1gc_4 | .art1gd_4 | .art1jc | .art1k_3
  | .art1ra | .art1s | .art1sa | .art1t_3 | .art1zc_4 => { informDays := some 14 }
  | .art1v1w => { informDays := some 14 }
  | .art8da => { informDays := some 14, expiredAfter := some ⟨2024, 12, 31⟩ }
  | _ => {}

/-- Art. 8da can no longer be used. -/
theorem art8da_expired (p c : Bool) (n g : Option Date) :
    (Derogation.requirement .art8da).lawful p c n g ⟨2026, 12, 11⟩ = false := by
  have h : ¬ (⟨2026, 12, 11⟩ : Date) ≤ ⟨2024, 12, 31⟩ := by decide
  simp [Derogation.requirement, Requirement.lawful, h]

/-- Art. 1h(3): purchases in Belarus of Annex VII mineral products for the essential needs of
    the purchaser or of humanitarian projects in Belarus are exempt; Art. 1h(5): the ban is
    without prejudice to pipeline transit of Russian crude oil (CN 2709 00) into Member States
    until the Council applies Art. 3m(1), (2) of Regulation 833/2014 to it. -/
def mineralImportLawful (essentialNeedsInBelarus pipelineRussianCrude : Bool) : Bool :=
  essentialNeedsInBelarus || pipelineRussianCrude

/-- Art. 1i and Arts. 1o to 1r admit no exemption or derogation in the Regulation (apart from the
    expired Art. 8da). -/
def importExceptionsAvailable : ImportList → Bool
  | .potash | .woodCementSteelRubber => false
  | _ => true

/-! ## Review and duration -/

/-- Decision 2012/642/CFSP Art. 8(1): in force on 11 December 2026; Art. 8a(4): Annex I is reviewed at least every 12 months (`nextReviewDue`). -/
theorem in_force_today : inForce params ⟨2026, 12, 11⟩ = true := by decide

/-- Decision 2012/642/CFSP Art. 8(1): no longer in force after 28 February 2027 without renewal. -/
theorem lapses_march_2027 : inForce params ⟨2027, 3, 1⟩ = false := by decide

/-- Art. 10: jurisdiction is the usual five connecting factors (`Reg269.applies`). -/
def applies (c : Reg269.Connection) : Bool := Reg269.applies c

/-! ### Art. 57 of 32017R1509: entry into force -/

/-- Art. 57 of 32017R1509: publication in the Official Journal on 31 August 2017. -/
def art57Publication : EuLaw.Time.Date := ⟨2017, 8, 31⟩

/-- Art. 57 of 32017R1509: entry into force on the day following its publication, that is 1 September 2017. -/
def art57EntryIntoForce : EuLaw.Time.Date := ⟨2017, 9, 1⟩

/-! ### Art. 20 of 32023R0888: entry into force -/

/-- Art. 20 of 32023R0888: publication in the Official Journal on 2 May 2023. -/
def art20Publication : EuLaw.Time.Date := ⟨2023, 5, 2⟩

/-- Art. 20 of 32023R0888: entry into force on the day following its publication, that is 3 May 2023. -/
def art20EntryIntoForce : EuLaw.Time.Date := ⟨2023, 5, 3⟩

/-! ### Art. 18 of 32019R1890: entry into force -/

/-- Art. 18 of 32019R1890: publication in the Official Journal on 12 November 2019. -/
def art18Publication : EuLaw.Time.Date := ⟨2019, 11, 12⟩

/-- Art. 18 of 32019R1890: entry into force on the day following its publication, that is 13 November 2019. -/
def art18EntryIntoForce : EuLaw.Time.Date := ⟨2019, 11, 13⟩

/-! ### Art. 12 of 32013R0401: entry into force -/

/-- Art. 12 of 32013R0401: publication in the Official Journal on 3 May 2013. -/
def art12Publication : EuLaw.Time.Date := ⟨2013, 5, 3⟩

/-- Art. 12 of 32013R0401: entry into force on the day of its publication, that is 3 May 2013. -/
def art12EntryIntoForce : EuLaw.Time.Date := ⟨2013, 5, 3⟩

/-! ### Art. 11 of 32006R0765: entry into force -/

/-- Art. 11 of 32006R0765: publication in the Official Journal on 20 May 2006. -/
def art11Publication : EuLaw.Time.Date := ⟨2006, 5, 20⟩

/-- Art. 11 of 32006R0765: entry into force on the day of its publication, that is 20 May 2006. -/
def art11EntryIntoForce : EuLaw.Time.Date := ⟨2006, 5, 20⟩

/-! ### Art. 56 of 32017R1509: repeal -/

/-- Art. 56 of 32017R1509: Regulation (EC) No 329/2007 is repealed. -/
def art56Repealed : String := "Regulation (EC) No 329/2007"

/-! ### Art. 11 of 32013R0401: repeal -/

/-- Art. 11 of 32013R0401: Regulation (EC) No 194/2008 is repealed. -/
def art11Repealed : String := "Regulation (EC) No 194/2008"

end EuLaw.Sanctions.Belarus

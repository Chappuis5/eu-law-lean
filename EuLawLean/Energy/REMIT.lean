import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) No 1227/2011 (REMIT): wholesale energy market integrity and transparency

Source: OJ L 326, 8.12.2011, p. 1, consolidated version 02011R1227-20250205 retrieved from CELLAR
on 10 December 2026 (in force; CELLAR flag `resource_legal_in-force` = true), as amended by:

* Regulation (EU) 2024/1106 (OJ L, 2024/1106, 17.4.2024), "REMIT II": in force on 7 May 2024
  (Art. 3(1)); Arts. 7a to 7e (LNG) apply from 1 January 2025 and Art. 15(2) from 8 November
  2024 (Art. 3(2)(b), (c)); Art. 4a(1) to (7) and Art. 9a(1) to (5) (authorisation of IIPs and
  RRMs) apply from the entry into force of the delegated act (Art. 3(2)(a)), which is Commission
  Delegated Regulation (EU) 2026/255 (OJ L, 2026/255, 9.4.2026), in force on 29 April 2026.
* Regulation (EU) 2024/1789 (hydrogen and gas market recast), Art. 83: "electricity or natural
  gas" becomes "electricity, hydrogen or natural gas" in Arts. 2(1)(b), 2(4), 2(5), 3(3), 3(4)(c),
  4(1) and 8(5); applicable from 5 February 2025 (Art. 89(1)), the date of the consolidation.

Implementing acts: Implementing Regulation (EU) 2026/256 on data reporting (repealing Implementing
Regulation (EU) No 1348/2014; its Art. 6 applies from 1 January 2027, Arts. 3, 4(2), 7(2), 8(5),
10(6) and the Annex from 29 October 2027). Delegated Regulation 2026/255 applies its Arts. 3 to 8
and 10 to 39 from 29 October 2027; IIPs and RRMs already registered must apply for authorisation
before 29 April 2028 (its Art. 8(1)). Pending: the Commission report COM(2026) 488 of 18 September
2026 under Art. 21a(2) on criminal penalties (due 1 June 2025) is a report, not a proposal; no
amending proposal is pending.

Corrections to the brief: Art. 18(5) sets the minimum maxima for legal persons at 15 % (Arts. 3
and 5), 2 % (Arts. 4 and 15) and 1 % (Arts. 8 and 9) of total annual turnover, not 15 / 10 / 5 %;
the natural person amounts are EUR 5 000 000, 1 000 000 and 500 000 (Art. 18(4)); both are
"at least" figures for the national maximum, subject to a cap of 20 % of turnover or income.
Suspicious order and transaction reports (Art. 15) are due "without further delay and in any event
no later than four weeks" from awareness.

Case law: the definition of "precise nature" (Art. 2(1), second subparagraph, as amended) mirrors
Art. 7(2) and (3) of the Market Abuse Regulation and codifies C-19/11 Geltl (intermediate steps of
a protracted process) and C-628/13 Lafonta (the information need not indicate the direction of
the price movement). Precision and price significance are taken as inputs.

Modelled:
* key dates and the date-dependent scope (hydrogen, storage, coupling, cancelled orders,
  benchmarks): Arts. 2(4), 2(5), 3(1), 22 and the amending acts' application rules;
* inside information (Art. 2(1)), insider trading (Art. 3), disclosure (Art. 4);
* market manipulation and attempts (Arts. 2(2), 2(3), 5);
* data reporting channels (Art. 8(1), (3), (4)) and registration (Art. 9), including the
  third-country representative;
* IIP and RRM authorisation and withdrawal (Arts. 4a, 9a, with Delegated Regulation 2026/255,
  Art. 10(3), (4));
* STORs (Art. 15), ACER investigatory competence and NRA objections (Art. 13(3) to (11)),
  seals (Art. 13a(3)), periodic penalty payments (Art. 13g);
* administrative penalties (Art. 18(3) to (5)).

Not modelled: market monitoring and information sharing (Arts. 7, 10 to 12), professional secrecy
(Art. 17), the content of the delegated and implementing acts, LNG price assessment methodology.
-/

namespace EuLaw.Energy.REMIT

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Key dates -/

/-- Publication of the original Regulation in the Official Journal (8 December 2011). -/
def publication : Date := ⟨2011, 12, 8⟩
/-- Art. 22: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := ⟨2011, 12, 28⟩
/-- Publication of Regulation (EU) 2024/1106 (17 April 2024). -/
def remit2Publication : Date := ⟨2024, 4, 17⟩
/-- Regulation 2024/1106, Art. 3(1): entry into force of the REMIT II amendments. -/
def remit2InForce : Date := ⟨2024, 5, 7⟩
/-- Art. 9(1), second subparagraph, and Regulation 2024/1106, Art. 3(2)(c): third-country
    representatives by 8 November 2024; Art. 15(2) applies from the same day. -/
def november2024 : Date := ⟨2024, 11, 8⟩
/-- Regulation 2024/1106, Art. 3(2)(b): Arts. 7a to 7e (LNG) apply from 1 January 2025. -/
def lngApplication : Date := ⟨2025, 1, 1⟩
/-- Regulation 2024/1789, Art. 89(1): hydrogen is covered from 5 February 2025. -/
def hydrogenApplication : Date := ⟨2025, 2, 5⟩
/-- Arts. 4(4a), 4a(8), 8(1a), 9a(6), 12(2), 15(5): deadlines of 8 May 2025. -/
def may2025 : Date := ⟨2025, 5, 8⟩
/-- Art. 18(2): notification by Member States without administrative fines, by 8 May 2026. -/
def may2026 : Date := ⟨2026, 5, 8⟩
/-- Publication of Delegated Regulation (EU) 2026/255 (9 April 2026). -/
def delegatedPublication : Date := ⟨2026, 4, 9⟩
/-- Entry into force of Delegated Regulation 2026/255 (twentieth day following publication):
    from then, Arts. 4a(1) to (7) and 9a(1) to (5) apply. -/
def authorisationApplication : Date := ⟨2026, 4, 29⟩
/-- Delegated Regulation 2026/255, Art. 8(1): already registered IIPs and RRMs apply for
    authorisation before 29 April 2028 (the last day to apply is 28 April 2028). -/
def reauthorisationLimit : Date := ⟨2028, 4, 29⟩
/-- Art. 18(9): first Commission report on penalties by 8 May 2027, then every three years. -/
def penaltiesReport (k : Nat) : Date := ⟨2027 + 3 * k, 5, 8⟩
/-- Art. 21a(1): review by 1 June 2027 and every five years thereafter. -/
def review (k : Nat) : Date := ⟨2027 + 5 * k, 6, 1⟩

/-- Art. 22: the Regulation entered into force on the 20th day following its publication. -/
theorem entryIntoForce_eq : publication.addDays 20 = entryIntoForce := by decide

/-- Regulation 2024/1106, Art. 3(1): in force on the twentieth day following publication. -/
theorem remit2InForce_eq : remit2Publication.addDays 20 = remit2InForce := by decide

/-- Delegated Regulation 2026/255 entered into force on 29 April 2026, so Arts. 4a(1) to (7) and
    9a(1) to (5) apply from that day. -/
theorem authorisationApplication_eq : delegatedPublication.addDays 20 = authorisationApplication :=
  by decide

/-- Art. 18(9) and Art. 21a(1): the three-year and five-year reporting cycles meet in 2042. -/
theorem reports_cycle : (penaltiesReport 5).year = (review 3).year := by decide

/-! ## Wholesale energy products (Art. 2(4) and (5)) -/

/-- The energy commodities. -/
inductive Commodity where
  | electricity | naturalGas | hydrogen
  deriving DecidableEq, Repr

/-- Art. 2(4): supply, transportation or storage contracts. -/
inductive ContractType where
  | supply | transportation | storage
  deriving DecidableEq, Repr

/-- Art. 2(5), second subparagraph: plants of a final customer with a consumption capacity of
    less than 600 GWh per year are not taken into account when they do not exert a joint influence
    on wholesale prices (different relevant geographical markets). -/
def plantThresholdGWh : Nat := 600

/-- A plant of a final customer: its consumption capacity (GWh per year) and whether it exerts a
    joint influence on prices with the customer's other plants. -/
structure Plant where
  capacityGWh : Nat
  jointInfluence : Bool
  deriving DecidableEq, Repr

/-- Art. 2(5): whether a plant counts in the customer's consumption capacity. -/
def Plant.counts (p : Plant) : Bool := p.capacityGWh ≥ plantThresholdGWh || p.jointInfluence

/-- Art. 2(5): consumption capacity of a final customer as a single economic entity. -/
def consumptionCapacity (plants : List Plant) : Nat :=
  (plants.filter Plant.counts).foldr (fun p acc => p.capacityGWh + acc) 0

/-- A contract or derivative to be classified under Art. 2(4). -/
structure Contract where
  commodity : Commodity
  type : ContractType
  derivative : Bool
  /-- Delivery (supply), production, trading or delivery (derivatives), transportation or
      storage in the Union. -/
  inUnion : Bool
  /-- Electricity which may result in delivery in the Union through single day-ahead or intraday
      coupling (added by Regulation 2024/1106). -/
  viaCoupling : Bool := false
  /-- A supply or distribution contract for the use of a final customer. -/
  finalCustomer : Bool := false
  /-- The final customer's plants (Art. 2(5)), relevant only if `finalCustomer`. -/
  plants : List Plant := []
  /-- The date at which the classification is made. -/
  date : Date
  deriving Repr

/-- The commodity is within REMIT at the date: hydrogen only from 5 February 2025. -/
def Commodity.covered (c : Commodity) (d : Date) : Bool :=
  match c with
  | .hydrogen => decide (hydrogenApplication ≤ d)
  | _ => true

/-- The contract type is within REMIT at the date: storage only from 7 May 2024. -/
def ContractType.covered (t : ContractType) (d : Date) : Bool :=
  match t with
  | .storage => decide (remit2InForce ≤ d)
  | _ => true

/-- Art. 2(4): territorial link with the Union, including electricity via market coupling (from
    7 May 2024, supply contracts and derivatives only). -/
def Contract.linked (c : Contract) : Bool :=
  c.inUnion ||
    (c.viaCoupling && c.commodity == .electricity && c.type == .supply &&
      decide (remit2InForce ≤ c.date))

/-- Art. 2(4): whether the contract is a wholesale energy product. Final customer supply
    contracts are excluded unless the customer's consumption capacity exceeds 600 GWh per year. -/
def Contract.isWEP (c : Contract) : Bool :=
  c.commodity.covered c.date && c.type.covered c.date && c.linked &&
    (!c.finalCustomer || consumptionCapacity c.plants > plantThresholdGWh)

/-- A final customer contract whose plants are each below 600 GWh and exert no joint influence
    is never a wholesale energy product. -/
theorem small_plants_not_wep (c : Contract) (hf : c.finalCustomer = true)
    (hp : ∀ p ∈ c.plants, p.capacityGWh < plantThresholdGWh ∧ p.jointInfluence = false) :
    c.isWEP = false := by
  have h0 : consumptionCapacity c.plants = 0 := by
    unfold consumptionCapacity
    rw [List.filter_eq_nil_iff.mpr]
    · rfl
    · intro p hm
      have := hp p hm
      simp [Plant.counts, plantThresholdGWh] at this ⊢
      omega
  simp [Contract.isWEP, hf, h0]

/-- Before 5 February 2025 no hydrogen contract is a wholesale energy product. -/
theorem hydrogen_before (c : Contract) (hc : c.commodity = .hydrogen)
    (hd : c.date < hydrogenApplication) : c.isWEP = false := by
  have : ¬ hydrogenApplication ≤ c.date := fun h => absurd hd (Nat.not_lt.mpr h)
  simp [Contract.isWEP, Commodity.covered, hc, this]

/-- Storage contracts are covered only from 7 May 2024. -/
theorem storage_before (c : Contract) (ht : c.type = .storage) (hd : c.date < remit2InForce) :
    c.isWEP = false := by
  have : ¬ remit2InForce ≤ c.date := fun h => absurd hd (Nat.not_lt.mpr h)
  simp [Contract.isWEP, ContractType.covered, ht, this]

/-! ## Inside information (Art. 2(1)) -/

/-- The elements of Art. 2(1), first subparagraph. -/
structure Information where
  /-- Precise nature: a set of circumstances or an event which exists or may reasonably be
      expected, specific enough to draw a conclusion on the possible price effect. -/
  precise : Bool
  madePublic : Bool
  /-- Relates directly or indirectly to a wholesale energy product (possible effect on demand,
      supply, prices or expectations of them). -/
  relatesToWEP : Bool
  /-- A reasonable market participant would be likely to use it as part of the basis of a
      trading decision. -/
  priceSignificant : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): inside information. An intermediate step of a protracted process is inside
    information if, by itself, it satisfies these criteria (third subparagraph). -/
def Information.isInside (i : Information) : Bool :=
  i.precise && !i.madePublic && i.relatesToWEP && i.priceSignificant

/-- Once made public, information is no longer inside information. -/
theorem public_not_inside (i : Information) (h : i.madePublic = true) : i.isInside = false := by
  simp [Information.isInside, h]

/-! ## Insider trading (Art. 3) -/

/-- Art. 3(2): the persons to whom the prohibitions apply. -/
inductive Holder where
  | managementMember | shareholder | byEmployment | criminal | knowsOrOughtToKnow
  /-- A person outside Art. 3(2), who neither knows nor ought to know. -/
  | innocent
  deriving DecidableEq, Repr

/-- Art. 3(1): the conduct. -/
inductive Conduct where
  /-- (a) acquiring or disposing of the products, or trying to. -/
  | trade
  /-- (a), second subparagraph (2024): cancelling or amending an order placed before possessing
      the information. -/
  | cancelOrAmend
  /-- (b) disclosure; `normalCourse` if in the normal exercise of employment or duties. -/
  | disclose (normalCourse : Bool)
  /-- (c) recommending or inducing another person. -/
  | recommend
  deriving DecidableEq, Repr

/-- An insider trading case. -/
structure InsiderCase where
  info : Information
  holder : Holder
  conduct : Conduct
  date : Date
  /-- Art. 3(3): a TSO purchasing electricity, hydrogen or gas for safe and secure operation. -/
  tsoSystemSecurity : Bool := false
  /-- Art. 3(4)(a): discharge of an obligation from an agreement or order prior to possession. -/
  priorObligation : Bool := false
  /-- Art. 3(4)(b): a producer, storage or LNG import operator covering the immediate physical
      loss from an unplanned outage. -/
  physicalLossCover : Bool := false
  /-- Art. 3(4)(c): acting under national emergency rules with suspended market mechanisms. -/
  emergencyRules : Bool := false
  deriving Repr

/-- Whether the conduct is a trading action within Art. 3(1)(a). -/
def Conduct.isTrading : Conduct → Bool
  | .trade | .cancelOrAmend => true
  | _ => false

/-- Art. 3(1) as it stood on the date: the cancellation rule applies from 7 May 2024, and
    disclosure in the normal course of employment is not prohibited. -/
def Conduct.prohibitedAt (c : Conduct) (d : Date) : Bool :=
  match c with
  | .trade | .recommend => true
  | .cancelOrAmend => decide (remit2InForce ≤ d)
  | .disclose normal => !normal

/-- Art. 3: whether the conduct is prohibited insider trading. -/
def InsiderCase.prohibited (k : InsiderCase) : Bool :=
  k.info.isInside && k.holder != .innocent && k.conduct.prohibitedAt k.date &&
    -- Art. 3(3): points (a) and (c) do not apply to TSO system security purchases.
    !(k.tsoSystemSecurity && (k.conduct.isTrading || k.conduct == .recommend)) &&
    -- Art. 3(4)(a), (b): exempted transactions.
    !(k.conduct.isTrading && (k.priorObligation || k.physicalLossCover)) &&
    -- Art. 3(4)(c): emergency rules.
    !k.emergencyRules

/-- Art. 3(3) does not cover disclosure: a TSO disclosing inside information outside the normal
    course of its duties infringes Art. 3(1)(b). -/
theorem tso_disclosure_prohibited (k : InsiderCase) (hi : k.info.isInside = true)
    (hh : k.holder ≠ .innocent) (hc : k.conduct = .disclose false)
    (he : k.emergencyRules = false) : k.prohibited = true := by
  simp [InsiderCase.prohibited, hi, hh, hc, he, Conduct.prohibitedAt, Conduct.isTrading]

/-- Without inside information there is no insider trading. -/
theorem no_inside_no_offence (k : InsiderCase) (h : k.info.isInside = false) :
    k.prohibited = false := by
  simp [InsiderCase.prohibited, h]

/-- Before 7 May 2024, cancelling an order placed before possessing the information was not
    insider trading under Art. 3(1). -/
theorem cancel_before_remit2 (k : InsiderCase) (hc : k.conduct = .cancelOrAmend)
    (hd : k.date < remit2InForce) : k.prohibited = false := by
  have : ¬ remit2InForce ≤ k.date := fun h => absurd hd (Nat.not_lt.mpr h)
  simp [InsiderCase.prohibited, hc, Conduct.prohibitedAt, this]

/-! ## Disclosure of inside information (Art. 4) -/

/-- A disclosure case under Art. 4. -/
structure DisclosureCase where
  info : Information
  /-- Art. 4(1): the information concerns business or facilities that the participant, its
      parent or a related undertaking owns or controls or is responsible for operating. -/
  ownBusiness : Bool
  /-- Art. 4(5): TSO exempted from publishing the data under Regulation 2019/943 or 2024/1789. -/
  tsoExemption : Bool := false
  /-- Art. 4(7): classified sensitive information on critical infrastructure. -/
  criticalInfrastructure : Bool := false
  /-- Art. 4(2): the four conditions for a delay. -/
  legitimateInterest : Bool := false
  notMisleading : Bool := false
  confidentialityEnsured : Bool := false
  noTradingOnIt : Bool := false
  deriving Repr

/-- The outcome of Art. 4. -/
inductive DisclosureDuty where
  /-- No duty under Art. 4(1). -/
  | none
  /-- Effective and timely public disclosure through an IIP (Art. 4(1), second subparagraph). -/
  | discloseNow
  /-- Art. 4(2): delay permitted; the information and a justification go without delay to ACER
      and the national regulatory authority. -/
  | delayNotifyAuthorities
  /-- Art. 4(7): delay of classified critical infrastructure information. -/
  | delayCriticalInfrastructure
  deriving DecidableEq, Repr

/-- Art. 4: the participant's duty. -/
def DisclosureCase.duty (c : DisclosureCase) : DisclosureDuty :=
  if !(c.info.isInside && c.ownBusiness) || c.tsoExemption then .none
  else if c.criticalInfrastructure then .delayCriticalInfrastructure
  else if c.legitimateInterest && c.notMisleading && c.confidentialityEnsured && c.noTradingOnIt
  then .delayNotifyAuthorities
  else .discloseNow

/-- Art. 4(2): a participant trading on the information can never delay its disclosure. -/
theorem trading_forbids_delay (c : DisclosureCase) (h : c.noTradingOnIt = false) :
    c.duty ≠ .delayNotifyAuthorities := by
  unfold DisclosureCase.duty
  split
  · simp
  · split
    · simp
    · simp [h]

/-! ## Market manipulation (Arts. 2(2), 2(3) and 5) -/

/-- The forms of market manipulation in Art. 2(2). -/
inductive Manipulation where
  /-- (a)(i) trading giving false or misleading signals. -/
  | falseSignals
  /-- (a)(ii) securing an artificial price; `legitimateAMP` if the person establishes
      legitimate reasons and conformity with accepted market practices. -/
  | artificialPrice (legitimateAMP : Bool)
  /-- (a)(iii) fictitious devices or other deception. -/
  | fictitiousDevice
  /-- (b) dissemination of false or misleading information. -/
  | dissemination (knewOrOught journalism advantage intentToMislead : Bool)
  /-- (c) false benchmark input (added by Regulation 2024/1106). -/
  | benchmark (knewOrOught : Bool)
  deriving DecidableEq, Repr

/-- The result of the assessment. -/
inductive Verdict where
  | manipulation
  | notManipulation
  /-- Art. 2(2)(b), second subparagraph: journalistic or artistic dissemination is assessed
      taking into account the rules on freedom of the press and of expression. -/
  | pressFreedomAssessment
  deriving DecidableEq, Repr

/-- Art. 2(2) and Art. 5, for a conduct on the given date. -/
def Manipulation.verdict (m : Manipulation) (d : Date) : Verdict :=
  match m with
  | .falseSignals | .fictitiousDevice => .manipulation
  | .artificialPrice amp => if amp then .notManipulation else .manipulation
  | .dissemination knew journalism advantage intent =>
      if !knew then .notManipulation
      else if journalism && !advantage && !intent then .pressFreedomAssessment
      else .manipulation
  | .benchmark knew =>
      if knew && decide (remit2InForce ≤ d) then .manipulation else .notManipulation

/-- Art. 2(3): an attempt requires the intention to give false signals, to secure an artificial
    price (without accepted market practice) or to deceive. -/
structure Attempt where
  intention : Bool
  legitimateAMP : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5: engagement in, or attempt to engage in, market manipulation is prohibited. -/
def art5Prohibited (engagement : Option (Manipulation × Date)) (attempt : Option Attempt) : Bool :=
  (match engagement with
   | some (m, d) => m.verdict d == .manipulation
   | none => false) ||
  (match attempt with
   | some a => a.intention && !a.legitimateAMP
   | none => false)

/-- Accepted market practice is a defence only to artificial pricing (Art. 2(2)(a)(ii)); trading
    giving false signals is manipulation whatever the motive. -/
theorem false_signals_always (d : Date) : Manipulation.falseSignals.verdict d = .manipulation :=
  rfl

/-- A journalist who derives an advantage from false information cannot rely on press freedom. -/
theorem journalist_advantage (d : Date) (intent : Bool) :
    (Manipulation.dissemination true true true intent).verdict d = .manipulation := by
  simp [Manipulation.verdict]

/-! ## Data reporting (Art. 8) -/

/-- Art. 8(4): the persons who may provide the information. -/
inductive Reporter where
  /-- (a) the market participant. -/
  | participant
  /-- (b) a third party on its behalf. -/
  | thirdParty
  /-- (c) a trade reporting system. -/
  | tradeReportingSystem
  /-- (d) an OMP, trade-matching system or person professionally arranging or executing. -/
  | omp
  /-- (e) a trade repository. -/
  | tradeRepository
  /-- (f) a competent authority or ESMA. -/
  | authority
  deriving DecidableEq, Repr

/-- Art. 8(1): once the information is received from a person in points (b) to (f), the
    participant's reporting obligation is fulfilled; the information goes through an RRM. -/
def reportingFulfilled (r : Reporter) (viaRRM : Bool) : Bool :=
  r != .participant || viaRRM

/-- Art. 8(3): persons in Art. 8(4)(a) to (d) that reported the transaction under MiFIR
    (Regulation 600/2014) or EMIR (Regulation 648/2012) are not subject to double reporting. -/
def doubleReportingExempt (r : Reporter) (reportedUnderMiFIRorEMIR : Bool) : Bool :=
  reportedUnderMiFIRorEMIR &&
    (r == .participant || r == .thirdParty || r == .tradeReportingSystem || r == .omp)

/-! ## Registration of market participants (Art. 9) -/

/-- Where a market participant is established or resident (Member States by numeric code). -/
inductive Residence where
  | memberState (ms : Nat)
  | thirdCountry
  deriving DecidableEq, Repr

/-- A market participant entering into transactions reportable under Art. 8(1). -/
structure Participant where
  residence : Residence
  /-- Member States in whose wholesale energy markets it is active. -/
  activeIn : List Nat
  /-- Art. 9(1)(a): Member State of its designated representative (third-country only). -/
  representative : Option Nat := none
  /-- First reportable transaction. -/
  firstTransaction : Date
  deriving Repr

/-- Art. 9(1): the Member State whose NRA is competent for the registration; `none` if a
    third-country participant has no valid representative. -/
def Participant.registrationState (p : Participant) : Option Nat :=
  match p.residence, p.representative with
  | .memberState ms, _ => some ms
  | .thirdCountry, some r => if p.activeIn.contains r then some r else none
  | .thirdCountry, none => none

/-- Art. 9(1) and (4): registration deadline. The form is submitted prior to the first reportable
    transaction (read as no later than that day); third-country participants already trading
    had until 8 November 2024 to designate a representative and register. -/
def Participant.deadline (p : Participant) : Date :=
  match p.residence with
  | .memberState _ => p.firstTransaction
  | .thirdCountry => if p.firstTransaction < november2024 then november2024 else p.firstTransaction

/-- A registration: the NRAs (Member States) with which the participant registered, and when. -/
structure Registration where
  nras : List Nat
  date : Date
  deriving Repr

/-- Art. 9(1): registration with one NRA only, the competent one, in time. -/
def Registration.compliant (r : Registration) (p : Participant) : Bool :=
  match p.registrationState with
  | some ms => r.nras == [ms] && decide (r.date ≤ p.deadline)
  | none => false

/-- Art. 9(1), fourth subparagraph: a compliant participant is registered with exactly one NRA. -/
theorem compliant_single (r : Registration) (p : Participant) (h : r.compliant p = true) :
    r.nras.length = 1 := by
  unfold Registration.compliant at h
  split at h
  · simp at h
    rw [h.1]; rfl
  · simp at h

/-- Art. 9(1)(a): a third-country participant whose representative is in a Member State where it
    is not active can never comply. -/
theorem representative_must_be_active (r : Registration) (p : Participant)
    (hp : p.residence = .thirdCountry) (ms : Nat) (hr : p.representative = some ms)
    (hn : p.activeIn.contains ms = false) : r.compliant p = false := by
  simp at hn
  simp [Registration.compliant, Participant.registrationState, hp, hr, hn]

/-! ## Authorisation of IIPs and RRMs (Arts. 4a and 9a) -/

/-- The two kinds of authorised service providers. -/
inductive Provider where
  /-- Inside information platform (Art. 4a). -/
  | iip
  /-- Registered reporting mechanism (Art. 9a). -/
  | rrm
  deriving DecidableEq, Repr

/-- Art. 4a(7)(a), 9a(5)(a): months after which an unused authorisation may be withdrawn
    (12 for IIPs, 18 for RRMs). -/
def Provider.unusedMonths : Provider → Nat
  | .iip => 12
  | .rrm => 18

/-- Art. 4a(7)(a), 9a(5)(a): months without services after which it may be withdrawn
    (6 for IIPs, 18 for RRMs). -/
def Provider.idleMonths : Provider → Nat
  | .iip => 6
  | .rrm => 18

/-- An application for authorisation. -/
structure Application where
  provider : Provider
  /-- Art. 9a(1)(a): an RRM must be established in the Union (no such condition for IIPs). -/
  establishedInUnion : Bool
  /-- Arts. 4a(3) to (5), 9a(3): organisational, security and data quality requirements. -/
  meetsRequirements : Bool
  deriving DecidableEq, Repr

/-- Arts. 4a(1), 9a(1): whether the Agency authorises. -/
def Application.authorised (a : Application) : Bool :=
  a.meetsRequirements && (a.provider == .iip || a.establishedInUnion)

/-- Art. 9a(1): an RRM established outside the Union is never authorised. -/
theorem rrm_outside_union (a : Application) (hp : a.provider = .rrm)
    (he : a.establishedInUnion = false) : a.authorised = false := by
  simp [Application.authorised, hp, he]

/-- Delegated Regulation 2026/255, Art. 10(3), (4): the decision is due three months after the
    applicant is notified that its application is complete; the Agency may announce up to two
    more months, after which the authorisation is deemed granted. -/
def decisionDeadline (complete : Date) (extensionMonths : Nat) : Date :=
  complete.addMonths (3 + min extensionMonths 2)

/-- Whether an authorisation is deemed granted on `today` for lack of a decision. -/
def deemedGranted (complete : Date) (extensionMonths : Nat) (decided : Bool) (today : Date) :
    Bool :=
  !decided && decide (decisionDeadline complete extensionMonths < today)

/-- The extension never exceeds two months: the decision is due within five months at most. -/
theorem decisionDeadline_le (complete : Date) (e : Nat) :
    decisionDeadline complete e = complete.addMonths (3 + min e 2) ∧ 3 + min e 2 ≤ 5 := by
  refine ⟨rfl, ?_⟩
  omega

/-- The state of an authorised provider at the time of a withdrawal decision. -/
structure ProviderState where
  provider : Provider
  /-- Months since authorisation without making use of it (`none` if used). -/
  unusedFor : Option Nat := none
  renounced : Bool := false
  /-- Months since the last service. -/
  idleFor : Nat := 0
  falseStatements : Bool := false
  requirementsMet : Bool := true
  /-- Art. 4a(7)(d), IIPs only: did not bring an infringement to an end. -/
  continuedInfringement : Bool := false
  seriousSystematicInfringement : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 4a(7) and 9a(5): grounds on which the Agency may withdraw the authorisation. -/
def ProviderState.mayWithdraw (s : ProviderState) : Bool :=
  (match s.unusedFor with
   | some m => decide (s.provider.unusedMonths ≤ m)
   | none => false) ||
  s.renounced || decide (s.provider.idleMonths ≤ s.idleFor) || s.falseStatements ||
  !s.requirementsMet || (s.provider == .iip && s.continuedInfringement) ||
  s.seriousSystematicInfringement

/-- An idle period that permits withdrawal of an RRM also permits withdrawal of an IIP, not
    conversely: nine idle months allow withdrawing an IIP, not an RRM. -/
theorem idle_iip_stricter :
    ({ provider := .iip, idleFor := 9 } : ProviderState).mayWithdraw = true ∧
    ({ provider := .rrm, idleFor := 9 } : ProviderState).mayWithdraw = false := by decide

/-- Arts. 4a(7), 9a(5), last subparagraphs: the orderly substitution period is at least six
    months, unless continued operation could jeopardise the orderly operation of the system. -/
def substitutionPeriodOk (months : Nat) (jeopardy : Bool) : Bool := jeopardy || 6 ≤ months

/-- Delegated Regulation 2026/255, Art. 8(1): an already registered IIP or RRM applies in time
    if it applies before 29 April 2028. -/
def reapplicationInTime (d : Date) : Bool := decide (d < reauthorisationLimit)

/-! ## Suspicious order and transaction reports (Art. 15) -/

/-- The two categories of Art. 15. -/
inductive Professional where
  /-- Art. 15(1): a person professionally arranging transactions. -/
  | arranging
  /-- Art. 15(2): a person executing under Art. 16 MAR also executing non-financial wholesale
      energy products (applies from 8 November 2024). -/
  | executingUnderMAR
  deriving DecidableEq, Repr

/-- Whether Art. 15 binds the person on the date of awareness. -/
def Professional.bound (p : Professional) (d : Date) : Bool :=
  match p with
  | .arranging => true
  | .executingUnderMAR => decide (november2024 ≤ d)

/-- Art. 15(1), (2): last day to notify ACER and the NRA: four weeks from the day of awareness,
    computed under Regulation 1182/71. -/
def storDeadline (hol : List Date) (awareness : Date) : Nat :=
  periodEnd hol awareness (.weeks 4)

/-- Whether a notification on `sent` respects the outer four-week limit. The duty to notify
    "without further delay" may be breached earlier; that is a question of fact. -/
def storInTime (hol : List Date) (awareness sent : Date) : Bool :=
  decide (sent.toDays ≤ storDeadline hol awareness)

/-- The four-week limit is never shorter than 28 days. -/
theorem storDeadline_ge (hol : List Date) (awareness : Date) :
    awareness.toDays + 28 ≤ storDeadline hol awareness :=
  lastDay_le_periodEnd hol awareness (.weeks 4)

/-! ## ACER investigations (Art. 13(3) to (11)) -/

/-- A delivery or price area for the counting of Member States: a single Member State, or a
    bidding or balancing zone covering at least two Member States, which Art. 13(10) treats as a
    single Member State. -/
inductive Area where
  | memberState (code : Nat)
  | multiStateZone (id : Nat)
  deriving DecidableEq, Repr

/-- Distinct elements of a list. -/
def dedup : List Area → List Area
  | [] => []
  | a :: as => if as.contains a then dedup as else a :: dedup as

/-- Art. 13(10): the number of Member States counted. -/
def stateCount (areas : List Area) : Nat := (dedup areas).length

/-- "At least two Member States" within the meaning of Art. 13(5) to (8) and (10). -/
def multiState (areas : List Area) : Bool := 2 ≤ stateCount areas

/-- The obligations whose enforcement ACER may take up. -/
inductive Breach where
  /-- Art. 3 or 5: insider trading or market manipulation. -/
  | abuse
  /-- Art. 4: disclosure of inside information. -/
  | disclosure
  /-- Art. 8: data reporting. -/
  | reporting
  /-- Art. 15: suspicious order and transaction reports. -/
  | stor
  deriving DecidableEq, Repr

/-- Facts relevant to ACER's competence. -/
structure Investigation where
  breach : Breach
  /-- Art. 13(5)(a), 13(8): delivery areas of the products concerned. -/
  delivery : List Area := []
  /-- Art. 13(6): areas where the inside information is likely to significantly affect prices. -/
  priceEffect : List Area := []
  /-- Art. 13(7)(a), (b): areas where monitoring or information sharing is affected. -/
  monitoringAffected : List Area := []
  sharingAffected : List Area := []
  /-- Art. 13(5)(b): the NRA did not act on ACER's request although there is a cross-border
      impact. -/
  nraInaction : Bool := false
  /-- Art. 13(5)(c): the NRA asked ACER to act on acts with a cross-border impact. -/
  nraRequest : Bool := false
  deriving Repr

/-- Art. 13(5) to (8): whether ACER is competent to exercise its powers. -/
def Investigation.acerCompetent (i : Investigation) : Bool :=
  match i.breach with
  | .abuse => multiState i.delivery || i.nraInaction || i.nraRequest
  | .disclosure => multiState i.priceEffect
  | .reporting => multiState i.monitoringAffected || multiState i.sharingAffected
  | .stor => multiState i.delivery

/-- Art. 13(10): delivery only within one zone spanning several Member States is not
    cross-border, so ACER has no competence for an abuse case without an NRA's request or
    inaction. -/
theorem single_zone_not_cross_border (z : Nat) (i : Investigation) (hb : i.breach = .abuse)
    (hd : i.delivery = [.multiStateZone z]) (hn : i.nraInaction = false)
    (hr : i.nraRequest = false) : i.acerCompetent = false := by
  simp [Investigation.acerCompetent, hb, hd, hn, hr, multiState, stateCount, dedup]

/-- The national regulatory authority's position in a Member State (Art. 13(4)). -/
inductive NraPosition where
  | none
  /-- (a) formally opened or conducting an investigation on the same facts. -/
  | investigating
  /-- (b) investigated and determined the existence or absence of a breach. -/
  | concluded
  deriving DecidableEq, Repr

/-- Art. 13(4): whether ACER may exercise its powers in a Member State, given the day the NRA
    was informed, its position, and the day of any objection. An objection is effective if
    based on (a) or (b) and made within three months; ACER never acts where an investigation on
    the same facts has concluded. -/
def mayExerciseIn (hol : List Date) (informed : Date) (pos : NraPosition)
    (objection : Option Date) : Bool :=
  let effective :=
    match objection with
    | some d => pos != .none && decide (d.toDays ≤ periodEnd hol informed (.months 3))
    | none => false
  !effective && pos != .concluded

/-- Art. 13(4), second subparagraph: a concluded national investigation bars ACER, objection or
    not. -/
theorem concluded_bars (hol : List Date) (informed : Date) (o : Option Date) :
    mayExerciseIn hol informed .concluded o = false := by
  simp [mayExerciseIn]

/-- Art. 13a(3), second subparagraph: seals last no more than 72 hours except in duly
    substantiated cases. -/
def sealLawful (hours : Nat) (substantiated : Bool) : Bool := substantiated || hours ≤ 72

/-- Art. 13(11): NRAs communicate the measures they consider necessary within three months of
    receiving ACER's investigation report. -/
def measuresDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 3)

/-! ## Periodic penalty payments (Art. 13g) -/

/-- The person subject to a penalty, with the base of the computation. -/
inductive Person where
  /-- A legal person and its turnover in the preceding business year (euros). -/
  | legal (turnover : Nat)
  /-- A natural person and its income in the preceding calendar year (euros). -/
  | natural (income : Nat)
  deriving DecidableEq, Repr

/-- Art. 13g(3): the daily amount, 3 % of average daily turnover (legal persons) or 2 % of
    average daily income (natural persons). The average divides by the number of days of the
    preceding year (`yearDays`, 365 or 366), rounding the result down in one division. -/
def dailyPenalty (p : Person) (yearDays : Nat) : Nat :=
  match p with
  | .legal t => t * 3 / (100 * yearDays)
  | .natural i => i * 2 / (100 * yearDays)

/-- Art. 13g(2) to (4): the number of days payable, from the date stipulated in the decision
    until compliance (exclusive), and for no more than six months from notification. -/
def penaltyDays (notification start compliance : Date) : Nat :=
  min compliance.toDays ((notification.addMonths 6).toDays + 1) - start.toDays

/-- The total periodic penalty payment. -/
def totalPenalty (p : Person) (yearDays : Nat) (notification start compliance : Date) : Nat :=
  dailyPenalty p yearDays * penaltyDays notification start compliance

/-- Art. 13g(4): continued non-compliance after six months adds nothing. -/
theorem penalty_capped (notification start c₁ c₂ : Date)
    (h₁ : (notification.addMonths 6).toDays + 1 ≤ c₁.toDays)
    (h₂ : (notification.addMonths 6).toDays + 1 ≤ c₂.toDays) :
    penaltyDays notification start c₁ = penaltyDays notification start c₂ := by
  unfold penaltyDays
  rw [Nat.min_eq_right h₁, Nat.min_eq_right h₂]

/-! ## Administrative penalties (Art. 18) -/

/-- Art. 18(3): the minimum toolbox of the national regulatory authority. -/
inductive Measure where
  | ceaseBreach | disgorgement | publicWarning | periodicPenalty | fine
  deriving DecidableEq, Repr

/-- Art. 18(4), (5): the three tiers of infringed provisions. -/
inductive Tier where
  /-- Arts. 3 and 5. -/
  | abuse
  /-- Arts. 4 and 15. -/
  | transparency
  /-- Arts. 8 and 9. -/
  | reporting
  deriving DecidableEq, Repr

/-- The tier of an infringed article; `none` for other obligations (e.g. Art. 7c), for which
    Art. 18 sets no minimum maximum. -/
def tierOf (article : Nat) : Option Tier :=
  if article = 3 ∨ article = 5 then some .abuse
  else if article = 4 ∨ article = 15 then some .transparency
  else if article = 8 ∨ article = 9 then some .reporting
  else none

/-- Art. 18(4): the national maximum fine for natural persons is at least this (euros). -/
def Tier.naturalFloor : Tier → Nat
  | .abuse => 5000000
  | .transparency => 1000000
  | .reporting => 500000

/-- Art. 18(5): the national maximum fine for legal persons is at least this share of the total
    annual turnover of the preceding business year, in basis points (15 %, 2 %, 1 %). -/
def Tier.legalFloorBp : Tier → Nat
  | .abuse => 1500
  | .transparency => 200
  | .reporting => 100

/-- Art. 18(4), (5), second subparagraphs: the fine never exceeds 20 % of the yearly income or
    turnover of the preceding year. -/
def capPercent : Nat := 20

/-- A Member State's maxima: euros for natural persons, basis points of turnover for legal
    persons. -/
structure NationalLaw where
  naturalMax : Tier → Nat
  legalMaxBp : Tier → Nat

/-- Art. 18(4), (5): the national maxima reach at least the Union minimum maxima. -/
def NationalLaw.compliant (l : NationalLaw) : Bool :=
  [Tier.abuse, .transparency, .reporting].all fun t =>
    t.naturalFloor ≤ l.naturalMax t && t.legalFloorBp ≤ l.legalMaxBp t

/-- The highest lawful fine: the national maximum, within the 20 % cap (amounts rounded down). -/
def maxFine (l : NationalLaw) (t : Tier) : Person → Nat
  | .natural i => min (l.naturalMax t) (i * capPercent / 100)
  | .legal tu => min (tu * l.legalMaxBp t / 10000) (tu * capPercent / 100)

/-- Art. 18(4), (5): a fine is lawful if within the maximum and at least equal to the financial
    benefit derived from the breach. -/
def fineLawful (l : NationalLaw) (t : Tier) (p : Person) (benefit amount : Nat) : Bool :=
  decide (amount ≤ maxFine l t p) && decide (benefit ≤ amount)

/-- The 20 % cap is a ceiling the Member State cannot raise. -/
theorem maxFine_le_cap_legal (l : NationalLaw) (t : Tier) (tu : Nat) :
    maxFine l t (.legal tu) ≤ tu * 20 / 100 := Nat.min_le_right _ _

/-- A compliant Member State must allow at least 15 % of turnover for insider trading or market
    manipulation by a legal person: the 15 % floor fits under the 20 % cap. -/
theorem abuse_legal_floor (l : NationalLaw) (h : l.compliant = true) (tu : Nat) :
    tu * 15 / 100 ≤ maxFine l .abuse (.legal tu) := by
  simp [NationalLaw.compliant, Tier.naturalFloor, Tier.legalFloorBp] at h
  have hb := of_decide_eq_true h.1.2
  simp only [maxFine, capPercent]
  have h1 : tu * 15 / 100 ≤ tu * l.legalMaxBp .abuse / 10000 := by
    have : tu * 1500 ≤ tu * l.legalMaxBp .abuse := Nat.mul_le_mul_left _ hb
    have h2 : tu * 15 / 100 = tu * 1500 / 10000 := by omega
    rw [h2]
    exact Nat.div_le_div_right this
  have h3 : tu * 15 / 100 ≤ tu * 20 / 100 := Nat.div_le_div_right (by omega)
  exact Nat.le_min.mpr ⟨h1, h3⟩

/-- For a natural person with a yearly income of EUR 25 million or more, a compliant Member State
    must allow at least EUR 5 million for insider trading or manipulation. -/
theorem abuse_natural_floor (l : NationalLaw) (h : l.compliant = true) (i : Nat)
    (hi : 25000000 ≤ i) : 5000000 ≤ maxFine l .abuse (.natural i) := by
  simp [NationalLaw.compliant, Tier.naturalFloor, Tier.legalFloorBp] at h
  simp only [maxFine, capPercent]
  exact Nat.le_min.mpr ⟨of_decide_eq_true h.1.1, by omega⟩

/-- Below EUR 25 million of income, the 20 % cap binds before the EUR 5 million figure. -/
theorem natural_cap_binds (l : NationalLaw) (i : Nat) (hi : i < 25000000) :
    maxFine l .abuse (.natural i) < 5000000 := by
  simp only [maxFine, capPercent]
  have : i * 20 / 100 < 5000000 := by omega
  exact Nat.lt_of_le_of_lt (Nat.min_le_right _ _) this

/-- Counterexample: Art. 18(5) requires the fine to be at least the benefit but at most 20 % of
    turnover; when the benefit exceeds that cap, no fine satisfies both (the cap prevails only if
    one reads "notwithstanding" as overriding the benefit floor). -/
theorem benefit_above_cap_no_lawful_fine (l : NationalLaw) (t : Tier) (tu benefit : Nat)
    (h : tu * 20 / 100 < benefit) (amount : Nat) :
    fineLawful l t (.legal tu) benefit amount = false := by
  have hc := maxFine_le_cap_legal l t tu
  simp only [fineLawful, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  by_cases ha : amount ≤ maxFine l t (.legal tu)
  · right; omega
  · left; exact ha

/-! ### Art. 21 of 32011R1227: committee procedure -/

/-- Art. 21(1) of 32011R1227: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art21Committee : String := "a committee"

/-- Art. 21(2) of 32011R1227: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art21ExaminationProcedure : Bool := true

/-- Art. 21(2) of 32011R1227: no provision that a missing opinion bars adoption. -/
def art21NoOpinionBars : Bool := false

end EuLaw.Energy.REMIT

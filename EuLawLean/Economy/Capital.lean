import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Sanctions.AssetFreeze

/-!
# Free movement of capital: Directive 88/361/EEC, Regulation 2271/96, Directive 2002/47/EC,
# Regulation 2018/1672, Regulation 1210/2003

Five acts of chapter 10 of the Directory (economic and monetary policy and free movement of
capital), each in its own namespace.

## Status on 10 December 2026 (CELLAR, consolidated versions)

* Council Directive 88/361/EEC of 24 June 1988 for the implementation of Article 67 of the
  Treaty (OJ L 178, 8.7.1988, p. 5). Never amended (only consolidation 01988L0361-19880707),
  never repealed, flagged in force. Its liberalisation obligation was overtaken on
  1 January 1994 by Art. 73b EC (Maastricht), now Art. 63 TFEU, which is directly effective
  (Joined Cases C-163/94, C-165/94 and C-250/94 Sanz de Lera, EU:C:1995:451). The Directive
  survives chiefly through the Annex I nomenclature, which keeps "indicative value" for the
  notion of capital movement (Case C-222/97 Trummer and Mayer, EU:C:1999:143, para. 21;
  Case C-446/04 Test Claimants in the FII Group Litigation, EU:C:2006:774, para. 179).
  Arts. 5, 6(1) to (3) and (5), 9 and Annexes III to V are spent (transitional periods ended
  at the latest on 31 December 1992, or 31 December 1995 with the maximum extension).
* Council Regulation (EC) No 2271/96 of 22 November 1996 (blocking statute), consolidated
  01996R2271-20180807: amended by Council Regulation 807/2003 (comitology), Regulation (EU)
  No 37/2014 (Art. 8 and delegated acts, Art. 11a) and Commission Delegated Regulation (EU)
  2018/1100 (Annex replaced, Iran acts added, applicable 7 August 2018); authorisation
  criteria in Commission Implementing Regulation (EU) 2018/1101. No later amendment in
  CELLAR; the announced revision has not been adopted. Leading case: Case C-124/20 Bank Melli
  Iran, EU:C:2021:1035.
* Directive 2002/47/EC of 6 June 2002 on financial collateral arrangements, consolidated
  02002L0047-20220812 (amended by Directive 2009/44/EC, Directive 2014/59/EU and Regulation
  (EU) 2021/23); the next consolidation 02002L0047-20270130 adds Directive (EU) 2025/1
  (insurance recovery and resolution, IRRD) to the Art. 1(6) resolution carve-out and to the
  new Art. 9a, applicable from 30 January 2027. Both versions are modelled by date. Leading
  case: Case C-156/15 Private Equity Insurance Group, EU:C:2016:851 ("provided" requires
  possession or control by the collateral taker).
* Regulation (EU) 2018/1672 of 23 October 2018 on controls on cash entering or leaving the
  Union (OJ L 284, 12.11.2018, p. 6), never amended (single consolidation 02018R1672-20181112),
  applicable from 3 June 2021 (Art. 16 from 2 December 2018); it repealed Regulation (EC)
  No 1889/2005. Forms and risk criteria: Commission Implementing Regulation (EU) 2021/776.
  On penalties under the predecessor: Case C-255/14 Chmielewski, EU:C:2015:475 (a fine of
  60 % of the undeclared amount is disproportionate).
* Council Regulation (EC) No 1210/2003 of 7 July 2003 (Iraq, OJ L 169, 8.7.2003, p. 6),
  consolidated 02003R1210-20261024 (76 amending acts; the last, Commission Implementing
  Regulation (EU) 2026/2388 of 21 October 2026, deleted one Annex IV entry). In force; Arts. 2
  and 10 applied only until 30 June 2011 (Art. 18(3), inserted by Regulation (EU) No 131/2011).
  Art. 4(4) (humanitarian exemption) was added by Council Regulation (EU) 2023/331 following
  UNSC Resolution 2664 (2022).

No overrides of the CELLAR in-force flag are proposed: each act still has operative content.
-/

namespace EuLaw.Economy

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments

/-! ## Directive 88/361/EEC and Arts. 63 to 66 TFEU -/

namespace Dir88_361

/-- Annex I: the thirteen headings of the nomenclature of capital movements, by which Art. 1(1)
    classifies the movements whose restrictions Member States must abolish. -/
inductive Heading where
  /-- I: direct investments. -/
  | directInvestment
  /-- II: investments in real estate. -/
  | realEstate
  /-- III: operations in securities normally dealt in on the capital market. -/
  | capitalMarketSecurities
  /-- IV: operations in units of collective investment undertakings. -/
  | collectiveInvestment
  /-- V: securities and other instruments normally dealt in on the money market. -/
  | moneyMarket
  /-- VI: operations in current and deposit accounts with financial institutions. -/
  | accounts
  /-- VII: credits related to commercial transactions or services with a resident. -/
  | commercialCredits
  /-- VIII: financial loans and credits. -/
  | financialLoans
  /-- IX: sureties, other guarantees and rights of pledge. -/
  | guarantees
  /-- X: transfers in performance of insurance contracts. -/
  | insurance
  /-- XI: personal capital movements (loans, gifts, dowries, inheritances, emigrants). -/
  | personal
  /-- XII: physical import and export of financial assets. -/
  | physicalTransfer
  /-- XIII: other capital movements (death duties, damages, refunds, royalties, misc.). -/
  | other
  deriving DecidableEq, Repr

/-- Roman numeral of a heading, as a number. -/
def Heading.number : Heading → Nat
  | .directInvestment => 1 | .realEstate => 2 | .capitalMarketSecurities => 3
  | .collectiveInvestment => 4 | .moneyMarket => 5 | .accounts => 6
  | .commercialCredits => 7 | .financialLoans => 8 | .guarantees => 9 | .insurance => 10
  | .personal => 11 | .physicalTransfer => 12 | .other => 13

/-- All headings, in order. -/
def Heading.all : List Heading :=
  [.directInvestment, .realEstate, .capitalMarketSecurities, .collectiveInvestment, .moneyMarket,
   .accounts, .commercialCredits, .financialLoans, .guarantees, .insurance, .personal,
   .physicalTransfer, .other]

/-- Annex I, headings VII and VIII: maturity classes. -/
inductive Maturity where
  | short  -- less than one year
  | medium -- from one to five years
  | long   -- five years or more
  deriving DecidableEq, Repr

/-- Annex I, VII and VIII: classify a credit by its maturity in months. -/
def maturityOf (months : Nat) : Maturity :=
  if months < 12 then .short else if months < 60 then .medium else .long

/-- Explanatory notes: a long-term loan of a participating nature (I-3) is a loan for more than
    five years made to establish or maintain lasting economic links. -/
def participatingLoan (months : Nat) (lastingLinks : Bool) : Bool := lastingLinks && months > 60

/-- Explanatory notes: a bond is a negotiable security with a maturity of two years or more. -/
def isBond (maturityMonths : Nat) (negotiable : Bool) : Bool := negotiable && maturityMonths ≥ 24

/-- Explanatory notes, direct investment in a company limited by shares (I-2): the block of
    shares enables effective participation in management or control, so direct investment and
    portfolio investment are told apart by control, not by a fixed percentage (see also
    Test Claimants in the FII Group Litigation, para. 181). -/
def isDirectInvestment (lastingLinks effectiveParticipation : Bool) : Bool :=
  lastingLinks && effectiveParticipation

/-- A capital movement as classified under Annex I. Items within headings are not all
    enumerated: the nomenclature is not exhaustive (heading XIII-F). -/
structure Movement where
  heading : Heading
  /-- For VII and VIII: the maturity in months. -/
  maturityMonths : Nat := 0
  /-- For IV and XII: the instruments are money-market ones (IV-A and B (c), XII). -/
  moneyMarketInstruments : Bool := false
  /-- For XI: a loan (XI-A). -/
  personalLoan : Bool := false
  /-- For XIII-F: a short-term operation similar to the Annex II operations. -/
  shortTermSimilar : Bool := false
  deriving Repr

/-- Annex II: the short-term operations for which protective measures under Art. 3 may be
    authorised. -/
def Movement.inAnnexII (m : Movement) : Bool :=
  match m.heading with
  | .moneyMarket | .accounts => true
  | .collectiveInvestment => m.moneyMarketInstruments
  | .financialLoans => maturityOf m.maturityMonths == .short
  | .personal => m.personalLoan
  | .physicalTransfer => m.moneyMarketInstruments
  | .other => m.shortTermSimilar
  | _ => false

/-- Art. 3(4): protective measures last at most six months. -/
def protectiveMaxMonths : Nat := 6

/-- Art. 3: a protective measure is lawful if it concerns an Annex II movement, was
    authorised by the Commission (or taken on grounds of urgency and notified at the latest on
    entry into force) and lasts at most six months. -/
def protectiveMeasureLawful (m : Movement) (authorisedOrUrgent : Bool) (months : Nat) : Bool :=
  m.inAnnexII && authorisedOrUrgent && months ≤ protectiveMaxMonths

/-- Direct investments can never be the object of an Art. 3 protective measure. -/
theorem no_protective_measure_on_direct_investment (m : Movement)
    (h : m.heading = .directInvestment) (a : Bool) (k : Nat) :
    protectiveMeasureLawful m a k = false := by
  simp [protectiveMeasureLawful, Movement.inAnnexII, h]

/-- Art. 6(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨1990, 7, 1⟩

/-- Member States with transitional regimes (Arts. 5 and 6(2), (3), Annexes III to V). -/
inductive Transitional where
  | spain | portugal | greece | ireland | belgium | luxembourg
  deriving DecidableEq, Repr

/-- Annex IV, Lists III and IV, and Annex V: the last day of the transitional restrictions
    (31 December 1992 for the four Member States of Lists III and IV and for the dual exchange
    market of Belgium and Luxembourg). -/
def transitionalEnd (_ : Transitional) : Date := ⟨1992, 12, 31⟩

/-- Art. 6(2), second subparagraph: Portugal and Greece could obtain an extension "not
    exceeding three years". -/
def maxExtensionYears : Nat := 3

def extendable : Transitional → Bool
  | .portugal | .greece => true
  | _ => false

/-- The latest possible end of any transitional restriction under the Directive. -/
def latestTransitionalEnd (t : Transitional) : Date :=
  if extendable t then ⟨1992 + maxExtensionYears, 12, 31⟩ else transitionalEnd t

/-- Every transitional regime of the Directive had ended before Art. 73b EC applied in full
    and long before 10 December 2026: the transitional provisions are spent. -/
theorem transitional_spent (t : Transitional) : latestTransitionalEnd t < (⟨2026, 12, 10⟩ : Date) := by
  cases t <;> decide

/-- Art. 73b EC (now Art. 63 TFEU) applied from 1 January 1994. -/
def treatyLiberalisation : Date := ⟨1994, 1, 1⟩

/-- Which rule governs restrictions on a date: the Directive (from 1 July 1990) or the
    directly effective Treaty prohibition (from 1 January 1994). -/
inductive Source where
  | none | directive | treaty
  deriving DecidableEq, Repr

def governingSource (d : Date) : Source :=
  if treatyLiberalisation ≤ d then .treaty
  else if transpositionDeadline ≤ d then .directive else .none

theorem treaty_governs_today : governingSource ⟨2026, 12, 10⟩ = .treaty := by decide

/-- Art. 64(1) TFEU: the date of the restrictions grandfathered for third countries
    (31 December 1993; 31 December 1999 for Bulgaria, Estonia and Hungary under national law;
    31 December 2002 for Croatia). -/
def grandfatherDate (memberState : String) : Date :=
  if memberState == "BG" || memberState == "EE" || memberState == "HU" then ⟨1999, 12, 31⟩
  else if memberState == "HR" then ⟨2002, 12, 31⟩ else ⟨1993, 12, 31⟩

/-- Art. 64(1) TFEU covers only direct investment (including real estate), establishment,
    financial services and the admission of securities to capital markets. -/
def art64Category : Heading → Bool
  | .directInvestment | .realEstate | .capitalMarketSecurities | .collectiveInvestment => true
  | _ => false

/-- Justifications of a restriction under Arts. 64 to 66 TFEU (and the mandatory requirements
    of the case law). -/
inductive Justification where
  /-- Art. 65(1)(a): tax distinction between taxpayers not in the same situation. -/
  | taxDistinction
  /-- Art. 65(1)(b): prevention of infringements (tax, prudential), declaration procedures,
      public policy or public security (taken over from Art. 4 of the Directive, which reserved
      the same measures and declaration procedures). -/
  | prudentialOrDeclarationOrPublicPolicy
  /-- Art. 64(1): third-country restriction existing on the grandfather date. -/
  | grandfathered
  /-- Art. 66: safeguard against third countries for at most six months. -/
  | safeguard
  /-- Overriding reason in the public interest (case law). -/
  | overridingReason
  deriving DecidableEq, Repr

/-- A national restriction on a capital movement. -/
structure Restriction where
  movement : Movement
  /-- Movement to or from a third country (else intra-EU). -/
  thirdCountry : Bool := false
  justification : Option Justification := none
  /-- Date on which the restriction already existed (for Art. 64(1)). -/
  existedOn : Option Date := none
  memberState : String := ""
  /-- Duration in months (for Art. 66). -/
  months : Nat := 0
  /-- Art. 65(3): arbitrary discrimination or disguised restriction. -/
  arbitrary : Bool := false
  /-- Proportionate (suitable and not going beyond what is necessary). -/
  proportionate : Bool := true
  /-- A prior authorisation where a declaration would do (Sanz de Lera, paras. 23 to 28). -/
  priorAuthorisationInsteadOfDeclaration : Bool := false
  deriving Repr

/-- Arts. 63 to 66 TFEU: whether a restriction is compatible with the Treaty. -/
def Restriction.compatible (r : Restriction) : Bool :=
  !r.arbitrary && r.proportionate && !r.priorAuthorisationInsteadOfDeclaration &&
  match r.justification with
  | none => false
  | some .taxDistinction | some .prudentialOrDeclarationOrPublicPolicy
  | some .overridingReason => true
  | some .grandfathered =>
      r.thirdCountry && art64Category r.movement.heading &&
      match r.existedOn with
      | some d => decide (d ≤ grandfatherDate r.memberState)
      | none => false
  | some .safeguard => r.thirdCountry && r.months ≤ 6

/-- Art. 63 TFEU: an unjustified restriction is incompatible. -/
theorem unjustified_incompatible (r : Restriction) (h : r.justification = none) :
    r.compatible = false := by
  simp [Restriction.compatible, h]

/-- Art. 65(3) TFEU: arbitrary discrimination is never saved. -/
theorem arbitrary_incompatible (r : Restriction) (h : r.arbitrary = true) :
    r.compatible = false := by
  simp [Restriction.compatible, h]

/-- Art. 64(1) TFEU protects nothing within the Union. -/
theorem grandfather_only_third_countries (r : Restriction) (hj : r.justification = some .grandfathered)
    (h : r.thirdCountry = false) : r.compatible = false := by
  simp [Restriction.compatible, hj, h]

/-- Sanz de Lera: requiring prior authorisation for exporting coins, banknotes or bearer
    cheques is incompatible even if the aim (a declaration procedure) is legitimate. -/
theorem sanz_de_lera (r : Restriction) (h : r.priorAuthorisationInsteadOfDeclaration = true) :
    r.compatible = false := by
  simp [Restriction.compatible, h]

end Dir88_361

/-! ## Regulation (EC) No 2271/96: the blocking statute -/

namespace Reg2271_96

/-- The Annex (as replaced by Delegated Regulation 2018/1100): all instruments are of the
    United States of America. -/
inductive AnnexAct where
  /-- 1: Cuban Democracy Act 1992, sections 1704 and 1706. -/
  | cubanDemocracyAct
  /-- 2: Cuban Liberty and Democratic Solidarity Act of 1996 (Helms-Burton), Titles I, III, IV. -/
  | helmsBurton
  /-- 3: Iran Sanctions Act of 1996. -/
  | iranSanctionsAct
  /-- 4: Iran Freedom and Counter-Proliferation Act of 2012. -/
  | iranFreedomAct
  /-- 5: National Defense Authorization Act for Fiscal Year 2012. -/
  | ndaa2012
  /-- 6: Iran Threat Reduction and Syria Human Rights Act of 2012. -/
  | iranThreatReductionAct
  /-- Regulations: Iranian Transactions and Sanctions Regulations. -/
  | itsr
  /-- Regulations: 31 CFR Part 515, Cuban Assets Control Regulations. -/
  | cubanAssetsControl
  deriving DecidableEq, Repr

def AnnexAct.all : List AnnexAct :=
  [.cubanDemocracyAct, .helmsBurton, .iranSanctionsAct, .iranFreedomAct, .ndaa2012,
   .iranThreatReductionAct, .itsr, .cubanAssetsControl]

/-- The target country of each listed instrument. -/
def AnnexAct.concernsIran : AnnexAct → Bool
  | .iranSanctionsAct | .iranFreedomAct | .ndaa2012 | .iranThreatReductionAct | .itsr => true
  | _ => false

/-- The 2018 update (Delegated Regulation 2018/1100) added the Iran instruments other than the
    Iran Sanctions Act already in the 1996 Annex (ILSA). -/
def AnnexAct.addedIn2018 : AnnexAct → Bool
  | .iranFreedomAct | .ndaa2012 | .iranThreatReductionAct | .itsr => true
  | _ => false

/-- Application date of the 2018 Annex. -/
def annex2018Applies : Date := ⟨2018, 8, 7⟩

/-- The Annex on a date. -/
def annexOn (d : Date) : List AnnexAct :=
  if annex2018Applies ≤ d then AnnexAct.all else AnnexAct.all.filter (fun a => !a.addedIn2018)

theorem annex_size_today : (annexOn ⟨2026, 12, 10⟩).length = 8 := by decide
theorem annex_size_2017 : (annexOn ⟨2017, 1, 1⟩).length = 4 := by decide

/-- Footnote to Art. 11: "resident in the Community" means legally established in the Union
    for at least six months within the twelve months immediately before the obligation arises
    or the right is exercised. -/
def resident (monthsEstablishedInLast12 : Nat) : Bool := monthsEstablishedInLast12 ≥ 6

/-- Art. 11: who is protected and bound. -/
structure Person where
  natural : Bool := true
  monthsEstablishedInLast12 : Nat := 0
  memberStateNational : Bool := false
  /-- For a legal person: incorporated within the Union. -/
  incorporatedInUnion : Bool := false
  /-- Art. 11(3): a person within Art. 1(2) of Regulation 4055/86 (maritime services by
      nationals of Member States established outside the Union and shipping companies
      controlled by them). -/
  maritimeServicesProvider : Bool := false
  /-- Art. 11(4): in the country of which the person is a national. -/
  inOwnCountry : Bool := false
  /-- Art. 11(5): within the Union (or on a Member State ship or aircraft) acting in a
      professional capacity. -/
  inUnionProfessionally : Bool := false
  deriving Repr

def Person.covered (p : Person) : Bool :=
  (p.natural && resident p.monthsEstablishedInLast12 && p.memberStateNational)  -- (1)
  || (!p.natural && p.incorporatedInUnion)                                    -- (2)
  || p.maritimeServicesProvider                                               -- (3)
  || (p.natural && resident p.monthsEstablishedInLast12 && !p.inOwnCountry)   -- (4)
  || (p.natural && p.inUnionProfessionally)                                   -- (5)

/-- The US subsidiary of a Union company is not itself covered (it is not incorporated in the
    Union), although Art. 5 forbids compliance "through a subsidiary". -/
theorem foreign_subsidiary_not_covered :
    Person.covered { natural := false, incorporatedInUnion := false } = false := rfl

/-- Art. 11(4): a third-country national resident in the Union is covered unless in the
    country of their nationality. -/
theorem resident_alien_covered_except_at_home :
    Person.covered { monthsEstablishedInLast12 := 7 } = true ∧
    Person.covered { monthsEstablishedInLast12 := 7, inOwnCountry := true } = false :=
  ⟨rfl, rfl⟩

/-- Art. 2: information to the Commission within 30 days from the date on which the person
    obtained the information (and within 30 days of a request); computed under
    Regulation 1182/71. -/
def informationDeadline (hol : List Date) (obtained : Date) : Nat :=
  periodEnd hol obtained (.days 30)

/-- Art. 4: a non-Union judgment or decision giving effect to an Annex act is neither
    recognised nor enforceable. -/
def recognisable (givesEffectToAnnexAct : Bool) : Bool := !givesEffectToAnnexAct

/-- Implementing Regulation 2018/1101, Art. 4: the non-cumulative criteria the Commission
    considers when assessing serious damage. -/
inductive DamageCriterion where
  | specificRisk | investigationOrSettlement | connectingLink | mitigationPossible
  | economicLosses | essentialInputs | individualRights | safetyHealthEnvironment
  | unionPolicies | securityOfSupply | internalMarket | systemic | employment | other
  deriving DecidableEq, Repr

/-- Art. 5 and Implementing Regulation 2018/1101: an application for authorisation. -/
structure Application where
  covered : Bool := true
  /-- Art. 3(2): names the precise provisions and the scope of the authorisation sought. -/
  complete : Bool := true
  /-- Art. 3(3) and 5: sufficient evidence of serious damage to a protected interest (the
      applicant's or the Union's). -/
  seriousDamageShown : Bool := false
  criteriaInvoked : List DamageCriterion := []
  /-- Comitology (Art. 8, examination procedure): the committee does not block the draft. -/
  committeeOpinionAllows : Bool := true
  deriving Repr

/-- Implementing Regulation 2018/1101, Art. 5: the Commission drafts an authorisation if and
    only if the evidence of serious damage is sufficient; the decision is adopted by the
    examination procedure. -/
def authorised (a : Application) : Bool :=
  a.covered && a.complete && a.seriousDamageShown && a.committeeOpinionAllows

/-- The criteria are non-cumulative and not decisive: invoking many does not replace the
    evidence of serious damage. -/
theorem criteria_not_sufficient (a : Application) (h : a.seriousDamageShown = false) :
    authorised a = false := by simp [authorised, h]

/-- Art. 5, first paragraph: covered persons may not comply, directly or through a subsidiary
    or intermediary, actively or by deliberate omission, with a requirement or prohibition
    based on an Annex act (including requests of foreign courts). Bank Melli Iran
    (C-124/20, paras. 49 to 51): the prohibition applies even without any order of a foreign
    authority directed at the person. -/
structure Conduct where
  person : Person
  /-- The conduct complies with a requirement or prohibition of an Annex act. -/
  compliesWithAnnexAct : Bool
  /-- A foreign authority addressed an order to the person (irrelevant after Bank Melli). -/
  foreignOrder : Bool := false
  authorisation : Bool := false
  deriving Repr

def breachesArt5 (c : Conduct) : Bool :=
  c.person.covered && c.compliesWithAnnexAct && !c.authorisation

/-- Bank Melli Iran: the absence of a foreign order does not take conduct outside Art. 5. -/
theorem bank_melli_no_order_needed (c : Conduct) :
    breachesArt5 { c with foreignOrder := false } = breachesArt5 c := rfl

/-- Art. 5, second paragraph: authorised compliance is lawful. -/
theorem authorised_compliance_lawful (c : Conduct) (h : c.authorisation = true) :
    breachesArt5 c = false := by simp [breachesArt5, h]

/-- Bank Melli Iran, paras. 52 to 68: a covered person may terminate a contract without
    giving reasons, but in civil proceedings, once the evidence prima facie shows compliance
    with an Annex act, the burden shifts to that person to show it acted for other reasons. -/
def burdenOnTerminatingParty (primaFacieCompliance : Bool) : Bool := primaFacieCompliance

/-- Bank Melli Iran, paras. 69 to 95: annulling the termination is a possible consequence,
    subject to proportionality (in particular the economic losses the person would suffer in
    the third country). -/
def annulmentAvailable (breach proportionate : Bool) : Bool := breach && proportionate

/-- Art. 6: damages claim ("clawback"): all damages, including legal costs, caused by the
    application of an Annex act or actions based on it. -/
structure DamageClaim where
  damages : Nat
  legalCosts : Nat
  claimantCovered : Bool := true
  /-- Engaged in an Art. 1 activity (international trade, capital movements, related
      commercial activities). -/
  art1Activity : Bool := true
  deriving Repr

def recoverable (c : DamageClaim) : Nat :=
  if c.claimantCovered && c.art1Activity then c.damages + c.legalCosts else 0

theorem recoverable_includes_costs (c : DamageClaim) (h1 : c.claimantCovered = true)
    (h2 : c.art1Activity = true) : recoverable c = c.damages + c.legalCosts := by
  simp [recoverable, h1, h2]

/-- Art. 6, third paragraph: besides the ordinary heads of jurisdiction, proceedings may be
    brought in any Member State where the defendant (or its agent or intermediary) holds
    assets. -/
def forumAvailable (ordinaryJurisdiction holdsAssetsThere : Bool) : Bool :=
  ordinaryJurisdiction || holdsAssetsThere

/-- Art. 11a(2): delegation of power for five years from 20 February 2014, tacitly extended
    by periods of identical duration. -/
def delegationStart : Date := ⟨2014, 2, 20⟩
def delegationYears : Nat := 5

/-- End of the k-th delegation period (k = 0 is the first). -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (12 * delegationYears * (k + 1))

/-- The period running on a date: the first k whose end is after the date (bounded search). -/
def currentPeriod (d : Date) : Nat :=
  ((List.range 50).find? (fun k => decide (d < delegationPeriodEnd k))).getD 50

/-- Art. 11a(2): Commission report nine months before the end of the period; opposition by
    Parliament or Council three months before. -/
def reportDue (k : Nat) : Date :=
  let e := delegationPeriodEnd k
  (Date.addMonths ⟨e.year - 1, e.month, e.day⟩ 3)

def oppositionDeadline (k : Nat) : Date :=
  let e := delegationPeriodEnd k
  (Date.addMonths ⟨e.year - 1, e.month, e.day⟩ 9)

/-- On 10 December 2026 the third period runs, ending 20 February 2029. -/
theorem delegation_today :
    currentPeriod ⟨2026, 12, 10⟩ = 2 ∧ delegationPeriodEnd 2 = ⟨2029, 2, 20⟩ := by decide

theorem delegation_report_2028 : reportDue 2 = ⟨2028, 5, 20⟩ := by decide
theorem delegation_opposition_2028 : oppositionDeadline 2 = ⟨2028, 11, 20⟩ := by decide

/-- Art. 11a(5): objection period two months, extendable by four months. -/
def objectionMonths (extended : Bool) : Nat := if extended then 6 else 2

end Reg2271_96

/-! ## Directive 2002/47/EC: financial collateral arrangements -/

namespace Dir2002_47

/-- Art. 1(2): categories of collateral taker and collateral provider. -/
inductive Party where
  /-- (a) public authority (including debt management offices). -/
  | publicAuthority
  /-- (b) central bank, ECB, BIS, multilateral development bank, IMF, EIB. -/
  | centralBank
  /-- (c) supervised financial institution (credit institution, investment firm, insurer,
      UCITS, management company, ...). -/
  | financialInstitution
  /-- (d) central counterparty, settlement agent, clearing house, trustee for bondholders. -/
  | marketInfrastructure
  /-- (e) any other non-natural person (corporate). -/
  | corporate
  /-- A natural person: outside every category. -/
  | naturalPerson
  deriving DecidableEq, Repr

/-- One of the institutions of points (a) to (d). -/
def Party.isInstitution : Party → Bool
  | .publicAuthority | .centralBank | .financialInstitution | .marketInfrastructure => true
  | _ => false

/-- Art. 1(4)(a): the collateral. -/
inductive Collateral where
  | cash | financialInstruments | creditClaims
  deriving DecidableEq, Repr

/-- Art. 2(1)(a) to (c). -/
inductive Kind where
  | titleTransfer | security
  deriving DecidableEq, Repr

/-- Member State options exercised (Art. 1(3), 1(4)(b), 1(4)(c)). -/
structure Options where
  excludeCorporates : Bool := false
  excludeOwnShares : Bool := false
  excludeConsumerOrSmallDebtorClaims : Bool := false
  deriving Repr

/-- Art. 2(2) and Private Equity Insurance Group (C-156/15, paras. 38 to 44): collateral is
    "provided" when in the possession or under the control of the collateral taker; a right of
    substitution, of withdrawing excess collateral or of collecting proceeds of credit claims
    does not prevent this, but a free right of the provider to dispose of the collateral does. -/
structure Provision where
  possessionOrControlOfTaker : Bool
  providerMayDisposeFreely : Bool := false
  evidencedInWriting : Bool := true
  deriving Repr

def Provision.provided (p : Provision) : Bool :=
  p.possessionOrControlOfTaker && !p.providerMayDisposeFreely

/-- An arrangement. -/
structure Arrangement where
  kind : Kind
  taker : Party
  provider : Party
  collateral : Collateral
  provision : Provision
  /-- Art. 1(5): the arrangement can be evidenced in writing or a legally equivalent manner. -/
  arrangementInWriting : Bool := true
  /-- Art. 1(4)(b): the collateral is the provider's own shares, shares in affiliates or in
      undertakings owning essential means of production or real property. -/
  ownOrAffiliateShares : Bool := false
  /-- Art. 1(4)(c): credit claim whose debtor is a consumer or a micro or small enterprise. -/
  consumerOrSmallDebtor : Bool := false
  deriving Repr

/-- Art. 1(2): both parties in the categories, and a corporate (e) only facing an institution
    of (a) to (d). -/
def partiesQualify (o : Options) (a : Arrangement) : Bool :=
  let ok (x y : Party) : Bool :=
    x.isInstitution || (x == .corporate && y.isInstitution && !o.excludeCorporates)
  ok a.taker a.provider && ok a.provider a.taker

/-- Art. 1: the Directive applies. -/
def inScope (o : Options) (a : Arrangement) : Bool :=
  partiesQualify o a && a.provision.provided && a.provision.evidencedInWriting &&
  a.arrangementInWriting &&
  !(o.excludeOwnShares && a.collateral == .financialInstruments && a.ownOrAffiliateShares) &&
  !(o.excludeConsumerOrSmallDebtorClaims && a.collateral == .creditClaims &&
    a.consumerOrSmallDebtor && !(a.taker == .centralBank || a.provider == .centralBank))

/-- Two corporates are never within the Directive. -/
theorem two_corporates_outside (o : Options) (a : Arrangement) (h1 : a.taker = .corporate)
    (h2 : a.provider = .corporate) : inScope o a = false := by
  simp [inScope, partiesQualify, h1, h2, Party.isInstitution]

/-- Natural persons are outside the Directive. -/
theorem natural_person_outside (o : Options) (a : Arrangement) (h : a.provider = .naturalPerson) :
    inScope o a = false := by
  simp [inScope, partiesQualify, h, Party.isInstitution]

/-- Private Equity Insurance Group: if the provider may freely dispose of the funds, the
    collateral has not been provided and the Directive does not apply. -/
theorem free_disposal_outside (o : Options) (a : Arrangement)
    (h : a.provision.providerMayDisposeFreely = true) : inScope o a = false := by
  simp [inScope, Provision.provided, h]

/-- Art. 1(4)(c): the consumer debtor exclusion does not reach credit claims provided to a
    central bank (the Eurosystem collateral framework). -/
theorem central_bank_claims_kept (a : Arrangement) (h : a.taker = .centralBank)
    (hp : a.provider = .financialInstitution) (hc : a.collateral = .creditClaims)
    (hprov : a.provision.provided = true) (hw : a.provision.evidencedInWriting = true)
    (hw2 : a.arrangementInWriting = true) :
    inScope { excludeConsumerOrSmallDebtorClaims := true } a = true := by
  simp [inScope, partiesQualify, h, hp, hc, hprov, hw, hw2, Party.isInstitution]

/-- Art. 4(1): how each kind of collateral may be realised under a security arrangement. -/
inductive Realisation where
  | sale | appropriation | setOff
  deriving DecidableEq, Repr

def realisationAvailable : Collateral → Realisation → Bool
  | .financialInstruments, .sale | .financialInstruments, .appropriation
  | .financialInstruments, .setOff => true
  | .cash, .setOff => true
  | .creditClaims, .sale | .creditClaims, .appropriation | .creditClaims, .setOff => true
  | _, _ => false

/-- Art. 4(2): appropriation requires agreement on it and on valuation. -/
def mayRealise (c : Collateral) (r : Realisation) (enforcementEvent appropriationAgreed
    valuationAgreed : Bool) : Bool :=
  enforcementEvent && realisationAvailable c r &&
  (r != .appropriation || (appropriationAgreed && valuationAgreed))

theorem cash_only_set_off (r : Realisation) (h : r ≠ .setOff) :
    realisationAvailable .cash r = false := by
  cases r <;> simp_all [realisationAvailable]

theorem appropriation_needs_valuation (c : Collateral) (e a : Bool) :
    mayRealise c .appropriation e a false = false := by
  simp [mayRealise]

/-- Art. 4(4) and 7(2): requirements that national law may not impose on realisation or on
    close-out netting (unless the parties agreed otherwise). -/
inductive Formality where
  | priorNotice | courtApproval | publicAuction | waitingPeriod
  deriving DecidableEq, Repr

def mayBeImposed (_ : Formality) (agreedByParties : Bool) : Bool := agreedByParties

/-- Art. 5: right of use under a security arrangement, only if the terms so provide, never
    for credit claims (Art. 5(6)), never meaningful for title transfer (the taker is owner). -/
def rightOfUse (k : Kind) (c : Collateral) (termsProvide : Bool) : Bool :=
  k == .security && c != .creditClaims && termsProvide

theorem no_right_of_use_credit_claims (k : Kind) (t : Bool) :
    rightOfUse k .creditClaims t = false := by simp [rightOfUse]

/-- Art. 5(2): after use, equivalent collateral must be transferred at the latest on the
    due date (or its value set off if the terms so provide). Days are day numbers. -/
def returnTimely (returnedOn : Option Nat) (dueDate : Nat) (setOffAgreed : Bool) : Bool :=
  match returnedOn with
  | some r => r ≤ dueDate
  | none => setOffAgreed

/-- Art. 2(1)(i): equivalent collateral: same amount and currency for cash; same issuer,
    issue or class, nominal amount, currency and description for instruments. -/
structure Asset where
  kind : Collateral
  issuer : String := ""
  issue : String := ""
  currency : String
  amount : Nat
  deriving DecidableEq, Repr

def equivalent (a b : Asset) : Bool :=
  match a.kind, b.kind with
  | .cash, .cash => a.amount == b.amount && a.currency == b.currency
  | .financialInstruments, .financialInstruments =>
      a.issuer == b.issuer && a.issue == b.issue && a.amount == b.amount && a.currency == b.currency
  | _, _ => false

theorem equivalent_refl_cash (a : Asset) (h : a.kind = .cash) : equivalent a a = true := by
  simp [equivalent, h]

/-- Art. 2(1)(n) and Art. 7: close-out netting. The obligations are accelerated and valued,
    and the party owing more pays the balance. Result: (payer is party A, net sum). -/
def closeOut (owedByA owedByB : Nat) : Bool × Nat :=
  if owedByA ≥ owedByB then (true, owedByA - owedByB) else (false, owedByB - owedByA)

/-- The net sum is the difference of the gross amounts. -/
theorem closeOut_net (a b : Nat) :
    (closeOut a b).2 + min a b = max a b := by
  unfold closeOut; split <;> simp <;> omega

/-- Netting is symmetric: swapping the parties swaps the payer and keeps the sum (except
    when both owe the same, where nothing is due). -/
theorem closeOut_symm (a b : Nat) : (closeOut a b).2 = (closeOut b a).2 := by
  unfold closeOut; split <;> split <;> simp <;> omega

/-- The net exposure never exceeds either gross exposure: the purpose of netting. -/
theorem closeOut_le (a b : Nat) : (closeOut a b).2 ≤ max a b := by
  unfold closeOut; split <;> simp <;> omega

/-- Resolution regimes whose restrictions prevail over Arts. 4 to 7 (Art. 1(6)); Art. 9a states
    that the Directive is without prejudice to the same acts (and to Directive 2008/48/EC, not
    modelled). -/
inductive Regime where
  /-- Directive 2014/59/EU (BRRD), Title IV, Chapters V and VI. -/
  | brrd
  /-- Regulation (EU) 2021/23 (CCP recovery and resolution), applicable 12 August 2022. -/
  | ccp
  /-- Directive (EU) 2025/1 (IRRD), from 30 January 2027. -/
  | irrd
  deriving DecidableEq, Repr

def ccpFrom : Date := ⟨2022, 8, 12⟩
def irrdFrom : Date := ⟨2027, 1, 30⟩

def carveOutApplies (d : Date) : Regime → Bool
  | .brrd => true
  | .ccp => decide (ccpFrom ≤ d)
  | .irrd => decide (irrdFrom ≤ d)

/-- Arts. 4 to 7 protect the arrangement against a restriction unless it is imposed under a
    regime carved out on that date. -/
def protectedAgainst (d : Date) (r : Regime) : Bool := !carveOutApplies d r

/-- On 10 December 2026 an insurance resolution stay cannot yet override the Directive; from
    30 January 2027 it can. -/
theorem irrd_carve_out_dates :
    protectedAgainst ⟨2026, 12, 10⟩ .irrd = true ∧ protectedAgainst ⟨2027, 1, 30⟩ .irrd = false := by
  decide

/-- Art. 8(1) and (2): zero-hour and suspect-period rules. Times are minutes in the day. -/
structure Timing where
  /-- The arrangement came into existence, or the collateral was provided, on the day of
      commencement of the winding-up proceedings or reorganisation measures. -/
  sameDay : Bool
  /-- Before the commencement day (in the prescribed period). -/
  before : Bool := false
  /-- On the same day: after the moment of commencement. -/
  afterMoment : Bool := false
  /-- Art. 8(2): the taker proves it was not and should not have been aware. -/
  takerUnaware : Bool := false
  deriving Repr

/-- Art. 8(1) and (2): whether the arrangement may be avoided on the sole basis of its timing. -/
def avoidableForTiming (t : Timing) : Bool :=
  if t.before then false
  else if t.sameDay && !t.afterMoment then false
  else if t.sameDay && t.afterMoment then !t.takerUnaware
  else true

theorem zero_hour_rule_disapplied :
    avoidableForTiming { sameDay := true } = false := rfl

theorem after_moment_needs_good_faith :
    avoidableForTiming { sameDay := true, afterMoment := true } = true ∧
    avoidableForTiming { sameDay := true, afterMoment := true, takerUnaware := true } = false :=
  ⟨rfl, rfl⟩

/-- Art. 8(3): top-up and substitution collateral is protected on the same terms as the
    original provision; the substitute must be of "substantially the same value"
    (tolerance in basis points chosen by the court, a parameter). -/
def substitutionProtected (originalValue substituteValue toleranceBp : Nat) : Bool :=
  substituteValue * 10000 + originalValue * toleranceBp ≥ originalValue * 10000 &&
  substituteValue * 10000 ≤ originalValue * 10000 + originalValue * toleranceBp

/-- Art. 9: book-entry securities collateral is governed by the law of the country where the
    relevant account is maintained, with no renvoi (PRIMA). -/
def governingLaw (accountCountry : String) (_issuerCountry _takerCountry : String) : String :=
  accountCountry

theorem prima_ignores_issuer (acc i1 i2 t : String) :
    governingLaw acc i1 t = governingLaw acc i2 t := rfl

/-- Art. 11: transposition deadline. -/
def transpositionDeadline : Date := ⟨2003, 12, 27⟩

end Dir2002_47

/-! ## Regulation (EU) 2018/1672: cash controls -/

namespace Reg2018_1672

/-- Art. 2(1)(a): cash. -/
inductive CashKind where
  | currency | bearerNegotiable | gold | prepaidCard
  deriving DecidableEq, Repr

/-- Annex I, point 1: gold coins with a gold content of at least 90 %, bullion of at least
    99.5 % (in per mille). -/
inductive GoldForm where
  | coin | bullion
  deriving DecidableEq, Repr

def goldMinPerMille : GoldForm → Nat
  | .coin => 900
  | .bullion => 995

def goldIsCash (f : GoldForm) (perMille : Nat) : Bool := perMille ≥ goldMinPerMille f

/-- Annex I, point 2 is "P.M.": no prepaid card is cash as yet. -/
def prepaidCardIsCash : Bool := false

/-- An item carried or sent, with its value in euro. -/
structure Item where
  kind : CashKind
  valueEur : Nat
  goldForm : GoldForm := .coin
  goldPerMille : Nat := 0
  deriving Repr

def Item.isCash (i : Item) : Bool :=
  match i.kind with
  | .currency | .bearerNegotiable => true
  | .gold => goldIsCash i.goldForm i.goldPerMille
  | .prepaidCard => prepaidCardIsCash

/-- The value of the cash in a set of items (other items do not count). -/
def cashValue (items : List Item) : Nat :=
  (items.filter Item.isCash).foldr (fun i acc => i.valueEur + acc) 0

/-- Arts. 3(1) and 4(1): the threshold. -/
def threshold : Nat := 10000

/-- Art. 3(1): carriers entering or leaving the Union with cash of EUR 10 000 or more must
    declare it. The value is aggregated over all the cash the carrier carries. -/
def mustDeclare (items : List Item) : Bool := cashValue items ≥ threshold

theorem threshold_inclusive : mustDeclare [⟨.currency, 10000, .coin, 0⟩] = true := rfl
theorem below_threshold : mustDeclare [⟨.currency, 9999, .coin, 0⟩] = false := rfl

/-- Gold coins of 22 carat (916.7 per mille) are cash, 18-carat (750) jewellery-grade coins
    are not. -/
theorem sovereign_is_cash : (Item.mk .gold 500 .coin 916).isCash = true := rfl
theorem eighteen_carat_not_cash : (Item.mk .gold 500 .coin 750).isCash = false := rfl

/-- Adding items never removes the duty to declare. -/
theorem mustDeclare_mono (items : List Item) (i : Item) (h : mustDeclare items = true) :
    mustDeclare (i :: items) = true := by
  unfold mustDeclare cashValue at *
  simp only [List.filter_cons]
  split <;> simp_all <;> omega

/-- Art. 3(1): the obligation is not fulfilled if the information is incorrect or incomplete
    or the cash is not made available for control. -/
structure Declaration where
  made : Bool
  correct : Bool := true
  complete : Bool := true
  availableForControl : Bool := true
  deriving Repr

def Declaration.fulfils (d : Declaration) : Bool :=
  d.made && d.correct && d.complete && d.availableForControl

/-- Art. 4(1): unaccompanied cash: the authorities may require a disclosure declaration
    within 30 days; computed here under Regulation 1182/71 from the request. -/
def disclosureDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.days 30)

/-- Art. 4(1): disclosure is fulfilled only if made before the deadline expires, correct,
    complete, with the cash available for control. -/
def disclosureFulfilled (hol : List Date) (request : Date) (madeOn : Option Date)
    (d : Declaration) : Bool :=
  match madeOn with
  | some m => decide (m.toDays ≤ disclosureDeadline hol request) && d.fulfils
  | none => false

/-- Art. 5(3): if the obligation is not fulfilled, the authorities draw up an ex officio
    declaration. -/
def exOfficio (obliged : Bool) (fulfilled : Bool) : Bool := obliged && !fulfilled

/-- Art. 6: below the threshold, cash is recorded if there are indications of criminal
    activity. -/
def recordSubThreshold (items : List Item) (indications : Bool) : Bool :=
  !mustDeclare items && indications

/-- Art. 7(1): grounds for temporary detention. -/
def detentionGround (obligationBreached indicationsOfCrime : Bool) : Bool :=
  obligationBreached || indicationsOfCrime

/-- Art. 7(3): the detention lasts at most 30 days, extendable after a thorough necessity and
    proportionality assessment to a maximum of 90 days. -/
def baseDetentionDays : Nat := 30
def maxDetentionDays : Nat := 90

def detentionLimit (extended : Bool) : Nat := if extended then maxDetentionDays else baseDetentionDays

/-- Day number by which the cash must be released (absent a further determination). -/
def releaseBy (detainedOn : Date) (extended : Bool) : Nat := detainedOn.toDays + detentionLimit extended

def detentionLawful (ground : Bool) (days : Nat) (extended : Bool) : Bool :=
  ground && days ≤ detentionLimit extended

/-- No temporary detention under Art. 7 can exceed 90 days. -/
theorem detention_at_most_90 (g : Bool) (d : Nat) (e : Bool) (h : detentionLawful g d e = true) :
    d ≤ 90 := by
  cases e <;> simp [detentionLawful, detentionLimit, baseDetentionDays, maxDetentionDays] at h <;> omega

/-- Without a ground, no detention at all, whatever the amount (Art. 7(1)). -/
theorem no_ground_no_detention (d : Nat) (e : Bool) : detentionLawful false d e = false := rfl

/-- Arts. 9(3) and 10(4): information to the FIU and to the other Member States within
    15 working days of being obtained. -/
def transmissionWorkingDays : Nat := 15

def transmissionDeadline (hol : List Date) (obtained : Date) : Nat :=
  addWorkingDays hol obtained.toDays transmissionWorkingDays

/-- Art. 13(4) and (5): retention for five years, extendable once by at most three years. -/
def retentionYears (extensionYears : Nat) : Nat := 5 + min extensionYears 3

def erasureDate (obtained : Date) (extensionYears : Nat) : Date :=
  obtained.addMonths (12 * retentionYears extensionYears)

theorem retention_at_most_8 (e : Nat) : retentionYears e ≤ 8 := by
  unfold retentionYears; omega

/-- Art. 19(1): Commission evaluation by 3 December 2021 and every five years thereafter. -/
def evaluationDue (k : Nat) : Date := ⟨2021 + 5 * k, 12, 3⟩

theorem second_evaluation : evaluationDue 1 = ⟨2026, 12, 3⟩ := rfl

/-- Art. 21: application from 3 June 2021; before, Regulation 1889/2005 applied (same
    EUR 10 000 threshold, but only to carriers: unaccompanied cash, gold and the Art. 7
    detention regime were new). -/
def appliesFrom : Date := ⟨2021, 6, 3⟩

/-- Whether unaccompanied cash could be subject to disclosure on a date. -/
def unaccompaniedControlled (d : Date) : Bool := decide (appliesFrom ≤ d)

theorem unaccompanied_2020 : unaccompaniedControlled ⟨2020, 12, 31⟩ = false := by decide

end Reg2018_1672

/-! ## Regulation (EC) No 1210/2003: Iraq -/

namespace Reg1210_2003

/-- Art. 4(1): cut-off date: funds of the previous Government located outside Iraq on
    22 May 2003; also the date of Art. 6(1)(a) liens and judgments. -/
def cutOff : Date := ⟨2003, 5, 22⟩

/-- Art. 3(2)(a): cultural property exported before 6 August 1990 is outside the prohibition. -/
def culturalCutOff : Date := ⟨1990, 8, 6⟩

/-- Art. 18(3): Arts. 2 and 10 applied until 30 June 2011. -/
def oilArticlesEnd : Date := ⟨2011, 6, 30⟩

/-- Art. 18(1) and (2): entry into force the day after publication (OJ L 169, 8.7.2003);
    application from 23 May 2003, save for Arts. 4 and 6. -/
def entryIntoForce : Date := ⟨2003, 7, 9⟩
def retroactiveFrom : Date := ⟨2003, 5, 23⟩

/-- Articles whose temporal application is modelled. -/
inductive Article where
  | art2 | art3 | art4 | art6 | art10 | other
  deriving DecidableEq, Repr

def applicable (a : Article) (d : Date) : Bool :=
  match a with
  | .art4 | .art6 => decide (entryIntoForce ≤ d)
  | .art2 | .art10 => decide (retroactiveFrom ≤ d) && decide (d ≤ oilArticlesEnd)
  | _ => decide (retroactiveFrom ≤ d)

/-- The Development Fund for Iraq deposit duty (Art. 2) and the immunity (Art. 10) are spent. -/
theorem oil_articles_spent :
    applicable .art2 ⟨2026, 12, 10⟩ = false ∧ applicable .art10 ⟨2026, 12, 10⟩ = false := by
  decide

/-- Numbers of entries in Annexes III and IV in consolidation 02003R1210-20261024. -/
def annexIIIEntries : Nat := 1
def annexIVEntries : Nat := 73

/-- Art. 4(2): persons whose funds are frozen. -/
inductive Annex4Kind where
  | saddamHussein | seniorOfficial | familyMember | ownedOrControlledEntity
  deriving DecidableEq, Repr

/-- Art. 4: freezing. -/
structure Funds where
  /-- Art. 4(1): belong to the previous Government or its bodies, listed in Annex III. -/
  annexIII : Bool := false
  /-- Art. 4(1): located outside Iraq on 22 May 2003. -/
  outsideIraqOnCutOff : Bool := false
  /-- Art. 4(2): belong to, owned or held by a person listed in Annex IV. -/
  annexIV : Bool := false
  deriving Repr

def frozen (f : Funds) : Bool := (f.annexIII && f.outsideIraqOnCutOff) || f.annexIV

/-- Funds of the previous Government that were inside Iraq on 22 May 2003 are not frozen
    by Art. 4(1). -/
theorem inside_iraq_not_frozen : frozen { annexIII := true } = false := rfl

/-- Art. 4(4): the humanitarian exemption, which needs no authorisation. -/
inductive HumanitarianActor where
  | unitedNations | internationalOrganisation | observerHumanitarian | appealNgo
  | partnerOfThese | designatedBySanctionsCommittee | other
  deriving DecidableEq, Repr

def humanitarianExempt (a : HumanitarianActor) (basicNeeds : Bool) : Bool :=
  basicNeeds && a != .other

/-- Art. 5(2): authorisation grounds; (d) requires notification two weeks before. -/
inductive Ground where
  | basicNeeds | legalFees | holdingFees | extraordinary
  deriving DecidableEq, Repr

/-- Art. 5(2)(d): the notification must precede the authorisation by at least two weeks. -/
def notifiedInTime (g : Ground) (notified : Option Date) (authorisation : Date) : Bool :=
  match g with
  | .extraordinary =>
      match notified with
      | some n => decide (n.toDays + 14 ≤ authorisation.toDays)
      | none => false
  | _ => true

/-- Art. 6(1): release to satisfy a lien or judgment: all conditions cumulative. -/
structure LienRelease where
  /-- (a) judicial, administrative or arbitral lien established, or judgment rendered. -/
  establishedOn : Date
  /-- (b) used exclusively for the claims secured or recognised. -/
  exclusivelyForClaim : Bool
  /-- (c) not in breach of Regulation 3541/92 (Iraqi claims barred by the 1990 embargo). -/
  notBarredBy3541 : Bool
  /-- (d) not contrary to public policy. -/
  notContraryToPublicPolicy : Bool
  deriving Repr

def lienReleaseAllowed (r : LienRelease) : Bool :=
  decide (r.establishedOn < cutOff) && r.exclusivelyForClaim && r.notBarredBy3541 &&
  r.notContraryToPublicPolicy

/-- Art. 6(1)(a): "prior to 22 May 2003": a lien of that very day does not qualify. -/
theorem lien_on_cutoff_excluded (r : LienRelease) (h : r.establishedOn = cutOff) :
    lienReleaseAllowed r = false := by
  have hlt : ¬ (cutOff < cutOff) := by decide
  simp [lienReleaseAllowed, h, hlt]

/-- Art. 6(2): purposes for which frozen funds may otherwise be unfrozen. -/
inductive Purpose where
  | transferToDfiSuccessor | lien | other
  deriving DecidableEq, Repr

/-- Art. 6: lawful unfreezing (outside the Art. 5 derogations, which concern Art. 4(3)). -/
def unfreezingLawful (p : Purpose) (lien : Option LienRelease) : Bool :=
  match p with
  | .transferToDfiSuccessor => true
  | .lien => match lien with
    | some r => lienReleaseAllowed r
    | none => false
  | .other => false

/-- Frozen funds can go nowhere but to the successor arrangements to the Development Fund for
    Iraq (UNSCR 1483 (2003) and 1956 (2010)), save for pre-2003 liens. -/
theorem only_dfi_or_lien (p : Purpose) (l : Option LienRelease) (h : unfreezingLawful p l = true) :
    p = .transferToDfiSuccessor ∨ p = .lien := by
  cases p <;> simp_all [unfreezingLawful]

/-- Art. 3: Iraqi cultural property. -/
structure CulturalItem where
  illegallyRemoved : Bool
  exportedOn : Option Date := none
  returningToIraq : Bool := false
  deriving Repr

def tradeProhibited (c : CulturalItem) : Bool :=
  c.illegallyRemoved && !c.returningToIraq &&
  match c.exportedOn with
  | some d => !decide (d < culturalCutOff)
  | none => true

theorem pre_invasion_export_free :
    tradeProhibited { illegallyRemoved := true, exportedOn := some ⟨1989, 1, 1⟩ } = false := by
  decide

/-- Art. 10(3) (spent): the immunity did not cover contracts entered into by Iraq after
    30 June 2004. -/
def immunityCovers (contractDate : Date) (d : Date) : Bool :=
  applicable .art10 d && decide (contractDate ≤ ⟨2004, 6, 30⟩)

/-- Art. 7(1): circumvention requires knowing and intentional participation (stricter than
    Regulation 269/2014, which since 2025 codifies the Afrasiabi acceptance of the risk). -/
def circumvents (objectOrEffect knowing intentional : Bool) : Bool :=
  objectOrEffect && knowing && intentional

theorem accepting_risk_not_enough : circumvents true true false = false := rfl

/-- Art. 9: liability for freezing in good faith, as Art. 10(1) of Regulation 269/2014. -/
def liableForFreezing := EuLaw.Sanctions.Reg269.liableForFreezing

/-- Art. 4a: liability for making available only with knowledge or reasonable cause to
    suspect, as Art. 10(2) of Regulation 269/2014. -/
def liableForMakingAvailable := EuLaw.Sanctions.Reg269.liableForAction

/-- Art. 16: scope, identical connecting factors to Art. 17 of Regulation 269/2014. -/
def applies := EuLaw.Sanctions.Reg269.applies

end Reg1210_2003

/-- Art. 10 of 31988L0361: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art10Addressees : List String := ["Member States"]

/-! ### Art. 12 of 32002L0047: entry into force -/

/-- Art. 12 of 32002L0047: publication in the Official Journal on 27 June 2002. -/
def art12Publication : EuLaw.Time.Date := ⟨2002, 6, 27⟩

/-- Art. 12 of 32002L0047: entry into force on the day of its publication, that is 27 June 2002. -/
def art12EntryIntoForce : EuLaw.Time.Date := ⟨2002, 6, 27⟩

/-- Art. 13 of 32002L0047: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art13Addressees : List String := ["Member States"]

/-! ### Art. 12 of 31996R2271: entry into force -/

/-- Art. 12 of 31996R2271: publication in the Official Journal on 29 November 1996. -/
def art12Publication31996R2271 : EuLaw.Time.Date := ⟨1996, 11, 29⟩

/-- Art. 12 of 31996R2271: entry into force on the day of its publication, that is 29 November 1996. -/
def art12EntryIntoForce31996R2271 : EuLaw.Time.Date := ⟨1996, 11, 29⟩

/-! ### Art. 17 of 32003R1210: repeal -/

/-- Art. 17 of 32003R1210: Regulation (EC) No 2465/96 is repealed. -/
def art17Repealed : String := "Regulation (EC) No 2465/96"

/-! ### Art. 9 of 31988L0361: repeal -/

/-- Art. 9 of 31988L0361: The First Directive of 11 May 1960 and Directive 72/156/EEC are repealed with effect from 1 July 1990. -/
def art9Repealed : String := "The First Directive of 11 May 1960 and Directive 72/156/EEC"

/-- Art. 9 of 31988L0361: the repeal takes effect on 1 July 1990. -/
def art9RepealEffective : EuLaw.Time.Date := ⟨1990, 7, 1⟩

end EuLaw.Economy

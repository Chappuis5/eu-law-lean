import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Banking.EBA
import EuLawLean.Finance.MiCA

/-!
# Directive 2014/65/EU on markets in financial instruments (MiFID II)

## Source and version

Directive 2014/65/EU of the European Parliament and of the Council of 15 May 2014, OJ L 173,
12.6.2014, p. 349, ELI <http://data.europa.eu/eli/dir/2014/65/oj>. Text checked against the
latest consolidated version 02014L0065-20260606 (CELLAR), which incorporates M1 Regulation (EU)
No 909/2014, M2 Directive (EU) 2016/97, M3 Directive (EU) 2016/1034, M4 Directive (EU) 2019/2034
(new Art. 15: initial capital by reference to the IFD), M5 Regulation (EU) 2019/2115, M6
Directive (EU) 2019/2177, M7 Directive (EU) 2020/1504 (Art. 2(1)(p): crowdfunding service
providers), M8 Directive (EU) 2021/338 (the "quick fix": Art. 2(1)(j) and 2(4), Art. 24(5a),
the 300 000 lot threshold of Art. 57(1)), M9 Regulation (EU) 2022/858, M10 Directive (EU)
2022/2556, M11 Directive (EU) 2023/2864, M12 Directive (EU) 2024/790 (among others the new
wording of Art. 2(1)(d)(ii), with the exception for non-financial entities trading on a venue
for liquidity management or risk reduction, and the deletion of a paragraph of Art. 1) and M13
Directive (EU) 2024/2811 (Listing Act: research rules of Art. 24(3a) to (3e) and (9a)).

CELLAR records no amending act after Directive (EU) 2024/2811, so the version used contains no
amendment from the Retail Investment Strategy; that package was not checked further in this
run and is not modelled.

Dates: in force on 2 July 2014 (Art. 96: twentieth day after publication in OJ L 173 of
12 June 2014); transposition by 3 July 2017 and application from 3 January 2018 (Art. 93(1)).

## Modelled provisions

* Art. 2(1): the sixteen exemptions (a) to (p), each with its conditions as inputs, including
  the ancillary activity exemption for commodity derivatives of point (j) and the conditions of
  point (d) for own-account dealers; Art. 2(4): the elements for the ancillary test (EUR 3 billion
  net outstanding notional, capital employed, relative size).
* Art. 3(1) and (3): optional exemptions and the loss of the passport.
* Art. 4(1)(1), (2), (10), (11): investment firm, investment services and activities,
  professional and retail client.
* Annex I: Sections A (nine investment services and activities), B (seven ancillary services)
  and C (eleven financial instruments), with the mapping from the merged classes of
  `MiCA.MiFIDService`.
* Arts. 5(1), 6(1), 7(1) and (3), 15: authorisation requirement, no authorisation for ancillary
  services alone, decision within six months of a complete application, initial capital under
  Art. 9 of Directive (EU) 2019/2034 (IFD) as a parameter.
* Annex II and Art. 30: professional clients per se (including large undertakings meeting two
  of three size requirements), professional clients on request (two of three criteria, the
  adequate assessment and the three-step written procedure), opting down, eligible
  counterparties.
* Art. 25(2) to (4) and Art. 30(1): suitability, appropriateness and execution-only for
  non-complex instruments.
* Art. 24(7) to (9): inducements under independent advice, portfolio management and other
  services.
* Art. 57(1), (5): position limits for agricultural and critical or significant commodity
  derivatives (300 000 lots), the four exemptions, ESMA's two-month opinion.
* Arts. 34 and 35: passporting by free provision of services (one month transmission, one month
  prior notice of changes) and by branch (three months to communicate, start on the host's
  communication or at the latest two months after transmission).

Not modelled: organisational requirements (Arts. 16 to 23), best execution and client order
handling (Arts. 27, 28), tied agents (Art. 29), trading venues (Title III), position reporting
(Art. 58), data reporting services, supervision and sanctions (Title VI), the research regime
of Art. 24(3a) to (3e) and (9a), product governance (Art. 16(3), 24(2)).

## Checked figures and rules

* Art. 96: entry into force on the twentieth day after publication; Art. 93(1): transposition
  by 3 July 2017, application from 3 January 2018.
* Art. 4(1)(1), (2), (10), (11): definitions of investment firm, investment services and
  activities, professional client (Annex II) and retail client (not professional).
* Art. 5(1): prior authorisation for investment services or activities provided as a regular
  occupation or business on a professional basis.
* Art. 3(1): optional exemption only for persons not allowed to hold client funds or securities,
  limited to reception and transmission of orders and advice in transferable securities and CIU
  units with transmission to the listed recipients, or to the hedging services of points (d)
  and (e).
* Art. 2(1)(d): exemption lost by market makers, members of a regulated market or MTF (except
  non-financial entities whose venue transactions are liquidity management or risk-reducing),
  high-frequency traders and persons dealing on own account when executing client orders.
* Art. 2(1)(j): four conditions: ancillary on a group basis, not part of a financial group, no
  high-frequency trading, reporting on request; point (i) excludes persons dealing on own
  account when executing client orders.
* Art. 2(4)(a): annual threshold of EUR 3 billion of net outstanding notional exposure.
* Art. 3(3): persons exempt under Art. 3(1) do not benefit from Arts. 34 and 35.
* Art. 6(1): "Authorisation shall in no case be granted solely for the provision of ancillary
  services."
* Art. 7(3): the applicant is informed within six months of the submission of a complete
  application.
* Art. 15: authorisation only with sufficient initial capital under Art. 9 of Directive
  (EU) 2019/2034.
* Annex II, Section I(2): balance sheet total EUR 20 000 000, net turnover EUR 40 000 000, own
  funds EUR 2 000 000; two of three.
* Annex II, Section II.1: at least two of: transactions of significant size at an average
  frequency of 10 per quarter over the previous four quarters; portfolio exceeding EUR 500 000;
  at least one year in the financial sector in a professional position.
* Art. 30(1) and (2): with eligible counterparties (investment firms, credit institutions,
  insurers, UCITS, pension funds, other regulated financial institutions, governments, central
  banks, supranational organisations) firms executing orders, dealing on own account or
  receiving and transmitting orders need not comply with Art. 25; Art. 30(3): other undertakings
  need an express confirmation.
* Art. 25(4): execution-only only for execution or reception and transmission of orders, on the
  client's initiative, with a warning, compliance with Art. 23, in the instruments of point (a).
* Art. 24(7)(b) and (8): no acceptance and retention of third-party benefits, except clearly
  disclosed minor non-monetary benefits.
* Art. 57(1): critical or significant when open interest is at a minimum of 300 000 lots on
  average over a one-year period.
* Art. 57(5): ESMA opinion within two months of the notification.
* Art. 34(3): one month to forward; Art. 34(4) and 35(10): one month prior notice of changes;
  Art. 35(3), (5): three months; Art. 35(6): two months after transmission.

## Assumptions

* Amounts are in euro cents; "meeting" a size requirement of Annex II, Section I(2) means
  reaching it (at least the amount); "exceeds" EUR 500 000 is strict.
* Annex II, Section II.1, first criterion: "average frequency of 10 per quarter over the previous
  four quarters" is read as at least 40 transactions of significant size over those four
  quarters; "significant size" and "relevant market" are left to the input.
* Annex II, Section II.1, last paragraph: national criteria for municipalities and local public
  authorities "alternative" to the listed ones replace them; "additional" ones are required on
  top of them.
* Art. 3(1): condition (a) (no client assets) applies to every optional exemption; (b) and (c)
  together form one route, (d) and (e) two alternative routes.
* Art. 2(4): the three elements are indicators joined by "or" in the text; the operative test of
  Delegated Regulation (EU) 2021/1833 is not modelled, so whether the activity is ancillary is
  an input of point (j).
* Art. 24(7)(b) and (8): "accept and retain" is read as forbidding retention: a third-party
  benefit that is passed on to the client in full is compliant. The enabling payments of
  Art. 24(9) third subparagraph (custody costs, settlement fees, levies) are not treated as
  lifting the bans of Art. 24(7)(b) and (8).
* Art. 25(4): the text refers to credits or loans "as specified in Section B.1 of Annex I"; the
  description matches Section B(2), which is how it is read. "Admitted to trading" covers a
  regulated market, an equivalent third-country market or an MTF.
* Art. 30(1): disapplication of Art. 25 only for execution, dealing on own account and
  reception and transmission of orders with eligible counterparties. Art. 30(1) also disapplies
  Art. 24 (except paragraph 5a), Art. 27 and Art. 28(1); the inducement rules here do not take
  eligible counterparties into account.
* Art. 57(1): the 300 000 lot threshold is applied directly; the ESMA list under Art. 57(3) is
  taken as declaratory. Holdings covered by an exemption of the second subparagraph never count
  towards the limit. Under Art. 1(6), Arts. 57 and 58 also apply to persons exempt under Art. 2,
  so `breach` does not depend on `outOfScope`.
* Periods in months follow Regulation (EEC, Euratom) No 1182/71, Art. 3; the branch may commence
  on the day after the two-month period of Art. 35(6) has expired.
-/

namespace EuLaw.Finance.MiFID

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates -/

/-- Art. 96: entry into force on the twentieth day after publication (OJ L 173, 12.6.2014). -/
def entryIntoForce : Date := ⟨2014, 7, 2⟩

/-- Art. 93(1) first subparagraph: transposition deadline. -/
def transpositionDeadline : Date := ⟨2017, 7, 3⟩

/-- Art. 93(1) second subparagraph: Member States apply the measures from 3 January 2018. -/
def application : Date := ⟨2018, 1, 3⟩

/-- Art. 93(1): whether the transposed rules apply on a date. -/
def applies (d : Date) : Bool := decide (application ≤ d)

/-! ## Annex I -/

/-- Annex I, Section A: investment services and activities. -/
inductive InvestmentService where
  /-- Section A(1): reception and transmission of orders. -/
  | receptionTransmission
  /-- Section A(2): execution of orders on behalf of clients. -/
  | execution
  /-- Section A(3): dealing on own account. -/
  | dealingOwnAccount
  /-- Section A(4): portfolio management. -/
  | portfolioManagement
  /-- Section A(5): investment advice. -/
  | investmentAdvice
  /-- Section A(6): underwriting or placing on a firm commitment basis. -/
  | underwritingFirmCommitment
  /-- Section A(7): placing without a firm commitment basis. -/
  | placingWithoutFirmCommitment
  /-- Section A(8): operation of an MTF. -/
  | operationMTF
  /-- Section A(9): operation of an OTF. -/
  | operationOTF
  deriving DecidableEq, Repr

/-- Annex I, Section A: the nine services and activities, in order. -/
def allInvestmentServices : List InvestmentService :=
  [.receptionTransmission, .execution, .dealingOwnAccount, .portfolioManagement,
   .investmentAdvice, .underwritingFirmCommitment, .placingWithoutFirmCommitment, .operationMTF,
   .operationOTF]

/-- Annex I, Section A: the list is complete. -/
theorem allInvestmentServices_complete (s : InvestmentService) : s ∈ allInvestmentServices := by
  cases s <;> decide

/-- Annex I, Section B: ancillary services. -/
inductive AncillaryService where
  /-- Section B(1): safekeeping and administration, custodianship (not central maintenance). -/
  | safekeeping
  /-- Section B(2): credit to an investor for a transaction in which the firm is involved. -/
  | creditForTransactions
  /-- Section B(3): advice on capital structure, strategy, mergers and acquisitions. -/
  | corporateFinanceAdvice
  /-- Section B(4): foreign exchange connected to investment services. -/
  | foreignExchange
  /-- Section B(5): investment research and financial analysis. -/
  | research
  /-- Section B(6): services related to underwriting. -/
  | underwritingServices
  /-- Section B(7): services related to the underlying of derivatives under C(5), (6), (7), (10). -/
  | underlyingOfDerivatives
  deriving DecidableEq, Repr

/-- Annex I, Section B: the seven ancillary services. -/
def allAncillaryServices : List AncillaryService :=
  [.safekeeping, .creditForTransactions, .corporateFinanceAdvice, .foreignExchange, .research,
   .underwritingServices, .underlyingOfDerivatives]

/-- Annex I, Section B: the list is complete. -/
theorem allAncillaryServices_complete (s : AncillaryService) : s ∈ allAncillaryServices := by
  cases s <;> decide

/-- Annex I, Section C: financial instruments. -/
inductive FinancialInstrument where
  /-- Section C(1). -/
  | transferableSecurity
  /-- Section C(2). -/
  | moneyMarketInstrument
  /-- Section C(3). -/
  | ciuUnit
  /-- Section C(4): derivatives on securities, currencies, rates, emission allowances, indices. -/
  | financialDerivative
  /-- Section C(5): commodity derivatives settled or settleable in cash. -/
  | commodityDerivativeCash
  /-- Section C(6): physically settled commodity derivatives traded on an RM, MTF or OTF
      (except wholesale energy products on an OTF that must be physically settled). -/
  | commodityDerivativeVenue
  /-- Section C(7): other physically settled commodity derivatives not for commercial purposes. -/
  | commodityDerivativeOther
  /-- Section C(8): credit derivatives. -/
  | creditDerivative
  /-- Section C(9): financial contracts for differences. -/
  | cfd
  /-- Section C(10): derivatives on climatic variables, freight, inflation and other assets. -/
  | otherDerivative
  /-- Section C(11): emission allowances. -/
  | emissionAllowance
  deriving DecidableEq, Repr

/-- Annex I, Section C: the eleven classes of financial instruments. -/
def allInstruments : List FinancialInstrument :=
  [.transferableSecurity, .moneyMarketInstrument, .ciuUnit, .financialDerivative,
   .commodityDerivativeCash, .commodityDerivativeVenue, .commodityDerivativeOther,
   .creditDerivative, .cfd, .otherDerivative, .emissionAllowance]

/-- Annex I, Section C: the list is complete. -/
theorem allInstruments_complete (i : FinancialInstrument) : i ∈ allInstruments := by
  cases i <;> decide

/-- Annex I, Sections A and B: a service listed in the Annex. -/
inductive Annex1Service where
  /-- Section A. -/
  | a (s : InvestmentService)
  /-- Section B. -/
  | b (s : AncillaryService)
  deriving DecidableEq, Repr

/-- Annex I: the services behind each class of `MiCA.MiFIDService` (Art. 60(3) MiCA), which
    merges Sections A(6) and A(7) and Sections A(8) and A(9). -/
def ofMiCA : MiCA.MiFIDService → List Annex1Service
  | .a1ReceptionTransmission => [.a .receptionTransmission]
  | .a2Execution => [.a .execution]
  | .a3DealingOwnAccount => [.a .dealingOwnAccount]
  | .a4PortfolioManagement => [.a .portfolioManagement]
  | .a5InvestmentAdvice => [.a .investmentAdvice]
  | .a6a7UnderwritingPlacing => [.a .underwritingFirmCommitment, .a .placingWithoutFirmCommitment]
  | .a8a9MtfOtf => [.a .operationMTF, .a .operationOTF]
  | .b1Safekeeping => [.b .safekeeping]
  | .none => []

/-- Art. 4(1)(1): an investment firm is a legal person whose regular occupation or business is
    the provision of at least one investment service or activity on a professional basis. -/
def isInvestmentFirm (legalPerson regularProfessional : Bool) (services : List InvestmentService) :
    Bool :=
  legalPerson && regularProfessional && !services.isEmpty

/-! ## Art. 2: exemptions -/

/-- Art. 2(1)(d): a person dealing on own account in financial instruments other than commodity
    derivatives or emission allowances or derivatives thereof. -/
structure OwnAccountDealer where
  /-- Provides other investment services or activities in such instruments. -/
  otherServices : Bool
  /-- Art. 2(1)(d)(i): market maker. -/
  marketMaker : Bool
  /-- Art. 2(1)(d)(ii): member of or participant in a regulated market or an MTF. -/
  venueMember : Bool
  /-- Art. 2(1)(d)(ii): non-financial entity whose venue transactions are liquidity management
      or objectively measurable as reducing risks of its commercial or treasury activity. -/
  nonFinancialRiskReducing : Bool
  /-- Art. 2(1)(d)(iii): applies a high-frequency algorithmic trading technique. -/
  highFrequency : Bool
  /-- Art. 2(1)(d)(iv): deals on own account when executing client orders. -/
  executesClientOrders : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(d): the own-account dealing exemption. -/
def OwnAccountDealer.exempt (p : OwnAccountDealer) : Bool :=
  !p.otherServices && !p.marketMaker && !(p.venueMember && !p.nonFinancialRiskReducing) &&
    !p.highFrequency && !p.executesClientOrders

/-- Art. 2(1)(e): an operator with compliance obligations under Directive 2003/87/EC. -/
structure EtsOperator where
  /-- Executes client orders when dealing in emission allowances. -/
  executesClientOrders : Bool
  /-- Provides investment services or activities other than dealing on own account. -/
  otherServices : Bool
  /-- Applies a high-frequency algorithmic trading technique. -/
  highFrequency : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(e): the emission allowance operator exemption. -/
def EtsOperator.exempt (p : EtsOperator) : Bool :=
  !p.executesClientOrders && !p.otherServices && !p.highFrequency

/-- Art. 2(1)(j): a person active in commodity derivatives or emission allowances or derivatives
    thereof. -/
structure CommodityAncillary where
  /-- Point (i): deals on own account (including as market maker). -/
  dealsOwnAccount : Bool
  /-- Point (i): deals on own account when executing client orders (excluded). -/
  executesClientOrders : Bool
  /-- Point (ii): provides investment services other than dealing on own account. -/
  providesServices : Bool
  /-- Point (ii): those services are provided only to customers or suppliers of its main
      business. -/
  onlyMainBusinessCounterparties : Bool
  /-- First indent: ancillary to the main business, individually and in aggregate, on a group
      basis (Delegated Regulation (EU) 2021/1833, not modelled). -/
  ancillary : Bool
  /-- Second indent: part of a group whose main business is investment services, Annex I of
      Directive 2013/36/EU activities or market making in commodity derivatives. -/
  financialGroup : Bool
  /-- Third indent: applies a high-frequency algorithmic trading technique. -/
  highFrequency : Bool
  /-- Fourth indent: reports on request the basis of its ancillary assessment. -/
  reportsOnRequest : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(j): the ancillary activity exemption. -/
def CommodityAncillary.exempt (p : CommodityAncillary) : Bool :=
  (p.dealsOwnAccount || p.providesServices) &&
    (!p.dealsOwnAccount || !p.executesClientOrders) &&
    (!p.providesServices || p.onlyMainBusinessCounterparties) &&
    p.ancillary && !p.financialGroup && !p.highFrequency && p.reportsOnRequest

/-- Art. 2(4)(a): annual threshold of EUR 3 billion of net outstanding notional exposure, in
    cents. -/
def notionalThreshold : Nat := 300000000000

/-- Art. 2(4) second subparagraph: the elements the delegated act takes into account. -/
structure AncillaryElements where
  /-- Point (a): net outstanding notional exposure in cash-settled commodity derivatives or
      emission allowances traded in the Union outside trading venues (cents, yearly). -/
  netOutstandingNotional : Nat
  /-- Point (b): capital employed predominantly allocated to the main business. -/
  capitalPredominantlyMain : Bool
  /-- Point (c): the point (j) activities do not exceed the other trading activities. -/
  notExceedingOtherTrading : Bool
  deriving DecidableEq, Repr

/-- Art. 2(4): at least one element points to an ancillary activity (an indicator only; the
    operative test is in the delegated act). -/
def AncillaryElements.indicator (e : AncillaryElements) : Bool :=
  decide (e.netOutstandingNotional < notionalThreshold) || e.capitalPredominantlyMain ||
    e.notExceedingOtherTrading

/-- Art. 2(1)(a) to (p): the exemptions, each with the facts it depends on. -/
inductive Exemption where
  /-- Point (a): insurance or reinsurance undertaking, when carrying out Solvency II
      activities. -/
  | insurance (withinSolvencyIIActivities : Bool)
  /-- Point (b): services exclusively for parent undertakings, subsidiaries or sister
      subsidiaries. -/
  | intraGroup
  /-- Point (c): incidental service in a regulated profession that does not exclude it. -/
  | incidentalProfessional (regulatedProfessionAllowing : Bool)
  /-- Point (d): own-account dealing in non-commodity instruments. -/
  | ownAccount (p : OwnAccountDealer)
  /-- Point (e): emission allowance operators. -/
  | etsOperator (p : EtsOperator)
  /-- Point (f): administration of employee-participation schemes only. -/
  | employeeSchemes
  /-- Point (g): employee-participation schemes plus intra-group services only. -/
  | employeeSchemesIntraGroup
  /-- Point (h): ESCB members, public debt managers, international financial institutions. -/
  | publicBodies
  /-- Point (i): collective investment undertakings, pension funds, their depositaries and
      managers. -/
  | collectiveInvestment
  /-- Point (j): ancillary activity in commodity derivatives or emission allowances. -/
  | commodityAncillary (p : CommodityAncillary)
  /-- Point (k): advice in the course of another professional activity, if not specifically
      remunerated. -/
  | incidentalAdvice (specificallyRemunerated : Bool)
  /-- Point (l): associations of Danish and Finnish pension funds. -/
  | nordicPensionAssociations
  /-- Point (m): Italian "agenti di cambio". -/
  | agentiDiCambio
  /-- Point (n): transmission system operators and balancing operators carrying out their tasks;
      not for the operation of a secondary market in financial transmission rights. -/
  | tso (forTheirTasks secondaryMarket : Bool)
  /-- Point (o): CSDs, except as provided in Art. 73 of Regulation (EU) No 909/2014. -/
  | csd (art73Case : Bool)
  /-- Point (p): crowdfunding service providers under Regulation (EU) 2020/1503. -/
  | crowdfunding
  deriving DecidableEq, Repr

/-- Art. 2(1): whether the claimed exemption applies. -/
def Exemption.applies : Exemption → Bool
  | .insurance w => w
  | .intraGroup => true
  | .incidentalProfessional r => r
  | .ownAccount p => p.exempt
  | .etsOperator p => p.exempt
  | .employeeSchemes => true
  | .employeeSchemesIntraGroup => true
  | .publicBodies => true
  | .collectiveInvestment => true
  | .commodityAncillary p => p.exempt
  | .incidentalAdvice r => !r
  | .nordicPensionAssociations => true
  | .agentiDiCambio => true
  | .tso t s => t && !s
  | .csd c => !c
  | .crowdfunding => true

/-- Art. 2(1): the Directive does not apply if any claimed exemption applies (points (a), (i)
    and (j) need not meet the conditions of point (d), last subparagraph of point (d)). -/
def outOfScope (claims : List Exemption) : Bool := claims.any Exemption.applies

/-- Art. 2(1)(d)(iii): a high-frequency trader never benefits from point (d). -/
theorem hft_dealer_not_exempt (p : OwnAccountDealer) (h : p.highFrequency = true) :
    (Exemption.ownAccount p).applies = false := by
  simp [Exemption.applies, OwnAccountDealer.exempt, h]

/-- Art. 2(1)(j), second indent: a member of a financial group never benefits from point (j). -/
theorem financial_group_not_ancillary (p : CommodityAncillary) (h : p.financialGroup = true) :
    (Exemption.commodityAncillary p).applies = false := by
  simp [Exemption.applies, CommodityAncillary.exempt, h]

/-! ## Art. 3: optional exemptions -/

/-- Art. 3(1): facts for the optional exemption of the home Member State. -/
structure OptionalExemption where
  /-- Art. 3(1) and (4): the home Member State exercises the option. -/
  optionExercised : Bool
  /-- Art. 3(1): activities authorised and regulated at national level. -/
  nationallyRegulated : Bool
  /-- Point (a): allowed to hold client funds or securities. -/
  holdsClientAssets : Bool
  /-- Point (b): only reception and transmission of orders and advice in transferable securities
      and CIU units. -/
  onlyRtoOrAdvice : Bool
  /-- Point (c): transmits orders only to the recipients of points (i) to (v). -/
  transmitsOnlyToEligible : Bool
  /-- Point (d): hedging services in commodities for local electricity or gas undertakings that
      jointly own and control it. -/
  localEnergyHedging : Bool
  /-- Point (e): hedging services in emission allowances for ETS operators that jointly own and
      control it. -/
  etsHedging : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the optional exemption applies. -/
def OptionalExemption.applies (o : OptionalExemption) : Bool :=
  o.optionExercised && o.nationallyRegulated && !o.holdsClientAssets &&
    ((o.onlyRtoOrAdvice && o.transmitsOnlyToEligible) || o.localEnergyHedging || o.etsHedging)

/-! ## Authorisation: Arts. 5, 6, 7 and 15 -/

/-- Art. 5(1): prior authorisation is required for investment services or activities provided as
    a regular occupation or business on a professional basis, unless an exemption of Art. 2 or
    an optional exemption of Art. 3 applies. -/
def requiresAuthorisation (regularProfessional : Bool) (claims : List Exemption)
    (optional : OptionalExemption) : Bool :=
  regularProfessional && !outOfScope claims && !optional.applies

/-- Art. 6(1), Art. 7(1) and Art. 15: an application for authorisation. -/
structure Application where
  /-- Art. 6(1): investment services and activities applied for. -/
  services : List InvestmentService
  /-- Art. 6(1): ancillary services applied for. -/
  ancillary : List AncillaryService
  /-- Art. 15: initial capital held (cents). -/
  initialCapital : Nat
  /-- Art. 15: initial capital required by Art. 9 of Directive (EU) 2019/2034 for the services
      concerned (cents), a parameter here. -/
  requiredInitialCapital : Nat
  /-- Art. 7(1): the authority is fully satisfied that all other requirements are met. -/
  otherRequirementsMet : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1), Art. 7(1), Art. 15: the authorisation may be granted. -/
def Application.grantable (a : Application) : Bool :=
  !a.services.isEmpty && decide (a.requiredInitialCapital ≤ a.initialCapital) &&
    a.otherRequirementsMet

/-- Art. 6(1): authorisation is never granted for ancillary services alone. -/
theorem ancillary_only_never_granted (a : Application) (h : a.services = []) :
    a.grantable = false := by
  simp [Application.grantable, h]

/-- Art. 15: authorisation is never granted without the initial capital required by the IFD. -/
theorem undercapitalised_never_granted (a : Application)
    (h : a.initialCapital < a.requiredInitialCapital) : a.grantable = false := by
  have : ¬ (a.requiredInitialCapital ≤ a.initialCapital) := by omega
  simp [Application.grantable, this]

/-- Art. 7(3): last day to inform the applicant, six months after the submission of a complete
    application (day number, Reg 1182/71 Art. 3). -/
def decisionDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.months 6)

/-- Art. 7(3): the decision was notified in time. -/
def decisionTimely (hol : List Date) (complete notified : Date) : Bool :=
  decide (notified.toDays ≤ decisionDeadline hol complete)

/-- Art. 7(3): the authority always has at least six calendar months. -/
theorem decisionDeadline_ge (hol : List Date) (complete : Date) :
    (complete.addMonths 6).toDays ≤ decisionDeadline hol complete :=
  lastDay_le_periodEnd hol complete (.months 6)

/-! ## Annex II and Art. 30: client categories -/

/-- Annex II, Section I(1)(a) to (i): entities authorised or regulated to operate in the financial
    markets. -/
inductive RegulatedEntity where
  /-- Point (a). -/
  | creditInstitution
  /-- Point (b). -/
  | investmentFirm
  /-- Point (c). -/
  | otherFinancialInstitution
  /-- Point (d). -/
  | insuranceCompany
  /-- Point (e). -/
  | collectiveInvestmentScheme
  /-- Point (f). -/
  | pensionFund
  /-- Point (g). -/
  | commodityDealer
  /-- Point (h): "locals". -/
  | localsFirm
  /-- Point (i). -/
  | otherInstitutionalInvestor
  deriving DecidableEq, Repr

/-- Annex II, Section I(2): company-basis size figures of an undertaking (cents). -/
structure Undertaking where
  /-- Balance sheet total. -/
  balanceSheet : Nat
  /-- Net turnover. -/
  turnover : Nat
  /-- Own funds. -/
  ownFunds : Nat
  deriving DecidableEq, Repr

/-- Annex II, Section I(2): balance sheet total of EUR 20 000 000 (cents). -/
def balanceSheetThreshold : Nat := 2000000000
/-- Annex II, Section I(2): net turnover of EUR 40 000 000 (cents). -/
def turnoverThreshold : Nat := 4000000000
/-- Annex II, Section I(2): own funds of EUR 2 000 000 (cents). -/
def ownFundsThreshold : Nat := 200000000

/-- Annex II, Section I(2): number of size requirements met. -/
def Undertaking.sizeCriteria (u : Undertaking) : Nat :=
  (if balanceSheetThreshold ≤ u.balanceSheet then 1 else 0) +
  (if turnoverThreshold ≤ u.turnover then 1 else 0) +
  (if ownFundsThreshold ≤ u.ownFunds then 1 else 0)

/-- Annex II, Section I(2): a large undertaking meets two of the three size requirements. -/
def Undertaking.large (u : Undertaking) : Bool := decide (2 ≤ u.sizeCriteria)

/-- Annex II, Section I: the categories of professional clients per se. -/
inductive PerSe where
  /-- Point (1). -/
  | regulated (e : RegulatedEntity)
  /-- Point (2). -/
  | largeUndertaking (u : Undertaking)
  /-- Point (3): national and regional governments, public debt bodies, central banks,
      international and supranational institutions. -/
  | publicSector
  /-- Point (4): other institutional investors whose main activity is to invest in financial
      instruments. -/
  | institutionalInvestor
  deriving DecidableEq, Repr

/-- Annex II, Section I: the client falls within a per se category. -/
def PerSe.qualifies : PerSe → Bool
  | .largeUndertaking u => u.large
  | _ => true

/-- Annex II, Section II.1: the client's quantitative profile. -/
structure OptUpProfile where
  /-- Transactions of significant size on the relevant market in each of the previous four
      quarters. -/
  q1 : Nat
  /-- Second quarter. -/
  q2 : Nat
  /-- Third quarter. -/
  q3 : Nat
  /-- Fourth quarter. -/
  q4 : Nat
  /-- Financial instrument portfolio, including cash deposits (cents). -/
  portfolio : Nat
  /-- Months worked in the financial sector in a professional position requiring knowledge of
      the transactions or services envisaged. -/
  monthsInFinancialSector : Nat
  deriving DecidableEq, Repr

/-- Annex II, Section II.1: portfolio threshold of EUR 500 000 (cents). -/
def portfolioThreshold : Nat := 50000000

/-- Annex II, Section II.1, first criterion: average frequency of 10 per quarter over the
    previous four quarters. -/
def OptUpProfile.frequencyMet (p : OptUpProfile) : Bool := decide (40 ≤ p.q1 + p.q2 + p.q3 + p.q4)

/-- Annex II, Section II.1, second criterion: portfolio exceeding EUR 500 000. -/
def OptUpProfile.portfolioMet (p : OptUpProfile) : Bool := decide (portfolioThreshold < p.portfolio)

/-- Annex II, Section II.1, third criterion: at least one year in a relevant professional
    position. -/
def OptUpProfile.experienceMet (p : OptUpProfile) : Bool := decide (12 ≤ p.monthsInFinancialSector)

/-- Annex II, Section II.1: number of criteria satisfied. -/
def OptUpProfile.criteriaMet (p : OptUpProfile) : Nat :=
  (if p.frequencyMet then 1 else 0) + (if p.portfolioMet then 1 else 0) +
    (if p.experienceMet then 1 else 0)

/-- Annex II, Section II.1: as a minimum, two of the three criteria. -/
def OptUpProfile.quantitativeTest (p : OptUpProfile) : Bool := decide (2 ≤ p.criteriaMet)

/-- Annex II, Section II.1 and II.2: the qualitative assessment and the procedure. -/
structure OptUpProcedure where
  /-- Section II.1: adequate assessment of expertise, experience and knowledge gives reasonable
      assurance. -/
  adequateAssessment : Bool
  /-- Section II.2, first indent: written request to be treated as professional. -/
  writtenRequest : Bool
  /-- Section II.2, second indent: clear written warning of the protections lost. -/
  writtenWarning : Bool
  /-- Section II.2, third indent: written statement, separate from the contract, of awareness of
      the consequences. -/
  separateAcknowledgement : Bool
  /-- Section II.2: the firm took all reasonable steps to check the requirements. -/
  reasonableSteps : Bool
  deriving DecidableEq, Repr

/-- Annex II, Section II.1 and II.2: all steps are fulfilled. -/
def OptUpProcedure.complete (p : OptUpProcedure) : Bool :=
  p.adequateAssessment && p.writtenRequest && p.writtenWarning && p.separateAcknowledgement &&
    p.reasonableSteps

/-- Annex II, Section II.1, last paragraph: national criteria for municipalities and local public
    authorities. -/
inductive LocalCriteria where
  /-- No specific national criteria (or a client other than a municipality or local authority). -/
  | standard
  /-- Alternative national criteria, met or not. -/
  | alternative (met : Bool)
  /-- Additional national criteria, met or not. -/
  | additional (met : Bool)
  deriving DecidableEq, Repr

/-- Annex II, Section II: the firm may treat the client as professional on request. -/
def mayTreatAsProfessional (lc : LocalCriteria) (p : OptUpProfile) (proc : OptUpProcedure) :
    Bool :=
  (match lc with
   | .standard => p.quantitativeTest
   | .alternative m => m
   | .additional m => p.quantitativeTest && m) && proc.complete

/-- Annex II, Section II.1: opting up requires at least two of the three criteria. -/
theorem optUp_requires_two_of_three (p : OptUpProfile) (proc : OptUpProcedure)
    (h : mayTreatAsProfessional .standard p proc = true) : 2 ≤ p.criteriaMet := by
  simp only [mayTreatAsProfessional, OptUpProfile.quantitativeTest, Bool.and_eq_true,
    decide_eq_true_eq] at h
  exact h.1

/-- Annex II, Section II.1, last paragraph: additional national criteria keep the two of three
    requirement. -/
theorem optUp_additional_requires_two (p : OptUpProfile) (proc : OptUpProcedure) (m : Bool)
    (h : mayTreatAsProfessional (.additional m) p proc = true) : 2 ≤ p.criteriaMet := by
  simp only [mayTreatAsProfessional, OptUpProfile.quantitativeTest, Bool.and_eq_true,
    decide_eq_true_eq] at h
  exact h.1.1

/-- Annex II, Section II.2: without the full procedure there is no opting up. -/
theorem optUp_requires_procedure (lc : LocalCriteria) (p : OptUpProfile) (proc : OptUpProcedure)
    (h : proc.complete = false) : mayTreatAsProfessional lc p proc = false := by
  simp [mayTreatAsProfessional, h]

/-- Annex II, Section II.1 (counterexample): a portfolio of EUR 10 million alone does not make a
    client professional, even with the full procedure. -/
theorem wealth_alone_insufficient :
    mayTreatAsProfessional .standard ⟨0, 0, 0, 0, 1000000000, 0⟩ ⟨true, true, true, true, true⟩ =
      false := by decide

/-- Annex II, Section II.1 (non-vacuity): an active trader with a EUR 600 000 portfolio can be
    treated as professional. -/
theorem optUp_nonvacuous :
    ∃ p proc, mayTreatAsProfessional .standard p proc = true :=
  ⟨⟨10, 10, 10, 10, 60000000, 0⟩, ⟨true, true, true, true, true⟩, by decide⟩

/-- Art. 4(1)(10) and (11), Annex II: client categorisation facts. -/
structure ClientFacts where
  /-- Annex II, Section I: per se professional. -/
  perSe : Bool
  /-- Annex II, Section I: written agreement not to be treated as professional. -/
  optedDown : Bool
  /-- Annex II, Section II: treated as professional on request (see `mayTreatAsProfessional`). -/
  optedUp : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1)(10), Annex II: professional client. -/
def ClientFacts.professional (c : ClientFacts) : Bool :=
  if c.perSe then !c.optedDown else c.optedUp

/-- Art. 4(1)(11): a retail client is a client who is not a professional client. -/
def ClientFacts.retail (c : ClientFacts) : Bool := !c.professional

/-- Annex II, Section I: a per se professional that opts down is a retail client. -/
theorem optDown_retail (c : ClientFacts) (h1 : c.perSe = true) (h2 : c.optedDown = true) :
    c.retail = true := by
  simp [ClientFacts.retail, ClientFacts.professional, h1, h2]

/-- Art. 30(2) and (3): facts for eligible counterparty status. -/
structure EcpFacts where
  /-- Art. 30(2): investment firm, credit institution, insurer, UCITS or pension fund (or their
      management companies), other regulated financial institution, national government or
      public debt body, central bank, supranational organisation. -/
  perSe : Bool
  /-- Art. 30(3): other undertaking meeting the national proportionate requirements. -/
  nationalUndertaking : Bool
  /-- Art. 30(3) second subparagraph: express confirmation of the counterparty. -/
  expressConfirmation : Bool
  /-- Art. 30(2) second subparagraph: requested treatment as a client. -/
  requestedClientTreatment : Bool
  deriving DecidableEq, Repr

/-- Art. 30(2) and (3): eligible counterparty status. -/
def EcpFacts.eligible (e : EcpFacts) : Bool :=
  (e.perSe || (e.nationalUndertaking && e.expressConfirmation)) && !e.requestedClientTreatment

/-- Art. 30(1): the services for which the eligible counterparty regime is available. -/
def ecpService : InvestmentService → Bool
  | .execution | .dealingOwnAccount | .receptionTransmission => true
  | _ => false

/-! ## Art. 25: suitability, appropriateness and execution-only -/

/-- Art. 25(4)(a): the instrument of an execution-only transaction. "Admitted" means admitted to
    trading on a regulated market, an equivalent third-country market or an MTF. -/
inductive ExecInstrument where
  /-- Point (i): shares in companies; excluded: non-UCITS CIU shares and shares embedding a
      derivative. -/
  | share (admitted nonUcitsCiu embedsDerivative : Bool)
  /-- Point (ii): bonds and securitised debt; excluded: embedded derivative or complex
      structure. -/
  | bond (admitted embedsDerivative complexStructure : Bool)
  /-- Point (iii): money-market instruments. -/
  | moneyMarket (embedsDerivative complexStructure : Bool)
  /-- Point (iv): UCITS shares or units, excluding structured UCITS. -/
  | ucits (structured : Bool)
  /-- Point (v): structured deposits, excluding those with a structure hard to understand. -/
  | structuredDeposit (complexStructure : Bool)
  /-- Point (vi): other non-complex instruments (criteria of the delegated acts). -/
  | otherNonComplex
  /-- Any other instrument: derivatives, CFDs, non-UCITS funds and so on. -/
  | complex
  deriving DecidableEq, Repr

/-- Art. 25(4)(a): the instrument is eligible for execution-only. -/
def ExecInstrument.nonComplex : ExecInstrument → Bool
  | .share a n e => a && !n && !e
  | .bond a e c => a && !e && !c
  | .moneyMarket e c => !e && !c
  | .ucits s => !s
  | .structuredDeposit c => !c
  | .otherNonComplex => true
  | .complex => false

/-- Art. 25(4): facts of an execution-only request. -/
structure ExecutionOnly where
  /-- Point (a). -/
  instrument : ExecInstrument
  /-- Point (b): provided at the initiative of the client. -/
  clientInitiative : Bool
  /-- Point (c): the client was clearly warned that appropriateness is not assessed. -/
  clientWarned : Bool
  /-- Point (d): the firm complies with Art. 23 (conflicts of interest). -/
  conflictsComplied : Bool
  /-- Art. 25(4) first subparagraph: the service includes granting credit beyond existing limits
      (Annex I, Section B(2)). -/
  newCredit : Bool
  deriving DecidableEq, Repr

/-- Art. 25(4): all conditions of execution-only are met. -/
def ExecutionOnly.conditionsMet (e : ExecutionOnly) : Bool :=
  e.instrument.nonComplex && e.clientInitiative && e.clientWarned && e.conflictsComplied &&
    !e.newCredit

/-- Art. 25(2) to (4): the assessment owed. -/
inductive Assessment where
  /-- Art. 25(2): suitability. -/
  | suitability
  /-- Art. 25(3): appropriateness. -/
  | appropriateness
  /-- Art. 25(4) or Art. 30(1): none. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 25(2) to (4): the assessment owed for a service. -/
def requiredAssessment (s : InvestmentService) (e : ExecutionOnly) : Assessment :=
  match s with
  | .investmentAdvice | .portfolioManagement => .suitability
  | .execution | .receptionTransmission => if e.conditionsMet then .none else .appropriateness
  | _ => .appropriateness

/-- Art. 30(1): no Art. 25 assessment for execution, dealing on own account or reception and
    transmission of orders with an eligible counterparty. -/
def assessmentFor (ecp : EcpFacts) (s : InvestmentService) (e : ExecutionOnly) : Assessment :=
  if ecp.eligible && ecpService s then .none else requiredAssessment s e

/-- Art. 25(4)(a): execution-only is available only for non-complex instruments. -/
theorem execution_only_requires_noncomplex (s : InvestmentService) (e : ExecutionOnly)
    (h : requiredAssessment s e = .none) : e.instrument.nonComplex = true := by
  cases s <;> simp [requiredAssessment] at h <;>
    (cases hc : e.instrument.nonComplex <;> simp_all [ExecutionOnly.conditionsMet])

/-- Art. 25(4): execution-only is available only at the client's initiative. -/
theorem execution_only_requires_initiative (s : InvestmentService) (e : ExecutionOnly)
    (h : requiredAssessment s e = .none) : e.clientInitiative = true := by
  cases s <;> simp [requiredAssessment] at h <;>
    (cases hc : e.clientInitiative <;> simp_all [ExecutionOnly.conditionsMet])

/-- Art. 25(2): advice and portfolio management always require suitability. -/
theorem advice_requires_suitability (e : ExecutionOnly) :
    requiredAssessment .investmentAdvice e = .suitability ∧
      requiredAssessment .portfolioManagement e = .suitability := ⟨rfl, rfl⟩

/-- Art. 25(4)(a) (counterexample): a CFD bought at the client's initiative with a warning still
    requires an appropriateness assessment. -/
theorem cfd_needs_appropriateness :
    requiredAssessment .execution ⟨.complex, true, true, true, false⟩ = .appropriateness := rfl

/-! ## Art. 24(7) to (9): inducements -/

/-- Art. 24(7) to (9): the regime that applies to a service. -/
inductive InducementRegime where
  /-- Art. 24(7)(b): investment advice on an independent basis. -/
  | independentAdvice
  /-- Art. 24(8): portfolio management. -/
  | portfolioManagement
  /-- Art. 24(9): every other investment or ancillary service. -/
  | general
  deriving DecidableEq, Repr

/-- Art. 24(4)(a)(i), (7), (8): the regime for a service, given whether advice is announced as
    independent. -/
def regimeFor (s : InvestmentService) (independent : Bool) : InducementRegime :=
  match s with
  | .investmentAdvice => if independent then .independentAdvice else .general
  | .portfolioManagement => .portfolioManagement
  | _ => .general

/-- Art. 24(7) to (9): a fee, commission or monetary or non-monetary benefit. -/
structure Benefit where
  /-- Paid or provided by a party other than the client or a person on its behalf. -/
  thirdParty : Bool
  /-- Monetary benefit. -/
  monetary : Bool
  /-- Art. 24(7)(b), (8): minor, capable of enhancing quality and not capable of impairing the
      duty to act in the client's best interest. -/
  minor : Bool
  /-- Clearly disclosed to the client before the service. -/
  disclosed : Bool
  /-- Art. 24(9)(a): designed to enhance the quality of the service. -/
  enhancesQuality : Bool
  /-- Art. 24(9)(b): impairs the duty to act in the client's best interest. -/
  impairsBestInterest : Bool
  /-- Art. 24(9) third subparagraph: enables or is necessary for the service (custody costs,
      settlement and exchange fees, regulatory levies, legal fees). -/
  enablingPayment : Bool
  /-- The firm retains the benefit instead of passing it to the client in full. -/
  retained : Bool
  deriving DecidableEq, Repr

/-- Art. 24(7)(b), (8): the minor non-monetary benefit carve-out. -/
def Benefit.minorCarveOut (b : Benefit) : Bool := !b.monetary && b.minor && b.disclosed

/-- Art. 24(7) to (9): the firm complies as regards the benefit. -/
def compliant (r : InducementRegime) (b : Benefit) : Bool :=
  !b.thirdParty ||
    match r with
    | .independentAdvice | .portfolioManagement => !b.retained || b.minorCarveOut
    | .general => b.enablingPayment || (b.enhancesQuality && !b.impairsBestInterest && b.disclosed)

/-- Art. 24(7)(b): independent advice never retains a third-party benefit outside the minor
    non-monetary carve-out. -/
theorem independent_advice_never_retains (b : Benefit) (h3 : b.thirdParty = true)
    (hr : b.retained = true) (hc : b.minorCarveOut = false) :
    compliant .independentAdvice b = false := by
  simp [compliant, h3, hr, hc]

/-- Art. 24(7)(b): in particular, no monetary third-party benefit is ever retained under
    independent advice, however well disclosed. -/
theorem independent_advice_no_monetary (b : Benefit) (h3 : b.thirdParty = true)
    (hr : b.retained = true) (hm : b.monetary = true) :
    compliant .independentAdvice b = false :=
  independent_advice_never_retains b h3 hr (by simp [Benefit.minorCarveOut, hm])

/-- Art. 24(8): the same ban for portfolio management. -/
theorem portfolio_management_never_retains (b : Benefit) (h3 : b.thirdParty = true)
    (hr : b.retained = true) (hc : b.minorCarveOut = false) :
    compliant .portfolioManagement b = false := by
  simp [compliant, h3, hr, hc]

/-- Art. 24(7)(b) and (9) (counterexample): a disclosed, quality-enhancing trail commission is
    compliant for non-independent advice but not for independent advice. -/
theorem trail_commission_contrast :
    compliant .general ⟨true, true, false, true, true, false, false, true⟩ = true ∧
      compliant .independentAdvice ⟨true, true, false, true, true, false, false, true⟩ = false :=
  ⟨rfl, rfl⟩

/-! ## Art. 57: position limits in commodity derivatives -/

/-- Art. 57(1): threshold of 300 000 lots on average over a one-year period. -/
def criticalThresholdLots : Nat := 300000

/-- Art. 57(1): a commodity derivative is critical or significant. -/
def criticalOrSignificant (avgOpenInterestLots : Nat) : Bool :=
  decide (criticalThresholdLots ≤ avgOpenInterestLots)

/-- Art. 57(1): a commodity derivative contract. -/
structure CommodityContract where
  /-- Agricultural commodity derivative. -/
  agricultural : Bool
  /-- Traded on a trading venue. -/
  tradedOnVenue : Bool
  /-- Sum of net positions of end position holders, average over one year (lots). -/
  avgOpenInterestLots : Nat
  deriving DecidableEq, Repr

/-- Art. 57(1) and (4): position limits apply to the contract (and to economically equivalent
    OTC contracts). -/
def limitsApply (c : CommodityContract) : Bool :=
  c.tradedOnVenue && (c.agricultural || criticalOrSignificant c.avgOpenInterestLots)

/-- Art. 57(1) second subparagraph: the four exemptions. -/
inductive PositionExemption where
  /-- Point (a): risk-reducing positions of a non-financial entity. -/
  | nonFinancialHedge
  /-- Point (b): positions of a financial entity in a predominantly commercial group, for a
      non-financial entity of the group, that are risk-reducing. -/
  | commercialGroupHedge
  /-- Point (c): positions resulting from mandatory liquidity provision on a trading venue. -/
  | liquidityProvision
  /-- Point (d): securities under Art. 4(1)(44)(c) relating to a commodity or a C(10)
      underlying. -/
  | securitisedDerivative
  deriving DecidableEq, Repr

/-- Art. 57(1): one net position held by the person or on its behalf (aggregated at group
    level, including economically equivalent OTC contracts), with the exemption it falls under. -/
structure Holding where
  /-- Size of the net position (lots). -/
  lots : Nat
  /-- Exemption of the second subparagraph of Art. 57(1), if any. -/
  exemption : Option PositionExemption
  deriving DecidableEq, Repr

/-- Art. 57(1): the lots that count towards the limit (holdings without exemption). -/
def countedLots : List Holding → Nat
  | [] => 0
  | h :: hs => (if h.exemption.isSome then 0 else h.lots) + countedLots hs

/-- Art. 57(1), (2): the positions exceed the limit set by the competent authority. -/
def breach (c : CommodityContract) (limit : Nat) (hs : List Holding) : Bool :=
  limitsApply c && decide (limit < countedLots hs)

/-- Art. 57(1) second subparagraph: an exempt holding never contributes to a breach. -/
theorem exempt_holding_irrelevant (c : CommodityContract) (limit : Nat) (h : Holding)
    (hs : List Holding) (he : h.exemption.isSome = true) :
    breach c limit (h :: hs) = breach c limit hs := by
  simp [breach, countedLots, he]

/-- Art. 57(1) (counterexample to "all commodity derivatives are limited"): a non-agricultural
    contract below 300 000 lots is not subject to position limits. -/
theorem small_nonagricultural_unlimited (c : CommodityContract) (ha : c.agricultural = false)
    (hs : c.avgOpenInterestLots < criticalThresholdLots) : limitsApply c = false := by
  have : ¬ (criticalThresholdLots ≤ c.avgOpenInterestLots) := by omega
  simp [limitsApply, criticalOrSignificant, ha, this]

/-- Art. 57(1): agricultural contracts traded on a venue are limited whatever their size. -/
theorem agricultural_always_limited (c : CommodityContract) (ha : c.agricultural = true)
    (hv : c.tradedOnVenue = true) : limitsApply c = true := by
  simp [limitsApply, ha, hv]

/-- Art. 57(2): a lower limit is breached whenever a higher one is. -/
theorem breach_antitone (c : CommodityContract) (p : List Holding) {l l' : Nat} (hl : l ≤ l')
    (h : breach c l' p = true) : breach c l p = true := by
  simp only [breach, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, by omega⟩

/-- Art. 57(5): ESMA issues its opinion within two months of receiving the notification. -/
def esmaOpinionDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.months 2)

/-! ## Arts. 34 and 35: passporting -/

/-- Arts. 34(1), 35(1): a request to provide services in another Member State. -/
structure PassportRequest where
  /-- Investment services and activities. -/
  services : List InvestmentService
  /-- Ancillary services. -/
  ancillary : List AncillaryService
  deriving DecidableEq, Repr

/-- Arts. 34(1), 35(1), Art. 3(3): the services are covered by the authorisation, ancillary
    services only come with an investment service, and the firm is not exempt under Art. 3. -/
def passportable (authorised : Application) (art3Exempt : Bool) (r : PassportRequest) : Bool :=
  !art3Exempt && r.services.all (authorised.services.contains ·) &&
    r.ancillary.all (authorised.ancillary.contains ·) && (r.ancillary.isEmpty || !r.services.isEmpty)

/-- Art. 3(3): persons exempt under Art. 3(1) have no passport. -/
theorem art3_no_passport (a : Application) (r : PassportRequest) :
    passportable a true r = false := by
  simp [passportable]

/-- Art. 34(1): ancillary services alone cannot be passported. -/
theorem ancillary_alone_not_passportable (a : Application) (b : Bool) (s : AncillaryService)
    (rest : List AncillaryService) : passportable a b ⟨[], s :: rest⟩ = false := by
  simp [passportable]

/-- Art. 34(3): last day for the home authority to forward the information (day number). -/
def art34ForwardDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 1)

/-- Art. 34(4) and 35(10): written notice of a change at least one month before it. -/
def changeNoticeTimely (notice change : Date) : Bool :=
  decide ((notice.addMonths 1).toDays ≤ change.toDays)

/-- Art. 35(3) and (5): last day for the home authority to communicate the branch information to
    the host authority or to give reasons for refusing (day number). -/
def art35CommunicationDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 3)

/-- Art. 35(6): the branch may commence business on receipt of the host authority's
    communication or, failing that, once two months from the transmission have expired. -/
def branchMayCommence (hol : List Date) (transmitted : Date) (hostReply : Option Date)
    (day : Date) : Bool :=
  (match hostReply with
   | some r => decide (r.toDays ≤ day.toDays)
   | none => false) || decide (periodEnd hol transmitted (.months 2) < day.toDays)

/-- Arts. 34(3) and 35(3): the services deadline never ends after the branch deadline. -/
theorem art34_le_art35 (hol : List Date) {d : Date} (hd : d.Valid) :
    art34ForwardDeadline hol d ≤ art35CommunicationDeadline hol d :=
  EuLaw.Banking.EBA.periodEnd_months_mono hol hd (by omega) (by omega)

/-- Art. 35(6): silence of the host authority does not block the branch after two months. -/
theorem branch_commences_after_two_months (hol : List Date) (transmitted day : Date)
    (reply : Option Date) (h : periodEnd hol transmitted (.months 2) < day.toDays) :
    branchMayCommence hol transmitted reply day = true := by
  simp [branchMayCommence, h]

/-- Art. 35(6): without a host communication the branch cannot start within two calendar months
    of the transmission. -/
theorem branch_not_before_two_months (hol : List Date) (transmitted day : Date)
    (h : day.toDays ≤ (transmitted.addMonths 2).toDays) :
    branchMayCommence hol transmitted none day = false := by
  have := lastDay_le_periodEnd hol transmitted (.months 2)
  simp only [Period.lastDay] at this
  simp only [branchMayCommence, Bool.false_or, decide_eq_false_iff_not]
  omega

/-- Art. 97 of 32014L0065: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art97Addressees : List String := ["Member States"]

/-! ### Art. 89a of 32014L0065: committee procedure -/

/-- Art. 89a(1) of 32014L0065: the Commission is assisted by the European Securities Committee established by Commission Decision 2001/528/EC ( 18 ), a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art89aCommittee : String := "the European Securities Committee established by Commission Decision 2001/528/EC ( 18 )"

/-- Art. 89a(2) of 32014L0065: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art89aExaminationProcedure : Bool := true

/-- Art. 89a(2) of 32014L0065: no provision that a missing opinion bars adoption. -/
def art89aNoOpinionBars : Bool := false

end EuLaw.Finance.MiFID

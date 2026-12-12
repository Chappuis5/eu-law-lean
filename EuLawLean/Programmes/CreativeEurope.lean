import EuLawLean.Time.Calendar

/-!
# Regulation (EU) 2021/818: the Creative Europe Programme (2021 to 2027)

Source: Regulation (EU) 2021/818 of the European Parliament and of the Council of 20 May 2021
establishing the Creative Europe Programme (2021 to 2027) and repealing Regulation (EU)
No 1295/2013, OJ L 189, 28.5.2021, p. 34,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32021R0818>, text retrieved from
CELLAR on 10 December 2026.

## Legal status on 10 December 2026

In force (CELLAR: `resource_legal_in-force` true, end of validity 9999-12-31). The only
consolidated version in CELLAR is 02021R0818-20210528, i.e. the original text: the Regulation
has not been amended. It entered into force on the day of its publication, 28 May 2021, and
applies retroactively from 1 January 2021 (Art. 27). The programme period ends on
31 December 2027, but the Regulation keeps governing actions until their closure and the final
evaluation (Art. 21(3), by 31 December 2029).

Successor (pending, not modelled): the Commission proposal of 16 July 2025 for an "AgoraEU"
programme 2028-2034 (procedure 2025/0550(COD)), merging Creative Europe with the Citizens,
Equality, Rights and Values programme, with an envelope of EUR 8 582 000 000; not adopted on
10 December 2026.

## Provisions modelled

* Art. 1 and Art. 27: programme period 1 January 2021 to 31 December 2027, retroactive
  application.
* Art. 3(3): three strands, Culture, Media, Cross-sectoral.
* Art. 8(1): envelope EUR 1 842 000 000 in current prices; Art. 8(2): additional allocation of
  EUR 600 000 000 in 2018 prices (programme-specific adjustment, Art. 5 of the MFF Regulation
  2020/2093, Annex II). The two amounts are in different price bases and are kept separate (the
  Commission speaks of about EUR 2.44 billion in current prices; the conversion with the 2 %
  deflator year by year is not modelled).
* Art. 8(3) and 8(4): indicative distribution of each amount: at least 33 % Culture, at least
  58 % Media, up to 9 % Cross-sectoral. Correction to the brief: the split is not "33/58/9" as
  fixed shares but two floors and a ceiling, and it is indicative only.
* Art. 8(8): commitments in annual instalments do not exceed 40 % of the Art. 8(1) amount.
* Art. 9: association of third countries, categories (a) to (d), the AVMSD condition for the
  Media and Cross-sectoral strands (Art. 9(2)), the ENP derogation (Art. 9(3)), provisional full
  participation (Art. 9(4)), the 31 December 2022 cut-off for candidate countries (Art. 9(5)),
  access to the Programme desks for culture-only countries (Art. 9(6)).
* Participation table of the 14 non-EU countries (41 participating countries with the 27 Member
  States), from the Commission list "EU Grants: List of participating countries (CREA)",
  version 9.0 of 15 October 2025, and the 2026 work programme (C(2025) 6405 of
  24 September 2025): see `access`.
* Art. 13(5): entities with over 50 % public revenue in the last two years are presumed to have
  the financial, professional and administrative capacity.
* Art. 16(3): 2021 retroactive eligibility, six months for 2021 operating grant agreements.
* Art. 17: eligible entities, non-associated third countries.
* Art. 19: cumulative funding cap, Seal of Excellence conditions.
* Art. 21 and Art. 22: evaluation dates, report deadlines, delegation period, objection period.
* Art. 26: transitional rule for actions under Regulation 1295/2013.
* Co-financing: the Regulation sets no rate; Annex I, Section 1 leaves the rates, including
  "possible higher co-financing rates for small-scale projects", to the work programmes. The
  2026 call for European Cooperation Projects (CREA-CULT-2026-COOP, deadline 5 May 2026):
  small scale at least 3 entities from 3 eligible countries, up to EUR 200 000 and 80 % of
  eligible costs; medium scale at least 5 entities from 5 countries, up to EUR 1 000 000 and
  70 %; the coordinator must have existed legally for at least two years at the deadline; an
  organisation may be in at most 3 applications and coordinate at most one. Indicative budget
  EUR 60 273 174 (EUR 24 109 270 small, EUR 36 163 904 medium). The 2026 work programme admits
  small and medium scale only.
* European Capitals of Culture: Annex I, Section 1, special action (a) finances the Melina
  Mercouri Prize of Decision No 445/2014/EU (Art. 14), EUR 1.5 million per designated city,
  paid at the latest by the end of March of the title year (2026 work programme, section 3.1).

## The 2026 work programme figures

Art. 2 of the financing decision as amended by C(2025) 6405 sets the maximum Union contribution
for 2021-2027 at EUR 2 476 790 066: budget line 07 05 01 (Culture) EUR 821 630 453, 07 05 02
(Media) EUR 1 428 106 307, 07 05 03 (Cross-sectoral) EUR 227 053 306. Measured against that
total, Media gets about 57.7 % and Cross-sectoral about 9.2 %, so the operational lines do not
match the Art. 8(3) indicative split taken literally (`wp2026_lines_not_indicative`). This is
not an illegality: the distribution is "indicative", applies to the Art. 8(1) and 8(2) amounts
rather than to the budget lines (which also carry other assigned revenue and technical
assistance), and the Regulation sets no consequence.

## Arithmetic

Amounts are natural numbers of euros. A percentage condition "at least p % of t" is
`p * t ≤ 100 * x`, exact, with no rounding. A grant at rate `r` % of eligible costs `c` is
`c * r / 100`, rounded down.

## Assumptions

* Art. 13(5) "over 50 % of their annual revenue from public sources over the last two years" is
  read as: in each of the two last years, public revenue strictly above half of that year's
  revenue.
* The participation table is a snapshot of the Commission's practice; dates of change are those
  of the Commission list. Montenegro's partial suspension is taken to run from 31 January 2024
  up to and excluding 22 July 2024. Before 1 August 2024 (list version 8.0) the table is not
  modelled and `access` returns `none` for earlier dates except where a country's start date is
  later anyway. Tunisia's entities are culture-and-desks only since 31 January 2024.
* Moldova is listed by the Commission under European Neighbourhood Policy countries, although it
  is also a candidate country; the category follows the Commission list.
* Entities subject to EU restrictive measures are excluded (work programme), as an input flag.

Not modelled: the objectives and priorities (Arts. 3 to 7, Annex I) beyond strand membership,
the indicators (Annex II), the logo (Annex III), the Financial Regulation rules applied by
reference (Titles VIII and X), blending operations and InvestEU, award criteria.
-/

namespace EuLaw.Programmes.CreativeEurope

open EuLaw.Time

/-! ## Programme period (Arts. 1 and 27) -/

/-- Art. 27: the Regulation applies from 1 January 2021. -/
def programmeStart : Date := ⟨2021, 1, 1⟩

/-- Art. 8(1): the period of the financial envelope ends on 31 December 2027. -/
def programmeEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 27: entry into force on the day of publication, OJ L 189 of 28 May 2021. -/
def entryIntoForce : Date := ⟨2021, 5, 28⟩

/-- Whether a date falls in the 2021-2027 programme period. -/
def inProgrammePeriod (d : Date) : Bool := decide (programmeStart ≤ d) && decide (d ≤ programmeEnd)

/-! ## Budget (Art. 8) -/

/-- Art. 3(3): the three strands. -/
inductive Strand where
  | culture
  | media
  | crossSectoral
  deriving DecidableEq, Repr

/-- Art. 8(1): EUR 1 842 000 000 in current prices for 2021-2027. -/
def envelope : Nat := 1842000000

/-- Art. 8(2): additional allocation of EUR 600 000 000 in 2018 prices (not comparable with
    `envelope` without the MFF deflator). -/
def additionalAllocation2018Prices : Nat := 600000000

/-- An allocation of an amount to the three strands. -/
structure Split where
  culture : Nat
  media : Nat
  crossSectoral : Nat
  deriving DecidableEq, Repr

/-- Sum of a split. -/
def Split.total (s : Split) : Nat := s.culture + s.media + s.crossSectoral

/-- The amount for a strand. -/
def Split.get (s : Split) : Strand → Nat
  | .culture => s.culture
  | .media => s.media
  | .crossSectoral => s.crossSectoral

/-- Art. 8(3) and 8(4): a split of `t` follows the indicative distribution: it distributes
    exactly `t`, at least 33 % goes to Culture, at least 58 % to Media, up to 9 % to
    Cross-sectoral. -/
def Split.Indicative (t : Nat) (s : Split) : Prop :=
  s.total = t ∧ 33 * t ≤ 100 * s.culture ∧ 58 * t ≤ 100 * s.media ∧ 100 * s.crossSectoral ≤ 9 * t

instance (t : Nat) (s : Split) : Decidable (s.Indicative t) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- The minimum split: Culture and Media get their floors (rounded up), Cross-sectoral the
    rest. -/
def floorSplit (t : Nat) : Split :=
  let c := (33 * t + 99) / 100
  let m := (58 * t + 99) / 100
  ⟨c, m, t - c - m⟩

/-- Art. 8(8): commitments in annual instalments do not exceed 40 % of the Art. 8(1) amount. -/
def instalmentCap : Nat := envelope * 40 / 100

/-- Art. 8(8): whether total commitments broken down into annual instalments are allowed. -/
def instalmentsAllowed (commitments : Nat) : Bool := commitments ≤ instalmentCap

/-- 2026 work programme (C(2025) 6405), Art. 2: the multiannual budget lines for 2021-2027. -/
def wp2026Lines : Split := ⟨821630453, 1428106307, 227053306⟩

/-- 2026 work programme: maximum Union contribution for 2021-2027. -/
def wp2026Total : Nat := 2476790066

/-! ## Third countries (Arts. 9 and 10) -/

/-- Art. 9(1): the four routes of association. -/
inductive Category where
  /-- (a) EFTA States members of the EEA. -/
  | eeaEfta
  /-- (b) acceding countries, candidate countries and potential candidates. -/
  | candidate
  /-- (c) European Neighbourhood Policy countries. -/
  | neighbourhood
  /-- (d) other third countries under a specific agreement. -/
  | other
  deriving DecidableEq, Repr

/-- The 14 non-EU countries participating on 10 December 2026 (Commission list v9.0). -/
inductive Country where
  | iceland | liechtenstein | norway
  | albania | bosniaHerzegovina | georgia | kosovo | montenegro | northMacedonia | serbia | ukraine
  | armenia | moldova | tunisia
  deriving DecidableEq, Repr

/-- All the participating non-EU countries. -/
def allCountries : List Country :=
  [.iceland, .liechtenstein, .norway, .albania, .bosniaHerzegovina, .georgia, .kosovo,
   .montenegro, .northMacedonia, .serbia, .ukraine, .armenia, .moldova, .tunisia]

/-- The list of participating non-EU countries is complete. -/
theorem mem_allCountries (c : Country) : c ∈ allCountries := by
  cases c <;> decide

/-- The category under which each country is listed by the Commission. -/
def Country.category : Country → Category
  | .iceland | .liechtenstein | .norway => .eeaEfta
  | .albania | .bosniaHerzegovina | .georgia | .kosovo | .montenegro | .northMacedonia
  | .serbia | .ukraine => .candidate
  | .armenia | .moldova | .tunisia => .neighbourhood

/-- Actions, at the level of detail used by the participation agreements. -/
inductive Action where
  | culture
  | mediaTalentSkills
  | mediaFestivals
  | mediaAudienceFilmEducation
  | mediaOther
  /-- Cross-sectoral strand, Programme desks (Art. 7(1)(d)). -/
  | desks
  | crossSectoralOther
  deriving DecidableEq, Repr

/-- The strand of an action. -/
def Action.strand : Action → Strand
  | .culture => .culture
  | .mediaTalentSkills | .mediaFestivals | .mediaAudienceFilmEducation | .mediaOther => .media
  | .desks | .crossSectoralOther => .crossSectoral

/-- Levels of participation found in the agreements. -/
inductive Access where
  /-- All strands. -/
  | full
  /-- Culture and Cross-sectoral in full, Media only for talent and skills, festivals, and
      audience development and film education (Georgia; Ukraine before 22 September 2025). -/
  | partialMedia
  /-- Culture strand and the Programme desks action only. -/
  | cultureAndDesks
  deriving DecidableEq, Repr

/-- Whether a level of participation covers an action. -/
def Access.allows : Access → Action → Bool
  | .full, _ => true
  | .partialMedia, a => a != .mediaOther
  | .cultureAndDesks, a => a == .culture || a == .desks

/-- Start of the modelled window of the participation table (Commission list v8.0). -/
def tableFrom : Date := ⟨2024, 8, 1⟩

/-- Participation of a country's entities on a date, from the Commission list v9.0 and the
    2026 work programme; `none` if the country does not participate or the date is before the
    modelled window. -/
def access (c : Country) (d : Date) : Option Access :=
  if d < tableFrom then none else
  match c with
  | .iceland | .liechtenstein | .norway | .albania | .bosniaHerzegovina | .montenegro
  | .northMacedonia | .serbia => some .full
  | .georgia => some .partialMedia
  | .ukraine => if d < (⟨2025, 9, 22⟩ : Date) then some .partialMedia else some .full
  | .kosovo | .armenia | .tunisia => some .cultureAndDesks
  | .moldova => if d < (⟨2026, 1, 1⟩ : Date) then none else some .cultureAndDesks

/-- Montenegro between 31 January and 21 July 2024 (partial suspension): culture and desks.
    This is before `tableFrom` and given separately. -/
def montenegroSuspended (d : Date) : Bool :=
  decide ((⟨2024, 1, 31⟩ : Date) ≤ d) && decide (d < (⟨2024, 7, 22⟩ : Date))

/-- Facts about a third country relevant to Art. 9. -/
structure CountryFacts where
  category : Category
  /-- Art. 9(1): contributes financially to the Programme. -/
  contributes : Bool
  /-- Art. 9(1)(d): the four conditions of the specific agreement (fair balance, conditions
      of participation, no decision-making power, protection of financial interests). -/
  otherAgreementOk : Bool
  /-- Art. 9(2): fulfils the conditions of Directive 2010/13/EU (AVMSD). -/
  avmsd : Bool
  /-- Art. 9(3): the ENP agreement derogates from Art. 9(2). -/
  enpDerogation : Bool
  /-- Art. 9(4): fully participated in the 2014-2020 Programme. -/
  fullIn2014_2020 : Bool
  /-- Art. 9(4): tangible steps to align with the AVMSD as amended by 2018/1808. -/
  tangibleSteps : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1): the country may be associated (financial contribution; for (d), the four
    agreement conditions). -/
def associable (f : CountryFacts) : Bool :=
  f.contributes && (f.category != .other || f.otherAgreementOk)

/-- Art. 9(5): end of the provisional period for candidate countries. -/
def candidateCutoff : Date := ⟨2022, 12, 31⟩

/-- Art. 9(2) to 9(5): participation in the Media and Cross-sectoral strands on date `d`. -/
def mediaAndCrossAllowed (f : CountryFacts) (d : Date) : Bool :=
  associable f &&
  (f.avmsd ||
   match f.category with
   | .eeaEfta => f.fullIn2014_2020 && f.tangibleSteps
   | .candidate => f.fullIn2014_2020 && f.tangibleSteps && decide (d ≤ candidateCutoff)
   | .neighbourhood => f.enpDerogation
   | .other => false)

/-- Art. 9(1) and 9(6): participation in the Culture strand needs association only; a country
    in the Culture strand has access to the Programme desks action. -/
def cultureAllowed (f : CountryFacts) : Bool := associable f

/-- Art. 9(6): the desks action is open to every associated country. -/
def desksAllowed (f : CountryFacts) : Bool := associable f

/-! ## Eligible entities (Art. 17) and capacity (Art. 13(5)) -/

/-- Where an entity is established or what it is (Art. 17(2)). -/
inductive Seat where
  | memberState
  /-- Overseas country or territory linked to a Member State. -/
  | oct
  | associated (c : Country)
  /-- Any other third country. -/
  | thirdCountry
  /-- Legal entity created under Union law. -/
  | unionLaw
  | internationalOrganisation
  deriving DecidableEq, Repr

/-- An applicant for a given action. -/
structure Applicant where
  seat : Seat
  /-- Art. 17(2): active in the cultural and creative sectors. -/
  activeInCCS : Bool
  /-- Art. 17(2)(a)(iii): its third country is listed in the work programme. -/
  listedInWorkProgramme : Bool
  /-- Art. 17(3): participation necessary for the objectives of the action. -/
  necessary : Bool
  /-- Subject to EU restrictive measures (excluded by the work programmes). -/
  sanctioned : Bool
  deriving DecidableEq, Repr

/-- Art. 17(2)(a)(iii), 17(3): rule for entities from non-associated third countries. -/
def thirdCountryRule (a : Applicant) : Bool := a.listedInWorkProgramme && a.necessary

/-- Whether the entity's country is associated for the action on that date. -/
def associatedFor (a : Applicant) (d : Date) (act : Action) : Bool :=
  match a.seat with
  | .associated c => match access c d with
    | some acc => acc.allows act
    | none => false
  | _ => false

/-- Art. 17: eligibility of an applicant for an action on a date (in addition to Art. 197 FR).
    An entity of an associated country not covered for the action is treated as a third-country
    entity. -/
def eligible (a : Applicant) (d : Date) (act : Action) : Bool :=
  a.activeInCCS && !a.sanctioned &&
  match a.seat with
  | .memberState | .oct | .unionLaw | .internationalOrganisation => true
  | .associated _ => associatedFor a d act || thirdCountryRule a
  | .thirdCountry => thirdCountryRule a

/-- Art. 17(4): an eligible third-country entity in principle bears its own costs (unless
    external instruments under Art. 8(6) cover them). -/
def bearsOwnCosts (a : Applicant) (d : Date) (act : Action) : Bool :=
  match a.seat with
  | .associated _ => !associatedFor a d act
  | .thirdCountry => true
  | _ => false

/-- One year's revenue of an entity. -/
structure RevenueYear where
  publicSources : Nat
  total : Nat
  deriving DecidableEq, Repr

/-- Art. 13(5): over 50 % of annual revenue from public sources in each of the last two years
    gives a presumption of financial, professional and administrative capacity. -/
def capacityPresumed (lastYear yearBefore : RevenueYear) : Bool :=
  2 * lastYear.publicSources > lastYear.total && 2 * yearBefore.publicSources > yearBefore.total

/-! ## Grants: Art. 16(3), Art. 19 -/

/-- Art. 16(3): 2021 grant agreements for operating grants may be signed within six months of
    the start of the beneficiary's financial year. -/
def operatingGrant2021SignBy (financialYearStart : Date) : Date := financialYearStart.addMonths 6

/-- Art. 16(3): costs incurred in 2021 may be eligible from 1 January 2021, before the
    application, in duly justified cases specified in the financing decision. -/
def earlyCostEligible (costDate application : Date) (justified : Bool) : Bool :=
  decide (programmeStart ≤ costDate) &&
  (decide (application ≤ costDate) || (justified && costDate.year == 2021))

/-- Art. 19(1): Union contributions to the same action, from this and other programmes, do not
    exceed the total eligible costs. -/
def cumulativeOk (contributions : List Nat) (eligibleCosts : Nat) : Bool :=
  contributions.foldr (· + ·) 0 ≤ eligibleCosts

/-- Art. 19(2): the three cumulative conditions of the Seal of Excellence. -/
structure SealFacts where
  assessedInCall : Bool
  meetsMinimumQuality : Bool
  unfundedForBudget : Bool
  deriving DecidableEq, Repr

/-- Art. 19(2): a project may be awarded a Seal of Excellence. -/
def sealOfExcellence (s : SealFacts) : Bool :=
  s.assessedInCall && s.meetsMinimumQuality && s.unfundedForBudget

/-! ## European Cooperation Projects, 2026 call (work programme, Annex I Section 1) -/

/-- Scales admitted in the 2026 call. -/
inductive Scale where
  | small
  | medium
  deriving DecidableEq, Repr

/-- Minimum number of entities, and of different eligible countries. -/
def Scale.minPartners : Scale → Nat
  | .small => 3
  | .medium => 5

/-- Maximum EU grant in euros. -/
def Scale.maxGrant : Scale → Nat
  | .small => 200000
  | .medium => 1000000

/-- Maximum co-financing rate in percent of eligible costs. -/
def Scale.rate : Scale → Nat
  | .small => 80
  | .medium => 70

/-- Deadline of the 2026 call. -/
def coop2026Deadline : Date := ⟨2026, 5, 5⟩

/-- A proposal under the 2026 cooperation call. -/
structure CoopProposal where
  scale : Scale
  entities : Nat
  countries : Nat
  /-- Date of the coordinator's legal creation. -/
  coordinatorCreated : Date
  eligibleCosts : Nat
  deriving DecidableEq, Repr

/-- Formal requirements: partners, countries, two years of legal existence of the coordinator
    at the deadline. -/
def CoopProposal.admissible (p : CoopProposal) : Bool :=
  p.entities ≥ p.scale.minPartners && p.countries ≥ p.scale.minPartners &&
  p.countries ≤ p.entities && decide (p.coordinatorCreated.addMonths 24 ≤ coop2026Deadline)

/-- The maximum grant: the rate applied to eligible costs (rounded down), capped. -/
def CoopProposal.grant (p : CoopProposal) : Nat :=
  min p.scale.maxGrant (p.eligibleCosts * p.scale.rate / 100)

/-- Application limits: at most one application as coordinator and at most three in total. -/
def applicationLimitsOk (asCoordinator asPartner : Nat) : Bool :=
  asCoordinator ≤ 1 && asCoordinator + asPartner ≤ 3

/-- 2026 call: indicative budget, small and medium. -/
def coop2026Budget : Nat := 60273174
/-- Small-scale share of the 2026 call budget. -/
def coop2026Small : Nat := 24109270
/-- Medium-scale share of the 2026 call budget. -/
def coop2026Medium : Nat := 36163904

/-! ## European Capitals of Culture (Annex I, special action (a); Decision 445/2014/EU) -/

/-- Decision 445/2014/EU, Art. 14: the Melina Mercouri Prize, EUR 1.5 million per city. -/
def mercouriPrize : Nat := 1500000

/-- Payment at the latest by the end of March of the title year. -/
def prizePaymentDeadline (titleYear : Nat) : Date := ⟨titleYear, 3, 31⟩

/-- The prize is paid if the city still honours its application commitments, complies with
    the criteria and takes the selection and monitoring recommendations into account. -/
def prizePayable (honoursCommitments : Bool) : Nat := if honoursCommitments then mercouriPrize else 0

/-- Title holders in the programme years (Decision 445/2014/EU as amended by 2017/1545 and
    2020/2229). In 2021 no new title: Rijeka and Galway (2020) kept theirs until
    30 April 2021, Novi Sad moved to 2022, Timișoara and Elefsina to 2023. -/
def capitals : Nat → List String
  | 2022 => ["Esch-sur-Alzette", "Kaunas", "Novi Sad"]
  | 2023 => ["Veszprém", "Timișoara", "Elefsina"]
  | 2024 => ["Tartu", "Bad Ischl", "Bodø"]
  | 2025 => ["Chemnitz", "Nova Gorica"]
  | 2026 => ["Oulu", "Trenčín"]
  | 2027 => ["Liepāja", "Évora"]
  | _ => []

/-- Prizes awarded under the 2026 work programme: ECoC 2027 (Liepāja, Évora) and ECoC 2028
    (Bourges, České Budějovice). -/
def prizes2026 : List String := ["Liepāja", "Évora", "Bourges", "České Budějovice"]

/-! ## Evaluation and delegated acts (Arts. 21, 22) -/

/-- Art. 21(2): interim evaluation no later than 31 December 2024. -/
def interimEvaluationBy : Date := ⟨2024, 12, 31⟩

/-- Art. 21(3): final evaluation after 31 December 2027 and no later than 31 December 2029. -/
def finalEvaluationBy : Date := ⟨2029, 12, 31⟩

/-- Art. 21(3): a final evaluation date is within the window. -/
def finalEvaluationOnTime (d : Date) : Bool := decide (programmeEnd < d) && decide (d ≤ finalEvaluationBy)

/-- Art. 21(2) and (3): report to Parliament and Council within six months of the evaluation. -/
def reportDeadline (evaluation : Date) : Date := evaluation.addMonths 6

/-- Art. 22(2): the delegation runs for seven years from 1 January 2021. -/
def delegationEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 22(2): the Commission may adopt delegated acts under Art. 20 on that date. -/
def delegationActive (d : Date) : Bool := decide (programmeStart ≤ d) && decide (d ≤ delegationEnd)

/-- Art. 22(6): two months from notification, extended by two months on request. -/
def objectionPeriodEnd (notification : Date) (extended : Bool) : Date :=
  notification.addMonths (if extended then 4 else 2)

/-! ## Transitional provisions (Art. 26) -/

/-- Which programme regulation governs an action. -/
inductive Governing where
  | reg1295_2013
  | reg2021_818
  deriving DecidableEq, Repr

/-- Art. 26(1): actions initiated under Regulation 1295/2013 remain under it until closure. -/
def governing (initiatedUnder1295 : Bool) : Governing :=
  if initiatedUnder1295 then .reg1295_2013 else .reg2021_818

/-! ## Theorems -/

/-- Art. 27: the Regulation applies retroactively, before its entry into force. -/
theorem retroactive : programmeStart < entryIntoForce := by decide

/-- The floors and the ceiling of Art. 8(3) add up to exactly 100 %. -/
theorem shares_sum : 33 + 58 + 9 = 100 := rfl

/-- Art. 8(3): the ceiling of 9 % for Cross-sectoral is implied by the two floors once the whole
    amount is distributed. -/
theorem cross_ceiling_redundant (t : Nat) (s : Split) (h : s.total = t)
    (hc : 33 * t ≤ 100 * s.culture) (hm : 58 * t ≤ 100 * s.media) :
    100 * s.crossSectoral ≤ 9 * t := by
  unfold Split.total at h; omega

/-- Under the indicative distribution, Culture gets at most 42 % and Media at most 67 %. -/
theorem indicative_upper_bounds (t : Nat) (s : Split) (h : s.Indicative t) :
    100 * s.culture ≤ 42 * t ∧ 100 * s.media ≤ 67 * t := by
  obtain ⟨h1, h2, h3, _⟩ := h
  unfold Split.total at h1; omega

/-- Culture and Media together get at least 91 % of the amount. -/
theorem culture_media_at_least_91 (t : Nat) (s : Split) (h : s.Indicative t) :
    91 * t ≤ 100 * (s.culture + s.media) := by
  obtain ⟨_, h2, h3, _⟩ := h; omega

/-- The minimum split of a multiple of EUR 100 follows the indicative distribution. -/
theorem floorSplit_indicative (k : Nat) : (floorSplit (100 * k)).Indicative (100 * k) := by
  unfold floorSplit Split.Indicative Split.total
  simp only
  omega

/-- The Art. 8(1) envelope split at the floors: EUR 607 860 000 Culture, EUR 1 068 360 000
    Media, EUR 165 780 000 Cross-sectoral. -/
theorem envelope_floorSplit :
    floorSplit envelope = ⟨607860000, 1068360000, 165780000⟩ ∧
    (floorSplit envelope).Indicative envelope := by decide

/-- Art. 8(8): the instalment cap is EUR 736 800 000. -/
theorem instalmentCap_eq : instalmentCap = 736800000 := by decide

/-- The 2026 work programme budget lines add up to the maximum Union contribution. -/
theorem wp2026_lines_total : wp2026Lines.total = wp2026Total := by decide

/-- The 2026 work programme budget lines, measured against their total, do not follow the
    Art. 8(3) indicative distribution: Media is below 58 % and Cross-sectoral above 9 %
    (Culture is above 33 %). See the module docstring: the split is indicative. -/
theorem wp2026_lines_not_indicative :
    ¬ wp2026Lines.Indicative wp2026Total ∧
    58 * wp2026Total > 100 * wp2026Lines.media ∧
    100 * wp2026Lines.crossSectoral > 9 * wp2026Total ∧
    33 * wp2026Total ≤ 100 * wp2026Lines.culture := by decide

/-- Art. 9(6): every level of participation that covers the Culture strand covers the
    Programme desks. -/
theorem culture_gives_desks (acc : Access) (h : acc.allows .culture = true) :
    acc.allows .desks = true := by
  cases acc <;> simp_all [Access.allows]

/-- Every level of participation covers the Culture strand. -/
theorem every_access_culture (acc : Access) : acc.allows .culture = true := by
  cases acc <;> rfl

/-- Partial participation never covers all the Media strand. -/
theorem partial_not_full_media (acc : Access) (h : acc ≠ .full) :
    acc.allows .mediaOther = false := by
  cases acc <;> simp_all [Access.allows]

/-- Art. 9(2): in the table, only EEA EFTA and candidate countries have full Media access on
    10 December 2026; ENP countries never do. -/
theorem full_access_only_a_b :
    allCountries.all (fun c => access c ⟨2026, 12, 10⟩ != some .full ||
      c.category == .eeaEfta || c.category == .candidate) = true := by decide

/-- On 10 December 2026 all 14 non-EU countries participate (41 countries with the EU 27). -/
theorem fourteen_participants :
    (allCountries.filter (fun c => (access c ⟨2026, 12, 10⟩).isSome)).length = 14 ∧
    27 + allCountries.length = 41 := by decide

/-- Art. 9(5): after 31 December 2022, a candidate country without AVMSD evidence is out of the
    Media and Cross-sectoral strands, whatever its 2014-2020 participation. -/
theorem candidate_needs_avmsd_after_2022 (f : CountryFacts) (d : Date)
    (hc : f.category = .candidate) (ha : f.avmsd = false) (hd : candidateCutoff < d) :
    mediaAndCrossAllowed f d = false := by
  have : ¬ (d ≤ candidateCutoff) := fun h => absurd (Nat.lt_of_lt_of_le hd h) (Nat.lt_irrefl _)
  simp [mediaAndCrossAllowed, hc, ha, this]

/-- Art. 9(2): a country of category (d) needs the AVMSD for the Media strand. -/
theorem other_needs_avmsd (f : CountryFacts) (d : Date) (hc : f.category = .other)
    (h : mediaAndCrossAllowed f d = true) : f.avmsd = true := by
  simp [mediaAndCrossAllowed, hc] at h
  exact h.2

/-- Media participation implies Culture participation (Art. 9(1) is common to all strands). -/
theorem media_implies_culture (f : CountryFacts) (d : Date)
    (h : mediaAndCrossAllowed f d = true) : cultureAllowed f = true := by
  simp [mediaAndCrossAllowed, cultureAllowed] at h ⊢
  exact h.1

/-- Art. 9(1): without a financial contribution there is no association at all. -/
theorem no_contribution_no_association (f : CountryFacts) (h : f.contributes = false) :
    associable f = false := by
  simp [associable, h]

/-- Art. 17(2): an entity not active in the cultural and creative sectors is never eligible. -/
theorem not_ccs_not_eligible (a : Applicant) (d : Date) (act : Action) (h : a.activeInCCS = false) :
    eligible a d act = false := by
  simp [eligible, h]

/-- Art. 17(2)(a)(i): Member State entities active in the sectors are eligible for every
    action (unless sanctioned). -/
theorem memberState_eligible (a : Applicant) (d : Date) (act : Action) (hs : a.seat = .memberState)
    (h1 : a.activeInCCS = true) (h2 : a.sanctioned = false) : eligible a d act = true := by
  simp [eligible, hs, h1, h2]

/-- Art. 17(3): an entity of a non-associated third country is eligible only if its
    participation is necessary for the action. -/
theorem thirdCountry_needs_necessity (a : Applicant) (d : Date) (act : Action)
    (hs : a.seat = .thirdCountry) (h : eligible a d act = true) : a.necessary = true := by
  cases hn : a.necessary <;> simp_all [eligible, thirdCountryRule]

/-- Art. 17(4): an eligible non-associated third-country entity bears its own costs. -/
theorem thirdCountry_bears_costs (a : Applicant) (d : Date) (act : Action)
    (hs : a.seat = .thirdCountry) : bearsOwnCosts a d act = true := by
  simp [bearsOwnCosts, hs]

/-- Art. 13(5): exactly half of the revenue from public sources is not enough. -/
theorem half_not_enough (t : Nat) (y : RevenueYear) :
    capacityPresumed ⟨t, 2 * t⟩ y = false := by
  simp [capacityPresumed]

/-- Art. 13(5): the presumption is monotone in public revenue. -/
theorem capacity_mono (a b : RevenueYear) (p q : Nat) (hp : a.publicSources ≤ p)
    (hq : b.publicSources ≤ q) (h : capacityPresumed a b = true) :
    capacityPresumed ⟨p, a.total⟩ ⟨q, b.total⟩ = true := by
  simp [capacityPresumed] at h ⊢; omega

/-- Art. 19(1): a single contribution is allowed exactly up to the eligible costs. -/
theorem cumulative_single (x c : Nat) : cumulativeOk [x] c = true ↔ x ≤ c := by
  simp only [cumulativeOk, List.foldr, Nat.add_zero]
  exact decide_eq_true_iff

/-- Art. 19(2): the three conditions are cumulative. -/
theorem seal_needs_budget_constraint (s : SealFacts) (h : s.unfundedForBudget = false) :
    sealOfExcellence s = false := by
  simp [sealOfExcellence, h]

/-- The grant never exceeds the cap of the scale. -/
theorem grant_le_cap (p : CoopProposal) : p.grant ≤ p.scale.maxGrant := Nat.min_le_left _ _

/-- The grant never exceeds the co-financing rate applied to eligible costs. -/
theorem grant_le_rate (p : CoopProposal) : 100 * p.grant ≤ p.scale.rate * p.eligibleCosts := by
  have h := Nat.min_le_right p.scale.maxGrant (p.eligibleCosts * p.scale.rate / 100)
  have h2 := Nat.div_mul_le_self (p.eligibleCosts * p.scale.rate) 100
  unfold CoopProposal.grant
  rw [Nat.mul_comm p.scale.rate]
  have : 100 * (p.eligibleCosts * p.scale.rate / 100) ≤ p.eligibleCosts * p.scale.rate := by
    rw [Nat.mul_comm]; exact h2
  exact Nat.le_trans (Nat.mul_le_mul_left 100 h) this

/-- The grant is monotone in eligible costs. -/
theorem grant_mono (p : CoopProposal) (c : Nat) (h : p.eligibleCosts ≤ c) :
    p.grant ≤ { p with eligibleCosts := c }.grant := by
  unfold CoopProposal.grant
  simp only
  exact Nat.le_min.mpr ⟨Nat.min_le_left _ _, Nat.le_trans (Nat.min_le_right _ _)
    (Nat.div_le_div_right (Nat.mul_le_mul_right _ h))⟩

/-- Annex I, Section 1: small-scale projects get the higher co-financing rate. -/
theorem small_higher_rate : Scale.medium.rate < Scale.small.rate := by decide

/-- Small scale: from EUR 250 000 of eligible costs, the cap of EUR 200 000 binds. -/
theorem small_cap_binds (p : CoopProposal) (hs : p.scale = .small) (h : 250000 ≤ p.eligibleCosts) :
    p.grant = 200000 := by
  unfold CoopProposal.grant
  rw [hs]
  simp only [Scale.maxGrant, Scale.rate]
  omega

/-- Medium scale: from EUR 1 428 572 of eligible costs, the cap of EUR 1 000 000 binds. -/
theorem medium_cap_binds (p : CoopProposal) (hs : p.scale = .medium) (h : 1428572 ≤ p.eligibleCosts) :
    p.grant = 1000000 := by
  unfold CoopProposal.grant
  rw [hs]
  simp only [Scale.maxGrant, Scale.rate]
  omega

/-- The 2026 call: small and medium budgets add up, and the medium budget is 60 % rounded down. -/
theorem coop2026_split :
    coop2026Small + coop2026Medium = coop2026Budget ∧
    coop2026Medium = coop2026Budget * 60 / 100 := by decide

/-- Application limits: a coordinator can be partner in at most two other applications. -/
theorem coordinator_two_more (p : Nat) (h : applicationLimitsOk 1 p = true) : p ≤ 2 := by
  simp [applicationLimitsOk] at h; omega

/-- A proposal needs at least as many entities as the minimum number of countries, so a
    small-scale proposal from a single country is never admissible. -/
theorem single_country_inadmissible (p : CoopProposal) (h : p.countries = 1) :
    p.admissible = false := by
  cases hs : p.scale <;> simp [CoopProposal.admissible, hs, Scale.minPartners, h]

/-- Under the 2026 work programme four prizes are awarded, EUR 6 million in total. -/
theorem prizes2026_total : prizes2026.length * mercouriPrize = 6000000 := by decide

/-- From 2022 to 2027, at least two cities hold the title every year. -/
theorem two_capitals_each_year :
    [2022, 2023, 2024, 2025, 2026, 2027].all (fun y => (capitals y).length ≥ 2) = true := by
  decide

/-- Art. 21(3): a final evaluation in the window gives a report by 30 June 2030 at the latest. -/
theorem final_report_by_mid_2030 (e : Date) (he : e.Valid) (h : finalEvaluationOnTime e = true) :
    reportDeadline e ≤ (⟨2030, 6, 30⟩ : Date) := by
  simp [finalEvaluationOnTime] at h
  have hv : (finalEvaluationBy).Valid := by decide
  have := Date.addMonths_mono he hv h.2 6
  have hc : finalEvaluationBy.addMonths 6 = ⟨2030, 6, 30⟩ := by decide
  rw [hc] at this
  exact this

/-- Art. 21(3): a final evaluation in 2027 is too early. -/
theorem final_not_in_2027 : finalEvaluationOnTime ⟨2027, 6, 30⟩ = false := by decide

/-- Art. 26(1): actions under the 2014-2020 programme stay under Regulation 1295/2013. -/
theorem old_actions_old_rules : governing true = .reg1295_2013 := rfl

/-! ### Art. 25 of 32021R0818: repeal -/

/-- Art. 25 of 32021R0818: Regulation (EU) No 1295/2013 is repealed with effect from 1 January 2021. -/
def art25Repealed : String := "Regulation (EU) No 1295/2013"

/-- Art. 25 of 32021R0818: the repeal takes effect on 1 January 2021. -/
def art25RepealEffective : EuLaw.Time.Date := ⟨2021, 1, 1⟩

end EuLaw.Programmes.CreativeEurope

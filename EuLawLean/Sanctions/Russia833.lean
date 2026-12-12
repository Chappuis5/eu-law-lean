import EuLawLean.Sanctions.AssetFreeze
import EuLawLean.Institutions.Population2026

/-!
# Regulation (EU) No 833/2014: Russia sectoral sanctions

Council Regulation (EU) No 833/2014 of 31 July 2014 concerning restrictive measures in view of
Russia's actions destabilising the situation in Ukraine (OJ L 229, 31.7.2014, p. 1),
ELI: http://data.europa.eu/eli/reg/2014/833/oj, with its CFSP basis, Council Decision
2014/512/CFSP (ELI: http://data.europa.eu/eli/dec/2014/512/oj).

Also modelled here, with the parent regime:

* Council Implementing Regulations (EU) 2023/180, 2023/722, 2024/1776 and 2025/701, which
  apply the broadcasting ban of Art. 2f to the media outlets added by the amending Regulations
  2022/2474, 2023/427, 2024/1428 and 2025/395 (ELI:
  http://data.europa.eu/eli/reg_impl/2024/1776/oj, http://data.europa.eu/eli/reg_impl/2025/701/oj).
  Correction to the brief: they do not amend the annexes of Regulation 833/2014; each sets the
  date from which Art. 2f applies to the outlets of an annex of the amending Regulation (those
  outlets are now in Annex XV).
* Commission Implementing Regulation (EU) 2024/1673 of 6 June 2024 (ELI:
  http://data.europa.eu/eli/reg_impl/2024/1673/oj). Correction to the brief: it does not
  concern Art. 8a (best efforts); it lays down the reporting by central securities depositories
  and the revenue operations for the financial contribution of Art. 5a(8) to (14) (windfall
  profits on the immobilised assets of the Central Bank of Russia).

## Status on 11 December 2026

* Latest consolidated version: 02014R0833-20261127 (27 November 2026, after Council Regulation
  (EU) 2026/2632 of 25 November 2026, M44, which added 15 entities to Annex IV and removed one),
  retrieved from CELLAR on 11 December 2026. No later amending act was found in CELLAR.
  Recent packages amending the operative articles: 19th (Regulation 2025/2033, 23 October
  2025), 20th (Regulation 2026/506, 23 April 2026), Regulation 2026/1805 (16 July 2026) and
  21st (Regulation 2026/1848, 23 July 2026, which suspended the dynamic oil price cap).
* Duration: Decision 2014/512/CFSP Art. 9(1), as replaced by Council Decision (CFSP) 2026/1437
  of 25 June 2026: "This Decision shall apply until 31 July 2027". Correction to the usual
  six-month rhythm: recital 3 renews the measures "for a further 12 months".
* Oil price cap (Annex XXVIII, as amended by Commission Implementing Regulation (EU) 2026/124):
  USD 44.1 per barrel of crude oil since 1 February 2026; the procedure of Art. 3n(11) is
  suspended from 24 July 2026 to 14 July 2027 (Art. 3n(11a) second version, Art. 7a(2)), and
  Art. 3n(11b) asks the Commission to report a new 22-week average by 15 January 2027.
* Pending: none affecting the articles modelled here was found.

## Articles modelled

* Export bans by goods list (categories, not the CN codes of the annexes): Art. 2 (dual-use),
  2a (Annex VII), 2aa (firearms), 2b (Annex IV entities), 3 (Annex II software), 3b (Annex X),
  3c (Annexes XI and XX), 3f (Annex XVI), 3h (Annex XVIII, EUR 300 per item), 3k (Annex XXIII),
  4 (Common Military List); transit bans; related services; exemptions by law; derogations;
  the refusal grounds of Arts. 2(7) and 2a(7); legacy contracts (Arts. 2(5), 2a(5), 2b(1b));
  wind-downs (Arts. 3b(3), 3k(3al)); divestment Art. 12b(1) and (2) until 31 December 2027.
* Import bans: Art. 3m (crude oil and petroleum products, pipeline exemption, Bulgaria and
  Croatia derogations, condensate from 1 January 2027), Art. 3ma (refined products from Russian
  crude, from 21 January 2026), Art. 3ra (LNG, short-term from 25 April 2026, long-term from
  1 January 2027, third-country transfers), Art. 3rb (LNG terminal services), Art. 3g (iron and
  steel, quotas), Art. 3o (gold), Art. 3p (diamonds).
* Oil price cap: Art. 3n(1), (4), (5), (6)(a), (6b), (6c), (7), (9), (11) to (11b), Annex
  XXVIII.
* Financial measures: Art. 2e (public financing, EUR 10 000 000 per project), Art. 5a(1) to
  (5) and (8) to (12a) (Central Bank of Russia, windfall contribution 99.7 %, retention 10 %),
  Art. 5b (deposits above EUR 100 000, crypto and payment services), Arts. 5c and 5d
  (derogations), Arts. 5e, 5f (securities), Art. 5g (deposit reporting), Art. 5r (transfers
  out of the Union above EUR 100 000).
* Services: Art. 5n (with the dates of points (f) to (i), the exceptions and the derogations).
* Media: Art. 2f and the four implementing regulations.
* Duties: Art. 6b (information within two weeks), Art. 8a (best efforts), Art. 12g (no-Russia
  clause), Art. 12ga (IP), Art. 12gb (due diligence), notifications of authorisations within
  two weeks.
* Art. 10 (liability), Art. 11 (no claims, derogation until 31 December 2027), Art. 12
  (circumvention), Art. 13 (scope): reused from the Regulation 269/2014 model where the wording
  is the same.
* Commission Implementing Regulation 2024/1673: deadlines (Arts. 4, 5, 7), reconciliation
  (Art. 8), record keeping (Art. 3(5)).

Assumptions: membership of goods in an annex, the purposes and the non-military character are
inputs; the competent authority's assessments ("strictly necessary", "reasonable grounds") are
inputs. Amounts are in euro cents, prices in US cents per barrel, quantities in tonnes,
diamond weights in hundredths of a carat.

The remaining operative articles (Arts. 3a, 3d, 3e, 3ea to 3ec, 3i, 3l, 3q to 3qa, 3r, 3s to
3v, 5, 5aa to 5aj, 5ba to 5bc, 5h to 5m, 5o to 5q, 5s to 5w, 11a to 11f, 12d to 12h) are in
`EuLawLean/Sanctions/Russia833B.lean`. Not modelled: the annex lists (goods, CN codes,
entities, vessels) and penalties (Art. 8, national law and Directive (EU) 2024/1226).
-/

namespace EuLaw.Sanctions.Russia833

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments
open EuLaw.Institutions (MemberState)

/-! ## Duration and scope -/

/-- Decision 2014/512/CFSP Art. 9(1), as replaced by Decision (CFSP) 2026/1437. -/
def applicationEnd : Date := ⟨2027, 7, 31⟩

/-- The previous end date, renewed by Decision (CFSP) 2026/1437 for 12 months. -/
def previousApplicationEnd : Date := ⟨2026, 7, 31⟩

/-- Decision 2026/1437 renews for 12 months. -/
theorem renewal_twelve_months : previousApplicationEnd.addMonths 12 = applicationEnd := by
  decide

/-- Art. 13: the same five connecting factors as Art. 17 of Regulation 269/2014. -/
abbrev Connection := Reg269.Connection

/-- Art. 13: the Regulation applies if any connecting factor is present. -/
def applies (c : Connection) : Bool := Reg269.applies c

/-- Art. 13(d) and Art. 8a: a subsidiary incorporated in a third country is not itself bound;
    its Union parent owes best efforts (Art. 8a). -/
theorem foreign_subsidiary_not_bound : applies {} = false := rfl

/-! ## Export bans by goods list -/

/-- The export lists (the annexes are categories here). -/
inductive ExportList where
  /-- Art. 2: dual-use goods (Annex I to Regulation (EU) 2021/821). -/
  | dualUse
  /-- Art. 2a: Annex VII, military and technological enhancement. -/
  | annexVII
  /-- Art. 2aa: firearms (Annex I to Regulation 258/2012 and Annex XXXV). -/
  | firearms
  /-- Art. 3: software listed in Annex II. -/
  | software
  /-- Art. 3b: oil refining and liquefaction of natural gas, Annex X. -/
  | refining
  /-- Art. 3c: aviation and space, Annex XI. -/
  | aviation
  /-- Art. 3c: jet fuel and fuel additives, Annex XX. -/
  | jetFuel
  /-- Art. 3f: maritime navigation, Annex XVI. -/
  | maritime
  /-- Art. 3h: luxury goods, Annex XVIII. -/
  | luxury
  /-- Art. 3k: industrial capacities, Annex XXIII. -/
  | industrial
  /-- Art. 4: Common Military List. -/
  | military
  deriving DecidableEq, Repr

/-- The kind of act. -/
inductive ExportAct where
  /-- Sell, supply, transfer or export, to a person in Russia or for use in Russia. -/
  | supply
  /-- Transit via the territory of Russia of goods exported from the Union. -/
  | transit
  /-- Technical assistance, brokering, financing, IP rights related to the goods (para. 2 of
      each article). -/
  | relatedService
  deriving DecidableEq, Repr

/-- Arts. 2(1a), 2a(1a), 2aa(1a), 3c(1a): the lists whose transit via Russia is banned
    (Art. 3k(1a) bans the transit of Annex XXXVII, a separate list, not modelled). -/
def ExportList.transitBanned : ExportList → Bool
  | .dualUse | .annexVII | .firearms | .aviation | .jetFuel => true
  | _ => false

/-- Purposes relevant to exemptions and derogations. -/
inductive Purpose where
  | commercial
  /-- Humanitarian purposes. -/
  | humanitarian
  | healthEmergency
  /-- Urgent prevention or mitigation of an event likely to have a serious and significant
      impact on human health and safety or the environment. -/
  | urgentPrevention
  | naturalDisaster
  /-- Medical or pharmaceutical purposes, goods not listed in Annex XL. -/
  | medicalNotXL
  /-- Medical or pharmaceutical purposes, goods listed in Annex XL. -/
  | medicalXL
  /-- Official purposes of diplomatic missions in Russia, personal effects of their staff. -/
  | diplomatic
  | spaceCooperation
  | civilNuclear
  | maritimeSafety
  /-- Civilian electronic communications networks not publicly controlled. -/
  | civilTelecom
  /-- Exclusive use of entities owned or controlled by a Member State or partner-country
      company. -/
  | unionOwned
  | cyberSecurity
  | softwareUpdates
  | consumerDevices
  /-- Maintenance in areas under a long-term lease between a Member State and Russia. -/
  | leaseArea
  | criticalEnergySupply
  /-- Transport of gas and oil into the Union (Art. 3(3)(a)). -/
  | oilGasTransport
  /-- Titanium goods for the aeronautic industry (Art. 3c(6a)). -/
  | titaniumAero
  /-- Cultural goods on loan (Art. 3h(4)). -/
  | culturalLoan
  /-- Jewellery for personal use of travellers (Art. 3h(3a)). -/
  | personalJewellery
  /-- Divestment from Russia or wind-down of business (Art. 12b). -/
  | divestment
  deriving DecidableEq, Repr

open Purpose in
/-- The exemptions that apply by law, without authorisation: Arts. 2(3), 2a(3) (and the
    transit exemptions 2(3a), 2a(3a)), 3(3) (related services only), 3f(3), 3h(3), 3h(3a),
    3k(4), 3k(4a), 4(2)(b) (spare parts for existing capabilities within the Union are not
    modelled as a purpose). -/
def exemptByLaw : ExportList → ExportAct → Purpose → Bool
  | .dualUse, _, p | .annexVII, _, p =>
      p == humanitarian || p == healthEmergency || p == urgentPrevention
        || p == naturalDisaster || p == medicalNotXL
  | .software, .relatedService, p => p == oilGasTransport || p == urgentPrevention
  | .maritime, _, p =>
      p == humanitarian || p == healthEmergency || p == urgentPrevention || p == naturalDisaster
  | .luxury, .supply, p => p == diplomatic || p == personalJewellery
  | .industrial, _, p =>
      p == diplomatic || p == healthEmergency || p == urgentPrevention || p == naturalDisaster
  | _, _, _ => false

/-- The exemptions of Arts. 2(3), 2a(3), 3f(3) and 3k(4a) require non-military use and a
    non-military end-user; Art. 3h(3), 3k(4) (diplomatic) do not. -/
def exemptionNeedsNonMilitary : ExportList → Purpose → Bool
  | .dualUse, _ | .annexVII, _ | .maritime, _ => true
  | .industrial, p => p != .diplomatic
  | _, _ => false

open Purpose in
/-- The authorisation grounds: Art. 2(4) and (4a) (transit), 2a(4) and (4a), 3(6), 3b(4),
    3c(6a), (6c), (6e) (6c only for CN 8517 71 00, 8517 79 00, 9026 00 00 of Part B of
    Annex XI), 3f(4), 3h(4), 3k(5). -/
def derogable : ExportList → ExportAct → Purpose → Bool
  | .dualUse, .transit, p | .annexVII, .transit, p =>
      p == spaceCooperation || p == civilNuclear || p == maritimeSafety || p == cyberSecurity
        || p == medicalXL
  | .dualUse, _, p =>
      p == spaceCooperation || p == civilNuclear || p == maritimeSafety || p == civilTelecom
        || p == unionOwned || p == diplomatic || p == cyberSecurity || p == softwareUpdates
        || p == consumerDevices || p == medicalXL
  | .annexVII, _, p =>
      p == spaceCooperation || p == civilNuclear || p == maritimeSafety || p == civilTelecom
        || p == unionOwned || p == diplomatic || p == cyberSecurity || p == leaseArea
        || p == softwareUpdates || p == consumerDevices || p == medicalXL
  | .software, _, p => p == criticalEnergySupply || p == unionOwned
  | .refining, _, p => p == urgentPrevention
  | .aviation, _, p => p == titaniumAero || p == humanitarian || p == leaseArea
  | .maritime, _, p => p == maritimeSafety
  | .luxury, _, p => p == culturalLoan
  | .industrial, _, p => p == humanitarian || p == medicalNotXL || p == medicalXL
      || p == leaseArea || p == civilNuclear
  | _, _, _ => false

/-- Art. 12b(1): the lists covered by the divestment derogation (Annexes II, VII, X, XI, XVI,
    XVIII, XX, XXIII and Annex I to Regulation 2021/821); not firearms or military goods. -/
def ExportList.divestible : ExportList → Bool
  | .firearms | .military => false
  | _ => true

/-- Arts. 2(5), 2a(5), 2b(1b)(b): contracts concluded before 26 February 2022. -/
def legacyContractCutoff : Date := ⟨2022, 2, 26⟩
/-- Arts. 2(5), 2a(5), 2b(1b)(b): authorisation requested before 1 May 2022. -/
def legacyRequestCutoff : Date := ⟨2022, 5, 1⟩
/-- Art. 3b(3): execution until 27 May 2022 of contracts concluded before 26 February 2022. -/
def refiningWindDownEnd : Date := ⟨2022, 5, 27⟩
/-- Art. 3k(3al): contracts concluded before 24 April 2026 (Annex XXIIIH goods)... -/
def xxiiihContractCutoff : Date := ⟨2026, 4, 24⟩
/-- ... executed until 25 July 2026. -/
def xxiiihWindDownEnd : Date := ⟨2026, 7, 25⟩
/-- Arts. 11(4) and 12b: divestment authorisations until 31 December 2027. -/
def divestmentEnd : Date := ⟨2027, 12, 31⟩
/-- Art. 3h(2a): luxury goods are covered if their value exceeds EUR 300 per item. -/
def luxuryThresholdCents : Nat := 30000

/-- An export, transit or related service. -/
structure Export where
  list : ExportList
  act : ExportAct := .supply
  /-- To a person in Russia or for use in Russia (for `supply` and `relatedService`). -/
  russia : Bool := true
  /-- The recipient is listed in Annex IV (Art. 2b), wherever located. -/
  annexIV : Bool := false
  date : Date
  contractOn : Option Date := none
  purpose : Purpose := .commercial
  /-- Non-military use and non-military end-user. -/
  nonMilitary : Bool := true
  /-- Art. 3h(2a): value per item, in euro cents. -/
  itemValueCents : Nat := 0
  /-- Art. 3h(2a): a different threshold specified in Annex XVIII (`some 0`: none). -/
  annexThresholdCents : Option Nat := none
  /-- Art. 3k(3al): the goods fall under the CN codes of Annex XXIIIH. -/
  annexXXIIIH : Bool := false
  authorised : Bool := false
  requestedOn : Option Date := none
  /-- Arts. 2(7)(i), 2a(7)(i): reasonable grounds that the end-user might be military or in
      Annex IV, or the end-use military. -/
  militaryRisk : Bool := false
  /-- Arts. 2(7)(ii), 2a(7)(ii): intended for aviation or the space industry. -/
  aviationSpace : Bool := false
  /-- Arts. 2(7)(iii), 2a(7)(iii): intended for the energy sector. -/
  energySector : Bool := false
  /-- Art. 12b(1)(a): owned by a Union national or company, or its Russian subsidiary. -/
  unionOwnedGoods : Bool := false
  /-- Art. 12b(1)(c): physically in Russia before the prohibition. -/
  inRussiaBeforeBan : Bool := false

/-- The list is one of the two lists of Art. 2b (dual-use and Annex VII). -/
def ExportList.annexIVList : ExportList → Bool
  | .dualUse | .annexVII => true
  | _ => false

/-- Art. 3h(2a): the luxury good exceeds the threshold. -/
def aboveLuxuryThreshold (e : Export) : Bool :=
  decide (e.annexThresholdCents.getD luxuryThresholdCents < e.itemValueCents)

/-- The act falls within a prohibition. -/
def inScope (e : Export) : Bool :=
  let reach := match e.act with
    | .transit => e.list.transitBanned
    | _ => e.russia || (e.annexIV && e.list.annexIVList)
  reach && (e.list != .luxury || aboveLuxuryThreshold e)

/-- Arts. 3b(3), 3k(3al): execution of earlier contracts during the wind-down period. -/
def windDown (e : Export) : Bool :=
  match e.list, e.contractOn with
  | .refining, some c => decide (c < legacyContractCutoff) && decide (e.date ≤ refiningWindDownEnd)
  | .industrial, some c =>
      e.annexXXIIIH && decide (c < xxiiihContractCutoff) && decide (e.date ≤ xxiiihWindDownEnd)
  | _, _ => false

/-- Exemptions by law. Art. 2b has none: an Annex IV recipient excludes them. -/
def exempt (e : Export) : Bool :=
  !(e.annexIV && e.list.annexIVList) && exemptByLaw e.list e.act e.purpose
    && (!exemptionNeedsNonMilitary e.list e.purpose || e.nonMilitary)

/-- Arts. 2(5), 2a(5), 2b(1b)(b): a legacy contract, with the request made in time. -/
def legacy (e : Export) : Bool :=
  e.list.annexIVList &&
    (match e.contractOn, e.requestedOn with
     | some c, some r => decide (c < legacyContractCutoff) && decide (r < legacyRequestCutoff)
     | _, _ => false)

/-- Arts. 2(7), 2a(7): the refusal grounds for authorisations of dual-use and Annex VII goods
    (Arts. 2(4), (5), 2a(4), (5) also require non-military use and end-user). -/
def refused (e : Export) : Bool :=
  e.list.annexIVList && (e.militaryRisk || e.aviationSpace || e.energySector || !e.nonMilitary)

/-- Art. 12b(1): divestment authorisations until 31 December 2027. -/
def divestmentOk (e : Export) : Bool :=
  e.purpose == .divestment && e.list.divestible && decide (e.date ≤ divestmentEnd)
    && e.unionOwnedGoods && !e.militaryRisk && e.inRussiaBeforeBan

/-- The competent authority may lawfully authorise the act. -/
def authorisable (e : Export) : Bool :=
  if e.annexIV && e.list.annexIVList then
    -- Art. 2b(1b): urgent prevention, or legacy contracts.
    e.purpose == .urgentPrevention || legacy e
  else
    (derogable e.list e.act e.purpose && !refused e) || (legacy e && !refused e)
      || divestmentOk e

/-- The act is prohibited. -/
def prohibited (e : Export) : Bool :=
  inScope e && !windDown e && !exempt e && !(e.authorised && authorisable e)

/-- Art. 3h(2a): a luxury good worth EUR 300 or less is not covered (absent another threshold
    in Annex XVIII). -/
theorem luxury_at_threshold_free (e : Export) (hl : e.list = .luxury)
    (ht : e.annexThresholdCents = none) (hv : e.itemValueCents ≤ luxuryThresholdCents) :
    prohibited e = false := by
  have : ¬ luxuryThresholdCents < e.itemValueCents := by omega
  simp [prohibited, inScope, aboveLuxuryThreshold, hl, ht, this]

/-- Art. 2b: no humanitarian exemption for an Annex IV recipient; without authorisation the
    supply of dual-use goods is prohibited, wherever the recipient is. -/
theorem annexIV_humanitarian_prohibited (e : Export) (hl : e.list = .dualUse)
    (ha : e.annexIV = true) (hs : e.act = .supply) (hn : e.authorised = false) :
    prohibited e = true := by
  simp [prohibited, inScope, windDown, exempt, hl, ha, hs, hn, ExportList.annexIVList]

/-- Arts. 2(7) and 2a(7): with reasonable grounds of a military end-user, no authorisation of
    dual-use goods is lawful under Art. 2(4) or (5), and Art. 12b(1)(b) excludes it too. -/
theorem military_risk_blocks (e : Export) (hl : e.list = .dualUse) (ha : e.annexIV = false)
    (hm : e.militaryRisk = true) : authorisable e = false := by
  simp [authorisable, refused, divestmentOk, hl, ha, hm, ExportList.annexIVList]

/-- Art. 2(5): a request made on or after 1 May 2022 never qualifies as a legacy request. -/
theorem legacy_late_request (e : Export) {c r : Date} (hc : e.contractOn = some c)
    (hr : e.requestedOn = some r) (hlate : legacyRequestCutoff ≤ r) : legacy e = false := by
  have : ¬ r < legacyRequestCutoff := by
    show ¬ r.toDays < legacyRequestCutoff.toDays
    have : legacyRequestCutoff.toDays ≤ r.toDays := hlate
    omega
  simp [legacy, hc, hr, this]

/-- Art. 12b: after 31 December 2027 no divestment authorisation is possible. -/
theorem divestment_expires (e : Export) (h : divestmentEnd < e.date) :
    divestmentOk e = false := by
  have : ¬ e.date ≤ divestmentEnd := by
    show ¬ e.date.toDays ≤ divestmentEnd.toDays
    have : divestmentEnd.toDays < e.date.toDays := h
    omega
  simp [divestmentOk, this]

/-- Exemptions by law need no authorisation. -/
theorem exempt_not_prohibited (e : Export) (h : exempt e = true) : prohibited e = false := by
  simp [prohibited, h]

/-- Art. 3k(3al): the Annex XXIIIH wind-down ended on 25 July 2026. -/
theorem xxiiih_wind_down_over (e : Export) (h : xxiiihWindDownEnd < e.date) :
    windDown e = false := by
  have : ¬ e.date ≤ xxiiihWindDownEnd := by
    show ¬ e.date.toDays ≤ xxiiihWindDownEnd.toDays
    have : xxiiihWindDownEnd.toDays < e.date.toDays := h
    omega
  have h2 : ¬ e.date ≤ refiningWindDownEnd := by
    show ¬ e.date.toDays ≤ refiningWindDownEnd.toDays
    have : xxiiihWindDownEnd.toDays < e.date.toDays := h
    have : refiningWindDownEnd.toDays ≤ xxiiihWindDownEnd.toDays := by decide
    omega
  unfold windDown
  split <;> simp_all

/-- Art. 2(3): the exporter declares the exemption in the customs declaration and notifies the
    first use per recipient in Russia. -/
def firstUseNotificationRequired (e : Export) (firstForRecipient : Bool) : Bool :=
  exempt e && e.list.annexIVList && firstForRecipient

/-- Art. 3b(4), second subparagraph: in a duly justified emergency the export may proceed
    without prior authorisation if notified within five working days after it. -/
def refiningEmergencyDeadline (hol : List Date) (exportedOn : Date) : Nat :=
  addWorkingDays hol exportedOn.toDays 5

/-- Arts. 2d(3a), 2e(5), 3(7), 3a(4), 3b(5), 3c(7), 3f(5), 3h(5), 5c(2), 5d(2), 5n(11),
    12b(3): the Member State informs the others and the Commission within two weeks of the
    authorisation. -/
def authorisationNoticeDeadline (hol : List Date) (grantedOn : Date) : Nat :=
  periodEnd hol grantedOn (.weeks 2)

/-! ## Import bans -/

/-- Products of Arts. 3m and 3n (Annex XXV). -/
inductive OilProduct where
  /-- CN 2709 00, crude oil. -/
  | crude
  /-- CN 2710, petroleum products. -/
  | petroleum
  /-- CN 2709 00 10, natural gas condensate from LNG production plants (Arts. 3m(2a),
      3n(6c)). -/
  | condensate
  deriving DecidableEq, Repr

/-- Art. 3m(2a), 3n(6c): condensate is covered from 1 January 2027. -/
def condensateStart : Date := ⟨2027, 1, 1⟩
/-- Art. 3m(3)(a), 3n(4): crude oil, 5 December 2022. -/
def crudeStart : Date := ⟨2022, 12, 5⟩
/-- Art. 3m(3)(b), 3n(4): petroleum products, 5 February 2023. -/
def productsStart : Date := ⟨2023, 2, 5⟩
/-- Art. 3m(5): Bulgarian derogation until 31 December 2024. -/
def bulgariaEnd : Date := ⟨2024, 12, 31⟩
/-- Art. 3m(6): Croatian vacuum gas oil derogation until 31 December 2025. -/
def croatiaVgoEnd : Date := ⟨2025, 12, 31⟩

/-- The date from which Arts. 3m(1) and 3n(4) apply to a product. -/
def OilProduct.start : OilProduct → Date
  | .crude => crudeStart
  | .petroleum => productsStart
  | .condensate => condensateStart

/-- Art. 3m(3)(d), (3a), (3b): pipeline crude oil is exempt until the Council decides;
    the exemption stopped for Germany and Poland on 23 June 2023 and for Czechia on
    1 July 2025. -/
def pipelineExempt (ms : MemberState) (d : Date) : Bool :=
  match ms with
  | .germany | .poland => decide (d < ⟨2023, 6, 23⟩)
  | .czechia => decide (d < ⟨2025, 7, 1⟩)
  | _ => true

/-- An import of Russian crude oil or petroleum products into a Member State. -/
structure OilImport where
  product : OilProduct
  into : MemberState
  date : Date
  pipeline : Bool := false
  /-- Art. 3m(3)(c): origin and owner non-Russian, only loaded in or transiting Russia. -/
  nonRussianOriginAndOwner : Bool := false
  /-- Art. 3m(3)(a), (b): a contract concluded before 4 June 2022, notified by 24 June 2022,
      or a one-off transaction for near-term delivery concluded and executed before the start
      date and notified within 10 days of completion. -/
  legacyContract : Bool := false
  /-- Art. 3m(5), (6): authorised by the Bulgarian or Croatian authority. -/
  authorised : Bool := false
  /-- Art. 3m(6): vacuum gas oil (CN 2710 19 71). -/
  vacuumGasOil : Bool := false

/-- Art. 3m(1) with the exceptions of Art. 3m(3), (5) and (6). -/
def oilImportProhibited (i : OilImport) : Bool :=
  let started := decide (i.product.start ≤ i.date)
  let legacyRun := i.legacyContract && decide (i.date < i.product.start)
  let pipe := i.product == .crude && i.pipeline && pipelineExempt i.into i.date
  let bg := i.into == .bulgaria && i.authorised && i.product != .condensate
    && decide (i.date ≤ bulgariaEnd)
  let hr := i.into == .croatia && i.authorised && i.vacuumGasOil && decide (i.date ≤ croatiaVgoEnd)
  (started || (i.product != .condensate && !legacyRun))
    && !(i.product == .condensate && decide (i.date < condensateStart))
    && !i.nonRussianOriginAndOwner && !pipe && !bg && !hr

/-- Art. 3m(3)(d): pipeline crude oil into Hungary or Slovakia stays exempt in December 2026. -/
theorem hungary_pipeline_exempt (i : OilImport) (hp : i.product = .crude) (hpi : i.pipeline = true)
    (hm : i.into = .hungary) : oilImportProhibited i = false := by
  simp [oilImportProhibited, hp, hpi, hm, pipelineExempt]

/-- Art. 3m(6): the Croatian derogation has expired. -/
theorem croatia_expired (i : OilImport) (h : croatiaVgoEnd < i.date) (hm : i.into = .croatia)
    (hp : i.product = .petroleum) (ho : i.nonRussianOriginAndOwner = false) :
    oilImportProhibited i = true := by
  have h1 : ¬ i.date ≤ croatiaVgoEnd := by
    show ¬ i.date.toDays ≤ croatiaVgoEnd.toDays
    have : croatiaVgoEnd.toDays < i.date.toDays := h; omega
  have h2 : productsStart ≤ i.date := by
    show productsStart.toDays ≤ i.date.toDays
    have : croatiaVgoEnd.toDays < i.date.toDays := h
    have : productsStart.toDays ≤ croatiaVgoEnd.toDays := by decide
    omega
  have h3 : ¬ i.date ≤ bulgariaEnd := by
    show ¬ i.date.toDays ≤ bulgariaEnd.toDays
    have : croatiaVgoEnd.toDays < i.date.toDays := h
    have : bulgariaEnd.toDays ≤ croatiaVgoEnd.toDays := by decide
    omega
  simp [oilImportProhibited, hm, hp, ho, OilProduct.start, pipelineExempt, h1, h2, h3]

/-- Art. 3ma(1): refined products from Russian crude, from 21 January 2026. -/
def refinedStart : Date := ⟨2026, 1, 21⟩

/-- A petroleum product (CN 2710) imported from a third country. -/
structure RefinedImport where
  date : Date
  /-- Obtained from crude oil (CN 2709 00) originating in Russia. -/
  fromRussianCrude : Bool
  /-- Imported from a partner country listed in Annex LI. -/
  partnerAnnexLI : Bool := false
  /-- The country was a net exporter of crude oil in the previous calendar year. -/
  netExporter : Bool := false
  /-- A competent authority has reasonable grounds to believe that Russian crude was used. -/
  reasonableGrounds : Bool := false
  /-- Art. 3ma(3): authorised to supply an outermost region or OCT without evidence. -/
  outermostAuthorisation : Bool := false

/-- Art. 3ma(1), second subparagraph: evidence of the origin of the crude is required, unless
    the product comes from an Annex LI partner country (or Art. 3ma(3) applies). -/
def evidenceRequired (r : RefinedImport) : Bool :=
  decide (refinedStart ≤ r.date) && !r.partnerAnnexLI && !r.outermostAuthorisation

/-- Art. 3ma(1): net exporters are presumed to refine domestic crude, unless reasonable
    grounds. -/
def treatedAsRussianCrude (r : RefinedImport) : Bool :=
  r.fromRussianCrude && !(r.netExporter && !r.reasonableGrounds)

/-- Art. 3ma(1). -/
def refinedImportProhibited (r : RefinedImport) : Bool :=
  decide (refinedStart ≤ r.date) && treatedAsRussianCrude r

/-- Before 21 January 2026, Art. 3ma did not apply. -/
theorem refined_before_start (r : RefinedImport) (h : r.date < refinedStart) :
    refinedImportProhibited r = false := by
  have : ¬ refinedStart ≤ r.date := by
    show ¬ refinedStart.toDays ≤ r.date.toDays
    have : r.date.toDays < refinedStart.toDays := h; omega
  simp [refinedImportProhibited, this]

/-- Art. 3ra(2): amendments to a long-term LNG contract that do not cost the 1 January 2027
    date. -/
inductive LngAmendment where
  | lowerQuantities | lowerPrices | confidentiality | operationalProcedures | addresses
  | affiliateTransfer | judicialChange | landlockedDeliveryPoint
  /-- Any other amendment (for example, higher quantities or prices). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3ra(2)(a) to (h). -/
def LngAmendment.allowed : LngAmendment → Bool
  | .other => false
  | _ => true

/-- Art. 3ra(1): 25 April 2026. -/
def lngStart : Date := ⟨2026, 4, 25⟩
/-- Art. 3ra(2): 1 January 2027 for long-term contracts. -/
def lngLongTermStart : Date := ⟨2027, 1, 1⟩
/-- Art. 3ra(2): long-term contracts concluded before 17 June 2025. -/
def lngLongTermCutoff : Date := ⟨2025, 6, 17⟩

/-- An LNG supply contract (CN 2711 11 00, not a natural gas derivative). -/
structure LngContract where
  concludedOn : Date
  /-- Duration in days. -/
  durationDays : Nat
  amendments : List LngAmendment := []

/-- Art. 3ra(2): duration over one year (taken as more than 365 days), concluded before
    17 June 2025, no amendment other than those listed. -/
def LngContract.longTerm (c : LngContract) : Bool :=
  decide (365 < c.durationDays) && decide (c.concludedOn < lngLongTermCutoff)
    && c.amendments.all LngAmendment.allowed

/-- Art. 3ra(1), (2): the date from which an import under the contract is prohibited. -/
def lngBanDate (c : LngContract) : Date :=
  if c.longTerm then lngLongTermStart else lngStart

/-- Art. 3ra(1), (2): importing Russian LNG on `d` under the contract is prohibited. -/
def lngImportProhibited (c : LngContract) (d : Date) : Bool :=
  decide (lngBanDate c ≤ d)

/-- Art. 3ra(2): an amendment raising prices (an "other" amendment) brings the ban forward
    to 25 April 2026. -/
theorem lng_amendment_loses_grace (c : LngContract) (h : LngAmendment.other ∈ c.amendments) :
    lngBanDate c = lngStart := by
  have : c.amendments.all LngAmendment.allowed = false := by
    rw [List.all_eq_false]; exact ⟨_, h, by decide⟩
  simp [lngBanDate, LngContract.longTerm, this]

/-- From 1 January 2027 every import of Russian LNG is prohibited. -/
theorem lng_all_banned_2027 (c : LngContract) (d : Date) (h : lngLongTermStart ≤ d) :
    lngImportProhibited c d = true := by
  unfold lngImportProhibited lngBanDate
  split
  · simpa using h
  · have : lngStart.toDays ≤ lngLongTermStart.toDays := by decide
    have h' : lngLongTermStart.toDays ≤ d.toDays := h
    simp only [decide_eq_true_eq]
    show lngStart.toDays ≤ d.toDays
    omega

/-- Art. 3ra(6): the exemption for transfers to third countries under contracts concluded
    before 24 February 2022 runs until 25 July 2027 (then yearly, unless the Council decides
    otherwise), up to the yearly volume transferred in 2025. -/
def lngTransferExemptEnd : Date := ⟨2027, 7, 25⟩

/-- Art. 3ra(6): a transfer is exempt if it is within the 2025 volume (cumulated over the
    year, in tonnes) and before the end date. -/
def lngTransferExempt (d : Date) (volume2025 transferredThisYear shipment : Nat) : Bool :=
  decide (d ≤ lngTransferExemptEnd) && decide (transferredThisYear + shipment ≤ volume2025)

/-- Art. 3ra(6): historical volumes reported by 25 August 2026; shipment reports by
    25 August 2026 and every three months thereafter. -/
def lngReportStart : Date := ⟨2026, 8, 25⟩

/-- Art. 3ra(6): the `k`-th quarterly shipment report (k = 0 is 25 August 2026). -/
def lngShipmentReport (k : Nat) : Date := lngReportStart.addMonths (3 * k)

/-- Art. 3rb: LNG terminal services to Russian persons, or entities more than 50 % owned or
    controlled by them, are prohibited from 1 January 2027 (shares in basis points). -/
def lngTerminalServiceProhibited (d : Date) (inRussia : Bool) (russianShareBp : Nat)
    (russianControl : Bool) : Bool :=
  decide (lngLongTermStart ≤ d) && (inRussia || decide (5000 < russianShareBp) || russianControl)

/-! ### Iron and steel (Art. 3g) -/

/-- A tariff-rate quota period: first day, last day, tonnes. -/
structure Quota where
  first : Date
  last : Date
  tonnes : Nat

/-- Art. 3g(4): semi-finished products CN 7207 12 10 (slabs). -/
def slabQuotas : List Quota :=
  [⟨⟨2022, 10, 7⟩, ⟨2023, 9, 30⟩, 3747905⟩, ⟨⟨2023, 10, 1⟩, ⟨2024, 9, 30⟩, 3747905⟩,
   ⟨⟨2024, 10, 1⟩, ⟨2025, 9, 30⟩, 3185719⟩, ⟨⟨2025, 10, 1⟩, ⟨2026, 9, 30⟩, 2998324⟩,
   ⟨⟨2026, 10, 1⟩, ⟨2027, 9, 30⟩, 2623534⟩, ⟨⟨2027, 10, 1⟩, ⟨2028, 9, 30⟩, 2061348⟩]

/-- Art. 3g(5a): CN 7224 90. -/
def alloyQuotas : List Quota :=
  [⟨⟨2022, 12, 17⟩, ⟨2023, 12, 31⟩, 147007⟩, ⟨⟨2024, 1, 1⟩, ⟨2024, 9, 30⟩, 110255⟩,
   ⟨⟨2024, 10, 1⟩, ⟨2025, 9, 30⟩, 124956⟩, ⟨⟨2025, 10, 1⟩, ⟨2026, 9, 30⟩, 117606⟩,
   ⟨⟨2026, 10, 1⟩, ⟨2027, 9, 30⟩, 102905⟩, ⟨⟨2027, 10, 1⟩, ⟨2028, 9, 30⟩, 80854⟩]

/-- The quota open on `d`, if any. -/
def quotaOn (qs : List Quota) (d : Date) : Option Nat :=
  (qs.find? (fun q => decide (q.first ≤ d) && decide (d ≤ q.last))).map Quota.tonnes

/-- Art. 3g(1)(d): processed products incorporating Russian slabs (7207 12 10) or 7224 90
    are banned from 1 October 2028, the day after the last quota. -/
def processedSlabBanStart : Date := ⟨2028, 10, 1⟩

/-- Every slab quota period starts the day after the previous one ends. -/
theorem slab_quotas_contiguous : (slabQuotas.zip slabQuotas.tail).all
    (fun (a, b) => b.first.toDays == a.last.toDays + 1) = true := by decide

/-- The slab quotas never increase. -/
theorem slab_quotas_nonincreasing : (slabQuotas.zip slabQuotas.tail).all
    (fun (a, b) => decide (b.tonnes ≤ a.tonnes)) = true := by decide

/-- No quota remains after 30 September 2028. -/
theorem no_slab_quota_after : quotaOn slabQuotas processedSlabBanStart = none := by decide

/-! ### Gold and diamonds (Arts. 3o, 3p) -/

/-- Art. 3o(1): gold exported from Russia after 22 July 2022. -/
def goldCutoff : Date := ⟨2022, 7, 22⟩

/-- Art. 3o(1), (5): Russian-origin gold exported from Russia after 22 July 2022, unless for
    official diplomatic purposes. -/
def goldProhibited (exportedFromRussia : Date) (diplomatic : Bool) : Bool :=
  decide (goldCutoff < exportedFromRussia) && !diplomatic

/-- Art. 3p(1), (2): 1 January 2024. -/
def diamondStart : Date := ⟨2024, 1, 1⟩
/-- Art. 3p(3): 1 March 2024, Part A, 1.0 carat or more processed in a third country. -/
def diamondOneCaratStart : Date := ⟨2024, 3, 1⟩
/-- Art. 3p(4): 1 September 2024, Parts A and B, 0.5 carat (or 0.1 gram) or more. -/
def diamondHalfCaratStart : Date := ⟨2024, 9, 1⟩

/-- Parts of Annex XXXVIIIA. -/
inductive DiamondPart where
  | A | B | C
  deriving DecidableEq, Repr

/-- Art. 3p(3), (4): a product processed in a third country with Russian diamonds of
    `centicarats` (hundredths of a carat) per diamond. Part C awaits a Council decision. -/
def processedDiamondProhibited (part : DiamondPart) (centicarats : Nat) (d : Date) : Bool :=
  match part with
  | .A => (decide (100 ≤ centicarats) && decide (diamondOneCaratStart ≤ d))
      || (decide (50 ≤ centicarats) && decide (diamondHalfCaratStart ≤ d))
  | .B => decide (50 ≤ centicarats) && decide (diamondHalfCaratStart ≤ d)
  | .C => false

/-- Art. 3p(4): diamonds below 0.5 carat in a processed product are not caught. -/
theorem small_diamonds_free (p : DiamondPart) (c : Nat) (d : Date) (h : c < 50) :
    processedDiamondProhibited p c d = false := by
  cases p <;> simp [processedDiamondProhibited] <;> omega

/-! ## Oil price cap (Art. 3n, Annex XXVIII) -/

/-- A crude oil price cap with its dates (prices in US cents per barrel). -/
structure CapPeriod where
  cents : Nat
  from_ : Date
  /-- Last day of application (`none`: still applicable). -/
  until_ : Option Date
  /-- Annex XXVIII: transitional period, for contracts concluded before `transitionCutoff`
      compliant with this cap on conclusion, executed until `transitionEnd`. -/
  transitionCutoff : Option Date := none
  transitionEnd : Option Date := none

/-- Annex XXVIII, as amended by Regulation 2025/1494 and Implementing Regulation 2026/124. -/
def crudeCaps : List CapPeriod :=
  [⟨6000, ⟨2022, 12, 5⟩, some ⟨2025, 9, 2⟩, some ⟨2025, 7, 20⟩, some ⟨2025, 10, 18⟩⟩,
   ⟨4760, ⟨2025, 9, 3⟩, some ⟨2026, 1, 31⟩, some ⟨2026, 2, 1⟩, some ⟨2026, 4, 16⟩⟩,
   ⟨4410, ⟨2026, 2, 1⟩, none, none, none⟩]

/-- Annex XXVIII: products at a premium to crude (USD 100) or at a discount (USD 45), from
    5 February 2023. -/
def premiumProductCap : Nat := 10000
def discountProductCap : Nat := 4500

/-- The crude cap applicable on `d` (the period containing `d`). -/
def CapPeriod.covers (p : CapPeriod) (d : Date) : Bool :=
  decide (p.from_ ≤ d) && (match p.until_ with | none => true | some u => decide (d ≤ u))

/-- The crude oil cap on `d`, if any. -/
def crudeCapOn (d : Date) : Option Nat :=
  (crudeCaps.find? (·.covers d)).map CapPeriod.cents

/-- The current cap is USD 44.1. -/
theorem cap_december_2026 : crudeCapOn ⟨2026, 12, 11⟩ = some 4410 := by decide

/-- The cap has only been lowered. -/
theorem caps_decreasing : (crudeCaps.zip crudeCaps.tail).all
    (fun (a, b) => decide (b.cents < a.cents)) = true := by decide

/-- Art. 3n(6)(a) with the transitional periods of Annex XXVIII and Art. 3n(5): services
    related to the transport of Russian crude to third countries are allowed if the purchase
    price does not exceed the cap applicable on the date of execution, or, during a
    transitional period, the cap applicable when the contract was concluded. -/
def crudeServiceAllowed (price : Nat) (concluded executed : Date) : Bool :=
  (match crudeCapOn executed with | some c => decide (price ≤ c) | none => false)
  || crudeCaps.any (fun p =>
      p.covers concluded && decide (price ≤ p.cents) &&
        (match p.transitionCutoff, p.transitionEnd with
         | some cut, some e => decide (concluded < cut) && decide (executed ≤ e)
         | _, _ => false))

/-- Art. 3n(5): the transitional period lasts 90 days from the entry into force of the act
    amending Annex XXVIII: 20 July 2025 (Regulation 2025/1494) to 18 October 2025, and
    16 January 2026 (Implementing Regulation 2026/124) to 16 April 2026. -/
theorem transition_ninety_days :
    (⟨2025, 7, 20⟩ : Date).addDays 90 = ⟨2025, 10, 18⟩ ∧
    (⟨2026, 1, 16⟩ : Date).addDays 90 = ⟨2026, 4, 16⟩ := by decide

/-- Art. 3n(11): the proposed cap is the 22-week average market price minus 15 % (rounded
    down to the cent; the Commission publishes to the tenth of a dollar). -/
def proposedCap (averageCents : Nat) : Nat := averageCents * 85 / 100

/-- Art. 3n(11): the cap is not amended if the new price varies by 5 % or less. -/
def nextCap (current averageCents : Nat) : Nat :=
  let p := proposedCap averageCents
  if 100 * (max p current - min p current) ≤ 5 * current then current else p

/-- Art. 3n(11): within the 5 % band the cap stays. -/
theorem nextCap_stable (current avg : Nat)
    (h : 100 * (max (proposedCap avg) current - min (proposedCap avg) current) ≤ 5 * current) :
    nextCap current avg = current := by
  simp [nextCap, h]

/-- Art. 3n(11): an amended cap is never above 85 % of the average market price. -/
theorem nextCap_le (current avg : Nat) (h : nextCap current avg ≠ current) :
    100 * nextCap current avg ≤ 85 * avg := by
  unfold nextCap at *
  dsimp only at *
  by_cases hb : 100 * (max (proposedCap avg) current - min (proposedCap avg) current) ≤ 5 * current
  · simp [hb] at h
  · simp only [hb, ↓reduceIte]; unfold proposedCap; omega

/-- Art. 3n(11a), second version: the procedure is suspended from 24 July 2026 to
    14 July 2027; Art. 3n(11b): it resumes on 15 July 2027. -/
def capSuspensionStart : Date := ⟨2026, 7, 24⟩
def capSuspensionEnd : Date := ⟨2027, 7, 14⟩

/-- The automatic procedure of Art. 3n(11) runs on `d`. -/
def capProcedureActive (d : Date) : Bool :=
  !(decide (capSuspensionStart ≤ d) && decide (d ≤ capSuspensionEnd))

/-- Art. 3n(11b): the Commission reports a 22-week average from 25 June 2026 by
    15 January 2027. -/
def capReportDue : Date := ⟨2027, 1, 15⟩

/-- Art. 3n(11), (11b): an amended cap applies from the first day of the month following the
    entry into force of the amendment. -/
def capApplicationDate (entryIntoForce : Date) : Date :=
  let n := entryIntoForce.addMonths 1
  ⟨n.year, n.month, 1⟩

/-- Implementing Regulation 2026/124 entered into force on 16 January 2026: the USD 44.1 cap
    applied from 1 February 2026. -/
theorem cap_2026_application : capApplicationDate ⟨2026, 1, 16⟩ = ⟨2026, 2, 1⟩ := by decide

/-- Art. 3n(7): a vessel that transported oil bought above the cap, with knowledge or
    reasonable cause to suspect, is denied services for 90 days after unloading. -/
def vesselBanEnd (unloadedOn : Date) : Date := unloadedOn.addDays 90

/-- Art. 3n(1), (4) and their exceptions, for a service or transport to a third country. -/
structure OilTransport where
  product : OilProduct
  /-- Purchase price per barrel, US cents. -/
  price : Nat
  concluded : Date
  executed : Date
  /-- Products at a premium to crude (USD 100 cap) rather than at a discount (USD 45). -/
  premium : Bool := true
  /-- Art. 3n(6b)(a): third-country origin and non-Russian owner. -/
  nonRussianOriginAndOwner : Bool := false
  /-- Art. 3n(9): emergency, authority notified immediately. -/
  emergencyNotified : Bool := false
  /-- Art. 3n(7): the vessel is under a 90-day ban. -/
  vesselBanned : Bool := false

/-- Art. 3n(1), (4): the service or transport is prohibited. -/
def oilTransportProhibited (t : OilTransport) : Bool :=
  let inScope := decide (t.product.start ≤ t.executed)
  let underCap := match t.product with
    | .crude | .condensate => crudeServiceAllowed t.price t.concluded t.executed
    | .petroleum => decide (t.price ≤ if t.premium then premiumProductCap else discountProductCap)
  inScope && !t.nonRussianOriginAndOwner && !t.emergencyNotified && (t.vesselBanned || !underCap)

/-- Art. 3n(6)(a): crude bought at or below USD 44.1 may be shipped in December 2026 (absent a
    vessel ban). -/
theorem under_cap_allowed (t : OilTransport) (hp : t.product = .crude)
    (hd : t.executed = ⟨2026, 12, 11⟩) (hprice : t.price ≤ 4410) (hv : t.vesselBanned = false) :
    oilTransportProhibited t = false := by
  have hc : crudeCapOn ⟨2026, 12, 11⟩ = some 4410 := cap_december_2026
  simp [oilTransportProhibited, crudeServiceAllowed, hp, hd, hc, hprice, hv]

/-! ## Financial measures -/

/-! ### Public financing (Art. 2e) -/

/-- Art. 2e(2a): authorisation up to EUR 10 000 000 per project for Union SMEs. -/
def smeProjectCapCents : Nat := 10000000 * 100

/-- Art. 2e: public financing for trade with or investment in Russia is prohibited, except
    binding commitments before 26 February 2022, food, agricultural, medical or humanitarian
    trade, or an authorisation for a Union SME up to EUR 10 000 000 per project. -/
def publicFinancingProhibited (commitmentBefore : Option Date) (foodAgriMedHum : Bool)
    (smeAuthorised : Bool) (amountCents : Nat) : Bool :=
  let early := match commitmentBefore with
    | some c => decide (c < legacyContractCutoff) | none => false
  !early && !foodAgriMedHum && !(smeAuthorised && decide (amountCents ≤ smeProjectCapCents))

/-! ### Central Bank of Russia and windfall contribution (Art. 5a) -/

/-- Art. 5a(1): securities issued after 9 March 2022 by Russia, its Government or the Central
    Bank. -/
def sovereignSecuritiesCutoff : Date := ⟨2022, 3, 9⟩
/-- Art. 5a(2), (3): 23 February 2022. -/
def sovereignLoanCutoff : Date := ⟨2022, 2, 23⟩

/-- A new loan to, or drawdown by, Russia, its Government or Central Bank. -/
structure SovereignLoan where
  /-- Date of the loan, or of the drawdown. -/
  date : Date
  /-- Art. 5a(3): the drawdown is under a contract concluded before 23 February 2022, all
      its terms agreed before and unmodified, with a maturity fixed before that date. -/
  legacyDrawdown : Bool := false
  /-- Art. 5a(2): specific and documented objective to finance non-prohibited trade. -/
  tradeFinance : Bool := false
  /-- Date of notification to the national competent authority. -/
  notifiedOn : Option Date := none

/-- Art. 5a(2), (3): notification within three months of the loan or drawdown. -/
def SovereignLoan.notifiedInTime (l : SovereignLoan) : Bool :=
  match l.notifiedOn with
  | some n => decide (n ≤ l.date.addMonths 3)
  | none => false

/-- Art. 5a(2), (3). -/
def sovereignLoanProhibited (l : SovereignLoan) : Bool :=
  decide (sovereignLoanCutoff < l.date) && !((l.tradeFinance || l.legacyDrawdown) && l.notifiedInTime)

/-- Art. 5a(2): without notification, even trade finance is prohibited. -/
theorem trade_finance_needs_notice (l : SovereignLoan) (h : sovereignLoanCutoff < l.date)
    (hn : l.notifiedOn = none) : sovereignLoanProhibited l = true := by
  have : sovereignLoanCutoff.toDays < l.date.toDays := h
  simp [sovereignLoanProhibited, SovereignLoan.notifiedInTime, hn]
  exact this

/-- Art. 5a(4a): first report two weeks after 26 February 2023, then every three months. -/
def cbrFirstReport : Date := (⟨2023, 2, 26⟩ : Date).addDays 14

/-- Art. 5a(8): CSDs holding Central Bank assets above EUR 1 million. -/
def csdThresholdCents : Nat := 1000000 * 100
/-- Art. 5a(8): the rules apply as of 15 February 2024. -/
def windfallStart : Date := ⟨2024, 2, 15⟩
/-- Art. 5a(9): contribution rate 99.7 %, in tenths of a percent. -/
def contributionPermille : Nat := 997
/-- Art. 5a(10)(a): provisional retention up to 10 % of the contribution. -/
def retentionPercent : Nat := 10

/-- Art. 5a(8): the CSD is subject to the windfall rules. -/
def csdCovered (assetsCents : Nat) : Bool := decide (csdThresholdCents < assetsCents)

/-- Art. 5a(9): the financial contribution, rounded down to the cent. -/
def contribution (netProfitCents : Nat) : Nat := netProfitCents * contributionPermille / 1000

/-- Art. 5a(10)(a), (b): the maximum retention, with an additional percentage approved by the
    national supervisory authority. -/
def maxRetention (contributionCents additionalPercent : Nat) : Nat :=
  contributionCents * (retentionPercent + additionalPercent) / 100

/-- Art. 5a(9), (10): the amount transferred after a lawful retention. -/
def transferred (netProfitCents retainedCents : Nat) : Nat :=
  contribution netProfitCents - retainedCents

/-- The contribution never exceeds the net profits. -/
theorem contribution_le (p : Nat) : contribution p ≤ p := by
  unfold contribution contributionPermille; omega

/-- Without an additional percentage, at least 90 % of the contribution is transferred. -/
theorem transferred_ge (p r : Nat) (hr : r ≤ maxRetention (contribution p) 0) :
    9 * contribution p / 10 ≤ transferred p r := by
  unfold transferred maxRetention retentionPercent at *; omega

/-- Art. 5a(10)(b), (e), (f): the Commission objects within five days after notification
    (24 hours in an emergency, Art. 5a(10)(b)). -/
def objectionDeadline (notifiedOn : Date) : Date := notifiedOn.addDays 5

/-- Art. 5a(10)(e): retained amounts unused after five years are re-examined. -/
def retentionReview (retainedOn : Date) : Date := retainedOn.addMonths 60

/-- Art. 5a(10)(c): a decrease of the additional percentage not earlier than four months
    after it became definitive. -/
def earliestDecrease (definitiveOn : Date) : Date := definitiveOn.addMonths 4

/-! ### Deposits and financial services (Arts. 5b to 5g) -/

/-- Art. 5b(1): EUR 100 000 per credit institution. -/
def depositThresholdCents : Nat := 100000 * 100

/-- A depositor or client, for Arts. 5b, 5e, 5f. -/
structure Client where
  russianNational : Bool := false
  residentInRussia : Bool := false
  establishedInRussia : Bool := false
  /-- A non-Union entity more than 50 % owned by Russian nationals or residents: share in
      basis points. -/
  russianOwnershipBp : Nat := 0
  /-- Art. 5b(3): national of a Member State, EEA country or Switzerland. -/
  eeaSwissNational : Bool := false
  /-- Art. 5b(3): temporary or permanent residence permit in a Member State, EEA country or
      Switzerland. -/
  eeaSwissPermit : Bool := false

/-- Art. 5b(3): the exemption for EEA and Swiss nationals and residence permit holders. -/
def Client.exempt (c : Client) : Bool := c.eeaSwissNational || c.eeaSwissPermit

/-- Art. 5b(1): the persons covered by the deposit ban. -/
def Client.coveredDeposit (c : Client) : Bool :=
  !c.exempt && (c.russianNational || c.residentInRussia || c.establishedInRussia
    || decide (5000 < c.russianOwnershipBp))

/-- Art. 5c(1) and 5d(1): derogation grounds. -/
inductive DepositGround where
  | basicNeeds | legalFees | holdingFees
  /-- Art. 5c(1)(d): notified to the other Member States two weeks before. -/
  | extraordinary
  | diplomatic | crossBorderTrade | restructuring
  /-- Art. 5d(1)(a). -/
  | humanitarian
  /-- Art. 5d(1)(b). -/
  | civilSociety
  deriving DecidableEq, Repr

/-- Art. 5b(1): accepting a deposit that brings the client's total with the credit
    institution above EUR 100 000 is prohibited, unless authorised under Art. 5c or 5d (for
    Art. 5c(1)(d), notified at least two weeks before the authorisation). -/
def depositProhibited (c : Client) (existingCents newCents : Nat)
    (ground : Option DepositGround) (authorisedOn notifiedOn : Option Date) : Bool :=
  let derogation := match ground, authorisedOn with
    | some .extraordinary, some a =>
        (match notifiedOn with | some n => decide (n.toDays + 14 ≤ a.toDays) | none => false)
    | some _, some _ => true
    | _, _ => false
  c.coveredDeposit && decide (depositThresholdCents < existingCents + newCents) && !derogation

/-- Art. 5b(1): deposits up to EUR 100 000 in total remain allowed. -/
theorem deposit_under_threshold (c : Client) (e n : Nat) (g : Option DepositGround)
    (a m : Option Date) (h : e + n ≤ depositThresholdCents) :
    depositProhibited c e n g a m = false := by
  have : ¬ depositThresholdCents < e + n := by omega
  simp [depositProhibited, this]

/-- Art. 5b(3): an EU citizen of Russian nationality is outside the ban. -/
theorem dual_national_exempt (c : Client) (h : c.eeaSwissNational = true) (e n : Nat)
    (g : Option DepositGround) (a m : Option Date) : depositProhibited c e n g a m = false := by
  simp [depositProhibited, Client.coveredDeposit, Client.exempt, h]

/-- Art. 5b(2a): ownership or governing posts of Russian nationals or residents in Union
    crypto-asset custody providers are prohibited from 18 January 2024, in any other
    crypto-asset service provider from 25 August 2026. -/
def cryptoGovernanceProhibited (custody : Bool) (d : Date) : Bool :=
  if custody then decide ((⟨2024, 1, 18⟩ : Date) ≤ d) else decide ((⟨2026, 8, 25⟩ : Date) ≤ d)

/-- Arts. 5e, 5f: securities issued after 12 April 2022 (Member State currencies), or after
    6 August 2023 (other currencies), may not be sold to covered clients. -/
def securitiesSaleProhibited (c : Client) (issuedOn : Date) (memberStateCurrency : Bool) : Bool :=
  !c.exempt && (c.russianNational || c.residentInRussia || c.establishedInRussia)
    && (if memberStateCurrency then decide ((⟨2022, 4, 12⟩ : Date) < issuedOn)
        else decide ((⟨2023, 8, 6⟩ : Date) < issuedOn))

/-- Art. 5g(1)(a), (aa): first lists by 27 May 2022 (Russian persons) and 27 May 2023 (non-Union
    entities majority-owned by them), then updates every 12 months. -/
def depositListDue (ownedEntity : Bool) (k : Nat) : Date :=
  (if ownedEntity then (⟨2023, 5, 27⟩ : Date) else ⟨2022, 5, 27⟩).addMonths (12 * k)

/-! ### Transfers out of the Union (Art. 5r) -/

/-- Art. 5r(1): Union entities more than 40 % owned by Russian persons. -/
def russianOwnedEntity (shareBp : Nat) : Bool := decide (4000 < shareBp)

/-- Art. 5r(1): report transfers over EUR 100 000 out of the Union, within two weeks of the
    end of each quarter, as of 1 May 2024. -/
def transferReportRequired (shareBp transfersCents : Nat) (quarterEnd : Date) : Bool :=
  russianOwnedEntity shareBp && decide (depositThresholdCents < transfersCents)
    && decide ((⟨2024, 5, 1⟩ : Date) ≤ quarterEnd)

/-- Art. 5r(1), (2): the report is due two weeks after the end of the quarter (semester for
    credit institutions). -/
def transferReportDeadline (hol : List Date) (periodEndDay : Date) : Nat :=
  periodEnd hol periodEndDay (.weeks 2)

/-! ## Services (Art. 5n) -/

/-- Art. 5n(1)(a) to (i). -/
inductive Service where
  | legal | accounting | engineering | advertising | itConsultancy
  /-- (f) Earth observation and satellite navigation. -/
  | space
  /-- (g) access to AI models or platforms. -/
  | ai
  /-- (h) high-performance or quantum computing. -/
  | hpc
  /-- (i) managed security services. -/
  | managedSecurity
  deriving DecidableEq, Repr

/-- Art. 5n(8b), (8d): points (f), (g), (h) apply from 25 November 2025, point (i) from
    25 May 2026. -/
def Service.appliesFrom : Service → Date
  | .space | .ai | .hpc => ⟨2025, 11, 25⟩
  | .managedSecurity => ⟨2026, 5, 25⟩
  | _ => ⟨2022, 1, 1⟩

/-- Exceptions and derogations of Art. 5n. -/
inductive ServiceCase where
  | none
  /-- Art. 5n(5): right of defence and effective remedy (points (a), (b)). -/
  | defence
  /-- Art. 5n(6): access to proceedings in a Member State, recognition or enforcement
      (points (a), (b)). -/
  | memberStateProceedings
  /-- Art. 5n(8): health emergencies, urgent prevention, natural disasters (points (c),
      (f)). -/
  | emergency
  /-- Art. 5n(8a): Member State nationals resident in Russia before 24 February 2022,
      working for Union-owned entities. -/
  | expatEmployee
  /-- Art. 5n(9a): firewall measures (points (a), (b)), authorisation. -/
  | firewall
  /-- Art. 5n(9b): open-source contributions (points (g), (h)), authorisation. -/
  | openSource
  /-- Art. 5n(9c): Russian diplomatic representations in a Member State (points (a), (c),
      (e)), authorisation. -/
  | russianMission
  /-- Art. 5n(9d): space cooperation (point (f)), authorisation. -/
  | spaceCooperation
  /-- Art. 5n(10)(a) to (h): humanitarian, civil society, Union missions, energy and metals,
      critical infrastructure, civil nuclear, telecoms, Union-owned subsidiaries;
      authorisation. -/
  | generalDerogation
  /-- Art. 12b(2a): divestment, until 31 December 2027, authorisation. -/
  | divestment
  deriving DecidableEq, Repr

/-- The case applies by law (true) or needs an authorisation (false). -/
def ServiceCase.byLaw : ServiceCase → Bool
  | .defence | .memberStateProceedings | .emergency | .expatEmployee => true
  | _ => false

/-- The case covers the service. -/
def ServiceCase.covers : ServiceCase → Service → Bool
  | .none, _ => false
  | .defence, s | .memberStateProceedings, s | .firewall, s => s == .legal || s == .accounting
  | .emergency, s => s == .engineering || s == .space
  | .expatEmployee, _ | .generalDerogation, _ | .divestment, _ => true
  | .openSource, s => s == .ai || s == .hpc
  | .russianMission, s => s == .legal || s == .engineering || s == .itConsultancy
  | .spaceCooperation, s => s == .space

/-- Art. 5n(1): providing the service to the Government of Russia or a Russian entity on `d`
    is prohibited. -/
def serviceProhibited (s : Service) (d : Date) (c : ServiceCase) (authorised : Bool) : Bool :=
  let excused := c.covers s && (c.byLaw || authorised)
    && (c != .divestment || decide (d ≤ divestmentEnd))
  decide (s.appliesFrom ≤ d) && !excused

/-- Art. 5n(1)(i): managed security services were not prohibited before 25 May 2026. -/
theorem managed_security_before (d : Date) (h : d < (⟨2026, 5, 25⟩ : Date)) :
    serviceProhibited .managedSecurity d .none false = false := by
  have : ¬ (⟨2026, 5, 25⟩ : Date) ≤ d := by
    show ¬ (⟨2026, 5, 25⟩ : Date).toDays ≤ d.toDays
    have : d.toDays < (⟨2026, 5, 25⟩ : Date).toDays := h; omega
  simp [serviceProhibited, Service.appliesFrom, this]

/-- Art. 5n(5): legal advice needed for the right of defence needs no authorisation. -/
theorem defence_free (d : Date) : serviceProhibited .legal d .defence false = false := by
  simp [serviceProhibited, ServiceCase.covers, ServiceCase.byLaw]

/-- Art. 5n(2), (8c): tourism services and the Government authorisation of Art. 5n(4) did not
    apply to the execution until 1 January 2026 of contracts concluded before
    24 October 2025. -/
def tourismWindDown (concluded executed : Date) : Bool :=
  decide (concluded < ⟨2025, 10, 24⟩) && decide (executed ≤ ⟨2026, 1, 1⟩)

/-! ## Media (Art. 2f and the implementing regulations) -/

/-- The implementing acts applying Art. 2f to a group of outlets. -/
inductive MediaAct where
  /-- Implementing Regulation 2023/180, Annex V to Regulation 2022/2474. -/
  | ir2023_180
  /-- Implementing Regulation 2023/722, Annex V to Regulation 2023/427. -/
  | ir2023_722
  /-- Implementing Regulation 2024/1776, Annex to Regulation 2024/1428. -/
  | ir2024_1776
  /-- Implementing Regulation 2025/701, Annex V to Regulation 2025/395. -/
  | ir2025_701
  deriving DecidableEq, Repr

/-- Art. 1 of each implementing regulation: the date from which Art. 2f applies. -/
def MediaAct.appliesFrom : MediaAct → Date
  | .ir2023_180 => ⟨2023, 2, 1⟩
  | .ir2023_722 => ⟨2023, 4, 10⟩
  | .ir2024_1776 => ⟨2024, 6, 25⟩
  | .ir2025_701 => ⟨2025, 4, 9⟩

/-- Publication of each implementing regulation in the Official Journal (OJ L 26, 30.1.2023;
    OJ L 94, 3.4.2023; OJ L, 2024/1776, 24.6.2024; OJ L, 2025/701, 8.4.2025). -/
def MediaAct.published : MediaAct → Date
  | .ir2023_180 => ⟨2023, 1, 30⟩
  | .ir2023_722 => ⟨2023, 4, 3⟩
  | .ir2024_1776 => ⟨2024, 6, 24⟩
  | .ir2025_701 => ⟨2025, 4, 8⟩

/-- Art. 2 of each implementing regulation: entry into force on the day following publication. -/
def MediaAct.inForce (a : MediaAct) : Date := a.published.addDays 1

/-- Art. 2: the entry-into-force dates are 31 January 2023, 4 April 2023, 25 June 2024 and
    9 April 2025. -/
theorem MediaAct.inForce_values :
    MediaAct.ir2023_180.inForce = ⟨2023, 1, 31⟩ ∧ MediaAct.ir2023_722.inForce = ⟨2023, 4, 4⟩ ∧
      MediaAct.ir2024_1776.inForce = ⟨2024, 6, 25⟩ ∧
      MediaAct.ir2025_701.inForce = ⟨2025, 4, 9⟩ := by
  decide

/-- Arts. 1 and 2: Art. 2f never applies to an outlet before the implementing regulation that
    activates it is in force; for 2023/180 and 2023/722 the application date of Art. 1 comes
    later, for 2024/1776 and 2025/701 it is the entry-into-force date itself. -/
theorem MediaAct.inForce_le_appliesFrom (a : MediaAct) : a.inForce ≤ a.appliesFrom := by
  cases a <;> decide

/-- The number of outlets covered (as entered in Annex XV of the consolidated text). -/
def MediaAct.outlets : MediaAct → Nat
  | .ir2023_180 => 4
  | .ir2023_722 => 2
  | .ir2024_1776 => 4
  | .ir2025_701 => 8

/-- Annex XV lists 32 outlets; 18 were activated by the four implementing acts, the other 14
    applied directly under the amending Regulations. -/
def annexXVCount : Nat := 32

theorem activated_by_implementing_acts :
    ([MediaAct.ir2023_180, .ir2023_722, .ir2024_1776, .ir2025_701].map MediaAct.outlets).sum
      = 18 := rfl

/-- Art. 2f(1): broadcasting content of an outlet activated by `a` is prohibited on `d`. -/
def broadcastProhibited (a : MediaAct) (d : Date) : Bool := decide (a.appliesFrom ≤ d)

/-- Art. 2f(1a): the five mirror criteria. -/
structure MirrorCriteria where
  identicalContent : Bool := false
  brandingContinuity : Bool := false
  overlappingControl : Bool := false
  userRedirection : Bool := false
  technicalContinuity : Bool := false

/-- Art. 2f(1a): a mirror entity meets at least two criteria. -/
def MirrorCriteria.isMirror (m : MirrorCriteria) : Bool :=
  decide (2 ≤ [m.identicalContent, m.brandingContinuity, m.overlappingControl,
    m.userRedirection, m.technicalContinuity].countP id)

/-- Art. 2f(1a): one criterion alone does not make a mirror. -/
theorem one_criterion_not_mirror : MirrorCriteria.isMirror { identicalContent := true } = false :=
  rfl

/-! ## Duties: no-Russia clause, due diligence, best efforts, information -/

/-- Art. 12g(1): goods for which a no-Russia clause is required. -/
inductive ClauseGoods where
  /-- Annexes XI, XX, XXXV, firearms of Annex I to Regulation 258/2012. -/
  | aviationFuelArms
  /-- Common high priority items, Annex XL. -/
  | chpi
  /-- The Annex XL machine tools of Art. 12g(2)(a) (CN 8457 10, 8458 11, 8458 91, 8459 61,
      8466 93). -/
  | chpiMachineTools
  deriving DecidableEq, Repr

/-- A contract with a third-country counterpart, for Art. 12g. -/
structure ClauseContract where
  goods : ClauseGoods
  concluded : Date
  executed : Date
  /-- Expiry date of the contract. -/
  expiry : Option Date := none
  /-- The counterpart is in a partner country of Annex VIII. -/
  partnerCountry : Bool := false
  /-- Art. 12g(2a): public contract with a third-country public authority or international
      organisation. -/
  publicContract : Bool := false

/-- Art. 12g(1): from 20 March 2024. -/
def clauseStart : Date := ⟨2024, 3, 20⟩

/-- Art. 12g(1), (2), (2a): a contractual prohibition of re-export to Russia is required.
    Assumption: Art. 12g(2)(a), as consolidated, exempts the execution of contracts on the
    machine tools without a date. -/
def noRussiaClauseRequired (c : ClauseContract) : Bool :=
  let legacy := decide (c.concluded < ⟨2023, 12, 19⟩) && decide (c.executed < ⟨2025, 1, 1⟩)
    && (match c.expiry with | some e => decide (c.executed ≤ e) | none => true)
  decide (clauseStart ≤ c.executed) && !c.partnerCountry && !c.publicContract
    && c.goods != .chpiMachineTools && !legacy

/-- Art. 12g(1): exports to partner countries (Annex VIII) need no clause. -/
theorem partner_no_clause (c : ClauseContract) (h : c.partnerCountry = true) :
    noRussiaClauseRequired c = false := by simp [noRussiaClauseRequired, h]

/-- Art. 12g(2b): a public contract benefiting from Art. 12g(2a) is reported within two
    weeks of its conclusion. -/
def publicContractReportDeadline (hol : List Date) (concluded : Date) : Nat :=
  periodEnd hol concluded (.weeks 2)

/-- Art. 12ga: IP transfers for Annex XL items need a clause from 26 December 2024, except
    for contracts concluded before 25 June 2024 executed until 26 June 2025 or expiry,
    whichever is earlier. -/
def ipClauseRequired (concluded executed : Date) (expiry : Option Date) : Bool :=
  let legacy := decide (concluded < ⟨2024, 6, 25⟩) && decide (executed ≤ ⟨2025, 6, 26⟩)
    && (match expiry with | some e => decide (executed ≤ e) | none => true)
  decide ((⟨2024, 12, 26⟩ : Date) ≤ executed) && !legacy

/-- Art. 12gb(1), (1a), (2): risk assessment and controls are required for sellers of Annex
    XL items (from 26 December 2024) or Annex XLVIII goods (from 26 May 2025), unless they
    sell only within the Union or to partner countries. -/
def dueDiligenceRequired (annexXL annexXLVIII onlyUnionOrPartners : Bool) (d : Date) : Bool :=
  !onlyUnionOrPartners &&
    ((annexXL && decide ((⟨2024, 12, 26⟩ : Date) ≤ d))
      || (annexXLVIII && decide ((⟨2025, 5, 26⟩ : Date) ≤ d)))

/-- Art. 12gb(3), (4) and Art. 8a: duties towards owned or controlled non-Union entities; the
    duty under Art. 12gb(3) lapses where control cannot be exercised for reasons not caused by
    the parent. -/
def subsidiaryDutyApplies (ownsOrControls lostControlNotOwnFault : Bool) : Bool :=
  ownsOrControls && !lostControlNotOwnFault

/-- Art. 6b(1)(a): information is supplied within two weeks of acquiring it. -/
def informationDeadline (hol : List Date) (acquired : Date) : Nat :=
  periodEnd hol acquired (.weeks 2)

/-- Art. 6b(2): the Member State transmits it to the Commission within one month. -/
def memberStateTransmissionDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 1)

/-! ## No claims (Art. 11), liability (Art. 10), circumvention (Art. 12) -/

/-- Art. 11(1)(a) to (d): the claimants whose claims shall not be satisfied. -/
inductive Claimant where
  /-- (a) listed entities, or non-Union entities more than 50 % owned by them. -/
  | listed
  /-- (b) any other Russian person, entity or body. -/
  | russian
  /-- (c) persons acting through or on behalf of (a) or (b). -/
  | onBehalf
  /-- (d) non-partner third-country sellers of prohibited goods to (a) to (c) or for use in
      Russia. -/
  | thirdCountrySeller
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 11(1), (4): the claim may be satisfied. The divestment derogation of Art. 11(4) is
    only for Russian claimants (point (b)) and until 31 December 2027. -/
def claimSatisfiable (c : Claimant) (affected : Bool) (divestmentAuthorised : Bool)
    (d : Date) : Bool :=
  !affected || c == .other
    || (c == .russian && divestmentAuthorised && decide (d ≤ divestmentEnd))

/-- Art. 11(4): a listed claimant can never be paid under the divestment derogation. -/
theorem listed_never_paid (d : Date) : claimSatisfiable .listed true true d = false := rfl

/-- Art. 10: no liability without knowledge or reasonable cause to suspect (same wording as
    Art. 10(2) of Regulation 269/2014). -/
def liable (knew reasonableCause : Bool) : Bool := Reg269.liableForAction knew reasonableCause

/-- Art. 12: circumvention, including dolus eventualis (same wording as Art. 9(1) of
    Regulation 269/2014). -/
def circumvents (p : Reg269.Participation) : Bool := Reg269.circumvents p

/-! ## Commission Implementing Regulation 2024/1673 -/

/-- The first working day after `d`. -/
def firstWorkingDayAfter (hol : List Date) (d : Date) : Nat := nextWorkingDay hol (d.toDays + 1)

/-- Art. 4(1): interim report for January to June due the first working day after 25 July of
    the same year; for July to December, after 25 March of the following year. -/
def interimReportDue (hol : List Date) (year : Nat) (firstHalf : Bool) : Nat :=
  if firstHalf then firstWorkingDayAfter hol ⟨year, 7, 25⟩
  else firstWorkingDayAfter hol ⟨year + 1, 3, 25⟩

/-- Art. 4(1): the first interim report (January to June 2024) was due the first working day
    after 19 July 2024. -/
def firstInterimReportDue (hol : List Date) : Nat := firstWorkingDayAfter hol ⟨2024, 7, 19⟩

/-- Art. 4(4): quarterly forecast due the first working day after the 25th day of the month
    following the quarter (`q` = 1 to 4). -/
def forecastDue (hol : List Date) (year q : Nat) : Nat :=
  if q = 4 then firstWorkingDayAfter hol ⟨year + 1, 1, 25⟩
  else firstWorkingDayAfter hol ⟨year, 3 * q + 1, 25⟩

/-- Art. 5(1): audited annual statements for year n by 31 May of year n + 1. -/
def auditedStatementsDue (year : Nat) : Date := ⟨year + 1, 5, 31⟩

/-- Art. 5a(11) of Regulation 833/2014: retained amounts reported by 30 June. -/
def retainedReportDue (year : Nat) : Date := ⟨year + 1, 6, 30⟩

/-- Art. 7: payment within 5 working days from the date of the call. -/
def paymentDue (hol : List Date) (called : Date) : Nat := addWorkingDays hol called.toDays 5

/-- Art. 8(2) to (4): the adjustment of the next payment after reconciliation; positive means
    added, the next payment after netting never falls below zero (Art. 8(3)). -/
def nextPaymentAfterReconciliation (nextCents definitiveCents paidCents : Nat) : Nat :=
  if definitiveCents ≤ paidCents then nextCents - (paidCents - definitiveCents)
  else nextCents + (definitiveCents - paidCents)

/-- Art. 3(5): records kept for five years after the final approval of the accounts. -/
def recordsKeptUntil (approved : Date) : Date := approved.addMonths 60

/-- Art. 8(4): an underpayment is added in full. -/
theorem reconciliation_underpaid (n d p : Nat) (h : p < d) :
    nextPaymentAfterReconciliation n d p = n + (d - p) := by
  simp [nextPaymentAfterReconciliation, Nat.not_le.mpr h]

/-- Art. 7: payment is due at least five calendar days after the call. -/
theorem payment_after_five_days (hol : List Date) (c : Date) :
    c.toDays + 5 ≤ paymentDue hol c := le_addWorkingDays hol _ 5

/-! ### Art. 14 of 32014R0833: entry into force -/

/-- Art. 14 of 32014R0833: publication in the Official Journal on 31 July 2014. -/
def art14Publication : EuLaw.Time.Date := ⟨2014, 7, 31⟩

/-- Art. 14 of 32014R0833: entry into force on the day following its publication, that is 1 August 2014. -/
def art14EntryIntoForce : EuLaw.Time.Date := ⟨2014, 8, 1⟩

end EuLaw.Sanctions.Russia833

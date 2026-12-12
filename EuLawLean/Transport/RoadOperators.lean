import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Competition.MergerProcedure
import EuLawLean.Social.DrivingTime

/-!
# Regulation (EC) No 1071/2009: admission to the occupation of road transport operator

Source: Regulation (EC) No 1071/2009 of the European Parliament and of the Council of
21 October 2009 establishing common rules concerning the conditions to be complied with to pursue
the occupation of road transport operator and repealing Council Directive 96/26/EC,
OJ L 300, 14.11.2009, p. 51, ELI <http://data.europa.eu/eli/reg/2009/1071/oj>, CELEX 32009R1071.

Version used: the consolidated text 02009R1071-20220221, retrieved from CELLAR, which includes
Commission Regulation (EU) No 613/2012 (Annex III), Council Regulation (EU) No 517/2013
(Croatian accession) and Regulation (EU) 2020/1055 (Mobility Package I), applicable from
21 February 2022 (Art. 4 of Regulation 2020/1055, read on CELLAR in its OJ text). CELLAR records
no later amending act.

Case law: by its judgment of 4 October 2024 in Joined Cases C-541/20 to C-555/20 (Grand
Chamber; actions of Lithuania, Bulgaria, Romania, Cyprus, Hungary, Malta and Poland against the
Parliament and the Council), operative part points 2, 5, 7, 9, 11, 12 and 14 (Cases C-542/20,
C-545/20, C-547/20, C-549/20, C-551/20, C-552/20 and C-554/20; read on CELLAR, CELEX
62020CJ0541), the Court of Justice annulled point 3 of Article 1 of Regulation 2020/1055 "in so
far as it inserts paragraph 1(b) in Article 5" of this Regulation, dismissed the remainder of the
actions, and did not maintain the effects of the annulled provision. Art. 5(1)(b) (return of vehicles to an operational centre at least within
eight weeks) is therefore no longer part of the establishment requirement; the consolidated text
of 2022 still prints it. It is kept below only as a documented, annulled rule
(`annulledReturnRule`), and `establishmentMet` is proved independent of it.

## Checked figures and rules

* Art. 1(4): exclusions: haulage solely with vehicles up to 3.5 t in national transport only
  (point (a)); haulage solely with vehicles up to 2.5 t (point (aa)); non-commercial passenger
  services or another main occupation (point (b)); vehicles of at most 40 km/h (point (c)); all
  "unless otherwise provided for in national law". Art. 1(5): national exemption for minor impact.
* Art. 3(1): four requirements: effective and stable establishment, good repute, appropriate
  financial standing, requisite professional competence.
* Art. 4(1): internal transport manager (effective and continuous management, genuine link,
  residence in the Union). Art. 4(2)(c): an external manager may manage up to four undertakings
  with a combined fleet of at most 50 vehicles; Member States may lower both. Art. 4(3).
* Art. 5(1): establishment conditions (a) and (c) to (g); Art. 5(1)(b): eight weeks, annulled.
* Art. 6(1): seven national fields (point (a)) and thirteen Union fields (point (b)).
  Art. 6(2): most serious infringements (Annex IV) lead to loss of good repute unless the
  competent authority finds that loss disproportionate. Art. 6(3): rehabilitation.
* Annex IV: point 1(a), 6-day or fortnightly driving time exceeded by 25 % or more; point 1(b),
  daily driving time exceeded by 50 % or more; point 7, overload of 20 % or more above 12 t and
  25 % or more up to 12 t; points 2 to 6 as categories.
* Art. 7(1): EUR 9 000 for the first motor vehicle, EUR 5 000 for each additional vehicle over
  3.5 t, EUR 900 for each additional vehicle over 2.5 t up to 3.5 t; hauliers using solely
  vehicles over 2.5 t up to 3.5 t: EUR 1 800 for the first and EUR 900 for each additional
  vehicle; Member States may require the heavy-vehicle amounts for them. Art. 7(2), (2a):
  certificates instead of accounts.
* Art. 8(2): normal residence of at least 185 days per calendar year. Art. 8(5): three-year
  intervals; Art. 8(6): five years. Annex I, Part I: subjects A to H.
* Art. 9: exemption after ten years of continuous management before 4 December 2009, or, for
  undertakings operating only vehicles up to 3.5 t, before 20 August 2020.
* Art. 11(3): three months from receipt of all documents, extendable by one month.
  Art. 11(5): changes notified within 28 days or less.
* Art. 13(1): rectification time limits of at most six months, plus three months on the death or
  physical incapacity of the transport manager.
* Art. 14(1): no rehabilitation earlier than one year from the loss of good repute and not before
  three months of training or an exam. Art. 14(2): certificate invalid meanwhile.
* Art. 16(2): register data (a) to (i), points (a) to (d) public; requested data within five
  working days. Art. 16(3): data kept for 2 years after expiry of a suspension or withdrawal.
* Art. 18(5) to (7): 30 working days, 10 working days. Art. 19(4): documents of good repute not
  accepted more than 3 months after issue.
* Art. 23: compliance by 4 December 2011; light international haulage exempt until 20 May 2022.
  Art. 30: entry into force on the 20th day after publication (4 December 2009), application
  from 4 December 2011.

## Not modelled

Art. 1(3) (outermost regions), Art. 2 beyond the occupations used, Art. 5(2) beyond a Boolean
input, the national conditions of good repute (Art. 6(1) first subparagraph), the implementing
acts of Art. 6(2a), Art. 7(1a) and (3), the content of the examination (Annex I, Part II),
Annexes II and III (certificate), Arts. 10, 12, 15, 17, 20 to 22, 24a to 29 (authorities, checks,
appeals, data protection, mutual recognition, penalties, procedure, reporting, repeal).

## Units

Masses in kilograms, driving times in minutes, amounts in euro cents.

## Assumptions

1. Art. 1(4): the mass test is applied to the heaviest vehicle or combination used
   (`maxMassKg`), since the exclusions require that the undertaking operate "solely" with
   vehicles under the limit.
2. Art. 23, second paragraph: the OJ text of Regulation 2020/1055 (Art. 1(14)) reads "By way of
   derogation from Article 1(2), 21 May 2022 road haulage undertakings ... shall be exempt"; a
   word is missing. It is read as "until 20 May 2022" inclusive, consistently with Art. 1(5)(c)
   and (ca) of Regulation 1072/2009 as amended by the same act ("until 20 May 2022", "from
   21 May 2022"). From 21 May 2022 such undertakings are fully subject to this Regulation, with
   the lower amounts of Art. 7(1) and the option of Art. 9, second paragraph.
3. Art. 7(1): in a mixed fleet the first motor vehicle is counted as a vehicle over 3.5 t (the
   reading most favourable to the undertaking, which also makes the amount monotone).
   Vehicles of 2.5 t or less carry no amount; a passenger operator whose vehicles all weigh
   at most 3.5 t pays EUR 9 000 for the first vehicle and EUR 900 for each additional one.
   A combination is classed by its permissible laden mass (recital 14 of Regulation 2020/1055).
4. Art. 7(1), third subparagraph: read with recital 15 of Regulation 2020/1055, the option makes a
   haulier's vehicles over 2.5 t up to 3.5 t count as vehicles over 3.5 t (EUR 9 000 for the
   first, EUR 5 000 for each additional vehicle).
5. Annex IV, point 1(b): the base is the daily limit applicable that day, 9 hours or 10 hours on
   an extended day (`DrivingTime.dailyDrivingLimit`, `extendedDailyDrivingLimit`); the
   "6-day" limit is the weekly limit of 56 hours of Regulation 561/2006.
6. Art. 9: "the period of 10 years before" a date is the ten years ending the day before it.
7. Art. 14(1): "one year from the date of the loss" ends on the anniversary computed with
   `Date.addMonths 12`; rehabilitation may take effect from that day.
8. Art. 16(3) and Art. 19(4): years and months are computed with `Date.addMonths`; working-day
   periods follow Reg 1182/71 with the `addWorkingDays` of `Competition.MergerProcedure`.
9. Qualitative conditions (Art. 4(1)(a) to (c), Art. 4(2)(a), (b), (d), Art. 5(1), Art. 6)
   are Boolean inputs.
-/

namespace EuLaw.Transport.RoadOperators

open EuLaw.Time

/-! ## Dates (Arts. 23 and 30) -/

/-- Art. 30: publication in OJ L 300 of 14 November 2009. -/
def published : Date := ⟨2009, 11, 14⟩

/-- Art. 30, first paragraph: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := ⟨2009, 12, 4⟩

/-- Art. 30: the 20th day rule of Regulation 216/2013's helper gives 4 December 2009. -/
theorem entryIntoForce_eq :
    Institutions.OfficialJournal.entryIntoForce published none = entryIntoForce := by
  decide

/-- Art. 30, second paragraph: application from 4 December 2011; Art. 23, first paragraph:
    undertakings authorised before 4 December 2009 comply by the same date. -/
def applicationDate : Date := ⟨2011, 12, 4⟩

/-- Art. 4 of Regulation 2020/1055: its amendments apply from 21 February 2022. -/
def mobilityPackageDate : Date := ⟨2022, 2, 21⟩

/-- Art. 23, second paragraph: light international haulage is covered from 21 May 2022
    (Assumption 2). -/
def lightInternationalFrom : Date := ⟨2022, 5, 21⟩

/-! ## Scope (Arts. 1, 2 and 23) -/

/-- Art. 2(1) to (3): the two occupations of road transport operator. -/
inductive Occupation where
  /-- Art. 2(1): carriage of goods for hire or reward. -/
  | haulage
  /-- Art. 2(2): passenger services with vehicles for more than nine persons. -/
  | passenger
  deriving DecidableEq, Repr

/-- Art. 1(4) and (5) inputs: an undertaking and the vehicles it uses. -/
structure Undertaking where
  /-- Art. 2(3): occupation. -/
  occupation : Occupation
  /-- Art. 1(2): established in the Union. -/
  establishedInUnion : Bool := true
  /-- Art. 1(4)(a), (aa): permissible laden mass of the heaviest vehicle or combination, kg. -/
  maxMassKg : Nat
  /-- Art. 1(4)(a), Art. 23: engaged in international transport operations. -/
  international : Bool
  /-- Art. 1(4)(b): passenger services exclusively for non-commercial purposes. -/
  nonCommercial : Bool := false
  /-- Art. 1(4)(b): a main occupation other than road passenger transport operator. -/
  otherMainOccupation : Bool := false
  /-- Art. 1(4)(c): all vehicles have a maximum authorised speed of at most 40 km/h. -/
  slowVehiclesOnly : Bool := false
  /-- Art. 1(4) and Art. 23: national law applies the Regulation despite an exclusion. -/
  nationalLawIncludes : Bool := false
  /-- Art. 1(5): exempted by the Member State for minor impact (national transport only). -/
  nationalMinorImpactExemption : Bool := false
  deriving Repr

/-- Art. 1(4)(a), (aa), (b), (c) and Art. 23, second paragraph: the exclusions on a date. -/
def excluded (u : Undertaking) (d : Date) : Bool :=
  match u.occupation with
  | .haulage =>
    (u.maxMassKg ≤ 3500 && !u.international)
      || u.maxMassKg ≤ 2500
      || (u.maxMassKg ≤ 3500 && u.international && decide (d < lightInternationalFrom))
      || u.slowVehiclesOnly
  | .passenger => u.nonCommercial || u.otherMainOccupation || u.slowVehiclesOnly

/-- Art. 1(2), (4) and (5), Art. 23: the Regulation applies to the undertaking on date `d`. -/
def inScope (u : Undertaking) (d : Date) : Bool :=
  u.establishedInUnion && (!excluded u d || u.nationalLawIncludes)
    && !(u.nationalMinorImpactExemption && !u.international)

/-- Art. 1(4)(aa), Art. 23: from 21 May 2022 an international haulier using vehicles over
    2.5 t up to 3.5 t is covered. -/
theorem light_international_inScope (u : Undertaking) (d : Date)
    (hop : u.occupation = .haulage) (hest : u.establishedInUnion = true)
    (hm : 2500 < u.maxMassKg) (hi : u.international = true) (hs : u.slowVehiclesOnly = false)
    (hd : lightInternationalFrom ≤ d) : inScope u d = true := by
  have hlt : ¬ d < lightInternationalFrom := fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h hd)
  have h1 : ¬ u.maxMassKg ≤ 2500 := by omega
  simp [inScope, excluded, hop, hest, hi, hs, hlt, h1]

/-- Art. 23, second paragraph: before 21 May 2022 the same undertaking is outside the Regulation
    unless national law provides otherwise. -/
theorem light_international_before (u : Undertaking) (d : Date)
    (hop : u.occupation = .haulage) (hm : u.maxMassKg ≤ 3500) (hi : u.international = true)
    (hn : u.nationalLawIncludes = false) (hd : d < lightInternationalFrom) :
    inScope u d = false := by
  simp [inScope, excluded, hop, hm, hi, hn, hd]

/-- Art. 1(2) and (4): a haulier with a vehicle over 3.5 t is covered on every date (absent
    slow vehicles and the Art. 1(5) exemption). -/
theorem heavy_inScope (u : Undertaking) (d : Date)
    (hop : u.occupation = .haulage) (hest : u.establishedInUnion = true)
    (hm : 3500 < u.maxMassKg) (hs : u.slowVehiclesOnly = false)
    (hx : u.nationalMinorImpactExemption = false) : inScope u d = true := by
  have h1 : ¬ u.maxMassKg ≤ 3500 := by omega
  have h2 : ¬ u.maxMassKg ≤ 2500 := by omega
  simp [inScope, excluded, hop, hest, hs, hx, h1, h2]

/-- Art. 23: the scope only widens over time. -/
theorem inScope_mono (u : Undertaking) {d d' : Date} (h : d ≤ d') (hs : inScope u d = true) :
    inScope u d' = true := by
  have key : decide (d' < lightInternationalFrom) = true →
      decide (d < lightInternationalFrom) = true := by
    simp only [decide_eq_true_eq]; exact fun h' => Nat.lt_of_le_of_lt h h'
  have hex : excluded u d' = true → excluded u d = true := by
    unfold excluded
    split
    · revert key
      generalize decide (d' < lightInternationalFrom) = a
      generalize decide (d < lightInternationalFrom) = b
      generalize decide (u.maxMassKg ≤ 3500) = p
      generalize decide (u.maxMassKg ≤ 2500) = q
      generalize u.international = i
      generalize u.slowVehiclesOnly = s
      cases a <;> cases b <;> cases p <;> cases q <;> cases i <;> cases s <;> decide
    · exact id
  unfold inScope at *
  revert hs hex
  generalize excluded u d = x
  generalize excluded u d' = y
  generalize u.establishedInUnion = a
  generalize u.nationalLawIncludes = b
  generalize u.nationalMinorImpactExemption = c
  generalize u.international = i
  cases x <;> cases y <;> cases a <;> cases b <;> cases c <;> cases i <;> decide

/-! ## Art. 3: the four requirements; Art. 11(1): authorisation -/

/-- Art. 3(1)(a) to (d): the four requirements. -/
structure Requirements where
  /-- Art. 3(1)(a): effective and stable establishment in a Member State. -/
  establishment : Bool
  /-- Art. 3(1)(b): good repute. -/
  goodRepute : Bool
  /-- Art. 3(1)(c): appropriate financial standing. -/
  financialStanding : Bool
  /-- Art. 3(1)(d): requisite professional competence. -/
  professionalCompetence : Bool
  deriving Repr

/-- Art. 3(1): all four requirements are met. -/
def Requirements.met (r : Requirements) : Bool :=
  r.establishment && r.goodRepute && r.financialStanding && r.professionalCompetence

/-- Art. 11(1): an undertaking complying with Art. 3 shall, upon application, be authorised. -/
def mustAuthorise (r : Requirements) : Bool := r.met

/-- Art. 3(1) and Art. 13(3): failing any one requirement is enough to refuse or withdraw. -/
theorem not_met_of_no_repute (r : Requirements) (h : r.goodRepute = false) :
    r.met = false := by
  simp [Requirements.met, h]

/-! ## Art. 5: establishment -/

/-- Art. 5(1): the establishment conditions; point (b) is kept for the record only. -/
structure Establishment where
  /-- Art. 5(1)(a): premises with access to the originals of core business documents. -/
  premises : Bool
  /-- Art. 5(1)(b): vehicles return to an operational centre within eight weeks (annulled by
      the Court in C-541/20 to C-555/20). -/
  vehiclesReturn : Bool
  /-- Art. 5(1)(c): registered on the register of commercial companies where required. -/
  registered : Bool
  /-- Art. 5(1)(d): subject to tax on revenues, VAT number where required. -/
  taxed : Bool
  /-- Art. 5(1)(e): once authorised, at least one vehicle registered in that Member State. -/
  vehicles : Bool
  /-- Art. 5(1)(f): administrative, commercial and operational activity conducted there. -/
  conductsActivity : Bool
  /-- Art. 5(1)(g): vehicles and drivers proportionate to the volume of operations. -/
  proportionateResources : Bool
  /-- Art. 5(2): additional national requirements (staff, infrastructure, office) met. -/
  nationalExtras : Bool := true
  deriving Repr

/-- Art. 5(1)(a), (c) to (g) and Art. 5(2): the establishment requirement of Art. 3(1)(a). -/
def establishmentMet (e : Establishment) : Bool :=
  e.premises && e.registered && e.taxed && e.vehicles && e.conductsActivity
    && e.proportionateResources && e.nationalExtras

/-- Art. 5(1)(b) after C-541/20 to C-555/20: the return rule does not affect establishment. -/
theorem establishment_independent_of_return (e : Establishment) (b : Bool) :
    establishmentMet { e with vehiclesReturn := b } = establishmentMet e := rfl

/-- Art. 5(1)(b) as printed (annulled): a vehicle that left the Member State of establishment on
    `left` returned on `returned` at the latest eight weeks after. -/
def annulledReturnRule (left returned : Date) : Bool :=
  returned.toDays ≤ Reg1182_71.Period.lastDay left (.weeks 8)

/-! ## Art. 6 and Annex IV: good repute -/

/-- Art. 6(1), third subparagraph, point (a): fields of national rules. -/
inductive NationalField where
  | commercialLaw | insolvencyLaw | payAndEmployment | roadTraffic | professionalLiability
  | traffickingHumansOrDrugs | taxLaw
  deriving DecidableEq, Repr

/-- Art. 6(1)(a): the seven national fields. -/
def nationalFields : List NationalField :=
  [.commercialLaw, .insolvencyLaw, .payAndEmployment, .roadTraffic, .professionalLiability,
   .traffickingHumansOrDrugs, .taxLaw]

/-- Art. 6(1), third subparagraph, point (b): fields of Union rules. -/
inductive UnionField where
  | drivingAndWorkingTime | weightsAndDimensions | driverQualification | roadworthiness
  | marketAccess | dangerousGoods | speedLimiters | drivingLicences | admissionToOccupation
  | animalTransport | postingOfWorkers | applicableLaw | cabotage
  deriving DecidableEq, Repr

/-- Art. 6(1)(b): the thirteen Union fields (points (i) to (xiii)). -/
def unionFields : List UnionField :=
  [.drivingAndWorkingTime, .weightsAndDimensions, .driverQualification, .roadworthiness,
   .marketAccess, .dangerousGoods, .speedLimiters, .drivingLicences, .admissionToOccupation,
   .animalTransport, .postingOfWorkers, .applicableLaw, .cabotage]

/-- Art. 6(1): seven national and thirteen Union fields. -/
theorem fields_count : nationalFields.length = 7 ∧ unionFields.length = 13 := by decide

/-- Annex IV: the most serious infringements (points 1 to 7). -/
inductive MostSerious where
  /-- Annex IV, point 1: driving time overrun. -/
  | drivingTime
  /-- Annex IV, point 2: no tachograph or speed limiter, or a fraudulent device or record. -/
  | tachographOrLimiter
  /-- Annex IV, point 3: no roadworthiness certificate or very serious deficiency. -/
  | roadworthiness
  /-- Annex IV, point 4: dangerous goods endangering lives or the environment. -/
  | dangerousGoods
  /-- Annex IV, point 5: no driving licence or no Community licence. -/
  | noLicence
  /-- Annex IV, point 6: falsified or borrowed driver card. -/
  | driverCard
  /-- Annex IV, point 7: overload. -/
  | overload
  deriving DecidableEq, Repr

/-- Annex IV, point 1(a): weekly (6-day) driving time exceeded by 25 % or more. -/
def weeklyOverrun (drivenMin : Nat) : Bool :=
  drivenMin * 100 ≥ Social.DrivingTime.weeklyDrivingLimit * 125

/-- Annex IV, point 1(a): fortnightly driving time exceeded by 25 % or more. -/
def fortnightlyOverrun (drivenMin : Nat) : Bool :=
  drivenMin * 100 ≥ Social.DrivingTime.fortnightlyDrivingLimit * 125

/-- Annex IV, point 1(b): daily driving time exceeded by 50 % or more; `limitMin` is the daily
    limit applicable that day (Assumption 5). -/
def dailyOverrun (limitMin drivenMin : Nat) : Bool :=
  drivenMin * 100 ≥ limitMin * 150

/-- Annex IV, point 1(a): 70 hours in a week is the threshold. -/
theorem weeklyOverrun_iff (m : Nat) : weeklyOverrun m = true ↔ 4200 ≤ m := by
  simp [weeklyOverrun, Social.DrivingTime.weeklyDrivingLimit]; omega

/-- Annex IV, point 1(b): on a normal day 13 hours 30 minutes is the threshold. -/
theorem dailyOverrun_nine_iff (m : Nat) :
    dailyOverrun Social.DrivingTime.dailyDrivingLimit m = true ↔ 810 ≤ m := by
  simp [dailyOverrun, Social.DrivingTime.dailyDrivingLimit]; omega

/-- Annex IV, point 7: overload of 20 % or more above 12 t, 25 % or more up to 12 t. -/
def overloadMostSerious (permissibleKg actualKg : Nat) : Bool :=
  if permissibleKg > 12000 then actualKg * 100 ≥ permissibleKg * 120
  else actualKg * 100 ≥ permissibleKg * 125

/-- Annex IV, point 7: a most serious overload is an actual overload. -/
theorem overloadMostSerious_over (p a : Nat) (hp : 0 < p) (h : overloadMostSerious p a = true) :
    p < a := by
  unfold overloadMostSerious at h
  split at h <;> simp at h <;> omega

/-- Art. 6(2): after a conviction for a serious criminal offence or a penalty for a most serious
    infringement, the undertaking keeps its good repute only if the competent authority finds the
    loss disproportionate. -/
def reputeAfterProcedure (mostSeriousOrCriminal disproportionate : Bool) : Bool :=
  !mostSeriousOrCriminal || disproportionate

/-- Art. 6(2), last subparagraph: without a finding of disproportionality the repute is lost. -/
theorem repute_lost : reputeAfterProcedure true false = false := rfl

/-- Art. 6(2): the procedure only bites on Annex IV infringements and criminal convictions. -/
theorem repute_kept_without_infringement (d : Bool) : reputeAfterProcedure false d = true := rfl

/-! ## Art. 7: financial standing -/

/-- Art. 7(1): fleet by permissible laden mass (vehicles or combinations). -/
structure Fleet where
  /-- Art. 7(1)(b): vehicles over 3.5 t. -/
  heavy : Nat
  /-- Art. 7(1)(c): vehicles over 2.5 t up to 3.5 t. -/
  light : Nat
  deriving DecidableEq, Repr

/-- Art. 7(1), first subparagraph: EUR 9 000 for the first vehicle (a heavy one if any,
    Assumption 3), EUR 5 000 for each additional heavy and EUR 900 for each additional light
    vehicle; in cents. -/
def mixedAmount (h l : Nat) : Nat :=
  if h = 0 then (if l = 0 then 0 else 900000 + 90000 * (l - 1))
  else 900000 + 500000 * (h - 1) + 90000 * l

/-- Art. 7(1), second subparagraph: hauliers using solely light vehicles, EUR 1 800 for the first
    and EUR 900 for each additional vehicle; in cents. -/
def lightHaulierAmount (l : Nat) : Nat :=
  if l = 0 then 0 else 180000 + 90000 * (l - 1)

/-- Art. 7(1): minimum capital and reserves in cents. `heavyAmountsForLight` is the option of the
    third subparagraph (Assumption 4). -/
def requiredCapital (op : Occupation) (f : Fleet) (heavyAmountsForLight : Bool := false) : Nat :=
  match op, heavyAmountsForLight with
  | .passenger, _ => mixedAmount f.heavy f.light
  | .haulage, false => if f.heavy = 0 then lightHaulierAmount f.light else mixedAmount f.heavy f.light
  | .haulage, true => mixedAmount (f.heavy + f.light) 0

/-- Art. 7(1): financial standing is met when capital and reserves reach the required amount. -/
def financialStandingMet (op : Occupation) (f : Fleet) (capitalCents : Nat)
    (heavyAmountsForLight : Bool := false) : Bool :=
  requiredCapital op f heavyAmountsForLight ≤ capitalCents

/-- Art. 7(2) and (2a): a guarantee or certificate covering the amounts of Art. 7(1) may replace
    the annual accounts; the threshold is the same. -/
def certificateSuffices (op : Occupation) (f : Fleet) (guaranteedCents : Nat)
    (heavyAmountsForLight : Bool := false) : Bool :=
  requiredCapital op f heavyAmountsForLight ≤ guaranteedCents

/-- Helper for Art. 7(1): `mixedAmount` is monotone in both counts. -/
theorem mixedAmount_mono {h h' l l' : Nat} (hh : h ≤ h') (hl : l ≤ l') :
    mixedAmount h l ≤ mixedAmount h' l' := by
  unfold mixedAmount
  repeat' split
  all_goals omega

/-- Art. 7(1): the required capital is monotone in the fleet. -/
theorem requiredCapital_mono (op : Occupation) (b : Bool) {f g : Fleet}
    (hh : f.heavy ≤ g.heavy) (hl : f.light ≤ g.light) :
    requiredCapital op f b ≤ requiredCapital op g b := by
  cases op <;> cases b <;> simp only [requiredCapital]
  · have := mixedAmount_mono (h := f.heavy) (h' := g.heavy) hh hl
    unfold lightHaulierAmount
    unfold mixedAmount at *
    repeat' split
    all_goals omega
  · exact mixedAmount_mono (by omega) (Nat.le_refl 0)
  · exact mixedAmount_mono hh hl
  · exact mixedAmount_mono hh hl

/-- Art. 7(1), third subparagraph: the national option never lowers the amount. -/
theorem option_raises (op : Occupation) (f : Fleet) :
    requiredCapital op f false ≤ requiredCapital op f true := by
  cases op <;> simp only [requiredCapital, Nat.le_refl]
  unfold lightHaulierAmount mixedAmount
  repeat' split
  all_goals omega

/-- Art. 7(1): a light-only haulier never needs more than a passenger operator with the same
    vehicles. -/
theorem lightHaulier_le_passenger (l : Nat) :
    requiredCapital .haulage ⟨0, l⟩ ≤ requiredCapital .passenger ⟨0, l⟩ := by
  simp only [requiredCapital, lightHaulierAmount, mixedAmount]
  repeat' split
  all_goals omega

/-- Art. 7(1)(b): once there is a heavy vehicle, each further heavy vehicle adds EUR 5 000. -/
theorem additional_heavy (h l : Nat) (hh : 1 ≤ h) :
    requiredCapital .haulage ⟨h + 1, l⟩ = requiredCapital .haulage ⟨h, l⟩ + 500000 := by
  simp only [requiredCapital, mixedAmount]
  repeat' split
  all_goals omega

/-- Art. 7(1), counterexample: the first heavy vehicle added to a light-only fleet costs
    EUR 8 100, not EUR 5 000, so the amount is not a function of fleet size alone. -/
theorem first_heavy_not_5000 :
    requiredCapital .haulage ⟨1, 1⟩ - requiredCapital .haulage ⟨0, 1⟩ = 810000 ∧
    requiredCapital .haulage ⟨0, 2⟩ ≠ requiredCapital .haulage ⟨1, 1⟩ := by decide

/-! ## Art. 4: transport manager -/

/-- Art. 4(1): an internal transport manager. -/
structure InternalManager where
  /-- Art. 4(1), Art. 3(1)(b): good repute. -/
  goodRepute : Bool
  /-- Art. 4(1), Art. 3(1)(d): professional competence. -/
  competent : Bool
  /-- Art. 4(1)(a): effective and continuous management. -/
  effectiveManagement : Bool
  /-- Art. 4(1)(b): genuine link (employee, director, owner, shareholder). -/
  genuineLink : Bool
  /-- Art. 4(1)(c): resident in the Union. -/
  residentInUnion : Bool
  deriving Repr

/-- Art. 4(1): the conditions for an internal transport manager. -/
def InternalManager.ok (m : InternalManager) : Bool :=
  m.goodRepute && m.competent && m.effectiveManagement && m.genuineLink && m.residentInUnion

/-- Art. 4(2)(c): national limits for external managers (at most four and 50 by default). -/
structure NationalLimits where
  /-- Art. 4(2)(c): number of undertakings. -/
  maxUndertakings : Nat := 4
  /-- Art. 4(2)(c): combined fleet. -/
  maxVehicles : Nat := 50
  deriving Repr

/-- Art. 4(2)(c): the Union ceiling, four undertakings and 50 vehicles. -/
def unionLimits : NationalLimits := {}

/-- Art. 4(2)(c): an external manager of `undertakings` undertakings with a combined fleet of
    `vehicles` is within the limits; a Member State may only lower them. -/
def externalWithinLimits (n : NationalLimits) (undertakings vehicles : Nat) : Bool :=
  undertakings ≤ min 4 n.maxUndertakings && vehicles ≤ min 50 n.maxVehicles

/-- Art. 4(2): an external manager (designated by contract). -/
structure ExternalManager where
  /-- Art. 4(2)(a): good repute, competence, residence, contractual entitlement. -/
  qualified : Bool
  /-- Art. 4(2)(b): contract specifying tasks and responsibilities. -/
  contractSpecifiesTasks : Bool
  /-- Art. 4(2)(c): undertakings managed. -/
  undertakings : Nat
  /-- Art. 4(2)(c): combined fleet of those undertakings. -/
  vehicles : Nat
  /-- Art. 4(2)(d): acts solely in the interests of the undertaking, independently of clients. -/
  independent : Bool
  /-- Art. 4(3): also designated as internal manager elsewhere. -/
  alsoInternal : Bool := false
  deriving Repr

/-- Art. 4(2) and (3): the external manager is acceptable; `combinationAllowed` is the Art. 4(3)
    national choice. -/
def ExternalManager.ok (n : NationalLimits) (m : ExternalManager)
    (combinationAllowed : Bool := true) : Bool :=
  m.qualified && m.contractSpecifiesTasks && externalWithinLimits n m.undertakings m.vehicles
    && m.independent && (!m.alsoInternal || combinationAllowed)

/-- Art. 4(2)(c): whatever the national limits, never more than four undertakings and 50 vehicles. -/
theorem external_union_bounds (n : NationalLimits) (u v : Nat)
    (h : externalWithinLimits n u v = true) : u ≤ 4 ∧ v ≤ 50 := by
  simp [externalWithinLimits] at h; omega

/-- Art. 4(2)(c): within stricter national limits implies within looser ones. -/
theorem external_mono {n n' : NationalLimits} (hu : n.maxUndertakings ≤ n'.maxUndertakings)
    (hv : n.maxVehicles ≤ n'.maxVehicles) (u v : Nat) (h : externalWithinLimits n u v = true) :
    externalWithinLimits n' u v = true := by
  simp [externalWithinLimits] at *; omega

/-- Art. 4(2)(c), counterexamples: four undertakings with 51 vehicles, or five with 10, exceed the
    limits; four with 50 do not. -/
theorem external_limits_examples :
    externalWithinLimits unionLimits 4 50 = true ∧ externalWithinLimits unionLimits 4 51 = false
      ∧ externalWithinLimits unionLimits 5 10 = false := by decide

/-! ## Arts. 8 and 9: professional competence -/

/-- Annex I, Part I: subjects A to H. -/
inductive AnnexISubject where
  | civilLaw | commercialLaw | socialLaw | fiscalLaw | businessManagement | marketAccess
  | technicalStandards | roadSafety
  deriving DecidableEq, Repr

/-- Annex I, Part I: the eight subjects. -/
def annexISubjects : List AnnexISubject :=
  [.civilLaw, .commercialLaw, .socialLaw, .fiscalLaw, .businessManagement, .marketAccess,
   .technicalStandards, .roadSafety]

/-- Art. 8(2): normal residence requires at least 185 days in each calendar year. -/
def normalResidence (daysInYear : Nat) (personalTies : Bool) : Bool :=
  daysInYear ≥ 185 && personalTies

/-- Art. 8(2): the examination is sat in the Member State of residence or of work. -/
def mayExamineIn {α : Type} [DecidableEq α] (exam residence work : α) : Bool :=
  exam = residence || exam = work

/-- Art. 8(6): retraining may be required after five years without managing an undertaking. -/
def retrainingMayBeRequired (yearsSinceManaging : Nat) : Bool := yearsSinceManaging ≥ 5

/-- Art. 9, first paragraph: reference date 4 December 2009. -/
def art9Reference : Date := ⟨2009, 12, 4⟩

/-- Art. 9, second paragraph: reference date 20 August 2020 for vehicles up to 3.5 t. -/
def art9LightReference : Date := ⟨2020, 8, 20⟩

/-- Art. 9: continuous management over the ten years before `ref` (Assumption 6): from at the
    latest ten years before `ref`, until at least the day before. -/
def managedTenYearsBefore (ref fromDate untilDate : Date) : Bool :=
  decide (fromDate.addMonths 120 ≤ ref) && decide (ref.toDays ≤ untilDate.toDays + 1)

/-- Art. 9: the Member State option to exempt from the examination. `lightOnly` is an
    undertaking operating only vehicles up to 3.5 t. -/
def art9Exempt (lightOnly : Bool) (fromDate untilDate : Date) : Bool :=
  managedTenYearsBefore art9Reference fromDate untilDate
    || (lightOnly && managedTenYearsBefore art9LightReference fromDate untilDate)

/-! ## Art. 11: examination of applications -/

/-- Art. 11(3): the examination ends within three months of receipt of all documents, four if
    extended in duly justified cases; Reg 1182/71 applies. -/
def examinationDeadline (hol : List Date) (complete : Date) (extended : Bool := false) : Date :=
  Reg1182_71.periodEndDate hol complete (.months (if extended then 4 else 3))

/-- Art. 11(5): changes are notified within the national period, at most 28 days. -/
def changeNotificationDeadline (hol : List Date) (change : Date) (nationalDays : Nat) : Date :=
  Reg1182_71.periodEndDate hol change (.days (min nationalDays 28))

/-! ## Art. 13: rectification -/

/-- Art. 13(1)(a) to (c): grounds for a rectification period. -/
inductive Rectification where
  /-- Art. 13(1)(a): replacement transport manager. -/
  | transportManager
  /-- Art. 13(1)(b): establishment. -/
  | establishment
  /-- Art. 13(1)(c): financial standing. -/
  | financialStanding
  deriving DecidableEq, Repr

/-- Art. 13(1): the maximum rectification period in months; the three-month extension applies
    on the death or physical incapacity of the transport manager. -/
def maxRectificationMonths : Rectification → Bool → Nat
  | .transportManager, true => 9
  | _, _ => 6

/-- Art. 13(1): never more than nine months. -/
theorem rectification_le_nine (r : Rectification) (b : Bool) : maxRectificationMonths r b ≤ 9 := by
  cases r <;> cases b <;> decide

/-! ## Art. 14: unfitness and rehabilitation of the transport manager -/

/-- Art. 14(1): rehabilitation not earlier than one year from the loss (Assumption 7). -/
def earliestRehabilitation (loss : Date) : Date := loss.addMonths 12

/-- Art. 14(1): rehabilitation on `on` needs one year elapsed and at least three months of
    training or a passed exam on Annex I, Part I. -/
def mayRehabilitate (loss on : Date) (trainingMonths : Nat) (examPassed : Bool) : Bool :=
  decide (earliestRehabilitation loss ≤ on) && (trainingMonths ≥ 3 || examPassed)

/-- Art. 14(1): once possible, rehabilitation stays possible later. -/
theorem mayRehabilitate_mono (loss : Date) {d d' : Date} (h : d ≤ d') (t : Nat) (e : Bool)
    (hr : mayRehabilitate loss d t e = true) : mayRehabilitate loss d' t e = true := by
  unfold mayRehabilitate at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨Nat.le_trans hr.1 h, hr.2⟩

/-- Art. 14(1): rehabilitation never precedes the loss of good repute. -/
theorem rehabilitation_after_loss {loss : Date} (hv : loss.Valid) {d : Date} (t : Nat) (e : Bool)
    (hr : mayRehabilitate loss d t e = true) : loss ≤ d := by
  unfold mayRehabilitate at hr
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hr
  exact Nat.le_trans (Date.toDays_le_addMonths hv 12) hr.1

/-- Art. 14(1): without training or exam, no rehabilitation however late. -/
theorem no_rehabilitation_without_training (loss d : Date) (t : Nat) (ht : t < 3) :
    mayRehabilitate loss d t false = false := by
  simp [mayRehabilitate]; intro _; omega

/-- Art. 14(2): the certificate of professional competence is valid only if the manager was not
    declared unfit or has since been rehabilitated. -/
def certificateValid (declaredUnfit rehabilitated : Bool) : Bool := !declaredUnfit || rehabilitated

/-! ## Arts. 16, 18 and 19: registers and cooperation -/

/-- Art. 16(2), first subparagraph: register data, points (a) to (i). -/
inductive RegisterItem where
  | nameAndForm | address | transportManagers | authorisation | seriousInfringements
  | unfitPersons | vehicleNumbers | staff | riskRating
  deriving DecidableEq, Repr

/-- Art. 16(2), second subparagraph: points (a) to (d) are publicly accessible. -/
def RegisterItem.isPublic : RegisterItem → Bool
  | .nameAndForm | .address | .transportManagers | .authorisation => true
  | _ => false

/-- Art. 16(2), third subparagraph: data in separate registers supplied within five working days
    of the request. -/
def registerRequestDeadline (hol : List Date) (request : Date) : Date :=
  Date.ofDays (Competition.MergerProcedure.addWorkingDays hol request.toDays 5)

/-- Art. 16(3): data of a suspended or withdrawn undertaking are removed two years after the
    expiry of the suspension or withdrawal. -/
def registerRemoval (expiry : Date) : Date := expiry.addMonths 24

/-- Art. 16(2)(e) and Art. 18(3): infringements recorded are those of the last two years. -/
def withinTwoYears (conviction today : Date) : Bool := decide (today ≤ conviction.addMonths 24)

/-- Art. 18(5): reply to a request within 30 working days. -/
def cooperationReplyDeadline (hol : List Date) (request : Date) : Date :=
  Date.ofDays (Competition.MergerProcedure.addWorkingDays hol request.toDays 30)

/-- Art. 18(6) and (7): insufficient reasoning or difficulty notified within 10 working days. -/
def cooperationObjectionDeadline (hol : List Date) (request : Date) : Date :=
  Date.ofDays (Competition.MergerProcedure.addWorkingDays hol request.toDays 10)

/-- Art. 19(4): a certificate of good repute is accepted only if produced within three months of
    its issue. -/
def reputeDocumentAccepted (issued produced : Date) : Bool :=
  decide (produced ≤ issued.addMonths 3)

/-! ## Non-vacuity -/

/-- Art. 1 and Art. 3: a Dutch haulier with five heavy and two light vehicles. -/
def witnessUndertaking : Undertaking :=
  { occupation := .haulage, maxMassKg := 40000, international := true }

/-- Art. 7(1): its fleet. -/
def witnessFleet : Fleet := ⟨5, 2⟩

/-- Arts. 1, 3, 5, 7 and 11(1): a non-vacuity witness: in scope, all four requirements met, so
    the undertaking must be authorised; it needs EUR 30 800. -/
theorem witness :
    inScope witnessUndertaking ⟨2026, 12, 11⟩ = true ∧
    requiredCapital .haulage witnessFleet = 3080000 ∧
    mustAuthorise
      { establishment := establishmentMet
          { premises := true, vehiclesReturn := false, registered := true, taxed := true,
            vehicles := true, conductsActivity := true, proportionateResources := true },
        goodRepute := reputeAfterProcedure false false,
        financialStanding := financialStandingMet .haulage witnessFleet 5000000,
        professionalCompetence := true } = true := by decide

/-! ### Art. 29 of 32009R1071: repeal -/

/-- Art. 29 of 32009R1071: Directive 96/26/EC is repealed. -/
def art29Repealed : String := "Directive 96/26/EC"

end EuLaw.Transport.RoadOperators

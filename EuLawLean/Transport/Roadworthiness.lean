import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.VehicleTypeApproval

/-!
# Directive 2014/45/EU: periodic roadworthiness tests

Source: Directive 2014/45/EU of the European Parliament and of the Council of 3 April 2014 on
periodic roadworthiness tests for motor vehicles and their trailers and repealing Directive
2009/40/EC, OJ L 127, 29.4.2014, p. 51, ELI <http://data.europa.eu/eli/dir/2014/45/oj>,
CELEX 32014L0045.

Version used: the consolidated text 02014L0045-20230520, retrieved from CELLAR. It includes
Commission Delegated Directive (EU) 2021/1717 (OJ L 342, 27.9.2021, p. 48), which replaced the
category designations of Arts. 2(1) and 5(1) by those of Regulations (EU) No 167/2013,
No 168/2013 and (EU) 2018/858 (wheeled tractors T1b to T4.3b instead of T5), and the corrigendum
of OJ L 219, 22.8.2019, p. 25 (Annex I). CELLAR records no later amending act.

## Checked figures and rules

* Art. 2(1): design speed above 25 km/h; categories M1, M2, M3, N1, N2, N3, O3, O4; from
  1 January 2022 L3e, L4e, L5e and L7e with a combustion engine above 125 cm3; wheeled tractors
  T1b, T2b, T3b, T4.1b, T4.2b, T4.3b mainly used on public roads with a design speed above
  40 km/h. Light trailers O1 and O2 are outside the scope.
* Art. 2(2): seven optional exclusions, the last one (effective alternative road safety measures)
  only for the L categories above 125 cm3; the circus and funfair one only up to 40 km/h.
* Art. 3(7): historic vehicle at least 30 years after manufacture or first registration;
  Art. 3(17): small island below 5 000 inhabitants without bridge or tunnel; Art. 3(18): sparsely
  populated area below five persons per square kilometre.
* Art. 5(1)(a): M1 and N1, four years after first registration, then every two years.
  Art. 5(1)(b): M1 taxis and ambulances, M2, M3, N2, N3, O3, O4, one year, then annually.
  Art. 5(1)(c): tractors T1b to T4.3b used mainly on public roads for commercial road haulage,
  four years, then every two years. Art. 5(2): the Member States set the intervals of the L
  categories. Art. 5(3): national period not exceeding the Art. 5(1) intervals. Art. 5(4): early
  test after an accident, a modification, a change of holder, at 160 000 km, or a serious risk.
* Art. 6(1) and Annex I point 2: the ten test areas (0) to (9), area (9) for M2 and M3;
  Art. 6(3): the L categories are tested on national areas.
* Art. 7(2): minor, major, dangerous deficiencies; Art. 7(3): the most serious group prevails;
  several deficiencies in one area may move the vehicle to the next group.
* Art. 8(3): recognition of another Member State's certificate on re-registration if still valid
  under the re-registering State's intervals, not for the L categories. Art. 8(4): change of
  ownership. Art. 8(5): electronic communication by 20 May 2021, retention at least 36 months.
  Art. 8(6): odometer reading of the previous test; manipulation punishable. Annex II: the ten
  minimum elements of the certificate.
* Art. 9(1): minor only, passed, no retest; Art. 9(2): major, failed, retest not later than two
  months after the initial test; Art. 9(3): dangerous, failed, use may be prohibited.
* Art. 10(1): the proof shows the date of the next test; Art. 10(3): recognised by every Member
  State.
* Art. 11(3) and Annex III point II: calibration every 24 months (weight, pressure, sound level,
  forces) and 12 months (gaseous emissions). Art. 13(3): inspectors in office on 20 May 2018 are
  exempt from Annex IV point 1.
* Art. 4(3): implementing acts before 20 May 2018. Art. 15(2): contact points by 20 May 2015.
* Art. 18: delegation for five years from 19 May 2014, tacitly extended; report nine months and
  opposition three months before the end; objection period of two months, extendable by two.
  Art. 19: Roadworthiness Committee, examination procedure, no adoption without an opinion.
* Art. 20: reports by 30 April 2019 (light trailers and L vehicles) and 30 April 2020.
  Art. 22(1): non-compliant equipment for at most five years after 20 May 2018; Art. 22(2):
  Annex V from 1 January 2023 at the latest. Art. 23: transposition by 20 May 2017, application
  from 20 May 2018. Art. 24: Directive 2009/40/EC repealed from 20 May 2018. Art. 25: entry into
  force on the twentieth day after publication (29 April 2014), that is 19 May 2014.

Not modelled: the item list and deficiency table of Annex I point 3, the technical information
of Art. 4(3), facilities and equipment (Art. 11(1) and (2), Annex III point I), testing centres
and supervision (Arts. 12 and 14, Annex V), inspector training (Annex IV), the electronic
platform study (Art. 16), the empowerment of Art. 17, penalties in general (Art. 21).

## Case law

C-168/14 Grupo Itevelesa (judgment of 15 October 2015), operative part read on CELLAR in this
run: roadworthiness testing is excluded from the Services Directive 2006/123 (point 1); testing
centres do not exercise official authority under Art. 51 TFEU, even with the power to take
vehicles off the road (point 2). It interprets the Treaty and Directive 2006/123, not this
Directive, so nothing below depends on it.

Pending proposals were not checked against their text; none is modelled.

## Assumptions

1. Art. 2(1), last indent: "from 1 January 2022" governs only the L categories. The tractors,
   which the original text listed in a separate indent (category T5) without a date, are in scope
   from the application date of 20 May 2018.
2. Art. 5(1): "thereafter every two years" (or annually) runs from the last test actually
   carried out; before any test, the first interval runs from the first registration. Month
   periods use `Date.addMonths` (same day of the month, or the last day of a shorter month),
   which is also the last day given by Reg 1182/71 Art. 3(2)(c) (`Period.lastDay`). The working
   day extension of Art. 3(4) of Reg 1182/71 is not applied: the date is the Union maximum.
3. Art. 5(1)(c): tractors in scope but not used for commercial road haulage have no Union
   interval (`Regime.unspecified`); the Directive sets none for them and Art. 5(2) names only the
   L categories. Light trailers O1 and O2 also map to `unspecified`, being out of scope.
4. Art. 7(3), second sentence: "the next most serious deficiency group" is one step above the
   vehicle's own group (capped at dangerous), and requires at least two deficiencies in one
   Annex I area plus a demonstrated higher combined risk (a Boolean input).
5. Art. 8(3): a certificate is "still valid" while the re-registration date is not later than the
   test date plus the re-registering State's interval for that vehicle (a parameter in months);
   the certificate is that of a passed test.
6. Art. 9(2): the retest limit is the date two months after the initial test, included.
7. Art. 22(1): non-compliant equipment may be used up to and including 20 May 2023.
8. Art. 8(6): a lower reading than at the previous test is a flag for the inspector, not proof
   of manipulation; manipulation is punishable when it aims to reduce or misrepresent the record.
-/

namespace EuLaw.Transport.Roadworthiness

open EuLaw.Time

/-! ## Dates (Arts. 4, 8, 15, 18, 20, 22 to 25) -/

/-- Art. 25: publication in OJ L 127 of 29 April 2014. -/
def publication : Date := ⟨2014, 4, 29⟩

/-- Art. 25: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := ⟨2014, 5, 19⟩

/-- Art. 25: the twentieth day after 29 April 2014 is 19 May 2014. -/
theorem entryIntoForce_art25 :
    EuLaw.Institutions.OfficialJournal.entryIntoForce publication none = entryIntoForce := by
  decide

/-- Art. 23(1): transposition by 20 May 2017. -/
def transpositionDeadline : Date := ⟨2017, 5, 20⟩

/-- Art. 23(1), second subparagraph: the national measures apply from 20 May 2018. -/
def applicationDate : Date := ⟨2018, 5, 20⟩

/-- Art. 24: Directive 2009/40/EC is repealed with effect from 20 May 2018. -/
def repealDate2009_40 : Date := applicationDate

/-- Art. 2(1), last indent: the L categories are in scope from 1 January 2022. -/
def lCategoryStart : Date := ⟨2022, 1, 1⟩

/-- Art. 4(3): implementing acts on technical information before 20 May 2018. -/
def technicalInformationDeadline : Date := ⟨2018, 5, 20⟩

/-- Art. 15(2): national contact points notified by 20 May 2015. -/
def contactPointDeadline : Date := ⟨2015, 5, 20⟩

/-- Art. 8(5): electronic communication of certificates by 20 May 2021 at the latest. -/
def electronicCommunicationDate : Date := ⟨2021, 5, 20⟩

/-- Art. 20(2): report on light trailers and two- or three-wheel vehicles by 30 April 2019. -/
def reportLightVehicles : Date := ⟨2019, 4, 30⟩

/-- Art. 20(1): implementation report by 30 April 2020. -/
def reportImplementation : Date := ⟨2020, 4, 30⟩

/-- Art. 22(1): non-compliant equipment for not more than five years after 20 May 2018. -/
def equipmentTransitionEnd : Date := applicationDate.addMonths 60

/-- Art. 22(1): the transition ends on 20 May 2023. -/
theorem equipmentTransitionEnd_eq : equipmentTransitionEnd = ⟨2023, 5, 20⟩ := by decide

/-- Art. 22(1): non-compliant equipment may still be used on day `d` (Assumption 7). -/
def nonCompliantEquipmentAllowed (d : Date) : Bool := decide (d ≤ equipmentTransitionEnd)

/-- Art. 22(2): Annex V applies from 1 January 2023 at the latest. -/
def annexVDate : Date := ⟨2023, 1, 1⟩

/-- Art. 18(2): the delegation runs for five years from 19 May 2014. -/
def delegationStart : Date := ⟨2014, 5, 19⟩

/-- Art. 18(2): end of the `k`-th five-year period (k = 0 for the first), tacitly extended. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 18(2): the first period ends on 19 May 2019. -/
theorem delegationPeriodEnd_zero : delegationPeriodEnd 0 = ⟨2019, 5, 19⟩ := by decide

/-- Art. 18(2): report nine months before the end of the first period, 19 August 2018. -/
def delegationReportDate : Date := ⟨2018, 8, 19⟩

/-- Art. 18(2): opposition to the extension three months before the end, 19 February 2019. -/
def oppositionDeadline : Date := ⟨2019, 2, 19⟩

/-- Art. 18(2): the report date plus nine months, and the opposition date plus three months,
    give the end of the first period. -/
theorem delegation_dates_consistent :
    delegationReportDate.addMonths 9 = delegationPeriodEnd 0 ∧
    oppositionDeadline.addMonths 3 = delegationPeriodEnd 0 := by decide

/-- Art. 18(5): objection period of two months from notification, extended by two months at
    the initiative of the Parliament or the Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 19(2): opinion of the Roadworthiness Committee under Art. 5 of Reg 182/2011. -/
inductive Opinion where
  | positive
  | negative
  | noOpinion
  deriving DecidableEq, Repr

/-- Art. 19(2): the Commission adopts the implementing act only after a positive opinion; with
    no opinion it does not adopt it (third subparagraph of Art. 5(4) of Reg 182/2011). -/
def mayAdoptImplementingAct : Opinion → Bool
  | .positive => true
  | _ => false

/-! ## Categories and scope (Arts. 2 and 3) -/

/-- Art. 2(1): the M, N and O categories of Regulation (EU) 2018/858, reused from the type
    approval module. -/
abbrev MNOCategory := EuLaw.InternalMarket.VehicleTypeApproval.Category

/-- Art. 2(1): the L categories of Regulation (EU) No 168/2013. -/
inductive LCategory where
  | L1e | L2e | L3e | L4e | L5e | L6e | L7e
  deriving DecidableEq, Repr

/-- Art. 2(1): the wheeled tractor categories of Regulation (EU) No 167/2013 named in the
    Directive (T4.1b written `T41b`), and any other tractor category. -/
inductive TCategory where
  | T1b | T2b | T3b | T41b | T42b | T43b | otherT
  deriving DecidableEq, Repr

/-- Art. 2(1): a vehicle category under one of the three type-approval Regulations. -/
inductive Category where
  | mno (c : MNOCategory)
  | l (c : LCategory)
  | t (c : TCategory)
  deriving DecidableEq, Repr

/-- Art. 2(1), last indent: the L categories named (L3e, L4e, L5e, L7e). -/
def LCategory.named : LCategory → Bool
  | .L3e | .L4e | .L5e | .L7e => true
  | _ => false

/-- Art. 2(1), last indent: the tractor categories named (T1b to T4.3b). -/
def TCategory.named : TCategory → Bool
  | .otherT => false
  | _ => true

/-- Arts. 2 and 5: the facts about a vehicle that the Directive uses. -/
structure Vehicle where
  /-- Art. 2(1): category. -/
  category : Category
  /-- Art. 2(1): maximum design speed in km/h. -/
  designSpeedKmh : Nat
  /-- Art. 2(1): equipped with a combustion engine (L categories). -/
  combustionEngine : Bool := false
  /-- Art. 2(1): engine displacement in cm3 (L categories). -/
  engineCc : Nat := 0
  /-- Art. 2(1): tractor mainly used on public roads. -/
  mainlyPublicRoads : Bool := false
  /-- Art. 5(1)(c): tractor used mainly on public roads for commercial road haulage. -/
  commercialHaulage : Bool := false
  /-- Art. 5(1)(b): M1 vehicle used as a taxi or an ambulance. -/
  taxiOrAmbulance : Bool := false
  /-- Art. 5(1): date of first registration. -/
  firstRegistration : Date
  deriving Repr

/-- Art. 2(1), last indent: an L3e, L4e, L5e or L7e vehicle with a combustion engine of more
    than 125 cm3. -/
def Vehicle.isLOver125 (v : Vehicle) : Bool :=
  match v.category with
  | .l c => c.named && v.combustionEngine && decide (v.engineCc > 125)
  | _ => false

/-- Art. 2(1): the vehicle falls within the scope of the Directive on day `d` (Assumption 1). -/
def inScope (v : Vehicle) (d : Date) : Bool :=
  decide (v.designSpeedKmh > 25) &&
  match v.category with
  | .mno .O1 | .mno .O2 => false
  | .mno _ => true
  | .l _ => v.isLOver125 && decide (lCategoryStart ≤ d)
  | .t c => c.named && v.mainlyPublicRoads && decide (v.designSpeedKmh > 40)

/-- Art. 2(2): the optional exclusions of vehicles registered in a Member State. -/
inductive Exclusion where
  /-- Exceptional conditions, hardly ever on public roads (historic, competition vehicles). -/
  | exceptionalOrHistoric
  /-- Diplomatic immunity. -/
  | diplomatic
  /-- Armed forces, law and order, fire, civil protection, emergency or rescue services. -/
  | publicServices
  /-- Agriculture, horticulture, forestry, farming or fishery, national territory only. -/
  | agricultural
  /-- Used exclusively on small islands or in sparsely populated areas. -/
  | islandsOrSparse
  /-- Circus and funfair vehicles up to 40 km/h, national territory only. -/
  | circusFunfair
  /-- L categories above 125 cm3 with effective alternative road safety measures. -/
  | alternativeMeasures
  deriving DecidableEq, Repr

/-- Art. 2(2): whether an exclusion can be used for the vehicle (the qualitative conditions of
    each indent are taken as met by the Member State's choice). -/
def Exclusion.available (v : Vehicle) : Exclusion → Bool
  | .circusFunfair => decide (v.designSpeedKmh ≤ 40)
  | .alternativeMeasures => v.isLOver125
  | _ => true

/-- Arts. 2(1) and 2(2): the vehicle must be periodically tested under the Directive. -/
def subjectToTesting (v : Vehicle) (d : Date) (excl : Option Exclusion) : Bool :=
  inScope v d &&
  match excl with
  | none => true
  | some e => !e.available v

/-- Art. 2(2): an available exclusion takes the vehicle out of the Directive. -/
theorem excluded_not_subject (v : Vehicle) (d : Date) (e : Exclusion)
    (h : e.available v = true) : subjectToTesting v d (some e) = false := by
  simp [subjectToTesting, h]

/-- Art. 2(2), last indent: the alternative measures option is not available for a car. -/
theorem alternativeMeasures_only_L (v : Vehicle) (c : MNOCategory) (h : v.category = .mno c) :
    Exclusion.alternativeMeasures.available v = false := by
  simp [Exclusion.available, Vehicle.isLOver125, h]

/-- Art. 3(7), first indent: manufactured or first registered at least 30 years ago. -/
def thirtyYearsOld (manufacturedOrRegistered today : Date) : Bool :=
  decide (manufacturedOrRegistered.addMonths 360 ≤ today)

/-- Art. 3(7): vehicle of historical interest, the three conditions plus the recognition by the
    Member State or its authorising body. -/
def historicVehicle (manufacturedOrRegistered today : Date)
    (typeOutOfProduction preservedOriginal recognised : Bool) : Bool :=
  recognised && thirtyYearsOld manufacturedOrRegistered today && typeOutOfProduction &&
    preservedOriginal

/-- Art. 3(17): small island, fewer than 5 000 inhabitants and no road bridge or tunnel. -/
def smallIsland (inhabitants : Nat) (linkedByRoad : Bool) : Bool :=
  decide (inhabitants < 5000) && !linkedByRoad

/-- Art. 3(18): sparsely populated area, fewer than five persons per square kilometre. -/
def sparselyPopulated (population areaKm2 : Nat) : Bool := decide (population < 5 * areaKm2)

/-! ## Frequency of testing (Art. 5) -/

/-- Art. 5: the testing regime of a vehicle. -/
inductive Regime where
  /-- Art. 5(1)(a) and (c): four years, then every two years. -/
  | fourThenTwo
  /-- Art. 5(1)(b): one year, then annually. -/
  | annual
  /-- Art. 5(2): intervals set by the Member State (L categories). -/
  | national
  /-- No Union interval (Assumption 3). -/
  | unspecified
  deriving DecidableEq, Repr

/-- Art. 5(1) and (2): the regime of each vehicle. -/
def regime (v : Vehicle) : Regime :=
  match v.category with
  | .mno .M1 => if v.taxiOrAmbulance then .annual else .fourThenTwo
  | .mno .N1 => .fourThenTwo
  | .mno .O1 | .mno .O2 => .unspecified
  | .mno _ => .annual
  | .l _ => .national
  | .t _ => if v.commercialHaulage then .fourThenTwo else .unspecified

/-- Art. 5(1): months from the first registration to the first test. -/
def Regime.firstMonths : Regime → Option Nat
  | .fourThenTwo => some 48
  | .annual => some 12
  | _ => none

/-- Art. 5(1): months between later tests. -/
def Regime.thenMonths : Regime → Option Nat
  | .fourThenTwo => some 24
  | .annual => some 12
  | _ => none

/-- Art. 5(1): the applicable interval, depending on whether the vehicle has been tested. -/
def Regime.intervalMonths (r : Regime) (tested : Bool) : Option Nat :=
  if tested then r.thenMonths else r.firstMonths

/-- Art. 5(1): the date from which the interval runs (Assumption 2). -/
def reference (v : Vehicle) (lastTest : Option Date) : Date := lastTest.getD v.firstRegistration

/-- Art. 5(1) and Art. 10(1): the latest date of the next roadworthiness test under Union law;
    `none` where the Directive sets no interval. -/
def nextTestDue (v : Vehicle) (lastTest : Option Date) : Option Date :=
  ((regime v).intervalMonths lastTest.isSome).map (fun m => (reference v lastTest).addMonths m)

/-- Art. 5(1): the largest interval of a category, before and after the first test. -/
def maxMonths (v : Vehicle) (tested : Bool) : Nat :=
  match regime v with
  | .fourThenTwo => if tested then 24 else 48
  | .annual => 12
  | _ => 0

/-- Art. 5(1)(b): the heavy categories (M2, M3, N2, N3, O3, O4). -/
def heavy (c : MNOCategory) : Bool :=
  match c with
  | .M2 | .M3 | .N2 | .N3 | .O3 | .O4 => true
  | _ => false

/-- Helper for Art. 5: `addMonths` is monotone in the number of months. -/
theorem addMonths_key_bounds (d : Date) (n : Nat) :
    ((d.year * 12 + (d.month - 1) + n) / 12) * 10000
        + ((d.year * 12 + (d.month - 1) + n) % 12 + 1) * 100 ≤ (d.addMonths n).key ∧
    (d.addMonths n).key ≤ ((d.year * 12 + (d.month - 1) + n) / 12) * 10000
        + ((d.year * 12 + (d.month - 1) + n) % 12 + 1) * 100 + 31 := by
  have hm := daysInMonth_le ((d.year * 12 + (d.month - 1) + n) / 12)
    ((d.year * 12 + (d.month - 1) + n) % 12 + 1)
  have hmin := Nat.min_le_right d.day
    (daysInMonth ((d.year * 12 + (d.month - 1) + n) / 12)
      ((d.year * 12 + (d.month - 1) + n) % 12 + 1))
  simp only [Date.addMonths, Date.key]
  omega

/-- Helper for Art. 5: a shorter interval never ends later. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {a b : Nat} (h : a ≤ b) :
    d.addMonths a ≤ d.addMonths b := by
  rcases Nat.eq_or_lt_of_le h with rfl | hlt
  · exact Nat.le_refl _
  · apply Date.toDays_le_of_key_le (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
    have ha := addMonths_key_bounds d a
    have hb := addMonths_key_bounds d b
    omega

/-- Art. 5(1): where the Directive sets an interval, the next test is due exactly that many
    months after the reference date, and the interval is the category's maximum. -/
theorem nextTestDue_spec (v : Vehicle) (t : Option Date) (d : Date)
    (h : nextTestDue v t = some d) :
    d = (reference v t).addMonths (maxMonths v t.isSome) := by
  unfold nextTestDue at h
  unfold maxMonths
  cases hr : regime v <;> cases ht : t.isSome <;>
    simp_all [Regime.intervalMonths, Regime.firstMonths, Regime.thenMonths] <;> exact h.symm

/-- Art. 5(1): the interval never exceeds four years before the first test and two years after
    it, for any category. -/
theorem maxMonths_le (v : Vehicle) (tested : Bool) :
    maxMonths v tested ≤ (if tested then 24 else 48) := by
  unfold maxMonths
  cases regime v <;> cases tested <;> simp

/-- Art. 5(1): the next test is never due later than the maximum interval of the category,
    counted from the first registration or the last test. -/
theorem nextTestDue_le_max (v : Vehicle) (t : Option Date) (d : Date)
    (hv : (reference v t).Valid) (h : nextTestDue v t = some d) :
    d ≤ (reference v t).addMonths (if t.isSome then 24 else 48) := by
  rw [nextTestDue_spec v t d h]
  exact addMonths_le_addMonths hv (maxMonths_le v t.isSome)

/-- Art. 5(1): the next test is never due before the reference date. -/
theorem reference_le_nextTestDue (v : Vehicle) (t : Option Date) (d : Date)
    (hv : (reference v t).Valid) (h : nextTestDue v t = some d) : reference v t ≤ d := by
  rw [nextTestDue_spec v t d h]
  exact Date.toDays_le_addMonths hv _

/-- Art. 5(1)(b): heavy vehicles are due one year after first registration or the last test. -/
theorem heavy_annual (v : Vehicle) (c : MNOCategory) (hc : v.category = .mno c)
    (hh : heavy c = true) (t : Option Date) :
    nextTestDue v t = some ((reference v t).addMonths 12) := by
  cases c <;> simp_all [heavy, nextTestDue, regime, Regime.intervalMonths, Regime.firstMonths,
    Regime.thenMonths] <;> split <;> rfl

/-- Art. 5(1)(a) and (b): a taxi or ambulance is never due later than the same car in private
    use. -/
theorem taxi_due_le (v : Vehicle) (hc : v.category = .mno .M1) (t : Option Date) (d₁ d₂ : Date)
    (hv : (reference v t).Valid)
    (h₁ : nextTestDue { v with taxiOrAmbulance := true } t = some d₁)
    (h₂ : nextTestDue { v with taxiOrAmbulance := false } t = some d₂) : d₁ ≤ d₂ := by
  have e₁ := nextTestDue_spec _ t d₁ h₁
  have e₂ := nextTestDue_spec _ t d₂ h₂
  rw [e₁, e₂]
  apply addMonths_le_addMonths hv
  cases t <;> simp [maxMonths, regime, hc]

/-- Art. 5(1) and (2): the Directive itself fixes no interval for the L categories. -/
theorem L_no_union_interval (v : Vehicle) (c : LCategory) (hc : v.category = .l c)
    (t : Option Date) : nextTestDue v t = none := by
  simp [nextTestDue, regime, hc, Regime.intervalMonths, Regime.firstMonths, Regime.thenMonths]

/-- Art. 5(3): a national period for carrying out the test is valid if it does not exceed the
    Art. 5(1) interval of the vehicle. -/
def nationalPeriodValid (v : Vehicle) (tested : Bool) (nationalMonths : Nat) : Bool :=
  match (regime v).intervalMonths tested with
  | some m => decide (nationalMonths ≤ m)
  | none => true

/-- Art. 5(3): with a valid national period the test is never due later than under Art. 5(1). -/
theorem nationalPeriod_within (v : Vehicle) (t : Option Date) (n : Nat) (d : Date)
    (hv : (reference v t).Valid) (h : nextTestDue v t = some d)
    (hn : nationalPeriodValid v t.isSome n = true) : (reference v t).addMonths n ≤ d := by
  unfold nextTestDue at h
  unfold nationalPeriodValid at hn
  cases hm : (regime v).intervalMonths t.isSome with
  | none => simp [hm] at h
  | some m =>
    simp only [hm, Option.map_some, Option.some.injEq] at h
    simp only [hm, decide_eq_true_eq] at hn
    rw [← h]
    exact addMonths_le_addMonths hv hn

/-- Art. 5(4): facts that allow an earlier test. -/
structure EarlyTestFacts where
  /-- First indent: accident affecting the main safety-related components. -/
  accident : Bool := false
  /-- Second indent: safety and environmental systems altered or modified. -/
  modified : Bool := false
  /-- Third indent: change of the holder of the registration certificate. -/
  holderChanged : Bool := false
  /-- Fourth indent: mileage in km. -/
  mileageKm : Nat := 0
  /-- Fifth indent: road safety seriously affected. -/
  seriousRisk : Bool := false
  deriving Repr

/-- Art. 5(4): the Member State may require a test before the Art. 5(1) and (2) dates. -/
def earlyTestMayBeRequired (f : EarlyTestFacts) : Bool :=
  f.accident || f.modified || f.holderChanged || decide (f.mileageKm ≥ 160000) || f.seriousRisk

/-- Art. 5(4), fourth indent: reaching 160 000 km is enough on its own. -/
theorem mileage_trigger (f : EarlyTestFacts) (h : f.mileageKm ≥ 160000) :
    earlyTestMayBeRequired f = true := by
  simp [earlyTestMayBeRequired, h]

/-! ## Contents of testing (Art. 6, Annex I point 2) -/

/-- Annex I point 2: the test areas (0) to (9). -/
inductive Area where
  | identification | braking | steering | visibility | lighting | axlesWheels | chassis
  | otherEquipment | nuisance | passengerSupplementary
  deriving DecidableEq, Repr

/-- Art. 6(1) and Annex I point 2: the areas the Union requires for a vehicle; area (9) only for
    M2 and M3; Art. 6(3): none for the L categories, whose areas are national. -/
def requiredAreas (v : Vehicle) : List Area :=
  match v.category with
  | .l _ => []
  | c =>
    [.identification, .braking, .steering, .visibility, .lighting, .axlesWheels, .chassis,
      .otherEquipment, .nuisance] ++
    (if c = .mno .M2 || c = .mno .M3 then [.passengerSupplementary] else [])

/-! ## Assessment of deficiencies (Art. 7) -/

/-- Art. 7(2): the three groups of deficiencies. -/
inductive Severity where
  /-- Art. 7(2)(a). -/
  | minor
  /-- Art. 7(2)(b). -/
  | major
  /-- Art. 7(2)(c). -/
  | dangerous
  deriving DecidableEq, Repr

/-- Art. 7(3): the order of seriousness. -/
def Severity.rank : Severity → Nat
  | .minor => 0
  | .major => 1
  | .dangerous => 2

/-- Art. 7(3): the more serious of two groups. -/
def Severity.worse (a b : Severity) : Severity := if b.rank ≤ a.rank then a else b

/-- Art. 7(3), second sentence: the next most serious group (dangerous stays dangerous). -/
def Severity.next : Severity → Severity
  | .minor => .major
  | .major => .dangerous
  | .dangerous => .dangerous

/-- Art. 7(1): a deficiency found in one Annex I area. -/
structure Deficiency where
  /-- Annex I point 2: the area. -/
  area : Area
  /-- Art. 7(2): its group. -/
  severity : Severity
  deriving DecidableEq, Repr

/-- Art. 7(3), first sentence: the group of the most serious deficiency. -/
def worst : List Deficiency → Option Severity
  | [] => none
  | d :: ds =>
    match worst ds with
    | none => some d.severity
    | some s => some (Severity.worse d.severity s)

/-- Art. 7(3), second sentence: several deficiencies within the same inspection area. -/
def severalInSameArea (ds : List Deficiency) : Bool :=
  ds.any (fun d => decide ((ds.filter (fun e => e.area == d.area)).length ≥ 2))

/-- Art. 7(3): the group of the vehicle; one step higher where several deficiencies in one area
    are shown to combine into a higher risk (Assumption 4). -/
def classify (ds : List Deficiency) (combinedHigherRisk : Bool) : Option Severity :=
  match worst ds with
  | none => none
  | some s => if severalInSameArea ds && combinedHigherRisk then some s.next else some s

/-- Helper for Art. 7(3): `worse` is at least as serious as both arguments. -/
theorem worse_ge (a b : Severity) : a.rank ≤ (a.worse b).rank ∧ b.rank ≤ (a.worse b).rank := by
  cases a <;> cases b <;> decide

/-- Art. 7(3): every deficiency is at most as serious as the vehicle's group. -/
theorem worst_ge (ds : List Deficiency) (d : Deficiency) (hd : d ∈ ds) :
    ∃ s, worst ds = some s ∧ d.severity.rank ≤ s.rank := by
  induction ds with
  | nil => cases hd
  | cons e es ih =>
    simp only [worst]
    rcases List.mem_cons.mp hd with rfl | hm
    · cases hw : worst es with
      | none => exact ⟨_, rfl, Nat.le_refl _⟩
      | some s => exact ⟨_, rfl, (worse_ge _ _).1⟩
    · obtain ⟨s, hs, hle⟩ := ih hm
      rw [hs]
      exact ⟨_, rfl, Nat.le_trans hle (worse_ge _ _).2⟩

/-- Art. 7(3): a vehicle without deficiencies has no group. -/
theorem classify_nil (b : Bool) : classify [] b = none := rfl

/-- Art. 7(3): the escalation moves the vehicle by at most one group. -/
theorem classify_le_next (ds : List Deficiency) (b : Bool) (s c : Severity)
    (hw : worst ds = some s) (hc : classify ds b = some c) :
    s.rank ≤ c.rank ∧ c.rank ≤ s.next.rank := by
  unfold classify at hc
  rw [hw] at hc
  by_cases hx : (severalInSameArea ds && b) = true
  · simp only [hx, ite_true, Option.some.injEq] at hc
    subst hc; cases s <;> decide
  · simp only [hx, Bool.false_eq_true, ite_false, Option.some.injEq] at hc
    subst hc; cases s <;> decide

/-- Art. 7(3): without several deficiencies in one area, the group is that of the worst one. -/
theorem classify_no_escalation (ds : List Deficiency) (b : Bool)
    (h : severalInSameArea ds = false) : classify ds b = worst ds := by
  unfold classify
  cases worst ds <;> simp [h]

/-! ## Follow-up (Art. 9) -/

/-- Art. 9: the result of the test. -/
inductive Outcome where
  /-- No deficiency. -/
  | passed
  /-- Art. 9(1): minor deficiencies only. -/
  | passedWithMinor
  /-- Art. 9(2): major deficiencies. -/
  | failedMajor
  /-- Art. 9(3): dangerous deficiencies. -/
  | failedDangerous
  deriving DecidableEq, Repr

/-- Art. 9: the result follows the group of the vehicle under Art. 7(3). -/
def outcome : Option Severity → Outcome
  | none => .passed
  | some .minor => .passedWithMinor
  | some .major => .failedMajor
  | some .dangerous => .failedDangerous

/-- Art. 9(1) to (3): whether the test is deemed passed. -/
def Outcome.isPass : Outcome → Bool
  | .passed | .passedWithMinor => true
  | _ => false

/-- Art. 9(1): after minor deficiencies the vehicle is not re-tested; Art. 9(2): after major
    deficiencies it must be re-tested. -/
def Outcome.retestRequired : Outcome → Bool
  | .failedMajor | .failedDangerous => true
  | _ => false

/-- Art. 9(3): only dangerous deficiencies allow a prohibition of use and the suspension of the
    authorisation for use in road traffic. -/
def Outcome.mayProhibitUse : Outcome → Bool
  | .failedDangerous => true
  | _ => false

/-- Art. 9(2): the subsequent test takes place not later than two months after the initial
    test (Assumption 6). -/
def retestLatest (initial : Date) : Date := initial.addMonths 2

/-- Art. 9(2): the retest limit is the last day of a two-month period under Reg 1182/71
    Art. 3(2)(c), before the working-day extension. -/
theorem retestLatest_lastDay (initial : Date) :
    (retestLatest initial).toDays = Reg1182_71.Period.lastDay initial (.months 2) := rfl

/-- Art. 9(2): a national retest period is valid if it ends within the two months. -/
def retestPeriodValid (initial nationalEnd : Date) : Bool :=
  decide (nationalEnd ≤ retestLatest initial)

/-- Art. 9(2): the two-month limit never precedes the initial test. -/
theorem initial_le_retestLatest {initial : Date} (h : initial.Valid) :
    initial ≤ retestLatest initial := Date.toDays_le_addMonths h 2

/-- Art. 9(1) and (2): a vehicle fails if and only if its group is major or dangerous. -/
theorem fails_iff (s : Option Severity) :
    (outcome s).isPass = false ↔ s = some .major ∨ s = some .dangerous := by
  rcases s with _ | (_ | _ | _) <;> simp [outcome, Outcome.isPass]

/-- Art. 9: failing is monotone in seriousness: a more serious group never passes where a less
    serious one fails. -/
theorem fail_mono (a b : Severity) (h : a.rank ≤ b.rank) (ha : (outcome (some a)).isPass = false) :
    (outcome (some b)).isPass = false := by
  cases a <;> cases b <;> simp_all [Severity.rank, outcome, Outcome.isPass]

/-- Art. 9(3): a prohibition of use always follows a failed test. -/
theorem prohibit_implies_fail (o : Outcome) (h : o.mayProhibitUse = true) : o.isPass = false := by
  cases o <;> simp_all [Outcome.mayProhibitUse, Outcome.isPass]

/-- Art. 7(3), second sentence, with Art. 9: a natural property fails. Minor deficiencies alone
    can still lead to a failed test when two of them in one area combine into a higher risk. -/
theorem minor_only_can_fail :
    outcome (classify [⟨.braking, .minor⟩, ⟨.braking, .minor⟩] true) = .failedMajor := by
  decide

/-! ## Roadworthiness certificate (Art. 8, Annex II) -/

/-- Annex II: the minimum elements of a roadworthiness certificate. -/
inductive Element where
  /-- (1) VIN or chassis number. -/
  | vin
  /-- (2) Registration plate and country symbol. -/
  | plate
  /-- (3) Place and date of the test. -/
  | placeAndDate
  /-- (4) Odometer reading, if available. -/
  | odometer
  /-- (5) Vehicle category, if available. -/
  | category
  /-- (6) Deficiencies and their severity. -/
  | deficiencies
  /-- (7) Result of the test. -/
  | result
  /-- (8) Date of the next test or expiry, unless given by other means. -/
  | nextTest
  /-- (9) Testing organisation and inspector. -/
  | testingBody
  /-- (10) Other information. -/
  | other
  deriving DecidableEq, Repr

/-- Annex II: the elements required in a given case; (4), (5) and (8) are conditional, and
    "other information" (10) is not a fixed content. -/
def requiredElements (odometerAvailable categoryAvailable nextTestByOtherMeans : Bool) :
    List Element :=
  [.vin, .plate, .placeAndDate] ++ (if odometerAvailable then [.odometer] else []) ++
    (if categoryAvailable then [.category] else []) ++ [.deficiencies, .result] ++
    (if nextTestByOtherMeans then [] else [.nextTest]) ++ [.testingBody]

/-- Art. 8(1) and Annex II: the certificate contains every required element. -/
def certificateComplete (elements : List Element)
    (odometerAvailable categoryAvailable nextTestByOtherMeans : Bool) : Bool :=
  (requiredElements odometerAvailable categoryAvailable nextTestByOtherMeans).all
    (fun e => elements.contains e)

/-- Annex II: at least six elements are always required, at most nine. -/
theorem requiredElements_length (a b c : Bool) :
    6 ≤ (requiredElements a b c).length ∧ (requiredElements a b c).length ≤ 9 := by
  cases a <;> cases b <;> cases c <;> decide

/-- Art. 8(3): a certificate issued in another Member State, of a passed test. -/
structure ForeignCertificate where
  /-- Annex II (3): date of the test. -/
  testDate : Date
  deriving Repr

/-- Art. 8(3): result of the recognition on re-registration. -/
inductive Recognition where
  /-- Recognised as if issued by the re-registering Member State. -/
  | recognised
  /-- No longer valid under the re-registering State's intervals, or invalid after verification
      in a case of doubt. -/
  | notValid
  /-- Art. 8(3), last sentence: not applicable to the L categories. -/
  | notApplicable
  deriving DecidableEq, Repr

/-- Art. 8(3): recognition of a foreign certificate on re-registration (Assumption 5).
    `hostMonths` is the re-registering State's interval for the vehicle; `doubtConfirmed` is the
    outcome of a verification in a case of doubt. -/
def recognitionOnReregistration (v : Vehicle) (c : ForeignCertificate) (hostMonths : Nat)
    (reregistration : Date) (doubtConfirmed : Bool) : Recognition :=
  match v.category with
  | .l _ => .notApplicable
  | _ =>
    if !doubtConfirmed && decide (reregistration ≤ c.testDate.addMonths hostMonths) then
      .recognised
    else .notValid

/-- Art. 8(3): the L categories are never covered by the recognition duty. -/
theorem recognition_not_L (v : Vehicle) (lc : LCategory) (h : v.category = .l lc)
    (c : ForeignCertificate) (m : Nat) (d : Date) (b : Bool) :
    recognitionOnReregistration v c m d b = .notApplicable := by
  simp [recognitionOnReregistration, h]

/-- Art. 8(3): a certificate recognised under a shorter host interval is also recognised under a
    longer one. -/
theorem recognition_mono_interval (v : Vehicle) (c : ForeignCertificate) {m₁ m₂ : Nat}
    (hv : c.testDate.Valid) (hm : m₁ ≤ m₂) (d : Date) (b : Bool)
    (h : recognitionOnReregistration v c m₁ d b = .recognised) :
    recognitionOnReregistration v c m₂ d b = .recognised := by
  have hmono := addMonths_le_addMonths hv hm
  unfold recognitionOnReregistration at *
  split
  · split at h <;> simp_all
  · split at h
    · simp_all
    · by_cases hc : (!b && decide (d ≤ c.testDate.addMonths m₁)) = true
      · simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at hc
        have : d ≤ c.testDate.addMonths m₂ := Nat.le_trans hc.2 hmono
        simp [hc.1, this]
      · simp_all

/-- Art. 8(4): on a change of ownership a valid proof is recognised, unless the Member State
    requires an early test on the change of holder (Art. 5(4), third indent). -/
def recognisedOnOwnershipChange (validProof earlyTestRequired : Bool) : Bool :=
  validProof && !earlyTestRequired

/-- Art. 8(5): electronic communication of certificate data is mandatory from 20 May 2021;
    before that, any other means is allowed. -/
def electronicCommunicationRequired (d : Date) : Bool := decide (electronicCommunicationDate ≤ d)

/-- Art. 8(5): the national retention period is at least 36 months. -/
def retentionPeriodValid (months : Nat) : Bool := decide (months ≥ 36)

/-- Art. 8(6): odometer readings available to the inspector. -/
structure OdometerCheck where
  /-- Reading at the previous test, if available electronically. -/
  previousKm : Option Nat
  /-- Reading at this test. -/
  currentKm : Nat
  deriving Repr

/-- Art. 8(6): a lower reading than at the previous test is a flag (Assumption 8). -/
def OdometerCheck.flag (c : OdometerCheck) : Bool :=
  match c.previousKm with
  | some p => decide (c.currentKm < p)
  | none => false

/-- Art. 8(6): manipulation aimed at reducing or misrepresenting the distance record must be
    punishable by effective, proportionate, dissuasive and non-discriminatory penalties. -/
def manipulationPunishable (manipulated aimReduceOrMisrepresent : Bool) : Bool :=
  manipulated && aimReduceOrMisrepresent

/-- Art. 8(6): without a previous reading there is nothing to compare. -/
theorem no_previous_no_flag (k : Nat) : (OdometerCheck.flag ⟨none, k⟩) = false := rfl

/-! ## Proof of test (Art. 10) -/

/-- Art. 10(1): the proof of a passed test, with the date of the next test. -/
structure Proof where
  /-- Art. 10(1): date by which the next test is to take place. -/
  nextTest : Date
  deriving Repr

/-- Art. 10(1): proof issued after a passed test, its date computed under Art. 5(1); none after a
    failed test, or where the Directive sets no interval. -/
def issueProof (v : Vehicle) (testDate : Date) (o : Outcome) : Option Proof :=
  if o.isPass then (nextTestDue v (some testDate)).map (fun d => ⟨d⟩) else none

/-- Art. 10(1): no proof after a failed test. -/
theorem no_proof_after_fail (v : Vehicle) (t : Date) (o : Outcome) (h : o.isPass = false) :
    issueProof v t o = none := by
  simp [issueProof, h]

/-- Art. 10(1) with Art. 5(1): the proof never shows a date more than two years after the test. -/
theorem proof_within_two_years (v : Vehicle) (t : Date) (o : Outcome) (p : Proof)
    (ht : t.Valid) (h : issueProof v t o = some p) : p.nextTest ≤ t.addMonths 24 := by
  unfold issueProof at h
  split at h
  · cases hd : nextTestDue v (some t) with
    | none => simp [hd] at h
    | some d =>
      simp only [hd, Option.map_some, Option.some.injEq] at h
      subst h
      exact nextTestDue_le_max v (some t) d ht hd
  · cases h

/-- Art. 10(3): every Member State recognises the proof issued in another Member State for the
    purpose of free circulation. -/
def proofRecognisedForCirculation (p : Option Proof) : Bool := p.isSome

/-! ## Equipment and inspectors (Arts. 11 and 13, Annex III) -/

/-- Annex III point II: kinds of measurement. -/
inductive Measurement where
  | weight | pressure | soundLevel | forces | gaseousEmissions
  deriving DecidableEq, Repr

/-- Art. 11(3) and Annex III point II: maximum months between two calibrations. -/
def calibrationMonths : Measurement → Nat
  | .gaseousEmissions => 12
  | _ => 24

/-- Art. 11(3): latest date of the next calibration. -/
def nextCalibration (last : Date) (m : Measurement) : Date := last.addMonths (calibrationMonths m)

/-- Annex III point II: emission analysers are calibrated at least as often as any other
    instrument. -/
theorem emissions_most_frequent (m : Measurement) :
    calibrationMonths .gaseousEmissions ≤ calibrationMonths m := by
  cases m <;> decide

/-- Art. 13(3): inspectors employed or authorised on 20 May 2018 are exempt from Annex IV
    point 1. -/
def exemptFromAnnexIVPoint1 (inOfficeOnApplicationDate : Bool) : Bool := inOfficeOnApplicationDate

/-! ## Non-vacuity and gaps -/

/-- Non-vacuity witness: a car first registered on 15 March 2019 (Art. 5(1)(a)). -/
def witnessCar : Vehicle :=
  { category := .mno .M1, designSpeedKmh := 180, firstRegistration := ⟨2019, 3, 15⟩ }

/-- Non-vacuity witness for Art. 5(1)(a): the car is in scope and due by 15 March 2023. -/
theorem witness_car :
    inScope witnessCar ⟨2023, 1, 1⟩ = true ∧
    nextTestDue witnessCar none = some ⟨2023, 3, 15⟩ := by
  decide

/-- Art. 2(1): a T1b tractor mainly used on public roads, not for commercial road haulage. -/
def farmTractor : Vehicle :=
  { category := .t .T1b, designSpeedKmh := 50, mainlyPublicRoads := true,
    firstRegistration := ⟨2020, 1, 1⟩ }

/-- Art. 2(1) and Art. 5(1)(c) (Assumption 3): a tractor in scope but not used for commercial
    road haulage has no Union interval. -/
theorem tractor_gap :
    inScope farmTractor ⟨2023, 1, 1⟩ = true ∧ nextTestDue farmTractor none = none := by
  decide

/-- Art. 26 of 32014L0045: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art26Addressees : List String := ["Member States"]

end EuLaw.Transport.Roadworthiness

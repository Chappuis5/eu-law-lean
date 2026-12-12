import EuLawLean.InternalMarket.LowVoltage

/-!
# Directive 2011/65/EU (RoHS 2): restriction of the use of certain hazardous substances in
  electrical and electronic equipment

Source: consolidated version 02011L0065-20260701 (CELLAR,
<http://publications.europa.eu/resource/celex/02011L0065-20260701>), ELI
<http://data.europa.eu/eli/dir/2011/65/oj>, OJ L 174, 1.7.2011, p. 88. The consolidation
includes the 88 amending acts recorded as M1 to M88, the last being Commission Delegated
Directives (EU) 2025/1802, 2025/2363 and 2025/2364 of 8 September 2025 (OJ L, 21.11.2025), which
replaced Annex III entries 6 and 7. The articles were amended by Directive (EU) 2017/2102
(marker M37: Art. 2(2) deleted; Art. 2(4)(k), Art. 3(28), Art. 4(3), Art. 4(4)(ea), Art. 4(5),
the second subparagraph of Art. 5(2) and Art. 5(4)(ba) inserted or replaced; a passage of
Art. 5(5) deleted); Annex II was replaced by
Commission Delegated Directive (EU) 2015/863 (marker M29).

Not yet consolidated: Directive (EU) 2025/2456 of 26 November 2025 (OJ L, 2025/2456, 12.12.2025),
read on CELLAR in this run. It reattributes the scientific and technical tasks to the European
Chemicals Agency: applications for exemptions go to the Agency (new Art. 5(3)), with a 45-day
completeness check and a completion time limit of at most 60 days (Art. 5(4)(d)), opinions of the
Committees for Socioeconomic Analysis and Risk Assessment sent to the Commission within 12 months
of completeness (Art. 5(4a)), and a Commission decision on a renewal within 9 months of receipt of
those opinions (Art. 5(5)); it also inserts Arts. 6a to 6c and Annex Va (restriction dossiers).
It applies from 13 August 2027 (its Art. 2). Only the switch of addressee and the time limits of
Art. 5(3) to (5) are modelled, by date; Arts. 6a to 6c are not.

Pending proposals were not checked against their text; none is modelled.

No judgment of the Court of Justice is linked to the act by CELLAR; none is cited.

Checked figures and rules:
* Art. 1: subject matter (protection of human health and the environment).
* Art. 2(1) and Annex I: eleven categories, category 11 being "other EEE not covered by any of the
  categories above". Art. 2(2) is deleted (Directive 2017/2102). Art. 2(4)(a) to (k): the eleven
  exclusions; electric two-wheel vehicles that are not type-approved are not means of transport
  for Art. 2(4)(f).
* Art. 3(1): EEE needs electric currents or electromagnetic fields for at least one intended
  function (Art. 3(2)), with a voltage rating not exceeding 1 000 V AC and 1 500 V DC. Art. 3(5):
  cables have a rated voltage of less than 250 V. Art. 3(20): homogeneous material.
* Art. 4(1), (2) and Annex II: lead, mercury, hexavalent chromium, PBB, PBDE, DEHP, BBP, DBP and
  DIBP at 0.1 % and cadmium at 0.01 % by weight in homogeneous materials.
* Art. 4(3): medical devices and monitoring and control instruments from 22 July 2014, in vitro
  diagnostic medical devices from 22 July 2016, industrial monitoring and control instruments from
  22 July 2017, other EEE outside the scope of Directive 2002/95/EC from 22 July 2019.
* Annex II: the four phthalates apply to medical devices (in vitro included) and monitoring and
  control instruments (industrial included) from 22 July 2021; cables and spare parts for EEE
  placed before 22 July 2019 (those devices and instruments: before 22 July 2021) are carved out;
  DEHP, BBP and DBP do not apply to toys already restricted by entry 51 of Annex XVII to REACH.
* Art. 4(4)(a) to (f): cables and spare parts for EEE placed before 1 July 2006, 22 July 2014,
  22 July 2016, 22 July 2017 and 22 July 2019 by group; (f) exemption benefited from.
* Art. 4(5): reused spare parts from closed-loop business-to-business systems, notified to the
  consumer, usable in EEE placed before 1 July 2016, 22 July 2024, 2026, 2027 and 2029.
* Art. 4(6), Annexes III and IV: exempted applications; a sample of entries is modelled.
* Art. 5(2): new exemptions up to 5 years (categories 1 to 7, 10, 11) or 7 years (categories 8
  and 9), renewable; the exemptions of Annex III as at 21 July 2011 at most 5 years from
  21 July 2011 (categories 1 to 7, 10), 7 years from the Art. 4(3) dates (categories 8 and 9),
  5 years from 22 July 2019 (category 11); Annex IV, 7 years from the Art. 4(3) dates.
* Art. 5(4)(a) and (ba): acknowledgement within 15 days, timeline within 1 month.
* Art. 5(5): renewal application no later than 18 months before expiry; the exemption stays valid
  until the decision. Art. 5(6): on rejection or revocation the exemption expires at the earliest
  12 months and at the latest 18 months after the decision.
* Art. 6(1) and (2): first review before 22 July 2014; contents (a) to (g) of a proposal.
* Arts. 7 to 11: duties of manufacturers (module A internal production control, declaration, CE
  marking, 10-year retention), authorised representatives, importers and distributors;
  requalification as manufacturer (Art. 11).
* Art. 12: identification of suppliers and customers for 10 years from placing on the market.
* Arts. 13 to 16 and Annex VI: declaration of conformity, CE marking under Art. 30 of Regulation
  765/2008 and the placement rules of Art. 15, presumption of conformity.
* Arts. 20 and 22: delegation for 5 years from 21 July 2011, report 6 months before the end;
  objection period of 2 months, extendable by 2 months.
* Arts. 23 to 27: penalties notified and transposition by 2 January 2013, reviews by
  22 July 2014 and 22 July 2021, repeal of Directive 2002/95/EC from 3 January 2013, entry into
  force on the 20th day after publication (21 July 2011).

Differences from the figures given with the task:
* The general phthalate date (22 July 2019 for categories 1 to 7, 10 and 11) is not written in
  Annex II, which gives only the 22 July 2021 date for categories 8 and 9 and the spare-part
  cut-offs. It is the date of application in Art. 2(1) of Delegated Directive 2015/863, read on
  CELLAR in this run.
* Art. 5(5) currently sets no time limit for the Commission's decision on a renewal (Directive
  2017/2102 deleted a passage there, marker M37). A 9-month limit applies only from
  13 August 2027 (Directive 2025/2456).

Not modelled: Art. 2(3) (without prejudice clause), the delegated rules of Art. 4(2), the
substantive criteria of Art. 5(1) beyond Boolean inputs, Art. 5(7) and (8), Art. 6(1) criteria,
Arts. 6a to 6c and Annex Va (Directive 2025/2456), Art. 17 (formal objection), Art. 18 (market
surveillance under Regulation 765/2008), Art. 19 (committee), Art. 21 (revocation), Annex V, most
entries of Annexes III and IV, and maximum amounts inside exemption entries.

Assumptions:
* Old-scope EEE (in the scope of Directive 2002/95/EC) is subject to Art. 4(1) when placed on the
  market from 1 July 2006, the date of Art. 4(4)(a); category 11 EEE is always outside the scope
  of Directive 2002/95/EC; for categories 1 to 7 and 10 it is an input.
* Concentrations are compared by cross-multiplication of masses (any consistent unit): "no more
  than" is inclusive. Limits are expressed in parts per million (1 000 ppm = 0.1 %).
* A cable or spare part is subject to the restriction only if both it and its host EEE are
  (Art. 4(4)); under Art. 4(4)(f) an exemption counts if valid when the host or the part was
  placed on the market.
* "N years from date D" in Art. 5(2) ends on the day before the N-th anniversary of D: this
  matches the dates Annex III prints for categories 8, 9 and 11 (21 July 2021, 2023 and 2024).
  Applied to 21 July 2011 it gives 20 July 2016; no Annex entry anchors that case, and reading
  21 July 2011 as an event whose day is not counted (Art. 3(1) of Regulation 1182/71) would give
  21 July 2016.
* The maximum amounts inside exemption entries (e.g. 4 % lead in entry 6(c)) are not checked: an
  entry relied on exempts the substance in that material.
* A late renewal application does not keep the exemption alive after its printed expiry, but a
  renewal granted on it applies from the date of the decision.
* "No later than 18 months before expiry" (Art. 5(5)) holds when the application date plus
  18 months (end-of-month clamped) is no later than the expiry date; no Reg 1182/71 roll-over.
* Only a timely renewal application keeps the exemption valid after its printed expiry. After a
  rejection, the exemption lasts until the later of its printed expiry and the date set under
  Art. 5(6).
* The procedural periods of Arts. 5(4), 5(5) (as amended) and 22(1) follow Regulation 1182/71.
  The regime of Directive 2025/2456 is chosen by the date the application is received.
-/

namespace EuLaw.Environment.RoHS

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.InternalMarket
open EuLaw.InternalMarket.Accreditation (Role)

/-! ## Dates (Arts. 6, 20, 23 to 27) -/

/-- Art. 27: publication in OJ L 174, 1.7.2011. -/
def published : Date := ⟨2011, 7, 1⟩

/-- Art. 27: entry into force on the 20th day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 27: the Directive entered into force on 21 July 2011. -/
theorem inForce_eq : inForce = ⟨2011, 7, 21⟩ := by decide

/-- Art. 25(1): transposition deadline; Art. 23: notification of penalties, same date. -/
def transposition : Date := ⟨2013, 1, 2⟩

/-- Art. 26: Directive 2002/95/EC is repealed with effect from 3 January 2013. -/
def repealOf2002_95 : Date := ⟨2013, 1, 3⟩

/-- Art. 24(1): scope review by 22 July 2014; Art. 6(1): first review of Annex II before it. -/
def scopeReview : Date := ⟨2014, 7, 22⟩

/-- Art. 24(2): general review by 22 July 2021. -/
def generalReview : Date := ⟨2021, 7, 22⟩

/-- Directive 2025/2456, Art. 2: the Agency regime of Art. 5(3) to (5) applies from
    13 August 2027. -/
def agencyRegimeStart : Date := ⟨2027, 8, 13⟩

/-- Arts. 23 to 27: the dates are in order. -/
theorem dates_ordered :
    published < inForce ∧ inForce < transposition ∧ transposition < repealOf2002_95 ∧
      repealOf2002_95 < scopeReview ∧ scopeReview < generalReview ∧
      generalReview < agencyRegimeStart := by decide

/-! ## Scope (Art. 2, Art. 3(1) and (2), Annex I) -/

/-- Annex I: the categories of EEE. -/
inductive Category where
  /-- 1. Large household appliances. -/
  | largeHousehold
  /-- 2. Small household appliances. -/
  | smallHousehold
  /-- 3. IT and telecommunications equipment. -/
  | itTelecom
  /-- 4. Consumer equipment. -/
  | consumer
  /-- 5. Lighting equipment. -/
  | lighting
  /-- 6. Electrical and electronic tools. -/
  | tools
  /-- 7. Toys, leisure and sports equipment. -/
  | toysLeisureSports
  /-- 8. Medical devices. -/
  | medical
  /-- 9. Monitoring and control instruments including industrial ones. -/
  | monitoringControl
  /-- 10. Automatic dispensers. -/
  | dispensers
  /-- 11. Other EEE not covered by any of the categories above. -/
  | other
  deriving DecidableEq, Repr

/-- Annex I: the number of the category. -/
def Category.number : Category → Nat
  | .largeHousehold => 1 | .smallHousehold => 2 | .itTelecom => 3 | .consumer => 4
  | .lighting => 5 | .tools => 6 | .toysLeisureSports => 7 | .medical => 8
  | .monitoringControl => 9 | .dispensers => 10 | .other => 11

/-- Annex I: all eleven categories. -/
def allCategories : List Category :=
  [.largeHousehold, .smallHousehold, .itTelecom, .consumer, .lighting, .tools,
    .toysLeisureSports, .medical, .monitoringControl, .dispensers, .other]

/-- Annex I: the list is complete and numbered 1 to 11. -/
theorem allCategories_complete (c : Category) :
    c ∈ allCategories ∧ 1 ≤ c.number ∧ c.number ≤ 11 := by
  cases c <;> decide

/-- Art. 3(1): a voltage rating does not exceed 1 000 V AC or 1 500 V DC (the upper limits of the
    Low Voltage Directive, reused). There is no lower limit. -/
def ratingWithinLimit (r : LowVoltage.Rating) : Bool :=
  decide (r.millivolts ≤ LowVoltage.upper r.current)

/-- Art. 3(1): every rating in the Low Voltage Directive band is within the RoHS limit. -/
theorem lvd_band_within (r : LowVoltage.Rating) (h : r.inBand = true) :
    ratingWithinLimit r = true := by
  simp only [LowVoltage.Rating.inBand, Bool.and_eq_true, decide_eq_true_eq] at h
  simp [ratingWithinLimit, h.2]

/-- Art. 3(1) counterexample to the converse: a 3 V DC battery device is EEE for this Directive
    but below the Low Voltage band. -/
theorem battery_device :
    ratingWithinLimit (LowVoltage.volts .dc 3) = true ∧
      (LowVoltage.volts .dc 3).inBand = false := by decide

/-- Art. 3(1): the boundaries, 1 000 V AC in, 1 001 V AC out, 1 500 V DC in, 1 501 V DC out. -/
theorem voltage_boundaries :
    ratingWithinLimit (LowVoltage.volts .ac 1000) = true ∧
      ratingWithinLimit (LowVoltage.volts .ac 1001) = false ∧
      ratingWithinLimit (LowVoltage.volts .dc 1500) = true ∧
      ratingWithinLimit (LowVoltage.volts .dc 1501) = false := by decide

/-- Art. 2(4)(a) to (k): the exclusions. -/
inductive Exclusion where
  /-- (a) Security of Member States, arms, munitions and war material. -/
  | security
  /-- (b) Equipment designed to be sent into space. -/
  | space
  /-- (c) Equipment specifically designed as part of excluded or out-of-scope equipment. -/
  | partOfExcluded
  /-- (d) Large-scale stationary industrial tools (Art. 3(3)). -/
  | largeStationaryIndustrialTool
  /-- (e) Large-scale fixed installations (Art. 3(4)). -/
  | largeFixedInstallation
  /-- (f) Means of transport for persons or goods. -/
  | meansOfTransport
  /-- (g) Non-road mobile machinery made available exclusively for professional use
      (Art. 3(28)). -/
  | professionalNonRoadMachinery
  /-- (h) Active implantable medical devices. -/
  | activeImplantable
  /-- (i) Professionally installed photovoltaic panels for permanent use. -/
  | photovoltaicPanel
  /-- (j) Research and development equipment made available business-to-business only. -/
  | researchAndDevelopment
  /-- (k) Pipe organs. -/
  | pipeOrgan
  deriving DecidableEq, Repr

/-- Arts. 2 to 4: the facts about an item of equipment. -/
structure Equipment where
  /-- Annex I category. -/
  category : Category := .itTelecom
  /-- Art. 3(22): an in vitro diagnostic medical device (category 8). -/
  inVitroDiagnostic : Bool := false
  /-- Art. 3(24): an industrial monitoring and control instrument (category 9). -/
  industrialMonitoring : Bool := false
  /-- Art. 3(1) and (2): needs electric currents or electromagnetic fields for at least one
      intended function. -/
  dependentOnCurrent : Bool := true
  /-- Art. 3(1): the voltage ratings it is designed for. -/
  ratings : List LowVoltage.Rating := [LowVoltage.volts .ac 230]
  /-- Art. 2(4): the exclusions claimed. -/
  exclusions : List Exclusion := []
  /-- Art. 2(4)(f): an electric two-wheel vehicle that is not type-approved. -/
  electricTwoWheelNotTypeApproved : Bool := false
  /-- Art. 4(3): for categories 1 to 7 and 10, the EEE was outside the scope of Directive
      2002/95/EC. -/
  outsideScope2002_95 : Bool := false
  /-- Annex II: a toy already subject to entry 51 of Annex XVII to Regulation 1907/2006. -/
  reachEntry51Toy : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1) and (2): the item is EEE. -/
def Equipment.isEEE (e : Equipment) : Bool :=
  e.dependentOnCurrent && e.ratings.all ratingWithinLimit

/-- Art. 2(4): whether a claimed exclusion applies; (f) does not cover electric two-wheel
    vehicles which are not type-approved. -/
def Exclusion.applies (e : Equipment) : Exclusion → Bool
  | .meansOfTransport => !e.electricTwoWheelNotTypeApproved
  | _ => true

/-- Art. 2(4): the equipment is excluded. -/
def Equipment.excluded (e : Equipment) : Bool := e.exclusions.any (Exclusion.applies e)

/-- Art. 2(1) and (4): the Directive applies (every EEE falls in an Annex I category, category
    11 being residual). -/
def Equipment.inScope (e : Equipment) : Bool := e.isEEE && !e.excluded

/-- Art. 2(4): an applicable exclusion takes the equipment out of scope. -/
theorem exclusion_overrides (e : Equipment) (x : Exclusion) (hx : x ∈ e.exclusions)
    (ha : x.applies e = true) : e.inScope = false := by
  have h : e.excluded = true := List.any_eq_true.mpr ⟨x, hx, ha⟩
  simp [Equipment.inScope, h]

/-- Art. 3(1): equipment not dependent on current is not EEE. -/
theorem not_dependent_out (e : Equipment) (h : e.dependentOnCurrent = false) :
    e.inScope = false := by
  simp [Equipment.inScope, Equipment.isEEE, h]

/-- Art. 3(5): a cable is one with a rated voltage of less than 250 V connecting EEE to the
    outlet or to other EEE (millivolts). -/
def isCable (ratedMillivolts : Nat) (connectsEEE : Bool) : Bool :=
  decide (ratedMillivolts < 250000) && connectsEEE

/-! ## Groups and application dates (Art. 4(3) to (5)) -/

/-- Art. 4(3) and (4): the groups with distinct application dates. -/
inductive Group where
  /-- EEE within the scope of Directive 2002/95/EC (categories 1 to 7 and 10). -/
  | old
  /-- Medical devices other than in vitro diagnostic ones. -/
  | medical
  /-- In vitro diagnostic medical devices. -/
  | inVitroDiagnostic
  /-- Monitoring and control instruments other than industrial ones. -/
  | monitoringControl
  /-- Industrial monitoring and control instruments. -/
  | industrialMonitoring
  /-- All other EEE that was outside the scope of Directive 2002/95/EC. -/
  | otherOutside
  deriving DecidableEq, Repr

/-- Art. 4(3): the group of the equipment (see Assumptions for category 11). -/
def Equipment.group (e : Equipment) : Group :=
  match e.category with
  | .medical => if e.inVitroDiagnostic then .inVitroDiagnostic else .medical
  | .monitoringControl => if e.industrialMonitoring then .industrialMonitoring else .monitoringControl
  | .other => .otherOutside
  | _ => if e.outsideScope2002_95 then .otherOutside else .old

/-- Art. 4(3) and 4(4)(a) to (ea): first placing date from which Art. 4(1) applies. -/
def Group.restrictionFrom : Group → Date
  | .old => ⟨2006, 7, 1⟩
  | .medical | .monitoringControl => ⟨2014, 7, 22⟩
  | .inVitroDiagnostic => ⟨2016, 7, 22⟩
  | .industrialMonitoring => ⟨2017, 7, 22⟩
  | .otherOutside => ⟨2019, 7, 22⟩

/-- Annex II, as replaced by Delegated Directive 2015/863 (its Art. 2(1)): first placing date
    from which the four phthalates are restricted. -/
def Group.phthalatesFrom : Group → Date
  | .medical | .inVitroDiagnostic | .monitoringControl | .industrialMonitoring => ⟨2021, 7, 22⟩
  | _ => ⟨2019, 7, 22⟩

/-- Art. 4(5)(a) to (e): EEE in which reused spare parts may be used must be placed on the market
    before this date. -/
def Group.reuseUntil : Group → Date
  | .old => ⟨2016, 7, 1⟩
  | .medical | .monitoringControl => ⟨2024, 7, 22⟩
  | .inVitroDiagnostic => ⟨2026, 7, 22⟩
  | .industrialMonitoring => ⟨2027, 7, 22⟩
  | .otherOutside => ⟨2029, 7, 22⟩

/-- Art. 4(5): each reuse window is exactly ten years after the restriction date. -/
theorem reuse_ten_years (g : Group) : g.reuseUntil = g.restrictionFrom.addMonths 120 := by
  cases g <;> decide

/-- Annex II and Art. 4(3): the phthalates never apply earlier than the other substances. -/
theorem restrictionFrom_le_phthalatesFrom (g : Group) : g.restrictionFrom ≤ g.phthalatesFrom := by
  cases g <;> decide

/-- Art. 4(3): the dates are staggered: old scope, then medical and monitoring, then in vitro
    diagnostic, industrial, other. -/
theorem staggered :
    Group.old.restrictionFrom < Group.medical.restrictionFrom ∧
      Group.medical.restrictionFrom < Group.inVitroDiagnostic.restrictionFrom ∧
      Group.inVitroDiagnostic.restrictionFrom < Group.industrialMonitoring.restrictionFrom ∧
      Group.industrialMonitoring.restrictionFrom < Group.otherOutside.restrictionFrom := by
  decide

/-! ## Restricted substances (Art. 4(1) and (2), Annex II) -/

/-- Annex II: the restricted substances. -/
inductive Substance where
  /-- Lead. -/
  | lead
  /-- Mercury. -/
  | mercury
  /-- Cadmium. -/
  | cadmium
  /-- Hexavalent chromium. -/
  | hexavalentChromium
  /-- Polybrominated biphenyls. -/
  | pbb
  /-- Polybrominated diphenyl ethers. -/
  | pbde
  /-- Bis(2-ethylhexyl) phthalate. -/
  | dehp
  /-- Butyl benzyl phthalate. -/
  | bbp
  /-- Dibutyl phthalate. -/
  | dbp
  /-- Diisobutyl phthalate. -/
  | dibp
  deriving DecidableEq, Repr

/-- Annex II: the ten substances. -/
def allSubstances : List Substance :=
  [.lead, .mercury, .cadmium, .hexavalentChromium, .pbb, .pbde, .dehp, .bbp, .dbp, .dibp]

/-- Annex II: the four phthalates added by Delegated Directive 2015/863. -/
def Substance.isPhthalate : Substance → Bool
  | .dehp | .bbp | .dbp | .dibp => true
  | _ => false

/-- Annex II: maximum concentration value by weight in homogeneous materials, in parts per
    million (0.1 % = 1 000 ppm; cadmium 0.01 % = 100 ppm). -/
def Substance.maxPpm : Substance → Nat
  | .cadmium => 100
  | _ => 1000

/-- Annex II: cadmium is the only substance with a stricter limit, ten times lower. -/
theorem cadmium_stricter (s : Substance) (h : s ≠ .cadmium) :
    Substance.cadmium.maxPpm * 10 = s.maxPpm := by
  cases s <;> first | rfl | exact absurd rfl h

/-- Art. 4(2), Annex II: the substance mass in a homogeneous material of the given mass is no
    more than the maximum concentration value (same mass unit). -/
def withinLimit (s : Substance) (substanceMass materialMass : Nat) : Bool :=
  decide (substanceMass * 1000000 ≤ s.maxPpm * materialMass)

/-- Art. 4(2): less of the substance never breaks the limit. -/
theorem withinLimit_mono {s : Substance} {m₁ m₂ total : Nat} (hm : m₁ ≤ m₂)
    (h : withinLimit s m₂ total = true) : withinLimit s m₁ total = true := by
  simp only [withinLimit, decide_eq_true_eq] at h ⊢
  exact Nat.le_trans (Nat.mul_le_mul_right 1000000 hm) h

/-- Art. 4(2): "no more than" is inclusive: exactly 0.1 % lead (1 mg in 1 g) is tolerated,
    0.2 % is not; for cadmium 0.01 % is tolerated and 0.1 % is not. -/
theorem limit_boundaries :
    withinLimit .lead 1 1000 = true ∧ withinLimit .lead 2 1000 = false ∧
      withinLimit .cadmium 1 10000 = true ∧ withinLimit .cadmium 1 1000 = false := by decide

/-- Annex II: DEHP, BBP and DBP (not DIBP) do not apply to toys already restricted under
    entry 51 of Annex XVII to Regulation 1907/2006. -/
def toyCarveOut (e : Equipment) (s : Substance) : Bool :=
  e.reachEntry51Toy && (s == .dehp || s == .bbp || s == .dbp)

/-- Art. 4(3) and Annex II: first placing date from which the substance is restricted for the
    equipment. -/
def restrictionStart (e : Equipment) (s : Substance) : Date :=
  if s.isPhthalate then e.group.phthalatesFrom else e.group.restrictionFrom

/-- Art. 4(1) and (3), Annex II: the substance is restricted for the equipment placed on the
    market on `placed`. -/
def restricted (e : Equipment) (placed : Date) (s : Substance) : Bool :=
  decide (restrictionStart e s ≤ placed) && !toyCarveOut e s

/-- Helper for Art. 4(3): the substance-specific start is never before the group start. -/
theorem restrictionFrom_le_start (e : Equipment) (s : Substance) :
    e.group.restrictionFrom ≤ restrictionStart e s := by
  unfold restrictionStart
  split
  · exact restrictionFrom_le_phthalatesFrom _
  · exact Nat.le_refl (e.group.restrictionFrom).toDays

/-- Art. 4(1): once restricted, always restricted for later placings. -/
theorem restricted_mono {e : Equipment} {s : Substance} {d₁ d₂ : Date} (hd : d₁ ≤ d₂)
    (h : restricted e d₁ s = true) : restricted e d₂ s = true := by
  simp only [restricted, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  have h1 : (restrictionStart e s).toDays ≤ d₁.toDays := h.1
  have h2 : d₁.toDays ≤ d₂.toDays := hd
  exact ⟨show (restrictionStart e s).toDays ≤ d₂.toDays by omega, h.2⟩

/-- Art. 4(3): nothing is restricted for equipment placed before its group date. -/
theorem not_restricted_before {e : Equipment} {d : Date} (s : Substance)
    (h : d < e.group.restrictionFrom) : restricted e d s = false := by
  have h1 := restrictionFrom_le_start e s
  have hn : ¬ (restrictionStart e s ≤ d) := by
    intro h3
    have a : e.group.restrictionFrom.toDays ≤ (restrictionStart e s).toDays := h1
    have b : (restrictionStart e s).toDays ≤ d.toDays := h3
    have c : d.toDays < e.group.restrictionFrom.toDays := h
    omega
  simp [restricted, hn]

/-! ## Exemptions (Art. 4(6), Art. 5, Annexes III and IV) -/

/-- Art. 4(6): the Annex listing an exemption. -/
inductive Annex where
  /-- Annex III: applications exempted for all categories unless stated otherwise. -/
  | III
  /-- Annex IV: applications specific to medical devices and monitoring and control
      instruments. -/
  | IV
  deriving DecidableEq, Repr

/-- Art. 5(5) and (6): the outcome of a decision on a renewal application. -/
inductive Outcome where
  /-- Renewed until the new expiry date. -/
  | renewed (newExpiry : Date)
  /-- Rejected; the exemption expires on the date set under Art. 5(6). -/
  | rejected (expiresOn : Date)
  deriving DecidableEq, Repr

/-- Art. 5(3) and (5): a renewal application and, if taken, the decision (date, outcome). -/
structure Renewal where
  /-- Date of the application. -/
  applied : Date
  /-- Art. 5(5): the decision, once taken. -/
  decision : Option (Date × Outcome) := none
  deriving DecidableEq, Repr

/-- Art. 5(5): the renewal application is made no later than 18 months before expiry. -/
def timely (applied expiry : Date) : Bool := decide (applied.addMonths 18 ≤ expiry)

/-- Art. 5(5) and (6): the exemption with printed expiry `printed` is still valid on `d`. -/
def validOn (printed : Date) (r : Option Renewal) (d : Date) : Bool :=
  decide (d ≤ printed) ||
    match r with
    | none => false
    | some r =>
      match r.decision with
      | none => timely r.applied printed
      | some (decided, .renewed newExpiry) =>
        (timely r.applied printed && decide (d < decided)) ||
          (decide (decided ≤ d) && decide (d ≤ newExpiry))
      | some (decided, .rejected e) =>
        timely r.applied printed && (decide (d < decided) || decide (d ≤ e))

/-- Art. 5(6): the expiry date set after a rejection or revocation lies between 12 and 18 months
    after the decision. -/
def rejectionExpiryLawful (decided expiresOn : Date) : Bool :=
  decide (decided.addMonths 12 ≤ expiresOn) && decide (expiresOn ≤ decided.addMonths 18)

/-- Art. 5(5): an earlier application is timely whenever a later one is. -/
theorem timely_mono {a b p : Date} (ha : a.Valid) (hb : b.Valid) (hab : a ≤ b)
    (h : timely b p = true) : timely a p = true := by
  simp only [timely, decide_eq_true_eq] at h ⊢
  have h1 : (a.addMonths 18).toDays ≤ (b.addMonths 18).toDays := Date.addMonths_mono ha hb hab 18
  have h2 : (b.addMonths 18).toDays ≤ p.toDays := h
  show (a.addMonths 18).toDays ≤ p.toDays
  omega

/-- Art. 5(5): a renewal application never shortens an exemption. -/
theorem validOn_of_le {printed d : Date} (r : Option Renewal) (h : d ≤ printed) :
    validOn printed r d = true := by
  simp [validOn, h]

/-- Art. 5(5): while a timely renewal application is pending, the exemption stays valid. -/
theorem pending_valid {a p : Date} (ht : timely a p = true) (d : Date) :
    validOn p (some { applied := a }) d = true := by
  simp [validOn, ht]

/-- Art. 5(6): after a lawful rejection of a timely application, the exemption is valid for at
    least 12 months after the decision. -/
theorem rejection_grace {a p decided e d : Date} (ht : timely a p = true)
    (hl : rejectionExpiryLawful decided e = true) (hd : d ≤ decided.addMonths 12) :
    validOn p (some { applied := a, decision := some (decided, .rejected e) }) d = true := by
  simp only [rejectionExpiryLawful, Bool.and_eq_true, decide_eq_true_eq] at hl
  have h1 : (decided.addMonths 12).toDays ≤ e.toDays := hl.1
  have h2 : d.toDays ≤ (decided.addMonths 12).toDays := hd
  have h3 : d ≤ e := show d.toDays ≤ e.toDays by omega
  simp [validOn, ht, h3]

/-- Art. 4(6), Annexes III and IV: an exemption entry. -/
structure Exemption where
  /-- The entry number, e.g. "III 6(c)". -/
  entry : String
  /-- The Annex. -/
  annex : Annex
  /-- The substances it exempts. -/
  substances : List Substance
  /-- The printed expiry for the equipment, or `none` where the entry does not apply to it. -/
  printedExpiry : Equipment → Option Date
  /-- Art. 5(5): a renewal application, if any. -/
  renewal : Option Renewal := none

/-- Arts. 4(6) and 5(5): the exemption covers the equipment on date `d`. -/
def Exemption.validFor (x : Exemption) (e : Equipment) (d : Date) : Bool :=
  match x.printedExpiry e with
  | none => false
  | some p => validOn p x.renewal d

/-- Annex IV heading: applies only to categories 8 and 9. -/
def annexIVCategory (e : Equipment) : Bool :=
  e.category == .medical || e.category == .monitoringControl

/-- Annex III entry 6(a) (Delegated Directive 2025/2364): lead in steel for machining and
    galvanised steel up to 0.35 %, expiring on 11 December 2026. -/
def exIII_6a : Exemption :=
  { entry := "III 6(a)", annex := .III, substances := [.lead],
    printedExpiry := fun _ => some ⟨2026, 12, 11⟩ }

/-- Annex III entry 6(a)-I: lead in steel for machining up to 0.35 %, all categories, expiring
    on 30 June 2027. -/
def exIII_6aI : Exemption :=
  { entry := "III 6(a)-I", annex := .III, substances := [.lead],
    printedExpiry := fun _ => some ⟨2027, 6, 30⟩ }

/-- Annex III entry 6(c): copper alloy containing up to 4 % lead, expiring on 30 June 2027. -/
def exIII_6c : Exemption :=
  { entry := "III 6(c)", annex := .III, substances := [.lead],
    printedExpiry := fun _ => some ⟨2027, 6, 30⟩ }

/-- Annex III entry 7(a): lead in high melting temperature solders (85 % lead or more), all
    categories, expiring on 30 June 2027. -/
def exIII_7a : Exemption :=
  { entry := "III 7(a)", annex := .III, substances := [.lead],
    printedExpiry := fun _ => some ⟨2027, 6, 30⟩ }

/-- Annex III entry 8(b): cadmium in electrical contacts, categories 8, 9 and 11, expiring on
    21 July 2021 (categories 8 and 9 other than in vitro diagnostic and industrial), 21 July 2023
    (in vitro diagnostic) and 21 July 2024 (industrial monitoring, category 11). -/
def exIII_8b : Exemption :=
  { entry := "III 8(b)", annex := .III, substances := [.cadmium],
    printedExpiry := fun e =>
      match e.category with
      | .medical => some (if e.inVitroDiagnostic then ⟨2023, 7, 21⟩ else ⟨2021, 7, 21⟩)
      | .monitoringControl =>
        some (if e.industrialMonitoring then ⟨2024, 7, 21⟩ else ⟨2021, 7, 21⟩)
      | .other => some ⟨2024, 7, 21⟩
      | _ => none }

/-- Annex III entry 39(b): cadmium in quantum dots deposited on LED chips, all categories,
    expiring on 31 December 2027. -/
def exIII_39b : Exemption :=
  { entry := "III 39(b)", annex := .III, substances := [.cadmium],
    printedExpiry := fun _ => some ⟨2027, 12, 31⟩ }

/-- Annex III entry 46: cadmium and lead in recovered rigid PVC for electrical windows and doors,
    category 11, expiring on 28 May 2028. -/
def exIII_46 : Exemption :=
  { entry := "III 46", annex := .III, substances := [.cadmium, .lead],
    printedExpiry := fun e => if e.category == .other then some ⟨2028, 5, 28⟩ else none }

/-- Annex IV entry 47: the four phthalates in spare parts recovered for the repair of medical
    devices (in vitro diagnostic included), expiring on 21 July 2028; category 8 only. -/
def exIV_47 : Exemption :=
  { entry := "IV 47", annex := .IV, substances := [.dehp, .bbp, .dbp, .dibp],
    printedExpiry := fun e => if e.category == .medical then some ⟨2028, 7, 21⟩ else none }

/-- Annex IV entry 48: lead in BSCCO superconductor cables and wires, expiring on 30 June 2027. -/
def exIV_48 : Exemption :=
  { entry := "IV 48", annex := .IV, substances := [.lead],
    printedExpiry := fun e => if annexIVCategory e then some ⟨2027, 6, 30⟩ else none }

/-- Art. 5(2) first subparagraph: maximum validity in years of a new exemption by category. -/
def maxValidityYears : Category → Nat
  | .medical | .monitoringControl => 7
  | _ => 5

/-- Art. 5(2): the last day of a period of `years` years from `start` (the day before the
    anniversary, see Assumptions). -/
def lastDayOfYears (start : Date) (years : Nat) : Date :=
  Date.ofDays ((start.addMonths (12 * years)).toDays - 1)

/-- Art. 5(2) first subparagraph: a new exemption for the category, from `start` to `expiry`,
    does not exceed the maximum validity. -/
def durationLawful (c : Category) (start expiry : Date) : Bool :=
  decide (expiry ≤ lastDayOfYears start (maxValidityYears c))

/-- Art. 5(2): categories 8 and 9 get the longer period. -/
theorem longer_for_8_9 (c : Category) : 5 ≤ maxValidityYears c ∧
    (maxValidityYears c = 7 ↔ c = .medical ∨ c = .monitoringControl) := by
  cases c <;> decide

/-- Art. 5(2) second subparagraph: maximum expiry of an exemption listed in Annex III as at
    21 July 2011. -/
def legacyAnnexIIIMax (e : Equipment) : Date :=
  match e.category with
  | .medical | .monitoringControl => lastDayOfYears e.group.restrictionFrom 7
  | .other => lastDayOfYears ⟨2019, 7, 22⟩ 5
  | _ => lastDayOfYears inForce 5

/-- Art. 5(2) third subparagraph: maximum expiry of an exemption listed in Annex IV as at
    21 July 2011 (Annex IV concerns categories 8 and 9 only). -/
def legacyAnnexIVMax (e : Equipment) : Option Date :=
  if annexIVCategory e then some (lastDayOfYears e.group.restrictionFrom 7) else none

/-! ## Compliance of homogeneous materials (Art. 3(20), Art. 4) -/

/-- Art. 3(20), Annex II: an amount of a restricted substance in a material. -/
structure Content where
  /-- The substance. -/
  substance : Substance
  /-- Its mass, in the unit of the material mass. -/
  mass : Nat
  deriving DecidableEq, Repr

/-- Art. 3(20): a homogeneous material, its mass, contents and the exemptions relied on. -/
structure HomogeneousMaterial where
  /-- A label. -/
  name : String := ""
  /-- The mass of the material. -/
  mass : Nat
  /-- Annex II substances present. -/
  contents : List Content := []
  /-- Art. 4(6): the Annex III or IV entries relied on for this material. -/
  exemptions : List Exemption := []

/-- Arts. 4(1), (2), (6): the material complies, given which substances are restricted and the
    dates at which exemptions may be assessed. -/
def materialOk (e : Equipment) (isRestricted : Substance → Bool) (exemptionDates : List Date)
    (m : HomogeneousMaterial) : Bool :=
  m.contents.all fun c =>
    !isRestricted c.substance || withinLimit c.substance c.mass m.mass ||
      m.exemptions.any fun x =>
        x.substances.contains c.substance && exemptionDates.any (x.validFor e)

/-- Art. 4(1) to (3), (6): EEE placed on the market on `placed` complies. -/
def eeeComplies (e : Equipment) (placed : Date) (ms : List HomogeneousMaterial) : Bool :=
  !e.inScope || ms.all (materialOk e (restricted e placed) [placed])

/-- Art. 4(1), (4) and Annex II: a cable or spare part placed on `partPlaced` for the repair,
    reuse, updating or upgrading of `host` placed on `hostPlaced` complies; under Art. 4(4)(f)
    an exemption counts if valid at either date. -/
def sparePartComplies (host : Equipment) (hostPlaced partPlaced : Date)
    (ms : List HomogeneousMaterial) : Bool :=
  !host.inScope ||
    ms.all (materialOk host (fun s => restricted host hostPlaced s && restricted host partPlaced s)
      [hostPlaced, partPlaced])

/-- Art. 4(5): a reused spare part recovered from `source` (placed on `sourcePlaced`) and used in
    EEE placed on `targetPlaced` is outside Art. 4(1). -/
def reusedSparePartExempt (source : Equipment) (sourcePlaced targetPlaced : Date)
    (closedLoopB2B notifiedToConsumer : Bool) : Bool :=
  closedLoopB2B && notifiedToConsumer &&
    ((decide (sourcePlaced < ⟨2006, 7, 1⟩) && decide (targetPlaced < ⟨2016, 7, 1⟩)) ||
      (decide (sourcePlaced < source.group.restrictionFrom) &&
        decide (targetPlaced < source.group.reuseUntil)))

/-- Art. 4(4)(a) to (ea): a spare part for EEE placed before its group date is free of Art. 4(1),
    whatever it contains. -/
theorem sparePart_before_cutoff (host : Equipment) (hostPlaced partPlaced : Date)
    (ms : List HomogeneousMaterial) (h : hostPlaced < host.group.restrictionFrom) :
    sparePartComplies host hostPlaced partPlaced ms = true := by
  unfold sparePartComplies
  apply Bool.or_eq_true_iff.mpr
  right
  apply List.all_eq_true.mpr
  intro m _
  unfold materialOk
  apply List.all_eq_true.mpr
  intro c _
  simp [not_restricted_before c.substance h]

/-- Art. 4(5): without a closed-loop business-to-business system there is no reuse relief. -/
theorem reuse_needs_closed_loop (s : Equipment) (a b : Date) (n : Bool) :
    reusedSparePartExempt s a b false n = false := by
  simp [reusedSparePartExempt]

/-! ## Example equipment -/

/-- Annex I category 3: a laptop (old scope). -/
def laptop : Equipment := {}

/-- Annex I category 8: an MRI scanner. -/
def mriScanner : Equipment := { category := .medical, ratings := [LowVoltage.volts .ac 400] }

/-- Annex I category 8: an in vitro diagnostic analyser. -/
def ivdAnalyser : Equipment := { category := .medical, inVitroDiagnostic := true }

/-- Annex I category 9: a room thermostat (not industrial). -/
def thermostat : Equipment := { category := .monitoringControl }

/-- Annex I category 9: an industrial programmable controller (Art. 3(24)). -/
def industrialController : Equipment :=
  { category := .monitoringControl, industrialMonitoring := true, ratings := [LowVoltage.volts .dc 24] }

/-- Annex I category 11: an electric bicycle without type-approval (Art. 2(4)(f)). -/
def eBike : Equipment :=
  { category := .other, ratings := [LowVoltage.volts .dc 36],
    exclusions := [.meansOfTransport], electricTwoWheelNotTypeApproved := true }

/-- Art. 2(4)(f): a type-approved electric car. -/
def electricCar : Equipment :=
  { category := .other, ratings := [LowVoltage.volts .dc 800], exclusions := [.meansOfTransport] }

/-- Annex I category 7 and Annex II: a toy subject to REACH entry 51. -/
def toyRobot : Equipment :=
  { category := .toysLeisureSports, ratings := [LowVoltage.volts .dc 6], reachEntry51Toy := true }

/-- Art. 2(4)(f): the non-type-approved e-bike is in scope, the car is excluded. -/
theorem ebike_in_car_out : eBike.inScope = true ∧ electricCar.inScope = false := by decide

/-- Art. 5(2) second subparagraph anchored on Annex III entry 8(b): its printed dates are the
    maximum legacy validity for categories 8, 9 and 11. -/
theorem legacy_matches_8b :
    exIII_8b.printedExpiry mriScanner = some (legacyAnnexIIIMax mriScanner) ∧
      exIII_8b.printedExpiry ivdAnalyser = some (legacyAnnexIIIMax ivdAnalyser) ∧
      exIII_8b.printedExpiry thermostat = some (legacyAnnexIIIMax thermostat) ∧
      exIII_8b.printedExpiry industrialController =
        some (legacyAnnexIIIMax industrialController) ∧
      exIII_8b.printedExpiry eBike = some (legacyAnnexIIIMax eBike) := by decide

/-- Annex II: DIBP stays restricted for a REACH entry 51 toy while DEHP does not. -/
theorem toy_dibp_restricted :
    restricted toyRobot ⟨2020, 1, 1⟩ .dibp = true ∧
      restricted toyRobot ⟨2020, 1, 1⟩ .dehp = false := by decide

/-- Art. 4(2) counterexample: the test is per homogeneous material. A solder joint of 1 000 mg
    with 2 mg lead fails although the whole 100 000 mg board averages 0.002 %. -/
theorem per_material_not_average :
    withinLimit .lead 2 100000 = true ∧
      eeeComplies laptop ⟨2026, 1, 1⟩
        [{ name := "solder", mass := 1000, contents := [⟨.lead, 2⟩] },
         { name := "board", mass := 99000 }] = false := by decide

/-- Non-vacuity witness for Arts. 4 and 5: the same solder passes under Annex III entry 7(a)
    before 30 June 2027 and fails after it without a renewal application. -/
theorem exemption_witness :
    eeeComplies laptop ⟨2026, 1, 1⟩
        [{ name := "solder", mass := 1000, contents := [⟨.lead, 900⟩], exemptions := [exIII_7a] }]
      = true ∧
      eeeComplies laptop ⟨2027, 7, 1⟩
        [{ name := "solder", mass := 1000, contents := [⟨.lead, 900⟩], exemptions := [exIII_7a] }]
      = false := by decide

/-! ## Exemption procedure (Art. 5(3) to (5), Directive 2025/2456) -/

/-- Art. 5(3): the addressee of an application. -/
inductive Addressee where
  /-- The Commission (text in force until 12 August 2027). -/
  | commission
  /-- The European Chemicals Agency (Directive 2025/2456, from 13 August 2027). -/
  | agency
  deriving DecidableEq, Repr

/-- Art. 5(3), as amended by Directive 2025/2456 from 13 August 2027: the addressee of an
    application received on `received`. -/
def addressee (received : Date) : Addressee :=
  if received < agencyRegimeStart then .commission else .agency

/-- Art. 5(4)(a), both versions: acknowledgement of receipt within 15 days. -/
def acknowledgementDeadline (hol : List Date) (received : Date) : Date :=
  periodEndDate hol received (.days 15)

/-- Art. 5(4)(ba): timeline for the decision within 1 month (Commission regime only). -/
def timelineDeadline (hol : List Date) (received : Date) : Option Date :=
  if addressee received = .commission then some (periodEndDate hol received (.months 1))
  else none

/-- Art. 5(4)(d), Directive 2025/2456: request to complete the application within 45 days
    (Agency regime only). -/
def completenessDeadline (hol : List Date) (received : Date) : Option Date :=
  if addressee received = .agency then some (periodEndDate hol received (.days 45)) else none

/-- Art. 5(4)(d)(ii), Directive 2025/2456: the time limit set for completion is at most 60 days
    (extendable on reasoned request). -/
def completionLimitLawful (days : Nat) (extended : Bool) : Bool := extended || decide (days ≤ 60)

/-- Art. 5(4a), Directive 2025/2456: the Agency sends the final opinions within 12 months of the
    date the application is complete. -/
def opinionsDeadline (hol : List Date) (complete : Date) : Date :=
  periodEndDate hol complete (.months 12)

/-- Art. 5(5), Directive 2025/2456: decision on a renewal within 9 months of receipt of the
    opinions; none under the text in force before 13 August 2027. -/
def renewalDecisionDeadline (hol : List Date) (received opinionsReceived : Date) : Option Date :=
  if addressee received = .agency then some (periodEndDate hol opinionsReceived (.months 9))
  else none

/-- Art. 5(5) and Directive 2025/2456: no decision deadline under the current text. -/
theorem no_decision_deadline_now (hol : List Date) (o : Date) :
    renewalDecisionDeadline hol ⟨2026, 12, 11⟩ o = none := by
  simp [renewalDecisionDeadline, addressee]; decide

/-! ## Review (Art. 6) and delegation (Arts. 20 and 22) -/

/-- Art. 6(2): the minimum contents of a proposal to review Annex II, points (a) to (g). -/
structure ReviewProposal where
  /-- (a) Precise and clear wording. -/
  wording : Bool := true
  /-- (b) References and scientific evidence. -/
  evidence : Bool := true
  /-- (c) Use of the substance in EEE. -/
  useInEEE : Bool := true
  /-- (d) Detrimental effects and exposure. -/
  effects : Bool := true
  /-- (e) Substitutes and alternatives. -/
  substitutes : Bool := true
  /-- (f) Justification of a Union-wide restriction. -/
  unionWide : Bool := true
  /-- (g) Socioeconomic assessment. -/
  socioeconomic : Bool := true
  deriving DecidableEq, Repr

/-- Art. 6(2): the proposal contains every required item. -/
def ReviewProposal.complete (p : ReviewProposal) : Bool :=
  p.wording && p.evidence && p.useInEEE && p.effects && p.substitutes && p.unionWide &&
    p.socioeconomic

/-- Art. 20(1): end of the `k`-th 5-year delegation period (tacitly extended), from
    21 July 2011. -/
def delegationPeriodEnd (k : Nat) : Date := inForce.addMonths (60 * (k + 1))

/-- Art. 20(1): the Commission's report on the delegation, at the latest 6 months before the end
    of the period. -/
def delegationReportDeadline (k : Nat) : Date := inForce.addMonths (60 * (k + 1) - 6)

/-- Art. 22(1): end of the objection period to a delegated act notified on `notified`: 2 months,
    extended by 2 months at the initiative of Parliament or Council. -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Date :=
  periodEndDate hol notified (.months (if extended then 4 else 2))

/-- Art. 22(2) and (3): the delegated act may enter into force once the period has run without
    objection, or earlier if both institutions announce they will not object. -/
def mayEnterIntoForce (hol : List Date) (notified today : Date) (extended objected : Bool)
    (bothWaived : Bool) : Bool :=
  !objected && (bothWaived || decide (objectionEnd hol notified extended < today))

/-- Art. 22(3): an objection always blocks entry into force. -/
theorem objection_blocks (hol : List Date) (n t : Date) (e w : Bool) :
    mayEnterIntoForce hol n t e true w = false := by
  simp [mayEnterIntoForce]

/-! ## Economic operators (Arts. 7 to 12) -/

/-- Arts. 7(a) to (c), (g), (h): the manufacturer's file before placing on the market. -/
structure ManufacturerFile where
  /-- Art. 7(a): designed and manufactured in accordance with Art. 4. -/
  designedPerArt4 : Bool := true
  /-- Art. 7(b): technical documentation drawn up. -/
  technicalDocumentation : Bool := true
  /-- Art. 7(b): internal production control, module A of Annex II to Decision 768/2008. -/
  internalProductionControl : Bool := true
  /-- Art. 7(c) and 13(2): an at least as stringent procedure under other Union legislation. -/
  atLeastAsStringentProcedure : Bool := false
  /-- Art. 7(c): EU declaration of conformity drawn up. -/
  declarationOfConformity : Bool := true
  /-- Arts. 7(c), 14 and 15: the CE marking. -/
  ce : LowVoltage.CEFacts := {}
  /-- Art. 7(g): type, batch or serial number. -/
  identification : Bool := true
  /-- Art. 7(h): name, trade name or mark and a single contact address. -/
  nameAndAddress : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 14 and 15: the CE marking is correctly affixed (Art. 30 of Regulation 765/2008;
    visibly, legibly and indelibly to the EEE or its data plate, otherwise to the packaging and
    the accompanying documents, before placing on the market). The rules are those of the Low
    Voltage Directive, reused. -/
def ceOk (c : LowVoltage.CEFacts) : Bool := LowVoltage.ceMarkingOk c

/-- Art. 7(a) to (c), (g), (h): the manufacturer may place the EEE on the market. -/
def ManufacturerFile.mayPlace (m : ManufacturerFile) : Bool :=
  m.designedPerArt4 && m.technicalDocumentation &&
    (m.internalProductionControl || m.atLeastAsStringentProcedure) &&
    m.declarationOfConformity && ceOk m.ce && m.identification && m.nameAndAddress

/-- Art. 15(1): marking only the packaging is not enough when marking the EEE is impossible. -/
theorem packaging_alone_insufficient :
    ceOk { onProductPossible := false, places := [.packaging] } = false ∧
      ceOk { onProductPossible := false, places := [.packaging, .accompanyingDocuments] } =
        true := by decide

/-- Art. 15(2): a CE marking affixed after placing on the market does not satisfy Art. 7(c). -/
theorem late_ce_blocks :
    ({ ce := { beforePlacing := false } } : ManufacturerFile).mayPlace = false := by decide

/-- Art. 9(a) to (d): what the importer checks before placing on the market. -/
structure ImporterCheck where
  /-- Art. 9(b): the manufacturer carried out the conformity assessment. -/
  conformityAssessment : Bool := true
  /-- Art. 9(b): technical documentation drawn up. -/
  technicalDocumentation : Bool := true
  /-- Art. 9(b): CE marking borne. -/
  bearsCE : Bool := true
  /-- Art. 9(b): accompanied by the required documents. -/
  requiredDocuments : Bool := true
  /-- Art. 9(b) with Art. 7(g) and (h): identification and manufacturer's address. -/
  manufacturerIdentification : Bool := true
  /-- Art. 9(d): the importer's own name and address. -/
  ownNameAndAddress : Bool := true
  /-- Art. 9(c): the importer considers or has reason to believe the EEE does not conform to
      Art. 4. -/
  reasonToDoubt : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(a) to (d): the importer may place the EEE on the market. -/
def ImporterCheck.mayPlace (c : ImporterCheck) : Bool :=
  c.conformityAssessment && c.technicalDocumentation && c.bearsCE && c.requiredDocuments &&
    c.manufacturerIdentification && c.ownNameAndAddress && !c.reasonToDoubt

/-- Art. 9(c): doubt about conformity bars placing on the market. -/
theorem importer_doubt_blocks (c : ImporterCheck) (h : c.reasonToDoubt = true) :
    c.mayPlace = false := by
  simp [ImporterCheck.mayPlace, h]

/-- Art. 10(a) and (b): what the distributor verifies before making the EEE available. -/
structure DistributorCheck where
  /-- Art. 10(a): CE marking borne. -/
  bearsCE : Bool := true
  /-- Art. 10(a): documents in a language easily understood by end-users there. -/
  documentsInLanguage : Bool := true
  /-- Art. 10(a): Art. 7(g) and (h) and Art. 9(d) complied with. -/
  operatorDetails : Bool := true
  /-- Art. 10(b): reason to believe the EEE does not conform to Art. 4. -/
  reasonToDoubt : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(a) and (b): the distributor may make the EEE available. -/
def DistributorCheck.mayMakeAvailable (c : DistributorCheck) : Bool :=
  c.bearsCE && c.documentsInLanguage && c.operatorDetails && !c.reasonToDoubt

/-- Art. 10(a): no CE marking, no making available. -/
theorem distributor_needs_ce (c : DistributorCheck) (h : c.bearsCE = false) :
    c.mayMakeAvailable = false := by
  simp [DistributorCheck.mayMakeAvailable, h]

/-- Art. 11: an importer or distributor placing EEE under its own name or trademark, or
    modifying it so that compliance may be affected, is a manufacturer (the rule of the Low
    Voltage Directive, reused). -/
def effectiveRole (r : Role) (ownNameOrMark modifiesAffectingCompliance : Bool) : Role :=
  LowVoltage.effectiveRole r ownNameOrMark modifiesAffectingCompliance

/-- Art. 11: an own-brand importer becomes a manufacturer. -/
theorem ownBrand_importer : effectiveRole .importer true false = .manufacturer := by decide

/-- Art. 8(a): the duties of Art. 7(a) and the drawing up of the technical documentation may not
    be delegated to the authorised representative. -/
def mandatable (designAndManufacture drawUpTechnicalDocumentation : Bool) : Bool :=
  !designAndManufacture && !drawUpTechnicalDocumentation

/-- Arts. 7(d), 8(b), 9(g): end of the 10-year retention of the declaration and technical
    documentation (manufacturer and representative keep both, the importer a copy of the
    declaration), as for the Low Voltage Directive. -/
def retentionEnd (placed : Date) : Date := LowVoltage.retentionEnd placed

/-- Arts. 7(d), 8(b), 9(g): the documents each operator keeps. -/
def keeps (r : Role) : List LowVoltage.Document := LowVoltage.keeps r

/-- Art. 12: end of the duty to identify suppliers and customers: 10 years following placing
    on the market of the EEE (for both, unlike Art. 11 of the Low Voltage Directive). -/
def identificationEnd (placed : Date) : Date := placed.addMonths 120

/-- Arts. 7(d) and 12: both periods end on the same day. -/
theorem identification_eq_retention (d : Date) : identificationEnd d = retentionEnd d := rfl

/-- Art. 7(d): the retention period never ends before placing on the market. -/
theorem placed_le_retentionEnd {d : Date} (h : d.Valid) : d ≤ retentionEnd d :=
  Date.toDays_le_addMonths h 120

/-! ## Declaration of conformity and presumption (Arts. 13 and 16, Annex VI) -/

/-- Art. 13 and Annex VI: the elements of the EU declaration of conformity. -/
structure Declaration where
  /-- Annex VI(1): unique identification of the EEE. -/
  uniqueId : Bool := true
  /-- Annex VI(2): name and address of the manufacturer or representative. -/
  nameAndAddress : Bool := true
  /-- Annex VI(3): issued under the sole responsibility of the manufacturer. -/
  soleResponsibility : Bool := true
  /-- Annex VI(4): object allowing traceability. -/
  object : Bool := true
  /-- Annex VI(5) and Art. 13(1): statement of conformity with this Directive (Art. 4). -/
  conformityStatement : Bool := true
  /-- Annex VI(6): references to harmonised standards or specifications, where applicable. -/
  references : Bool := true
  /-- Annex VI: signed, with place and date of issue. -/
  signed : Bool := true
  /-- Art. 13(2): translated into the language required by the Member State. -/
  translated : Bool := true
  /-- Art. 13(2): kept updated. -/
  updated : Bool := true
  deriving DecidableEq, Repr

/-- Art. 13(1) and (2), Annex VI: the declaration is complete. -/
def Declaration.valid (d : Declaration) : Bool :=
  d.uniqueId && d.nameAndAddress && d.soleResponsibility && d.object && d.conformityStatement &&
    d.references && d.signed && d.translated && d.updated

/-- Art. 16(1): EEE bearing the CE marking is presumed to comply absent evidence to the
    contrary; Art. 16(2): so are materials, components and EEE tested or assessed under
    harmonised standards whose references are published in the Official Journal. -/
def presumedCompliant (bearsCE harmonisedStandardPublished contraryEvidence : Bool) : Bool :=
  !contraryEvidence && (bearsCE || harmonisedStandardPublished)

/-- Art. 16(1): contrary evidence rebuts the presumption. -/
theorem presumption_rebuttable (a b : Bool) : presumedCompliant a b true = false := by
  simp [presumedCompliant]

/-! ### Art. 19 of 32011L0065: committee procedure -/

/-- Art. 19(1) of 32011L0065: the Commission is assisted by the committee set up pursuant to Article 39 of Directive 2008/98/EC, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art19Committee : String := "the committee set up pursuant to Article 39 of Directive 2008/98/EC"

/-- Art. 19(2) of 32011L0065: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art19ExaminationProcedure : Bool := true

/-- Art. 19(2) of 32011L0065: no provision that a missing opinion bars adoption. -/
def art19NoOpinionBars : Bool := false

end EuLaw.Environment.RoHS

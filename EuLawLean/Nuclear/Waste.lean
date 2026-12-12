import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.Population2026
import EuLawLean.Energy.Nuclear

/-!
# Spent fuel and radioactive waste: management and shipments

Two Council Directives under the Euratom Treaty, texts retrieved from CELLAR on 11 December 2026:

* Council Directive 2011/70/Euratom of 19 July 2011 establishing a Community framework for the
  responsible and safe management of spent fuel and radioactive waste, OJ L 199, 2.8.2011,
  p. 48, ELI <https://eur-lex.europa.eu/eli/dir/2011/70/oj>, CELEX 32011L0070.
* Council Directive 2006/117/Euratom of 20 November 2006 on the supervision and control of
  shipments of radioactive waste and spent fuel, OJ L 337, 5.12.2006, p. 21,
  ELI <https://eur-lex.europa.eu/eli/dir/2006/117/oj>, CELEX 32006L0117.

and, for the standard document of Art. 17 of 2006/117, Commission Decision 2008/312/Euratom of
5 March 2008, OJ L 107, 17.4.2008, p. 32 (CELEX 32008D0312).

## Legal status on 11 December 2026

* 2011/70: in force (CELLAR: in force, entry into force 22 August 2011, no end of validity).
  Never amended; the only consolidated version is the original text (02011L0070-20110822).
  Three corrigenda exist (32011L0070R(01) Lithuanian and Czech, R(02) Hungarian, R(03)
  Slovak); none concerns the English text.
* 2006/117: in force (CELLAR: entry into force 25 December 2006), never amended, no corrigendum,
  no consolidation. It repealed Directive 92/3/Euratom from 25 December 2008 (Art. 23).
* Its references to Directive 96/29/Euratom (exemption levels of Art. 3(2)(a) and (b), the
  "sealed source" of Art. 5(14)) now run to Directive 2013/59/Euratom (Art. 107 of that
  Directive and its correlation table; exemption values of its Annex VII).
* Art. 16(1)(b) of 2006/117 refers to the Cotonou ACP-EC Agreement. Cotonou has been succeeded
  by the Samoa Agreement (signed 15 November 2023, provisionally applied since 1 January 2024).
  Assumption: the ban covers the non-Member State parties to the ACP-EU partnership agreement in
  force; the model takes that membership as an input flag.
* No pending Commission proposal to amend either Directive was found.

## Provisions modelled

2011/70: scope and exclusions (Art. 2), ultimate responsibility of the Member State of
generation, kept when material is shipped for processing (Art. 4(1), (2)), disposal in the
Member State of generation unless an agreement is in force, and the export conditions to third
countries (Art. 4(4)) with the Art. 2(3) exceptions (Krško only between Slovenia and Croatia);
contents of the national framework (Art. 5(1)) and of national programmes (Art. 12(1));
functional separation of the regulator (Art. 6(2)); licensing and non-delegable prime
responsibility (Arts. 5(1)(c), 7(1)); funding (Arts. 4(3)(e), 9); transparency (Art. 10(1));
the Commission's six months and the Member State's six months (Art. 13); reports every three
years from 23 August 2015 (Art. 14(1)); self-assessments and peer reviews at least every ten
years (Art. 14(3)); transposition and first programme dates and the spent-fuel opt-out of seven
Member States (Art. 15).

2006/117: scope thresholds and exclusions (Art. 1); shipment types MM, IM, ME and TT
(Arts. 6, 13, 14, 15 and the standard document); applicant and authorising authority; batch
applications (Art. 6(2)); acknowledgement of the application within 20 + 10 days (Art. 8);
consent within two months, extension by one month, tacit consent (Art. 9(1), (2)); admissible
grounds for refusal and conditions (Art. 9(3)); reshipment (Art. 9(4)); authorisation and its
validity of at most three years (Art. 10); acknowledgement of receipt of a shipment within 15
days (Arts. 11, 13(4), 14(4), 15(4)); liability for costs of failed shipments (Arts. 12(3),
13(6), 14(5), 15(5)); prohibited exports (Art. 16); standard document sections (Art. 17,
Decision 2008/312); reports every three years from 25 December 2011 (Art. 20); transposition,
repeal and transitional rule (Arts. 22 to 24).

## Arithmetic and assumptions

* Activities in becquerels and activity concentrations in Bq/kg are natural numbers. The
  exemption values (2013/59 Annex VII, Table B, by nuclide) are inputs: this file does not copy
  the nuclide table. "Exceed" is read as strictly greater, and both the quantity and the
  concentration must exceed (Art. 1(2)(b): "the quantities and concentration"). For mixtures,
  the caller supplies the aggregate comparison.
* Time limits follow Reg. 1182/71, which applies to Council acts under the Euratom Treaty
  (holidays are an input list). The consent period of Art. 9(1) is two months from the
  acknowledgement; the further month is read as running from the (unextended) last day of the
  two months ("in addition to the period"), with Art. 3(4) applied once at the end. The
  alternative reading (three months from the acknowledgement) gives a different date for
  acknowledgements at the end of a month; see `extension_readings_differ`.
* Tacit consent (Art. 9(2)) is available to Member States of destination and transit where
  Art. 9 applies (MM, IM, TT). For exports, Art. 15(2) refers to Art. 8 only, so no consent is
  deemed (reading of the text). A reply received after the deemed consent arose is ignored.
* The extension is modelled as the full month (the text allows "not more than one month").
* Self-assessments and peer reviews: the Directive fixes no starting date; the model counts the
  first ten years from the transposition deadline (23 August 2013).
* "Adequate financial resources ... available when needed" (Art. 9) is read as: at each step of
  the cost profile of the national programme (Art. 12(1)(h)), cumulative resources cover
  cumulative costs. This reading is an assumption; the Directive sets no method.

Not modelled: the narrative content of the safety demonstration (Art. 7(3)), training (Art. 8),
the advisory committee (Art. 21 of 2006/117), the transmission platform (Art. 19), the language
regime of Art. 17(3).
-/

namespace EuLaw.Nuclear.Waste

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-! ## Countries -/

/-- A country: a Member State or a third country (identified by a number). -/
inductive Country where
  | ms (s : MemberState)
  | third (id : Nat)
  deriving DecidableEq, Repr

/-- Whether a country is a Member State. -/
def Country.isMS : Country → Bool
  | .ms _ => true
  | .third _ => false

/-- Report dates every three years on a fixed day: valid dates. -/
theorem fixed_day_valid (y m d : Nat) (hy : 1 ≤ y) (hm : m = 8 ∨ m = 12) (hd1 : 1 ≤ d)
    (hd : d ≤ 31) : (Date.mk y m d).Valid := by
  rcases hm with rfl | rfl <;>
    simp [Date.Valid, daysInMonth] <;> omega

/-! ## Directive 2011/70/Euratom: management of spent fuel and radioactive waste -/

namespace Framework

/-- Publication in the OJ: 2 August 2011. -/
def publication : Date := ⟨2011, 8, 2⟩

/-- Art. 16: entry into force on the 20th day following publication: 22 August 2011. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 15(1): transposition "before 23 August 2013": the last day is 22 August 2013. -/
def transpositionLastDay : Date := ⟨2013, 8, 22⟩

/-- Art. 15(4): first notification of the national programme "not later than 23 August 2015". -/
def firstProgrammeDeadline : Date := ⟨2015, 8, 23⟩

/-- Art. 14(1): implementation reports "for the first time by 23 August 2015, and every 3 years
    thereafter": the `n`-th report after the first. -/
def reportDue (n : Nat) : Date := ⟨2015 + 3 * n, 8, 23⟩

/-- Art. 14(1): report dates strictly increase. -/
theorem reportDue_lt (n : Nat) : reportDue n < reportDue (n + 1) :=
  Date.toDays_lt_of_key_lt (fixed_day_valid _ _ _ (by omega) (.inl rfl) (by omega) (by omega))
    (fixed_day_valid _ _ _ (by omega) (.inl rfl) (by omega) (by omega))
    (by simp only [reportDue, Date.key]; omega)

/-- The first report due on or after a date (searching the next 50 cycles). -/
def nextReport (d : Date) : Option Date :=
  ((List.range 50).map reportDue).find? (fun r => decide (d ≤ r))

/-! ### Scope (Art. 2) -/

/-- What is being managed. -/
inductive Origin where
  | civilian
  | military
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): spent fuel and radioactive waste from civilian activities, except
    extractive-industry waste under Directive 2006/21/EC and authorised releases. -/
def inScope (origin : Origin) (extractiveWaste authorisedRelease : Bool) : Bool :=
  origin == .civilian && !extractiveWaste && !authorisedRelease

/-! ### Responsibility (Art. 4(1), (2)) -/

/-- Why material leaves the Member State of generation. -/
inductive Purpose where
  | processing
  | reprocessing
  | disposal
  deriving DecidableEq, Repr

/-- A movement of spent fuel or waste. -/
structure Movement where
  dest : Country
  purpose : Purpose
  deriving DecidableEq, Repr

/-- Art. 4(1), (2): ultimate responsibility lies with the Member State in which the material was
    generated; shipments for processing or reprocessing leave it there, including for
    by-product waste. A shipment for disposal under an Art. 4(4) agreement is the only movement
    for which the Directive is silent; the model keeps the State of generation (assumption). -/
def ultimatelyResponsible (generatedIn : MemberState) (_moves : List Movement) : MemberState :=
  generatedIn

/-- Art. 4(2): shipping for processing or reprocessing, to a Member State or a third country,
    never moves ultimate responsibility. -/
theorem processing_keeps_responsibility (g : MemberState) (moves : List Movement) (m : Movement)
    (_h : m.purpose = .processing ∨ m.purpose = .reprocessing) :
    ultimatelyResponsible g (moves ++ [m]) = ultimatelyResponsible g moves := rfl

/-! ### Disposal abroad (Art. 4(4)) and its exceptions (Art. 2(3)) -/

/-- Art. 2(3): the three cases to which Art. 4(4) does not apply. -/
inductive Exception where
  /-- (a) repatriation of disused sealed sources to a supplier or manufacturer. -/
  | disusedSourceRepatriation
  /-- (b) research reactor spent fuel to a country where such fuel is supplied or made. -/
  | researchReactorFuel
  /-- (c) waste and spent fuel of the Krško plant, shipped between `src` and `dst`. -/
  | krsko (src dst : MemberState)
  deriving DecidableEq, Repr

/-- Art. 2(3)(c): the Krško exception covers only shipments between Slovenia and Croatia. -/
def Exception.valid : Exception → Bool
  | .disusedSourceRepatriation | .researchReactorFuel => true
  | .krsko a b => (a == .slovenia && b == .croatia) || (a == .croatia && b == .slovenia)

/-- Facts relevant to disposal outside the Member State of generation. -/
structure DisposalAbroad where
  /-- An agreement between the Member State and the other country, taking account of the
      Commission criteria under Art. 16(2) of 2006/117, in force at the time of shipment. -/
  agreementInForce : Bool
  /-- The exporting Member State informed the Commission of the agreement (third countries). -/
  commissionInformed : Bool
  /-- (a) agreement with the Community, or party to the Joint Convention. -/
  agreementOrJointConvention : Bool
  /-- (b) programmes with a level of safety equivalent to the Directive. -/
  equivalentProgrammes : Bool
  /-- (c) the disposal facility is authorised for that waste ... -/
  facilityAuthorised : Bool
  /-- ... and operating before the shipment ... -/
  facilityOperating : Bool
  /-- ... and managed under the destination's programme. -/
  facilityManagedPerProgramme : Bool
  deriving DecidableEq, Repr

/-- Art. 4(4): conditions for disposing of waste in `dest`, generated in Member State `gen`. -/
def art4_4 (gen : MemberState) (dest : Country) (d : DisposalAbroad) : Bool :=
  if dest = .ms gen then true
  else d.agreementInForce &&
    (dest.isMS ||
      (d.commissionInformed && d.agreementOrJointConvention && d.equivalentProgrammes &&
        d.facilityAuthorised && d.facilityOperating && d.facilityManagedPerProgramme))

/-- Art. 4(4) with the Art. 2(3) exceptions. -/
def disposalLawful (gen : MemberState) (dest : Country) (exc : Option Exception)
    (d : DisposalAbroad) : Bool :=
  match exc with
  | some e => e.valid || art4_4 gen dest d
  | none => art4_4 gen dest d

/-- Art. 4(4): without an agreement in force, waste is disposed of where it was generated. -/
theorem no_agreement_home_only (gen : MemberState) (dest : Country) (d : DisposalAbroad)
    (h : d.agreementInForce = false) (hd : dest ≠ .ms gen) :
    disposalLawful gen dest none d = false := by
  simp [disposalLawful, art4_4, hd, h]

/-- Art. 4(4)(c): a third-country facility not yet operating at the time of shipment is never
    acceptable, whatever the agreement. -/
theorem third_country_needs_operating_facility (gen : MemberState) (n : Nat)
    (d : DisposalAbroad) (h : d.facilityOperating = false) :
    disposalLawful gen (.third n) none d = false := by
  simp [disposalLawful, art4_4, Country.isMS, h]

/-- Art. 2(3)(c): the Krško exception does not extend to a shipment from Slovenia to Austria. -/
theorem krsko_only_si_hr : (Exception.krsko .slovenia .austria).valid = false := by decide

/-! ### National framework (Art. 5(1)) and national programme (Art. 12(1)) -/

/-- The eight elements of the national framework, Art. 5(1)(a) to (h). -/
inductive FrameworkItem where
  | nationalProgramme | safetyArrangements | licensing | controlAndInspection
  | enforcement | allocationOfResponsibility | publicInformation | financingScheme
  deriving DecidableEq, Repr

/-- All Art. 5(1) items. -/
def frameworkItems : List FrameworkItem :=
  [.nationalProgramme, .safetyArrangements, .licensing, .controlAndInspection, .enforcement,
   .allocationOfResponsibility, .publicInformation, .financingScheme]

/-- The eleven contents of a national programme, Art. 12(1)(a) to (k). -/
inductive ProgrammeItem where
  | objectives | milestones | inventory | concepts | postClosure | research
  | responsibilityAndKPIs | costAssessment | financingSchemes | transparencyPolicy | agreements
  deriving DecidableEq, Repr

/-- Art. 12(1): items (a) to (j) always; (k) only "if any" agreement was concluded. -/
def requiredProgrammeItems (hasAgreements : Bool) : List ProgrammeItem :=
  [.objectives, .milestones, .inventory, .concepts, .postClosure, .research,
   .responsibilityAndKPIs, .costAssessment, .financingSchemes, .transparencyPolicy] ++
  (if hasAgreements then [.agreements] else [])

/-- Whether every required item is present. -/
def complete {α : Type} [DecidableEq α] (required present : List α) : Bool :=
  required.all (fun i => present.contains i)

/-- Art. 5(1): the framework is complete when it contains all eight items. -/
def frameworkComplete (present : List FrameworkItem) : Bool := complete frameworkItems present

/-- Art. 12(1): the programme is complete. -/
def programmeComplete (hasAgreements : Bool) (present : List ProgrammeItem) : Bool :=
  complete (requiredProgrammeItems hasAgreements) present

/-- Art. 12(1)(c): a programme without the inventory is incomplete. -/
theorem no_inventory_incomplete (a : Bool) (present : List ProgrammeItem)
    (h : present.contains .inventory = false) : programmeComplete a present = false := by
  cases a <;> simp_all [programmeComplete, complete, requiredProgrammeItems]

/-- Art. 12(1)(k): a programme listing agreements is not required when there are none. -/
theorem agreements_only_if_any :
    programmeComplete false (requiredProgrammeItems false) = true ∧
    programmeComplete true (requiredProgrammeItems false) = false := by decide

/-! ### Regulator and licence holders (Arts. 5(1)(c), 6, 7) -/

/-- What else the body in charge of regulation does (Art. 6(2)). -/
structure Regulator where
  promotesNuclear : Bool
  usesNuclearOrRadioactive : Bool
  managesWaste : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2): functional separation from promotion, utilisation and management. -/
def Regulator.independent (r : Regulator) : Bool :=
  !r.promotesNuclear && !r.usesNuclearOrRadioactive && !r.managesWaste

/-- Art. 6(2): a waste management agency cannot be its own regulator. -/
theorem manager_not_independent (r : Regulator) (h : r.managesWaste = true) :
    r.independent = false := by simp [Regulator.independent, h]

/-- A facility or activity. -/
structure Facility where
  licensed : Bool
  licenceHolder : Nat
  /-- A contractor operating on behalf of the holder, if any. -/
  contractor : Option Nat
  deriving DecidableEq, Repr

/-- Art. 5(1)(c): operation without a licence is prohibited. -/
def Facility.mayOperate (f : Facility) : Bool := f.licensed

/-- Art. 7(1): prime responsibility rests with the licence holder and "can not be delegated". -/
def Facility.primeResponsible (f : Facility) : Nat := f.licenceHolder

/-- Art. 7(1): engaging a contractor does not move prime responsibility. -/
theorem prime_responsibility_not_delegated (f : Facility) (c : Nat) :
    ({ f with contractor := some c } : Facility).primeResponsible = f.primeResponsible := rfl

/-! ### Funding (Arts. 4(3)(e), 9, 12(1)(h)) -/

/-- Art. 4(3)(e): costs are borne by the generators. -/
def costBearer (generator : Nat) : Nat := generator

/-- Art. 9 read with Art. 12(1)(h) (assumption stated in the module docstring): starting from
    resources `r` and costs `c` already incurred, each step `(contribution, cost)` of the profile
    keeps cumulative resources at least equal to cumulative costs. -/
def adequateFrom : Nat → Nat → List (Nat × Nat) → Bool
  | _, _, [] => true
  | r, c, (x, y) :: t => decide (c + y ≤ r + x) && adequateFrom (r + x) (c + y) t

/-- The profile is adequate from scratch. -/
def adequate (profile : List (Nat × Nat)) : Bool := adequateFrom 0 0 profile

/-- More resources at the start never make a profile inadequate. -/
theorem adequateFrom_mono : ∀ (l : List (Nat × Nat)) (r r' c : Nat), r ≤ r' →
    adequateFrom r c l = true → adequateFrom r' c l = true
  | [], _, _, _, _, _ => rfl
  | (x, y) :: t, r, r', c, hr, h => by
    simp only [adequateFrom, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
    exact ⟨by omega, adequateFrom_mono t (r + x) (r' + x) (c + y) (by omega) h.2⟩

/-! ### Transparency (Art. 10(1)) -/

/-- Art. 10(1): information is made available to the public unless it would jeopardise other
    interests such as security. -/
def mustInformPublic (jeopardisesSecurity : Bool) : Bool := !jeopardisesSecurity

/-! ### Notification, reporting and reviews (Arts. 13 to 15) -/

/-- Art. 13(2): the Commission may react within 6 months of notification. -/
def commissionReactionDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.months 6)

/-- Art. 13(3): the Member State replies within 6 months of receiving the reaction. -/
def memberStateReplyDeadline (hol : List Date) (reaction : Date) : Nat :=
  periodEnd hol reaction (.months 6)

/-- Art. 14(3) (start date assumed, see module docstring): from `prev`, each review comes at
    most ten years after the previous one, and `asOf` is within ten years of the last. -/
def reviewsOk : Date → List Date → Date → Bool
  | prev, [], asOf => decide (asOf ≤ prev.addMonths 120)
  | prev, r :: rs, asOf =>
    decide (prev ≤ r) && decide (r ≤ prev.addMonths 120) && reviewsOk r rs asOf

/-- First reference date for Art. 14(3): the transposition deadline (assumption). -/
def reviewStart : Date := ⟨2013, 8, 23⟩

/-- Art. 14(3): compliance at a date implies compliance at any earlier date. -/
theorem reviewsOk_anti : ∀ (rs : List Date) (prev a b : Date), a ≤ b →
    reviewsOk prev rs b = true → reviewsOk prev rs a = true
  | [], prev, a, b, hab, h => by
    simp only [reviewsOk, decide_eq_true_eq] at h ⊢
    exact Nat.le_trans hab h
  | r :: rs, prev, a, b, hab, h => by
    simp only [reviewsOk, Bool.and_eq_true] at h ⊢
    exact ⟨h.1, reviewsOk_anti rs r a b hab h.2⟩

/-- Art. 15(2): Member States exempt from the spent-fuel obligations "for as long as they
    decide not to develop any activity related to nuclear fuel". -/
def spentFuelOptOut : List MemberState :=
  [.cyprus, .denmark, .estonia, .ireland, .latvia, .luxembourg, .malta]

/-- Art. 15(2): whether the spent-fuel provisions bind a Member State. -/
def spentFuelRulesApply (s : MemberState) (developsNuclearFuelActivity : Bool) : Bool :=
  !spentFuelOptOut.contains s || developsNuclearFuelActivity

/-- Art. 15(2): a Member State outside the list is always bound. -/
theorem france_bound (b : Bool) : spentFuelRulesApply .france b = true := by
  cases b <;> decide

/-- Dates in order: entry into force, transposition, first programme and first report. -/
theorem dates_in_order :
    entryIntoForce < transpositionLastDay ∧ transpositionLastDay < firstProgrammeDeadline ∧
    firstProgrammeDeadline = reportDue 0 := by decide

end Framework

/-! ## Directive 2006/117/Euratom: shipments of radioactive waste and spent fuel -/

namespace Transboundary

/-- Publication in the OJ: 5 December 2006. -/
def publication : Date := ⟨2006, 12, 5⟩

/-- Art. 25: entry into force on the 20th day following publication: 25 December 2006. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 22(1) and 23(1): transposition "before 25 December 2008"; repeal of Directive
    92/3/Euratom with effect from that day. -/
def application : Date := ⟨2008, 12, 25⟩

/-- Art. 24(1): a shipment whose application was approved or submitted before 25 December 2008
    stays under Directive 92/3/Euratom for every operation under that authorisation. -/
def oldDirectiveApplies (submittedOrApproved : Date) : Bool := decide (submittedOrApproved < application)

/-- Art. 20(1): reports "by 25 December 2011 and every three years afterwards". -/
def reportDue (n : Nat) : Date := ⟨2011 + 3 * n, 12, 25⟩

/-- Art. 20(1): report dates strictly increase. -/
theorem reportDue_lt (n : Nat) : reportDue n < reportDue (n + 1) :=
  Date.toDays_lt_of_key_lt (fixed_day_valid _ _ _ (by omega) (.inr rfl) (by omega) (by omega))
    (fixed_day_valid _ _ _ (by omega) (.inr rfl) (by omega) (by omega))
    (by simp only [reportDue, Date.key]; omega)

/-- The first report due on or after a date. -/
def nextReport (d : Date) : Option Date :=
  ((List.range 50).map reportDue).find? (fun r => decide (d ≤ r))

/-! ### Scope (Art. 1) -/

/-- Spent fuel or radioactive waste. -/
inductive Material where
  | radioactiveWaste
  | spentFuel
  deriving DecidableEq, Repr

/-- A planned shipment. -/
structure Shipment where
  material : Material
  origin : Country
  destination : Country
  /-- Countries of transit, in the order crossed. -/
  transit : List Country
  /-- Total activity of the consignment, Bq. -/
  activity : Nat
  /-- Activity concentration, Bq/kg. -/
  concentration : Nat
  /-- Exemption value for the total activity (2013/59 Annex VII), Bq. -/
  exemptActivity : Nat
  /-- Exemption value for the activity concentration, Bq/kg. -/
  exemptConcentration : Nat
  /-- Art. 1(3): disused sources to a supplier, manufacturer or recognised installation. -/
  disusedSourceReturn : Bool
  /-- Art. 1(4): radioactive materials recovered through reprocessing for further use. -/
  recoveredForReuse : Bool
  /-- Art. 1(5): waste containing only NORM not arising from practices. -/
  normNotFromPractices : Bool
  deriving DecidableEq, Repr

/-- Shipment types of the standard document (Decision 2008/312, Annex, item 1). -/
inductive Kind where
  /-- Between Member States (Chapter 2). -/
  | MM
  /-- Import into the Community (Art. 13). -/
  | IM
  /-- Export out of the Community (Art. 15). -/
  | ME
  /-- Transit through the Community between third countries (Art. 14). -/
  | TT
  deriving DecidableEq, Repr

/-- Art. 1(2)(a) and Art. 5(5), (6): the type, if a Member State is involved. -/
def kind (s : Shipment) : Option Kind :=
  match s.origin.isMS, s.destination.isMS with
  | true, true => some .MM
  | false, true => some .IM
  | true, false => some .ME
  | false, false => if s.transit.any Country.isMS then some .TT else none

/-- Art. 1(2)(b): both the quantity and the concentration exceed the exemption levels. -/
def aboveLevels (s : Shipment) : Bool :=
  decide (s.exemptActivity < s.activity) && decide (s.exemptConcentration < s.concentration)

/-- Art. 1: the Directive applies to transboundary shipments with a Member State as origin,
    destination or transit, above the levels, outside the exclusions of Art. 1(3) to (5). -/
def inScope (s : Shipment) : Bool :=
  (kind s).isSome && decide (s.origin ≠ s.destination ∨ s.transit ≠ []) && aboveLevels s &&
    !s.disusedSourceReturn && !s.recoveredForReuse && !s.normNotFromPractices

/-- Art. 1(2)(b): at or below the activity exemption value the Directive never applies. -/
theorem below_activity_out (s : Shipment) (h : s.activity ≤ s.exemptActivity) :
    inScope s = false := by
  have : decide (s.exemptActivity < s.activity) = false := by simp; omega
  simp [inScope, aboveLevels, this]

/-- Art. 1(2)(b): monotonicity: a consignment with more activity and higher concentration than
    one within scope (otherwise identical) is also within scope. -/
theorem inScope_mono (s : Shipment) (a c : Nat) (ha : s.activity ≤ a) (hc : s.concentration ≤ c)
    (h : inScope s = true) : inScope { s with activity := a, concentration := c } = true := by
  simp only [inScope, Bool.and_eq_true] at h ⊢
  have hA := h.1.1.1.2
  have hA' : aboveLevels { s with activity := a, concentration := c } = true := by
    simp only [aboveLevels, Bool.and_eq_true, decide_eq_true_eq] at hA ⊢; omega
  exact ⟨⟨⟨⟨h.1.1.1.1, hA'⟩, h.1.1.2⟩, h.1.2⟩, h.2⟩

/-- Art. 1(2)(a): a shipment between two third countries with no Member State of transit is
    outside the Directive. -/
theorem third_to_third_out (s : Shipment) (a b : Nat) (ho : s.origin = .third a)
    (hd : s.destination = .third b) (ht : s.transit.any Country.isMS = false) :
    kind s = none := by
  simp [kind, ho, hd, Country.isMS, ht]

/-! ### Who applies and who authorises (Arts. 6, 13, 14, 15) -/

/-- The persons with duties under the Directive. -/
inductive Party where
  | holder
  | consignee
  /-- The person responsible for the shipment in the first Member State of transit (Art. 14). -/
  | personResponsible
  deriving DecidableEq, Repr

/-- Arts. 6(1), 13(1), 14(1), 15(1): the applicant. -/
def applicant : Kind → Party
  | .MM | .ME => .holder
  | .IM => .consignee
  | .TT => .personResponsible

/-- Art. 14(1): the first Member State of transit. -/
def firstMSTransit (s : Shipment) : Option Country := s.transit.find? Country.isMS

/-- Arts. 6(1), 13(1), 14(1), 15(1) and 10(1), 13(3), 14(3), 15(3): the country whose competent
    authorities receive the application and authorise the shipment. -/
def authorisingCountry (s : Shipment) : Option Country :=
  match kind s with
  | some .MM | some .ME => some s.origin
  | some .IM => some s.destination
  | some .TT => firstMSTransit s
  | none => none

/-- The authorisation is always given by a Member State. -/
theorem authorising_isMS (s : Shipment) (k : Kind) (h : kind s = some k) :
    ∃ c, authorisingCountry s = some c ∧ c.isMS = true := by
  unfold authorisingCountry
  rw [h]
  unfold kind at h
  cases ho : s.origin.isMS <;> cases hd : s.destination.isMS <;> simp only [ho, hd] at h
  · split at h
    · rename_i ht
      cases h
      obtain ⟨c, hc⟩ : ∃ c, s.transit.find? Country.isMS = some c := by
        rw [List.any_eq_true] at ht
        obtain ⟨x, hx, px⟩ := ht
        cases hf : s.transit.find? Country.isMS with
        | none => exact absurd px (by simpa using (List.find?_eq_none.mp hf) x hx)
        | some c => exact ⟨c, rfl⟩
      exact ⟨c, by simp [firstMSTransit, hc], List.find?_some hc⟩
    · cases h
  · cases h; exact ⟨s.destination, rfl, hd⟩
  · cases h; exact ⟨s.origin, rfl, ho⟩
  · cases h; exact ⟨s.origin, rfl, ho⟩

/-- Art. 6(2): one application may cover several shipments when the material has essentially
    the same characteristics, the holder, consignee and authorities are the same, and any
    transit through third countries uses the same frontier posts (unless otherwise agreed). -/
structure Batch where
  sameCharacteristics : Bool
  sameHolderConsigneeAuthorities : Bool
  thirdCountryTransit : Bool
  sameFrontierPosts : Bool
  otherwiseAgreed : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2)(a) to (c). -/
def Batch.allowed (b : Batch) : Bool :=
  b.sameCharacteristics && b.sameHolderConsigneeAuthorities &&
    (!b.thirdCountryTransit || b.sameFrontierPosts || b.otherwiseAgreed)

/-! ### Acknowledgement of the application (Art. 8) -/

/-- Art. 8(1): verification within 20 days of receipt of the application. -/
def verificationEnd (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.days 20)

/-- Art. 8(2): a duly completed application is acknowledged not later than 10 days after the
    expiry of the 20-day period. -/
def ackDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol (Date.ofDays (verificationEnd hol receipt)) (.days 10)

/-- Art. 8(3), third subparagraph: after a request for missing information, the
    acknowledgement comes "not later than 10 days after" receipt of that information and "not
    earlier than after expiry of the 20 days period". Read literally, the window is empty when
    the information arrives early; Art. 8(4) allows shortening. Assumption: the deadline is the
    later of the two limits, so the window is never empty. -/
def ackDeadlineAfterInfo (hol : List Date) (receipt info : Date) : Nat :=
  max (periodEnd hol info (.days 10)) (verificationEnd hol receipt + 1)

/-- Earliest acknowledgement date under Art. 8(3) without shortening under Art. 8(4). -/
def ackEarliestAfterInfo (hol : List Date) (receipt : Date) : Nat := verificationEnd hol receipt + 1

/-- Art. 8(2): the acknowledgement deadline is at least 30 days after receipt. -/
theorem ackDeadline_ge (hol : List Date) (receipt : Date) :
    receipt.toDays + 30 ≤ ackDeadline hol receipt := by
  have h1 := days_le_periodEnd hol receipt 20
  have h2 := days_le_periodEnd hol (Date.ofDays (verificationEnd hol receipt)) 10
  simp only [Date.toDays_ofDays] at h2
  unfold ackDeadline verificationEnd at *
  omega

/-- Art. 8(3): under the assumed reading the window is never empty. -/
theorem ackWindow_nonempty (hol : List Date) (receipt info : Date) :
    ackEarliestAfterInfo hol receipt ≤ ackDeadlineAfterInfo hol receipt info :=
  Nat.le_max_right _ _

/-! ### Consent (Art. 9) -/

/-- Art. 9(1): two months from the acknowledgement; with the extension requested by the Member
    State of destination or transit, one further month (reading stated in the docstring). -/
def consentDeadline (hol : List Date) (ack : Date) (extended : Bool) : Nat :=
  if extended then periodEnd hol (ack.addMonths 2) (.months 1)
  else periodEnd hol ack (.months 2)

/-- The alternative reading of the extension: three months from the acknowledgement. -/
def consentDeadlineAlt (hol : List Date) (ack : Date) : Nat := periodEnd hol ack (.months 3)

/-- Art. 9(1): the extension never shortens the period. -/
theorem consentDeadline_ext_ge (hol : List Date) (ack : Date) (h : ack.Valid) :
    consentDeadline hol ack false ≤ consentDeadline hol ack true := by
  simp only [consentDeadline, periodEnd, Period.twoDaysOrMore, Period.lastDay]
  simp
  have v := Date.addMonths_valid h 2
  have h1 := Date.toDays_le_addMonths h 2
  have h2 := Date.toDays_le_addMonths v 1
  have a := nextWorkingDay_mono hol h2
  have b := secondWorkingDay_mono hol (show ack ≤ ack.addMonths 2 from h1)
  omega

/-- The two readings of the extension differ: acknowledgement on 31 December 2026, no
    holidays. Chained: 28 February 2027, then 28 March 2027, a Sunday, so Monday 29 March.
    Three months: 31 March 2027. -/
theorem extension_readings_differ :
    consentDeadline [] ⟨2026, 12, 31⟩ true = (Date.mk 2027 3 29).toDays ∧
    consentDeadlineAlt [] ⟨2026, 12, 31⟩ = (Date.mk 2027 3 31).toDays := by decide

/-- A reply of a competent authority (Art. 9(1)). -/
inductive Reply where
  | consent
  /-- Consent subject to the conditions it states. -/
  | conditions
  | refusal
  deriving DecidableEq, Repr

/-- The position of an authority at a given date. -/
inductive Status where
  | consented
  | refused
  | pending
  deriving DecidableEq, Repr

/-- A country whose consent is needed, and whether Art. 9(2) tacit consent applies to it. -/
structure Consentee where
  country : Country
  tacit : Bool
  deriving DecidableEq, Repr

/-- Member States in the transit list. -/
def msTransit (s : Shipment) : List Country := s.transit.filter Country.isMS

/-- Arts. 7(1), 9(1), 13(2), 14(2), 15(2): whose consent is needed, by type.
    MM: destination and Member States of transit. IM: Member States of transit (the destination
    authorises). TT: Member States of transit other than the first (which authorises).
    ME: third country of destination and Member States of transit, without tacit consent
    (Art. 15(2) refers to Art. 8 only). -/
def consentees (s : Shipment) : Kind → List Consentee
  | .MM => ⟨s.destination, true⟩ :: (msTransit s).map (⟨·, true⟩)
  | .IM => (msTransit s).map (⟨·, true⟩)
  | .TT => ((msTransit s).drop 1).map (⟨·, true⟩)
  | .ME => ⟨s.destination, false⟩ :: (msTransit s).map (⟨·, false⟩)

/-- Status of one consentee at `today`, given its reply (with its date) and whether it asked
    for the extension. -/
def statusOf (hol : List Date) (ack today : Date) (c : Consentee)
    (answer : Option (Reply × Date)) (extended : Bool) : Status :=
  let dl := consentDeadline hol ack extended
  let given : Option Reply :=
    match answer with
    | some (r, d) => if d ≤ today && (!c.tacit || decide (d.toDays ≤ dl)) then some r else none
    | none => none
  match given with
  | some .refusal => .refused
  | some _ => .consented
  | none => if c.tacit && decide (dl < today.toDays) then .consented else .pending

/-- Arts. 10(1), 13(3), 14(3), 15(3): the authorising authority may authorise once every
    necessary consent has been given or is deemed given. -/
def mayAuthorise (hol : List Date) (s : Shipment) (ack today : Date)
    (answers : Country → Option (Reply × Date)) (extended : Country → Bool) : Bool :=
  match kind s with
  | none => false
  | some k => inScope s &&
      (consentees s k).all (fun c =>
        statusOf hol ack today c (answers c.country) (extended c.country) == .consented)

/-- Art. 9(2): silence of a tacit consentee past the deadline is consent. -/
theorem silence_is_consent (hol : List Date) (ack today : Date) (c : Consentee) (e : Bool)
    (ht : c.tacit = true) (hd : consentDeadline hol ack e < today.toDays) :
    statusOf hol ack today c none e = .consented := by
  simp [statusOf, ht, hd]

/-- Art. 9(2) does not apply to exports: silence of the third country never becomes consent. -/
theorem export_silence_pending (hol : List Date) (ack today : Date) (c : Consentee) (e : Bool)
    (ht : c.tacit = false) : statusOf hol ack today c none e = .pending := by
  simp [statusOf, ht]

/-- Art. 9(1), 10(1): a refusal by the Member State of destination, given in time, blocks the
    authorisation of a shipment between Member States. -/
theorem destination_refusal_blocks (hol : List Date) (s : Shipment) (ack today d : Date)
    (answers : Country → Option (Reply × Date)) (ext : Country → Bool)
    (hk : kind s = some .MM) (ha : answers s.destination = some (.refusal, d))
    (hd : d ≤ today) (ht : d.toDays ≤ consentDeadline hol ack (ext s.destination)) :
    mayAuthorise hol s ack today answers ext = false := by
  simp [mayAuthorise, hk, consentees, statusOf, ha, hd, ht]

/-- Art. 15(2): an export can never be authorised while the third country of destination has
    not replied, however long ago the application was acknowledged. -/
theorem export_needs_express_consent (hol : List Date) (s : Shipment) (ack today : Date)
    (answers : Country → Option (Reply × Date)) (ext : Country → Bool)
    (hk : kind s = some .ME) (ha : answers s.destination = none) :
    mayAuthorise hol s ack today answers ext = false := by
  simp [mayAuthorise, hk, consentees, statusOf, ha]

/-- Art. 9(2): a shipment between two Member States within scope, with no Member State of
    transit, may be authorised once the destination has stayed silent past the deadline. -/
theorem tacit_consent_mm (hol : List Date) (s : Shipment) (ack today : Date)
    (ext : Country → Bool) (hk : kind s = some .MM) (hs : inScope s = true)
    (hn : msTransit s = []) (hd : consentDeadline hol ack (ext s.destination) < today.toDays) :
    mayAuthorise hol s ack today (fun _ => none) ext = true := by
  simp [mayAuthorise, hk, hs, consentees, hn, statusOf, hd]

/-! ### Grounds for refusal and conditions (Art. 9(3)), reshipment (Art. 9(4)) -/

/-- The role of the Member State giving its position. -/
inductive Role where
  | destination
  | transit
  deriving DecidableEq, Repr

/-- The legal basis given for a refusal or a condition. -/
inductive Ground where
  /-- National, Community or international law on the transport of radioactive material. -/
  | transportLaw
  /-- Law on the management of radioactive waste or spent fuel. -/
  | managementLaw
  | other
  deriving DecidableEq, Repr

/-- Art. 9(3)(a), (b): transit States may rely on transport law only; the destination on
    management law or transport law. -/
def groundAdmissible : Role → Ground → Bool
  | .transit, .transportLaw => true
  | .destination, .transportLaw | .destination, .managementLaw => true
  | _, _ => false

/-- Art. 9(3)(a): a transit State cannot refuse on waste-management grounds. -/
theorem transit_no_management_ground : groundAdmissible .transit .managementLaw = false := rfl

/-- Art. 9(3), second subparagraph: conditions may not be more stringent than those laid down
    for similar shipments within that Member State (stringency on a common ordinal scale). -/
def conditionAdmissible (stringency domesticStringency : Nat) : Bool :=
  decide (stringency ≤ domesticStringency)

/-- Art. 9(4): the cases in which a transit State that consented may not refuse reshipment. -/
inductive ReshipmentCase where
  /-- (a) return of waste or equivalent products after treatment or reprocessing, all relevant
      legislation respected. -/
  | afterTreatment (lawRespected : Bool)
  /-- (b) return under Art. 12 on the same conditions and specifications. -/
  | failedShipment (sameConditions : Bool)
  | otherReshipment
  deriving DecidableEq, Repr

/-- Art. 9(4): whether a transit State may refuse the reshipment. -/
def mayRefuseReshipment (consentedToTransit : Bool) : ReshipmentCase → Bool
  | .afterTreatment b => !(consentedToTransit && b)
  | .failedShipment b => !(consentedToTransit && b)
  | .otherReshipment => true

/-! ### Authorisation, receipt, failure (Arts. 10 to 15) -/

/-- Art. 10(4): last day of the longest permitted validity, three years from authorisation
    (Reg. 1182/71 Art. 3(2)(c), no Art. 3(4) extension, as for Reg. 1493/93 Art. 5(2)). -/
def maxValidUntil (authorised : Date) : Nat := (Period.years 3).lastDay authorised

/-- Art. 10(4): the validity fixed by the authority is at most three years and respects any
    limit set in the consents of the destination or transit States. -/
def validityOk (authorised validUntil : Date) (consentLimit : Option Date) : Bool :=
  decide (authorised ≤ validUntil) && decide (validUntil.toDays ≤ maxValidUntil authorised) &&
    (match consentLimit with
     | some l => decide (validUntil ≤ l)
     | none => true)

/-- Arts. 10(4) Directive 2006/117 and 5(2) Reg. 1493/93: the same three-year cap, so a
    declaration stamped and an authorisation given on the same day expire together. -/
theorem same_cap_as_1493 (d : EuLaw.Energy.Nuclear.Shipments.Declaration) :
    Date.ofDays (maxValidUntil d.stampDate) = EuLaw.Energy.Nuclear.Shipments.validUntil d := rfl

/-- Arts. 11(1), 13(4), 14(4), 15(4): who confirms arrival within 15 days. -/
def receiptReporter : Kind → Party
  | .MM | .IM => .consignee
  | .ME => .holder
  | .TT => .personResponsible

/-- Arts. 11(1), 13(4), 14(4), 15(4): 15 days from receipt or arrival. -/
def receiptAckDeadline (hol : List Date) (arrival : Date) : Nat := periodEnd hol arrival (.days 15)

/-- Arts. 12(3), 13(6), 14(5), 15(5): who bears the costs when a shipment cannot or may not be
    completed. -/
def costLiable : Kind → Party
  | .MM | .ME => .holder
  | .IM => .consignee
  | .TT => .personResponsible

/-- The person liable for the costs of a failed shipment is always the applicant. -/
theorem costLiable_eq_applicant (k : Kind) : costLiable k = applicant k := by cases k <;> rfl

/-! ### Prohibited exports (Art. 16) and disposal abroad (2011/70 Art. 4(4)) -/

/-- A third country of destination. -/
structure ThirdDestination where
  /-- Latitude of the destination, hundredths of a degree, north positive. -/
  latitude : Int
  /-- A non-Member State party to the ACP-EU partnership agreement (assumption above). -/
  acpParty : Bool
  /-- Art. 2: return of waste after processing to its country of origin. -/
  returnAfterProcessing : Bool
  /-- Opinion of the Member State of origin under the Art. 16(2) criteria. -/
  hasCapacity : Bool
  deriving DecidableEq, Repr

/-- Art. 16(1)(a) to (c). -/
def exportProhibited (d : ThirdDestination) : Bool :=
  decide (d.latitude < -6000) || (d.acpParty && !d.returnAfterProcessing) || !d.hasCapacity

/-- Art. 16(1)(a): any destination south of 60 degrees south is banned. -/
theorem antarctic_banned (d : ThirdDestination) (h : d.latitude < -6000) :
    exportProhibited d = true := by simp [exportProhibited, h]

/-- An export of radioactive waste for disposal to a third country is lawful only if both
    Directives allow it: Art. 16 of 2006/117 and Art. 4(4) of 2011/70. -/
def exportForDisposalLawful (gen : MemberState) (n : Nat) (d : ThirdDestination)
    (a : Framework.DisposalAbroad) : Bool :=
  !exportProhibited d && Framework.disposalLawful gen (.third n) none a

/-- Even with every condition of 2011/70 Art. 4(4) met, a destination in Antarctica is banned. -/
theorem antarctic_never_lawful (gen : MemberState) (n : Nat) (d : ThirdDestination)
    (a : Framework.DisposalAbroad) (h : d.latitude < -6000) :
    exportForDisposalLawful gen n d a = false := by
  simp [exportForDisposalLawful, antarctic_banned d h]

/-! ### Standard document (Art. 17, Decision 2008/312) -/

/-- Series A for radioactive waste, B for spent fuel (Annex, general notes). -/
def series : Material → Char
  | .radioactiveWaste => 'A'
  | .spentFuel => 'B'

/-- Section A-6 / B-6: completed by the consignee (MM, IM), the holder (ME) or the person
    responsible (TT) (Annex, general notes). -/
def section6Completer : Kind → Party
  | .MM | .IM => .consignee
  | .ME => .holder
  | .TT => .personResponsible

/-- Section A-1 / B-1: completed by the applicant (holder for MM and ME, consignee for IM,
    person responsible for TT). -/
def section1Completer : Kind → Party
  | .MM | .ME => .holder
  | .IM => .consignee
  | .TT => .personResponsible

/-- The standard document matches the Directive: Section 1 is completed by the Art. 6, 13, 14
    or 15 applicant and Section 6 by the person who must confirm receipt. -/
theorem standard_document_consistent (k : Kind) :
    section1Completer k = applicant k ∧ section6Completer k = receiptReporter k := by
  cases k <;> exact ⟨rfl, rfl⟩

/-! ### Relation to Regulation (Euratom) No 1493/93 -/

/-- Since 1 January 1994 waste shipments between Member States are outside Reg. 1493/93
    (Art. 11(2)) and fall under this Directive when above the levels: the regimes do not
    overlap. -/
theorem waste_regimes_complementary (old : EuLaw.Energy.Nuclear.Shipments.Shipment)
    (s : Shipment) (ho : old.substance = .radioactiveWaste)
    (hd : EuLaw.Energy.Nuclear.Shipments.wasteCutOff ≤ old.date) (hs : inScope s = true) :
    EuLaw.Energy.Nuclear.Shipments.inScope old = false ∧ inScope s = true :=
  ⟨EuLaw.Energy.Nuclear.Shipments.waste_out_of_scope_from_1994 old ho hd, hs⟩

/-- Dates in order: entry into force, application, first report. -/
theorem dates_in_order : entryIntoForce < application ∧ application < reportDue 0 := by decide

end Transboundary

/-- Art. 17 of 32011L0070: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art17Addressees : List String := ["Member States"]

end EuLaw.Nuclear.Waste

import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Blood Directive 2002/98/EC

Directive 2002/98/EC of the European Parliament and of the Council of 27 January 2003 setting
standards of quality and safety for the collection, testing, processing, storage and distribution
of human blood and blood components and amending Directive 2001/83/EC (OJ L 33, 8.2.2003, p. 30),
ELI http://data.europa.eu/eli/dir/2002/98/oj.

Version used: consolidated text 02002L0098-20090807, which includes Regulation (EC) No 596/2009
(regulatory procedure with scrutiny in Arts. 28 and 29). CELLAR records no later amending act.

Repeal: Regulation (EU) 2024/1938 of 13 June 2024 on standards of quality and safety for
substances of human origin intended for human application (SoHO Regulation, OJ L, 2024/1938,
17.7.2024), read on CELLAR with its corrigendum of 26 July 2024 (32024R1938R(01)):
* Art. 85: Directives 2002/98/EC and 2004/23/EC are repealed with effect from 7 August 2027.
* Art. 87(1): the Regulation applies from 7 August 2027 (with earlier and later dates in
  Art. 87(2) for empowerments, Arts. 68, 69(1)(b), 80, 81(3) to (5) and 82(3), not modelled).
* Art. 81(1) as corrected: blood establishments designated, authorised, accredited or licensed
  under Art. 5(1) of this Directive before 7 August 2027 are deemed registered as SoHO entities
  and authorised as SoHO establishments. The OJ text said "before 7 August 2024"; the
  corrigendum replaces it by 7 August 2027.
* Art. 84(1) as corrected: SoHO in storage before 7 August 2027 are not subject to the
  Regulation if released and distributed before 8 August 2029 and compliant with the law in
  force when collected.
* Art. 42(6) of the Regulation keeps traceability data for at least 30 years from the
  distribution date (for comparison only; not modelled further).
CELLAR also lists corrigenda 32024R1938R(02) and R(03), which hold no English text; they were
not read and are taken to concern other language versions.

## Checked figures and rules
* Art. 2(1): collection and testing whatever the intended purpose; processing, storage and
  distribution only when intended for transfusion. Art. 2(2): autologous donations follow the
  requirements of Art. 29(g). Art. 2(4): blood stem cells are excluded.
* Art. 3(e), (f): a hospital blood bank is not a blood establishment.
* Art. 5(1) to (5): only designated, authorised, accredited or licensed blood establishments;
  Annex I information (Part A: 3 items, Part B: 6 items); authorised activities and conditions;
  prior written approval of substantial changes; suspension or revocation on non-compliance.
* Art. 6: Arts. 7, 10, 11(1), 12(1), 14, 15, 22 and 24 apply to hospital blood banks.
* Art. 7: national provisions may be maintained for nine months after the date in Art. 32.
* Art. 8(2): the interval between two inspections shall not exceed two years. Art. 8(4):
  inspection on a serious adverse event or reaction, or suspicion thereof.
* Art. 9(2): diploma in medical or biological sciences (university course or recognised
  equivalent) and at least two years of practical post-graduate experience in authorised
  establishments.
* Art. 13(1): records kept for a minimum of 15 years. Art. 14(3): traceability data kept for at
  least 30 years.
* Art. 15(1): notification of serious adverse events which may influence quality and safety and
  of serious adverse reactions observed during or after transfusion attributable to quality and
  safety; withdrawal procedure.
* Arts. 18 and 19: evaluation procedures, criteria of Art. 29(d), documented results,
  examination with interview before any donation by a qualified health professional.
* Art. 20(2): reports two years after entry into force and every three years thereafter.
* Art. 21 and Annex IV: ABO and Rh D group (not for plasma intended only for fractionation),
  HBs-Ag, anti-HCV, anti-HIV 1/2, for whole blood and apheresis donations including autologous
  predeposit donations; imported blood tested in the same way.
* Annex III: label content, with the same exemption for plasma intended only for fractionation.
* Art. 26(1): reports from 31 December 2003 and every three years thereafter.
* Art. 32(1): transposition by 8 February 2005. Art. 33: entry into force on the day of
  publication, 8 February 2003.

## Case law (operative parts read on CELLAR)
* C-512/12 Octapharma France (13 March 2014), point 1: plasma from whole blood prepared by an
  industrial process and intended for transfusion falls under this Directive for its collection
  and testing, and under Directive 2001/83/EC for its processing, storage and distribution if it
  meets the definition of a medicinal product. Point 2: Art. 4(2) allows stricter national rules
  for its collection and testing.
* C-96/20 (10 March 2021): Art. 9(2)(a), read with Art. 4(2), does not preclude national rules
  that only holders of a degree in medicine and surgery may be the responsible person.
* C-421/09 Humanplasma (9 December 2010): Arts. 28 and 30 EC preclude a national rule allowing
  imports of blood only where the donations were made without payment and without reimbursement
  of the donors' costs.

## Assumptions
* Arts. 13(1) and 14(3) do not say when the retention periods start; they are counted from the
  day the data is recorded, as periods in years under Reg 1182/71 Art. 3(2)(c) (last day with the
  same date). Art. 3(4) of Reg 1182/71 (extension to a working day) is not applied to a minimum
  keeping period; data may be destroyed from the day after the last day.
* Art. 8(2): "shall not exceed two years" is a period in years from the previous inspection,
  counted under Reg 1182/71 Art. 3(2)(c) without the working-day extension of Art. 3(4).
* Art. 7: "nine months after" 8 February 2005 ends on 8 November 2005 (Reg 1182/71
  Art. 3(2)(c)), inclusive.
* Art. 9(2)(b): two years of experience are counted as 24 months.
* Art. 15(1): only reactions observed during or after transfusion are notifiable under
  Art. 15; donor reactions within Art. 3(h) are outside its first indent.
* Art. 3(g): an event is serious if its potential outcome is one of the listed outcomes;
  Art. 3(h): a reaction is serious on its actual outcome.
* Art. 5(3): an authority cannot grant an authorisation unless Annex I information is complete
  and compliance is verified.
* C-512/12: plasma prepared industrially that is not a medicinal product stays under this
  Directive for every activity (Art. 2(1)).
* The technical requirements adopted under Art. 29 (Commission Directives 2004/33/EC,
  2005/61/EC, 2005/62/EC) are not modelled; Art. 29(d) criteria and Art. 29(i) formats are
  Boolean inputs.

Not modelled: Arts. 10, 11, 12, 16, 17, 22, 23, 24 (qualitative duties), 25, 27 to 31, 34,
Annex II (annual report).

Pending proposals were not checked against their text; none is modelled.
-/

namespace EuLaw.Health.Blood

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates and the switch to the SoHO Regulation -/

/-- Art. 33: publication in the Official Journal (OJ L 33, 8.2.2003). -/
def published : Date := ⟨2003, 2, 8⟩

/-- Art. 33: the Directive enters into force on the day of its publication. -/
def inForce : Date := published

/-- Art. 32(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2005, 2, 8⟩

/-- Art. 7: last day (as a day number) on which Member States may maintain national provisions,
    nine months after the date in Art. 32 (Reg 1182/71 Art. 3(2)(c)). -/
def art7LastDay : Nat := (Period.months 9).lastDay transpositionDeadline

/-- Reg 2024/1938 Art. 87(1) and Art. 85: application of the SoHO Regulation and repeal of this
    Directive. -/
def sohoApplies : Date := ⟨2027, 8, 7⟩

/-- Reg 2024/1938 Art. 84(1) as corrected: SoHO stored before the application date stay outside
    the Regulation if distributed before this date. -/
def sohoStorageDeadline : Date := ⟨2029, 8, 8⟩

/-- Reg 2024/1938 Art. 85: this Directive applies on a date before its repeal on 7 August
    2027. -/
def directiveApplies (d : Date) : Bool := d.toDays < sohoApplies.toDays

/-- Legal phases of the Union blood regime (Arts. 7, 32 and 33; Reg 2024/1938 Arts. 85 and
    87). -/
inductive Phase where
  /-- Directive in force (Art. 33), transposition period running (Art. 32). -/
  | transposition
  /-- Art. 7: Member States may still maintain national provisions. -/
  | art7Transition
  /-- The Directive applies through national law. -/
  | directive
  /-- Reg 2024/1938 applies; the Directive is repealed. -/
  | soho
  deriving DecidableEq, Repr

/-- Arts. 7, 32 and 33; Reg 2024/1938 Arts. 85 and 87(1): phase on a given date. -/
def phase (d : Date) : Phase :=
  if d.toDays < transpositionDeadline.toDays then .transposition
  else if d.toDays ≤ art7LastDay then .art7Transition
  else if directiveApplies d then .directive
  else .soho

/-- Art. 7: the nine months end on 8 November 2005. -/
theorem art7LastDay_eq : art7LastDay = (⟨2005, 11, 8⟩ : Date).toDays := by decide

/-- Art. 33: entry into force on the day of publication. -/
theorem inForce_eq_published : inForce = published := rfl

/-- Reg 2024/1938 Art. 85: once repealed, the Directive does not apply again (antitone in the
    date). -/
theorem directiveApplies_antitone {d e : Date} (h : d ≤ e) (he : directiveApplies e = true) :
    directiveApplies d = true := by
  have h' : d.toDays ≤ e.toDays := h
  simp only [directiveApplies, decide_eq_true_eq] at *
  omega

/-- Reg 2024/1938 Art. 85: the Directive still applies on 11 December 2026. -/
theorem directiveApplies_2026 : directiveApplies ⟨2026, 12, 11⟩ = true := by decide

/-- Reg 2024/1938 Arts. 85 and 87(1): from 7 August 2027 the SoHO Regulation governs. -/
theorem phase_sohoApplies : phase sohoApplies = .soho := by decide

/-- Reg 2024/1938 Art. 87(1): the day before, the Directive still governs. -/
theorem phase_eve : phase ⟨2027, 8, 6⟩ = .directive := by decide

/-- Reg 2024/1938 Arts. 85 and 87(1): once the SoHO phase starts it never ends. -/
theorem phase_soho_mono {d e : Date} (h : d ≤ e) (hd : phase d = .soho) : phase e = .soho := by
  have h' : d.toDays ≤ e.toDays := h
  unfold phase at *
  simp only [directiveApplies, decide_eq_true_eq] at *
  by_cases h1 : d.toDays < transpositionDeadline.toDays
  · simp [h1] at hd
  · by_cases h2 : d.toDays ≤ art7LastDay
    · simp [h1, h2] at hd
    · by_cases h3 : d.toDays < sohoApplies.toDays
      · simp [h1, h2, h3] at hd
      · have e1 : ¬ e.toDays < transpositionDeadline.toDays := by omega
        have e2 : ¬ e.toDays ≤ art7LastDay := by omega
        have e3 : ¬ e.toDays < sohoApplies.toDays := by omega
        simp [e1, e2, e3]

/-- Reg 2024/1938 Art. 81(1) as corrected: a blood establishment authorised under Art. 5(1)
    before 7 August 2027 is deemed registered as a SoHO entity and authorised as a SoHO
    establishment. -/
def deemedSohoEstablishment (authorisedOn : Date) : Bool := authorisedOn.toDays < sohoApplies.toDays

/-- Reg 2024/1938 Art. 81(1): every authorisation granted while the Directive applies carries
    over. -/
theorem deemed_iff_directiveApplies (d : Date) :
    deemedSohoEstablishment d = directiveApplies d := rfl

/-- Reg 2024/1938 Art. 84(1) as corrected: blood stored before 7 August 2027, compliant when
    collected and distributed before 8 August 2029, is not subject to the Regulation. -/
def storedBloodExempt (storedOn distributedOn : Date) (compliantWhenCollected : Bool) : Bool :=
  storedOn.toDays < sohoApplies.toDays && distributedOn.toDays < sohoStorageDeadline.toDays &&
    compliantWhenCollected

/-! ## Scope (Art. 2) -/

/-- Art. 3(a), (b) and Art. 2(4): what is handled. -/
inductive Substance where
  /-- Art. 3(a): whole blood. -/
  | blood
  /-- Art. 3(b): red cells, white cells, platelets, plasma. -/
  | component
  /-- Art. 2(4): blood stem cells. -/
  | stemCells
  deriving DecidableEq, Repr

/-- Art. 2(1) and Art. 5(1): the regulated activities. -/
inductive Activity where
  | collection
  | testing
  | processing
  | storage
  | distribution
  deriving DecidableEq, Repr

/-- Art. 2(1): intended purpose. -/
inductive Purpose where
  /-- Intended for transfusion. -/
  | transfusion
  /-- Further manufacturing or any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1): collection and testing are covered whatever the intended purpose. -/
def Activity.anyPurpose : Activity → Bool
  | .collection | .testing => true
  | _ => false

/-- Art. 2: an operation on blood. `autologous` means collected and tested for the sole purpose
    and exclusive use in autologous transfusion and clearly identified as such (Art. 2(2)). -/
structure Operation where
  substance : Substance
  activity : Activity
  purpose : Purpose
  autologous : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1) and (4): the operation falls within the Directive. -/
def inScope (o : Operation) : Bool :=
  o.substance != .stemCells && (o.activity.anyPurpose || o.purpose == .transfusion)

/-- Art. 2(1) and (2): which set of requirements applies. -/
inductive Rules where
  | outOfScope
  /-- The general requirements of the Directive. -/
  | general
  /-- Art. 2(2): the requirements referred to in Art. 29(g). -/
  | autologous
  deriving DecidableEq, Repr

/-- Art. 2(1), (2) and (4): the requirements applying to an operation. -/
def rules (o : Operation) : Rules :=
  if !inScope o then .outOfScope else if o.autologous then .autologous else .general

/-- Art. 2(4): blood stem cells are never within the Directive. -/
theorem stemCells_out (o : Operation) (h : o.substance = .stemCells) : rules o = .outOfScope := by
  simp [rules, inScope, h]

/-- Art. 2(1): collection of blood or components is covered whatever the purpose. -/
theorem collection_in_scope (o : Operation) (hs : o.substance ≠ .stemCells)
    (ha : o.activity = .collection) : inScope o = true := by
  simp [inScope, ha, Activity.anyPurpose, hs]

/-- Art. 2(1): storage for a purpose other than transfusion is outside the Directive. -/
theorem storage_other_out (o : Operation) (ha : o.activity = .storage)
    (hp : o.purpose = .other) : inScope o = false := by
  simp [inScope, ha, hp, Activity.anyPurpose]

/-- Art. 2(1) and Art. 109 of Directive 2001/83/EC (as replaced by Art. 31); C-512/12, point 1:
    the act governing an activity on plasma prepared by an industrial process and intended for
    transfusion. -/
inductive GoverningAct where
  | dir2002_98
  | dir2001_83
  deriving DecidableEq, Repr

/-- C-512/12, point 1: collection and testing under this Directive; processing, storage and
    distribution under Directive 2001/83/EC if the plasma is a medicinal product. -/
def industrialPlasmaAct (a : Activity) (medicinalProduct : Bool) : GoverningAct :=
  if a.anyPurpose then .dir2002_98 else if medicinalProduct then .dir2001_83 else .dir2002_98

/-- C-512/12, point 1: collection and testing always stay under this Directive. -/
theorem industrialPlasma_collection (m : Bool) :
    industrialPlasmaAct .collection m = .dir2002_98 ∧ industrialPlasmaAct .testing m = .dir2002_98 :=
  ⟨rfl, rfl⟩

/-! ## Establishments (Arts. 3(e), 3(f), 5 and 6) -/

/-- Art. 3(e), (f): the two kinds of structure. -/
inductive Entity where
  | bloodEstablishment
  | hospitalBloodBank
  deriving DecidableEq, Repr

/-- Art. 6: provisions addressed to blood establishments, by article. -/
inductive Provision where
  | art5 | art7 | art8 | art9 | art10 | art11_1 | art12_1 | art13 | art14 | art15 | art18
  | art21 | art22 | art23 | art24
  deriving DecidableEq, Repr

/-- Art. 6: blood establishments are subject to every provision; hospital blood banks only to
    Arts. 7, 10, 11(1), 12(1), 14, 15, 22 and 24. -/
def Provision.appliesTo : Entity → Provision → Bool
  | .bloodEstablishment, _ => true
  | .hospitalBloodBank, .art7 | .hospitalBloodBank, .art10 | .hospitalBloodBank, .art11_1
  | .hospitalBloodBank, .art12_1 | .hospitalBloodBank, .art14 | .hospitalBloodBank, .art15
  | .hospitalBloodBank, .art22 | .hospitalBloodBank, .art24 => true
  | .hospitalBloodBank, _ => false

/-- Arts. 5 and 6: a hospital blood bank needs no authorisation, has no responsible person and
    is not subject to the inspection interval or to record keeping, but is subject to
    traceability and notification. -/
theorem hospitalBloodBank_regime :
    Provision.appliesTo .hospitalBloodBank .art5 = false ∧
    Provision.appliesTo .hospitalBloodBank .art9 = false ∧
    Provision.appliesTo .hospitalBloodBank .art8 = false ∧
    Provision.appliesTo .hospitalBloodBank .art13 = false ∧
    Provision.appliesTo .hospitalBloodBank .art14 = true ∧
    Provision.appliesTo .hospitalBloodBank .art15 = true := by decide

/-- Art. 6: what applies to a hospital blood bank also applies to a blood establishment. -/
theorem hospital_subset (p : Provision) (_h : Provision.appliesTo .hospitalBloodBank p = true) :
    Provision.appliesTo .bloodEstablishment p = true := rfl

/-- Art. 5(2) and Annex I: information submitted for designation, authorisation, accreditation
    or licensing. -/
structure AnnexI where
  /-- Part A: identification of the blood establishment. -/
  identification : Bool
  /-- Part A: name, qualification and contact details of responsible persons. -/
  responsiblePersons : Bool
  /-- Part A: list of hospital blood banks supplied. -/
  hospitalBanksSupplied : Bool
  /-- Part B: organisation chart with responsibilities and reporting relationships. -/
  organisationChart : Bool
  /-- Part B: site master file or quality manual (Art. 11(1)). -/
  qualityManual : Bool
  /-- Part B: number and qualifications of personnel. -/
  personnel : Bool
  /-- Part B: hygiene provisions. -/
  hygiene : Bool
  /-- Part B: premises and equipment. -/
  premises : Bool
  /-- Part B: standard operating procedures (donors, processing and testing, distribution and
      recall, reporting of serious adverse reactions and events). -/
  procedures : Bool
  deriving DecidableEq, Repr

/-- Annex I: all items of Parts A and B are supplied. -/
def AnnexI.complete (i : AnnexI) : Bool :=
  i.identification && i.responsiblePersons && i.hospitalBanksSupplied && i.organisationChart &&
    i.qualityManual && i.personnel && i.hygiene && i.premises && i.procedures

/-- Art. 5(3) and (5): an authorisation with the activities indicated by the competent authority;
    `suspended` covers suspension or revocation. -/
structure Authorisation where
  activities : List Activity
  suspended : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2) and (3): the competent authority grants an authorisation for the indicated
    activities after verifying compliance on complete Annex I information. -/
def grant (info : AnnexI) (verifiedCompliant : Bool) (acts : List Activity) :
    Option Authorisation :=
  if info.complete && verifiedCompliant then some ⟨acts, false⟩ else none

/-- Art. 5(1) and (3): an activity may be undertaken only under a valid authorisation that
    covers it. -/
def mayUndertake (auth : Option Authorisation) (a : Activity) : Bool :=
  match auth with
  | none => false
  | some au => !au.suspended && decide (a ∈ au.activities)

/-- Art. 5(4): a substantial change in activities needs prior written approval. -/
def changeAllowed (substantial priorWrittenApproval : Bool) : Bool :=
  !substantial || priorWrittenApproval

/-- Art. 5(5): suspension or revocation is possible only where inspection or control measures
    demonstrate non-compliance. -/
def maySuspend (nonComplianceDemonstrated : Bool) : Bool := nonComplianceDemonstrated

/-- Art. 5(5): suspending or revoking an authorisation. -/
def Authorisation.suspend (au : Authorisation) : Authorisation := { au with suspended := true }

/-- Art. 5(2) and (3): incomplete Annex I information means no authorisation. -/
theorem grant_needs_annexI (info : AnnexI) (v : Bool) (acts : List Activity)
    (h : info.complete = false) : grant info v acts = none := by
  simp [grant, h]

/-- Art. 5(1): without an authorisation no activity may be undertaken. -/
theorem no_authorisation (a : Activity) : mayUndertake none a = false := rfl

/-- Art. 5(5): after suspension or revocation no activity may be undertaken. -/
theorem suspended_none (au : Authorisation) (a : Activity) :
    mayUndertake (some au.suspend) a = false := by
  simp [mayUndertake, Authorisation.suspend]

/-- Art. 5(3): only the activities indicated by the authority are allowed. -/
theorem mayUndertake_indicated (au : Authorisation) (a : Activity)
    (h : mayUndertake (some au) a = true) : a ∈ au.activities := by
  simp only [mayUndertake, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 7: Member States may maintain national provisions on this day. -/
def nationalProvisionsMayContinue (d : Date) : Bool := d.toDays ≤ art7LastDay

/-! ## Inspections (Art. 8) -/

/-- Art. 8(2): last day (as a day number) for the next inspection, two years after the previous
    one (Reg 1182/71 Art. 3(2)(c)). -/
def inspectionDue (last : Date) : Nat := (Period.years 2).lastDay last

/-- Art. 8(2): the interval between two inspections does not exceed two years. -/
def intervalOk (prev next : Date) : Bool := next.toDays ≤ inspectionDue prev

/-- Art. 8(2): a chronological list of inspections respects the two-year interval. -/
def scheduleOk : List Date → Bool
  | a :: b :: rest => intervalOk a b && scheduleOk (b :: rest)
  | _ => true

/-- Art. 8(2): on `asOf`, the next inspection after `last` is overdue. -/
def overdue (last asOf : Date) : Bool := inspectionDue last < asOf.toDays

/-- Art. 8(2): the deadline is never before the previous inspection. -/
theorem last_le_inspectionDue {last : Date} (h : last.Valid) : last.toDays ≤ inspectionDue last :=
  Date.toDays_le_addMonths h _

/-- Art. 8(2): a later previous inspection never brings the deadline forward. -/
theorem inspectionDue_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    inspectionDue a ≤ inspectionDue b :=
  lastDay_mono ha hb h _

/-- Art. 8(2): an inspection is never overdue on or before its deadline. -/
theorem not_overdue_before {last asOf : Date} (h : asOf.toDays ≤ inspectionDue last) :
    overdue last asOf = false := by
  simp only [overdue, decide_eq_false_iff_not]
  omega

/-- Art. 8(4): a serious adverse event or reaction, or a suspicion of one, triggers inspection
    or other control measures. -/
def art8_4Triggered (seriousOccurrence suspicion : Bool) : Bool := seriousOccurrence || suspicion

/-! ## Responsible person (Art. 9) -/

/-- Art. 9(2)(a): field of the formal qualification. -/
inductive Field where
  | medical
  | biological
  | other
  deriving DecidableEq, Repr

/-- Art. 9(2): a candidate responsible person. -/
structure Candidate where
  /-- Art. 9(2)(a): field of the diploma, certificate or other evidence. -/
  field : Field
  /-- Art. 9(2)(a): university course, or a course recognised as equivalent by the Member
      State. -/
  universityLevel : Bool
  /-- Art. 9(2)(b): months of practical post-graduate experience in establishments authorised
      for blood activities. -/
  experienceMonths : Nat
  /-- C-96/20: holder of a degree in medicine and surgery. -/
  medicineAndSurgery : Bool
  deriving DecidableEq, Repr

/-- Art. 9(2): the minimum conditions of qualification. -/
def qualifiesArt9_2 (c : Candidate) : Bool :=
  c.field != .other && c.universityLevel && 24 ≤ c.experienceMonths

/-- Art. 4(2) and C-96/20: national rule on the responsible person. -/
inductive NationalRule where
  /-- Only the minimum conditions of Art. 9(2). -/
  | minimum
  /-- Stricter rule upheld in C-96/20: only holders of a degree in medicine and surgery. -/
  | medicineAndSurgeryOnly
  deriving DecidableEq, Repr

/-- Arts. 4(2) and 9(2): qualification under a national rule. -/
def qualifies : NationalRule → Candidate → Bool
  | .minimum, c => qualifiesArt9_2 c
  | .medicineAndSurgeryOnly, c => qualifiesArt9_2 c && c.medicineAndSurgery

/-- Art. 4(2): a stricter national rule never admits someone the Directive excludes. -/
theorem stricter_implies_minimum (r : NationalRule) (c : Candidate)
    (h : qualifies r c = true) : qualifiesArt9_2 c = true := by
  cases r with
  | minimum => exact h
  | medicineAndSurgeryOnly =>
    simp only [qualifies, Bool.and_eq_true] at h
    exact h.1

/-- Art. 9(2)(b): more experience never disqualifies. -/
theorem qualifies_experience_mono (r : NationalRule) (c : Candidate) (m : Nat)
    (hm : c.experienceMonths ≤ m) (h : qualifies r c = true) :
    qualifies r { c with experienceMonths := m } = true := by
  cases r with
  | minimum =>
    simp only [qualifies, qualifiesArt9_2, Bool.and_eq_true, decide_eq_true_eq] at *
    exact ⟨h.1, by omega⟩
  | medicineAndSurgeryOnly =>
    simp only [qualifies, qualifiesArt9_2, Bool.and_eq_true, decide_eq_true_eq] at *
    exact ⟨⟨h.1.1, by omega⟩, h.2⟩

/-! ## Record keeping and traceability (Arts. 13 and 14) -/

/-- Arts. 13(1) and 14(3): the two kinds of retained data. -/
inductive DataKind where
  /-- Art. 13(1): records of Annexes II and IV and of Art. 29(b), (c), (d). -/
  | record
  /-- Art. 14(3): data needed for full traceability. -/
  | traceability
  deriving DecidableEq, Repr

/-- Art. 13(1): 15 years; Art. 14(3): 30 years. -/
def retentionYears : DataKind → Nat
  | .record => 15
  | .traceability => 30

/-- Arts. 13(1) and 14(3): last day (as a day number) on which the data must still be kept,
    counted from the day it was recorded (Reg 1182/71 Art. 3(2)(c)). -/
def keepUntil (k : DataKind) (recorded : Date) : Nat :=
  (Period.years (retentionYears k)).lastDay recorded

/-- Arts. 13(1) and 14(3): the data may be destroyed on `today`. -/
def mayDestroy (k : DataKind) (recorded today : Date) : Bool := keepUntil k recorded < today.toDays

/-- Helper for Arts. 13(1) and 14(3): more months never give an earlier date. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {n m : Nat} (h : n ≤ m) :
    (d.addMonths n).toDays ≤ (d.addMonths m).toDays := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd n) (Date.addMonths_valid hd m)
  obtain ⟨_, _, _, _, h5⟩ := hd
  have := daysInMonth_le d.year d.month
  simp only [Date.addMonths, Date.key]
  rcases Nat.lt_or_eq_of_le h with hlt | rfl
  · generalize hia : d.year * 12 + (d.month - 1) + n = ia
    generalize hib : d.year * 12 + (d.month - 1) + m = ib
    have hi : ia < ib := by omega
    have := Nat.min_le_left d.day (daysInMonth (ia / 12) (ia % 12 + 1))
    omega
  · exact Nat.le_refl _

/-- Arts. 13(1) and 14(3): traceability data are never kept for a shorter time than records. -/
theorem traceability_ge_record {d : Date} (hd : d.Valid) :
    keepUntil .record d ≤ keepUntil .traceability d := by
  simp only [keepUntil, retentionYears, Period.lastDay]
  exact addMonths_le_addMonths hd (by decide)

/-- Arts. 13(1) and 14(3): whatever may be destroyed as traceability data may also be destroyed
    as a record. -/
theorem mayDestroy_traceability_record {d today : Date} (hd : d.Valid)
    (h : mayDestroy .traceability d today = true) : mayDestroy .record d today = true := by
  have := traceability_ge_record hd
  simp only [mayDestroy, decide_eq_true_eq] at *
  omega

/-- Arts. 13(1) and 14(3): data recorded later are kept at least as long. -/
theorem keepUntil_mono (k : DataKind) {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    keepUntil k a ≤ keepUntil k b :=
  lastDay_mono ha hb h _

/-- Art. 13(1): data are kept at least until the day they were recorded. -/
theorem recorded_le_keepUntil (k : DataKind) {d : Date} (hd : d.Valid) :
    d.toDays ≤ keepUntil k d :=
  Date.toDays_le_addMonths hd _

/-- Arts. 13(1) and 14(3), counterexample to equality: records from 8 February 2005 may be
    destroyed on 9 February 2020, but traceability data may not. -/
theorem record_not_traceability :
    mayDestroy .record ⟨2005, 2, 8⟩ ⟨2020, 2, 9⟩ = true ∧
    mayDestroy .traceability ⟨2005, 2, 8⟩ ⟨2020, 2, 9⟩ = false := by decide

/-! ## Serious adverse events and reactions (Arts. 3(g), 3(h), 8(4) and 15) -/

/-- Art. 3(g), (h): outcomes. -/
inductive Outcome where
  | death
  | lifeThreatening
  | disabling
  | incapacitating
  /-- Results in, or prolongs, hospitalisation. -/
  | hospitalisation
  | morbidity
  /-- None of the listed outcomes. -/
  | minor
  deriving DecidableEq, Repr

/-- Art. 3(g), (h): the outcome makes the occurrence serious. -/
def Outcome.serious : Outcome → Bool
  | .minor => false
  | _ => true

/-- Art. 15(1): an occurrence to be assessed for notification. -/
inductive Occurrence where
  /-- Art. 3(g): an event in collection, testing, processing, storage or distribution, with the
      outcome it might lead to; `affectsQuality` means it may influence quality and safety. -/
  | event (affectsQuality : Bool) (potential : Outcome)
  /-- Art. 3(h): a reaction; `inTransfusion` means observed during or after transfusion,
      `attributable` means it may be attributed to quality and safety. -/
  | reaction (inTransfusion attributable : Bool) (actual : Outcome)
  deriving DecidableEq, Repr

/-- Art. 3(g), (h): the occurrence is serious. -/
def Occurrence.serious : Occurrence → Bool
  | .event _ o => o.serious
  | .reaction _ _ o => o.serious

/-- Art. 15(1), first indent: the occurrence must be notified to the competent authority. -/
def mustNotify : Occurrence → Bool
  | .event q o => q && o.serious
  | .reaction t a o => t && a && o.serious

/-- Art. 15(1): only serious occurrences are notifiable. -/
theorem mustNotify_serious (o : Occurrence) (h : mustNotify o = true) : o.serious = true := by
  cases o <;> simp_all [mustNotify, Occurrence.serious]

/-- Arts. 8(4) and 15(1): every notifiable occurrence triggers inspection or control. -/
theorem notify_triggers (o : Occurrence) (s : Bool) (h : mustNotify o = true) :
    art8_4Triggered o.serious s = true := by
  simp [art8_4Triggered, mustNotify_serious o h]

/-- Arts. 6 and 15: hospital blood banks also notify. -/
theorem hospital_notifies : Provision.appliesTo .hospitalBloodBank .art15 = true := rfl

/-! ## Donors and testing (Arts. 18, 19, 21 and Annex IV) -/

/-- Arts. 18 and 19: assessment of a donor before donation. -/
structure DonorAssessment where
  /-- Art. 19: examination including an interview before the donation. -/
  examinedWithInterview : Bool
  /-- Art. 19: eligibility assessed by a qualified health professional. -/
  byQualifiedProfessional : Bool
  /-- Art. 18(1): criteria referred to in Art. 29(d) met (Commission Directive 2004/33/EC,
      not modelled). -/
  criteriaMet : Bool
  /-- Art. 18(2): results documented and relevant abnormal findings reported to the donor. -/
  documented : Bool
  deriving DecidableEq, Repr

/-- Arts. 18(1) and 19: the donor may donate. -/
def eligible (a : DonorAssessment) : Bool :=
  a.examinedWithInterview && a.byQualifiedProfessional && a.criteriaMet

/-- Arts. 18 and 19: the blood establishment complied, including documentation. -/
def assessmentCompliant (a : DonorAssessment) : Bool := eligible a && a.documented

/-- Art. 19: no donation without an examination and interview. -/
theorem no_interview_not_eligible (a : DonorAssessment) (h : a.examinedWithInterview = false) :
    eligible a = false := by
  simp [eligible, h]

/-- Annex IV: kind of donation. -/
inductive DonationType where
  | wholeBlood
  | apheresis
  deriving DecidableEq, Repr

/-- Annex IV: the basic tests. -/
inductive Test where
  | abo
  | rhD
  /-- Hepatitis B (HBs-Ag). -/
  | hbsAg
  /-- Hepatitis C (Anti-HCV). -/
  | antiHcv
  /-- HIV 1/2 (Anti-HIV 1/2). -/
  | antiHiv
  deriving DecidableEq, Repr

/-- Art. 21 and Annex IV: a donation to be tested. -/
structure Donation where
  type : DonationType
  /-- Annex IV: autologous predeposit donations are included. -/
  autologousPredeposit : Bool
  /-- Annex IV: plasma intended only for fractionation. -/
  plasmaForFractionationOnly : Bool
  /-- Art. 21, second paragraph: imported into the Union. -/
  imported : Bool
  deriving DecidableEq, Repr

/-- Annex IV: tests required for a donation. -/
def requiredTests (d : Donation) : List Test :=
  (if d.plasmaForFractionationOnly then [] else [.abo, .rhD]) ++ [.hbsAg, .antiHcv, .antiHiv]

/-- Art. 21 and Annex IV: every required test was performed. -/
def testedCompliant (d : Donation) (performed : List Test) : Bool :=
  (requiredTests d).all (fun t => decide (t ∈ performed))

/-- Annex IV: the three infection tests are always required. -/
theorem infection_tests_required (d : Donation) :
    .hbsAg ∈ requiredTests d ∧ .antiHcv ∈ requiredTests d ∧ .antiHiv ∈ requiredTests d := by
  unfold requiredTests
  cases d.plasmaForFractionationOnly <;> simp

/-- Annex IV: ABO and Rh D grouping is required unless the plasma is only for fractionation. -/
theorem grouping_required (d : Donation) (h : d.plasmaForFractionationOnly = false) :
    .abo ∈ requiredTests d ∧ .rhD ∈ requiredTests d := by
  simp [requiredTests, h]

/-- Art. 21 and Annex IV: performing more tests never breaks compliance. -/
theorem testedCompliant_mono (d : Donation) {p q : List Test} (h : ∀ t, t ∈ p → t ∈ q)
    (hc : testedCompliant d p = true) : testedCompliant d q = true := by
  simp only [testedCompliant, List.all_eq_true, decide_eq_true_eq] at *
  intro t ht
  exact h t (hc t ht)

/-- Art. 21 and Annex IV: the full set of five tests suffices for every donation. -/
theorem allTests_compliant (d : Donation) :
    testedCompliant d [.abo, .rhD, .hbsAg, .antiHcv, .antiHiv] = true := by
  unfold testedCompliant requiredTests
  cases d.plasmaForFractionationOnly <;> decide

/-- Art. 21, second paragraph and Annex IV: imported and autologous donations are tested in the
    same way as others. -/
theorem requiredTests_indep (d : Donation) (i a : Bool) :
    requiredTests { d with imported := i, autologousPredeposit := a } = requiredTests d := rfl

/-- Art. 14(2) and Annex III: content of a label. -/
structure Label where
  officialName : Bool
  /-- Volume or weight or number of cells, as appropriate. -/
  quantity : Bool
  /-- Unique numeric or alphanumeric donation identification. -/
  donationId : Bool
  establishmentName : Bool
  abo : Bool
  rhD : Bool
  /-- Date or time of expiry, as appropriate. -/
  expiry : Bool
  storageTemperature : Bool
  /-- Name, composition and volume of anticoagulant or additive solution. -/
  anticoagulant : Bool
  deriving DecidableEq, Repr

/-- Annex III: the label is complete; blood groups are not required for plasma only for
    fractionation, and the anticoagulant entry only where there is one. -/
def labelCompliant (l : Label) (fractionationOnly hasAdditive : Bool) : Bool :=
  l.officialName && l.quantity && l.donationId && l.establishmentName &&
    (fractionationOnly || (l.abo && l.rhD)) && l.expiry && l.storageTemperature &&
    (!hasAdditive || l.anticoagulant)

/-- Annex III: a label without donation identification is never compliant. -/
theorem label_needs_id (l : Label) (f a : Bool) (h : l.donationId = false) :
    labelCompliant l f a = false := by
  simp [labelCompliant, h]

/-! ## Voluntary and unpaid donation and reports (Arts. 4(2), 20 and 26) -/

/-- Art. 20(2): the `k`-th report (from 0) on voluntary and unpaid donation, two years after
    entry into force and every three years thereafter. -/
def art20ReportDue (k : Nat) : Date := inForce.addMonths (24 + 36 * k)

/-- Art. 26(1): the `k`-th activity report (from 0), commencing on 31 December 2003 and every
    three years thereafter. -/
def art26ReportDue (k : Nat) : Date := (⟨2003, 12, 31⟩ : Date).addMonths (36 * k)

/-- Art. 20(2): the first report was due on 8 February 2005. -/
theorem art20_first : art20ReportDue 0 = ⟨2005, 2, 8⟩ := by decide

/-- Art. 20(2): reports are in chronological order. -/
theorem art20ReportDue_mono {j k : Nat} (h : j ≤ k) :
    (art20ReportDue j).toDays ≤ (art20ReportDue k).toDays := by
  unfold art20ReportDue
  exact addMonths_le_addMonths (by decide) (by omega)

/-- Art. 4(2) and C-421/09: a condition a Member State places on imports of blood. -/
inductive ImportCondition where
  | noCondition
  /-- Donations made without payment to the donors. -/
  | noPayment
  /-- Donations made without payment and without reimbursement of the donors' costs. -/
  | noPaymentNorCostReimbursement
  deriving DecidableEq, Repr

/-- C-421/09: the import condition is precluded by Arts. 28 and 30 EC. Other conditions are not
    decided by the ruling; `false` means only "not precluded by C-421/09". -/
def precludedByC421_09 : ImportCondition → Bool
  | .noPaymentNorCostReimbursement => true
  | _ => false

/-- Art. 34 of 32002L0098: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art34Addressees : List String := ["Member States"]

end EuLaw.Health.Blood

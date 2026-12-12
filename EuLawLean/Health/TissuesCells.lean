import EuLawLean.Health.Blood

/-!
# Tissues and Cells Directive 2004/23/EC

Directive 2004/23/EC of the European Parliament and of the Council of 31 March 2004 on setting
standards of quality and safety for the donation, procurement, testing, processing, preservation,
storage and distribution of human tissues and cells (OJ L 102, 7.4.2004, p. 48),
ELI http://data.europa.eu/eli/dir/2004/23/oj.

Version used: consolidated text 02004L0023-20090807, which includes Regulation (EC) No 596/2009
(regulatory procedure with scrutiny in Arts. 8(5), 8(6), 9(4), 28 and 29). CELLAR records no
later amending act.

Repeal: Regulation (EU) 2024/1938 of 13 June 2024 on standards of quality and safety for
substances of human origin intended for human application (SoHO Regulation, OJ L, 2024/1938,
17.7.2024), read on CELLAR in this run with its corrigendum of 26 July 2024 (32024R1938R(01),
OJ L, 2024/90463), which moves every transitional date of Arts. 81 to 84 from 2024 to 2027
(and the evaluation of Art. 86 from 2029 to 2032). The dates are reused from
`EuLaw.Health.Blood`, which models the same switch for Directive 2002/98/EC.
* Art. 85: Directives 2002/98/EC and 2004/23/EC are repealed with effect from 7 August 2027.
* Art. 87(1): the Regulation applies from 7 August 2027; Art. 87(2): Art. 81(3) to (5) apply
  from 7 August 2028.
* Art. 81(1) as corrected: tissue establishments accredited, designated, authorised or licensed
  under Art. 6(1) of this Directive before 7 August 2027 are deemed registered as SoHO entities
  and authorised as SoHO establishments. Art. 81(2): importing tissue establishments under
  Art. 9(1) are deemed authorised as importing SoHO establishments. Art. 81(4) and (5): the
  Commission verifies whether they fall within Art. 3, point (35) (processing and storage,
  release, import or export); those outside it are informed that they are deemed SoHO entities
  only.
* Art. 82(1) as corrected: preparations resulting from processes authorised under Art. 6(2)
  before 7 August 2027 are deemed authorised SoHO preparations.
* Art. 83 as corrected: SoHO not addressed explicitly in either Directive: activities started
  before 7 August 2027 may continue until 8 August 2028 without the Regulation, except
  registration, applications (to be made by 8 November 2027) and the standards of Chapters VI
  and VII.
* Art. 84 as corrected: (1) SoHO in storage before 7 August 2027, compliant when collected, are
  outside the Regulation if released and distributed before 8 August 2029; (2) SoHO distributed
  before 7 August 2027 and kept under appropriate control until then are outside it; (3) SoHO
  in storage before that date, not distributed under (1), with no alternative available, are
  subject only to Art. 61 (exceptional release).
* Art. 42(6): traceability data kept for at least 30 years from the distribution date (or from
  disposal or export), compared below with Art. 8(4) of this Directive.

## Checked figures and rules
* Art. 2(1): donation, procurement, testing, processing, preservation, storage and distribution
  of tissues and cells for human applications and of manufactured products derived from them;
  for manufactured products covered by other directives, only donation, procurement and testing.
  Art. 2(2): not autologous grafts within the same surgical procedure, blood and blood components
  (Directive 2002/98/EC), organs or parts of organs used for the purpose of the entire organ.
* Art. 3(m), (n): serious adverse event (potential outcome) and serious adverse reaction.
* Art. 4(2): more stringent national measures, in particular voluntary unpaid donation.
* Art. 5(1), (2): procurement and testing by trained persons in accredited conditions; donor
  tests by a qualified accredited laboratory.
* Art. 6(1) to (5): accreditation of tissue establishments for testing, processing,
  preservation, storage or distribution; authorised activities and preparation processes; prior
  written approval of substantial changes; suspension or revocation; direct distribution for
  immediate transplantation.
* Art. 7(3): the interval between two inspections shall not exceed two years. Art. 7(6):
  inspection on a serious adverse reaction or event, or at the justified request of another
  Member State.
* Art. 8(4): data required for full traceability kept for a minimum of 30 years after clinical
  use.
* Art. 9(1) to (3): imports and exports only by accredited tissue establishments; imports
  traceable and of equivalent standards; exports compliant with the Directive; direct
  authorisation for Art. 6(5) tissues and in emergencies, at equivalent standards.
* Art. 11(1), (3): notification of serious adverse events and reactions.
* Art. 12(1): compensation strictly limited to expenses and inconveniences; reports before
  7 April 2006 and every three years. Art. 12(2): no advertising for financial gain.
* Art. 13 and the Annex: consent; information to living donors (Part A, points 1 to 5) and
  deceased donors (Part B).
* Art. 14(1) to (3): anonymisation of data accessible to third parties, safeguards,
  non-disclosure of donor and recipient identities.
* Art. 17(1): responsible person with a diploma in medical or biological sciences and at least
  two years' practical experience in the relevant fields.
* Arts. 19 and 21(4): quarantine, discard of non-compliant packaging, no distribution before all
  requirements are met.
* Art. 24(1): written agreements with third parties in the four listed cases.
* Art. 26(1): Member State reports before 7 April 2009 and every three years; Art. 26(3):
  Commission reports before 7 April 2008 and every three years.
* Art. 27: penalties notified by 7 April 2006.
* Art. 31(1): transposition by 7 April 2006; Art. 31(2): one-year deferral for establishments
  bound by national provisions. Art. 32: entry into force on publication, 7 April 2004.

## Case law (operative parts read on CELLAR)
* C-29/14 Commission v Poland (11 June 2015): excluding reproductive cells and foetal and
  embryonic tissues from the scope of the national transposing law breaches Art. 31 (with
  Directives 2006/17 and 2006/86). The judgment quotes recital 7: the Directive applies to
  reproductive cells, foetal tissues and cells and adult and embryonic stem cells.
* C-9/09 Commission v Belgium (22 September 2009): failure to transpose the Directive within the prescribed
  period. Not modelled beyond the date of Art. 31(1).
* C-262/08 CopyGene (10 June 2010) concerns the VAT exemption of stem cell banks; point 2 of
  the ruling refers to banks authorised under this Directive. Nothing in it is modelled.

## Assumptions
* Art. 8(4): the 30 years run from the day of clinical use as a period in years (Reg 1182/71
  Art. 3(2)(c), no working-day extension), as `Blood.keepUntil .traceability`. Tissues never
  used clinically are not covered by the model.
* Art. 7(3): "shall not exceed two years" is counted as in `Blood.inspectionDue` (two years
  from the previous inspection, inclusive).
* Art. 31(2): "for one year after" 7 April 2006 ends on 7 April 2007, inclusive.
* Art. 12(1): the compensation limit is the sum of the expenses and of an allowance for
  inconveniences set under the national conditions (an input in cents).
* Arts. 12(1) and 26: "before [date] and every three years thereafter" gives due dates three
  years apart, each to be met strictly before; reports falling due after the repeal on
  7 August 2027 are no longer owed.
* Reg 2024/1938 Art. 81(5): an establishment outside Art. 3, point (35) is treated as deemed a
  SoHO entity only from the day it is informed, which cannot be before 7 August 2028 (Art. 87(2)).
* Reg 2024/1938 Art. 83: "until 8 August 2028" includes that day.
* Reg 2024/1938 Art. 84(3): "not distributed as referred to in paragraph 1" is read as "not
  covered by paragraph 1 or 2".
* Art. 25(2): the single European coding system is designed by the Commission; the Directive does
  not give its structure (laid down in Commission Directives 2006/86/EC and (EU) 2015/565, not
  modelled). Coding is a Boolean input.
* The technical requirements of Art. 28 (Commission Directives 2006/17/EC, 2006/86/EC) are not
  modelled; compliance with them is a Boolean input.

Not modelled: Arts. 1, 10, 15, 16, 18, 20, 22, 23 (qualitative duties), Art. 21 except
paragraph 4, 28 to 30 (Commission technical requirements and committee procedure), 33.

Pending proposals were not checked against their text; none is modelled.
-/

namespace EuLaw.Health.TissuesCells

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates, transposition and the switch to the SoHO Regulation -/

/-- Art. 32: publication in the Official Journal (OJ L 102, 7.4.2004). -/
def published : Date := ⟨2004, 4, 7⟩

/-- Art. 32: entry into force on the day of publication. -/
def inForce : Date := published

/-- Art. 31(1): transposition deadline, also the date of Art. 27 (penalties notified). -/
def transpositionDeadline : Date := ⟨2006, 4, 7⟩

/-- Art. 31(2): last day (as a day number) of the optional one-year deferral for tissue
    establishments bound by national provisions (Reg 1182/71 Art. 3(2)(c)). -/
def art31_2LastDay : Nat := (Period.years 1).lastDay transpositionDeadline

/-- Reg 2024/1938 Art. 85 and Art. 87(1): repeal of this Directive and application of the SoHO
    Regulation on 7 August 2027 (shared with Directive 2002/98/EC). -/
def sohoApplies : Date := Blood.sohoApplies

/-- Reg 2024/1938 Art. 84(1) as corrected: stored SoHO must be distributed before 8 August
    2029. -/
def sohoStorageDeadline : Date := Blood.sohoStorageDeadline

/-- Reg 2024/1938 Art. 87(2), third subparagraph: Art. 81(3) to (5) apply from 7 August 2028. -/
def verificationApplies : Date := ⟨2028, 8, 7⟩

/-- Reg 2024/1938 Art. 83 as corrected: end of the continuation period, 8 August 2028. -/
def art83End : Date := ⟨2028, 8, 8⟩

/-- Reg 2024/1938 Art. 83, second paragraph, as corrected: applications under points (b) and (c)
    by 8 November 2027. -/
def art83ApplicationsDue : Date := ⟨2027, 11, 8⟩

/-- Reg 2024/1938 Art. 85: the Directive applies on a date before its repeal. -/
def directiveApplies (d : Date) : Bool := Blood.directiveApplies d

/-- Arts. 31 and 32; Reg 2024/1938 Arts. 85 and 87: legal phases of the tissues and cells
    regime. -/
inductive Phase where
  /-- Art. 32: before publication. -/
  | notInForce
  /-- Art. 31(1): in force, transposition period running. -/
  | transposition
  /-- Art. 31(2): Member States may still defer the requirements for establishments bound by
      national provisions. -/
  | art31Deferral
  /-- The Directive applies through national law. -/
  | directive
  /-- Reg 2024/1938 applies; the Directive is repealed. -/
  | soho
  deriving DecidableEq, Repr

/-- Arts. 31 and 32; Reg 2024/1938 Arts. 85 and 87(1): phase on a given date. -/
def phase (d : Date) : Phase :=
  if d.toDays < inForce.toDays then .notInForce
  else if d.toDays < transpositionDeadline.toDays then .transposition
  else if d.toDays ≤ art31_2LastDay then .art31Deferral
  else if directiveApplies d then .directive
  else .soho

/-- Art. 31(2): whether the requirements of the Directive apply on `d` to a tissue
    establishment, given whether it was bound by national provisions before entry into force
    and whether the Member State used the deferral. -/
def requirementsApply (boundBefore deferred : Bool) (d : Date) : Bool :=
  decide (transpositionDeadline.toDays ≤ d.toDays) && directiveApplies d &&
    !(boundBefore && deferred && decide (d.toDays ≤ art31_2LastDay))

/-- Art. 31(2): the one-year deferral ends on 7 April 2007. -/
theorem art31_2LastDay_eq : art31_2LastDay = (⟨2007, 4, 7⟩ : Date).toDays := by decide

/-- Art. 32: entry into force on the day of publication. -/
theorem inForce_eq_published : inForce = published := rfl

/-- Reg 2024/1938 Art. 85: one repeal date for both Directives 2002/98/EC and 2004/23/EC. -/
theorem directiveApplies_eq_blood (d : Date) : directiveApplies d = Blood.directiveApplies d :=
  rfl

/-- Reg 2024/1938 Art. 85: the Directive still applies on 11 December 2026. -/
theorem directiveApplies_2026 : directiveApplies ⟨2026, 12, 11⟩ = true := by decide

/-- Reg 2024/1938 Arts. 85 and 87(1): from 7 August 2027 the SoHO Regulation governs. -/
theorem phase_sohoApplies : phase sohoApplies = .soho := by decide

/-- Reg 2024/1938 Art. 87(1): on 6 August 2027 the Directive still governs. -/
theorem phase_eve : phase ⟨2027, 8, 6⟩ = .directive := by decide

/-- Art. 31(2): 7 April 2007 is still in the deferral period, 8 April 2007 is not. -/
theorem phase_deferral_edges :
    phase ⟨2007, 4, 7⟩ = .art31Deferral ∧ phase ⟨2007, 4, 8⟩ = .directive := by decide

/-- Reg 2024/1938 Arts. 85 and 87(1): once the SoHO phase starts it never ends. -/
theorem phase_soho_mono {d e : Date} (h : d ≤ e) (hd : phase d = .soho) : phase e = .soho := by
  have h' : d.toDays ≤ e.toDays := h
  unfold phase at *
  simp only [directiveApplies, Blood.directiveApplies, decide_eq_true_eq] at *
  by_cases h0 : d.toDays < inForce.toDays
  · simp [h0] at hd
  · by_cases h1 : d.toDays < transpositionDeadline.toDays
    · simp [h0, h1] at hd
    · by_cases h2 : d.toDays ≤ art31_2LastDay
      · simp [h0, h1, h2] at hd
      · by_cases h3 : d.toDays < Blood.sohoApplies.toDays
        · simp [h0, h1, h2, h3] at hd
        · have e0 : ¬ e.toDays < inForce.toDays := by omega
          have e1 : ¬ e.toDays < transpositionDeadline.toDays := by omega
          have e2 : ¬ e.toDays ≤ art31_2LastDay := by omega
          have e3 : ¬ e.toDays < Blood.sohoApplies.toDays := by omega
          simp [e0, e1, e2, e3]

/-- Art. 31(2): after the deferral period and before the repeal, the requirements apply to
    every tissue establishment. -/
theorem requirementsApply_after_deferral (b f : Bool) {d : Date}
    (h1 : art31_2LastDay < d.toDays) (h2 : directiveApplies d = true) :
    requirementsApply b f d = true := by
  have h3 : transpositionDeadline.toDays ≤ art31_2LastDay := by decide
  have h4 : ¬ d.toDays ≤ art31_2LastDay := by omega
  simp only [requirementsApply, h2, Bool.and_true, Bool.and_eq_true, decide_eq_true_eq,
    Bool.not_eq_true', Bool.and_eq_false_iff, decide_eq_false_iff_not]
  exact ⟨by omega, Or.inr h4⟩

/-- Art. 31(2), counterexample: on 1 January 2007 a deferring Member State need not apply the
    requirements to an establishment bound by earlier national provisions, but must apply them
    to a new one. -/
theorem deferral_example :
    requirementsApply true true ⟨2007, 1, 1⟩ = false ∧
    requirementsApply false true ⟨2007, 1, 1⟩ = true := by decide

/-! ## Transitional provisions of the SoHO Regulation (Reg 2024/1938 Arts. 81 to 84) -/

/-- Reg 2024/1938 Art. 81(1) as corrected: a tissue establishment accredited under Art. 6(1)
    before 7 August 2027 is deemed registered as a SoHO entity and authorised as a SoHO
    establishment (same rule as for blood establishments). -/
def deemedSohoEstablishment (accreditedOn : Date) : Bool :=
  Blood.deemedSohoEstablishment accreditedOn

/-- Reg 2024/1938 Art. 81(1): every accreditation granted while the Directive applies carries
    over. -/
theorem deemed_iff_directiveApplies (d : Date) :
    deemedSohoEstablishment d = directiveApplies d := rfl

/-- Reg 2024/1938 Arts. 81 and 3, point (35): a tissue establishment accredited under Art. 6(1)
    of the Directive, with the SoHO activities relevant to the definition of a SoHO
    establishment. -/
structure Establishment where
  /-- Art. 6(1): date of accreditation, designation, authorisation or licensing. -/
  accreditedOn : Date
  /-- Reg 2024/1938 Art. 3, point (35)(a): both processing and storage. -/
  processingAndStorage : Bool
  /-- Reg 2024/1938 Art. 3, point (35)(b): release. -/
  release : Bool
  /-- Art. 9(1) of the Directive and Reg 2024/1938 Art. 3, point (35)(c): import. -/
  importing : Bool
  /-- Reg 2024/1938 Art. 3, point (35)(d): export. -/
  exporting : Bool
  /-- Reg 2024/1938 Art. 81(5): date on which the authority informed the establishment that it
      is deemed a SoHO entity only. -/
  informedOn : Option Date
  deriving DecidableEq, Repr

/-- Reg 2024/1938 Art. 3, point (35): the establishment carries out an activity of a SoHO
    establishment. -/
def Establishment.within35 (e : Establishment) : Bool :=
  e.processingAndStorage || e.release || e.importing || e.exporting

/-- Reg 2024/1938 Art. 81(4)(a) and (5): on `asOf`, the establishment has been informed, after
    the verification provisions apply, that it is deemed a SoHO entity only. -/
def informedEntityOnly (e : Establishment) (asOf : Date) : Bool :=
  !e.within35 &&
    match e.informedOn with
    | some d => decide (verificationApplies.toDays ≤ d.toDays) && decide (d.toDays ≤ asOf.toDays)
    | none => false

/-- Reg 2024/1938 Art. 81: status under the Regulation of an establishment accredited under the
    Directive. -/
inductive Art81Status where
  /-- Not covered by Art. 81 (accredited on or after 7 August 2027 or never). -/
  | notCovered
  /-- Art. 81(5): deemed registered as a SoHO entity only. -/
  | entityOnly
  /-- Art. 81(1): deemed registered as a SoHO entity and authorised as a SoHO establishment. -/
  | establishment
  /-- Art. 81(2): deemed authorised as an importing SoHO establishment. -/
  | importingEstablishment
  deriving DecidableEq, Repr

/-- Reg 2024/1938 Art. 81(1), (2) and (5) as corrected: status on `asOf`. -/
def art81Status (e : Establishment) (asOf : Date) : Art81Status :=
  if deemedSohoEstablishment e.accreditedOn then
    if informedEntityOnly e asOf then .entityOnly
    else if e.importing then .importingEstablishment
    else .establishment
  else .notCovered

/-- Reg 2024/1938 Art. 81(2) and Art. 3, point (35)(c): an importing tissue establishment always
    falls within the definition, so it is never downgraded to a SoHO entity only. -/
theorem importing_not_entityOnly (e : Establishment) (asOf : Date) (h : e.importing = true) :
    art81Status e asOf ≠ .entityOnly := by
  have hw : e.within35 = true := by simp [Establishment.within35, h]
  have hi : informedEntityOnly e asOf = false := by simp [informedEntityOnly, hw]
  unfold art81Status
  rw [hi]
  cases deemedSohoEstablishment e.accreditedOn <;> simp [h]

/-- Reg 2024/1938 Art. 87(2): before 7 August 2028 no establishment is yet downgraded under
    Art. 81(5). -/
theorem no_entityOnly_before_verification (e : Establishment) {asOf : Date}
    (h : asOf.toDays < verificationApplies.toDays) : informedEntityOnly e asOf = false := by
  unfold informedEntityOnly
  cases hi : e.informedOn with
  | none => simp
  | some d =>
    by_cases h1 : verificationApplies.toDays ≤ d.toDays
    · have h2 : ¬ d.toDays ≤ asOf.toDays := by omega
      simp [h2]
    · simp [h1]

/-- Reg 2024/1938 Art. 81(1): accreditation on or after 7 August 2027 does not carry over. -/
theorem late_accreditation_notCovered (e : Establishment) (asOf : Date)
    (h : sohoApplies.toDays ≤ e.accreditedOn.toDays) : art81Status e asOf = .notCovered := by
  have hn : deemedSohoEstablishment e.accreditedOn = false := by
    simp only [deemedSohoEstablishment, Blood.deemedSohoEstablishment, decide_eq_false_iff_not]
    exact Nat.not_lt.mpr h
  simp [art81Status, hn]

/-- Reg 2024/1938 Art. 82(1) as corrected: a preparation from a process authorised under
    Art. 6(2) before 7 August 2027 is deemed an authorised SoHO preparation. -/
def deemedSohoPreparation (processAuthorisedOn : Date) : Bool :=
  decide (processAuthorisedOn.toDays < sohoApplies.toDays)

/-- Reg 2024/1938 Art. 83 as corrected: an activity on SoHO not addressed explicitly in the
    Directives, started before 7 August 2027, may continue on `d` without applying the
    Regulation (except Art. 83(a) to (d)). -/
def art83MayContinue (startedOn d : Date) : Bool :=
  decide (startedOn.toDays < sohoApplies.toDays) && decide (d.toDays ≤ art83End.toDays)

/-- Reg 2024/1938 Art. 83, second paragraph, as corrected: applications for preparation and
    establishment authorisations filed in time. -/
def art83ApplicationsInTime (filedOn : Date) : Bool :=
  decide (filedOn.toDays ≤ art83ApplicationsDue.toDays)

/-- Reg 2024/1938 Art. 83: the applications fall due before the continuation period ends. -/
theorem art83_dates_ordered :
    sohoApplies.toDays < art83ApplicationsDue.toDays ∧
    art83ApplicationsDue.toDays < art83End.toDays := by decide

/-- Reg 2024/1938 Art. 84: SoHO (tissues or cells) in storage or distributed around the
    application date. -/
structure StoredSoho where
  /-- Art. 84(1), (3): date placed in storage. -/
  storedOn : Date
  /-- Art. 84(1), (2): date of release and distribution, if any. -/
  distributedOn : Option Date
  /-- Art. 84(1): fully compliant with Union and national law in force when collected. -/
  compliantWhenCollected : Bool
  /-- Art. 84(2): kept under appropriate control conditions until 7 August 2027. -/
  keptUnderControl : Bool
  /-- Art. 84(3): no alternative SoHO available (autologous, within-relationship or highly
      matched). -/
  noAlternative : Bool
  deriving DecidableEq, Repr

/-- Reg 2024/1938 Art. 84(1) as corrected: stored before 7 August 2027, compliant when collected,
    released and distributed before 8 August 2029 (the rule shared with blood). -/
def art84_1 (s : StoredSoho) : Bool :=
  match s.distributedOn with
  | some d => Blood.storedBloodExempt s.storedOn d s.compliantWhenCollected
  | none => false

/-- Reg 2024/1938 Art. 84(2) as corrected: distributed before 7 August 2027 and kept under
    appropriate control conditions until then. -/
def art84_2 (s : StoredSoho) : Bool :=
  match s.distributedOn with
  | some d => decide (d.toDays < sohoApplies.toDays) && s.keptUnderControl
  | none => false

/-- Reg 2024/1938 Art. 84: regime applicable to stored or distributed SoHO. -/
inductive StoredRegime where
  /-- Art. 84(1) or (2): not subject to the obligations of the Regulation. -/
  | outsideRegulation
  /-- Art. 84(3): subject only to Art. 61 (exceptional release). -/
  | onlyArt61
  /-- Otherwise: subject to the Regulation. -/
  | fullRegulation
  deriving DecidableEq, Repr

/-- Reg 2024/1938 Art. 84(1) to (3) as corrected. -/
def storedRegime (s : StoredSoho) : StoredRegime :=
  if art84_1 s || art84_2 s then .outsideRegulation
  else if decide (s.storedOn.toDays < sohoApplies.toDays) && s.noAlternative then .onlyArt61
  else .fullRegulation

/-- Reg 2024/1938 Art. 84(1): SoHO stored after the application date never escape the
    Regulation through paragraph 1. -/
theorem art84_1_needs_early_storage (s : StoredSoho) (h : sohoApplies.toDays ≤ s.storedOn.toDays) :
    art84_1 s = false := by
  unfold art84_1
  cases s.distributedOn with
  | none => rfl
  | some d =>
    simp only [Blood.storedBloodExempt, Bool.and_eq_false_iff, decide_eq_false_iff_not]
    left; left
    exact Nat.not_lt.mpr h

/-- Reg 2024/1938 Art. 84: SoHO stored on or after 7 August 2027 and not yet distributed are
    fully subject to the Regulation. -/
theorem late_storage_full (s : StoredSoho) (h : sohoApplies.toDays ≤ s.storedOn.toDays)
    (hn : s.distributedOn = none) : storedRegime s = .fullRegulation := by
  have h1 : ¬ s.storedOn.toDays < sohoApplies.toDays := by omega
  simp [storedRegime, art84_1, art84_2, hn, h1]

/-- Reg 2024/1938 Art. 84(3): only SoHO without alternative can fall under Art. 61 alone. -/
theorem onlyArt61_needs_noAlternative (s : StoredSoho) (h : storedRegime s = .onlyArt61) :
    s.noAlternative = true := by
  unfold storedRegime at h
  split at h
  · cases h
  · split at h
    · rename_i h2
      simp only [Bool.and_eq_true] at h2
      exact h2.2
    · cases h

/-! ## Scope (Arts. 2 and 3) -/

/-- Arts. 2(2) and 3(a), (b), (e): what is handled; recital 7 as quoted in C-29/14. -/
inductive Material where
  /-- Art. 3(a), (b): tissues and cells in general. -/
  | tissuesOrCells
  /-- Recital 7 and C-29/14: reproductive cells (eggs, sperm). -/
  | reproductiveCells
  /-- Recital 7 and C-29/14: foetal and embryonic tissues and cells, stem cells. -/
  | foetalOrEmbryonic
  /-- Art. 2(2)(b): blood and blood components as defined by Directive 2002/98/EC. -/
  | bloodComponents
  /-- Art. 2(2)(c): organs, or parts of organs used for the same purpose as the entire organ. -/
  | organ
  deriving DecidableEq, Repr

/-- Art. 2(1) and 3(d) to (k): activities. -/
inductive Activity where
  | donation
  | procurement
  | testing
  | processing
  | preservation
  | storage
  | distribution
  deriving DecidableEq, Repr

/-- Art. 2(1), second subparagraph: activities still covered for manufactured products covered
    by other directives. -/
def Activity.earlyStage : Activity → Bool
  | .donation | .procurement | .testing => true
  | _ => false

/-- Art. 2: the use of the tissues or cells. -/
structure Use where
  /-- Arts. 2(2) and 3: what is handled. -/
  material : Material
  /-- Art. 2(1) and 3(l): intended for human applications. -/
  forHumanApplication : Bool
  /-- Art. 2(2)(a): autologous graft within the same surgical procedure. -/
  autologousSameSurgery : Bool
  /-- Art. 2(1): manufactured product derived from tissues and cells. -/
  manufacturedProduct : Bool
  /-- Art. 2(1), second subparagraph: the manufactured product is covered by other directives. -/
  coveredByOtherDirectives : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2)(b), (c): materials excluded from the scope. -/
def Material.excluded : Material → Bool
  | .bloodComponents | .organ => true
  | _ => false

/-- Art. 2: the Directive applies to the activity `a` on the use `u`. -/
def inScope (u : Use) (a : Activity) : Bool :=
  u.forHumanApplication && !u.autologousSameSurgery && !u.material.excluded &&
    (!(u.manufacturedProduct && u.coveredByOtherDirectives) || a.earlyStage)

/-- Art. 2(2)(b): blood components are never covered (they fall under Directive 2002/98/EC). -/
theorem blood_out (u : Use) (a : Activity) (h : u.material = .bloodComponents) :
    inScope u a = false := by
  simp [inScope, h, Material.excluded]

/-- Art. 2(2)(a): an autologous graft within the same surgical procedure is outside the
    Directive. -/
theorem sameSurgery_out (u : Use) (a : Activity) (h : u.autologousSameSurgery = true) :
    inScope u a = false := by
  simp [inScope, h]

/-- Art. 2(1), second subparagraph: for a manufactured product covered by other directives,
    processing is outside the Directive. -/
theorem manufactured_processing_out (u : Use) (h1 : u.manufacturedProduct = true)
    (h2 : u.coveredByOtherDirectives = true) : inScope u .processing = false := by
  simp [inScope, h1, h2, Activity.earlyStage]

/-- Art. 2(1) and C-29/14: reproductive cells for human application are covered for every
    activity. -/
theorem reproductive_in (u : Use) (a : Activity) (h : u.material = .reproductiveCells)
    (h1 : u.forHumanApplication = true) (h2 : u.autologousSameSurgery = false)
    (h3 : u.manufacturedProduct = false) : inScope u a = true := by
  simp [inScope, h, h1, h2, h3, Material.excluded]

/-! ## Procurement and accreditation (Arts. 5 and 6) -/

/-- Art. 5(1), (2): procurement and testing by trained persons, in accredited conditions, with
    donor tests by a qualified accredited laboratory. -/
def procurementOk (trainedPersons accreditedConditions accreditedLab : Bool) : Bool :=
  trainedPersons && accreditedConditions && accreditedLab

/-- Art. 6(1): activities for which a tissue establishment must be accredited. -/
def Activity.needsAccreditation : Activity → Bool
  | .testing | .processing | .preservation | .storage | .distribution => true
  | _ => false

/-- Art. 6(2), (4): an accreditation, designation, authorisation or licence. -/
structure Accreditation where
  /-- Art. 6(2): activities the establishment may undertake. -/
  activities : List Activity
  /-- Art. 6(2): authorised tissue and cell preparation processes. -/
  processes : List String
  /-- Art. 6(4): suspended or revoked. -/
  suspended : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2): the authority grants only after verifying the requirements of Art. 28(a). -/
def grant (verifiedArt28a : Bool) (acts : List Activity) (procs : List String) :
    Option Accreditation :=
  if verifiedArt28a then some ⟨acts, procs, false⟩ else none

/-- Arts. 6(1) and 6(2): the establishment may undertake `a`. -/
def mayUndertake : Option Accreditation → Activity → Bool
  | none, _ => false
  | some au, a => !au.suspended && au.activities.contains a

/-- Art. 6(2): the establishment may carry out the preparation process `p`. -/
def mayApplyProcess (au : Accreditation) (p : String) : Bool :=
  !au.suspended && au.processes.contains p

/-- Art. 6(3): a change to activities is allowed if not substantial or approved in writing
    beforehand. -/
def changeAllowed (substantial priorWrittenApproval : Bool) : Bool :=
  !substantial || priorWrittenApproval

/-- Art. 6(4): suspension or revocation of an accreditation. -/
def Accreditation.suspend (au : Accreditation) : Accreditation := { au with suspended := true }

/-- Art. 6(5): direct distribution for immediate transplantation of specified tissues, with the
    authority's agreement and a licensed supplier. -/
def directDistributionOk (specified authorityAgrees supplierLicensed : Bool) : Bool :=
  specified && authorityAgrees && supplierLicensed

/-- Art. 6(2): no accreditation without verification of Art. 28(a). -/
theorem grant_needs_verification (acts : List Activity) (procs : List String) :
    grant false acts procs = none := rfl

/-- Arts. 6(1) and 6(4): after suspension nothing may be undertaken. -/
theorem suspended_none (au : Accreditation) (a : Activity) :
    mayUndertake (some au.suspend) a = false := by
  simp [mayUndertake, Accreditation.suspend]

/-- Art. 6(2): only the activities indicated in the accreditation may be undertaken. -/
theorem mayUndertake_indicated (au : Accreditation) (a : Activity)
    (h : mayUndertake (some au) a = true) : a ∈ au.activities := by
  simp only [mayUndertake, Bool.and_eq_true, List.contains_iff_mem] at h
  exact h.2

/-- Art. 6(3): a substantial change without prior written approval is not allowed. -/
theorem substantial_needs_approval : changeAllowed true false = false := rfl

/-! ## Inspections (Art. 7) -/

/-- Art. 7(3): last day (as a day number) for the next inspection, two years after the previous
    one; same rule and count as Art. 8(2) of Directive 2002/98/EC. -/
def inspectionDue (last : Date) : Nat := Blood.inspectionDue last

/-- Art. 7(3): the interval between two inspections does not exceed two years. -/
def intervalOk (prev next : Date) : Bool := Blood.intervalOk prev next

/-- Art. 7(3): a chronological list of inspections respects the two-year interval. -/
def scheduleOk (l : List Date) : Bool := Blood.scheduleOk l

/-- Art. 7(3): on `asOf`, the next inspection after `last` is overdue. -/
def overdue (last asOf : Date) : Bool := Blood.overdue last asOf

/-- Art. 7(3): the deadline is never before the previous inspection. -/
theorem last_le_inspectionDue {last : Date} (h : last.Valid) : last.toDays ≤ inspectionDue last :=
  Blood.last_le_inspectionDue h

/-- Art. 7(3): a later previous inspection never brings the deadline forward. -/
theorem inspectionDue_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    inspectionDue a ≤ inspectionDue b :=
  Blood.inspectionDue_mono ha hb h

/-- Art. 7(3): in a compliant schedule the first two inspections are at most two years apart. -/
theorem scheduleOk_head {a b : Date} {rest : List Date} (h : scheduleOk (a :: b :: rest) = true) :
    intervalOk a b = true := by
  simp only [scheduleOk, Blood.scheduleOk, Bool.and_eq_true] at h
  exact h.1

/-- Art. 7(3): an inspection is never overdue on or before its deadline. -/
theorem not_overdue_before {last asOf : Date} (h : asOf.toDays ≤ inspectionDue last) :
    overdue last asOf = false :=
  Blood.not_overdue_before h

/-- Art. 7(6): an inspection is organised on a serious adverse reaction or event, or at the duly
    justified request of the authority of another Member State. -/
def art7_6Triggered (seriousOccurrence justifiedRequest : Bool) : Bool :=
  seriousOccurrence || justifiedRequest

/-! ## Traceability (Arts. 8 and 25) -/

/-- Art. 8(4): last day (as a day number) on which data required for full traceability must
    still be kept, 30 years after clinical use (Reg 1182/71 Art. 3(2)(c)). -/
def traceabilityKeepUntil (clinicalUse : Date) : Nat := (Period.years 30).lastDay clinicalUse

/-- Art. 8(4): the traceability data may be destroyed on `today`. -/
def mayDestroyTraceability (clinicalUse today : Date) : Bool :=
  decide (traceabilityKeepUntil clinicalUse < today.toDays)

/-- Reg 2024/1938 Art. 42(6): under the SoHO Regulation, 30 years from the distribution date. -/
def sohoKeepUntil (distribution : Date) : Nat := (Period.years 30).lastDay distribution

/-- Art. 8(4): the same 30-year count as Art. 14(3) of Directive 2002/98/EC. -/
theorem traceabilityKeepUntil_eq_blood (d : Date) :
    traceabilityKeepUntil d = Blood.keepUntil .traceability d := rfl

/-- Art. 8(4): data are kept at least until the day of clinical use. -/
theorem clinicalUse_le_keepUntil {d : Date} (hd : d.Valid) : d.toDays ≤ traceabilityKeepUntil d :=
  Date.toDays_le_addMonths hd _

/-- Art. 8(4): a later clinical use never shortens the retention. -/
theorem traceabilityKeepUntil_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    traceabilityKeepUntil a ≤ traceabilityKeepUntil b :=
  lastDay_mono ha hb h _

/-- Art. 8(4) and Reg 2024/1938 Art. 42(6): since clinical use comes after distribution, the
    Directive's retention never ends before the Regulation's. -/
theorem directive_outlasts_soho {dist use : Date} (hd : dist.Valid) (hu : use.Valid)
    (h : dist ≤ use) : sohoKeepUntil dist ≤ traceabilityKeepUntil use :=
  lastDay_mono hd hu h _

/-- Art. 8(4) and Reg 2024/1938 Art. 42(6), counterexample to equality: distributed on
    1 January 2027 and used on 1 March 2027, the data may be destroyed on 2 January 2057 under
    the Regulation's count but not under the Directive's. -/
theorem soho_count_shorter :
    decide (sohoKeepUntil ⟨2027, 1, 1⟩ < (⟨2057, 1, 2⟩ : Date).toDays) = true ∧
    mayDestroyTraceability ⟨2027, 3, 1⟩ ⟨2057, 1, 2⟩ = false := by decide

/-- Arts. 8(2), 8(3), 19(5) and 25(1): identification of a donation and its products. -/
structure Identification where
  /-- Art. 8(2): unique code for the donation and each associated product. -/
  uniqueCode : Bool
  /-- Art. 8(3): label with information or references linking to Art. 28(f) and (h) data. -/
  labelled : Bool
  /-- Art. 8(1): traceable from donor to recipient and vice versa. -/
  traceable : Bool
  deriving DecidableEq, Repr

/-- Arts. 8(1) to (3) and 25(1): identification and traceability requirements met. -/
def Identification.ok (i : Identification) : Bool := i.uniqueCode && i.labelled && i.traceable

/-! ## Import and export (Art. 9) -/

/-- Art. 9(1), (2): direction of the movement with a third country. -/
inductive Direction where
  | importFromThirdCountry
  | exportToThirdCountry
  deriving DecidableEq, Repr

/-- Art. 9: an import or export of tissues and cells. -/
structure Shipment where
  /-- Art. 9(1), (2). -/
  direction : Direction
  /-- Art. 9(1), (2): by a tissue establishment accredited for that activity. -/
  byAccreditedEstablishment : Bool
  /-- Art. 9(1): traceable from donor to recipient and vice versa under Art. 8. -/
  traceable : Bool
  /-- Art. 9(1), (3)(c): standards of quality and safety equivalent to the Directive's. -/
  equivalentStandards : Bool
  /-- Art. 9(2): the export complies with the requirements of the Directive. -/
  compliesWithDirective : Bool
  /-- Art. 9(3)(a), (b): authorised directly by the competent authority. -/
  directAuthorisation : Bool
  /-- Art. 9(3)(a): tissues and cells referred to in Art. 6(5). -/
  art6_5Tissue : Bool
  /-- Art. 9(3)(b): emergency. -/
  emergency : Bool
  deriving DecidableEq, Repr

/-- Art. 9(3): direct authorisation route. -/
def directRouteOk (s : Shipment) : Bool :=
  s.directAuthorisation && (s.art6_5Tissue || s.emergency) && s.equivalentStandards

/-- Art. 9(1), (2): ordinary route through an accredited tissue establishment. -/
def ordinaryRouteOk (s : Shipment) : Bool :=
  s.byAccreditedEstablishment &&
    match s.direction with
    | .importFromThirdCountry => s.traceable && s.equivalentStandards
    | .exportToThirdCountry => s.compliesWithDirective

/-- Art. 9(1) to (3): the import or export is lawful. -/
def shipmentLawful (s : Shipment) : Bool := directRouteOk s || ordinaryRouteOk s

/-- Art. 9(1), (3)(c): every lawful import meets equivalent standards of quality and safety. -/
theorem import_equivalent (s : Shipment) (hd : s.direction = .importFromThirdCountry)
    (h : shipmentLawful s = true) : s.equivalentStandards = true := by
  cases he : s.equivalentStandards <;>
    simp_all [shipmentLawful, directRouteOk, ordinaryRouteOk]

/-- Art. 9(1) to (3): without an accredited establishment, only a direct authorisation makes a
    shipment lawful. -/
theorem unaccredited_needs_direct (s : Shipment) (ha : s.byAccreditedEstablishment = false)
    (h : shipmentLawful s = true) : s.directAuthorisation = true := by
  cases hd : s.directAuthorisation <;>
    simp_all [shipmentLawful, directRouteOk, ordinaryRouteOk]

/-! ## Serious adverse events and reactions (Arts. 3(m), 3(n) and 11) -/

/-- Art. 3(m), (n): outcomes. -/
inductive Outcome where
  | communicableDisease
  | death
  | lifeThreatening
  | disabling
  | incapacitating
  | hospitalisation
  | morbidity
  | minor
  deriving DecidableEq, Repr

/-- Art. 3(m), (n): the outcome makes the occurrence serious. -/
def Outcome.serious : Outcome → Bool
  | .minor => false
  | _ => true

/-- Art. 3(m), (n): an event (judged on its potential outcome) or a reaction (on its actual
    outcome). -/
inductive Occurrence where
  /-- Art. 3(m): untoward occurrence that might lead to the outcome. -/
  | event (potential : Outcome)
  /-- Art. 3(n): unintended response with the outcome. -/
  | reaction (actual : Outcome)
  deriving DecidableEq, Repr

/-- Art. 11(1), (3): the occurrence is notified to the competent authority when serious and
    linked to the quality and safety of tissues and cells. -/
def notifiable (o : Occurrence) (linkedToQualitySafety : Bool) : Bool :=
  linkedToQualitySafety &&
    match o with
    | .event p => p.serious
    | .reaction a => a.serious

/-- Arts. 7(6) and 11: a notifiable occurrence also triggers an inspection. -/
theorem notifiable_triggers_inspection (o : Occurrence) (q r : Bool)
    (h : notifiable o q = true) : art7_6Triggered (notifiable o q) r = true := by
  simp [art7_6Triggered, h]

/-! ## Donation, consent and data protection (Arts. 4(2), 12, 13, 14 and the Annex) -/

/-- Art. 12(1): compensation of a donor, in cents. -/
structure Compensation where
  /-- Amount paid to the donor. -/
  paidCents : Nat
  /-- Expenses related to the donation. -/
  expensesCents : Nat
  /-- Allowance for inconveniences under the national conditions. -/
  inconvenienceCents : Nat
  deriving DecidableEq, Repr

/-- Art. 12(1): compensation strictly limited to making good expenses and inconveniences. -/
def compensationWithinArt12 (c : Compensation) : Bool :=
  decide (c.paidCents ≤ c.expensesCents + c.inconvenienceCents)

/-- Arts. 4(2) and 12(1): national rule on donor compensation. -/
inductive DonationRule where
  /-- Art. 12(1): compensation limited to expenses and inconveniences. -/
  | art12Minimum
  /-- Art. 4(2): stricter requirement of strictly unpaid donation. -/
  | strictlyUnpaid
  deriving DecidableEq, Repr

/-- Arts. 4(2) and 12(1): compensation allowed under a national rule. -/
def compensationAllowed : DonationRule → Compensation → Bool
  | .art12Minimum, c => compensationWithinArt12 c
  | .strictlyUnpaid, c => c.paidCents == 0

/-- Art. 4(2): a stricter national rule never allows what Art. 12(1) forbids. -/
theorem stricter_implies_minimum (r : DonationRule) (c : Compensation)
    (h : compensationAllowed r c = true) : compensationWithinArt12 c = true := by
  cases r with
  | art12Minimum => exact h
  | strictlyUnpaid =>
    simp only [compensationAllowed, beq_iff_eq] at h
    simp [compensationWithinArt12, h]

/-- Art. 12(1): more compensation is never easier to justify (antitone in the amount). -/
theorem compensation_antitone (c : Compensation) (p : Nat) (hp : p ≤ c.paidCents)
    (h : compensationWithinArt12 c = true) :
    compensationWithinArt12 { c with paidCents := p } = true := by
  simp only [compensationWithinArt12, decide_eq_true_eq] at *
  omega

/-- Art. 12(2): advertising the need for or availability of tissues and cells with a view to
    financial gain is restricted or prohibited. -/
def advertisingPermitted (seeksFinancialGain : Bool) : Bool := !seeksFinancialGain

/-- Annex, Part A: information to a living donor. -/
structure LivingDonorInfo where
  /-- Annex A, point 3: purpose and nature of the procurement, consequences and risks. -/
  purposeNatureRisks : Bool
  /-- Annex A, point 3: analytical tests are performed. -/
  testsPerformed : Bool
  /-- Annex A, point 3: analytical tests explained, if performed. -/
  testsExplained : Bool
  /-- Annex A, point 3: recording and protection of donor data, medical confidentiality. -/
  dataProtection : Bool
  /-- Annex A, point 3: therapeutic purpose and potential benefits. -/
  therapeuticPurpose : Bool
  /-- Annex A, point 3: safeguards intended to protect the donor. -/
  safeguards : Bool
  /-- Annex A, point 4: right to receive the confirmed test results. -/
  rightToResults : Bool
  /-- Annex A, point 5: necessity of consent, certification and authorisation. -/
  consentNecessity : Bool
  /-- Annex A, point 2: given by a trained person in clear terms. -/
  byTrainedPerson : Bool
  /-- Annex A, point 1: given prior to the procurement. -/
  beforeProcurement : Bool
  deriving DecidableEq, Repr

/-- Annex, Part A: the information to a living donor is complete. -/
def LivingDonorInfo.complete (i : LivingDonorInfo) : Bool :=
  i.purposeNatureRisks && (!i.testsPerformed || i.testsExplained) && i.dataProtection &&
    i.therapeuticPurpose && i.safeguards && i.rightToResults && i.consentNecessity &&
    i.byTrainedPerson && i.beforeProcurement

/-- Art. 13 and the Annex: the donor. -/
inductive Donor where
  /-- Annex, Part A. -/
  | living (info : LivingDonorInfo)
  /-- Annex, Part B, point 1: information and consents under national law. -/
  | deceased (nationalInfoMet : Bool)
  deriving DecidableEq, Repr

/-- Art. 13(1), (2) and the Annex: procurement may be authorised. -/
def mayProcure (consentsMet : Bool) : Donor → Bool
  | .living i => consentsMet && i.complete
  | .deceased ok => consentsMet && ok

/-- Art. 13(1): no procurement without the mandatory consents of the Member State. -/
theorem no_consent_no_procurement (d : Donor) : mayProcure false d = false := by
  cases d <;> rfl

/-- Annex A, point 1: information given after procurement is not enough. -/
theorem info_after_procurement (c : Bool) (i : LivingDonorInfo)
    (h : i.beforeProcurement = false) : mayProcure c (.living i) = false := by
  simp [mayProcure, LivingDonorInfo.complete, h]

/-- Art. 14(1), (2): handling of donor and recipient data. -/
structure DataHandling where
  /-- Art. 14(1): third parties have access to the data. -/
  thirdPartyAccess : Bool
  /-- Art. 14(1): data rendered anonymous. -/
  anonymised : Bool
  /-- Art. 14(2)(a): security measures and safeguards against unauthorised changes. -/
  securityMeasures : Bool
  /-- Art. 14(2)(b): procedures to resolve data discrepancies. -/
  discrepancyProcedures : Bool
  /-- Art. 14(2)(c): no unauthorised disclosure, traceability guaranteed. -/
  noUnauthorisedDisclosure : Bool
  deriving DecidableEq, Repr

/-- Art. 14(1), (2): data protection and confidentiality requirements met. -/
def DataHandling.ok (h : DataHandling) : Bool :=
  (!h.thirdPartyAccess || h.anonymised) && h.securityMeasures && h.discrepancyProcedures &&
    h.noUnauthorisedDisclosure

/-- Art. 14(3): identities of donor and recipient may be disclosed to each other only where
    national law on disclosure (notably gamete donation) allows it. -/
def identityDisclosureAllowed (nationalLawPermits : Bool) : Bool := nationalLawPermits

/-- Art. 14(1): non-anonymised data accessible to third parties is never compliant. -/
theorem thirdParty_needs_anonymity (h : DataHandling) (h1 : h.thirdPartyAccess = true)
    (h2 : h.anonymised = false) : h.ok = false := by
  simp [DataHandling.ok, h1, h2]

/-! ## Responsible person (Art. 17) -/

/-- Art. 17(1)(a): field of the formal qualification. -/
inductive Field where
  | medical
  | biological
  | other
  deriving DecidableEq, Repr

/-- Art. 17(1): a candidate responsible person. -/
structure Candidate where
  /-- Art. 17(1)(a): field of the diploma, certificate or other evidence. -/
  field : Field
  /-- Art. 17(1)(a): university course, or a course recognised as equivalent. -/
  universityLevel : Bool
  /-- Art. 17(1)(b): months of practical experience in the relevant fields. -/
  experienceMonths : Nat
  deriving DecidableEq, Repr

/-- Art. 17(1): the minimum conditions of qualification (two years counted as 24 months). -/
def qualifies (c : Candidate) : Bool :=
  c.field != .other && c.universityLevel && decide (24 ≤ c.experienceMonths)

/-- Art. 17(1)(b): more experience never disqualifies a candidate. -/
theorem qualifies_mono (c : Candidate) (m : Nat) (hm : c.experienceMonths ≤ m)
    (h : qualifies c = true) : qualifies { c with experienceMonths := m } = true := by
  simp only [qualifies, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨h.1, by omega⟩

/-- Art. 17(1) compared with Art. 9(2) of Directive 2002/98/EC: the tissues test does not
    require post-graduate experience in authorised establishments, only experience in the
    relevant fields; both need 24 months. -/
theorem qualifies_vs_blood (c : Candidate) :
    qualifies c = Blood.qualifiesArt9_2
      ⟨match c.field with
        | .medical => .medical
        | .biological => .biological
        | .other => .other,
       c.universityLevel, c.experienceMonths, false⟩ := by
  obtain ⟨f, u, m⟩ := c
  cases f <;> rfl

/-! ## Reception, quarantine and distribution (Arts. 19 and 21(4)) -/

/-- Arts. 19 and 21(4): a received delivery or batch. -/
structure Batch where
  /-- Art. 19(3): packaging complies with Art. 28(f). -/
  packagingCompliant : Bool
  /-- Art. 19(1): donation tested under Art. 28(e). -/
  tested : Bool
  /-- Art. 19(6): donor information requirements of Art. 15 met. -/
  donorInfoMet : Bool
  /-- Art. 19(4): acceptance documented. -/
  acceptanceDocumented : Bool
  /-- Art. 19(5): identifying code assigned under Art. 8. -/
  coded : Bool
  /-- Art. 21(4): all requirements of the Directive met. -/
  allRequirementsMet : Bool
  deriving DecidableEq, Repr

/-- Arts. 19(3), 19(6) and 21(4): status of a batch. -/
inductive BatchStatus where
  /-- Art. 19(3): discarded. -/
  | discarded
  /-- Art. 19(6): held in quarantine. -/
  | quarantine
  /-- Art. 21(4): accepted but not yet distributable. -/
  | held
  /-- Art. 21(4): may be distributed. -/
  | distributable
  deriving DecidableEq, Repr

/-- Arts. 19(3), (4), (5), (6) and 21(4): status of a batch. -/
def Batch.status (b : Batch) : BatchStatus :=
  if !b.packagingCompliant then .discarded
  else if !(b.tested && b.donorInfoMet) then .quarantine
  else if b.acceptanceDocumented && b.coded && b.allRequirementsMet then .distributable
  else .held

/-- Arts. 19(6) and 21(4): a distributable batch has been tested and its donor information
    requirements are met. -/
theorem distributable_tested (b : Batch) (h : b.status = .distributable) :
    b.tested = true ∧ b.donorInfoMet = true := by
  obtain ⟨p, t, d, a, c, r⟩ := b
  cases p <;> cases t <;> cases d <;> simp_all [Batch.status]

/-- Art. 19(3): non-compliant packaging means discard, whatever else holds. -/
theorem bad_packaging_discarded (b : Batch) (h : b.packagingCompliant = false) :
    b.status = .discarded := by
  simp [Batch.status, h]

/-! ## Third parties (Art. 24) -/

/-- Art. 24(1): external activities influencing quality and safety. -/
inductive ThirdPartyCase where
  /-- Art. 24(1)(a): a processing stage entrusted to a third party. -/
  | processingStage
  /-- Art. 24(1)(b): goods and services affecting quality and safety, including distribution. -/
  | goodsAndServices
  /-- Art. 24(1)(c): services to a non-accredited tissue establishment. -/
  | servicesToUnaccredited
  /-- Art. 24(1)(d): distribution of tissues or cells processed by third parties. -/
  | distributesThirdPartyProcessed
  /-- Art. 24(1), first sentence: another external activity influencing quality and safety. -/
  | otherInfluencing
  /-- An external activity with no influence on quality and safety. -/
  | noInfluence
  deriving DecidableEq, Repr

/-- Art. 24(1): a written agreement is required. -/
def writtenAgreementRequired : ThirdPartyCase → Bool
  | .noInfluence => false
  | _ => true

/-! ## Reports (Arts. 12(1) and 26) -/

/-- Art. 12(1): the `n`-th Member State report on donation measures, due before 7 April 2006
    and every three years thereafter. -/
def art12ReportDue (n : Nat) : Date := ⟨2006 + 3 * n, 4, 7⟩

/-- Art. 26(1): the `n`-th Member State report, due before 7 April 2009 and every three years
    thereafter. -/
def art26_1ReportDue (n : Nat) : Date := ⟨2009 + 3 * n, 4, 7⟩

/-- Art. 26(3): the `n`-th Commission report, due before 7 April 2008 and every three years
    thereafter. -/
def art26_3ReportDue (n : Nat) : Date := ⟨2008 + 3 * n, 4, 7⟩

/-- Arts. 12(1) and 26: a report submitted on `submitted` meets the due date (strictly
    before). -/
def reportInTime (due submitted : Date) : Bool := decide (submitted.toDays < due.toDays)

/-- Arts. 12(1) and 26; Reg 2024/1938 Art. 85: a report due on `due` is owed only while the
    Directive applies. -/
def reportOwed (due : Date) : Bool := directiveApplies due

/-- Art. 26(1) and Reg 2024/1938 Art. 85: the report due before 7 April 2027 is the last one
    owed; the next (2030) is not. -/
theorem last_art26_report :
    art26_1ReportDue 6 = ⟨2027, 4, 7⟩ ∧ reportOwed (art26_1ReportDue 6) = true ∧
    reportOwed (art26_1ReportDue 7) = false := by decide

/-- Art. 12(1) and Art. 31(1): the first donation report falls due on the transposition
    date. -/
theorem first_art12_report : art12ReportDue 0 = transpositionDeadline := rfl

/-- Arts. 26(1) and 31(1): the phases are ordered: entry into force, transposition, first
    report, repeal. -/
theorem dates_ordered :
    inForce.toDays < transpositionDeadline.toDays ∧
    transpositionDeadline.toDays < (art26_1ReportDue 0).toDays ∧
    (art26_1ReportDue 0).toDays < sohoApplies.toDays := by decide

/-- Art. 33 of 32004L0023: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art33Addressees : List String := ["Member States"]

end EuLaw.Health.TissuesCells

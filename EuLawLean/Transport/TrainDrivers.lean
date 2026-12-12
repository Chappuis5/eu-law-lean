import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Directive 2007/59/EC: certification of train drivers

Source: Directive 2007/59/EC of the European Parliament and of the Council of 23 October 2007 on
the certification of train drivers operating locomotives and trains on the railway system in the
Community, OJ L 315, 3.12.2007, p. 51, ELI <http://data.europa.eu/eli/dir/2007/59/oj>,
CELEX 32007L0059.

Version used: the consolidated text 02007L0059-20190708, retrieved from CELLAR, which includes
Commission Directive 2014/82/EU (Annexes IV to VI, general professional knowledge), Commission
Directive (EU) 2016/882 (language requirements, Annex VI section 8) and Commission Regulation
(EU) 2019/554 (Annex VI section 8, the pilot projects of point (4)). CELLAR metadata, queried on
11 December 2026, records no later amending or repealing act: no Directive of 2025 or 2026
amends this Directive. It records a corrigendum, 32007L0059R(02) of 19 August 2025, published
in Latvian only, which does not affect the English text. Pending proposals were not checked
against their text; none is modelled.

Case law (operative part read on CELLAR): C-796/19 Commission v Austria (12 November 2020),
point 1: designating as "competent authority" an authority other than the safety authority of
Art. 16 of Directive 2004/49 breaches Art. 3(a). `CompetentAuthority.isValid` reflects it.

## Checked figures and rules

* Art. 2(1): drivers for a railway undertaking requiring a safety certificate or an
  infrastructure manager requiring a safety authorisation. Art. 2(3): optional exclusion of
  drivers operating exclusively on (a) metros, trams and light rail, (b) functionally separate
  local networks, (c) private freight infrastructure, (d) track temporarily closed for works,
  "without prejudice to Article 7".
* Art. 3(a): competent authority (see C-796/19). Art. 3(j): the certificate.
* Art. 4(1): a licence and one or more certificates. Art. 4(2): five exceptional cases in which
  the infrastructure part of the certificate is not required if a driver certified for that
  infrastructure sits next to the driver; the case (c) needs the infrastructure manager's
  agreement; the use is a decision of the railway undertaking; the infrastructure manager is
  informed beforehand. Art. 4(3): categories A (shunting, work trains, maintenance vehicles) and
  B (passengers and/or goods). Art. 4(4): Commission measures by 4 December 2008.
* Art. 7(1): a licence is valid throughout the Union; Art. 7(2): a certificate only on the
  infrastructure and rolling stock identified on it.
* Art. 9(2): stricter national requirements for licences issued on the Member State's own
  territory, but licences of other Member States are recognised.
* Art. 10 (not Art. 11): minimum age at least 20 years; a Member State may issue licences from
  18 years, the validity of such a licence then being limited to the territory of the issuing
  Member State.
* Art. 11(1): at least nine years' education (primary and secondary) and basic training at
  level 3 of Decision 85/368/EEC. Art. 11(2): medical examination (Annex II, sections 1.1 to
  1.3 and 2.1); Art. 11(3): occupational psychological examination (section 2.2); Art. 11(4):
  general professional competence (Annex IV).
* Art. 14(4): licence issued no later than one month after all documents are received.
  Art. 14(5): a licence is valid for 10 years, subject to Art. 16(1).
* Art. 16(1): periodic checks for the licence, medical frequency of Annex II section 3.1.
  Art. 16(2) and Annex VII: certificate checks at least every three years, and for linguistic
  and infrastructure knowledge also after any absence of more than one year.
* Art. 17: the licence remains valid on cessation of employment; the certificate becomes
  invalid. Art. 18(2): work incapacity of more than three months is reported to the competent
  authority.
* Art. 19(2): tasks (c), (g) and (i) cannot be delegated; Art. 19(4): delegation of tasks (a)
  or (b) to a railway undertaking requires that it issues licences only to its own drivers or
  has no exclusivity.
* Art. 27(1): independent assessment at intervals of not more than five years.
* Art. 29(4)(b), (c): four weeks to examine a request or report back; Art. 29(5): Commission
  opinion within three months.
* Art. 36(1): transposition before 4 December 2009; Art. 36(3): not for Cyprus and Malta as
  long as they have no railway system. Art. 37: phasing-in counted from the adoption of the
  basic parameters of the registers (two years) and from their setting-up (two and seven
  years). Art. 38: entry into force on the day following publication, 4 December 2007.
  Art. 28: Agency report by 4 June 2009, Commission report by 4 June 2010. Art. 34: smartcard
  study by 4 December 2012.
* Annex II 1.2: distance visual acuity 1,0, at least 0,5 for the worse eye; maximum correction
  hypermetropia +5, myopia -8, with derogations in exceptional cases after an eye specialist's
  opinion. Annex II 1.3: 40 dB at 500 and 1 000 Hz, 45 dB at 2 000 Hz, as guidelines only.
  Annex II 3.1: medical examinations at least every three years up to the age of 55, thereafter
  every year; an additional examination may follow at least 30 days' sick leave. Annex II 3.2:
  ECG at rest for drivers over 40 at the periodic examination.
* Annex VI section 8: language level B1 of the CEFR; derogation by the infrastructure manager
  for border sections; pilot projects: Commission decision within 60 days, deemed refused after
  90 days without solution, derogation of at most 36 months in total.

## Differences from the figures given with the task

The minimum age is in Art. 10, not Art. 11; basic education is Art. 11(1), not Art. 11(2)
(Art. 11(2) is the medical examination). The 10 years of Art. 14(5) and the three years up to
55, then every year (Annex II 3.1) are confirmed.

## Units

Ages in completed years, acuity in hundredths, dioptres in hundredths, hearing loss in dB.

## Assumptions

1. Age in completed years is `ageAt`, computed from the date keys: a person born on 29 February
   reaches an age on 1 March in common years.
2. Art. 10: the age that decides the territorial limit is the age on the date of issue, and the
   limit stays attached to the licence for its whole validity; the text does not say that it
   lapses when the holder turns 20.
3. Art. 14(5): the licence is valid from the date of issue to the day before the same date ten
   years later (`Date.addMonths`, so 29 February gives 28 February).
4. Annex II 3.1: the main reading (`nextMedicalDue`) sets the interval by the age at the last
   examination (three years if under 55, otherwise one); an examination at 54 is then due at
   57. The stricter reading (`nextMedicalDueAnnualFrom55`) also requires one by the 56th
   birthday, so that the first year after 55 is already annual. The due date itself is
   included. These are maximum intervals: the doctor may shorten them.
5. Annex II 3.2: "over 40 years of age" is read as having reached 40 completed years.
6. Annex VII: absence is measured from the later of the last check and the last activity on
   the route (or in the language); one record covers all infrastructures of a certificate.
7. Art. 37(3): an exemption from the medical requirements limits the licence to the listed
   Member States concerned, independently of the Art. 10 limit.
8. Art. 37: the date of adoption of the basic parameters of the registers and the date of
   their setting-up are parameters; this text does not give them.
-/

namespace EuLaw.Transport.TrainDrivers

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Dates (Arts. 4(4), 28, 34, 36, 37, 38) -/

/-- Art. 38: publication in OJ L 315 of 3 December 2007. -/
def published : Date := ⟨2007, 12, 3⟩

/-- Art. 38: entry into force on the day following publication. -/
def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 38: the Directive entered into force on 4 December 2007. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2007, 12, 4⟩ := by decide

/-- Art. 36(1): transposition "before 4 December 2009", so the last day is 3 December 2009. -/
def transpositionLastDay : Date := ⟨2009, 12, 3⟩

/-- Art. 36(3): the transposition obligation binds a Member State unless it is Cyprus or Malta
    without a railway system. -/
def transpositionBinding (m : MemberState) (hasRailwaySystem : Bool) : Bool :=
  !(m == .cyprus || m == .malta) || hasRailwaySystem

/-- Art. 4(4) and Art. 22(4): Commission measures (models, codes, register parameters) by
    4 December 2008. -/
def commissionMeasuresDeadline : Date := ⟨2008, 12, 4⟩

/-- Art. 28(1): Agency report on other crew members by 4 June 2009. -/
def agencyCrewReport : Date := ⟨2009, 6, 4⟩

/-- Art. 28(2): Commission report, with a proposal if appropriate, by 4 June 2010. -/
def commissionCrewReport : Date := ⟨2010, 6, 4⟩

/-- Art. 34: Agency smartcard study by 4 December 2012. -/
def smartcardStudy : Date := ⟨2012, 12, 4⟩

/-- Art. 37(1): registers set up within two years of the adoption of their basic parameters. -/
def registersDeadline (parametersAdopted : Date) : Date := parametersAdopted.addMonths 24

/-- Art. 37(2)(a): cross-border, cabotage and foreign freight drivers hold documents under the
    Directive within two years of the adoption of the register parameters. -/
def crossBorderDeadline (parametersAdopted : Date) : Date := parametersAdopted.addMonths 24

/-- Art. 37(2)(b): all new licences and certificates under the Directive within two years of
    the setting-up of the registers. -/
def newDocumentsDeadline (registersSetUp : Date) : Date := registersSetUp.addMonths 24

/-- Art. 37(2)(c) and Art. 37(3): all drivers hold conforming documents, and old entitlements
    end, within seven years of the setting-up of the registers. -/
def allDriversDeadline (registersSetUp : Date) : Date := registersSetUp.addMonths 84

/-- Art. 33: Agency report within four years of the adoption of the register parameters. -/
def agencyEvaluationReport (parametersAdopted : Date) : Date := parametersAdopted.addMonths 48

/-! ## Age (Art. 10) -/

/-- Helper for Art. 10 and Annex II: age in completed years on `d` of a person born on `birth`
    (0 before birth). -/
def ageAt (birth d : Date) : Nat := (d.key - birth.key) / 10000

/-- Art. 10: the general minimum age for a licence valid in the whole Union. -/
def fullAge : Nat := 20

/-- Art. 10: the lowest age at which a Member State may issue a (territorially limited)
    licence. -/
def earlyAge : Nat := 18

/-- Art. 10: a national minimum age complies if it is at least 18 (an age below 20 is allowed
    only with the territorial limit, which `Licence.validIn` applies automatically). -/
def nationalMinimumOk (nationalMin : Nat) : Bool := decide (earlyAge ≤ nationalMin)

/-! ## Licence requirements (Arts. 9, 11) -/

/-- Art. 11: the minimum requirements of a licence applicant. The examinations are inputs. -/
structure Applicant where
  /-- Date of birth (Art. 10). -/
  birth : Date
  /-- Art. 11(1): years of successfully completed primary and secondary education. -/
  yearsOfEducation : Nat
  /-- Art. 11(1): basic training at level 3 of Decision 85/368/EEC. -/
  level3Training : Bool
  /-- Art. 11(2): medical examination passed (Annex II 1.1 to 1.3 and 2.1). -/
  medicalPassed : Bool
  /-- Art. 11(3): occupational psychological examination passed (Annex II 2.2). -/
  psychologicalPassed : Bool
  /-- Art. 11(4): general professional competence examination passed (Annex IV). -/
  generalCompetencePassed : Bool
  deriving Repr

/-- Art. 11(1): at least nine years' education and level 3 basic training. -/
def basicEducationOk (a : Applicant) : Bool := decide (9 ≤ a.yearsOfEducation) && a.level3Training

/-- Art. 9(1) and Art. 11: all minimum requirements for a licence other than age. -/
def art11Met (a : Applicant) : Bool :=
  basicEducationOk a && a.medicalPassed && a.psychologicalPassed && a.generalCompetencePassed

/-- Arts. 9(1), 10 and 11: the competent authority may issue a licence on `d` under a national
    minimum age `nationalMin` (Art. 9(2) allows stricter national requirements, here the age). -/
def mayIssueLicence (nationalMin : Nat) (a : Applicant) (d : Date) : Bool :=
  nationalMinimumOk nationalMin && decide (nationalMin ≤ ageAt a.birth d) && art11Met a

/-- Art. 10: no licence is ever issued to a person under 18. -/
theorem mayIssue_age (nationalMin : Nat) (a : Applicant) (d : Date)
    (h : mayIssueLicence nationalMin a d = true) : earlyAge ≤ ageAt a.birth d := by
  unfold mayIssueLicence nationalMinimumOk at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-! ## The licence and its territorial validity (Arts. 7, 10, 14, 37(3)) -/

/-- Arts. 4(1)(a), 6(1) and 14: a licence, issued by the competent authority of `issuer`. -/
structure Licence where
  /-- Art. 6(1): the issuing Member State. -/
  issuer : MemberState
  /-- Annex I 2(d)(iii): the holder's date of birth. -/
  holderBirth : Date
  /-- Annex I 2(d)(iv): the date of issue. -/
  issued : Date
  /-- Art. 37(3): an exemption from the medical requirements, with the Member States concerned. -/
  medicalExemption : Option (List MemberState) := none
  deriving Repr

/-- Art. 10: the holder's age on the date of issue. -/
def Licence.ageAtIssue (l : Licence) : Nat := ageAt l.holderBirth l.issued

/-- Art. 10: a licence issued to a holder under 20 (necessarily 18 or 19). -/
def Licence.under20 (l : Licence) : Bool := decide (l.ageAtIssue < fullAge)

/-- Art. 7(1), limited by Art. 10 and Art. 37(3): the licence is valid in Member State `m`. -/
def Licence.validIn (l : Licence) (m : MemberState) : Bool :=
  (!l.under20 || m == l.issuer) &&
    (match l.medicalExemption with
     | none => true
     | some ms => ms.contains m)

/-- Art. 10: a licence issued before 20 is never valid outside the issuing Member State. -/
theorem under20_validIn (l : Licence) (h : l.under20 = true) (m : MemberState)
    (hv : l.validIn m = true) : m = l.issuer := by
  unfold Licence.validIn at hv
  rw [h] at hv
  simp only [Bool.not_true, Bool.false_or, Bool.and_eq_true, beq_iff_eq] at hv
  exact hv.1

/-- Art. 7(1): a licence issued at 20 or more, without an Art. 37(3) exemption, is valid in
    every Member State. -/
theorem full_validIn (l : Licence) (h : l.under20 = false) (he : l.medicalExemption = none)
    (m : MemberState) : l.validIn m = true := by
  unfold Licence.validIn
  rw [h, he]
  rfl

/-- Art. 9(2), Art. 7(1): the licence is valid in its issuing Member State unless an Art. 37(3)
    exemption leaves it out. -/
theorem validIn_issuer (l : Licence) (he : l.medicalExemption = none) :
    l.validIn l.issuer = true := by
  unfold Licence.validIn
  rw [he]
  simp

/-- Art. 14(5): the licence expires ten years after issue. -/
def Licence.expiry (l : Licence) : Date := l.issued.addMonths 120

/-- Art. 14(5): `d` falls in the ten-year validity of the licence. -/
def Licence.inValidityPeriod (l : Licence) (d : Date) : Bool :=
  decide (l.issued ≤ d) && decide (d < l.expiry)

/-- Art. 14(5): the expiry date is not before the date of issue. -/
theorem Licence.issued_le_expiry (l : Licence) (hv : l.issued.Valid) : l.issued ≤ l.expiry :=
  Date.toDays_le_addMonths hv 120

/-- Art. 14(4): the competent authority issues the licence no later than one month after
    receiving all the necessary documents. -/
def issueDeadline (documentsComplete : Date) : Date := documentsComplete.addMonths 1

/-! ## Medical periodicity (Art. 16(1), Annex II 3) -/

/-- Annex II 3.1: maximum interval in years between medical examinations, by age at the last
    examination: three years up to 55, then one year. -/
def medicalIntervalYears (ageAtExam : Nat) : Nat := if ageAtExam < 55 then 3 else 1

/-- Annex II 3.1: the interval is at most three years. -/
theorem medicalInterval_le_three (a : Nat) : medicalIntervalYears a ≤ 3 := by
  unfold medicalIntervalYears; split <;> omega

/-- Annex II 3.1: from 55 the interval is one year. -/
theorem medicalInterval_from55 (a : Nat) (h : 55 ≤ a) : medicalIntervalYears a = 1 := by
  unfold medicalIntervalYears; split <;> omega

/-- Annex II 3.1: the interval never grows with age. -/
theorem medicalInterval_antitone {a b : Nat} (h : a ≤ b) :
    medicalIntervalYears b ≤ medicalIntervalYears a := by
  unfold medicalIntervalYears; split <;> split <;> omega

/-- Art. 16(1) and Annex II 3.1 (Assumption 4, main reading): the last day for the next
    medical examination. -/
def nextMedicalDue (birth lastExam : Date) : Date :=
  lastExam.addMonths (12 * medicalIntervalYears (ageAt birth lastExam))

/-- Annex II 3.1: the next examination is due three years or one year after the last one. -/
theorem nextMedicalDue_cases (birth lastExam : Date) :
    nextMedicalDue birth lastExam = lastExam.addMonths 36 ∨
      nextMedicalDue birth lastExam = lastExam.addMonths 12 := by
  unfold nextMedicalDue medicalIntervalYears
  split
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- Annex II 3.1: after an examination at 55 or more, the next is due within one year. -/
theorem nextMedicalDue_from55 (birth lastExam : Date) (h : 55 ≤ ageAt birth lastExam) :
    nextMedicalDue birth lastExam = lastExam.addMonths 12 := by
  unfold nextMedicalDue
  rw [medicalInterval_from55 _ h]

/-- Helper for Annex II 3.1: the earlier of two dates. -/
def earlier (a b : Date) : Date := if a.toDays ≤ b.toDays then a else b

/-- Annex II 3.1 (Assumption 4, stricter reading): as `nextMedicalDue`, but an examination taken
    before 55 is also due by the 56th birthday. -/
def nextMedicalDueAnnualFrom55 (birth lastExam : Date) : Date :=
  if ageAt birth lastExam < 55 then earlier (nextMedicalDue birth lastExam) (birth.addMonths 672)
  else nextMedicalDue birth lastExam

/-- Annex II 3.1: the stricter reading never gives a later due date. -/
theorem annualFrom55_le (birth lastExam : Date) :
    nextMedicalDueAnnualFrom55 birth lastExam ≤ nextMedicalDue birth lastExam := by
  unfold nextMedicalDueAnnualFrom55
  split
  · unfold earlier
    split
    · exact Nat.le_refl _
    · next h2 => show Date.toDays _ ≤ Date.toDays _; omega
  · exact Nat.le_refl _

/-- Annex II 3.2: an ECG at rest is part of the periodic examination from 40 (Assumption 5). -/
def ecgRequired (birth exam : Date) : Bool := decide (40 ≤ ageAt birth exam)

/-- Annex II 3.1: the doctor may order an additional examination after at least 30 days'
    sick leave. -/
def additionalExamMayBeOrdered (sickLeaveDays : Nat) : Bool := decide (30 ≤ sickLeaveDays)

/-- Art. 16(1) and Art. 29(4)(a): what keeps a licence valid after issue. -/
structure LicenceUpkeep where
  /-- Annex II 3.1: date of the last medical examination. -/
  lastMedical : Date
  /-- Art. 16(1): periodic occupational psychological checks (Art. 11(3)) met. -/
  psychologicalChecksMet : Bool := true
  /-- Art. 29(4)(a): suspended by the competent authority. -/
  suspended : Bool := false
  deriving Repr

/-- Art. 16(1): the medical examinations are up to date on `d`. -/
def medicalUpToDate (birth : Date) (u : LicenceUpkeep) (d : Date) : Bool :=
  decide (d ≤ nextMedicalDue birth u.lastMedical)

/-- Arts. 14(5), 16(1) and 29(4)(a): the licence is valid on `d`. -/
def licenceValidAt (l : Licence) (u : LicenceUpkeep) (d : Date) : Bool :=
  l.inValidityPeriod d && medicalUpToDate l.holderBirth u d && u.psychologicalChecksMet &&
    !u.suspended

/-- Art. 16(1), Annex II 3.1: a holder examined at 55 or more whose next examination is more
    than one year late no longer holds a valid licence. -/
theorem licence_lapses_from55 (l : Licence) (u : LicenceUpkeep) (d : Date)
    (h55 : 55 ≤ ageAt l.holderBirth u.lastMedical)
    (hd : (u.lastMedical.addMonths 12).toDays < d.toDays) : licenceValidAt l u d = false := by
  have hn : ¬ (d ≤ nextMedicalDue l.holderBirth u.lastMedical) := by
    rw [nextMedicalDue_from55 _ _ h55]
    intro h
    exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hd h)
  unfold licenceValidAt medicalUpToDate
  simp [hn]

/-! ## Medical requirements (Annex II 1) -/

/-- Annex II 1.2: vision, acuity in hundredths, correction in hundredths of a dioptre. -/
structure Vision where
  /-- Aided or unaided distance visual acuity (1,0 = 100). -/
  acuity : Nat
  /-- Acuity of the worse eye. -/
  worseEye : Nat
  /-- Hypermetropia correction (+5 = 500). -/
  hypermetropia : Nat := 0
  /-- Myopia correction (-8 = 800). -/
  myopia : Nat := 0
  /-- Derogation on correction after an eye specialist's opinion, decided by the doctor. -/
  correctionDerogation : Bool := false
  /-- The other criteria of Annex II 1.2 (colour, field, binocular vision, contrast, dazzle). -/
  otherCriteria : Bool := true
  deriving Repr

/-- Annex II 1.2: the vision requirements are met. -/
def visionOk (v : Vision) : Bool :=
  decide (100 ≤ v.acuity) && decide (50 ≤ v.worseEye) &&
    (v.correctionDerogation || (decide (v.hypermetropia ≤ 500) && decide (v.myopia ≤ 800))) &&
    v.otherCriteria

/-- Annex II 1.2: better acuity never makes a fit driver unfit. -/
theorem visionOk_mono (v : Vision) (a w : Nat) (ha : v.acuity ≤ a) (hw : v.worseEye ≤ w)
    (h : visionOk v = true) : visionOk { v with acuity := a, worseEye := w } = true := by
  unfold visionOk at h ⊢
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨⟨⟨by omega, by omega⟩, h.1.2⟩, h.2⟩

/-- Annex II 1.3: the audiogram guidelines (loss at 500, 1 000 and 2 000 Hz, worse ear). They
    are guidelines: the requirement is sufficient hearing, judged by the doctor. -/
def hearingGuidelinesMet (loss500 loss1000 loss2000 : Nat) : Bool :=
  decide (loss500 ≤ 40) && decide (loss1000 ≤ 40) && decide (loss2000 ≤ 45)

/-! ## Certificate (Arts. 4, 7(2), 12, 13, 16(2), 17, Annex VII) -/

/-- Art. 4(3): categories of the certificate. -/
inductive Category where
  /-- Art. 4(3)(a): shunting locomotives, work trains, maintenance vehicles, shunting. -/
  | A
  /-- Art. 4(3)(b): carriage of passengers and/or goods. -/
  | B
  deriving DecidableEq, Repr

/-- Art. 3(j) and Art. 7(2): an infrastructure, located in a Member State. -/
structure Infra where
  /-- Member State where the infrastructure is located. -/
  state : MemberState
  /-- Identifier of the line or network. -/
  line : Nat
  deriving DecidableEq, Repr

/-- Annex VII: record of a periodic check. -/
structure CheckRecord where
  /-- Date of the last check. -/
  lastCheck : Date
  /-- Last activity on the route or with the language (Assumption 6). -/
  lastActivity : Date
  deriving Repr

/-- Helper for Annex VII: the later of two dates. -/
def later (a b : Date) : Date := if a.toDays ≤ b.toDays then b else a

/-- Art. 16(2) and Annex VII: the check is current on `d`: at least every three years, and, with
    the absence rule (points (a) and (b)), no absence of more than one year since the last check
    or activity. -/
def checkCurrent (absenceRule : Bool) (r : CheckRecord) (d : Date) : Bool :=
  decide (d ≤ r.lastCheck.addMonths 36) &&
    (!absenceRule || decide (d ≤ (later r.lastCheck r.lastActivity).addMonths 12))

/-- Annex VII: the absence rule only adds a condition. -/
theorem checkCurrent_absence (r : CheckRecord) (d : Date) (h : checkCurrent true r d = true) :
    checkCurrent false r d = true := by
  unfold checkCurrent at h ⊢
  revert h
  cases decide (d ≤ r.lastCheck.addMonths 36) <;> simp

/-- Arts. 4(1)(b), 6(2), 7(2) and 16(2): a harmonised complementary certificate. -/
structure Certificate where
  /-- Art. 4(3): categories authorised. -/
  categories : List Category
  /-- Art. 7(2): rolling stock types identified on it. -/
  rollingStock : List Nat
  /-- Art. 7(2): infrastructures identified on it. -/
  infrastructures : List Infra
  /-- Art. 17: the holder is still employed or contracted as a driver by the issuer. -/
  employed : Bool := true
  /-- Annex VII(c): rolling stock knowledge. -/
  rollingStockCheck : CheckRecord
  /-- Annex VII(b): infrastructure knowledge (Assumption 6). -/
  infraCheck : CheckRecord
  /-- Annex VII(a): linguistic knowledge, `none` for a native speaker. -/
  languageCheck : Option CheckRecord := none
  /-- Art. 29(4)(c): suspended by the issuing body. -/
  suspended : Bool := false
  deriving Repr

/-- Arts. 16(2) and 17 and Annex VII: the certificate is valid on `d`. -/
def certificateValidAt (c : Certificate) (d : Date) : Bool :=
  c.employed && !c.suspended && checkCurrent false c.rollingStockCheck d &&
    checkCurrent true c.infraCheck d &&
    (match c.languageCheck with
     | none => true
     | some r => checkCurrent true r d)

/-- Art. 17: a certificate becomes invalid when its holder ceases to be employed as a driver. -/
def Certificate.cease (c : Certificate) : Certificate := { c with employed := false }

/-- Art. 17: after cessation of employment the certificate is invalid on every date. -/
theorem cease_invalid (c : Certificate) (d : Date) : certificateValidAt c.cease d = false := by
  simp [certificateValidAt, Certificate.cease]

/-- Art. 4(2): the five exceptional cases. -/
inductive PilotCase where
  /-- Art. 4(2)(a): disturbance requiring deviation of trains or track maintenance. -/
  | disturbance
  /-- Art. 4(2)(b): exceptional one-off services with historical trains. -/
  | historicalTrain
  /-- Art. 4(2)(c): exceptional one-off freight services, with the manager's agreement. -/
  | oneOffFreight
  /-- Art. 4(2)(d): delivery or demonstration of a new train or locomotive. -/
  | newTrain
  /-- Art. 4(2)(e): training and examining drivers. -/
  | training
  deriving DecidableEq, Repr

/-- Art. 4(2): a driver certified for the infrastructure sits next to the driver. -/
structure PilotArrangement where
  /-- The exceptional case. -/
  case : PilotCase
  /-- Another driver with a valid certificate for the infrastructure sits next to the driver. -/
  certifiedDriverAlongside : Bool
  /-- Art. 4(2)(c): the infrastructure manager agrees. -/
  managerAgrees : Bool := false
  /-- Art. 4(2), second subparagraph: decision of the railway undertaking, not imposed. -/
  decidedByUndertaking : Bool := true
  /-- Art. 4(2), third subparagraph: the infrastructure manager is informed beforehand. -/
  managerInformed : Bool
  deriving Repr

/-- Art. 4(2): the exception applies. -/
def pilotApplies (p : PilotArrangement) : Bool :=
  p.certifiedDriverAlongside && p.decidedByUndertaking && p.managerInformed &&
    (p.case != .oneOffFreight || p.managerAgrees)

/-- Art. 4(2)(c): a one-off freight service without the manager's agreement is not covered. -/
theorem pilot_freight_needs_agreement (p : PilotArrangement) (hc : p.case = .oneOffFreight)
    (ha : p.managerAgrees = false) : pilotApplies p = false := by
  unfold pilotApplies; rw [hc, ha]; simp

/-- Art. 4(2): the exception is engaged for the infrastructure. -/
def pilotEngaged : Option PilotArrangement → Bool
  | none => false
  | some p => pilotApplies p

/-- Arts. 4, 7, 10, 14(5), 16 and 17: the driver may drive rolling stock `stock` in category
    `cat` on `infra` on `d`. The Art. 4(2) exception replaces only the infrastructure entry of
    the certificate. -/
def mayDrive (l : Licence) (u : LicenceUpkeep) (c : Certificate) (infra : Infra) (stock : Nat)
    (cat : Category) (pilot : Option PilotArrangement) (d : Date) : Bool :=
  l.validIn infra.state &&
    (licenceValidAt l u d &&
      (certificateValidAt c d && c.rollingStock.contains stock && c.categories.contains cat &&
        (c.infrastructures.contains infra || pilotEngaged pilot)))

/-- Art. 7(1) and Art. 10: driving requires a licence valid in the Member State. -/
theorem mayDrive_validIn {l u c infra stock cat pilot d}
    (h : mayDrive l u c infra stock cat pilot d = true) : l.validIn infra.state = true :=
  ((Bool.and_eq_true _ _).mp h).1

/-- Art. 4(1)(a) and Art. 4(2): no exception dispenses with a valid licence. -/
theorem mayDrive_licenceValid {l u c infra stock cat pilot d}
    (h : mayDrive l u c infra stock cat pilot d = true) : licenceValidAt l u d = true :=
  ((Bool.and_eq_true _ _).mp ((Bool.and_eq_true _ _).mp h).2).1

/-- Art. 10: a driver whose licence was issued before 20 never drives on infrastructure of
    another Member State, even with an Art. 4(2) pilot driver. -/
theorem under20_no_crossBorder {l u c infra stock cat pilot d} (hl : l.under20 = true)
    (h : mayDrive l u c infra stock cat pilot d = true) : infra.state = l.issuer :=
  under20_validIn l hl _ (mayDrive_validIn h)

/-! ## Language (Art. 12, Annex VI section 8) -/

/-- Annex VI 8(2): levels of the Common European Framework of Reference for Languages. -/
inductive CEFR where
  | A1 | A2 | B1 | B2 | C1 | C2
  deriving DecidableEq, Repr

/-- Helper for Annex VI 8(2): rank of a CEFR level. -/
def CEFR.rank : CEFR → Nat
  | .A1 => 1 | .A2 => 2 | .B1 => 3 | .B2 => 4 | .C1 => 5 | .C2 => 6

/-- Art. 12 and Annex VI 8(2), (3): level B1 in a language of the infrastructure manager, unless
    the manager granted a border-section derogation. -/
def languageOk (level : CEFR) (borderDerogation : Bool) : Bool :=
  decide (CEFR.B1.rank ≤ level.rank) || borderDerogation

/-- Annex VI 8(5): Commission decision on a pilot project within 60 days of a complete
    application. -/
def pilotDecisionDeadline (complete : Date) : Date := complete.addDays 60

/-- Annex VI 8(5): without a mutually acceptable solution within 90 days of the request, the
    pilot project is deemed refused. -/
def pilotDeemedRefused (request : Date) : Date := request.addDays 90

/-- Annex VI 8(6): a pilot derogation lasts at most 36 months in total, renewals included. -/
def pilotDurationOk (monthsGranted : List Nat) : Bool := decide (monthsGranted.sum ≤ 36)

/-! ## Scope (Art. 2) and competent authority (Art. 3(a)) -/

/-- Art. 2(3): networks a Member State may exclude when a driver operates exclusively on them. -/
inductive ExcludableNetwork where
  /-- Art. 2(3)(a): metros, trams and other light rail. -/
  | lightRail
  /-- Art. 2(3)(b): functionally separate local, urban or suburban networks. -/
  | separateLocal
  /-- Art. 2(3)(c): private infrastructure for the owner's own freight. -/
  | privateFreight
  /-- Art. 2(3)(d): track temporarily closed for works. -/
  | closedForWorks
  deriving DecidableEq, Repr

/-- Art. 2: the driver's activity. -/
structure Activity where
  /-- Art. 2(1): for a railway undertaking requiring a safety certificate. -/
  forCertifiedUndertaking : Bool
  /-- Art. 2(1): for an infrastructure manager requiring a safety authorisation. -/
  forAuthorisedManager : Bool
  /-- Art. 2(3): the network the driver operates on exclusively, if excludable. -/
  exclusivelyOn : Option ExcludableNetwork := none
  deriving Repr

/-- Art. 2(1): the driver is within the Directive's scope. -/
def inScope (a : Activity) : Bool := a.forCertifiedUndertaking || a.forAuthorisedManager

/-- Art. 2(3): the national implementing measures apply, given the exclusions the Member State
    chose (without prejudice to Art. 7). -/
def nationalMeasuresApply (excluded : List ExcludableNetwork) (a : Activity) : Bool :=
  inScope a &&
    (match a.exclusivelyOn with
     | none => true
     | some n => !excluded.contains n)

/-- Art. 2(3): a driver who also operates outside the excludable networks cannot be excluded. -/
theorem not_exclusive_applies (excluded : List ExcludableNetwork) (a : Activity)
    (hs : inScope a = true) (he : a.exclusivelyOn = none) :
    nationalMeasuresApply excluded a = true := by
  unfold nationalMeasuresApply; rw [hs, he]; rfl

/-- Art. 3(a): the authority designated as competent authority. -/
structure CompetentAuthority where
  /-- It is the safety authority of Art. 16 of Directive 2004/49. -/
  isSafetyAuthority : Bool
  deriving Repr

/-- Art. 3(a), as read in C-796/19: only the safety authority may be the competent authority. -/
def CompetentAuthority.isValid (a : CompetentAuthority) : Bool := a.isSafetyAuthority

/-! ## Tasks of the competent authority (Art. 19) -/

/-- Art. 19(1): the tasks (a) to (i). -/
inductive Task where
  | a | b | c | d | e | f | g | h | i
  deriving DecidableEq, Repr

/-- Art. 19(2): tasks (c), (g) and (i) cannot be delegated. -/
def Task.nonDelegable (t : Task) : Bool := t == .c || t == .g || t == .i

/-- Art. 19(2) and (4): delegation of `t`; to a railway undertaking, tasks (a) and (b) require
    that it issues licences only to its own drivers or has no exclusivity. -/
def delegationAllowed (t : Task) (toUndertaking ownDriversOnly noExclusivity : Bool) : Bool :=
  !t.nonDelegable &&
    (!(toUndertaking && (t == .a || t == .b)) || ownDriversOnly || noExclusivity)

/-- Art. 19(2): suspension and withdrawal (task (c)) is never delegated. -/
theorem task_c_not_delegated (u o n : Bool) : delegationAllowed .c u o n = false := by
  simp [delegationAllowed, Task.nonDelegable]

/-! ## Monitoring and controls (Arts. 18, 27, 29) -/

/-- Art. 18(2): a work incapacity of more than three months is reported to the competent
    authority. -/
def incapacityReportable (start current : Date) : Bool := decide (start.addMonths 3 < current)

/-- Art. 27(1): the next independent assessment is due within five years of the last one. -/
def nextAssessmentDue (last : Date) : Date := last.addMonths 60

/-- Art. 29(4)(b) and (c): four weeks to examine a request or to report back. -/
def responseDeadline (request : Date) : Date := request.addDays 28

/-- Art. 29(5): Commission opinion within three months of the referral. -/
def commissionOpinionDeadline (referral : Date) : Date := referral.addMonths 3

/-- Art. 29(4)(b), (c): the response deadline falls after the request. -/
theorem request_le_response (r : Date) : r ≤ responseDeadline r :=
  show r.toDays ≤ (r.addDays 28).toDays by
    unfold Date.addDays
    rw [(Date.ofDays_spec _).2]
    omega

/-- Art. 39 of 32007L0059: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art39Addressees : List String := ["Member States"]

end EuLaw.Transport.TrainDrivers

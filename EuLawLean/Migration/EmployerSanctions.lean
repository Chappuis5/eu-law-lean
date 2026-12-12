import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2009/52/EC: sanctions against employers of illegally staying third-country nationals

Directive 2009/52/EC of the European Parliament and of the Council of 18 June 2009 providing for
minimum standards on sanctions and measures against employers of illegally staying
third-country nationals, OJ L 168, 30.6.2009, p. 24, ELI
<http://data.europa.eu/eli/dir/2009/52/oj>, CELEX 32009L0052.

## Version used

The original text (32009L0052). The Directive has not been amended. No pending proposal is
modelled.

## Checked figures and rules

* Art. 3: the prohibition of illegal employment and the national option not to apply it to
  persons whose removal is postponed and who may work under national law (Art. 3(3)).
* Art. 4: the three obligations of employers (Art. 4(1)), the optional exemption from
  notification for long-term residents (Art. 4(2), second subparagraph) and the safe harbour of
  Art. 4(3), lost when the employer knew of the forgery.
* Art. 5: financial sanctions increasing with the number of workers, the costs of return or
  their inclusion in the sanction (Art. 5(2)(b)), and the optional reduction for private
  households without particularly exploitative conditions (Art. 5(3)).
* Art. 6(1) and (3): back payments of remuneration, taxes and contributions and sending costs;
  presumption of the minimum wage and of an employment relationship of at least three months.
* Art. 7: exclusions from public benefits and public contracts for up to five years, recovery of
  aid granted up to 12 months before detection, closure or withdrawal of a licence only if
  justified by gravity, and the private household option (Art. 7(2)).
* Art. 8: liability of the direct contractor, of the main and intermediate contractors who knew,
  the due diligence defence (Art. 8(3)), and the payments covered (Art. 8(1)(a), (b)).
* Art. 9: the five circumstances that make an intentional infringement a criminal offence.
* Art. 11: liability of legal persons for leaders and for lack of supervision.
* Art. 13(4): permits of limited duration for offences under Art. 9(1)(c) or (e).
* Art. 14(2): yearly inspection reports before 1 July.
* Arts. 16(1), 17 and 18: Commission reports from 20 July 2014 and every three years,
  transposition by 20 July 2011, entry into force on the 20th day following publication
  (20 July 2009).

## Assumptions

* The national financial sanction is a base amount plus an amount per illegally employed worker,
  in whole currency units; Art. 5(2)(a) then requires a positive amount per worker.
* Amounts of remuneration are whole currency units per month and periods are whole months.
* "Up to 12 months preceding the detection" (Art. 7(1)(c)) is computed with `addMonths` from the
  date the aid was granted.
* Qualitative facts (intent, gravity, knowledge, due diligence, particularly exploitative
  conditions) are Boolean inputs.

Not modelled: subject matter and definitions (Arts. 1, 2), the effectiveness of sanctions and
criminal penalties (Arts. 5(1), 10), claim mechanisms and information (Art. 6(2), (4), (5)),
stricter liability rules (Art. 8(4)), incitement (Art. 9(2)), penalties of legal persons
(Art. 12), complaints (Art. 13(1) to (3)), risk assessment (Art. 14(1)), more favourable
provisions (Art. 15), information for the reports (Art. 16(2)) and addressees (Art. 19).
-/

namespace EuLaw.Migration.EmployerSanctions

open EuLaw.Time

/-! ## Dates (Arts. 14, 16, 17 and 18) -/

/-- Publication in OJ L 168 of 30 June 2009. -/
def published : Date := ⟨2009, 6, 30⟩

/-- Art. 18: entry into force on the 20th day following publication (20 July 2009). -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 17(1): transposition by 20 July 2011. -/
def transpositionDeadline : Date := ⟨2011, 7, 20⟩

/-- Art. 16(1): Commission report by 20 July 2014 and every three years thereafter. -/
def reportDue (n : Nat) : Date := ⟨2014 + 3 * n, 7, 20⟩

/-- Art. 14(2): the inspections of year `y` are communicated before 1 July of year `y + 1`. -/
def inspectionReportLimit (y : Nat) : Date := ⟨y + 1, 7, 1⟩

/-- Art. 14(2): a communication on date `d` of the inspections of year `y` is in time. -/
def inspectionReportTimely (y : Nat) (d : Date) : Bool := decide (d < inspectionReportLimit y)

/-! ## National choices -/

/-- The options the Directive leaves to the Member States, and the financial sanction. -/
structure NationalLaw where
  /-- Art. 3(3): the prohibition is not applied to persons whose removal is postponed and who
      may work under national law. -/
  exemptPostponedRemoval : Bool := false
  /-- Art. 4(2), second subparagraph: no notification for long-term residents. -/
  exemptLongTermResidents : Bool := false
  /-- Art. 5(2)(a): base amount of the financial sanction. -/
  fineBase : Nat
  /-- Art. 5(2)(a): amount added for each illegally employed third-country national. -/
  finePerWorker : Nat
  /-- Art. 5(2)(b), second sentence: the average costs of return are reflected in the
      financial sanction instead of being charged separately. -/
  returnCostsInFine : Bool := false
  /-- Art. 5(3): reduced financial sanctions for private households. -/
  reducedForHouseholds : Bool := false
  /-- Art. 7(2): the measures of Art. 7(1) are not applied to private households. -/
  measuresSpareHouseholds : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(2)(a): the financial sanction for `n` illegally employed third-country nationals. -/
def NationalLaw.fine (l : NationalLaw) (n : Nat) : Nat := l.fineBase + l.finePerWorker * n

/-- Art. 5(2)(a): the sanction must increase with the number of workers. -/
def NationalLaw.compliant (l : NationalLaw) : Bool := decide (0 < l.finePerWorker)

/-- Art. 5(2)(a): in a compliant Member State, more workers always mean a higher sanction. -/
theorem fine_increasing (l : NationalLaw) (h : l.compliant = true) {m n : Nat} (hmn : m < n) :
    l.fine m < l.fine n := by
  simp only [NationalLaw.compliant, decide_eq_true_eq] at h
  simp only [NationalLaw.fine]
  have : l.finePerWorker * m < l.finePerWorker * n := Nat.mul_lt_mul_of_pos_left hmn h
  omega

/-! ## Prohibition and obligations of employers (Arts. 3 and 4) -/

/-- The situation of a worker. -/
structure Worker where
  /-- Art. 2(b): the worker does not fulfil the conditions for stay or residence. -/
  illegallyStaying : Bool
  /-- Art. 3(3): removal postponed and work allowed under national law. -/
  postponedAndAllowedToWork : Bool := false
  /-- Art. 4(2), second subparagraph: long-term resident status under Directive 2003/109. -/
  longTermResident : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1) and (3): the employment is prohibited. -/
def prohibited (l : NationalLaw) (w : Worker) : Bool :=
  w.illegallyStaying && !(l.exemptPostponedRemoval && w.postponedAndAllowedToWork)

/-- Art. 3: a worker who stays legally is never covered by the prohibition. -/
theorem legal_not_prohibited (l : NationalLaw) (w : Worker) (h : w.illegallyStaying = false) :
    prohibited l w = false := by
  simp [prohibited, h]

/-- What the employer did before and during the employment. -/
structure EmployerChecks where
  /-- Art. 4(1)(a): a valid residence permit or authorisation was required and presented. -/
  permitPresented : Bool
  /-- Art. 4(1)(b): a copy or record is kept for the duration of the employment. -/
  copyKept : Bool
  /-- Art. 4(1)(c): the start of employment was notified. -/
  notified : Bool
  /-- Art. 4(3): the employer knew the document was a forgery. -/
  knewForgery : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(1)(c) and (2): notification is required. -/
def notificationRequired (l : NationalLaw) (w : Worker) : Bool :=
  !(l.exemptLongTermResidents && w.longTermResident)

/-- Art. 4(1): the employer fulfilled its obligations. -/
def obligationsFulfilled (l : NationalLaw) (w : Worker) (c : EmployerChecks) : Bool :=
  c.permitPresented && c.copyKept && (c.notified || !notificationRequired l w)

/-- Arts. 3 and 4(3): the employer is liable for the infringement of the prohibition. -/
def employerLiable (l : NationalLaw) (w : Worker) (c : EmployerChecks) : Bool :=
  prohibited l w && (!obligationsFulfilled l w c || c.knewForgery)

/-- Art. 4(3): an employer who fulfilled the obligations and did not know of a forgery is not
    liable. -/
theorem safe_harbour (l : NationalLaw) (w : Worker) (c : EmployerChecks)
    (h : obligationsFulfilled l w c = true) (hk : c.knewForgery = false) :
    employerLiable l w c = false := by
  simp [employerLiable, h, hk]

/-! ## Financial sanctions (Art. 5) -/

/-- Art. 5(2)(b): the costs of return are charged on top of the sanction. -/
def returnCostsCharged (l : NationalLaw) (returnCarriedOut : Bool) : Bool :=
  returnCarriedOut && !l.returnCostsInFine

/-- Art. 5(3): the sanction may be reduced for a natural person employing for private purposes
    without particularly exploitative working conditions. -/
def mayReduce (l : NationalLaw) (privateHousehold exploitative : Bool) : Bool :=
  l.reducedForHouseholds && privateHousehold && !exploitative

/-- Art. 5(3): particularly exploitative conditions always exclude the reduction. -/
theorem exploitative_no_reduction (l : NationalLaw) (p : Bool) : mayReduce l p true = false := by
  simp [mayReduce]

/-! ## Back payments (Art. 6) -/

/-- Art. 6(3): the presumed length of the employment, in months: at least three months unless
    the employer or the employee proves another length. -/
def presumedMonths (proven : Option Nat) : Nat := proven.getD 3

/-- Art. 6(1)(a): the presumed monthly remuneration: at least the minimum wage unless the
    employer or the employee proves another level. -/
def presumedPay (minimumWage : Nat) (proven : Option Nat) : Nat := proven.getD minimumWage

/-- The facts used to compute the back payments. -/
structure BackPayFacts where
  /-- Art. 6(1)(a): the applicable minimum wage per month. -/
  minimumWage : Nat
  /-- Art. 6(1)(a): the remuneration per month proved by either party. -/
  provenPay : Option Nat := none
  /-- Art. 6(3): the length of the employment proved by either party, in months. -/
  provenMonths : Option Nat := none
  /-- Remuneration already paid to the worker. -/
  alreadyPaid : Nat := 0
  /-- Art. 6(1)(b): taxes, contributions, penalty payments and fines due. -/
  taxesAndContributions : Nat
  /-- Art. 6(1)(c): cost of sending the back payments to the country of return. -/
  sendingCost : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 6(1)(a): the outstanding remuneration. -/
def outstandingRemuneration (f : BackPayFacts) : Nat :=
  presumedMonths f.provenMonths * presumedPay f.minimumWage f.provenPay - f.alreadyPaid

/-- Art. 6(1): everything the employer is liable to pay. -/
def backPayment (f : BackPayFacts) : Nat :=
  outstandingRemuneration f + f.taxesAndContributions + f.sendingCost

/-- Art. 6(3): without proof, unpaid work counts as three months at the minimum wage. -/
theorem default_three_months (f : BackPayFacts) (hp : f.provenPay = none)
    (hm : f.provenMonths = none) (h0 : f.alreadyPaid = 0) :
    outstandingRemuneration f = 3 * f.minimumWage := by
  simp [outstandingRemuneration, presumedMonths, presumedPay, hp, hm, h0]

/-! ## Other measures (Art. 7) -/

/-- Art. 7(1): the other measures against employers. -/
inductive Measure where
  /-- Art. 7(1)(a): exclusion from public benefits, aid or subsidies for `months` months. -/
  | benefitsExclusion (months : Nat)
  /-- Art. 7(1)(b): exclusion from public contracts for `months` months. -/
  | contractExclusion (months : Nat)
  /-- Art. 7(1)(c): recovery of aid granted on `granted`, the illegal employment being
      detected on `detected`. -/
  | aidRecovery (granted detected : Date)
  /-- Art. 7(1)(d): closure of establishments or withdrawal of a licence. -/
  | closure
  deriving DecidableEq, Repr

/-- Art. 7(1)(c): aid granted within the 12 months preceding detection may be recovered. -/
def aidRecoverable (granted detected : Date) : Bool :=
  decide (granted ≤ detected) && decide (detected ≤ granted.addMonths 12)

/-- Art. 7(1): the measure stays within the limits of the Directive; closure needs an
    infringement whose gravity justifies it. -/
def Measure.withinLimits (gravity : Bool) : Measure → Bool
  | .benefitsExclusion m => decide (m ≤ 60)
  | .contractExclusion m => decide (m ≤ 60)
  | .aidRecovery g d => aidRecoverable g d
  | .closure => gravity

/-- Art. 7: the measure may be applied to the employer. -/
def measureAllowed (l : NationalLaw) (privateHousehold gravity : Bool) (m : Measure) : Bool :=
  !(l.measuresSpareHouseholds && privateHousehold) && m.withinLimits gravity

/-- Art. 7(1)(a) and (b): no exclusion beyond five years. -/
theorem no_exclusion_beyond_five_years (l : NationalLaw) (p g : Bool) (m : Nat) (h : 60 < m) :
    measureAllowed l p g (.benefitsExclusion m) = false ∧
    measureAllowed l p g (.contractExclusion m) = false := by
  have : decide (m ≤ 60) = false := by simp only [decide_eq_false_iff_not]; omega
  simp [measureAllowed, Measure.withinLimits, this]

/-! ## Subcontracting (Art. 8) -/

/-- The persons who may be liable for the payments. -/
inductive Party where
  /-- The employer itself. -/
  | employer
  /-- Art. 8(1): the contractor of which the employer is a direct subcontractor. -/
  | directContractor
  /-- Art. 8(2): the main contractor or an intermediate subcontractor. -/
  | upstreamContractor
  deriving DecidableEq, Repr

/-- Art. 8(1) to (3): the party may be liable; `knew` is the knowledge required by
    Art. 8(2), `dueDiligence` the defence of Art. 8(3). -/
def mayBeLiable (subcontracted : Bool) (knew dueDiligence : Bool) : Party → Bool
  | .employer => true
  | .directContractor => subcontracted && !dueDiligence
  | .upstreamContractor => subcontracted && knew && !dueDiligence

/-- Art. 8(1): the amount a contractor may be liable for: the financial sanction and the back
    payments of Art. 6(1)(a) and (c), not the taxes and contributions of Art. 6(1)(b). -/
def contractorAmount (fine : Nat) (f : BackPayFacts) : Nat :=
  fine + outstandingRemuneration f + f.sendingCost

/-- Art. 8(3): due diligence protects every contractor. -/
theorem due_diligence_protects (s k : Bool) (p : Party) (hp : p ≠ .employer) :
    mayBeLiable s k true p = false := by
  cases p <;> simp_all [mayBeLiable]

/-- Art. 8: the contractor never pays the taxes and contributions of Art. 6(1)(b). -/
theorem contractor_without_taxes (fine : Nat) (f : BackPayFacts) :
    contractorAmount fine f + f.taxesAndContributions = fine + backPayment f := by
  simp only [contractorAmount, backPayment]
  omega

/-! ## Criminal offences (Arts. 9, 11 and 13(4)) -/

/-- The circumstances of Art. 9(1). -/
structure Circumstances where
  /-- Art. 9(1)(a): the infringement continues or is persistently repeated. -/
  persistent : Bool := false
  /-- Art. 9(1)(b): simultaneous employment of a significant number of workers. -/
  significantNumber : Bool := false
  /-- Art. 9(1)(c): particularly exploitative working conditions. -/
  exploitative : Bool := false
  /-- Art. 9(1)(d): the employer knows the worker is a victim of trafficking. -/
  knownTraffickingVictim : Bool := false
  /-- Art. 9(1)(d): the employer was charged or convicted under Framework Decision
      2002/629/JHA. -/
  chargedWithTrafficking : Bool := false
  /-- Art. 9(1)(e): the illegal employment of a minor. -/
  minor : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1): the infringement is a criminal offence. -/
def criminalOffence (intentional : Bool) (c : Circumstances) : Bool :=
  intentional && (c.persistent || c.significantNumber || c.exploitative ||
    (c.knownTraffickingVictim && !c.chargedWithTrafficking) || c.minor)

/-- Art. 9(1): without intent there is no criminal offence under the Directive. -/
theorem unintentional_no_offence (c : Circumstances) : criminalOffence false c = false := rfl

/-- Art. 11(1)(a) to (c): the basis of the leading position. -/
inductive LeadingBasis where
  /-- Art. 11(1)(a): a power of representation. -/
  | representation
  /-- Art. 11(1)(b): an authority to take decisions. -/
  | decisions
  /-- Art. 11(1)(c): an authority to exercise control. -/
  | control
  deriving DecidableEq, Repr

/-- Art. 11(1) and (2): the legal person may be held liable for the offence; `leader` is the
    basis of the leading position of the offender, if any. -/
def legalPersonLiable (forItsBenefit : Bool) (leader : Option LeadingBasis)
    (lackOfSupervision : Bool) : Bool :=
  forItsBenefit && (leader.isSome || lackOfSupervision)

/-- Art. 13(4): offences for which permits of limited duration may be granted. -/
def permitPossible (intentional : Bool) (c : Circumstances) : Bool :=
  criminalOffence intentional c && (c.exploitative || c.minor)

/-- Art. 13(4): only exploitation or minors open the permit; persistence alone does not. -/
theorem persistent_no_permit : permitPossible true { persistent := true } = false := rfl

/-- Art. 19 of 32009L0052: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art19Addressees : List String := ["Member States"]

end EuLaw.Migration.EmployerSanctions

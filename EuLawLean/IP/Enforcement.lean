import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments

/-!
# Enforcement of intellectual property rights and protection of trade secrets

Two civil-enforcement directives with a common architecture (evidence, provisional measures,
injunctions and corrective measures, damages, publication):

* **Directive 2004/48/EC** on the enforcement of intellectual property rights ("IPRED"),
  OJ L 157, 30.4.2004, p. 45, corrigendum OJ L 195, 2.6.2004, p. 16 (CELEX 32004L0048).
  Never amended: CELLAR lists a single consolidated version, 02004L0048-20040430, and flags
  the act in force on 10 December 2026. Entry into force on the twentieth day after
  publication (Art. 21): 20 May 2004. Transposition: 24 months after adoption (Art. 20(1)),
  i.e. 29 April 2006. Status 2024-2026: no amending act and no pending legislative proposal;
  the Commission published a follow-up study on the application of IPRED in February 2026
  and adopted Recommendation C(2024) 1739 on measures to combat counterfeiting (soft law, not
  modelled).
* **Directive (EU) 2016/943** on the protection of undisclosed know-how and business
  information (trade secrets), OJ L 157, 15.6.2016, p. 1 (CELEX 32016L0943). Never amended
  (single consolidated version 02016L0943-20160615), in force. Entry into force 5 July 2016
  (Art. 20), transposition 9 June 2018 (Art. 19). The Art. 18(3) evaluation was due by
  9 June 2026. Directive (EU) 2019/1937 (whistleblowers), Art. 21(7), makes reports and
  public disclosures that meet its conditions lawful under Art. 3(2) of this Directive.

Both directives set the same default period for starting proceedings on the merits after a
provisional measure: 20 working days or 31 calendar days, "whichever is the longer"
(IPRED Arts. 7(3) and 9(5); Trade Secrets Directive Art. 11(3)(a)). It is computed here with
the working days of Regulation 1182/71 (`addWorkingDays`), counted from the day after the day
on which the measure is ordered (assumption: the directives do not say from which event the
period runs; the order date is a parameter, so a notification date can be used instead).
National holidays are a parameter.

Leading CJEU cases used: C-275/06 Promusicae, C-580/13 Coty Germany, C-264/19 Constantin
Film, C-597/19 Mircom, C-367/15 Stowarzyszenie OTK, C-99/15 Liffers, C-57/15 United Video
Properties, C-688/17 Bayer Pharma, C-70/10 Scarlet Extended, C-494/15 Tommy Hilfiger.
-/

namespace EuLaw.IP.Enforcement

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays)

/-! ## Common rule: the 20 working days / 31 calendar days period -/

/-- Default period to institute proceedings on the merits (IPRED Arts. 7(3), 9(5); Trade
    Secrets Directive Art. 11(3)(a)): the later of the 20th working day and the 31st calendar
    day after the order (day numbers, see `EuLaw.Time.Calendar`). -/
def defaultMeritsDeadline (hol : List Date) (order : Nat) : Nat :=
  max (addWorkingDays hol order 20) (order + 31)

/-- Where national law allows it, the court ordering the measure may fix the period itself
    (`some days`); otherwise the default applies. -/
def meritsDeadline (hol : List Date) (order : Nat) (courtPeriod : Option Nat) : Nat :=
  match courtPeriod with
  | some p => order + p
  | none => defaultMeritsDeadline hol order

/-- On the defendant's request, the measure must be revoked or cease to have effect if no
    proceedings on the merits have been instituted by the deadline (instituted on day
    `instituted`, or never). -/
def mustLapse (hol : List Date) (order : Nat) (courtPeriod : Option Nat)
    (instituted : Option Nat) (defendantRequests : Bool) : Bool :=
  defendantRequests &&
    match instituted with
    | none => true
    | some d => d > meritsDeadline hol order courtPeriod

/-- "Whichever is the longer": the applicant always has at least 31 calendar days. -/
theorem thirtyOne_le_default (hol : List Date) (order : Nat) :
    order + 31 ≤ defaultMeritsDeadline hol order := Nat.le_max_right _ _

/-- ... and at least 20 working days. -/
theorem workingDays_le_default (hol : List Date) (order : Nat) :
    addWorkingDays hol order 20 ≤ defaultMeritsDeadline hol order := Nat.le_max_left _ _

/-- Proceedings instituted within 31 calendar days always prevent the lapse under the
    default period. -/
theorem no_lapse_within_31 (hol : List Date) (order d : Nat) (h : d ≤ order + 31) (r : Bool) :
    mustLapse hol order none (some d) r = false := by
  have := thirtyOne_le_default hol order
  cases r
  · rfl
  · show decide (d > defaultMeritsDeadline hol order) = false
    simp only [decide_eq_false_iff_not]; omega

/-- Without the defendant's request, nothing lapses automatically under the directives. -/
theorem no_lapse_without_request (hol : List Date) (order : Nat) (c i : Option Nat) :
    mustLapse hol order c i false = false := rfl

/-! ### Without public holidays, the 31 calendar days always govern -/

private theorem isWorkingDay_nil_add7 (n : Nat) : isWorkingDay [] (n + 7) = isWorkingDay [] n := by
  simp only [isWorkingDay, isWeekend, isHoliday, List.any_nil, Bool.not_false, Bool.and_true]
  have : (n + 7) % 7 = n % 7 := by omega
  rw [this]

private theorem searchWorking_nil_add7 (f n : Nat) :
    searchWorking [] f (n + 7) = searchWorking [] f n + 7 := by
  induction f generalizing n with
  | zero => rfl
  | succ f ih =>
    simp only [searchWorking, isWorkingDay_nil_add7]
    split
    · rfl
    · rw [show n + 7 + 1 = (n + 1) + 7 by omega, ih]

private theorem nextWorkingDay_nil_add7 (n : Nat) :
    nextWorkingDay [] (n + 7) = nextWorkingDay [] n + 7 := by
  simp only [nextWorkingDay, holidayBound, List.foldr_nil, Nat.zero_sub, Nat.zero_add]
  exact searchWorking_nil_add7 3 n

private theorem addWorkingDays_nil_add7 (s k : Nat) :
    addWorkingDays [] (s + 7) k = addWorkingDays [] s k + 7 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    show nextWorkingDay [] (addWorkingDays [] (s + 7) k + 1) =
      nextWorkingDay [] (addWorkingDays [] s k + 1) + 7
    rw [ih, show addWorkingDays [] s k + 7 + 1 = (addWorkingDays [] s k + 1) + 7 by omega,
      nextWorkingDay_nil_add7]

private theorem addWorkingDays_nil_mod (q r : Nat) :
    addWorkingDays [] (r + 7 * q) 20 = addWorkingDays [] r 20 + 7 * q := by
  induction q with
  | zero => simp only [Nat.mul_zero, Nat.add_zero]
  | succ q ih =>
    rw [show r + 7 * (q + 1) = (r + 7 * q) + 7 by omega, addWorkingDays_nil_add7, ih]; omega

/-- Without public holidays, 20 working days never run beyond the 28th calendar day: four
    weeks contain exactly 20 weekdays. -/
theorem twenty_workingDays_nil_le (s : Nat) : addWorkingDays [] s 20 ≤ s + 28 := by
  have hs : s = s % 7 + 7 * (s / 7) := by omega
  rw [hs, addWorkingDays_nil_mod]
  have : s % 7 < 7 := Nat.mod_lt _ (by decide)
  have key : addWorkingDays [] (s % 7) 20 ≤ s % 7 + 28 := by
    generalize s % 7 = r at this ⊢
    match r, this with
    | 0, _ | 1, _ | 2, _ | 3, _ | 4, _ | 5, _ | 6, _ => exact Nat.le_of_ble_eq_true rfl
  omega

/-- Consequence: in a Member State without public holidays in the period, the default deadline
    is exactly the 31st calendar day; the working-days limb only matters when holidays fall
    in the period (see the tests for a Christmas example where it prevails). -/
theorem default_nil (s : Nat) : defaultMeritsDeadline [] s = s + 31 := by
  have := twenty_workingDays_nil_le s
  simp only [defaultMeritsDeadline]; omega

/-! ## Directive 2004/48/EC (IPRED) -/

namespace IPRED

/-- Adoption, 29 April 2004. -/
def adoption : Date := ⟨2004, 4, 29⟩
/-- Art. 21: twentieth day after publication in OJ L 157 of 30 April 2004. -/
def entryIntoForce : Date := ⟨2004, 5, 20⟩
/-- Art. 20(1): twenty-four months after adoption. -/
def transposition : Date := adoption.addMonths 24
/-- Art. 18(1): Member State reports three years after the transposition date. -/
def memberStateReports : Date := transposition.addMonths 36

/-! ### Scope (Arts. 1, 2) -/

/-- Nature of the proceedings. Art. 2(3)(c): national criminal procedures and penalties are not
    affected; the Directive harmonises civil (and administrative) enforcement. -/
inductive Proceedings where
  | civil | administrative | criminal
  deriving DecidableEq, Repr

/-- Art. 2(1): any infringement of IP rights under Union or national law (Art. 1: industrial
    property included), outside criminal proceedings (Art. 2(3)(c)). The Commission's
    Statement 2005/295/EC lists the rights covered (copyright and related rights, sui generis
    database right, semiconductor topographies, trade marks, designs, patents and SPCs,
    geographical indications, utility models, plant variety rights, trade names). -/
def inScope (p : Proceedings) (infringementOfIPRight : Bool) : Bool :=
  infringementOfIPRight && p != .criminal

/-! ### Standing (Art. 4) and presumption of authorship (Art. 5) -/

/-- Art. 4: persons who may apply for the measures. -/
inductive Applicant where
  /-- (a) holders of IP rights. -/
  | rightholder
  /-- (b) other persons authorised to use the rights, in particular licensees. -/
  | licensee
  /-- (c) collective rights management bodies regularly recognised as representing holders. -/
  | collectiveManagementBody
  /-- (d) professional defence bodies regularly recognised as representing holders. -/
  | professionalDefenceBody
  deriving DecidableEq, Repr

/-- Art. 4: the holder is always entitled; the others "in so far as permitted by and in
    accordance with the applicable law". C-597/19 Mircom: an assignee of claims for
    infringement may rely on the measures under Art. 4(b) as far as the applicable law
    permits. -/
def entitled (a : Applicant) (applicableLawPermits : Bool) : Bool :=
  match a with
  | .rightholder => true
  | _ => applicableLawPermits

/-- Art. 5(a), (b): a person whose name appears on the work (or other protected subject matter)
    in the usual manner is regarded as the author (holder) in the absence of proof to the
    contrary. -/
def presumedAuthor (nameOnWorkInUsualManner proofToContrary : Bool) : Bool :=
  nameOnWorkInUsualManner && !proofToContrary

/-- The rightholder's standing does not depend on national law. -/
theorem rightholder_entitled (b : Bool) : entitled .rightholder b = true := rfl

/-! ### Evidence (Arts. 6, 7) -/

/-- Art. 6: an application for an order to produce evidence. -/
structure EvidenceRequest where
  /-- Reasonably available evidence sufficient to support the claims presented (Art. 6(1));
      a reasonable sample of a substantial number of copies may suffice where national law
      so provides. -/
  reasonablyAvailableEvidence : Bool
  /-- The evidence sought is specified and lies in the control of the opposing party. -/
  specifiedInOpponentsControl : Bool
  /-- Banking, financial or commercial documents (Art. 6(2)). -/
  bankingFinancialCommercial : Bool := false
  /-- Infringement committed on a commercial scale (recital 14: acts carried out for direct
      or indirect economic or commercial advantage, normally excluding end-consumers acting
      in good faith). -/
  commercialScale : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6: the court may order production (subject to the protection of confidential
    information); banking, financial or commercial documents only for an infringement on a
    commercial scale (Art. 6(2)). -/
def mayOrderProduction (r : EvidenceRequest) : Bool :=
  r.reasonablyAvailableEvidence && r.specifiedInOpponentsControl &&
    (!r.bankingFinancialCommercial || r.commercialScale)

/-- Art. 7(1) and Art. 9(4): grounds for ordering a measure without hearing the other party. -/
structure ExParteGrounds where
  /-- Delay likely to cause irreparable harm to the rightholder. -/
  irreparableHarm : Bool := false
  /-- Demonstrable risk of evidence being destroyed (Art. 7(1) only). -/
  riskOfDestruction : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1): measures to preserve evidence (description, samples, physical seizure of goods,
    materials, implements and documents), even before proceedings on the merits, on
    reasonably available evidence that the right is infringed or about to be infringed. -/
def mayPreserveEvidence (reasonablyAvailableEvidence infringedOrImminent : Bool) : Bool :=
  reasonablyAvailableEvidence && infringedOrImminent

/-- Art. 7(1): ex parte preservation "in particular" for irreparable harm or risk of
    destruction ("if necessary"). -/
def evidenceExParteJustified (g : ExParteGrounds) : Bool :=
  g.irreparableHarm || g.riskOfDestruction

/-- Art. 9(4): ex parte provisional measures "in particular where any delay would cause
    irreparable harm"; the risk of destruction of evidence is the Art. 7 ground. -/
def provisionalExParteJustified (g : ExParteGrounds) : Bool := g.irreparableHarm

/-- Arts. 7(1) second subparagraph and 9(4): after an ex parte measure the parties must be
    notified without delay after execution at the latest, and may request a review including a
    right to be heard. Notice is timely when given no later than the day of execution. -/
def exParteNoticeTimely (executionDay noticeDay : Nat) : Bool := noticeDay ≤ executionDay

/-- Every ground for ex parte provisional measures also justifies ex parte preservation of
    evidence. -/
theorem provisional_ground_evidence (g : ExParteGrounds) (h : provisionalExParteJustified g = true) :
    evidenceExParteJustified g = true := by
  simp [provisionalExParteJustified, evidenceExParteJustified] at *; simp [h]

/-- Banking documents cannot be obtained under Art. 6(2) unless the infringement is on a
    commercial scale. -/
theorem banking_requires_commercialScale (r : EvidenceRequest)
    (hb : r.bankingFinancialCommercial = true) (hc : r.commercialScale = false) :
    mayOrderProduction r = false := by
  simp [mayOrderProduction, hb, hc]

/-! ### Right of information (Art. 8) -/

/-- Art. 8(1): the persons who may be ordered to provide information. -/
inductive InfoAddressee where
  | infringer
  /-- (a) found in possession of infringing goods on a commercial scale. -/
  | possessorOfGoods
  /-- (b) found using infringing services on a commercial scale. -/
  | userOfServices
  /-- (c) found providing on a commercial scale services used in infringing activities
      (e.g. a host, a bank: C-580/13 Coty Germany). -/
  | serviceProvider
  /-- (d) indicated by a person under (a) to (c) as involved in production or distribution. -/
  | indicatedPerson
  deriving DecidableEq, Repr

/-- Art. 8(2): information that may be ordered. -/
inductive InfoItem where
  /-- (a) names and addresses of producers, manufacturers, distributors, suppliers, previous
      holders, intended wholesalers and retailers. -/
  | namesAndPostalAddresses
  /-- (b) quantities produced, delivered, received or ordered and prices obtained. -/
  | quantitiesAndPrices
  /-- Email addresses, telephone numbers, IP addresses: not "addresses" within Art. 8(2)(a)
      (C-264/19 Constantin Film); available only if national law grants fuller information
      (Art. 8(3)(a)). -/
  | emailPhoneOrIP
  deriving DecidableEq, Repr

/-- Art. 8: a request for information. -/
structure InfoRequest where
  /-- Within proceedings concerning an infringement (C-427/15 NEW WAVE CZ: also in separate
      proceedings after the infringement was finally found). -/
  inInfringementProceedings : Bool
  /-- Justified and proportionate request of the claimant. -/
  justifiedAndProportionate : Bool
  addressee : InfoAddressee
  /-- Activity on a commercial scale, required for addressees (a) to (c). -/
  commercialScale : Bool
  item : InfoItem
  /-- Art. 8(3)(a): national law grants fuller information. -/
  nationalFullerInformation : Bool := false
  /-- Art. 8(3)(d): national privilege against self-incrimination or incrimination of close
      relatives, invoked. -/
  selfIncrimination : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(1): addressees (a) to (c) must act on a commercial scale; the infringer and the
    indicated person need not. -/
def addresseeCovered (a : InfoAddressee) (commercialScale : Bool) : Bool :=
  match a with
  | .infringer | .indicatedPerson => true
  | _ => commercialScale

/-- Art. 8(2): the item is within the Directive's catalogue, or national law grants more. -/
def itemCovered (r : InfoRequest) : Bool :=
  match r.item with
  | .emailPhoneOrIP => r.nationalFullerInformation
  | _ => true

/-- Art. 8: the court may order the information. Banking secrecy cannot be invoked to refuse
    the information in an unlimited and unconditional way (C-580/13 Coty Germany), so it is not
    a ground of refusal here; the balance with data protection under C-275/06 Promusicae is
    captured by `justifiedAndProportionate`. -/
def mayOrderInformation (r : InfoRequest) : Bool :=
  r.inInfringementProceedings && r.justifiedAndProportionate &&
    addresseeCovered r.addressee r.commercialScale && itemCovered r && !r.selfIncrimination

/-- C-264/19 Constantin Film: under the Directive alone (no fuller national right), an email
    address, telephone number or IP address can never be ordered under Art. 8. -/
theorem constantin_film (r : InfoRequest) (h : r.item = .emailPhoneOrIP)
    (hn : r.nationalFullerInformation = false) : mayOrderInformation r = false := by
  simp [mayOrderInformation, itemCovered, h, hn]

/-- A third-party service provider acting on a non-commercial scale cannot be ordered. -/
theorem noncommercial_provider (r : InfoRequest) (h : r.addressee = .serviceProvider)
    (hc : r.commercialScale = false) : mayOrderInformation r = false := by
  simp [mayOrderInformation, addresseeCovered, h, hc]

/-! ### Provisional and precautionary measures (Art. 9) -/

/-- Art. 9(1), (2): the provisional measures available. -/
inductive ProvisionalMeasure where
  /-- (1)(a) interlocutory injunction against the alleged infringer (possibly with recurring
      penalty payments, or continuation against guarantees). -/
  | injunctionInfringer
  /-- (1)(a) interlocutory injunction against an intermediary whose services are used by a
      third party to infringe (for copyright, Art. 8(3) of Directive 2001/29). -/
  | injunctionIntermediary
  /-- (1)(b) seizure or delivery up of suspected goods. -/
  | seizureOfGoods
  /-- (2) precautionary seizure of movable and immovable property, including bank accounts. -/
  | assetFreeze
  deriving DecidableEq, Repr

/-- Art. 9: the application. -/
structure ProvisionalRequest where
  measure : ProvisionalMeasure
  /-- Art. 9(3): sufficient certainty that the applicant is the rightholder and that the right
      is infringed or the infringement is imminent. -/
  sufficientCertainty : Bool
  /-- Art. 9(2): commercial scale. -/
  commercialScale : Bool := false
  /-- Art. 9(2): circumstances likely to endanger the recovery of damages. -/
  recoveryEndangered : Bool := false
  /-- C-70/10 Scarlet Extended: an injunction imposing general, preventive, unlimited
      filtering at the intermediary's expense is precluded. -/
  generalFiltering : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9: whether the court may order the measure. -/
def mayOrderProvisional (r : ProvisionalRequest) : Bool :=
  r.sufficientCertainty &&
    match r.measure with
    | .assetFreeze => r.commercialScale && r.recoveryEndangered
    | .injunctionIntermediary => !r.generalFiltering
    | _ => true

/-- Art. 9(2): an asset freeze requires both a commercial scale and endangered recovery. -/
theorem assetFreeze_conditions (r : ProvisionalRequest) (h : r.measure = .assetFreeze)
    (hm : mayOrderProvisional r = true) : r.commercialScale = true ∧ r.recoveryEndangered = true := by
  simp [mayOrderProvisional, h] at hm; exact ⟨hm.2.1, hm.2.2⟩

/-- Arts. 7(4), 9(7): the applicant may be ordered to compensate the defendant for injury
    caused by the measures when they are revoked, lapse due to an act or omission of the
    applicant, or no infringement (or threat) is subsequently found. C-688/17 Bayer Pharma:
    "appropriate" compensation; the court may take the defendant's conduct into account, and
    the measure being later held unjustified does not by itself mean strict liability. -/
def compensationAvailable (revoked lapsedByApplicant noInfringementFound : Bool) : Bool :=
  revoked || lapsedByApplicant || noInfringementFound

/-! ### Measures on the merits (Arts. 10 to 12) -/

/-- Art. 10(1): corrective measures, "without compensation of any sort". -/
inductive CorrectiveMeasure where
  | recall | definitiveRemoval | destruction
  deriving DecidableEq, Repr

/-- Art. 10(2): corrective measures are carried out at the infringer's expense unless
    particular reasons are invoked. -/
def infringerBearsCost (particularReasons : Bool) : Bool := !particularReasons

/-- Art. 12 (Member State option): pecuniary compensation instead of Section 5 measures, on
    the request of the person liable, if all three conditions are met. -/
structure AlternativeRequest where
  memberStateOption : Bool
  unintentionalAndWithoutNegligence : Bool
  disproportionateHarm : Bool
  compensationReasonablySatisfactory : Bool
  deriving DecidableEq, Repr

def alternativeCompensation (a : AlternativeRequest) : Bool :=
  a.memberStateOption && a.unintentionalAndWithoutNegligence && a.disproportionateHarm &&
    a.compensationReasonablySatisfactory

/-- Art. 12 conditions are cumulative: a negligent infringer never gets the alternative. -/
theorem negligent_no_alternative (a : AlternativeRequest)
    (h : a.unintentionalAndWithoutNegligence = false) : alternativeCompensation a = false := by
  simp [alternativeCompensation, h]

/-! ### Damages (Art. 13) and legal costs (Art. 14) -/

/-- Art. 13(1)(a): the heads of loss taken into account (in euro cents). -/
structure LossHeads where
  lostProfits : Nat := 0
  otherNegativeConsequences : Nat := 0
  /-- Unfair profits made by the infringer. -/
  infringerProfits : Nat := 0
  /-- Moral prejudice, in appropriate cases. -/
  moralPrejudice : Nat := 0
  deriving DecidableEq, Repr

/-- The basis on which the court sets damages. -/
inductive DamagesMethod where
  /-- Art. 13(1)(a): all appropriate aspects. Assumption: lost profits and the infringer's
      profits are alternative measures of the economic loss (the larger is taken), plus other
      negative consequences and moral prejudice. -/
  | allAspects (h : LossHeads)
  /-- Art. 13(1)(b): lump sum based on at least the hypothetical royalty. `factorPercent` is
      the national multiplier (100 = single royalty; C-367/15 OTK: national law may provide
      twice the royalty, 200), `moral` the moral prejudice that may be added
      (C-99/15 Liffers). -/
  | lumpSum (royalty : Nat) (factorPercent : Nat) (moral : Nat)
  deriving DecidableEq, Repr

/-- Art. 13(1): damages for a knowing infringer (rounded down to the cent). -/
def damages : DamagesMethod → Nat
  | .allAspects h => max h.lostProfits h.infringerProfits + h.otherNegativeConsequences +
      h.moralPrejudice
  | .lumpSum royalty f moral => royalty * max f 100 / 100 + moral

/-- Art. 13(1)(b): a lump sum is never below the hypothetical royalty ("at least"). -/
theorem lumpSum_ge_royalty (royalty f moral : Nat) :
    royalty ≤ damages (.lumpSum royalty f moral) := by
  simp only [damages]
  have : royalty * 100 ≤ royalty * max f 100 := Nat.mul_le_mul_left _ (Nat.le_max_right _ _)
  have : royalty ≤ royalty * max f 100 / 100 := (Nat.le_div_iff_mul_le (by decide)).2 this
  omega

/-- C-367/15 OTK: a double-royalty rule gives exactly twice the royalty (without moral
    prejudice). -/
theorem otk_double (royalty : Nat) : damages (.lumpSum royalty 200 0) = 2 * royalty := by
  simp only [damages, show max 200 100 = 200 from rfl]; omega

/-- Art. 13(2): where the infringer did not know and had no reasonable grounds to know,
    Member States may (option) provide for recovery of profits or pre-established damages;
    otherwise no damages under the Directive. -/
def damagesDue (knowingOrReasonableGrounds memberStateOption : Bool) : Bool :=
  knowingOrReasonableGrounds || memberStateOption

/-- Art. 14: reasonable and proportionate legal costs of the successful party are borne by
    the unsuccessful party, unless equity does not allow it. A national flat-rate cap applies
    (`cap`), which must ensure that at least a significant and appropriate part of the
    reasonable costs is borne by the loser (C-57/15 United Video Properties); costs of a
    pre-litigation warning letter may be included (C-559/20 Koch Media). -/
def recoverableCosts (reasonableCosts : Nat) (cap : Option Nat) (equityPrevents : Bool) : Nat :=
  if equityPrevents then 0 else
    match cap with
    | none => reasonableCosts
    | some c => min reasonableCosts c

/-- Never more than the reasonable costs. -/
theorem recoverableCosts_le (r : Nat) (c : Option Nat) (e : Bool) : recoverableCosts r c e ≤ r := by
  unfold recoverableCosts; split
  · exact Nat.zero_le _
  · cases c <;> simp [Nat.min_le_left]

/-! ### Publication (Art. 15) -/

/-- Art. 15: publication of the decision at the request of the applicant and at the expense of
    the infringer, in legal proceedings for infringement. -/
def mayOrderPublication (infringementProceedings applicantRequests : Bool) : Bool :=
  infringementProceedings && applicantRequests

end IPRED

/-! ## Directive (EU) 2016/943 (trade secrets) -/

namespace TradeSecrets

/-- Art. 20: entry into force, twentieth day after publication on 15 June 2016. -/
def entryIntoForce : Date := ⟨2016, 7, 5⟩
/-- Art. 19(1). -/
def transposition : Date := ⟨2018, 6, 9⟩
/-- Art. 18(1): EUIPO initial report on litigation trends. -/
def euipoReport : Date := ⟨2021, 6, 9⟩
/-- Art. 18(2): Commission intermediate report. -/
def intermediateReport : Date := ⟨2022, 6, 9⟩
/-- Art. 18(3): Commission evaluation. -/
def evaluation : Date := ⟨2026, 6, 9⟩

/-! ### Definition (Art. 2(1)) -/

/-- Art. 2(1): the three cumulative requirements. -/
structure Information where
  /-- (a) not generally known among or readily accessible to persons in the circles that
      normally deal with the kind of information (as a body or in its precise configuration). -/
  secret : Bool
  /-- (b) commercial value because it is secret. -/
  commercialValueBecauseSecret : Bool
  /-- (c) subject to reasonable steps to keep it secret by the person lawfully in control. -/
  reasonableSteps : Bool
  deriving DecidableEq, Repr

def Information.isTradeSecret (i : Information) : Bool :=
  i.secret && i.commercialValueBecauseSecret && i.reasonableSteps

/-- Missing reasonable secrecy steps is fatal, whatever the value of the information. -/
theorem no_steps_no_secret (i : Information) (h : i.reasonableSteps = false) :
    i.isTradeSecret = false := by simp [Information.isTradeSecret, h]

/-- Information that has become generally known is no longer a trade secret. -/
theorem public_no_secret (i : Information) (h : i.secret = false) :
    i.isTradeSecret = false := by simp [Information.isTradeSecret, h]

/-! ### Acquisition (Arts. 3, 4(2)) -/

/-- How the information was obtained. -/
inductive AcquisitionMeans where
  /-- Art. 3(1)(a). -/
  | independentDiscovery
  /-- Art. 3(1)(b): observation, study, disassembly or testing of a product made available to
      the public or lawfully possessed. `freeOfDuty`: the acquirer is free from any legally
      valid duty to limit the acquisition (e.g. no contractual ban on reverse engineering). -/
  | reverseEngineering (publicOrLawfullyPossessed freeOfDuty : Bool)
  /-- Art. 3(1)(c): workers' information and consultation rights. -/
  | workersInformation
  /-- Art. 3(1)(d): any other practice in conformity with honest commercial practices. -/
  | honestPractice
  /-- Art. 3(2): required or allowed by Union or national law (e.g. a report under Directive
      2019/1937 meeting its conditions, Art. 21(7) of that Directive). -/
  | requiredOrAllowedByLaw
  /-- Art. 4(2)(a): unauthorised access to, appropriation or copying of documents, objects,
      materials, substances or files lawfully controlled by the holder. -/
  | unauthorisedAccess
  /-- Art. 4(2)(b): other conduct contrary to honest commercial practices. -/
  | dishonestConduct
  deriving DecidableEq, Repr

/-- Art. 3: lawful acquisition. -/
def AcquisitionMeans.lawful : AcquisitionMeans → Bool
  | .independentDiscovery | .workersInformation | .honestPractice | .requiredOrAllowedByLaw => true
  | .reverseEngineering p f => p && f
  | _ => false

/-- Art. 4(2): unlawful acquisition, without the holder's consent. Assumption: reverse
    engineering in breach of a valid duty (or of a product not lawfully possessed) is conduct
    contrary to honest commercial practices under Art. 4(2)(b). -/
def unlawfulAcquisition (m : AcquisitionMeans) (holderConsent : Bool) : Bool :=
  !holderConsent && !m.lawful

/-- A means listed in Art. 3 is never an unlawful acquisition. -/
theorem lawful_not_unlawful (m : AcquisitionMeans) (c : Bool) (h : m.lawful = true) :
    unlawfulAcquisition m c = false := by simp [unlawfulAcquisition, h]

/-- Reverse engineering of a product bought on the market is lawful without a duty to the
    contrary, and unlawful (absent consent) where a valid contractual ban applies. -/
theorem reverseEngineering_duty :
    unlawfulAcquisition (.reverseEngineering true true) false = false ∧
    unlawfulAcquisition (.reverseEngineering true false) false = true := by decide

/-! ### Use and disclosure (Art. 4(3) to (5)) -/

/-- The situation of the person using or disclosing the trade secret. -/
structure UseOrDisclosure where
  holderConsent : Bool := false
  /-- Art. 4(3)(a). -/
  acquiredUnlawfully : Bool := false
  /-- Art. 4(3)(b): breach of a confidentiality agreement or other duty not to disclose. -/
  breachConfidentiality : Bool := false
  /-- Art. 4(3)(c): breach of a contractual or other duty to limit use. -/
  breachUseLimitation : Bool := false
  /-- Art. 4(4): knew or ought to have known that the secret came, directly or indirectly,
      from a person using or disclosing it unlawfully. -/
  knewTaintedSource : Bool := false
  /-- Art. 4(5): producing, offering, marketing, importing, exporting or storing infringing
      goods knowing (or having to know) of the unlawful use. -/
  infringingGoodsWithKnowledge : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 4(3) to 4(5): unlawful use or disclosure. -/
def UseOrDisclosure.unlawful (u : UseOrDisclosure) : Bool :=
  !u.holderConsent && (u.acquiredUnlawfully || u.breachConfidentiality ||
    u.breachUseLimitation || u.knewTaintedSource || u.infringingGoodsWithKnowledge)

/-- A good-faith third party (no knowledge, no duty, lawful acquisition) does not infringe:
    this is why Art. 13(3) only offers it an alternative to injunctions, and Art. 14 requires
    knowledge for damages. -/
theorem goodFaith_lawful : ({} : UseOrDisclosure).unlawful = false := rfl

/-! ### Exceptions (Art. 5) -/

/-- Art. 5: grounds on which the application must be dismissed. -/
inductive Exception where
  /-- (a) freedom of expression and information, including media freedom. -/
  | freedomOfExpression
  /-- (b) revealing misconduct, wrongdoing or illegal activity for the purpose of protecting the
      general public interest (whistleblowing). -/
  | whistleblowing (publicInterestPurpose : Bool)
  /-- (c) disclosure by workers to their representatives, necessary for their functions. -/
  | workersRepresentatives (necessary : Bool)
  /-- (d) protecting a legitimate interest recognised by Union or national law. -/
  | legitimateInterest
  deriving DecidableEq, Repr

def Exception.applies : Exception → Bool
  | .freedomOfExpression | .legitimateInterest => true
  | .whistleblowing p => p
  | .workersRepresentatives n => n

/-! ### Outcome of an application -/

/-- Whether an application for measures, procedures and remedies succeeds on the substance:
    the information is a trade secret, the applicant is its holder (Art. 2(2)), the conduct is
    unlawful and no Art. 5 exception applies. -/
def claimSucceeds (i : Information) (applicantIsHolder conductUnlawful : Bool)
    (exc : Option Exception) : Bool :=
  i.isTradeSecret && applicantIsHolder && conductUnlawful &&
    match exc with
    | none => true
    | some e => !e.applies

/-- Art. 5(b): a whistleblower acting to protect the general public interest defeats the claim
    even where the disclosure was otherwise unlawful. -/
theorem whistleblower_defeats (i : Information) (h u : Bool) :
    claimSucceeds i h u (some (.whistleblowing true)) = false := by
  simp [claimSucceeds, Exception.applies]

/-- Without the public-interest purpose, Art. 5(b) does not help. -/
theorem whistleblowing_needs_purpose (i : Information) (h u : Bool) :
    claimSucceeds i h u (some (.whistleblowing false)) = claimSucceeds i h u none := by
  simp [claimSucceeds, Exception.applies]

/-- Art. 7(2): measures against an applicant whose application is manifestly unfounded and
    who initiated proceedings abusively or in bad faith (damages to the respondent, sanctions,
    publication). Both conditions are required. -/
def abuseMeasures (manifestlyUnfounded abusiveOrBadFaith respondentRequests : Bool) : Bool :=
  manifestlyUnfounded && abusiveOrBadFaith && respondentRequests

/-! ### Limitation (Art. 8) -/

/-- Art. 8(2): the duration of the national limitation period may not exceed 6 years. Member
    States fix the start, the duration, interruption and suspension (Art. 8(1)). -/
def maxLimitationYears : Nat := 6

def limitationCompliant (years : Nat) : Bool := years ≤ maxLimitationYears

/-- Expiry of the limitation period: `years` from `start` (Reg 1182/71-style month arithmetic,
    no extension to a working day), plus `suspensionDays` of national suspension. -/
def limitationExpiry (start : Date) (years suspensionDays : Nat) : Nat :=
  (start.addMonths (12 * years)).toDays + suspensionDays

/-- Adding more months never gives an earlier date (compared by `key`). -/
theorem addMonths_key_mono_n (d : Date) {n m : Nat} (h : n ≤ m) :
    (d.addMonths n).key ≤ (d.addMonths m).key := by
  simp only [Date.addMonths, Date.key]
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + n) / 12)
    ((d.year * 12 + (d.month - 1) + n) % 12 + 1)
  have h2 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + n) / 12)
    ((d.year * 12 + (d.month - 1) + n) % 12 + 1))
  rcases Nat.lt_or_eq_of_le h with h | h
  · omega
  · subst h; exact Nat.le_refl _

/-- Without suspension, a compliant national period expires no later than six years after its
    start. -/
theorem expiry_le_six_years {start : Date} (hs : start.Valid) (years : Nat)
    (h : limitationCompliant years = true) :
    limitationExpiry start years 0 ≤ limitationExpiry start 6 0 := by
  have h' : years ≤ 6 := of_decide_eq_true h
  simp only [limitationExpiry, Nat.add_zero]
  exact Date.toDays_le_of_key_le (Date.addMonths_valid hs _) (Date.addMonths_valid hs _)
    (addMonths_key_mono_n start (by omega))

/-! ### Confidentiality in proceedings (Art. 9) -/

/-- Art. 9(1) second subparagraph: the duty not to use or disclose information identified as
    confidential survives the end of the proceedings, and ceases only if a final decision finds
    that it is not a trade secret, or it becomes generally known or readily accessible. -/
def confidentialityDutyContinues (finalDecisionNotSecret becameGenerallyKnown : Bool) : Bool :=
  !finalDecisionNotSecret && !becameGenerallyKnown

/-- Art. 9(2) third subparagraph: a restricted access circle (documents, hearings) must include
    at least one natural person from each party and the parties' lawyers or representatives.
    `naturalPersonsPerParty` lists, for each party, how many of its natural persons are
    admitted. (That it is no greater than necessary is a judicial assessment.) -/
def restrictedCircleValid (naturalPersonsPerParty : List Nat) (lawyersOfAllPartiesIncluded : Bool) :
    Bool :=
  naturalPersonsPerParty.all (· ≥ 1) && lawyersOfAllPartiesIncluded

/-- A circle excluding every natural person of one party is invalid. -/
theorem circle_excluding_party (l₁ l₂ : List Nat) (b : Bool) :
    restrictedCircleValid (l₁ ++ 0 :: l₂) b = false := by
  simp [restrictedCircleValid]

/-! ### Provisional measures (Arts. 10, 11) -/

/-- Art. 10: provisional and precautionary measures against the alleged infringer. -/
inductive Provisional where
  /-- (1)(a) cessation or prohibition of use or disclosure. -/
  | prohibitUseOrDisclosure
  /-- (1)(b) prohibition of dealing in infringing goods. -/
  | prohibitGoods
  /-- (1)(c) seizure or delivery up of suspected infringing goods. -/
  | seizure
  /-- (2) continued use against guarantees (alternative). -/
  | continuedUseAgainstGuarantee
  /-- (2) "Disclosure of a trade secret in return for the lodging of guarantees shall not be
      allowed." -/
  | disclosureAgainstGuarantee
  deriving DecidableEq, Repr

/-- Art. 11(1): the court must be sufficiently certain that a trade secret exists, that the
    applicant is its holder and that unlawful acquisition, use or disclosure occurred or is
    imminent. Art. 10(2): disclosure against guarantees is never allowed. -/
def mayOrder (m : Provisional) (secretExists applicantHolder unlawfulOrImminent : Bool) : Bool :=
  m != .disclosureAgainstGuarantee && secretExists && applicantHolder && unlawfulOrImminent

theorem no_disclosure_against_guarantee (a b c : Bool) :
    mayOrder .disclosureAgainstGuarantee a b c = false := rfl

/-- Art. 11(3): the measures are revoked on the respondent's request if (a) proceedings on the
    merits are not instituted in time (same 20/31 rule as IPRED), or (b) the information no
    longer meets Art. 2(1) for reasons not attributable to the respondent. -/
def mustRevoke (hol : List Date) (order : Nat) (courtPeriod instituted : Option Nat)
    (noLongerSecretNotRespondentsFault respondentRequests : Bool) : Bool :=
  mustLapse hol order courtPeriod instituted respondentRequests ||
    (respondentRequests && noLongerSecretNotRespondentsFault)

/-- The 20/31 period is literally the same under both directives. -/
theorem same_period_as_ipred (hol : List Date) (order : Nat) (c i : Option Nat) (r : Bool) :
    mustRevoke hol order c i false r = mustLapse hol order c i r := by
  simp [mustRevoke]

/-- Art. 11(5): compensation of the respondent, and also of an injured third party (a
    difference from IPRED Art. 9(7)), where the measures are revoked under Art. 11(3)(a),
    lapse by the applicant's act or omission, or no unlawful conduct is found. -/
def compensationClaimants (thirdPartyInjured : Bool) : List String :=
  if thirdPartyInjured then ["respondent", "injured third party"] else ["respondent"]

/-! ### Injunctions, corrective measures and the Art. 13(3) alternative -/

/-- Art. 13(1) second subparagraph: when the court limits the duration of an injunction
    (Art. 12(1)(a), (b)), it must be sufficient to eliminate the infringer's commercial or
    economic advantage (the head-start period, in days). -/
def durationSufficient (limitedDays headStartDays : Nat) : Bool := limitedDays ≥ headStartDays

/-- Art. 13(2): injunctions are revoked on request if the information no longer meets
    Art. 2(1) for reasons not attributable, directly or indirectly, to the respondent. -/
def injunctionRevoked (noLongerSecret attributableToRespondent respondentRequests : Bool) : Bool :=
  respondentRequests && noLongerSecret && !attributableToRespondent

/-- Art. 13(3): pecuniary compensation instead of Art. 12 measures (mandatory option, unlike
    IPRED Art. 12). -/
structure Art13_3 where
  /-- (a) at the time of use or disclosure, neither knew nor ought to have known of the
      unlawful source. -/
  goodFaith : Bool
  /-- (b) disproportionate harm. -/
  disproportionateHarm : Bool
  /-- (c) compensation reasonably satisfactory. -/
  reasonablySatisfactory : Bool
  /-- Daily royalty that would have been due for authorisation (euro cents). -/
  dailyRoyalty : Nat
  /-- Period for which use could have been prohibited, in days. -/
  prohibitionDays : Nat
  deriving DecidableEq, Repr

def Art13_3.available (a : Art13_3) : Bool :=
  a.goodFaith && a.disproportionateHarm && a.reasonablySatisfactory

/-- Art. 13(3) second subparagraph: cap on the compensation replacing Art. 12(1)(a), (b)
    measures. -/
def Art13_3.cap (a : Art13_3) : Nat := a.dailyRoyalty * a.prohibitionDays

/-- The compensation actually awarded is capped at the royalty for the prohibition period. -/
def Art13_3.award (a : Art13_3) (claimed : Nat) : Nat :=
  if a.available then min claimed a.cap else 0

theorem award_le_cap (a : Art13_3) (c : Nat) : a.award c ≤ a.cap := by
  unfold Art13_3.award; split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

/-- Art. 12(4): corrective measures and destruction at the infringer's expense unless
    particular reasons exist. -/
def infringerBearsCost (particularReasons : Bool) : Bool := !particularReasons

/-! ### Damages (Art. 14), publication (Art. 15), sanctions (Art. 16) -/

/-- Art. 14(1): damages for an infringer who knew or ought to have known; Member States may
    limit employees' liability towards their employer where they act without intent. Returns
    the amount due (in cents) given the full damages and an optional national employee cap. -/
def damagesDue (fullDamages : Nat) (knewOrOughtToHaveKnown : Bool) (employeeWithoutIntent : Bool)
    (employeeCap : Option Nat) : Nat :=
  if !knewOrOughtToHaveKnown then 0
  else if employeeWithoutIntent then
    match employeeCap with
    | some c => min fullDamages c
    | none => fullDamages
  else fullDamages

/-- Art. 14(2) second subparagraph: lump sum "at a minimum" the hypothetical royalty, same
    formula as IPRED Art. 13(1)(b). -/
def lumpSum (royalty extra : Nat) : Nat := royalty + extra

theorem lumpSum_ge (royalty extra : Nat) : royalty ≤ lumpSum royalty extra := Nat.le_add_right _ _

/-- No damages without knowledge (contrast with the Art. 13(3) good-faith alternative). -/
theorem no_damages_without_knowledge (d : Nat) (e : Bool) (c : Option Nat) :
    damagesDue d false e c = 0 := rfl

/-- The employee limitation never increases the damages. -/
theorem employee_cap_le (d : Nat) (k e : Bool) (c : Option Nat) : damagesDue d k e c ≤ d := by
  unfold damagesDue
  split
  · exact Nat.zero_le _
  · split
    · cases c <;> simp [Nat.min_le_left]
    · exact Nat.le_refl _

/-- Art. 15(3) second subparagraph: before publishing, the court considers whether a natural
    person would be identified and whether publication is justified in the light of harm to
    privacy and reputation. -/
def mayPublish (applicantRequests naturalPersonIdentified publicationJustified : Bool) : Bool :=
  applicantRequests && (!naturalPersonIdentified || publicationJustified)

/-- Art. 16: sanctions for non-compliance with measures under Arts. 9, 10 and 12; recurring
    penalty payments are required to be possible only for Arts. 10 and 12. -/
def recurringPenaltyAvailable (article : Nat) : Bool := article == 10 || article == 12
def sanctionAvailable (article : Nat) : Bool := article == 9 || recurringPenaltyAvailable article

/-- Art. 1(1) second subparagraph: provisions that bind Member States even when they grant more
    far-reaching protection (Arts. 3, 5, 6, 7(1), 8, 9(1) second subparagraph, 9(3), 9(4),
    10(2), 11, 13, 15(3)), as (article, paragraph) with 0 for the whole article. -/
def mandatoryCeiling : List (Nat × Nat) :=
  [(3, 0), (5, 0), (6, 0), (7, 1), (8, 0), (9, 1), (9, 3), (9, 4), (10, 2), (11, 0), (13, 0),
   (15, 3)]

/-- Whether a Member State may deviate (towards more protection) from a provision. -/
def mayGoFurther (article paragraph : Nat) : Bool :=
  !(mandatoryCeiling.contains (article, 0) || mandatoryCeiling.contains (article, paragraph))

/-- The 6-year ceiling and the whistleblowing exception cannot be bypassed by "more protective"
    national law. -/
theorem limitation_and_exceptions_fixed : mayGoFurther 8 2 = false ∧ mayGoFurther 5 0 = false := by
  decide

end TradeSecrets

/-- Art. 21 of 32016L0943: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art21Addressees : List String := ["Member States"]

/-- Art. 22 of 32004L0048: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art22Addressees : List String := ["Member States"]

end EuLaw.IP.Enforcement

import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Chemicals.CLP
import EuLawLean.Chemicals.Articles

/-!
# Regulation (EC) No 66/2010 on the EU Ecolabel: scope, hazardous substances, award, use, fees

Source: consolidated version 02010R0066-20171114 (CELLAR,
<http://publications.europa.eu/resource/celex/02010R0066-20171114>), ELI
<http://data.europa.eu/eli/reg/2009/66/oj>, OJ L 27, 30.1.2010, p. 1, corrected by the
corrigendum in OJ L 108, 29.4.2010, p. 355. The consolidation includes the two amending acts
recorded by CELLAR: Commission Regulation (EU) No 782/2013 (M1, replaced Annex III on fees) and
Commission Regulation (EU) 2017/1941 (M2, replaced Annex II on the form of the label). No later
amending act is recorded.

Checked figures and rules:
* Art. 1: the voluntary EU Ecolabel scheme.
* Art. 2: goods and services supplied for distribution, consumption or use on the Community
  market, whether in return for payment or free of charge; not medicinal products for human or
  veterinary use (Directives 2001/83/EC and 2001/82/EC) nor any type of medical device.
* Art. 3: operators are producers, manufacturers, importers, service providers, wholesalers and
  retailers (point 2); verification (point 5).
* Art. 6(6): the label may not be awarded to goods containing substances or mixtures meeting the
  CLP criteria for classification as toxic, hazardous to the environment or CMR, nor to goods
  containing substances referred to in Art. 57 of REACH.
* Art. 6(7): the Commission may derogate for specific categories of goods, only where
  substitution is not technically feasible or the goods have a significantly higher overall
  environmental performance; never for Art. 57 substances identified under Art. 59(1) REACH present
  in concentrations higher than 0,1 % (weight by weight).
* Art. 6(5) and Art. 7(4): food and feed study by 31 December 2011; working plan by
  19 February 2011.
* Art. 8(2): criteria measures no later than nine months after consulting the EUEB.
* Art. 9(1): where to apply (origin in one Member State, several, or outside the Community).
* Art. 9(2), (4), (8), (9), (11) and (13): use only for awarded and compliant products, fees paid
  in due time, after conclusion of the standard contract, with the registration number, on the
  product and its promotional material, never as a component of a trade mark.
* Art. 9(5): completeness check within two months of receipt; rejection possible if the
  documentation is not completed within six months after the notification; registration number
  once the documentation is complete and compliance verified.
* Art. 10(5): after hearing the user, the finding body prohibits use (if it awarded the label) or
  informs the awarding body; no repayment of fees.
* Art. 11(1): a national EN ISO 14024 type I scheme not covering the product group when EU criteria
  are published may be extended to it only with criteria at least as strict.
* Art. 14: Commission report by 19 February 2015 (it is not the fee provision).
* Art. 19: contracts under Regulation (EC) No 1980/2000 stay under it until their expiry date,
  except for fees, which follow Art. 9(4) and Annex III.
* Art. 20: entry into force on the twentieth day following publication (30 January 2010), so on
  19 February 2010.
* Annex I: Part A, at least two open working group meetings, draft criteria available at least one
  month before the first; Parts B and C, two months of public consultation.
* Annex III (as replaced by Regulation No 782/2013): application fee between EUR 200 and
  EUR 2 000; at most EUR 600 for SMEs and operators in developing countries; at most EUR 350 for
  micro-enterprises; reduction of 30 % for EMAS registration or 15 % for ISO 14001 certification,
  not cumulative (the higher one applies), subject to the compliance commitment; modification or
  extension fee not higher than the application fee; annual fee flat or at most 0,15 % of the
  annual sales value in the Union, at most EUR 25 000 per product group per applicant, reduced by
  at least 25 % for SMEs, micro-enterprises and applicants from developing countries; optional
  inspection fee.
* Annex IV: contract runs to the stated date or the expiry of the criteria, whichever is sooner
  (5.1); the holder may terminate with three months' notice (5.3); stock made before termination
  may bear the label for six months, except after termination for breach (5.5).

Differences from the figures given with the task (the text prevails):
* The fees are in Art. 9(4) and Annex III, not Art. 14 (Art. 14 is the 2015 report).
* The application fee ceiling is EUR 2 000 (not EUR 1 200) since Regulation No 782/2013.
* For SMEs and developing-country operators the text sets only a ceiling of EUR 600; there is no
  floor of EUR 100. Micro-enterprises have a ceiling of EUR 350.
* The EMAS reduction is 30 % (not 20 %); ISO 14001 is 15 %.
* The annual fee ceiling is EUR 25 000 per product group per applicant (not EUR 1 500), or 0,15 %
  of sales where sales-based.
* Art. 9(5) sets no two-month time limit for the award decision after verification: the two
  months run from receipt of the application, for the completeness check.
* Art. 6(6) names toxic, hazardous to the environment and CMR classifications; it does not list
  CLP hazard classes one by one.

Not modelled: the content of the criteria (Arts. 6(1) to (4), 7 and 8(3)), the EUEB (Art. 5),
competent bodies' organisation and Annex V (Art. 4), market surveillance other than Art. 10(5),
promotion (Art. 12), exchange of information (Art. 13), comitology (Art. 16), penalties
(Art. 17), the repeal (Art. 18) and the label design of Annex II.
Pending proposals were not checked against their text; none is modelled.

Assumptions:
* "Toxic" (Art. 6(6)) is read as acute toxicity Categories 1 to 3 or specific target organ
  toxicity Category 1 (single or repeated exposure, a Boolean input), the CLP translations of the
  former T and T+ classifications; Category 4 is "harmful", not "toxic".
* "Hazardous to the environment" covers aquatic acute 1, aquatic chronic 1 to 4 and the ozone
  layer hazard; "CMR" covers Categories 1A, 1B and 2.
* Art. 6(6) applies to goods; services are outside it (their criteria may still restrict
  substances).
* A substance on the candidate list (identified under Art. 59(1) REACH) meets the Art. 57
  criteria. Concentrations are in per cent mille (pcm, 0,1 % = 100), as in `Chemicals.CLP`;
  exactly 0,1 % is not "higher than 0,1 %".
* Whether a Commission measure under Art. 6(7) covers a substance is an input.
* The EUR 200 floor of Annex III applies to all applicants, SMEs and micro-enterprises included.
  The EUR 350 ceiling of micro-enterprises prevails over the EUR 600 ceiling where both apply.
  The floor and ceilings bind the fee before the EMAS or ISO 14001 reduction; the reduced fee
  (rounded up to the cent in the operator's favour: the reduction is rounded down) may be lower
  than EUR 200.
* The 25 % reduction of the annual fee is measured against the annual fee the same competent body
  charges a standard applicant on the same basis (an input).
* Periods of Art. 8(2) and Art. 9(5) follow Regulation No 1182/71 (end on the next working day).
  The contractual periods of Annex IV use plain calendar months; the end date of Art. 19 and the
  six months of Annex IV 5.5 are inclusive.
* The fee ceilings are those of Annex III as in force; Art. 15 lets the Commission change them.
-/

namespace EuLaw.Environment.Ecolabel

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 6(5), 7(4), 14 and 20) -/

/-- Art. 20: publication in OJ L 27 of 30 January 2010. -/
def published : Date := ⟨2010, 1, 30⟩

/-- Art. 20: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 6(5): the Commission's food and feed feasibility study, by 31 December 2011. -/
def foodStudyDeadline : Date := ⟨2011, 12, 31⟩

/-- Art. 7(4): working plan agreed by the EUEB and the Commission by 19 February 2011. -/
def workingPlanDeadline : Date := ⟨2011, 2, 19⟩

/-- Art. 14: Commission report on implementation by 19 February 2015. -/
def reportDeadline : Date := ⟨2015, 2, 19⟩

/-! ## Scope (Arts. 1 to 3) -/

/-- Art. 2(1): products are goods or services. -/
inductive ProductKind where
  | goods | service
  deriving DecidableEq, Repr

/-- Art. 2(2): the exclusions. -/
inductive Exclusion where
  /-- Medicinal products for human use (Directive 2001/83/EC). -/
  | humanMedicinal
  /-- Veterinary medicinal products (Directive 2001/82/EC). -/
  | veterinaryMedicinal
  /-- Any type of medical device. -/
  | medicalDevice
  deriving DecidableEq, Repr

/-- Art. 2: a product (inputs). -/
structure Product where
  kind : ProductKind
  /-- Art. 2(1): supplied for distribution, consumption or use on the Union market. -/
  onUnionMarket : Bool := true
  /-- Art. 2(1): supplied in return for payment (irrelevant to scope). -/
  forPayment : Bool := true
  /-- Art. 2(2): an excluded category, if any. -/
  excluded : Option Exclusion := none
  deriving Repr

/-- Art. 2: the Regulation applies to the product. -/
def inScope (p : Product) : Bool := p.onUnionMarket && p.excluded.isNone

/-- Art. 2(1): payment does not matter for scope. -/
theorem inScope_payment (p : Product) (b : Bool) : inScope { p with forPayment := b } = inScope p :=
  rfl

/-- Art. 2(2): excluded products are out of scope. -/
theorem excluded_out (p : Product) (e : Exclusion) (h : p.excluded = some e) :
    inScope p = false := by
  simp [inScope, h]

/-- Art. 3(2): the operators. -/
inductive OperatorRole where
  | producer | manufacturer | importer | serviceProvider | wholesaler | retailer
  deriving DecidableEq, Repr

/-! ## Hazardous substances (Art. 6(6) and (7)) -/

/-- Art. 6(6) and (7): a substance or mixture contained in goods, with its CLP classification and
    REACH status (inputs). -/
structure Substance where
  /-- CLP acute toxicity category, if classified. -/
  acuteTox : Option EuLaw.Chemicals.CLP.AcuteCat := none
  /-- Specific target organ toxicity, Category 1 (single or repeated exposure). -/
  stot1 : Bool := false
  /-- CLP CMR classifications (class and category). -/
  cmr : List (EuLaw.Chemicals.CLP.CmrKind × EuLaw.Chemicals.CLP.CmrCat) := []
  /-- Aquatic acute Category 1. -/
  aquaticAcute1 : Bool := false
  /-- Aquatic chronic category, if classified. -/
  aquaticChronic : Option EuLaw.Chemicals.CLP.ChronicCat := none
  /-- Hazardous to the ozone layer. -/
  ozone : Bool := false
  /-- Points of Art. 57 REACH met. -/
  art57 : List EuLaw.Chemicals.REACH.Articles.Art57Point := []
  /-- Identified under Art. 59(1) REACH (candidate list). -/
  candidateListed : Bool := false
  /-- Concentration in the mixture, article or homogeneous part (pcm, 0,1 % = 100). -/
  concPcm : Nat := 0
  /-- Covered by a Commission derogation measure under Art. 6(7). -/
  derogated : Bool := false
  deriving Repr

/-- Art. 6(6): classified as toxic (acute toxicity Categories 1 to 3 or STOT Category 1). -/
def Substance.toxic (s : Substance) : Bool :=
  (match s.acuteTox with
   | some .cat4 => false
   | some _ => true
   | none => false) || s.stot1

/-- Art. 6(6): classified as hazardous to the environment. -/
def Substance.envHazard (s : Substance) : Bool :=
  s.aquaticAcute1 || s.aquaticChronic.isSome || s.ozone

/-- Art. 6(6): classified as carcinogenic, mutagenic or toxic for reproduction. -/
def Substance.cmrClassified (s : Substance) : Bool := !s.cmr.isEmpty

/-- Art. 6(6), first limb: meets the CLP criteria named. -/
def Substance.clpCaught (s : Substance) : Bool := s.toxic || s.envHazard || s.cmrClassified

/-- Art. 6(6), second limb: a substance referred to in Art. 57 REACH. -/
def Substance.svhc (s : Substance) : Bool := !s.art57.isEmpty || s.candidateListed

/-- Art. 6(6): the substance bars the award unless derogated. -/
def Substance.caught (s : Substance) : Bool := s.clpCaught || s.svhc

/-- Art. 6(7), second sentence: no derogation for a candidate-list substance above 0,1 %. -/
def Substance.underogable (s : Substance) : Bool := s.candidateListed && decide (100 < s.concPcm)

/-- Art. 6(7), first sentence: grounds for a derogation. -/
def derogationGrounds (substitutionNotFeasible higherOverallPerformance : Bool) : Bool :=
  substitutionNotFeasible || higherOverallPerformance

/-- Art. 6(7): the Commission may derogate for the substance. -/
def derogationPermitted (s : Substance) (substitutionNotFeasible higherOverallPerformance : Bool) :
    Bool :=
  derogationGrounds substitutionNotFeasible higherOverallPerformance && !s.underogable

/-- Art. 6(6) and (7): the substance does not prevent the award. -/
def Substance.allowed (s : Substance) : Bool := !s.caught || (s.derogated && !s.underogable)

/-- Art. 6(6): goods meet the hazardous-substance condition; services are outside it. -/
def hazardCondition (k : ProductKind) (subs : List Substance) : Bool :=
  match k with
  | .service => true
  | .goods => subs.all Substance.allowed

/-- Art. 6(6): an unclassified substance never bars the award. -/
theorem allowed_of_not_caught (s : Substance) (h : s.caught = false) : s.allowed = true := by
  simp [Substance.allowed, h]

/-- Art. 6(7): a candidate-list substance above 0,1 % always bars the award. -/
theorem candidate_above_threshold (s : Substance) (h1 : s.candidateListed = true)
    (h2 : 100 < s.concPcm) : s.allowed = false := by
  have hc : s.caught = true := by simp [Substance.caught, Substance.svhc, h1]
  have hu : s.underogable = true := by simp [Substance.underogable, h1, h2]
  simp [Substance.allowed, hc, hu]

/-- Art. 6(7): no derogation can be validly adopted for such a substance, whatever the grounds. -/
theorem no_derogation_above_threshold (s : Substance) (a b : Bool) (h1 : s.candidateListed = true)
    (h2 : 100 < s.concPcm) : derogationPermitted s a b = false := by
  have hu : s.underogable = true := by simp [Substance.underogable, h1, h2]
  simp [derogationPermitted, hu]

/-- Art. 6(6): a CMR-classified substance without derogation bars the award. -/
theorem cmr_bars (s : Substance) (h : s.cmr ≠ []) (hd : s.derogated = false) :
    s.allowed = false := by
  have hc : s.caught = true := by
    cases hl : s.cmr with
    | nil => exact absurd hl h
    | cons a l => simp [Substance.caught, Substance.clpCaught, Substance.cmrClassified, hl]
  simp [Substance.allowed, hc, hd]

/-- Art. 6(6): adding a substance never makes goods eligible (antitone in the composition). -/
theorem hazardCondition_cons (k : ProductKind) (s : Substance) (l : List Substance)
    (h : hazardCondition k (s :: l) = true) : hazardCondition k l = true := by
  cases k with
  | service => rfl
  | goods =>
    simp only [hazardCondition, List.all_cons, Bool.and_eq_true] at h ⊢
    exact h.2

/-- Art. 6(6): services are not subject to the substance bar. -/
theorem service_unaffected (l : List Substance) : hazardCondition .service l = true := rfl

/-! ## Application, award and use (Art. 9) -/

/-- Art. 9(1): origin of the product (Member States by code). -/
inductive Origin where
  /-- Point (a): originates in a single Member State. -/
  | single (ms : String)
  /-- Point (b): originates in the same form in several Member States. -/
  | several (mss : List String)
  /-- Point (c): originates outside the Union; Member States where placed on the market. -/
  | outside (markets : List String)
  deriving Repr

/-- Art. 9(1): a competent body of Member State `ms` may receive the application. -/
def mayApplyIn : Origin → String → Bool
  | .single m, ms => m == ms
  | .several mss, ms => mss.contains ms
  | .outside mk, ms => mk.contains ms

/-- Art. 9(5), first subparagraph: end of the two months for the completeness check (Regulation
    No 1182/71). -/
def completenessDeadline (hol : List Date) (receipt : Date) : Date :=
  periodEndDate hol receipt (.months 2)

/-- Art. 9(5), first subparagraph: the competent body may reject the application if the
    documentation is still incomplete after six months from its notification. -/
def mayReject (hol : List Date) (notified today : Date) (complete : Bool) : Bool :=
  !complete && decide (periodEnd hol notified (.months 6) < today.toDays)

/-- Art. 9(5), second subparagraph: registration number once complete and verified. -/
def registrationAssigned (complete verifiedCompliant : Bool) : Bool :=
  complete && verifiedCompliant

/-- Art. 9(5): the completeness deadline falls on or after receipt. Helper for Art. 9(5). -/
theorem receipt_le_completenessDeadline (hol : List Date) {d : Date} (hd : d.Valid) :
    d.toDays ≤ periodEnd hol d (.months 2) := by
  have h1 := lastDay_le_periodEnd hol d (.months 2)
  have h2 := Date.toDays_le_addMonths hd 2
  simp only [Period.lastDay] at h1
  omega

/-- Art. 9(5): rejection is only possible after the notification date. -/
theorem mayReject_after (hol : List Date) {n t : Date} (hn : n.Valid) (c : Bool)
    (h : mayReject hol n t c = true) : n.toDays < t.toDays := by
  simp only [mayReject, Bool.and_eq_true, decide_eq_true_eq] at h
  have h1 := lastDay_le_periodEnd hol n (.months 6)
  have h2 := Date.toDays_le_addMonths hn 6
  simp only [Period.lastDay] at h1
  omega

/-- Art. 9(5): complete documentation can never be rejected under that subparagraph. -/
theorem complete_not_rejected (hol : List Date) (n t : Date) : mayReject hol n t true = false := by
  simp [mayReject]

/-- Art. 9(2), (4), (8), (9), (11) and (13): a use of the EU Ecolabel (inputs). -/
structure LabelUse where
  /-- Art. 9(2) and (5): the label was awarded (registration number assigned). -/
  awarded : Bool
  /-- Art. 9(2): the product complies with the applicable criteria. -/
  compliant : Bool
  /-- Art. 9(4): fees paid in due time. -/
  feesPaid : Bool
  /-- Art. 9(8) and (9): contract concluded with the competent body. -/
  contractConcluded : Bool
  /-- Art. 9(9): registration number placed on the product. -/
  numberShown : Bool
  /-- Art. 9(11): on the product or its associated promotional material. -/
  onProductOrPromotion : Bool := true
  /-- Art. 9(13): used as a component of a trade mark. -/
  inTradeMark : Bool := false
  deriving Repr

/-- Art. 9: the use is lawful. -/
def LabelUse.lawful (u : LabelUse) : Bool :=
  u.awarded && u.compliant && u.feesPaid && u.contractConcluded && u.numberShown &&
    u.onProductOrPromotion && !u.inTradeMark

/-- Art. 9(9): no lawful use without a contract. -/
theorem lawful_needs_contract (u : LabelUse) (h : u.lawful = true) : u.contractConcluded = true := by
  cases hc : u.contractConcluded <;> simp [LabelUse.lawful, hc] at h ⊢

/-- Art. 9(13): use as part of a trade mark is never lawful. -/
theorem trademark_unlawful (u : LabelUse) (h : u.inTradeMark = true) : u.lawful = false := by
  simp [LabelUse.lawful, h]

/-- Arts. 2, 6(6) and 9(5): the competent body may award the label. -/
def mayAward (p : Product) (subs : List Substance) (complete verifiedCompliant : Bool) : Bool :=
  inScope p && hazardCondition p.kind subs && registrationAssigned complete verifiedCompliant

/-- Art. 2(2): a medical device is never awarded the label. -/
theorem medicalDevice_never (p : Product) (h : p.excluded = some .medicalDevice)
    (subs : List Substance) (c v : Bool) : mayAward p subs c v = false := by
  simp [mayAward, excluded_out p .medicalDevice h]

/-! ## Criteria (Art. 8(2)) and Annex I -/

/-- Art. 8(2): latest date for the criteria measures, nine months after consulting the EUEB. -/
def criteriaDeadline (hol : List Date) (consulted : Date) : Date :=
  periodEndDate hol consulted (.months 9)

/-- Annex I, Part A, point 2: at least two open working group meetings, and the draft available at
    least one month before the first. -/
def partAConsultationOk (meetings : Nat) (draftAvailable firstMeeting : Date) : Bool :=
  decide (2 ≤ meetings) && decide (draftAvailable.addMonths 1 ≤ firstMeeting)

/-- Annex I, Parts B and C: public consultation for a period of two months. -/
def shortConsultationOk (opened closed : Date) : Bool := decide (opened.addMonths 2 ≤ closed)

/-! ## Market surveillance (Art. 10(5)) and national schemes (Art. 11(1)) -/

/-- Art. 10(5): measures available to a competent body that finds non-compliance. -/
inductive Art10Action where
  | noAction
  | prohibitUse
  | informAwardingBody
  deriving DecidableEq, Repr

/-- Art. 10(5): the action, after the user was given the opportunity to submit observations. -/
def art10Action (nonCompliant heard awardedByThisBody : Bool) : Art10Action :=
  if nonCompliant && heard then
    if awardedByThisBody then .prohibitUse else .informAwardingBody
  else .noAction

/-- Art. 10(5): fees repaid after a prohibition (none, in whole or in part). -/
def feesRepaidOnProhibition (_paid : Nat) : Nat := 0

/-- Art. 10(5): nothing is done without hearing the user. -/
theorem art10_needs_hearing (n a : Bool) : art10Action n false a = .noAction := by
  simp [art10Action]

/-- Art. 11(1): a national scheme may be extended to a product group with EU criteria that it did
    not cover at the time of their publication only with criteria at least as strict. -/
def nationalExtensionAllowed (coveredAtPublication atLeastAsStrict : Bool) : Bool :=
  coveredAtPublication || atLeastAsStrict

/-! ## Fees (Art. 9(4) and Annex III, as replaced by Regulation No 782/2013) -/

/-- Annex III, footnotes 6 and 7: enterprise size (Recommendation 2003/361/EC). -/
inductive Size where
  | large | sme | micro
  deriving DecidableEq, Repr

/-- Annex III: the applicant (inputs). -/
structure Applicant where
  size : Size := .large
  /-- Operator in a developing country. -/
  developingCountry : Bool := false
  /-- Registered under EMAS. -/
  emas : Bool := false
  /-- Certified under ISO 14001. -/
  iso14001 : Bool := false
  /-- Annex III 1, fifth paragraph: commitment to full compliance in its environmental policy. -/
  committed : Bool := false
  deriving Repr

/-- Annex III 1: minimum application fee, EUR 200 (cents). -/
def minApplicationFee : Nat := 20000

/-- Annex III 1: maximum application fee (cents): EUR 2 000, EUR 600 for SMEs and operators in
    developing countries, EUR 350 for micro-enterprises. -/
def maxApplicationFee (a : Applicant) : Nat :=
  match a.size with
  | .micro => 35000
  | .sme => 60000
  | .large => if a.developingCountry then 60000 else 200000

/-- Annex III 1: the fee fixed by the competent body is within the bounds. -/
def applicationFeeLawful (a : Applicant) (fee : Nat) : Bool :=
  decide (minApplicationFee ≤ fee) && decide (fee ≤ maxApplicationFee a)

/-- Annex III 1, fourth and fifth paragraphs: reduction in basis points, 30 % for EMAS or 15 % for
    ISO 14001, not cumulative, subject to the commitment. -/
def reductionBp (a : Applicant) : Nat :=
  if a.committed then (if a.emas then 3000 else if a.iso14001 then 1500 else 0) else 0

/-- Annex III 1: application fee payable after the reduction (cents; the reduction is rounded
    down). -/
def applicationFeeDue (a : Applicant) (fee : Nat) : Nat := fee - fee * reductionBp a / 10000

/-- Annex III 1, sixth paragraph: modification or extension fee not higher than the application
    fee. -/
def modificationFeeLawful (applicationFee modificationFee : Nat) : Bool :=
  decide (modificationFee ≤ applicationFee)

/-- Annex III 1: every ceiling is at most EUR 2 000. -/
theorem maxApplicationFee_le (a : Applicant) : maxApplicationFee a ≤ 200000 := by
  unfold maxApplicationFee; split <;> (try split) <;> omega

/-- Annex III 1: every ceiling is at least EUR 350, so the EUR 200 floor is always attainable
    (non-vacuity). -/
theorem floor_le_max (a : Applicant) : minApplicationFee ≤ maxApplicationFee a := by
  unfold maxApplicationFee minApplicationFee; split <;> (try split) <;> omega

/-- Annex III 1: an SME never has a higher ceiling than a large applicant. -/
theorem sme_ceiling_le (a : Applicant) (h : a.size = .sme) :
    maxApplicationFee a ≤ maxApplicationFee { a with size := .large } := by
  simp only [maxApplicationFee, h]; split <;> omega

/-- Annex III 1: a micro-enterprise's ceiling (EUR 350) is the lowest. -/
theorem micro_ceiling_le (a b : Applicant) (h : a.size = .micro) :
    maxApplicationFee a ≤ maxApplicationFee b := by
  simp only [maxApplicationFee, h]; split <;> (try split) <;> omega

/-- Annex III 1: the reduction is at most 30 %. -/
theorem reductionBp_le (a : Applicant) : reductionBp a ≤ 3000 := by
  unfold reductionBp; split <;> (try split) <;> (try split) <;> omega

/-- Annex III 1: reductions are not cumulative; with both systems, only the 30 % applies. -/
theorem reduction_not_cumulative (a : Applicant) (h1 : a.committed = true) (h2 : a.emas = true)
    (_h3 : a.iso14001 = true) : reductionBp a = 3000 := by
  simp [reductionBp, h1, h2]

/-- Annex III 1: without the commitment, no reduction. -/
theorem no_commitment_no_reduction (a : Applicant) (h : a.committed = false) :
    reductionBp a = 0 := by
  simp [reductionBp, h]

/-- Annex III 1: the fee due never exceeds the fee fixed. -/
theorem applicationFeeDue_le (a : Applicant) (fee : Nat) : applicationFeeDue a fee ≤ fee := by
  unfold applicationFeeDue; omega

/-- Annex III 1: the fee due is at least 70 % of the fee fixed. -/
theorem applicationFeeDue_ge (a : Applicant) (fee : Nat) :
    fee * 70 ≤ applicationFeeDue a fee * 100 := by
  unfold applicationFeeDue reductionBp
  split <;> (try split) <;> (try split) <;> omega

/-- Annex III 1: the fee due is monotone in the fee fixed. -/
theorem applicationFeeDue_mono (a : Applicant) {f g : Nat} (h : f ≤ g) :
    applicationFeeDue a f ≤ applicationFeeDue a g := by
  unfold applicationFeeDue reductionBp
  split <;> (try split) <;> (try split) <;> omega

/-- Annex III 1: a lawful application fee leads to a payment between EUR 140 and EUR 2 000. -/
theorem applicationFeeDue_bounds (a : Applicant) (fee : Nat)
    (h : applicationFeeLawful a fee = true) :
    14000 ≤ applicationFeeDue a fee ∧ applicationFeeDue a fee ≤ 200000 := by
  unfold applicationFeeLawful minApplicationFee at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨hmin, hmax⟩ := h
  have h1 := applicationFeeDue_ge a fee
  have h2 := applicationFeeDue_le a fee
  have h3 := maxApplicationFee_le a
  omega

/-- Annex III 1: a micro-enterprise never pays more than EUR 350. -/
theorem micro_pays_at_most (a : Applicant) (h : a.size = .micro) (fee : Nat)
    (hl : applicationFeeLawful a fee = true) : applicationFeeDue a fee ≤ 35000 := by
  simp only [applicationFeeLawful, Bool.and_eq_true, decide_eq_true_eq] at hl
  have h2 := applicationFeeDue_le a fee
  simp only [maxApplicationFee, h] at hl
  omega

/-- Annex III 2: basis of the annual fee. -/
inductive AnnualBasis where
  /-- A flat fee. -/
  | flat
  /-- A share of the annual value of Union sales (cents), ex-factory for goods, delivery price for
      services. -/
  | salesShare (salesCents : Nat)
  deriving DecidableEq, Repr

/-- Annex III 2: ceiling of the annual fee (cents): EUR 25 000 per product group per applicant,
    and 0,15 % of sales where sales-based. -/
def annualCap : AnnualBasis → Nat
  | .flat => 2500000
  | .salesShare v => min (v * 15 / 10000) 2500000

/-- Annex III 2: applicants entitled to the reduction of at least 25 %. -/
def reducedAnnual (a : Applicant) : Bool := a.size != .large || a.developingCountry

/-- Annex III 2: the annual fee charged is lawful, given the fee charged to a standard applicant
    on the same basis. -/
def annualFeeLawful (a : Applicant) (b : AnnualBasis) (standard charged : Nat) : Bool :=
  decide (charged ≤ annualCap b) && (!reducedAnnual a || decide (charged * 100 ≤ standard * 75))

/-- Annex III 2: the annual fee never exceeds EUR 25 000. -/
theorem annualFee_le (a : Applicant) (b : AnnualBasis) (s c : Nat)
    (h : annualFeeLawful a b s c = true) : c ≤ 2500000 := by
  simp only [annualFeeLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  have : annualCap b ≤ 2500000 := by
    cases b with
    | flat => simp [annualCap]
    | salesShare v => simp only [annualCap]; omega
  omega

/-- Annex III 2: an SME whose standard comparator is lawful pays at most EUR 18 750. -/
theorem sme_annual_le (a : Applicant) (h : a.size = .sme) (b : AnnualBasis) (s c : Nat)
    (hs : s ≤ 2500000) (hl : annualFeeLawful a b s c = true) : c ≤ 1875000 := by
  simp [annualFeeLawful, reducedAnnual, h] at hl
  omega

/-- Annex III 2: a sales-based annual fee never exceeds 0,15 % of sales. -/
theorem salesShare_le (a : Applicant) (v s c : Nat)
    (h : annualFeeLawful a (.salesShare v) s c = true) : c * 10000 ≤ v * 15 := by
  unfold annualFeeLawful annualCap at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨h1, _⟩ := h
  have h2 : c ≤ v * 15 / 10000 := Nat.le_trans h1 (Nat.min_le_left _ _)
  omega

/-! ## Standard contract (Annex IV) and transition (Art. 19) -/

/-- Annex IV 5.1: the contract ends at the stated date or the expiry of the criteria, whichever
    is sooner. -/
def contractEnd (stated criteriaExpiry : Date) : Date :=
  if stated ≤ criteriaExpiry then stated else criteriaExpiry

/-- Annex IV 5.1: the contract never outlives the criteria or the stated date. -/
theorem contractEnd_le (s e : Date) : contractEnd s e ≤ s ∧ contractEnd s e ≤ e := by
  unfold contractEnd
  split
  · rename_i h; exact ⟨show s.toDays ≤ s.toDays from Nat.le_refl _, h⟩
  · rename_i h
    have h' : ¬ s.toDays ≤ e.toDays := h
    exact ⟨show e.toDays ≤ s.toDays by omega, show e.toDays ≤ e.toDays from Nat.le_refl _⟩

/-- Annex IV 5.3: earliest end of the contract after the holder's notice of termination. -/
def holderTerminationDate (notice : Date) : Date := notice.addMonths 3

/-- Annex IV 2.2, 5.2 and 5.3: grounds of termination. -/
inductive TerminationGround where
  | expiry | holderNotice | breach
  deriving DecidableEq, Repr

/-- Annex IV 5.5: stock manufactured before termination may still bear the label for six months,
    except after termination for breach. -/
def stockDisplayAllowed (g : TerminationGround) (termination today : Date)
    (madeBeforeTermination : Bool) : Bool :=
  g != .breach && madeBeforeTermination && decide (today ≤ termination.addMonths 6)

/-- Annex IV 5.5: no grace period after termination for breach. -/
theorem breach_no_grace (t d : Date) (m : Bool) : stockDisplayAllowed .breach t d m = false := by
  simp [stockDisplayAllowed]

/-- Art. 19: Regulation (EC) No 1980/2000 still governs a contract concluded under it, until its
    expiry date, except for fees. -/
def oldRegimeApplies (underOldRegulation feeMatter : Bool) (expiry today : Date) : Bool :=
  underOldRegulation && !feeMatter && decide (today ≤ expiry)

/-- Art. 19, second paragraph: fees always follow Art. 9(4) and Annex III. -/
theorem fees_new_regime (u : Bool) (e t : Date) : oldRegimeApplies u true e t = false := by
  simp [oldRegimeApplies]

/-! ### Art. 18 of 32010R0066: repeal -/

/-- Art. 18 of 32010R0066: Regulation (EC) No 1980/2000 is repealed. -/
def art18Repealed : String := "Regulation (EC) No 1980/2000"

end EuLaw.Environment.Ecolabel

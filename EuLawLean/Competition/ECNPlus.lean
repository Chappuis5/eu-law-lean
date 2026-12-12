import EuLawLean.Competition.Antitrust
import EuLawLean.Competition.Fines

/-!
# Directive (EU) 2019/1 (ECN+): empowering national competition authorities

Source: Directive (EU) 2019/1 of the European Parliament and of the Council of 11 December 2018
to empower the competition authorities of the Member States to be more effective enforcers and
to ensure the proper functioning of the internal market, OJ L 11, 14.1.2019, p. 3, CELEX
32019L0001, retrieved from CELLAR on 10 December 2026,
<https://eur-lex.europa.eu/eli/dir/2019/1/oj/eng>.
Arts. 14 and 15 checked against the English OJ text in CELLAR on 12 December 2026.

## Status as of 10 December 2026

* In force since 3 February 2019 (Art. 36: twentieth day after publication on 14 January 2019;
  CELLAR `date_entry-into-force` 2019-02-03, `in-force` 1, end of validity 9999-12-31).
  Transposition deadline 4 February 2021 (Art. 34(1), CELLAR `date_transposition`).
* Never amended: the only consolidated version is 02019L0001-20190114 (the original text).
  No amending act or proposal touching the Directive was adopted in 2024 to 2026; the planned
  revision of Regulation 1/2003 (see `EuLaw.Competition.Antitrust`) had not produced a proposal
  by 10 December 2026.
* Art. 35 review: the Commission adopted its transposition report on 29 November 2024
  (COM(2024) 558, CELEX 52024DC0558), within the 12 December 2024 deadline. It records that 22
  Member States missed the transposition deadline, that infringement proceedings were opened in
  March 2021, and that by December 2023 all Member States except Estonia had transposed; the
  Commission did not propose a revision. The interim measures report promised in the
  Commission's declaration annexed to the Directive is COM(2024) 394 of 5 September 2024.
* Estonia: Case C-577/23 Commission v Estonia, judgment of 23 January 2025 (lump sum of
  EUR 400 000 and EUR 3 000 per day, figures from secondary reports); the Estonian amendments of
  the Competition Act entered into force in 2025 (reported date 6 July 2025, secondary sources).
  National implementing measures for all 27 Member States are listed in CELLAR.
* Case law shaping Art. 6: Joined Cases C-258/23 to C-260/23 Imagens Medicas Integradas
  (Grand Chamber, 16 July 2026): the seizure of business emails during an inspection of business
  premises does not in principle require prior judicial authorisation, provided the national
  framework lays down adequate safeguards and effective ex post judicial review; Art. 6(3) leaves
  any prior authorisation requirement to national law. Modelled as an input
  (`Inspection.expostReview`).

## Correction of the brief

The brief stated "periodic penalties up to 5 % of average daily turnover (Art. 16)". Art. 16
sets no percentage: periodic penalty payments are only "determined in proportion to the average
daily total worldwide turnover ... in the preceding business year per day". The 5 % ceiling is
Art. 24(1) of Regulation 1/2003, which applies to the Commission only. Here the daily rate is a
national parameter (`PPPRegime`). Likewise Art. 13(2) sets no 1 % maximum for procedural fines
(Reg 1/2003 Art. 23(1) does); it only requires fines "in proportion to their total worldwide
turnover". Art. 15 sets a floor on the national maximum ("not less than 10 %"), not a maximum:
Member States may set a higher maximum (COM(2024) 558, section 4.3).

## Modelled

* Art. 1(2) and Art. 2(1)(6): scope, national competition law excluding criminal penalties on
  natural persons; Art. 3(3) statement of objections before an Art. 10 decision.
* Art. 4: independence (instructions, general policy rules), dismissal grounds laid down in
  advance, transparent appointment, rejection of complaints on priority grounds; Art. 5(4)
  content of the periodic reports, including the change in resources.
* Arts. 6 to 9: minimum inspection powers for business and other premises, prior judicial
  authorisation, reasonable suspicion; requests for information (no compelled admission);
  interviews.
* Arts. 10 to 12: least burdensome of equally effective remedies, interim measures (prima facie
  infringement, urgency), commitments (market test, reopening grounds).
* Art. 13: substantive and procedural fines; Art. 13(5) parental liability through the notion of
  undertaking, with the Akzo presumption (C-97/08 P) and successors.
* Art. 14: gravity and duration, consensual settlement compensation, call for contributions for
  an insolvent association fined for an Art. 101 or 102 infringement using members' turnover.
  If contributions are not made in full to the association by the NCA deadline, payment can
  be required from represented undertakings and, after such a demand and where necessary
  for full payment, from members active on the affected market (paras. 3 and 4).
* Art. 15: the national maximum must be at least 10 % of total worldwide turnover; associations;
  each member's liability capped at its own maximum. A fixed-amount ceiling is never compliant.
* Art. 16: periodic penalty payments, their purposes and accrual from the date appointed.
* Arts. 17 to 23: immunity and reduction conditions, general conditions Art. 19, Art. 18(3)
  partial immunity, markers Art. 21, summary applications Art. 22 (more than three Member States;
  deemed time of the full application), the leniency queue, protection of individuals Art. 23.
* Arts. 24 to 28: mutual assistance, enforcement of fines across borders (mandatory and
  discretionary cases, final decisions only), uniform instrument, refusal grounds, costs and
  currency conversion, disputes.
* Art. 29: suspension or interruption of national limitation periods during proceedings of other
  authorities and during review proceedings, without prejudice to absolute periods.
* Arts. 30 and 31: standing of the NCA, access to and use of leniency statements and settlement
  submissions, exchange of leniency statements.
* Arts. 34 to 36: entry into force, transposition, review dates.

Not modelled: Art. 32 (all evidence admissible) and Art. 33 (ECN budget), which have no decision
content beyond a constant `true`.
-/

namespace EuLaw.Competition.ECNPlus

open EuLaw.Time

/-! ## Dates (Arts. 34 to 36) -/

/-- Publication in the Official Journal, OJ L 11, 14.1.2019. -/
def publication : Date := ⟨2019, 1, 14⟩

/-- Art. 36: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 34(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2021, 2, 4⟩

/-- Art. 35: deadline of the Commission's report. -/
def reviewDeadline : Date := ⟨2024, 12, 12⟩

/-- COM(2024) 558, the Art. 35 report, adopted on 29 November 2024. -/
def reviewReportAdopted : Date := ⟨2024, 11, 29⟩

/-- A Member State transposed in time if its measures were in force by the deadline. -/
def transposedInTime (inForce : Date) : Bool := decide (inForce ≤ transpositionDeadline)

/-! ## Scope (Arts. 1 and 2) -/

/-- The provisions of national law an authority may apply. -/
inductive LawApplied where
  /-- Arts. 101 and 102 TFEU, alone or with national competition law to the same case. -/
  | union
  /-- National competition law applied in parallel to the same case (Art. 3(1) Reg 1/2003). -/
  | parallelNational
  /-- National competition law applied on a stand-alone basis. -/
  | standAloneNational
  deriving DecidableEq, Repr

/-- Art. 1(2): the Directive covers the application of Arts. 101 and 102 and parallel national
    law; stand-alone national law only as regards Art. 31(3) and (4). -/
def covered (l : LawApplied) (art31_3or4 : Bool) : Bool :=
  match l with
  | .union | .parallelNational => true
  | .standAloneNational => art31_3or4

/-- Art. 2(1)(6): national provisions count as "national competition law" if they predominantly
    pursue the objectives of Arts. 101 and 102, excluding provisions imposing criminal penalties
    on natural persons. -/
def isNationalCompetitionLaw (sameObjective criminalOnNaturalPersons : Bool) : Bool :=
  sameObjective && !criminalOnNaturalPersons

/-- Art. 3(3): an Art. 10 decision must be preceded by a statement of objections. -/
def art10DecisionProcedurallyValid (statementOfObjections : Bool) : Bool := statementOfObjections

/-! ## Independence and resources (Arts. 4 and 5) -/

/-- Art. 4(2)(b): an instruction from government or another entity. -/
structure Instruction where
  /-- A general policy rule of the government. -/
  generalPolicyRule : Bool
  /-- Related to a sector inquiry or specific enforcement proceedings. -/
  caseRelated : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2)(b): decision-makers may not take instructions, except general policy rules of a
    government that are unrelated to sector inquiries or specific enforcement proceedings. -/
def Instruction.permitted (i : Instruction) : Bool := i.generalPolicyRule && !i.caseRelated

/-- Grounds for dismissing a decision-maker of an administrative NCA. -/
inductive DismissalGround where
  /-- Reasons related to the proper performance of duties: always excluded. -/
  | properPerformance
  /-- No longer fulfils the conditions required for the performance of duties. -/
  | conditionsNoLongerMet
  /-- Found guilty of serious misconduct under national law. -/
  | seriousMisconduct
  /-- Any other reason (e.g. change of government). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(3): dismissal is lawful only on the two listed grounds, and only if the conditions
    and what constitutes serious misconduct were laid down in advance in national law. -/
def dismissalLawful (g : DismissalGround) (laidDownInAdvance : Bool) : Bool :=
  laidDownInAdvance && match g with
    | .conditionsNoLongerMet | .seriousMisconduct => true
    | _ => false

/-- Art. 4(4): selection according to clear and transparent procedures laid down in advance. -/
def appointmentLawful (clearTransparent laidDownInAdvance : Bool) : Bool :=
  clearTransparent && laidDownInAdvance

/-- Art. 4(5): reasons for rejecting a formal complaint. -/
inductive RejectionReason where
  | notAPriority
  /-- Another ground defined by national law. -/
  | nationalGround
  /-- No ground at all. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 4(5): an administrative NCA obliged to consider complaints may reject them as not an
    enforcement priority, or on other grounds of national law. -/
def rejectionLawful : RejectionReason → Bool
  | .notAPriority | .nationalGround => true
  | .none => false

/-- Art. 5(4): a periodic report of an administrative NCA. -/
structure Report where
  appointmentsAndDismissals : Bool
  /-- Resources allocated in the relevant year, in euros. -/
  resources : Nat
  /-- Resources of the previous year, in euros. -/
  previousResources : Nat
  /-- The report states the change compared to previous years. -/
  statesChange : Bool
  publiclyAvailable : Bool
  deriving DecidableEq, Repr

/-- Art. 5(4): the report contains the required items and is public. -/
def Report.compliant (r : Report) : Bool :=
  r.appointmentsAndDismissals && r.statesChange && r.publiclyAvailable

/-- The change of resources to be reported (positive for an increase). -/
def Report.change (r : Report) : Int := (r.resources : Int) - r.previousResources

/-! ## Investigative powers (Arts. 6 to 9) -/

/-- The powers listed in Art. 6(1)(a) to (e) and the police assistance of Art. 6(2). -/
inductive Power where
  /-- (a) enter premises, land and means of transport. -/
  | enter
  /-- (b) examine books and records on any medium, access to accessible information. -/
  | examine
  /-- (c) take copies, continue the search at the authority's premises. -/
  | copy
  /-- (d) seal premises, books or records. -/
  | seal
  /-- (e) ask staff for explanations and record the answers. -/
  | askExplanations
  /-- Art. 6(2): assistance of the police where the undertaking opposes the inspection. -/
  | policeAssistance
  deriving DecidableEq, Repr

/-- Where an inspection takes place. -/
inductive Premises where
  /-- Art. 6: premises, land and means of transport of undertakings. -/
  | business
  /-- Art. 7: other premises, including homes of directors, managers and staff. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 6(1), (2) and 7(3): the minimum powers that national law must confer. -/
def minimumPowers : Premises → List Power
  | .business => [.enter, .examine, .copy, .seal, .askExplanations, .policeAssistance]
  | .other => [.enter, .examine, .copy, .policeAssistance]

/-- Whether national law must confer a power (Member States may confer more, see COM(2024) 558
    section 4.2). -/
def powerRequired (p : Premises) (x : Power) : Bool := (minimumPowers p).contains x

/-- An inspection. -/
structure Inspection where
  premises : Premises
  /-- Prior authorisation by a national judicial authority. -/
  judicialAuthorisation : Bool
  /-- National law requires prior judicial authorisation for business premises (Art. 6(3)). -/
  nationalLawRequiresAuthorisation : Bool := false
  /-- Art. 7(1): reasonable suspicion that relevant records are kept at those premises. -/
  reasonableSuspicion : Bool := false
  /-- Effective ex post judicial review of the measures (C-258/23). -/
  expostReview : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 6 and 7: the inspection is lawful. For business premises, prior authorisation is needed
    only where national law requires it (Art. 6(3)); for other premises, reasonable suspicion and
    prior judicial authorisation are always required (Art. 7(1), (2)). In both cases the measures
    must be subject to effective judicial review (Art. 3(2); C-258/23). -/
def Inspection.lawful (i : Inspection) : Bool :=
  i.expostReview && match i.premises with
    | .business => !i.nationalLawRequiresAuthorisation || i.judicialAuthorisation
    | .other => i.reasonableSuspicion && i.judicialAuthorisation

/-- Art. 8: a request for information. -/
structure RFI where
  /-- Addressed to an undertaking or association (otherwise to any other person). -/
  toUndertaking : Bool
  /-- Time limit in days; `0` means no time limit specified. -/
  timeLimitDays : Nat
  /-- The time limit is reasonable, as assessed by the authority or court. -/
  reasonable : Bool
  proportionate : Bool
  /-- The request compels the addressee to admit an infringement. -/
  compelsAdmission : Bool
  deriving DecidableEq, Repr

/-- Art. 8: the request specifies a reasonable time limit, is proportionate and does not compel
    an admission of infringement (Orkem, Case 374/87). -/
def RFI.lawful (r : RFI) : Bool :=
  decide (0 < r.timeLimitDays) && r.reasonable && r.proportionate && !r.compelsAdmission

/-- Art. 9: persons who may be summoned for an interview: representatives of undertakings or
    other legal persons and natural persons who may possess relevant information. -/
def maySummon (mayPossessRelevantInformation : Bool) : Bool := mayPossessRelevantInformation

/-! ## Decisions (Arts. 10 to 12) -/

/-- A candidate remedy. -/
structure Remedy where
  structural : Bool
  /-- Effective in bringing the infringement to an end. -/
  effective : Bool
  /-- Burden on the undertaking, on an ordinal scale. -/
  burden : Nat
  deriving DecidableEq, Repr

/-- Art. 10(1): among the candidate remedies, the chosen one is effective and no effective
    alternative is less burdensome. -/
def remedyLawful (candidates : List Remedy) (r : Remedy) : Bool :=
  r.effective && candidates.all (fun c => !c.effective || decide (r.burden ≤ c.burden))

/-- Art. 11(1): interim measures. -/
structure InterimMeasure where
  primaFacieInfringement : Bool
  /-- Urgency due to the risk of serious and irreparable harm to competition. -/
  urgency : Bool
  /-- National law allows interim measures in further cases (Art. 11(1) "at least"). -/
  nationalExtension : Bool := false
  proportionate : Bool
  /-- A specified period (possibly renewed) or until the final decision. -/
  limitedInTime : Bool
  ecnInformed : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1). -/
def InterimMeasure.lawful (m : InterimMeasure) : Bool :=
  m.primaFacieInfringement && (m.urgency || m.nationalExtension) && m.proportionate &&
    m.limitedInTime && m.ecnInformed

/-- Art. 12(3): grounds for reopening commitment proceedings. -/
inductive ReopenGround where
  | materialChange
  | breachOfCommitments
  | incompleteIncorrectOrMisleadingInformation
  deriving DecidableEq, Repr

/-- Art. 12(1): a commitment decision. -/
structure Commitments where
  /-- Proceedings initiated with a view to an Art. 10 decision. -/
  art10Proceedings : Bool
  /-- Views of market participants sought, formally or informally. -/
  marketTest : Bool
  meetConcerns : Bool
  deriving DecidableEq, Repr

def Commitments.lawful (c : Commitments) : Bool := c.art10Proceedings && c.marketTest && c.meetConcerns

/-- Art. 12(3): proceedings may be reopened on at least one listed ground. -/
def mayReopen (grounds : List ReopenGround) : Bool := !grounds.isEmpty

/-! ## Fines (Arts. 13 to 15) -/

/-- The non-compliance listed in Art. 13(2). -/
inductive ProceduralBreach where
  /-- (a) failure to submit to an inspection (Art. 6(2)). -/
  | inspection
  /-- (b) broken seals (Art. 6(1)(d)). -/
  | brokenSeal
  /-- (c) incorrect, misleading or incomplete answer to a question (Art. 6(1)(e)). -/
  | question
  /-- (d) incorrect, incomplete or misleading or late information (Art. 8). -/
  | information
  /-- (e) failure to appear at an interview (Art. 9). -/
  | interview
  /-- (f) failure to comply with a decision under Arts. 10, 11 or 12. -/
  | decision
  deriving DecidableEq, Repr

/-- What a fine is imposed for. -/
inductive Ground where
  /-- Art. 13(1): infringement of Art. 101 or 102 TFEU. -/
  | substantive
  /-- Art. 13(2). -/
  | procedural (b : ProceduralBreach)
  deriving DecidableEq, Repr

/-- Art. 13(1), (2): a fine requires intention or negligence. -/
def fineAvailable (intentionalOrNegligent : Bool) (_ : Ground) : Bool := intentionalOrNegligent

/-- An entity in a corporate group. -/
structure Entity where
  /-- Percentage of the capital of the infringing subsidiary held, directly or indirectly. -/
  shareholding : Nat
  /-- Actual decisive influence shown by other evidence. -/
  decisiveInfluenceShown : Bool := false
  /-- The parent has rebutted the presumption of decisive influence. -/
  rebutted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 13(5) with the case law on the notion of undertaking: a parent is liable for its
    subsidiary's infringement if it exercises decisive influence. Holding all (or almost all)
    the capital raises a rebuttable presumption of decisive influence (C-97/08 P Akzo Nobel,
    ECLI:EU:C:2009:536, paras. 60 to 61). "Almost all" is taken as at least 99 % here (an
    assumption; the case law has applied it to 98 % in some cases). -/
def Entity.liableAsParent (e : Entity) : Bool :=
  e.decisiveInfluenceShown || (decide (99 ≤ e.shareholding) && !e.rebutted)

/-- Art. 13(5): legal and economic successors can be fined (economic continuity). -/
def successorLiable (economicContinuity : Bool) : Bool := economicContinuity

/-- A Member State's maximum fine for Art. 13(1) infringements, Art. 15. -/
structure FineRegime where
  /-- Maximum in percent of total worldwide turnover in the preceding business year. -/
  percent : Nat
  /-- A fixed ceiling in euros, if national law has one. -/
  absoluteCap : Option Nat := none
  deriving DecidableEq, Repr

/-- The national maximum for an undertaking with total worldwide turnover `t`. -/
def FineRegime.maximum (r : FineRegime) (t : Nat) : Nat :=
  match r.absoluteCap with
  | none => t * r.percent / 100
  | some c => min (t * r.percent / 100) c

/-- Art. 15(1): the floor of the national maximum, 10 % of total worldwide turnover. -/
def floor (t : Nat) : Nat := t * 10 / 100

/-- Art. 15(1) for a given turnover. -/
def FineRegime.compliantFor (r : FineRegime) (t : Nat) : Bool := decide (floor t ≤ r.maximum t)

/-- Art. 15(1) checked structurally: at least 10 % and no fixed ceiling. -/
def FineRegime.compliant (r : FineRegime) : Bool := decide (10 ≤ r.percent) && r.absoluteCap.isNone

/-- Art. 15(2): the maximum for an association whose infringement relates to the activities of
    its members, based on the sum of the turnover of each member active on the affected market. -/
def FineRegime.associationMaximum (r : FineRegime) (ms : List Antitrust.Fines.Member) : Nat :=
  r.maximum (Antitrust.Fines.activeMembersTurnover ms)

/-- Art. 15(2) second sentence: the financial liability of each member is capped at the maximum
    applicable to it under Art. 15(1). -/
def FineRegime.memberCap (r : FineRegime) (m : Antitrust.Fines.Member) : Nat := r.maximum m.turnover

/-- Art. 14(3), (4): facts immediately before a proposed additional demand on a member for
    one imposed association fine. The ground distinguishes Art. 101 or 102 TFEU from a procedural
    breach. Read the shared recovery fields for the national authority: `contributionDeadline`
    is the NCA's last day and `contributionsPaidInTime` means contributions were made **in full
    to the association** by that day. A partial contribution does not suffice.

    `paid` is the sum already recovered on the fine from all sources as of the demand, including
    late payments credited to it. `priorMemberLiability` is this undertaking's existing liability
    across both stages, including sums already paid. An earlier board demand is an established
    NCA demand under Art. 14(4), not the association's call under Art. 14(3); for same-day events
    only a demand already made is recorded. Amounts in whole euros. -/
structure AssociationRecovery extends Antitrust.Fines.Recovery where
  ground : Ground
  deriving Repr

/-- Art. 14(3): the association must call for contributions if the substantive fine takes account
    of members' turnover and the association is insolvent. -/
def AssociationRecovery.mustCallForContributions (f : AssociationRecovery) : Bool :=
  f.ground == .substantive &&
    Antitrust.Fines.mustCallForContributions f.membersTurnoverUsed f.insolvent

/-- Arts. 14(3), (4) and 15(2): whether this additional national demand is permitted.
    The two stages and the member's proven non-implementation together with unawareness or active
    distancing before the investigation are shared with Art. 23(4) of Regulation 1/2003. The
    investigation and deadline here are national. Use the actual national Art. 15(1) maximum,
    including for a member represented on the decision-making bodies but inactive on the market.
    The imposed fine and any existing liabilities are inputs. For a test of compliance of the
    national maximum itself see `FineRegime.compliant`. -/
def demandLawful (r : FineRegime) (s : Antitrust.Fines.Stage) (m : Antitrust.Fines.Member)
    (amount : Nat) (f : AssociationRecovery) : Bool :=
  f.ground == .substantive &&
    (f.toRecovery.stageAvailable s && Antitrust.Fines.mayBeRequired s m && decide (0 < amount) &&
      decide (f.paid + amount ≤ f.fine) &&
      decide (f.priorMemberLiability + amount ≤ r.memberCap m))

/-- Art. 14(1), (2): the amount before the national maximum, with an optional reduction for
    compensation paid under a consensual settlement (Art. 18(3) of Directive 2014/104/EU).
    `gravityPerYear` is the amount for one year of the infringement, `months` its duration. -/
def amountBeforeCap (gravityPerYear months compensationCredit : Nat) : Nat :=
  gravityPerYear * months / 12 - compensationCredit

/-- The fine imposed: the amount capped at the national maximum. -/
def fine (r : FineRegime) (turnover gravityPerYear months compensationCredit : Nat) : Nat :=
  min (amountBeforeCap gravityPerYear months compensationCredit) (r.maximum turnover)

/-! ## Periodic penalty payments (Art. 16) -/

/-- What a periodic penalty payment compels. -/
inductive PPPPurpose where
  /-- Art. 16(1)(a): complete and correct information under Art. 8. -/
  | information
  /-- Art. 16(1)(b): appearing at an interview under Art. 9. -/
  | interview
  /-- Art. 16(2)(a): submitting to an inspection under Art. 6(2). -/
  | inspection
  /-- Art. 16(2)(b): complying with a decision under Arts. 10, 11 or 12. -/
  | decision
  /-- Punishing an infringement committed in the past (recital 41): excluded. -/
  | pastInfringement
  deriving DecidableEq, Repr

/-- Art. 16(1) gives the power to administrative NCAs, Art. 16(2) to NCAs generally. -/
def pppAvailable (administrative : Bool) : PPPPurpose → Bool
  | .information | .interview => administrative
  | .inspection | .decision => true
  | .pastInfringement => false

/-- A national regime: the daily amount in basis points (1/10 000) of average daily turnover.
    Reg 1/2003 Art. 24(1) uses 500 (5 %) for the Commission; the Directive sets no rate. -/
structure PPPRegime where
  basisPoints : Nat
  deriving DecidableEq, Repr

/-- Art. 16: average daily total worldwide turnover in the preceding business year. -/
def averageDailyTurnover (turnover daysInBusinessYear : Nat) : Nat := turnover / daysInBusinessYear

/-- The daily penalty under the regime. -/
def PPPRegime.daily (r : PPPRegime) (turnover daysInBusinessYear : Nat) : Nat :=
  averageDailyTurnover turnover daysInBusinessYear * r.basisPoints / 10000

/-- Art. 16: penalties accrue per day from the date appointed by the decision until compliance
    (both inclusive of the appointed day, exclusive of the day of compliance). -/
def accrued (r : PPPRegime) (turnover daysInBusinessYear : Nat) (appointed complied : Date) : Nat :=
  (complied.toDays - appointed.toDays) * r.daily turnover daysInBusinessYear

/-! ## Leniency (Arts. 17 to 23) -/

/-- Art. 19: the general conditions for leniency. -/
structure GeneralConditions where
  /-- (a) ended involvement at the latest immediately after the application, save what is
      reasonably necessary to preserve the integrity of the investigation. -/
  endedInvolvement : Bool
  /-- (b)(i) to (v): genuine, full, continuous and expeditious cooperation. -/
  providesAllInformation : Bool
  remainsAtDisposal : Bool
  makesStaffAvailable : Bool
  noDestructionDuringProceedings : Bool
  /-- (b)(v): no disclosure before the statement of objections, unless agreed. -/
  confidentiality : Bool
  /-- (c)(i): no destruction, falsification or concealment while contemplating the application. -/
  noDestructionBefore : Bool
  /-- (c)(ii): disclosure of the contemplated application only to competition authorities. -/
  disclosedOnlyToAuthorities : Bool
  deriving DecidableEq, Repr

/-- Art. 19. -/
def GeneralConditions.met (g : GeneralConditions) : Bool :=
  g.endedInvolvement && g.providesAllInformation && g.remainsAtDisposal && g.makesStaffAvailable &&
    g.noDestructionDuringProceedings && g.confidentiality && g.noDestructionBefore &&
    g.disclosedOnlyToAuthorities

/-- A cooperating applicant. -/
def GeneralConditions.full : GeneralConditions := ⟨true, true, true, true, true, true, true, true⟩

/-- The evidence an applicant submits. -/
inductive Evidence where
  /-- Art. 17(2)(c)(i): enables a targeted inspection. -/
  | inspectionEnabling
  /-- Art. 17(2)(c)(ii): sufficient to find an infringement. -/
  | infringementSufficient
  /-- Art. 18(2)(c): significant added value relative to the evidence held. -/
  | addedValue
  /-- No significant added value. -/
  | noAddedValue
  deriving DecidableEq, Repr

/-- The state of the NCA's file when an application is received. -/
structure FileState where
  /-- Already had sufficient evidence to inspect, or had already inspected. -/
  couldInspect : Bool
  /-- Already had sufficient evidence to find the infringement. -/
  couldFind : Bool
  /-- Another undertaking previously qualified for immunity under (i). -/
  immunityGrantedUnderI : Bool
  deriving DecidableEq, Repr

/-- A leniency application. -/
structure Application where
  conditions : GeneralConditions
  /-- Discloses its participation in the secret cartel. -/
  disclosesParticipation : Bool
  evidence : Evidence
  /-- Coerced other undertakings to join or remain in the cartel (Art. 17(3)). -/
  coercer : Bool := false
  deriving DecidableEq, Repr

/-- Art. 17(2)(c): the evidence crosses the immunity threshold given the file. -/
def immunityEvidence (f : FileState) : Evidence → Bool
  | .inspectionEnabling => !f.couldInspect
  | .infringementSufficient => !f.couldFind && !f.immunityGrantedUnderI
  | _ => false

/-- Art. 17(2), (3): immunity, for the first applicant meeting the evidential threshold. -/
def immunity (a : Application) (first : Bool) (f : FileState) : Bool :=
  a.conditions.met && a.disclosesParticipation && first && !a.coercer && immunityEvidence f a.evidence

/-- Art. 18(2): reduction. Evidence crossing the immunity threshold has a fortiori significant
    added value. -/
def reduction (a : Application) : Bool :=
  a.conditions.met && a.disclosesParticipation && a.evidence != .noAddedValue

/-- The outcome of an application. -/
inductive Outcome where
  | immunity
  | reduction
  | rejected
  deriving DecidableEq, Repr

/-- Arts. 17(4) and 18(1): a rejected immunity application is considered (on request) as an
    application for reduction. -/
def outcome (a : Application) (first : Bool) (f : FileState) : Outcome :=
  if immunity a first f then .immunity else if reduction a then .reduction else .rejected

/-- The reduction bands of the ECN Model Leniency Programme (2012), point 24: not binding and not
    in the Directive, which leaves the amount to national programmes; they coincide with the
    Commission's Leniency Notice point 26 (`Fines.Position.band`). -/
def mlpBand (rank : Nat) : Nat × Nat := (Antitrust.Fines.Position.ofRank rank).band

/-- Art. 18(3): facts proved only by the applicant's compelling evidence, which would increase
    the fine, are not taken into account for that applicant. `baseFine` is the fine without those
    facts, `increment` what they add. -/
def applicantFine (baseFine increment : Nat) (providedCompellingEvidence : Bool) : Nat :=
  if providedCompellingEvidence then baseFine else baseFine + increment

/-! ### Markers, summary applications and the queue (Arts. 21 and 22) -/

/-- Art. 22(1): summary applications must be accepted if the applicant applied to the Commission
    (marker or full application) for the same cartel and those applications cover more than three
    Member States as affected territories. -/
def summaryAccepted (appliedToCommission : Bool) (affectedMemberStates : Nat) : Bool :=
  appliedToCommission && decide (3 < affectedMemberStates)

/-- Art. 22(5): before the Commission informs NCAs that it will not pursue the case, an NCA may
    request a full application only in exceptional circumstances, when strictly necessary for case
    delineation or allocation; afterwards it may always do so. -/
def mayRequestFull (commissionDeclined exceptional : Bool) : Bool := commissionDeclined || exceptional

/-- A filing in the national leniency queue. All times are day numbers or finer timestamps. -/
inductive Filing where
  /-- A full application submitted at `time`. -/
  | full (time : Nat)
  /-- Art. 21: a marker granted at `requested`; the evidence was completed at `completed`
      and the period specified by the NCA ends at `deadline`. -/
  | marker (requested completed deadline : Nat)
  /-- Art. 22: a summary application at `summary`, the full application at `full`, the period
      ending at `deadline`; `sameScope` if the summary covers the same products, territories and
      duration as the application to the Commission (as updated). -/
  | summary (summary full deadline : Nat) (sameScope : Bool)
  deriving DecidableEq, Repr

/-- Arts. 21(3) and 22(6): the time at which the full evidence is deemed submitted. -/
def Filing.effectiveTime : Filing → Nat
  | .full t => t
  | .marker r c d => if c ≤ d then r else c
  | .summary s f d same => if f ≤ d && same then s else f

/-- The position of an applicant in the queue: one plus the number of other filings with an
    earlier effective time. -/
def rank (others : List Filing) (mine : Filing) : Nat :=
  1 + (others.filter (fun o => decide (o.effectiveTime < mine.effectiveTime))).length

/-! ### Protection of individuals (Art. 23) -/

/-- Art. 23: the position of a current or former director, manager or staff member. -/
structure Individual where
  /-- The undertaking's immunity application meets Art. 17(2)(b) and (c). -/
  applicationMeetsTest : Bool
  /-- Actively cooperates with the competition authority pursuing the case. -/
  cooperatesWithAuthority : Bool
  /-- The application predates the individual being made aware of the proceedings against them. -/
  applicationFirst : Bool
  /-- Actively cooperates with the competent prosecuting authority. -/
  cooperatesWithProsecutor : Bool
  deriving DecidableEq, Repr

/-- Art. 23(1): full protection from administrative and non-criminal judicial sanctions. -/
def Individual.protectedNonCriminal (i : Individual) : Bool :=
  i.applicationMeetsTest && i.cooperatesWithAuthority && i.applicationFirst

/-- Art. 23(2): protection from criminal sanctions also requires cooperation with the prosecutor;
    Art. 23(3) lets Member States instead only allow non-imposition or mitigation. -/
inductive CriminalOutcome where
  | protected_
  | mayProceed
  /-- Art. 23(3) derogation: no sanction or mitigation, at the authorities' assessment. -/
  | mitigationPossible
  deriving DecidableEq, Repr

def Individual.criminal (i : Individual) (derogation : Bool) : CriminalOutcome :=
  if i.protectedNonCriminal && i.cooperatesWithProsecutor then
    if derogation then .mitigationPossible else .protected_
  else .mayProceed

/-! ## Mutual assistance (Arts. 24 to 28) -/

/-- A request for the enforcement of a fine or periodic penalty payment (Art. 26). -/
structure EnforcementRequest where
  /-- The decision cannot or can no longer be appealed by ordinary means (Art. 2(1)(22)). -/
  final : Bool
  /-- The undertaking is established in the applicant's Member State. -/
  establishedInApplicantState : Bool
  /-- After reasonable efforts, the applicant found insufficient assets in its territory. -/
  insufficientAssetsAfterEfforts : Bool
  /-- The uniform instrument contains the items of Art. 27(2) and, for Art. 26(1), 27(3). -/
  instrumentComplete : Bool
  /-- Execution would be manifestly contrary to public policy (Art. 27(6)(b)). -/
  publicPolicy : Bool
  deriving DecidableEq, Repr

/-- The requested authority's position. -/
inductive Duty where
  | mustEnforce
  | mayEnforce
  | mayRefuse
  deriving DecidableEq, Repr

/-- Arts. 26 and 27(6): only final decisions (26(3)); enforcement is mandatory where reasonable
    efforts showed insufficient assets in the applicant State (26(1)), discretionary in other
    cases, in particular undertakings not established there (26(2)); refusal is possible for a
    defective request or manifest public policy (27(6)). Art. 27(3)(d) (efforts) does not apply
    under 26(2); this is reflected in `instrumentComplete`. -/
def EnforcementRequest.duty (r : EnforcementRequest) : Duty :=
  if !r.final || !r.instrumentComplete || r.publicPolicy then .mayRefuse
  else if r.establishedInApplicantState && r.insufficientAssetsAfterEfforts then .mustEnforce
  else .mayEnforce

/-- Art. 27(8): the requested authority may deduct its full costs from what it collected and
    transfer the rest; if nothing was collected it may ask the applicant authority for the costs.
    Returns (amount transferred to the applicant, costs claimed from the applicant). -/
def settlement (collected costs : Nat) : Nat × Nat :=
  if collected = 0 then (0, costs) else (collected - costs, costs - collected)

/-- Art. 27(8) fourth subparagraph: conversion at the rate applying on the date of imposition,
    the rate given as `num / den` units of the requested currency per unit (rounded down). -/
def convert (amount num den : Nat) : Nat := amount * num / den

/-- What a dispute is about (Art. 28). -/
inductive DisputeSubject where
  | lawfulnessOfAct
  | lawfulnessOfInstrument
  | enforcementMeasures
  | validityOfNotification
  deriving DecidableEq, Repr

/-- Whose bodies and law govern a dispute. -/
inductive Forum where
  | applicantState
  | requestedState
  deriving DecidableEq, Repr

/-- Art. 28(1), (2). Limitation for enforcement is governed by the applicant State's law
    (Art. 26(4)). -/
def forum : DisputeSubject → Forum
  | .lawfulnessOfAct | .lawfulnessOfInstrument => .applicantState
  | .enforcementMeasures | .validityOfNotification => .requestedState

/-! ## Limitation periods (Art. 29) -/

/-- How national law gives effect to Art. 29. -/
inductive LimitationMode where
  /-- The period stops running and resumes afterwards. -/
  | suspension
  /-- The period starts running afresh when the proceedings end. -/
  | interruption
  deriving DecidableEq, Repr

/-- A national limitation regime for NCA fines. -/
structure LimitationRegime where
  mode : LimitationMode
  /-- Ordinary period in days. -/
  periodDays : Nat
  /-- Absolute period in days from the start, if national law has one (Art. 29(1) third
      subparagraph: "without prejudice to absolute limitation periods"). -/
  absoluteDays : Option Nat := none
  deriving DecidableEq, Repr

/-- Proceedings of another authority (or a review court) on the same infringement, from the
    notification of the first formal investigative measure to at least one undertaking (`start`)
    to closure by a decision or a finding of no grounds for action (`end_`). -/
structure Proceedings where
  start : Nat
  end_ : Nat
  deriving DecidableEq, Repr

/-- Day number of the last day on which the NCA may still fine, when the period runs from day
    `from_` (the end of the infringement) and the listed proceedings took place. Only proceedings
    that start while the period is still running have an effect. Art. 29(1) second
    subparagraph: the effect applies to all participants in the infringement, so it does not
    depend on who received the notification. -/
def LimitationRegime.expiry (r : LimitationRegime) (from_ : Nat) (ps : List Proceedings) : Nat :=
  let base := ps.foldl (fun e p =>
      if p.start ≤ e then
        match r.mode with
        | .suspension => e + (p.end_ - p.start)
        | .interruption => max e (p.end_ + r.periodDays)
      else e) (from_ + r.periodDays)
  match r.absoluteDays with
  | none => base
  | some a => min base (from_ + a)

/-- A fine imposed on day `d` is time-barred. -/
def LimitationRegime.timeBarred (r : LimitationRegime) (from_ : Nat) (ps : List Proceedings)
    (d : Nat) : Bool :=
  decide (r.expiry from_ ps < d)

/-! ## Use of information (Arts. 30 and 31) -/

/-- Art. 31(3), (4): use of leniency statements or settlement submissions obtained through
    access to file. -/
structure UseOfStatement where
  isParty : Bool
  /-- Needed for the rights of defence. -/
  forDefence : Bool
  /-- Before a national court, in a case directly related to the one for which access was
      granted, concerning the allocation of a joint and several fine or the review of the NCA
      decision. -/
  allocationOrReview : Bool
  deriving DecidableEq, Repr

def UseOfStatement.lawful (u : UseOfStatement) : Bool :=
  u.isParty && u.forDefence && u.allocationOrReview

/-- Art. 31(6): a leniency statement may be exchanged between NCAs only with the applicant's
    consent, or if the receiving NCA also received an application from the same applicant for the
    same infringement and the applicant can no longer withdraw the information submitted there. -/
def exchangeAllowed (consent sameApplicantApplied withdrawalStillOpen : Bool) : Bool :=
  consent || (sameApplicantApplied && !withdrawalStillOpen)

/-- Art. 31(5): information prepared for the proceedings, information drawn up by the NCA and
    withdrawn settlement submissions may be used before national courts only once the NCA has
    closed its proceedings against all parties. -/
def art31_5UseAllowed (closedForAllParties : Bool) : Bool := closedForAllParties

/-- Art. 30(3)(b): the administrative NCA can appeal the refusal of a prior judicial
    authorisation of an inspection, where such an authorisation is required. -/
def mayAppealRefusal (authorisationRequired : Bool) : Bool := authorisationRequired

/-! ## Theorems -/

/-- Art. 36: the Directive entered into force on 3 February 2019. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 2, 3⟩ := by decide

/-- The two-year transposition period: the deadline is two years and one day after entry into
    force. -/
theorem transposition_after_entry : entryIntoForce.toDays + 732 = transpositionDeadline.toDays := by
  decide

/-- Art. 35: the Commission's report was adopted in time. -/
theorem review_in_time : reviewReportAdopted ≤ reviewDeadline := by decide

/-- Art. 4(3): dismissal for the proper performance of duties is never lawful. -/
theorem no_dismissal_for_performance (b : Bool) : dismissalLawful .properPerformance b = false := by
  cases b <;> rfl

/-- Art. 4(3): without grounds laid down in advance no dismissal is lawful. -/
theorem dismissal_needs_prior_law (g : DismissalGround) : dismissalLawful g false = false := rfl

/-- Art. 4(2)(b): a case-related instruction is never permitted, even as a policy rule. -/
theorem caseRelated_instruction (g : Bool) : Instruction.permitted ⟨g, true⟩ = false := by
  cases g <;> rfl

/-- Arts. 6 and 7: every minimum power for other premises is also one for business premises. -/
theorem other_powers_subset (x : Power) (h : powerRequired .other x = true) :
    powerRequired .business x = true := by
  cases x <;> simp_all [powerRequired, minimumPowers]

/-- Art. 7(3): sealing and questioning are not required at homes (but are at business premises,
    Art. 6(1)(d), (e)). -/
theorem homes_no_seal :
    powerRequired .other .seal = false ∧ powerRequired .other .askExplanations = false ∧
      powerRequired .business .seal = true ∧ powerRequired .business .askExplanations = true := by
  decide

/-- Art. 7(2): an inspection of other premises without judicial authorisation is unlawful. -/
theorem home_needs_authorisation (i : Inspection) (hp : i.premises = .other)
    (ha : i.judicialAuthorisation = false) : i.lawful = false := by
  simp [Inspection.lawful, hp, ha]

/-- Art. 6(3) and C-258/23: where national law does not require it, an inspection of business
    premises without prior judicial authorisation is lawful if ex post review is available. -/
theorem business_without_authorisation (i : Inspection) (hp : i.premises = .business)
    (hn : i.nationalLawRequiresAuthorisation = false) (hr : i.expostReview = true) :
    i.lawful = true := by
  simp [Inspection.lawful, hp, hn, hr]

/-- Art. 8: a request compelling an admission is unlawful. -/
theorem rfi_no_admission (r : RFI) (h : r.compelsAdmission = true) : r.lawful = false := by
  simp [RFI.lawful, h]

/-- Art. 10(1): a lawful remedy is at most as burdensome as any effective candidate. -/
theorem remedy_least_burdensome (cs : List Remedy) (r c : Remedy) (hl : remedyLawful cs r = true)
    (hc : c ∈ cs) (he : c.effective = true) : r.burden ≤ c.burden := by
  simp only [remedyLawful, Bool.and_eq_true, List.all_eq_true] at hl
  have := hl.2 c hc
  simp [he] at this
  exact this

/-- Art. 11(1): no interim measures without a prima facie infringement. -/
theorem interim_needs_primaFacie (m : InterimMeasure) (h : m.primaFacieInfringement = false) :
    m.lawful = false := by
  simp [InterimMeasure.lawful, h]

/-- Art. 13(5): a wholly owned subsidiary's parent is liable unless it rebuts the presumption. -/
theorem akzo_presumption (e : Entity) (h : e.shareholding = 100) (hr : e.rebutted = false) :
    e.liableAsParent = true := by
  simp [Entity.liableAsParent, h, hr]

/-- A minority shareholder is liable only on proof of actual decisive influence. -/
theorem minority_needs_proof (e : Entity) (h : e.shareholding < 99)
    (hd : e.decisiveInfluenceShown = false) : e.liableAsParent = false := by
  have : ¬ (99 ≤ e.shareholding) := by omega
  simp [Entity.liableAsParent, hd, this]

/-- The structural test is sufficient for compliance with Art. 15(1) at every turnover. -/
theorem compliant_sufficient (r : FineRegime) (h : r.compliant = true) (t : Nat) :
    r.compliantFor t = true := by
  simp only [FineRegime.compliant, Bool.and_eq_true, decide_eq_true_eq, Option.isNone_iff_eq_none]
    at h
  obtain ⟨hp, hc⟩ := h
  simp only [FineRegime.compliantFor, FineRegime.maximum, hc, floor, decide_eq_true_eq]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left t hp)

/-- A fixed-amount ceiling `c` violates Art. 15(1) for an undertaking with turnover
    `100 * (c + 1)`: the Directive requires a turnover-based maximum. -/
theorem absoluteCap_fails (r : FineRegime) (c : Nat) (h : r.absoluteCap = some c) :
    r.compliantFor (100 * (c + 1)) = false := by
  simp only [FineRegime.compliantFor, FineRegime.maximum, h, floor, decide_eq_false_iff_not]
  have h1 : 100 * (c + 1) * 10 / 100 = 10 * (c + 1) := by
    rw [Nat.mul_assoc, Nat.mul_div_cancel_left _ (by decide)]; omega
  rw [h1]
  have : min (100 * (c + 1) * r.percent / 100) c ≤ c := Nat.min_le_right _ _
  omega

/-- A percentage below 10 violates Art. 15(1), for a turnover of 100 euros already. -/
theorem low_percent_fails (r : FineRegime) (h : r.percent < 10) : r.compliantFor 100 = false := by
  have hm : r.maximum 100 ≤ r.percent := by
    unfold FineRegime.maximum
    split
    · rw [Nat.mul_div_cancel_left _ (by decide)]; exact Nat.le_refl _
    · rw [Nat.mul_div_cancel_left _ (by decide)]; exact Nat.min_le_left _ _
  have hf : floor 100 = 10 := rfl
  unfold FineRegime.compliantFor
  rw [hf]
  exact decide_eq_false (by omega)

/-- Art. 15(1): compliance at every turnover is exactly the structural test. -/
theorem compliant_iff (r : FineRegime) : r.compliant = true ↔ ∀ t, r.compliantFor t = true := by
  constructor
  · exact compliant_sufficient r
  · intro h
    simp only [FineRegime.compliant, Bool.and_eq_true, decide_eq_true_eq, Option.isNone_iff_eq_none]
    refine ⟨?_, ?_⟩
    · apply Classical.byContradiction
      intro hn
      have := low_percent_fails r (by omega)
      rw [h 100] at this; contradiction
    · cases hc : r.absoluteCap with
      | none => rfl
      | some c =>
        have := absoluteCap_fails r c hc
        rw [h _] at this; contradiction

/-- A compliant national maximum is never below the Commission's maximum under Reg 1/2003
    Art. 23(2) for the same turnover. -/
theorem ge_commission_maximum (r : FineRegime) (h : r.compliant = true) (t : Nat) :
    Antitrust.Fines.legalMaximum .substantive (.undertaking t) ≤ r.maximum t := by
  have := compliant_sufficient r h t
  simp only [FineRegime.compliantFor, floor] at this
  simpa [Antitrust.Fines.legalMaximum, Antitrust.Fines.Kind.percent] using of_decide_eq_true this

/-- Art. 15: the fine never exceeds the national maximum. -/
theorem fine_le_maximum (r : FineRegime) (t g m c : Nat) : fine r t g m c ≤ r.maximum t :=
  Nat.min_le_right _ _

/-- Art. 14(2): compensation paid never increases the fine. -/
theorem compensation_reduces (r : FineRegime) (t g m c c' : Nat) (h : c ≤ c') :
    fine r t g m c' ≤ fine r t g m c := by
  unfold fine amountBeforeCap
  omega

/-- Art. 14(1): duration matters, the fine is monotone in duration. -/
theorem fine_mono_duration (r : FineRegime) (t g m m' c : Nat) (h : m ≤ m') :
    fine r t g m c ≤ fine r t g m' c := by
  unfold fine amountBeforeCap
  have : g * m / 12 ≤ g * m' / 12 := Nat.div_le_div_right (Nat.mul_le_mul_left g h)
  omega

/-- Art. 14(3), (4): a lawful demand always presupposes a fine for which a call for
    contributions was mandatory, even if an undertaking would independently meet a stage's
    membership criterion. -/
theorem demand_requires_contribution_call (r : FineRegime) (s : Antitrust.Fines.Stage)
    (m : Antitrust.Fines.Member) (a : Nat) (f : AssociationRecovery)
    (h : demandLawful r s m a f = true) : f.mustCallForContributions = true := by
  simp only [demandLawful, Antitrust.Fines.Recovery.stageAvailable,
    Antitrust.Fines.directPaymentAvailable, Bool.and_eq_true] at h
  simp only [AssociationRecovery.mustCallForContributions, Bool.and_eq_true]
  grind

/-- Arts. 14(4) and 15(2): neither changing stage nor splitting demands can reset the member's
    national maximum; the additional demand must also fit within the unpaid fine. -/
theorem demand_within_limits (r : FineRegime) (s : Antitrust.Fines.Stage)
    (m : Antitrust.Fines.Member) (a : Nat) (f : AssociationRecovery)
    (h : demandLawful r s m a f = true) :
    f.paid + a ≤ f.fine ∧ f.priorMemberLiability + a ≤ r.memberCap m := by
  simp only [demandLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.2.1.2, h.2.2⟩

/-- Art. 15(2): the amount of an individual demand also respects the national member maximum. -/
theorem demand_le_memberCap (r : FineRegime) (s : Antitrust.Fines.Stage)
    (m : Antitrust.Fines.Member) (a : Nat) (f : AssociationRecovery)
    (h : demandLawful r s m a f = true) : a ≤ r.memberCap m := by
  have cap := (demand_within_limits r s m a f h).2
  omega

/-- Art. 14(4), last sentence: the member proving the exemption cannot be required to pay. -/
theorem exempt_member_not_required (r : FineRegime) (s : Antitrust.Fines.Stage)
    (m : Antitrust.Fines.Member) (a : Nat) (f : AssociationRecovery) (h : m.exempt = true) :
    demandLawful r s m a f = false := by
  simp [demandLawful, Antitrust.Fines.exempt_not_required s m h]

/-- Arts. 14(3), (4) and 15(2): for the same established facts, a substantive national fine
    under a 10% regime without a fixed ceiling gives exactly the Commission's Art. 23(4)
    demand test. Each authority's deadline, prior demand and investigation are its own. -/
theorem demand_agrees_at_ten_percent (s : Antitrust.Fines.Stage) (m : Antitrust.Fines.Member)
    (a : Nat) (facts : Antitrust.Fines.Recovery) :
    demandLawful { percent := 10 } s m a { toRecovery := facts, ground := .substantive } =
      Antitrust.Fines.demandLawful s m a facts := rfl

/-- Art. 15(1), (2): a compliant national ceiling cannot bar an otherwise identical substantive
    demand that fits the Commission's 10% limit. The converse fails for a higher national cap. -/
theorem commission_demand_fits_national_regime (r : FineRegime) (compliant : r.compliant = true)
    (s : Antitrust.Fines.Stage) (m : Antitrust.Fines.Member) (a : Nat)
    (facts : Antitrust.Fines.Recovery) (h : Antitrust.Fines.demandLawful s m a facts = true) :
    demandLawful r s m a { toRecovery := facts, ground := .substantive } = true := by
  have cap : Antitrust.Fines.memberLiabilityCap m ≤ r.memberCap m :=
    ge_commission_maximum r compliant m.turnover
  simp only [Antitrust.Fines.demandLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [demandLawful, beq_self_eq_true, Bool.true_and, Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨h.1, Nat.le_trans h.2 cap⟩

/-- Art. 16 and recital 41: no periodic penalty for a past infringement. -/
theorem no_ppp_past (b : Bool) : pppAvailable b .pastInfringement = false := rfl

/-- Art. 16(2): judicial NCAs (not administrative) too must have the power for inspections and
    decisions, while information and interviews concern administrative NCAs only. -/
theorem ppp_split : pppAvailable false .decision = true ∧ pppAvailable false .information = false :=
  ⟨rfl, rfl⟩

/-- Accrued penalties grow with the time of non-compliance. -/
theorem accrued_mono (r : PPPRegime) (t n : Nat) (a c c' : Date) (h : c ≤ c') :
    accrued r t n a c ≤ accrued r t n a c' := by
  have h' : c.toDays ≤ c'.toDays := h
  unfold accrued
  exact Nat.mul_le_mul_right _ (by omega)

/-- Art. 16 "in proportion to the average daily turnover": a rate of at most 100 % never
    exceeds the average daily turnover itself. -/
theorem daily_le_turnover (r : PPPRegime) (t n : Nat) (h : r.basisPoints ≤ 10000) :
    r.daily t n ≤ averageDailyTurnover t n := by
  unfold PPPRegime.daily
  calc averageDailyTurnover t n * r.basisPoints / 10000
      ≤ averageDailyTurnover t n * 10000 / 10000 :=
        Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
    _ = averageDailyTurnover t n := Nat.mul_div_cancel _ (by decide)

/-- Art. 17(3): a coercer never obtains immunity. -/
theorem coercer_no_immunity (a : Application) (b : Bool) (f : FileState) (h : a.coercer = true) :
    immunity a b f = false := by
  simp [immunity, h]

/-- Art. 17(3), 18: a coercer can still obtain a reduction. -/
theorem coercer_may_reduce (a : Application) (h1 : a.conditions.met = true)
    (h2 : a.disclosesParticipation = true) (h3 : a.evidence = .addedValue) : reduction a = true := by
  simp [reduction, h1, h2, h3]

/-- Art. 19: without the general conditions, no leniency at all. -/
theorem conditions_necessary (a : Application) (first : Bool) (f : FileState)
    (h : a.conditions.met = false) : outcome a first f = .rejected := by
  simp [outcome, immunity, reduction, h]

/-- Art. 17(2)(c): only the first applicant can obtain immunity. -/
theorem immunity_only_first (a : Application) (f : FileState) : immunity a false f = false := by
  simp [immunity]

/-- Art. 17(2)(c)(ii): once another undertaking qualified under (i), evidence sufficient to find
    the infringement no longer earns immunity. -/
theorem no_second_immunity (a : Application) (b : Bool) (f : FileState)
    (h : f.immunityGrantedUnderI = true) (he : a.evidence = .infringementSufficient) :
    immunity a b f = false := by
  simp [immunity, immunityEvidence, h, he]

/-- Arts. 17 and 18: immunity implies eligibility for a reduction (Art. 17(4) fallback is never
    worse than rejection). -/
theorem immunity_implies_reduction (a : Application) (b : Bool) (f : FileState)
    (h : immunity a b f = true) : reduction a = true := by
  simp only [immunity, Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨h1, h2⟩, _⟩, _⟩, h5⟩ := h
  cases he : a.evidence <;> simp_all [reduction, immunityEvidence]

/-- Art. 18(3): partial immunity never makes the applicant's fine higher. -/
theorem partial_immunity (b i : Nat) (p : Bool) : applicantFine b i true ≤ applicantFine b i p := by
  cases p <;> simp [applicantFine]

/-- Art. 22(1): an application to the Commission covering exactly three Member States does not
    open the summary application route. -/
theorem three_not_enough : summaryAccepted true 3 = false := rfl

/-- Arts. 21(3) and 22(6): an application completed in time keeps the earlier date, so the
    effective time is never later than the time of completion. -/
theorem effectiveTime_le_completion (r c d : Nat) (h : r ≤ c) :
    (Filing.marker r c d).effectiveTime ≤ c := by
  simp only [Filing.effectiveTime]; split <;> omega

theorem summary_effectiveTime_le (s f d : Nat) (same : Bool) (h : s ≤ f) :
    (Filing.summary s f d same).effectiveTime ≤ f := by
  simp only [Filing.effectiveTime]; split <;> omega

/-- The rank is at least one. -/
theorem rank_pos (os : List Filing) (m : Filing) : 1 ≤ rank os m := by
  unfold rank; omega

/-- Art. 23(2): protection from criminal sanctions requires protection from non-criminal ones. -/
theorem criminal_requires_noncriminal (i : Individual) (d : Bool)
    (h : i.protectedNonCriminal = false) : i.criminal d = .mayProceed := by
  simp [Individual.criminal, h]

/-- Art. 23(1)(c): if the individual learned of their proceedings first, no protection. -/
theorem too_late_no_protection (i : Individual) (h : i.applicationFirst = false) :
    i.protectedNonCriminal = false := by
  simp [Individual.protectedNonCriminal, h]

/-- Art. 26(3): a non-final decision is never enforced as of right. -/
theorem nonfinal_not_mandatory (r : EnforcementRequest) (h : r.final = false) :
    r.duty = .mayRefuse := by
  simp [EnforcementRequest.duty, h]

/-- Art. 26(2): enforcement against an undertaking not established in the applicant State is
    never mandatory. -/
theorem not_established_discretionary (r : EnforcementRequest)
    (h : r.establishedInApplicantState = false) : r.duty ≠ .mustEnforce := by
  unfold EnforcementRequest.duty
  split
  · simp
  · simp [h]

/-- Art. 27(8): the amount transferred to the applicant authority never exceeds what was
    collected. -/
theorem settlement_le (col cost : Nat) : (settlement col cost).1 ≤ col := by
  unfold settlement; split <;> simp <;> omega

/-- Art. 29(1): proceedings of other authorities can only extend the limitation period, never
    shorten it (absent an absolute period). -/
theorem expiry_ge_base (m : LimitationMode) (n f : Nat) (ps : List Proceedings) :
    f + n ≤ LimitationRegime.expiry ⟨m, n, none⟩ f ps := by
  simp only [LimitationRegime.expiry]
  suffices ∀ (ps : List Proceedings) e, e ≤ ps.foldl (fun e p =>
      if p.start ≤ e then
        match m with
        | .suspension => e + (p.end_ - p.start)
        | .interruption => max e (p.end_ + n)
      else e) e by exact this ps _
  intro ps
  induction ps with
  | nil => intro e; simp
  | cons p ps ih =>
    intro e
    simp only [List.foldl_cons]
    refine Nat.le_trans ?_ (ih _)
    split
    · cases m <;> simp <;> omega
    · exact Nat.le_refl _

/-- Art. 29(1) third subparagraph: an absolute period caps the expiry whatever the proceedings. -/
theorem expiry_le_absolute (m : LimitationMode) (n a f : Nat) (ps : List Proceedings) :
    LimitationRegime.expiry ⟨m, n, some a⟩ f ps ≤ f + a := by
  simp only [LimitationRegime.expiry]; exact Nat.min_le_right _ _

/-- Art. 31(6): without consent, a statement can be exchanged only with an NCA where the same
    applicant applied. -/
theorem exchange_needs_application (w : Bool) : exchangeAllowed false false w = false := rfl

/-- Art. 31(4): a non-party can never use a leniency statement. -/
theorem nonparty_no_use (u : UseOfStatement) (h : u.isParty = false) : u.lawful = false := by
  simp [UseOfStatement.lawful, h]

/-- Art. 37 of 32019L0001: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art37Addressees : List String := ["Member States"]

end EuLaw.Competition.ECNPlus

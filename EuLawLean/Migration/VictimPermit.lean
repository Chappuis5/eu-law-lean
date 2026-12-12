import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2004/81/EC: residence permits for victims of trafficking who cooperate

Council Directive 2004/81/EC of 29 April 2004 on the residence permit issued to third-country
nationals who are victims of trafficking in human beings or who have been the subject of an
action to facilitate illegal immigration, who cooperate with the competent authorities,
OJ L 261, 6.8.2004, p. 19, ELI <http://data.europa.eu/eli/dir/2004/81/oj>, CELEX 32004L0081.

## Version used

The original text (32004L0081). The Directive has not been amended. No pending proposal is
modelled.

## Checked figures and rules

* Art. 3: victims of trafficking are covered, persons subject to an action to facilitate
  illegal immigration only if the Member State so decides, and minors only under the option of
  Art. 3(3), second subparagraph.
* Art. 6: the reflection period of national length, during which no expulsion order may be
  enforced (Art. 6(2)), which gives no right of residence (Art. 6(3)) and which may be ended on
  the two grounds of Art. 6(4); Art. 10(a): its extension for minors.
* Arts. 7 and 9: subsistence for those without sufficient resources, before and after the
  permit; Art. 9(2): assistance for special needs, minors only under the option of Art. 3(3).
* Art. 8: the moment of examination, the three cumulative conditions, the public policy
  reservation, the validity of at least six months and renewal while the conditions continue.
* Art. 11(1): access to work, training and education limited to the duration of the permit.
* Art. 12(2): participation in programmes as an optional condition of issue and renewal.
* Art. 13(1): non-renewal when the conditions cease or the proceedings are terminated.
* Art. 14: withdrawal at any time when the conditions cease, and its five listed cases.
* Arts. 16 to 18: first Commission report by 6 August 2008, then at least every three years;
  transposition before 6 August 2006; entry into force on the day of publication
  (6 August 2004).

## Assumptions

* The reflection period is a whole number of days fixed by national law and starts on a date
  fixed by national law (Art. 6(1), second subparagraph).
* Validity and the three-year reporting interval are computed with `addMonths`.
* Qualitative assessments (opportunity for the proceedings, intention to cooperate, severed
  relations, public policy, fraud) are Boolean inputs.

Not modelled: purpose and definitions (Arts. 1, 2), more favourable provisions (Art. 4),
information (Art. 5), the content of the treatment (Art. 7(2) to (4)), education and the
procedural duties for minors (Art. 10(b), (c)), the national rules on access to work
(Art. 11(2)), the programmes themselves (Art. 12(1)), the safeguard clause (Art. 15) and
addressees (Art. 19).
-/

namespace EuLaw.Migration.VictimPermit

open EuLaw.Time

/-! ## Dates (Arts. 16 to 18) -/

/-- Publication in OJ L 261 of 6 August 2004. -/
def published : Date := ⟨2004, 8, 6⟩

/-- Art. 18: entry into force on the day of publication (6 August 2004). -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 17: transposition before 6 August 2006 (the limit itself is too late). -/
def transpositionLimit : Date := ⟨2006, 8, 6⟩

/-- Art. 17: national measures in force on `d` are in time. -/
def transposedInTime (d : Date) : Bool := decide (d < transpositionLimit)

/-- Art. 16(1): the first Commission report, no later than 6 August 2008. -/
def firstReportDue : Date := ⟨2008, 8, 6⟩

/-- Art. 16(2): after a report on `previous`, the next one is due at the latest three years
    later. -/
def nextReportLatest (previous : Date) : Date := previous.addMonths 36

/-! ## National choices -/

/-- The options the Directive leaves to the Member States. -/
structure NationalLaw where
  /-- Art. 3(2): the Directive is applied to persons subject to an action to facilitate illegal
      immigration. -/
  coversSmuggled : Bool := false
  /-- Art. 3(3), second subparagraph: the Directive is applied to minors. -/
  coversMinors : Bool := false
  /-- Art. 6(1): length of the reflection period, in days. -/
  reflectionDays : Nat
  /-- Art. 10(a): extra days of reflection for a minor where in the child's best interest. -/
  minorExtraDays : Nat := 0
  /-- Art. 8(3): validity of a permit, in months. -/
  permitMonths : Nat
  /-- Art. 12(2): issue and renewal depend on participation in a programme or scheme. -/
  programmeCondition : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 6(1), 8(3) and 10(a): a reflection period is granted, permits last at least six
    months, and the extension for minors is used only where minors are covered. -/
def NationalLaw.compliant (l : NationalLaw) : Bool :=
  decide (0 < l.reflectionDays) && decide (6 ≤ l.permitMonths) &&
  (l.coversMinors || decide (l.minorExtraDays = 0))

/-! ## Scope (Art. 3) -/

/-- The situation that brings a person within the Directive. -/
inductive Situation where
  /-- Art. 3(1): a victim, present or past, of trafficking in human beings. -/
  | traffickingVictim
  /-- Art. 3(2): the subject of an action to facilitate illegal immigration. -/
  | smuggled
  deriving DecidableEq, Repr

/-- Art. 3: the Directive applies to the person, whatever the legality of the entry. -/
def inScope (l : NationalLaw) (s : Situation) (adult : Bool) : Bool :=
  (match s with
   | .traffickingVictim => true
   | .smuggled => l.coversSmuggled) &&
  (adult || l.coversMinors)

/-- Art. 3(1): every adult victim of trafficking is covered, whatever the national choices. -/
theorem adult_victim_covered (l : NationalLaw) : inScope l .traffickingVictim true = true := rfl

/-! ## Reflection period (Art. 6) -/

/-- Arts. 6(1) and 10(a): the length of the reflection period. -/
def reflectionLength (l : NationalLaw) (adult : Bool) : Nat :=
  if adult then l.reflectionDays else l.reflectionDays + l.minorExtraDays

/-- Art. 6(1): the last day of the reflection period starting on `start`. -/
def reflectionEnd (l : NationalLaw) (adult : Bool) (start : Date) : Date :=
  start.addDays (reflectionLength l adult - 1)

/-- Art. 6(4): the grounds on which the reflection period may be ended early. -/
inductive TerminationGround where
  /-- Contact with the perpetrators renewed actively, voluntarily and on the person's own
      initiative. -/
  | renewedContact
  /-- Public policy and the protection of national security. -/
  | publicPolicy
  deriving DecidableEq, Repr

/-- Art. 6(1) and (4): the reflection period is running on `d`, unless it was ended on
    `terminated` on a ground of Art. 6(4). -/
def inReflection (l : NationalLaw) (adult : Bool) (start d : Date)
    (terminated : Option (Date × TerminationGround) := none) : Bool :=
  decide (start ≤ d) && decide (d ≤ reflectionEnd l adult start) &&
  (terminated.all fun t => decide (d < t.1))

/-- Art. 6(2): an expulsion order may be enforced only outside the reflection period and once
    the decision of the competent authorities is no longer awaited. -/
def expulsionEnforceable (reflecting awaitingDecision : Bool) : Bool :=
  !reflecting && !awaitingDecision

/-- Art. 6(3): the reflection period never creates a right of residence under the
    Directive. -/
def reflectionGivesResidence : Bool := false

/-- Art. 6(2): no expulsion is enforced during the reflection period. -/
theorem no_expulsion_in_reflection (a : Bool) : expulsionEnforceable true a = false := rfl

/-! ## Treatment (Arts. 7, 9 and 10) -/

/-- Arts. 7(1) and 9(1): subsistence and emergency medical treatment are due to persons in
    scope without sufficient resources, before and after the permit. -/
def subsistenceDue (inScope sufficientResources : Bool) : Bool := inScope && !sufficientResources

/-- Art. 9(2): groups with special needs who receive necessary medical or other assistance. -/
inductive SpecialNeed where
  /-- Pregnant women. -/
  | pregnant
  /-- The disabled. -/
  | disabled
  /-- Victims of sexual violence or other forms of violence. -/
  | violenceVictim
  /-- Minors. -/
  | minor
  deriving DecidableEq, Repr

/-- Art. 9(2): a permit holder without sufficient resources receives the assistance; minors
    only where the Member State uses the option of Art. 3(3). -/
def assistanceDue (l : NationalLaw) (sufficientResources : Bool) (n : SpecialNeed) : Bool :=
  !sufficientResources && (n != .minor || l.coversMinors)

/-! ## Issue, renewal and withdrawal (Arts. 8, 12, 13 and 14) -/

/-- Art. 8(1): the facts assessed for the permit. -/
structure Assessment where
  /-- Art. 8(1)(a): prolonging the stay is useful for the investigations or proceedings. -/
  usefulForProceedings : Bool
  /-- Art. 8(1)(b): a clear intention to cooperate has been shown. -/
  intentionToCooperate : Bool
  /-- Art. 8(1)(c): all relations with the suspects are severed. -/
  relationsSevered : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1): the conditions are examined after the reflection period, or earlier once the
    intention to cooperate is shown. -/
def examinationOpen (reflectionOver : Bool) (a : Assessment) : Bool :=
  reflectionOver || a.intentionToCooperate

/-- Art. 8(2): the three conditions are cumulative. -/
def conditionsMet (a : Assessment) : Bool :=
  a.usefulForProceedings && a.intentionToCooperate && a.relationsSevered

/-- Arts. 8(2) and 12(2): the permit may be issued; public policy may still prevent it. -/
def mayIssue (l : NationalLaw) (a : Assessment) (publicPolicyBar inProgramme : Bool) : Bool :=
  conditionsMet a && !publicPolicyBar && (!l.programmeCondition || inProgramme)

/-- Art. 8(2): without severed relations there is no permit. -/
theorem no_permit_without_severing (l : NationalLaw) (a : Assessment) (p q : Bool)
    (h : a.relationsSevered = false) : mayIssue l a p q = false := by
  simp [mayIssue, conditionsMet, h]

/-- Art. 8(3): the expiry of a permit issued on `issued`. -/
def permitExpiry (l : NationalLaw) (issued : Date) : Date := issued.addMonths l.permitMonths

/-- Art. 8(3): a permit expiring on `expiry` respects the minimum validity of six months. -/
def validityOk (issued expiry : Date) : Bool := decide (issued.addMonths 6 ≤ expiry)

/-- Art. 11(1): access to work, vocational training and education ends with the permit. -/
def accessAllowed (expiry d : Date) : Bool := decide (d ≤ expiry)

/-- Arts. 8(3), 12(2) and 13(1): the permit is renewed while the conditions continue, unless the
    proceedings have been terminated. -/
def renewed (l : NationalLaw) (a : Assessment) (publicPolicyBar proceedingsTerminated
    inProgramme : Bool) : Bool :=
  mayIssue l a publicPolicyBar inProgramme && !proceedingsTerminated

/-- Art. 13(1): no renewal once the proceedings have been terminated. -/
theorem terminated_not_renewed (l : NationalLaw) (a : Assessment) (p q : Bool) :
    renewed l a p true q = false := by
  simp [renewed]

/-- Art. 14: the grounds for withdrawal. -/
inductive WithdrawalGround where
  /-- First sentence: the conditions for issue are no longer satisfied. -/
  | conditionsCeased
  /-- Point (a): contacts with the suspects renewed actively, voluntarily and on the holder's own
      initiative. -/
  | renewedContact
  /-- Point (b): fraudulent cooperation or fraudulent or wrongful complaint. -/
  | fraud
  /-- Point (c): public policy and the protection of national security. -/
  | publicPolicy
  /-- Point (d): the victim ceases to cooperate. -/
  | ceasedCooperation
  /-- Point (e): the competent authorities discontinue the proceedings. -/
  | proceedingsDiscontinued
  deriving DecidableEq, Repr

/-- Art. 14: the permit may be withdrawn at any time when at least one ground applies. -/
def mayWithdraw (grounds : List WithdrawalGround) : Bool := !grounds.isEmpty

/-- Art. 19 of 32004L0081: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art19Addressees : List String := ["Member States"]

end EuLaw.Migration.VictimPermit

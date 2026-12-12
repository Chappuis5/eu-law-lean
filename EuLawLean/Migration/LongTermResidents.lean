import EuLawLean.Time.Reg1182_71

/-!
# Directive 2003/109/EC: long-term resident third-country nationals

Council Directive 2003/109/EC of 25 November 2003 concerning the status of third-country
nationals who are long-term residents (OJ L 16, 23.1.2004, p. 44),
ELI: http://data.europa.eu/eli/dir/2003/109/oj.

Source: consolidated version 02003L0109-20260612 (CELLAR), which includes
* Directive 2011/51/EU (M1): extension of the scope to beneficiaries of international
  protection (Arts. 2(f), 3(2)(c), (d), 4(1a), 8(4) to (6), 9(3a), 12(3a) to (3c), 19a,
  22(3a));
* Regulation (EU) 2024/1347 (M2), Art. 40: a new third subparagraph of Art. 4(2) (the whole
  period between the application for international protection and the grant of the residence
  permit counts) and a new Art. 4(3a) (irregular stay in another Member State), to be transposed
  by 12 June 2026 (Art. 26, first paragraph). Regulation 2024/1347 applies from 1 July 2026
  under its Art. 42 as published in the OJ; the consolidated header also lists a corrigendum to
  2024/1347 (C1, OJ L of 25.11.2025), which was not read in this run and leaves no marker in
  the consolidated text of the Directive.

Status of the recast: the Commission proposal for a recast, COM(2022) 650, appears in CELLAR
only as a work that "proposes to amend" 32003L0109. On 11 December 2026 CELLAR lists only
Directive 2011/51/EU and Regulation 2024/1347 as amending acts, no repealing act, and records
the Directive as in force (end of validity 9999-12-31). No adopted recast was found, so the
recast is not modelled.

## Contents

* Art. 3: scope and exclusions (`Basis`, `inScope`).
* Art. 4: five years of legal and continuous residence; half of study periods; the period of
  an application for international protection that was granted; absences (`continuityOk`);
  Art. 4(1a) and 4(3a).
* Art. 5: resources, sickness insurance, integration conditions. Art. 6: public policy.
* Art. 7: decision within six months; grant when the conditions are met (`entitled`).
* Art. 8: permit valid for at least five years; remark on international protection deadlines.
* Art. 9: loss of status (12 consecutive months outside the Union, six years outside the
  granting Member State, fraud, expulsion, optional grounds). Art. 9(6): expiry of the permit
  is never a ground of loss, so `lostBy` does not look at the permit.
* Art. 11: equal treatment and the restrictions allowed. Art. 12: expulsion.
* Art. 13: more favourable national permits confer no Chapter III rights.
* Arts. 14 to 23: residence in a second Member State (application within three months of
  entry, decision within four months, extension by three months at most, family members, public
  policy and public health, labour market restriction, withdrawal, acquisition of status
  there).
* Arts. 26 and 27: transposition dates and entry into force.

## Assumptions

* Days. Dates are `EuLaw.Time.Date`; durations are counted in days. A residence period
  (`Spell`) runs from `start` (included) to `stop` (excluded). An absence runs from its first
  day away to `returnDay`, the first day back.
* Five years. Art. 4(1) asks for five years "immediately prior" to the application. As half of
  study periods count, the calendar period relied on may be longer: the model requires the
  credited days of an unbroken chain of spells ending on the application date to reach the
  number of days in the five calendar years before the application (`requiredDays`).
* Study. "Only half ... may be taken into account" is a cap: the model credits exactly half,
  rounded down to a whole day. Because halved days are compared with a calendar window, a
  history that is five years in law can fall one day short when the windows contain different
  numbers of leap days: four years of study and three of work up to 1 September 2028 give
  1826 credited days against 1827 required (see the tests).
* Art. 3(2)(b) to (f) periods. Art. 4(2) excludes periods under Art. 3(2)(e) and (f) and is
  silent on temporary protection, other national protection and pending applications for
  international protection that were not granted; the model credits none of them. A pending
  application that led to international protection is credited in full (Art. 4(2), third
  subparagraph, as amended by Regulation 2024/1347).
* Which rule for international protection. Regulation 2024/1347 has no transitional rule for
  Art. 4(2). The model applies the new rule to applications for long-term resident status
  lodged on or after 12 June 2026 (the transposition date in Art. 26) and the 2011 rule ("at
  least half ... or the whole of that period if it exceeds 18 months", consolidated version
  02003L0109-20110520, no longer in force) to earlier ones (`ipRuleOn`).
* Absences, first subparagraph of Art. 4(3). "Shorter than six consecutive months": back
  before the same date six months after the first day away. "Ten months in total": 305 days
  (ten twelfths of 365.25 days, rounded up, the reading most favourable to the applicant, as
  `Citizenship/Continuity.lean` does for six months). The general theorems take the day cap as
  a parameter. The caller lists the absences during the period relied on; their days are
  counted within the window from the first spell to the application.
* Absences, second and third subparagraphs. A Member State that accepts longer absences for
  specific or exceptional reasons does so only for absences that are not shorter than six
  months; such an absence does not interrupt continuity and is not counted (its days are
  deducted from the credit) unless it is a secondment and the Member State counts secondments.
  Under this reading, shortening an exceptional absence can bring it back into the ten-month
  tally and so break continuity (`continuityOk_not_monotone_with_option`); monotonicity holds
  without the option (`continuityOk_mono_strict`).
* Art. 4(3a): applied, like the new third subparagraph of Art. 4(2), to applications lodged
  on or after 12 June 2026. The legal stay before the date the beneficiary was found in another Member State
  without a right to stay is not counted (spells are clipped at that date) unless the Member
  State applies the derogation of the second subparagraph.
* Art. 9(1)(c): "absence ... for a period of 12 consecutive months" is reached when the person
  is still away on the date 12 months after the first day away (unlike Art. 16(4) of Directive
  2004/38, which needs a period "exceeding" two years). Art. 9(4): "six years of absence" is
  read as six consecutive years away from the granting Member State.

Compare Directive 2004/38 (`EuLawLean/Citizenship/Continuity.lean`): Union citizens may be away
up to six months every year (30 months over five years); long-term residents only ten months
in total over the five years.
-/

namespace EuLaw.Migration.LongTermResidents

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 3: scope -/

/-- The ground of a period of residence, Art. 3(1) and (2). -/
inductive Basis where
  /-- Employment, self-employment, family or another ground not excluded by Art. 3(2). -/
  | ordinary
  /-- Art. 3(2)(a): studies or vocational training. -/
  | study
  /-- Art. 3(2)(b): temporary protection, granted or applied for. -/
  | temporaryProtection
  /-- Art. 3(2)(c): a form of protection other than international protection, granted or
      applied for. -/
  | otherProtection
  /-- Art. 3(2)(d): applicant for international protection, no final decision yet. -/
  | ipApplicant
  /-- Beneficiary of international protection (Art. 2(f), inserted by Directive 2011/51). -/
  | internationalProtection
  /-- Art. 3(2)(e): temporary grounds (au pair, seasonal worker, posted worker, cross-border
      service provider) or a formally limited residence permit. -/
  | temporaryGrounds
  /-- Art. 3(2)(f): status under the Vienna Conventions (diplomatic, consular, special
      missions, representation to international organisations). -/
  | diplomatic
  deriving DecidableEq, Repr

/-- Art. 3(2): the grounds excluded from the scope of the Directive. -/
def Basis.excluded : Basis → Bool
  | .ordinary | .internationalProtection => false
  | _ => true

/-- Art. 3(1) and (2): the Directive applies to a third-country national residing legally on a
    ground not excluded by Art. 3(2). -/
def inScope (legal : Bool) (b : Basis) : Bool := legal && !b.excluded

/-! ## Art. 4(2): periods taken into account -/

/-- A period of residence in the Member State on one ground, from `start` (included) to `stop`
    (excluded). For `ipApplicant`, `ipGranted` says whether that application led to the grant of
    international protection, `stop` being the date of grant of the residence permit (Art. 4(2),
    third subparagraph). -/
structure Spell where
  start : Date
  stop : Date
  basis : Basis
  ipGranted : Bool := false
  deriving DecidableEq, Repr

/-- Helper (Art. 4(1)): number of days of a spell. -/
def Spell.days (s : Spell) : Nat := s.stop.toDays - s.start.toDays

/-- Art. 4(2), third subparagraph: the rule for the period of a granted application for
    international protection. -/
inductive IPRule where
  /-- Wording of Directive 2011/51, no longer in force: at least half, or the whole if the
      period exceeds 18 months. -/
  | halfOr18Months
  /-- Wording of Regulation 2024/1347, Art. 40(1): the whole period. -/
  | whole
  deriving DecidableEq, Repr

/-- Art. 26 as amended by Regulation 2024/1347: the new Art. 4(2), third subparagraph, is to be
    transposed by 12 June 2026. -/
def ipAmendmentDate : Date := ⟨2026, 6, 12⟩

/-- Art. 4(2), third subparagraph: the rule applied to an application for long-term resident
    status lodged on `d` (see the assumptions). -/
def ipRuleOn (d : Date) : IPRule := if ipAmendmentDate ≤ d then .whole else .halfOr18Months

/-- Art. 4(2): days of a spell taken into account for the five years. Ordinary residence and
    international protection in full, study or vocational training by half (second
    subparagraph), a granted application for international protection under `r` (third
    subparagraph), and nothing for the grounds of Art. 3(2)(b) to (f) (first subparagraph and
    assumptions). -/
def Spell.credit (r : IPRule) (s : Spell) : Nat :=
  match s.basis with
  | .ordinary | .internationalProtection => s.days
  | .study => s.days / 2
  | .ipApplicant =>
    if s.ipGranted then
      match r with
      | .whole => s.days
      | .halfOr18Months =>
        if (s.start.addMonths 18).toDays < s.stop.toDays then s.days else s.days / 2
    else 0
  | _ => 0

/-! ## Art. 4(3): absences -/

/-- Art. 4(3): the reason of an absence from the Member State. -/
inductive AbsenceReason where
  /-- An absence under the first subparagraph. -/
  | ordinary
  /-- Art. 4(3), second subparagraph: specific or exceptional reasons of a temporary nature. -/
  | exceptional
  /-- Art. 4(3), third subparagraph: secondment for employment, including cross-border
      services. -/
  | secondment
  deriving DecidableEq, Repr

/-- A period away from the Member State (Arts. 4(3), 9(1)(c) and 9(4)): `firstDay` is the first
    day away, `returnDay` the first day back. `outsideEU` says that the person was outside the
    territory of the Union throughout (Art. 9(1)(c)). -/
structure Absence where
  firstDay : Date
  returnDay : Date
  reason : AbsenceReason := .ordinary
  outsideEU : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(3), first subparagraph: the absence is shorter than six consecutive months. -/
def Absence.short (a : Absence) : Bool :=
  decide (a.returnDay.toDays < (a.firstDay.addMonths 6).toDays)

/-- Helper (Art. 4(3)): days away within the day numbers `[lo, hi)`. -/
def Absence.overlap (a : Absence) (lo hi : Nat) : Nat :=
  min a.returnDay.toDays hi - max a.firstDay.toDays lo

/-- Art. 4(3), first subparagraph: total days of absence within the period `[lo, hi)`. -/
def totalAbsence (abs : List Absence) (lo hi : Nat) : Nat :=
  (abs.map (fun a => a.overlap lo hi)).sum

/-- Art. 4(3), first subparagraph: "10 months" in days (see the assumptions). -/
def tenMonthsDays : Nat := 305

/-- Art. 4(3), first subparagraph, with the total cap `cap` in days: every absence is shorter
    than six consecutive months and the total does not exceed the cap. -/
def firstSubparaOk (cap : Nat) (abs : List Absence) (lo hi : Nat) : Bool :=
  abs.all (fun a => a.short) && decide (totalAbsence abs lo hi ≤ cap)

/-- Options a Member State may take under Arts. 4(3), 4(3a) and 5(2). -/
structure Options where
  /-- Art. 4(3), second subparagraph: longer absences for specific or exceptional reasons do
      not interrupt. -/
  acceptsLonger : Bool := false
  /-- Art. 4(3), third subparagraph: such absences for secondment are counted. -/
  countsSecondment : Bool := false
  /-- Art. 4(3a), second subparagraph: an irregular stay in another Member State beyond the
      beneficiary's control does not interrupt the calculation. -/
  irregularStayDerogation : Bool := false
  /-- Art. 5(2): integration conditions are required. -/
  requiresIntegration : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(3), second subparagraph: the absence is accepted by the Member State as a longer
    absence for specific or exceptional reasons (see the assumptions). -/
def Absence.exempt (o : Options) (a : Absence) : Bool :=
  o.acceptsLonger && a.reason != .ordinary && !a.short

/-- Art. 4(3): absences do not interrupt the period: the absences not accepted under the second
    subparagraph satisfy the first subparagraph with the cap `cap`. -/
def continuityOk (o : Options) (cap : Nat) (abs : List Absence) (lo hi : Nat) : Bool :=
  firstSubparaOk cap (abs.filter (fun a => !a.exempt o)) lo hi

/-- Art. 4(3), second and third subparagraphs: days of accepted longer absences, deducted from
    the credit unless they are secondments counted by the Member State. -/
def deductedDays (o : Options) (abs : List Absence) (lo hi : Nat) : Nat :=
  totalAbsence (abs.filter (fun a => a.exempt o && !(a.reason == .secondment && o.countsSecondment)))
    lo hi

/-! ## Art. 4(1): five years -/

/-- Helper (Art. 4(1)): the same day `n` months earlier (the last day of the month if it is
    shorter). -/
def monthsBefore (d : Date) (n : Nat) : Date :=
  let idx := d.year * 12 + (d.month - 1) - n
  ⟨idx / 12, idx % 12 + 1, min d.day (daysInMonth (idx / 12) (idx % 12 + 1))⟩

/-- Art. 4(1): number of days of the five years immediately prior to the application. -/
def requiredDays (app : Date) : Nat := app.toDays - (monthsBefore app 60).toDays

/-- Helper (Art. 4(1)): the spells follow each other without gap from day `cur` and the last
    one ends on day `app`. -/
def chainFrom : Nat → List Spell → Nat → Bool
  | cur, [], app => cur == app
  | cur, s :: t, app => s.start.toDays == cur && chainFrom s.stop.toDays t app

/-- Art. 4(1): the residence relied on is an unbroken chain of spells ending on the day of the
    application ("immediately prior"). -/
def chained (spells : List Spell) (app : Date) : Bool :=
  match spells with
  | [] => false
  | s :: _ => chainFrom s.start.toDays spells app.toDays

/-- An application for long-term resident status (Arts. 4 and 7(1)). -/
structure Application where
  /-- The date on which the application is lodged (Art. 7(1)). -/
  date : Date
  /-- The residence relied on, oldest first (Art. 4(1)). -/
  spells : List Spell
  /-- The absences during that residence (Art. 4(3)). -/
  absences : List Absence := []
  /-- Art. 4(3a): the latest date the beneficiary of international protection was found in
      another Member State without a right to stay or reside there. -/
  irregularStayElsewhere : Option Date := none
  /-- Art. 4(1a): the status is sought on the basis of international protection that was
      revoked, ended or not renewed. -/
  ipRevoked : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(3a): the date from which legal stay is counted, if the first subparagraph applies. -/
def Application.cut (o : Options) (a : Application) : Option Date :=
  if o.irregularStayDerogation || !decide (ipAmendmentDate ≤ a.date) then none
  else a.irregularStayElsewhere

/-- Art. 4(3a): a spell clipped so as to start no earlier than `c`. -/
def Spell.clip (c : Option Date) (s : Spell) : Spell :=
  match c with
  | some d => if s.start.toDays < d.toDays then { s with start := d } else s
  | none => s

/-- Helper (Art. 4(3)): first day number of the period relied on. -/
def Application.windowStart (o : Options) (a : Application) : Nat :=
  let first := match a.spells with
    | [] => a.date.toDays
    | s :: _ => s.start.toDays
  match a.cut o with
  | some d => max first d.toDays
  | none => first

/-- Art. 4(1) to (3a): days credited for the five years. -/
def Application.credit (o : Options) (a : Application) : Nat :=
  (a.spells.map (fun s => (s.clip (a.cut o)).credit (ipRuleOn a.date))).sum -
    deductedDays o a.absences (a.windowStart o) a.date.toDays

/-- Art. 4: the duration condition: an unbroken chain of legal residence up to the application,
    absences within Art. 4(3), and credited days of at least five years. -/
def durationMet (o : Options) (a : Application) : Bool :=
  chained a.spells a.date &&
    continuityOk o tenMonthsDays a.absences (a.windowStart o) a.date.toDays &&
    decide (requiredDays a.date ≤ a.credit o)

/-! ## Arts. 5 to 7: conditions and decision -/

/-- Art. 5: the evidence furnished by the applicant. -/
structure Conditions where
  /-- Art. 5(1)(a): stable and regular resources, for the applicant and dependent family
      members, without recourse to social assistance. -/
  stableResources : Bool
  /-- Art. 5(1)(b): sickness insurance for all risks normally covered for nationals. -/
  sicknessInsurance : Bool
  /-- Art. 5(2): compliance with integration conditions, where required. -/
  integration : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5: the conditions are met. -/
def art5Met (o : Options) (c : Conditions) : Bool :=
  c.stableResources && c.sicknessInsurance && (!o.requiresIntegration || c.integration)

/-- Arts. 6, 12, 17: grounds a Member State may invoke. -/
inductive Ground where
  | publicPolicy
  | publicSecurity
  /-- Arts. 6(2), 12(2), 17(2): economic considerations are never a valid ground. -/
  | economic
  deriving DecidableEq, Repr

/-- Arts. 6(2) and 17(2): a refusal may rest on public policy or public security, never on
    economic considerations. -/
def Ground.valid : Ground → Bool
  | .publicPolicy | .publicSecurity => true
  | .economic => false

/-- Art. 3(1) and (2), via Art. 7(3): the current ground of residence is the ground of the last
    spell. -/
def Application.currentBasis (a : Application) : Option Basis :=
  a.spells.getLast?.map (fun s => s.basis)

/-- Art. 7(3): the Member State shall grant long-term resident status: the applicant is in the
    scope of Art. 3, meets Arts. 4 and 5, Art. 4(1a) does not bar the grant and the Member State
    does not refuse on a valid ground under Art. 6 (`refusal`). -/
def entitled (o : Options) (a : Application) (c : Conditions) (refusal : Option Ground := none) :
    Bool :=
  match a.currentBasis with
  | none => false
  | some b =>
    inScope true b && !(b == .internationalProtection && a.ipRevoked) && durationMet o a &&
      art5Met o c && !(refusal.map Ground.valid == some true)

/-- Art. 7(2): the last day for notifying the decision: six months from the application,
    computed under Regulation 1182/71. The limit may be extended in exceptional circumstances
    linked to the complexity of the examination (no maximum is set). -/
def decisionDeadline (hol : List Date) (app : Date) : Date :=
  periodEndDate hol app (.months 6)

/-! ## Art. 8: the permit -/

/-- Art. 8(2): the long-term resident's permit is valid for at least five years. -/
def permitValidityOk (issue expiry : Date) : Bool :=
  decide ((issue.addMonths 60).toDays ≤ expiry.toDays)

/-- Arts. 8(5) and 12(3a): the Member State named in the international protection remark replies
    within one month of the request. -/
def remarkReplyDeadline (hol : List Date) (request : Date) : Date :=
  periodEndDate hol request (.months 1)

/-- Arts. 8(6) and 19a(3): the remark (or the permit) is amended within three months of the
    transfer of responsibility or of the request. -/
def remarkAmendDeadline (hol : List Date) (event : Date) : Date :=
  periodEndDate hol event (.months 3)

/-! ## Art. 9: withdrawal and loss -/

/-- Art. 9(1)(c), 9(4): the absence `a` has lasted `n` months by date `d`. -/
def Absence.reached (a : Absence) (n : Nat) (d : Date) : Bool :=
  decide ((a.firstDay.addMonths n).toDays ≤ min a.returnDay.toDays d.toDays)

/-- Facts relevant to the loss of status (Art. 9). -/
structure LossFacts where
  /-- Art. 9(1)(a): fraudulent acquisition detected. -/
  fraud : Bool := false
  /-- Art. 9(1)(b): expulsion measure under Art. 12. -/
  expelled : Bool := false
  /-- Arts. 9(1)(c) and 9(4): absences from the granting Member State. -/
  absences : List Absence := []
  /-- Art. 9(4), first subparagraph: status granted in another Member State under Art. 23. -/
  statusInSecondMS : Bool := false
  /-- Art. 9(3): a threat to public policy not justifying expulsion. -/
  publicPolicyThreat : Bool := false
  /-- Art. 9(3a): international protection, on whose basis the status was obtained, revoked,
      ended or not renewed. -/
  ipRevoked : Bool := false
  deriving DecidableEq, Repr

/-- Options of the Member State under Art. 9. -/
structure LossOptions where
  /-- Art. 9(2): absence from the Union tolerated, in months (at least 12). -/
  euAbsenceMonths : Nat := 12
  /-- Art. 9(4), third subparagraph: absence from the Member State tolerated, in years (at least
      6). -/
  msAbsenceYears : Nat := 6
  /-- Art. 9(3): loss for a threat to public policy. -/
  publicPolicyLoss : Bool := false
  /-- Art. 9(3a): withdrawal when international protection ends. -/
  ipWithdrawal : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1), (3), (3a) and (4): the status is lost by date `d`. The Member State options
    can only lengthen the tolerated absences (`max`). Art. 9(6): the expiry of the permit is not a
    ground. -/
def lostBy (o : LossOptions) (f : LossFacts) (d : Date) : Bool :=
  f.fraud || f.expelled || f.statusInSecondMS ||
    f.absences.any (fun a => a.outsideEU && a.reached (max 12 o.euAbsenceMonths) d) ||
    f.absences.any (fun a => a.reached (12 * max 6 o.msAbsenceYears) d) ||
    (o.publicPolicyLoss && f.publicPolicyThreat) || (o.ipWithdrawal && f.ipRevoked)

/-! ## Art. 11: equal treatment -/

/-- Art. 11(1): areas of equal treatment with nationals. -/
inductive Area where
  /-- Art. 11(1)(a). -/
  | employment
  /-- Art. 11(1)(b). -/
  | education
  /-- Art. 11(1)(c). -/
  | diplomas
  /-- Art. 11(1)(d): social security, social assistance and social protection. -/
  | social
  /-- Art. 11(1)(e). -/
  | taxBenefits
  /-- Art. 11(1)(f): goods and services, and housing procedures. -/
  | goodsServicesHousing
  /-- Art. 11(1)(g). -/
  | association
  /-- Art. 11(1)(h): free access to the entire territory of the Member State. -/
  | territory
  deriving DecidableEq, Repr

/-- Art. 11(2) to (4): restrictions of equal treatment a Member State may apply. -/
inductive Restriction where
  /-- Art. 11(2): residence of the person (or the family member) in the Member State. -/
  | residenceRequirement
  /-- Art. 11(3)(a): activities reserved to nationals, EU or EEA citizens. -/
  | reservedToNationals
  /-- Art. 11(3)(b): language proficiency, educational prerequisites for university. -/
  | languageProficiency
  /-- Art. 11(4): social assistance and social protection limited to core benefits. -/
  | coreBenefitsOnly
  deriving DecidableEq, Repr

/-- Art. 11(2) to (4): whether the restriction is allowed in the area. -/
def restrictionAllowed : Area → Restriction → Bool
  | .education, .residenceRequirement | .social, .residenceRequirement
  | .taxBenefits, .residenceRequirement | .goodsServicesHousing, .residenceRequirement
  | .association, .residenceRequirement => true
  | .employment, .reservedToNationals => true
  | .education, .languageProficiency => true
  | .social, .coreBenefitsOnly => true
  | _, _ => false

/-! ## Arts. 12 and 13 -/

/-- Art. 12(1) and (2): expulsion only for an actual and sufficiently serious threat to public
    policy or public security, never on economic grounds. -/
def expulsionAllowed (g : Ground) (actualAndSeriousThreat : Bool) : Bool :=
  g.valid && actualAndSeriousThreat

/-- Art. 12(3b) and (3c): where the permit carries the international protection remark and the
    person is still a beneficiary in the Member State named, the person is expelled to that Member
    State, unless Art. 21(2) of the Qualification Directive allows removal elsewhere. -/
def expulsionToOtherCountryAllowed (stillBeneficiary art21_2 : Bool) : Bool :=
  !stillBeneficiary || art21_2

/-- Art. 13: a more favourable national permanent permit does not confer the right of residence
    in other Member States under Chapter III; only the long-term resident status of Art. 7
    does. -/
def chapterIIIRights (euStatus _nationalPermit : Bool) : Bool := euStatus

/-! ## Chapter III: residence in a second Member State -/

/-- Art. 14(2): grounds of residence in a second Member State. -/
inductive Purpose where
  /-- Art. 14(2)(a). -/
  | economic
  /-- Art. 14(2)(b). -/
  | study
  /-- Art. 14(2)(c). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 14(5): how the long-term resident goes to the second Member State. -/
inductive Mode where
  | normal
  /-- Art. 14(5)(a): posted worker. -/
  | posted
  /-- Art. 14(5)(b): cross-border service provider. -/
  | crossBorderProvider
  deriving DecidableEq, Repr

/-- Arts. 13, 14(1) and 14(5): Chapter III applies to a holder of the EU status residing for
    more than three months, other than as a posted worker or cross-border service provider. -/
def chapterIIIApplies (euStatus : Bool) (m : Mode) : Bool := euStatus && m == .normal

/-- Art. 15(1): the last day to apply for a residence permit in the second Member State: three
    months after entry. -/
def secondMSApplicationDeadline (hol : List Date) (entry : Date) : Date :=
  periodEndDate hol entry (.months 3)

/-- Art. 15(1): the application is in time (Member States may accept it before entry, while the
    person still resides in the first Member State). -/
def secondMSApplicationTimely (hol : List Date) (entry app : Date) : Bool :=
  decide (app.toDays ≤ (secondMSApplicationDeadline hol entry).toDays)

/-- Art. 15(3): integration measures may be required in the second Member State only if the
    person was not already required to comply with integration conditions under Art. 5(2)
    (language courses remain possible). -/
def integrationMeasuresAllowed (requiredUnderArt5_2 : Bool) : Bool := !requiredUnderArt5_2

/-- Art. 15(2) and (4): conditions the second Member State may require. -/
structure SecondMSConditions where
  /-- Art. 15(2)(a). -/
  stableResources : Bool
  /-- Art. 15(2)(b). -/
  sicknessInsurance : Bool
  /-- Art. 15(4)(a) and (b): employment contract, funds, or enrolment. -/
  purposeEvidence : Bool := true
  deriving DecidableEq, Repr

/-- Art. 16: outcome for a family member. -/
inductive FamilyOutcome where
  /-- Art. 16(1): authorised to accompany or join. -/
  | mustAuthorise
  /-- Art. 16(2): may be authorised. -/
  | mayAuthorise
  /-- Art. 16(5): Directive 2003/86 applies. -/
  | familyReunification
  deriving DecidableEq, Repr

/-- Art. 16(1), (2) and (5): the family member's position, given whether the family was
    constituted in the first Member State and whether the person is a family member under Art.
    4(1) of Directive 2003/86. -/
def familyOutcome (constitutedInFirstMS coreFamily : Bool) : FamilyOutcome :=
  if !constitutedInFirstMS then .familyReunification
  else if coreFamily then .mustAuthorise else .mayAuthorise

/-- Art. 18(1) to (3): public health may justify refusal only for a qualifying disease (Art.
    18(2)), and a disease contracted after the first permit in the second Member State never
    justifies a refusal to renew or an expulsion. -/
def healthRefusalAllowed (qualifyingDisease contractedAfterFirstPermit : Bool) : Bool :=
  qualifyingDisease && !contractedAfterFirstPermit

/-- Art. 19(1): months for processing the application in the second Member State: four,
    extended by at most three if the evidence is incomplete or the case is complex. -/
def secondMSDecisionMonths (extension : Nat) (incompleteOrComplex : Bool) : Nat :=
  4 + if incompleteOrComplex then min extension 3 else 0

/-- Art. 19(1): the last day for processing the application. -/
def secondMSDecisionDeadline (hol : List Date) (app : Date) (extension : Nat)
    (incompleteOrComplex : Bool) : Date :=
  periodEndDate hol app (.months (secondMSDecisionMonths extension incompleteOrComplex))

/-- Art. 19(2): the second Member State issues a renewable residence permit if Arts. 14 to 16
    are met and no ground under Arts. 17 and 18 is invoked. -/
def secondMSPermit (applies : Bool) (c : SecondMSConditions)
    (refusal : Option Ground) (healthRefusal : Bool) : Bool :=
  applies && c.stableResources && c.sicknessInsurance && c.purposeEvidence &&
    !(refusal.map Ground.valid == some true) && !healthRefusal

/-- Art. 21(1): once the residence permit of Art. 19 is received, the long-term resident enjoys
    equal treatment in the second Member State in the areas and under the conditions of Art. 11:
    the restriction `r` may be applied in area `a` only if the permit is not yet received or
    Art. 11 allows it. -/
def secondMSRestrictionAllowed (permitReceived : Bool) (a : Area) (r : Restriction) : Bool :=
  !permitReceived || restrictionAllowed a r

/-- Art. 21(2), second subparagraph: a person residing for an economic activity may be
    restricted to the employed activity of the permit for at most 12 months from its issue. -/
def labourRestrictionAllowed (p : Purpose) (permitIssue d : Date) : Bool :=
  p == .economic && decide (d.toDays < (permitIssue.addMonths 12).toDays)

/-- Art. 22(1): grounds for refusing renewal or withdrawing the permit in the second Member
    State. -/
inductive WithdrawalGround where
  /-- Art. 22(1)(a). -/
  | publicPolicy
  /-- Art. 22(1)(b). -/
  | conditionsNoLongerMet
  /-- Art. 22(1)(c). -/
  | notLawfullyResiding
  deriving DecidableEq, Repr

/-- Art. 22(1): the second Member State may withdraw only until the person has obtained
    long-term resident status there. -/
def secondMSMayWithdraw (statusThere : Bool) (_g : WithdrawalGround) : Bool := !statusThere

/-- Art. 22(4): no permanent ban on residence in the cases of Art. 22(1)(b) and (c). -/
def permanentBanAllowed : WithdrawalGround → Bool
  | .publicPolicy => true
  | _ => false

/-- Art. 22(3) and (3a): removal from the Union by the second Member State is excluded for a
    holder of the international protection remark, unless the protection was withdrawn or Art.
    21(2) of the Qualification Directive applies. -/
def removalFromUnionAllowed (seriousGrounds remark ipWithdrawn art21_2 : Bool) : Bool :=
  seriousGrounds && (!remark || ipWithdrawn || art21_2)

/-- Art. 23(1) and (2): the second Member State grants long-term resident status under Arts. 3
    to 7, with the residence in its own territory. Art. 9(4), first subparagraph: the status in
    the first Member State is then lost (`LossFacts.statusInSecondMS`). -/
def entitledInSecondMS (o : Options) (a : Application) (c : Conditions)
    (refusal : Option Ground := none) : Bool :=
  entitled o a c refusal

/-! ## Arts. 26 and 27 -/

/-- Art. 26: transposition by 23 January 2006. -/
def transpositionDate : Date := ⟨2006, 1, 23⟩

/-- Art. 27: entry into force on the day of publication, OJ L 16 of 23 January 2004. -/
def entryIntoForce : Date := ⟨2004, 1, 23⟩

/-! ## Theorems: Art. 4(3) -/

/-- Helper (Art. 4(3)): a sub-list of absences has no more days. -/
theorem totalAbsence_filter_le (p : Absence → Bool) (abs : List Absence) (lo hi : Nat) :
    totalAbsence (abs.filter p) lo hi ≤ totalAbsence abs lo hi := by
  induction abs with
  | nil => simp [totalAbsence]
  | cons a t ih =>
    simp only [totalAbsence, List.filter_cons] at *
    split <;> simp only [List.map_cons, List.sum_cons] <;> omega

/-- Art. 4(3), first subparagraph: absences that are each shorter than six months and do not
    exceed the cap in total keep continuity, whatever the Member State options. -/
theorem continuityOk_of_within_limits (o : Options) (cap : Nat) (abs : List Absence)
    (lo hi : Nat) (hs : ∀ a ∈ abs, a.short = true) (ht : totalAbsence abs lo hi ≤ cap) :
    continuityOk o cap abs lo hi = true := by
  unfold continuityOk firstSubparaOk
  simp only [Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq]
  exact ⟨fun a ha => hs a (List.mem_filter.mp ha).1,
    Nat.le_trans (totalAbsence_filter_le _ abs lo hi) ht⟩

/-- Art. 4(3), first subparagraph: an ordinary absence of six consecutive months or more breaks
    continuity, whatever the Member State options. -/
theorem not_continuityOk_of_long (o : Options) (cap : Nat) (abs : List Absence) (lo hi : Nat)
    (a : Absence) (ha : a ∈ abs) (hr : a.reason = .ordinary) (hs : a.short = false) :
    continuityOk o cap abs lo hi = false := by
  have hex : a.exempt o = false := by simp [Absence.exempt, hr]
  have hm : a ∈ abs.filter (fun a => !a.exempt o) := List.mem_filter.mpr ⟨ha, by simp [hex]⟩
  unfold continuityOk firstSubparaOk
  have hall : (abs.filter (fun a => !a.exempt o)).all (fun a => a.short) = false := by
    rw [List.all_eq_false]
    exact ⟨a, hm, by simp [hs]⟩
  simp [hall]

/-- Art. 4(3), first subparagraph: absences exceeding the cap in total break continuity when the
    Member State does not use the second subparagraph. -/
theorem not_continuityOk_of_total (o : Options) (ho : o.acceptsLonger = false) (cap : Nat)
    (abs : List Absence) (lo hi : Nat) (ht : cap < totalAbsence abs lo hi) :
    continuityOk o cap abs lo hi = false := by
  have hf : abs.filter (fun a => !a.exempt o) = abs :=
    List.filter_eq_self.mpr (fun a _ => by simp [Absence.exempt, ho])
  unfold continuityOk firstSubparaOk
  rw [hf]
  have : decide (totalAbsence abs lo hi ≤ cap) = false := by simp; omega
  simp [this]

/-- Art. 4(3): absence `a'` is a shorter absence than `a`: it starts no earlier and ends no
    later (valid first days, for the six-month mark). -/
def Within (a' a : Absence) : Prop :=
  a.firstDay.Valid ∧ a'.firstDay.Valid ∧ a.firstDay ≤ a'.firstDay ∧ a'.returnDay ≤ a.returnDay

/-- Art. 4(3): each absence of the first list is shorter (`Within`) than the absence at the same
    place in the second list. -/
inductive Shorter : List Absence → List Absence → Prop where
  | nil : Shorter [] []
  | cons {a' a : Absence} {l' l : List Absence} : Within a' a → Shorter l' l →
      Shorter (a' :: l') (a :: l)

/-- Helper (Art. 4(3)): a shorter absence is still shorter than six months. -/
theorem short_mono {a' a : Absence} (h : Within a' a) (hs : a.short = true) :
    a'.short = true := by
  obtain ⟨hv, hv', hf, hr⟩ := h
  have h6 : (a.firstDay.addMonths 6).toDays ≤ (a'.firstDay.addMonths 6).toDays :=
    Date.addMonths_mono hv hv' hf 6
  have hr' : a'.returnDay.toDays ≤ a.returnDay.toDays := hr
  simp only [Absence.short, decide_eq_true_eq] at *
  omega

/-- Helper (Art. 4(3)): a shorter absence has no more days in any window. -/
theorem overlap_mono {a' a : Absence} (h : Within a' a) (lo hi : Nat) :
    a'.overlap lo hi ≤ a.overlap lo hi := by
  obtain ⟨_, _, hf, hr⟩ := h
  have hf' : a.firstDay.toDays ≤ a'.firstDay.toDays := hf
  have hr' : a'.returnDay.toDays ≤ a.returnDay.toDays := hr
  unfold Absence.overlap
  omega

/-- Helper (Art. 4(3)): shorter absences have no more days in total. -/
theorem totalAbsence_mono {abs' abs : List Absence} (h : Shorter abs' abs)
    (lo hi : Nat) : totalAbsence abs' lo hi ≤ totalAbsence abs lo hi := by
  induction h with
  | nil => simp [totalAbsence]
  | cons hw _ ih =>
    simp only [totalAbsence, List.map_cons, List.sum_cons] at *
    have := overlap_mono hw lo hi
    omega

/-- Helper (Art. 4(3)): shorter absences are all shorter than six months if the longer ones
    were. -/
theorem all_short_mono {abs' abs : List Absence} (h : Shorter abs' abs)
    (hs : abs.all (fun a => a.short) = true) : abs'.all (fun a => a.short) = true := by
  induction h with
  | nil => rfl
  | cons hw _ ih =>
    simp only [List.all_cons, Bool.and_eq_true] at *
    exact ⟨short_mono hw hs.1, ih hs.2⟩

/-- Art. 4(3), first subparagraph, monotonicity: replacing each absence by a shorter one never
    breaks continuity where the longer absences did not. -/
theorem firstSubparaOk_mono {abs' abs : List Absence} (h : Shorter abs' abs)
    (cap lo hi : Nat) (hok : firstSubparaOk cap abs lo hi = true) :
    firstSubparaOk cap abs' lo hi = true := by
  simp only [firstSubparaOk, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨all_short_mono h hok.1, Nat.le_trans (totalAbsence_mono h lo hi) hok.2⟩

/-- Art. 4(3), monotonicity, for a Member State that does not use the second subparagraph:
    shorter absences never break continuity where longer ones did not. -/
theorem continuityOk_mono_strict (o : Options) (ho : o.acceptsLonger = false)
    {abs' abs : List Absence} (h : Shorter abs' abs) (cap lo hi : Nat)
    (hok : continuityOk o cap abs lo hi = true) : continuityOk o cap abs' lo hi = true := by
  have hf : ∀ l : List Absence, l.filter (fun a => !a.exempt o) = l := fun l =>
    List.filter_eq_self.mpr (fun a _ => by simp [Absence.exempt, ho])
  unfold continuityOk at *
  rw [hf] at *
  exact firstSubparaOk_mono h cap lo hi hok

/-- Art. 4(3), non-vacuity of `continuityOk_mono_strict`: a five-month absence keeps continuity
    and a four-month absence within it is shorter. -/
theorem continuityOk_mono_strict_witness :
    let long : Absence := { firstDay := ⟨2027, 1, 1⟩, returnDay := ⟨2027, 6, 1⟩ }
    let short : Absence := { firstDay := ⟨2027, 2, 1⟩, returnDay := ⟨2027, 6, 1⟩ }
    let lo := (⟨2025, 1, 1⟩ : Date).toDays
    let hi := (⟨2030, 1, 1⟩ : Date).toDays
    Shorter [short] [long] ∧ continuityOk {} tenMonthsDays [long] lo hi = true ∧
      continuityOk {} tenMonthsDays [short] lo hi = true :=
  ⟨.cons ⟨by decide, by decide, by decide, by decide⟩ .nil, by decide, by decide⟩

/-- Art. 4(3): a larger cap (a reading of "10 months" with more days) never breaks
    continuity. -/
theorem continuityOk_cap_mono (o : Options) (abs : List Absence) (lo hi : Nat) {c c' : Nat}
    (hc : c ≤ c') (hok : continuityOk o c abs lo hi = true) : continuityOk o c' abs lo hi = true := by
  simp only [continuityOk, firstSubparaOk, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨hok.1, Nat.le_trans hok.2 hc⟩

/-- Art. 4(3), second subparagraph, counterexample to monotonicity under the reading in the
    assumptions: a seven-month absence for exceptional reasons, accepted by the Member State,
    leaves a five-month ordinary absence within the ten months; shortened to 175 days, it
    falls back into the first subparagraph and the total (327 days) exceeds ten months. -/
theorem continuityOk_not_monotone_with_option :
    let o : Options := { acceptsLonger := true }
    let b : Absence := { firstDay := ⟨2028, 1, 1⟩, returnDay := ⟨2028, 6, 1⟩ }
    let long : Absence := { firstDay := ⟨2027, 1, 1⟩, returnDay := ⟨2027, 8, 1⟩,
                            reason := .exceptional }
    let short : Absence := { long with returnDay := ⟨2027, 6, 25⟩ }
    let lo := (⟨2025, 1, 1⟩ : Date).toDays
    let hi := (⟨2030, 1, 1⟩ : Date).toDays
    Within short long ∧ continuityOk o tenMonthsDays [long, b] lo hi = true ∧
      continuityOk o tenMonthsDays [short, b] lo hi = false := by
  refine ⟨⟨by decide, by decide, by decide, by decide⟩, by decide, by decide⟩

/-! ## Theorems: Art. 4(2) -/

/-- Art. 4(2), second subparagraph: study periods count by half. -/
theorem study_credit (r : IPRule) (s : Spell) (h : s.basis = .study) :
    s.credit r = s.days / 2 := by
  simp [Spell.credit, h]

/-- Art. 4(2), third subparagraph: an application for international protection that did not
    lead to protection is not credited. -/
theorem ip_refused_no_credit (r : IPRule) (s : Spell) (h : s.basis = .ipApplicant)
    (hg : s.ipGranted = false) : s.credit r = 0 := by
  simp [Spell.credit, h, hg]

/-- Art. 4(2), third subparagraph: the rule of Regulation 2024/1347 never credits less than the
    2011 rule. -/
theorem ip_whole_ge_old (s : Spell) : s.credit .halfOr18Months ≤ s.credit .whole := by
  unfold Spell.credit
  cases s.basis <;> simp only [Nat.le_refl]
  split
  · split
    · exact Nat.le_refl _
    · exact Nat.div_le_self _ _
  · exact Nat.le_refl _

/-- Art. 4(2): the periods of Art. 3(2)(e) and (f) are never credited. -/
theorem excluded_grounds_no_credit (r : IPRule) (s : Spell)
    (h : s.basis = .temporaryGrounds ∨ s.basis = .diplomatic) : s.credit r = 0 := by
  rcases h with h | h <;> simp [Spell.credit, h]

/-- Art. 4(2), third subparagraph, counterexample (2011 rule): the credit was not proportional
    to the waiting time: 18 months of waiting gave 273 days, one more month gave 578. -/
theorem old_ip_rule_jump :
    (Spell.credit .halfOr18Months
        { start := ⟨2020, 1, 1⟩, stop := ⟨2021, 7, 1⟩, basis := .ipApplicant, ipGranted := true })
      = 273 ∧
    (Spell.credit .halfOr18Months
        { start := ⟨2020, 1, 1⟩, stop := ⟨2021, 8, 1⟩, basis := .ipApplicant, ipGranted := true })
      = 578 := by
  decide



/-- Art. 4(2), second subparagraph: example history of four years of study followed by one year
    of work, application on 1 September 2026. -/
def studyThenWork : Application :=
  { date := ⟨2026, 9, 1⟩
    spells := [{ start := ⟨2021, 9, 1⟩, stop := ⟨2025, 9, 1⟩, basis := .study },
               { start := ⟨2025, 9, 1⟩, stop := ⟨2026, 9, 1⟩, basis := .ordinary }] }

/-- Art. 4(2), second subparagraph, counterexample: four years of study followed by one year of
    work do not give five years (credit 1461 / 2 + 365 = 1095 days), although the person has
    resided legally and continuously for five years. -/
theorem study_four_plus_one_not_enough : durationMet {} studyThenWork = false := by
  decide

/-- Art. 4(2), third subparagraph: example of a refugee who waited one year (from 1 March of
    year `y`) for the grant and then held international protection for four years, applying for
    long-term resident status five years after the application for protection. -/
def refugee (y : Nat) : Application :=
  { date := ⟨y + 5, 3, 1⟩
    spells := [{ start := ⟨y, 3, 1⟩, stop := ⟨y + 1, 3, 1⟩, basis := .ipApplicant,
                 ipGranted := true },
               { start := ⟨y + 1, 3, 1⟩, stop := ⟨y + 5, 3, 1⟩,
                 basis := .internationalProtection }] }

/-- Art. 4(2), third subparagraph, counterexample for the change of rule: the same history gives
    five years under the rule of Regulation 2024/1347 (application in 2027) but gave only four
    years and a half under the 2011 rule (application in 2025). -/
theorem ip_rule_change :
    durationMet {} (refugee 2022) = true ∧ durationMet {} (refugee 2020) = false := by
  decide

/-! ## Theorems: Arts. 3, 7, 9, 11, 19 -/

/-- Arts. 3(2) and 7(3): a person currently residing on an excluded ground is never entitled,
    whatever the length of residence. -/
theorem not_entitled_of_excluded (o : Options) (a : Application) (c : Conditions)
    (r : Option Ground) (b : Basis) (hb : a.currentBasis = some b) (hx : b.excluded = true) :
    entitled o a c r = false := by
  simp [entitled, hb, inScope, hx]

/-- Arts. 6(2) and 7(3): an economic ground never defeats the entitlement. -/
theorem entitled_economic_refusal (o : Options) (a : Application) (c : Conditions) :
    entitled o a c (some .economic) = entitled o a c none := by
  unfold entitled
  split <;> simp [Ground.valid]

/-- Art. 7(2) with Regulation 1182/71: the decision deadline is never before the date six
    months after the application. -/
theorem decisionDeadline_ge (hol : List Date) (app : Date) :
    (app.addMonths 6).toDays ≤ (decisionDeadline hol app).toDays := by
  unfold decisionDeadline periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact lastDay_le_periodEnd hol app (.months 6)

/-- Art. 19(1): the processing time in the second Member State never exceeds seven months. -/
theorem secondMSDecisionMonths_le (e : Nat) (b : Bool) : secondMSDecisionMonths e b ≤ 7 := by
  unfold secondMSDecisionMonths
  cases b <;> simp <;> omega

/-- Art. 19(1): and it is never less than four months. -/
theorem secondMSDecisionMonths_ge (e : Nat) (b : Bool) : 4 ≤ secondMSDecisionMonths e b := by
  unfold secondMSDecisionMonths
  omega

/-- Art. 9(1)(c): an absence from the Union reaching 12 consecutive months ends the status,
    under the default options. -/
theorem lost_of_twelve_months (f : LossFacts) (d : Date) (a : Absence) (ha : a ∈ f.absences)
    (hout : a.outsideEU = true) (hr : a.reached 12 d = true) : lostBy {} f d = true := by
  simp only [lostBy, Bool.or_eq_true, List.any_eq_true, Bool.and_eq_true]
  exact Or.inl (Or.inl (Or.inl (Or.inr ⟨a, ha, hout, hr⟩)))

/-- Art. 9: once lost by a date, the status remains lost at every later date. -/
theorem lostBy_mono_date (o : LossOptions) (f : LossFacts) {d d' : Date}
    (hd : d.toDays ≤ d'.toDays) (h : lostBy o f d = true) : lostBy o f d' = true := by
  have hr : ∀ (a : Absence) (n : Nat), a.reached n d = true → a.reached n d' = true := by
    intro a n h
    simp only [Absence.reached, decide_eq_true_eq] at *
    omega
  simp only [lostBy, Bool.or_eq_true, List.any_eq_true, Bool.and_eq_true] at *
  rcases h with (((((h | h) | h) | ⟨a, ha, h1, h2⟩) | ⟨a, ha, h2⟩) | h) | h
  · exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl h)))))
  · exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inr h)))))
  · exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inr h))))
  · exact Or.inl (Or.inl (Or.inl (Or.inr ⟨a, ha, h1, hr a _ h2⟩)))
  · exact Or.inl (Or.inl (Or.inr ⟨a, ha, hr a _ h2⟩))
  · exact Or.inl (Or.inr h)
  · exact Or.inr h

/-- Art. 11(1)(c) and (h): recognition of diplomas and free access to the territory admit no
    restriction. -/
theorem no_restriction_diplomas_territory (r : Restriction) :
    restrictionAllowed .diplomas r = false ∧ restrictionAllowed .territory r = false := by
  cases r <;> decide

/-- Art. 11(2): the residence requirement is not allowed for employment. -/
theorem no_residence_requirement_employment :
    restrictionAllowed .employment .residenceRequirement = false := rfl

/-- Art. 13: a national permanent permit alone confers no Chapter III rights. -/
theorem national_permit_no_chapterIII : chapterIIIRights false true = false := rfl

/-- Art. 22(4): no permanent ban when the conditions are no longer met or residence is
    unlawful. -/
theorem no_permanent_ban (g : WithdrawalGround) (h : g ≠ .publicPolicy) :
    permanentBanAllowed g = false := by
  cases g <;> simp_all [permanentBanAllowed]

/-- Art. 28 of 32003L0109: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art28Addressees : List String := ["Member States"]

end EuLaw.Migration.LongTermResidents

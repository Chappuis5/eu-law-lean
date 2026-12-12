import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.CivilJustice.Jurisdiction
import EuLawLean.Banking.Resolution
import EuLawLean.Banking.Waterfall

/-!
# Directive 2001/24/EC: reorganisation and winding up of credit institutions

Directive 2001/24/EC of the European Parliament and of the Council of 4 April 2001 on the
reorganisation and winding up of credit institutions, OJ L 125, 5.5.2001, p. 15,
ELI <http://data.europa.eu/eli/dir/2001/24/oj>, retrieved from CELLAR (CELEX 32001L0024) on
11 December 2026.

## Version and amendments

Consolidated version 02001L0024-20140702, which includes the only amending act recorded by
CELLAR, Directive 2014/59/EU (BRRD); the M1 markers of the consolidated text show Art. 1(3) to (6),
Art. 2 and Arts. 25 and 26 as amended by it.
CELLAR records no later amending act, so the consolidated text is the text in force.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1(1), (3), (4): credit institutions, investment firms, and BRRD entities when resolution
  tools are applied. Art. 1(2): the rules on third-country branches apply only where the
  institution has branches in at least two Member States. Art. 1(5): Arts. 4 and 7 do not apply
  where BRRD Art. 83 applies. Art. 1(6): Art. 33 does not apply where BRRD Art. 84 applies.
* Art. 2: reorganisation measures preserve or restore the financial situation and could affect
  third parties' pre-existing rights; they include resolution tools and powers.
* Art. 3(1), Art. 9(1): the authorities of the home Member State alone decide on reorganisation
  measures and on opening winding-up proceedings, including for branches in other Member States.
* Art. 3(2), Art. 9(1) second subparagraph: home law governs; the measures and decisions are
  fully effective throughout the Union, without further formality, once effective at home, even
  where the host law does not provide for such measures.
* Arts. 4, 8(1), 9(2), 19(1): information "if possible before ... or otherwise immediately
  thereafter".
* Art. 6: publication of an extract in the Official Journal and two national newspapers in each
  host Member State, where third parties' rights in a host State are likely to be affected and an
  appeal lies in the home State; the Publications Office publishes "at the latest within twelve
  days of its dispatch" (6(3)); contents of the extract (6(4)); the measures apply irrespective
  of publication unless the home authorities or home law provide otherwise (6(5)).
* Art. 7: known creditors in other Member States are informed where home law requires lodgement
  or compulsory notification; they may lodge claims where home creditors may.
* Art. 10(1), (2)(a) to (l): the twelve matters governed by the home law (lex concursus).
* Art. 11: consultation before voluntary winding up; it does not preclude other measures.
* Art. 12: withdrawal of authorisation; activities may continue as needed for the winding up.
* Art. 13: publication of the winding-up decision in the Official Journal and at least two national
  newspapers in each host Member State.
* Art. 14: individual notice to known creditors in other Member States, except where home law does
  not require lodgement; contents of the notice.
* Art. 15: discharge of an obligation honoured to the institution; presumptions before and after
  the Art. 13 publication.
* Art. 16: right to lodge claims of creditors in other Member States, public authorities included;
  same treatment and ranking; contents of the lodgement.
* Art. 17: languages of the notice (home language, heading in all official languages) and of the
  lodgement (creditor's language, heading in the home language, translation may be required).
* Art. 18: regular information by liquidators.
* Art. 19: branches of third-country institutions (information of the other host States).
* Arts. 20 to 27, 30 to 32: the exceptions to the home law (employment contracts; immovable
  property; registered rights; rights in re; reservation of title; set-off; book-entry
  instruments; netting; repurchase agreements; regulated markets; detrimental acts; protection of
  third purchasers; pending lawsuits).
* Art. 28: proof of appointment (no legalisation; translation may be required) and powers of
  administrators and liquidators in all Member States (no use of force, no ruling on disputes).
* Art. 29: registration in public registers (on request, or mandatory where a Member State
  prescribes it); costs are costs of the proceedings.
* Art. 33: professional secrecy for the information procedures of Arts. 4, 5, 8, 9, 11 and 19.
* Art. 34: transposition on 5 May 2004; national provisions apply to measures adopted or
  proceedings opened after that date, earlier ones keep their law. Art. 35: entry into force on
  the date of publication (5 May 2001).

## The choice-of-law function

`determine` maps every matter (`Matter`) in a proceeding (`Context`) to a `Determination`: the
ground (the home law, an exception, or the BRRD override of Arts. 25 and 26) and the State whose
law governs. It is total by construction. `determine_spec` proves that the law is the home law
exactly on the home-law grounds and is otherwise the connecting factor of the matter (situs,
register, law of the contract, forum), which does not depend on the home State; `carve_out` and
the per-article theorems prove that each exception takes the matter out of the home law.

## Case law (operative parts read on CELLAR)

* C-85/12 LBI (24 October 2013), point 2: Art. 32 does not preclude the home law suspending legal
  actions from taking effect against interim protective measures adopted in another Member State
  before the moratorium; the grounds (para. 197) treat such measures as individual enforcement
  actions governed by the lex concursus, not as pending lawsuits (`Matter.lawsuit` with
  `onMerits := false`). Para. 87 notes that the Directive was incorporated into the EEA Agreement
  (EEA Joint Committee Decision 167/2002), hence `inEEA`.
* C-526/14 Kotnik (19 July 2016), point 6: burden-sharing measures under the Banking
  Communication are reorganisation measures within Art. 2 (`Measure.burdenSharing`).
* C-504/19 Banco de Portugal (29 April 2021): Arts. 3(2) and 32 preclude recognition, without
  further conditions, in proceedings on the merits pending in another Member State, of a second
  measure retransferring a liability retroactively to a date before those proceedings, where that
  calls into question judicial decisions already adopted (`recognisedInPendingMerits`).
* C-498/22 (5 September 2024), point 1: Arts. 3(2) and 6 do not preclude recognition of a
  reorganisation measure adopted before the proceedings were brought where the Art. 6(1)
  publication has not taken place (`effectiveAgainstCreditors`).
* C-45/21 (13 September 2022), point 4: Art. 33 does not apply to information obtained in
  implementing reorganisation measures which was not the subject of the information or
  consultation procedures of Arts. 4, 5, 8, 9, 11 and 19 (`boundBySecrecy`).

## Assumptions

* States are those of `CivilJustice.BrusselsIa.Country`; the Directive binds the Member States and,
  through the EEA Agreement, Iceland and Norway (Liechtenstein is not representable and falls in
  `other`).
* Arts. 21, 22 and 23 do not designate a law: they shield the right from the effects of the
  measure. The model reports the law of the connecting factor (situs, law of the claim) with a
  shielding ground (`Ground.shields`); avoidance actions under Art. 10(2)(l) stay with the home
  law (Arts. 21(4), 22(3), 23(2)).
* Where an exception refers to "the law of the Member State" (Arts. 20, 24, 31, 32) and the
  connecting factor points to a third State, the exception does not apply and the home law
  governs (Art. 10(1), "insofar as this Directive does not provide otherwise"). Arts. 23, 25, 26
  and 27 refer to the law of the claim or the contract, whatever the State.
* Arts. 25 and 26: where BRRD Arts. 68 or 71 apply (resolution action), the BRRD rules as applied
  by the home resolution authority prevail; the model returns the home law with ground
  `brrd68_71`.
* Art. 30(2) covers reorganisation measures decided by a judicial authority only; for a
  reorganisation measure decided by an administrative authority, Art. 3(2) applies in full.
* Art. 15: an obligation honoured on the day of the Art. 13 publication is treated as honoured
  after it (presumption of awareness). The two scope conditions of Art. 15 (an institution "which
  is not a legal person", proceedings "opened in another Member State") are not inputs:
  `deemedDischarged` assumes they are met.
* Arts. 26 and 27 are "without prejudice to Article 24": the proprietary side of a repo or of a
  regulated-market transaction in book-entry instruments is a separate matter,
  `Matter.bookEntryEnforcement`.
* Arts. 1(5), 1(6), 25 and 26: whether BRRD Arts. 68, 71, 83 or 84 apply is a Boolean input; their
  text was not read in this run.
* Art. 34: "after" and "before" 5 May 2004 are read literally (strictly); the text leaves a
  measure adopted on 5 May 2004 itself in neither branch (`transposition_day_gap`).
* Art. 6(3): the twelve days are counted under Regulation 1182/71 with a holiday list as input.
* Publication in "two" (Art. 6) or "at least two" (Art. 13) national newspapers: the model
  requires at least two in each host State in both cases.

Not modelled: Art. 5 (information by host authorities), the exemptions of Directive 2000/12/EC
Art. 2(3) referred to in Art. 1(1), the national rules referred to (home insolvency law), the
substance of BRRD Arts. 68, 71, 83 and 84, the content of Art. 18 beyond a duty flag, and
Arts. 34(2), (3) and 36.
-/

namespace EuLaw.Banking.WindingUp

open EuLaw.Time
open EuLaw.CivilJustice.BrusselsIa (Country)
open EuLaw.Institutions.OfficialJournal (Language)

/-! ## States and scope (Arts. 1 and 2) -/

/-- Art. 1, with the EEA extension noted in C-85/12, para. 87: the States bound by the Directive
    (the Member States, Iceland and Norway). -/
def inEEA (c : Country) : Bool := c.isMS || c == .IS || c == .NO

/-- Art. 1(1), (3), (4): the kinds of entities to which the Directive applies. -/
inductive Entity where
  /-- Art. 1(1): credit institutions and their branches. -/
  | creditInstitution
  /-- Art. 1(3): investment firms (CRR Art. 4(1)(2)) and their branches. -/
  | investmentFirm
  /-- Art. 1(4): financial institutions, firms and parent undertakings within the BRRD. -/
  | brrdEntity
  deriving DecidableEq, Repr

/-- Art. 1(1), (3), (4): BRRD entities are covered only when resolution tools or powers are
    applied to them. -/
def inScope (e : Entity) (resolutionApplied : Bool) : Bool :=
  match e with
  | .brrdEntity => resolutionApplied
  | _ => true

/-- Art. 1(5): Arts. 4 and 7 do not apply where BRRD Art. 83 applies. -/
def arts4and7Apply (brrd83Applies : Bool) : Bool := !brrd83Applies

/-- Art. 2, seventh indent: measures that may be reorganisation measures. -/
inductive Measure where
  /-- A resolution tool (Art. 2, last clause of the definition). -/
  | resolutionTool (t : EuLaw.Banking.Resolution.Tool)
  /-- The exercise of a resolution power. -/
  | resolutionPower
  /-- Burden sharing by shareholders and subordinated creditors (C-526/14, point 6). -/
  | burdenSharing
  /-- Suspension of payments. -/
  | suspensionOfPayments
  /-- Suspension of enforcement measures. -/
  | suspensionOfEnforcement
  /-- Reduction of claims. -/
  | reductionOfClaims
  /-- Any other measure, with the two limbs of the definition as inputs. -/
  | other (preservesOrRestores affectsThirdPartyRights : Bool)
  deriving Repr

/-- Art. 2, seventh indent: whether a measure is a reorganisation measure. The named measures
    are within the definition (C-526/14, point 6, for burden sharing); others must meet both
    limbs. -/
def Measure.isReorganisation : Measure → Bool
  | .other p a => p && a
  | _ => true

/-- Art. 2 and C-526/14, point 6: burden sharing is a reorganisation measure. -/
theorem burdenSharing_is_reorganisation : Measure.burdenSharing.isReorganisation = true := rfl

/-- Art. 2: a measure that cannot affect third parties' rights is not a reorganisation measure. -/
theorem no_third_party_effect_not_reorganisation (p : Bool) :
    (Measure.other p false).isReorganisation = false := by
  cases p <;> rfl

/-! ## Competence (Arts. 3(1), 9(1), 8, 19) -/

/-- Art. 2: the two kinds of collective procedure of the Directive. -/
inductive Proceeding where
  /-- Title II: reorganisation measures. -/
  | reorganisation
  /-- Title III: winding-up proceedings. -/
  | windingUp
  deriving DecidableEq, Repr

/-- Arts. 1 and 2: an institution, with the State of its head office and the States of its
    branches. -/
structure Institution where
  /-- State of the head office (the home Member State when it is in the EEA). -/
  headOffice : Country
  /-- States in which it has branches. -/
  branches : List Country
  deriving Repr

/-- Arts. 3, 9 (Titles II A and III A): the head office is in a State bound by the Directive. -/
def Institution.communityHeadOffice (i : Institution) : Bool := inEEA i.headOffice

/-- Art. 1(2): the provisions on branches of a third-country institution apply only where it has
    branches in at least two Member States. -/
def Institution.thirdCountryRulesApply (i : Institution) : Bool :=
  !i.communityHeadOffice && decide (2 ≤ (i.branches.filter inEEA).length)

/-- Arts. 3(1) and 9(1): for an institution with its head office in the EEA, the home State alone
    decides on reorganisation measures and opens winding-up proceedings, branches included.
    Arts. 8 and 19: for a third-country institution, each host State of a branch decides. -/
def competent (i : Institution) (s : Country) : Bool :=
  if i.communityHeadOffice then s == i.headOffice
  else inEEA s && i.branches.contains s

/-- Arts. 3(1), 9(1): the home State is competent. -/
theorem home_competent (i : Institution) (h : i.communityHeadOffice = true) :
    competent i i.headOffice = true := by
  simp [competent, h]

/-- Arts. 3(1), 9(1): "shall alone be empowered": any competent State is the home State. -/
theorem home_alone (i : Institution) (s : Country) (h : i.communityHeadOffice = true)
    (hs : competent i s = true) : s = i.headOffice := by
  simp [competent, h] at hs
  exact hs

/-- Arts. 3(1), 9(1): competence is exclusive: two competent States coincide. -/
theorem competence_unique (i : Institution) (s t : Country) (h : i.communityHeadOffice = true)
    (hs : competent i s = true) (ht : competent i t = true) : s = t := by
  rw [home_alone i s h hs, home_alone i t h ht]

/-- Art. 3(1): a host State of a branch is not competent for an EEA institution. -/
theorem host_not_competent (i : Institution) (s : Country) (h : i.communityHeadOffice = true)
    (hne : s ≠ i.headOffice) : competent i s = false := by
  simp [competent, h, hne]

/-- Arts. 8(1), 19(1): the other host States to be informed by the deciding host State. -/
def othersToInform (i : Institution) (deciding : Country) : List Country :=
  i.branches.filter (fun b => inEEA b && b != deciding)

/-- Arts. 8(1), 19(1): the deciding State does not inform itself. -/
theorem deciding_not_informed (i : Institution) (d : Country) : d ∉ othersToInform i d := by
  simp [othersToInform]

/-- Arts. 8(1), 19(1): every other EEA host State of a branch is informed. -/
theorem other_host_informed (i : Institution) (d b : Country) (hb : b ∈ i.branches)
    (he : inEEA b = true) (hne : b ≠ d) : b ∈ othersToInform i d := by
  simp [othersToInform, hb, he, hne]

/-! ## Timing of information (Arts. 4, 8(1), 9(2), 19(1)) -/

/-- Arts. 4, 8(1), 9(2), 19(1): when the information was given. -/
inductive Timing where
  /-- Before the measure is adopted or the proceedings open. -/
  | before
  /-- Immediately thereafter. -/
  | immediatelyAfter
  /-- Later. -/
  | later
  deriving DecidableEq, Repr

/-- Arts. 4, 8(1), 9(2), 19(1): "if possible before ... or otherwise immediately thereafter". -/
def timely (possibleBefore : Bool) : Timing → Bool
  | .before => true
  | .immediatelyAfter => !possibleBefore
  | .later => false

/-- Arts. 4, 9(2): informing before is always timely. -/
theorem before_timely (p : Bool) : timely p .before = true := rfl

/-- Arts. 4, 9(2): late information is never timely. -/
theorem later_never_timely (p : Bool) : timely p .later = false := rfl

/-! ## Universal effect (Arts. 3(2), 6(5), 9(1)) -/

/-- Arts. 3(2), 9(1): facts of the host State's own law, which do not condition the effect. -/
structure HostFacts where
  /-- The host law provides for such a measure. -/
  providesForMeasure : Bool
  /-- The host law's conditions for such a measure are met. -/
  conditionsMet : Bool
  deriving Repr

/-- Arts. 3 and 9: a decision ordering a reorganisation measure or opening winding up. -/
structure Decision where
  /-- The institution concerned. -/
  institution : Institution
  /-- Reorganisation or winding up. -/
  proceeding : Proceeding
  /-- The State whose authority took the decision. -/
  decidedBy : Country
  /-- The date on which it is effective in that State. -/
  effectiveAtHome : Date
  /-- Art. 6(5): the home authorities or home law make the Art. 6 publication a condition of
      effectiveness against creditors. -/
  publicationCondition : Bool
  deriving Repr

/-- Arts. 3(2) second and third subparagraphs, 9(1) second subparagraph: a decision of the
    competent home authority is effective in every EEA State, without further formality, from
    the time it is effective at home, whatever the host law. -/
def effectiveIn (d : Decision) (s : Country) (asOf : Date) (_host : HostFacts) : Bool :=
  d.institution.communityHeadOffice && competent d.institution d.decidedBy && inEEA s &&
    decide (d.effectiveAtHome ≤ asOf)

/-- Arts. 3(2), 9(1): the host law plays no role ("even where the rules of the host Member State
    ... do not provide for such measures"). -/
theorem effect_independent_of_host (d : Decision) (s : Country) (t : Date) (h₁ h₂ : HostFacts) :
    effectiveIn d s t h₁ = effectiveIn d s t h₂ := rfl

/-- Arts. 3(2), 9(1): the effect is the same in every EEA State (uniformity). -/
theorem effect_uniform (d : Decision) (s₁ s₂ : Country) (t : Date) (h : HostFacts)
    (e₁ : inEEA s₁ = true) (e₂ : inEEA s₂ = true) :
    effectiveIn d s₁ t h = effectiveIn d s₂ t h := by
  simp [effectiveIn, e₁, e₂]

/-- Arts. 3(2), 9(1): once effective, a decision stays effective at later dates. -/
theorem effectiveIn_mono (d : Decision) (s : Country) (h : HostFacts) {a b : Date}
    (hab : a ≤ b) (ha : effectiveIn d s a h = true) : effectiveIn d s b h = true := by
  simp only [effectiveIn, Bool.and_eq_true, decide_eq_true_eq] at *
  refine ⟨ha.1, ?_⟩
  have h1 : d.effectiveAtHome.toDays ≤ a.toDays := ha.2
  have h2 : a.toDays ≤ b.toDays := hab
  show d.effectiveAtHome.toDays ≤ b.toDays
  omega

/-- Art. 6(5): the measures are fully effective against creditors irrespective of the Art. 6
    publication, unless the home authorities or home law provide otherwise (C-498/22, point 1). -/
def effectiveAgainstCreditors (d : Decision) (s : Country) (asOf : Date) (host : HostFacts)
    (published : Bool) : Bool :=
  effectiveIn d s asOf host && (published || !d.publicationCondition)

/-- Art. 6(5), C-498/22 point 1: without a publication condition in home law, the lack of
    publication does not prevent effect. -/
theorem effective_without_publication (d : Decision) (s : Country) (t : Date) (h : HostFacts)
    (hc : d.publicationCondition = false) :
    effectiveAgainstCreditors d s t h false = effectiveIn d s t h := by
  simp [effectiveAgainstCreditors, hc]

/-- C-504/19: Arts. 3(2) and 32 preclude recognition without further conditions, in proceedings
    on the merits pending in another Member State, of a measure retransferring a liability with
    retroactive effect to a date before those proceedings, where that calls into question
    judicial decisions already adopted in favour of the claimant. -/
def recognisedInPendingMerits (retroactiveBeforeProceedings undoesJudicialDecisions : Bool) :
    Bool :=
  !(retroactiveBeforeProceedings && undoesJudicialDecisions)

/-! ## Publication (Arts. 6 and 13) -/

/-- Art. 6(1): publication is required where the measure is likely to affect third parties'
    rights in a host State and an appeal lies in the home State. -/
def art6Required (affectsHostThirdParties appealInHome : Bool) : Bool :=
  affectsHostThirdParties && appealInHome

/-- Arts. 6(1), 13: a publication made (Official Journal and national newspapers per State). -/
structure Publication where
  /-- An extract was published in the Official Journal. -/
  inOJ : Bool
  /-- Number of national newspapers of each State that carried it. -/
  papers : Country → Nat

/-- Arts. 6(1), 13: the Official Journal plus (at least) two national newspapers in each host
    Member State. -/
def publicationSufficient (hosts : List Country) (p : Publication) : Bool :=
  p.inOJ && hosts.all (fun h => decide (2 ≤ p.papers h))

/-- Art. 6(3): the Publications Office publishes the extract at the latest within twelve days of
    its dispatch (counted under Regulation 1182/71, with a holiday list). -/
def ojDeadline (hol : List Date) (dispatch : Date) : Date :=
  Reg1182_71.periodEndDate hol dispatch (.days 12)

/-- Art. 6(3): the deadline is at least twelve days after dispatch. -/
theorem ojDeadline_ge (hol : List Date) (dispatch : Date) :
    dispatch.toDays + 12 ≤ (ojDeadline hol dispatch).toDays := by
  unfold ojDeadline Reg1182_71.periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact Reg1182_71.lastDay_le_periodEnd hol dispatch (.days 12)

/-- Art. 6(4): contents of the extract. -/
structure Extract where
  /-- Purpose of the decision. -/
  purpose : Bool
  /-- Legal basis. -/
  legalBasis : Bool
  /-- Time limits for lodging appeals. -/
  appealTimeLimits : Bool
  /-- A clearly understandable indication of the date of expiry of those time limits. -/
  expiryDate : Bool
  /-- Full address of the authorities or court competent to hear an appeal. -/
  appealAddress : Bool
  /-- Drawn up in the official language or languages of the Member States concerned. -/
  languagesConcerned : Bool
  deriving Repr

/-- Art. 6(4): the extract specifies every required element. -/
def Extract.complete (e : Extract) : Bool :=
  e.purpose && e.legalBasis && e.appealTimeLimits && e.expiryDate && e.appealAddress &&
    e.languagesConcerned

/-! ## Information and lodging of claims (Arts. 7, 14, 16, 17) -/

/-- Arts. 7(1), 14(1): a known creditor domiciled in another EEA State than the home State. -/
def foreignCreditor (home creditorState : Country) : Bool :=
  inEEA creditorState && creditorState != home

/-- Art. 7(1) (with Art. 1(5)): in a reorganisation, known foreign creditors are informed where
    home law requires lodgement of a claim or compulsory notification to home creditors. -/
def art7Inform (home creditorState : Country) (known requiresLodgement compulsoryNotice
    brrd83 : Bool) : Bool :=
  arts4and7Apply brrd83 && known && foreignCreditor home creditorState &&
    (requiresLodgement || compulsoryNotice)

/-- Art. 14(1): in winding up, known foreign creditors are individually informed without delay,
    except where home law does not require lodgement of the claim. -/
def art14Inform (home creditorState : Country) (known requiresLodgement : Bool) : Bool :=
  known && foreignCreditor home creditorState && requiresLodgement

/-- Art. 14(1): no notice is owed where home law does not require lodgement. -/
theorem art14_no_lodgement (home c : Country) (k : Bool) : art14Inform home c k false = false := by
  simp [art14Inform]

/-- Arts. 14(2), 17(1): the notice to known creditors. -/
structure Notice where
  /-- Time limits. -/
  timeLimits : Bool
  /-- Penalties laid down in regard to those time limits. -/
  penalties : Bool
  /-- The body empowered to accept lodgements or observations. -/
  receivingBody : Bool
  /-- The other measures laid down. -/
  otherMeasures : Bool
  /-- Whether preferential or secured creditors need lodge their claims. -/
  securedCreditorsIndicated : Bool
  /-- Language of the notice. -/
  language : Language
  /-- The form bears the heading in all official languages of the Union. -/
  headingInAllLanguages : Bool
  deriving Repr

/-- Arts. 14(2), 17(1): the notice deals with the required items, is in an official language of
    the home State, and its form bears the heading in all official languages. -/
def Notice.valid (homeLanguages : List Language) (n : Notice) : Bool :=
  n.timeLimits && n.penalties && n.receivingBody && n.otherMeasures &&
    n.securedCreditorsIndicated && homeLanguages.contains n.language && n.headingInAllLanguages

/-- Art. 16(1): the Directive confers on any creditor in another EEA State than the home State,
    public authorities included, the right to lodge claims or submit written observations.
    `false` means only that Art. 16(1) confers no such right; home law may (Art. 10(2)(f), (g)). -/
def art16Right (home creditorState : Country) (_publicAuthority : Bool) : Bool :=
  foreignCreditor home creditorState

/-- Art. 16(1): "including Member States' public authorities". -/
theorem public_authority_may_lodge (home c : Country) :
    art16Right home c true = art16Right home c false := rfl

/-- Arts. 16(3), 17(2): a lodgement by a foreign creditor. -/
structure Lodgement where
  /-- Language of the lodgement. -/
  language : Language
  /-- Language of the heading "Lodgement of claim" or "Submission of observations". -/
  headingLanguage : Language
  /-- Copies of supporting documents (if any) were sent. -/
  supportingDocuments : Bool
  /-- Nature of the claim. -/
  nature : Bool
  /-- Date on which it arose. -/
  dateArisen : Bool
  /-- Amount. -/
  amount : Bool
  /-- Whether preference, security in re or reservation of title is alleged, and the assets
      covered. -/
  securityIndicated : Bool
  deriving Repr

/-- Art. 17(2): a lodgement in a language of the home State is valid as to language; one in a
    language of the creditor's State must bear the heading in a language of the home State. -/
def Lodgement.languageOk (homeLangs creditorLangs : List Language) (l : Lodgement) : Bool :=
  homeLangs.contains l.language ||
    (creditorLangs.contains l.language && homeLangs.contains l.headingLanguage)

/-- Art. 16(3): unless home law provides for observations, the lodgement states the nature, date,
    amount and security and attaches supporting documents. -/
def Lodgement.contentOk (observationsRegime : Bool) (l : Lodgement) : Bool :=
  observationsRegime ||
    (l.supportingDocuments && l.nature && l.dateArisen && l.amount && l.securityIndicated)

/-- Art. 17(2): translation into a home language may be required of a lodgement made in another
    language. -/
def translationMayBeRequired (homeLangs : List Language) (l : Lodgement) : Bool :=
  !homeLangs.contains l.language

/-- Art. 16(2): a claim lodged in the winding up, with the creditor's State and the class of the
    claim in the insolvency hierarchy of `EuLaw.Banking.Rank`. -/
structure LodgedClaim where
  /-- State of domicile, residence or head office of the creditor. -/
  creditorState : Country
  /-- Nature of the claim (its class). -/
  rank : EuLaw.Banking.Rank
  deriving Repr

/-- Art. 16(2) with Art. 10(2)(h): the ranking of a claim is that of its nature under the home
    hierarchy (BRRD Art. 108 as modelled in `EuLaw.Banking.Rank.level`). -/
def ranking (r : EuLaw.Banking.Regime) (c : LodgedClaim) : Nat := EuLaw.Banking.Rank.level r c.rank

/-- Art. 16(2): claims of creditors in other States are ranked as equivalent home claims. -/
theorem art16_2_equal_ranking (r : EuLaw.Banking.Regime) (c : LodgedClaim) (s : Country) :
    ranking r { c with creditorState := s } = ranking r c := rfl

/-! ## Honouring of obligations (Art. 15) -/

/-- Art. 15: the presumption of awareness, from the date the obligation was honoured and the date
    of the Art. 13 publication (if any): aware on or after it, unaware before it. -/
def presumedAware (honoured : Date) : Option Date → Bool
  | none => false
  | some p => decide (p ≤ honoured)

/-- Art. 15: the person honouring the obligation to the institution instead of the liquidator is
    deemed to have discharged it if unaware; `proof` is proof of the contrary (actual awareness
    or unawareness), which displaces the presumption. -/
def deemedDischarged (honoured : Date) (pub : Option Date) (proof : Option Bool) : Bool :=
  !(proof.getD (presumedAware honoured pub))

/-- Art. 15: the presumption of awareness, once it arises, persists for later payments. -/
theorem presumedAware_mono {a b : Date} (hab : a ≤ b) (pub : Option Date)
    (h : presumedAware a pub = true) : presumedAware b pub = true := by
  cases pub with
  | none => simp [presumedAware] at h
  | some p =>
    simp only [presumedAware, decide_eq_true_eq] at *
    have h1 : p.toDays ≤ a.toDays := h
    have h2 : a.toDays ≤ b.toDays := hab
    show p.toDays ≤ b.toDays
    omega

/-- Art. 15: without publication, and without contrary proof, a payment discharges. -/
theorem discharged_without_publication (d : Date) : deemedDischarged d none none = true := rfl

/-! ## Effects and the choice of law (Arts. 10, 20 to 27, 30 to 32) -/

/-- Art. 10(2)(a) to (l): the matters governed "in particular" by the home law. -/
inductive HomeAspect where
  /-- (a) the assets subject to administration, and after-acquired assets. -/
  | assets
  /-- (b) powers of the institution and of the liquidator. -/
  | powers
  /-- (c) conditions under which set-off may be invoked. -/
  | setOffConditions
  /-- (d) effects on current contracts. -/
  | currentContracts
  /-- (e) effects on proceedings by individual creditors (not pending lawsuits). -/
  | individualActions
  /-- (f) claims to be lodged, and claims arising after opening. -/
  | claimsToLodge
  /-- (g) lodging, verification and admission of claims. -/
  | lodgingRules
  /-- (h) distribution, ranking, partially satisfied creditors. -/
  | distribution
  /-- (i) conditions for and effects of closure, in particular composition. -/
  | closure
  /-- (j) creditors' rights after closure. -/
  | rightsAfterClosure
  /-- (k) who bears costs and expenses. -/
  | costs
  /-- (l) voidness, voidability or unenforceability of detrimental acts. -/
  | detrimentalActs
  deriving DecidableEq, Repr

/-- Arts. 24, 31: assets whose transfer or rights depend on a situs or register. -/
inductive RegisteredAsset where
  /-- An immovable asset. -/
  | immovable
  /-- A ship or aircraft subject to registration in a public register. -/
  | shipOrAircraft
  /-- Instruments recorded in a register, account or centralised deposit system. -/
  | bookEntryInstruments
  deriving DecidableEq, Repr

/-- Arts. 10, 20 to 27, 30 to 32: the matter whose governing law is sought, with its connecting
    factor. -/
inductive Matter where
  /-- Art. 10(2): a matter for the home law. -/
  | aspect (a : HomeAspect)
  /-- Art. 20(a): an employment contract, with the State whose law governs it. -/
  | employment (contractLaw : Country)
  /-- Art. 20(b): a contract to use or acquire immovable property, with its situs. -/
  | immovableUse (situs : Country)
  /-- Art. 20(c): rights in registered immovable property, ship or aircraft, with the register
      State. -/
  | registeredRight (registerState : Country)
  /-- Art. 21: a right in re of a creditor or third party in an asset of the institution, with
      the situs of the asset at the time of the measure or opening. -/
  | rightInRe (situs : Country)
  /-- Art. 22(1): the seller's reservation of title, the institution being the purchaser, with
      the situs of the asset. -/
  | reservationOfTitle (situs : Country)
  /-- Art. 22(2): a sale by the institution, whether the asset was delivered, and its situs. -/
  | saleByInstitution (delivered : Bool) (situs : Country)
  /-- Art. 23: a creditor's set-off, with the law of the institution's claim and whether that law
      permits the set-off. -/
  | setOff (claimLaw : Country) (permitted : Bool)
  /-- Art. 24: enforcement of proprietary rights in book-entry instruments, with the register
      State. -/
  | bookEntryEnforcement (registerState : Country)
  /-- Art. 25: a netting agreement, with the law of the contract and whether BRRD Arts. 68 or 71
      are engaged. -/
  | netting (contractLaw : Country) (brrd : Bool)
  /-- Art. 26: a repurchase agreement, likewise. -/
  | repo (contractLaw : Country) (brrd : Bool)
  /-- Art. 27: a transaction on a regulated market, with the law of the contract. -/
  | regulatedMarket (contractLaw : Country)
  /-- Art. 30: avoidance of an act detrimental to the creditors, with the law governing the act,
      whether that law allows a challenge in the case, and whether the beneficiary proved both. -/
  | detrimentalAct (actLaw : Country) (allowsChallenge : Bool) (proved : Bool)
  /-- Art. 31: validity of a disposal by the institution after the measure or opening, the kind
      of asset, whether for consideration, and the situs or register State. -/
  | disposalAfterOpening (asset : RegisteredAsset) (forConsideration : Bool) (state : Country)
  /-- Art. 32: a lawsuit, the forum State, whether it is on the merits (not an individual
      enforcement action, C-85/12) and whether it concerns an asset or right of which the
      institution was divested. -/
  | lawsuit (forum : Country) (onMerits : Bool) (divested : Bool)
  deriving DecidableEq, Repr

/-- Arts. 3(2), 10, 20 to 27, 30 to 32: the legal ground of the determination. -/
inductive Ground where
  /-- Arts. 3(2), 10: the home law (lex concursus). -/
  | lexConcursus
  /-- Art. 20(a). -/
  | art20a
  /-- Art. 20(b). -/
  | art20b
  /-- Art. 20(c). -/
  | art20c
  /-- Art. 21. -/
  | art21
  /-- Art. 22(1). -/
  | art22_1
  /-- Art. 22(2). -/
  | art22_2
  /-- Art. 23. -/
  | art23
  /-- Art. 24. -/
  | art24
  /-- Art. 25. -/
  | art25
  /-- Art. 26. -/
  | art26
  /-- Arts. 25 and 26: "without prejudice to Articles 68 and 71 of Directive 2014/59/EU". -/
  | brrd68_71
  /-- Art. 27. -/
  | art27
  /-- Art. 30. -/
  | art30
  /-- Art. 31. -/
  | art31
  /-- Art. 32. -/
  | art32
  deriving DecidableEq, Repr

/-- Arts. 21, 22, 23: grounds that shield the right from the effects of the measure ("shall not
    affect"), avoidance actions under Art. 10(2)(l) being reserved. -/
def Ground.shields : Ground → Bool
  | .art21 | .art22_1 | .art22_2 | .art23 => true
  | _ => false

/-- Arts. 3(2), 10(1): a ground on which the home law governs. -/
def Ground.isHome : Ground → Bool
  | .lexConcursus | .brrd68_71 => true
  | _ => false

/-- Art. 3(2), 10: the proceeding to which a matter belongs. -/
structure Context where
  /-- The home Member State. -/
  home : Country
  /-- Reorganisation or winding up. -/
  proceeding : Proceeding
  /-- Art. 30(2): the reorganisation measure was decided by a judicial authority. -/
  judicial : Bool
  deriving Repr

/-- Arts. 3(2), 10, 20 to 32: the result of the choice of law, the ground and the State whose law
    governs. -/
structure Determination where
  /-- The legal ground. -/
  ground : Ground
  /-- The State whose law governs. -/
  law : Country
  deriving DecidableEq, Repr

/-- Arts. 21, 22: an EEA State other than the home State. -/
def Context.other (ctx : Context) (c : Country) : Bool := inEEA c && c != ctx.home

/-- Art. 30(1) for winding up; Art. 30(2) only for reorganisation measures decided by a judicial
    authority. -/
def Context.art30Available (ctx : Context) : Bool :=
  match ctx.proceeding with
  | .windingUp => true
  | .reorganisation => ctx.judicial

/-- Helper for Arts. 20 to 32: the exception `g` pointing to `c` if `cond` holds, the home law
    (Arts. 3(2), 10(1)) otherwise. -/
def pick (ctx : Context) (cond : Bool) (g : Ground) (c : Country) : Determination :=
  if cond then ⟨g, c⟩ else ⟨.lexConcursus, ctx.home⟩

/-- Arts. 3(2), 10, 20 to 27, 30 to 32: the law governing the effects of a reorganisation
    measure or of winding-up proceedings on a matter. Total: every matter gets exactly one
    ground and one law. -/
def determine (ctx : Context) : Matter → Determination
  | .aspect _ => ⟨.lexConcursus, ctx.home⟩
  | .employment c => pick ctx (inEEA c) .art20a c
  | .immovableUse c => pick ctx (inEEA c) .art20b c
  | .registeredRight c => pick ctx (inEEA c) .art20c c
  | .rightInRe c => pick ctx (ctx.other c) .art21 c
  | .reservationOfTitle c => pick ctx (ctx.other c) .art22_1 c
  | .saleByInstitution del c => pick ctx (del && ctx.other c) .art22_2 c
  | .setOff c perm => pick ctx perm .art23 c
  | .bookEntryEnforcement c => pick ctx (inEEA c) .art24 c
  | .netting c brrd => if brrd then ⟨.brrd68_71, ctx.home⟩ else ⟨.art25, c⟩
  | .repo c brrd => if brrd then ⟨.brrd68_71, ctx.home⟩ else ⟨.art26, c⟩
  | .regulatedMarket c => ⟨.art27, c⟩
  | .detrimentalAct c ch pr =>
      pick ctx (pr && ctx.other c && !ch && ctx.art30Available) .art30 c
  | .disposalAfterOpening _ fc c => pick ctx (fc && inEEA c) .art31 c
  | .lawsuit c merits div => pick ctx (merits && div && inEEA c) .art32 c

/-- Arts. 20 to 32: the connecting factor of a matter (none for the Art. 10(2) matters). -/
def connectingFactor : Matter → Option Country
  | .aspect _ => none
  | .employment c | .immovableUse c | .registeredRight c | .rightInRe c
  | .reservationOfTitle c | .saleByInstitution _ c | .setOff c _ | .bookEntryEnforcement c
  | .netting c _ | .repo c _ | .regulatedMarket c | .detrimentalAct c _ _
  | .disposalAfterOpening _ _ c | .lawsuit c _ _ => some c

/-- Arts. 3(2), 10(1): `determine` is total; every matter receives a ground and a law. -/
theorem determine_total (ctx : Context) (m : Matter) :
    ∃ g c, determine ctx m = ⟨g, c⟩ := ⟨_, _, rfl⟩

/-- Arts. 3(2), 10, 20 to 32: on a home ground the home law governs; on any other ground the
    law is the connecting factor of the matter. -/
theorem determine_spec (ctx : Context) (m : Matter) :
    ((determine ctx m).ground.isHome = true ∧ (determine ctx m).law = ctx.home) ∨
    ((determine ctx m).ground.isHome = false ∧ connectingFactor m = some (determine ctx m).law) := by
  cases m <;> simp only [determine, connectingFactor, pick] <;> (try split) <;>
    simp [Ground.isHome]

/-- Arts. 3(2), 10(1): on a home ground the law is that of the home State. -/
theorem home_ground_law (ctx : Context) (m : Matter) (h : (determine ctx m).ground.isHome = true) :
    (determine ctx m).law = ctx.home := by
  rcases determine_spec ctx m with ⟨_, h2⟩ | ⟨h1, _⟩
  · exact h2
  · rw [h] at h1; cases h1

/-- Arts. 20 to 32: on an exception ground the law is the connecting factor of the matter, a
    fact about the matter only, so it does not depend on the home State. -/
theorem exception_law (ctx : Context) (m : Matter) (h : (determine ctx m).ground.isHome = false) :
    connectingFactor m = some (determine ctx m).law := by
  rcases determine_spec ctx m with ⟨h1, _⟩ | ⟨_, h2⟩
  · rw [h] at h1; cases h1
  · exact h2

/-- Arts. 20 to 32: each exception carves the matter out of the home law: where it applies and
    the connecting factor is not the home State, the home law does not govern. -/
theorem carve_out (ctx : Context) (m : Matter) (h : (determine ctx m).ground.isHome = false)
    (hc : connectingFactor m ≠ some ctx.home) : (determine ctx m).law ≠ ctx.home := by
  intro heq
  apply hc
  rw [exception_law ctx m h, heq]

/-- Art. 10(2): the listed matters are governed by the home law. -/
theorem aspect_home (ctx : Context) (a : HomeAspect) :
    determine ctx (.aspect a) = ⟨.lexConcursus, ctx.home⟩ := rfl

/-- Art. 20(a): employment contracts are governed solely by the (EEA) law of the contract. -/
theorem art20a (ctx : Context) (c : Country) (h : inEEA c = true) :
    determine ctx (.employment c) = ⟨.art20a, c⟩ := by
  simp [determine, pick, h]

/-- Art. 20(b): contracts on immovable property are governed by the law of the situs. -/
theorem art20b (ctx : Context) (c : Country) (h : inEEA c = true) :
    determine ctx (.immovableUse c) = ⟨.art20b, c⟩ := by
  simp [determine, pick, h]

/-- Art. 20(c): registered rights are governed by the law of the register State. -/
theorem art20c (ctx : Context) (c : Country) (h : inEEA c = true) :
    determine ctx (.registeredRight c) = ⟨.art20c, c⟩ := by
  simp [determine, pick, h]

/-- Art. 21(1): a right in re in an asset situated in another EEA State is not affected. -/
theorem art21 (ctx : Context) (c : Country) (h : inEEA c = true) (hne : c ≠ ctx.home) :
    determine ctx (.rightInRe c) = ⟨.art21, c⟩ := by
  simp [determine, pick, Context.other, h, hne]

/-- Art. 21(1), counterexample: a right in re in an asset situated in the home State is not
    shielded; the home law governs. -/
theorem art21_home_situs (ctx : Context) :
    determine ctx (.rightInRe ctx.home) = ⟨.lexConcursus, ctx.home⟩ := by
  simp [determine, pick, Context.other]

/-- Art. 22(1): the seller's reservation of title over an asset in another EEA State. -/
theorem art22_1 (ctx : Context) (c : Country) (h : inEEA c = true) (hne : c ≠ ctx.home) :
    determine ctx (.reservationOfTitle c) = ⟨.art22_1, c⟩ := by
  simp [determine, pick, Context.other, h, hne]

/-- Art. 22(2): a sale by the institution after delivery of an asset in another EEA State. -/
theorem art22_2 (ctx : Context) (c : Country) (h : inEEA c = true) (hne : c ≠ ctx.home) :
    determine ctx (.saleByInstitution true c) = ⟨.art22_2, c⟩ := by
  simp [determine, pick, Context.other, h, hne]

/-- Art. 22(2), counterexample: before delivery the home law governs the sale. -/
theorem art22_2_undelivered (ctx : Context) (c : Country) :
    determine ctx (.saleByInstitution false c) = ⟨.lexConcursus, ctx.home⟩ := by
  simp [determine, pick]

/-- Art. 23(1): a set-off permitted by the law of the institution's claim is not affected. -/
theorem art23 (ctx : Context) (c : Country) :
    determine ctx (.setOff c true) = ⟨.art23, c⟩ := by
  simp [determine, pick]

/-- Art. 23(1) with Art. 10(2)(c), counterexample: a set-off not permitted by the law of the
    claim falls back on the home law. -/
theorem art23_not_permitted (ctx : Context) (c : Country) :
    determine ctx (.setOff c false) = ⟨.lexConcursus, ctx.home⟩ := by
  simp [determine, pick]

/-- Art. 24: enforcement of proprietary rights in book-entry instruments: law of the register. -/
theorem art24 (ctx : Context) (c : Country) (h : inEEA c = true) :
    determine ctx (.bookEntryEnforcement c) = ⟨.art24, c⟩ := by
  simp [determine, pick, h]

/-- Art. 25: netting agreements: solely the law of the contract, whatever the State. -/
theorem art25 (ctx : Context) (c : Country) :
    determine ctx (.netting c false) = ⟨.art25, c⟩ := rfl

/-- Art. 26: repurchase agreements: solely the law of the contract. -/
theorem art26 (ctx : Context) (c : Country) :
    determine ctx (.repo c false) = ⟨.art26, c⟩ := rfl

/-- Arts. 25, 26: BRRD Arts. 68 and 71 prevail over the law of the contract. -/
theorem brrd_prevails (ctx : Context) (c : Country) :
    determine ctx (.netting c true) = ⟨.brrd68_71, ctx.home⟩ ∧
    determine ctx (.repo c true) = ⟨.brrd68_71, ctx.home⟩ := ⟨rfl, rfl⟩

/-- Art. 27: transactions on a regulated market: solely the law of the contract. -/
theorem art27 (ctx : Context) (c : Country) :
    determine ctx (.regulatedMarket c) = ⟨.art27, c⟩ := rfl

/-- Art. 30(1): in winding up, Art. 10 does not apply to avoidance of an act governed by another
    EEA law that allows no challenge, where the beneficiary proves it. -/
theorem art30_windingUp (h0 : Country) (j : Bool) (c : Country) (h : inEEA c = true)
    (hne : c ≠ h0) :
    determine ⟨h0, .windingUp, j⟩ (.detrimentalAct c false true) = ⟨.art30, c⟩ := by
  simp [determine, pick, Context.other, Context.art30Available, h, hne]

/-- Art. 30(1), counterexample: if the law of the act allows a challenge, the home avoidance
    rules apply. -/
theorem art30_challengeable (ctx : Context) (c : Country) (pr : Bool) :
    determine ctx (.detrimentalAct c true pr) = ⟨.lexConcursus, ctx.home⟩ := by
  simp [determine, pick]

/-- Art. 30(2), counterexample: for a reorganisation measure not decided by a judicial authority,
    Art. 3(2) applies in full. -/
theorem art30_administrative (h0 c : Country) :
    determine ⟨h0, .reorganisation, false⟩ (.detrimentalAct c false true) =
      ⟨.lexConcursus, h0⟩ := by
  simp [determine, pick, Context.art30Available]

/-- Art. 31: validity of a disposal for consideration after opening: law of situs or register. -/
theorem art31 (ctx : Context) (a : RegisteredAsset) (c : Country) (h : inEEA c = true) :
    determine ctx (.disposalAfterOpening a true c) = ⟨.art31, c⟩ := by
  simp [determine, pick, h]

/-- Art. 32: a pending lawsuit on the merits concerning a divested asset: law of the forum. -/
theorem art32 (ctx : Context) (c : Country) (h : inEEA c = true) :
    determine ctx (.lawsuit c true true) = ⟨.art32, c⟩ := by
  simp [determine, pick, h]

/-- Art. 32 and C-85/12 (point 2, para. 197): interim protective measures are individual
    enforcement actions governed by the home law (Art. 10(2)(e)), not pending lawsuits. -/
theorem art32_interim_measures (ctx : Context) (c : Country) (div : Bool) :
    determine ctx (.lawsuit c false div) = ⟨.lexConcursus, ctx.home⟩ := by
  simp [determine, pick]

/-- Arts. 21(4), 22(3), 23(2): avoidance of detrimental acts is reserved under the home law even
    where the right is shielded: the Art. 10(2)(l) matter is still a home matter. -/
theorem avoidance_reserved (ctx : Context) :
    determine ctx (.aspect .detrimentalActs) = ⟨.lexConcursus, ctx.home⟩ := rfl

/-- Arts. 20 to 32: non-vacuity: some matter in a real case is carved out of the home law
    (French home State, employment contract under German law). -/
theorem carve_out_witness :
    (determine ⟨.FR, .windingUp, false⟩ (.employment .DE)).law ≠ .FR := by decide

/-! ## Liquidators, registration, authorisation, secrecy (Arts. 11, 12, 18, 28, 29, 33) -/

/-- Art. 11(1): the home competent authorities are consulted before a voluntary winding-up
    decision; Art. 11(2) it does not preclude a reorganisation measure or winding-up
    proceedings. -/
def voluntaryWindingUpLawful (consulted : Bool) : Bool := consulted

/-- Art. 12(1): authorisation is withdrawn where winding-up proceedings are opened in the absence
    or after the failure of reorganisation measures. -/
def authorisationWithdrawn (windingUpOpened noOrFailedReorganisation : Bool) : Bool :=
  windingUpOpened && noOrFailedReorganisation

/-- Art. 12(2): the liquidator may carry on activities necessary or appropriate for the winding
    up, with the consent of the home authorities where home law so provides. -/
def mayCarryOnActivity (necessaryForWindingUp consentRequired consentGiven : Bool) : Bool :=
  necessaryForWindingUp && (!consentRequired || consentGiven)

/-- Art. 28(2), (3): kinds of powers an administrator or liquidator may wish to exercise in
    another State. -/
inductive Power where
  /-- Realisation of assets (under the local procedures). -/
  | realiseAssets
  /-- Information of employees (under the local rules). -/
  | informEmployees
  /-- Appointment of assistants or representatives. -/
  | appointRepresentatives
  /-- Use of force. -/
  | useForce
  /-- Ruling on legal proceedings or disputes. -/
  | ruleOnDisputes
  deriving DecidableEq, Repr

/-- Art. 28(2), (3): the powers exercisable in all Member States exclude the use of force and the
    right to rule on proceedings or disputes. -/
def Power.exercisable : Power → Bool
  | .useForce | .ruleOnDisputes => false
  | _ => true

/-- Art. 28(1): formalities a host State may require for the proof of appointment. -/
inductive Formality where
  /-- A translation into a local official language. -/
  | translation
  /-- Legalisation or a similar formality. -/
  | legalisation
  deriving DecidableEq, Repr

/-- Art. 28(1): a translation may be required; no legalisation or similar formality. -/
def Formality.mayBeRequired : Formality → Bool
  | .translation => true
  | .legalisation => false

/-- Art. 29(1): registration in a public register of another State takes place on request of the
    administrator, liquidator or home authority, or where that State prescribes it. -/
def registrationTakesPlace (requested mandatoryInState : Bool) : Bool :=
  requested || mandatoryInState

/-- Art. 29(2): registration costs are costs and expenses of the proceedings, so Art. 10(2)(k)
    sends them to the home law. -/
theorem registration_costs (ctx : Context) :
    determine ctx (.aspect .costs) = ⟨.lexConcursus, ctx.home⟩ := rfl

/-- Art. 33: sources of information. -/
inductive InfoSource where
  /-- The procedures of Arts. 4, 5, 8, 9, 11 and 19. -/
  | listedProcedure
  /-- Information obtained otherwise in implementing reorganisation measures (C-45/21). -/
  | otherImplementation
  deriving DecidableEq, Repr

/-- Art. 33 (with Art. 1(6) and C-45/21, point 4): professional secrecy binds persons in the listed
    information procedures, except judicial authorities subject to national provisions and
    where BRRD Art. 84 applies. -/
def boundBySecrecy (src : InfoSource) (judicialUnderNational brrd84 : Bool) : Bool :=
  src == .listedProcedure && !judicialUnderNational && !brrd84

/-- Art. 18: liquidators keep creditors regularly informed. -/
def art18Complied (regularReports : Bool) : Bool := regularReports

/-! ## Dates (Arts. 34, 35) -/

/-- Art. 35 and OJ L 125, 5.5.2001: date of publication. -/
def publicationDate : Date := ⟨2001, 5, 5⟩

/-- Art. 35: entry into force on the date of publication. -/
def entryIntoForce : Date := publicationDate

/-- Art. 34(1): transposition date. -/
def transpositionDate : Date := ⟨2004, 5, 5⟩

/-- Art. 34(1): national provisions apply to measures adopted or proceedings opened after
    5 May 2004. -/
def newRulesApply (opened : Date) : Bool := decide (transpositionDate < opened)

/-- Art. 34(1): measures adopted or proceedings opened before 5 May 2004 keep their law. -/
def priorLawApplies (opened : Date) : Bool := decide (opened < transpositionDate)

/-- Art. 34(1): the two branches never overlap. -/
theorem transitional_exclusive (d : Date) :
    ¬ (newRulesApply d = true ∧ priorLawApplies d = true) := by
  simp only [newRulesApply, priorLawApplies, decide_eq_true_eq]
  intro ⟨h1, h2⟩
  have h3 : transpositionDate.toDays < d.toDays := h1
  have h4 : d.toDays < transpositionDate.toDays := h2
  omega

/-- Art. 34(1), literal reading: a measure adopted on 5 May 2004 itself falls in neither branch
    (see Assumptions). -/
theorem transposition_day_gap :
    newRulesApply transpositionDate = false ∧ priorLawApplies transpositionDate = false := by
  decide

/-- Arts. 34, 35: entry into force precedes the transposition date. -/
theorem entry_before_transposition : entryIntoForce < transpositionDate := by decide

/-- Art. 36 of 32001L0024: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art36Addressees : List String := ["Member States"]

end EuLaw.Banking.WindingUp

import EuLawLean.CivilJustice.MatrimonialProperty

/-!
# Regulation (EU) 2016/1104: property consequences of registered partnerships

Source: <https://eur-lex.europa.eu/eli/reg/2016/1104/oj>, consolidated English version
02016R1104-20160708, checked against CELLAR on 12 December 2026. The corrigendum in OJ L 113,
29 April 2017, p. 62, makes the threshold in Art. 69(2) and (3) inclusive:
<https://eur-lex.europa.eu/eli/reg/2016/1104/corrigendum/2017-04-29/oj/eng>.
Decision (EU) 2016/954, Art. 1, names the same 18 participating States for this Regulation
and Regulation (EU) 2016/1103: <https://eur-lex.europa.eu/eli/dec/2016/954/oj>.

This module determines the law governing the property consequences of an existing registered
partnership before a participating forum. It assumes the issue falls within Art. 1. Formation,
recognition of the partnership itself, jurisdiction and enforcement of decisions are outside
the model. Registration is taken as the date the partnership was created under its governing law.
The shared country type distinguishes the EU States and certain third States; a case using the
constructor `other` for a third State must use it for the same State throughout.

Under Arts. 20 and 21 the choice and default rules admit third-State laws and determine one
law for the assets wherever located. The court's findings on consent, national law, reliance,
length of residence and prejudice to a third party's rights are inputs. The date queried is
the date of the property issue, evaluated in light of choices and judicial decisions already
made. Only one designation or change of law is evaluated at a time. If an attempted change
is void and a prior designation survives, supply that surviving designation. Art. 24 is
evaluated for the designation as a whole; the validity of individual terms is outside the model.
-/

namespace EuLaw.CivilJustice.RegisteredPartnerships

open EuLaw.Time

/-- Art. 20 and Art. 70(2): States of the forum, residence, nationality or applicable law. -/
abbrev Country := BrusselsIa.Country

/-- Art. 70(2), Decision 2016/954 Art. 1: the participating forum States. -/
abbrev participating := MatrimonialProperty.participating

/-- Art. 70(1): entry into force twenty days after publication on 8 July 2016. -/
abbrev entryIntoForce := MatrimonialProperty.entryIntoForce

/-- Art. 70(2): application dates for the original participants, including the early dates
    for Arts. 63 and 64 (29 April 2018) and Arts. 65 to 67 (29 July 2016). -/
abbrev appliesFrom := MatrimonialProperty.appliesFrom

/-- Art. 69(1): the date of institution, drawing up, registration, approval or conclusion of
    the relevant proceeding, authentic instrument or court settlement. -/
abbrev coveredEvent := MatrimonialProperty.appliesToProceedings

/-- Art. 69(2): recognition or enforcement under Chapter IV of decisions in earlier
    proceedings, subject to compliance with the jurisdiction rules of Chapter II. -/
abbrev chapterIVApplies := MatrimonialProperty.chapterIVApplies

/-- Art. 69(3): registration or a valid designation of the law on or after 29 January 2019. -/
abbrev chapterIIIApplies := MatrimonialProperty.chapterIIIApplies

/-- Art. 22(1)(c), Art. 26(1) and (2): the creation law may differ from the physical place
    of registration. The earliest partnership property agreement is relevant to the exception. -/
structure Partnership where
  registered : Date
  creationLaw : Country
  earliestPropertyAgreement : Option Date := none
  deriving Repr

/-- Art. 24(2): a partner invokes the law of habitual residence at the time the court is
    seised to establish lack of consent to the designation. The circumstances and the effect
    of the partner's conduct under a given law are findings of the court. -/
structure NonConsentPlea where
  residenceAtSeisin : Country
  unreasonableToAssessUnderPutativeLaw : Bool
  establishesNoConsentUnder : Country → Bool

/-- Art. 24(2): the residence-law plea succeeds only if using the putative law to assess
    the partner's conduct would be unreasonable and the residence law establishes no consent. -/
def NonConsentPlea.succeeds (plea : NonConsentPlea) : Bool :=
  plea.unreasonableToAssessUnderPutativeLaw && plea.establishesNoConsentUnder plea.residenceAtSeisin

/-- Art. 22(1)-(3): the partners' choice and the facts relevant to its effect in time.
    The terms hold residence and nationality at conclusion, the form under Art. 23 and
    the finding on existence and validity under the putative law (Art. 24(1)). For a change
    during the partnership, `previousLaw` is the law actually governing before the change,
    including under earlier national rules. -/
structure Choice where
  terms : MatrimonialProperty.ChoiceOfLaw
  attachesPropertyConsequences : Bool
  previousLaw : Country
  agreedRetroactivity : Bool := false
  /-- Art. 24(2): pleas actually raised by either partner. -/
  nonConsentPleas : List NonConsentPlea := []

/-- Art. 22(1)(a)-(c), Arts. 23 and 24: the chosen law must attach property consequences
    to registered partnerships. Even without residence or nationality it can be the creation
    law. Both partners' signatures and the applicable additional formalities are required. -/
def Choice.valid (c : Choice) (p : Partnership) : Bool :=
  c.attachesPropertyConsequences && (c.terms.eligible || c.terms.law == p.creationLaw) &&
    c.terms.formallyValid && c.terms.materiallyValid && !c.nonConsentPleas.any NonConsentPlea.succeeds

/-- Art. 22(1): a residence or nationality link alone cannot validate a law which attaches
    no property consequences to a registered partnership. -/
theorem choice_requires_property_consequences (c : Choice) (p : Partnership)
    (h : c.valid p = true) : c.attachesPropertyConsequences = true := by
  simp only [Choice.valid, Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨hasEffects, _⟩, _⟩, _⟩, _⟩ := h
  exact hasEffects

/-- Art. 24(2): proof of non-consent by either partner defeats the designation, even if the
    court would otherwise uphold it under the putative law. -/
theorem successful_nonconsent_plea_invalidates_choice (c : Choice) (p : Partnership)
    (plea : NonConsentPlea) (raised : plea ∈ c.nonConsentPleas) (proved : plea.succeeds = true) :
    c.valid p = false := by
  have : c.nonConsentPleas.any NonConsentPlea.succeeds = true :=
    List.any_eq_true.mpr ⟨plea, raised, proved⟩
  simp [Choice.valid, this]

/-- Art. 22(2)-(3): for a valid choice, prospective effect is the default. Even an agreed
    retroactive change preserves the third-party right at issue if it would otherwise be
    adversely affected. A choice concluded before registration governs from creation. -/
def Choice.lawAt (c : Choice) (day : Date) (prejudicesThirdPartyRight : Bool) : Country :=
  MatrimonialProperty.lawAt c.previousLaw c.terms.law c.terms.concluded
    c.agreedRetroactivity prejudicesThirdPartyRight day

/-- Art. 26(2): an application by either partner asking the competent court to apply the law
    of their last common habitual residence. The period must be significantly long. There is
    no statutory minimum and no comparison with a prior residence. The findings concern that
    State and its law, including both partners' reliance in planning their property relations. -/
structure Application where
  lastResidence : Country
  established : Date
  attachesPropertyConsequences : Bool
  significantlyLong : Bool
  bothRelied : Bool
  onePartnerDisagreesWithRetroactivity : Bool
  courtGrants : Bool
  deriving Repr

/-- Art. 26(2): a prior partnership property agreement bars the exception. All threshold
    conditions are cumulative and the court retains discretion. -/
def Application.permitted (a : Application) (p : Partnership) : Bool :=
  let priorAgreement := p.earliestPropertyAgreement.any (fun d => decide (d < a.established))
  a.lastResidence != p.creationLaw && a.attachesPropertyConsequences && a.significantlyLong &&
    a.bothRelied && !priorAgreement && a.courtGrants

/-- Art. 26(2): agreement on property made earlier than the move prevents displacement
    of the creation law, regardless of length of residence or reliance. -/
theorem prior_agreement_bars_exception (a : Application) (p : Partnership) (date : Date)
    (h : p.earliestPropertyAgreement = some date) (beforeMove : date < a.established) :
    a.permitted p = false := by simp [Application.permitted, h, beforeMove]

/-- Art. 26(1)-(2): without a valid choice, apply the creation law. A granted exception takes
    effect from creation unless one partner disagrees, in which case it begins when the last
    common residence was established. No displacement may prejudice an existing third-party
    right derived from the creation law. -/
def lawWithoutChoice (p : Partnership) (request : Option Application) (day : Date)
    (prejudicesThirdPartyRight : Bool) : Country :=
  match request with
  | none => p.creationLaw
  | some a =>
    let start := if a.onePartnerDisagreesWithRetroactivity then a.established else p.registered
    if a.permitted p && decide (start ≤ day) && !prejudicesThirdPartyRight then a.lastResidence
    else p.creationLaw

/-- Art. 26(2): a judicial change cannot displace the law protecting the third-party right
    derived from the creation law, even when both partners seek retroactive effect. -/
theorem exception_preserves_third_party_right (p : Partnership) (request : Option Application)
    (day : Date) : lawWithoutChoice p request day true = p.creationLaw := by
  cases request <;> simp [lawWithoutChoice]

/-- Arts. 20 to 24, 26, 69(3), 70(2): the law for a particular property issue. A valid choice
    takes precedence over a judicial request. No result is returned for a non-participating
    forum, a date before creation, or a partnership outside Chapter III's temporal scope. -/
def applicableLawAt (forum : Country) (p : Partnership) (choice : Option Choice)
    (request : Option Application) (day : Date) (prejudicesThirdPartyRight : Bool) : Option Country :=
  let validChoice := choice.filter (fun c => c.valid p)
  if !participating forum || day < p.registered ||
      !chapterIIIApplies p.registered (validChoice.map (fun c => c.terms.concluded)) then none
  else match validChoice with
    | some c => some (c.lawAt day prejudicesThirdPartyRight)
    | none => some (lawWithoutChoice p request day prejudicesThirdPartyRight)

/-- Art. 26(1): for a partnership in temporal scope, without a designation or an application
    every original participating forum selects the creation law. -/
theorem creation_law_without_choice_or_application (forum : Country) (p : Partnership)
    (day : Date) (prejudice : Bool) (hf : participating forum = true)
    (hd : ¬day < p.registered) (ht : chapterIIIApplies p.registered none = true) :
    applicableLawAt forum p none none day prejudice = some p.creationLaw := by
  simp [applicableLawAt, hf, hd, ht, lawWithoutChoice]

/-- Art. 22 and Art. 26(1): a judicial application cannot displace a valid choice at or
    after its effective date, irrespective of how long the partners lived in another State. -/
theorem chosen_law_after_agreement (forum : Country) (p : Partnership) (c : Choice)
    (request : Option Application) (day : Date) (prejudice : Bool) (hv : c.valid p = true)
    (hf : participating forum = true) (hd : ¬day < p.registered)
    (ht : chapterIIIApplies p.registered (some c.terms.concluded) = true)
    (afterChoice : c.terms.concluded ≤ day) :
    applicableLawAt forum p (some c) request day prejudice = some c.terms.law := by
  simp [applicableLawAt, Option.filter, hv, hf, hd, ht, Choice.lawAt, MatrimonialProperty.lawAt, afterChoice]

/-- Art. 28(1)-(3): the knowledge, deemed knowledge, publicity and asset facts for invoking
    the law against a third party are identical to the parallel matrimonial-property rules.
    `regimeLaw` is the law applicable for the right in dispute after Arts. 22 and 26. -/
abbrev ThirdPartyCase := MatrimonialProperty.ThirdPartyCase

/-- Art. 28(1)-(3): for a partner invoking the regime against a third party, apply it if known
    or deemed known; otherwise use the law of the transaction, immoveable situs or registration
    as appropriate. This question is separate from preservation of accrued rights under Art. 26(2). -/
def lawAgainstThirdParty (t : ThirdPartyCase) : Country := t.governingLaw

/-! ### Art. 67 of 32016R1104: committee procedure -/

/-- Art. 67(1) of 32016R1104: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art67Committee : String := "a committee"

/-- Art. 67(2) of 32016R1104: where reference is made to that paragraph, Art. 4 of Regulation (EU)
    No 182/2011 applies, that is the advisory procedure. -/
def art67ExaminationProcedure : Bool := false

end EuLaw.CivilJustice.RegisteredPartnerships

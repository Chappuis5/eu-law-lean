import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.IP.TradeMark

/-!
# Geographical indications for craft and industrial products, Regulation (EU) 2023/2411

Regulation (EU) 2023/2411 of the European Parliament and of the Council of 18 October 2023 on the
protection of geographical indications for craft and industrial products and amending
Regulations (EU) 2017/1001 and (EU) 2019/1753, OJ L, 2023/2411, 27.10.2023,
ELI <http://data.europa.eu/eli/reg/2023/2411/oj>.

Version used: the original text `32023R2411` (CELLAR records no amending act and no corrigendum;
no consolidated version other than the original). The Regulation entered into force on
16 November 2023, the twentieth day after publication (Art. 73, first paragraph), and applies from
1 December 2025, except Art. 19(1) and (2), Art. 35(1), Art. 37(7), Arts. 67, 68 and 69 and
Art. 71(2), which apply from 16 November 2023 (Art. 73, second paragraph). Implementing and
delegated acts adopted under it (forms, fees under Art. 65(6), procedures) were not checked and
are not modelled; in particular no fee amount is given. Pending proposals were not checked against
their text; none is modelled. No judgment of the Court of Justice is linked to the Regulation on
CELLAR; none is cited.

The Regulation is the craft and industrial counterpart of the agricultural schemes: Art. 3(2)
excludes the agricultural products and foodstuffs of Regulation (EU) No 1151/2012 (since replaced
by Regulation (EU) 2024/1143, `EuLawLean/Agriculture/GeographicalIndications.lean`), the wines of
Regulation (EU) No 1308/2013 and the spirit drinks of Regulation (EU) 2019/787. It reuses the EUIPO machinery of Regulation (EU) 2017/1001:
time limits before the Office are computed with `TradeMark.officeEnd`, and the trade mark filing
or priority date with `TradeMark.precedenceDate` (Art. 44(1), "any priority claimed ... shall be
taken into account").

## Checked figures and rules

* Art. 3: scope limited to craft and industrial products; agricultural products and foodstuffs,
  wines and spirit drinks excluded. Art. 4(1): the two limbs of the definition.
* Art. 6(1): origin in a specific place, region or country; given quality, reputation or other
  characteristic essentially attributable to that origin; at least one production step in the
  defined area. Art. 6(2): products contrary to public policy excluded.
* Art. 7: two phases (national, Arts. 12 to 16; Union, Arts. 21 to 30), direct filing where the
  Member State has a derogation (Arts. 19, 20). Art. 8: producer group, single producer under two
  cumulative conditions, designated authority or private entity with reasons.
* Art. 9(1)(g): packaging in the area only with a product-specific justification.
* Art. 13(2) and Art. 22(1) to (3): the documents of the application at each level.
* Art. 15(1): national opposition period of at least two months from publication; Art. 15(2) and
  Art. 25(4): invitation to consult within two months of receipt of an admissible opposition,
  consultations of at most three months, extendable at joint request by at most three months;
  Art. 15(3) and Art. 26(2): the three grounds, existing products legally on the market for at
  least five years.
* Art. 18: temporary national protection from submission to the Office until the decision or
  withdrawal.
* Art. 19(1) and Art. 71(2): derogation request by 30 November 2024, with evidence that there is
  no national specific protection and an assessment that local interest is low.
* Art. 20(3): in the direct procedure any person with a legitimate interest, national opponents
  included, may oppose; Art. 20(5): assistance within two months, extendable by two; Art. 20(7):
  no direct procedure for third-country indications.
* Art. 23(3): examination within six months, suspended during consultation of the Advisory Board
  (Art. 23(5)), exempted under Art. 24(2); Art. 23(6): two months to complete or correct, else
  rejection under Art. 29(1).
* Art. 25(1): Union opposition within three months of the Art. 23(7) publication; Art. 25(2): the
  opponents (no national opponent); Art. 25(7): outcome of consultations within one month of
  their end; Art. 26(1) and Annex III: admissible only with the full reasoned statement (there is
  no separate later time limit for the reasoned statement); Art. 27(1): notice of comments in the
  same three months, its author not a party (Art. 27(2)).
* Art. 28(1): transitional period of up to five years after an admissible opposition showing a
  jeopardised name or five years of legal marketing; Art. 28(2): up to fifteen years in total with
  25 years of consistent and fair use, no intention to profit from the reputation and no
  misleading of consumers; Art. 28(4): country of origin on the label; Art. 28(5) and (6): up to
  ten years granted by a Member State for compliance, after five years of continuous use, from
  submission to the Office.
* Art. 29: rejection, registration without admissible opposition, registration after a lawful
  agreement, assessment of well-foundedness otherwise. Art. 30(1): Commission take-over for public
  policy or trade and external relations.
* Art. 31(3) and (5): Union and standard amendments; Art. 31(6): temporary amendments.
* Art. 32: mandatory cancellation (registered contrary to Art. 42(1), 43(1) or (2), 44(2)),
  optional cancellation (compliance no longer ensured, no product on the market for at least five
  consecutive years), cancellation at the applicant's request; who may request (Art. 32(4)); own
  initiative only on the Art. 32(2) grounds (Art. 32(5)); not for indications protected under the
  Geneva Act or an international agreement (Art. 32(9)).
* Art. 33: notice of appeal within two months of publication of the decision, with the fee;
  grounds within four months; uncontested decisions take effect the day after the two months;
  action before the General Court within two months of notification (Art. 33(6)).
* Art. 34(2): panels of three for oppositions and cancellations. Art. 35(4) and (6): Advisory
  Board opinions in panels of three, non-binding, mandates of up to five years. Art. 37(5):
  documents kept ten years after rejection or cancellation.
* Art. 40: the four forms of protected conduct, evocation (Art. 40(2)), irrelevance of the true
  origin or of "style", "type" and the like (Art. 40(1)(b)), domain names, goods in transit and
  distance selling (Art. 40(3) and (4)), action against goods in transit (Art. 40(5)), no
  degeneration into a generic term (Art. 40(6)), generic components (Art. 40(7)).
* Art. 41: parts and components. Art. 42: generic terms. Art. 43: homonyms and the earlier names
  of Art. 43(3). Art. 44: trade marks filed after the GI application refused or invalidated
  (Art. 44(1) and (3)), reputed or well-known marks (Art. 44(2)), coexistence of earlier marks in
  good faith (Art. 44(4)), collective and certification marks alongside (Art. 44(5)).
* Art. 47: right to use of every compliant producer. Art. 48(5): Union symbol only after
  publication of the registration decision; Art. 48(4): parts and components.
* Arts. 51 to 53: self-declaration before placing on the market and every three years, or
  official controls (Art. 52); third-country products (Art. 53). Arts. 55 and 57: delegation and
  its mandatory revocation. Art. 59: accreditation. Art. 60: illegal content under the Digital
  Services Act.
* Art. 65: the Office shall charge for direct applications, third-country applications and
  appeals, and may charge for amendments and cancellations of indications registered in those two
  procedures.
* Art. 70: national specific protection ceases on 2 December 2026 unless the Member State informs
  the Commission and the Office by that date; extension until the final decision; first day of
  Union protection is the day of the information; registration without opposition (Arts. 25 to
  27 do not apply), generic terms excluded.
* Arts. 12(3), 61: information and penalty notifications by 1 December 2025; Art. 71(1): reports
  by 2 December 2029 and every five years; Art. 72: Commission report by 2 December 2030 and every
  five years, domain name feasibility report by 2 June 2026. Art. 73: dates of application.

## Assumptions

* Time limits in months end on the same day of the later month or the last day of a shorter month
  (`Date.addMonths`, Art. 3(2)(c) of Regulation 1182/71) and, when that day is a closing day, on
  the next working day (Art. 3(4) of Regulation 1182/71). The Regulation has no own rule on closing
  days; the list of closing days is a parameter, since the Art. 15 time limits run before national
  authorities and the others before the Office.
* Art. 33(6) is modelled as written: two months from notification. The ten days on account of
  distance of the Rules of Procedure of the General Court are not added (they are in
  `TradeMark.generalCourtEnd`).
* Art. 33(2): an uncontested decision takes effect the day after the (extended) end of the
  two-month period for the notice of appeal.
* Art. 44(1) applies to a trade mark whose filing or priority date is after the day the GI
  application reached the Office, Art. 44(4) to one applied for, registered or established before
  that day; a mark of the same day falls under neither paragraph (`MarkOutcome.sameDay`).
* Art. 70(1): "by 2 December 2026" is read as: national protection without a request no longer
  exists on 2 December 2026; a request made on 2 December 2026 is in time.
* Art. 29(3): an agreement that does not comply with Union law is treated like no agreement, so
  the Office assesses the opposition under Art. 29(4).
* Art. 25(2): for a third-country application, where there is no national phase and no national
  opponent, every person with a legitimate interest established in a Member State or a third
  country may oppose.
* Art. 51(2): a self-declaration stays current until the third anniversary of its submission
  (inclusive), and lapses at once when the specification is amended in a way that affects the
  product.
* Art. 4(1)(a): "whenever the manual contribution is an important component" is read as
  qualifying only production with tools or by mechanical means, not production entirely by hand.
* Art. 44(4): the "before" test also uses the trade mark's priority date (`TradeMark.precedenceDate`),
  although the text mentions priority only in Art. 44(1).
* Art. 70(3): after the cut-off national protection subsists only if the name was notified in time
  and the Member State has actually extended the protection ("may be extended").
* Arts. 40, 41, 44(4) and 47: use by an entitled producer, lawful component use and use under a
  coexisting earlier mark are exempted from all four points of Art. 40(1).
* Art. 65: no Office fee for the Union phase after a national phase is an a contrario reading of
  Art. 65(3) and (4), confirmed by recital 70.
* Qualitative assessments (link with the origin, evocation, genericness, risk of misleading, good
  faith, well-foundedness, compliance with the specification) are Boolean inputs.
-/

namespace EuLaw.IP.CraftGI

open EuLaw.Time

/-! ## Dates (Art. 73 and the dated obligations) -/

/-- Art. 73: publication in the Official Journal, OJ L, 2023/2411, 27.10.2023. -/
def published : Date := ⟨2023, 10, 27⟩

/-- Art. 73, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨2023, 11, 16⟩

/-- Art. 73: the twentieth-day rule of the Official Journal module gives 16 November 2023. -/
theorem inForce_eq : Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 73, second paragraph: general date of application, 1 December 2025. -/
def application : Date := ⟨2025, 12, 1⟩

/-- Art. 73, second paragraph: the provisions applying early, and all the others. -/
inductive Provision where
  /-- Art. 19(1) and (2): derogation from the national phase. -/
  | art19_1_2
  /-- Art. 35(1): establishment of the Advisory Board. -/
  | art35_1
  /-- Art. 37(7): implementing acts on the Union register. -/
  | art37_7
  /-- Arts. 67, 68 and 69: IT system, committee procedure, delegated acts. -/
  | arts67to69
  /-- Art. 71(2): information for the derogation. -/
  | art71_2
  /-- Any other provision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 73, second paragraph: the date from which a provision applies. -/
def Provision.appliesFrom : Provision → Date
  | .other => application
  | _ => inForce

/-- Art. 73: whether a provision applies on a given day. -/
def applies (p : Provision) (d : Date) : Bool := decide (p.appliesFrom.toDays ≤ d.toDays)

/-- Art. 73: the early provisions apply before the general date of application. -/
theorem early_before_general : inForce.toDays < application.toDays := by decide

/-- Art. 73: no provision applies before entry into force. -/
theorem nothing_before_inForce (p : Provision) (d : Date) (h : d.toDays < inForce.toDays) :
    applies p d = false := by
  have hi : inForce.toDays ≤ p.appliesFrom.toDays := by
    cases p <;> simp only [Provision.appliesFrom] <;> decide
  simp only [applies, decide_eq_false_iff_not]; omega

/-- Art. 12(3) and Art. 61: Member States inform the Commission and the Office of their competent
    authorities, and notify their penalty rules, by 1 December 2025. -/
def notificationDeadline : Date := ⟨2025, 12, 1⟩

/-- Art. 19(1) and Art. 71(2): request for a derogation from the national phase by
    30 November 2024. -/
def derogationRequestDeadline : Date := ⟨2024, 11, 30⟩

/-- Art. 70(1) and (2): end of national specific protection and deadline for the Member States'
    list of names, 2 December 2026. -/
def transitionCutOff : Date := ⟨2026, 12, 2⟩

/-- Art. 71(1): the `k`-th report of the Member States (k = 0 for the first), by 2 December 2029
    and every five years thereafter. -/
def memberStateReport (k : Nat) : Date := ⟨2029 + 5 * k, 12, 2⟩

/-- Art. 72(1): the `k`-th Commission implementation report, by 2 December 2030 and every five
    years thereafter. -/
def commissionReview (k : Nat) : Date := ⟨2030 + 5 * k, 12, 2⟩

/-- Art. 72(2): feasibility report on an alert system in the domain name system, by
    2 June 2026. -/
def domainNameReport : Date := ⟨2026, 6, 2⟩

/-- Art. 71(1) and Art. 72(1): each Member State report precedes the Commission review of the
    same cycle by one year. -/
theorem report_before_review (k : Nat) :
    (memberStateReport k).year + 1 = (commissionReview k).year := by
  simp only [memberStateReport, commissionReview]; omega

/-! ## Time limits -/

/-- Helper for Arts. 15, 20, 23, 25, 27 and 33: end (day number) of a time limit of `months`
    months from `event`, moved to the next working day when it falls on a closing day (reuses
    `TradeMark.officeEnd`; see the assumptions). -/
def limitEnd (closed : List Date) (event : Date) (months : Nat) : Nat :=
  TradeMark.officeEnd closed event months

/-- Helper for Arts. 15 to 33: a longer time limit from the same event never ends earlier. -/
theorem limitEnd_mono (closed : List Date) {event : Date} (hv : event.Valid) {m n : Nat}
    (h : m ≤ n) : limitEnd closed event m ≤ limitEnd closed event n :=
  TradeMark.officeEnd_mono closed hv h

/-- Helper for Arts. 15 to 33: a time limit never ends before its calendar date. -/
theorem le_limitEnd (closed : List Date) (event : Date) (months : Nat) :
    (event.addMonths months).toDays ≤ limitEnd closed event months :=
  TradeMark.le_officeEnd closed event months

/-! ## Scope and eligibility (Arts. 3, 4 and 6) -/

/-- Art. 3: the kinds of product relevant to the scope of the Regulation. -/
inductive ProductKind where
  /-- Art. 3(1): craft and industrial products. -/
  | craftIndustrial
  /-- Art. 3(2): agricultural products and foodstuffs (Regulation 1151/2012, now 2024/1143). -/
  | agriculturalOrFood
  /-- Art. 3(2): wines (Regulation 1308/2013). -/
  | wine
  /-- Art. 3(2): spirit drinks (Regulation 2019/787). -/
  | spiritDrink
  deriving DecidableEq, Repr

/-- Art. 3: only craft and industrial products are covered. -/
def inScope : ProductKind → Bool
  | .craftIndustrial => true
  | _ => false

/-- Art. 4(1): how a product is made. -/
structure Making where
  /-- Art. 4(1)(a): produced entirely by hand. -/
  entirelyByHand : Bool
  /-- Art. 4(1)(a): produced with manual or digital tools or by mechanical means. -/
  toolsOrMechanical : Bool
  /-- Art. 4(1)(a): the manual contribution is an important component of the finished product. -/
  manualImportant : Bool
  /-- Art. 4(1)(b): produced in a standardised way, including serial production by machines. -/
  standardised : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1): a craft or industrial product (craft under point (a), industrial under (b)). -/
def Making.isCraftOrIndustrial (m : Making) : Bool :=
  m.entirelyByHand || (m.toolsOrMechanical && m.manualImportant) || m.standardised

/-- Art. 4(4) and Art. 6(1)(c): a production step and whether it takes place in the defined
    geographical area. -/
structure Step where
  /-- Art. 4(4): description of the stage (manufacturing, processing, extracting, cutting...). -/
  name : String
  /-- Art. 6(1)(c): the step takes place in the defined geographical area. -/
  inArea : Bool
  deriving DecidableEq, Repr

/-- Art. 6: the facts that decide whether a product name may be protected. -/
structure Product where
  /-- Art. 3: kind of product. -/
  kind : ProductKind
  /-- Art. 6(1)(a): originates in a specific place, region or country. -/
  originatesInSpecificPlace : Bool
  /-- Art. 6(1)(b): given quality, reputation or other characteristic essentially attributable
      to the geographical origin. -/
  linkWithOrigin : Bool
  /-- Art. 6(1)(c) and Art. 9(1)(e): the production steps. -/
  steps : List Step
  /-- Art. 6(2): the product is contrary to public policy. -/
  contraryToPublicPolicy : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1)(c): at least one production step takes place in the defined area. -/
def Product.stepInArea (p : Product) : Bool := p.steps.any (·.inArea)

/-- Arts. 3 and 6: the product meets the requirements for a geographical indication. -/
def Product.eligible (p : Product) : Bool :=
  inScope p.kind && p.originatesInSpecificPlace && p.linkWithOrigin && p.stepInArea &&
    !p.contraryToPublicPolicy

/-- Art. 6(1)(c): no eligibility without a production step in the area. -/
theorem eligible_needs_step (p : Product) (h : p.eligible = true) : p.stepInArea = true := by
  simp only [Product.eligible, Bool.and_eq_true] at h; exact h.1.2

/-- Art. 6(2): a product contrary to public policy is never eligible. -/
theorem publicPolicy_excluded (p : Product) (h : p.contraryToPublicPolicy = true) :
    p.eligible = false := by
  simp [Product.eligible, h]

/-- Art. 3(2): an agricultural product is outside this Regulation, whatever its link. -/
theorem agricultural_excluded (p : Product) (h : p.kind = .agriculturalOrFood) :
    p.eligible = false := by
  simp [Product.eligible, h, inScope]

/-- Art. 6(1)(c): adding a step can only help (the requirement is "at least one"). -/
theorem eligible_add_step (p : Product) (s : Step) (h : p.eligible = true) :
    ({ p with steps := s :: p.steps }).eligible = true := by
  simp only [Product.eligible, Product.stepInArea, Bool.and_eq_true, Bool.not_eq_true',
    List.any_cons, Bool.or_eq_true] at *
  exact ⟨⟨⟨⟨h.1.1.1.1, h.1.1.1.2⟩, h.1.1.2⟩, Or.inr h.1.2⟩, h.2⟩

/-- Art. 6(1)(c), counterexample to a stricter reading: a product with only its final step in
    the area qualifies, unlike a protected designation of origin. -/
def oneStepProduct : Product :=
  { kind := .craftIndustrial, originatesInSpecificPlace := true, linkWithOrigin := true,
    steps := [⟨"extraction of the stone", false⟩, ⟨"cutting and polishing", true⟩],
    contraryToPublicPolicy := false }

/-- Art. 6: non-vacuity witness, the one-step product is eligible although a step lies outside
    the area. -/
theorem oneStepProduct_eligible :
    oneStepProduct.eligible = true ∧ ¬ oneStepProduct.steps.all (·.inArea) := by decide

/-! ## Applicant, specification and routes (Arts. 7 to 13, 19 to 22) -/

/-- Art. 8: who applies. -/
inductive Applicant where
  /-- Art. 8(1): a producer group (Art. 4(3)). -/
  | producerGroup
  /-- Art. 8(2): a single producer; (a) the only producer willing to apply; (b) the area or the
      product differs appreciably from neighbouring areas. -/
  | singleProducer (onlyWilling distinctArea : Bool)
  /-- Art. 8(4): a local or regional authority or a private entity designated by a Member State;
      the application states the reasons for the designation. -/
  | designated (reasonsStated : Bool)
  deriving DecidableEq, Repr

/-- Art. 8: the applicant is admissible. -/
def Applicant.valid : Applicant → Bool
  | .producerGroup => true
  | .singleProducer w a => w && a
  | .designated r => r

/-- Art. 8(2): both conditions are needed for a single producer. -/
theorem singleProducer_needs_both (w a : Bool) :
    (Applicant.singleProducer w a).valid = true ↔ w = true ∧ a = true := by
  cases w <;> cases a <;> decide

/-- Art. 9(1)(g): packaging in the defined area may be required only with a sufficient
    product-specific justification. -/
def packagingRuleOk (packagingInArea justified : Bool) : Bool := !packagingInArea || justified

/-- Arts. 7, 19, 20 and 21: where the product comes from. -/
inductive Origin where
  /-- A Member State; `derogation`: it holds a derogation under Art. 19(1). -/
  | memberState (derogation : Bool)
  /-- A third country; `internationallyProtected`: protected in the Union under the Geneva Act or
      another international agreement (Art. 21(c), Art. 32(9)). -/
  | thirdCountry (internationallyProtected : Bool)
  deriving DecidableEq, Repr

/-- Art. 21: the registration procedures at Union level. -/
inductive Route where
  /-- Art. 7(1), Art. 21(a): national phase, then Union phase. -/
  | twoPhase
  /-- Art. 7(2), Art. 20, Art. 21(b): direct application to the Office. -/
  | direct
  /-- Art. 21(c), Art. 22(3): application for a third-country indication. -/
  | thirdCountry
  /-- Art. 21(c): protected under the Geneva Act or another international agreement, outside the
      registration procedure. -/
  | international
  deriving DecidableEq, Repr

/-- Arts. 7, 20 and 21: the route an application takes. -/
def route : Origin → Route
  | .memberState false => .twoPhase
  | .memberState true => .direct
  | .thirdCountry false => .thirdCountry
  | .thirdCountry true => .international

/-- Art. 20(7): a third-country indication never goes through the direct procedure. -/
theorem thirdCountry_not_direct (i : Bool) : route (.thirdCountry i) ≠ .direct := by
  cases i <;> decide

/-- Art. 7(1): without a derogation a Union product always goes through the national phase. -/
theorem union_twoPhase : route (.memberState false) = .twoPhase := rfl

/-- Arts. 13(2) and 22: the documents of an application. -/
inductive Doc where
  /-- Art. 9: the product specification. -/
  | productSpecification
  /-- Art. 10: the single document. -/
  | singleDocument
  /-- Art. 11: the accompanying documentation. -/
  | accompanyingDocumentation
  /-- Art. 22(1)(c): declaration of the national competent authority. -/
  | nationalDeclaration
  /-- Art. 22(1)(d): reference to the specification published under Art. 16(2). -/
  | specificationReference
  /-- Art. 22(3)(d): legal proof of protection in the third country. -/
  | proofOfProtection
  /-- Art. 22(3)(e): power of attorney of an agent. -/
  | powerOfAttorney
  deriving DecidableEq, Repr

/-- Art. 13(2): the application lodged with the national competent authority. -/
def nationalDocs : List Doc := [.productSpecification, .singleDocument, .accompanyingDocumentation]

/-- Art. 22(1) to (3): the application lodged with the Office; `represented` for Art. 22(3)(e). -/
def officeDocs (r : Route) (represented : Bool) : List Doc :=
  match r with
  | .twoPhase => [.singleDocument, .accompanyingDocumentation, .nationalDeclaration,
      .specificationReference]
  | .direct => nationalDocs
  | .thirdCountry => nationalDocs ++ [.proofOfProtection] ++
      (if represented then [.powerOfAttorney] else [])
  | .international => []

/-- Art. 22(1): after the national phase the Office receives a reference to the published
    specification, not the specification itself. -/
theorem twoPhase_reference_only (b : Bool) :
    Doc.productSpecification ∉ officeDocs .twoPhase b ∧
      Doc.specificationReference ∈ officeDocs .twoPhase b := by
  cases b <;> decide

/-- Art. 22: the single document is part of every application to the Office. -/
theorem singleDocument_always (r : Route) (b : Bool) (h : r ≠ .international) :
    Doc.singleDocument ∈ officeDocs r b := by
  cases r <;> cases b <;> simp_all [officeDocs, nationalDocs]

/-- Art. 19(1) and Art. 71(2): a derogation request is admissible if made by 30 November 2024
    with evidence of no national specific protection (Art. 4(11)) and an assessment of low local
    interest. -/
def derogationRequestOk (submitted : Date) (noNationalProtection lowLocalInterest : Bool) :
    Bool :=
  decide (submitted.toDays ≤ derogationRequestDeadline.toDays) && noNationalProtection &&
    lowLocalInterest

/-- Art. 20(5): end of the time limit for the assistance of the Member State's single point of
    contact, two months from the Office's request, extendable by two months. -/
def assistanceEnd (closed : List Date) (request : Date) (extended : Bool) : Nat :=
  limitEnd closed request (if extended then 4 else 2)

/-! ## National phase (Arts. 14 to 16) -/

/-- Art. 15(1): the national opposition period set by a Member State, in months, is lawful only if
    it lasts at least two months. -/
def nationalPeriodLawful (months : Nat) : Bool := decide (2 ≤ months)

/-- Art. 15(1): end of the national opposition period of `months` months from publication. -/
def nationalOppositionEnd (closed : List Date) (publication : Date) (months : Nat) : Nat :=
  limitEnd closed publication months

/-- Art. 14(3) and Art. 16(1): outcome of the national phase. -/
inductive NationalOutcome where
  /-- Art. 14(3) or Art. 16(1): rejection. -/
  | rejected
  /-- Art. 16(1): favourable decision; the application goes to the Office. -/
  | submittedToOffice
  deriving DecidableEq, Repr

/-- Arts. 14 and 16: the competent authority rejects an application that does not meet Arts. 6
    and 8 or lacks the information of Arts. 9 to 11 (after the chance to complete it under
    Art. 14(2)), and otherwise decides after the opposition procedure of Art. 15. -/
def nationalPhase (examinationOk requirementsMetAfterOpposition : Bool) : NationalOutcome :=
  if examinationOk && requirementsMetAfterOpposition then .submittedToOffice else .rejected

/-! ## Oppositions (Arts. 15, 20(3), 25 to 27) -/

/-- Art. 15(3) and Art. 26(2): grounds of opposition. -/
inductive Ground where
  /-- Point (a): requirements for protection not met. -/
  | requirementsNotMet
  /-- Point (b): contrary to Art. 42 (generic), Art. 43 (homonym) or Art. 44(2) (reputed mark). -/
  | genericHomonymOrReputedMark
  /-- Point (c): would jeopardise an identical or similar name used in trade, or a trade mark. -/
  | jeopardisesNameOrMark
  /-- Point (c): would jeopardise products legally on the market for `years` years before the
      publication (Art. 15(1) publication nationally, Art. 22(7) publication at Union level). -/
  | jeopardisesProducts (years : Nat)
  deriving DecidableEq, Repr

/-- Art. 15(3)(c) and Art. 26(2)(c): existing products count only after at least five years. -/
def Ground.valid : Ground → Bool
  | .jeopardisesProducts y => decide (5 ≤ y)
  | _ => true

/-- Arts. 15(1), 20(3) and 25(2): who opposes. -/
inductive Residence where
  /-- Established or resident in the Member State of the national phase or of origin. -/
  | nationalPhaseState
  /-- Established or resident in another Member State. -/
  | otherMemberState
  /-- Established or resident in a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Arts. 15(1), 25(2): an opponent. -/
inductive Opponent where
  /-- A competent authority of a Member State or of a third country. -/
  | authority
  /-- A natural or legal person; `legitimateInterest` as required by the text. -/
  | person (residence : Residence) (legitimateInterest : Bool)
  deriving DecidableEq, Repr

/-- Art. 15(1): national opponents, persons with a legitimate interest in the Member State of the
    national phase or of origin. -/
def Opponent.national : Opponent → Bool
  | .person .nationalPhaseState li => li
  | _ => false

/-- Art. 25(2), and Art. 20(3) for the direct procedure: who may oppose before the Office. -/
def Opponent.mayOpposeAtUnion (r : Route) : Opponent → Bool
  | .authority => true
  | .person res li =>
    match r with
    | .twoPhase => li && res != .nationalPhaseState
    | _ => li

/-- Art. 25(2): a national opponent cannot oppose again at Union level after a national phase. -/
theorem national_not_twice (o : Opponent) (h : o.national = true) :
    o.mayOpposeAtUnion .twoPhase = false := by
  cases o with
  | authority => simp [Opponent.national] at h
  | person res li =>
    cases res <;> simp_all [Opponent.national, Opponent.mayOpposeAtUnion]

/-- Art. 20(3): in the direct procedure national opponents may oppose before the Office. -/
theorem national_opposes_direct :
    (Opponent.person .nationalPhaseState true).mayOpposeAtUnion .direct = true := rfl

/-- Art. 25(1): end of the Union opposition period, three months from the Art. 23(7)
    publication. -/
def oppositionEnd (closed : List Date) (publication : Date) : Nat := limitEnd closed publication 3

/-- Art. 27(1): end of the period for a notice of comments, also three months. -/
def commentsEnd (closed : List Date) (publication : Date) : Nat := limitEnd closed publication 3

/-- Arts. 25 and 26: an opposition is admissible if lodged in time by an entitled opponent, with
    all the information of the reasoned statement of Annex III (Art. 26(1)) and at least one valid
    ground. -/
def oppositionAdmissible (closed : List Date) (r : Route) (publication lodged : Date)
    (o : Opponent) (annexIIIComplete : Bool) (grounds : List Ground) : Bool :=
  decide (lodged.toDays ≤ oppositionEnd closed publication) && o.mayOpposeAtUnion r &&
    annexIIIComplete && grounds.any Ground.valid

/-- Art. 27: the opposition and the comments periods coincide. -/
theorem commentsEnd_eq (closed : List Date) (p : Date) :
    commentsEnd closed p = oppositionEnd closed p := rfl

/-- Art. 15(2) and Art. 25(4): end of the period to invite the parties to consultations, two
    months from receipt of the admissible opposition. -/
def invitationEnd (closed : List Date) (receipt : Date) : Nat := limitEnd closed receipt 2

/-- Art. 15(2) and Art. 25(4): maximum length of consultations in months, three plus an extension
    of at most three at joint request. -/
def maxConsultationMonths (extension : Nat) : Nat := 3 + min extension 3

/-- Art. 15(2) and Art. 25(4): consultations never exceed six months. -/
theorem maxConsultationMonths_le (e : Nat) : maxConsultationMonths e ≤ 6 := by
  simp only [maxConsultationMonths]; omega

/-- Art. 25(4): last day of the consultations started on `start`. -/
def consultationEnd (start : Date) (extension : Nat) : Date :=
  start.addMonths (maxConsultationMonths extension)

/-- Art. 25(7): the applicant communicates the outcome within one month of the end of the
    consultations. -/
def outcomeEnd (closed : List Date) (endOfConsultations : Date) : Nat :=
  limitEnd closed endOfConsultations 1

/-! ## Examination and decision at Union level (Arts. 23, 24, 29, 30) -/

/-- Art. 23(3) and (5): target day of the end of the examination, six months from receipt, plus
    the days of suspension while the Advisory Board is consulted. -/
def examinationTarget (receipt : Date) (suspendedDays : Nat) : Nat :=
  (receipt.addMonths 6).toDays + suspendedDays

/-- Art. 23(3) and Art. 24(2): the Office must give the applicant written reasons for a delay
    unless exempted by national proceedings. -/
def mustExplainDelay (receipt : Date) (suspendedDays : Nat) (exemptArt24 : Bool) (today : Date) :
    Bool :=
  !exemptArt24 && decide (examinationTarget receipt suspendedDays < today.toDays)

/-- Art. 23(6): two months to complete or correct the application. -/
def correctionEnd (closed : List Date) (notification : Date) : Nat := limitEnd closed notification 2

/-- Art. 29: the opposition situation when the Office decides. -/
inductive OppositionState where
  /-- Art. 29(2): no admissible opposition. -/
  | none
  /-- Art. 29(3): agreement after consultations; `lawful`: complies with Union law;
      `wellFounded`: assessment under Art. 29(4) if the agreement is not lawful. -/
  | agreement (lawful wellFounded : Bool)
  /-- Art. 29(4): no agreement; `wellFounded`: the Office's assessment for the Union territory. -/
  | noAgreement (wellFounded : Bool)
  deriving DecidableEq, Repr

/-- Art. 29: the decision of the Office (or of the Commission under Art. 30). -/
inductive Decision where
  /-- Registration of the geographical indication. -/
  | register
  /-- Rejection of the application. -/
  | reject
  deriving DecidableEq, Repr

/-- Art. 29: decision on the application. `requirementsMet`: the Art. 23 examination is passed and
    any correction under Art. 23(6) was made in time. -/
def officeDecision (requirementsMet : Bool) : OppositionState → Decision
  | .none => if requirementsMet then .register else .reject
  | .agreement lawful wf =>
    if !requirementsMet then .reject else if lawful then .register
    else if wf then .reject else .register
  | .noAgreement wf => if requirementsMet && !wf then .register else .reject

/-- Art. 29(1): failing requirements always lead to rejection. -/
theorem requirements_fail_reject (s : OppositionState) : officeDecision false s = .reject := by
  cases s <;> simp [officeDecision]

/-- Art. 29(2): without admissible opposition, meeting the requirements means registration. -/
theorem unopposed_register : officeDecision true .none = .register := rfl

/-- Art. 29(4): a well-founded opposition without agreement leads to rejection. -/
theorem wellFounded_reject (r : Bool) : officeDecision r (.noAgreement true) = .reject := by
  cases r <;> rfl

/-- Art. 29(3): a lawful agreement leads to registration, whatever the merits of the
    opposition. -/
theorem lawful_agreement_register (wf : Bool) : officeDecision true (.agreement true wf) = .register :=
  rfl

/-- Art. 30(1): who decides on the application. -/
inductive Decider where
  /-- Art. 29: the Office (Geographical Indications Division, Art. 34). -/
  | office
  /-- Art. 30: the Commission, by implementing act. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 30(1): the Commission may take over before the end of the procedure where registration
    might be contrary to public policy or where registration or rejection might jeopardise the
    Union's trade or external relations; `takesOver` is the Commission's choice. -/
def decider (beforeEnd publicPolicyRisk tradeRisk takesOver : Bool) : Decider :=
  if beforeEnd && (publicPolicyRisk || tradeRisk) && takesOver then .commission else .office

/-- Art. 30(1): without either risk the Office decides. -/
theorem office_without_risk (b t : Bool) : decider b false false t = .office := by
  cases b <;> cases t <;> rfl

/-! ## Transitional periods for other names (Art. 28) -/

/-- Art. 28(1) and (2): facts shown in an admissible opposition. -/
structure TransitionFacts where
  /-- Art. 28(1): an admissible opposition under Art. 15 or 25. -/
  admissibleOpposition : Bool
  /-- Art. 28(1)(a): registration would jeopardise an identical or similar name in trade. -/
  jeopardisesName : Bool
  /-- Art. 28(1)(b): years of legal marketing under the name before the Art. 22(7)
      publication. -/
  yearsMarketed : Nat
  /-- Art. 28(2)(a): years of consistent and fair legal use before the application to the
      Office. -/
  yearsLegalUse : Nat
  /-- Art. 28(2)(b): the purpose was never to profit from the reputation of the GI. -/
  noReputationProfit : Bool
  /-- Art. 28(2)(c): the consumer has not been or could not have been misled. -/
  consumerNotMisled : Bool
  deriving DecidableEq, Repr

/-- Art. 28(1) and (2): the longest transitional period the Office may grant, in years. -/
def maxTransitionYears (f : TransitionFacts) : Nat :=
  if f.admissibleOpposition && (f.jeopardisesName || decide (5 ≤ f.yearsMarketed)) then
    if decide (25 ≤ f.yearsLegalUse) && f.noReputationProfit && f.consumerNotMisled then 15 else 5
  else 0

/-- Art. 28(2): never more than fifteen years. -/
theorem maxTransitionYears_le (f : TransitionFacts) : maxTransitionYears f ≤ 15 := by
  unfold maxTransitionYears; split
  · split <;> omega
  · omega

/-- Art. 28(1): no transitional period without an admissible opposition. -/
theorem no_opposition_no_transition (f : TransitionFacts) (h : f.admissibleOpposition = false) :
    maxTransitionYears f = 0 := by
  simp [maxTransitionYears, h]

/-- Art. 28(4): during a transitional period the country of origin appears clearly and visibly on
    the labelling and, for online sales, in the product description. -/
def transitionalLabellingOk (originOnLabel onlineSale originInOnlineDescription : Bool) : Bool :=
  originOnLabel && (!onlineSale || originInOnlineDescription)

/-- Art. 28(5) and (6): the longest compliance period a Member State may grant, in years: ten,
    after five years of continuous legal use before the application to the national authority,
    invoked in the national opposition (not required for a third-country area). -/
def maxComplianceYears (thirdCountry : Bool) (yearsContinuousUse : Nat)
    (invokedInNationalOpposition : Bool) : Nat :=
  if decide (5 ≤ yearsContinuousUse) && (thirdCountry || invokedInNationalOpposition) then 10
  else 0

/-- Art. 28(5): end of a compliance period of `years` years running from submission to the
    Office, capped at ten years. -/
def complianceEnd (submittedToOffice : Date) (years : Nat) : Date :=
  submittedToOffice.addMonths (12 * min years 10)

/-! ## Amendment and cancellation (Arts. 31, 32) -/

/-- Art. 31(2): the two categories of amendment. -/
inductive AmendmentKind where
  /-- Art. 31(3): Union amendment, with an opposition procedure at Union level. -/
  | union
  /-- Art. 31(5): standard amendment, approved by the Member State or third country (or the Office
      where Art. 20 applies); `temporary` under Art. 31(6). -/
  | standard (temporary : Bool)
  deriving DecidableEq, Repr

/-- Art. 31(3) and (6): the facts of a requested amendment. -/
structure Amendment where
  /-- Art. 31(3): requires a revision of the single document. -/
  revisesSingleDocument : Bool
  /-- Art. 31(3)(a): changes the protected name or its use. -/
  changesName : Bool
  /-- Art. 31(3)(b): risk of undermining the link with the area. -/
  riskToLink : Bool
  /-- Art. 31(3)(c): entails restrictions on marketing. -/
  restrictsMarketing : Bool
  /-- Art. 31(6): temporary change following sanitary measures, natural or man-made disaster or
      adverse weather. -/
  temporaryCause : Bool
  deriving DecidableEq, Repr

/-- Art. 31(3), (5) and (6): classification of an amendment. -/
def Amendment.kind (a : Amendment) : AmendmentKind :=
  if a.revisesSingleDocument && (a.changesName || a.riskToLink || a.restrictsMarketing) then .union
  else .standard a.temporaryCause

/-- Art. 31(3): an amendment that leaves the single document unchanged is never a Union
    amendment. -/
theorem no_revision_standard (a : Amendment) (h : a.revisesSingleDocument = false) :
    a.kind = .standard a.temporaryCause := by
  simp [Amendment.kind, h]

/-- Art. 32: grounds for cancellation. -/
inductive CancellationGround where
  /-- Art. 32(1): registered although generic (Art. 42(1)). -/
  | registeredGeneric
  /-- Art. 32(1): registered contrary to the homonym rules (Art. 43(1) or (2)). -/
  | registeredHomonym
  /-- Art. 32(1): registered although misleading in the light of a reputed mark (Art. 44(2)). -/
  | registeredAgainstReputedMark
  /-- Art. 32(2)(a): compliance with the specification can no longer be ensured. -/
  | complianceNotEnsured
  /-- Art. 32(2)(b): no product placed on the market for `years` consecutive years. -/
  | notMarketed (years : Nat)
  /-- Art. 32(3): request of the applicant in whose name the GI is registered. -/
  | ownerRequest
  deriving DecidableEq, Repr

/-- Art. 32(1): the grounds on which cancellation is mandatory. -/
def CancellationGround.mandatory : CancellationGround → Bool
  | .registeredGeneric | .registeredHomonym | .registeredAgainstReputedMark => true
  | _ => false

/-- Art. 32(2) and (3): the grounds on which cancellation is possible; non-use counts only after
    five consecutive years. -/
def CancellationGround.available : CancellationGround → Bool
  | .notMarketed y => decide (5 ≤ y)
  | _ => true

/-- Art. 32(2): the grounds the Commission or the Office may raise of its own initiative
    (Art. 32(5)). -/
def CancellationGround.ownInitiative : CancellationGround → Bool
  | .complianceNotEnsured => true
  | .notMarketed y => decide (5 ≤ y)
  | _ => false

/-- Art. 32(3) and (4): who may request cancellation on a ground. -/
inductive Requester where
  /-- Art. 32(4): competent authority of a Member State or third country. -/
  | authority
  /-- Art. 32(4): natural or legal person with a legitimate interest. -/
  | interestedPerson
  /-- Art. 32(3): the applicant in whose name the GI is registered. -/
  | owner
  /-- Art. 32(5): the Commission or the Office of its own initiative. -/
  | ownInitiative
  deriving DecidableEq, Repr

/-- Art. 32(3) to (5) and (9): a cancellation procedure may be started. `international`: the GI
    is protected under the Geneva Act or another international agreement. -/
def mayInitiate (international : Bool) (g : CancellationGround) : Requester → Bool
  | .authority | .interestedPerson => !international && g != .ownerRequest && g.available
  | .owner => !international && g.available
  | .ownInitiative => !international && g.ownInitiative

/-- Art. 32(5): the Commission and the Office cannot start a cancellation for a registration
    contrary to Art. 42, 43 or 44(2); that needs a request under Art. 32(4). -/
theorem ownInitiative_not_mandatory (i : Bool) (g : CancellationGround) (h : g.mandatory = true) :
    mayInitiate i g .ownInitiative = false := by
  cases g <;> simp_all [CancellationGround.mandatory, mayInitiate, CancellationGround.ownInitiative]

/-- Art. 32(9): no cancellation under this Regulation of internationally protected GIs. -/
theorem international_not_cancelled (g : CancellationGround) (r : Requester) :
    mayInitiate true g r = false := by
  cases r <;> simp [mayInitiate]

/-! ## Appeals and organisation (Arts. 33 to 35, 37) -/

/-- Art. 33(4): end of the period for the notice of appeal, two months from publication of the
    contested decision. -/
def appealNoticeEnd (closed : List Date) (publication : Date) : Nat := limitEnd closed publication 2

/-- Art. 33(4): end of the period for the statement of grounds, four months from publication. -/
def appealGroundsEnd (closed : List Date) (publication : Date) : Nat :=
  limitEnd closed publication 4

/-- Art. 33(4): an appeal is duly submitted only if the notice and the fee arrive within two
    months, and the grounds within four months. -/
def appealInTime (closed : List Date) (publication notice feePaid grounds : Date) : Bool :=
  decide (notice.toDays ≤ appealNoticeEnd closed publication) &&
    decide (feePaid.toDays ≤ appealNoticeEnd closed publication) &&
    decide (grounds.toDays ≤ appealGroundsEnd closed publication)

/-- Art. 33(4): the grounds period never ends before the notice period. -/
theorem noticeEnd_le_groundsEnd (closed : List Date) {p : Date} (hv : p.Valid) :
    appealNoticeEnd closed p ≤ appealGroundsEnd closed p :=
  limitEnd_mono closed hv (by decide)

/-- Art. 33(2): day (number) on which an uncontested decision of the Office takes effect, the day
    after the end of the period for the notice of appeal. -/
def uncontestedEffect (closed : List Date) (publication : Date) : Nat :=
  appealNoticeEnd closed publication + 1

/-- Art. 33(2): a decision never takes effect before two months have run. -/
theorem uncontestedEffect_after (closed : List Date) (p : Date) :
    (p.addMonths 2).toDays < uncontestedEffect closed p := by
  have := le_limitEnd closed p 2
  simp only [uncontestedEffect, appealNoticeEnd]; omega

/-- Art. 33(6): end of the period for an action before the General Court, two months from
    notification of the decision of the Board of Appeal (see the assumptions). -/
def generalCourtEnd (closed : List Date) (notification : Date) : Nat :=
  limitEnd closed notification 2

/-- Art. 34(2) and Art. 35(4): kinds of decision of the Geographical Indications Division. -/
inductive DivisionMatter where
  /-- Art. 34(1)(c): oppositions. -/
  | opposition
  /-- Art. 34(1)(e): requests for cancellation. -/
  | cancellation
  /-- Art. 34(1)(a), (b), (d): applications, amendments, register entries. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 34(2): number of members deciding; three (one legally qualified) for oppositions and
    cancellations, otherwise one. -/
def panelSize : DivisionMatter → Nat
  | .opposition | .cancellation => 3
  | .other => 1

/-- Art. 35(4): Advisory Board opinions are delivered by three members and are not binding. -/
def advisoryPanelSize : Nat := 3

/-- Art. 35(6): mandates of Advisory Board members last up to five years, renewable. -/
def advisoryMandateLawful (years : Nat) : Bool := decide (years ≤ 5)

/-- Art. 37(5): after a rejection or cancellation the Office keeps the file for ten years. -/
def retentionEnd (rejectionOrCancellation : Date) : Date := rejectionOrCancellation.addMonths 120

/-! ## Temporary and transitional national protection (Arts. 18, 70) -/

/-- Art. 18(1) and (2): temporary national protection granted by a Member State runs from the
    submission to the Office until the decision or the withdrawal. -/
def temporaryProtection (granted : Bool) (submittedToOffice : Date) (ended : Option Date)
    (d : Date) : Bool :=
  granted && decide (submittedToOffice.toDays ≤ d.toDays) &&
    match ended with
    | some e => decide (d.toDays < e.toDays)
    | none => true

/-- Art. 70(2): the Member State's information on a name is in time if given on or before
    2 December 2026. -/
def transitionRequestInTime (informed : Date) : Bool :=
  decide (informed.toDays ≤ transitionCutOff.toDays)

/-- Art. 70(1) and (3): national specific protection subsists on day `d`. Before the cut-off it
    subsists; afterwards only for a name notified in time whose protection the Member State has
    extended, until the registration decision is final. -/
def nationalProtectionSubsists (d : Date) (informed : Option Date) (extended : Bool)
    (finalDecision : Option Date) : Bool :=
  if d.toDays < transitionCutOff.toDays then true
  else
    match informed with
    | none => false
    | some i =>
      transitionRequestInTime i && extended &&
        match finalDecision with
        | some f => decide (d.toDays < f.toDays)
        | none => true

/-- Art. 70(1): without a request national protection is gone on 2 December 2026. -/
theorem no_request_ceases (d : Date) (e : Bool) (f : Option Date)
    (h : transitionCutOff.toDays ≤ d.toDays) : nationalProtectionSubsists d none e f = false := by
  simp only [nationalProtectionSubsists]; split <;> first | omega | rfl

/-- Art. 70(3): where Union protection is granted, it is deemed to start on the day the Member
    State informed the Commission and the Office. -/
def unionProtectionStart (informed : Date) (granted : Bool) : Option Date :=
  if granted && transitionRequestInTime informed then some informed else none

/-- Art. 70(4): a notified name is registered if it complies with Arts. 3, 6, 9 and 10 and is
    not generic; no opposition or notice of comments (Arts. 25 to 27 do not apply). -/
def transitionalRegistration (complies : Bool) (generic : Bool) : Decision :=
  if complies && !generic then .register else .reject

/-- Art. 70(4): generic terms are never registered on the transitional route. -/
theorem transitional_generic (c : Bool) : transitionalRegistration c true = .reject := by
  cases c <;> rfl

/-! ## Conflicts with other names (Arts. 42 to 44) -/

/-- Art. 43(3): names that count as applied for or protected as a GI in the Union. -/
inductive EarlierName where
  /-- Art. 43(3)(a): entered in the Union register. -/
  | registered
  /-- Art. 43(3)(b): applied for, counting only if later entered in the register. -/
  | appliedFor (laterRegistered : Bool)
  /-- Art. 43(3)(c): protected under Regulation (EU) 2019/1753 (Geneva Act). -/
  | geneva
  /-- Art. 43(3)(d): protected under an international agreement of the Union. -/
  | agreement
  deriving DecidableEq, Repr

/-- Art. 43(3): the earlier name counts for the homonym rules. -/
def EarlierName.counts : EarlierName → Bool
  | .appliedFor r => r
  | _ => true

/-- Arts. 42, 43 and 44(2): the facts of the name applied for. -/
structure NameFacts where
  /-- Art. 42 and Art. 4(6): the name is a generic term. -/
  generic : Bool
  /-- Art. 43(1): wholly or partly homonymous with a counting earlier name (Art. 43(3)). -/
  homonymOf : Option EarlierName
  /-- Art. 43(1): sufficient distinction in practice. -/
  sufficientDistinction : Bool
  /-- Art. 43(2): the homonym misleads as to the true origin, even if literally accurate. -/
  homonymMisleads : Bool
  /-- Art. 44(2): misleading as to the identity of the product in the light of a reputed or
      well-known trade mark. -/
  misleadsAgainstReputedMark : Bool
  deriving DecidableEq, Repr

/-- Art. 43(1) and (2): the homonym rules bar registration. -/
def NameFacts.homonymBar (n : NameFacts) : Bool :=
  match n.homonymOf with
  | some e => e.counts && (!n.sufficientDistinction || n.homonymMisleads)
  | none => false

/-- Arts. 42(1), 43 and 44(2): no conflict bars registration of the name. -/
def NameFacts.registrable (n : NameFacts) : Bool :=
  !n.generic && !n.homonymBar && !n.misleadsAgainstReputedMark

/-- Art. 43(2): a misleading homonym is refused even with a sufficient distinction. -/
theorem misleading_homonym_refused (n : NameFacts) (e : EarlierName) (he : e.counts = true)
    (hh : n.homonymOf = some e) (hm : n.homonymMisleads = true) : n.registrable = false := by
  simp [NameFacts.registrable, NameFacts.homonymBar, hh, he, hm]

/-- Art. 43(3)(b): an earlier application that is never registered does not bar. -/
theorem abandoned_application_no_bar (n : NameFacts) (h : n.homonymOf = some (.appliedFor false)) :
    n.homonymBar = false := by
  simp [NameFacts.homonymBar, h, EarlierName.counts]

/-- Art. 44(1) and (4): the position of a trade mark whose use would be contrary to Art. 40. -/
inductive MarkOutcome where
  /-- Art. 44(1) and (3): application refused, registration invalidated on request. -/
  | refuseOrInvalidate
  /-- Art. 44(4): earlier mark in good faith, no invalidity or revocation ground; it may be used
      and renewed alongside the GI. -/
  | coexist
  /-- Art. 44(4) not met (bad faith or a ground under Directive 2015/2436 or Regulation
      2017/1001): no right to coexist under Art. 44(4). -/
  | noCoexistenceRight
  /-- Filed on the very day the GI application reached the Office: neither Art. 44(1) ("after")
      nor Art. 44(4) ("before") applies (see the assumptions). -/
  | sameDay
  /-- Use of the mark is not contrary to Art. 40: Art. 44(1) and (4) do not apply. -/
  | noConflict
  deriving DecidableEq, Repr

/-- Art. 44(1) and (4): compares the trade mark's filing or priority date
    (`TradeMark.precedenceDate`) with the day the GI application reached the Office. -/
def markVsGI (giSubmitted markFiled : Date) (markPriority : Option Date)
    (contraryToArt40 goodFaith invalidityGround : Bool) : MarkOutcome :=
  let p := TradeMark.precedenceDate markFiled markPriority
  if !contraryToArt40 then .noConflict
  else if TradeMark.isEarlier giSubmitted.toDays p then .refuseOrInvalidate
  else if TradeMark.isEarlier p giSubmitted.toDays then
    (if goodFaith && !invalidityGround then .coexist else .noCoexistenceRight)
  else .sameDay

/-- Art. 44(1): a priority date before the GI application saves a mark filed after it. -/
theorem priority_saves (g f p : Date) (hp : p.toDays < g.toDays) :
    markVsGI g f (some p) true true false = .coexist := by
  have h1 : ¬ g.toDays < p.toDays := by omega
  simp [markVsGI, TradeMark.precedenceDate, TradeMark.isEarlier, h1, hp]

/-- Art. 44(1): a mark filed later without priority is refused, whatever the good faith. -/
theorem later_mark_refused (g f : Date) (gf ig : Bool) (h : g.toDays < f.toDays) :
    markVsGI g f none true gf ig = .refuseOrInvalidate := by
  simp [markVsGI, TradeMark.precedenceDate, TradeMark.isEarlier, h]

/-- Art. 44(5): collective, guarantee and certification marks may be used on labels together with
    the GI. -/
inductive MarkType where
  /-- Individual trade mark. -/
  | individual
  /-- Art. 44(5): collective mark (Art. 74 of Regulation 2017/1001). -/
  | collective
  /-- Art. 44(5): guarantee or certification mark (Art. 83 of Regulation 2017/1001). -/
  | certification
  deriving DecidableEq, Repr

/-- Art. 44(5): marks that the text expressly allows on labels together with the GI (the text
    says nothing on individual marks, which are not thereby forbidden). -/
def MarkType.expresslyAllowedWithGI : MarkType → Bool
  | .individual => false
  | _ => true

/-! ## Protection (Arts. 40, 41, 46 to 48) -/

/-- Art. 40(1): the forms of conduct against which a registered GI is protected. -/
inductive Conduct where
  /-- Art. 40(1)(a): direct or indirect commercial use for products not covered; `comparable`:
      comparable products; `exploitsReputation`: exploits, weakens, dilutes or harms the
      reputation. -/
  | commercialUse (comparable exploitsReputation : Bool)
  /-- Art. 40(1)(b) and (2): misuse, imitation or evocation; `link`: a sufficiently direct and
      clear link with the product in the mind of the average European consumer; the true origin
      and expressions such as "style" or "type" do not matter. -/
  | imitation (link trueOriginShown styleOrType : Bool)
  /-- Art. 40(1)(c): false or misleading indication on packaging, advertising, documents or online
      interfaces, or packing in a misleading container. -/
  | falseIndication
  /-- Art. 40(1)(d): any other practice liable to mislead the consumer as to the true origin. -/
  | misleadingPractice (liableToMislead : Bool)
  deriving DecidableEq, Repr

/-- Art. 40(1): the conduct falls within one of the four points. -/
def Conduct.caught : Conduct → Bool
  | .commercialUse c r => c || r
  | .imitation l _ _ => l
  | .falseIndication => true
  | .misleadingPractice m => m

/-- Art. 40(7): the conduct is under point (a) or (b). -/
def Conduct.pointAorB : Conduct → Bool
  | .commercialUse _ _ | .imitation _ _ _ => true
  | _ => false

/-- Art. 41: use of a GI to indicate a part or component of a manufactured product. -/
structure ComponentUse where
  /-- Art. 41(1): the component is a product of a producer entitled under Art. 47. -/
  compliantComponent : Bool
  /-- Art. 41(1): honest commercial practices. -/
  honest : Bool
  /-- Art. 41(1): exploits, weakens, dilutes or harms the reputation of the GI. -/
  harmsReputation : Bool
  /-- Art. 41(2): the GI is used in the sales designation of the manufactured product. -/
  inSalesDesignation : Bool
  /-- Art. 41(2): consent of the applicant in whose name the GI is registered. -/
  consent : Bool
  deriving DecidableEq, Repr

/-- Art. 41: the component use is lawful. -/
def ComponentUse.lawful (c : ComponentUse) : Bool :=
  c.compliantComponent && c.honest && !c.harmsReputation && (!c.inSalesDesignation || c.consent)

/-- Art. 40: a use of the name or a practice in the market. Domain names (Art. 40(3)), goods in
    transit and distance selling (Art. 40(4)) are covered like any other use, so the channel is
    not an input. -/
structure Use where
  /-- Art. 40(1): the conduct. -/
  conduct : Conduct
  /-- Art. 47(1): a producer using the GI for a product compliant with the specification. -/
  entitledUse : Bool
  /-- Art. 40(7): only the generic term contained in a compound GI is used. -/
  onlyGenericComponent : Bool
  /-- Art. 41: use as a part or component. -/
  component : Option ComponentUse
  /-- Art. 44(4): use under an earlier trade mark entitled to coexist. -/
  coexistingMark : Bool
  deriving DecidableEq, Repr

/-- Arts. 40, 41, 44(4) and 47: the use infringes the protection of the GI. -/
def Use.infringes (u : Use) : Bool :=
  u.conduct.caught && !u.entitledUse && !(u.onlyGenericComponent && u.conduct.pointAorB) &&
    !(match u.component with
      | some c => c.lawful
      | none => false) &&
    !u.coexistingMark

/-- Art. 40(1)(b): indicating the true origin or adding "style" or "type" does not avoid
    infringement. -/
theorem trueOrigin_irrelevant (u : Use) (l o s o' s' : Bool) (h : u.conduct = .imitation l o s) :
    u.infringes = ({ u with conduct := .imitation l o' s' }).infringes := by
  simp [Use.infringes, h, Conduct.caught, Conduct.pointAorB]

/-- Art. 40(7): using only the generic term of a compound name is not conduct under
    points (a) and (b). -/
theorem genericComponent_free (u : Use) (h1 : u.onlyGenericComponent = true)
    (h2 : u.conduct.pointAorB = true) : u.infringes = false := by
  simp [Use.infringes, h1, h2]

/-- Art. 40(1)(a): use for a non-comparable product infringes only if it exploits or harms the
    reputation. -/
theorem noncomparable_needs_reputation (u : Use) (h : u.conduct = .commercialUse false false) :
    u.infringes = false := by
  simp [Use.infringes, h, Conduct.caught]

/-- Art. 40(5): the producer group or an entitled producer may prevent third-country goods in
    breach of Art. 40(1) from being brought into the Union without release for free
    circulation. -/
def mayStopTransit (entitled fromThirdCountry breach : Bool) : Bool :=
  entitled && fromThirdCountry && breach

/-- Art. 40(6): once registered, a GI does not become generic in the Union; genericness bars
    only registration (Art. 42(1)) and cancellation needs registration contrary to it
    (Art. 32(1)). -/
def genericBars (registered genericNow : Bool) : Bool := !registered && genericNow

/-- Art. 40(6): a registered GI is immune from later genericness. -/
theorem registered_never_generic (g : Bool) : genericBars true g = false := rfl

/-- Art. 48(5): the Union symbol, the indication and the abbreviation "PGI" may appear only from
    publication of the registration decision under Art. 29(6) or Art. 30(3). -/
def symbolAllowed (decisionPublished : Option Date) (d : Date) : Bool :=
  match decisionPublished with
  | some p => decide (p.toDays ≤ d.toDays)
  | none => false

/-- Art. 48(4): on a manufactured product the symbol goes next to the name of the component,
    clearly identified, and must not suggest that the whole product is protected. -/
def componentSymbolOk (nextToComponentName suggestsWhole : Bool) : Bool :=
  nextToComponentName && !suggestsWhole

/-! ## Controls (Arts. 49 to 60) -/

/-- Art. 51(2): the next self-declaration is due three years after the last one. -/
def nextSelfDeclaration (last : Date) : Date := last.addMonths 36

/-- Art. 51(2): a self-declaration covers day `d` if submitted on or before it, not older than
    three years, and the specification has not since been amended in a way that affects the
    product. -/
def selfDeclarationCurrent (last : Option Date) (d : Date) (amendedSince : Bool) : Bool :=
  match last with
  | some l => decide (l.toDays ≤ d.toDays) &&
      decide (d.toDays ≤ (nextSelfDeclaration l).toDays) && !amendedSince
  | none => false

/-- Art. 51(2): a self-declaration is current on its own day. -/
theorem selfDeclaration_current_on_day {l : Date} (hl : l.Valid) :
    selfDeclarationCurrent (some l) l false = true := by
  have := Date.toDays_le_addMonths hl 36
  simp [selfDeclarationCurrent, nextSelfDeclaration, this]

/-- Arts. 51 to 53: the verification system. -/
inductive Verification where
  /-- Art. 51: self-declaration to the competent authority, with risk-based controls. -/
  | selfDeclaration
  /-- Art. 52: controls before and after placing on the market by the competent authority or
      delegated bodies, with a certificate of authorisation. -/
  | officialControls
  /-- Art. 53: verification before marketing by a third-country authority or a product
      certification body. -/
  | thirdCountryVerification
  deriving DecidableEq, Repr

/-- Arts. 51 to 53: the verification applying to a product; `optsForControls`: the Member State
    has chosen the Art. 52 alternative. -/
def verification (thirdCountry optsForControls : Bool) : Verification :=
  if thirdCountry then .thirdCountryVerification
  else if optsForControls then .officialControls else .selfDeclaration

/-- Art. 55(3): conditions of a written delegation of control tasks to a body or person. -/
structure Delegation where
  /-- Art. 55(3): in writing. -/
  inWriting : Bool
  /-- Art. 55(3)(a): precise description of the tasks and conditions. -/
  preciseTasks : Bool
  /-- Art. 55(3)(b) and (c): expertise, equipment, resources and qualified staff. -/
  competent : Bool
  /-- Art. 55(3)(b)(iii) and (c)(iii): transparent, impartial, free from conflicts of interest. -/
  impartial : Bool
  /-- Art. 55(3)(d): coordination arrangements. -/
  coordination : Bool
  deriving DecidableEq, Repr

/-- Art. 55(3): the delegation is lawful. -/
def Delegation.lawful (d : Delegation) : Bool :=
  d.inWriting && d.preciseTasks && d.competent && d.impartial && d.coordination

/-- Art. 57(1): the delegation must be revoked without delay where the body fails to perform,
    fails to remedy shortcomings, or its independence or impartiality is compromised. -/
def mustRevoke (failing notRemedied compromised : Bool) : Bool := failing || notRemedied || compromised

/-- Art. 59(1): standards for accreditation. -/
inductive Standard where
  /-- EN ISO/IEC 17065 (product certification). -/
  | iso17065
  /-- EN ISO/IEC 17020 (inspection). -/
  | iso17020
  /-- EN ISO/IEC 17025 (testing and calibration). -/
  | iso17025
  /-- Art. 59(1)(b): other suitable, internationally recognised standard. -/
  | otherRecognised
  deriving DecidableEq, Repr

/-- Art. 59(2): accreditation by a body recognised under Regulation 765/2008 and member of the
    European co-operation for Accreditation, or for third-country bodies by an IAF or ILAC
    member. -/
def accreditationOk (thirdCountryBody accreditorEA accreditorIAForILAC : Bool) : Bool :=
  if thirdCountryBody then accreditorIAForILAC else accreditorEA

/-- Art. 60(1): online information on products accessible from the Union that contravenes
    Arts. 40 and 41 is illegal content under the Digital Services Act (Art. 3(h) of Regulation
    2022/2065). -/
def illegalContent (contravenes accessibleInUnion : Bool) : Bool := contravenes && accessibleInUnion

/-! ## Fees (Art. 65) -/

/-- Art. 65(3) and (4): procedures before the Office. -/
inductive OfficeProcedure where
  /-- Art. 21(a): Union phase after a national phase. -/
  | twoPhaseRegistration
  /-- Art. 65(3)(a): direct registration (Art. 20). -/
  | directRegistration
  /-- Art. 65(3)(b): third-country registration (Art. 21(c)). -/
  | thirdCountryRegistration
  /-- Art. 65(3)(c): appeal (Art. 33). -/
  | appeal
  /-- Art. 65(4): amendment of a GI registered by the given route. -/
  | amendment (registeredBy : Route)
  /-- Art. 65(4): cancellation of a GI registered by the given route. -/
  | cancellation (registeredBy : Route)
  deriving DecidableEq, Repr

/-- Art. 65(3): the Office shall charge a fee. -/
def officeMustCharge : OfficeProcedure → Bool
  | .directRegistration | .thirdCountryRegistration | .appeal => true
  | _ => false

/-- Art. 65(3) and (4): the Office may charge a fee (amounts set by implementing acts,
    Art. 65(6)). -/
def officeMayCharge : OfficeProcedure → Bool
  | .amendment r | .cancellation r => r == .direct || r == .thirdCountry
  | p => officeMustCharge p

/-- Art. 65: the Union phase after a national phase is free at the Office (national fees under
    Art. 65(1) remain possible); recital 70 says so expressly. -/
theorem twoPhase_free : officeMayCharge .twoPhaseRegistration = false := rfl

/-- Art. 65(4): no Office fee for amending a GI registered after a national phase. -/
theorem twoPhase_amendment_free : officeMayCharge (.amendment .twoPhase) = false := rfl

/-! ### Art. 68 of 32023R2411: committee procedure -/

/-- Art. 68(1) of 32023R2411: the Commission is assisted by the Committee for Craft and Industrial Geographical Indications, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art68Committee : String := "the Committee for Craft and Industrial Geographical Indications"

/-- Art. 68(2) of 32023R2411: where reference is made to that paragraph, Art. 5 of Regulation (EU)
    No 182/2011 applies, that is the examination procedure. -/
def art68ExaminationProcedure : Bool := true

/-- Art. 68(2) of 32023R2411: no provision that a missing opinion bars adoption. -/
def art68NoOpinionBars : Bool := false

end EuLaw.IP.CraftGI

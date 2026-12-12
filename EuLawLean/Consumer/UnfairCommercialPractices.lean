import EuLawLean.Consumer.UnfairTerms
import EuLawLean.Time.Reg1182_71

/-!
# Directive 2005/29/EC on unfair business-to-consumer commercial practices

ELI: <https://eur-lex.europa.eu/eli/dir/2005/29/oj>. Consolidated text of 27 September 2026
(02005L0029-20260927), retrieved from CELLAR on 11 December 2026. The Directive has been amended
by:

* Directive (EU) 2019/2161 (the "Omnibus" Directive): definitions of ranking and online
  marketplace (Art. 2(m) and (n)), Art. 3(5) and (6), dual quality (Art. 6(2)(c)), material
  information on online marketplaces, rankings and reviews (Art. 7(4)(f), 7(4a), 7(6)), consumer
  redress (Art. 11a), penalties (Art. 13) and Annex I, points 11a and 23a to 23c. Member States
  apply those measures from 28 May 2022 (Art. 7(1), second subparagraph, of Directive 2019/2161).
* Directive (EU) 2024/825 on empowering consumers for the green transition: definitions in
  Art. 2(ca) and (o) to (w), Art. 6(1)(b) (environmental, social and circularity
  characteristics), Art. 6(2)(d) and (e), Art. 7(7) and Annex I, points 2a, 4a to 4c, 10a and
  23d to 23j. Member States apply those measures from 27 September 2026 (Art. 4(1), second
  subparagraph, of Directive 2024/825).

Pending: the Digital Fairness Act proposal recorded in `EuLaw.Consumer.UnfairTerms` is reported
to amend this Directive as well; it is not adopted and is not modelled.

## Modelled

* Arts. 19 and 20: entry into force on 12 June 2005 (the day after publication in OJ L 149 of
  11 June 2005), application from 12 December 2007; the three versions of the text by date.
* Art. 2(a), (b), (d): consumer, trader, business-to-consumer commercial practice; Art. 3(1),
  (4) and (10): scope (before, during and after a transaction; a conflicting Union rule on a
  specific aspect prevails; precious metal hallmarking is excluded).
* Art. 4 and Art. 5(5), as read in VTB-VAB (C-261/07, paras. 56 and 61, and operative part):
  full harmonisation; a national per se prohibition of a practice not listed in Annex I is
  precluded, except in the fields left open by Art. 3(3), (5), (8), (9) and (10). Art. 3(5) has
  two versions: as originally adopted, a six-year transitional derogation from 12 June 2007 for
  stricter national rules implementing minimum harmonisation directives (ended 12 June 2013);
  as replaced by Directive 2019/2161, national rules on unsolicited home visits and excursions.
* Art. 5(2) and (3): the benchmark consumer (average consumer, average member of a targeted
  group, average member of a vulnerable group where the trader could foresee the effect).
* Art. 5(2)(b) with Art. 2(e) and (k): material distortion and transactional decision.
* Art. 6: misleading actions (6(1) elements (a) to (g); 6(2)(a) to (e), including dual quality
  in 6(2)(c) from 28 May 2022 and the environmental points (d) and (e) from 27 September 2026).
* Art. 7: misleading omissions, the material information of an invitation to purchase
  (Art. 2(i), Art. 7(4)(a) to (f)), ranking parameters (Art. 7(4a)), Union information
  requirements (Art. 7(5)), reviews (Art. 7(6)), sustainability comparison tools (Art. 7(7)),
  limits of the medium (Art. 7(3)) and commercial intent (Art. 7(2)). Ving Sverige (C-122/10,
  operative part, points 1, 2 and 4): an invitation to purchase exists as soon as the information
  on the product and its price suffices for a transactional decision, without any actual
  opportunity to purchase; an entry-level price may be enough; referring to a website may make
  information available by other means.
* Arts. 8 and 9: aggressive practices (harassment, coercion, physical force, undue influence;
  the Art. 9 factors are recorded but the finding of a means is an input).
* Art. 5(4) and (5) and Annex I: the 47 practices of the blacklist (31 original, 4 added by
  2019/2161, 12 added by 2024/825), each with the version that introduced it; a listed practice is
  unfair without any case-by-case assessment. Concrete checks for points 4c, 14, 20 and 23b.
  For point 14 the promise of profit must depend on introducing consumers, and the compensation
  must be funded principally by new members' contributions. Any amount of financial
  consideration can qualify. An indirect financial link can suffice.
  [4finance, C-515/12, paras. 20 to 33](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62012CJ0515),
  [Loterie Nationale, C-667/15, paras. 19 and 27 to 34](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62015CJ0667).
* The order of the test: Annex I, then misleading (Arts. 6 and 7) or aggressive (Arts. 8 and 9)
  practices, then the general clause of Art. 5(2). Following CHS Tour Services (C-435/11,
  operative part), a practice that meets Art. 6(1) is unfair without any separate finding that it
  is contrary to professional diligence.
* Art. 10: recourse to code owners is additional to court or administrative proceedings.
* Art. 11(1) and (2): standing of persons with a legitimate interest (including competitors) and
  cessation or prohibition orders without proof of loss, intention or negligence.
* Art. 11a: consumer redress (compensation, and where relevant price reduction or termination),
  from 28 May 2022.
* Art. 12: the trader may be required to substantiate factual claims; claims not substantiated
  may be treated as inaccurate.
* Art. 13: penalties; the criteria of Art. 13(2); for penalties under Art. 21 of Regulation (EU)
  2017/2394 the maximum fine is at least 4 % of annual turnover in the Member States concerned
  (Art. 13(3)), or at least EUR 2 million where turnover information is not available
  (Art. 13(4)); the optional restriction of fines to Arts. 6 to 9 and Annex I and to continued use
  of a practice found unfair (Art. 13(3), second sentence); notification by 28 November 2021
  (Art. 13(5)). Art. 13(3) and (4) use the same wording as Art. 8b(4) and (5) of Directive 93/13
  (both inserted by Directive 2019/2161), so the rule of `EuLaw.Consumer.UnfairTerms` is reused.

## Assumptions

* The `.original` version is the consolidated text without the insertions of Directives
  2019/2161 and 2024/825. It was checked against the original text (32005L0029) for Art. 3(5)
  and (6) (transitional derogation, modelled as a separate field), Art. 6(2), Art. 7(4) and
  Art. 13 (originally only effective, proportionate and dissuasive penalties, without the
  turnover floors). Art. 11a did not exist before 28 May 2022.
* The Art. 3(5) derogation "for a period of six years from 12 June 2007" is computed with
  Regulation 1182/71 (Art. 3(1) and 3(2)(c)): its last day is 12 June 2013.
* Art. 6(1) defines a misleading action as one that causes or is likely to cause a transactional
  decision, so a practice cannot be "misleading but not unfair" under Art. 6(1); the counterexample
  proved is that false information without a transactional decision is neither misleading nor
  unfair, while the same facts listed in Annex I are unfair.
* Evaluative findings are Boolean inputs: deception, impairment of the ability to take an informed
  decision, impairment of freedom of choice, the transactional decision ("causes or is likely to
  cause"), the use of harassment, coercion or undue influence, contrariety to professional
  diligence. Each consumer-side finding is given for each benchmark consumer (`effectOn`), and
  the assessment reads it for the benchmark that Art. 5(2) and (3) select.
* Art. 5(3) applies only where the practice distorts the behaviour of the vulnerable group alone
  and the trader could reasonably foresee it; otherwise the average consumer (or the average member
  of the targeted group) is the benchmark. The proviso on exaggerated statements not meant to be
  taken literally is left to the deception finding.
* An item of information is "omitted" when it is not given, not apparent from the context and not
  made available by other means in the sense of Art. 7(3); "unclear" covers the forms listed in
  Art. 7(2).
* The original wording of Art. 7(4)(d) also listed the complaint handling policy; that point is
  represented in all versions by the same item.
* Annex I, point 14: for a complete breakdown of the promised compensation, the model uses
  a strict majority of its funding as a numerical reading of “primarily”. Count each source
  once, including sponsor funds. The judgments set no numerical threshold. For schemes such as
  a pooled drawing with capped winnings, the caller can instead supply the court's factual
  finding on principal funding, including an established indirect link.
* Annex I, point 20: any amount payable beyond the unavoidable costs of responding and of
  delivery defeats a "free" description.
* Art. 13 amounts are in whole euros, as in `UnfairTerms` whose rule is reused: the smallest
  compliant maximum is 4 % of turnover rounded up.

Not modelled: Art. 1 (purpose), Art. 3(2), (6) and (7) (without prejudice clauses and
notification), Art. 11(2) accelerated procedure and publication orders, Art. 11(3), Arts. 14 to
16 (amendments to other acts), Arts. 17, 18 and 21, Annex II (only as an input in Art. 7(5)).
-/

namespace EuLaw.Consumer.UnfairCommercialPractices

open EuLaw.Time

/-! ## Versions and dates: Arts. 19 and 20 -/

/-- The versions of the Directive: the original text, the text as amended by Directive (EU)
    2019/2161 (applicable from 28 May 2022) and by Directive (EU) 2024/825 (applicable from
    27 September 2026). -/
inductive Version where
  | original
  | omnibus
  | greenTransition
  deriving DecidableEq, Repr

/-- Helper for Art. 19 and the amending Directives: chronological rank of a version. -/
def Version.rank : Version → Nat
  | .original => 0
  | .omnibus => 1
  | .greenTransition => 2

/-- Helper for Art. 19 and the amending Directives: version `v` includes the amendments of `w`. -/
def Version.atLeast (v w : Version) : Bool := decide (w.rank ≤ v.rank)

/-- Art. 20: entry into force on the day following publication (OJ L 149 of 11 June 2005). -/
def entryIntoForce : Date := ⟨2005, 6, 12⟩

/-- Art. 19, first paragraph: transposition by 12 June 2007. -/
def transpositionDeadline : Date := ⟨2007, 6, 12⟩

/-- Art. 19, second paragraph: the national measures apply by 12 December 2007. -/
def applicationDate : Date := ⟨2007, 12, 12⟩

/-- Art. 7(1) of Directive 2019/2161: the amendments apply from 28 May 2022. -/
def omnibusDate : Date := ⟨2022, 5, 28⟩

/-- Art. 4(1) of Directive 2024/825: the amendments apply from 27 September 2026. -/
def greenTransitionDate : Date := ⟨2026, 9, 27⟩

/-- Art. 19: the national rules apply on day `d`. -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-- The version applicable on day `d` (Art. 19; Directives 2019/2161 and 2024/825). -/
def versionAt (d : Date) : Version :=
  if greenTransitionDate ≤ d then .greenTransition
  else if omnibusDate ≤ d then .omnibus
  else .original

/-! ## Scope: Arts. 2 and 3 -/

/-- Art. 3(1): the Directive applies before, during and after a commercial transaction. -/
inductive Stage where
  | before
  | during
  | after
  deriving DecidableEq, Repr

/-- The facts that determine whether a practice falls within the Directive (Arts. 2 and 3). -/
structure Scope where
  /-- Art. 2(a): the person reached is a natural person. -/
  naturalPerson : Bool := true
  /-- Art. 2(a): acting for purposes outside his trade, business, craft or profession. -/
  outsideTrade : Bool := true
  /-- Art. 2(b): the practice is that of a trader acting for trade purposes, or of anyone acting
      in the name of or on behalf of a trader. -/
  traderForTrade : Bool := true
  /-- Art. 2(d): directly connected with the promotion, sale or supply of a product. -/
  directlyConnected : Bool := true
  /-- Art. 3(1): stage of the practice. -/
  stage : Stage := .before
  /-- Art. 3(4): another Union rule regulates the specific aspect and conflicts with the
      Directive. -/
  conflictingUnionRule : Bool := false
  /-- Art. 3(10): certification and indication of the fineness of precious metal articles. -/
  preciousMetalHallmark : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(a): consumer. -/
def isConsumer (s : Scope) : Bool := s.naturalPerson && s.outsideTrade

/-- Art. 2(b) and (d): business-to-consumer commercial practice. -/
def isCommercialPractice (s : Scope) : Bool := s.traderForTrade && s.directlyConnected

/-- Art. 3(1), (4) and (10): the Directive applies to the practice. -/
def inScope (s : Scope) : Bool :=
  isConsumer s && isCommercialPractice s && !s.conflictingUnionRule && !s.preciousMetalHallmark

/-- Fields of national rules (Art. 3(3), (5), (8), (9), (10) and Art. 4). -/
inductive Field where
  /-- Any field approximated by the Directive (Art. 4). -/
  | general
  /-- Art. 3(5) as originally adopted: national provisions more restrictive or prescriptive than
      the Directive that implement directives containing minimum harmonisation clauses. -/
  | minimumHarmonisationTransition
  /-- Art. 3(9): financial services as defined in Directive 2002/65/EC. -/
  | financialServices
  /-- Art. 3(9): immovable property. -/
  | immovableProperty
  /-- Art. 3(5) as amended by Directive 2019/2161: unsolicited visits to the consumer's home and
      excursions. -/
  | unsolicitedVisits
  /-- Art. 3(3): health and safety aspects of products. -/
  | healthSafety
  /-- Art. 3(8): regulated professions. -/
  | regulatedProfession
  /-- Art. 3(10): fineness of precious metal articles. -/
  | preciousMetal
  deriving DecidableEq, Repr

/-- Art. 3(5) as originally adopted: the transitional derogation runs for six years from
    12 June 2007; its last day under Art. 3(1) and 3(2)(c) of Regulation 1182/71 is
    12 June 2013 (a Wednesday). -/
def transitionalDerogationEnd : Nat := Reg1182_71.Period.lastDay ⟨2007, 6, 12⟩ (.years 6)

/-- Art. 4, Art. 5(5) and Art. 3: whether a national rule stricter than the Directive (in
    particular one prohibiting per se, without case-by-case assessment, a practice not listed in
    Annex I) is compatible with the Directive on day `d`. In the general field it is precluded
    (VTB-VAB, C-261/07, paras. 56 and 61 and operative part). `conditionsMet` stands for the
    conditions of the field concerned:
    * original Art. 3(5): the provision is essential for adequate consumer protection and
      proportionate; available only until 12 June 2013;
    * Art. 3(5) as amended by Directive 2019/2161, from 28 May 2022: proportionate,
      non-discriminatory and justified on grounds of consumer protection, and not prohibiting the
      sales channel as such (recital 55 of Directive 2019/2161).
    The fields of Art. 3(3), (8), (9) and (10) are left open without condition. -/
def perSeBanCompatible (d : Date) (f : Field) (conditionsMet : Bool) : Bool :=
  match f with
  | .general => false
  | .minimumHarmonisationTransition =>
    decide (d.toDays ≤ transitionalDerogationEnd) && conditionsMet
  | .financialServices => true
  | .immovableProperty => true
  | .unsolicitedVisits => decide (omnibusDate ≤ d) && conditionsMet
  | .healthSafety => true
  | .regulatedProfession => true
  | .preciousMetal => true

/-! ## The benchmark consumer: Art. 5(2)(b) and 5(3) -/

/-- Art. 5(2)(b) and (3): whose behaviour the practice is assessed against. -/
inductive Benchmark where
  /-- Art. 5(2)(b): the average consumer whom the practice reaches or to whom it is addressed. -/
  | averageConsumer
  /-- Art. 5(2)(b): the average member of the group to which the practice is directed. -/
  | averageGroupMember
  /-- Art. 5(3): the average member of a clearly identifiable vulnerable group. -/
  | averageVulnerableMember
  deriving DecidableEq, Repr

/-- Art. 5(3): grounds of particular vulnerability. -/
inductive Vulnerability where
  | mentalOrPhysicalInfirmity
  | age
  | credulity
  deriving DecidableEq, Repr

/-- The audience of a practice (Art. 5(2)(b) and (3)). -/
structure Audience where
  /-- Art. 5(2)(b): the practice is directed to a particular group of consumers. -/
  directedAtGroup : Bool := false
  /-- Art. 5(3): the practice is likely to distort only the behaviour of a clearly identifiable
      group particularly vulnerable on this ground. -/
  vulnerableOnly : Option Vulnerability := none
  /-- Art. 5(3): the trader could reasonably be expected to foresee that effect. -/
  foreseeable : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(2)(b) and (3): the benchmark consumer. -/
def benchmark (a : Audience) : Benchmark :=
  match a.vulnerableOnly with
  | some _ =>
    if a.foreseeable then .averageVulnerableMember
    else if a.directedAtGroup then .averageGroupMember else .averageConsumer
  | none => if a.directedAtGroup then .averageGroupMember else .averageConsumer

/-- The effect of a practice on a benchmark consumer (Art. 2(e) and (k), Arts. 6 to 8). -/
structure Effect where
  /-- Art. 6(1): the practice deceives or is likely to deceive, even if factually correct. -/
  deceived : Bool := false
  /-- Art. 2(e): it appreciably impairs the ability to make an informed decision. -/
  informedDecisionImpaired : Bool := false
  /-- Art. 8: it significantly impairs freedom of choice or conduct. -/
  freedomImpaired : Bool := false
  /-- Art. 2(k): it causes or is likely to cause a transactional decision the consumer would not
      have taken otherwise. -/
  transactionalDecision : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(e): material distortion of the economic behaviour. -/
def materiallyDistorts (e : Effect) : Bool := e.informedDecisionImpaired && e.transactionalDecision

/-! ## Misleading actions: Art. 6 -/

/-- Art. 6(1)(a) to (g): the elements to which false or deceptive information relates. -/
inductive Element where
  /-- Art. 6(1)(a). -/
  | existenceOrNature
  /-- Art. 6(1)(b), including environmental, social and circularity aspects from 2026. -/
  | mainCharacteristics
  /-- Art. 6(1)(c). -/
  | commitmentsMotivesSponsorship
  /-- Art. 6(1)(d). -/
  | price
  /-- Art. 6(1)(e). -/
  | needForService
  /-- Art. 6(1)(f). -/
  | traderAttributes
  /-- Art. 6(1)(g). -/
  | consumerRights
  deriving DecidableEq, Repr

/-- Art. 6(2)(b): a commitment in a code of conduct. -/
structure CodeCommitment where
  /-- Art. 6(2)(b)(i): firm, not aspirational, and verifiable. -/
  firmAndVerifiable : Bool := false
  /-- Art. 6(2)(b)(ii): the trader indicates that he is bound by the code. -/
  traderIndicatesBound : Bool := false
  /-- The trader does not comply with the commitment. -/
  breached : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(2)(c): marketing of a good as identical across Member States. -/
structure DualQuality where
  /-- Marketed in one Member State as identical to a good marketed in other Member States. -/
  marketedAsIdentical : Bool := false
  /-- The good has significantly different composition or characteristics. -/
  significantlyDifferent : Bool := false
  /-- The difference is justified by legitimate and objective factors. -/
  objectivelyJustified : Bool := false
  deriving DecidableEq, Repr

/-- The trader-side facts of a possible misleading action (Art. 6). -/
structure Action where
  /-- Art. 6(1): the practice contains false information. -/
  falseInformation : Bool := false
  /-- Art. 6(1)(a) to (g): the elements concerned. -/
  elements : List Element := []
  /-- Art. 6(2)(a): confusion with a competitor's products or marks. -/
  confusion : Bool := false
  /-- Art. 6(2)(b). -/
  code : CodeCommitment := {}
  /-- Art. 6(2)(c). -/
  dualQuality : DualQuality := {}
  /-- Art. 6(2)(d): environmental claim on future performance without a verified plan. -/
  futureEnvClaimWithoutPlan : Bool := false
  /-- Art. 6(2)(e): advertising irrelevant benefits. -/
  irrelevantBenefits : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(2)(b): non-compliance with a firm commitment of a code the trader says binds him. -/
def codeBreach (c : CodeCommitment) : Bool :=
  c.firmAndVerifiable && c.traderIndicatesBound && c.breached

/-- Art. 6(2)(c): dual quality not justified by legitimate and objective factors. -/
def dualQualityBreach (q : DualQuality) : Bool :=
  q.marketedAsIdentical && q.significantlyDifferent && !q.objectivelyJustified

/-- Art. 6(1): false or deceptive information on an element, causing a transactional
    decision. -/
def art6_1 (a : Action) (e : Effect) : Bool :=
  (a.falseInformation || e.deceived) && !a.elements.isEmpty && e.transactionalDecision

/-- Art. 6(2)(a) to (e): a listed feature of the practice, by version. -/
def art6_2Feature (v : Version) (a : Action) : Bool :=
  a.confusion || codeBreach a.code
    || (v.atLeast .omnibus && dualQualityBreach a.dualQuality)
    || (v.atLeast .greenTransition && (a.futureEnvClaimWithoutPlan || a.irrelevantBenefits))

/-- Art. 6(1) and (2): misleading action. -/
def misleadingAction (v : Version) (a : Action) (e : Effect) : Bool :=
  art6_1 a e || (art6_2Feature v a && e.transactionalDecision)

/-! ## Misleading omissions: Art. 7 -/

/-- Items of material information (Art. 7). -/
inductive InfoItem where
  /-- Art. 7(4)(a). -/
  | mainCharacteristics
  /-- Art. 7(4)(b). -/
  | traderIdentityAddress
  /-- Art. 7(4)(c). -/
  | price
  /-- Art. 7(4)(d). -/
  | paymentDeliveryPerformance
  /-- Art. 7(4)(e). -/
  | withdrawalRight
  /-- Art. 7(4)(f). -/
  | marketplaceTraderStatus
  /-- Art. 7(4a). -/
  | rankingParameters
  /-- Art. 7(5) and Annex II. -/
  | unionLawRequirement
  /-- Art. 7(6). -/
  | reviewVerification
  /-- Art. 7(7). -/
  | comparisonMethod
  /-- Art. 7(2): the commercial intent. -/
  | commercialIntent
  deriving DecidableEq, Repr

/-- The communication in which information may be omitted (Art. 2(i) and Art. 7). -/
structure Communication where
  /-- Art. 2(i): indicates characteristics of the product (a verbal or visual reference may
      suffice, Ving Sverige, C-122/10, point 3). -/
  indicatesCharacteristics : Bool := false
  /-- Art. 2(i): indicates the price (an entry-level price may suffice, Ving Sverige, point 2). -/
  indicatesPrice : Bool := false
  /-- Art. 2(i): the information enables a transactional decision. -/
  enablesDecision : Bool := false
  /-- An actual opportunity to purchase is offered; irrelevant (Ving Sverige, point 1). -/
  purchaseOpportunity : Bool := false
  /-- Art. 7(4)(d): the arrangements depart from professional diligence. -/
  arrangementsDepart : Bool := false
  /-- Art. 7(4)(e): the product or transaction involves a right of withdrawal. -/
  withdrawalRight : Bool := false
  /-- Art. 7(4)(f): the product is offered on an online marketplace (Art. 2(n)). -/
  onlineMarketplace : Bool := false
  /-- Art. 7(4a): the trader lets consumers search products of different traders or
      consumers. -/
  searchFunction : Bool := false
  /-- Art. 7(4a), last sentence: the trader is a provider of an online search engine. -/
  onlineSearchEngine : Bool := false
  /-- Art. 7(6): the trader provides access to consumer reviews. -/
  reviewsAccess : Bool := false
  /-- Art. 7(7): the trader compares products on environmental, social or circularity
      aspects. -/
  sustainabilityComparison : Bool := false
  /-- Art. 7(5): Union law sets information requirements for the communication. -/
  unionInfoRequirement : Bool := false
  /-- Art. 7(2): the commercial intent is not apparent from the context. -/
  commercialIntentNotApparent : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(i): invitation to purchase; no actual opportunity to purchase is required (Ving
    Sverige, C-122/10, operative part, point 1). -/
def invitationToPurchase (c : Communication) : Bool :=
  c.indicatesCharacteristics && c.indicatesPrice && c.enablesDecision

/-- Art. 7(4) to (7) and 7(2): the information regarded as material, by version. -/
def materialItems (v : Version) (c : Communication) : List InfoItem :=
  (if invitationToPurchase c then
      [.mainCharacteristics, .traderIdentityAddress, .price]
      ++ (if c.arrangementsDepart then [.paymentDeliveryPerformance] else [])
      ++ (if c.withdrawalRight then [.withdrawalRight] else [])
      ++ (if v.atLeast .omnibus && c.onlineMarketplace then [.marketplaceTraderStatus] else [])
    else [])
  ++ (if v.atLeast .omnibus && c.searchFunction && !c.onlineSearchEngine then
        [.rankingParameters] else [])
  ++ (if c.unionInfoRequirement then [.unionLawRequirement] else [])
  ++ (if v.atLeast .omnibus && c.reviewsAccess then [.reviewVerification] else [])
  ++ (if v.atLeast .greenTransition && c.sustainabilityComparison then
        [.comparisonMethod] else [])
  ++ (if c.commercialIntentNotApparent then [.commercialIntent] else [])

/-- How the trader dealt with information (Art. 7(1) to (3)). -/
structure Omission where
  /-- Art. 7(1) and (3): items neither given, nor apparent from the context, nor made available by
      other means (a website reference may suffice, Ving Sverige, C-122/10, point 4). -/
  omitted : List InfoItem := []
  /-- Art. 7(2): items hidden or given in an unclear, unintelligible, ambiguous or untimely
      manner. -/
  unclear : List InfoItem := []
  /-- Art. 7(1): other information the average consumer needs, according to the context, is
      omitted. -/
  otherNeededOmitted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): misleading omission. -/
def misleadingOmission (v : Version) (c : Communication) (o : Omission) (e : Effect) : Bool :=
  ((materialItems v c).any (fun i => o.omitted.contains i || o.unclear.contains i)
      || o.otherNeededOmitted)
    && e.transactionalDecision

/-! ## Aggressive practices: Arts. 8 and 9 -/

/-- Art. 8: the means of an aggressive practice. -/
inductive Means where
  | harassment
  | coercion
  | physicalForce
  /-- Art. 2(j). -/
  | undueInfluence
  deriving DecidableEq, Repr

/-- Art. 9(a) to (e): factors taken into account in determining the means. -/
inductive Factor where
  /-- Art. 9(a). -/
  | timingLocationNaturePersistence
  /-- Art. 9(b). -/
  | threateningLanguage
  /-- Art. 9(c). -/
  | exploitingMisfortune
  /-- Art. 9(d). -/
  | nonContractualBarriers
  /-- Art. 9(e). -/
  | unlawfulThreat
  deriving DecidableEq, Repr

/-- The facts of a possible aggressive practice (Arts. 8 and 9). -/
structure Aggression where
  /-- Art. 8: means found, in the light of the Art. 9 factors. -/
  means : List Means := []
  /-- Art. 9: the factors present. -/
  factors : List Factor := []
  deriving DecidableEq, Repr

/-- Art. 8: aggressive practice. -/
def aggressive (g : Aggression) (e : Effect) : Bool :=
  !g.means.isEmpty && e.freedomImpaired && e.transactionalDecision

/-- Art. 5(2): the general clause. -/
def generalClause (contraryToDiligence : Bool) (e : Effect) : Bool :=
  contraryToDiligence && materiallyDistorts e

/-! ## Annex I: practices unfair in all circumstances -/

/-- Annex I: commercial practices which are in all circumstances considered unfair. Points 1 to
    23j are misleading, points 24 to 31 aggressive. -/
inductive BlacklistItem where
  /-- Annex I, point 1: falsely claiming to be a signatory to a code of conduct. -/
  | p1
  /-- Annex I, point 2: displaying a trust or quality mark without authorisation. -/
  | p2
  /-- Annex I, point 2a: sustainability label not based on a certification scheme or public. -/
  | p2a
  /-- Annex I, point 3: false claim of endorsement of a code of conduct. -/
  | p3
  /-- Annex I, point 4: false claim of approval, endorsement or authorisation. -/
  | p4
  /-- Annex I, point 4a: generic environmental claim without recognised excellent performance. -/
  | p4a
  /-- Annex I, point 4b: environmental claim on the whole product or business for one aspect. -/
  | p4b
  /-- Annex I, point 4c: neutral, reduced or positive impact claim based on offsetting. -/
  | p4c
  /-- Annex I, point 5: bait advertising. -/
  | p5
  /-- Annex I, point 6: bait and switch. -/
  | p6
  /-- Annex I, point 7: false limited-time availability. -/
  | p7
  /-- Annex I, point 8: after-sales service in another language without disclosure. -/
  | p8
  /-- Annex I, point 9: impression that a product can legally be sold when it cannot. -/
  | p9
  /-- Annex I, point 10: legal rights presented as a distinctive feature. -/
  | p10
  /-- Annex I, point 10a: legal product requirements presented as a distinctive feature. -/
  | p10a
  /-- Annex I, point 11: advertorial. -/
  | p11
  /-- Annex I, point 11a: undisclosed paid placement in search results. -/
  | p11a
  /-- Annex I, point 12: inaccurate claims on personal security risks. -/
  | p12
  /-- Annex I, point 13: misleading similarity to another manufacturer's product. -/
  | p13
  /-- Annex I, point 14: pyramid promotional scheme. -/
  | p14
  /-- Annex I, point 15: false claim of ceasing trading or moving premises. -/
  | p15
  /-- Annex I, point 16: claim of facilitating winning in games of chance. -/
  | p16
  /-- Annex I, point 17: false claim of curing illnesses. -/
  | p17
  /-- Annex I, point 18: inaccurate information on market conditions. -/
  | p18
  /-- Annex I, point 19: competition or prize promotion without the prizes. -/
  | p19
  /-- Annex I, point 20: "free" when the consumer has to pay. -/
  | p20
  /-- Annex I, point 21: invoice in marketing material. -/
  | p21
  /-- Annex I, point 22: falsely posing as a consumer or non-trader. -/
  | p22
  /-- Annex I, point 23: false impression of after-sales service in another Member State. -/
  | p23
  /-- Annex I, point 23a: reselling tickets bought with automated means. -/
  | p23a
  /-- Annex I, point 23b: reviews stated as genuine without reasonable checks. -/
  | p23b
  /-- Annex I, point 23c: fake reviews or endorsements. -/
  | p23c
  /-- Annex I, point 23d: withholding the negative impact of a software update. -/
  | p23d
  /-- Annex I, point 23e: functionality update presented as necessary. -/
  | p23e
  /-- Annex I, point 23f: communication on a good with a feature limiting durability. -/
  | p23f
  /-- Annex I, point 23g: false durability claim. -/
  | p23g
  /-- Annex I, point 23h: good presented as repairable when it is not. -/
  | p23h
  /-- Annex I, point 23i: inducing early replacement of consumables. -/
  | p23i
  /-- Annex I, point 23j: impairment by non-original consumables or parts. -/
  | p23j
  /-- Annex I, point 24: impression that the consumer cannot leave the premises. -/
  | p24
  /-- Annex I, point 25: home visits ignoring a request to leave. -/
  | p25
  /-- Annex I, point 26: persistent unwanted remote solicitations. -/
  | p26
  /-- Annex I, point 27: obstructing insurance claims. -/
  | p27
  /-- Annex I, point 28: direct exhortation to children. -/
  | p28
  /-- Annex I, point 29: inertia selling. -/
  | p29
  /-- Annex I, point 30: trader's livelihood in jeopardy. -/
  | p30
  /-- Annex I, point 31: false impression of a prize. -/
  | p31
  deriving DecidableEq, Repr

/-- Annex I: the version that introduced each point (points 11a and 23a to 23c by Directive
    2019/2161; points 2a, 4a to 4c, 10a and 23d to 23j by Directive 2024/825). -/
def BlacklistItem.addedBy : BlacklistItem → Version
  | .p11a | .p23a | .p23b | .p23c => .omnibus
  | .p2a | .p4a | .p4b | .p4c | .p10a | .p23d | .p23e | .p23f | .p23g | .p23h | .p23i
  | .p23j => .greenTransition
  | _ => .original

/-- Annex I, heading "Aggressive commercial practices": points 24 to 31. -/
def BlacklistItem.isAggressive : BlacklistItem → Bool
  | .p24 | .p25 | .p26 | .p27 | .p28 | .p29 | .p30 | .p31 => true
  | _ => false

/-- Annex I: the point is part of the list in version `v`. -/
def inForceUnder (v : Version) (i : BlacklistItem) : Bool := v.atLeast i.addedBy

/-- Annex I: every point, in the order of the Annex. -/
def allItems : List BlacklistItem :=
  [.p1, .p2, .p2a, .p3, .p4, .p4a, .p4b, .p4c, .p5, .p6, .p7, .p8, .p9, .p10, .p10a, .p11, .p11a,
   .p12, .p13, .p14, .p15, .p16, .p17, .p18, .p19, .p20, .p21, .p22, .p23, .p23a, .p23b, .p23c,
   .p23d, .p23e, .p23f, .p23g, .p23h, .p23i, .p23j, .p24, .p25, .p26, .p27, .p28, .p29, .p30,
   .p31]

/-- Facts that make a few Annex I points checkable. -/
structure ListedFacts where
  /-- Annex I, point 4c: the product is claimed to have a neutral, reduced or positive impact in
      terms of greenhouse gas emissions. -/
  ghgImpactClaim : Bool := false
  /-- Annex I, point 4c: the claim is based on the offsetting of emissions. -/
  basedOnOffsetting : Bool := false
  /-- Annex I, point 14 and C-515/12: the consumer gives financial consideration for the
      promised opportunity to obtain a commercial advantage, however small the entry payment. -/
  pyramidConsideration : Bool := false
  /-- Annex I, point 14: compensation funded directly by new members' financial contributions,
      in cents. A bonus paid upon recruitment is attributed to its actual funding source. -/
  fromRecruitment : Nat := 0
  /-- Annex I, point 14: compensation derived from sales or consumption, in cents. -/
  fromSales : Nat := 0
  /-- Annex I, point 20: the product is described as free, without charge or similar. -/
  describedAsFree : Bool := false
  /-- Annex I, point 20: amount payable beyond the unavoidable cost of responding and of
      collecting or paying for delivery, in cents. -/
  payableBeyondUnavoidable : Nat := 0
  /-- Annex I, point 23b: the trader states that reviews come from actual users or buyers. -/
  statesReviewsGenuine : Bool := false
  /-- Annex I, point 23b: the trader took reasonable and proportionate steps to check that. -/
  reasonableReviewChecks : Bool := false
  /-- Annex I, point 14: realising the promised return depends on further consumers joining. -/
  profitDependsOnRecruitment : Bool := false
  /-- Annex I, point 14 and C-667/15: amount indirectly funded by new members, in cents. -/
  indirectlyFromNewMembers : Nat := 0
  /-- Annex I, point 14 and C-515/12: compensation funded from other sources, such as a
      trader's advertising budget, excluding amounts already attributed to members or sales. -/
  fromOtherSources : Nat := 0
  /-- Annex I, point 14: the court's finding as to whether new members principally fund the
      promised return, directly or indirectly. Supply this in place of a monetary breakdown
      when the primary source has been established from the scheme's economic structure. -/
  primaryNewMemberFundingFinding : Option Bool := none
  deriving DecidableEq, Repr

/-- Annex I, point 14: assess financial consideration, a recruitment-dependent opportunity
    to gain, and the funding of the promised compensation (C-515/12 and C-667/15). -/
def ListedFacts.pyramidScheme (f : ListedFacts) : Bool :=
  let primarilyFromNewMembers := f.primaryNewMemberFundingFinding.getD <|
    decide (f.fromSales + f.fromOtherSources < f.fromRecruitment + f.indirectlyFromNewMembers)
  f.pyramidConsideration && f.profitDependsOnRecruitment && primarilyFromNewMembers

/-- Annex I, point 14 and C-667/15: the result is the same when new members contribute the
    same amount indirectly instead of directly. -/
theorem pyramid_indirect_funding_counts (f : ListedFacts) (cents : Nat) :
    ({ f with fromRecruitment := 0, indirectlyFromNewMembers := cents } : ListedFacts).pyramidScheme =
      ({ f with fromRecruitment := cents, indirectlyFromNewMembers := 0 } : ListedFacts).pyramidScheme := by
  simp [ListedFacts.pyramidScheme]

/-- Annex I, point 14 and C-515/12: where the amounts are itemised, a recruitment bonus
    financed principally or equally by other sources fails the funding test. -/
theorem pyramid_requires_primary_funding (f : ListedFacts)
    (itemised : f.primaryNewMemberFundingFinding = none)
    (minority : f.fromRecruitment + f.indirectlyFromNewMembers ≤ f.fromSales + f.fromOtherSources) :
    f.pyramidScheme = false := by
  simp [ListedFacts.pyramidScheme, itemised, Nat.not_lt_of_ge minority]

/-- Annex I, points 4c, 14, 20 and 23b: the points matched by the facts. -/
def listedFromFacts (f : ListedFacts) : List BlacklistItem :=
  (if f.ghgImpactClaim && f.basedOnOffsetting then [.p4c] else [])
  ++ (if f.pyramidScheme then [.p14] else [])
  ++ (if f.describedAsFree && decide (0 < f.payableBeyondUnavoidable) then [.p20] else [])
  ++ (if f.statesReviewsGenuine && !f.reasonableReviewChecks then [.p23b] else [])

/-! ## Assessment: Art. 5 -/

/-- A commercial practice with the findings needed by Arts. 5 to 9 and Annex I. -/
structure Practice where
  /-- Arts. 2 and 3. -/
  scope : Scope := {}
  /-- Art. 5(2)(b) and (3). -/
  audience : Audience := {}
  /-- Arts. 2(e), 6, 7 and 8: the effect on each benchmark consumer. -/
  effectOn : Benchmark → Effect := fun _ => {}
  /-- Annex I points that the practice matches. -/
  annexI : List BlacklistItem := []
  /-- Art. 6. -/
  action : Action := {}
  /-- Art. 7. -/
  communication : Communication := {}
  /-- Art. 7. -/
  omission : Omission := {}
  /-- Arts. 8 and 9. -/
  aggression : Aggression := {}
  /-- Art. 5(2)(a): contrary to the requirements of professional diligence (Art. 2(h)). -/
  contraryToDiligence : Bool := false

/-- Art. 5(2)(b) and (3): the effect on the relevant benchmark consumer. -/
def effect (p : Practice) : Effect := p.effectOn (benchmark p.audience)

/-- The ground on which a practice is unfair (Art. 5(2), (4) and (5)). -/
inductive Ground where
  /-- Art. 5(5) and Annex I. -/
  | annexI (i : BlacklistItem)
  /-- Art. 5(4)(a) and Art. 6. -/
  | misleadingAction
  /-- Art. 5(4)(a) and Art. 7. -/
  | misleadingOmission
  /-- Art. 5(4)(b) and Arts. 8 and 9. -/
  | aggressive
  /-- Art. 5(2). -/
  | generalClause
  deriving DecidableEq, Repr

/-- The outcome of the Art. 5 assessment. -/
inductive Verdict where
  /-- Arts. 2, 3 and 19: the Directive does not apply. -/
  | outOfScope
  /-- Art. 5(1): unfair and prohibited. -/
  | unfair (g : Ground)
  /-- Art. 5: not unfair. -/
  | notUnfair
  deriving DecidableEq, Repr

/-- Art. 5(1): the verdict is a prohibition. -/
def Verdict.isUnfair : Verdict → Bool
  | .unfair _ => true
  | _ => false

/-- Art. 5: the assessment in version `v`, in order: Annex I (Art. 5(5)), misleading actions and
    omissions (Art. 5(4)(a)), aggressive practices (Art. 5(4)(b)), then the general clause
    (Art. 5(2)). -/
def assessIn (v : Version) (p : Practice) : Verdict :=
  if !inScope p.scope then .outOfScope
  else
    match p.annexI.find? (inForceUnder v) with
    | some i => .unfair (.annexI i)
    | none =>
      if misleadingAction v p.action (effect p) then .unfair .misleadingAction
      else if misleadingOmission v p.communication p.omission (effect p) then
        .unfair .misleadingOmission
      else if aggressive p.aggression (effect p) then .unfair .aggressive
      else if generalClause p.contraryToDiligence (effect p) then .unfair .generalClause
      else .notUnfair

/-- Art. 5 applied on day `d` (Art. 19 and the amending Directives). -/
def assess (d : Date) (p : Practice) : Verdict :=
  if applies d then assessIn (versionAt d) p else .outOfScope

/-! ## Enforcement and redress: Arts. 10 to 12 -/

/-- Art. 10: recourse to a code owner body is additional to court or administrative proceedings
    and is never a waiver of them; Art. 11(1) lets the Member State require prior recourse to it.
    Court or administrative proceedings remain open once that prior recourse is made. -/
def judicialRecourseOpen (priorRecourseRequired usedCodeOwnerBody : Bool) : Bool :=
  !priorRecourseRequired || usedCodeOwnerBody

/-- Art. 11(1): persons or organisations with a legitimate interest, including competitors, may
    act, whether or not the affected consumers are in the trader's Member State. -/
def hasStanding (legitimateInterest : Bool) (_consumersInAnotherMemberState : Bool) : Bool :=
  legitimateInterest

/-- Art. 11(2): the orders available against an unfair practice. -/
inductive Order where
  /-- Art. 11(2)(a): cessation of a practice carried out. -/
  | cessation
  /-- Art. 11(2)(b): prohibition of an imminent practice. -/
  | prohibition
  deriving DecidableEq, Repr

/-- Art. 11(2): an order is available even without proof of actual loss or damage or of
    intention or negligence of the trader. -/
def orderAvailable (unfair carriedOut imminent : Bool) (_lossProved _faultProved : Bool) :
    Option Order :=
  if !unfair then none
  else if carriedOut then some .cessation
  else if imminent then some .prohibition
  else none

/-- Art. 11a(1): remedies of consumers harmed by unfair practices. -/
inductive Remedy where
  | compensation
  | priceReduction
  | termination
  deriving DecidableEq, Repr

/-- Art. 11a(1), applicable from 28 May 2022: compensation for damage and, where relevant, price
    reduction or termination of the contract. Before that date remedies were left to national
    law (Art. 3(2)). -/
def remedies (v : Version) (harmed contractRelevant : Bool) : List Remedy :=
  if v.atLeast .omnibus && harmed then
    .compensation :: (if contractRelevant then [.priceReduction, .termination] else [])
  else []

/-- Art. 12(b): a factual claim is treated as inaccurate if the evidence demanded under
    Art. 12(a) is not furnished or is insufficient. -/
def claimTreatedInaccurate (evidenceDemanded furnished sufficient : Bool) : Bool :=
  evidenceDemanded && (!furnished || !sufficient)

/-! ## Penalties: Art. 13 -/

/-- Art. 13(2)(a) to (f): indicative criteria for the imposition of penalties. -/
inductive Criterion where
  /-- Art. 13(2)(a). -/
  | natureGravityScaleDuration
  /-- Art. 13(2)(b). -/
  | mitigationByTrader
  /-- Art. 13(2)(c). -/
  | previousInfringements
  /-- Art. 13(2)(d). -/
  | financialBenefits
  /-- Art. 13(2)(e). -/
  | penaltiesInOtherMemberStates
  /-- Art. 13(2)(f). -/
  | otherFactors
  deriving DecidableEq, Repr

/-- Art. 13(3): a case where fines are imposed under Art. 21 of Regulation (EU) 2017/2394, with
    the trader's annual turnover in the Member States concerned in whole euros. The rule has the
    same wording as Art. 8b(4) and (5) of Directive 93/13, so the type is reused. -/
abbrev FineCase := EuLaw.Consumer.UnfairTerms.PenaltyCase

/-- Art. 13(3) and (4): the smallest maximum fine the Member State must provide for (4 % of
    turnover rounded up, or EUR 2 million without turnover information); `none` outside
    Art. 21 of Regulation (EU) 2017/2394. -/
def minimumMaximumFine (c : FineCase) : Option Nat := EuLaw.Consumer.UnfairTerms.minimumMaximum c

/-- Art. 13(3) and (4): a national maximum fine `m` (in euros) complies. -/
def compliantMaximumFine (c : FineCase) (m : Nat) : Bool :=
  EuLaw.Consumer.UnfairTerms.compliantMaximum c m

/-- Art. 13(3) and (4) apply from 28 May 2022 (Art. 7(1) of Directive 2019/2161); Art. 13(5):
    notification by 28 November 2021. -/
def finesRuleApplies (d : Date) : Bool := decide (omnibusDate ≤ d)

/-- Art. 13(5): notification of the penalty rules by 28 November 2021. -/
def penaltyNotificationDeadline : Date := ⟨2021, 11, 28⟩

/-- Art. 13(3), second sentence: a Member State that restricts fines for constitutional reasons
    may impose them only for infringements of Arts. 6 to 9 and Annex I, or for continued use of a
    practice found unfair by the competent authority or court. -/
def fineAvailable (restricted : Bool) (g : Ground) (continuedAfterFinding : Bool) : Bool :=
  match g with
  | .generalClause => !restricted || continuedAfterFinding
  | _ => true

/-! ## Theorems -/

/-- Art. 5(5) and Annex I (VTB-VAB, C-261/07, para. 56): a practice listed in Annex I is unfair
    whatever its effect on any consumer and whether or not it is contrary to professional
    diligence. -/
theorem annexI_unfair_regardless (v : Version) (p : Practice) (i : BlacklistItem)
    (hs : inScope p.scope = true) (hi : i ∈ p.annexI) (hv : inForceUnder v i = true)
    (f : Benchmark → Effect) (dil : Bool) :
    ∃ j, assessIn v { p with effectOn := f, contraryToDiligence := dil } =
      .unfair (.annexI j) := by
  cases h : p.annexI.find? (inForceUnder v) with
  | none =>
    rw [List.find?_eq_none] at h
    exact absurd hv (h i hi)
  | some j =>
    exact ⟨j, by simp [assessIn, hs, h]⟩

/-- Art. 5: the Annex I ground comes first; whenever a listed point is in force, the verdict
    rests on Annex I and the other tests are not reached. -/
theorem annexI_first (v : Version) (p : Practice) (i : BlacklistItem)
    (hs : inScope p.scope = true) (hi : p.annexI.find? (inForceUnder v) = some i) :
    assessIn v p = .unfair (.annexI i) := by
  simp [assessIn, hs, hi]

/-- Art. 5(4) and (2): without an Annex I point, a misleading action is the ground before any
    other. -/
theorem misleading_before_general (v : Version) (p : Practice)
    (hs : inScope p.scope = true) (hn : p.annexI.find? (inForceUnder v) = none)
    (hm : misleadingAction v p.action (effect p) = true) :
    assessIn v p = .unfair .misleadingAction := by
  simp [assessIn, hs, hn, hm]

/-- Art. 5(2) is the residual test: a verdict on the general clause means that no Annex I point
    applies and that the practice is neither misleading (Arts. 6 and 7) nor aggressive
    (Art. 8). -/
theorem generalClause_last (v : Version) (p : Practice)
    (h : assessIn v p = .unfair .generalClause) :
    p.annexI.find? (inForceUnder v) = none ∧ misleadingAction v p.action (effect p) = false ∧
      misleadingOmission v p.communication p.omission (effect p) = false ∧
      aggressive p.aggression (effect p) = false := by
  unfold assessIn at h
  cases hs : inScope p.scope <;> simp [hs] at h
  cases hf : p.annexI.find? (inForceUnder v) <;> simp [hf] at h
  cases h1 : misleadingAction v p.action (effect p) <;> simp [h1] at h
  cases h2 : misleadingOmission v p.communication p.omission (effect p) <;> simp [h2] at h
  cases h3 : aggressive p.aggression (effect p) <;> simp [h3] at h
  exact ⟨rfl, rfl, rfl, rfl⟩

/-- CHS Tour Services (C-435/11, operative part): a practice that meets Art. 6(1) is unfair even
    if the trader complied with professional diligence (Art. 5(2)(a) is not examined). -/
theorem misleading_unfair_without_diligence_breach (v : Version) (p : Practice)
    (hs : inScope p.scope = true) (hm : art6_1 p.action (effect p) = true) :
    (assessIn v { p with contraryToDiligence := false }).isUnfair = true := by
  have hm' : misleadingAction v p.action (effect p) = true := by
    simp [misleadingAction, hm]
  cases hf : p.annexI.find? (inForceUnder v) <;>
    simp [assessIn, hs, hf, effect, Verdict.isUnfair] at hm' ⊢ <;> simp [hm', effect] at *

/-- Arts. 5(2)(b), 6, 7 and 8 with Art. 2(e) and (k): outside Annex I, a practice that does not
    cause and is not likely to cause a transactional decision is never unfair, however false or
    aggressive it is. -/
theorem no_decision_not_unfair (v : Version) (p : Practice)
    (hn : p.annexI.find? (inForceUnder v) = none)
    (ht : (effect p).transactionalDecision = false) :
    (assessIn v p).isUnfair = false := by
  unfold assessIn
  cases hs : inScope p.scope <;>
    simp [hn, misleadingAction, art6_1, misleadingOmission, aggressive, generalClause,
      materiallyDistorts, ht, Verdict.isUnfair]

/-- Art. 2(i) and Ving Sverige (C-122/10, operative part, point 1): whether a communication is an
    invitation to purchase does not depend on an actual opportunity to purchase. -/
theorem invitation_without_purchase_opportunity (c : Communication) (b : Bool) :
    invitationToPurchase { c with purchaseOpportunity := b } = invitationToPurchase c := rfl

/-- Art. 7(4): an invitation to purchase always makes the main characteristics, the trader's
    identity and address and the price material. -/
theorem invitation_core_items (v : Version) (c : Communication)
    (h : invitationToPurchase c = true) :
    InfoItem.mainCharacteristics ∈ materialItems v c ∧
      InfoItem.traderIdentityAddress ∈ materialItems v c ∧ InfoItem.price ∈ materialItems v c := by
  simp [materialItems, h]

/-- Art. 3(1): the stage of the transaction (before, during, after) does not affect scope. -/
theorem stage_irrelevant (s : Scope) (t : Stage) : inScope { s with stage := t } = inScope s :=
  rfl

/-- Art. 4 and Art. 5(5) (VTB-VAB, C-261/07, operative part): outside the fields of Art. 3, a per
    se prohibition of a practice not listed in Annex I is precluded on every day. -/
theorem general_per_se_ban_precluded (d : Date) (b : Bool) :
    perSeBanCompatible d .general b = false := rfl

/-- Art. 3(5) as originally adopted: the transitional derogation for stricter national rules
    implementing minimum harmonisation directives ended on 12 June 2013. -/
theorem transitional_derogation_ended :
    perSeBanCompatible ⟨2013, 6, 12⟩ .minimumHarmonisationTransition true = true ∧
      perSeBanCompatible ⟨2013, 6, 13⟩ .minimumHarmonisationTransition true = false := by
  decide

/-! ### Counterexample and non-vacuity witnesses -/

/-- Art. 6(1): a witness practice with false information on the price (Art. 6(1)(d)) that does
    not cause, and is not likely to cause, any transactional decision. -/
def falseButHarmless : Practice :=
  { effectOn := fun _ => { deceived := true, informedDecisionImpaired := true },
    action := { falseInformation := true, elements := [.price] },
    contraryToDiligence := true }

/-- Counterexample to "false information is enough" (Art. 6(1), Art. 2(k)): false price
    information without a transactional decision is not misleading and the practice is not
    unfair, even though it is contrary to professional diligence. -/
theorem false_information_not_enough :
    art6_1 falseButHarmless.action (effect falseButHarmless) = false ∧
      assessIn .greenTransition falseButHarmless = .notUnfair := by
  decide

/-- Contrast (Art. 5(5) and Annex I, point 7): the same facts, if they are a false limited-time
    claim, are unfair without any assessment of their effect. -/
theorem same_facts_listed_unfair :
    assessIn .original { falseButHarmless with annexI := [.p7] } = .unfair (.annexI .p7) := by
  decide

/-- Non-vacuity witness for `annexI_unfair_regardless` (Art. 5(5)): its hypotheses hold for the
    Annex I, point 7 practice. -/
theorem annexI_unfair_regardless_witness :
    inScope ({ falseButHarmless with annexI := [.p7] } : Practice).scope = true ∧
      BlacklistItem.p7 ∈ ({ falseButHarmless with annexI := [.p7] } : Practice).annexI ∧
      inForceUnder .original .p7 = true := by
  decide

/-- Art. 5(2): a witness practice unfair under the general clause only (contrary to diligence,
    materially distorting, neither misleading nor aggressive). -/
def generalClauseWitness : Practice :=
  { effectOn := fun _ => { informedDecisionImpaired := true, transactionalDecision := true },
    contraryToDiligence := true }

/-- Non-vacuity witness for `generalClause_last` (Art. 5(2)). -/
theorem generalClause_last_witness :
    assessIn .omnibus generalClauseWitness = .unfair .generalClause := by
  decide

/-- Non-vacuity witness for `misleading_unfair_without_diligence_breach` (CHS Tour Services,
    C-435/11): a diligent trader's false statement on availability (Art. 6(1)(b)). -/
theorem misleading_without_diligence_witness :
    let p : Practice :=
      { effectOn := fun _ => { transactionalDecision := true },
        action := { falseInformation := true, elements := [.mainCharacteristics] } }
    inScope p.scope = true ∧ art6_1 p.action (effect p) = true ∧
      assessIn .original { p with contraryToDiligence := false } = .unfair .misleadingAction := by
  decide

/-- Non-vacuity witness for `no_decision_not_unfair` (Art. 2(k)): `falseButHarmless` meets its
    hypotheses. -/
theorem no_decision_witness :
    falseButHarmless.annexI.find? (inForceUnder .omnibus) = none ∧
      (effect falseButHarmless).transactionalDecision = false := by
  decide

/-- Non-vacuity witness for `fine_minimum_least` (Art. 13(3)): a trader with EUR 100 million
    turnover in the Member States concerned. -/
theorem fine_minimum_least_witness :
    minimumMaximumFine ⟨true, some 100000000⟩ = some 4000000 := by
  decide

/-- Art. 5(3): when the trader could foresee that only a vulnerable group is affected, that
    group's average member is the benchmark. -/
theorem vulnerable_benchmark (a : Audience) (g : Vulnerability)
    (hv : a.vulnerableOnly = some g) (hf : a.foreseeable = true) :
    benchmark a = .averageVulnerableMember := by
  simp [benchmark, hv, hf]

/-- Annex I: 31 points in the original text (VTB-VAB, C-261/07, para. 56). -/
theorem annexI_count_original : (allItems.filter (inForceUnder .original)).length = 31 := by
  decide

/-- Annex I: 35 points from 28 May 2022 (Directive 2019/2161). -/
theorem annexI_count_omnibus : (allItems.filter (inForceUnder .omnibus)).length = 35 := by
  decide

/-- Annex I: 47 points from 27 September 2026 (Directive 2024/825). -/
theorem annexI_count_green : (allItems.filter (inForceUnder .greenTransition)).length = 47 := by
  decide

/-- Annex I: the list only grows; a point in force in an earlier version stays in force. -/
theorem inForce_mono (i : BlacklistItem) (v w : Version) (hvw : v.rank ≤ w.rank)
    (h : inForceUnder v i = true) : inForceUnder w i = true := by
  simp [inForceUnder, Version.atLeast] at *
  omega

/-- Annex I: points 24 to 31 are the 8 aggressive practices. -/
theorem annexI_aggressive_count : (allItems.filter BlacklistItem.isAggressive).length = 8 := by
  decide

/-- Art. 13(3): with turnover information the national maximum must reach 4 % of turnover. -/
theorem fine_four_percent (t m : Nat) :
    compliantMaximumFine ⟨true, some t⟩ m = true ↔ 4 * t ≤ 100 * m := by
  simp [compliantMaximumFine, EuLaw.Consumer.UnfairTerms.compliantMaximum]

/-- Art. 13(4): without turnover information the national maximum must reach EUR 2 million. -/
theorem fine_fallback (m : Nat) :
    compliantMaximumFine ⟨true, none⟩ m = true ↔ 2000000 ≤ m := by
  unfold compliantMaximumFine EuLaw.Consumer.UnfairTerms.compliantMaximum
    EuLaw.Consumer.UnfairTerms.fallbackFloor
  simp

/-- Art. 13(3) and (4): `minimumMaximumFine` is the least compliant national maximum. -/
theorem fine_minimum_least (c : FineCase) (m f : Nat) (hf : minimumMaximumFine c = some f) :
    compliantMaximumFine c m = true ↔ f ≤ m :=
  EuLaw.Consumer.UnfairTerms.minimumMaximum_least c m f hf

/-- Art. 13(3) and (4) set floors, not caps: a higher national maximum still complies. -/
theorem fine_mono (c : FineCase) {m m' : Nat} (hm : m ≤ m')
    (h : compliantMaximumFine c m = true) : compliantMaximumFine c m' = true :=
  EuLaw.Consumer.UnfairTerms.compliant_mono c hm h

/-- Art. 13(3) and (4): the 4 % floor exceeds the EUR 2 million fallback exactly when turnover
    exceeds EUR 50 million. -/
theorem fine_floor_vs_fallback (t : Nat) :
    2000000 < (4 * t + 99) / 100 ↔ 50000000 < t := by
  omega

/-- Art. 13(3), second sentence: with the restriction, a first infringement of the general clause
    alone cannot be fined, while Annex I and Arts. 6 to 9 infringements always can. -/
theorem restricted_general_clause_no_fine :
    fineAvailable true .generalClause false = false ∧
      ∀ i, fineAvailable true (.annexI i) false = true := by
  exact ⟨rfl, fun _ => rfl⟩

/-- Art. 11(2): the order does not depend on proof of loss or of intention or negligence. -/
theorem order_without_loss_or_fault (u c i l f l' f' : Bool) :
    orderAvailable u c i l f = orderAvailable u c i l' f' := rfl

/-- Art. 11a(1): from 28 May 2022 a harmed consumer always has a claim for compensation. -/
theorem harmed_consumer_compensation (v : Version) (hv : v.atLeast .omnibus = true) (r : Bool) :
    Remedy.compensation ∈ remedies v true r := by
  simp [remedies, hv]

/-- Art. 21 of 32005L0029: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art21Addressees : List String := ["Member States"]

end EuLaw.Consumer.UnfairCommercialPractices

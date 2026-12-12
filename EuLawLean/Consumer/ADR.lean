import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments

/-!
# Directive 2013/11/EU on alternative dispute resolution for consumer disputes (ADR Directive)

ELI: <http://data.europa.eu/eli/dir/2013/11/oj>. Text used: the basic act `32013L0011`
(OJ L 165, 18.6.2013, p. 63), retrieved from CELLAR on 11 December 2026, read article by
article. CELLAR records one amending act, read in full in this run:

* Directive (EU) 2025/2647 of 16 December 2025 (ELI
  <http://data.europa.eu/eli/dir/2025/2647/oj>, OJ L of 30.12.2025), adopted after the
  discontinuation of the European ODR platform. It replaces Art. 2(1) (third-country trader
  disputes, digital content and services supplied against personal data, pre-contractual
  obligations, exclusion of the cases of Art. 3(1a) of Directive 2011/83/EU) and Art. 4(1)(c) to
  (f) (new point (fa)), inserts Arts. 4a and 5(1a), replaces Art. 5(2), Art. 5(4)(a), adds
  Art. 5(8) and (9) (invitation of the trader, reply within 20 working days, at most 30), amends
  Arts. 6, 7 (reports at least every two years, new point 7(1)(p)), 13(2) and (3), replaces
  Art. 14 (ADR contact points), amends Arts. 17, 20 and 24. Art. 5(1) of 2025/2647: transposition
  by 20 March 2028, application from 20 September 2028; Art. 6: entry into force on the twentieth
  day following publication, so 19 January 2026. Art. 5(4)(b) to (f), the three-week notice,
  Art. 8, Art. 9, Art. 10 and Art. 12 are unchanged.

The future consolidation <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02013L0011-20280920>
was checked against Art. 1(4)(d) of Directive 2025/2647 on 12 December 2026. `versionAt` selects
the original obligations until the application date of the amending measures.

Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 27: entry into force on the twentieth day following publication in OJ L 165 of
  18 June 2013, so 8 July 2013; Art. 25(1): transposition by 9 July 2015.
* Art. 2(1): out-of-court resolution of domestic and cross-border disputes on contractual
  obligations from sales or service contracts between a trader established in the Union and a
  consumer resident in the Union; from 20 September 2028 also third-country trader disputes,
  data-paid digital content and services, pre-contractual obligations, minus the cases of
  Art. 3(1a) of Directive 2011/83/EU.
* Art. 2(2)(a) to (i): the nine exclusions, including (a) trader-employed dispute resolvers
  unless the Member State allows them and Art. 6(3) is met, (d) disputes between traders,
  (g) procedures initiated by a trader, (h) health services, (i) public further or higher
  education.
* Art. 4(1)(a), (b), (e), (f) and, as amended, (fa): consumer, trader, domestic, cross-border
  and third-country trader disputes.
* Art. 5(4)(a) to (f): the six grounds on which an ADR entity may refuse a dispute, if the
  Member State permits them; the time limit of point (e) is not less than one year from the
  complaint to the trader; the reasoned explanation is due within three weeks of receiving the
  complaint file; Art. 5(4), third subparagraph, and Art. 5(5): rules and thresholds must not
  significantly impair access. Amended Art. 5(4)(a): no disproportionate rules on the format or
  substance of the prior contact.
* Art. 5(1a) (amended): third-country traders may use ADR on a joint request. For Art. 5(8),
  due acceptance under the entity's rules is an input, including any Art. 5(1a) conditions.
* Art. 5(8)-(9) (amended): a competent entity taking up a complaint invites the trader even
  where participation is mandatory. A contacted EU-established trader must reply unless an
  exemption applies. The initial reasonable period is at most 20 working days. A valid
  extension may give up to 30 working days in total. The entity may presume refusal after
  silence and may close the case, informing the consumer accordingly.
* Art. 6(3)(a) to (d) (and (aa) as amended): collegial body with parity, at least three years of
  office, three years of cooling-off.
* Art. 7(2): annual activity reports; as amended, at least every two years.
* Art. 8(b), (c), (e): no obligation to retain a lawyer; free or nominal fee; outcome within
  90 calendar days of the complete complaint file, extendable for highly complex disputes with
  information to the parties.
* Art. 9(2)(a) and 9(3): withdrawal at any stage from procedures proposing a solution; only the
  consumer where trader participation is mandatory or the outcome binds the trader once the
  consumer accepts.
* Art. 10(1) and (2): pre-dispute agreements do not bind the consumer if they deprive him of the
  courts; an imposed solution binds only a party informed in advance who specifically accepted
  it (no specific acceptance by the trader where national rules bind traders).
* Art. 12(1): limitation periods do not bar court proceedings by expiring during a non-binding
  ADR procedure.
* Art. 13(1) to (3): trader information on the ADR entity (with its website address), on the
  website and in the general terms and conditions; after an unsettled complaint, on paper or
  another durable medium, stating whether the trader will use ADR (original); as amended,
  "clear, prominent" on the website, and Art. 13(3) only requires the information.
* Art. 14: assistance for consumers in cross-border disputes; as amended, ADR contact points for
  consumers (place of residence) and traders (place of establishment).
* Art. 20(6): competent authority reports by 9 July 2018 and every four years thereafter; as
  amended, by 1 November every four years thereafter.

## Case law (operative parts read on CELLAR in this run)

* Menini and Rampanelli, C-75/16, 14 June 2017: the Directive does not preclude national law
  requiring mediation as a condition of admissibility of court proceedings in disputes under
  Art. 2(1), provided that it does not prevent access to the judicial system; it precludes
  requiring consumers to be assisted by a lawyer and allowing withdrawal only for a valid reason.
  Para. 61 lists the conditions (no binding decision, no substantial delay, suspension of
  limitation, no or very low costs, not only electronic access, interim measures possible).
* Bundesverband der Verbraucherzentralen, C-380/19, 25 June 2020: a trader whose general terms
  and conditions are accessible on its website must put the ADR information in those terms
  (Art. 13(1) and (2)), even if it concludes no contracts via the website; information elsewhere
  on the website or in a separate document at conclusion does not suffice.

## Assumptions

* Day counts follow Regulation 1182/71 (Art. 3(4): a period ending on a Saturday, Sunday or
  holiday is extended), for the three weeks, the 90 calendar days and the one-year floor; the
  holidays are those of the ADR entity's Member State. National transposition may differ.
* Under the original Art. 2(1), a dispute solely about pre-contractual obligations is treated as
  outside scope ("contractual obligations stemming from"); the amended text includes it.
* Under the original Art. 5(4)(a), an entity's rules on the form of the prior contact are
  respected; under the amended text, disproportionate format rules are disregarded and any
  attempt to contact counts.
* A refusal ground in rules that significantly impair access (Art. 5(4), third subparagraph), a
  threshold that significantly impairs access (Art. 5(5)) or a time limit shorter than one year
  (Art. 5(4)(e)) cannot be relied on.
* The original Art. 13(3) applies to every trader whose dispute was not settled.
* Art. 12: the national means (recital 45) is either suspension during the procedure or a period
  running from its end; the Directive only requires that expiry during the procedure does not
  bar proceedings, read as: the period has not expired at the end of the procedure.
* Art. 5(9): count whole working days after contact. Whether the period is reasonable is a
  finding for the particular case. A record with no reply period or a defective extension does
  not establish a deadline on which to base a presumption. National consequences of silence
  and independent grounds for closing a case (recital 24 of Directive 2025/2647) are outside scope.
* Evaluative findings (frivolous, serious impairment, nominal fee, highly complex dispute) are
  Boolean inputs.
* Art. 20(6) as amended: the 1 November date applies to reports whose 9 July date falls on or
  after the application date of Directive 2025/2647.
* Art. 6(3)(aa) as amended is read as a further condition for admitting trader-employed dispute
  resolvers under Art. 2(2)(a).

Not modelled: Art. 3, Art. 4a, Arts. 5(2), 5(3), 5(6), 5(7), Art. 6(1), (2), (4) to (6),
Art. 7(1) content, Art. 9(1) and 9(2)(b) to (d), Art. 11 (legality of imposed solutions),
Arts. 15 to 19, Art. 20(1) to (5), Arts. 21 to 24 and 26.
-/

namespace EuLaw.Consumer.ADR

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates and versions -/

/-- Art. 27: publication in OJ L 165 of 18 June 2013. -/
def published : Date := ⟨2013, 6, 18⟩

/-- Art. 27: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 27: the Directive entered into force on 8 July 2013. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2013, 7, 8⟩ := by decide

/-- Art. 25(1): transposition deadline, 9 July 2015. -/
def transpositionDeadline : Date := ⟨2015, 7, 9⟩

/-- Art. 6 of Directive 2025/2647: publication in the OJ L series on 30 December 2025. -/
def amendPublished : Date := ⟨2025, 12, 30⟩

/-- Art. 6 of Directive 2025/2647: entry into force on the twentieth day following publication. -/
def amendInForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce amendPublished none

/-- Art. 6 of Directive 2025/2647: the amending Directive entered into force on 19 January 2026. -/
theorem amendInForce_eq : amendInForce = ⟨2026, 1, 19⟩ := by decide

/-- Art. 5(1), first subparagraph, of Directive 2025/2647: transposition by 20 March 2028. -/
def amendTransposition : Date := ⟨2028, 3, 20⟩

/-- Art. 5(1), second subparagraph, of Directive 2025/2647: application from 20 September 2028. -/
def amendApplication : Date := ⟨2028, 9, 20⟩

/-- The two versions of the text: as adopted (Art. 27) and as amended by Directive 2025/2647. -/
inductive Version where
  | original
  | amended2025
  deriving DecidableEq, Repr

/-- Art. 5(1) of Directive 2025/2647: the version Member States apply on a given day. -/
def versionAt (d : Date) : Version :=
  if amendApplication ≤ d then .amended2025 else .original

/-- Art. 5(1) of Directive 2025/2647: once the amended text applies it keeps applying. -/
theorem versionAt_mono {a b : Date} (h : a ≤ b) (ha : versionAt a = .amended2025) :
    versionAt b = .amended2025 := by
  unfold versionAt at *
  have h' : a.toDays ≤ b.toDays := h
  by_cases hc : amendApplication ≤ a
  · have hc' : amendApplication.toDays ≤ a.toDays := hc
    have hb : amendApplication ≤ b := show amendApplication.toDays ≤ b.toDays by omega
    simp [hb]
  · simp [hc] at ha

/-! ## Scope (Arts. 2 and 4) -/

/-- Art. 4(2) and Art. 2(1): where the consumer resides or the trader is established. -/
inductive Place where
  | memberState (code : String)
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 4(1)(e), (f) and, as amended, (fa): the categories of disputes. -/
inductive Category where
  | domestic
  | crossBorder
  | thirdCountryTrader
  deriving DecidableEq, Repr

/-- Art. 4(1)(e), (f), (fa): the category of a dispute from the consumer's residence and the
    trader's establishment when the consumer orders; a third-country trader dispute (amended text
    only) requires the trader to direct its activities to the consumer's Member State
    (Art. 6(1)(b) Rome I or Art. 17(1)(c) Brussels Ia). -/
def category (v : Version) (residence establishment : Place) (directs : Bool) : Option Category :=
  match residence, establishment with
  | .memberState c, .memberState t => if c = t then some .domestic else some .crossBorder
  | .memberState _, .thirdCountry =>
      if v = .amended2025 ∧ directs = true then some .thirdCountryTrader else none
  | .thirdCountry, _ => none

/-- Art. 2(2)(a) to (i): the excluded procedures and disputes. -/
inductive Exclusion where
  /-- (a) dispute resolvers employed or remunerated exclusively by the trader. -/
  | traderEmployed
  /-- (b) the trader's own complaint-handling system. -/
  | traderComplaintHandling
  /-- (c) non-economic services of general interest. -/
  | nonEconomicSGI
  /-- (d) disputes between traders. -/
  | betweenTraders
  /-- (e) direct negotiation between consumer and trader. -/
  | directNegotiation
  /-- (f) settlement attempts by a judge in court proceedings. -/
  | judicialSettlement
  /-- (g) procedures initiated by a trader against a consumer. -/
  | traderInitiated
  /-- (h) health services provided by health professionals to patients. -/
  | health
  /-- (i) public providers of further or higher education. -/
  | publicHigherEducation
  deriving DecidableEq, Repr

/-- Art. 2(2): the list of the nine exclusions. -/
def allExclusions : List Exclusion :=
  [.traderEmployed, .traderComplaintHandling, .nonEconomicSGI, .betweenTraders,
   .directNegotiation, .judicialSettlement, .traderInitiated, .health, .publicHigherEducation]

/-- Art. 2(2): the list has the nine points (a) to (i). -/
theorem allExclusions_complete (e : Exclusion) : e ∈ allExclusions := by
  cases e <;> decide

/-- Art. 2(1) and 2(2)(g): who initiated the procedure. -/
inductive Initiator where
  | consumer
  | trader
  deriving DecidableEq, Repr

/-- Art. 2(1) and Art. 4(1)(c), (d): the contract concerned. -/
inductive ContractKind where
  /-- A sales contract (goods, possibly with services). -/
  | sales
  /-- A service contract (including, as amended, a digital service). -/
  | service
  /-- No sales or service contract between the parties. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 6(3)(a) to (d), and (aa) as amended: the specific requirements for dispute resolvers
    employed or remunerated exclusively by the trader. -/
structure TraderEmployedBody where
  /-- (a) nominated by, or part of, a collegial body with equal consumer and trader
      representation, after a transparent procedure. -/
  parityAndTransparentAppointment : Bool := false
  /-- (b) period of office, in years. -/
  termYears : Nat := 0
  /-- (c) commitment not to work for the trader afterwards, in years. -/
  coolingOffYears : Nat := 0
  /-- (d) no hierarchical or functional link with the trader, separate sufficient budget. -/
  separatedWithBudget : Bool := false
  /-- (aa), amended text: access only to data strictly related to the case. -/
  dataLimitedToCase : Bool := false
  deriving Repr

/-- Art. 6(3): the specific requirements are met (point (aa) only under the amended text). -/
def art6_3Met (v : Version) (b : TraderEmployedBody) : Bool :=
  b.parityAndTransparentAppointment && decide (3 ≤ b.termYears) && decide (3 ≤ b.coolingOffYears)
    && b.separatedWithBudget && (v == .original || b.dataLimitedToCase)

/-- Art. 2(2)(a): the Member State's choice to allow trader-employed dispute resolvers. -/
structure NationalOptions where
  /-- Art. 2(2)(a): procedures with trader-employed dispute resolvers are allowed. -/
  allowTraderEmployed : Bool := false
  deriving Repr

/-- Art. 2 and Art. 4(1): the facts of a dispute relevant to scope. -/
structure Dispute where
  /-- Art. 4(1)(a): a natural person acting outside his trade, business, craft or profession. -/
  consumerIsConsumer : Bool := true
  /-- Art. 4(1)(b): the other party acts for purposes of its trade or profession. -/
  traderIsTrader : Bool := true
  /-- Art. 2(1): the consumer's residence. -/
  residence : Place
  /-- Art. 4(2): the trader's establishment. -/
  establishment : Place
  /-- Art. 4(1)(fa): a third-country trader directs its activities to the consumer's State. -/
  directsActivities : Bool := false
  /-- Art. 2(1): the contract. -/
  contract : ContractKind := .sales
  /-- Art. 2(1), Art. 4(1)(c), (d): the consumer pays or undertakes to pay a price. -/
  pricePaid : Bool := true
  /-- Art. 2(1), second subparagraph (amended): digital content not on a tangible medium, or a
      digital service. -/
  digitalNotTangible : Bool := false
  /-- Art. 2(1), second subparagraph (amended): the consumer provides personal data. -/
  personalDataProvided : Bool := false
  /-- Art. 2(1), third subparagraph (amended): the case falls within Art. 3(1a) of Directive
      2011/83/EU. -/
  crdArt3_1aException : Bool := false
  /-- Art. 2(1) (amended): the dispute concerns only pre-contractual obligations. -/
  preContractualOnly : Bool := false
  /-- Art. 2(2)(g): who initiated the procedure. -/
  initiator : Initiator := .consumer
  /-- Art. 2(2)(a) to (c), (e), (f), (h), (i): factual features of the procedure or sector. -/
  features : List Exclusion := []
  /-- Art. 2(2)(a) and Art. 6(3): the body, if trader-employed. -/
  body : TraderEmployedBody := {}
  deriving Repr

/-- Art. 2(1): the contract is covered (a price, or, as amended, data-paid digital supplies). -/
def contractCovered (v : Version) (d : Dispute) : Bool :=
  d.contract != .none &&
    (d.pricePaid || (v == .amended2025 && d.digitalNotTangible && d.personalDataProvided))

/-- Art. 2(2): whether exclusion `e` applies to dispute `d`. Points (d) and (g) follow from the
    parties and the initiator; point (a) is lifted where the Member State allows the procedure
    and Art. 6(3) is met. -/
def excludedBy (v : Version) (ms : NationalOptions) (d : Dispute) : Exclusion → Bool
  | .traderEmployed =>
      decide (Exclusion.traderEmployed ∈ d.features) && !(ms.allowTraderEmployed && art6_3Met v d.body)
  | .betweenTraders => !d.consumerIsConsumer || decide (Exclusion.betweenTraders ∈ d.features)
  | .traderInitiated => d.initiator == .trader || decide (Exclusion.traderInitiated ∈ d.features)
  | e => decide (e ∈ d.features)

/-- Art. 2: the Directive applies to the dispute. -/
def inScope (v : Version) (ms : NationalOptions) (d : Dispute) : Bool :=
  d.consumerIsConsumer && d.traderIsTrader &&
    (category v d.residence d.establishment d.directsActivities).isSome &&
    contractCovered v d &&
    (!d.preContractualOnly || v == .amended2025) &&
    !(v == .amended2025 && d.crdArt3_1aException) &&
    !(allExclusions.any (excludedBy v ms d))

/-- Art. 2(2)(g): a procedure initiated by a trader is never covered. -/
theorem traderInitiated_out (v : Version) (ms : NationalOptions) (d : Dispute)
    (h : d.initiator = .trader) : inScope v ms d = false := by
  simp [inScope, allExclusions, excludedBy, h]

/-- Art. 2(2)(h): health services are never covered. -/
theorem health_out (v : Version) (ms : NationalOptions) (d : Dispute)
    (h : Exclusion.health ∈ d.features) : inScope v ms d = false := by
  simp [inScope, allExclusions, excludedBy, h]

/-- Art. 2(2)(i): public further or higher education is never covered. -/
theorem publicHigherEducation_out (v : Version) (ms : NationalOptions) (d : Dispute)
    (h : Exclusion.publicHigherEducation ∈ d.features) : inScope v ms d = false := by
  simp [inScope, allExclusions, excludedBy, h]

/-- Art. 2(1), original text: a trader established outside the Union is not covered. -/
theorem thirdCountry_original_out (ms : NationalOptions) (d : Dispute)
    (h : d.establishment = .thirdCountry) : inScope .original ms d = false := by
  cases hr : d.residence <;> simp [inScope, category, h, hr]

/-- Helper for Art. 2(1) and 4(1): the amended categories extend the original ones. -/
theorem category_original_amended (r e : Place) (dir : Bool) (c : Category)
    (h : category .original r e dir = some c) : category .amended2025 r e dir = some c := by
  cases r <;> cases e <;> simp_all [category]

/-- Art. 2(1) as amended by Directive 2025/2647: every dispute in scope of the original text stays
    in scope, unless it falls within Art. 3(1a) of Directive 2011/83/EU or (Art. 6(3)(aa)) a
    trader-employed body has access to more than the data of the case. -/
theorem scope_widens (ms : NationalOptions) (d : Dispute) (hcrd : d.crdArt3_1aException = false)
    (hdata : d.body.dataLimitedToCase = true)
    (h : inScope .original ms d = true) : inScope .amended2025 ms d = true := by
  simp only [inScope, Bool.and_eq_true, Bool.not_eq_true'] at h ⊢
  obtain ⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, _⟩, _⟩, h7⟩ := h
  refine ⟨⟨⟨⟨⟨⟨h1, h2⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩
  · cases hc : category .original d.residence d.establishment d.directsActivities with
    | none => simp [hc] at h3
    | some c => simp [category_original_amended _ _ _ c hc]
  · simp only [contractCovered, Bool.and_eq_true, Bool.or_eq_true] at h4 ⊢
    exact ⟨h4.1, by cases h4.2 <;> simp_all⟩
  · simp
  · simp [hcrd]
  · simp only [List.any_eq_false] at h7 ⊢
    intro e he
    have := h7 e he
    cases e <;> simp_all [excludedBy, art6_3Met]

/-- Art. 2(1), second subparagraph, as amended: a free app paid with personal data, a
    counterexample to the converse of `scope_widens`. -/
def dataPaidApp : Dispute :=
  { residence := .memberState "DE", establishment := .memberState "DE", contract := .service,
    pricePaid := false, digitalNotTangible := true, personalDataProvided := true }

/-- Art. 2(1), second subparagraph, as amended: the free app `dataPaidApp` is outside the original
    scope and inside the amended scope. -/
theorem dataPaid_only_amended :
    inScope .original {} dataPaidApp = false ∧ inScope .amended2025 {} dataPaidApp = true := by
  decide

/-! ## Refusal grounds (Art. 5(4)) -/

/-- Art. 5(4)(a) to (f): the grounds on which an ADR entity may refuse to deal with a dispute. -/
inductive RefusalGround where
  /-- (a) the consumer did not first try to resolve the matter with the trader. -/
  | noPriorContact
  /-- (b) the dispute is frivolous or vexatious. -/
  | frivolousOrVexatious
  /-- (c) the dispute is being or has been considered by another ADR entity or a court. -/
  | consideredElsewhere
  /-- (d) the value of the claim is below or above a pre-specified threshold. -/
  | valueThreshold
  /-- (e) the complaint was not submitted within the pre-specified time limit. -/
  | outOfTime
  /-- (f) dealing with the dispute would seriously impair the entity's effective operation. -/
  | seriousImpairment
  deriving DecidableEq, Repr

/-- Art. 5(4): the closed list of the six grounds. -/
def allGrounds : List RefusalGround :=
  [.noPriorContact, .frivolousOrVexatious, .consideredElsewhere, .valueThreshold, .outOfTime,
   .seriousImpairment]

/-- Art. 5(4): every ground is one of points (a) to (f). -/
theorem allGrounds_complete (g : RefusalGround) : g ∈ allGrounds := by
  cases g <;> decide

/-- Art. 5(4): there are exactly six grounds. -/
theorem allGrounds_length : allGrounds.length = 6 := rfl

/-- Art. 5(4), (5) and Art. 7(1)(f), (g): the entity's procedural rules, as permitted by the
    Member State. Amounts in cents. -/
structure ProceduralRules where
  /-- Art. 5(4): the grounds the Member State permits and the entity's rules contain. -/
  grounds : List RefusalGround := []
  /-- Art. 5(4)(d): lower monetary threshold. -/
  minValue : Option Nat := none
  /-- Art. 5(4)(d): upper monetary threshold. -/
  maxValue : Option Nat := none
  /-- Art. 5(5): the thresholds significantly impair consumers' access. -/
  thresholdsImpairAccess : Bool := false
  /-- Art. 5(4)(e): the time limit, from the complaint to the trader. -/
  timeLimit : Period := .years 1
  /-- Art. 5(4)(a) as amended: the rules on the format or substance of the prior contact are
      disproportionate. -/
  disproportionateContactRules : Bool := false
  /-- Art. 5(4), third subparagraph: the rules significantly impair access. -/
  rulesImpairAccess : Bool := false
  deriving Repr

/-- Art. 5(4): the facts of a complaint relevant to refusal. -/
structure Complaint where
  /-- Art. 5(4)(a): the consumer tried to contact the trader about the complaint. -/
  attemptedContact : Bool := true
  /-- Art. 5(4)(a): the contact met the entity's rules on its form. -/
  contactInEntityForm : Bool := true
  /-- Art. 5(4)(b). -/
  frivolousOrVexatious : Bool := false
  /-- Art. 5(4)(c). -/
  consideredElsewhere : Bool := false
  /-- Art. 5(4)(d): value of the claim, in cents. -/
  valueCents : Nat
  /-- Art. 5(4)(e): the day the consumer submitted the complaint to the trader. -/
  complainedToTrader : Date
  /-- Art. 5(4)(e): the day the consumer submitted the complaint to the ADR entity. -/
  submittedToEntity : Date
  /-- Art. 5(4)(f). -/
  seriouslyImpairsOperation : Bool := false
  deriving Repr

/-- Art. 5(4)(d): the claim is within the thresholds (strictly below the minimum or above the
    maximum is outside). -/
def withinThresholds (r : ProceduralRules) (c : Complaint) : Bool :=
  (match r.minValue with | some m => decide (m ≤ c.valueCents) | none => true) &&
    (match r.maxValue with | some m => decide (c.valueCents ≤ m) | none => true)

/-- Art. 5(4)(e): the time limit is not less than one year from the complaint to the trader
    (the period is also one of two days or more, which any limit of a year or more is). -/
def timeLimitValid (r : ProceduralRules) (complained : Date) : Bool :=
  r.timeLimit.twoDaysOrMore && decide ((Period.years 1).lastDay complained ≤ r.timeLimit.lastDay complained)

/-- Art. 5(4)(e) with Reg 1182/71 Art. 3: the complaint reached the entity within the limit. -/
def inTime (hol : List Date) (r : ProceduralRules) (c : Complaint) : Bool :=
  decide (c.submittedToEntity.toDays ≤ periodEnd hol c.complainedToTrader r.timeLimit)

/-- Art. 5(4)(a) to (f): the facts of ground `g` are established (version-dependent for (a)). -/
def groundFacts (v : Version) (hol : List Date) (r : ProceduralRules) (c : Complaint) :
    RefusalGround → Bool
  | .noPriorContact =>
      if v == .amended2025 && r.disproportionateContactRules then !c.attemptedContact
      else !(c.attemptedContact && c.contactInEntityForm)
  | .frivolousOrVexatious => c.frivolousOrVexatious
  | .consideredElsewhere => c.consideredElsewhere
  | .valueThreshold => !r.thresholdsImpairAccess && !withinThresholds r c
  | .outOfTime => timeLimitValid r c.complainedToTrader && !inTime hol r c
  | .seriousImpairment => c.seriouslyImpairsOperation

/-- Art. 5(4): ground `g` is available: in the entity's rules, the rules do not significantly
    impair access (third subparagraph), and its facts are established. -/
def groundAvailable (v : Version) (hol : List Date) (r : ProceduralRules) (c : Complaint)
    (g : RefusalGround) : Bool :=
  decide (g ∈ r.grounds) && !r.rulesImpairAccess && groundFacts v hol r c g

/-- Art. 5(4): the entity may refuse to deal with the dispute. -/
def mayRefuse (v : Version) (hol : List Date) (r : ProceduralRules) (c : Complaint) : Bool :=
  allGrounds.any (groundAvailable v hol r c)

/-- Art. 5(4): a refusal is lawful exactly when one of the six grounds is available. -/
theorem mayRefuse_iff (v : Version) (hol : List Date) (r : ProceduralRules) (c : Complaint) :
    mayRefuse v hol r c = true ↔ ∃ g, groundAvailable v hol r c g = true := by
  simp only [mayRefuse, List.any_eq_true]
  constructor
  · rintro ⟨g, _, h⟩
    exact ⟨g, h⟩
  · rintro ⟨g, h⟩
    exact ⟨g, allGrounds_complete g, h⟩

/-- Art. 5(4): the grounds are exhaustive. A consumer who first contacted the trader, with a
    serious claim not considered elsewhere, within the thresholds and the time limit, which does
    not impair the entity's operation, cannot be refused. -/
theorem no_ground_no_refusal (v : Version) (hol : List Date) (r : ProceduralRules)
    (c : Complaint) (h1 : c.attemptedContact = true) (h2 : c.contactInEntityForm = true)
    (h3 : c.frivolousOrVexatious = false) (h4 : c.consideredElsewhere = false)
    (h5 : withinThresholds r c = true) (h6 : inTime hol r c = true)
    (h7 : c.seriouslyImpairsOperation = false) : mayRefuse v hol r c = false := by
  cases hm : mayRefuse v hol r c with
  | false => rfl
  | true =>
    obtain ⟨g, hg⟩ := (mayRefuse_iff v hol r c).1 hm
    cases g <;> simp [groundAvailable, groundFacts, h1, h2, h3, h4, h5, h6, h7] at hg

/-- Art. 5(4), first subparagraph ("may ... permit"): an entity whose rules contain no ground
    cannot refuse. -/
theorem no_grounds_no_refusal (v : Version) (hol : List Date) (r : ProceduralRules)
    (c : Complaint) (h : r.grounds = []) : mayRefuse v hol r c = false := by
  simp [mayRefuse, groundAvailable, h]

/-- Art. 5(4), third subparagraph: rules that significantly impair access cannot ground a
    refusal. -/
theorem impairing_rules_no_refusal (v : Version) (hol : List Date) (r : ProceduralRules)
    (c : Complaint) (h : r.rulesImpairAccess = true) : mayRefuse v hol r c = false := by
  simp [mayRefuse, groundAvailable, h]

/-- Helper for Art. 5(4)(e): with Reg 1182/71, a period with a later last day ends no earlier. -/
theorem periodEnd_le_of_lastDay_le (hol : List Date) (e : Date) {p q : Period}
    (hp : p.twoDaysOrMore = true) (hq : q.twoDaysOrMore = true)
    (h : p.lastDay e ≤ q.lastDay e) : periodEnd hol e p ≤ periodEnd hol e q := by
  unfold periodEnd
  simp only [hp, hq, ↓reduceIte]
  have := nextWorkingDay_mono hol h
  simp only [Nat.max_def]
  split <;> split <;> omega

/-- Art. 5(4)(e): the one-year floor. A consumer who reaches the entity within one year of
    complaining to the trader can never be refused as out of time, whatever limit the entity set. -/
theorem within_one_year_not_late (v : Version) (hol : List Date) (r : ProceduralRules)
    (c : Complaint)
    (h : c.submittedToEntity.toDays ≤ periodEnd hol c.complainedToTrader (.years 1)) :
    groundFacts v hol r c .outOfTime = false := by
  simp only [groundFacts]
  cases hv : timeLimitValid r c.complainedToTrader with
  | false => rfl
  | true =>
    simp only [timeLimitValid, Bool.and_eq_true, decide_eq_true_eq] at hv
    have hle := periodEnd_le_of_lastDay_le hol c.complainedToTrader (p := .years 1) (by decide)
      hv.1 hv.2
    simp only [inTime, Bool.true_and, Bool.not_eq_false', decide_eq_true_eq]
    omega

/-- Art. 5(4)(a) as amended by Directive 2025/2647: the amended text never allows a refusal for
    lack of prior contact where the original text did not. -/
theorem noPriorContact_narrowed (hol : List Date) (r : ProceduralRules) (c : Complaint)
    (h : groundFacts .amended2025 hol r c .noPriorContact = true) :
    groundFacts .original hol r c .noPriorContact = true := by
  simp only [groundFacts] at *
  cases hd : r.disproportionateContactRules <;> cases ha : c.attemptedContact <;>
    simp_all

/-- Art. 5(4), second subparagraph: the reasoned explanation of a refusal is due within three
    weeks of receiving the complaint file (day number, Reg 1182/71 Art. 3). -/
def refusalNoticeDeadline (hol : List Date) (fileReceived : Date) : Nat :=
  periodEnd hol fileReceived (.weeks 3)

/-- Art. 5(4), second subparagraph: the explanation was given in time. -/
def refusalNoticeInTime (hol : List Date) (fileReceived sent : Date) : Bool :=
  decide (sent.toDays ≤ refusalNoticeDeadline hol fileReceived)

/-- Art. 5(4), second subparagraph: the three weeks are at least 21 days. -/
theorem refusalNotice_ge (hol : List Date) (d : Date) : d.toDays + 21 ≤ refusalNoticeDeadline hol d :=
  lastDay_le_periodEnd hol d (.weeks 3)

/-! ## Invitation, trader reply and silence (Art. 5(8)-(9) as amended) -/

/-- Art. 5(8): the competent ADR entity must invite the trader once it has decided, under its
    procedural rules, to consider an in-scope consumer complaint. This also covers traders
    whose participation is mandatory. -/
def invitationRequired (v : Version) (ms : NationalOptions) (d : Dispute)
    (competentEntityTakesComplaint : Bool) : Bool :=
  v == .amended2025 && inScope v ms d && competentEntityTakesComplaint

/-- Art. 5(9), first and third subparagraphs (amended): contact with a trader and exemptions. -/
structure ReplyContext where
  /-- (a) the trader's participation is mandatory. -/
  participationMandatory : Bool := false
  /-- (b) outcomes can be reached without the trader's consent. -/
  outcomeWithoutConsent : Bool := false
  /-- (c) the trader has committed contractually to use ADR. -/
  contractuallyCommitted : Bool := false
  /-- Art. 5(9), first subparagraph: contact by a competent ADR entity about participation. -/
  contactedByCompetentEntity : Bool := true
  deriving Repr

/-- Art. 5(9) (amended text only): a contacted trader established in the Union must say whether
    it agrees to participate, subject to the three statutory exemptions. -/
def replyDuty (v : Version) (x : ReplyContext) (establishedInUnion : Bool := true) : Bool :=
  v == .amended2025 && x.contactedByCompetentEntity && establishedInUnion &&
    !(x.participationMandatory || x.outcomeWithoutConsent || x.contractuallyCommitted)

/-- Art. 5(9), first subparagraph (amended): the reply period set by the entity, in working days,
    and any extension. -/
structure ReplyPeriod where
  /-- The initial period, in whole working days. -/
  workingDays : Nat := 20
  /-- The extended period, in working days, if extended. -/
  extendedTo : Option Nat := none
  /-- Complex dispute or exceptional circumstances. -/
  complexOrExceptional : Bool := false
  /-- The consumer was informed of the extension. -/
  consumerInformed : Bool := false
  /-- Art. 5(9), first subparagraph: the initial period is reasonable in the circumstances. -/
  reasonable : Bool := true
  deriving Repr

/-- Art. 5(9), first and second subparagraphs: a reasonable period of at most 20 working days.
    An extension for complexity or exceptional circumstances adds time, up to 30 working days
    in total, and the entity informs the consumer. -/
def ReplyPeriod.valid (p : ReplyPeriod) : Bool :=
  p.reasonable && decide (0 < p.workingDays ∧ p.workingDays ≤ 20) &&
    (match p.extendedTo with
     | none => true
     | some n => p.complexOrExceptional && p.consumerInformed && decide (p.workingDays < n ∧ n ≤ 30))

/-- Art. 5(9): duration recorded by the entity. `valid` checks the period and any extension. -/
def ReplyPeriod.effective (p : ReplyPeriod) : Nat := p.extendedTo.getD p.workingDays

/-- Art. 5(9): day number of the end of the reply period, counted in working days (Reg 1182/71
    Art. 2(2)) from the day the entity contacted the trader. -/
def replyDeadline (hol : List Date) (contacted : Date) (p : ReplyPeriod) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol contacted.toDays p.effective

/-- Art. 5(9), second subparagraph: after the period without reply the entity may presume a
    refusal and close the case. -/
def mayPresumeRefusal (v : Version) (x : ReplyContext) (hol : List Date) (contacted : Date)
    (p : ReplyPeriod) (replied : Bool) (today : Date) (establishedInUnion : Bool := true) : Bool :=
  replyDuty v x establishedInUnion && p.valid && !replied && decide (replyDeadline hol contacted p < today.toDays)

/-- Art. 5(9), second subparagraph: a completed closure on the basis of silence complies with
    this paragraph if the entity could presume refusal and informed the consumer accordingly.
    The contact date selects the version; the dispute supplies scope and establishment. -/
def closureForSilenceCompliant (ms : NationalOptions) (d : Dispute) (x : ReplyContext)
    (hol : List Date) (contacted : Date)
    (p : ReplyPeriod) (replied : Bool) (closedOn : Date) (consumerInformed : Bool) : Bool :=
  let v := versionAt contacted
  inScope v ms d && mayPresumeRefusal v x hol contacted p replied closedOn
    (d.establishment != .thirdCountry) && consumerInformed

/-- Art. 5(9): an alleged extension shortening the initial period cannot support a presumed
    refusal. The trader cannot lose any of the time originally allowed on that basis. -/
theorem shortened_period_no_presumption (v : Version) (x : ReplyContext) (hol : List Date)
    (contacted : Date) (p : ReplyPeriod) (n : Nat) (he : p.extendedTo = some n)
    (hs : n < p.workingDays) (replied : Bool) (today : Date) :
    mayPresumeRefusal v x hol contacted p replied today = false := by
  have hn : ¬ p.workingDays < n := by omega
  simp [mayPresumeRefusal, ReplyPeriod.valid, he, hn]

/-- Art. 5(9): a valid reply period never exceeds 30 working days. -/
theorem replyDeadline_le_thirty (hol : List Date) (d : Date) (p : ReplyPeriod)
    (h : p.valid = true) :
    replyDeadline hol d p ≤ EuLaw.Institutions.AccessToDocuments.addWorkingDays hol d.toDays 30 := by
  apply EuLaw.Institutions.AccessToDocuments.addWorkingDays_mono
  simp only [ReplyPeriod.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨h1, h2⟩ := h
  unfold ReplyPeriod.effective
  cases he : p.extendedTo with
  | none => simp; omega
  | some n => simp_all

/-- Art. 5(9): under the original text there is no duty to reply, so no presumed refusal. -/
theorem no_presumption_original (x : ReplyContext) (hol : List Date) (d : Date) (p : ReplyPeriod)
    (r : Bool) (t : Date) : mayPresumeRefusal .original x hol d p r t = false := by
  simp [mayPresumeRefusal, replyDuty]

/-! ## Effectiveness (Art. 8) -/

/-- Art. 8(e): the outcome is due within 90 calendar days of the complete complaint file (day
    number, Reg 1182/71 Art. 3). -/
def outcomeDeadline (hol : List Date) (fileComplete : Date) : Nat :=
  periodEnd hol fileComplete (.days 90)

/-- Art. 8(e), second and third sentences: extension for highly complex disputes. -/
structure Extension where
  /-- The dispute is highly complex. -/
  highlyComplex : Bool
  /-- The parties were informed of the extension and of the expected length. -/
  partiesInformed : Bool
  /-- Additional calendar days. -/
  extraDays : Nat
  deriving Repr

/-- Art. 8(e): the extension is valid only for highly complex disputes with the parties informed. -/
def Extension.valid (x : Extension) : Bool := x.highlyComplex && x.partiesInformed

/-- Art. 8(e): the deadline, with any valid extension. -/
def outcomeDeadlineWith (hol : List Date) (fileComplete : Date) : Option Extension → Nat
  | none => outcomeDeadline hol fileComplete
  | some x =>
      if x.valid then periodEnd hol fileComplete (.days (90 + x.extraDays))
      else outcomeDeadline hol fileComplete

/-- Art. 8(e): the outcome deadline is at least 90 days after the complete file. -/
theorem outcomeDeadline_ge (hol : List Date) (d : Date) : d.toDays + 90 ≤ outcomeDeadline hol d :=
  days_le_periodEnd hol d 90

/-- Art. 8(e): an extension never shortens the period. -/
theorem extension_not_shorter (hol : List Date) (d : Date) (x : Option Extension) :
    outcomeDeadline hol d ≤ outcomeDeadlineWith hol d x := by
  cases x with
  | none => exact Nat.le_refl _
  | some x =>
    simp only [outcomeDeadlineWith]
    split
    · exact periodEnd_le_of_lastDay_le hol d (by decide)
        (by simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega) (by simp [Period.lastDay])
    · exact Nat.le_refl _

/-- Art. 8(e): an invalid extension changes nothing. -/
theorem invalid_extension (hol : List Date) (d : Date) (x : Extension) (h : x.valid = false) :
    outcomeDeadlineWith hol d (some x) = outcomeDeadline hol d := by
  simp [outcomeDeadlineWith, h]

/-- Arts. 5(4) and 8(e): counted from the same day, the three weeks for a refusal end no later
    than the 90 days for the outcome. -/
theorem refusal_before_outcome (hol : List Date) (d : Date) :
    refusalNoticeDeadline hol d ≤ outcomeDeadline hol d :=
  periodEnd_le_of_lastDay_le hol d (by decide) (by decide) (by simp [Period.lastDay])

/-- Art. 8(c): the procedure is free of charge or available at a nominal fee for consumers
    (fee in cents; whether it is nominal is an input). -/
def feeCompliant (feeCents : Nat) (nominal : Bool) : Bool := feeCents == 0 || nominal

/-- Art. 8(c): a free procedure always complies. -/
theorem free_compliant (n : Bool) : feeCompliant 0 n = true := by simp [feeCompliant]

/-! ## Mandatory ADR, lawyers and withdrawal (Arts. 1, 8(b), 9(2), Menini C-75/16) -/

/-- Menini, C-75/16, para. 61: the conditions under which mandatory prior ADR preserves access to
    the judicial system. -/
structure CourtAccess where
  /-- The procedure does not result in a decision binding on the parties. -/
  nonBinding : Bool
  /-- No substantial delay for bringing legal proceedings. -/
  noSubstantialDelay : Bool
  /-- The limitation period is suspended. -/
  suspendsLimitation : Bool
  /-- No costs, or very low costs, for the parties. -/
  noOrVeryLowCosts : Bool
  /-- Electronic means are not the only means of access. -/
  notOnlyElectronic : Bool
  /-- Interim measures are possible in urgent cases. -/
  interimMeasuresPossible : Bool
  deriving Repr

/-- Menini, C-75/16, para. 61: all the conditions are met. -/
def CourtAccess.preserved (c : CourtAccess) : Bool :=
  c.nonBinding && c.noSubstantialDelay && c.suspendsLimitation && c.noOrVeryLowCosts &&
    c.notOnlyElectronic && c.interimMeasuresPossible

/-- Art. 1, Art. 8(b) and Art. 9(2)(a): national rules on ADR procedures. -/
structure NationalADRRules where
  /-- Art. 1, second sentence: ADR is a condition of admissibility of court proceedings. -/
  mandatoryBeforeCourt : Bool := false
  /-- Menini, para. 61: the conditions on access to the courts. -/
  courtAccess : CourtAccess
  /-- Art. 8(b): the consumer must be assisted by a lawyer. -/
  lawyerRequired : Bool := false
  /-- Art. 9(2)(a): the consumer may withdraw only for a valid reason. -/
  withdrawalOnlyForValidReason : Bool := false
  deriving Repr

/-- Arts. 1, 8(b) and 9(2)(a) as read in Menini (C-75/16, operative part): the national rules are
    compatible with the Directive. -/
def compatible (n : NationalADRRules) : Bool :=
  (!n.mandatoryBeforeCourt || n.courtAccess.preserved) && !n.lawyerRequired &&
    !n.withdrawalOnlyForValidReason

/-- Menini, C-75/16, operative part: a lawyer requirement is always incompatible. -/
theorem lawyer_requirement_incompatible (n : NationalADRRules) (h : n.lawyerRequired = true) :
    compatible n = false := by
  simp [compatible, h]

/-- Art. 9(2) and 9(3): the aim of the procedure. -/
inductive Aim where
  | proposing
  | imposing
  | amicable
  deriving DecidableEq, Repr

/-- Art. 9(2)(a): the parties. -/
inductive Party where
  | consumer
  | trader
  deriving DecidableEq, Repr

/-- Art. 9(2)(a) and 9(3): the Directive guarantees a right to withdraw at any stage from a
    procedure proposing a solution; only to the consumer where trader participation is mandatory
    or the outcome binds the trader once the consumer accepts it. -/
def withdrawalGuaranteed (aim : Aim) (traderMandatory bindingOnTraderOnAcceptance : Bool) :
    Party → Bool
  | .consumer => aim == .proposing
  | .trader => aim == .proposing && !traderMandatory && !bindingOnTraderOnAcceptance

/-- Art. 9(2)(a): the consumer can always withdraw from a procedure proposing a solution. -/
theorem consumer_may_withdraw (m b : Bool) : withdrawalGuaranteed .proposing m b .consumer = true :=
  rfl

/-- Art. 9(2)(a): the trader's right is never wider than the consumer's. -/
theorem trader_le_consumer (a : Aim) (m b : Bool)
    (h : withdrawalGuaranteed a m b .trader = true) : withdrawalGuaranteed a m b .consumer = true := by
  simp only [withdrawalGuaranteed, Bool.and_eq_true] at *
  exact h.1.1

/-! ## Liberty (Art. 10) -/

/-- Art. 10(1): a pre-dispute agreement to use ADR binds the consumer unless it was concluded
    before the dispute and deprives him of the courts. -/
def predisputeAgreementBindsConsumer (beforeDispute deprivesCourts : Bool) : Bool :=
  !(beforeDispute && deprivesCourts)

/-- Art. 10(2): an imposed solution may bind a party only if informed in advance of its binding
    nature and specifically accepted; specific acceptance by the trader is not required where
    national rules make solutions binding on traders. -/
def imposedSolutionBinds (p : Party) (informedInAdvance specificallyAccepted
    nationalBindingOnTraders : Bool) : Bool :=
  informedInAdvance &&
    (specificallyAccepted || (p == .trader && nationalBindingOnTraders))

/-- Art. 10(2): an imposed solution never binds a consumer who did not specifically accept it. -/
theorem consumer_must_accept (i n : Bool) : imposedSolutionBinds .consumer i false n = false := by
  cases i <;> rfl

/-! ## Limitation periods (Art. 12) -/

/-- Art. 12(1) and recital 45: the national means of protecting the limitation period. -/
inductive LimitationMeans where
  /-- The period does not run during the procedure. -/
  | suspension
  /-- The period may not end before `days` days after the end of the procedure. -/
  | gracePeriod (days : Nat)
  deriving DecidableEq, Repr

/-- Art. 12(1): the day number on which the limitation period ends, given a non-binding (or
    binding) ADR procedure from `adrStart` to `adrEnd` started before the period ended. -/
def effectiveLimitationEnd (m : LimitationMeans) (limitationEnd adrStart adrEnd : Date)
    (binding : Bool) : Nat :=
  if !binding && adrStart.toDays ≤ limitationEnd.toDays then
    match m with
    | .suspension => limitationEnd.toDays + (adrEnd.toDays - adrStart.toDays)
    | .gracePeriod n => max limitationEnd.toDays (adrEnd.toDays + n)
  else limitationEnd.toDays

/-- Art. 12(1): the protection never shortens the national limitation period. -/
theorem limitation_not_shortened (m : LimitationMeans) (l s e : Date) (b : Bool) :
    l.toDays ≤ effectiveLimitationEnd m l s e b := by
  cases m with
  | suspension => simp only [effectiveLimitationEnd]; split <;> omega
  | gracePeriod n =>
    simp only [effectiveLimitationEnd, Nat.max_def]
    split
    · split <;> omega
    · omega

/-- Art. 12(1): with either means, a limitation period that would have expired during a
    non-binding ADR procedure has not expired when the procedure ends. -/
theorem art12_protects (m : LimitationMeans) (l s e : Date) (hs : s.toDays ≤ l.toDays) :
    e.toDays ≤ effectiveLimitationEnd m l s e false := by
  have hc : (!false && decide (s.toDays ≤ l.toDays)) = true := by simp [hs]
  cases m with
  | suspension => simp only [effectiveLimitationEnd, hc, ↓reduceIte]; omega
  | gracePeriod n =>
    simp only [effectiveLimitationEnd, hc, ↓reduceIte, Nat.max_def]
    split <;> omega

/-! ## Trader information (Art. 13) -/

/-- Art. 13(1) and (2): the trader's ADR information. -/
structure TraderInfo where
  /-- Art. 13(1): the trader commits to or is obliged to use an ADR entity. -/
  committedOrObliged : Bool
  /-- Art. 13(2): the trader has a website. -/
  hasWebsite : Bool := true
  /-- Art. 13(2): the trader uses general terms and conditions (accessible or not online). -/
  hasGTC : Bool := true
  /-- Art. 13(1): the information includes the website address of the ADR entity. -/
  includesEntityWebsite : Bool := true
  /-- Art. 13(2): the information is on the website, clearly and accessibly. -/
  onWebsite : Bool := false
  /-- Art. 13(2)(a) as amended: and prominently. -/
  prominent : Bool := false
  /-- Art. 13(2): the information is in the general terms and conditions themselves. -/
  inGTC : Bool := false
  deriving Repr

/-- Art. 13(1) and (2), as read in C-380/19 (operative part): a committed or obliged trader names
    its ADR entity with its website address, on its website where one exists, and in its general
    terms and conditions where it has them; under the amended text the website information is also
    prominent. -/
def art13_2Compliant (v : Version) (t : TraderInfo) : Bool :=
  !t.committedOrObliged ||
    (t.includesEntityWebsite && (!t.hasWebsite || (t.onWebsite && (v == .original || t.prominent)))
      && (!t.hasGTC || t.inGTC))

/-- C-380/19: information on another page of the website does not replace the terms and
    conditions. -/
theorem website_does_not_replace_gtc (v : Version) (t : TraderInfo) (hc : t.committedOrObliged = true)
    (hg : t.hasGTC = true) (hi : t.inGTC = false) : art13_2Compliant v t = false := by
  simp [art13_2Compliant, hc, hg, hi]

/-- Art. 13(3): information after a complaint the trader could not settle. -/
structure AfterComplaint where
  /-- The information of Art. 13(1) was given. -/
  infoGiven : Bool
  /-- On paper or another durable medium (original text). -/
  durableMedium : Bool := false
  /-- Stating whether the trader will use the ADR entity (original text). -/
  statesWhetherWillUse : Bool := false
  deriving Repr

/-- Art. 13(3): the original and the amended requirements. -/
def art13_3Compliant : Version → AfterComplaint → Bool
  | .original, a => a.infoGiven && a.durableMedium && a.statesWhetherWillUse
  | .amended2025, a => a.infoGiven

/-- Art. 13(3) as amended: the amended text keeps the core duty but drops the form requirements,
    so compliance under the original text implies compliance under the amended text. -/
theorem art13_3_relaxed (a : AfterComplaint) (h : art13_3Compliant .original a = true) :
    art13_3Compliant .amended2025 a = true := by
  simp only [art13_3Compliant, Bool.and_eq_true] at *
  exact h.1.1

/-! ## Assistance, reports (Arts. 7(2), 14, 20(6)) -/

/-- Art. 14(1) (original: consumers) and as replaced (consumers and traders): who can obtain
    assistance in cross-border disputes. -/
def assistanceAvailable (v : Version) : Party → Bool
  | .consumer => true
  | .trader => v == .amended2025

/-- Art. 14(3) as replaced: the ADR contact point to use, by place of residence or establishment. -/
def contactPointPlace (p : Party) (residence establishment : Place) : Place :=
  match p with
  | .consumer => residence
  | .trader => establishment

/-- Art. 7(2): maximum interval between activity reports, in months (annual; as amended, at least
    every two years). -/
def reportIntervalMonths : Version → Nat
  | .original => 12
  | .amended2025 => 24

/-- Art. 20(6): the due date of the `k`-th report of a competent authority (k = 0 is the first,
    9 July 2018, then every four years); once the amended text applies, the later reports are due
    by 1 November of the reporting year (assumption: the version applying on 9 July of that year
    decides). -/
def authorityReportDue (k : Nat) : Date :=
  if k = 0 then ⟨2018, 7, 9⟩
  else if versionAt ⟨2018 + 4 * k, 7, 9⟩ = .amended2025 then ⟨2018 + 4 * k, 11, 1⟩
  else ⟨2018 + 4 * k, 7, 9⟩

/-- Art. 28 of 32013L0011: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art28Addressees : List String := ["Member States"]

end EuLaw.Consumer.ADR

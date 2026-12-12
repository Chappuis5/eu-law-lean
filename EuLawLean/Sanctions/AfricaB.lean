import EuLawLean.Sanctions.AssetFreeze

/-!
# Six African asset-freeze regimes: South Sudan, Burundi, Mali, Niger, Guinea-Bissau, Tunisia

A shared skeleton for "country" asset-freeze regulations under Art. 215 TFEU, instantiated for:

* Council Regulation (EU) 2015/735 of 7 May 2015 concerning restrictive measures in respect of
  the situation in South Sudan (OJ L 117, 8.5.2015, p. 13),
  ELI http://data.europa.eu/eli/reg/2015/735/oj; consolidated 02015R0735-20260624 (after
  Implementing Regulation (EU) 2026/1402, M15). CFSP basis: Decision (CFSP) 2015/740,
  consolidated 02015D0740-20260624.
* Council Regulation (EU) 2015/1755 of 1 October 2015 (Burundi), ELI
  http://data.europa.eu/eli/reg/2015/1755/oj; consolidated 02015R1755-20250924 (after
  Implementing Regulation (EU) 2025/1940, which deleted the last entry). CFSP basis: Decision
  (CFSP) 2015/1763, consolidated 02015D1763-20260930 (after Decision (CFSP) 2026/2197: the
  Decision applies until 31 October 2027).
* Council Regulation (EU) 2017/1770 of 28 September 2017 (Mali), ELI
  http://data.europa.eu/eli/reg/2017/1770/oj; consolidated 02017R1770-20251203 (after
  Implementing Regulation (EU) 2025/2435, which replaced Annex Ia). CFSP basis: Decision (CFSP)
  2017/1775, consolidated 02017D1775-20251203 (after Decision (CFSP) 2025/2436: Art. 8(1),
  the measures apply until 14 December 2026).
* Council Regulation (EU) 2023/2406 of 23 October 2023 (Niger), ELI
  http://data.europa.eu/eli/reg/2023/2406/oj; consolidated 02023R2406-20240913 (only the
  Annex II amendment by Commission Implementing Regulation (EU) 2024/2465). CFSP basis:
  Decision (CFSP) 2023/2287, consolidated 02023D2287-20261013 (after Decision (CFSP)
  2026/2277: Art. 9, applies until 24 October 2027).
* Council Regulation (EU) No 377/2012 of 3 May 2012 (Guinea-Bissau), ELI
  http://data.europa.eu/eli/reg/2012/377/oj; consolidated 02012R0377-20250924 (after
  Implementing Regulation (EU) 2025/1933, which deleted the last six entries). CFSP basis:
  Decision 2012/285/CFSP (which repealed Decision 2012/237/CFSP, still cited in Art. 2(1) of
  the Regulation), consolidated 02012D0285-20250924; no expiry date (Art. 5: kept under
  review, the measures reviewed at least every 12 months).
* Council Regulation (EU) No 101/2011 of 4 February 2011 (Tunisia, misappropriation of State
  funds), ELI http://data.europa.eu/eli/reg/2011/101/oj; consolidated 02011R0101-20260131
  (after Implementing Regulation (EU) 2026/238, which deleted three entries). CFSP basis:
  Decision 2011/72/CFSP, consolidated 02011D0072-20260131 (after Decision (CFSP) 2026/239:
  Art. 5(1), applies until 31 January 2027).

## Status on 11 December 2026 (CELLAR and EUR-Lex)

All six Regulations are in force. Three of them freeze nothing today: the lists of Burundi
(Annex I, emptied by Implementing Regulation 2025/1940 of 22 September 2025), Niger (Annex I,
never filled since 2023) and Guinea-Bissau (Annex I, emptied by Implementing Regulation
2025/1933 of 22 September 2025) are empty, but the frameworks were renewed (Burundi until
31 October 2027, Niger until 24 October 2027, Guinea-Bissau open-ended), so the acts are not
spent. Entries in force: South Sudan 8 in Annex I (UN list) and 1 in Annex II (autonomous,
listed 3 February 2018); Mali 4 in Annex Ia (three listed 4 February 2022, one 25 February
2023; Annex I, the UN list, was emptied by Implementing Regulation (EU) 2024/212 after the UN
regime expired on 31 August 2023 and Art. 2a was deleted by Regulation (EU) 2024/1205);
Tunisia 27 in Part A of Annex I, nine of them deceased (Art. 2a).

Mali: the measures apply until 14 December 2026. A renewal (Council document 15815/26 of
30 November 2026, a Decision amending Decision (CFSP) 2017/1775 and an Implementing Regulation
under Art. 12(1)) was on the agenda of the Council in December 2026 but is not published in the
Official Journal on 11 December 2026; it is not modelled, and `endDate .mali` is the published
date.

The humanitarian exemption: Regulation (EU) 2023/720 inserted Art. 5(4) (South Sudan) and Art.
3a (Mali); Regulation (EU) 2023/1593 inserted Art. 2(4) (Guinea-Bissau); Regulation (EU)
2023/2694 inserted Art. 4a (Burundi, Tunisia) with the Humanitarian Partnership Certificate
holders, Member States' specialised agencies and a silence rule; Regulation 2023/2406 (Niger)
has it in Art. 4 from the start. Mali Art. 3a was brought into line by Regulation (EU)
2024/1205. Commission Implementing Regulation (EU) 2024/2465 only replaced the annexes of
competent authorities.

## Articles modelled (article numbers per act in `Act` docstrings and definitions)

* The freeze and the prohibition of making available (SS Art. 5(1) to (3); Bu Art. 2(1),(2);
  Ma Art. 2; Ni Art. 2(1),(2); GB Art. 2(1),(2); Tu Art. 2(1),(2)); owned or controlled
  entities through `EuLaw.Sanctions.Ownership`.
* Listing criteria (SS Art. 5(1),(2); Bu Art. 2(3); Ma Art. 2b(1); Ni Art. 2(3); GB Art.
  2(1); Tu Art. 2(1)).
* The humanitarian exemption and its actors, and the humanitarian authorisation with the
  5-working-day silence rule and 4-week information duty (Bu 4a, Ma 3a, Ni 4, Tu 4a).
* Derogations: basic needs, legal fees, holding fees, extraordinary expenses (two weeks'
  prior notice), diplomatic missions (Ma 3(1)(e), Ni 3(1)(e)), prior decisions (three
  formulations), prior contracts (absent in Guinea-Bissau; two weeks' prior notice in Tunisia
  Art. 7(b)); the UN-list conditions of South Sudan (Sanctions Committee: 5 working days without
  objection, Art. 6(b); approval, Art. 7(b); 10 working days' notice, Art. 11(c); lien before
  UNSCR 2206 (2015), Art. 9); the information duties after authorisation (within two weeks in
  Mali and Niger).
* Exemptions for crediting frozen accounts and additions (SS 13, Bu 6, Ma 6, Ni 7, GB 6,
  Tu 6).
* South Sudan Arts. 2 to 4: services related to arms and mercenaries, exemptions and
  derogations (prior notification or approval of the Sanctions Committee under UNSCR 2428
  (2018)).
* Tunisia Art. 2a: deceased persons; Art. 9(3): sharing information with Tunisia.
* Niger Art. 9(2) to (4): listed persons report within six weeks; failure is circumvention.
* Reporting and cooperation (SS 14, Bu 7, Ma 7, Ni 8, GB 8, Tu 9), circumvention, liability,
  the no-claims clause (absent in Guinea-Bissau and Tunisia), review at least every 12 months,
  duration (CFSP end dates), scope (SS 26, Bu 17, Ma 15, Ni 19, GB 14, Tu 15).

Reused from Regulation 269/2014 (`EuLaw.Sanctions.Reg269`): the silence rule (`silenceEnd`),
circumvention with dolus eventualis (C-72/11 Afrasiabi, on the same "knowingly and
intentionally" wording), liability, scope, `nextReviewDue`.

Assumptions: whether a listing criterion is met, the purposes of each derogation, good faith,
"reasonable period" (Tunisia Art. 2a(b)) and notifications are inputs. The measures are taken
to apply as long as the CFSP Decision applies (the Regulations themselves have no end date).

Not modelled: the names in the annexes (only their counts and dates), the annexes of
competent authorities, penalties (national law), processing of personal data (Bu 15a, Ma 13a,
Ni 16), arms embargoes and travel bans (CFSP Decisions only).
-/

namespace EuLaw.Sanctions.AfricaB

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments

/-! ## The regimes -/

/-- The six acts. -/
inductive Act where
  /-- Regulation (EU) 2015/735. -/
  | southSudan
  /-- Regulation (EU) 2015/1755. -/
  | burundi
  /-- Regulation (EU) 2017/1770. -/
  | mali
  /-- Regulation (EU) 2023/2406. -/
  | niger
  /-- Regulation (EU) No 377/2012. -/
  | guineaBissau
  /-- Regulation (EU) No 101/2011. -/
  | tunisia
  deriving DecidableEq, Repr

/-- The six acts, as a list. -/
def Act.all : List Act := [.southSudan, .burundi, .mali, .niger, .guineaBissau, .tunisia]

/-- The annex a person is listed in. South Sudan has a UN list (Annex I, designations by the
    Sanctions Committee under UNSCR 2206 (2015)) and an autonomous list (Annex II); every other
    act has only an autonomous list (Mali: Annex Ia since Regulation 2024/1205). -/
inductive Annex where
  | un
  | autonomous
  deriving DecidableEq, Repr

/-- Whether the act has the annex. -/
def Act.hasAnnex : Act → Annex → Bool
  | .southSudan, _ => true
  | _, a => a == .autonomous

/-- Entries in force on 11 December 2026 (counted in the consolidated texts listed in the
    module docstring). -/
def listedCount : Act → Annex → Nat
  | .southSudan, .un => 8
  | .southSudan, .autonomous => 1
  | .mali, .autonomous => 4
  | .tunisia, .autonomous => 27
  | _, _ => 0

/-- Tunisia: entries of deceased persons in Part A of Annex I (Art. 2a). -/
def tunisiaDeceased : Nat := 9

/-- Expiry of the CFSP Decision (last day of application); `none` for an open-ended Decision.
    South Sudan: Decision 2015/740, Art. 12; Burundi: Decision 2015/1763 Art. 6 (Decision
    2026/2197); Mali: Decision 2017/1775 Art. 8(1) (Decision 2025/2436); Niger: Decision
    2023/2287 Art. 9 (Decision 2026/2277); Guinea-Bissau: Decision 2012/285/CFSP Art. 5;
    Tunisia: Decision 2011/72/CFSP Art. 5(1) (Decision 2026/239). -/
def endDate : Act → Option Date
  | .burundi => some ⟨2027, 10, 31⟩
  | .mali => some ⟨2026, 12, 14⟩
  | .niger => some ⟨2027, 10, 24⟩
  | .tunisia => some ⟨2027, 1, 31⟩
  | _ => none

/-- Whether the measures apply on day `d` (assumption: as long as the CFSP Decision applies). -/
def appliesOn (a : Act) (d : Date) : Bool :=
  match endDate a with
  | none => true
  | some e => decide (d ≤ e)

/-- Whether anybody is frozen under the act on 11 December 2026. -/
def freezesSomebody (a : Act) : Bool :=
  listedCount a .un + listedCount a .autonomous > 0

/-- SS Art. 22(4), Bu Art. 13(4), Ma Art. 12(4), Ni Art. 13(4), GB Art. 11(4), Tu Art. 12(4): the
    autonomous list is reviewed "at regular intervals and at least every 12 months". The UN list
    of South Sudan follows the Sanctions Committee (Art. 20(3)) and has no Union review
    period. -/
def reviewPeriodMonths : Annex → Option Nat
  | .autonomous => some 12
  | .un => none

/-! ## Listing criteria -/

/-- The listing criteria. -/
inductive Criterion where
  /-- SS Art. 5(1): designated by the Sanctions Committee (UNSCR 2206 (2015) paras. 6 to 8 and
      12, UNSCR 2428 (2018) para. 14). -/
  | unDesignation
  /-- SS Art. 5(2): obstructing the political process, including by violence or violations of
      ceasefire agreements. -/
  | obstructingPeace
  /-- SS Art. 5(2), Bu Art. 2(3)(b), Ma Art. 2b(1)(a)(iii), Ni Art. 2(3)(d): serious human
      rights violations or abuses (Bu, Ni: also international humanitarian law). -/
  | humanRights
  /-- Bu Art. 2(3)(a): undermining democracy or obstructing a political solution. -/
  | underminingDemocracy
  /-- Ma Art. 2b(1)(a), Ni Art. 2(3)(a), GB Art. 2(1)(i): threatening peace, security or
      stability. -/
  | threateningStability
  /-- Ma Art. 2b(1)(b): obstructing or undermining the political transition, including the
      holding of elections or the handover of power. -/
  | obstructingTransition
  /-- Ni Art. 2(3)(b): undermining the constitutional order. -/
  | constitutionalOrder
  /-- Ni Art. 2(3)(c): undermining democracy or the rule of law, including arbitrary detention
      of democratically elected authorities. -/
  | ruleOfLaw
  /-- Tu Art. 2(1): responsible for the misappropriation of Tunisian State funds. -/
  | misappropriation
  /-- Association with a person listed on another ground (SS Art. 5(2), Bu 2(3)(c), Ma
      2b(1)(c), Ni 2(3)(e), GB 2(1)(ii), Tu 2(1)). -/
  | associated
  deriving DecidableEq, Repr

/-- The criteria each act provides. -/
def criteria : Act → List Criterion
  | .southSudan => [.unDesignation, .obstructingPeace, .humanRights, .associated]
  | .burundi => [.underminingDemocracy, .humanRights, .associated]
  | .mali => [.threateningStability, .humanRights, .obstructingTransition, .associated]
  | .niger => [.threateningStability, .constitutionalOrder, .ruleOfLaw, .humanRights,
      .associated]
  | .guineaBissau => [.threateningStability, .associated]
  | .tunisia => [.misappropriation, .associated]

/-- The annex a criterion leads to. -/
def Criterion.annex : Criterion → Annex
  | .unDesignation => .un
  | _ => .autonomous

/-- A person may be listed by the Council under `c` if the act provides `c` and the person
    meets it. -/
def mayList (a : Act) (c : Criterion) (meets : Bool) : Bool :=
  (criteria a).contains c && meets

/-! ## Freeze and making available -/

/-- A listed person is frozen under the act, if it is listed in an annex of the act and the
    measures apply. Owned or controlled entities: `Ownership.frozen` (the Regulations say
    "belonging to, owned, held or controlled by"). -/
def frozenListed (a : Act) (annex : Annex) (listedHere : Bool) (d : Date) : Bool :=
  a.hasAnnex annex && listedHere && appliesOn a d

/-! ## Humanitarian exemption -/

/-- The actors of the humanitarian exemption. -/
inductive Actor where
  /-- (a) the UN, its programmes, funds, agencies and related organisations. -/
  | un
  /-- (b) international organisations. -/
  | internationalOrg
  /-- (c) humanitarian organisations with UN General Assembly observer status. -/
  | observerStatus
  /-- (d) NGOs in UN Humanitarian or Refugee Response Plans, UN appeals or OCHA clusters. -/
  | responsePlanNgo
  /-- Bu 4a(1)(e), Ma 3a(1)(e), Ni 4(1)(e), Tu 4a(1)(e): Humanitarian Partnership
      Certificate holders, or certified or recognised by a Member State. -/
  | certified
  /-- Bu 4a(1)(f), Ma 3a(1)(f), Ni 4(1)(f), Tu 4a(1)(f): Member States' specialised
      agencies. -/
  | memberStateAgency
  /-- Employees, grantees, subsidiaries or implementing partners of the above, acting in that
      capacity. -/
  | implementingPartner
  /-- SS Art. 5(4)(f): other actors determined by the Sanctions Committee (Annex I) or by the
      Council (Annex II). -/
  | designatedOther
  /-- Anybody else. -/
  | other
  deriving DecidableEq, Repr

/-- The actors covered by the exemption of each act. -/
def exemptActor : Act → Actor → Bool
  | _, .un | _, .internationalOrg | _, .observerStatus | _, .responsePlanNgo
  | _, .implementingPartner => true
  | .southSudan, .designatedOther => true
  | .southSudan, _ | .guineaBissau, _ => false
  | _, .certified | _, .memberStateAgency => true
  | _, _ => false

/-- SS 5(4), Bu 4a(1), Ma 3a(1), Ni 4(1), GB 2(4), Tu 4a(1): the freeze and the prohibition of
    making available do not apply to funds necessary for the timely delivery of humanitarian
    assistance or other activities supporting basic human needs, carried out by an exempt
    actor. No authorisation. -/
def humanitarianExempt (a : Act) (actor : Actor) (necessary : Bool) : Bool :=
  exemptActor a actor && necessary

/-- Bu 4a(2), Ma 3a(2), Ni 4(2), Tu 4a(2): the humanitarian authorisation for anybody else
    exists in these four acts. -/
def hasHumanitarianAuthorisation : Act → Bool
  | .burundi | .mali | .niger | .tunisia => true
  | _ => false

/-- Bu 4a(3), Ma 3a(3), Ni 4(3), Tu 4a(3): deemed granted without a negative decision, a
    request for information or a notice of additional time within five working days of
    receipt (the rule of Reg 269/2014 Art. 2a(3)). -/
def humanitarianDeemedGranted (a : Act) (hol : List Date) (receipt : Date)
    (reaction : Option Date) : Bool :=
  hasHumanitarianAuthorisation a && Reg269.deemedGranted hol receipt reaction

/-- Bu 4a(4), Ma 3a(4), Ni 4(3) second subparagraph, Tu 4a(4): the other Member States and the
    Commission are informed within four weeks of the authorisation (day number of the last
    day, Reg 1182/71). -/
def humanitarianInfoDeadline (hol : List Date) (authorisedOn : Date) : Nat :=
  periodEnd hol authorisedOn (.weeks 4)

/-! ## Derogations -/

/-- Grounds for releasing frozen funds or making funds available. -/
inductive Ground where
  /-- Basic needs of the listed person and (except SS Annex I) dependent family members. -/
  | basicNeeds
  /-- Reasonable professional fees and expenses for legal services. -/
  | legalFees
  /-- Routine holding or maintenance of frozen funds. -/
  | holdingFees
  /-- Extraordinary expenses. -/
  | extraordinary
  /-- Ma 3(1)(e), Ni 3(1)(e): accounts of diplomatic or consular missions or international
      organisations enjoying immunities, for official purposes. -/
  | diplomatic
  /-- Bu 4a(2), Ma 3a(2), Ni 4(2), Tu 4a(2): humanitarian authorisation. -/
  | humanitarian
  /-- A decision (lien, judgment or award) on the funds. -/
  | priorDecision
  /-- A payment due under a contract concluded, or an obligation that arose, before listing. -/
  | priorContract
  deriving DecidableEq, Repr

/-- Whether the act provides the ground for the annex. -/
def Ground.available (a : Act) (annex : Annex) : Ground → Bool
  | .diplomatic => a == .mali || a == .niger
  | .humanitarian => hasHumanitarianAuthorisation a
  | .priorContract => a != .guineaBissau
  | _ => a.hasAnnex annex

/-- The kind of decision relied on. -/
inductive DecisionKind where
  /-- An arbitral decision (award, lien). -/
  | arbitral
  /-- A judicial or administrative decision rendered in the Union. -/
  | unionDecision
  /-- A judicial decision of a third country enforceable in the Member State. -/
  | enforceable
  /-- A third-country decision not enforceable in the Member State. -/
  | foreign
  deriving DecidableEq, Repr

/-- The three formulations of the "prior decision" derogation. -/
inductive DecisionRule where
  /-- SS Art. 10, Bu 4, Ma 4, Ni 5, Tu 5: an arbitral decision rendered before listing, or a
      judicial or administrative decision rendered in the Union, or a judicial decision
      enforceable in the Member State, before or after listing. -/
  | modern
  /-- GB Art. 5(1)(a): a judicial, administrative or arbitral lien established, or judgment
      rendered, before the listing date, whatever its origin. -/
  | priorLien
  /-- SS Art. 9(a),(e): a lien or judgment before the adoption of UNSCR 2206 (2015) on
      3 March 2015, and the Sanctions Committee notified. -/
  | unLien
  deriving DecidableEq, Repr

/-- The decision rule of each act and annex. -/
def decisionRule : Act → Annex → DecisionRule
  | .southSudan, .un => .unLien
  | .guineaBissau, _ => .priorLien
  | _, _ => .modern

/-- UNSCR 2206 (2015) was adopted on 3 March 2015. -/
def unscr2206 : Date := ⟨2015, 3, 3⟩

/-- A request to release frozen funds, or to make funds available, to a listed person. -/
structure Request where
  act : Act
  annex : Annex := .autonomous
  ground : Ground
  /-- Date of listing (SS Annex I: date of UN designation). -/
  listedOn : Date
  /-- Authorised by the competent authority. -/
  authorised : Bool := false
  authorisedOn : Option Date := none
  /-- The purpose required by the ground, as determined by the competent authority. -/
  purposeShown : Bool := true
  /-- Extraordinary expenses (autonomous lists) and Tunisia Art. 7(b): notification of the
      other Member States and the Commission. -/
  notifiedOn : Option Date := none
  /-- SS Annex I: the Sanctions Committee was notified (Arts. 6(b), 7(b), 9(e), 11(c)). -/
  committeeNotifiedOn : Option Date := none
  /-- SS Art. 6(b): the Sanctions Committee objected within five working days. -/
  committeeObjected : Bool := false
  /-- SS Art. 7(b): the Sanctions Committee approved. -/
  committeeApproved : Bool := false
  /-- Prior decision: its kind and date. -/
  decision : Option (DecisionKind × Date) := none
  /-- Prior decision: used only for the claims secured or recognised. -/
  limitedToClaims : Bool := true
  /-- Prior decision: for the benefit of a listed person (excluded). -/
  benefitsListed : Bool := false
  /-- Prior decision: recognition is not contrary to public policy. -/
  publicPolicyOk : Bool := true
  /-- Prior contract: date of the contract or of the obligation. -/
  contractOn : Option Date := none
  /-- Prior contract: the payment would breach the prohibition of making available. -/
  breachesMakingAvailable : Bool := false

/-- Day number by which a notification must be made: `days` calendar days before the
    authorisation ("at least two weeks prior to"). -/
def notifiedAtLeast (days : Nat) (n a : Option Date) : Bool :=
  match n, a with
  | some n, some a => decide (n.toDays + days ≤ a.toDays)
  | _, _ => false

/-- SS Art. 6(b): the determination is notified to the Sanctions Committee and it has not
    objected within five working days; Art. 11(c): notified 10 working days in advance. The
    working days are counted with `hol`. -/
def committeeNoticeInTime (hol : List Date) (k : Nat) (n a : Option Date) : Bool :=
  match n, a with
  | some n, some a => decide (addWorkingDays hol n.toDays k ≤ a.toDays)
  | _, _ => false

/-- Whether the decision relied on qualifies under the rule. -/
def decisionQualifies (rule : DecisionRule) (listedOn : Date) (committeeNotified : Bool) :
    Option (DecisionKind × Date) → Bool
  | none => false
  | some (k, d) =>
    match rule with
    | .modern =>
      match k with
      | .arbitral => decide (d < listedOn)
      | .unionDecision | .enforceable => true
      | .foreign => false
    | .priorLien => decide (d < listedOn)
    | .unLien => decide (d < unscr2206) && committeeNotified

/-- The conditions of the ground, besides the authorisation. -/
def conditions (hol : List Date) (r : Request) : Bool :=
  let ssUn := r.act == .southSudan && r.annex == .un
  match r.ground with
  | .basicNeeds | .legalFees | .holdingFees =>
    -- SS Art. 6(b): Sanctions Committee notified and no objection within 5 working days.
    r.purposeShown &&
      (!ssUn || (r.committeeNotifiedOn.isSome && !r.committeeObjected &&
        committeeNoticeInTime hol 5 r.committeeNotifiedOn r.authorisedOn))
  | .extraordinary =>
    -- SS Art. 7(b): Sanctions Committee approval; otherwise two weeks' prior notice.
    r.purposeShown &&
      (if ssUn then r.committeeNotifiedOn.isSome && r.committeeApproved
       else notifiedAtLeast 14 r.notifiedOn r.authorisedOn)
  | .diplomatic | .humanitarian => r.purposeShown
  | .priorDecision =>
    decisionQualifies (decisionRule r.act r.annex) r.listedOn r.committeeNotifiedOn.isSome
        r.decision
      && r.limitedToClaims && !r.benefitsListed && r.publicPolicyOk
  | .priorContract =>
    let early := match r.contractOn with
      | some c => decide (c < r.listedOn)
      | none => false
    let notice :=
      if ssUn then committeeNoticeInTime hol 10 r.committeeNotifiedOn r.authorisedOn
      else if r.act == .tunisia then notifiedAtLeast 14 r.notifiedOn r.authorisedOn
      else true
    early && !r.breachesMakingAvailable && notice

/-- The release is lawful: the ground exists in the act for the annex, the conditions are met
    and the competent authority authorised it. -/
def permitted (hol : List Date) (r : Request) : Bool :=
  r.ground.available r.act r.annex && conditions hol r && r.authorised

/-- SS 8(2), 10(2), 12(2), Bu 3(2), 4(2), 5(2), GB 4(2), 5(2), Tu 4(2), 5(2): the other
    Member States and the Commission are informed, without a time limit; Ma 3(2), 4(2), 5(2)
    and Ni 3(2), 5(2), 6(2): within two weeks of the authorisation. `none` when there is no
    time limit. -/
def infoDeadline (a : Act) (hol : List Date) (authorisedOn : Date) : Option Nat :=
  if a == .mali || a == .niger then some (periodEnd hol authorisedOn (.weeks 2)) else none

/-! ## Crediting frozen accounts -/

/-- What is added to a frozen account. -/
inductive Addition where
  /-- Funds transferred by third parties (SS Art. 13(1), Bu Art. 6(1), Ma Art. 6(1), Ni Art.
      7(1), GB Art. 6(2), Tu Art. 6(2)); the institution informs the authority without delay. -/
  | thirdPartyTransfer
  /-- Interest or other earnings. -/
  | interest
  /-- Payments due under contracts or obligations prior to listing. -/
  | priorContractPayment
  /-- Payments due under judicial, administrative or arbitral decisions rendered in a Member
      State or enforceable there (Bu 6(2)(c), Ma 6(2)(c), Ni 7(2)(c), Tu 6(1)(c); SS 13(3)
      for Annex II only; not in Guinea-Bissau). -/
  | decisionPayment
  deriving DecidableEq, Repr

/-- An addition to a frozen account is allowed (without authorisation) if it is frozen too
    and, for decision payments, the act provides it. -/
def additionAllowed (a : Act) (annex : Annex) (x : Addition) (frozenToo : Bool) : Bool :=
  frozenToo &&
    match x with
    | .decisionPayment =>
      a != .guineaBissau && !(a == .southSudan && annex == .un)
    | _ => true

/-! ## South Sudan Arts. 2 to 4: arms-related services -/

/-- SS Art. 2: the prohibited services. -/
inductive Service where
  /-- (1) technical assistance, brokering or other services related to military activities or
      arms. -/
  | militaryServices
  /-- (2) financing or financial assistance related to military activities or arms. -/
  | militaryFinancing
  /-- (3) technical assistance, financing or brokering related to armed mercenary
      personnel. -/
  | mercenaries
  deriving DecidableEq, Repr

/-- SS Art. 3 (exemptions) and Art. 4(1) (derogations). -/
inductive ArmsCase where
  /-- Art. 3(a): arms solely for UN personnel (UNMISS, UNISFA). -/
  | unPersonnel
  /-- Art. 3(b): protective clothing temporarily exported for personal use by UN personnel,
      media, humanitarian and development workers. -/
  | protectiveClothing
  /-- Art. 4(1)(a): non-lethal equipment solely for humanitarian or protective use; prior
      notification of the Sanctions Committee. -/
  | nonLethal
  /-- Art. 4(1)(b): arms temporarily exported to protect or evacuate nationals; notification. -/
  | evacuation
  /-- Art. 4(1)(c): African Union Regional Task Force against the LRA; prior notification. -/
  | auRegionalTaskForce
  /-- Art. 4(1)(d): support of the peace agreement; advance approval. -/
  | peaceAgreement
  /-- Art. 4(1)(e): other supplies or assistance; advance approval. -/
  | otherApproved
  /-- None of these. -/
  | noneOfThese
  deriving DecidableEq, Repr

/-- The Sanctions Committee step required under UNSCR 2428 (2018) para. 6. -/
inductive CommitteeStep where
  | priorNotification
  | notification
  | priorApproval
  deriving DecidableEq, Repr

/-- Art. 4(1): the Sanctions Committee step for each derogation. -/
def ArmsCase.step : ArmsCase → Option CommitteeStep
  | .nonLethal | .auRegionalTaskForce => some .priorNotification
  | .evacuation => some .notification
  | .peaceAgreement | .otherApproved => some .priorApproval
  | _ => none

/-- A transaction under Art. 2. -/
structure ArmsTransaction where
  service : Service
  /-- To a person in South Sudan or for use in South Sudan. -/
  southSudanLink : Bool
  case : ArmsCase := .noneOfThese
  /-- The Committee step performed: notified before, notified (at any time), approved before. -/
  notifiedBefore : Bool := false
  notified : Bool := false
  approvedBefore : Bool := false
  /-- Authorised by the competent authority (Art. 4(1)). -/
  authorised : Bool := false

/-- Whether the step required was performed. -/
def stepDone (t : ArmsTransaction) : CommitteeStep → Bool
  | .priorNotification => t.notifiedBefore
  | .notification => t.notified || t.notifiedBefore
  | .priorApproval => t.approvedBefore

/-- Art. 3 applies to services related to arms (Art. 2(1),(2)), not to mercenaries. -/
def exemptArt3 (t : ArmsTransaction) : Bool :=
  t.service != .mercenaries && (t.case == .unPersonnel || t.case == .protectiveClothing)

/-- Art. 4(1): authorised derogation. Points (a) to (d) concern arms and related materiel or
    equipment; point (e) also covers the provision of assistance or personnel. -/
def derogationArt4 (t : ArmsTransaction) : Bool :=
  match t.case.step with
  | some s => t.authorised && stepDone t s &&
      (t.service != .mercenaries || t.case == .otherApproved)
  | none => false

/-- Art. 2: the transaction is prohibited. -/
def armsProhibited (t : ArmsTransaction) : Bool :=
  t.southSudanLink && !exemptArt3 t && !derogationArt4 t

/-! ## Tunisia Art. 2a: deceased persons -/

/-- The situation after the death of a listed person. -/
structure Deceased where
  /-- A criminal conviction for misappropriation before death. -/
  convictedBeforeDeath : Bool
  /-- (a) The court orders for recovery and fines have been executed. -/
  recoveryOrdersExecuted : Bool := false
  /-- (b) The "reasonable period of time" has elapsed (input). -/
  reasonablePeriodOver : Bool := false
  /-- (b) A civil or administrative recovery action was brought within that period. -/
  actionBroughtInPeriod : Bool := false
  /-- (b) The action was dismissed. -/
  actionDismissed : Bool := false
  /-- (b) The action was upheld and the recovery order executed. -/
  actionExecuted : Bool := false

/-- Tu Art. 2a: the funds of the deceased person stay frozen. -/
def staysFrozen (x : Deceased) : Bool :=
  if x.convictedBeforeDeath then !x.recoveryOrdersExecuted
  else if x.actionBroughtInPeriod then !(x.actionDismissed || x.actionExecuted)
  else !x.reasonablePeriodOver

/-- Tu Art. 12(5): the Council delists once the Art. 2a conditions are no longer met. -/
def mustDelist (x : Deceased) : Bool := !staysFrozen x

/-! ## Reporting, circumvention, claims -/

/-- SS 14(1), Bu 7(1), Ma 7(1), Ni 8(1), GB 8(1), Tu 9(1): information facilitating
    compliance (accounts and amounts frozen) is supplied immediately to the competent
    authority, subject to confidentiality rules (Ma 7(2), Ni 8(2): judicial confidentiality
    and lawyer-client privilege, Art. 7 of the Charter). -/
def mustSupply (protectedByConfidentiality : Bool) : Bool := !protectedByConfidentiality

/-- Use of information: only for the purposes for which it was provided; Tu Art. 9(3):
    Member States may share it with Tunisia and other Member States to assist the recovery of
    misappropriated assets. -/
def mayShareWithThirdCountry (a : Act) (forAssetRecovery : Bool) : Bool :=
  a == .tunisia && forAssetRecovery

/-- Ni Art. 9(2)(a): a listed person reports its funds within six weeks from listing (day
    number of the last day). -/
def nigerReportDeadline (hol : List Date) (listedOn : Date) : Nat :=
  periodEnd hol listedOn (.weeks 6)

/-- Ni Art. 9(3): failure to report is participation in circumvention. -/
def nigerFailureToReport (hol : List Date) (listedOn : Date) (reportedOn : Option Date)
    (today : Date) : Bool :=
  match reportedOn with
  | some r => decide (nigerReportDeadline hol listedOn < r.toDays)
  | none => decide (nigerReportDeadline hol listedOn < today.toDays)

/-- Ni Art. 9(4): the Member State informs the Commission within two weeks of receipt. -/
def nigerForwardDeadline (hol : List Date) (receivedOn : Date) : Nat :=
  periodEnd hol receivedOn (.weeks 2)

/-- Circumvention (SS Art. 15, Bu Art. 8, Ma Art. 8, Ni Art. 9(1), GB Art. 2(3), Tu Art. 2(3)):
    the Reg 269/2014 test. -/
def circumventionUnder (_a : Act) (p : Reg269.Participation) : Bool := Reg269.circumvents p

/-- SS Art. 17, Bu Art. 10, Ma Art. 10, Ni Art. 11: the no-claims clause. Guinea-Bissau and
    Tunisia have none. -/
def hasNoClaims : Act → Bool
  | .guineaBissau | .tunisia => false
  | _ => true

/-- A claim in connection with a contract affected by the measures is not satisfied if made
    by a listed person or someone acting through or on its behalf; in enforcement proceedings
    the claimant bears the onus of proving that satisfying it is not prohibited (SS 17(2),
    Bu 10(2), Ma 10(2), Ni 11(2)). -/
def claimSatisfiable (a : Act) (byListedOrOnBehalf provedNotProhibited : Bool) : Bool :=
  !hasNoClaims a || (!byListedOrOnBehalf && provedNotProhibited)

/-! ## Theorems -/

/-- Three acts in force freeze nothing: Burundi, Niger, Guinea-Bissau. -/
theorem empty_lists :
    Act.all.filter (fun a => !freezesSomebody a) = [.burundi, .niger, .guineaBissau] := by
  decide

/-- The empty regimes are not spent: Burundi and Niger still apply on 11 December 2026 and
    Guinea-Bissau is open-ended. -/
theorem empty_but_in_force :
    [Act.burundi, .niger, .guineaBissau].all (fun a => appliesOn a ⟨2026, 12, 11⟩) = true := by
  decide

/-- Mali: the measures apply on 11 and 14 December 2026, not on 15 December 2026 unless
    renewed. -/
theorem mali_expiry :
    appliesOn .mali ⟨2026, 12, 14⟩ = true ∧ appliesOn .mali ⟨2026, 12, 15⟩ = false := by
  decide

/-- Mali has the earliest expiry of the dated regimes. -/
theorem mali_first_to_expire :
    Act.all.all (fun a => match endDate a with
      | some e => decide ((⟨2026, 12, 14⟩ : Date) ≤ e) | none => true) = true := by
  decide

/-- Once the end date has passed, nobody is frozen under the act. -/
theorem not_frozen_after_end {a : Act} {e d : Date} (h : endDate a = some e) (hd : e < d)
    (annex : Annex) (l : Bool) : frozenListed a annex l d = false := by
  have : ¬ d ≤ e := fun h' => absurd (Nat.lt_of_lt_of_le hd h') (Nat.lt_irrefl _)
  simp [frozenListed, appliesOn, h, this]

/-- An open-ended regime applies whatever the date. -/
theorem open_ended_applies {a : Act} (h : endDate a = none) (d : Date) : appliesOn a d = true :=
  by simp [appliesOn, h]

/-- Only South Sudan has a UN list. -/
theorem un_list_only_south_sudan (a : Act) (h : a.hasAnnex .un = true) : a = .southSudan := by
  cases a <;> simp_all [Act.hasAnnex]

/-- A criterion of another act cannot ground a listing: Tunisia lists only for
    misappropriation and association. -/
theorem tunisia_misappropriation_only (c : Criterion) (h : mayList .tunisia c true = true) :
    c = .misappropriation ∨ c = .associated := by
  cases c <;> simp_all [mayList, criteria]

/-- Every act allows listing associates. -/
theorem associates_everywhere : Act.all.all (fun a => mayList a .associated true) = true := by
  decide

/-- The humanitarian exemption always covers the UN and its implementing partners. -/
theorem exemption_un (a : Act) : humanitarianExempt a .un true = true ∧
    humanitarianExempt a .implementingPartner true = true := by
  cases a <;> decide

/-- Guinea-Bissau and South Sudan do not cover Humanitarian Partnership Certificate holders as
    such. -/
theorem certified_not_everywhere :
    humanitarianExempt .guineaBissau .certified true = false ∧
    humanitarianExempt .southSudan .certified true = false ∧
    humanitarianExempt .burundi .certified true = true := by decide

/-- The exemption never covers anybody else, and never activities that are not necessary. -/
theorem exemption_requires (a : Act) (x : Actor) :
    humanitarianExempt a .other true = false ∧ humanitarianExempt a x false = false := by
  cases a <;> cases x <;> decide

/-- No deemed humanitarian authorisation in South Sudan or Guinea-Bissau. -/
theorem no_silence_rule (hol : List Date) (r : Date) :
    humanitarianDeemedGranted .southSudan hol r none = false ∧
    humanitarianDeemedGranted .guineaBissau hol r none = false := by
  simp [humanitarianDeemedGranted, hasHumanitarianAuthorisation]

/-- A reaction within the five working days blocks the deemed grant. -/
theorem humanitarian_reaction_blocks (a : Act) (hol : List Date) (receipt r : Date)
    (h : r.toDays ≤ Reg269.silenceEnd hol receipt) :
    humanitarianDeemedGranted a hol receipt (some r) = false := by
  simp [humanitarianDeemedGranted, Reg269.reaction_in_time_blocks hol receipt r h]

/-- Every derogation needs an authorisation. -/
theorem permitted_needs_authorisation (hol : List Date) (r : Request)
    (h : permitted hol r = true) : r.authorised = true := by
  simp only [permitted, Bool.and_eq_true] at h; exact h.2

/-- Guinea-Bissau has no prior-contract derogation. -/
theorem guineaBissau_no_prior_contract (hol : List Date) (r : Request)
    (ha : r.act = .guineaBissau) (hg : r.ground = .priorContract) : permitted hol r = false := by
  simp [permitted, Ground.available, ha, hg]

/-- Only Mali and Niger have the diplomatic derogation. -/
theorem diplomatic_only (a : Act) (annex : Annex) (h : Ground.diplomatic.available a annex = true) :
    a = .mali ∨ a = .niger := by
  cases a <;> simp_all [Ground.available]

/-- Modern rule: an arbitral award rendered on or after the listing date never qualifies. -/
theorem late_award_excluded (listedOn d : Date) (c : Bool) (h : listedOn ≤ d) :
    decisionQualifies .modern listedOn c (some (.arbitral, d)) = false := by
  have : ¬ d.toDays < listedOn.toDays := by
    have : listedOn.toDays ≤ d.toDays := h; omega
  simp [decisionQualifies]; exact this

/-- Modern rule: a Union judgment qualifies whatever its date. -/
theorem union_judgment_any_time (listedOn d : Date) (c : Bool) :
    decisionQualifies .modern listedOn c (some (.unionDecision, d)) = true := rfl

/-- Guinea-Bissau: even a Union judgment must predate the listing (a stricter rule than the
    modern one). -/
theorem guineaBissau_judgment_must_predate (listedOn d : Date) (c : Bool) (h : listedOn ≤ d) :
    decisionQualifies .priorLien listedOn c (some (.unionDecision, d)) = false := by
  have : ¬ d.toDays < listedOn.toDays := by
    have : listedOn.toDays ≤ d.toDays := h; omega
  simp [decisionQualifies]; exact this

/-- South Sudan Annex I: without notification of the Sanctions Committee, no decision
    qualifies. -/
theorem un_lien_needs_notification (listedOn : Date) (x : Option (DecisionKind × Date)) :
    decisionQualifies .unLien listedOn false x = false := by
  cases x with
  | none => rfl
  | some p => simp [decisionQualifies]

/-- The prior-decision derogation never benefits a listed person. -/
theorem decision_not_for_listed (hol : List Date) (r : Request) (hg : r.ground = .priorDecision)
    (hb : r.benefitsListed = true) : permitted hol r = false := by
  simp [permitted, conditions, hg, hb]

/-- Extraordinary expenses (autonomous list): an authorisation less than two weeks after the
    notification is not lawful. -/
theorem extraordinary_two_weeks (hol : List Date) (r : Request) (hg : r.ground = .extraordinary)
    (ha : r.annex = .autonomous) {n a : Date} (hn : r.notifiedOn = some n)
    (hau : r.authorisedOn = some a) (h : a.toDays < n.toDays + 14) : permitted hol r = false := by
  have : ¬ n.toDays + 14 ≤ a.toDays := by omega
  simp [permitted, conditions, hg, ha, notifiedAtLeast, hn, hau, this]

/-- South Sudan Annex I: extraordinary expenses need the approval of the Sanctions
    Committee. -/
theorem ss_extraordinary_needs_approval (hol : List Date) (r : Request)
    (hact : r.act = .southSudan) (ha : r.annex = .un) (hg : r.ground = .extraordinary)
    (hap : r.committeeApproved = false) : permitted hol r = false := by
  simp [permitted, conditions, hact, ha, hg, hap]

/-- South Sudan Annex I: an objection of the Sanctions Committee bars a basic-needs
    authorisation. -/
theorem ss_objection_bars (hol : List Date) (r : Request) (hact : r.act = .southSudan)
    (ha : r.annex = .un) (hg : r.ground = .basicNeeds) (ho : r.committeeObjected = true) :
    permitted hol r = false := by
  simp [permitted, conditions, hact, ha, hg, ho]

/-- Prior contract: a contract on or after the listing date never qualifies. -/
theorem late_contract_excluded (hol : List Date) (r : Request) (hg : r.ground = .priorContract)
    {c : Date} (hc : r.contractOn = some c) (h : r.listedOn ≤ c) : permitted hol r = false := by
  have : ¬ c < r.listedOn := by
    show ¬ c.toDays < r.listedOn.toDays
    have : r.listedOn.toDays ≤ c.toDays := h; omega
  simp [permitted, conditions, hg, hc, this]

/-- Only Mali and Niger set a time limit for informing the other Member States. -/
theorem info_deadline_some (a : Act) (hol : List Date) (d : Date) :
    (infoDeadline a hol d).isSome = (a == .mali || a == .niger) := by
  unfold infoDeadline; split <;> simp_all

/-- Additions to frozen accounts must themselves be frozen. -/
theorem addition_frozen (a : Act) (annex : Annex) (x : Addition) :
    additionAllowed a annex x false = false := by simp [additionAllowed]

/-- Guinea-Bissau: payments under decisions cannot be credited under the exemption. -/
theorem guineaBissau_no_decision_payments (annex : Annex) :
    additionAllowed .guineaBissau annex .decisionPayment true = false := by
  cases annex <;> rfl

/-- South Sudan Art. 3: services for arms for UN personnel are exempt without authorisation. -/
theorem ss_un_exempt (s : Service) (h : s ≠ .mercenaries) :
    armsProhibited { service := s, southSudanLink := true, case := .unPersonnel } = false := by
  cases s <;> simp_all [armsProhibited, exemptArt3]

/-- South Sudan Art. 4(1)(d),(e): without the advance approval of the Sanctions Committee, an
    authorisation does not lift the prohibition. -/
theorem ss_approval_needed (t : ArmsTransaction) (hl : t.southSudanLink = true)
    (hc : t.case = .peaceAgreement ∨ t.case = .otherApproved) (hap : t.approvedBefore = false) :
    armsProhibited t = true := by
  rcases hc with hc | hc <;>
    simp [armsProhibited, exemptArt3, derogationArt4, hl, hc, ArmsCase.step, stepDone, hap]

/-- South Sudan Art. 2: services without a link to South Sudan are outside the prohibition. -/
theorem ss_no_link (t : ArmsTransaction) (h : t.southSudanLink = false) :
    armsProhibited t = false := by simp [armsProhibited, h]

/-- Tunisia Art. 2a(a): after a conviction, the funds stay frozen until recovery is executed,
    however long it takes. -/
theorem convicted_stays_frozen (x : Deceased) (hc : x.convictedBeforeDeath = true)
    (he : x.recoveryOrdersExecuted = false) : staysFrozen x = true := by
  simp [staysFrozen, hc, he]

/-- Tunisia Art. 2a(b): a recovery action brought in time keeps the freeze beyond the
    reasonable period. -/
theorem action_extends (x : Deceased) (hc : x.convictedBeforeDeath = false)
    (ha : x.actionBroughtInPeriod = true) (hd : x.actionDismissed = false)
    (he : x.actionExecuted = false) : staysFrozen x = true := by
  simp [staysFrozen, hc, ha, hd, he]

/-- Tunisia Art. 2a(b): without conviction or action, the freeze ends with the reasonable
    period, and the Council must delist (Art. 12(5)). -/
theorem no_action_lapses (x : Deceased) (hc : x.convictedBeforeDeath = false)
    (ha : x.actionBroughtInPeriod = false) (hp : x.reasonablePeriodOver = true) :
    mustDelist x = true := by
  simp [mustDelist, staysFrozen, hc, ha, hp]

/-- Niger Art. 9(2): the report deadline is never before six weeks after listing. -/
theorem niger_report_ge (hol : List Date) (listedOn : Date) :
    listedOn.toDays + 42 ≤ nigerReportDeadline hol listedOn := by
  have := lastDay_le_periodEnd hol listedOn (.weeks 6)
  simp only [Period.lastDay] at this
  simp only [nigerReportDeadline]; omega

/-- No no-claims clause in Guinea-Bissau and Tunisia: a listed claimant is not barred by the
    Regulation. -/
theorem no_claims_absent :
    claimSatisfiable .guineaBissau true false = true ∧
    claimSatisfiable .tunisia true false = true ∧
    claimSatisfiable .mali true true = false := by decide

/-- Where the clause exists, a claimant who does not prove the claim is not prohibited
    fails. -/
theorem onus_on_claimant (a : Act) (h : hasNoClaims a = true) (b : Bool) :
    claimSatisfiable a b false = false := by simp [claimSatisfiable, h]

/-- Only Tunisia allows information to be shared with the third country. -/
theorem share_only_tunisia (a : Act) (h : mayShareWithThirdCountry a true = true) :
    a = .tunisia := by
  simp [mayShareWithThirdCountry] at h; exact h

/-! ### Art. 15 of 32012R0377: entry into force -/

/-- Art. 15 of 32012R0377: publication in the Official Journal on 4 May 2012. -/
def art15Publication : EuLaw.Time.Date := ⟨2012, 5, 4⟩

/-- Art. 15 of 32012R0377: entry into force on the day of its publication, that is 4 May 2012. -/
def art15EntryIntoForce : EuLaw.Time.Date := ⟨2012, 5, 4⟩

/-! ### Art. 18 of 32015R1755: entry into force -/

/-- Art. 18 of 32015R1755: publication in the Official Journal on 2 October 2015. -/
def art18Publication : EuLaw.Time.Date := ⟨2015, 10, 2⟩

/-- Art. 18 of 32015R1755: entry into force on the day of its publication, that is 2 October 2015. -/
def art18EntryIntoForce : EuLaw.Time.Date := ⟨2015, 10, 2⟩

/-! ### Art. 28 of 32015R0735: entry into force -/

/-- Art. 28 of 32015R0735: publication in the Official Journal on 8 May 2015. -/
def art28Publication : EuLaw.Time.Date := ⟨2015, 5, 8⟩

/-- Art. 28 of 32015R0735: entry into force on the day following its publication, that is 9 May 2015. -/
def art28EntryIntoForce : EuLaw.Time.Date := ⟨2015, 5, 9⟩

/-! ### Art. 16 of 32011R0101: entry into force -/

/-- Art. 16 of 32011R0101: publication in the Official Journal on 5 February 2011. -/
def art16Publication : EuLaw.Time.Date := ⟨2011, 2, 5⟩

/-- Art. 16 of 32011R0101: entry into force on the day of its publication, that is 5 February 2011. -/
def art16EntryIntoForce : EuLaw.Time.Date := ⟨2011, 2, 5⟩

/-! ### Art. 16 of 32017R1770: entry into force -/

/-- Art. 16 of 32017R1770: publication in the Official Journal on 29 September 2017. -/
def art16Publication32017R1770 : EuLaw.Time.Date := ⟨2017, 9, 29⟩

/-- Art. 16 of 32017R1770: entry into force on the day following its publication, that is 30 September 2017. -/
def art16EntryIntoForce32017R1770 : EuLaw.Time.Date := ⟨2017, 9, 30⟩

/-! ### Art. 27 of 32015R0735: repeal -/

/-- Art. 27 of 32015R0735: Regulation (EU) No 748/2014 is repealed. -/
def art27Repealed : String := "Regulation (EU) No 748/2014"

end EuLaw.Sanctions.AfricaB

import EuLawLean.Time.Calendar
import EuLawLean.CriminalProcedure.VictimsRights

/-!
# Directive 2004/80/EC: compensation to crime victims

Source: Council Directive 2004/80/EC of 29 April 2004 relating to compensation to crime victims,
OJ L 261, 6.8.2004, p. 15, ELI <http://data.europa.eu/eli/dir/2004/80/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32004L0080>). Version used: the original text
`32004L0080`. CELLAR records no amending act and no corrigendum, so the original text is the text
in force on 11 December 2026. Pending proposals were not checked against their text; none is
modelled.

The Directive was adopted on the basis of Art. 308 EC (recital 9), outside Title IV of the EC
Treaty, so it is addressed to all Member States (Art. 21), Denmark and Ireland included. The
Member States are therefore a type parameter `S` of the routing model, with no exception.

## Checked figures and rules

* Art. 1: where a violent intentional crime was committed in a Member State other than the one
  where the applicant for compensation is habitually resident, the applicant may submit the
  application to an authority or body in the Member State of residence.
* Art. 2: compensation is paid by the competent authority of the Member State on whose territory
  the crime was committed.
* Art. 3: assisting authorities (3(1)) and deciding authorities (3(2)); administrative formalities
  kept to a minimum (3(3)).
* Art. 4: potential applicants have access to essential information on the possibilities to
  apply.
* Art. 5: the assisting authority provides the Art. 4 information and the application forms
  (5(1)), general guidance on request (5(2)), and makes no assessment of the application (5(3)).
* Art. 6: transmission of the application and supporting documents to the deciding authority
  "as quickly as possible" (6(1)), on the standard form of Art. 14 (6(2)), in the languages of
  Art. 11(1) (6(3)).
* Art. 7: on receipt, the deciding authority sends "as soon as possible", to the assisting
  authority and to the applicant, (a) the contact person or department, (b) an acknowledgement of
  receipt and (c) if possible the approximate time of the decision.
* Art. 8: guidance on requests for supplementary information, then transmission on request of the
  applicant directly to the deciding authority.
* Art. 9: hearing directly by the deciding authority (telephone or video) only in cooperation with
  the assisting authority, on a voluntary basis and without coercive measures (9(1)(a), 9(2)), or
  by the assisting authority, which transmits a report (9(1)(b)).
* Art. 10: the decision is sent on the standard form to the applicant and to the assisting
  authority as soon as possible after it is taken.
* Art. 11: languages, with the exceptions for the full text of decisions and hearing reports
  (11(1)); no reimbursement of charges or costs for the assisting authority's services, from the
  applicant or the deciding authority (11(2)); no authentication (11(3)).
* Art. 12: the cross-border rules operate on the national schemes (12(1)); every Member State has
  a scheme for victims of violent intentional crimes committed on its territory guaranteeing fair
  and appropriate compensation (12(2)).
* Art. 13(1): information to the Commission no later than 1 July 2005, points (a) to (d).
* Art. 14: standard forms established at the latest by 31 October 2005.
* Art. 16: central contact points, tasks (a) to (c).
* Art. 17: more favourable provisions (a) and compensation of crimes committed abroad (b) remain
  possible.
* Art. 18: compliance by 1 January 2006, by 1 July 2005 for Art. 12(2) (18(1)); optional
  limitation to crimes committed after 30 June 2005 (18(2)).
* Art. 19: Commission report no later than 1 January 2009.
* Art. 20: entry into force on the twentieth day following publication (6 August 2004), that is
  26 August 2004.

## Case law (operative parts and cited paragraphs read on CELLAR in this run)

* C-601/14 Commission v Italy (11 October 2016, Grand Chamber): a Member State fails to fulfil
  Art. 12(2) when its scheme does not cover, in cross-border situations, victims of all violent
  intentional crimes committed on its territory.
* C-129/19 Presidenza del Consiglio dei Ministri v BV (16 July 2020, Grand Chamber): Art. 12(2)
  requires a scheme covering all victims of violent intentional crime committed on the territory,
  not only victims in a cross-border situation (paragraph 52); State liability applies to the
  failure to transpose it in time towards residents (point 1); a fixed rate for victims of sexual
  violence fixed without taking into account the seriousness of the consequences is not fair and
  appropriate (point 2).
* C-126/23 (7 November 2024): Art. 12(2) precludes making, in the case of homicide, the right of
  the parents subject to the absence of a surviving spouse and children, and the right of
  siblings subject to the absence of the parents.
* C-284/24 (2 October 2025): Art. 12(2) precludes excluding, as a matter of principle, any
  compensation for pain and suffering; complete reparation is not required, but account must be
  taken of the seriousness of the consequences and of the reparation obtainable from the
  offender's tortious liability.

## Assumptions

* The applicant may always apply directly to the deciding authority of the State where the crime
  was committed, under that State's scheme (Art. 12(1)); Art. 1 adds the option of the assisting
  authority of the State of residence. Arts. 6 to 10 concern only applications transmitted by an
  assisting authority, so the direct route has no transmission, receipt or copy events.
* Art. 2 names "the competent authority" of the State of the crime without saying it is the
  deciding authority; the payer is therefore recorded as a State (`payingState`), not as an
  authority.
* "As quickly as possible", "as soon as possible", "essential information" and the minimum of
  formalities are open concepts and are Boolean inputs. Time is otherwise not measured: the
  Directive sets no period for the authorities.
* "Fair and appropriate" (Art. 12(2)) is open: the model lists only the defects the Court has
  held incompatible; a scheme without them is not thereby proved compliant.
* Art. 18(2): "after 30 June 2005" is read as strictly after that day.
-/

namespace EuLaw.CriminalProcedure.VictimCompensation

open EuLaw.Time

/-! ## Dates (Arts. 13, 14, 18 to 20) -/

/-- Signature clause after Art. 21: done at Luxembourg on 29 April 2004. -/
def adoption : Date := ⟨2004, 4, 29⟩

/-- Art. 20: publication in OJ L 261 of 6 August 2004. -/
def publication : Date := ⟨2004, 8, 6⟩

/-- Art. 20: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 18(1): compliance with Art. 12(2) by 1 July 2005. -/
def schemeDeadline : Date := ⟨2005, 7, 1⟩

/-- Art. 18(1): compliance with the rest of the Directive by 1 January 2006 at the latest. -/
def transpositionDeadline : Date := ⟨2006, 1, 1⟩

/-- Art. 13(1): information to the Commission no later than 1 July 2005. -/
def commissionInfoDue : Date := ⟨2005, 7, 1⟩

/-- Art. 14: standard forms established at the latest by 31 October 2005. -/
def standardFormsDue : Date := ⟨2005, 10, 31⟩

/-- Art. 19: report of the Commission no later than 1 January 2009. -/
def reviewReportDue : Date := ⟨2009, 1, 1⟩

/-- Art. 18(2): the optional limitation covers only crimes committed after 30 June 2005. -/
def optionalCutOff : Date := ⟨2005, 6, 30⟩

/-- Art. 18(2): whether a crime committed on `crimeDate` falls within the national measures, when
    the Member State has (`limitationUsed`) or has not used the option. -/
def temporallyCovered (limitationUsed : Bool) (crimeDate : Date) : Bool :=
  !limitationUsed || decide (optionalCutOff < crimeDate)

/-- Art. 18(1): the two sets of obligations with different compliance dates. -/
inductive Obligation where
  /-- Art. 12(2): the national compensation scheme. -/
  | nationalScheme
  /-- Arts. 1 to 11 and the rest of the Directive. -/
  | rest
  deriving DecidableEq, Repr

/-- Art. 18(1): the date from which an obligation must be complied with. -/
def Obligation.dueFrom : Obligation → Date
  | .nationalScheme => schemeDeadline
  | .rest => transpositionDeadline

/-- Art. 18(1): whether an obligation must be complied with on date `d`. -/
def due (o : Obligation) (d : Date) : Bool := decide (o.dueFrom ≤ d)

/-- Art. 20: the Directive entered into force on 26 August 2004. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2004, 8, 26⟩ := by decide

/-- Arts. 13, 14, 18 to 20: the dates are in order, from adoption to the review report. -/
theorem dates_in_order :
    adoption < publication ∧ publication < entryIntoForce ∧ entryIntoForce < schemeDeadline ∧
    schemeDeadline < standardFormsDue ∧ standardFormsDue < transpositionDeadline ∧
    transpositionDeadline < reviewReportDue := by decide

/-- Art. 18(1): whenever the cross-border rules must be complied with, so must Art. 12(2). -/
theorem scheme_due_before_rest (d : Date) (h : due .rest d = true) :
    due .nationalScheme d = true := by
  have h0 : schemeDeadline.toDays ≤ transpositionDeadline.toDays := by decide
  have h1 : transpositionDeadline.toDays ≤ d.toDays := of_decide_eq_true h
  exact decide_eq_true (show schemeDeadline.toDays ≤ d.toDays by omega)

/-- Art. 18(2): without the optional limitation every crime date is covered. -/
theorem temporallyCovered_without_limitation (d : Date) : temporallyCovered false d = true := by
  simp [temporallyCovered]

/-! ## Arts. 1 to 3: the case, the authorities and the routes -/

variable {S : Type}

/-- Art. 3(1) and 3(2): the role of an authority in the cross-border procedure. -/
inductive Role where
  /-- Art. 3(1): assisting authority, responsible for applying Art. 1. -/
  | assisting
  /-- Art. 3(2): deciding authority, responsible for deciding upon applications. -/
  | deciding
  deriving DecidableEq, Repr

/-- Art. 3: an authority, identified by its Member State and its role. -/
structure Authority (S : Type) where
  /-- Art. 3: the Member State that established or designated it. -/
  state : S
  /-- Art. 3(1) or 3(2). -/
  role : Role
  deriving DecidableEq, Repr

/-- Arts. 1 and 2: the facts of an application. -/
structure Case (S : Type) where
  /-- Art. 2: the Member State on whose territory the crime was committed. -/
  crimeState : S
  /-- Art. 1: the Member State where the applicant is habitually resident. -/
  residence : S
  /-- Arts. 1 and 12: the crime is a violent intentional crime. -/
  violentIntentional : Bool
  deriving DecidableEq, Repr

/-- Art. 1: a cross-border situation, a violent intentional crime committed in a Member State
    other than that of the applicant's habitual residence. -/
def crossBorder  [DecidableEq S] (c : Case S) : Bool :=
  c.violentIntentional && decide (c.crimeState ≠ c.residence)

/-- Art. 1 and Art. 12(1): the two ways of applying. -/
inductive Channel where
  /-- Art. 12(1): directly to the deciding authority of the State of the crime. -/
  | direct
  /-- Art. 1: through the assisting authority of the State of residence. -/
  | viaAssisting
  deriving DecidableEq, Repr

/-- Arts. 1 and 12: whether a channel is open to the applicant under the Directive. The direct
    application is open for every violent intentional crime (Art. 12(2), C-129/19, paragraph 52);
    the assisting authority only in a cross-border situation (Art. 1). -/
def channelAvailable  [DecidableEq S] (c : Case S) : Channel → Bool
  | .direct => c.violentIntentional
  | .viaAssisting => crossBorder c

/-- Art. 3(2) with Art. 2: the deciding authority is that of the State where the crime was
    committed. -/
def decidingAuthority (c : Case S) : Authority S := ⟨c.crimeState, .deciding⟩

/-- Art. 1 with Art. 3(1): the assisting authority is that of the State of residence. -/
def assistingAuthority (c : Case S) : Authority S := ⟨c.residence, .assisting⟩

/-- Art. 2: the Member State whose competent authority pays the compensation. -/
def payingState (c : Case S) : S := c.crimeState

/-- Art. 1 and Art. 12(1): the authority to which the application is first submitted. -/
def firstAuthority (c : Case S) : Channel → Authority S
  | .direct => decidingAuthority c
  | .viaAssisting => assistingAuthority c

/-! ## Arts. 6 to 10: the events of the procedure -/

/-- Arts. 1, 2 and 6 to 10: an event of the procedure. -/
inductive Event (S : Type) where
  /-- Art. 1: the application is submitted to an authority. -/
  | submitted (dst : Authority S)
  /-- Arts. 6(1), 8 and 9(1)(b): a transmission from one authority to another. -/
  | transmitted (src dst : Authority S)
  /-- Art. 7: the receipt information, sent to the applicant and, if any, an assisting
      authority. -/
  | receiptInfoSent (src : Authority S) (copyTo : Option (Authority S))
  /-- Art. 3(2): the decision on the application. -/
  | decided (auth : Authority S)
  /-- Art. 10: the decision, sent to the applicant and, if any, an assisting authority. -/
  | decisionSent (src : Authority S) (copyTo : Option (Authority S))
  /-- Art. 2: payment of the compensation by the competent authority of a State. -/
  | paid (state : S)
  deriving DecidableEq, Repr

/-- Art. 9: how the applicant, a witness or an expert is heard. -/
inductive HearingMode where
  /-- Art. 9(1)(a): directly by the deciding authority, in particular by telephone or video. -/
  | directByDeciding
  /-- Art. 9(1)(b): by the assisting authority, which transmits a report. -/
  | byAssisting
  deriving DecidableEq, Repr

/-- Art. 9(2): a direct hearing needs the cooperation of the assisting authority and a voluntary
    basis, without coercive measures; a hearing by the assisting authority follows its own law. -/
def hearingAllowed (assistingCooperates voluntary coercion : Bool) : HearingMode → Bool
  | .directByDeciding => assistingCooperates && voluntary && !coercion
  | .byAssisting => true

/-- Art. 9(1): the authority that conducts the hearing. -/
def hearingConductedBy (c : Case S) : HearingMode → Authority S
  | .directByDeciding => decidingAuthority c
  | .byAssisting => assistingAuthority c

/-- Arts. 8 and 9(1)(b): the extra transmissions between submission and decision, the
    supplementary information (Art. 8, second paragraph) and the hearing report (Art. 9(1)(b)). -/
def extraEvents (c : Case S) (supplementary : Bool) (hearing : Option HearingMode) :
    List (Event S) :=
  (if supplementary then [Event.transmitted (assistingAuthority c) (decidingAuthority c)]
    else []) ++
  (match hearing with
    | some .byAssisting => [Event.transmitted (assistingAuthority c) (decidingAuthority c)]
    | _ => [])

/-- Arts. 1, 2 and 6 to 10: the routing of an application. Through the assisting authority:
    submission (Art. 1), transmission (Art. 6), receipt information (Art. 7), supplementary
    information and hearing report (Arts. 8, 9), decision (Art. 3(2)), communication (Art. 10)
    and payment (Art. 2). Directly: submission, decision and payment. -/
def procedure (c : Case S) (supplementary : Bool) (hearing : Option HearingMode) :
    Channel → List (Event S)
  | .direct =>
    [.submitted (decidingAuthority c), .decided (decidingAuthority c), .paid (payingState c)]
  | .viaAssisting =>
    [.submitted (assistingAuthority c),
     .transmitted (assistingAuthority c) (decidingAuthority c),
     .receiptInfoSent (decidingAuthority c) (some (assistingAuthority c))] ++
    extraEvents c supplementary hearing ++
    [.decided (decidingAuthority c),
     .decisionSent (decidingAuthority c) (some (assistingAuthority c)),
     .paid (payingState c)]

/-- Arts. 1 and 12: the route of an application, if the channel is open. -/
def route  [DecidableEq S] (c : Case S) (supplementary : Bool) (hearing : Option HearingMode) (ch : Channel) :
    Option (List (Event S)) :=
  if channelAvailable c ch then some (procedure c supplementary hearing ch) else none

/-- Art. 3(2): whether an event is a decision. -/
def Event.isDecision : Event S → Bool
  | .decided _ => true
  | _ => false

/-- Helper for Arts. 8 and 9(1)(b): every extra event is a transmission from the assisting to
    the deciding authority. -/
theorem mem_extraEvents (c : Case S) (s : Bool) (h : Option HearingMode) (e : Event S)
    (hm : e ∈ extraEvents c s h) :
    e = .transmitted (assistingAuthority c) (decidingAuthority c) := by
  simp only [extraEvents, List.mem_append] at hm
  rcases hm with hm | hm
  · cases s <;> simp at hm
    exact hm
  · cases h with
    | none => simp at hm
    | some m => cases m <;> simp at hm; exact hm

/-- Art. 2 with Art. 3(2): every decision in the procedure, whatever the channel, the
    supplementary information and the hearing, is taken by the deciding authority of the State
    where the crime was committed, and by no other authority. -/
theorem decided_mem_iff (c : Case S) (s : Bool) (h : Option HearingMode) (ch : Channel)
    (a : Authority S) :
    Event.decided a ∈ procedure c s h ch ↔ a = decidingAuthority c := by
  have hx : Event.decided a ∉ extraEvents c s h := fun hm => by
    have := mem_extraEvents c s h _ hm
    simp at this
  cases ch <;> simp [procedure, hx]

/-- Art. 2 with Art. 3(2): the deciding authority is always that of the State where the crime
    was committed. -/
theorem decision_in_crime_state (c : Case S) (s : Bool) (h : Option HearingMode) (ch : Channel)
    (a : Authority S) (hm : Event.decided a ∈ procedure c s h ch) :
    a.state = c.crimeState ∧ a.role = .deciding := by
  rw [decided_mem_iff] at hm
  subst hm
  exact ⟨rfl, rfl⟩

/-- Art. 2 with Art. 3(2): the same statement for any route that is open to the applicant. -/
theorem route_decision_in_crime_state  [DecidableEq S] (c : Case S) (s : Bool) (h : Option HearingMode)
    (ch : Channel) (r : List (Event S)) (hr : route c s h ch = some r) (a : Authority S)
    (hm : Event.decided a ∈ r) : a.state = c.crimeState := by
  unfold route at hr
  split at hr
  · cases hr
    exact (decision_in_crime_state c s h ch a hm).1
  · cases hr

/-- Art. 1 with Art. 2: the habitual residence of the applicant never changes the deciding
    authority. -/
theorem decidingAuthority_residence (c : Case S) (r : S) :
    decidingAuthority { c with residence := r } = decidingAuthority c := rfl

/-- Art. 3(2): exactly one decision is taken on each application. -/
theorem one_decision (c : Case S) (ch : Channel) :
    (procedure c false none ch).countP Event.isDecision = 1 := by
  cases ch <;> rfl

/-- Art. 5(3): the assisting authority never decides. -/
theorem assisting_never_decides (c : Case S) (s : Bool) (h : Option HearingMode) (ch : Channel)
    (hm : Event.decided (assistingAuthority c) ∈ procedure c s h ch) : False := by
  have := (decision_in_crime_state c s h ch _ hm).2
  simp [assistingAuthority] at this

/-- Arts. 6, 8 and 9(1)(b): every transmission goes from the assisting authority of the State of
    residence to the deciding authority of the State of the crime. -/
theorem transmitted_mem (c : Case S) (s : Bool) (h : Option HearingMode) (ch : Channel)
    (a b : Authority S) (hm : Event.transmitted a b ∈ procedure c s h ch) :
    a = assistingAuthority c ∧ b = decidingAuthority c := by
  cases ch
  · simp [procedure] at hm
  · simp only [procedure, List.mem_append, List.mem_cons, List.not_mem_nil] at hm
    rcases hm with ((hm | hm | hm | hm) | hm) | hm | hm | hm | hm
    all_goals first
      | (simp at hm; done)
      | (simp at hm; exact hm)
      | (have := mem_extraEvents c s h _ hm; simp at this; exact this)

/-- Art. 2: compensation is paid only by the State where the crime was committed. -/
theorem paid_mem_iff (c : Case S) (s : Bool) (h : Option HearingMode) (ch : Channel) (x : S) :
    Event.paid x ∈ procedure c s h ch ↔ x = c.crimeState := by
  have hx : Event.paid x ∉ extraEvents c s h := fun hm => by
    have := mem_extraEvents c s h _ hm
    simp at this
  cases ch <;> simp [procedure, payingState, hx]

/-- Art. 2: the procedure always ends with payment by the State where the crime was
    committed. -/
theorem procedure_ends_with_payment (c : Case S) (s : Bool) (h : Option HearingMode)
    (ch : Channel) : (procedure c s h ch).getLast? = some (.paid c.crimeState) := by
  cases ch
  · rfl
  · simp [procedure, payingState, List.getLast?_cons, List.getLast?_append]

/-- Art. 6(1) before Art. 3(2): without extra events, the transmission is the second step and
    the decision the fourth. -/
theorem transmission_before_decision (c : Case S) :
    (procedure c false none .viaAssisting)[1]? =
      some (.transmitted (assistingAuthority c) (decidingAuthority c)) ∧
    (procedure c false none .viaAssisting)[3]? = some (.decided (decidingAuthority c)) := by
  exact ⟨rfl, rfl⟩

/-- Arts. 7 and 10: through the assisting authority, both the receipt information and the
    decision are copied to the assisting authority of the State of residence. -/
theorem copies_to_assisting (c : Case S) (s : Bool) (h : Option HearingMode) :
    Event.receiptInfoSent (decidingAuthority c) (some (assistingAuthority c)) ∈
      procedure c s h .viaAssisting ∧
    Event.decisionSent (decidingAuthority c) (some (assistingAuthority c)) ∈
      procedure c s h .viaAssisting := by
  simp [procedure]

/-- Art. 1: in a cross-border situation the assisting authority and the deciding authority are
    in different Member States. -/
theorem crossBorder_two_states  [DecidableEq S] (c : Case S) (hc : crossBorder c = true) :
    (assistingAuthority c).state ≠ (decidingAuthority c).state := by
  simp [crossBorder] at hc
  intro e
  exact hc.2 e.symm

/-- Art. 1, counterexample: a victim resident in the State of the crime cannot use the assisting
    authority, although the direct application stays open (Art. 12(2), C-129/19). -/
theorem domestic_victim  [DecidableEq S] (c : Case S) (hv : c.violentIntentional = true)
    (hr : c.residence = c.crimeState) :
    channelAvailable c .viaAssisting = false ∧ channelAvailable c .direct = true := by
  simp [channelAvailable, crossBorder, hv, hr]

/-- Art. 9(2): a direct hearing without the cooperation of the assisting authority, or with
    coercion, is not allowed. -/
theorem direct_hearing_conditions (a v k : Bool)
    (h : hearingAllowed a v k .directByDeciding = true) : a = true ∧ v = true ∧ k = false := by
  cases a <;> cases v <;> cases k <;> simp [hearingAllowed] at h ⊢

/-! ## Arts. 4, 5, 6(2), 8 and 11: duties of the assisting authority -/

/-- Art. 4, read with Art. 4(1)(e) of Directive 2012/29/EU: information on access to
    compensation is owed to every victim from the first contact, resident or not. -/
theorem compensation_info_from_first_contact (r : Bool) :
    VictimsRights.InfoItem.compensation ∈ VictimsRights.art4Owed true r :=
  (VictimsRights.art4_from_first_contact r).2.2.1

/-- Arts. 5, 6, 8 and 11(2), (3): the conduct of the assisting authority. -/
structure AssistingConduct where
  /-- Art. 5(1): the Art. 4 information and the application forms were provided. -/
  informationAndForms : Bool
  /-- Art. 5(2): the applicant asked for guidance. -/
  guidanceRequested : Bool
  /-- Art. 5(2): general guidance was given. -/
  guidanceGiven : Bool
  /-- Art. 5(3): the assisting authority assessed the application. -/
  assessed : Bool
  /-- Art. 6(1): the application was transmitted as quickly as possible. -/
  transmittedQuickly : Bool
  /-- Art. 6(2): the standard form of Art. 14 was used. -/
  standardForm : Bool
  /-- Art. 8: the applicant asked for supplementary information to be transmitted. -/
  supplementaryRequested : Bool
  /-- Art. 8: the supplementary information was transmitted directly to the deciding
      authority. -/
  supplementaryTransmitted : Bool
  /-- Art. 11(2): charges or costs claimed from the applicant. -/
  chargedApplicant : Bool
  /-- Art. 11(2): charges or costs claimed from the deciding authority. -/
  chargedDecidingAuthority : Bool
  /-- Art. 11(3): authentication or an equivalent formality was required. -/
  authenticationRequired : Bool
  deriving DecidableEq, Repr

/-- Arts. 5, 6(1), 6(2), 8 and 11(2), (3): whether the assisting authority complied. -/
def AssistingConduct.compliant (a : AssistingConduct) : Bool :=
  a.informationAndForms && (!a.guidanceRequested || a.guidanceGiven) && !a.assessed &&
  a.transmittedQuickly && a.standardForm &&
  (!a.supplementaryRequested || a.supplementaryTransmitted) &&
  !a.chargedApplicant && !a.chargedDecidingAuthority && !a.authenticationRequired

/-- Art. 5(3): an assessment of the application by the assisting authority is a breach. -/
theorem assessment_breach (a : AssistingConduct) (h : a.assessed = true) :
    a.compliant = false := by
  simp [AssistingConduct.compliant, h]

/-- Art. 11(2): charging the applicant or the deciding authority is a breach. -/
theorem free_of_charge (a : AssistingConduct) (h : a.chargedApplicant = true ∨
    a.chargedDecidingAuthority = true) : a.compliant = false := by
  rcases h with h | h <;> simp [AssistingConduct.compliant, h]

/-- Art. 11(1): the kinds of information transmitted between authorities. -/
inductive Document where
  /-- Art. 6: the application and supporting documentation. -/
  | application
  /-- Art. 7: the receipt information. -/
  | receiptInformation
  /-- Art. 8: supplementary information. -/
  | supplementaryInformation
  /-- Art. 10: the decision on the standard form. -/
  | decisionForm
  /-- Art. 11(1)(i): the full text of a decision. -/
  | decisionFullText
  /-- Art. 11(1)(ii): a report of a hearing under Art. 9(1)(b). -/
  | hearingReport
  deriving DecidableEq, Repr

/-- Art. 11(1): the language used for a document sent to an authority. -/
structure LanguageUse where
  /-- Art. 11(1)(a): an official language, or one of the languages, of the recipient's State. -/
  recipientStateLanguage : Bool
  /-- Art. 11(1)(b): a language that the recipient's State indicated it can accept. -/
  acceptedByRecipientState : Bool
  /-- Art. 11(1): a language of the institutions. -/
  institutionLanguage : Bool
  /-- Art. 11(1)(ii): the language was determined by the assisting authority. -/
  chosenByAssisting : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1): whether the language of a document is allowed. The full text of a decision is
    governed by the law of the deciding State (11(1)(i)), outside the Directive, and is accepted
    here. -/
def languageOk : Document → LanguageUse → Bool
  | .decisionFullText, _ => true
  | .hearingReport, l => l.institutionLanguage && l.chosenByAssisting
  | _, l => l.institutionLanguage && (l.recipientStateLanguage || l.acceptedByRecipientState)

/-- Art. 11(1): outside the two exceptions, a language that is not a language of the
    institutions is never allowed. -/
theorem institution_language_needed (d : Document) (l : LanguageUse)
    (hd : d ≠ .decisionFullText) (hl : l.institutionLanguage = false) : languageOk d l = false := by
  cases d <;> simp_all [languageOk]

/-! ## Art. 7: receipt information -/

/-- Art. 7: the items of receipt information. -/
inductive ReceiptItem where
  /-- Art. 7(a): the contact person or department. -/
  | contact
  /-- Art. 7(b): an acknowledgement of receipt. -/
  | acknowledgement
  /-- Art. 7(c): the approximate time of the decision. -/
  | approximateTime
  deriving DecidableEq, Repr

/-- Art. 7: the items owed; point (c) only if an estimate is possible. -/
def receiptItemsOwed (estimatePossible : Bool) : List ReceiptItem :=
  [.contact, .acknowledgement] ++ (if estimatePossible then [.approximateTime] else [])

/-- Art. 7: compliance, every owed item sent to both the applicant and the assisting authority,
    as soon as possible. -/
def receiptCompliant (estimatePossible : Bool) (toApplicant toAssisting : List ReceiptItem)
    (asSoonAsPossible : Bool) : Bool :=
  asSoonAsPossible &&
  (receiptItemsOwed estimatePossible).all (fun i => toApplicant.contains i && toAssisting.contains i)

/-- Art. 7(c): the estimate of time is not owed when it is not possible. -/
theorem no_estimate_needed :
    receiptCompliant false [.contact, .acknowledgement] [.contact, .acknowledgement] true = true := by
  decide

/-- Art. 7(b): an acknowledgement of receipt is always owed. -/
theorem acknowledgement_owed (e : Bool) : ReceiptItem.acknowledgement ∈ receiptItemsOwed e := by
  cases e <;> decide

/-! ## Art. 12: national schemes -/

/-- Art. 12(2): the State whose scheme applies is that of the crime, whatever the residence. -/
def schemeState (c : Case S) : S := c.crimeState

/-- Art. 12(1) with Art. 2: the scheme that applies is that of the paying State. -/
theorem schemeState_eq_payingState (c : Case S) : schemeState c = payingState c := rfl

/-- Art. 12(2): the scheme must cover the victim of any violent intentional crime committed on the
    territory, resident or not (C-129/19, paragraph 52). -/
def schemeMustCover (c : Case S) : Bool := c.violentIntentional

/-- Art. 12(2), C-129/19: coverage does not depend on the residence of the victim. -/
theorem schemeMustCover_residence (c : Case S) (r : S) :
    schemeMustCover { c with residence := r } = schemeMustCover c := rfl

/-- Art. 12(2) as interpreted by the Court: the defects held incompatible. -/
inductive Defect where
  /-- C-601/14: some violent intentional crimes are excluded. -/
  | crimesExcluded
  /-- C-129/19, paragraph 52: victims resident in the State are excluded. -/
  | residentsExcluded
  /-- Arts. 1, 2 and 12: victims resident in another Member State are excluded. -/
  | crossBorderExcluded
  /-- C-129/19 point 2 and C-284/24: the amount ignores the seriousness of the consequences. -/
  | seriousnessIgnored
  /-- C-284/24: the reparation obtainable from the offender is not taken into account. -/
  | offenderReparationIgnored
  /-- C-284/24: compensation for pain and suffering is excluded as a matter of principle. -/
  | painAndSufferingExcluded
  /-- C-126/23: in homicide, parents and siblings are ranked behind closer relatives. -/
  | relativesHierarchy
  deriving DecidableEq, Repr

/-- Art. 12(2): the features of a national scheme that the Court has examined. -/
structure Scheme where
  /-- C-601/14: all violent intentional crimes committed on the territory are covered. -/
  allViolentIntentionalCrimes : Bool
  /-- C-129/19: victims resident in the State are covered. -/
  residents : Bool
  /-- Arts. 1, 2 and 12: victims resident in another Member State are covered. -/
  crossBorderVictims : Bool
  /-- C-129/19 point 2, C-284/24: the amount takes account of the seriousness of the
      consequences. -/
  accountsForSeriousness : Bool
  /-- C-284/24: the amount takes account of the reparation obtainable from the offender. -/
  accountsForOffenderReparation : Bool
  /-- C-284/24: pain and suffering are excluded as a matter of principle. -/
  excludesPainAndSuffering : Bool
  /-- C-126/23: parents and siblings are compensated only in the absence of closer relatives. -/
  relativesHierarchy : Bool
  /-- C-284/24: the scheme gives complete reparation (not required). -/
  completeReparation : Bool
  deriving DecidableEq, Repr

/-- Art. 12(2): the defects of a scheme, as held by the Court. -/
def Scheme.defects (s : Scheme) : List Defect :=
  (if s.allViolentIntentionalCrimes then [] else [.crimesExcluded]) ++
  (if s.residents then [] else [.residentsExcluded]) ++
  (if s.crossBorderVictims then [] else [.crossBorderExcluded]) ++
  (if s.accountsForSeriousness then [] else [.seriousnessIgnored]) ++
  (if s.accountsForOffenderReparation then [] else [.offenderReparationIgnored]) ++
  (if s.excludesPainAndSuffering then [.painAndSufferingExcluded] else []) ++
  (if s.relativesHierarchy then [.relativesHierarchy] else [])

/-- Art. 12(2): the scheme is precluded if it has at least one known defect. -/
def Scheme.precluded (s : Scheme) : Bool := !s.defects.isEmpty

/-- C-284/24: complete reparation is not required; it never changes the defects. -/
theorem completeReparation_irrelevant (s : Scheme) (b : Bool) :
    ({ s with completeReparation := b } : Scheme).defects = s.defects := rfl

/-- C-129/19: a scheme limited to cross-border victims is precluded. -/
theorem crossBorder_only_precluded (s : Scheme) (h : s.residents = false) :
    s.precluded = true := by
  simp [Scheme.precluded, Scheme.defects, h]

/-- C-284/24: excluding pain and suffering as a matter of principle is precluded. -/
theorem pain_exclusion_precluded (s : Scheme) (h : s.excludesPainAndSuffering = true) :
    s.precluded = true := by
  simp [Scheme.precluded, Scheme.defects, h]

/-- Art. 12(2), non-vacuity: a scheme without any known defect and without complete
    reparation. -/
def baselineScheme : Scheme :=
  ⟨true, true, true, true, true, false, false, false⟩

/-- Art. 12(2), non-vacuity: the baseline scheme has no known defect. -/
theorem baselineScheme_not_precluded : baselineScheme.precluded = false := by decide

/-! ## Arts. 13, 16 and 17 -/

/-- Art. 13(1): the information each Member State sends to the Commission. -/
inductive CommissionInfo where
  /-- Art. 13(1)(a): the list of assisting and deciding authorities. -/
  | authorities
  /-- Art. 13(1)(b): the languages accepted under Art. 11(1). -/
  | languages
  /-- Art. 13(1)(c): the information of Art. 4. -/
  | art4Information
  /-- Art. 13(1)(d): the application forms. -/
  | applicationForms
  deriving DecidableEq, Repr

/-- Art. 13(1): all four items are due. -/
def commissionInfoItems : List CommissionInfo :=
  [.authorities, .languages, .art4Information, .applicationForms]

/-- Art. 13(1): whether a notification sent on `sent` is complete and in time. -/
def commissionInfoCompliant (sent : Date) (items : List CommissionInfo) : Bool :=
  decide (sent ≤ commissionInfoDue) && commissionInfoItems.all items.contains

/-- Art. 16: the tasks of the central contact point. -/
inductive ContactPointTask where
  /-- Art. 16(a): assisting with the manual of Art. 13(2). -/
  | manual
  /-- Art. 16(b): cooperation between assisting and deciding authorities. -/
  | cooperation
  /-- Art. 16(c): solving difficulties in applying Arts. 1 to 10. -/
  | difficulties
  deriving DecidableEq, Repr

/-- Art. 17(b): the States that may compensate a victim: the State of the crime must (Art. 2),
    the State of residence may if it so provides. -/
def compensatingStates  [DecidableEq S] (c : Case S) (residenceSchemeCoversAbroad : Bool) : List S :=
  [c.crimeState] ++ (if residenceSchemeCoversAbroad && decide (c.residence ≠ c.crimeState)
    then [c.residence] else [])

/-- Art. 2 with Art. 17(b): the State of the crime is always among the compensating States; the
    State of residence only by its own choice. -/
theorem crimeState_compensates  [DecidableEq S] (c : Case S) (b : Bool) : c.crimeState ∈ compensatingStates c b := by
  simp [compensatingStates]

/-- Art. 17(b), counterexample: without its own provision, the State of residence does not
    compensate a crime committed abroad. -/
theorem residence_not_required  [DecidableEq S] (c : Case S) (h : c.residence ≠ c.crimeState) :
    c.residence ∉ compensatingStates c false := by
  simp [compensatingStates, h]

/-- Art. 21 of 32004L0080: the act is addressed to the Member States, which are bound by it;
    individuals are reached through the national measures. -/
def art21Addressees : List String := ["Member States"]

end EuLaw.CriminalProcedure.VictimCompensation

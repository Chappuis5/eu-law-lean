import EuLawLean.CivilJustice.Succession
import EuLawLean.CivilJustice.BrusselsIIb

/-!
# Regulation (EU) 2016/1103 (matrimonial property regimes)

Council Regulation (EU) 2016/1103 of 24 June 2016 implementing enhanced cooperation in the area of
jurisdiction, applicable law and the recognition and enforcement of decisions in matters of
matrimonial property regimes (OJ L 183, 8.7.2016, p. 1).

ELI: <https://eur-lex.europa.eu/eli/reg/2016/1103/oj>. Version used: consolidated text
02016R1103-20160708 (CELEX 32016R1103), retrieved from CELLAR on 11 December 2026. CELLAR records
no amending act. The consolidated text includes the English corrigenda of 29.4.2017 and 4.7.2018;
CELLAR lists two later corrigenda, R(03) of 19.7.2019 (Spanish only) and R(04) of 23.9.2019
(Finnish only), which do not affect the English text. Regulation (EU) 2023/2844 (digitalisation of
judicial cooperation) cites the Regulation but is not recorded as amending it. The participating
Member States were read in Art. 1 of Council Decision (EU) 2016/954 (CELEX 32016D0954); CELLAR
records no later decision confirming the participation of a further Member State. Recital 49 was
read in the original text. Pending proposals were not checked against their text; none is
modelled.

## Checked figures and rules

* Art. 1: matrimonial property regimes; revenue, customs and administrative matters and the
  exclusions of Art. 1(2)(a) to (h) are outside the scope.
* Art. 4: the court of a Member State seised of the succession of a spouse under Regulation
  650/2012 has jurisdiction over the connected matrimonial property matter.
* Art. 5: the court seised of divorce, legal separation or annulment under Regulation 2201/2003
  has jurisdiction, subject to the spouses' agreement where it is seised on the fifth or sixth
  indent of Art. 3(1)(a) (one year, six months plus nationality), on conversion (Art. 5) or on
  residual jurisdiction (Art. 7 of 2201/2003); an agreement concluded before seisin must meet
  Art. 7(2).
* Art. 6: in other cases, the cascade (a) common habitual residence at seisin, (b) last common
  habitual residence where one spouse still resides, (c) habitual residence of the respondent,
  (d) common nationality at seisin.
* Art. 7: in Art. 6 cases, exclusive choice of the courts of the Member State whose law applies
  under Art. 22 or Art. 26(1)(a) or (b), or of the place of marriage; in writing, dated, signed.
* Art. 8: appearance before the court of the Member State whose law applies under Art. 22 or
  Art. 26(1)(a) or (b), not to contest jurisdiction, not in Art. 4 or 5(1) cases; the defendant
  must have been informed (Art. 8(2)).
* Art. 9: a court under Art. 4, 6, 7 or 8 may decline if the marriage is not recognised; then
  Art. 9(2); not after a recognisable divorce (Art. 9(3)).
* Art. 10: subsidiary jurisdiction limited to immoveable property in the forum.
* Art. 11: forum necessitatis.
* Art. 12: counterclaims. Art. 17: lis pendens, the court first seised.
* Art. 20: universal application. Art. 21: unity of the applicable law.
* Art. 22: choice of the law of a State of habitual residence or of nationality of either spouse
  at the time of the agreement; a change during the marriage is prospective unless agreed
  otherwise (Art. 22(2)) and a retroactive change does not affect third parties (Art. 22(3)).
* Art. 23: writing, date and signature of both spouses; additional formal requirements of the
  Member State(s) of habitual residence (Art. 23(2) to (4)).
* Art. 25: the same for matrimonial property agreements, plus the requirements of the law
  applicable to the regime (Art. 25(3)).
* Art. 26(1): first common habitual residence after the marriage, failing that common
  nationality at the marriage, failing that closest connection at the marriage; Art. 26(2): with
  more than one common nationality, only points (a) and (c) apply.
* Art. 26(3): the exception for a significantly longer last common habitual residence, both
  spouses having relied on that law; effective from the marriage unless one spouse disagrees,
  then from the establishment of that residence; not where a matrimonial property agreement was
  concluded before that residence was established.
* Art. 28: law invocable against a third party who knew or should have known of it, deemed
  knowledge, and the fallback law of Art. 28(3).
* Arts. 36, 37, 39 and 40: automatic recognition, the four grounds of non-recognition, no review
  of jurisdiction or substance.
* Art. 49(5): appeal against a declaration of enforceability within 30 days of service, 60 days
  if domiciled in another Member State. Art. 53(3): only protective measures meanwhile.
* Arts. 58 to 60: authentic instruments and court settlements, refused only for public policy.
* Art. 69: Chapter II and IV for proceedings instituted on or after 29 January 2019 (and the
  transitional recognition of Art. 69(2)); Chapter III only for spouses who marry or choose the
  applicable law on or after that date (Art. 69(3)).
* Art. 70: entry into force on the twentieth day following publication (28 July 2016);
  application from 29 January 2019, Arts. 63 and 64 from 29 April 2018, Arts. 65 to 67 from
  29 July 2016; only in the Member States participating in the enhanced cooperation authorised
  by Decision (EU) 2016/954 (18 States).

## Case law (operative parts read on CELLAR)

* C-289/20 IB v FA (25 November 2021): under Art. 3(1)(a) of Regulation 2201/2003 a spouse who
  divides his or her time between two Member States has his or her habitual residence in only
  one of them. The habitual residence of each spouse is therefore one `Country` here; the Court
  referred (para. 48) to Art. 5 of this Regulation, which relies on the same provision.

## Assumptions

* "Member State" means a Member State participating in the enhanced cooperation (Art. 70(2));
  the others (including Denmark, Ireland, Poland, Estonia) are treated as third States for
  jurisdiction, formalities and recognition. Applicable law is not so restricted (Art. 20).
* References to Regulation 2201/2003 are read, under Art. 104(2) of Regulation 2019/1111 and its
  correlation table (Annex X), as references to Art. 3(a)(v) and (vi), Art. 5 and Art. 6 of
  Regulation 2019/1111; the grounds reuse `BrusselsIIb.Art3Ground`.
* Art. 5(2): the spouses' agreement is needed only where every ground on which the divorce court
  is seised is one of those listed in Art. 5(2); a court also competent on another ground needs
  no agreement.
* Art. 6: a rung "fails" when it designates no participating Member State; Art. 6(d) may give
  several States when the spouses share several participating nationalities.
* Art. 8: available whenever no court has jurisdiction under Art. 4 or 5 (the agreement of
  Art. 5(2) missing is not a "case covered by Art. 5(1)").
* Arts. 7(1) and 8(1): a law reached through Art. 26(1)(c) or the exception of Art. 26(3) does
  not qualify.
* Art. 9(2), second subparagraph: "any other Member State pursuant to Article 6" is read as any
  State designated by one of the rungs of Art. 6, other than the declining State.
* Art. 26(1)(a): the existence of a first common habitual residence "shortly after marriage"
  (recital 49) is a finding of fact, given as an input; so are habitual residence, nationality,
  the closest connection, the "significantly longer" period of Art. 26(3)(a) (which must at
  least be longer), reliance on the law, and compliance with national formal requirements.
* Art. 69(3): a choice of law counts from the date it was concluded, if valid.
-/

namespace EuLaw.CivilJustice.MatrimonialProperty

open EuLaw.Time

/-- Art. 70(2): States, reused from the Brussels Ia model. -/
abbrev Country := EuLaw.CivilJustice.BrusselsIa.Country

open EuLaw.CivilJustice.BrusselsIa.Country

/-! ## Participating Member States and application in time (Arts. 69 and 70) -/

/-- Art. 70(2) and Art. 1 of Decision (EU) 2016/954: the 18 Member States participating in the
    enhanced cooperation on the property regimes of international couples. -/
def participatingStates : List Country :=
  [BE, BG, CZ, DE, EL, ES, FR, HR, IT, CY, LU, MT, NL, AT, PT, SI, FI, SE]

/-- Art. 70(2): whether the Regulation applies in the State. -/
def participating (c : Country) : Bool := participatingStates.contains c

/-- Art. 70(2): eighteen participating Member States. -/
theorem participatingStates_length : participatingStates.length = 18 := rfl

/-- Art. 70(2): every participating State is bound by the Succession Regulation 650/2012, so
    Art. 4 can operate in each of them. -/
theorem participating_bound_succession (c : Country) (h : participating c = true) :
    Succession.bound c = true := by
  revert h; cases c <;> decide

/-- Art. 70(2): every participating State is bound by Regulation 2019/1111, so Art. 5 can
    operate in each of them. -/
theorem participating_bound_brusselsIIb (c : Country) (h : participating c = true) :
    BrusselsIIb.bound c = true := by
  revert h; cases c <;> decide

/-- Art. 70(2): Member States outside the enhanced cooperation (counterexamples to "every
    Member State"). -/
theorem not_participating_examples :
    participating PL = false ∧ participating DK = false ∧ participating IE = false ∧
      participating EE = false ∧ participating HU = false := by decide

/-- Art. 70(1): publication in the Official Journal (OJ L 183, 8.7.2016). -/
def published : Date := ⟨2016, 7, 8⟩

/-- Art. 70(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 70(2), second subparagraph: general date of application. -/
def applicationDate : Date := ⟨2019, 1, 29⟩

/-- Art. 70(2), second subparagraph: date of application of an article. -/
def appliesFrom (art : Nat) : Date :=
  if art == 63 || art == 64 then ⟨2018, 4, 29⟩
  else if art == 65 || art == 66 || art == 67 then ⟨2016, 7, 29⟩
  else applicationDate

/-- Art. 70: no article applies before the Regulation enters into force. -/
theorem entryIntoForce_le_appliesFrom (art : Nat) : entryIntoForce ≤ appliesFrom art := by
  have h : entryIntoForce.toDays = published.toDays + 20 := by
    unfold entryIntoForce Date.addDays
    exact Date.toDays_ofDays _
  show entryIntoForce.toDays ≤ (appliesFrom art).toDays
  rw [h]
  unfold appliesFrom
  split
  · exact Nat.le_of_ble_eq_true rfl
  · split
    · exact Nat.le_of_ble_eq_true rfl
    · exact Nat.le_of_ble_eq_true rfl

/-- Art. 69(1): Chapters II and IV apply to proceedings instituted (and authentic instruments
    and court settlements drawn up, approved or concluded) on or after 29 January 2019. -/
def appliesToProceedings (instituted : Date) : Bool := decide (applicationDate ≤ instituted)

/-- Art. 69(2): a decision given on or after 29 January 2019 in proceedings instituted earlier
    is recognised and enforced under Chapter IV if the jurisdiction rules applied comply with
    Chapter II. -/
def chapterIVApplies (instituted givenOn : Date) (jurisdictionCompliant : Bool) : Bool :=
  appliesToProceedings instituted ||
    (decide (applicationDate ≤ givenOn) && jurisdictionCompliant)

/-- Art. 69(3): Chapter III applies only to spouses who marry, or who specify the applicable
    law, on or after 29 January 2019. -/
def chapterIIIApplies (marriage : Date) (choiceConcluded : Option Date) : Bool :=
  decide (applicationDate ≤ marriage) ||
    (match choiceConcluded with
     | some d => decide (applicationDate ≤ d)
     | none => false)

/-- Art. 69(1): once proceedings are covered, later proceedings are covered too. -/
theorem appliesToProceedings_mono {a b : Date} (hab : a ≤ b)
    (h : appliesToProceedings a = true) : appliesToProceedings b = true := by
  unfold appliesToProceedings at *
  have h1 : applicationDate.toDays ≤ a.toDays := of_decide_eq_true h
  have h2 : a.toDays ≤ b.toDays := hab
  exact decide_eq_true (show applicationDate.toDays ≤ b.toDays by omega)

/-- Art. 69(1) and (3): the two temporal gates differ. Spouses married in 2010 without a choice
    of law who sue in 2020 are under Chapter II (jurisdiction) but not under Chapter III
    (applicable law). -/
theorem gates_differ :
    appliesToProceedings ⟨2020, 3, 1⟩ = true ∧ chapterIIIApplies ⟨2010, 6, 12⟩ none = false :=
  ⟨rfl, rfl⟩

/-- Art. 69(3): a later choice of law brings an earlier marriage under Chapter III. -/
theorem chapterIII_of_choice (marriage d : Date) (h : applicationDate ≤ d) :
    chapterIIIApplies marriage (some d) = true := by
  simp [chapterIIIApplies, h]

/-! ## Scope (Art. 1) -/

/-- Art. 1: questions that may arise between spouses. -/
inductive Question where
  /-- Art. 1(1): the matrimonial property regime. -/
  | regime
  /-- Art. 1(1), second subparagraph: revenue, customs or administrative matters. -/
  | revenueCustomsAdministrative
  /-- Art. 1(2)(a): legal capacity of spouses. -/
  | legalCapacity
  /-- Art. 1(2)(b): existence, validity or recognition of a marriage. -/
  | existenceOfMarriage
  /-- Art. 1(2)(c): maintenance obligations. -/
  | maintenance
  /-- Art. 1(2)(d): succession to the estate of a deceased spouse. -/
  | succession
  /-- Art. 1(2)(e): social security. -/
  | socialSecurity
  /-- Art. 1(2)(f): transfer or adjustment of pension rights on divorce. -/
  | pensionAdjustment
  /-- Art. 1(2)(g): nature of rights in rem. -/
  | natureOfRightsInRem
  /-- Art. 1(2)(h): recording in a register of rights in property. -/
  | registration
  deriving DecidableEq, Repr

/-- Art. 1: only the matrimonial property regime itself is in scope. -/
def Question.inScope : Question → Bool
  | .regime => true
  | _ => false

/-! ## Applicable law (Chapter III) -/

/-- Arts. 23(1), 25(1) and 7(2): writing (or a durable electronic record), date and signature
    of both spouses. -/
structure Form where
  /-- In writing, or by electronic means providing a durable record. -/
  writing : Bool
  /-- Dated. -/
  dated : Bool
  /-- Signed by both spouses (both parties). -/
  signedByBoth : Bool
  deriving Repr

/-- Arts. 23(1), 25(1) and 7(2): the minimum formal requirements. -/
def Form.ok (f : Form) : Bool := f.writing && f.dated && f.signedByBoth

/-- Arts. 23(2) to (4) and 25(2): the additional formal requirements of the participating
    Member State(s) of habitual residence of the spouses at the time of the agreement. `meets x`
    is true when the agreement satisfies the additional requirements of `x` (or `x` has none). -/
def memberStateFormalities (r1 r2 : Country) (meets : Country → Bool) : Bool :=
  if participating r1 && participating r2 then
    if r1 == r2 then meets r1 else meets r1 || meets r2
  else if participating r1 then meets r1
  else if participating r2 then meets r2
  else true

/-- Art. 22: an agreement designating or changing the applicable law. -/
structure ChoiceOfLaw where
  /-- The law chosen. -/
  law : Country
  /-- Art. 22(1): the time the agreement is concluded. -/
  concluded : Date
  /-- Art. 22(1)(a): habitual residence of the first spouse at that time. -/
  residence1 : Country
  /-- Art. 22(1)(a): habitual residence of the second spouse at that time. -/
  residence2 : Country
  /-- Art. 22(1)(b): nationalities of the first spouse at that time. -/
  nationalities1 : List Country
  /-- Art. 22(1)(b): nationalities of the second spouse at that time. -/
  nationalities2 : List Country
  /-- Art. 23(1): the form. -/
  form : Form
  /-- Art. 23(2) to (4): compliance with the additional formal requirements of a State. -/
  meetsFormalities : Country → Bool := fun _ => true
  /-- Art. 24: existence and material validity of consent under the chosen law (a finding). -/
  materiallyValid : Bool := true

/-- Art. 22(1)(a) and (b): the chosen law is that of a State of habitual residence or of
    nationality of either spouse at the time of the agreement. -/
def ChoiceOfLaw.eligible (ch : ChoiceOfLaw) : Bool :=
  ch.law == ch.residence1 || ch.law == ch.residence2 ||
    ch.nationalities1.contains ch.law || ch.nationalities2.contains ch.law

/-- Art. 23: formal validity of the choice-of-law agreement. -/
def ChoiceOfLaw.formallyValid (ch : ChoiceOfLaw) : Bool :=
  ch.form.ok && memberStateFormalities ch.residence1 ch.residence2 ch.meetsFormalities

/-- Arts. 22 to 24: a valid choice of law. -/
def ChoiceOfLaw.valid (ch : ChoiceOfLaw) : Bool :=
  ch.eligible && ch.formallyValid && ch.materiallyValid

/-- Art. 22(1): a valid choice always designates a State connected to a spouse at the time of
    the agreement. -/
theorem ChoiceOfLaw.connected (ch : ChoiceOfLaw) (h : ch.valid = true) :
    ch.law = ch.residence1 ∨ ch.law = ch.residence2 ∨ ch.law ∈ ch.nationalities1 ∨
      ch.law ∈ ch.nationalities2 := by
  simp only [ChoiceOfLaw.valid, ChoiceOfLaw.eligible, Bool.and_eq_true, Bool.or_eq_true,
    beq_iff_eq, List.contains_iff_mem] at h
  rcases h.1.1 with ((h | h) | h) | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr h))

/-- Art. 23(1): an unsigned agreement is never valid, whatever the national formalities. -/
theorem ChoiceOfLaw.unsigned_invalid (ch : ChoiceOfLaw) (h : ch.form.signedByBoth = false) :
    ch.valid = false := by
  simp [ChoiceOfLaw.valid, ChoiceOfLaw.formallyValid, Form.ok, h]

/-- Art. 23(3): spouses resident in different participating Member States need only satisfy
    the requirements of one of them. -/
theorem formalities_either (r1 r2 : Country) (meets : Country → Bool)
    (h1 : participating r1 = true) (h2 : participating r2 = true) (hne : r1 ≠ r2)
    (hm : meets r2 = true) : memberStateFormalities r1 r2 meets = true := by
  simp [memberStateFormalities, h1, h2, hne, hm]

/-- Art. 23(2) to (4): spouses both resident outside the participating Member States face no
    additional formal requirement of a Member State. -/
theorem formalities_third_states (r1 r2 : Country) (meets : Country → Bool)
    (h1 : participating r1 = false) (h2 : participating r2 = false) :
    memberStateFormalities r1 r2 meets = true := by
  simp [memberStateFormalities, h1, h2]

/-- Art. 25: formal validity of a matrimonial property agreement: the minimum form, the
    formalities of the Member State(s) of habitual residence (Art. 25(2)), and those of the law
    applicable to the regime (Art. 25(3)). -/
def agreementFormallyValid (form : Form) (r1 r2 : Country) (meets : Country → Bool)
    (regimeLaw : Country) : Bool :=
  form.ok && memberStateFormalities r1 r2 meets && meets regimeLaw

/-- Art. 25(3): the formalities of the law applicable to the regime always apply. -/
theorem agreement_needs_regime_law (form : Form) (r1 r2 : Country) (meets : Country → Bool)
    (l : Country) (h : meets l = false) : agreementFormallyValid form r1 r2 meets l = false := by
  simp [agreementFormallyValid, h]

/-- Art. 26: the facts at the conclusion of the marriage. -/
structure Couple where
  /-- The date of the conclusion of the marriage. -/
  marriage : Date
  /-- Art. 26(1)(a): the State of the spouses' first common habitual residence after the
      conclusion of the marriage (recital 49: shortly after), if there is one. -/
  firstCommonResidence : Option Country
  /-- Art. 26(1)(b): nationalities of the first spouse at the conclusion of the marriage. -/
  nationalities1 : List Country
  /-- Art. 26(1)(b): nationalities of the second spouse at the conclusion of the marriage. -/
  nationalities2 : List Country
  /-- Art. 26(1)(c): the State with which the spouses jointly have the closest connection at
      the conclusion of the marriage (a finding). -/
  closestConnection : Country
  /-- Art. 26(3), last subparagraph: date of a matrimonial property agreement, if any. -/
  agreementDate : Option Date := none
  deriving Repr

/-- Art. 26(1)(b) and (2): the common nationalities at the conclusion of the marriage, without
    repetition. -/
def Couple.commonNationalities (c : Couple) : List Country :=
  (c.nationalities1.filter (fun x => c.nationalities2.contains x)).eraseDups

/-- Art. 26(1)(b) and (2): the common nationality, if there is exactly one. -/
def Couple.singleCommonNationality (c : Couple) : Option Country :=
  match c.commonNationalities with
  | [x] => some x
  | _ => none

/-- Arts. 22 and 26: the basis on which the applicable law is designated. -/
inductive Basis where
  /-- Art. 22: choice of the spouses. -/
  | choice
  /-- Art. 26(1)(a): first common habitual residence after the marriage. -/
  | firstResidence
  /-- Art. 26(1)(b): common nationality at the marriage. -/
  | commonNationality
  /-- Art. 26(1)(c): closest connection at the marriage. -/
  | closestConnection
  /-- Art. 26(3): exception decided by the court. -/
  | exception
  deriving DecidableEq, Repr

/-- Art. 26(1) and (2): the cascade in the absence of a choice of law. -/
def objectiveLaw (c : Couple) : Country × Basis :=
  match c.firstCommonResidence with
  | some s => (s, .firstResidence)
  | none =>
    match c.singleCommonNationality with
    | some n => (n, .commonNationality)
    | none => (c.closestConnection, .closestConnection)

/-- Art. 26(1)(a): a first common habitual residence settles the law. -/
theorem objectiveLaw_residence (c : Couple) (s : Country) (h : c.firstCommonResidence = some s) :
    objectiveLaw c = (s, .firstResidence) := by
  simp [objectiveLaw, h]

/-- Art. 26(1)(b): failing (a), the single common nationality at the marriage. -/
theorem objectiveLaw_nationality (c : Couple) (n : Country) (h : c.firstCommonResidence = none)
    (hn : c.singleCommonNationality = some n) : objectiveLaw c = (n, .commonNationality) := by
  simp [objectiveLaw, h, hn]

/-- Art. 26(1)(c): failing (a) and (b), the closest connection. -/
theorem objectiveLaw_closest (c : Couple) (h : c.firstCommonResidence = none)
    (hn : c.singleCommonNationality = none) :
    objectiveLaw c = (c.closestConnection, .closestConnection) := by
  simp [objectiveLaw, h, hn]

/-- Helper for Art. 26(2): with two or more common nationalities there is no single one. -/
theorem singleCommonNationality_none (c : Couple) (h : 2 ≤ c.commonNationalities.length) :
    c.singleCommonNationality = none := by
  unfold Couple.singleCommonNationality
  split
  · next x hx => rw [hx] at h; simp at h
  · rfl

/-- Art. 26(2): with more than one common nationality, point (b) never applies. -/
theorem art26_2 (c : Couple) (h : 2 ≤ c.commonNationalities.length) :
    (objectiveLaw c).2 ≠ .commonNationality := by
  have hn := singleCommonNationality_none c h
  unfold objectiveLaw
  cases c.firstCommonResidence with
  | some s => simp
  | none => simp [hn]

/-- Art. 26(1): the objective cascade never yields a choice or an exception. -/
theorem objectiveLaw_basis (c : Couple) :
    (objectiveLaw c).2 = .firstResidence ∨ (objectiveLaw c).2 = .commonNationality ∨
      (objectiveLaw c).2 = .closestConnection := by
  unfold objectiveLaw
  cases c.firstCommonResidence with
  | some s => simp
  | none => cases c.singleCommonNationality <;> simp

/-- Art. 26(3): an application by a spouse for the law of another State. -/
structure ExceptionApplication where
  /-- The other State whose law is sought. -/
  otherState : Country
  /-- Art. 26(3)(a): the State of the spouses' last common habitual residence. -/
  lastCommonResidence : Country
  /-- Art. 26(3): the date that last common habitual residence was established. -/
  lastResidenceEstablished : Date
  /-- Art. 26(3)(a): months of common habitual residence in the other State. -/
  monthsInOther : Nat
  /-- Art. 26(3)(a): months of common habitual residence in the State under point (a). -/
  monthsInFirst : Nat
  /-- Art. 26(3)(a): the court's finding that the period was significantly longer. -/
  significantlyLonger : Bool
  /-- Art. 26(3)(b): both spouses relied on the law of the other State. -/
  bothRelied : Bool
  /-- Art. 26(3), second subparagraph: one spouse disagrees with retroactive effect. -/
  oneSpouseDisagrees : Bool
  /-- Art. 26(3): the court's discretionary decision ("may decide"). -/
  courtGrants : Bool
  deriving Repr

/-- Art. 26(3), last subparagraph: a matrimonial property agreement concluded before the last
    common habitual residence was established. -/
def Couple.agreementBefore (c : Couple) (a : ExceptionApplication) : Bool :=
  match c.agreementDate with
  | some d => decide (d < a.lastResidenceEstablished)
  | none => false

/-- Art. 26(3): the exception applies, displacing only a law designated under point (a). -/
def exceptionApplies (c : Couple) (a : ExceptionApplication) : Bool :=
  (objectiveLaw c).2 == .firstResidence && a.otherState != (objectiveLaw c).1 &&
    a.lastCommonResidence == a.otherState && decide (a.monthsInFirst < a.monthsInOther) &&
    a.significantlyLonger && a.bothRelied && !c.agreementBefore a && a.courtGrants

/-- Art. 26(3), second subparagraph: the date from which the law of the other State applies. -/
def exceptionEffectiveFrom (c : Couple) (a : ExceptionApplication) : Date :=
  if a.oneSpouseDisagrees then a.lastResidenceEstablished else c.marriage

/-- Art. 26: the law in the absence of a choice, with the exception of Art. 26(3). -/
def lawWithoutChoice (c : Couple) (app : Option ExceptionApplication) : Country × Basis :=
  match app with
  | some a => if exceptionApplies c a then (a.otherState, .exception) else objectiveLaw c
  | none => objectiveLaw c

/-- Art. 22: the law validly chosen, if any. -/
def validChoice : Option ChoiceOfLaw → Option Country
  | some ch => if ch.valid then some ch.law else none
  | none => none

/-- Arts. 22 and 26: the law applicable to the matrimonial property regime. By Art. 20 it may
    be the law of any State; by Art. 21 it governs all assets wherever located. -/
def applicableLaw (c : Couple) (choice : Option ChoiceOfLaw) (app : Option ExceptionApplication) :
    Country × Basis :=
  match validChoice choice with
  | some l => (l, .choice)
  | none => lawWithoutChoice c app

/-- Art. 69(3): Chapter III applies only if the spouses married, or validly chose the law, on or
    after 29 January 2019; otherwise `none` (national conflict rules). -/
def applicableLawInTime (c : Couple) (choice : Option ChoiceOfLaw)
    (app : Option ExceptionApplication) : Option (Country × Basis) :=
  let chosen : Option Date :=
    match choice with
    | some ch => if ch.valid then some ch.concluded else none
    | none => none
  if chapterIIIApplies c.marriage chosen then some (applicableLaw c choice app) else none

/-- Art. 22: a valid choice prevails over Art. 26. -/
theorem applicableLaw_choice (c : Couple) (ch : ChoiceOfLaw) (app : Option ExceptionApplication)
    (h : ch.valid = true) : applicableLaw c (some ch) app = (ch.law, .choice) := by
  simp [applicableLaw, validChoice, h]

/-- Art. 26(1): without a choice or application, the cascade applies. -/
theorem applicableLaw_none (c : Couple) : applicableLaw c none none = objectiveLaw c := rfl

/-- Art. 26(3): the exception only displaces a law designated under point (a). -/
theorem exception_only_point_a (c : Couple) (a : ExceptionApplication)
    (h : exceptionApplies c a = true) : (objectiveLaw c).2 = .firstResidence := by
  unfold exceptionApplies at h
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.1.1.1

/-- Art. 26(3)(a): the exception requires a strictly longer last common residence. -/
theorem exception_needs_longer (c : Couple) (a : ExceptionApplication)
    (h : exceptionApplies c a = true) : a.monthsInFirst < a.monthsInOther := by
  unfold exceptionApplies at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1.1.2

/-- Art. 26(3), last subparagraph: an earlier matrimonial property agreement excludes the
    exception. -/
theorem exception_excluded_by_agreement (c : Couple) (a : ExceptionApplication)
    (h : c.agreementBefore a = true) : exceptionApplies c a = false := by
  simp [exceptionApplies, h]

/-- Art. 26(3): with a law under point (b) or (c), an application changes nothing. -/
theorem lawWithoutChoice_not_a (c : Couple) (a : ExceptionApplication)
    (h : (objectiveLaw c).2 ≠ .firstResidence) :
    lawWithoutChoice c (some a) = objectiveLaw c := by
  have he : exceptionApplies c a = false := by
    cases hx : exceptionApplies c a with
    | false => rfl
    | true => exact absurd (exception_only_point_a c a hx) h
  simp [lawWithoutChoice, he]

/-- Art. 26(3), second subparagraph: without disagreement the other law applies from the
    marriage. -/
theorem exceptionEffectiveFrom_agreed (c : Couple) (a : ExceptionApplication)
    (h : a.oneSpouseDisagrees = false) : exceptionEffectiveFrom c a = c.marriage := by
  simp [exceptionEffectiveFrom, h]

/-- Art. 20: the applicable law may be that of a third State (non-vacuity witness). -/
theorem universal_application :
    objectiveLaw ⟨⟨2020, 5, 2⟩, some US, [DE], [FR], DE, none⟩ = (US, .firstResidence) ∧
      participating US = false := by
  decide

/-- Arts. 22(2) and (3): the law governing on day `d` after a change of law agreed on `change`.
    The change is prospective unless the spouses agree otherwise; a retroactive change does not
    affect a third party. -/
def lawAt (oldLaw newLaw : Country) (change : Date) (retroactive forThirdParty : Bool)
    (d : Date) : Country :=
  if change ≤ d then newLaw
  else if retroactive && !forThirdParty then newLaw
  else oldLaw

/-- Art. 22(2): by default the change has prospective effect only. -/
theorem lawAt_prospective (o n : Country) (change d : Date) (t : Bool) (h : d < change) :
    lawAt o n change false t d = o := by
  have : ¬ change ≤ d := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [lawAt, this]

/-- Art. 22(3): a retroactive change never alters the law relied on by a third party for the
    past. -/
theorem lawAt_third_party (o n : Country) (change d : Date) (r : Bool) (h : d < change) :
    lawAt o n change r true d = o := by
  have : ¬ change ≤ d := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [lawAt, this]

/-! ## Third parties (Art. 28) -/

/-- Art. 28: a dispute between a third party and one or both spouses. -/
structure ThirdPartyCase where
  /-- The law applicable to the matrimonial property regime. -/
  regimeLaw : Country
  /-- Art. 28(2)(a)(i): the law applicable to the transaction. -/
  transactionLaw : Country
  /-- Art. 28(2)(a)(ii): the State where the contracting spouse and the third party both have
      their habitual residence, if any. -/
  commonResidence : Option Country := none
  /-- Art. 28(2)(a)(iii): the State where the immoveable property is situated, if any. -/
  immoveableSitus : Option Country := none
  /-- Art. 28(3)(b): the State where registered assets or rights are registered, if any. -/
  registeredIn : Option Country := none
  /-- Art. 28(1): the third party knew or should have known of the law (a finding). -/
  knewOrShouldHave : Bool := false
  /-- Art. 28(2)(b): a spouse complied with the disclosure or registration requirements of a
      State. -/
  disclosedUnder : Country → Bool := fun _ => false

/-- Art. 28(2): the States connected to the transaction. -/
def ThirdPartyCase.connected (t : ThirdPartyCase) : List Country :=
  [t.transactionLaw] ++ t.commonResidence.toList ++ t.immoveableSitus.toList

/-- Art. 28(2): deemed knowledge of the law applicable to the regime. -/
def ThirdPartyCase.deemedKnowledge (t : ThirdPartyCase) : Bool :=
  t.connected.contains t.regimeLaw || t.connected.any t.disclosedUnder

/-- Art. 28(1): the regime law may be invoked against the third party. -/
def ThirdPartyCase.invocable (t : ThirdPartyCase) : Bool :=
  t.knewOrShouldHave || t.deemedKnowledge

/-- Art. 28(1) and (3): the law governing the effects of the regime towards the third party. -/
def ThirdPartyCase.governingLaw (t : ThirdPartyCase) : Country :=
  if t.invocable then t.regimeLaw
  else match t.immoveableSitus, t.registeredIn with
    | some s, _ => s
    | none, some r => r
    | none, none => t.transactionLaw

/-- Art. 28(2)(a)(i): when the regime law also governs the transaction, it may be invoked. -/
theorem invocable_of_transaction (t : ThirdPartyCase) (h : t.regimeLaw = t.transactionLaw) :
    t.invocable = true := by
  simp [ThirdPartyCase.invocable, ThirdPartyCase.deemedKnowledge, ThirdPartyCase.connected, h]

/-- Art. 28(3)(a): without knowledge and without property situs or register, the transaction
    law governs. -/
theorem governingLaw_fallback (t : ThirdPartyCase) (h : t.invocable = false)
    (hs : t.immoveableSitus = none) (hr : t.registeredIn = none) :
    t.governingLaw = t.transactionLaw := by
  simp [ThirdPartyCase.governingLaw, h, hs, hr]

/-! ## Jurisdiction (Chapter II) -/

/-- Art. 5(1): the basis of the divorce court's jurisdiction under Regulation 2201/2003, read
    as Regulation 2019/1111 (Art. 104(2) and Annex X of that Regulation). -/
inductive DivorceBasis where
  /-- Art. 3(1)(a) of 2201/2003, now Art. 3 of 2019/1111. -/
  | art3 (g : BrusselsIIb.Art3Ground)
  /-- Art. 5 of 2201/2003 (and of 2019/1111): conversion of legal separation into divorce. -/
  | conversion
  /-- Art. 7 of 2201/2003, now Art. 6 of 2019/1111: residual jurisdiction. -/
  | residual
  deriving DecidableEq, Repr

/-- Art. 5(2)(a) to (d): the bases for which the spouses' agreement is required. -/
def DivorceBasis.needsAgreement : DivorceBasis → Bool
  | .art3 .applicantOneYear => true
  | .art3 .applicantSixMonthsNational => true
  | .art3 _ => false
  | .conversion => true
  | .residual => true

/-- Art. 5: a court seised of divorce, legal separation or marriage annulment. -/
structure DivorceSeisin where
  /-- The State of the divorce court. -/
  forum : Country
  /-- The bases on which it is seised (non-empty if it has divorce jurisdiction). -/
  bases : List DivorceBasis
  /-- Art. 5(2): the spouses agree to its jurisdiction over the property regime. -/
  spousesAgree : Bool := false
  /-- Art. 5(3): the agreement was concluded before the court was seised of the property
      matter. -/
  agreementBeforeSeisin : Bool := false
  /-- Art. 5(3) and 7(2): the form of the agreement. -/
  agreementForm : Form := ⟨false, false, false⟩
  deriving Repr

/-- Art. 5: whether the divorce court has jurisdiction over the property regime. -/
def DivorceSeisin.confers (d : DivorceSeisin) : Bool :=
  participating d.forum && !d.bases.isEmpty &&
    (d.bases.any (fun b => !b.needsAgreement) ||
      (d.spousesAgree && (!d.agreementBeforeSeisin || d.agreementForm.ok)))

/-- Art. 5(2)(a): a divorce court seised on one year of the applicant's residence alone needs
    the spouses' agreement. -/
theorem confers_needs_agreement (f : Country) :
    DivorceSeisin.confers { forum := f, bases := [.art3 .applicantOneYear] } = false := by
  simp [DivorceSeisin.confers, DivorceBasis.needsAgreement]

/-- Art. 7: a choice-of-court agreement. -/
structure ChoiceOfCourt where
  /-- The chosen Member State. -/
  forum : Country
  /-- Art. 7(2): the form. -/
  form : Form
  deriving Repr

/-- Arts. 4 to 11: the facts of the proceedings on the matrimonial property regime. -/
structure Proceedings where
  /-- Art. 14: the date the court was seised. -/
  seised : Date
  /-- The State of the court seised. -/
  forum : Country
  /-- Art. 4: the Member State whose court is seised of the succession of a spouse under
      Regulation 650/2012, if any. -/
  successionForum : Option Country := none
  /-- Art. 5: a pending divorce, separation or annulment, if any. -/
  divorce : Option DivorceSeisin := none
  /-- Art. 6(a), (c): habitual residence of the applicant spouse at seisin. -/
  applicantResidence : Country
  /-- Art. 6(a), (c): habitual residence of the respondent spouse at seisin. -/
  respondentResidence : Country
  /-- Art. 6(b): the State of the spouses' last common habitual residence, if any. -/
  lastCommonResidence : Option Country := none
  /-- Art. 6(b): one of the spouses still resides there at seisin. -/
  oneStillResides : Bool := false
  /-- Art. 6(d): nationalities of the applicant at seisin. -/
  applicantNationalities : List Country := []
  /-- Art. 6(d): nationalities of the respondent at seisin. -/
  respondentNationalities : List Country := []
  /-- Art. 7: a choice-of-court agreement, if any. -/
  courtChoice : Option ChoiceOfCourt := none
  /-- Art. 8(1): the defendant entered an appearance not to contest jurisdiction. -/
  appearanceWithoutContest : Bool := false
  /-- Art. 8(2): the defendant was informed of the right to contest. -/
  defendantInformed : Bool := true
  /-- Arts. 7(1) and 9(2): the State where the marriage was concluded. -/
  marriagePlace : Country
  /-- Art. 10: States where immoveable property of a spouse is located. -/
  immoveables : List Country := []
  /-- Art. 11: proceedings cannot reasonably be brought in a closely connected third State. -/
  thirdStateImpossible : Bool := false
  /-- Art. 11, second paragraph: sufficient connection with the forum. -/
  sufficientConnection : Bool := false
  deriving Repr

/-- Art. 4: the participating Member State seised of the succession. -/
def art4State (p : Proceedings) : Option Country :=
  match p.successionForum with
  | some s => if participating s then some s else none
  | none => none

/-- Art. 5: the participating Member State whose divorce court has jurisdiction. -/
def art5State (p : Proceedings) : Option Country :=
  match p.divorce with
  | some d => if d.confers then some d.forum else none
  | none => none

/-- Art. 6(d): the participating States of the spouses' common nationality at seisin. -/
def art6d (p : Proceedings) : List Country :=
  participatingStates.filter
    (fun x => p.applicantNationalities.contains x && p.respondentNationalities.contains x)

/-- Art. 6(c), failing that (d). -/
def art6c (p : Proceedings) : List Country :=
  if participating p.respondentResidence then [p.respondentResidence] else art6d p

/-- Art. 6(b), failing that (c) and (d). -/
def art6b (p : Proceedings) : List Country :=
  match p.lastCommonResidence with
  | some s => if participating s && p.oneStillResides then [s] else art6c p
  | none => art6c p

/-- Art. 6: the cascade (a) to (d); a rung fails when it designates no participating State. -/
def art6States (p : Proceedings) : List Country :=
  if participating p.applicantResidence && p.applicantResidence == p.respondentResidence then
    [p.applicantResidence]
  else art6b p

/-- Art. 6: every State designated by the cascade participates. -/
theorem art6States_participating (p : Proceedings) (x : Country) (h : x ∈ art6States p) :
    participating x = true := by
  unfold art6States at h
  split at h
  · next hc =>
    simp only [List.mem_singleton] at h
    simp only [Bool.and_eq_true] at hc
    rw [h]; exact hc.1
  · unfold art6b at h
    have hc : x ∈ art6c p → participating x = true := by
      intro hx
      unfold art6c at hx
      split at hx
      · next hr => simp only [List.mem_singleton] at hx; rw [hx]; exact hr
      · simp only [art6d, List.mem_filter] at hx
        simpa [participating] using hx.1
    split at h
    · split at h
      · next hs =>
        simp only [List.mem_singleton] at h
        simp only [Bool.and_eq_true] at hs
        rw [h]; exact hs.1
      · exact hc h
    · exact hc h

/-- Arts. 7(1) and 8(1): the law designated under Art. 22 or Art. 26(1)(a) or (b). -/
def Basis.forumEligible : Basis → Bool
  | .choice | .firstResidence | .commonNationality => true
  | .closestConnection | .exception => false

/-- Arts. 7(1) and 8(1): a law of closest connection never founds a choice of court or an
    appearance. -/
theorem closest_not_eligible : Basis.forumEligible .closestConnection = false := rfl

/-- Art. 7: the chosen court, if the agreement is valid. -/
def validCourtChoice (p : Proceedings) (law : Country × Basis) : Option Country :=
  match p.courtChoice with
  | some cc =>
    if participating cc.forum && cc.form.ok &&
        ((cc.forum == law.1 && law.2.forumEligible) || cc.forum == p.marriagePlace)
    then some cc.forum else none
  | none => none

/-- Art. 8: jurisdiction of the court seised based on the defendant's appearance. -/
def art8 (p : Proceedings) (law : Country × Basis) : Bool :=
  p.appearanceWithoutContest && p.defendantInformed && participating p.forum &&
    p.forum == law.1 && law.2.forumEligible

/-- Arts. 4 to 11: grounds of jurisdiction. -/
inductive Ground where
  /-- Art. 4: connection with a succession. -/
  | succession
  /-- Art. 5: connection with a divorce, legal separation or annulment. -/
  | divorce
  /-- Art. 6: other cases. -/
  | general
  /-- Art. 7: choice of court. -/
  | choiceOfCourt
  /-- Art. 8: appearance of the defendant. -/
  | appearance
  /-- Art. 10: subsidiary jurisdiction, limited to the immoveable property in the forum. -/
  | subsidiary
  /-- Art. 11: forum necessitatis. -/
  | necessity
  deriving DecidableEq, Repr

/-- Art. 10: the only ground limited to part of the property. -/
def Ground.limitedToImmoveables : Ground → Bool
  | .subsidiary => true
  | _ => false

/-- Arts. 4 to 11 and 15: the ground on which the court seised has jurisdiction, if any (if
    none, Art. 15 requires it to declare of its own motion that it has none). `law` is the law
    applicable to the regime with its basis (Arts. 7 and 8). -/
def ground (p : Proceedings) (law : Country × Basis) : Option Ground :=
  if !participating p.forum then none
  else match art4State p with
  | some s => if s == p.forum then some .succession else none
  | none =>
    match art5State p with
    | some s => if s == p.forum then some .divorce else none
    | none =>
      if art8 p law then some .appearance
      else match validCourtChoice p law with
        | some s => if s == p.forum then some .choiceOfCourt else none
        | none =>
          if (art6States p).contains p.forum then some .general
          else if (art6States p).isEmpty && p.immoveables.contains p.forum then some .subsidiary
          else if (art6States p).isEmpty && !p.immoveables.any participating &&
              p.thirdStateImpossible && p.sufficientConnection then some .necessity
          else none

/-- Art. 70(2): a court outside the enhanced cooperation never has jurisdiction under the
    Regulation. -/
theorem ground_participating (p : Proceedings) (law : Country × Basis) (g : Ground)
    (h : ground p law = some g) : participating p.forum = true := by
  unfold ground at h
  cases hp : participating p.forum
  · simp [hp] at h
  · rfl

/-- Art. 4: when a participating court is seised of the succession, only that court has
    jurisdiction; in particular Art. 8 does not apply. -/
theorem ground_art4 (p : Proceedings) (law : Country × Basis) (s : Country)
    (h4 : art4State p = some s) (hf : s ≠ p.forum) : ground p law = none := by
  unfold ground
  simp [h4, hf]

/-- Art. 4: the succession court has jurisdiction over the property regime. -/
theorem ground_succession (p : Proceedings) (law : Country × Basis)
    (h4 : art4State p = some p.forum) : ground p law = some .succession := by
  have hp : participating p.forum = true := by
    unfold art4State at h4
    split at h4
    · split at h4
      · next hs => simp at h4; rw [← h4]; assumption
      · simp at h4
    · simp at h4
  unfold ground
  simp [hp, h4]

/-- Art. 7(1): a valid choice of court is exclusive: without an appearance (Art. 8), no other
    court has jurisdiction. -/
theorem choice_exclusive (p : Proceedings) (law : Country × Basis) (s : Country)
    (h4 : art4State p = none) (h5 : art5State p = none) (h8 : art8 p law = false)
    (hc : validCourtChoice p law = some s) (hf : s ≠ p.forum) : ground p law = none := by
  unfold ground
  simp [h4, h5, h8, hc, hf]

/-- Art. 10: a ground limited to immoveable property only arises when Art. 6 designates no
    participating Member State. -/
theorem subsidiary_only_if_no_art6 (p : Proceedings) (law : Country × Basis)
    (h : ground p law = some .subsidiary) : (art6States p).isEmpty = true := by
  unfold ground at h
  split at h
  · simp at h
  · split at h
    · split at h <;> simp at h
    · split at h
      · split at h <;> simp at h
      · split at h
        · simp at h
        · split at h
          · split at h <;> simp at h
          · split at h
            · simp at h
            · split at h
              · next hc => simp only [Bool.and_eq_true] at hc; exact hc.1
              · split at h
                · simp at h
                · simp at h

/-- Art. 9(1) and (3): a court with jurisdiction under Art. 4, 6, 7 or 8 may decline it if the
    marriage is not recognised under its private international law, unless the spouses obtained
    a divorce, separation or annulment recognisable in the forum. -/
def mayDecline (g : Ground) (marriageNotRecognised divorceRecognisable : Bool) : Bool :=
  (g == .succession || g == .general || g == .choiceOfCourt || g == .appearance) &&
    marriageNotRecognised && !divorceRecognisable

/-- Art. 9(1): a divorce court (Art. 5) never declines on that ground. -/
theorem divorce_court_cannot_decline (n r : Bool) : mayDecline .divorce n r = false := by
  simp [mayDecline]

/-- Art. 6: every participating State designated by one of the rungs (a) to (d), read for
    Art. 9(2). -/
def art6Rungs (p : Proceedings) : List Country :=
  (if p.applicantResidence == p.respondentResidence then [p.applicantResidence] else []) ++
    (match p.lastCommonResidence with
     | some s => if p.oneStillResides then [s] else []
     | none => []) ++
    [p.respondentResidence] ++ art6d p

/-- Art. 9(2), first subparagraph: after a court with jurisdiction under Art. 4 or 6 declined,
    the Member State chosen by the parties in accordance with Art. 7, if any. -/
def art9Choice (p : Proceedings) (law : Country × Basis) (declined : Ground)
    (newChoice : Option ChoiceOfCourt) : List Country :=
  if declined == .succession || declined == .general then
    match newChoice with
    | some cc =>
      if participating cc.forum && cc.form.ok && cc.forum != p.forum &&
          ((cc.forum == law.1 && law.2.forumEligible) || cc.forum == p.marriagePlace)
      then [cc.forum] else []
    | none => []
  else []

/-- Art. 9(2): the courts with jurisdiction after a court declined under Art. 9(1): the chosen
    State under the first subparagraph; otherwise any other Member State under Art. 6 or 8 or
    the State of the conclusion of the marriage. -/
def alternativeForums (p : Proceedings) (law : Country × Basis) (declined : Ground)
    (newChoice : Option ChoiceOfCourt) : List Country :=
  if (art9Choice p law declined newChoice).isEmpty then
    ((art6Rungs p) ++ (if law.2.forumEligible then [law.1] else []) ++ [p.marriagePlace]).filter
      (fun x => participating x && x != p.forum)
  else art9Choice p law declined newChoice

/-- Helper for Art. 9(2): the chosen State is not the declining State. -/
theorem art9Choice_not_declining (p : Proceedings) (law : Country × Basis) (g : Ground)
    (nc : Option ChoiceOfCourt) : p.forum ∉ art9Choice p law g nc := by
  unfold art9Choice
  split
  · split
    · split
      · next hc =>
        simp only [Bool.and_eq_true, bne_iff_ne] at hc
        simp only [List.mem_singleton]
        exact fun h => hc.1.2 h.symm
      · simp
    · simp
  · simp

/-- Art. 9(2): the declining Member State is never among the alternative forums. -/
theorem alternativeForums_not_declining (p : Proceedings) (law : Country × Basis) (g : Ground)
    (nc : Option ChoiceOfCourt) : p.forum ∉ alternativeForums p law g nc := by
  unfold alternativeForums
  split
  · intro h
    rw [List.mem_filter] at h
    simp at h
  · exact art9Choice_not_declining p law g nc

/-- Art. 12: the court seised under Arts. 4 to 11 also hears a counterclaim within the scope. -/
def counterclaim (g : Option Ground) (q : Question) : Bool := g.isSome && q.inScope

/-- Art. 17(1) and (3): a court other than the court first seised of the same cause of action
    between the same parties must stay (and later decline). -/
def mustStay (ownSeised otherSeised : Date) (sameCause : Bool) : Bool :=
  sameCause && decide (otherSeised < ownSeised)

/-- Art. 17: two courts never both have to stay in favour of each other. -/
theorem mustStay_exclusive (a b : Date) (s : Bool) :
    ¬ (mustStay a b s = true ∧ mustStay b a s = true) := by
  intro ⟨h1, h2⟩
  simp only [mustStay, Bool.and_eq_true, decide_eq_true_eq] at h1 h2
  have : b.toDays < a.toDays := h1.2
  have : a.toDays < b.toDays := h2.2
  omega

/-! ## Recognition and enforcement (Chapters IV and V) -/

/-- Arts. 36(1), 37, 39 and 40: a decision given in a participating Member State is recognised
    in another participating Member State without special procedure unless a ground of Art. 37
    applies; jurisdiction (Art. 39) and substance (Art. 40, `wrongOnSubstance`) are never
    reviewed. The grounds reuse the structure of the Succession Regulation, whose Art. 40 reads
    the same. -/
def recognised (origin requested : Country) (n : Succession.NonRecognition) : Bool :=
  participating origin && participating requested &&
    !(n.publicPolicy || n.defaultWithoutService || n.irreconcilableLocal ||
      n.irreconcilableEarlier)

/-- Art. 40: an error on the substance is never a ground of refusal. -/
theorem recognised_substance (o r : Country) (n : Succession.NonRecognition) :
    recognised o r { n with wrongOnSubstance := true } = recognised o r n := rfl

/-- Art. 37: refusal requires one of its grounds (between participating States). -/
theorem refusal_needs_ground (o r : Country) (ho : participating o = true)
    (hr : participating r = true) (n : Succession.NonRecognition) (h : recognised o r n = false) :
    n.publicPolicy || n.defaultWithoutService || n.irreconcilableLocal ||
      n.irreconcilableEarlier = true := by
  simp only [recognised, ho, hr, Bool.true_and, Bool.not_eq_false'] at h
  exact h

/-- Art. 49(5): appeal against a declaration of enforceability within 30 days of service, 60
    days if domiciled in another Member State; no extension for distance. Computed under
    Regulation 1182/71, as for Art. 50(5) of the Succession Regulation. -/
def appealDeadline (hol : List Date) (service : Date) (domiciledElsewhere : Bool) : Date :=
  Succession.appealDeadline hol service domiciledElsewhere

/-- Art. 49(5): the deadline is at least 30 days after service (60 if domiciled elsewhere). -/
theorem appealDeadline_after (hol : List Date) (service : Date) (d : Bool) :
    service.toDays + (if d then 60 else 30) ≤ (appealDeadline hol service d).toDays := by
  unfold appealDeadline Succession.appealDeadline Reg1182_71.periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact Reg1182_71.days_le_periodEnd hol service _

/-- Art. 53(3): during the time for appeal, and until an appeal is determined, only protective
    measures may be taken. -/
def enforcementMeasuresAllowed (hol : List Date) (service : Date) (domiciledElsewhere : Bool)
    (appealPending : Bool) (today : Date) : Bool :=
  !appealPending && decide ((appealDeadline hol service domiciledElsewhere).toDays < today.toDays)

/-- Art. 53(3): no enforcement measure within 30 days of service. -/
theorem no_enforcement_within_30_days (hol : List Date) (service today : Date) (d p : Bool)
    (h : today.toDays ≤ service.toDays + 30) :
    enforcementMeasuresAllowed hol service d p today = false := by
  have := appealDeadline_after hol service d
  unfold enforcementMeasuresAllowed
  cases d <;> simp at this <;> simp <;> intro _ <;> omega

/-- Arts. 58(1), 59(3) and 60(3): an authentic instrument is accepted, and an authentic
    instrument or court settlement declared enforceable, unless manifestly contrary to public
    policy in the State addressed. -/
def instrumentEffective (manifestlyContraryToPublicPolicy : Bool) : Bool :=
  !manifestlyContraryToPublicPolicy

/-! ### Art. 67 of 32016R1103: committee procedure -/

/-- Art. 67(1) of 32016R1103: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art67Committee : String := "a committee"

/-- Art. 67(2) of 32016R1103: where reference is made to that paragraph, Art. 4 of Regulation (EU)
    No 182/2011 applies, that is the advisory procedure. -/
def art67ExaminationProcedure : Bool := false

end EuLaw.CivilJustice.MatrimonialProperty

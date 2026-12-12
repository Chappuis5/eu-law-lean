import EuLawLean.CivilJustice.Jurisdiction
import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) No 650/2012 (Succession Regulation)

Regulation (EU) No 650/2012 of the European Parliament and of the Council of 4 July 2012 on
jurisdiction, applicable law, recognition and enforcement of decisions and acceptance and
enforcement of authentic instruments in matters of succession and on the creation of a European
Certificate of Succession (OJ L 201, 27.7.2012, p. 107).

ELI: <https://eur-lex.europa.eu/eli/reg/2012/650/oj>. Version used: consolidated text
02012R0650-20120705 (CELEX 32012R0650), retrieved from CELLAR on 11 December 2026. CELLAR records
no amending act; the consolidated version only incorporates corrigenda. Recitals 82 and 83 were
read in the original text: Ireland (with the United Kingdom, which has since left the Union)
and Denmark are not bound by the Regulation (Protocols No 21 and No 22).

## Checked figures and rules

* Art. 1: succession to the estates of deceased persons; revenue, customs and administrative
  matters, and the exclusions of Art. 1(2)(a) to (l).
* Art. 4: general jurisdiction of the courts of the Member State of the habitual residence of
  the deceased at the time of death.
* Arts. 5 to 7: choice-of-court agreement (in writing, dated, signed) for the courts of the
  Member State whose law the deceased chose under Art. 22; declining (Art. 6) and jurisdiction
  of the chosen-law courts (Art. 7(a) to (c)).
* Art. 10: subsidiary jurisdiction where the habitual residence is not in a Member State:
  estate assets in a Member State of nationality at death take priority (Art. 10(1)(a)).
  Only in the absence of such a forum may a Member State with assets rely on previous habitual
  residence within five years of seisin (Art. 10(1)(b), recital 30). Art. 10(2) limits
  jurisdiction to local assets when neither ground is available in any Member State.
* Art. 11 and recital 31: the exceptional forum requires the absence of another jurisdictional
  ground. A choice of applicable law does not by itself give jurisdiction under Art. 7.
* Art. 20: universal application.
* Art. 21: habitual residence at death, escape clause for a manifestly closer connection.
* Art. 22: choice of the law of a nationality held at the time of the choice or at death, any
  of several nationalities; express or demonstrated by the terms of a disposition.
* Arts. 24 and 25: admissibility and substantive validity of dispositions and agreements as to
  succession under the hypothetical succession law at the day of making.
* Art. 27: formal validity of written dispositions (five alternative connecting factors).
* Art. 34: renvoi only to a Member State's law or to a third State applying its own law;
  excluded for Arts. 21(2), 22, 27, 28(b) and 30.
* Art. 35: public policy, manifest incompatibility only.
* Arts. 39 to 41: automatic recognition, the four grounds of non-recognition, no review as to
  substance; Art. 50(5): appeal within 30 days, 60 days if domiciled in another Member State.
* Arts. 62, 69, 70 and 73: European Certificate of Succession, certified copies valid six months
  (longer in exceptional cases), suspension.
* Arts. 83 and 84: deaths on or after 17 August 2015; earlier choices and dispositions valid
  under the transitional rules.

## Case law

* C-218/16 Kubicka (12 October 2017): Art. 1(2)(k) and (l) and Art. 31 preclude refusing to
  recognise the material effects of a legacy "by vindication" under the law chosen under
  Art. 22(1), on the ground that the legacy concerns immovable property in a Member State whose
  law does not know such legacies.
* C-558/16 Mahnkopf (1 March 2018): a national rule increasing the surviving spouse's share of
  the estate as a fixed allocation of accrued gains falls within Art. 1(1).
* C-80/19 E.E. (16 July 2020): the last habitual residence of the deceased is established in
  only one Member State.
* C-291/23 Hantoch (7 November 2024), paras. 18 and 27: Art. 10(1) considers the location of
  estate assets at the time of death. <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62023CJ0291>.

## Assumptions

* "Member State" means a Member State bound by the Regulation (all except Denmark and Ireland,
  recitals 82 and 83). Denmark and Ireland are treated as third States, also in Art. 34.
* Habitual residence, nationalities, domiciles, the closer connection of Art. 21(2), the
  "sufficient connection" of Art. 11 and compliance with a given law are findings of fact,
  given as inputs.
* Art. 10(1)(b): "not more than five years" is checked as seisin on or before the date five
  calendar years (60 months) after the change of residence.
* Art. 70(3): the expiry date written on a certified copy is six months after issue (or the
  longer period decided in exceptional cases); an extension restarts a six-month period from
  the extension. The Regulation does not fix the length of an extension.
* Art. 6(a): once the court seised under Art. 4 or Art. 10 declines, no court under those
  articles keeps jurisdiction.
* Art. 7(c): the express acceptance by the parties is taken as an acceptance of the courts of
  the chosen-law Member State.

Not modelled: definitions in detail (Art. 3), the other jurisdiction rules (Arts. 8, 9, 12 to
19), the scope of the applicable law (Art. 23), oral dispositions and acceptance or waiver
(Arts. 26, 28, 29), special rules (Arts. 30 to 33), multi-unit States (Arts. 36 to 38),
enforcement procedure (Arts. 42 to 49, 51 to 58), authentic instruments and court settlements
(Arts. 59 to 61), application and issue of the Certificate (Arts. 63 to 68, 71, 72), general
and final provisions (Arts. 74 to 82).
-/

namespace EuLaw.CivilJustice.Succession

open EuLaw.Time

/-- Countries, reusing the type of the Brussels Ia model. Under Art. 20 any of them can supply
    the applicable law. -/
abbrev Country := EuLaw.CivilJustice.BrusselsIa.Country

open EuLaw.CivilJustice.BrusselsIa.Country

/-- Recitals 82 and 83: the Member States bound by the Regulation, all except Denmark and
    Ireland. The Regulation uses "Member State" in that sense (Arts. 4, 10, 34(1)(a)). -/
def bound (c : Country) : Bool := c.isMS && c != DK && c != IE

/-! ## Scope (Art. 1) and application in time (Arts. 83 and 84) -/

/-- The question raised, Art. 1(1) and the exclusions of Art. 1(2). -/
inductive Question where
  /-- Art. 1(1): succession to the estate of a deceased person (C-558/16 Mahnkopf: includes a
      fixed increase of the surviving spouse's share). -/
  | succession
  /-- Art. 1(1): revenue, customs or administrative matters. -/
  | revenueCustomsAdministrative
  /-- Art. 1(2)(a): status of natural persons and family relationships. -/
  | status
  /-- Art. 1(2)(b): legal capacity. -/
  | capacity
  /-- Art. 1(2)(c): disappearance, absence or presumed death. -/
  | disappearance
  /-- Art. 1(2)(d): matrimonial property regimes and comparable regimes. -/
  | matrimonialProperty
  /-- Art. 1(2)(e): maintenance obligations not arising by reason of death. -/
  | maintenanceOther
  /-- Art. 1(2)(e) a contrario: maintenance obligations arising by reason of death. -/
  | maintenanceByDeath
  /-- Art. 1(2)(f): formal validity of oral dispositions. -/
  | oralDispositionForm
  /-- Art. 1(2)(g): property transferred otherwise than by succession (gifts, survivorship,
      pensions, insurance). -/
  | otherwiseThanBySuccession
  /-- Art. 1(2)(h) and (i): company law, dissolution and merger of companies. -/
  | companyLaw
  /-- Art. 1(2)(j): creation, administration and dissolution of trusts. -/
  | trusts
  /-- Art. 1(2)(k): the nature of rights in rem. -/
  | natureOfRightsInRem
  /-- Art. 1(2)(l): recording in a register of rights in property. -/
  | registerRecording
  deriving DecidableEq, Repr

/-- Art. 1: only succession questions (including maintenance arising by reason of death) are
    in scope. -/
def Question.inScope : Question → Bool
  | .succession | .maintenanceByDeath => true
  | _ => false

/-- Art. 84 second paragraph and Art. 83(1): date from which the Regulation applies. -/
def applicationDate : Date := ⟨2015, 8, 17⟩

/-- Art. 84 first paragraph: entry into force on the twentieth day following publication in
    OJ L 201 of 27 July 2012, that is 16 August 2012. -/
def entryIntoForce : Date := Date.addDays ⟨2012, 7, 27⟩ 20

/-- Art. 83(1): the Regulation applies to the succession of persons who die on or after
    17 August 2015. -/
def appliesToDeath (death : Date) : Bool := decide (applicationDate ≤ death)

/-! ## Choice of law (Art. 22, Art. 83(2) and (4)) -/

/-- A choice of law by the deceased (Art. 22). -/
structure Choice where
  /-- The chosen law. -/
  law : Country
  /-- Date of the choice. -/
  madeOn : Date
  /-- Nationalities held at the time of the choice (Art. 22(1)). -/
  nationalitiesAtChoice : List Country
  /-- Art. 22(2): made expressly in a declaration in the form of a disposition of property upon
      death, or demonstrated by its terms. -/
  inDisposition : Bool := true
  /-- Art. 83(2): for a choice made before 17 August 2015, valid under the private international
      law then in force in the State of habitual residence or of a nationality. -/
  validUnderEarlierRules : Bool := false
  deriving Repr

/-- The facts about the deceased used by Arts. 4, 10, 21, 22 and 83. -/
structure Deceased where
  /-- Date of death (Art. 83(1)). -/
  death : Date
  /-- Habitual residence at the time of death (Arts. 4 and 21(1)). -/
  residence : Country
  /-- Nationalities at the time of death (Arts. 10(1)(a) and 22(1)). -/
  nationalities : List Country
  /-- Art. 21(2): the State with which the deceased was manifestly more closely connected, if
      such a finding is made. -/
  closerConnection : Option Country := none
  /-- Art. 22: the choice of law, if any. -/
  choice : Option Choice := none
  /-- Art. 83(4): the law in accordance with which a disposition made before 17 August 2015 was
      made, if it is a law the deceased could have chosen. -/
  deemedChoice : Option Country := none
  /-- Art. 10(1)(b): previous habitual residence and the date it changed. -/
  previousResidence : Option (Country × Date) := none
  /-- Art. 10: States in which estate assets were located at death (C-291/23 Hantoch). -/
  assets : List Country := []
  deriving Repr

/-- Art. 22(1): the chosen law is that of a State whose nationality the person possessed at the
    time of the choice or at death; with several nationalities, any of them. Art. 22(2): form. -/
def Choice.validUnder22 (c : Choice) (nationalitiesAtDeath : List Country) : Bool :=
  c.inDisposition && (c.nationalitiesAtChoice.contains c.law || nationalitiesAtDeath.contains c.law)

/-- Art. 22, with Art. 83(2) for choices made before 17 August 2015: such a choice is also valid
    under the earlier rules of private international law. -/
def Choice.valid (c : Choice) (nationalitiesAtDeath : List Country) : Bool :=
  c.validUnder22 nationalitiesAtDeath ||
    (decide (c.madeOn < applicationDate) && c.validUnderEarlierRules)

/-- Arts. 22 and 83(4): the law chosen, or deemed chosen, by the deceased. Art. 83(4) is
    applied only when the deceased made no valid express choice. -/
def effectiveChoice (d : Deceased) : Option Country :=
  match d.choice with
  | some c => if c.valid d.nationalities then some c.law else d.deemedChoice
  | none => d.deemedChoice

/-! ## Applicable law (Arts. 20 to 22, 34, 35) -/

/-- The connecting factor that designated the law; Art. 34(2) refers to it. -/
inductive Basis where
  /-- Art. 21(1): habitual residence at death. -/
  | habitualResidence
  /-- Art. 21(2): manifestly closer connection. -/
  | closerConnection
  /-- Art. 22 (and Art. 83(4)): choice of law. -/
  | choice
  /-- Art. 27: formal validity of written dispositions. -/
  | formalValidity
  /-- Art. 28(b): form of a declaration under the law of the declarant's residence. -/
  | declarantResidence
  /-- Art. 30: special rules for certain assets. -/
  | specialRules
  deriving DecidableEq, Repr

/-- Arts. 21 and 22: the law designated for the succession as a whole, before renvoi. A valid
    choice prevails (Art. 21(1) "unless otherwise provided"); otherwise the habitual residence,
    displaced by a manifestly closer connection with another State (Art. 21(2)). By Art. 20 the
    law need not be that of a Member State. -/
def designated (d : Deceased) : Country × Basis :=
  match effectiveChoice d with
  | some c => (c, .choice)
  | none =>
    match d.closerConnection with
    | some c =>
      if c != d.residence then (c, .closerConnection) else (d.residence, .habitualResidence)
    | none => (d.residence, .habitualResidence)

/-- Art. 34(2): no renvoi for the laws referred to in Arts. 21(2), 22, 27, 28(b) and 30. -/
def renvoiExcluded : Basis → Bool
  | .closerConnection | .choice | .formalValidity | .declarantResidence | .specialRules => true
  | .habitualResidence => false

/-- Art. 34(1): what the private international law of the designated State refers to. -/
inductive ForeignRule where
  /-- It applies its own law. -/
  | ownLaw
  /-- It refers to the law of another State; `acceptsOwn` says whether that other State would
      apply its own law. -/
  | refersTo (c : Country) (acceptsOwn : Bool)
  deriving DecidableEq, Repr

/-- Art. 34: renvoi applies only when the law of a third State is designated, and is followed
    only to the law of a Member State (Art. 34(1)(a)) or of another third State which would
    apply its own law (Art. 34(1)(b)). Otherwise the internal law of the designated State
    applies. -/
def withRenvoi (law : Country) (basis : Basis) (rule : ForeignRule) : Country :=
  if bound law || renvoiExcluded basis then law
  else
    match rule with
    | .ownLaw => law
    | .refersTo c accepts => if bound c || accepts then c else law

/-- The outcome of the conflict rules for a succession (Arts. 1, 21, 22 and 83(1)). -/
inductive Outcome where
  /-- Art. 83(1): death before 17 August 2015, national rules apply. -/
  | beforeApplication
  /-- Art. 1: the question is outside the scope. -/
  | outOfScope
  /-- The law applicable to the succession as a whole and the connecting factor. -/
  | law (c : Country) (basis : Basis)
  deriving DecidableEq, Repr

/-- Arts. 1, 20 to 22, 34 and 83(1): the law applicable to the succession as a whole. -/
def applicableLaw (q : Question) (d : Deceased) (rule : ForeignRule := .ownLaw) : Outcome :=
  if !appliesToDeath d.death then .beforeApplication
  else if !q.inScope then .outOfScope
  else
    let (c, b) := designated d
    .law (withRenvoi c b rule) b

/-- Art. 35: a provision of the applicable law may be refused only if its application is
    manifestly incompatible with the public policy of the forum. -/
def provisionApplied (manifestlyIncompatible : Bool) : Bool := !manifestlyIncompatible

/-! ## Dispositions of property upon death (Arts. 24, 25, 27) -/

/-- Arts. 24(1) and 25(1): the law that would have governed the succession had the person died
    on the day of the disposition, given a snapshot of the facts at that day. Arts. 24(2) and
    25(3): the person may instead choose a law he could have chosen under Art. 22. -/
def dispositionLaw (atMaking : Deceased) (choice : Option Choice) : Country :=
  match choice with
  | some c => if c.validUnder22 atMaking.nationalities then c.law else (designated atMaking).1
  | none => (designated atMaking).1

/-- Art. 25(2) first subparagraph: an agreement as to the succession of several persons is
    admissible only if every law that would have governed their successions admits it. -/
def multiAgreementAdmissible (laws : List Country) (admits : Country → Bool) : Bool :=
  laws.all admits

/-- The connecting factors of Art. 27(1) for a written disposition. -/
structure WrittenDisposition where
  /-- Art. 27(1)(a): State where the disposition was made. -/
  madeIn : Country
  /-- Art. 27(1)(b): nationalities at making or at death. -/
  nationalities : List Country
  /-- Art. 27(1)(c): domiciles at making or at death (determined under the law of each
      State). -/
  domiciles : List Country
  /-- Art. 27(1)(d): habitual residences at making or at death. -/
  residences : List Country
  /-- Art. 27(1)(e): States where immovable property concerned is located. -/
  immovablesIn : List Country := []
  deriving Repr

/-- Art. 27(1): the laws under which the form may be valid. -/
def WrittenDisposition.laws (w : WrittenDisposition) : List Country :=
  w.madeIn :: (w.nationalities ++ w.domiciles ++ w.residences ++ w.immovablesIn)

/-- Art. 27(1): a written disposition is formally valid if its form complies with any of the
    laws listed. -/
def formallyValid (w : WrittenDisposition) (compliesWith : Country → Bool) : Bool :=
  w.laws.any compliesWith

/-- Art. 27(2): a modification or revocation is also formally valid if it complies with any law
    under which the revoked disposition was formally valid. -/
def revocationFormallyValid (revocation revoked : WrittenDisposition)
    (compliesWith revokedCompliesWith : Country → Bool) : Bool :=
  formallyValid revocation compliesWith ||
    revoked.laws.any (fun c => revokedCompliesWith c && compliesWith c)

/-! ## Jurisdiction (Arts. 4 to 7, 10, 11) -/

/-- The procedural facts relevant under Arts. 5 to 7, 10 and 11. -/
structure Proceedings where
  /-- Date the court is seised (Art. 10(1)(b)). -/
  seisedOn : Date
  /-- Art. 5: the Member State whose courts the parties agreed on, if any. -/
  agreement : Option Country := none
  /-- Art. 5(2): the agreement is in writing (or durable electronic record), dated and
      signed. -/
  agreementForm : Bool := true
  /-- Art. 6(a): the court seised under Art. 4 or 10 declined jurisdiction. -/
  declined : Bool := false
  /-- Art. 7(c): the parties expressly accepted the jurisdiction of the chosen-law courts. -/
  accepted : Bool := false
  /-- Art. 11: proceedings cannot reasonably be brought or are impossible in a closely connected
      third State. -/
  thirdStateImpossible : Bool := false
  /-- Art. 11: Member States with which the case has a sufficient connection. -/
  sufficientConnection : List Country := []
  deriving Repr

/-- The ground of jurisdiction under Chapter II (Arts. 4 to 11). -/
inductive Ground where
  /-- Art. 4: habitual residence at death, succession as a whole. -/
  | general
  /-- Arts. 5 and 7(b): choice-of-court agreement. -/
  | agreement
  /-- Art. 7(a) and (c): chosen-law courts after declining or acceptance. -/
  | chosenLaw
  /-- Art. 10(1): subsidiary jurisdiction over the succession as a whole. -/
  | subsidiary
  /-- Art. 10(2): jurisdiction limited to the assets located in the forum. -/
  | assetsOnly
  /-- Art. 11: forum necessitatis. -/
  | necessitatis
  deriving DecidableEq, Repr

/-- Arts. 5 to 7: the chosen law, if it is that of a Member State. -/
def chosenMS (d : Deceased) : Option Country :=
  match effectiveChoice d with
  | some c => if bound c then some c else none
  | none => none

/-- Art. 5: the agreed Member State, if the agreement is valid (chosen law of a Member State,
    agreement for that State, form of Art. 5(2)). -/
def validAgreement (d : Deceased) (p : Proceedings) : Option Country :=
  match chosenMS d, p.agreement with
  | some c, some a => if a == c && p.agreementForm then some c else none
  | _, _ => none

/-- Art. 10(1)(b): the previous habitual residence was in `forum` and the court is seised not
    more than five years after it changed. -/
def recentPreviousResidence (d : Deceased) (p : Proceedings) (forum : Country) : Bool :=
  match d.previousResidence with
  | some (c, changed) => c == forum && decide (p.seisedOn ≤ changed.addMonths 60)
  | none => false

/-- Art. 10(1)(a): a participating State of nationality at death has estate assets. -/
def Deceased.hasNationalityForum (d : Deceased) : Bool :=
  d.nationalities.any fun c => bound c && d.assets.contains c

/-- Art. 10(1)(a) and (b), recital 30: when the deceased lived outside the participating States,
    former habitual residence supplies a forum only if no court qualifies on nationality and
    estate assets. Both grounds require assets in the forum. -/
def art10_1 (d : Deceased) (p : Proceedings) (forum : Country) : Bool :=
  !bound d.residence && bound forum && d.assets.contains forum &&
    (d.nationalities.contains forum || (!d.hasNationalityForum && recentPreviousResidence d p forum))

/-- Art. 10(1)(a) and (b): a qualifying State of nationality rules out a different
    State's claim under the previous-residence limb, even when both hold estate assets. -/
theorem nationality_precedes_previous_residence (d : Deceased) (p : Proceedings)
    {nationalState forum : Country} (hn : nationalState ∈ d.nationalities)
    (hb : bound nationalState = true) (ha : nationalState ∈ d.assets)
    (hf : forum ∉ d.nationalities) : art10_1 d p forum = false := by
  have h : d.hasNationalityForum = true := by
    apply List.any_eq_true.mpr
    exact ⟨nationalState, hn, by simp [hb, ha]⟩
  simp [art10_1, hf, h]

/-- Art. 11 and recital 31: absence of a forum under Arts. 4, 7 or 10. A choice of law
    gives the chosen State jurisdiction under Art. 7 only upon a declinature under Art. 6,
    a valid Art. 5 agreement, or express acceptance by the parties before the court seised.
    Any estate asset in a participating State supplies at least the Art. 10(2) fallback when
    the deceased was habitually resident outside the participating States. -/
def noOtherForum (d : Deceased) (p : Proceedings) : Bool :=
  !bound d.residence && !(d.assets.any bound) && (validAgreement d p).isNone &&
    !((chosenMS d).isSome && (p.declined || p.accepted))

/-- Arts. 7 and 11: without any of the procedural grounds in Art. 7, a testamentary choice
    does not itself close the exceptional forum. Residence and estate assets still matter. -/
theorem noOtherForum_without_art7_submission (d : Deceased) (p : Proceedings)
    (agreement : validAgreement d p = none) (declined : p.declined = false)
    (accepted : p.accepted = false) :
    noOtherForum d p = (!bound d.residence && !(d.assets.any bound)) := by
  simp [noOtherForum, agreement, declined, accepted]

/-- Arts. 4 to 7, 10 and 11: the ground on which the courts of `forum` have jurisdiction, if
    any. A valid choice-of-court agreement is exclusive (Arts. 5(1) and 6(b)). -/
def ground (d : Deceased) (p : Proceedings) (forum : Country) : Option Ground :=
  if !bound forum then none
  else
    match validAgreement d p with
    | some c => if forum == c then some .agreement else none
    | none =>
      if chosenMS d == some forum && (p.declined || p.accepted) then some .chosenLaw
      else if (chosenMS d).isSome && p.declined then none
      else if forum == d.residence then some .general
      else if art10_1 d p forum then some .subsidiary
      else if !bound d.residence && d.assets.contains forum &&
          !(d.assets.any (art10_1 d p)) then some .assetsOnly
      else if noOtherForum d p && p.thirdStateImpossible &&
          p.sufficientConnection.contains forum then some .necessitatis
      else none

/-! ## Recognition (Arts. 39 to 41, 50) -/

/-- Art. 40: the grounds of non-recognition. -/
structure NonRecognition where
  /-- Art. 40(a): manifestly contrary to the public policy of the requested State. -/
  publicPolicy : Bool := false
  /-- Art. 40(b): default of appearance without timely service, unless not challenged. -/
  defaultWithoutService : Bool := false
  /-- Art. 40(c): irreconcilable with a decision of the requested State. -/
  irreconcilableLocal : Bool := false
  /-- Art. 40(d): irreconcilable with an earlier recognisable decision. -/
  irreconcilableEarlier : Bool := false
  /-- Art. 41: the substance would have been decided differently; never a ground. -/
  wrongOnSubstance : Bool := false
  deriving Repr

/-- Arts. 39(1), 40 and 41: a decision given in a Member State is recognised in another Member
    State without special procedure unless a ground of Art. 40 applies; it is never reviewed as
    to substance. -/
def recognised (origin requested : Country) (n : NonRecognition) : Bool :=
  bound origin && bound requested &&
    !(n.publicPolicy || n.defaultWithoutService || n.irreconcilableLocal ||
      n.irreconcilableEarlier)

/-- Art. 50(5): appeal against a declaration of enforceability within 30 days of service, 60
    days if the party is domiciled in another Member State; no extension on account of
    distance. Computed under Regulation 1182/71. -/
def appealDeadline (hol : List Date) (service : Date) (domiciledElsewhere : Bool) : Date :=
  Reg1182_71.periodEndDate hol service (.days (if domiciledElsewhere then 60 else 30))

/-! ## European Certificate of Succession (Arts. 62, 69, 70, 73) -/

/-- Art. 70(3): a certified copy of the Certificate. -/
structure CertifiedCopy where
  /-- Date of issue (or of the last extension). -/
  issued : Date
  /-- Art. 70(3) second sentence: a longer period in exceptional, duly justified cases, in
      months. -/
  exceptionalMonths : Option Nat := none
  /-- Art. 73: the effects of the Certificate are suspended. -/
  suspended : Bool := false
  deriving Repr

/-- Art. 70(3): six months, or the longer period decided in exceptional cases. -/
def CertifiedCopy.months (c : CertifiedCopy) : Nat :=
  match c.exceptionalMonths with
  | some m => max 6 m
  | none => 6

/-- Art. 70(3): the expiry date indicated in the certified copy. -/
def CertifiedCopy.expiry (c : CertifiedCopy) : Date := c.issued.addMonths c.months

/-- Arts. 62(1), 69(1), 70(3) and 73: the copy may be used in another Member State on `day` if
    the period of validity has not elapsed and the effects are not suspended. -/
def CertifiedCopy.usable (c : CertifiedCopy) (day : Date) : Bool :=
  decide (c.issued ≤ day) && decide (day ≤ c.expiry) && !c.suspended

/-- Art. 70(3) third sentence: an extension of the period of validity (assumed to run for six
    months from the extension). -/
def CertifiedCopy.extend (c : CertifiedCopy) (on : Date) : CertifiedCopy :=
  { c with issued := on, exceptionalMonths := none }

/-- Art. 73(2) second subparagraph: no further certified copies during a suspension. -/
def mayIssueCopy (suspended : Bool) : Bool := !suspended

/-! ## Theorems -/

/-- Art. 22(1): a choice made under Chapter III (on or after 17 August 2015) designates only the
    law of a nationality held at the choice or at death. -/
theorem choice_is_nationality (c : Choice) (nats : List Country)
    (hdate : applicationDate ≤ c.madeOn) (hv : c.valid nats = true) :
    c.nationalitiesAtChoice.contains c.law = true ∨ nats.contains c.law = true := by
  unfold Choice.valid Choice.validUnder22 at hv
  have hlt : decide (c.madeOn < applicationDate) = false := by
    simp only [decide_eq_false_iff_not]
    show ¬ c.madeOn.toDays < applicationDate.toDays
    have : applicationDate.toDays ≤ c.madeOn.toDays := hdate
    omega
  simp only [hlt, Bool.false_and, Bool.or_false, Bool.and_eq_true, Bool.or_eq_true] at hv
  exact hv.2

/-- Art. 34(2): after a choice of law (Art. 22) there is no renvoi, whatever the chosen State's
    private international law says. -/
theorem no_renvoi_after_choice (c : Country) (r : ForeignRule) :
    withRenvoi c .choice r = c := by
  simp [withRenvoi, renvoiExcluded]

/-- Art. 34(1): renvoi never applies when the law of a Member State is designated. -/
theorem no_renvoi_from_member_state (c : Country) (b : Basis) (r : ForeignRule)
    (h : bound c = true) : withRenvoi c b r = c := by
  simp [withRenvoi, h]

/-- Art. 34(1)(a): a referral by a third State's law (designated by habitual residence) to the
    law of a Member State is followed. -/
theorem renvoi_to_member_state (c m : Country) (a : Bool) (hc : bound c = false)
    (hm : bound m = true) : withRenvoi c .habitualResidence (.refersTo m a) = m := by
  simp [withRenvoi, hc, hm, renvoiExcluded]

/-- Art. 21(1): with no choice and no finding of a closer connection, the law of the habitual
    residence at death applies. -/
theorem designated_residence (d : Deceased) (h1 : effectiveChoice d = none)
    (h2 : d.closerConnection = none) : designated d = (d.residence, .habitualResidence) := by
  simp [designated, h1, h2]

/-- Art. 83(1): the Regulation does not apply to deaths before 17 August 2015. -/
theorem before_application (q : Question) (d : Deceased) (r : ForeignRule)
    (h : d.death < applicationDate) : applicableLaw q d r = .beforeApplication := by
  have : appliesToDeath d.death = false := by
    simp only [appliesToDeath, decide_eq_false_iff_not]
    show ¬ applicationDate.toDays ≤ d.death.toDays
    have : d.death.toDays < applicationDate.toDays := h
    omega
  simp [applicableLaw, this]

/-- Art. 1: questions outside the scope get no law from the Regulation. -/
theorem out_of_scope (q : Question) (d : Deceased) (r : ForeignRule)
    (hd : appliesToDeath d.death = true) (hq : q.inScope = false) :
    applicableLaw q d r = .outOfScope := by
  simp [applicableLaw, hd, hq]

/-- Art. 70(3): without an exceptional decision, the expiry date is six months after issue. -/
theorem expiry_six_months (c : CertifiedCopy) (h : c.exceptionalMonths = none) :
    c.expiry = c.issued.addMonths 6 := by
  simp [CertifiedCopy.expiry, CertifiedCopy.months, h]

/-- Art. 70(3): an exceptional decision never shortens the six-month period. -/
theorem months_ge_six (c : CertifiedCopy) : 6 ≤ c.months := by
  unfold CertifiedCopy.months; split <;> omega

/-- Art. 70(3): an unsuspended copy is usable on its day of issue. -/
theorem usable_on_issue (c : CertifiedCopy) (hv : c.issued.Valid) (hs : c.suspended = false) :
    c.usable c.issued = true := by
  have : c.issued.toDays ≤ c.expiry.toDays := Date.toDays_le_addMonths hv _
  simp only [CertifiedCopy.usable, hs, Bool.not_false, Bool.and_true, Bool.and_eq_true,
    decide_eq_true_eq]
  exact ⟨Nat.le_refl _, this⟩

/-- Art. 73: a suspended copy is never usable. -/
theorem suspended_not_usable (c : CertifiedCopy) (day : Date) (hs : c.suspended = true) :
    c.usable day = false := by
  simp [CertifiedCopy.usable, hs]

/-- Arts. 4 and 10: when the deceased was habitually resident in a Member State and made no
    choice of the law of a Member State, only the courts of that State have jurisdiction. -/
theorem residence_exclusive (d : Deceased) (p : Proceedings) (f : Country)
    (hr : bound d.residence = true) (hc : chosenMS d = none) (g : Ground)
    (h : ground d p f = some g) : f = d.residence ∧ g = .general := by
  have hv : validAgreement d p = none := by simp [validAgreement, hc]
  unfold ground at h
  simp only [hv, hc, hr] at h
  by_cases hb : bound f = true
  · by_cases he : f = d.residence
    · subst he; refine ⟨rfl, ?_⟩; cases g <;> simp_all
    · have hne : (f == d.residence) = false := by simp [he]
      simp [hb, hne, noOtherForum, hr, art10_1] at h
  · simp [hb] at h

/-- Arts. 5(1) and 6(b): a valid choice-of-court agreement confers exclusive jurisdiction on the
    agreed courts. -/
theorem agreement_exclusive (d : Deceased) (p : Proceedings) (c f : Country) (g : Ground)
    (ha : validAgreement d p = some c) (h : ground d p f = some g) :
    f = c ∧ g = .agreement := by
  unfold ground at h
  simp only [ha] at h
  by_cases hb : bound f = true
  · by_cases he : f = c
    · subst he; simp [hb] at h; exact ⟨rfl, h.symm⟩
    · have hne : (f == c) = false := by simp [he]
      simp [hb, hne] at h
  · simp [hb] at h

/-! ### Art. 81 of 32012R0650: committee procedure -/

/-- Art. 81(1) of 32012R0650: the Commission is assisted by a committee, a committee within the
    meaning of Regulation (EU) No 182/2011. -/
def art81Committee : String := "a committee"

/-- Art. 81(2) of 32012R0650: where reference is made to that paragraph, Art. 4 of Regulation (EU)
    No 182/2011 applies, that is the advisory procedure. -/
def art81ExaminationProcedure : Bool := false

end EuLaw.CivilJustice.Succession

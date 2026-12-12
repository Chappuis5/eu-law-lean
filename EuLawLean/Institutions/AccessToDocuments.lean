import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 1049/2001: public access to European Parliament, Council and Commission documents

Source: OJ L 145, 31.5.2001, p. 43, <https://eur-lex.europa.eu/eli/reg/2001/1049/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32001R1049>, text retrieved from
CELLAR on 10 December 2026. The Regulation has never been amended: the only consolidated version
known to CELLAR is 02001R1049-20010603 (the original text, applicable from 3 December 2001).

## Status (10 December 2026)

* The recast proposal COM(2008) 229 final (procedure 2008/0090(COD)), on which the Parliament
  adopted a first-reading position on 11 March 2009 (P6_TA(2009)0114), and the proposal
  COM(2011) 137 final (2011/0073(COD)) extending the Regulation to all bodies after the Lisbon
  Treaty, both stalled in the Council. The Commission announced their withdrawal in Annex IV of
  its 2025 work programme (COM(2025) 45) and decided it on 16 July 2025; the list of withdrawn
  proposals was published in OJ C, C/2025/5423, 6.10.2025 (reproduced in Council document
  ST 13873/25). No proposal to amend Regulation 1049/2001 is pending.
* Art. 15(3) TFEU and Art. 42 of the Charter now give the right of access with respect to all
  Union institutions, bodies, offices and agencies; this Regulation still governs the three
  institutions, and is extended to Union bodies in environmental matters by Art. 3 of the Aarhus
  Regulation (EC) No 1367/2006 and, for most agencies, by their founding acts.
* Recent case law, not changing the provisions modelled here: Commission v Pollinis France,
  C-726/22 P (16 January 2025, Art. 4(3) and comitology documents); New York Times v Commission,
  T-36/23 (14 May 2025, text messages as documents and the duty to search for them). The
  Commission's annual reports on the application of the Regulation (for 2024: COM(2025) 239)
  summarise the case law.

## Aarhus Regulation (EC) No 1367/2006, Art. 6(1) (not amended by Regulation (EU) 2021/1767)

For the exceptions of Art. 4(2) first and third indents of Regulation 1049/2001 (commercial
interests; inspections and audits), "with the exception of investigations", an overriding public
interest in disclosure is deemed to exist where the information relates to emissions into the
environment. The other exceptions are interpreted restrictively (not modelled: qualitative).
Art. 6(2) (an extra exception for the protection of the environment itself) is not modelled.

## Modelled

* Art. 2(1)-(2): beneficiaries.
* Art. 4(1) (absolute exceptions), Art. 4(2) and (3) (exceptions yielding to an overriding public
  interest), Art. 4(4) (consultation of third parties), Art. 4(5) as read in IFAW,
  Art. 4(6) (partial access), Art. 4(7) (30 years).
* Arts. 7 and 8: working-day limits and extensions, confirmatory applications, silence, written
  reasons and notice of remedies for express refusals. An applicant may treat an initial refusal
  omitting the confirmatory notice as definitive (C-351/20 P, Dragnea, paras. 63-64 and 76).
* Art. 9(1) and (3): sensitive documents.
* Art. 10(1)-(3): choice of access and existing formats, free access, the ceiling on
  copying and sending charges, and referral to a document already released by the institution.
  For Parliament's paper copies of unpublished documents, Art. 21 of the Bureau decision
  of 28 November 2001 gives a further fee limit (consolidation of 16 July 2024,
  <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A02011D0722%2801%29-20240716>).
* Case law: Bavarian Lager (C-28/08 P, privacy and data protection rules), Turco (C-39/05 P,
  legal advice in the legislative process), IFAW (C-64/05 P, Member State documents), and the
  list of general presumptions of confidentiality.

## Assumptions

* Art. 10(1): English grants free copies below 20 A4 pages. French includes the twentieth page
  (OJ L 145, 31.5.2001, p. 46: [EN](https://eur-lex.europa.eu/eli/reg/2001/1049/oj/eng/pdf#page=4),
  [FR](https://eur-lex.europa.eu/eli/reg/2001/1049/oj/fra/pdf#page=4)).
  The four corrigenda recorded in CELLAR as of 12 December 2026 concern Italian, Polish, Finnish
  and Dutch. The default general ceiling follows the English wording. `maximumChargeCentsUnder`
  exposes both textual readings without assigning a tariff according to the applicant's language.
  Parliament's implementing decision exempts paper copies of unpublished documents up to and
  including 20 pages under either reading.
* Working days: Reg 1182/71 Art. 2(2) (not a Saturday, Sunday or public holiday of the
  institution). The holidays are a parameter: the list of the institution concerned, published
  each year in the OJ C series. "Within 15 working days from registration" is read as the 15th
  working day after the day of registration (Reg 1182/71 Art. 3(1): the day of the event does not
  count); the time limit expires at the end of that day.
* Whether disclosure would undermine (Art. 4(3): seriously undermine) a protected interest, and
  whether an overriding public interest exists, are facts given as inputs, per part of a document.
* Art. 4(7) "maximum period of 30 years": an exception other than privacy and commercial
  interests no longer applies once the document is 30 full years old (age in whole years is an
  input). Sensitive documents keep all their exceptions.
* Art. 4(5) (IFAW, C-64/05 P, 18 December 2007, paras. 58-59 and 76): a Member State's objection
  is no veto; it binds the institution only if reasoned by reference to the exceptions of
  Art. 4(1) to (3), which the institution checks prima facie. The grounds the Member State
  validly invokes are inputs. A ground justified for the entire document applies to every part.
  Under Art. 4(6), grounds justified only for particular passages are attached to those parts.
  Both go through the same tests as the institution's grounds (in 't Veld v Council,
  T-529/09, paras. 105-106, <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62009TJ0529>).
* Bavarian Lager (C-28/08 P, 29 June 2010): where the request concerns personal data, the privacy
  exception of Art. 4(1)(b) applies in full the data protection rules, now Regulation (EU)
  2018/1725, Art. 9(1)(b): transmission only if the applicant establishes that it is necessary
  for a specific purpose in the public interest, and, where there is a reason to assume that the
  data subject's legitimate interests might be prejudiced, it is proportionate after weighing.
* Turco (C-39/05 P, 1 July 2008, paras. 46-47, 67-68): for legal advice relating to a legislative
  process, the openness of the legislative process is an overriding public interest, except for
  advice that is particularly sensitive or of a particularly wide scope going beyond the
  legislative process. Modelled as an override of the "court proceedings and legal advice"
  ground in that case.
* Sensitive documents (Art. 9(3)): released only with the consent of the originator; without it
  every part is withheld (whether or not an exception would also apply).
* `initialStatus` and `finalStatus` report the position at expiry of the respective time limit.
  A later express reply does not erase the silence at that point. The separate Dragnea test
  considers an initial refusal once the applicant receives it, including after expiry. Subsequent
  replacement of an implied confirmatory refusal is outside the model. A confirmatory application
  is assumed registered on the day it is made.
* Art. 7(2) sets no time limit for a confirmatory application made after silence under Art. 7(4);
  `confirmatoryApplicationDeadline` is only for a reply.
* An informal agreement about a large request under Art. 6(3) does not extend the statutory
  deadlines in Arts. 7 and 8 (C-127/13 P, Strack, paras. 24-28,
  <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62013CJ0127>).
* The procedure assumes a qualifying request for identifiable documents. The applicant need not
  state a reason or cite the Regulation (Art. 6(1), Dragnea, paras. 67-72). Acknowledgment of
  receipt, prompt handling and actual delivery within the reply period are outside these tests.

Not modelled: Art. 4(3) "decision has not been taken" (the two subparagraphs are separate
grounds, the user picks the right one); Art. 6 (clarification, fair solution), Arts. 5, 11 to
17; handling of sensitive documents by cleared staff (Art. 9(2)); time limits for court actions.
-/

namespace EuLaw.Institutions.AccessToDocuments

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Working days -/

/-- The `k`-th working day strictly after day number `start` (`start` itself for `k = 0`).
    Holidays `hol` are those of the institution concerned (Reg 1182/71 Art. 2). -/
def addWorkingDays (hol : List Date) (start : Nat) : Nat → Nat
  | 0 => start
  | k + 1 => nextWorkingDay hol (addWorkingDays hol start k + 1)

/-- Counting `a + b` working days is counting `a`, then `b` more. -/
theorem addWorkingDays_add (hol : List Date) (s a b : Nat) :
    addWorkingDays hol s (a + b) = addWorkingDays hol (addWorkingDays hol s a) b := by
  induction b with
  | zero => rfl
  | succ b ih =>
    show nextWorkingDay hol (addWorkingDays hol s (a + b) + 1) = _
    rw [ih]; rfl

/-- `k` working days take at least `k` calendar days. -/
theorem le_addWorkingDays (hol : List Date) (s k : Nat) : s + k ≤ addWorkingDays hol s k := by
  induction k with
  | zero => exact Nat.le_refl _
  | succ k ih =>
    have := le_nextWorkingDay hol (addWorkingDays hol s k + 1)
    show s + (k + 1) ≤ nextWorkingDay hol (addWorkingDays hol s k + 1)
    omega

/-- More working days never end earlier. -/
theorem addWorkingDays_mono (hol : List Date) (s : Nat) {k₁ k₂ : Nat} (h : k₁ ≤ k₂) :
    addWorkingDays hol s k₁ ≤ addWorkingDays hol s k₂ := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [addWorkingDays_add]
  have := le_addWorkingDays hol (addWorkingDays hol s k₁) d
  omega

/-- A later start never ends earlier. -/
theorem addWorkingDays_mono_start (hol : List Date) {a b : Nat} (h : a ≤ b) (k : Nat) :
    addWorkingDays hol a k ≤ addWorkingDays hol b k := by
  induction k with
  | zero => exact h
  | succ k ih => exact nextWorkingDay_mono hol (by omega)

/-- A period of at least one working day ends on a working day. -/
theorem addWorkingDays_isWorking (hol : List Date) (s k : Nat) :
    isWorkingDay hol (addWorkingDays hol s (k + 1)) = true :=
  nextWorkingDay_isWorking hol _

/-! ## Art. 2: beneficiaries -/

/-- An applicant. -/
structure Applicant where
  /-- Citizen of the Union. -/
  unionCitizen : Bool
  /-- Natural person residing, or legal person with its registered office, in a Member State. -/
  residentOrRegistered : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): the holders of the right of access. -/
def Applicant.hasRight (a : Applicant) : Bool := a.unionCitizen || a.residentOrRegistered

/-- Art. 2(2): the institution may grant access to anyone else, under the same principles,
    conditions and limits (`extends` is the institution's choice; the Commission's provisions
    annexed to its Rules of Procedure, Decision 2001/937/EC, extend it to non-residents). -/
def Applicant.mayObtainAccess (institutionExtends : Bool) (a : Applicant) : Bool :=
  a.hasRight || institutionExtends

/-- A holder of the right under Art. 2(1) never depends on the institution's discretion. -/
theorem hasRight_mayObtainAccess (a : Applicant) (h : a.hasRight = true) (b : Bool) :
    a.mayObtainAccess b = true := by simp [Applicant.mayObtainAccess, h]

/-! ## Art. 4: exceptions -/

/-- The exceptions of Art. 4(1) to (3). -/
inductive Ground where
  /-- Art. 4(1)(a) first indent. -/
  | publicSecurity
  /-- Art. 4(1)(a) second indent: defence and military matters. -/
  | defence
  /-- Art. 4(1)(a) third indent. -/
  | internationalRelations
  /-- Art. 4(1)(a) fourth indent: financial, monetary or economic policy of the Union or a
      Member State. -/
  | economicPolicy
  /-- Art. 4(1)(b): privacy and integrity of the individual. -/
  | privacy
  /-- Art. 4(2) first indent: commercial interests, including intellectual property. -/
  | commercialInterests
  /-- Art. 4(2) second indent. -/
  | courtProceedingsLegalAdvice
  /-- Art. 4(2) third indent: inspections and audits. -/
  | inspectionsAudits
  /-- Art. 4(2) third indent: investigations (kept apart for Aarhus Art. 6(1)). -/
  | investigations
  /-- Art. 4(3) first subparagraph: decision not yet taken, disclosure would seriously
      undermine the decision-making process. -/
  | decisionPending
  /-- Art. 4(3) second subparagraph: opinions for internal use, even after the decision. -/
  | internalOpinions
  deriving DecidableEq, Repr

/-- Art. 4(1): the exceptions with no public interest test ("shall refuse"). -/
def Ground.isAbsolute : Ground → Bool
  | .publicSecurity | .defence | .internationalRelations | .economicPolicy | .privacy => true
  | _ => false

/-- Art. 4(7) third sentence: privacy and commercial interests may continue after 30 years. -/
def Ground.survives30Years : Ground → Bool
  | .privacy | .commercialInterests => true
  | _ => false

/-- Aarhus Regulation Art. 6(1): the exceptions for which an overriding public interest is
    deemed to exist for information on emissions into the environment. -/
def Ground.aarhusDeemedOverride : Ground → Bool
  | .commercialInterests | .inspectionsAudits => true
  | _ => false

/-- Bavarian Lager and Regulation 2018/1725 Art. 9(1)(b): facts on a transmission of personal
    data to the applicant. -/
structure PersonalData where
  /-- The applicant established necessity for a specific purpose in the public interest. -/
  necessityEstablished : Bool
  /-- There is a reason to assume that the data subject's legitimate interests might be
      prejudiced. -/
  prejudiceRisk : Bool
  /-- After weighing, the transmission is proportionate. -/
  proportionate : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1)(b) read with Regulation 2018/1725 Art. 9(1)(b): the privacy exception applies
    unless transmission of the data is lawful. -/
def PersonalData.privacyApplies (pd : PersonalData) : Bool :=
  !(pd.necessityEstablished && (!pd.prejudiceRisk || pd.proportionate))

/-- Art. 4(6): a severable part of a document, with the facts about it. -/
structure Part where
  /-- Exceptions whose protected interest disclosure of this part would undermine. -/
  harms : List Ground := []
  /-- Personal data in this part, if any (Bavarian Lager). -/
  personalData : Option PersonalData := none
  /-- An overriding public interest in disclosure (Art. 4(2), 4(3)). -/
  overridingPublicInterest : Bool := false
  /-- The information relates to emissions into the environment (Aarhus Art. 6(1)). -/
  emissions : Bool := false
  /-- Legal advice given in a legislative process (Turco). -/
  legislativeLegalAdvice : Bool := false
  /-- Particularly sensitive advice, or of a wide scope beyond the legislative process. -/
  particularlySensitiveAdvice : Bool := false
  /-- Art. 4(5)-(6): grounds a Member State validly invokes for this particular passage.
      Used for an objection assessed by part (`Origin.memberStateArt45ByPart`). -/
  memberStateGrounds : List Ground := []
  deriving Repr

/-- Art. 9(1): classification of a sensitive document. -/
inductive Classification where
  | tresSecret | secret | confidentiel
  deriving DecidableEq, Repr

/-- Origin of the document. -/
inductive Origin where
  /-- Drawn up by the institution. -/
  | institution
  /-- Art. 4(4): third party (Art. 3(b)), including a Member State that made no Art. 4(5)
      request; `clear`: it is clear whether the document shall or shall not be disclosed. -/
  | thirdParty (clear : Bool)
  /-- Art. 4(5): a Member State asked for prior agreement. The listed grounds apply to the
      entire document (empty if the State agrees or gives no valid reasons). -/
  | memberStateArt45 (objection : List Ground)
  /-- Art. 4(5)-(6): a Member State asked for prior agreement. Each passage carries the
      grounds justified for it. Any grounds justified for every part can be supplied once. -/
  | memberStateArt45ByPart (wholeDocument : List Ground := [])
  deriving Repr

/-- The grounds a Member State objection adds for this passage (Art. 4(5)-(6), IFAW). -/
def Origin.objectionGrounds (origin : Origin) (forPart : List Ground := []) : List Ground :=
  match origin with
  | .memberStateArt45 gs => gs
  | .memberStateArt45ByPart gs => gs ++ forPart
  | _ => []

/-- Art. 4(4) and 4(5): the institution must consult the originator. -/
def Origin.consultationRequired : Origin → Bool
  | .institution => false
  | .thirdParty clear => !clear
  | .memberStateArt45 _ | .memberStateArt45ByPart _ => true

/-- A requested document. -/
structure Document where
  parts : List Part
  /-- Age of the document in whole years (Art. 4(7)). -/
  ageYears : Nat
  origin : Origin := .institution
  /-- Art. 9(1): classification, for a sensitive document. -/
  sensitive : Option Classification := none
  /-- Art. 9(3): the originator consents to release. -/
  originatorConsent : Bool := false
  deriving Repr

/-- All the grounds to be tested for a part: its own, the Member State's (Art. 4(5)) and privacy
    where personal data cannot lawfully be transmitted (Art. 4(1)(b)). -/
def effectiveGrounds (d : Document) (p : Part) : List Ground :=
  p.harms ++ d.origin.objectionGrounds p.memberStateGrounds ++
    (match p.personalData with
     | some pd => if pd.privacyApplies then [.privacy] else []
     | none => [])

/-- Art. 4(7): the exception still applies given the age of the document. -/
def inTime (d : Document) (g : Ground) : Bool :=
  decide (d.ageYears < 30) || g.survives30Years || d.sensitive.isSome

/-- Art. 4(2), 4(3), Aarhus Art. 6(1), Turco: an overriding public interest in disclosure.
    Never for an Art. 4(1) exception. -/
def overridden (p : Part) (g : Ground) : Bool :=
  !g.isAbsolute &&
    (p.overridingPublicInterest || (p.emissions && g.aarhusDeemedOverride) ||
     (g == .courtProceedingsLegalAdvice && p.legislativeLegalAdvice &&
       !p.particularlySensitiveAdvice))

/-- The exception `g` requires refusal of part `p`. -/
def bars (d : Document) (p : Part) (g : Ground) : Bool := inTime d g && !overridden p g

/-- Art. 4 and 9(3): the part is withheld. -/
def partWithheld (d : Document) (p : Part) : Bool :=
  (d.sensitive.isSome && !d.originatorConsent) || (effectiveGrounds d p).any (bars d p)

/-- Outcome of an application. -/
inductive Outcome where
  | fullAccess | partialAccess | refusal
  deriving DecidableEq, Repr

/-- Art. 4(6): the remaining parts are released. -/
def decision (d : Document) : Outcome :=
  if d.parts.all (fun p => !partWithheld d p) then .fullAccess
  else if d.parts.all (partWithheld d) then .refusal
  else .partialAccess

/-- Art. 4(6): the parts released. -/
def releasedParts (d : Document) : List Part := d.parts.filter (fun p => !partWithheld d p)

/-- The all-or-nothing approach excluded by Art. 4(6): refuse the whole document if any part is
    covered. -/
def allOrNothingReleased (d : Document) : List Part :=
  if d.parts.any (partWithheld d) then [] else d.parts

/-! ## Theorems on the exceptions -/

theorem mem_effectiveGrounds {d : Document} {p : Part} {g : Ground} (h : g ∈ p.harms) :
    g ∈ effectiveGrounds d p := by
  simp [effectiveGrounds, h]

/-- Art. 4(1): an absolute exception, within 30 years, requires refusal of the part. -/
theorem absolute_bars (d : Document) (p : Part) (g : Ground) (hg : g.isAbsolute = true)
    (hmem : g ∈ effectiveGrounds d p) (hage : d.ageYears < 30) : partWithheld d p = true := by
  have : (effectiveGrounds d p).any (bars d p) = true :=
    List.any_eq_true.mpr ⟨g, hmem, by simp [bars, inTime, overridden, hg, hage]⟩
  simp [partWithheld, this]

/-- Art. 4(1): absolute exceptions never yield to a public interest. Whatever the overriding
    public interest, emissions or Turco facts, a part covered by an Art. 4(1) exception is
    withheld. -/
theorem absolute_never_yields (d : Document) (p : Part) (g : Ground) (hg : g.isAbsolute = true)
    (hmem : g ∈ p.harms) (hage : d.ageYears < 30) (opi em leg : Bool) :
    partWithheld d { p with overridingPublicInterest := opi, emissions := em,
                            legislativeLegalAdvice := leg } = true :=
  absolute_bars d _ g hg (mem_effectiveGrounds hmem) hage

/-- Art. 4(2) and 4(3): if only relative exceptions are in play, an overriding public interest
    in disclosure releases the part (unless it is a sensitive document). -/
theorem relative_yields (d : Document) (p : Part) (hs : d.sensitive = none)
    (hrel : ∀ g ∈ effectiveGrounds d p, g.isAbsolute = false)
    (ho : p.overridingPublicInterest = true) : partWithheld d p = false := by
  have : (effectiveGrounds d p).any (bars d p) = false :=
    List.any_eq_false.mpr fun g hg => by simp [bars, overridden, hrel g hg, ho]
  simp [partWithheld, hs, this]

/-- Art. 4(7): after 30 years, a document that is not sensitive can only be withheld on privacy
    or commercial interests. -/
theorem after_thirty_years (d : Document) (p : Part) (hage : 30 ≤ d.ageYears)
    (hs : d.sensitive = none)
    (hg : ∀ g ∈ effectiveGrounds d p, g.survives30Years = false) :
    partWithheld d p = false := by
  have : (effectiveGrounds d p).any (bars d p) = false :=
    List.any_eq_false.mpr fun g hm => by
      simp [bars, inTime, hg g hm, hs]; omega
  simp [partWithheld, hs, this]

/-- Aarhus Regulation Art. 6(1): commercial interests never bar access to information on
    emissions into the environment. -/
theorem aarhus_emissions_commercial (d : Document) (p : Part) (he : p.emissions = true) :
    bars d p .commercialInterests = false := by
  simp [bars, overridden, he, Ground.isAbsolute, Ground.aarhusDeemedOverride]

/-- Aarhus Art. 6(1) does not cover investigations. -/
theorem aarhus_not_investigations : Ground.aarhusDeemedOverride .investigations = false := rfl

/-- Turco: legal advice on a legislative process that is not particularly sensitive never bars
    access on the ground of legal advice alone. -/
theorem turco_legislative_advice (d : Document) (p : Part) (hl : p.legislativeLegalAdvice = true)
    (hs : p.particularlySensitiveAdvice = false) :
    bars d p .courtProceedingsLegalAdvice = false := by
  simp [bars, overridden, hl, hs, Ground.isAbsolute]

/-- Bavarian Lager: without the necessity of the transmission established by the applicant, the
    privacy exception applies to personal data. -/
theorem bavarianLager_no_necessity (pd : PersonalData) (h : pd.necessityEstablished = false) :
    pd.privacyApplies = true := by simp [PersonalData.privacyApplies, h]

/-- IFAW: an objection by a Member State without reasons based on Art. 4(1) to (3) changes
    nothing; the institution decides as for its own document. -/
theorem ifaw_unreasoned_objection (d : Document) (p : Part) (h : d.origin = .memberStateArt45 []) :
    partWithheld d p = partWithheld { d with origin := .institution } p := by
  have hb : bars { d with origin := .institution } p = bars d p := rfl
  simp only [partWithheld, effectiveGrounds, hb, h, Origin.objectionGrounds, List.append_nil]

/-- Art. 4(5)-(6): if the State establishes no ground for this passage, its objections to
    other passages cannot affect the decision on this one. The institution's own grounds
    and the sensitive-document rule still apply. -/
theorem ifaw_unopposed_part (d : Document) (p : Part)
    (h : d.origin = .memberStateArt45ByPart []) (hp : p.memberStateGrounds = []) :
    partWithheld d p = partWithheld { d with origin := .institution } p := by
  have hb : bars { d with origin := .institution } p = bars d p := rfl
  simp only [partWithheld, effectiveGrounds, hb, h, hp, Origin.objectionGrounds, List.append_nil]

/-- IFAW: a Member State objection validly based on an Art. 4(1) exception binds the institution
    (for a document under 30 years old). -/
theorem ifaw_reasoned_absolute (d : Document) (p : Part) (g : Ground) (gs : List Ground)
    (h : d.origin = .memberStateArt45 gs) (hg : g ∈ gs) (ha : g.isAbsolute = true)
    (hage : d.ageYears < 30) : partWithheld d p = true :=
  absolute_bars d p g ha (by simp [effectiveGrounds, h, Origin.objectionGrounds, hg]) hage

/-- Art. 9(3): a sensitive document is never released without the originator's consent. -/
theorem sensitive_needs_consent (d : Document) (p : Part) (hs : d.sensitive.isSome = true)
    (hc : d.originatorConsent = false) : partWithheld d p = true := by
  simp [partWithheld, hs, hc]

/-- Art. 4(6): partial access is never worse than refusal of the whole document: every part
    released under the all-or-nothing approach is released, and at least as many parts are. -/
theorem partial_access_dominates (d : Document) :
    (∀ p ∈ allOrNothingReleased d, p ∈ releasedParts d) ∧
      (allOrNothingReleased d).length ≤ (releasedParts d).length := by
  unfold allOrNothingReleased releasedParts
  split
  · simp
  · rename_i h
    have hall : d.parts.filter (fun p => !partWithheld d p) = d.parts :=
      List.filter_eq_self.mpr fun p hp => by
        have : partWithheld d p = false := by
          cases hw : partWithheld d p
          · rfl
          · exact absurd (List.any_eq_true.mpr ⟨p, hp, hw⟩) h
        simp [this]
    rw [hall]; exact ⟨fun _ hp => hp, Nat.le_refl _⟩

/-- A refusal means every part is covered by an exception (Art. 4(6)). -/
theorem refusal_only_if_all_withheld (d : Document) (h : decision d = .refusal) :
    ∀ p ∈ d.parts, partWithheld d p = true := by
  unfold decision at h
  split at h
  · nomatch h
  · split at h
    · rename_i h2; exact List.all_eq_true.mp h2
    · nomatch h

/-- Full access means no part is covered. -/
theorem fullAccess_iff (d : Document) :
    decision d = .fullAccess ↔ ∀ p ∈ d.parts, partWithheld d p = false := by
  unfold decision
  constructor
  · intro h
    split at h
    · rename_i h2; intro p hp; simpa using List.all_eq_true.mp h2 p hp
    · split at h <;> nomatch h
  · intro h
    have : d.parts.all (fun p => !partWithheld d p) = true :=
      List.all_eq_true.mpr fun p hp => by simp [h p hp]
    simp only [this, ite_true]

/-! ## General presumptions of confidentiality (case law) -/

/-- A category of documents considered by the Court of Justice for a general presumption of
    confidentiality, allowing refusal without a concrete, individual examination. The
    presumption is rebuttable: the applicant may show that a document is not covered, or an
    overriding public interest. -/
structure Presumption where
  case : String
  date : Date
  documents : String
  grounds : List Ground
  /-- Whether the Court accepted a general presumption for the category. -/
  accepted : Bool
  deriving Repr

/-- Leading judgments of the Court of Justice. -/
def presumptions : List Presumption := [
  { case := "C-139/07 P Commission v Technische Glaswerke Ilmenau", date := ⟨2010, 6, 29⟩,
    documents := "administrative file of a State aid review procedure",
    grounds := [.inspectionsAudits, .investigations], accepted := true },
  { case := "C-514/07 P, C-528/07 P, C-532/07 P Sweden and Others v API and Commission",
    date := ⟨2010, 9, 21⟩,
    documents := "pleadings lodged by an institution in pending court proceedings",
    grounds := [.courtProceedingsLegalAdvice], accepted := true },
  { case := "C-477/10 P Commission v Agrofert Holding", date := ⟨2012, 6, 28⟩,
    documents := "documents exchanged in a merger control procedure",
    grounds := [.commercialInterests, .investigations], accepted := true },
  { case := "C-404/10 P Commission v Editions Odile Jacob", date := ⟨2012, 6, 28⟩,
    documents := "documents exchanged in a merger control procedure",
    grounds := [.commercialInterests, .investigations], accepted := true },
  { case := "C-514/11 P and C-605/11 P LPN and Finland v Commission", date := ⟨2013, 11, 14⟩,
    documents := "documents of the pre-litigation stage of infringement proceedings",
    grounds := [.investigations], accepted := true },
  { case := "C-365/12 P Commission v EnBW", date := ⟨2014, 2, 27⟩,
    documents := "file of a proceeding under Art. 101 TFEU (cartels)",
    grounds := [.commercialInterests, .investigations], accepted := true },
  { case := "C-612/13 P ClientEarth v Commission", date := ⟨2015, 7, 16⟩,
    documents := "studies on Member State compliance used for infringement proceedings",
    grounds := [.investigations], accepted := true },
  { case := "C-562/14 P Sweden v Commission", date := ⟨2017, 5, 11⟩,
    documents := "documents of an EU Pilot procedure",
    grounds := [.investigations], accepted := true },
  { case := "C-213/15 P Commission v Breyer", date := ⟨2017, 7, 18⟩,
    documents := "Member State pleadings held by the Commission, after the case is closed",
    grounds := [.courtProceedingsLegalAdvice], accepted := false },
  { case := "C-57/16 P ClientEarth v Commission", date := ⟨2018, 9, 4⟩,
    documents := "impact assessment documents for legislative initiatives",
    grounds := [.decisionPending], accepted := false },
  { case := "C-39/05 P and C-52/05 P Sweden and Turco v Council", date := ⟨2008, 7, 1⟩,
    documents := "legal advice in a legislative process",
    grounds := [.courtProceedingsLegalAdvice], accepted := false },
  { case := "C-175/18 P PTC Therapeutics v EMA", date := ⟨2020, 1, 22⟩,
    documents := "clinical study reports in a marketing authorisation file",
    grounds := [.commercialInterests], accepted := false }
]

/-- Whether a general presumption covers the category (by case name), unless rebutted. -/
def presumedConfidential (case : String) (rebutted : Bool) : Bool :=
  !rebutted && presumptions.any (fun p => p.case == case && p.accepted)

/-- Turco: legal advice in a legislative process is not covered by a general presumption. -/
theorem no_presumption_turco :
    presumedConfidential "C-39/05 P and C-52/05 P Sweden and Turco v Council" false = false := by
  decide

/-- LPN: infringement documents are presumed confidential unless the presumption is rebutted. -/
theorem presumption_lpn (rebutted : Bool) :
    presumedConfidential "C-514/11 P and C-605/11 P LPN and Finland v Commission" rebutted =
      !rebutted := by
  cases rebutted <;> decide

/-! ## Arts. 7 and 8: procedure and time limits -/

/-- Art. 7(1) and 8(1): 15 working days from registration. -/
def baseDeadline (hol : List Date) (registered : Date) : Nat :=
  addWorkingDays hol registered.toDays 15

/-- Art. 7(3) and 8(2): notice of extension. -/
structure Extension where
  /-- An exceptional case, for example a very long document or a very large number. -/
  exceptional : Bool
  detailedReasons : Bool
  /-- Day on which the applicant was notified. -/
  notifiedOn : Date
  deriving Repr

/-- The extension is effective: exceptional case, detailed reasons, notified in advance (by the
    end of the original time limit). -/
def Extension.effective (hol : List Date) (registered : Date) (e : Extension) : Bool :=
  e.exceptional && e.detailedReasons && decide (e.notifiedOn.toDays ≤ baseDeadline hol registered)

/-- Art. 7(1), 7(3), 8(1), 8(2): day at whose end the time limit for the reply expires. -/
def replyDeadline (hol : List Date) (registered : Date) : Option Extension → Nat
  | some e => if e.effective hol registered then addWorkingDays hol registered.toDays 30
              else baseDeadline hol registered
  | none => baseDeadline hol registered

/-- The same, as a date. -/
def replyDeadlineDate (hol : List Date) (registered : Date) (ext : Option Extension) : Date :=
  Date.ofDays (replyDeadline hol registered ext)

/-- Art. 7(2): a confirmatory application is made within 15 working days of receiving the reply. -/
def confirmatoryApplicationDeadline (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 15

/-- After the initial stage. -/
inductive InitialStatus where
  | fullyGranted
  /-- Total or partial refusal (Art. 7(1)). -/
  | refused
  /-- No reply within the time limit (Art. 7(4)). -/
  | noTimelyReply
  deriving DecidableEq, Repr

/-- The initial stage, given the reply (day sent, outcome) if any. -/
def initialStatus (deadline : Nat) : Option (Date × Outcome) → InitialStatus
  | none => .noTimelyReply
  | some (day, o) =>
    if day.toDays ≤ deadline then (if o = .fullAccess then .fullyGranted else .refused)
    else .noTimelyReply

/-- Art. 7(2) and 7(4): a confirmatory application is open after a total or partial refusal, or
    after silence. -/
def InitialStatus.confirmatoryAvailable : InitialStatus → Bool
  | .fullyGranted => false
  | .refused | .noTimelyReply => true

/-- After the confirmatory stage. -/
inductive FinalStatus where
  | fullyGranted
  | refused
  /-- Art. 8(3): failure to reply is a negative reply. -/
  | deemedRefusal
  deriving DecidableEq, Repr

/-- The confirmatory stage, given the reply if any. -/
def finalStatus (deadline : Nat) : Option (Date × Outcome) → FinalStatus
  | none => .deemedRefusal
  | some (day, o) =>
    if day.toDays ≤ deadline then (if o = .fullAccess then .fullyGranted else .refused)
    else .deemedRefusal

/-- Art. 8(1) and 8(3): action before the General Court (Art. 263 TFEU) or complaint to the
    Ombudsman (Art. 228 TFEU). -/
def FinalStatus.remediesAvailable : FinalStatus → Bool
  | .fullyGranted => false
  | .refused | .deemedRefusal => true

/-- Arts. 7(1) and 8(1): the information required in a refusal depends on its stage. -/
inductive ApplicationStage where
  | initial | confirmatory
  deriving DecidableEq, Repr

/-- Arts. 7(1) and 8(1): the communicated substantive reply to an access request. Its outcome
    records the institution's decision. A receipt, request for clarification or extension notice
    is not a substantive reply. -/
structure ExpressReply where
  outcome : Outcome
  written : Bool
  reasonsForRefusalGiven : Bool
  informsOfConfirmatoryApplication : Bool := false
  informsOfCourtAction : Bool := false
  informsOfOmbudsman : Bool := false
  deriving Repr

/-- Arts. 7(1) and 8(1): compliance with the written-reasons and information duties for total
    or partial refusal. A full grant triggers neither refusal duty. Actual delivery to the
    applicant under Art. 10 is a separate obligation. -/
def ExpressReply.refusalRequirementsMet (r : ExpressReply) (stage : ApplicationStage) : Bool :=
  r.outcome == .fullAccess || (r.written && r.reasonsForRefusalGiven && match stage with
    | .initial => r.informsOfConfirmatoryApplication
    | .confirmatory => r.informsOfCourtAction && r.informsOfOmbudsman)

/-- Art. 7(1)-(2), C-351/20 P, Dragnea, paras. 63-64 and 76: when an initial refusal omits
    the notice of confirmatory review, the applicant can regard the institution's position as
    definitive and bring an annulment action against that reply. The date is receipt, not the
    deadline for the institution's response. This tests that specific basis for challenging the
    act, independently of other admissibility requirements, the merits, or the choice to seek
    confirmatory review. <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62020CJ0351> -/
def initialRefusalDefinitiveForMissingNotice (asOf : Date) (received : Option (Date × ExpressReply)) :
    Bool :=
  received.any fun (day, r) =>
    decide (day ≤ asOf) && r.outcome != .fullAccess && !r.informsOfConfirmatoryApplication

/-- Art. 7(1), Dragnea, paras. 63-64 and 76: even a reasoned refusal fails the information
    duty if it omits confirmatory review. The applicant may treat it as definitive upon receipt. -/
theorem reasons_do_not_replace_confirmatory_notice (r : ExpressReply) (received asOf : Date)
    (byDate : received ≤ asOf) (refusal : r.outcome ≠ .fullAccess)
    (noNotice : r.informsOfConfirmatoryApplication = false) :
    r.refusalRequirementsMet .initial = false ∧
      initialRefusalDefinitiveForMissingNotice asOf (some (received, r)) = true := by
  simp [ExpressReply.refusalRequirementsMet, initialRefusalDefinitiveForMissingNotice,
    byDate, refusal, noNotice]

/-- Art. 7(4), C-351/20 P, Dragnea, para. 63: initial silence allows confirmatory review at
    expiry, but supplies no express refusal that the applicant can treat as definitive. -/
theorem initial_silence_no_express_act (deadline : Nat) (asOf : Date) :
    (initialStatus deadline none).confirmatoryAvailable = true ∧
      initialRefusalDefinitiveForMissingNotice asOf none = false := ⟨rfl, rfl⟩

/-! ## Theorems on time limits -/

/-- Each stage lasts at most 30 working days after registration. -/
theorem replyDeadline_le_30 (hol : List Date) (r : Date) (ext : Option Extension) :
    replyDeadline hol r ext ≤ addWorkingDays hol r.toDays 30 := by
  unfold replyDeadline baseDeadline
  split
  · split
    · exact Nat.le_refl _
    · exact addWorkingDays_mono hol _ (by decide)
  · exact addWorkingDays_mono hol _ (by decide)

/-- Each stage lasts at least 15 working days after registration. -/
theorem base_le_replyDeadline (hol : List Date) (r : Date) (ext : Option Extension) :
    baseDeadline hol r ≤ replyDeadline hol r ext := by
  unfold replyDeadline baseDeadline
  split
  · split
    · exact addWorkingDays_mono hol _ (by decide)
    · exact Nat.le_refl _
  · exact Nat.le_refl _

/-- The time limit always expires on a working day of the institution. -/
theorem replyDeadline_isWorking (hol : List Date) (r : Date) (ext : Option Extension) :
    isWorkingDay hol (replyDeadline hol r ext) = true := by
  unfold replyDeadline baseDeadline
  split
  · split
    · exact addWorkingDays_isWorking hol _ 29
    · exact addWorkingDays_isWorking hol _ 14
  · exact addWorkingDays_isWorking hol _ 14

/-- An effective extension adds exactly 15 working days to the original time limit. -/
theorem extension_adds_15 (hol : List Date) (r : Date) (e : Extension)
    (h : e.effective hol r = true) :
    replyDeadline hol r (some e) = addWorkingDays hol (baseDeadline hol r) 15 := by
  simp only [replyDeadline, h, ite_true, baseDeadline]
  exact addWorkingDays_add hol _ 15 15

/-- Art. 7(4): silence at the initial stage opens the confirmatory application. -/
theorem initial_silence (deadline : Nat) :
    initialStatus deadline none = .noTimelyReply ∧
      (initialStatus deadline none).confirmatoryAvailable = true := ⟨rfl, rfl⟩

/-- Art. 8(3): silence at the confirmatory stage is a negative reply, opening the remedies. -/
theorem confirmatory_silence (deadline : Nat) :
    finalStatus deadline none = .deemedRefusal ∧
      (finalStatus deadline none).remediesAvailable = true := ⟨rfl, rfl⟩

/-- A reply after the time limit does not prevent the deemed refusal. -/
theorem late_reply_deemed_refusal (deadline : Nat) (day : Date) (o : Outcome)
    (h : deadline < day.toDays) : finalStatus deadline (some (day, o)) = .deemedRefusal := by
  simp [finalStatus]; omega

/-- The whole procedure: if the initial reply (or its absence) is known by the initial time
    limit, the confirmatory application is made within 15 working days of it and registered that
    day, the confirmatory reply is due at most 75 working days (30 + 15 + 30) after the first
    registration. -/
theorem whole_procedure_bound (hol : List Date) (r received filed : Date)
    (e₁ e₂ : Option Extension) (hrec : received.toDays ≤ replyDeadline hol r e₁)
    (hfiled : filed.toDays ≤ confirmatoryApplicationDeadline hol received) :
    replyDeadline hol filed e₂ ≤ addWorkingDays hol r.toDays 75 := by
  have h1 := replyDeadline_le_30 hol r e₁
  have h2 : confirmatoryApplicationDeadline hol received ≤ addWorkingDays hol r.toDays 45 := by
    unfold confirmatoryApplicationDeadline
    rw [show 45 = 30 + 15 from rfl, addWorkingDays_add]
    exact addWorkingDays_mono_start hol (by omega) 15
  have h3 := replyDeadline_le_30 hol filed e₂
  have h4 : addWorkingDays hol filed.toDays 30 ≤ addWorkingDays hol r.toDays 75 := by
    rw [show 75 = 45 + 30 from rfl, addWorkingDays_add]
    exact addWorkingDays_mono_start hol (by omega) 30
  omega

/-! ## Art. 10: access following an application -/

/-- Art. 10(1) and (3): an applicant can ask to consult the document or receive a copy of
    a particular version in a particular format, including electronic and accessible formats. -/
inductive AccessChoice where
  | consultOnSite
  | copy (version format : String)
  deriving DecidableEq, Repr

/-- Art. 10(1) and (3): given the applicant's choices in order of preference, select the first
    that can be supplied. A copy must exist in the requested combination of version and format.
    For a database, include an output obtainable by ordinary use of existing, preprogrammed
    search tools even if it has never been displayed. Extraction requiring
    substantial investment or changes to the database or tools is a new document (Typke,
    C-491/15 P, paras. 33-43, <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62015CJ0491>).
    If no listed choice can be met, other existing formats can be discussed with the applicant. -/
def preferredAccess? (existingCopies : List (String × String)) (preferences : List AccessChoice) :
    Option AccessChoice :=
  preferences.find? fun
    | .consultOnSite => true
    | .copy version format => existingCopies.contains (version, format)

/-- Art. 10(1) and (3): an available first-choice version and format takes precedence over
    every fallback method in the applicant's list. -/
theorem preferredAccess_firstCopy (existing : List (String × String)) (version format : String)
    (rest : List AccessChoice) (h : (version, format) ∈ existing) :
    preferredAccess? existing (.copy version format :: rest) = some (.copy version format) := by
  simp [preferredAccess?, h]

/-- Art. 10(1): routes subject to the charging rules. For a supplied copy, `some n` means
    a copy of `n` A4 pages. Use `none` for other media such as a recording on tape. -/
inductive AccessDelivery where
  | onSite
  | directElectronic
  | throughRegister
  | suppliedCopy (a4Pages : Option Nat)
  deriving DecidableEq, Repr

/-- The two readings of the free-copy threshold in Art. 10(1). -/
inductive A4ThresholdReading where
  /-- English: fewer than twenty A4 pages. -/
  | underTwenty
  /-- French: the number of copies does not exceed twenty A4 pages. -/
  | upToTwenty
  deriving DecidableEq, Repr

/-- Art. 10(1): deliveries that must be free under the specified textual reading. -/
def AccessDelivery.mustBeFreeUnder (delivery : AccessDelivery) (reading : A4ThresholdReading) : Bool :=
  match delivery with
  | .onSite | .directElectronic | .throughRegister => true
  | .suppliedCopy (some pages) => match reading with
    | .underTwenty => decide (pages < 20)
    | .upToTwenty => decide (pages ≤ 20)
  | .suppliedCopy none => false

/-- Art. 10(1): the free deliveries under the English wording. -/
def AccessDelivery.mustBeFree (delivery : AccessDelivery) : Bool := delivery.mustBeFreeUnder .underTwenty

/-- Art. 10(1): the two textual readings disagree only for an A4 copy of exactly 20 pages. -/
theorem free_readings_differ_iff (delivery : AccessDelivery) :
    delivery.mustBeFreeUnder .underTwenty ≠ delivery.mustBeFreeUnder .upToTwenty ↔
      delivery = .suppliedCopy (some 20) := by
  cases delivery with
  | onSite | directElectronic | throughRegister => simp [AccessDelivery.mustBeFreeUnder]
  | suppliedCopy pages =>
    cases pages with
    | none => simp [AccessDelivery.mustBeFreeUnder]
    | some n =>
      by_cases h : n < 20 <;> by_cases k : n ≤ 20 <;>
        simp [AccessDelivery.mustBeFreeUnder, h, k] <;> omega

/-- Art. 10(1): free access for the choice between direct electronic access and an A4 copy. -/
def copyFree (pages : Nat) (electronic : Bool) : Bool :=
  if electronic then AccessDelivery.directElectronic.mustBeFree
  else (AccessDelivery.suppliedCopy (some pages)).mustBeFree

/-- Art. 10(1): the general ceiling under the specified reading, given actual production
    and sending costs. An institution's implementing rules can further limit the charge. -/
def maximumChargeCentsUnder (reading : A4ThresholdReading) (delivery : AccessDelivery)
    (productionCents sendingCents : Nat) : Nat :=
  if delivery.mustBeFreeUnder reading then 0 else productionCents + sendingCents

/-- Art. 10(1): the Regulation's outer ceiling in cents under the English wording. -/
def maximumChargeCents (delivery : AccessDelivery) (productionCents sendingCents : Nat) : Nat :=
  maximumChargeCentsUnder .underTwenty delivery productionCents sendingCents

/-- Art. 10(1): even for a chargeable delivery the institution can never recover more than
    its actual production and sending costs combined. -/
theorem maximumCharge_le_actualCosts (delivery : AccessDelivery) (production sending : Nat) :
    maximumChargeCents delivery production sending ≤ production + sending := by
  unfold maximumChargeCents maximumChargeCentsUnder
  split <;> omega

/-- Art. 10(1), Art. 18(1) and Parliament Bureau decision Art. 21(1)-(2): ceiling in
    cents for paper A4 copies of unpublished European Parliament documents. The requested
    documents must exceed 20 pages in total before a fee of 10 cents per page plus delivery
    costs can be charged. The general actual-cost ceiling also applies (decision Art. 22).
    Other media require a case-by-case assessment; published documents have their own pricing. -/
def parliamentUnpublishedPaperCeilingCents (pages productionCents deliveryCents : Nat) : Nat :=
  if pages ≤ 20 then 0
  else min (10 * pages + deliveryCents)
    (maximumChargeCents (.suppliedCopy (some pages)) productionCents deliveryCents)

/-- Art. 10(1) and Parliament Bureau decision Arts. 21-22: the paper-copy fee can never
    exceed the general ceiling even where actual costs are below the standard tariff. -/
theorem parliamentPaperCeiling_le_general (pages production delivery : Nat) :
    parliamentUnpublishedPaperCeilingCents pages production delivery ≤
      maximumChargeCents (.suppliedCopy (some pages)) production delivery := by
  unfold parliamentUnpublishedPaperCeilingCents
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_right _ _

/-- Art. 10(2): the institution may direct the applicant to the document only where it
    has itself already released it and the applicant can easily obtain it. A third party's
    unauthorised publication alone is insufficient (Leino-Sandberg, C-761/18 P, paras. 44-46). -/
def mayReferToReleasedDocument (releasedByInstitution easilyAccessibleToApplicant : Bool) : Bool :=
  releasedByInstitution && easilyAccessibleToApplicant

/-! ## Holidays (illustrative) -/

/-- Public holidays of the Commission in Brussels for 2026 and New Year 2027, following its usual
    pattern (1-2 January, Holy Thursday, Good Friday, Easter Monday, 1 May, 9 May, Ascension and
    the following day, Whit Monday, 24 to 31 December). Illustrative: the binding list is the
    Commission decision published in the OJ C series; 9 May 2026 and 2 January 2027 fall on a
    Saturday and are omitted. -/
def commissionHolidays2026 : List Date :=
  [⟨2026, 1, 1⟩, ⟨2026, 1, 2⟩, ⟨2026, 4, 2⟩, ⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩, ⟨2026, 5, 1⟩,
   ⟨2026, 5, 14⟩, ⟨2026, 5, 15⟩, ⟨2026, 5, 25⟩,
   ⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩, ⟨2026, 12, 28⟩, ⟨2026, 12, 29⟩, ⟨2026, 12, 30⟩,
   ⟨2026, 12, 31⟩, ⟨2027, 1, 1⟩]

/-! ### Art. 19 of 32001R1049: entry into force -/

/-- Art. 19 of 32001R1049: publication in the Official Journal on 31 May 2001. -/
def art19Publication : EuLaw.Time.Date := ⟨2001, 5, 31⟩

/-- Art. 19 of 32001R1049: entry into force on the third day following its publication, that is 3 June 2001. -/
def art19EntryIntoForce : EuLaw.Time.Date := ⟨2001, 6, 3⟩

/-- Art. 19 of 32001R1049: it applies from 3 December 2001. -/
def art19Application : EuLaw.Time.Date := ⟨2001, 12, 3⟩

end EuLaw.Institutions.AccessToDocuments
